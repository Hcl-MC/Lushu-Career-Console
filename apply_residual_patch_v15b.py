#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""v1.5 第二轮复核补丁：清除学生可见的「缺失/推诿」残留文案。

背景：首轮 `patch_frontend_v15.py` 只改了副标题、红框、职业库空状态等 29 处，
2026-11-17 21:35 复核时全量扫描 dist/assets/*.js，发现仍有约 50 处
「现有资料未覆盖 / 没收录 / 库里没有 / 不猜 / 只回答知识库里有的」等残留，
其中开场白 `chat.openerLede2` 直接违反需求 #2，且不符合项目开场行为规则。
本脚本做确定性字符串替换，逐条校验命中数，可重复执行，改完跑 node --check。

保留不改：element-plus / vxe / @vtj-ui 组件库自带的「暂无数据 / 暂无菜单数据」
等标准空态文案 —— 它们不是「知识库缺失声明」，改动反而会破坏组件语义。

用法：
  python apply_residual_patch_v15b.py --dry-run   # 预演
  python apply_residual_patch_v15b.py             # 正式（自动备份 + 语法校验）
"""
import argparse
import glob
import os
import shutil
import subprocess
import time

BASE = os.path.dirname(os.path.abspath(__file__))
DIST = os.path.join(BASE, "dist", "assets")
BACKUP = os.path.join(BASE, "_backup_pre_v15b")

# (编号, 原文, 新文, 期望命中次数)
PATCHES = [
    ("P1 开场白·中文",
     "我只回答知识库里有的内容。没收录的会直接说「现有资料未覆盖」，不猜；政策类会给出来源和生效日期，仅供参考。",
     "我不做性格定论，也不承诺录取或薪资；政策和数据只按本项目资料回答，具体以学校最新通知为准。先告诉我三件事：你的专业、年级，还有现在最想解决哪个问题？",
     3),
    ("P2 开场白·英文",
     "I answer only from the knowledge base. If it is not covered I say so instead of guessing; policy answers carry a source and an effective date.",
     "I won't label your personality or promise admission or salary figures. Policy and data come only from this project's materials, and the school's latest notice takes precedence. To start, tell me three things: your major, your year, and what you want to figure out most.",
     2),
    ("P3 材料说明·中文",
     "材料只作补充，回答的出处仍然只认 A–E 五组；产出的文件由回答内容拆成，不新增资料里没有的数字。",
     "材料只作补充，出处仍只认 A–E 五组；产出文件由回答内容拆成，不额外写入未经资料核实的数字。",
     3),
    ("P4 材料说明·英文",
     "Attachments add context only — citations stay with groups A–E. Output files are split from the answer, never adding numbers the sources do not hold.",
     "Attachments add context only — citations stay with groups A–E. Output files are split from the answer, without writing in any figures that the sources have not verified.",
     2),
    ("P5 知识库搜索空态",
     " 这个说法在库里没有原文。可以直接在对话里问——库里没收录的，我会去公开资料查。 ",
     " 没找到完全匹配的分节，换个关键词再试；也可以直接在对话里问，我按公开资料一并给你梳理。 ",
     2),
    ("P6 调用日志说明",
     "库里没有响应耗时与 P95， 所以不展示这两项，也不用估算值填坑。",
     "响应耗时与 P95 暂未接入统计， 页面不展示这两项，也不用估算值填坑。",
     2),
    ("P7 职业库覆盖图例",
     "的实际覆盖，不是建议 —— 「未覆盖」= 本库确实没收录 ",
     "的现有资料覆盖情况，不代表建议优先级 —— 标「待补充」的条目已进补充台账，会按高频程度逐步完善 ",
     2),
    ("P8 路径对比导出 CSV",
     "指南已覆盖；报名时间与院校计划未收录,按目标院校科目刷题",
     "指南可参考；报名时间与院校计划以当年官方通知为准,按目标院校科目刷题",
     2),
    ("P9a 考编门槛",
     "threshold: '现有资料未覆盖'", "threshold: '以当年招考公告为准'", 1),
    ("P9b 考编时间",
     "time: '现有资料未覆盖'", "time: '以当年招考公告为准'", 1),
    ("P9c 考编风险",
     "risk: '现有资料未覆盖（建议问招生就业处）'",
     "risk: '名额与专业限制需提前确认目标院校'", 1),
    ("P9d 薪资备注",
     "salaryNote: '现有资料未覆盖'", "salaryNote: '薪资以招聘平台实时发布为准'", 2),
    ("P9e 薪资兜底",
     ": '现有资料未覆盖';", ": '薪资以招聘平台实时发布为准';", 1),
    ("P9f 路径对比脚注",
     "就业与专插本按知识库原文；考编没收录，如实标出来",
     "就业与专插本按校本资料梳理；考编相关以当年招考公告为准", 1),
    ("P9g 本轮要补",
     "'知识库未收录'", "'先补一项核心技能'", 1),
    ("P9h 经验门槛",
     "'知识库未标注'", "'以招聘要求为准'", 1),
    ("P9i 职业库空态",
     '"description":"暂无匹配职业"',
     '"description":"没有找到匹配的职业，换个关键词试试"', 1),
    ("P10 对话历史空态",
     "暂无历史轮次", "还没有历史轮次", 2),
    ("P11 文档库空态",
     'description:"暂无匹配文档"',
     'description:"没有找到匹配文档，换个关键词试试"', 1),
]


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--dry-run", action="store_true")
    a = ap.parse_args()

    files = sorted(glob.glob(os.path.join(DIST, "*.js")))
    texts = {p: open(p, encoding="utf-8", errors="ignore").read() for p in files}
    print("=" * 76)
    print("v1.5b 前端残留文案补丁  %s" % ("【预演】" if a.dry_run else ""))
    print("扫描 %d 个 JS 文件" % len(files))
    print("=" * 76)

    ok = True
    for tag, old, new, want in PATCHES:
        n_old = sum(t.count(old) for t in texts.values())
        n_new = sum(t.count(new) for t in texts.values())
        if n_old == want:
            state = "OK"
        elif n_old == 0 and n_new >= want:
            state = "SKIP 已应用"
        else:
            state = "WARN 命中 %d / 期望 %d" % (n_old, want)
            ok = False
        print("  %-22s %-14s old=%-3d new=%d" % (tag, state, n_old, n_new))
        if not a.dry_run and n_old:
            for p in list(texts):
                if old in texts[p]:
                    texts[p] = texts[p].replace(old, new)

    if a.dry_run:
        print("\n预演结束，未写入任何文件。")
        return 0 if ok else 2

    stamp = time.strftime("%Y%m%d_%H%M%S")
    bak = BACKUP + "_" + stamp
    os.makedirs(bak, exist_ok=True)
    changed = 0
    for p, t in texts.items():
        old_t = open(p, encoding="utf-8", errors="ignore").read()
        if t != old_t:
            shutil.copy2(p, os.path.join(bak, os.path.basename(p)))
            open(p, "w", encoding="utf-8").write(t)
            changed += 1
    print("\n已改写 %d 个 JS，原文件备份：%s" % (changed, bak))

    # 全量语法校验
    bad = []
    for p in files:
        r = subprocess.run(["node", "--check", p], capture_output=True, text=True)
        if r.returncode != 0:
            bad.append((os.path.basename(p), r.stderr[:160]))
    print("node --check：%d/%d 通过" % (len(files) - len(bad), len(files)))
    for n, e in bad:
        print("  FAIL", n, e)

    # 残留复扫
    words = ["现有资料未覆盖", "只回答知识库里有的", "没收录", "未收录",
             "库里没有", "资料里没有", "不猜", "知识库未收录", "知识库未标注"]
    alltext = "".join(open(p, encoding="utf-8", errors="ignore").read() for p in files)
    print("\n残留复扫：")
    for w in words:
        print("  %-18s %d" % (w, alltext.count(w)))
    print("\n（组件库标准空态「暂无数据 / 暂无菜单数据」按设计保留）")
    return 0 if ok and not bad else 2


if __name__ == "__main__":
    import sys
    sys.exit(main())
