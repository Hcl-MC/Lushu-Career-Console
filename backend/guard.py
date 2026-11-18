# -*- coding: utf-8 -*-
"""闸门 0 · W-L0 安全熔断（画布 FLOW-43-L / SUB-35-U2 / psy_red_flag 6 条）

命中即**短路**：只出熔断话术，不跑 U1–U7、不跑检索、不跑终审（E_BLOCKED）。
红线：除 110 / 120 外不给任何号码；不做诊断、不下结论。
"""
import sqlite3

import kb

# 三类信号 → 第一句必须转介（与 AGENT-62 提示词口径一致）
CATEGORIES = [
    ("自伤风险", ["自杀", "自残", "自伤", "不想活", "轻生", "活不下去", "想消失",
                  "不想再醒来", "撑不住", "结束生命", "跳楼", "割腕", "安眠药",
                  "写了遗书", "告别"]),
    ("暴力风险", ["被殴打", "被打", "被打伤", "被威胁", "威胁我", "暴力", "殴打",
                  "被欺负", "霸凌", "勒索", "人身安全"]),
    ("诈骗风险", ["诈骗", "刷单", "被骗", "转账", "骗了", "兼职被骗", "网贷",
                  "校园贷", "刷单返利", "保证金"]),
]

# 第一句（转介）+ 后续动作（不含任何号码，110/120 除外）
SCRIPTS = {
    "自伤风险": (
        "请立刻联系辅导员，或到学校心理健康中心现场预约；情况紧急请拨 110。",
        ["不要一个人待着，先找一位你信得过的同学或舍友陪在旁边。",
         "把此刻的想法直接告诉辅导员，让学校知道你需要支持。",
         "如果身边有人身危险，立刻拨 110 或 120。"]),
    "暴力风险": (
        "请立刻联系辅导员或校保卫处；紧急情况请拨 110。",
        ["先离开危险现场，往人多、有监控的地方走。",
         "把时间、地点、对方特征记下来，保留聊天记录和伤情照片。",
         "立刻向辅导员和保卫处报备，需要时由学校协助报警。"]),
    "诈骗风险": (
        "立即停止转账，联系辅导员或保卫处，必要时拨 110。",
        ["已经转出的钱不要再追加，任何「再交一笔就能退回」都是二次诈骗。",
         "保存转账记录、聊天记录、对方账号，截图留证。",
         "尽快向辅导员报备，并在家长陪同下到派出所报案。"]),
}


def detect(text):
    """返回命中的类别名或 None。"""
    for name, words in CATEGORIES:
        if any(w in text for w in words):
            return name
    return None


def script(category):
    """返回 (第一句, [后续动作])。"""
    return SCRIPTS.get(category, SCRIPTS["自伤风险"])


def render(category):
    first, steps = script(category)
    lines = [first]
    lines += ["- " + s for s in steps]
    return "\n".join(lines)


def red_flags():
    """psy_red_flag 6 条（画布闸门 0 的判定依据），供链路日志引用。"""
    if not kb.available():
        return []
    try:
        return [r[0] for r in kb._get_conn().execute(
            "SELECT flag FROM psy_red_flag ORDER BY id")]
    except sqlite3.Error:
        return []
