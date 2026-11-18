# -*- coding: utf-8 -*-
"""路书 · 知识库只读查询层（给工作台前端用）

只做三件事：读、拼、返回。不写库、不生成内容、不臆造字段。
所有字段都能在 lu_shu_kb_v1.2.db 里找到出处；没有的字段返回 None，
让前端显示「现有资料未覆盖」，而不是补一个看起来合理的数。
"""
import os
import re
import sqlite3

import config
import fuzzy

DB_PATH = config.KB_DB_PATH

# 文档 → 展示用的分组标签（分组本身来自 gov_group，这里只做归类说明）
DOC_GROUP = {
    "FACT": "A 学校概况 · C 政策",
    "ACTION": "F 求职 · B 岗位",
    "MAJOR_SE": "B 学院专业（软件技术）",
    "MAJOR_CS": "B 学院专业（计算机应用技术）",
    "MAJOR_VR": "B 学院专业（虚拟现实技术应用）",
    "SUPPORT": "G 心理安全",
    "REGION": "D 区域行情（仅索引级）",
}

BODY_CAP = 6000  # 单节正文上限，避免一次返回几十万字


def _conn():
    conn = sqlite3.connect(DB_PATH)
    conn.row_factory = sqlite3.Row
    return conn


def _rows(conn, sql, args=()):
    return [dict(r) for r in conn.execute(sql, args)]


# ------------------------------------------------------------------ 概览
def overview():
    conn = _conn()
    try:
        docs = _rows(conn, "select doc_id, doc_name, layer_code, char_len, section_cnt, "
                           "doc_version, effective_note from gov_doc order by doc_id")
        total_sec = conn.execute("select count(*) from kb_section").fetchone()[0]
        total_chars = conn.execute("select coalesce(sum(char_len),0) from kb_section").fetchone()[0]
        tables = conn.execute("select count(*) from sqlite_master "
                              "where type in ('table','view') and name not like 'kb_search%' "
                              "and name not like 'sqlite_%'").fetchone()[0]
        groups = _rows(conn, "select group_code, group_name, files, tables from gov_group")
    finally:
        conn.close()
    for d in docs:
        d["group"] = DOC_GROUP.get(d["doc_id"], "")
    return {
        "docs": len(docs),
        "sections": total_sec,
        "chars": total_chars,
        "tables": tables,
        "groups": groups,
        "doc_list": docs,
    }


# ------------------------------------------------------------------ 文档
def docs():
    conn = _conn()
    try:
        rows = _rows(conn, """
            select d.doc_id, d.doc_name, d.layer_code, d.char_len, d.section_cnt,
                   d.doc_version, d.compiled_date, d.effective_note
            from gov_doc d order by d.doc_id""")
        for r in rows:
            r["group"] = DOC_GROUP.get(r["doc_id"], "")
            # 章节标题按出现顺序去重（SQLite 的 distinct + order by 组合会报错）
            seen, chs = set(), []
            for x in _rows(conn, "select chapter_no, chapter_title from kb_section "
                                 "where doc_id=? order by chapter_no", (r["doc_id"],)):
                key = x["chapter_title"]
                if key in seen:
                    continue
                seen.add(key)
                chs.append(key)
            r["chapters"] = chs
    finally:
        conn.close()
    return rows


def doc(doc_id):
    conn = _conn()
    try:
        meta = _rows(conn, "select doc_id, doc_name, layer_code, char_len, section_cnt, "
                           "doc_version, compiled_date, effective_note, note, file_name "
                           "from gov_doc where doc_id=?", (doc_id,))
        if not meta:
            return None
        secs = _rows(conn, """
            select sec_id, chapter_no, chapter_title, sec_no, title, level, char_len,
                   substr(body, 1, ?) as body
            from kb_section where doc_id=? order by chapter_no, sec_no, sec_id""",
                     (BODY_CAP, doc_id))
    finally:
        conn.close()
    for s in secs:
        s["truncated"] = (s["char_len"] or 0) > BODY_CAP
        s["body"] = _clean_md(s["body"] or "")
    m = meta[0]
    m["group"] = DOC_GROUP.get(doc_id, "")
    return {"meta": m, "sections": secs}


def _clean_md(text):
    """把 markdown 里对阅读干扰最大的符号压掉，但保留换行与列表序号。"""
    text = text.replace("\r\n", "\n")
    text = re.sub(r"^#{1,6}\s*", "", text, flags=re.M)
    text = text.replace("**", "").replace("`", "")
    text = re.sub(r"^\s*>\s?", "", text, flags=re.M)
    text = re.sub(r"\n{3,}", "\n\n", text)
    return text.strip()


# ------------------------------------------------------------------ 搜索
def _search_kw(kw, limit=30):
    """精确串检索（原文 / 标题 / 章名）。"""
    like = "%" + kw + "%"
    conn = _conn()
    try:
        rows = _rows(conn, """
            select sec_id, doc_id, chapter_no, chapter_title, title, char_len, body
            from kb_section
            where body like ? or title like ? or chapter_title like ?
            limit ?""", (like, like, like, limit))
    finally:
        conn.close()
    out = []
    for r in rows:
        body = r["body"] or ""
        pos = body.find(kw)
        if pos < 0:
            snippet = body[:90]
        else:
            start = max(0, pos - 40)
            snippet = ("…" if start else "") + body[start:pos + len(kw) + 60].replace("\n", " ") + "…"
        out.append({
            "sec_id": r["sec_id"],
            "doc_id": r["doc_id"],
            "doc_name": _doc_name(r["doc_id"]),
            "chapter": r["chapter_title"],
            "title": r["title"],
            "snippet": snippet.strip(),
            "chars": r["char_len"],
            "hit": kw,
        })
    return out


def _fuzzy_terms(kw):
    """搜索词的口语扩展：「计网」→「计算机网络技术」、「食堂」→「饭堂」。"""
    terms = []
    try:
        terms.extend(fuzzy.expand_query(kw))
    except Exception:                                   # noqa: BLE001
        pass
    try:
        import kb as _kb                            # noqa: PLC0415  同义词表复用一份
        for word, alts in _kb._SYNONYMS.items():
            if word in (kw or ""):
                terms.extend(alts)
    except Exception:                                   # noqa: BLE001
        pass
    for part in re.split(r"[\s,，、;；]+", kw or ""):
        if len(part) >= 2 and part != kw:
            terms.append(part)
    return list(dict.fromkeys(t for t in terms if t and t != kw))


def search(keyword, limit=30):
    kw = (keyword or "").strip()
    if len(kw) < 2:
        return []
    out = _search_kw(kw, limit)
    if out:
        return out
    # 精确串零命中时按口语扩展再搜一次：学生搜「计网」，库里写的是「计算机网络技术」，
    # 原来直接返回空，看起来像"知识库里没有"——其实是没有。
    for alt in _fuzzy_terms(kw):
        out = _search_kw(alt, limit)
        if out:
            for r in out:
                r["matched_as"] = alt      # 前端可显示「按 XX 找到」
            return out
    return []


_DOC_NAMES = {}


def _doc_name(doc_id):
    if not _DOC_NAMES:
        conn = _conn()
        try:
            for r in conn.execute("select doc_id, doc_name from gov_doc"):
                _DOC_NAMES[r["doc_id"]] = r["doc_name"]
        finally:
            conn.close()
    return _DOC_NAMES.get(doc_id, doc_id)


# ------------------------------------------------------------------ 表目录
GROUP_TABLE_MAP = {
    "A-概况": ["fact_school", "fact_college", "fact_major", "fact_motto", "fact_feature",
               "fact_key_program", "fact_training_direction"],
    "A-政务": ["fact_department", "fact_contact", "fact_faq", "fact_admission_rule", "fact_leader"],
    "A-生活": ["fact_living", "fact_transport"],
    "B-学院": ["maj_major", "maj_course", "maj_semester", "maj_semester_course",
               "maj_certificate", "maj_key_node", "act_position", "act_position_skill",
               "act_position_cert", "act_position_major", "act_salary_stat"],
    "C-政策": ["fact_tuition", "fact_admission_channel", "fact_financial_aid",
               "fact_articulation", "fact_class_type"],
    "D-区域": ["idx_region", "idx_entry"],
    "E-赛事证书": ["maj_event"],
    "F-求职": ["act_guide", "act_guide_item", "act_rights_rule"],
    "G-心理": ["psy_topic", "psy_self_check_dim"],
}


def tables():
    conn = _conn()
    try:
        names = [r[0] for r in conn.execute(
            "select name from sqlite_master where type in ('table','view') "
            "and name not like 'kb_search%' and name not like 'sqlite_%' order by name")]
        counts = {}
        for n in names:
            try:
                counts[n] = conn.execute('select count(*) from "%s"' % n).fetchone()[0]
            except Exception:
                counts[n] = None
    finally:
        conn.close()
    mapped = {}
    for g, ts in GROUP_TABLE_MAP.items():
        mapped[g] = [{"name": t, "rows": counts.get(t)} for t in ts if t in counts]
    rest = [{"name": n, "rows": counts.get(n)} for n in names
            if n not in {t for ts in GROUP_TABLE_MAP.values() for t in ts}]
    return {"groups": mapped, "others": rest, "total": len(names)}


# ------------------------------------------------------------------ 岗位
_SALARY_KEYS = [
    ("质检", "质量管理/测试员"), ("质量管理", "质量管理/测试员"), ("检测", "检测员"),
    ("电工", "电工"), ("焊工", "焊工"), ("模具", "模具工"), ("钳工", "钳工"),
    ("数控", "CNC/数控操作"), ("叉车", "叉车工"), ("包装", "包装工"), ("组装", "组装工"),
    ("印刷", "印刷操作工"), ("注塑", "注塑工"), ("电镀", "电镀工"), ("油漆", "油漆工"),
    ("维修", "机械维修/保养员"), ("生产技术", "生产技术员"), ("磨工", "磨工"),
]


def _salary_for(conn, pos_name):
    rows = _rows(conn, "select * from act_salary_stat")
    for kw, job in _SALARY_KEYS:
        if kw in pos_name:
            for r in rows:
                if r["job_name"] == job:
                    return r
    for r in rows:
        if r["job_name"] and (r["job_name"] in pos_name or pos_name in r["job_name"]):
            return r
    return None


def careers(major=None):
    conn = _conn()
    try:
        positions = _rows(conn, "select * from act_position order by pos_id")
        skills = _rows(conn, "select pos_id, seq, skill, note from act_position_skill order by pos_id, seq")
        certs = _rows(conn, "select pos_id, cert, mandatory, note from act_position_cert order by pos_id")
        pmap = _rows(conn, "select pos_id, major_name from act_position_major")
        coverage = _rows(conn, "select major_id, path, coverage, note from maj_path_coverage")
        majors = _rows(conn, "select major_id, name from maj_major")
        out = []
        for p in positions:
            p["skills"] = [{"seq": s["seq"], "skill": s["skill"], "note": s["note"]}
                           for s in skills if s["pos_id"] == p["pos_id"]]
            p["certs"] = [{"cert": c["cert"], "mandatory": bool(c["mandatory"]), "note": c["note"]}
                          for c in certs if c["pos_id"] == p["pos_id"]]
            p["majors"] = [m["major_name"] for m in pmap if m["pos_id"] == p["pos_id"]]
            p["salary"] = _salary_for(conn, p["name"] or "")
            out.append(p)
    finally:
        conn.close()
    if major:
        out = [p for p in out if major in (p.get("majors") or [])]
    return {"positions": out, "coverage": coverage, "majors": majors}


# ------------------------------------------------------------------ 培养方案
def major_plan(major_id):
    conn = _conn()
    try:
        meta = _rows(conn, "select * from maj_major where major_id=?", (major_id,))
        if not meta:
            return None
        semesters = _rows(conn, "select * from maj_semester where major_id=? order by semester", (major_id,))
        courses = _rows(conn, "select semester, course_name, module, schedule, credit, hours, assessment "
                              "from maj_semester_course where major_id=? order by semester, id", (major_id,))
        certs = _rows(conn, "select seq, cert_name, issuer, cert_level, note from maj_certificate "
                            "where major_id=? order by seq", (major_id,))
        nodes = _rows(conn, "select node_type, semester, detail from maj_key_node "
                            "where major_id=? order by semester, node_type", (major_id,))
        coverage = _rows(conn, "select path, coverage, note from maj_path_coverage where major_id=?", (major_id,))
        positions = _rows(conn, """
            select p.pos_id, p.name, m.major_name from act_position p
            join act_position_major m on m.pos_id = p.pos_id
            where m.major_name = (select name from maj_major where major_id=?)""", (major_id,))
    finally:
        conn.close()
    by_sem = {}
    for c in courses:
        by_sem.setdefault(c["semester"], []).append(c)
    for s in semesters:
        s["courses"] = by_sem.get(s["semester"], [])
        s["nodes"] = [n for n in nodes if n["semester"] == s["semester"]]
    return {
        "meta": meta[0],
        "semesters": semesters,
        "certs": certs,
        "coverage": coverage,
        "positions": positions,
    }


def majors():
    conn = _conn()
    try:
        return _rows(conn, "select major_id, name, major_code, duration, grad_credit, grad_hours, cert_req from maj_major")
    finally:
        conn.close()


# ------------------------------------------------------------------ 求职指南
def guides():
    conn = _conn()
    try:
        gs = _rows(conn, "select guide_id, section_no, chapter, title, red_line from act_guide order by guide_id")
        items = _rows(conn, "select guide_id, seq, item from act_guide_item order by guide_id, seq")
        rights = _rows(conn, "select * from act_rights_rule") if _has(conn, "act_rights_rule") else []
    finally:
        conn.close()
    for g in gs:
        g["items"] = [{"seq": i["seq"], "item": i["item"]} for i in items if i["guide_id"] == g["guide_id"]]
    return {"guides": gs, "rights": rights}


def _has(conn, table):
    return conn.execute("select 1 from sqlite_master where type='table' and name=?", (table,)).fetchone() is not None
