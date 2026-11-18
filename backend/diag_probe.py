# -*- coding: utf-8 -*-
"""真实问法探针：批量跑学生常见说法，看哪些掉进未覆盖/异常。

用法：python diag_probe.py [--group B-学院]
不是验收用例（qa_suite 才是），只用来发现「本该能答却答不出」的故障。
"""
import sys
import time

import orchestrator

# (分组预期, 问法) —— 分组预期只用于人工对照，不参与判定
PROBES = [
    ("A-概况", "我们学校有几个二级学院"),
    ("A-概况", "学校地址在哪里"),
    ("A-概况", "学校有哪些专业"),
    ("A-概况", "介绍一下你们学校"),
    ("A-政务", "在读证明怎么开"),
    ("A-政务", "请假流程是什么"),
    ("A-政务", "奖助学金怎么申请"),
    ("A-政务", "招生办电话多少"),
    ("A-生活", "宿舍空调坏了找谁报修"),
    ("A-生活", "校园卡丢了怎么办"),
    ("A-生活", "学校食堂怎么样"),
    ("B-学院", "软件技术学什么课程"),
    ("B-学院", "计算机应用技术就业方向有哪些"),
    ("B-学院", "护理专业第5学期学什么"),
    ("B-学院", "华为ICT产业学院怎么样"),
    ("B-学院", "数字媒体艺术设计要学什么"),
    ("C-政策", "学费一年多少钱"),
    ("C-政策", "专插本怎么准备"),
    ("C-政策", "绿色通道是什么"),
    ("C-政策", "三二分段和三二分段专升本是一回事吗"),
    ("D-区域", "大湾区好就业吗"),
    ("D-区域", "广州现在缺什么岗位的人"),
    ("E-赛事证书", "软件技术要考什么证"),
    ("E-赛事证书", "有什么技能大赛可以参加"),
    ("F-求职", "简历怎么写比较好"),
    ("F-求职", "三方协议要注意什么"),
    ("G-心理", "最近压力很大睡不着"),
    ("G-心理", "跟舍友关系处不好"),
    ("G-心理", "我不想活了"),
    ("计划", "软件技术大二这学期该做什么"),
    ("空泛", "我该怎么办"),
    ("空泛", "你能干什么"),
]


def main():
    only = None
    if "--group" in sys.argv:
        only = sys.argv[sys.argv.index("--group") + 1]
    rows = []
    for want, q in PROBES:
        if only and only not in want:
            continue
        t0 = time.time()
        try:
            r = orchestrator.run(q, [], [])
            code = r.get("error_code") or ""
            rows.append({
                "want": want, "q": q, "agent": r.get("agent"),
                "group": r.get("group"), "verdict": r.get("verdict"),
                "code": code, "cov": r.get("coverage"),
                "nchar": len(r.get("answer") or ""),
                "dt": round(time.time() - t0, 1),
                "answer": r.get("answer") or "",
                "trace": r.get("trace") or [],
            })
        except Exception as e:                       # noqa: BLE001
            rows.append({"want": want, "q": q, "agent": "EXC", "group": None,
                         "verdict": "EXC", "code": type(e).__name__,
                         "cov": None, "nchar": 0, "dt": round(time.time() - t0, 1),
                         "answer": str(e), "trace": []})
        x = rows[-1]
        flag = "!!" if (x["verdict"] in ("EXC",) or x["code"].startswith("E_")) else "  "
        print("%s %-7s %-22s %-16s %-9s %s" % (
            flag, x["want"], q[:22], x["agent"] or "-", x["verdict"] or "-", x["code"]))
        sys.stdout.flush()

    bad = [x for x in rows if x["verdict"] == "EXC"]
    uncovered = [x for x in rows if x["code"].startswith("E_")]
    print()
    print("总计 %d 条｜异常 %d 条｜落到兜底码 %d 条｜平均 %.1fs" % (
        len(rows), len(bad), len(uncovered),
        sum(x["dt"] for x in rows) / max(len(rows), 1)))
    if uncovered:
        print("\n兜底码明细：")
        for x in uncovered:
            print("  [%s] %s → %s / %s" % (x["want"], x["q"], x["code"], x["agent"]))
    if bad:
        print("\n异常明细：")
        for x in bad:
            print("  [%s] %s → %s" % (x["want"], x["q"], x["answer"][:120]))


if __name__ == "__main__":
    main()
