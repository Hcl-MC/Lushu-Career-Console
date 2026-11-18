# -*- coding: utf-8 -*-
"""知识库访问层（画布 DATA-04 / DATA-05 / SUB-35-U2 / SUB-36-U3）

唯一事实来源是 SQLite 库 lu_shu_kb_v1.2.db。检索严格按 9 组口径（gov_group）：
- 先按分组限定允许的 doc_id 与表，**只在本分组检索，不许跨组借内容**（铁律 5）；
- 组内两路：kb_section 原文段落（U2 的 chunk 主来源）+ 结构化表行（事实字段）；
- 每条 chunk 带 doc_id / 文件名 / sec_id / 生效口径，供 U3 做「结论级」来源挂载。

库缺失 → 返回空 chunk，上层走 U4「现有资料未覆盖」。
"""
import os
import re
import sqlite3

import config
import fuzzy

_conn = None
_tables = None
_majors = None      # [major_name]
_colleges = None    # [(college_id, name)]
_docmap = None      # {doc_id: {...}}
_groups = None      # {group_code: {...}}

# 三专业课程级代码（maj_* 表的 major_id 口径）
_CODE2MAJOR = {"CS": "计算机应用技术", "SE": "软件技术", "VR": "虚拟现实技术应用"}
_MAJOR2CODE = {v: k for k, v in _CODE2MAJOR.items()}
# 别名表已迁到 fuzzy.ALIASES（更全，且带强弱分级）；这里保留国贸这类"库内没有"的映射，
# 命中后仍会被 `real in _majors` 挡掉，不会造出不存在的专业。
_ALIASES = {"国贸": "国际经济与贸易"}
_CN_SEM = {"一": 1, "二": 2, "三": 3, "四": 4, "五": 5, "六": 6,
           "1": 1, "2": 2, "3": 3, "4": 4, "5": 5, "6": 6}

# 学生说法 → 库内写法的检索扩展（只影响能不能搜到，不影响答案措辞）
# 例：库里写「3 个饭堂」，学生问「食堂」，不做扩展就检索不到，会误判成未覆盖。
_SYNONYMS = {
    "食堂": ["饭堂", "餐饮"],
    "饭堂": ["食堂", "餐饮"],
    "宿舍": ["公寓", "住宿"],
    "公寓": ["宿舍", "住宿"],
    "校园卡": ["饭卡", "一卡通"],
    "饭卡": ["校园卡"],
    "快递": ["收发", "邮寄"],
    "校医": ["医务室", "卫生所"],
    "挂科": ["补考", "重修"],
    "奖学金": ["奖助", "资助"],
    "助学贷款": ["贷款", "资助"],
    "专升本": ["专插本", "三二分段"],
    "专插本": ["专升本", "三二分段"],
    "实习": ["实训", "顶岗"],
    "工资": ["薪资", "薪酬"],
    "学费": ["收费", "费用"],
    "社团": ["学生组织", "协会"],
    "校区": ["校址", "地址"],
}

# 9 组 → 允许的 doc_id（与 gov_group.files 对应；D-区域 原文未入库，仅 idx_region 索引级）
GROUP_DOCS = {
    "A-概况": ["FACT"],
    "A-政务": ["FACT"],
    "A-生活": ["FACT"],
    "B-学院": ["MAJOR_CS", "MAJOR_SE", "MAJOR_VR", "ACTION", "FACT"],
    "C-政策": ["FACT"],
    "D-区域": ["ACTION", "REGION"],
    "E-赛事证书": ["MAJOR_CS", "MAJOR_SE", "MAJOR_VR", "ACTION"],
    "F-求职": ["ACTION"],
    "G-心理": ["SUPPORT"],
}

# 领域词表（画布 INDEX-08 + 9 组关键词）
_LEXICON = [
    "计算机应用技术", "软件技术", "虚拟现实技术应用", "虚拟现实", "电子商务", "跨境电商",
    "直播电商", "市场营销", "工商管理", "大数据与会计", "现代物流管理", "国际经济与贸易",
    "商务英语", "应用英语", "学前教育", "文秘", "护理", "健康管理", "康复治疗",
    "广告设计与制作", "视觉传达", "数字媒体", "播音", "中药学", "人工智能技术应用",
    "计算机网络技术", "数字媒体技术",
    "信息学院", "经济管理学院", "人文与教育学院", "卫生健康学院", "设计与传媒学院",
    "马克思主义学院", "华为", "ICT",
    "就业", "专插本", "专升本", "考编", "岗位", "薪资", "证书", "竞赛", "比赛",
    "课程", "学分", "学时", "实训", "实习", "简历", "面试", "三方协议", "试用期",
    "在读证明", "成绩单", "请假", "奖助学金", "助学贷款", "实习备案", "毕业", "盖章",
    "宿舍", "食堂", "报修", "校园卡", "快递", "社团", "招生", "心理", "辅导员",
    "学费", "住宿费", "资助", "奖学金", "绿色通道", "招生章程", "投档", "学考",
    "大湾区", "区域", "行情", "产业", "培养方案", "教学进程", "必修", "选修",
]

_STOP = {"什么", "怎么", "哪些", "多少", "可以", "这个", "那个", "我们", "学校", "请问",
         "一下", "哪个", "是否", "能不", "不能", "的话", "时候", "有没", "没有", "还是",
         "问题", "现在", "知道", "告诉", "我想", "帮我", "情况", "相关", "需要", "一般"}

# 噪声段：目录 / 使用说明 / 合并说明这类段落几乎命中任何查询，检索时必须排除
_NOISE_TITLE = ("目录", "目 录", "使用说明", "知识库", "颗粒度", "本文由", "资料来源", "版本说明")


# ---------------------------------------------------------------- 连接与元数据
def available():
    return os.path.exists(config.KB_DB_PATH)


def _get_conn():
    global _conn
    if _conn is None:
        _conn = sqlite3.connect("file:%s?mode=ro" % config.KB_DB_PATH, uri=True,
                                check_same_thread=False)   # Web 服务多线程复用同一只读连接
        _conn.row_factory = sqlite3.Row
    return _conn


def tables():
    global _tables
    if _tables is None:
        cur = _get_conn().execute(
            "SELECT name FROM sqlite_master WHERE type IN ('table','view') ORDER BY name")
        _tables = [r[0] for r in cur.fetchall()]
    return _tables


def _q(name):
    return '"' + name.replace('"', '""') + '"'


# gov_group.files 文本 → doc_id（分组挂载以库为准，不在代码里另写一套）
_FILE_MARKS = [
    ("学校官网", "FACT"),
    ("职业规划", "ACTION"),
    ("心理安全", "SUPPORT"),
    ("CS", "MAJOR_CS"),
    ("SE", "MAJOR_SE"),
    ("VR", "MAJOR_VR"),
    ("A_*", "REGION"),
]


def group_docs(group):
    """按 gov_group.files 解析该组允许的 doc_id（库缺失时退回内置表）。"""
    g = groups().get(group) or {}
    files = g.get("files") or ""
    dm = doc_map()
    docs = []
    for mark, doc in _FILE_MARKS:
        if mark in files and doc in dm and doc not in docs:
            docs.append(doc)
    return docs or (GROUP_DOCS.get(group) or [])


def doc_map():
    """gov_doc 注册表：doc_id → 文件名 / 生效口径 / 知识库变量。"""
    global _docmap
    if _docmap is None:
        _docmap = {}
        if available():
            try:
                for r in _get_conn().execute(
                        "SELECT doc_id, doc_name, file_name, kb_variable, effective_note "
                        "FROM gov_doc"):
                    _docmap[r["doc_id"]] = {
                        "name": r["doc_name"], "file": r["file_name"],
                        "var": r["kb_variable"], "effective": r["effective_note"]}
            except sqlite3.Error:
                pass
    return _docmap


def groups():
    """gov_group 9 行：group_code → {name, tables, files, var}。"""
    global _groups
    if _groups is None:
        _groups = {}
        if available():
            try:
                for r in _get_conn().execute(
                        "SELECT group_code, group_name, kb_variable, tables, files FROM gov_group"):
                    _groups[r["group_code"]] = {
                        "name": r["group_name"],
                        "var": r["kb_variable"],
                        "tables": [t.strip() for t in (r["tables"] or "").split(",") if t.strip()],
                        "files": r["files"]}
            except sqlite3.Error:
                pass
    return _groups


def major_names():
    """库内全部专业名（fact_major）。模糊层拿它当词典。"""
    global _majors
    if _majors is None and available():
        _majors = [r[0] for r in _get_conn().execute("SELECT major_name FROM fact_major")]
    return _majors or []


def detect_majors(text, fuzzy_ok=True):
    """句子里提到的库内专业。

    以前只做 `major_name in text` 精确子串，学生说「计网」「网技」「VR」全部抽不到，
    U1 记 missing=major，整条链路按「不知道问哪个专业」走，最后落「资料未覆盖」。
    现在全名之后接一层 fuzzy（别名 / 核心词 / 少字 / 错字）。

    fuzzy_ok=False 用于「判断一行字讲的是不是别的专业」这类场景（_off_scope）：
    那里宁可漏判，也不能因为模糊命中把本专业的内容删掉。
    """
    if not available():
        return []
    names = major_names()
    found = [m for m in names if m in text]
    for alias, real in _ALIASES.items():
        if alias in text and real in names and real not in found:
            found.append(real)
    if not found and fuzzy_ok:
        m, _score, _how = fuzzy.match_major(text, names)
        if m:
            found.append(m)
    return found


def major_row(major):
    """fact_major 里的一行（所属学院/学费/标签/备注）。

    没有培养方案册的专业（计算机网络技术、数字媒体技术、人工智能技术应用…）
    也一定有这一行——这是「库里有基本信息、没有细则」和「库里完全没有」的分界线。
    """
    if not available() or not major:
        return None
    try:
        return _get_conn().execute(
            "SELECT f.*, c.name AS college_name FROM fact_major f "
            "LEFT JOIN fact_college c ON f.college_id=c.college_id "
            "WHERE f.major_name=?", (major,)).fetchone()
    except sqlite3.Error:
        return None


def plan_doc(major):
    """该专业的培养方案册 doc_id；没有册返回 None。"""
    code = _MAJOR2CODE.get(major or "")
    return ("MAJOR_" + code) if code else None


def major_status(major):
    """专业在库里的覆盖层级：full（有培养方案册）/ basic_only（只有一行基本信息）/ unknown。"""
    if not major:
        return "unknown"
    if plan_doc(major):
        return "full"
    if major_row(major):
        return "basic_only"
    return "unknown"


# 学生的口语学院名 → 库内学院名。库里的学院叫「信息学院」，学生几乎都说
# 「计算机学院」；不映射就抽不到学院，整题会被误判成「没指定专业 → 未覆盖」。
_COLLEGE_ALIASES = {
    "信息学院": ("计算机学院", "计算机系", "计算机类", "计算机专业", "信息工程学院",
                 "信息工程系", "信息类", "IT学院", "it学院"),
    "经济管理学院": ("经管学院", "经管系", "财经学院", "经济管理系"),
    "人文与教育学院": ("人文学院", "教育学院", "人文系", "中文系"),
    "设计与传媒学院": ("设计学院", "传媒学院", "艺术设计学院", "设计系"),
    "卫生健康学院": ("医护学院", "卫生学院", "健康学院", "护理学院", "医学系"),
}


def detect_colleges(text):
    global _colleges
    if not available():
        return []
    if _colleges is None:
        _colleges = [(r["college_id"], r["name"]) for r in
                     _get_conn().execute("SELECT college_id, name FROM fact_college")]
    found = [name for _, name in _colleges if name in text]
    for real, aliases in _COLLEGE_ALIASES.items():
        if real in found:
            continue
        low = text.lower()
        if any(a.lower() in low for a in aliases):
            found.append(real)
    if "华为" in text or "ICT" in text.upper():
        found.append("华为ICT产业学院")
    return found


def college_of_major(major):
    if not available():
        return None
    row = _get_conn().execute(
        "SELECT c.name FROM fact_major f LEFT JOIN fact_college c ON f.college_id=c.college_id "
        "WHERE f.major_name=?", (major,)).fetchone()
    return row[0] if row and row[0] else None


def majors_of_college(college):
    """该学院下的专业清单。学生只说学院不说专业时，用它把范围对上，别当「没专业」。"""
    if not available() or not college:
        return []
    try:
        return [r[0] for r in _get_conn().execute(
            "SELECT f.major_name FROM fact_major f JOIN fact_college c "
            "ON f.college_id=c.college_id WHERE c.name=? ORDER BY f.major_name", (college,))]
    except sqlite3.Error:
        return []


def majors_with_code():
    """major_name → 三册代码（CS/SE/VR），无册返回 None。"""
    return dict(_MAJOR2CODE)


# ---------------------------------------------------------------- 文本工具
def _row_line(tbl, row, skip=(), val_max=200):
    parts = []
    for k in row.keys():
        v = row[k]
        if v in (None, "", "—") or k in skip:
            continue
        s = str(v)
        if len(s) > val_max:
            s = s[:val_max] + "…"
        parts.append("%s=%s" % (k, s))
    return "[%s] %s" % (tbl, " | ".join(parts))


def tokens(text):
    toks = [w for w in _LEXICON if w in text]
    for run in re.findall(r"[一-鿿]{2,}", text):
        toks.extend(run[i:i + 2] for i in range(len(run) - 1))
    toks.extend(re.findall(r"[A-Za-z0-9]{2,}", text))
    out = [t for t in dict.fromkeys(toks) if t not in _STOP][:20]
    extra = []
    for word, alts in _SYNONYMS.items():
        if word in text:
            extra.extend(alts)
    # 口语说法 → 库内写法：「计网」要能召回「计算机网络技术」的段落，
    # 否则一句「计网学什么」在库里零命中，被当成「没有这个专业的内容」。
    for term in fuzzy.expand_query(text):
        extra.append(term)
        for run in re.findall(r"[一-鿿]{2,}", term):
            extra.extend(run[i:i + 2] for i in range(len(run) - 1))
    if extra:
        out = list(dict.fromkeys(out + extra))[:30]
    return out


def _score(text, query_tokens, title=""):
    """按词长加权：长词（专业名/课程名）比二元滑窗更有区分度。"""
    s = 0
    for t in query_tokens:
        w = 2 if len(t) >= 3 else 1
        if t in title:
            s += 6 * w
        c = text.count(t)
        if c:
            s += min(c, 3) * w
    return s


# ---------------------------------------------------------------- U2 原文段落检索
def section_chunks(group, query, k=5, max_chars=650, docs=None):
    """在分组允许的 doc_id 内检索 kb_section 原文段落，返回 chunk 列表。"""
    if not available():
        return []
    docs = docs if docs is not None else group_docs(group)
    if not docs:
        return []
    qs = tokens(query)
    if not qs:
        return []
    placeholders = ",".join("?" * len(docs))
    rows = _get_conn().execute(
        "SELECT sec_id, doc_id, chapter_title, title, body, char_len FROM kb_section "
        "WHERE doc_id IN (%s)" % placeholders, docs).fetchall()
    scored = []
    for r in rows:
        body = r["body"] or ""
        title = (r["title"] or "") + (r["chapter_title"] or "")
        if any(n in title for n in _NOISE_TITLE) and r["char_len"] > 300:
            continue          # 目录/说明类段落直接排除，避免挤掉真段落
        sc = _score(body[:4000], qs, title)
        if sc > 0:
            scored.append((sc, r, body))
    scored.sort(key=lambda x: -x[0])
    out = []
    dm = doc_map()
    for sc, r, body in scored[:k]:
        d = dm.get(r["doc_id"], {})
        out.append({
            "kind": "section",
            "doc_id": r["doc_id"],
            "file": d.get("file", r["doc_id"]),
            "effective_from": d.get("effective", ""),
            "sec_id": r["sec_id"],
            "title": r["title"] or r["chapter_title"] or "",
            "text": body[:max_chars],
            "score": sc,
        })
    return out


# ---------------------------------------------------------------- U2 结构化表检索
def _semesters_of(text):
    m = re.search(r"第\s*([一二三四五六1-6])\s*学期", text)
    if m:
        return [_CN_SEM[m.group(1)]]
    return []


def table_chunks(group, query, ent=None, limit_rows=24):
    """在分组允许的表内做结构化直查（专业/学院/学期/路径/证书）。"""
    if not available():
        return []
    conn = _get_conn()
    g = groups().get(group) or {}
    allowed = set(g.get("tables") or [])
    ent = ent or {}
    picks = []          # [(tbl, sql, params)]

    majors = [ent["major"]] if ent.get("major") else detect_majors(query)
    colleges = detect_colleges(query)
    sems = [ent["semester"]] if ent.get("semester") else _semesters_of(query)
    q = query

    if "fact_major" in allowed or not allowed:
        for m in majors[:2]:
            picks.append(("fact_major",
                          "SELECT f.*, c.name AS college_name FROM fact_major f "
                          "LEFT JOIN fact_college c ON f.college_id=c.college_id "
                          "WHERE f.major_name=?", (m,)))
    if "v_coverage_matrix" in allowed:
        for m in majors[:2]:
            picks.append(("v_coverage_matrix",
                          "SELECT * FROM v_coverage_matrix WHERE major_name=?", (m,)))
    if "maj_path_coverage" in allowed:
        for m in majors[:2]:
            code = _MAJOR2CODE.get(m)
            if code:
                picks.append(("maj_path_coverage",
                              "SELECT * FROM maj_path_coverage WHERE major_id=?", (code,)))
    if "maj_semester_course" in allowed:
        for m in majors[:2]:
            code = _MAJOR2CODE.get(m)
            if code and sems:
                for s in sems[:2]:
                    picks.append(("maj_semester_course",
                                  "SELECT * FROM maj_semester_course WHERE major_id=? AND semester=?",
                                  (code, s)))
            elif code and any(w in q for w in ("课程", "学什么", "培养方案", "教学进程")):
                picks.append(("maj_semester_course",
                              "SELECT * FROM maj_semester_course WHERE major_id=? LIMIT 40", (code,)))
    if "maj_semester" in allowed and sems:
        for m in majors[:2]:
            code = _MAJOR2CODE.get(m)
            if code:
                for s in sems[:2]:
                    picks.append(("maj_semester",
                                  "SELECT * FROM maj_semester WHERE major_id=? AND semester=?",
                                  (code, s)))
    if "maj_certificate" in allowed and any(
            w in q for w in ("证书", "考证", "竞赛", "比赛", "赛事", "证")):
        for m in majors[:2]:
            code = _MAJOR2CODE.get(m)
            if code:
                picks.append(("maj_certificate", "SELECT * FROM maj_certificate WHERE major_id=?",
                              (code,)))
    if "maj_key_node" in allowed and any(
            w in q for w in ("证书", "考证", "竞赛", "比赛", "赛事", "节点", "学期")):
        for m in majors[:2]:
            code = _MAJOR2CODE.get(m)
            if code:
                picks.append(("maj_key_node", "SELECT * FROM maj_key_node WHERE major_id=? LIMIT 12",
                              (code,)))
    if "act_major_position" in allowed and any(
            w in q for w in ("岗位", "工作", "就业", "方向", "干什么", "能去", "做什么")):
        for m in majors[:2]:
            picks.append(("act_major_position",
                          "SELECT * FROM act_major_position WHERE major_name LIKE ?",
                          ("%" + m + "%",)))
    if "task_path" in allowed and any(
            w in q for w in ("就业", "专插本", "专升本", "考编", "三条路", "怎么选", "路径")):
        picks.append(("task_path", "SELECT * FROM task_path", ()))
    if allowed and ({"fact_college"} & allowed):
        for cname in colleges[:2]:
            if cname == "华为ICT产业学院":
                continue
            picks.append(("fact_college", "SELECT * FROM fact_college WHERE name=?", (cname,)))

    if not allowed:
        # 未登记分组时按关键词兜底
        picks = [("fact_faq", "SELECT * FROM fact_faq LIMIT 6", ())]

    out, seen = [], set()
    for tbl, sql, params in picks:
        if tbl not in tables():
            continue
        try:
            rows = conn.execute(sql, params).fetchall()
        except sqlite3.Error:
            continue
        for r in rows:
            line = _row_line(tbl, r, val_max=220)
            if line in seen:
                continue
            seen.add(line)
            doc_id = r["doc_id"] if "doc_id" in r.keys() and r["doc_id"] else None
            if not doc_id:
                doc_id = _guess_doc(group, tbl, r)
            d = doc_map().get(doc_id, {})
            out.append({
                "kind": "table",
                "doc_id": doc_id or "",
                "file": d.get("file", ""),
                "effective_from": d.get("effective", ""),
                "sec_id": _row_ref(tbl, r),
                "title": tbl,
                "text": line,
                "score": 10,
            })
            if len(out) >= limit_rows:
                return out
    return out


def _guess_doc(group, tbl, row):
    if tbl.startswith(("maj_", "act_", "v_roadmap")):
        if "major_id" in row.keys() and row["major_id"] in _CODE2MAJOR:
            return "MAJOR_" + row["major_id"]
        return "ACTION"
    if tbl.startswith("psy_"):
        return "SUPPORT"
    if tbl.startswith(("idx_",)):
        return "REGION"
    return "FACT"


def _row_ref(tbl, row):
    for k in ("sec_id", "course_id", "mp_id", "pos_id", "dept_id", "college_id",
              "major_id", "major_code", "entry_id", "node_id", "cert_id", "id"):
        if k in row.keys() and row[k] not in (None, ""):
            return "%s#%s" % (tbl, row[k])
    return tbl


def _docs_for(group, ent):
    """组内再按专业收窄 doc：点了专业就只查该专业册 + 职业规划册，避免跨专业串答案。"""
    base = group_docs(group)
    major = (ent or {}).get("major")
    code = _MAJOR2CODE.get(major) if major else None
    if major and group in ("B-学院", "E-赛事证书"):
        if not code:
            # 该专业没有独立册（计算机网络技术、数字媒体技术、人工智能技术应用、护理…）。
            # 以前这里直接返回空集，于是「有通用职业规划资料」被误判成「什么都没有」，
            # 学生拿到一句「现有资料未覆盖，建议向教学科研部确认」。
            # 退回 ACTION（职业规划册的岗位/证书/技能段，本来就是按岗位写、不绑单一专业），
            # 专业专属结论仍不给——上层会注明「该专业暂无独立册」。
            return [d for d in ("ACTION",) if d in base] or list(base)
        docs = ["MAJOR_" + code]
        if "ACTION" in base:
            docs.append("ACTION")
        if group == "B-学院" and "FACT" in base:
            docs.append("FACT")
        return docs
    # 没点专业但点了学院/产业学院（如「华为ICT产业学院怎么样」）：
    # 这类内容登记在学校概况（FACT）里，B-学院 组默认只挂专业册，不补 FACT 就永远查不到。
    if group == "B-学院" and (ent or {}).get("colleges"):
        docs = list(base)
        if "FACT" not in docs:
            docs.append("FACT")
        return docs
    return base


# ---------------------------------------------------------------- 结构化清单（学院/学校名单）
_INDUSTRY_RE = re.compile(
    r"([\u4e00-\u9fff]{2,10}\s*ICT\s*产业学院（[^）]{2,20}）|[\u4e00-\u9fff]{2,10}产业学院)")


def _industry_colleges():
    """从原文抽「产业学院」名称，不硬编码。"""
    if not available():
        return []
    try:
        rows = _get_conn().execute(
            "SELECT body FROM kb_section WHERE body LIKE '%产业学院%' LIMIT 8").fetchall()
    except sqlite3.Error:
        return []
    names = []
    for r in rows:
        for m in _INDUSTRY_RE.findall(r["body"] or ""):
            n = re.sub(r"\s+", " ", m).strip()
            if n and len(n) <= 40 and n not in names:
                names.append(n)
    return names[:2]


def roster_chunks(query, group=None):
    """学院/学校名单类问题：给结构化清单，避免原文段落漏掉「产业学院」。"""
    if not available() or not query or group != "A-概况":
        return []
    if not any(w in query for w in ("学院", "学校概况", "什么学校", "学校介绍", "几个")):
        return []
    conn = _get_conn()
    dm = doc_map().get("FACT", {})
    lines = []
    try:
        cols = [r[0] for r in conn.execute("SELECT name FROM fact_college ORDER BY college_id")]
    except sqlite3.Error:
        cols = []
    try:
        s = conn.execute("SELECT name, code, level, nature, run_type, supervisor, major_cnt "
                         "FROM fact_school").fetchone()
    except sqlite3.Error:
        s = None
    if s:
        lines.append("学校：%s（院校代码 %s）；%s、%s、%s；主管 %s；招生专业 %s 个" % (
            s["name"], s["code"], s["level"], s["nature"], s["run_type"],
            s["supervisor"], s["major_cnt"]))
    if cols:
        lines.append("二级学院 %d 个：%s" % (len(cols), "、".join(cols)))
    ind = _industry_colleges()
    if ind:
        lines.append("另设产业学院 %d 个：%s" % (len(ind), "、".join(ind)))
    if not lines:
        return []
    return [{
        "kind": "roster", "doc_id": "FACT",
        "file": dm.get("file", ""), "effective_from": dm.get("effective", ""),
        "sec_id": "fact_college#all", "title": "二级学院与产业学院名单",
        "text": "；".join(lines), "score": 99,
    }]


def chunks(group, query, ent=None, k=5):
    """U2 输出：分组内 chunk 列表（结构化清单 → 原文段落 → 表行）。"""
    out = roster_chunks(query, group)
    out += section_chunks(group, query, k=k, docs=_docs_for(group, ent))
    out += table_chunks(group, query, ent)
    if group == "D-区域":
        out += region_chunks(query)
    # 去重（同一 sec_id 只留一次）
    seen, uniq = set(), []
    for c in out:
        key = (c["kind"], c["sec_id"])
        if key in seen:
            continue
        seen.add(key)
        uniq.append(c)
    return uniq


def region_chunks(query):
    """D-区域兜底：该组原文未入库，只有 idx_region 的索引级条目。

    按画布 C7 口径只能给「标题 + 关键数字」，细分数字不许编。
    """
    if not available():
        return []
    qs = tokens(query)
    if not qs:
        return []
    try:
        rows = _get_conn().execute("SELECT * FROM idx_region").fetchall()
    except sqlite3.Error:
        return []
    scored = []
    for r in rows:
        hay = " ".join(str(r[k] or "") for k in
                       ("title", "topic", "category", "data_points", "source"))
        sc = _score(hay, qs)
        if sc > 0:
            scored.append((sc, r))
    scored.sort(key=lambda x: -x[0])
    out = []
    for sc, r in scored[:4]:
        text = "【索引级·原文未入库】%s｜主题：%s｜关键数字：%s" % (
            r["title"], r["topic"] or "—",
            r["data_points"] or "（索引级无细分数字，不能补写）")
        out.append({
            "kind": "region",
            "doc_id": "REGION",
            "file": r["file_name"] or "区域行情索引",
            "effective_from": r["effective_from"] or "",
            "sec_id": r["entry_id"],
            "title": r["title"] or "",
            "text": text,
            "score": sc,
        })
    return out


# 兼容旧接口：retrieve(question) → (片段文本, 来源表列表)
def retrieve(question, max_chars=3000):
    from groups import detect_group
    g = detect_group(question) or "B-学院"
    cs = chunks(g, question)
    text = "\n".join("[%s] %s" % (c["sec_id"], c["text"]) for c in cs)
    return text[:max_chars], sorted({c["sec_id"].split("#")[0] for c in cs})


def plan_chunks(major, start=1, semesters=6):
    """U7 专用证据包：该专业 1–6 学期的周结构、课程、证书、节点（供终审回查）。"""
    if not available():
        return []
    code = _MAJOR2CODE.get(major)
    if not code:
        return []
    conn = _get_conn()
    dm = doc_map()
    out = []
    doc_id = "MAJOR_" + code
    d = dm.get(doc_id, {})

    def add(tbl, rows, ref_key):
        for r in rows:
            out.append({"kind": "table", "doc_id": doc_id, "file": d.get("file", ""),
                        "effective_from": d.get("effective", ""),
                        "sec_id": "%s#%s" % (tbl, r[ref_key] if ref_key in r.keys() else tbl),
                        "title": tbl, "text": _row_line(tbl, r, val_max=200), "score": 9})

    add("maj_semester", conn.execute(
        "SELECT * FROM maj_semester WHERE major_id=? AND semester<=? ORDER BY semester",
        (code, semesters)).fetchall(), "semester")
    add("maj_semester_course", conn.execute(
        "SELECT * FROM maj_semester_course WHERE major_id=? AND semester<=? "
        "ORDER BY semester, id", (code, semesters)).fetchall(), "course_id")
    add("maj_certificate", conn.execute(
        "SELECT * FROM maj_certificate WHERE major_id=? ORDER BY seq", (code,)).fetchall(),
        "cert_id")
    add("maj_key_node", conn.execute(
        "SELECT * FROM maj_key_node WHERE major_id=? ORDER BY semester", (code,)).fetchall(),
        "id")
    return out


def major_facts(major):
    """该专业在库里真实可答的内容，供多轮对话推进（接着说 / 只报了专业）使用。

    全部字段直读 maj_* 表，不做推断；读不到的项留空，由调用方写「未覆盖」。
    """
    code = _MAJOR2CODE.get(major)
    if not available() or not code:
        return None
    conn = _get_conn()
    d = doc_map().get("MAJOR_" + code, {})
    f = {"major": major, "code": code,
         "source": {"file": d.get("file", ""), "effective_from": d.get("effective", "")},
         "jobs": [], "certs": [], "courses": {}, "paths": [], "semesters": []}
    try:
        for r in conn.execute(
                "SELECT position_group, job_category FROM maj_career_orientation "
                "WHERE major_id=? ORDER BY id", (code,)):
            if r["job_category"]:
                f["jobs"].append((r["position_group"] or "", r["job_category"]))
        for r in conn.execute(
                "SELECT cert_name, issuer, cert_level FROM maj_certificate "
                "WHERE major_id=? ORDER BY seq", (code,)):
            if r["cert_name"]:
                f["certs"].append((r["cert_name"], r["issuer"] or "", r["cert_level"] or ""))
        for r in conn.execute(
                "SELECT semester, course_name, module, credit, hours FROM maj_semester_course "
                "WHERE major_id=? ORDER BY semester, id", (code,)):
            f["courses"].setdefault(int(r["semester"] or 0), []).append(
                (r["course_name"], r["credit"], r["hours"], r["module"] or ""))
        for r in conn.execute(
                "SELECT path, coverage, note FROM maj_path_coverage WHERE major_id=? "
                "ORDER BY path_code", (code,)):
            f["paths"].append((r["path"], r["coverage"], r["note"] or ""))
        for r in conn.execute(
                "SELECT semester, credit_sum, weeks_total FROM maj_semester "
                "WHERE major_id=? ORDER BY semester", (code,)):
            f["semesters"].append((int(r["semester"] or 0), r["credit_sum"], r["weeks_total"]))
    except sqlite3.Error:
        pass
    return f


def doc_registry_text():
    """文档注册表（DATA-33-DOC）：标注来源只能用这里的文件名与生效口径。"""
    if not available() or not doc_map():
        return ""
    lines = ["%s → 〔%s〕（%s）" % (k, v["file"], v["effective"]) for k, v in doc_map().items()]
    return ("【文档注册表 gov_doc】chunk 行尾的 doc_id 对应来源文件如下，"
            "标注来源时只能用这里的文件名与生效口径：\n" + "\n".join(lines))


def status_note():
    if available():
        return "知识库已挂载：%s（表/视图 %d 张，原文分节 %d 段）" % (
            os.path.basename(config.KB_DB_PATH), len(tables()), _section_count())
    return ("知识库未挂载：未找到 kb/lu_shu_kb_v1.2.db。"
            "按铁律，所有事实性问题只能答「现有资料未覆盖」。")


def _section_count():
    try:
        return _get_conn().execute("SELECT COUNT(*) FROM kb_section").fetchone()[0]
    except sqlite3.Error:
        return 0


def capability_list():
    """「你能干什么」的话术：能力项逐条取自 gov_group.group_name，不自创范围。

    group_name 里的括号是内部注解（如「（索引级 8 条）」），对学生无意义，展示时去掉。
    """
    items = []
    if available():
        try:
            for r in _get_conn().execute(
                    "SELECT group_name FROM gov_group ORDER BY group_code"):
                name = (r["group_name"] or "").strip()
                name = re.sub(r"[（(][^）)]*[）)]", "", name).strip()
                if name and name not in items:
                    items.append(name)
        except sqlite3.Error:
            items = []
    if not items:
        return ""
    head = "我能回答这几类，都只答本校资料里已有的部分："
    body = "；".join(items)
    tail = ("。保证不了录取和薪资，资料没有的我会直接说未覆盖。"
            "告诉我专业和年级，我就能直接开始。")
    return head + body + tail
