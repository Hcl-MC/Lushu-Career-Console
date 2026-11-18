# -*- coding: utf-8 -*-
"""v1.5 工作台新增能力 · 数据服务层

对应需求清单：
  #4  对话切换 / 删除 / 重命名 / 搜索 / 空对话清理
  #6  结果收藏、导出复用、规划清单勾选完成度
  #7  热门问题、身份标签
  #8  后台：缺失问题统计（高频答不上来反哺知识库）
  #14 演示问题集、兜底话术
  #15 问答日志与可观测性（反馈汇总）

纪律：
- 只用标准库；只在本工程自己的 data/lushu_sessions.db 里写新表，不碰知识库；
- 台账/统计读真实记录，库里没有的指标一律不返回、不估算（沿用 v1.4 stats_api 口径）；
- 所有接口可通过 config 里的资产路径热更新，不需要重新编译前端。
"""
import json
import os
import re
import sqlite3
from collections import Counter

import config
import store


def _asset(name):
    p = os.path.join(config.ASSETS_DIR, name)
    if not os.path.exists(p):
        return {}
    try:
        with open(p, encoding="utf-8") as f:
            return json.load(f)
    except (ValueError, OSError):
        return {}


# ---------------------------------------------------------------- 资产读取
def major_options():
    d = _asset("major_options_v1.5.json")
    # 只把 enabled=true 的作为可选项返回；资料整理中的单独给后台用
    enabled = [{"name": m["name"], "major_code": m.get("major_code"),
                "label": m["name"], "value": m["name"]}
               for m in d.get("majors", []) if m.get("enabled")]
    other = d.get("other_option") or {}
    if other.get("enabled"):
        enabled.append({"name": other["name"], "major_code": None,
                        "label": other["name"], "value": other["name"]})
    pending = [{"name": m["name"], "status": m["data_status"], "note": m["note"]}
               for m in d.get("majors", []) if not m.get("enabled")]
    return {"options": enabled, "pending": pending,
            "current_kb": d.get("current_kb"), "completed_kb": d.get("completed_kb"),
            "total": len(enabled)}


def quick_questions():
    return _asset("quick_questions_v1.5.json")


def demo_questions():
    return _asset("demo_questions_v1.5.json")


def gap_ledger():
    return _asset("gap_ledger_v1.5.json")


def fallback_scripts():
    p = config.FALLBACK_SCRIPTS_PATH
    if not os.path.exists(p):
        return {"text": ""}
    with open(p, encoding="utf-8") as f:
        return {"text": f.read()}


def provenance_rules():
    p = config.PROVENANCE_RULES_PATH
    if not os.path.exists(p):
        return {"text": ""}
    with open(p, encoding="utf-8") as f:
        return {"text": f.read()}


# ---------------------------------------------------------------- 新表（只写会话库）
def init_v15_tables():
    """幂等建表：收藏 / 反馈 / 规划清单 / 缺失命中。"""
    c = store._get_conn()
    c.executescript("""
    CREATE TABLE IF NOT EXISTS favorites (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      session_id TEXT, title TEXT, kind TEXT, content TEXT, created_at TEXT
    );
    CREATE TABLE IF NOT EXISTS feedback (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      session_id TEXT, message_id INTEGER, rating INTEGER, note TEXT, created_at TEXT
    );
    CREATE TABLE IF NOT EXISTS plan_items (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      session_id TEXT, item_key TEXT, label TEXT, done INTEGER DEFAULT 0,
      updated_at TEXT, UNIQUE(session_id, item_key)
    );
    CREATE TABLE IF NOT EXISTS gap_hits (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      question TEXT, gap_hint TEXT, created_at TEXT
    );
    """)
    c.commit()


def _now():
    import time
    return time.strftime("%Y-%m-%d %H:%M:%S")


# ---------------------------------------------------------------- #6 收藏
def add_favorite(session_id, title, content, kind="answer"):
    init_v15_tables()
    c = store._get_conn()
    c.execute("INSERT INTO favorites(session_id,title,kind,content,created_at) "
              "VALUES(?,?,?,?,?)",
              (session_id, (title or "收藏")[:80], kind, content or "", _now()))
    c.commit()
    return {"ok": True, "id": c.execute("SELECT last_insert_rowid()").fetchone()[0]}


def favorites(limit=50):
    init_v15_tables()
    c = store._get_conn()
    return [dict(r) for r in c.execute(
        "SELECT id,session_id,title,kind,content,created_at FROM favorites "
        "ORDER BY id DESC LIMIT ?", (limit,))]


def del_favorite(fid):
    init_v15_tables()
    c = store._get_conn()
    c.execute("DELETE FROM favorites WHERE id=?", (fid,))
    c.commit()
    return {"ok": True}


# ---------------------------------------------------------------- #6 规划清单勾选
def plan_get(session_id):
    init_v15_tables()
    c = store._get_conn()
    return [dict(r) for r in c.execute(
        "SELECT item_key,label,done,updated_at FROM plan_items "
        "WHERE session_id=? ORDER BY id", (session_id,))]


def plan_set(session_id, item_key, label="", done=True):
    init_v15_tables()
    c = store._get_conn()
    c.execute("INSERT INTO plan_items(session_id,item_key,label,done,updated_at) "
              "VALUES(?,?,?,?,?) ON CONFLICT(session_id,item_key) DO UPDATE SET "
              "done=excluded.done, updated_at=excluded.updated_at, "
              "label=CASE WHEN excluded.label<>'' THEN excluded.label ELSE plan_items.label END",
              (session_id, str(item_key)[:120], label[:200], 1 if done else 0, _now()))
    c.commit()
    return {"ok": True, "items": plan_get(session_id)}


def plan_from_answer(session_id, answer):
    """把回答里 '- [ ] xxx' 的任务自动登记成可勾选清单（需求 #6）。"""
    init_v15_tables()
    items = re.findall(r"-\s*\[[ xX]\]\s*([^\n]+)", answer or "")
    c = store._get_conn()
    n = 0
    for i, t in enumerate(items[:20]):
        key = "auto-%d" % i
        c.execute("INSERT OR IGNORE INTO plan_items"
                  "(session_id,item_key,label,done,updated_at) VALUES(?,?,?,0,?)",
                  (session_id, key, t.strip()[:200], _now()))
        n += 1
    c.commit()
    return {"ok": True, "registered": n, "items": plan_get(session_id)}


# ---------------------------------------------------------------- #8/#15 反馈与缺失统计
def add_feedback(session_id, message_id, rating, note=""):
    init_v15_tables()
    c = store._get_conn()
    c.execute("INSERT INTO feedback(session_id,message_id,rating,note,created_at) "
              "VALUES(?,?,?,?,?)",
              (session_id, message_id, int(rating or 0), (note or "")[:500], _now()))
    c.commit()
    return {"ok": True}


def feedback_summary():
    init_v15_tables()
    c = store._get_conn()
    rows = [dict(r) for r in c.execute(
        "SELECT rating, COUNT(*) n FROM feedback GROUP BY rating")]
    total = sum(r["n"] for r in rows)
    return {"total": total, "by_rating": rows,
            "notes": [dict(r) for r in c.execute(
                "SELECT session_id,rating,note,created_at FROM feedback "
                "WHERE note<>'' ORDER BY id DESC LIMIT 20")]}


def note_gap_hit(question, gap_hint=""):
    """未命中问题记一笔（不写入学生可见文本，只进后台台账）。"""
    init_v15_tables()
    c = store._get_conn()
    c.execute("INSERT INTO gap_hits(question,gap_hint,created_at) VALUES(?,?,?)",
              ((question or "")[:300], (gap_hint or "")[:80], _now()))
    c.commit()
    return {"ok": True}


def gap_hits(limit=50):
    """真实高频未命中问题：按归一化问法聚合，不估算、不编造。"""
    init_v15_tables()
    c = store._get_conn()
    rows = [dict(r) for r in c.execute(
        "SELECT question,gap_hint,created_at FROM gap_hits ORDER BY id DESC LIMIT 500")]
    def norm(q):
        return re.sub(r"\s+", "", re.sub(r"[，。？?！!、]", "", q or ""))[:40]
    cnt = Counter(norm(r["question"]) for r in rows)
    ledger = gap_ledger()
    return {
        "total_hits": len(rows),
        "top": [{"question": q, "count": n} for q, n in cnt.most_common(limit)],
        "ledger_items": len(ledger.get("items", [])),
        "note": "只统计真实记录的未命中问法；台账里的优先级是人工标注，不是自动推算",
    }


# ---------------------------------------------------------------- #4 对话管理
def delete_session(sid):
    c = store._get_conn()
    c.execute("DELETE FROM messages WHERE session_id=?", (sid,))
    c.execute("DELETE FROM audit WHERE session_id=?", (sid,))
    c.execute("DELETE FROM sessions WHERE id=?", (sid,))
    for t in ("favorites", "feedback", "plan_items"):
        try:
            c.execute("DELETE FROM %s WHERE session_id=?" % t, (sid,))
        except sqlite3.Error:
            pass
    c.commit()
    return {"ok": True, "deleted": sid}


def rename_session(sid, title):
    store.rename(sid, title)
    return {"ok": True, "session_id": sid, "title": (title or "")[:40]}


def search_sessions(keyword="", status="", limit=50):
    """按标题/消息内容关键词 + 状态筛选（需求 #4）。"""
    c = store._get_conn()
    sess = [dict(r) for r in c.execute(
        "SELECT s.id,s.title,s.created_at,s.updated_at,"
        "(SELECT COUNT(*) FROM messages m WHERE m.session_id=s.id) AS n "
        "FROM sessions s ORDER BY s.updated_at DESC LIMIT 200")]
    kw = (keyword or "").strip()
    out = []
    for s in sess:
        if kw and kw not in (s["title"] or ""):
            hit = c.execute("SELECT 1 FROM messages WHERE session_id=? "
                            "AND content LIKE ? LIMIT 1",
                            (s["id"], "%" + kw + "%")).fetchone()
            if not hit:
                continue
        s["status"] = "active" if (s["n"] or 0) > 0 else "empty"
        if status and s["status"] != status:
            continue
        out.append(s)
        if len(out) >= limit:
            break
    return {"sessions": out, "total": len(out)}


def cleanup_empty():
    """空对话自动清理（需求 #4）。"""
    c = store._get_conn()
    rows = [r[0] for r in c.execute(
        "SELECT s.id FROM sessions s WHERE "
        "(SELECT COUNT(*) FROM messages m WHERE m.session_id=s.id)=0").fetchall()]
    for sid in rows:
        c.execute("DELETE FROM sessions WHERE id=?", (sid,))
    c.commit()
    return {"ok": True, "removed": len(rows)}
