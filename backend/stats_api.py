# -*- coding: utf-8 -*-
"""路书工作台 · 只读统计（新增于数据整改 v1.4）

只从 lushu_sessions.db 的 audit / messages 表聚合真实记录，供「调用日志」页
替换原先写死的演示数字。

事实纪律：
- 库里没有的指标（响应耗时、P95、命中篇数等）一律不返回，也不估算；
  前端对应卡片必须删除，不能用别的编造值填坑。
- 分组、时段、明细都按真实 created_at / group / coverage / verdict 计算。
- 全程只读，不写任何表，不触碰 /api/chat 应答链路与知识库事实逻辑。
"""
import json
import sqlite3
from collections import Counter
from datetime import datetime, timedelta

import config

COVERAGE_LABEL = {
    "covered": "覆盖充分",
    "partial": "部分覆盖",
    "not_covered": "未覆盖",
}
VERDICT_LABEL = {
    "pass": "只查不改 · 通过",
    "clarify": "需补充信息",
    "web": "联网补充",
    "chat": "日常闲聊",
    "direct": "直接作答",
    "block": "短路 · 转人工",
    "fix": "删无出处句子",
    "capability": "能力说明",
}
HOUR_LABELS = ["00", "04", "08", "12", "16", "20"]


def _status(row):
    """把真实判定翻成筛选器用的四类，优先级从高到低。"""
    if row.get("error_code") or row.get("verdict") == "block":
        return "安全熔断"
    if row.get("unsourced") or row.get("verdict") == "fix":
        return "无出处拦截"
    if row.get("coverage") == "not_covered" or row.get("verdict") == "web":
        return "未覆盖兜底"
    return "正常"


def _parse(result_json):
    try:
        d = json.loads(result_json or "{}")
        return d if isinstance(d, dict) else {}
    except (ValueError, TypeError):
        return {}


def stats(limit=30, days=14):
    """GET /api/stats 的数据体。days 为热力图天数，limit 为明细条数。"""
    conn = sqlite3.connect(config.STORE_PATH)
    conn.row_factory = sqlite3.Row
    try:
        rows = conn.execute(
            "SELECT id, session_id, question, result_json, created_at "
            "FROM audit ORDER BY id DESC"
        ).fetchall()
    finally:
        conn.close()

    parsed = []
    for r in rows:
        d = _parse(r["result_json"])
        parsed.append({
            "id": r["id"],
            "session": (r["session_id"] or "")[:8],
            "question": r["question"] or "",
            "time": r["created_at"] or "",
            "coverage": d.get("coverage") or "",
            "verdict": d.get("verdict") or "",
            "group": d.get("group") or "",
            "error_code": d.get("error_code") or "",
            "unsourced": bool(d.get("unsourced")),
        })

    total = len(parsed)
    today = datetime.now().strftime("%Y-%m-%d")
    today_count = sum(1 for p in parsed if (p["time"] or "")[:10] == today)

    cov = Counter(p["coverage"] or "unknown" for p in parsed)
    covered_pct = round(cov.get("covered", 0) * 100 / total) if total else 0
    unsourced = sum(1 for p in parsed if p["unsourced"])
    blocked = sum(1 for p in parsed if p["error_code"] or p["verdict"] == "block")

    # 分组占比：空 group 单列为「未标注分组」，不假装成某个业务组
    gc = Counter(p["group"] or "未标注分组" for p in parsed)
    groups = [
        {"key": "g%d" % i, "name": name, "count": n,
         "pct": round(n * 100 / total) if total else 0}
        for i, (name, n) in enumerate(gc.most_common())
    ]

    # 明细：最近 limit 条，字段全部来自真实记录
    logs = []
    for p in parsed[:limit]:
        logs.append({
            "id": p["id"],
            "time": p["time"],
            "session": p["session"],
            "question": p["question"],
            "coverage": COVERAGE_LABEL.get(p["coverage"], p["coverage"] or "未标注"),
            "group": p["group"] or "—",
            "verdict": VERDICT_LABEL.get(p["verdict"], p["verdict"] or "未标注"),
            "status": _status(p),
        })

    # 热力图：近 days 天 × 6 个 4 小时时段，返回真实次数（不归一化、不编数字）
    day_start = datetime.now().date() - timedelta(days=days - 1)
    day_labels = [(day_start + timedelta(days=i)).strftime("%m-%d") for i in range(days)]
    heat = [[0] * days for _ in range(6)]
    for p in parsed:
        t = p["time"] or ""
        if len(t) < 13:
            continue
        try:
            dt = datetime.strptime(t[:13], "%Y-%m-%d %H")
        except ValueError:
            continue
        di = (dt.date() - day_start).days
        hi = dt.hour // 4
        if 0 <= di < days and 0 <= hi < 6:
            heat[hi][di] += 1

    return {
        "total": total,
        "today": today_count,
        "covered_pct": covered_pct,
        "coverage": {
            "covered": cov.get("covered", 0),
            "partial": cov.get("partial", 0),
            "not_covered": cov.get("not_covered", 0),
            "unknown": sum(v for k, v in cov.items()
                           if k not in ("covered", "partial", "not_covered")),
        },
        "unsourced": unsourced,
        "blocked": blocked,
        "groups": groups,
        "logs": logs,
        "heat": heat,
        "day_labels": day_labels,
        "hour_labels": HOUR_LABELS,
        "days": days,
        "updated_at": datetime.now().strftime("%Y-%m-%d %H:%M:%S"),
        "source": "lushu_sessions.db / audit（真实审计记录，无估算字段）",
    }
