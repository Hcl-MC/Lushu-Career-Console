# -*- coding: utf-8 -*-
"""文件能力：把学生上传的文件解析成文本素材；把回复导出成 docx/txt。

纪律（与知识库一致）：
1. 解析不出来的文件如实说「读不了」，不猜内容；
2. 图片只报尺寸等元数据——当前模型没有视觉能力，绝不假装看懂了；
3. 文件内容算「学生提供的材料」，注入时明确标注来源，不冒充学校知识库。

全部纯标准库，零第三方依赖。
"""
import json
import re
import struct
import zipfile
import zlib

MAX_BYTES = 8 * 1024 * 1024          # 8 MB 上限
MAX_TEXT = 6000                      # 注入模型的文本上限（字符）

TEXT_EXT = (".txt", ".md", ".markdown", ".csv", ".tsv", ".json",
            ".py", ".js", ".html", ".css", ".xml", ".yml", ".yaml", ".log", ".tex")


# ---------------------------------------------------------------- 解析入口
def extract(name, data):
    """按扩展名解析文件。返回 dict：
    {ok, kind, name, size, text, meta:[...], note}

    ok=False 时 note 说明为什么读不了（如实告知，不猜）。
    """
    size = len(data or b"")
    if size == 0:
        return _fail(name, size, "文件是空的")
    if size > MAX_BYTES:
        return _fail(name, size, "超过 8 MB 上限")

    low = (name or "").lower()
    ext = low[low.rfind("."):] if "." in low else ""
    try:
        if ext in TEXT_EXT:
            return _text_file(name, size, data)
        if ext == ".docx":
            return _docx(name, size, data)
        if ext == ".xlsx":
            return _xlsx(name, size, data)
        if ext == ".pdf":
            return _pdf(name, size, data)
        if ext in (".png", ".jpg", ".jpeg", ".gif", ".bmp", ".webp"):
            return _image(name, size, data)
        if ext in (".doc", ".xls", ".ppt"):
            return _fail(name, size, "旧版 Office 二进制格式读不了，"
                                    "请另存为 .docx / .xlsx 再传")
        if ext == ".zip" or ext == ".rar" or ext == ".7z":
            return _fail(name, size, "压缩包不支持，请解压后传里面的文档")
        return _fail(name, size, "不认识的文件类型（%s）" % (ext or "无扩展名"))
    except Exception as e:                                # noqa: BLE001
        return _fail(name, size, "解析出错：%s" % str(e)[:80])


def _ok(name, size, kind, text, meta=None, note=""):
    return {"ok": True, "kind": kind, "name": name, "size": size,
            "text": (text or "")[:MAX_TEXT], "meta": meta or [], "note": note}


def _fail(name, size, note):
    return {"ok": False, "kind": "unknown", "name": name, "size": size,
            "text": "", "meta": [], "note": note}


# ---------------------------------------------------------------- 纯文本类
def _text_file(name, size, data):
    for enc in ("utf-8", "gb18030", "utf-16"):
        try:
            text = data.decode(enc)
            break
        except (UnicodeDecodeError, LookupError):
            continue
    else:
        return _fail(name, size, "不是文本文件（编码识别失败）")
    lines = text.count("\n") + 1
    note = ""
    if len(text) > MAX_TEXT:
        note = "文件较长，已截取前 %d 字" % MAX_TEXT
    return _ok(name, size, ext_kind(name, "text"), text, ["共 %d 行" % lines], note)


def ext_kind(name, default):
    low = (name or "").lower()
    if low.endswith((".csv", ".tsv")):
        return "表格"
    if low.endswith(".json"):
        return "JSON"
    if low.endswith((".md", ".markdown")):
        return "Markdown"
    if low.endswith((".py", ".js", ".html", ".css", ".xml", ".yml", ".yaml")):
        return "代码/配置"
    return "文本" if default == "text" else default


# ---------------------------------------------------------------- docx
_WT = re.compile(r"<w:t(?:\s[^>]*)?>(.*?)</w:t>", re.S)
_WP = re.compile(r"</w:p>")


def _docx(name, size, data):
    with zipfile.ZipFile(__import__("io").BytesIO(data)) as z:
        xml = z.read("word/document.xml").decode("utf-8", "replace")
    # 段落级拼装：先按 </w:p> 切段，段内把所有 <w:t> 拼起来
    paras = []
    for seg in _WP.split(xml):
        runs = "".join(_WT.findall(seg))
        runs = runs.strip()
        if runs:
            paras.append(_xml_unescape(runs))
    if not paras:
        return _fail(name, size, "文档里没有可读文本（可能全是图片）")
    text = "\n".join(paras)
    note = "已截取前 %d 字" % MAX_TEXT if len(text) > MAX_TEXT else ""
    return _ok(name, size, "Word 文档", text,
               ["共 %d 段" % len(paras)], note)


def _xml_unescape(s):
    return (s.replace("&lt;", "<").replace("&gt;", ">").replace("&amp;", "&")
            .replace("&quot;", '"').replace("&apos;", "'"))


# ---------------------------------------------------------------- xlsx
_SS_T = re.compile(r"<t(?:\s[^>]*)?>(.*?)</t>", re.S)
_VAL = re.compile(r"<v>(.*?)</v>", re.S)


def _xlsx(name, size, data):
    with zipfile.ZipFile(__import__("io").BytesIO(data)) as z:
        shared = []
        if "xl/sharedStrings.xml" in z.namelist():
            ss = z.read("xl/sharedStrings.xml").decode("utf-8", "replace")
            shared = [_xml_unescape(m) for m in _SS_T.findall(ss)]
        sheets = sorted(n for n in z.namelist()
                        if re.match(r"xl/worksheets/sheet\d+\.xml$", n))
        if not sheets:
            return _fail(name, size, "工作簿里没有工作表")
        out_lines, total_rows = [], 0
        for sh in sheets[:3]:                      # 最多读前 3 张表
            xml = z.read(sh).decode("utf-8", "replace")
            rows = []
            for rm in re.finditer(r"<row[^>]*>(.*?)</row>", xml, re.S):
                cells = {}
                for cm in re.finditer(r"<c\b([^>]*)>(.*?)</c>", rm.group(1), re.S):
                    attrs, body = cm.group(1), cm.group(2)
                    am = re.search(r'r="([A-Z]+)(\d+)"', attrs)
                    if not am:
                        continue
                    ctype = (re.search(r't="(\w+)"', attrs) or [None, None])[1]
                    v = _VAL.findall(body)
                    val = v[0] if v else ""
                    if ctype == "s" and val:
                        i = int(val)
                        val = shared[i] if i < len(shared) else ""
                    elif ctype == "inlineStr":
                        val = "".join(_SS_T.findall(body))
                    col = am.group(1)
                    cells[_col_index(col)] = _xml_unescape(val)
                if cells:
                    width = max(cells) + 1
                    rows.append([cells.get(i, "") for i in range(width)])
            if rows:
                title = "工作表 %d" % (len(out_lines) + 1)
                out_lines.append("【%s】%d 行 × %d 列" % (title, len(rows), len(rows[0])))
                out_lines.extend(" | ".join(r) for r in rows[:60])   # 每表前 60 行
                total_rows += len(rows)
        if not out_lines:
            return _fail(name, size, "表格里没有数据")
        text = "\n".join(out_lines)
        note = "表格较大，已截取部分" if total_rows > 180 else ""
        return _ok(name, size, "Excel 表格", text,
                   ["共 %d 行（前 3 张工作表）" % total_rows], note)


def _col_index(letters):
    n = 0
    for ch in letters:
        n = n * 26 + (ord(ch) - 64)
    return n - 1


# ---------------------------------------------------------------- pdf（基础版：文本层）
def _pdf(name, size, data):
    n_pages = len(re.findall(rb"/Type\s*/Page[^s]", data))
    texts = []
    for m in re.finditer(rb"stream\r?\n(.*?)endstream", data, re.S):
        raw = m.group(1)
        try:
            content = zlib.decompress(raw)
        except Exception:                                  # noqa: BLE001 未压缩或损坏
            content = raw if raw[:1] in (b"(", b"<", b"B", b"T") else b""
        if b"BT" not in content and b"Tj" not in content:
            continue
        texts.append(content.decode("latin-1", "replace"))
    out = []
    for content in texts:
        for pm in re.finditer(r"BT(.*?)ET", content, re.S):
            buf = []
            for tj in re.finditer(r"\((?:[^()\\]|\\.)*\)\s*Tj|\[(?:[^\]]*)\]\s*TJ", pm.group(1)):
                for lit in re.findall(r"\(((?:[^()\\]|\\.)*)\)", tj.group(0)):
                    s = lit.replace("\\(", "(").replace("\\)", ")").replace("\\\\", "\\")
                    buf.append(s)
            if buf:
                out.append("".join(buf))
    text = "\n".join(out).strip()
    # 文本层空 / 中文全丢（CID 编码无 ToUnicode）都如实报
    if not text:
        return _fail(name, size, "读不出文本——多半是扫描件（图片型 PDF），"
                                "或用了无字体映射的编码")
    if n_pages:
        pass
    han = len(re.findall(r"[\u4e00-\u9fff]", text))
    if len(text) > 200 and han < len(text) * 0.05:
        return _fail(name, size, "文本层的中文字体没有映射表，提出来的全是乱码，读不了")
    return _ok(name, size, "PDF 文档", text,
               ["文本层提取（基础版，%s）" % ("约 %d 页" % n_pages if n_pages else "页数未知")],
               "已截取前 %d 字" % MAX_TEXT if len(text) > MAX_TEXT else "")


# ---------------------------------------------------------------- 图片（只报元数据，不装懂）
def _image(name, size, data):
    w = h = fmt = None
    try:
        if data[:8] == b"\x89PNG\r\n\x1a\n":
            fmt = "PNG"
            w, h = struct.unpack(">II", data[16:24])
        elif data[:2] == b"\xff\xd8":
            fmt = "JPEG"
            i = 2
            while i < len(data) - 9:
                if data[i] != 0xFF:
                    i += 1
                    continue
                marker = data[i + 1]
                if marker in (0xC0, 0xC1, 0xC2):
                    h, w = struct.unpack(">HH", data[i + 5:i + 9])
                    break
                seg = struct.unpack(">H", data[i + 2:i + 4])[0]
                i += 2 + seg
        elif data[:6] in (b"GIF87a", b"GIF89a"):
            fmt = "GIF"
            w, h = struct.unpack("<HH", data[6:10])
    except Exception:                                       # noqa: BLE001
        pass
    meta = ["%s，%s×%s 像素" % (fmt or "图片", w or "?", h or "?") if w
            else "图片（尺寸未读出）"]
    note = ("当前模型没有视觉能力，图片内容我看不了。"
            "如果是成绩单/课表截图，把文字复制出来发我，或者传对应的文档文件。")
    return _ok(name, size, "图片", "", meta, note)


# ---------------------------------------------------------------- 生成 docx
_DOC_CT = ("""<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">
<Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/>
<Default Extension="xml" ContentType="application/xml"/>
<Override PartName="/word/document.xml"
 ContentType="application/vnd.openxmlformats-officedocument.wordprocessingml.document.main+xml"/>
</Types>""")

_DOC_RELS = ("""<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">
<Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/officeDocument" Target="word/document.xml"/>
</Relationships>""")


def _w(t):
    return (t.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;"))


def make_docx(title, body):
    """把文本生成最小可用的 .docx（Word/WPS 都能开）。返回 bytes。"""
    paras = []
    paras.append('<w:p><w:pPr><w:rPr><w:b/><w:sz w:val="32"/></w:rPr></w:pPr>'
                 '<w:r><w:rPr><w:b/><w:sz w:val="32"/></w:rPr>'
                 '<w:t>%s</w:t></w:r></w:p>' % _w(title))
    for line in (body or "").splitlines():
        s = line.rstrip()
        if not s:
            continue
        paras.append('<w:p><w:r><w:t xml:space="preserve">%s</w:t></w:r></w:p>' % _w(s))
    document = ('<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
                '<w:document xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main">'
                '<w:body>%s</w:body></w:document>' % "".join(paras))
    import io
    buf = io.BytesIO()
    with zipfile.ZipFile(buf, "w", zipfile.ZIP_DEFLATED) as z:
        z.writestr("[Content_Types].xml", _DOC_CT)
        z.writestr("_rels/.rels", _DOC_RELS)
        z.writestr("word/document.xml", document)
    return buf.getvalue()


def make_txt(title, body):
    return ("%s\n%s\n\n%s\n" % (title, "=" * max(len(title.encode("gbk")) // 2, 8), body)
            ).encode("utf-8")
