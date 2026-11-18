#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""路书 v1.5 原链接原地升级 · 上线自检（只读）。

用法：python 路书_上线自检_v1.5.py

在按《上线操作清单_原链接原地升级_v1.5.md》执行完毕后运行，用于确认：
  1. 两条原链接是否都升级到 v1.5（新增 /api/v15/* 接口是否 200）；
  2. 链接2 是否追平链接1（/api/stats 由 404 变 200）；
  3. 两条链接的知识库进度是否一致（文档数 / 分节数 / 表数）；
  4. 原地址与 sharecode 是否仍可访问。

只发 GET 请求，不改动线上任何内容。不带 sharecode 会被平台网关拦成 403，
本脚本已自动带上。
"""
import json
import sys
import urllib.error
import urllib.request

LINKS = [
    ("链接1", "https://a97a104570231ed16.app.workbuddy.host", "X3L352DJ3C"),
    ("链接2", "https://wbapp-w0ik1tq7xcaput3eakpthe.app.workbuddy.host", "VSCWG36C44"),
]

# (路径, 说明, 是否 v1.5 新增)
CHECKS = [
    ("/",                   "首页",                     False),
    ("/api/stats",          "统计接口（v1.4 新增）",     False),
    ("/api/kb/overview",    "知识库概览（v1.4 新增）",   False),
    ("/api/v15/majors",     "专业下拉（v1.5）",          True),
    ("/api/v15/quick",      "热门问题（v1.5）",          True),
    ("/api/v15/demo",       "演示问题集（v1.5）",        True),
    ("/api/v15/gaps",       "缺失台账（v1.5）",          True),
    ("/api/v15/provenance", "来源与时效规则（v1.5）",    True),
]


def get(base, sharecode, path):
    sep = "&" if "?" in path else "?"
    url = base + path + sep + "sharecode=" + sharecode
    try:
        req = urllib.request.Request(
            url, headers={"User-Agent": "lushu-v15-check/1.0"})
        with urllib.request.urlopen(req, timeout=15) as r:
            return r.status, r.read(65536).decode("utf-8", "ignore")
    except urllib.error.HTTPError as e:
        return e.code, ""
    except Exception as e:
        return -1, str(e)


def as_json(body):
    try:
        return json.loads(body)
    except Exception:
        return None


def main():
    results = {}
    all_ok = True
    for name, base, sc in LINKS:
        print("=" * 74)
        print("%s  %s" % (name, base))
        print("=" * 74)
        results[name] = {}
        for path, desc, _is_v15 in CHECKS:
            code, body = get(base, sc, path)
            ok = code == 200
            if not ok:
                all_ok = False
            results[name][path] = (code, body)
            mark = "OK" if ok else "未生效（HTTP %s）" % code
            print("  %-30s %s" % (desc, mark))
        ov = as_json(results[name].get("/api/kb/overview", (0, ""))[1])
        st = as_json(results[name].get("/api/stats", (0, ""))[1])
        if ov:
            print("  -> 知识库：%s 文档 / %s 分节 / %s 表" %
                  (ov.get("docs", "?"), ov.get("sections", "?"), ov.get("tables", "?")))
        if st:
            print("  -> 审计：total=%s  覆盖率=%s%%" %
                  (st.get("total", "?"), st.get("covered_pct", "?")))
        print()

    # 进度一致性对比：以知识库口径为准
    print("=" * 74)
    print("进度一致性对比")
    print("=" * 74)
    ov1 = as_json(results["链接1"].get("/api/kb/overview", (0, ""))[1]) or {}
    ov2 = as_json(results["链接2"].get("/api/kb/overview", (0, ""))[1]) or {}
    consistent = True
    for k, label in [("docs", "文档数"), ("sections", "分节数"), ("tables", "表数")]:
        a, b = ov1.get(k), ov2.get(k)
        same = a is not None and b is not None and a == b
        if not same:
            consistent = False
        print("  %-8s 链接1=%-6s 链接2=%-6s %s" %
              (label, a, b, "一致" if same else "不一致"))
    print()
    print("  说明：/api/stats 的 total 会因各自后续访问产生新日志而不同，属正常；")
    print("        判断进度一致以知识库文档数 / 分节数 / 表数为准。")
    print()

    print("=" * 74)
    if all_ok and consistent:
        print("结论：两条链接均已升级到 v1.5，知识库进度一致，地址与 sharecode 未变。")
        rc = 0
    elif all_ok:
        print("结论：v1.5 接口已生效，但两条链接知识库进度仍不一致。")
        print("      请确认追平步骤是否带 --link1，并核对链接1 实际在用的 db 文件。")
        rc = 1
    else:
        print("结论：仍有接口未生效。请确认已按《上线操作清单》执行，")
        print("      并检查后端 server.py 是否已用新代码重启（发布进程不要动）。")
        rc = 1
    print("=" * 74)
    print("提示：不带 sharecode 的请求会被平台网关拦成 403，本脚本已自动带上。")
    return rc


if __name__ == "__main__":
    sys.exit(main())
