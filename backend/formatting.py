# -*- coding: utf-8 -*-
"""U5 四段格式化（SUB-38）+ U7 分学期清单（SUB-40）

U5 只做**截断与排序**：不扩写、不润色、不补事实。
固定结构：结论 / 要点（≤3） / 下一步 / 来源
字数上限：学校侧 ≤150 ｜ 生活 ≤120 ｜ 学院 ≤200 ｜ 职业规划 ≤250
U7：按学期成块，字段固定；课程名必须取自 maj_semester_course。
"""
import re

import kb

LIMITS = {
    "AGENT-60-OFFICIAL": 150,
    "AGENT-61-AFFAIR": 150,
    "AGENT-62-LIFE": 120,
    "AGENT-58-COUNSEL": 900,   # v1.5：职业方向 5 层结构化回答不压成一句话
    "AGENT-63-COL-XX": 200,
    "AGENT-64-COL-JG": 200,
    "AGENT-65-COL-RW": 200,
    "AGENT-66-COL-WJ": 200,
    "AGENT-67-COL-SJ": 200,
    "AGENT-68-COL-ICT": 200,
}
DEFAULT_LIMIT = 200

# v1.5：新增分层结构化段名，避免 5 层内容被 parse() 误并进「结论」
_SECTION_RE = re.compile(
    r"^(结论|要点|下一步|来源|就业方向|岗位技能|相关证书|学习路径|"
    r"第一步|信息来源|时效提示|还可以接着问|这门课怎么学)\s*[:：]?\s*", re.M)


def limit_of(agent):
    return LIMITS.get(agent or "", DEFAULT_LIMIT)


def _split_points(s):
    """把「1. A 2. B 3. C」这类单行多要点拆成列表并去掉编号。"""
    parts = re.split(r"\s*(?=\d+[.、)])", s)
    out = []
    for p in parts:
        p = re.sub(r"^(\d+[.、)]|[-*·])\s*", "", p).strip(" ；;，,")
        if p:
            out.append(p)
    return out or [s.strip()]


def char_count(text):
    """中文字数（不含空白与 markdown 标记）。"""
    t = re.sub(r"[#*`>\-\s]", "", text or "")
    return len(t)


# v1.5 分层结构化段名：单独存放，绝不并进「结论」（否则 5 层内容会被压成一段）
_V15_SECTIONS = ("就业方向", "岗位技能", "相关证书", "学习路径", "第一步",
                 "信息来源", "时效提示", "还可以接着问", "这门课怎么学")


def parse(text):
    """把模型输出拆成四段（v1.5 另存分层段）。缺失段留空。"""
    out = {"结论": "", "要点": [], "下一步": "", "来源": "", "分层": [], "raw": text}
    lines = (text or "").splitlines()
    cur = None
    for raw in lines:
        line = raw.strip()
        if not line:
            continue
        m = _SECTION_RE.match(line)
        if m:
            cur = m.group(1)
            rest = line[m.end():].strip()
            if cur in _V15_SECTIONS:
                out["分层"].append(line)
            elif cur == "要点":
                if rest:
                    out["要点"].extend(_split_points(rest))
            elif cur == "来源":
                out["来源"] = rest
            else:
                out[cur] = (out[cur] + " " + rest).strip() if out[cur] else rest
            continue
        if cur in _V15_SECTIONS:
            out["分层"].append(line)
        elif cur == "要点":
            item = re.sub(r"^(\d+[.、)]|[-*·])\s*", "", line).strip()
            if item:
                out["要点"].extend(_split_points(item))
        elif cur in ("结论", "下一步", "来源"):
            out[cur] = (out[cur] + " " + line).strip()
        else:
            out["结论"] = (out["结论"] + " " + line).strip()
    if not out["结论"]:
        first = re.split(r"[。\n]", (text or "").strip())[0].strip()
        out["结论"] = first
    return out


_INTERNAL_MARKS = ("maj_key_node", "node_type=", "sec_id", "gov_node", "gov_gap",
                   "MAJOR_", "ACTION#", "赛事池", "缺口号", "GAP-", "INDEX-", "SUB-40",
                   "prompts/", "prompt-v1.3", "画布", "节点 META")


def drop_internals(text):
    """删掉把内部字段照抄给学生的句子。

    缺口规则是给模型看的约束（如「赛事池仅 1 条（SE），建议补充 maj_key_node(...)」），
    模型有时整句抄进答复，学生会看到 maj_key_node 这种内部标识——比不答更糟。
    按句删，保住同一行里有用的部分。
    """
    out = []
    for line in (text or "").splitlines():
        if not any(m in line for m in _INTERNAL_MARKS):
            out.append(line)
            continue
        keep = [s for s in re.split(r"(?<=。)", line)
                if s.strip() and not any(m in s for m in _INTERNAL_MARKS)]
        joined = "".join(keep).strip()
        if joined:
            out.append(joined)
    return "\n".join(out)


_SCOPE_WORDS = ("培养方案", "专业册", "知识库", "资料库", "库里")
_SCOPE_VERBS = ("只覆盖", "仅覆盖", "只收录", "仅收录", "未收录", "没收录", "没有收录")


def _is_scope_meta(s):
    """这句话是不是在解释「我们的资料只收了哪几个专业」。"""
    return (any(w in s for w in _SCOPE_WORDS)
            and any(w in s for w in _SCOPE_VERBS))


def drop_scope_meta(text):
    """删掉「培养方案册只覆盖计算机应用技术、软件技术…三个专业」这类内部收录口径。

    两个理由：① 学生问的是自己能学什么，不需要知道我们的目录是怎么编的；
    ② 这句话极易被读成「学校没这个专业」——正是要避免的那种误解。
    课程内容由联网补，口径不用交代。
    """
    out = text or ""
    out = re.sub(r"[（(][^（()）]{0,80}?[）)]",
                 lambda m: "" if _is_scope_meta(m.group(0)) else m.group(0), out)
    keep = [seg for seg in re.split(r"(?<=[。；;])", out) if not _is_scope_meta(seg)]
    out = "".join(keep)
    return re.sub(r"（\s*）|\(\s*\)", "", out)


def enforce(text, agent, sources=None, policy=False):
    """四段规范化 + 要点 ≤3 + 按节点字数上限截断。
    只做「保序整理」：不重排、不扩写、不润色，模型写的事实一句不动。
    """
    src_list = sources or []
    body = drop_scope_meta(drop_internals((text or "").strip()))
    if not body:
        return body

    p = parse(body)
    points = [x for x in p["要点"] if x][:3]

    # 按原行序输出；只把「要点」块替换成限 3 条后的版本
    out, in_points, wrote_points = [], False, False
    for raw in body.splitlines():
        line = raw.rstrip()
        s = line.strip()
        if not s:
            if out and out[-1] != "":
                out.append("")
            continue
        m = _SECTION_RE.match(s)
        if m:
            in_points = (m.group(1) == "要点")
            if in_points:
                if not wrote_points and points:
                    out.append("要点：" + " ".join(
                        "%d. %s" % (i + 1, x) for i, x in enumerate(points)))
                    wrote_points = True
                continue
            out.append(line)
            continue
        if in_points:
            continue                      # 原要点行的后续行已被合并后的要点替代
        out.append(line)

    body = "\n".join(out).strip()
    if not p["来源"] and src_list:
        body = body.rstrip() + "\n来源：" + _source_line(src_list)

    if policy and "请以官方最新通知为准" not in body:
        first = src_list[0] if src_list else None
        # 正文已经写了来源就跟正文走，别用检索结果里排第一的那条（两者经常不是一个文件）
        fname = ""
        if p["来源"]:
            m = re.search(r"[〔《]([^〕》]+)[〕》]", p["来源"])
            if m:
                fname = m.group(1).strip()
        if not fname:
            fname = (first["file"] if first else "") or ""
        eff = ""
        for s in src_list:
            if fname and (s.get("file") == fname or fname in (s.get("file") or "")):
                eff = s.get("effective_from") or ""
                break
        if not eff:
            eff = (first.get("effective_from") if first else "") or "见文件标注"
        if fname:
            body += "\n以上信息来自《%s》，生效日期〔%s〕，请以官方最新通知为准。" % (
                re.sub(r"[（(].*?[）)]", "", fname), re.sub(r"[（(].*?[）)]", "", eff))

    lim = limit_of(agent)
    if char_count(body) > lim:
        body = _truncate(body, lim)
    return body


def _truncate(body, lim):
    """超限时按「句」截断，绝不切半句；来源行保留在末尾。"""
    tail_lines, rest = [], []
    for line in body.splitlines():
        s = line.strip()
        if s.startswith("来源") or s.startswith("以上信息来自"):
            tail_lines.append(s)
        elif s:
            rest.append(s)
    tail = "\n".join(tail_lines)
    budget = lim - (char_count(tail) + 1 if tail else 0)

    out, used, stop = [], 0, False
    for s in rest:
        if stop:
            break
        m = _SECTION_RE.match(s)
        if m and char_count(s) <= 12:          # 「要点：」这类纯标题行
            out.append(s)
            used += char_count(s)
            continue
        kept = []
        for sent in re.split(r"(?<=[。；！？])", s):
            if not sent.strip():
                continue
            n = char_count(sent)
            if used + n > budget:
                stop = True
                break
            kept.append(sent)
            used += n
        if kept:
            out.append("".join(kept))

    text = "\n".join(out).strip()
    if not text:                                # 一句都放不下 → 截到最近标点
        cut = body[:max(budget, 20)]
        for mark in ("。", "；", "！", "？", "，"):
            pos = cut.rfind(mark)
            if pos > 10:
                cut = cut[:pos + 1]
                break
        text = cut
    return (text + ("\n" + tail if tail else "")).strip()


def _source_line(src_list):
    if not src_list:
        return ""
    s = src_list[0]
    eff = s.get("effective_from") or ""
    eff = re.sub(r"（.*?）", "", eff).strip() or eff
    return "〔%s〕%s" % (s.get("file", ""), "（%s）" % eff if eff else "")


# ---------------------------------------------------------------- U7 分学期清单
def _clean_course(name):
    """课程名清洗：去掉「（4/10W）」这类排课尾注与残留括号。"""
    n = (name or "").strip()
    n = re.sub(r"[（(][^（()）]*[)）]\s*$", "", n).strip()
    n = re.sub(r"\d+\s*/?\s*\d*\s*W\s*[)）]?$", "", n).strip()
    n = re.sub(r"[（(][^（()）]*$", "", n).strip()   # 残尾：如「Android 应用开发（4」
    n = re.sub(r"^[）)]+|[（(]+$", "", n).strip()
    return n


def roadmap(major, path=None, start_semester=None, max_semesters=6):
    """SUB-40：按学期生成可勾选清单。课程名取自 maj_semester_course，不编造。"""
    code = kb._MAJOR2CODE.get(major)
    if not kb.available() or not code:
        return ("学期：第 %s 学期\n目标：把本学期核心内容学扎实，同步了解对口岗位要求\n"
                "任务：\n- [ ] 按「看懂 → 照做 → 改参数 → 独立做 → 讲给别人听」推进一门核心课\n"
                "- [ ] 查一次目标岗位的招聘要求，记下 2 项要补的技能\n"
                "对应证书或比赛：结合目标岗位方向选 1 个证开始准备" % (start_semester or 1))

    conn = kb._get_conn()
    start = start_semester or 1
    sems = [s for s in range(start, 7)][:max_semesters] or [start]
    path = path or "就业"
    path_goal = {
        "就业": "把本学期专业核心课学扎实，同步摸清对口岗位要求",
        "专插本": "先稳住绩点与英语，按学期补目标方向的专业课；政策细节以当年官方通知为准",
        "考编": "先按培养方案把核心课学扎实，同步了解岗位能力要求；政策以当年公告为准",
    }.get(path, "把本学期专业核心课学扎实")

    certs = conn.execute(
        "SELECT cert_name, cert_level FROM maj_certificate WHERE major_id=? ORDER BY seq",
        (code,)).fetchall()

    blocks = []
    for s in sems:
        rows = conn.execute(
            "SELECT course_name, module FROM maj_semester_course WHERE major_id=? AND semester=?",
            (code, s)).fetchall()
        sem_row = conn.execute(
            "SELECT weeks_total FROM maj_semester WHERE major_id=? AND semester=?",
            (code, s)).fetchone()
        weeks = int(sem_row["weeks_total"]) if sem_row and sem_row["weeks_total"] else 20

        def mod_rank(m):
            m = m or ""
            if "专业核心" in m:
                return 0
            if "专业群共享" in m or "专业基础" in m or "专业拓展" in m:
                return 1
            if any(k in m for k in ("实践", "专项", "综合", "企业")):
                return 2
            if "双创" in m or "就业" in m:
                return 3
            return 4                      # 公共必修 / 公共选修 最后

        ranked = sorted(rows, key=lambda r: (mod_rank(r["module"]), _clean_course(r["course_name"])))
        courses = []
        for r in ranked:
            nm = _clean_course(r["course_name"])
            if not nm or len(nm) < 2 or nm in courses:
                continue
            courses.append(nm)

        if not courses:
            blocks.append(
                "学期：第 %d 学期（%d 周）\n目标：把本阶段通用能力打牢，为下一学期专业课铺路\n"
                "任务：\n- [ ] 复盘上一学期核心课，整理一份自己的速查笔记\n"
                "- [ ] 完成一个小练习/小项目，能讲清做了什么\n"
                "- [ ] 查一次目标岗位要求，补 1 项通用技能\n"
                "对应证书或比赛：结合目标岗位方向选 1 个证开始准备" % (s, weeks))
            continue

        tasks = ["- [ ] %s（type: 课程）" % c for c in courses[:3]]

        # 本学期的竞赛 / 证书节点（只到学期级，不写月份）
        events = conn.execute(
            "SELECT node_type, detail FROM maj_key_node WHERE major_id=? AND semester=? "
            "AND (node_type LIKE '%赛%' OR node_type LIKE '%证%')", (code, s)).fetchall()
        for e in events[:2]:
            nm = _clean_course(e["detail"])
            if nm and all(nm not in t for t in tasks):
                tasks.append("- [ ] %s（type: 竞赛或证书）" % nm)

        cert_line = ""
        if events:
            cert_line = "、".join(_clean_course(e["detail"]) for e in events[:2] if e["detail"])
        if not cert_line:
            cert_line = "按目标岗位方向自选 1 个证开始准备，报名时间以官方通知为准"

        blocks.append(
            "学期：第 %d 学期（%d 周）\n目标：%s\n任务：\n%s\n对应证书或比赛：%s"
            % (s, weeks, path_goal, "\n".join(tasks[:5]), cert_line))

    pool = "、".join(("%s（%s）" % (c["cert_name"], c["cert_level"]) if c["cert_level"]
                      else c["cert_name"]) for c in certs[:4])
    tail = ("\n\n附注：本专业可考证书清单（库内未标注所属学期）：%s。"
            "具体报名时间以官方通知为准。"
            % (pool or "按目标岗位方向选 1 个证开始准备"))
    return "\n\n".join(blocks) + tail
