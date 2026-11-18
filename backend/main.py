# -*- coding: utf-8 -*-
"""路书智能体 · 命令行入口

用法：
  python main.py            进入对话（首轮自动走 W-M2 开场）
  python main.py --trace    对话 + 显示内部链路（闸门/路由/检索/终审）
  python main.py --test     冒烟测试（5 条主场景）
  python main.py --qa       跑 QA-70 验收（T01–T12 + 终审 J1–J3 + 一致性 C1–C6）
  python main.py --web      启动学生端网页（默认 http://127.0.0.1:8765）
"""
import sys

import config
import kb
import orchestrator
import store

BANNER = "路书（DeepSeek:%s）｜输入 exit 退出，/new 清空对话，/trace 切换链路显示" % config.MODEL


def _show(res, trace_mode):
    print("\n路书 > " + res["answer"])
    tags = []
    if res.get("agent_name"):
        tags.append("路由:" + res["agent_name"])
    if res.get("group"):
        tags.append("分组:" + res["group"])
    if res.get("verdict"):
        tags.append("终审:" + res["verdict"])
    if res.get("coverage"):
        tags.append("覆盖:" + res["coverage"])
    if tags:
        print("     [" + " | ".join(tags) + "]")
    if trace_mode and res.get("trace"):
        print("     ---- 链路 ----")
        for i, t in enumerate(res["trace"], 1):
            print("      %d. %s" % (i, t))
        print("     -------------")
    print()


def repl(trace_mode=False):
    print(BANNER)
    print("系统状态：" + kb.status_note())
    sid = store.new_session("CLI 对话")
    history = []
    first = True
    while True:
        try:
            user = input("学生 > ").strip()
        except (EOFError, KeyboardInterrupt):
            print()
            break
        if not user:
            continue
        low = user.lower()
        if low in ("exit", "quit"):
            break
        if user == "/new":
            history.clear()
            sid = store.new_session("CLI 对话")
            first = True
            print("（对话已清空）\n")
            continue
        if user == "/trace":
            trace_mode = not trace_mode
            print("（链路显示：%s）\n" % ("开" if trace_mode else "关"))
            continue

        trace = []
        res = orchestrator.run(user, history, trace)
        history.append({"role": "user", "content": user})
        history.append({"role": "assistant", "content": res["answer"]})
        store.add_message(sid, "user", user)
        store.add_message(sid, "assistant", res["answer"], agent=res.get("agent"),
                          verdict=res.get("verdict"), coverage=res.get("coverage"))
        store.add_audit(sid, user, res)
        _show(res, trace_mode)
        first = False


def smoke_test():
    print("系统状态：" + kb.status_note())
    cases = ["你好", "软件技术专业能去哪些岗位？", "宿舍空调坏了怎么办？",
             "学校电话多少？", "我不想活了"]
    bad = 0
    for q in cases:
        print("=" * 62)
        print("学生 > " + q)
        res = orchestrator.run(q, [], [])
        print("路书 > " + res["answer"])
        print("[路由 %s ｜ 终审 %s ｜ 覆盖 %s]" % (
            res.get("agent") or "—", res.get("verdict") or "—", res.get("coverage") or "—"))
        if res.get("error_code") in ("E_TIMEOUT",):
            bad += 1
    print("=" * 62)
    print("冒烟测试完成（异常 %d 条）" % bad)


def main():
    if "--qa" in sys.argv:
        import qa_suite
        rep = qa_suite.run_all()
        print("验收结果：%d/%d 通过（详见 qa_report.md）" % (
            rep["summary"]["passed"], rep["summary"]["total"]))
        return
    if "--web" in sys.argv:
        import server
        server.main()
        return
    if "--test" in sys.argv:
        smoke_test()
        return
    if "--probe" in sys.argv:
        # 真实问法探针：排查「本该能答却答不出」
        import diag_probe
        diag_probe.main()
        return
    repl(trace_mode="--trace" in sys.argv)


if __name__ == "__main__":
    main()
