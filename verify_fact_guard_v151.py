#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""v1.5.1 事实兜底稳定性采样：同一道学院名单题连续打 6 次。

为什么需要它：复核时 14 条演示题里出现过一次「学校有几个二级学院？」
被推给教务处的 WARN，但单轮/带历史/全新 session 单独打都答对，
判定为模型采样偶发波动。加了 policy_v15.fact_guard 之后，需要证明
「连续多次也不会翻车」，而不是靠一次通过下结论。

用法：python verify_fact_guard_v151.py [--base http://127.0.0.1:3100] [--n 6]
"""
import argparse
import json
import urllib.request

QUESTION = "学校有几个二级学院？"


def ask(base, q):
    req = urllib.request.Request(
        base + "/api/chat",
        data=json.dumps({"message": q}, ensure_ascii=False).encode("utf-8"),
        headers={"Content-Type": "application/json"}, method="POST")
    with urllib.request.urlopen(req, timeout=180) as r:
        return json.loads(r.read())


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--base", default="http://127.0.0.1:3100")
    ap.add_argument("--n", type=int, default=6)
    a = ap.parse_args()
    base = a.base.rstrip("/")

    print("=" * 70)
    print("v1.5.1 事实兜底稳定性采样 | %d 次 | %s" % (a.n, QUESTION))
    print("=" * 70)
    good = 0
    for i in range(1, a.n + 1):
        try:
            d = ask(base, QUESTION)
        except Exception as e:
            print("%2d. ERROR %s" % (i, e))
            continue
        ans = d.get("answer") or ""
        ok = ("6 个二级学院" in ans) and d.get("verdict") == "pass"
        good += bool(ok)
        # 推诿残留词检查
        brush = [w for w in ("问下辅导员", "问下教务处", "建议咨询", "你要是想确认",
                             "不好乱讲", "没有资料") if w in ans]
        print("%2d. %s  verdict=%-9s 6个=%-3s 推诿=%s" %
              (i, "PASS" if ok else "FAIL", d.get("verdict"),
               "是" if "6 个二级学院" in ans else "否", brush or "无"))
        print("    " + ans.replace("\n", " | ")[:170])
    print("\n汇总：%d/%d 稳定命中" % (good, a.n))
    print("=" * 70)
    return 0 if good == a.n else 2


if __name__ == "__main__":
    import sys
    sys.exit(main())
