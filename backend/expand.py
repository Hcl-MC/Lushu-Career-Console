# -*- coding: utf-8 -*-
"""联想扩充层 · AGENT-70-EXPAND

问题：学生问「我能考哪些证、参加哪些比赛、怎么提升」，子智能体往往只把知识库里
那一条答了（甚至写「竞赛这块未覆盖，建议咨询双创学院」）就收尾。字面问题算答了，
但对学生真正想问的「我下一步能做什么」几乎没有推进。

这一层的分工很窄，也很硬：
1. 先看他这句话涉及几个方向（证书 / 竞赛 / 能力提升 / 升学就业路径 / 学期安排）；
2. 再看现有答案里，哪几个方向**没有落地**（整句都在说「未覆盖」「建议咨询」）；
3. 只针对没落地的方向，从**真实素材**里挑 2–3 条「接着可以做」——
   素材来自同专业的证书清单、路径覆盖、关键节点（kb.major_facts），
   赛事这类库里没有的，由 orchestrator 联网取回再一起给。

纪律：不编校内事实，不重复已答内容，不写「建议自行了解」这种把球踢回去的话。
"""

import re


# 方向表：(key, 展示名, 方向词, 落地迹象词)
# 顺序即优先级：先证书、再竞赛，跟学生实际的准备顺序一致。
# 方向词用来判断「他问的是这个方向」，迹象词用来判断「答案真的给了内容」——
# 学生问岗位、答案答的是「Web 前端开发工程师、软件测试」，一个「岗位」都没有，
# 只看方向词会误判成没答到，于是又去联网、又去扩充，反而啰嗦。
DIRECTIONS = (
    ("certs", "证书", ("证书", "考证", "资格证", "职业技能等级", "1+X"),
     ("证书", "资格证", "1+X", "认证", "技能等级", "考证")),
    ("contests", "竞赛", ("竞赛", "比赛", "赛事", "大赛", "赛项", "挑战杯", "技能大赛",
                          "互联网+", "蓝桥杯", "选拔"),
     ("竞赛", "比赛", "赛事", "大赛", "赛项", "杯", "选拔", "省赛", "国赛")),
    ("skills", "能力提升", ("提升", "技能", "学什么", "怎么准备", "准备什么", "自学",
                           "补什么", "练什么"),
     ("技能", "课程", "实训", "项目", "作品", "练习", "工具")),
    ("paths", "升学就业", ("升学", "专插本", "专升本", "就业", "岗位", "方向", "选哪条",
                          "考编", "考研"),
     ("岗位", "工程师", "开发", "运维", "测试", "实施", "专升本", "专插本", "就业",
      "深造", "管理", "技术员")),
    ("plan", "学期安排", ("计划", "规划", "安排", "学期", "大一", "大二", "大三",
                         "时间表", "怎么走"),
     ("第1学期", "第2学期", "第3学期", "大一", "大二", "大三", "先", "再", "安排")),
)

# 出现这些词说明该方向只是被「推掉」了，不算答到
_BRUSH_OFF = ("未覆盖", "未收录", "没收录", "没有收录", "未收录到", "建议咨询", "建议联系", "自行了解",
              "自己查", "不清楚", "不太了解", "无法提供", "资料里没有", "资料中没有",
              "没有本专业", "没有记录", "无记录", "未记录", "暂无", "没有相关",
              "无数据", "没有查到", "查不到")

# 答案很短时，即使方向词出现也可能只是带过一句，仍值得扩充
_THIN = 150


def _hit(text, words):
    return any(w in (text or "") for w in words)


def _clean_lines(answer):
    """切成句子，去掉「未覆盖/建议咨询」这类把问题推掉的句子，只看真正给了内容的。

    必须按句切而不是按行切：U5 四段格式化会把「结论/要点/下一步」压成一两行，
    按行切的话「证书有…。比赛这块未覆盖，建议咨询双创学院」整行都会被当成推诿句，
    于是连已答好的证书也判成没落地。
    """
    out = []
    for s in re.split(r"[。！？；\n]+", answer or ""):
        s = s.strip()
        if not s:
            continue
        if any(b in s for b in _BRUSH_OFF):
            continue
        out.append(s)
    return out


def directions(text):
    """这句话涉及哪些方向（返回 key 列表，按 DIRECTIONS 顺序）。"""
    t = text or ""
    return [key for key, _l, words, _s in DIRECTIONS if _hit(t, words)]


def landed(answer, key):
    """该方向在答案里是否真的答到了。

    两条路，任一成立即可：
    1. 有含方向词、且不是推掉句的一行；
    2. 非推诿行里出现 ≥2 个该方向的「落地迹象词」（同义表达兜底，如答岗位时用的是
       「工程师/测试/运维」而不是「岗位」二字）。
    """
    words = dict((k, w) for k, _l, w, _s in DIRECTIONS)[key]
    signs = dict((k, s) for k, _l, _w, s in DIRECTIONS)[key]
    clean = _clean_lines(answer)
    if any(len(s) >= 6 and _hit(s, words) for s in clean):
        return True
    return sum(1 for w in signs if any(w in s for s in clean)) >= 2


def missing(user_text, answer):
    """他问了、但答案没落地的方向。"""
    return [k for k in directions(user_text) if not landed(answer, k)]


def should_expand(user_text, answer):
    """要不要走联想扩充。返回 (bool, 缺失方向 list)。

    三条同时满足才走，避免每条回答都被加长：
      1. 问题至少涉及一个方向；
      2. 至少一个方向没落地（问了竞赛却只说「未覆盖」就是典型）；
      3. 答案不是长篇（已经写得足够多就别再堆）。
    """
    want = directions(user_text)
    if not want:
        return False, []
    miss = missing(user_text, answer)
    if not miss:
        return False, []
    if len((answer or "").strip()) > 320:
        return False, []
    return True, miss


def _fmt_certs(facts, limit=5):
    rows = []
    for name, issuer, level in (facts.get("certs") or [])[:limit]:
        tag = "/".join(x for x in (issuer, level) if x)
        rows.append("%s%s" % (name, "（%s）" % tag if tag else ""))
    return rows


def _fmt_paths(facts, limit=4):
    rows = []
    for path, cov, note in (facts.get("paths") or [])[:limit]:
        extra = "；".join(x for x in (cov, note) if x)
        rows.append("%s%s" % (path, "（%s）" % extra if extra else ""))
    return rows


def _fmt_courses(facts, sem=None, limit=5):
    courses = facts.get("courses") or {}
    rows = []
    for s in sorted(courses)[:4]:
        if sem and s != sem:
            continue
        names = [c[0] for c in courses[s][:limit]]
        rows.append("第%d学期：%s" % (s, "、".join(names)))
    return rows[:2]


def _fmt_jobs(facts, limit=4):
    rows = []
    for group, cat in (facts.get("jobs") or [])[:limit]:
        rows.append(("%s·%s" % (group, cat)) if group else cat)
    return rows


def materials(ent, keys, kb=None):
    """按缺失方向拼素材。返回 (文本, 需要联网的方向 list)。

    赛事不在知识库里（maj_event 表建了但没数据），所以 contests 一律交给联网；
    其余方向只用库里的真实数据，没有就明说没有，不编。
    """
    if kb is None:
        import kb as _kb                                    # noqa: PLC0415
        kb = _kb
    major = (ent or {}).get("major") or ""
    facts = {}
    if major:
        try:
            facts = kb.major_facts(major) or {}
        except Exception:                                   # noqa: BLE001
            facts = {}
    src = facts.get("source") or {}
    head = ""
    if major and facts:
        head = "【本校该专业真实资料%s】\n" % (
            "（来源：%s，生效 %s）" % (src.get("file"), src.get("effective_from"))
            if src.get("file") else "")
    lines = []
    need_web = []
    for key in keys:
        if key == "certs":
            rows = _fmt_certs(facts)
            lines.append("· 可考证书：%s" % ("；".join(rows) if rows
                                             else "按目标岗位方向先选 1 个入门证准备"))
        elif key == "contests":
            need_web.append("contests")
            lines.append("· 竞赛：由联网检索补具体赛事名（见下方网络条目，标「通用参考」）")
        elif key == "skills":
            rows = _fmt_courses(facts)
            lines.append("· 能力提升（课程支撑）：%s" % ("；".join(rows) if rows
                                                         else "按「看懂→照做→独立做」推进一门核心课"))
        elif key == "paths":
            rows = _fmt_paths(facts)
            lines.append("· 升学就业路径：%s" % ("；".join(rows) if rows
                                                 else "先按岗位方向补技能，路径对比可以再单独聊"))
        elif key == "plan":
            rows = _fmt_courses(facts)
            jobs = _fmt_jobs(facts)
            parts = []
            if rows:
                parts.append("；".join(rows))
            if jobs:
                parts.append("对口岗位：" + "、".join(jobs))
            lines.append("· 学期安排参考：%s" % ("；".join(parts) if parts
                                                 else "按大一打底、大二做项目、大三实习的节奏排"))
    if not lines:
        return "", need_web
    return head + "\n".join(lines), need_web


def web_query(ent, keys):
    """扩充用的检索词：专业 + 方向词，短而具体（长句会被搜索引擎拆词）。"""
    major = (ent or {}).get("major") or ""
    bags = {
        "contests": "可以参加哪些竞赛 大学生",
        "certs": "可以考哪些证书 报考条件",
        "skills": "需要哪些技能 怎么提升 高职",
        "paths": "升学还是就业 岗位 方向",
        "plan": "大学三年 规划 考证 竞赛",
    }
    bag = " ".join(bags[k] for k in keys if k in bags) or "高职 考证 竞赛"
    return ("%s %s" % (major, bag)).strip()


def label_of(keys):
    """缺失方向的中文名，用于 trace。"""
    m = dict((k, l) for k, l, _w, _s in DIRECTIONS)
    return "、".join(m[k] for k in keys if k in m)
