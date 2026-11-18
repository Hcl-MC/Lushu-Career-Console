# -*- coding: utf-8 -*-
"""把 v1.5 改进应用到原工程（跨平台，Windows/Linux 均可）。

用法：
  python 一键改进_v1.5.py --target <原工程根目录> --dry-run   # 预演
  python 一键改进_v1.5.py --target <原工程根目录>               # 正式

做四件事：
  1. 备份目标工程里将被覆盖的文件到 <target>/backup_v15_时间戳/
  2. 覆盖 backend 下改过的 py / prompts / assets
  3. 覆盖 dist（前端已打好补丁；若目标 dist 与基线不同，只覆盖同名 JS，不齐就整体覆盖）
  4. 预演模式只报告，不写任何文件

不做：不重启进程、不重新发布、不碰知识库 db、不碰 .env（含 API Key）。
链接地址与 sharecode 因此保持不变。
"""
import argparse
import hashlib
import os
import shutil
import sys
import time

BASE = os.path.dirname(os.path.abspath(__file__))
SRC_BACKEND = os.path.join(BASE, "backend")
SRC_DIST = os.path.join(BASE, "dist")

# 需要覆盖的后端文件（相对 backend/）
BACKEND_FILES = [
    "config.py", "orchestrator.py", "gaps.py", "formatting.py", "u4.py",
    "expand.py", "dialogue.py", "server.py", "policy_v15.py",
    "v15_api.py", "build_prompts_v15.py", "build_assets_v15.py",
    "apply_backend_patch_v15.py", "apply_server_patch_v15.py",
    # v1.5.1 复核修订：路由关键词表（二级学院等事实型查询）必须一起同步，
    # 否则改好的 groups.py 留在包里、线上仍是旧路由，问题会复现。
    "groups.py", "apply_route_patch_v15b.py",
]
PROMPT_FILES = ["prompts/prompts_v1.5.json", "prompts/提示词合集_v1.5.md"] \
    + ["prompts/%s" % n for n in [
        "01_AGENT-57-MAIN.txt", "02_AGENT-58-COUNSEL.txt", "03_AGENT-60-OFFICIAL.txt",
        "04_AGENT-61-AFFAIR.txt", "05_AGENT-62-LIFE.txt", "06_AGENT-63-COL-XX.txt",
        "07_AGENT-64-COL-JG.txt", "08_AGENT-65-COL-RW.txt", "09_AGENT-66-COL-WJ.txt",
        "10_AGENT-67-COL-SJ.txt", "11_AGENT-68-COL-ICT.txt", "12_AGENT-59-JUDGE.txt",
        "13_AGENT-69-WEB.txt", "14_AGENT-70-EXPAND.txt"]]
ASSET_FILES = ["assets/" + n for n in [
    "major_options_v1.5.json", "demo_questions_v1.5.json", "gap_ledger_v1.5.json",
    "quick_questions_v1.5.json", "fallback_scripts_v1.5.md",
    "provenance_rules_v1.5.md"]]


def md5(p):
    h = hashlib.md5()
    with open(p, "rb") as f:
        for chunk in iter(lambda: f.read(65536), b""):
            h.update(chunk)
    return h.hexdigest()


def find_backend(target):
    """自动探测目标工程里的后端目录（Windows 原机器常见布局）。"""
    for cand in ["backend", "路书智能体", os.path.join("融合工作区", "路书智能体")]:
        p = os.path.join(target, cand)
        if os.path.isfile(os.path.join(p, "server.py")):
            return p
    return None


def find_dist(target):
    for cand in ["dist", os.path.join("融合工作区", "VTJ-项目", "dist")]:
        p = os.path.join(target, cand)
        if os.path.isfile(os.path.join(p, "index.html")):
            return p
    return None


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--target", required=True, help="原工程根目录")
    ap.add_argument("--dry-run", action="store_true", help="只预演，不写文件")
    ap.add_argument("--skip-dist", action="store_true", help="不覆盖前端 dist")
    a = ap.parse_args()

    target = os.path.abspath(a.target)
    if not os.path.isdir(target):
        print("!! 目标目录不存在：%s" % target)
        return 1
    be = find_backend(target)
    di = find_dist(target)
    print("=" * 74)
    print("路书 v1.5 一键改进" + ("（预演）" if a.dry_run else ""))
    print("=" * 74)
    print("目标工程 :", target)
    print("后端目录 :", be or "!! 未找到（需含 server.py）")
    print("前端目录 :", di or "!! 未找到（需含 index.html）")
    if not be:
        print("\n请先确认 --target 指向含 server.py 的工程目录。")
        return 1

    stamp = time.strftime("%Y%m%d_%H%M%S")
    backup = os.path.join(target, "backup_v15_" + stamp)
    plan = []

    # 后端文件
    for rel in BACKEND_FILES + PROMPT_FILES + ASSET_FILES:
        src = os.path.join(SRC_BACKEND, rel)
        dst = os.path.join(be, rel)
        if not os.path.isfile(src):
            continue
        action = "新增" if not os.path.isfile(dst) else \
                 ("相同" if md5(src) == md5(dst) else "覆盖")
        plan.append((rel, src, dst, action))

    # 前端：只列出与基线不同的 JS（补丁后的文件）
    dist_plan = []
    if di and not a.skip_dist:
        for root, _dirs, files in os.walk(SRC_DIST):
            for f in files:
                src = os.path.join(root, f)
                rel = os.path.relpath(src, SRC_DIST)
                dst = os.path.join(di, rel)
                same = os.path.isfile(dst) and md5(src) == md5(dst)
                if not same:
                    dist_plan.append((rel, src, dst, "新增" if not os.path.isfile(dst) else "覆盖"))

    changed = [x for x in plan if x[3] != "相同"]
    print("\n后端：%d 个文件，其中需写入 %d 个（新增 %d / 覆盖 %d / 相同 %d）"
          % (len(plan), len(changed),
             sum(1 for x in plan if x[3] == "新增"),
             sum(1 for x in plan if x[3] == "覆盖"),
             sum(1 for x in plan if x[3] == "相同")))
    if di and not a.skip_dist:
        print("前端：%d 个文件与基线不同，需写入（新增 %d / 覆盖 %d）"
              % (len(dist_plan), sum(1 for x in dist_plan if x[3] == "新增"),
                 sum(1 for x in dist_plan if x[3] == "覆盖")))
    print("\n前 20 项写入清单：")
    for rel, _s, _d, act in changed[:20]:
        print("  %-6s %s" % (act, rel))
    if len(changed) > 20:
        print("  ... 另有 %d 项" % (len(changed) - 20))

    if a.dry_run:
        print("\n预演完成：未写入任何文件、未创建备份目录。")
        return 0

    os.makedirs(backup, exist_ok=True)
    n = 0
    for rel, src, dst, act in changed:
        if act == "覆盖":
            bp = os.path.join(backup, "backend", rel)
            os.makedirs(os.path.dirname(bp), exist_ok=True)
            shutil.copy2(dst, bp)
        os.makedirs(os.path.dirname(dst), exist_ok=True)
        shutil.copy2(src, dst)
        n += 1
    for rel, src, dst, act in dist_plan:
        if act == "覆盖":
            bp = os.path.join(backup, "dist", rel)
            os.makedirs(os.path.dirname(bp), exist_ok=True)
            shutil.copy2(dst, bp)
        os.makedirs(os.path.dirname(dst), exist_ok=True)
        shutil.copy2(src, dst)
        n += 1
    print("\n✅ 已写入 %d 个文件；原文件备份在 %s" % (n, backup))
    print("   未改动：知识库 db、.env、发布进程、链接与 sharecode")
    print("   下一步：重启后端 python server.py（前端 dist 覆盖即生效）")
    return 0


if __name__ == "__main__":
    sys.exit(main())
