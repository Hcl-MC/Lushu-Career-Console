# -*- coding: utf-8 -*-
"""U1 实体抽取（画布 SUB-34-U1）

mount: 无（纯规则 + 词典）
in:  {raw_text}
out: {major, grade, path, time, missing[]}
fail: E_EMPTY → 父流走 W-M2（FLOW-41）

铁律：抽不到就留空，不许猜；「大二 / 二年级 / 第二年」统一归一为 2。
path 只有三个取值：就业 / 专插本 / 考编。
抽到「专升本」归入专插本并记 ambiguous_path；问「考编」也记 ambiguous_path（G6 三专业考编一律未覆盖）。
"""
import re

import fuzzy
import kb

_CN_NUM = {"一": 1, "二": 2, "三": 3, "四": 4, "五": 5, "六": 6,
           "1": 1, "2": 2, "3": 3, "4": 4, "5": 5, "6": 6}

# 年级归一：大二 / 二年级 / 第二年 / 2 年级 → 2
_GRADE_PAT = [
    (re.compile(r"大([一二三1-3])"), lambda m: _CN_NUM[m.group(1)]),
    (re.compile(r"([一二三1-3])年级"), lambda m: _CN_NUM[m.group(1)]),
    (re.compile(r"第([一二三1-3])年"), lambda m: _CN_NUM[m.group(1)]),
]

_PATH_WORDS = {
    "就业": ["就业", "工作", "找工作", "上班", "岗位", "实习就业", "毕业去哪", "职业"],
    "专插本": ["专插本", "专升本", "插本", "升本", "本科"],
    "考编": ["考编", "考公", "编制", "公务员", "事业单位", "三支一扶"],
}

# 学期：第 N 学期 / 这学期 / 下学期 / 上学期
_SEM_PAT = re.compile(r"第\s*([一二三四五六1-6])\s*学期")

# 客套话（去噪，不参与实体判断）
_POLITE = ["你好", "您好", "请问", "麻烦问一下", "麻烦", "谢谢", "我想问", "想问一下", "想问",
           "请教一下", "请教", "帮我看看", "帮我", "老师"]


def strip_polite(text):
    out = text
    for w in _POLITE:
        out = out.replace(w, "")
    return out.strip(" ，,。.！!？?、~ ") or text


def _grade(text):
    for pat, fn in _GRADE_PAT:
        m = pat.search(text)
        if m:
            return fn(m)
    # 「大一新生」这类已由第一组覆盖；「新生」不猜年级
    return None


def _semester(text, grade=None):
    m = _SEM_PAT.search(text)
    if m:
        return _CN_NUM[m.group(1)]
    if "这学期" in text or "本学期" in text:
        # 只能说「当前学期」，无学期号时不猜具体数字
        return None
    return None


def _path(text):
    """返回 (path, ambiguous 标记)。专升本→专插本；考编→记 ambiguous。"""
    ambiguous = []
    hit = []
    for p, words in _PATH_WORDS.items():
        if any(w in text for w in words):
            hit.append(p)
    if not hit:
        return None, ambiguous
    # 三个路径同时出现 → 判为「对比/选择」，取第一个但仍标 ambiguous
    path = hit[0]
    if "专升本" in text and path == "专插本":
        ambiguous.append("ambiguous_path")
    if path == "考编":
        ambiguous.append("ambiguous_path")
    if len(hit) > 1:
        ambiguous.append("multi_path")
    return path, ambiguous


def extract(raw_text):
    """把学生原话变成结构化实体。抽不到就留空，不猜。"""
    text = strip_polite(raw_text)
    majors = kb.detect_majors(text) if kb.available() else []
    colleges = kb.detect_colleges(text) if kb.available() else []

    major = majors[0] if majors else None
    grade = _grade(text)
    path, ambiguous = _path(text)
    semester = _semester(text, grade)
    college = colleges[0] if colleges else None
    # 学生只说「计算机学院的专业」而没点具体专业：不是「没专业」，是「专业在一片范围内」。
    # 记下该学院的专业清单，回答按共性给、能对上的点名，别退化成「未覆盖」。
    college_majors = kb.majors_of_college(college) if college else []

    # ---- 专业状态（三档）----
    # full       有培养方案册，课程/学分/证书都能查
    # basic_only 库里只有一行基本信息（所属学院/学费/标签/备注），没有培养方案
    # unknown    库里连一行都没有 —— 但这只说明「我们没收录」，不等于「学校没这个专业」
    major_guess, guess_why = None, ""
    if major:
        major_status = kb.major_status(major)
    else:
        known = kb.major_names() if kb.available() else []
        major_guess, guess_why = fuzzy.guess_major(text, known)
        major_status = "unknown" if major_guess else "none"

    missing = []
    if not major and not major_guess:
        missing.append("major")
    if grade is None:
        missing.append("grade")
    if not path:
        missing.append("path")
    missing.extend(ambiguous)
    # 说了学院、且该学院下确实有专业 → 不算「没给专业」。范围已经够窄，可以直接答，
    # 否则模型会把「没点具体专业」误读成「资料没有」，退回一句未覆盖。
    scope = "college" if (not major and college_majors) else ("major" if major else "none")
    if scope == "college":
        missing = [m for m in missing if m != "major"]

    time = {"semester": semester, "grade": grade}
    if re.search(r"\d{1,2}\s*月", text):
        time["month_mentioned"] = True   # 只作标记：U6 不许按月份推断（G11）

    return {
        "raw": raw_text,
        "text": text,
        "major": major,
        "majors": majors,
        # 库内对不上、但看起来确实是专业名的说法（无人机 / 云计算 / 集成电路…）。
        # 有它就别再问「你是哪个专业」，直接去公开资料查——学校官网有的专业
        # 我们不一定有册，回一句「学校没这个专业」是最糟的答法。
        "major_guess": major_guess,
        "major_status": major_status,
        "major_guess_why": guess_why,
        "college": college,
        "colleges": colleges,
        "college_majors": college_majors,
        "scope": scope,
        "grade": grade,
        "path": path,
        "semester": semester,
        "time": time,
        "missing": missing,
        "empty": not (major or major_guess or grade or path or colleges),
    }


def summary(ent):
    """一句话概述，写入链路日志。"""
    def v(x):
        return x if x not in (None, "") else "—"
    major = v(ent.get("major"))
    if not ent.get("major") and ent.get("major_guess"):
        major = "%s（库外·待联网查）" % ent["major_guess"]
    return "major=%s college=%s grade=%s path=%s sem=%s missing=%s" % (
        major,
        v(ent.get("college")),
        v(ent.get("grade")),
        v(ent.get("path")),
        v(ent.get("semester")),
        ",".join(ent.get("missing") or []) or "无",
    )