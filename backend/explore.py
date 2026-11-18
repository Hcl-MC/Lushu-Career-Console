# -*- coding: utf-8 -*-
"""探索模式（非线性对话）：从一段回答里抽出「可以继续点下去」的术语。

Explore 那套交互的关键不是卡片本身，而是「哪里还能往下走」。这里让模型只做一件事：
在已给出的回答里挑 3–6 个真正值得展开的术语，并标好它属于哪种展开方式：

- child     深入：这个概念本身是什么、怎么准备（挂在当前卡片下面）
- divergent 发散：同一层换个方向（另起一条线程，不和当前问题混）
- branch    分支：同一轮换一种答法（比如换个路径/换个年级再答一遍）

模型抽不出来（超时、返回格式乱）时，用规则兜底，保证前端永远有东西可点。
"""
import json
import re

import deepseek_client

MAX_TERMS = 6

_SYSTEM = (
    "你是「知识地图」的术语挑选器。给你一段已经写好的回答，你要挑出学生最可能想继续追问的术语。\n"
    "规则：\n"
    "1. 只能从回答原文里出现过的词或短语里挑，逐字照抄，不改写、不翻译、不缩写。\n"
    "2. 每个术语 2–8 个字；不要挑整句、不要挑「这条」「另外」「所以」这类虚词。\n"
    "3. 3–6 个；如果一个都没有，返回空数组。\n"
    "4. 每个术语标一种类型：child（深入这个概念本身）、divergent（同一层换方向，比如从证书换到竞赛）、"
    "branch（换个条件重答，比如换个年级/换个路径）。\n"
    "5. 每个术语给一句学生视角的追问（12–24 字，直接能当问题发出去），不要用「这个词」指代。\n"
    "只输出 JSON，不要解释：\n"
    '{"terms":[{"text":"专插本","type":"child","question":"专插本报名的条件和时间是什么"}]}'
)

# 兜底用的「值得点」的信号词：命中就在回答里截它前后，做成术语
_FALLBACK_HINTS = (
    "专插本", "专升本", "考编", "编制", "就业", "岗位", "实习", "简历",
    "证书", "考证", "资格证", "软考", "华为", "HCIA", "HCIP", "1+X",
    "竞赛", "技能大赛", "蓝桥杯", "挑战杯",
    "绩点", "学分", "课程", "核心课", "培养方案", "毕业要求",
    "学费", "宿舍", "奖学金", "助学金", "转专业",
)
_TYPE_BY_HINT = {
    "divergent": ("竞赛", "技能大赛", "蓝桥杯", "挑战杯", "实习", "简历", "奖学金",
                  "助学金", "宿舍", "学费", "转专业", "课程", "核心课"),
    "branch": ("绩点", "学分", "毕业要求", "培养方案"),
}


def _question_for(term, base_q):
    """给术语生成一句能直接发出去的追问。"""
    if any(k in term for k in ("证书", "考证", "资格证", "软考", "HCIA", "HCIP", "1+X")):
        return "%s具体怎么考、什么时候报名？" % term
    if any(k in term for k in ("竞赛", "技能大赛", "蓝桥杯", "挑战杯")):
        return "本校学生能参加哪些%s？怎么报名？" % term
    if any(k in term for k in ("专插本", "专升本", "考编", "编制", "就业")):
        return "%s这条路具体要什么条件、怎么准备？" % term
    if any(k in term for k in ("岗位", "实习", "简历")):
        return "%s这块我现在该做什么准备？" % term
    return "%s是什么？对我现在有什么用？" % term


def _type_for(term):
    for t, words in _TYPE_BY_HINT.items():
        if any(w in term for w in words):
            return t
    return "child"


def _parse(raw):
    """模型输出 → 术语数组。容忍 ```json 包裹、前后废话、字段缺失。"""
    txt = (raw or "").strip()
    if "```" in txt:
        txt = re.sub(r"```(?:json)?|```", "", txt)
    i, j = txt.find("{"), txt.rfind("}")
    if i < 0 or j <= i:
        return []
    try:
        data = json.loads(txt[i:j + 1])
    except json.JSONDecodeError:
        return []
    out, seen = [], set()
    for it in data.get("terms") or []:
        if not isinstance(it, dict):
            continue
        text = str(it.get("text") or "").strip()
        if not text or text in seen or len(text) > 14:
            continue
        seen.add(text)
        typ = str(it.get("type") or "child").strip().lower()
        if typ not in ("child", "divergent", "branch"):
            typ = "child"
        q = str(it.get("question") or "").strip() or _question_for(text, "")
        out.append({"text": text, "type": typ, "question": q[:60]})
        if len(out) >= MAX_TERMS:
            break
    return out


def _fallback(answer, question):
    """模型不可用时的规则兜底：按信号词在原文里找，保证有得点。"""
    text = answer or ""
    out, seen = [], set()
    for hint in _FALLBACK_HINTS:
        if hint in text and hint not in seen:
            seen.add(hint)
            out.append({"text": hint, "type": _type_for(hint),
                        "question": _question_for(hint, question)})
        if len(out) >= 4:
            break
    return out


def terms(question, answer):
    """返回 [{text, type, question}]。任何异常都退到规则兜底，不往上抛。"""
    answer = (answer or "").strip()
    if not answer:
        return []
    payload = ("【学生的问题】%s\n\n【已经给出的回答】\n%s\n\n"
               "从上面的回答里挑 3–6 个术语，按约定 JSON 输出。") % (
        (question or "").strip()[:200], answer[:2600])
    try:
        raw = deepseek_client.chat(_SYSTEM, [{"role": "user", "content": payload}],
                                   temperature=0.2, max_tokens=700)
        got = _parse(raw)
        if got:
            # 术语必须在原文里出现过，防止模型换个说法造词
            got = [t for t in got if t["text"] in answer] or got
            return got[:MAX_TERMS]
    except Exception:                                  # noqa: BLE001
        pass
    return _fallback(answer, question)
