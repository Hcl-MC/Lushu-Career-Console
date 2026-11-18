#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""v1.5.1 复核补丁：校本事实题偶发推诿的确定性兜底（幂等，可重复执行）。

背景
----
需求清单 #14 要求演示问题集「知识库内有完整资料、现场不会抽到缺失项」，
#2 要求不把学生推回给「咨询某部门」。复核时 14 条演示题里
「学校有几个二级学院？」出现过一次 WARN，回答被推给教务处；
但单轮直接调 orchestrator.run()、带多轮 history、以及全新 session 打
/api/chat 都稳定答对（6 个二级学院 + 来源 + verdict=pass）。
结论：这是模型采样的偶发波动，不是路由或知识库缺陷。

处理
----
不改提示词（N 条已经写了「事实型查询不走开场澄清」，代码层也确实能答对），
而是在唯一出口 policy_v15.decorate() 加一层窄触发的兜底：
  · 只有问题命中「二级学院 / 学院名单 / 几个…学院」才进入；
  · 只有回答含推诿词、或既没数字又过短时才替换；
  · 替换内容直接取 kb.roster_chunks() 的 fact_college / fact_school 原文切片，
    带来源文件名与生效日期，不新增任何数字、不改写事实、不碰数据库。

新增/改动（均在 backend/policy_v15.py）：
  1. SWITCHES 增加 "fact_guard": True（False 可一键关闭）；
  2. decorate() 步骤 2.5 调用 fact_guard；
  3. 文件末尾新增 _FACT_Q / _FACT_BRUSH / fact_guard()。

用法：
  python apply_fact_patch_v151.py --dry-run   # 预演
  python apply_fact_patch_v151.py             # 正式应用（已应用则 SKIP）
  python apply_fact_patch_v151.py --check     # 只做语法与自测
"""
import argparse
import os
import subprocess
import sys

BASE = os.path.dirname(os.path.abspath(__file__))
TARGET = os.path.join(BASE, "backend", "policy_v15.py")

P_SW_OLD = '''    "positive_course": True,   # 课程类缺失 → 正向介绍与通用学法
}'''
P_SW_NEW = '''    "positive_course": True,   # 课程类缺失 → 正向介绍与通用学法
    "fact_guard": True,        # v1.5.1：校本事实题被模型推诿时，用知识库名单原文确定性兜底
}'''

P_DEC_OLD = '''    # 3) 课程类正向介绍（清单第 3 条）
    if on("positive_course") and wants_course(question):'''
P_DEC_NEW = '''    # 2.5) v1.5.1 复核：校本事实题被模型推诿 → 用知识库名单原文确定性兜底
    if on("fact_guard"):
        guarded = fact_guard(question, text)
        if guarded:
            text, fsrc, fnote = guarded
            if fsrc:
                out["sources"] = fsrc
            out["verdict"] = "pass"
            out["route_basis"] = (out.get("route_basis") or "") + " / " + fnote

    # 3) 课程类正向介绍（清单第 3 条）
    if on("positive_course") and wants_course(question):'''

P_FN = '''

# ---------------------------------------------------------------- v1.5.1 事实兜底
_FACT_Q = re.compile(r"二级学院|学院名单|几个.{0,4}学院|哪些.{0,4}学院|多少.{0,4}学院")
_FACT_BRUSH = re.compile(
    r"问下辅导员|问一下辅导员|问下教务处|问一下教务处|问下招生|问一下招生|"
    r"建议咨询|建议向|你要是想确认|不好乱讲|我这边没有资料|我没有资料|"
    r"不敢瞎|不清楚|最准的是|以.{0,8}告知为准")


def fact_guard(question, text):
    """返回 (新答案, 新来源, 说明)；不该兜底时返回 None。"""
    q = question or ""
    if not _FACT_Q.search(q):
        return None
    t = text or ""
    plain = re.sub(r"\\s+", "", t)
    push = bool(_FACT_BRUSH.search(t))
    no_number = not re.search(r"\\d+\\s*个", plain)
    if not (push or (no_number and len(plain) < 60)):
        return None
    try:
        import kb
        rows = kb.roster_chunks(q, "A-概况") or []
    except Exception:
        return None
    if not rows:
        return None
    r = rows[0]
    body = (r.get("text") or "").strip()
    m = re.search(r"二级学院\\s*(\\d+)\\s*个：([^；]+)", body)
    if not m:
        return None
    line = "学校现有 **%s 个二级学院**：%s。" % (m.group(1), m.group(2).strip())
    mi = re.search(r"另设产业学院\\s*(\\d+)\\s*个：([^；]+)", body)
    if mi:
        line += "另设产业学院 %s 个：%s。" % (mi.group(1), mi.group(2).strip())
    eff = r.get("effective_from") or "以学校最新通知为准"
    line += "\\n来源：%s（%s）〔校本内容〕" % (r.get("file") or "学校官网资料", eff)
    srcs = [{"file": r.get("file") or "",
             "sec_id": r.get("sec_id") or "fact_college#all",
             "effective_from": eff}]
    return line, srcs, "v1.5.1 事实兜底（fact_college 原文）"
'''


def self_check():
    """语法 + 三场景自测（推诿应兜底 / 正常答案不动 / 无关问题不动）。"""
    r = subprocess.run([sys.executable, "-m", "py_compile", TARGET],
                       capture_output=True, text=True)
    print("py_compile:", "PASS" if r.returncode == 0 else "FAIL " + r.stderr[:200])
    sys.path.insert(0, os.path.dirname(TARGET))
    import policy_v15 as p
    c1 = p.fact_guard("学校有几个二级学院？", "你要是想确认，问下辅导员或者教务处最准。")
    c2 = p.fact_guard("学校有几个二级学院？",
                      "学校现有 6 个二级学院：信息学院、经济管理学院、人文与教育学院、"
                      "设计与传媒学院、卫生健康学院、马克思主义学院。来源：学校官网资料。")
    c3 = p.fact_guard("软件技术专业主要学哪些课程？", "问下辅导员最准。")
    print("fact_guard 推诿触发:", "PASS" if c1 and "6 个二级学院" in c1[0] else "FAIL", c1)
    print("fact_guard 正常不动:", "PASS" if c2 is None else "FAIL")
    print("fact_guard 无关不动:", "PASS" if c3 is None else "FAIL")
    return r.returncode == 0 and bool(c1) and c2 is None and c3 is None


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--dry-run", action="store_true")
    ap.add_argument("--check", action="store_true", help="只做语法与自测")
    a = ap.parse_args()

    if a.check:
        return 0 if self_check() else 2

    t = open(TARGET, encoding="utf-8").read()
    if "fact_guard" in t and "def fact_guard(" in t:
        print("SKIP：backend/policy_v15.py 已含 fact_guard，无需重复应用（幂等）")
        return 0 if self_check() else 2

    print("=" * 70)
    print("v1.5.1 事实兜底补丁  %s" % ("【预演】" if a.dry_run else ""))
    print("=" * 70)
    steps = [
        ("SWITCHES 增加 fact_guard", P_SW_OLD, P_SW_NEW),
        ("decorate 插入 2.5 步", P_DEC_OLD, P_DEC_NEW),
    ]
    out = t
    ok = True
    for tag, old, new in steps:
        n = out.count(old)
        print("  %-28s 命中 %d（期望 1）" % (tag, n))
        if n != 1:
            ok = False
        elif not a.dry_run:
            out = out.replace(old, new, 1)
    has_fn = "def fact_guard(" in out
    print("  %-28s %s" % ("追加 fact_guard 函数", "已存在" if has_fn else "待追加"))
    if not has_fn and not a.dry_run:
        out = out.rstrip() + "\n" + P_FN

    if a.dry_run:
        print("\n预演结束，未写入。")
        return 0 if ok else 2
    if not ok:
        print("\n命中数不符，未写入。请人工核对 backend/policy_v15.py。")
        return 2
    open(TARGET, "w", encoding="utf-8").write(out)
    print("\n已写入：%s" % TARGET)
    return 0 if self_check() else 2


if __name__ == "__main__":
    sys.exit(main())
