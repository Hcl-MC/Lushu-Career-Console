#!/usr/bin/env python3.11
# -*- coding: utf-8 -*-
"""
路书工作台 v1.5.1 · 源码归档重新打包（2026-11-17 晚）

目的
----
上一轮交付时，两个权威 zip 内的《AI交接对话包.md》第 5 节仍是「校正前」的线上状态，
且缺少《增量包说明.md》《线上状态实测快照_2026-11-17.md》。本脚本把包内 v1.5 子树
同步为本地最终版，并校正包根索引，使「包内 == 包外 == 网盘散件」。

策略
----
1. 以现有 zip 为基底，**保留全部原有条目及其元数据**（date_time / compress_type /
   external_attr / 目录项），只替换指定文件、新增缺失文件 —— 历史版本与补丁前备份
   （_backup_pre_v15*）属于演进留痕，原字节保留，不改写、不删除。
2. 两个权威包同名重打，**不新增第 4 个包**，避免网盘出现多个易混淆的「最终版」。
3. `路书_智能体改进_v1.5_全量.zip` 是 v1.5 首轮历史快照，**不重打**（重打会破坏追溯语义）。
4. 打包脚本与校验报告写回工作目录，作为可复现源码留痕一并上传项目文件。

幂等性
------
按文件名索引建立变更表，新增条目已存在则覆盖而非重复追加；重复执行结果一致。

用法
----
    python3.11 重新打包源码_v1.5.1.py            # 正式重打
    python3.11 重新打包源码_v1.5.1.py --dry-run  # 只预演，列出变更清单
"""
import os
import sys
import json
import zipfile
import hashlib
import argparse

W = "/workspace"
V15 = os.path.join(W, "路书-v1.5-智能体改进")
ART = "/root/.codebuddy/artifact/2f8a7d30-9c21-4f0b-1d73-6eb233e13000"

FULL_ZIP = os.path.join(W, "路书_全版本源码与演进留痕_v1.5.1.zip")
INC_ZIP = os.path.join(W, "路书_v1.5.1_复核修订增量包.zip")
HIST_ZIP = os.path.join(W, "路书_智能体改进_v1.5_全量.zip")  # 刻意不动
NEW_README = os.path.join(ART, "README_全版本索引_重打包版.md")
REPORT = os.path.join(V15, "重新打包校验报告_v1.5.1.md")
RESULT_JSON = os.path.join(ART, "repack_result.json")

PRE = "路书-v1.5-智能体改进/"

# ---- 变更集 ---------------------------------------------------------------
# 大包：替换 2 个（AI交接包、包根索引），新增 2 个
FULL_REPLACE = {
    PRE + "AI交接对话包.md": os.path.join(V15, "AI交接对话包.md"),
    "README_全版本索引.md": NEW_README,
}
FULL_ADD = {
    PRE + "增量包说明.md": os.path.join(V15, "增量包说明.md"),
    PRE + "线上状态实测快照_2026-11-17.md": os.path.join(V15, "线上状态实测快照_2026-11-17.md"),
}
# 增量包：替换 2 个，新增 1 个
INC_REPLACE = {
    "AI交接对话包.md": os.path.join(V15, "AI交接对话包.md"),
    "增量包说明.md": os.path.join(V15, "增量包说明.md"),
}
INC_ADD = {
    "线上状态实测快照_2026-11-17.md": os.path.join(V15, "线上状态实测快照_2026-11-17.md"),
}


def sha(b):
    return hashlib.sha256(b).hexdigest()


def read_changes(d):
    return {k: open(v, "rb").read() for k, v in d.items()}


def repack(src, replace, add, dry=False):
    """返回 (变更明细, 新条目总数)。保留原条目元数据，仅替换/新增。"""
    zin = zipfile.ZipFile(src, "r")
    rep = read_changes(replace)
    addb = read_changes(add)
    # 幂等关键：把「新增」也并入同一个写入映射。重打过的包里这些条目已存在，
    # 遍历原条目时直接覆盖，不再重复追加；只有真正缺失的才在末尾追加。
    updates = dict(rep)
    updates.update(addb)
    existing = {i.filename for i in zin.infolist()}
    detail = {"replaced": [], "added": [], "kept": 0, "dirs": 0}

    # 校验：待替换条目必须存在，否则拒绝静默失败
    missing = [n for n in rep if n not in existing]
    if missing:
        raise RuntimeError("待替换条目在包内不存在：%s" % missing)

    if not dry:
        tmp = src + ".repack.tmp"
        zout = zipfile.ZipFile(tmp, "w")
        try:
            for info in zin.infolist():
                if info.is_dir():
                    zout.writestr(info, b"")
                    detail["dirs"] += 1
                    continue
                data = updates.get(info.filename)
                if data is None:
                    data = zin.read(info.filename)
                    detail["kept"] += 1
                else:
                    rec = {"name": info.filename, "new_size": len(data),
                           "sha256": sha(data)[:16]}
                    if info.filename in rep:
                        rec["old_size"] = info.file_size
                        detail["replaced"].append(rec)
                    else:
                        rec["size"] = len(data)
                        detail["added"].append(rec)
                # 复用原 ZipInfo：保留 date_time / compress_type / external_attr / flag_bits
                # writestr 会用传入 data 重算 CRC 与 file_size
                zout.writestr(info, data, compress_type=info.compress_type)
            for name, data in addb.items():
                if name in existing:
                    continue  # 已在上面覆盖，避免重复条目
                ni = zipfile.ZipInfo(name, date_time=(2026, 11, 17, 23, 30, 0))
                ni.compress_type = zipfile.ZIP_DEFLATED
                ni.external_attr = 0o100644 << 16
                zout.writestr(ni, data)
                detail["added"].append({
                    "name": name, "size": len(data), "sha256": sha(data)[:16],
                })
        finally:
            zout.close()
        zin.close()
        os.replace(tmp, src)
    else:
        for name, data in rep.items():
            info = zin.getinfo(name)
            detail["replaced"].append({
                "name": name, "old_size": info.file_size,
                "new_size": len(data), "sha256": sha(data)[:16],
            })
        for name, data in addb.items():
            detail["added"].append({
                "name": name, "size": len(data), "sha256": sha(data)[:16],
            })
        detail["kept"] = sum(1 for i in zin.infolist() if not i.is_dir()) - len(updates)
        detail["dirs"] = sum(1 for i in zin.infolist() if i.is_dir())
        zin.close()
    return detail


def verify_local(src, mapping):
    """包内指定文件与本地最终版逐字节比对，返回 (通过数, 总数, 失败列表)。"""
    z = zipfile.ZipFile(src)
    bad, ok = [], 0
    for name, local in mapping.items():
        if not os.path.isfile(local):
            bad.append("%s（本地缺失）" % name)
            continue
        a, b = z.read(name), open(local, "rb").read()
        if a == b:
            ok += 1
        else:
            bad.append("%s（包内 %d / 本地 %d）" % (name, len(a), len(b)))
    return ok, len(mapping), bad


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--dry-run", action="store_true")
    args = ap.parse_args()

    for p in (FULL_ZIP, INC_ZIP, NEW_README):
        if not os.path.isfile(p):
            raise SystemExit("缺少输入：%s" % p)

    before = {os.path.basename(p): os.path.getsize(p) for p in (FULL_ZIP, INC_ZIP, HIST_ZIP)}
    print("===== 重打前 =====")
    for k, v in before.items():
        print("  %-46s %d" % (k, v))

    df = repack(FULL_ZIP, FULL_REPLACE, FULL_ADD, args.dry_run)
    di = repack(INC_ZIP, INC_REPLACE, INC_ADD, args.dry_run)

    for label, d in (("全版本包", df), ("增量包", di)):
        print("\n===== %s：%s =====" % (label, "预演" if args.dry_run else "已重打"))
        print("  保留原字节 %d 个文件 + %d 个目录项" % (d["kept"], d["dirs"]))
        for r in d["replaced"]:
            print("  替换 %-58s %6d -> %6d" % (r["name"], r["old_size"], r["new_size"]))
        for a in d["added"]:
            print("  新增 %-58s %6d" % (a["name"], a["size"]))

    if args.dry_run:
        print("\n（--dry-run，未写文件）")
        return

    # ---- 校验 ----
    full_check = dict(FULL_REPLACE)
    full_check.update(FULL_ADD)
    inc_check = dict(INC_REPLACE)
    inc_check.update(INC_ADD)
    f_ok, f_total, f_bad = verify_local(FULL_ZIP, full_check)
    i_ok, i_total, i_bad = verify_local(INC_ZIP, inc_check)

    zf = zipfile.ZipFile(FULL_ZIP)
    zi = zipfile.ZipFile(INC_ZIP)
    result = {
        "full_zip": {"bytes": os.path.getsize(FULL_ZIP), "files": sum(1 for x in zf.infolist() if not x.is_dir()), "entries": len(zf.infolist())},
        "inc_zip": {"bytes": os.path.getsize(INC_ZIP), "files": sum(1 for x in zi.infolist() if not x.is_dir()), "entries": len(zi.infolist())},
        "hist_zip": {"bytes": os.path.getsize(HIST_ZIP), "note": "未重打，v1.5 首轮历史快照"},
        "full": df, "inc": di,
        "verify": {"full": "%d/%d" % (f_ok, f_total), "inc": "%d/%d" % (i_ok, i_total),
                   "full_bad": f_bad, "inc_bad": i_bad},
        "before": before,
    }
    json.dump(result, open(RESULT_JSON, "w", encoding="utf-8"), ensure_ascii=False, indent=2)

    lines = [
        "# 源码归档重新打包校验报告 · v1.5.1（2026-11-17 晚）",
        "",
        "> 触发：用户要求「重新打包我们的源代码」。",
        "> 脚本：`重新打包源码_v1.5.1.py`（可重复执行，支持 `--dry-run`）。",
        "",
        "## 1. 重打范围",
        "",
        "| 包 | 处理 | 重打前 | 重打后 | 文件数 |",
        "|---|---|---|---|---|",
        "| `路书_全版本源码与演进留痕_v1.5.1.zip` | **同名重打** | %d | **%d** | %d |" % (
            before["路书_全版本源码与演进留痕_v1.5.1.zip"], result["full_zip"]["bytes"], result["full_zip"]["files"]),
        "| `路书_v1.5.1_复核修订增量包.zip` | **同名重打** | %d | **%d** | %d |" % (
            before["路书_v1.5.1_复核修订增量包.zip"], result["inc_zip"]["bytes"], result["inc_zip"]["files"]),
        "| `路书_智能体改进_v1.5_全量.zip` | **不动**（v1.5 首轮历史快照） | %d | %d | — |" % (
            before["路书_智能体改进_v1.5_全量.zip"], before["路书_智能体改进_v1.5_全量.zip"]),
        "",
        "保留策略：`路书知识库_v1.3/`、`路书-v1.4-链接2追平/`、`需求源文档/`、",
        "v1.5 子树内 `_backup_pre_v15*` 备份全部**原字节保留**（演进留痕，不改写不删除）。",
        "所有原条目的 `date_time` / `compress_type` / `external_attr` / 目录项一并保留。",
        "",
        "## 2. 变更明细",
        "",
        "### 全版本包",
        "",
        "| 动作 | 路径 | 旧 → 新字节 |",
        "|---|---|---|",
    ]
    for r in df["replaced"]:
        lines.append("| 替换 | `%s` | %d → %d |" % (r["name"], r["old_size"], r["new_size"]))
    for a in df["added"]:
        lines.append("| 新增 | `%s` | — → %d |" % (a["name"], a["size"]))
    lines += ["", "### 增量包", "", "| 动作 | 路径 | 旧 → 新字节 |", "|---|---|---|"]
    for r in di["replaced"]:
        lines.append("| 替换 | `%s` | %d → %d |" % (r["name"], r["old_size"], r["new_size"]))
    for a in di["added"]:
        lines.append("| 新增 | `%s` | — → %d |" % (a["name"], a["size"]))
    lines += [
        "",
        "## 3. 内容校验",
        "",
        "| 校验项 | 结果 |",
        "|---|---|",
        "| 全版本包内变更/新增文件 vs 本地最终版逐字节 | **%s** %s |" % (
            result["verify"]["full"], "✅" if not f_bad else "❌"),
        "| 增量包内变更/新增文件 vs 本地最终版逐字节 | **%s** %s |" % (
            result["verify"]["inc"], "✅" if not i_bad else "❌"),
        "| zip 完整性 `testzip()` | %s |" % (
            "✅ 无损坏" if zf.testzip() is None and zi.testzip() is None else "❌ 有损坏"),
        "",
    ]
    if f_bad or i_bad:
        lines += ["失败项："] + ["- " + x for x in (f_bad + i_bad)] + [""]
    lines += [
        "## 4. 为什么没有第 4 个包",
        "",
        "网盘最终目录已经登记了 3 个 zip，各有明确定位。再新增一个「最终版」包只会制造",
        "「哪个才是最新的」的混淆。因此两个权威包**同名覆盖重打**，历史快照包保留不动。",
        "",
        "## 5. 字节数自引用说明",
        "",
        "《项目网盘交付核对清单_v1.5.1.md》记录这两个包的字节数，但**清单本身是网盘散件、",
        "不随包分发**，且包内没有任何文档引用包自身字节数，因此回填清单不会改变包内容，",
        "不存在「改字节数 → 包变了 → 又要改字节数」的循环。",
        "",
    ]
    open(REPORT, "w", encoding="utf-8").write("\n".join(lines) + "\n")

    print("\n===== 重打后 =====")
    print("  全版本包 %d 字节 / %d 文件 / %d 条目" % (
        result["full_zip"]["bytes"], result["full_zip"]["files"], result["full_zip"]["entries"]))
    print("  增量包   %d 字节 / %d 文件 / %d 条目" % (
        result["inc_zip"]["bytes"], result["inc_zip"]["files"], result["inc_zip"]["entries"]))
    print("  校验：全版本 %s，增量 %s，失败 %d" % (
        result["verify"]["full"], result["verify"]["inc"], len(f_bad) + len(i_bad)))
    print("  报告：%s" % REPORT)


if __name__ == "__main__":
    main()
