#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""v1.5.1 路由层复核补丁：事实型查询「学校有几个二级学院」不再被开场拦掉。

根因（2026-11-17 21:35 复核实测）：
  「学校一共有几个学院」→ 命中 groups.py 关键词「几个学院」→ 路由 AGENT-60-OFFICIAL
     → 答出 6 个二级学院 + 1 个产业学院，带来源。
  「学校有几个二级学院」→ 关键词表里没有「二级学院」，detect_group 与 route_agent
     都不命中 → orchestrator.py:1420 「零实体且无分组信号」→ W-M2 开场反问，
     根本没进检索，业务智能体提示词再怎么改也到不了这一步。

修法：在 A-概况分组信号与 AGENT-60-OFFICIAL 路由关键词里补校本事实词。
不改 orchestrator 的开场判定逻辑（避免影响真正「没头绪」的开场行为）。

用法：python apply_route_patch_v15b.py [--dry-run]   可重复执行、唯一命中校验。
"""
import argparse
import os
import sys

BASE = os.path.dirname(os.path.abspath(__file__))
TARGET = os.path.join(BASE, "groups.py")

PATCHES = [
    ("A-概况 分组信号",
     '''                "多大", "在校生", "建校", "历史", "有哪些学院", "有哪些专业", "专业设置",
                "重点专业", "办学"]),''',
     '''                "多大", "在校生", "建校", "历史", "有哪些学院", "有哪些专业", "专业设置",
                "重点专业", "办学",
                # v1.5.1：事实型查询不能因为「零实体」被 W-M2 开场挡回去
                "二级学院", "产业学院", "学院名单", "几个二级学院"]),'''),
    ("AGENT-60-OFFICIAL 路由",
     '''                           "建校", "在校生", "学校概况", "有哪些学院", "专业设置",
                           "重点专业", "办学定位", "学校多大"]),''',
     '''                           "建校", "在校生", "学校概况", "有哪些学院", "专业设置",
                           "重点专业", "办学定位", "学校多大",
                           # v1.5.1：与 A-概况 同步，保证事实型查询进检索
                           "二级学院", "产业学院", "学院名单", "几个二级学院"]),'''),
]


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--dry-run", action="store_true")
    a = ap.parse_args()
    t = open(TARGET, encoding="utf-8").read()
    print("=" * 74)
    print("v1.5.1 路由层补丁 %s" % ("【预演】" if a.dry_run else ""))
    print("=" * 74)
    ok = True
    for tag, old, new in PATCHES:
        n_old, n_new = t.count(old), t.count(new)
        if n_old == 1:
            state = "OK"
            if not a.dry_run:
                t = t.replace(old, new)
        elif n_old == 0 and n_new == 1:
            state = "SKIP 已应用"
        else:
            state = "WARN 命中 %d / 期望 1" % n_old
            ok = False
        print("  %-32s %-16s old=%d new=%d" % (tag, state, n_old, n_new))
    if not a.dry_run and ok:
        open(TARGET, "w", encoding="utf-8").write(t)
        print("\n已写入", TARGET)
    print("\n提示：groups.py 是模块级导入，需重启后端后生效。")
    return 0 if ok else 2


if __name__ == "__main__":
    sys.exit(main())
