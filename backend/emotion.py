# -*- coding: utf-8 -*-
"""日常情绪感知（不是心理诊断）

参考插件里「连续状态」的思路，但只做一件事：认出学生这句话里的情绪基调，
用来调整说话方式，并在需要时把节奏放慢。明确不做的事：

- 不做诊断、不给性格标签、不推断成因（画布 G 组红线）；
- 不覆盖危机熔断：自伤/暴力/诈骗一律先走 guard，本期不参与；
- 不把情绪当成事实写进知识性回答，只影响语气与推进节奏。

记录只用于「这个学生最近偏焦虑」这种可观察的轨迹，供主动提醒挑时机。
"""
import re
import time

import memory

# 词表按「可观察的表达」组织，不按心理学量表分型
_LEX = [
    ("焦虑", ("焦虑", "担心", "紧张", "慌", "压力", "睡不着", "失眠", "怕", "来不及")),
    ("迷茫", ("迷茫", "不知道", "没方向", "懵", "不清楚", "纠结", "选不出来")),
    ("疲惫", ("累", "疲惫", "烦", "撑不住", "熬", "崩溃", "扛不住", "心累")),
    ("低落", ("难过", "失落", "委屈", "想哭", "孤独", "没意思", "提不起")),
    ("期待", ("期待", "太好了", "终于", "加油", "想试试", "有希望")),
]

# 危机词只用于「避开」，实际响应交给 guard
_CRISIS = ("不想活", "自杀", "自残", "结束生命", "活不下去", "伤害自己", "割腕")

# 只是在提问、没有情绪时不要误判（「担心考不过」算焦虑，「担心什么证」不算）
_NEUTRAL = ("是什么", "有哪些", "怎么报名", "什么时候", "多少钱")


def detect(text):
    """返回 (label, intensity, evidence)；判不出返回 None。"""
    t = (text or "").strip()
    if not t or len(t) > 120:
        return None
    if any(w in t for w in _CRISIS):
        return None                     # 危机归 guard，这里不插手
    best = None
    for label, words in _LEX:
        hit = [w for w in words if w in t]
        if not hit:
            continue
        # 「担心/怕」这类词单独出现且句子在问事实，降级
        if len(hit) == 1 and hit[0] in ("担心", "怕") and any(n in t for n in _NEUTRAL):
            continue
        score = min(3, len(hit))
        if best is None or score > best[1]:
            best = (label, score, hit[0])
    return best


def note(student_id, text):
    """记录一条情绪轨迹（有则记，无则跳过）。"""
    d = detect(text)
    if not d:
        return None
    label, intensity, evidence = d
    c = memory._conn()
    c.execute("INSERT INTO emotions(student_id,label,intensity,evidence,occurred_at) "
              "VALUES(?,?,?,?,?)",
              (memory.ensure(student_id), label, intensity, evidence,
               time.strftime("%Y-%m-%d %H:%M:%S")))
    c.commit()
    return d


def tone_hint(text):
    """给子智能体的一段语气提示（≤40 字），判不出返回空串。"""
    d = detect(text)
    if not d:
        return ""
    label, intensity, _ = d
    if label in ("焦虑", "疲惫", "低落"):
        return ("【语气】学生这句听着有点%s。先用一句话接住，再给一到两个能马上做的动作；"
                "不灌鸡汤、不说「别紧张」，也不追问原因。" % label)
    if label == "迷茫":
        return ("【语气】学生这句听着有点迷茫。先帮他把选项缩到两三个，再让他挑一个；"
                "不要一次给全套方案。")
    return ("【语气】学生这句情绪是正向的。可以顺着这股劲，给一个具体可执行的小目标。")


def trend(student_id, days=14):
    """最近的情绪分布（只给可观察计数，不下结论）。"""
    c = memory._conn()
    since = time.strftime("%Y-%m-%d", time.localtime(time.time() - days * 86400))
    rows = c.execute("SELECT label, COUNT(*) n, MAX(intensity) mx FROM emotions "
                     "WHERE student_id=? AND occurred_at>=? GROUP BY label ORDER BY n DESC",
                     (memory.ensure(student_id), since)).fetchall()
    return [{"label": r["label"], "n": r["n"], "peak": r["mx"]} for r in rows]
