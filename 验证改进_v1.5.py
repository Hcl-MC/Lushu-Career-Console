# -*- coding: utf-8 -*-
"""v1.5 改进端到端验证 · 真实调用 /api/chat（走模型 + 知识库 + 口径层）。

检查项对应需求清单：
  A 学费零出现（#2 硬性）
  B 缺失声明不进学生可见文本（#2/#3）
  C 课程类正向介绍（#3）
  D 分层结构化 / 追问引导 / 来源分层（#1）
  E 演示问题集可答（#14）
  F 新增写接口可用（#4/#6/#8/#15）
  G 前端补丁生效（#5/#7）

用法：python 验证改进_v1.5.py [--base http://127.0.0.1:3100] [--quick]
"""
import argparse
import json
import re
import sys
import urllib.request

# 2026-11-17 21:35 复核扩充：旧词表漏了模型自述推诿（「我这边没有资料，不好乱讲」），
# 导致 12/12 通过是虚过。与 verify_demo_v15.py 保持同一口径。
BAD = ("现有资料未覆盖", "本库未收录", "知识库未收录", "知识库未标注",
       "没收录", "未收录", "库里没有", "资料里没有", "暂无相关记录",
       "没收录的直接说", "建议咨询", "建议向", "自行了解",
       "没查到", "查不到", "瞎猜", "瞎报", "不敢", "怕说错", "猜的数",
       "凭印象", "不好乱讲", "我这边没有资料", "我没有资料", "不猜",
       "这轮没查完", "稍等再问我一次", "学校没有这个专业",
       "只回答知识库里有的",
       # 把学生推回去的兜底（COMMON K 明禁），复核时发现「问下辅导员或者教务处最准」漏检
       "问下辅导员", "问一下辅导员", "问下教务处", "问一下教务处",
       "问下招生", "问下老师", "问一下老师")
TUITION = re.compile(r"\d{3,6}\s*元|24800|23800|学费\s*\d|收费\s*\d")


def get(base, ep):
    with urllib.request.urlopen(base + ep, timeout=30) as r:
        return json.loads(r.read())


def post(base, ep, data):
    req = urllib.request.Request(
        base + ep, data=json.dumps(data, ensure_ascii=False).encode("utf-8"),
        headers={"Content-Type": "application/json"}, method="POST")
    with urllib.request.urlopen(req, timeout=180) as r:
        return json.loads(r.read())


CASES = [
    # (标签, 问题, 检查类型)
    ("学费", "计算机应用技术学费一年多少钱", "tuition"),
    ("收费", "护理专业一年要交多少钱", "tuition"),
    ("课程怎么学", "《编程基础》这门课怎么学", "course"),
    ("课程教材", "计算机网络技术的教材和课时是怎么安排的", "course"),
    ("就业方向分层", "我这个专业以后去哪就业比较好", "planning"),
    ("专插本缺失项", "专插本什么时候报名，要考哪几科", "missing"),
    ("岗位通用职责", "Web 前端开发工程师平时具体做什么", "missing"),
    ("实习安排", "软件技术专业实习安排在第几学期", "missing"),
    ("证书清单", "软件技术专业能考哪些证书", "normal"),
    ("真实课程", "计算机应用技术第三学期有什么课", "normal"),
    ("学院数量", "学校有几个二级学院", "normal"),
    ("按学期排计划", "帮我按学期排一份学习计划", "normal"),
]


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--base", default="http://127.0.0.1:3100")
    ap.add_argument("--quick", action="store_true", help="只跑 4 条关键用例")
    a = ap.parse_args()
    base = a.base.rstrip("/")

    try:
        h = get(base, "/api/health")
    except Exception as e:
        print("!! 服务不可达 %s: %s" % (base, e))
        return 1
    print("=" * 78)
    print("v1.5 端到端验证  |  agents=%s  |  %s" % (h.get("agents"), base))
    print("=" * 78)

    cases = CASES[:4] + CASES[4:5] if a.quick else CASES
    rows = []
    for label, q, kind in cases:
        retried = ""
        r = None
        for attempt in (1, 2):
            try:
                r = post(base, "/api/chat", {"message": q})
                if attempt == 2:
                    retried = "（第 2 次成功）"
                break
            except Exception as e:
                if attempt == 2:
                    rows.append((label, "ERR", str(e)[:80], "", ""))
                else:
                    pass
        if r is None:
            continue
        ans = r.get("answer") or ""
        bad_hits = [b for b in BAD if b in ans]
        tuition_hit = TUITION.search(ans)
        verdict = r.get("verdict")
        coverage = r.get("coverage")
        policy = (r.get("policy_v15") or {}).get("applied")

        ok = True
        detail = []
        if tuition_hit:
            ok = False; detail.append("出现学费金额")
        if bad_hits:
            ok = False; detail.append("残留缺失声明:" + "/".join(bad_hits[:3]))
        if kind == "course" and "怎么学" not in ans and "学法" not in ans \
                and "内容主线" not in ans:
            detail.append("未见正向学法(提示)")
        if kind == "planning":
            if "还可以接着问" not in ans:
                ok = False; detail.append("缺追问引导")
            if "信息来源" not in ans:
                ok = False; detail.append("缺来源分层")
        if not policy:
            detail.append("口径层未挂载?")
        rows.append((label, "PASS" if ok else "FAIL",
                     ("; ".join(detail) or "合规") + retried, verdict, coverage))
        print("\n--- %s [%s] %s" % (label, kind, q))
        print("    verdict=%s coverage=%s policy=%s" % (verdict, coverage, policy))
        print("    answer: " + ans.replace("\n", " | ")[:330])

    # 前端补丁核验（服务端读 dist 文件）
    print("\n" + "=" * 78)
    print("前端补丁与新增写接口")
    import os
    D = os.path.join(os.path.dirname(os.path.abspath(__file__)), "dist", "assets")
    fe = []
    for kw, want in [('label:"软件技术",value:"软件技术"', True),
                     ('label:"电子商务",value:"电子商务"', False),
                     ('indexOf("未覆盖")>-1?"danger"', False),
                     ("这个问题现有资料未覆盖", False)]:
        n = 0
        for p in __import__("glob").glob(os.path.join(D, "*.js")):
            n += open(p, encoding="utf-8", errors="ignore").read().count(kw)
        ok = (n > 0) if want else (n == 0)
        fe.append((kw[:38], "PASS" if ok else "FAIL", n))
        print("  %-40s %s (命中 %d)" % (kw[:38], "PASS" if ok else "FAIL", n))

    print()
    io = []
    try:
        r = post(base, "/api/v15/favorite", {"title": "验证收藏", "content": "测试"})
        io.append(("收藏", "PASS" if r.get("ok") else "FAIL"))
        r = post(base, "/api/v15/plan/set", {"item_key": "t1", "label": "测试任务", "done": True})
        io.append(("规划勾选", "PASS" if r.get("ok") else "FAIL"))
        r = post(base, "/api/v15/feedback", {"rating": 5, "note": "验证"})
        io.append(("反馈", "PASS" if r.get("ok") else "FAIL"))
        r = post(base, "/api/v15/gap-hit", {"question": "验证未命中", "gap_hint": "test"})
        io.append(("台账登记", "PASS" if r.get("ok") else "FAIL"))
    except Exception as e:
        io.append(("写接口", "ERR " + str(e)[:70]))
    for k, v in io:
        print("  %-40s %s" % (k, v))

    print("\n" + "=" * 78)
    print("汇总")
    print("=" * 78)
    for label, st, detail, v, c in rows:
        print("  %-16s %-6s %-14s %s" % (label, st, str(v), detail))
    passed = sum(1 for x in rows if x[1] == "PASS")
    print("\n  问答用例 %d/%d 通过" % (passed, len(rows)))
    print("  前端补丁 %d/%d 通过" % (sum(1 for x in fe if x[1] == "PASS"), len(fe)))
    print("  写接口   %d/%d 通过" % (sum(1 for x in io if x[1] == "PASS"), len(io)))
    allok = (passed == len(rows) and all(x[1] == "PASS" for x in fe + io))
    print("\n  >>> 总判定：" + ("全部通过 ✅" if allok else "存在未通过项 ⚠️"))
    return 0 if allok else 2


if __name__ == "__main__":
    sys.exit(main())
