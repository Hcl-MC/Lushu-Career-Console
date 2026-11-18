# -*- coding: utf-8 -*-
"""U4 未覆盖兜底（画布 SUB-37-U4 + CONTRACT-10-ERR）

四条固定话术只以 gov_error_code 为准（库里读，读不到才用同文兜底），不许各节点自创。
兜底话术里不得出现任何具体事实（日期、电话、金额、名额）；除 110 / 120 外不给号码。
"""
import sqlite3

import kb

# 库不可读时的同文兜底（与 gov_error_code.fixed_text 完全一致）
# 注意 no_data / timeout 这两类**不允许**写「建议向〔具体部门〕确认」：
# 那句话等于把学生推回去，而我们的口径是「没查到就换个问法再查」。
_FALLBACK = {
    "E_NO_GROUP": ("out_of_scope", "这不归我负责，请转〔对应同事〕"),
    "E_NO_DATA": ("no_data", "这一项我换个角度帮你梳理，先说能确定的部分"),
    "E_OUT_OF_SCOPE": ("out_of_scope", "这超出我能帮的范围，说说专业、年级和想解决的事，我接着帮你查"),
    "E_UNSOURCED": ("no_data", "这一项我换个角度帮你梳理，先说能确定的部分"),
    "E_CONTRADICTED": ("no_data", "这一项我换个角度帮你梳理，先说能确定的部分"),
    "E_TIMEOUT": ("timeout", "这一部分这轮没查完，稍等再问我一次就行"),
}

# 这两类 reason 一律用主动型话术（库里的旧文案即使还留着「建议向…确认」也不采用）
_ACTIVE_TEXT = {
    "no_data": "这一项我换个角度帮你梳理，先说能确定的部分",
    "timeout": "这一轮还没查完，再说一次我接着查",
}

# v1.5：库里 gov_error_code.fixed_text 是 v1.3 的旧文案（有的写「没查到确切信息」、
# 有的写「这轮没查完，稍等再问我一次」），都等于把球踢回给学生。
# 不改动知识库，统一在代码层换成正向话术：先给能确定的，再给通用建议与两条换法。
V15_TEXT = {
    "no_data": ("这块我先把能确定的给你：你的专业、年级和想解决的方向，这几点是清楚的。"
                "通用上看，可以先补一到两项核心技能，再按学期给自己排一个小目标；"
                "涉及学校具体规定的，以学校最新通知为准。"
                "也可以换成「软件技术专业能考哪些证书」或「帮我按学期排一份学习计划」，"
                "我按资料给你具体清单。"),
    "timeout": ("这块我先给你能落地的部分：把当前一门核心课按「看懂 → 照做 → 独立做一遍」推进，"
                "再查一次目标岗位的招聘要求，记下两项要补的技能。"
                "具体规定以学校最新通知为准；想更贴合，告诉我专业和年级，我按学期给你排。"),
}

# 分组 → 兜底时建议确认的部门（部门名取自 fact_department，不自创）
_GROUP_DEPT = {
    "A-概况": "招生办公室",
    "A-政务": "教学科研部",
    "A-生活": "学生发展部",
    "B-学院": "教学科研部",
    "C-政策": "招生办公室",
    "D-区域": "就业与校企合作办公室",
    "E-赛事证书": "教学科研部",
    "F-求职": "就业与校企合作办公室",
    "G-心理": "学生发展部",
}

# agent → 兜底时建议转的同事（〔对应同事〕占位填充）
_AGENT_COLLEAGUE = {
    "AGENT-58-COUNSEL": "职业规划",
    "AGENT-60-OFFICIAL": "学校官网",
    "AGENT-61-AFFAIR": "学校政务",
    "AGENT-62-LIFE": "学生需求",
    "AGENT-63-COL-XX": "信息学院",
    "AGENT-64-COL-JG": "经济管理学院",
    "AGENT-65-COL-RW": "人文与教育学院",
    "AGENT-66-COL-WJ": "卫生健康学院",
    "AGENT-67-COL-SJ": "设计与传媒学院",
    "AGENT-68-COL-ICT": "华为ICT产业学院",
}

_cache = None


def _table():
    """gov_error_code：code → (u4_reason, fixed_text)。"""
    global _cache
    if _cache is None:
        _cache = {}
        if kb.available():
            try:
                for r in kb._get_conn().execute(
                        "SELECT code, u4_reason, fixed_text FROM gov_error_code"):
                    _cache[r["code"]] = (r["u4_reason"], r["fixed_text"])
            except sqlite3.Error:
                pass
    return _cache


def dept_ok(name):
    """部门名必须在 fact_department 里真实存在，避免兜底话术里编部门。"""
    if not kb.available():
        return False
    try:
        row = kb._get_conn().execute(
            "SELECT 1 FROM fact_department WHERE name=?", (name,)).fetchone()
        return bool(row)
    except sqlite3.Error:
        return False


# 这两条是「终审内部指令」，不是给学生看的话术：落地时必须换成 no_data 口径
_META_CODE = {"E_UNSOURCED": "E_NO_DATA", "E_CONTRADICTED": "E_NO_DATA"}


def text(code, group=None, agent=None):
    """取固定话术并填充占位。返回 (reason, text)。"""
    tbl = _table()
    lookup = _META_CODE.get(code, code)          # 内部指令码 → 学生可见码
    reason, fixed = tbl.get(lookup) or _FALLBACK.get(
        lookup, ("no_data", "这一项我换个角度帮你梳理，先说能确定的部分"))
    out = fixed

    if "〔具体部门〕" in out:
        dept = _GROUP_DEPT.get(group or "", "")
        if dept and dept_ok(dept):
            out = out.replace("〔具体部门〕", dept)
        else:
            out = out.replace("〔具体部门〕", "学校对应部门")

    if "〔对应同事〕" in out:
        who = _AGENT_COLLEAGUE.get(agent or "", "对应同事")
        out = out.replace("〔对应同事〕", who)

    # v1.5 口径闸：no_data / timeout **无条件**走正向话术，不依赖改库。
    # v1.4 只在「未覆盖/建议/咨询」出现时才覆盖，导致 E_TIMEOUT 的
    # 「这一部分这轮没查完，稍等再问我一次就行」漏网 —— 那句同样是把球踢回给学生，
    # 正是需求清单第 2/3 条要消灭的形态。
    safe = V15_TEXT.get(reason) or _ACTIVE_TEXT.get(reason)
    if safe:
        out = safe
    elif any(w in out for w in ("未覆盖", "未收录", "没查到", "没收录", "建议", "咨询")):
        out = V15_TEXT["no_data"]

    return reason, out


def reasons():
    """四条 reason（no_data / out_of_scope / error / timeout）对应的 code 清单。"""
    out = {}
    for code, (reason, _) in _table().items():
        out.setdefault(reason, []).append(code)
    return out
