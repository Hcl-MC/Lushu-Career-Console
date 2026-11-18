#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""v1.5 演示问题集逐条实测（需求清单 #14）。

背景：backend/assets/demo_questions_v1.5.json 的 usage 写了
「演示前先跑 verify_demo_v15.py 逐条实测」，但 v1.5 首轮并未生成该脚本，
导致「14 条都有完整资料、现场不会抽到缺失项」这一结论没有证据。
本脚本补上这个能力，并把结果写成可留痕的报告。

用法：python verify_demo_v15.py [--base http://127.0.0.1:3100] [--report 报告路径]

判定：
  FAIL  学费金额 / 缺失声明 / 模型自述推诿 / 无实质内容
  WARN  政策类推测句式（无来源的「一般在/通常为」）、事实题被反问带过
  PASS  其余
只有 FAIL 的题需要移出演示池或修口径。
"""
import argparse
import json
import os
import re
import sys
import urllib.request

BASE_DIR = os.path.dirname(os.path.abspath(__file__))
ASSET = os.path.join(BASE_DIR, "backend", "assets", "demo_questions_v1.5.json")

# 学生可见文本里不允许出现的词（比 验证改进_v1.5.py 的旧词表更全）
BAD = (
    "现有资料未覆盖", "本库未收录", "知识库未收录", "知识库未标注",
    "没收录", "未收录", "库里没有", "资料里没有", "暂无相关记录",
    "没查到", "查不到", "瞎猜", "瞎报", "不敢", "怕说错", "猜的数",
    "凭印象", "不好乱讲", "我这边没有资料", "我没有资料",
    "这轮没查完", "稍等再问我一次", "自行了解", "建议咨询", "建议向",
    "学校没有这个专业", "不猜", "只回答知识库里有的",
    # 把学生推回去的兜底（COMMON K 明禁），复核时发现「问下辅导员或者教务处最准」漏检
    "问下辅导员", "问一下辅导员", "问下教务处", "问一下教务处",
    "问下招生", "问下老师", "问一下老师",
)
TUITION = re.compile(r"\d{3,6}\s*元|24800|23800|学费\s*\d|收费\s*\d|一年要交\s*\d")
POLICY_WORDS = ("专插本", "报名", "考编", "分数线", "招生", "升学")
SPECULATE = ("一般在", "通常为", "一般安排在", "通常含", "一般安排", "通常为")
FACT_QUESTIONS = ("几个", "哪些", "有什么", "多少", "怎么办", "什么时候")


def post(base, ep, data):
    req = urllib.request.Request(
        base + ep, data=json.dumps(data, ensure_ascii=False).encode("utf-8"),
        headers={"Content-Type": "application/json"}, method="POST")
    with urllib.request.urlopen(req, timeout=180) as r:
        return json.loads(r.read())


def load_questions():
    d = json.load(open(ASSET, encoding="utf-8"))
    out = []
    for g in d.get("groups", []):
        group = g.get("group") or g.get("name") or ""
        for q in g.get("questions", []):
            if isinstance(q, str):
                out.append((group, q))
            elif isinstance(q, dict):
                out.append((group, q.get("q") or q.get("question") or ""))
    return out


def judge(q, ans, verdict):
    issues, warns = [], []
    if TUITION.search(ans):
        issues.append("出现收费/学费金额")
    hits = [w for w in BAD if w in ans]
    if hits:
        issues.append("残留缺失/推诿表述：" + "、".join(hits[:4]))
    plain = re.sub(r"\s+", "", ans)
    if len(plain) < 40:
        issues.append("回答过短，无实质内容")
    if any(w in q for w in POLICY_WORDS) and any(s in ans for s in SPECULATE):
        warns.append("政策类出现『一般在/通常为』推测句式，需确认是否带来源")
    if verdict == "clarify" and any(w in q for w in FACT_QUESTIONS):
        warns.append("事实型问题被澄清反问带过，演示时建议换题或补资料")
    return ("FAIL" if issues else ("WARN" if warns else "PASS")), issues, warns


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--base", default="http://127.0.0.1:3100")
    ap.add_argument("--report", default=os.path.join(BASE_DIR, "演示题验证报告_v1.5.md"))
    a = ap.parse_args()
    base = a.base.rstrip("/")

    qs = load_questions()
    print("=" * 78)
    print("v1.5 演示问题集逐条实测  |  %d 条  |  %s" % (len(qs), base))
    print("=" * 78)

    rows = []
    for i, (group, q) in enumerate(qs, 1):
        ans, verdict, err = "", "", ""
        for attempt in (1, 2):
            try:
                r = post(base, "/api/chat", {"message": q})
                ans = r.get("answer") or ""
                verdict = r.get("verdict") or ""
                break
            except Exception as e:
                err = "%s: %s" % (type(e).__name__, str(e)[:80])
        if not ans:
            st, issues, warns = "FAIL", ["请求失败：" + err], []
        else:
            st, issues, warns = judge(q, ans, verdict)
        rows.append((i, group, q, st, verdict, issues, warns, ans))
        print("\n%2d. [%s] %s" % (i, group, q))
        print("    %s  verdict=%s  %s" % (st, verdict,
              ("; ".join(issues + warns)) or "合规"))
        print("    " + ans.replace("\n", " | ")[:260])

    passed = sum(1 for r in rows if r[3] == "PASS")
    warned = sum(1 for r in rows if r[3] == "WARN")
    failed = sum(1 for r in rows if r[3] == "FAIL")
    print("\n" + "=" * 78)
    print("汇总：PASS %d / WARN %d / FAIL %d  （共 %d 条）" %
          (passed, warned, failed, len(rows)))
    print("=" * 78)

    # 写留痕报告
    lines = [
        "# v1.5 演示问题集逐条实测报告",
        "",
        "> 依据：《智能体工作台改进需求清单》#14「准备一套知识库内有完整资料的演示问题集」。",
        "> 首轮 v1.5 只在 `demo_questions_v1.5.json` 里标注了命中位置，未逐条实测；",
        "> 且 `usage` 引用了当时并不存在的 `verify_demo_v15.py`。本轮补脚本并真实跑。",
        "> 服务：%s ｜ 用例来源：backend/assets/demo_questions_v1.5.json" % base,
        "",
        "## 判定口径",
        "",
        "- **FAIL**：出现学费/收费金额、残留「未收录/库里没有/不好乱讲」等缺失或推诿表述、回答无实质内容。",
        "- **WARN**：政策类出现「一般在/通常为」这类无来源的推测句式；事实型问题被澄清反问带过。",
        "- **PASS**：以上均未命中。",
        "",
        "## 汇总",
        "",
        "| 结果 | 条数 |",
        "|---|---|",
        "| PASS | %d |" % passed,
        "| WARN | %d |" % warned,
        "| FAIL | %d |" % failed,
        "| 合计 | %d |" % len(rows),
        "",
        "## 逐条结果",
        "",
        "| # | 分组 | 问题 | 结果 | verdict | 说明 |",
        "|---|---|---|---|---|---|",
    ]
    for i, group, q, st, verdict, issues, warns, _ans in rows:
        note = "；".join(issues + warns) or "合规"
        lines.append("| %d | %s | %s | %s | %s | %s |" %
                     (i, group, q.replace("|", "\\|"), st, verdict,
                      note.replace("|", "\\|")))
    lines += ["", "## 回答摘录", ""]
    for i, group, q, st, verdict, issues, warns, ans in rows:
        lines += ["### %d. %s [%s]" % (i, q, st), "",
                  "```", ans.strip(), "```", ""]
    open(a.report, "w", encoding="utf-8").write("\n".join(lines))
    print("报告已写入：%s" % a.report)
    return 0 if failed == 0 else 2


if __name__ == "__main__":
    sys.exit(main())
