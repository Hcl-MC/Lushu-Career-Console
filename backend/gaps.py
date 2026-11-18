# -*- coding: utf-8 -*-
"""缺口规则引擎（画布 MATRIX-06 / gov_gap / 铁律 4「未覆盖」）

设计原则：
- **规则文本一律来自库**：gov_gap 的 gap_title / answer_rule / advise 是唯一口径，代码不重写措辞；
- **代码只负责「什么时候命中」**：每条缺口配一组触发词与专业范围（下表 _TRIGGERS）；
- 两个用处：
  1) constraints_text() 把命中的缺口规则注入子智能体上下文，让它一开始就别编；
  2) postcheck() 对成稿做确定性校验，缺标记就补「现有资料未覆盖」，不依赖模型自觉。

这两步是画布「覆盖矩阵写死的回答边界」的落地，T06/T09/T11/T12 这类用例靠它兜底。
"""
import re

import kb

# gap_id → 触发条件
#   any       命中任一即可能命中该缺口
#   not_any   出现这些词则不命中（用于「招生电话」与「非招生电话」的区分）
#   major     必须点名该专业
#   major_any 点名其中任一专业
#   need_major 必须已识别到专业（未点名专业时走通用缺口，不套专业级缺口）
_TRIGGERS = {
    # 三专业共通：专插本 / 考编的政策与条件（不点名专业也适用）
    "GAP-M02": {"any": ["专插本", "专升本", "插本", "升本", "考编", "考公",
                        "编制", "公务员", "事业编", "事业单位"]},
    # 软件技术·专插本（G7）
    "GAP-M07": {"any": ["专插本", "专升本", "插本", "升本"], "major": "软件技术"},
    # 三专业·考编（G6）
    "GAP-M06": {"any": ["考编", "考公", "编制", "公务员", "事业编"],
                "major_any": ["软件技术", "计算机应用技术", "虚拟现实技术应用"]},
    # 证书/赛事无报名窗口字段（G11）
    "GAP-M11": {"any": ["报名截止", "报名时间", "什么时候报名", "什么时候考",
                        "考试时间", "报名开始", "截止日期", "几月报名"]},
    # CS / VR 无赛事记录（G13）
    "GAP-M12": {"any": ["竞赛", "比赛", "赛事"],
                "major_any": ["计算机应用技术", "虚拟现实技术应用"]},
    # 无培养方案册的学院/专业（G14）
    "GAP-F05": {"any": ["护理", "人文与教育学院", "设计与传媒学院", "马克思主义学院"],
                "ctx": ["专业", "学院", "培养方案", "课程", "学期", "介绍"]},
    # 非招生类部门直拨电话（G2）
    "GAP-F11": {"any": ["电话", "号码", "联系方式", "怎么联系"], "not_any": ["招生"]},
    # 心理中心/辅导员直拨号码（G3）
    "GAP-S01": {"any": ["心理", "热线"], "any2": ["电话", "号码", "联系方式"]},
    # VR 册未标注所属学院（G10）
    "GAP-M10": {"any": ["哪个学院", "属于哪个学院", "归属", "归哪个学院"],
                "major": "虚拟现实技术应用"},
    # 区域层仅索引级，细分数字不得引用（G15）
    "GAP-R01": {"any": ["区域", "大湾区", "行情", "行业报告", "就业报告"],
                "ctx": ["内推", "比例", "百分比", "细分", "占比"]},
}

# v1.5：缺口规则仍用于「注入约束 / 台账统计 / 触发联网补全」，但**不再强制在学生
# 可见正文里出现「现有资料未覆盖」**（需求清单第 2 条：缺失项弱化、不反复声明）。
# 台账与后台统计改读 coverage/verdict 元数据，不依赖正文标记。
_MARK_RULES = set()

_NOT_COVERED_WORDS = ("未覆盖", "未收录", "没有收录", "资料未涵盖", "无法给出", "不在我负责范围")

_cache = None


def table():
    """gov_gap → {gap_id: row dict}（库缺失返回空）。"""
    global _cache
    if _cache is None:
        _cache = {}
        if kb.available():
            try:
                for r in kb._get_conn().execute(
                        "SELECT gap_id, gap_code, scope, gap_title, gap_level, "
                        "answer_rule, advise, canvas_ref FROM gov_gap"):
                    _cache[r["gap_id"]] = dict(r)
            except Exception:                     # noqa: BLE001
                pass
    return _cache


def _hit(spec, question, ent):
    q = question or ""
    ent = ent or {}
    if "any" in spec and not any(w in q for w in spec["any"]):
        return False
    if "any2" in spec and not any(w in q for w in spec["any2"]):
        return False
    if "ctx" in spec and not any(w in q for w in spec["ctx"]):
        return False
    if "not_any" in spec and any(w in q for w in spec["not_any"]):
        return False
    major = ent.get("major")
    if "major" in spec and major != spec["major"]:
        return False
    if "major_any" in spec and major not in spec["major_any"]:
        return False
    return True


def rules_for(question, ent=None):
    """返回命中该问题的缺口行列表（含内部字段 _mark）。"""
    tbl = table()
    out = []
    for gap_id, spec in _TRIGGERS.items():
        row = tbl.get(gap_id)
        if not row:
            continue
        if _hit(spec, question, ent):
            item = dict(row)
            item["_mark"] = gap_id in _MARK_RULES
            out.append(item)
    # 专业级缺口优先（G7 比 M02 更具体）
    out.sort(key=lambda r: 0 if (r.get("gap_code") or "") else 1)
    return out


def constraints_text(rules):
    """注入子智能体的硬约束（命中即按此作答）。"""
    if not rules:
        return ""
    lines = []
    for r in rules:
        tag = r.get("gap_code") or r["gap_id"]
        rule = (r.get("answer_rule") or "").strip()
        if "见对应行" in rule or not rule:
            # 库内是「转指」说明（如 M02 → G6/G7），换成可执行口径
            rule = "该事项的政策与条件现有资料未覆盖，只给归口部门，不描述考试科目、报名条件与时间"
        adv = _clean_advise(r.get("advise") or "")
        line = "· 〔%s〕%s：%s" % (tag, r.get("gap_title") or "", rule)
        if adv:
            line += "；建议口径：" + adv
        lines.append(line)
    return ("【缺口规则 · 本次提问已命中，按此作答，不得补充资料外细节】\n"
            + "\n".join(lines)
            + "\n（v1.5：不给号码、不给期日、不编细节；命中项由联网/通用资料补上，"
              "正文**不要**写「现有资料未覆盖」「没收录」，缺失只记入后台台账。）")


def _covered(text):
    return any(w in (text or "") for w in _NOT_COVERED_WORDS)


def _clean_advise(adv):
    """把库里的「指令式」建议洗成学生能读的说法。"""
    s = (adv or "").strip()
    s = re.sub(r"^答[“\"][^”\"]*[”\"]\s*[，,；;]?\s*", "", s)
    s = re.sub(r"^(直接\s*U4|见对应行|只给|只做)\s*[，,；;]?\s*", "", s)
    s = re.sub(r"^建议\s*", "", s)
    return s.strip("，,；;。 ")


def postcheck(text, rules):
    """v1.5 成稿校验：命中缺口只在 trace 里记一笔，**不改写学生可见正文**。

    返回 (原文本, 说明列表)。旧版会补「「X」现有资料未覆盖」并带「建议向某部门确认」，
    正是需求清单第 2/3 条点名要消灭的形态。缺失信息改为台账化（见 gap_ledger_v1.5.json），
    补全前前端弱化/隐藏，补全后开放，不在对话里反复强调。
    """
    notes = []
    for r in rules or []:
        if r.get("_mark"):
            notes.append("GAP 台账：%s 命中，已登记缺失项（正文不显示）"
                         % (r.get("gap_code") or r["gap_id"]))
    return text, notes
    notes, missing = [], []
    for r in rules:
        if not r.get("_mark"):
            continue
        title = (r.get("gap_title") or "").strip()
        if not title:
            continue
        # 该缺口是否已被正文覆盖（同一标题关键词出现且附近有未覆盖标记）
        key = title.split("（")[0].split("/")[0].strip()
        if _covered(text) and (not key or key in text or "未覆盖" in text):
            continue
        missing.append(r)
    if not missing:
        return text, notes

    tail = []
    for r in missing:
        title = (r.get("gap_title") or "").strip()
        adv = (r.get("advise") or "").strip()
        seg = "「%s」现有资料未覆盖" % title
        adv = _clean_advise(adv)
        if adv:
            seg += "，建议%s" % adv
        tail.append(seg)
        notes.append("GAP 校验：%s 命中，正文缺未覆盖标记 → 已补标注"
                     % (r.get("gap_code") or r["gap_id"]))
    body = text.rstrip()
    if body and not body.endswith(("。", "！", "？")):
        body += "。"
    return body + "；".join(tail) + "。", notes
