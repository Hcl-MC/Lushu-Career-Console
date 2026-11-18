# -*- coding: utf-8 -*-
"""U3 来源挂载（画布 SUB-36-U3）

in:  {claims[], chunks[]}
out: {claims[{text, verified, src, sec_id, effective_from}], unsourced[]}
fail: 全部 unsourced → E_UNSOURCED → U4

粒度是**结论级**：一个 claim 一个来源，不是整段一个来源——终审按 claim 回查。
不得「就近挂一个来源」：一条对不上就标 unsourced。
"""
import re

# 可核事实的强特征：数字、日期、金额、电话、专业名/课程名类词
_NUM_RE = re.compile(r"\d")
_DATE_RE = re.compile(r"\d{4}\s*[-年/.]\s*\d{1,2}|\d{1,2}\s*月|\d{1,2}\s*日|第\s*[一二三四五六1-6]\s*学期")
_PHONE_RE = re.compile(r"0\d{2,3}[-－]\d{7,8}|1\d{10}|110|120")

# 这些前缀的行是建议/动作，不是事实断言，不参与来源核验
_ADVICE_PREFIX = ("下一步", "建议", "今天", "可以", "行动", "- [ ]", "①", "②")

# 出现这些词说明本条已明确「未覆盖」，不是事实断言
_NOT_COVERED = ("未覆盖", "未收录", "查询不到")

# 具体机构/课程专名（只认后缀明确的，避免「专业」这类泛词误判）
_ORG_RE = re.compile(r"[\u4e00-\u9fffA-Za-z]{2,12}(学院|课程|基地|中心|办公室|工作室)")


def split_claims(text):
    """把答案拆成结论级 claim（按句 / 换行 / 要点编号）。

    只用于核验事实，所以「来源：…」「以上信息来自…」这类行一律跳过：
    来源必须由 U3 按 chunk 回查得出，采信模型自报的文件名等于让模型自己给自己作证。
    """
    lines = []
    for raw in text.splitlines():
        s = raw.strip()
        if not s:
            continue
        if re.match(r"^(来源|以上信息来自)", s):
            continue
        # 去掉「结论：」「要点：」「1.」这类标记，保留正文
        s = re.sub(r"^(结论|要点|下一步|动作)[:：]\s*", "", s)
        s = re.sub(r"^\d+[.、)]\s*", "", s)
        s = re.sub(r"^[-*·]\s*", "", s)
        if not s:
            continue
        for part in re.split(r"[。；;]", s):
            p = part.strip(" ，,、")
            if len(p) >= 6:
                lines.append(p)
    return lines


def is_factual(claim):
    """是否属于「可核事实」：有数字/日期/电话，或含具体专名（课程名、来源文件、部门）。"""
    if any(w in claim for w in _NOT_COVERED):
        return False
    if "（type:" in claim or "(type:" in claim:
        return True                      # U7 清单里的课程/证书任务，必须逐条可回查
    if any(claim.startswith(p) or claim.startswith("-" + p) for p in _ADVICE_PREFIX):
        # 建议句里若带数字（如「110」）仍要核
        if not (_DATE_RE.search(claim) or _PHONE_RE.search(claim)):
            return False
    if _DATE_RE.search(claim) or _PHONE_RE.search(claim):
        return True
    if re.search(r"《[^》]+》", claim):
        return True
    if re.search(r"[〔【][^〕】]+[〕】]", claim):
        return True
    if _NUM_RE.search(claim) and re.search(r"个|门|元|字|人|周|学分|学时|%|届|名", claim):
        return True
    return False


def _claim_tokens(claim):
    # 去掉「（type: ...）」这类格式标记，按剩余正文取特征
    body = re.sub(r"[（(]type:[^）)]*[）)]", "", claim)
    toks = re.findall(r"[一-鿿]{2,}", body)
    out = []
    for run in toks:
        if len(run) <= 4:
            out.append(run)
        else:
            out.extend(run[i:i + 3] for i in range(0, len(run) - 2, 2))
    out.extend(_DATE_RE.findall(claim))
    out.extend(_PHONE_RE.findall(claim))
    out.extend(re.findall(r"\d+", claim))
    return [t for t in dict.fromkeys(out) if len(t) >= 2]


def _num_hit(claim, body):
    """数字命中：学期号、周数、学分这类，库里的行是 semester=3/weeks_total=20.0 形式。"""
    nums = [n for n in re.findall(r"\d+(?:\.\d+)?", claim) if n not in ("110", "120")]
    if not nums:
        return 0
    return sum(1 for n in nums if n in body)


def _match(claim, chunks):
    """给单条 claim 找最匹配的 chunk。
    命中口径：≥2 个特征词，或 1 个特征词 + 数字对上，或日期/号码对上。"""
    toks = _claim_tokens(claim)
    if not toks:
        return None
    best, best_score = None, 0
    for c in chunks:
        body = c.get("text", "")
        hit = sum(1 for t in toks if t in body)
        nh = _num_hit(claim, body)
        strong = bool(_DATE_RE.search(claim) and _DATE_RE.search(body)) or \
                 any(p in body for p in _PHONE_RE.findall(claim))
        score = hit * 2 + nh
        ok = hit >= 2 or (hit >= 1 and nh >= 1) or (strong and hit >= 1) or nh >= 2
        if ok and score > best_score:
            best, best_score = c, score
    return best


def mount(answer, chunks):
    """返回 {claims:[{text, verified, src, sec_id, effective_from}], unsourced:[...]}"""
    claims = split_claims(answer)
    out = []
    unsourced = []
    for c in claims:
        if not is_factual(c):
            out.append({"text": c, "verified": None, "src": None,
                        "sec_id": None, "effective_from": None})
            continue
        hit = _match(c, chunks)
        if hit:
            out.append({"text": c, "verified": True, "src": hit.get("file", ""),
                        "sec_id": hit.get("sec_id", ""),
                        "effective_from": hit.get("effective_from", "")})
        else:
            out.append({"text": c, "verified": False, "src": None,
                        "sec_id": None, "effective_from": None})
            unsourced.append(c)
    return {"claims": out, "unsourced": unsourced}


def mount_plan(answer, chunks):
    """U7 清单专用：按「学期号 / 课程名 / 证书名」精确回查对应表行，不做模糊匹配。"""
    def find(pattern):
        for c in chunks:
            if pattern in c.get("text", ""):
                return c
        return None

    def mark(text, hit):
        if hit:
            return {"text": text, "verified": True, "src": hit.get("file", ""),
                    "sec_id": hit.get("sec_id", ""),
                    "effective_from": hit.get("effective_from", "")}
        return {"text": text, "verified": False, "src": None,
                "sec_id": None, "effective_from": None}

    out, unsourced = [], []
    for c in split_claims(answer):
        sem = re.search(r"第\s*(\d)\s*学期", c)
        task = re.search(r"(?:\[?\s*\]?)\s*(.+?)（type:\s*(课程|竞赛或证书)）", c)
        hit = None
        if sem:
            hit = find("semester=%s" % sem.group(1))
        elif task:
            name = task.group(1).strip()
            hit = (find("course_name=%s" % name) or find("cert_name=%s" % name)
                   or find("detail=%s" % name) or find("name=%s" % name))
        elif not is_factual(c):
            # 目标/下一步/已标未覆盖的句子不是事实断言，不参与核验
            out.append({"text": c, "verified": None, "src": None,
                        "sec_id": None, "effective_from": None})
            continue
        else:
            hit = _match(c, chunks)
        rec = mark(c, hit)
        out.append(rec)
        if rec["verified"] is False:
            unsourced.append(c)
    return {"claims": out, "unsourced": unsourced}


def verdict_of(mounted):
    """三档：pass 全部有据 / fix 部分无据 / block 全无据且确有事实断言。"""
    factual = [c for c in mounted["claims"] if c["verified"] is not None]
    if not factual:
        return "pass"
    bad = [c for c in factual if not c["verified"]]
    if not bad:
        return "pass"
    if len(bad) == len(factual):
        return "block"
    return "fix"


def distinct_sources(mounted):
    seen, out = set(), []
    for c in mounted["claims"]:
        if c["verified"] and c["src"] and c["src"] not in seen:
            seen.add(c["src"])
            out.append({"file": c["src"], "sec_id": c["sec_id"],
                        "effective_from": c["effective_from"]})
    return out
