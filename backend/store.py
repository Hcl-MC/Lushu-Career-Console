# -*- coding: utf-8 -*-
"""会话与审计持久化（本地 SQLite，仅标准库）

四张表：
- sessions  会话（id / 创建时间 / 标题）
- messages  每轮问答（含 agent / verdict / coverage，便于回溯）
- audit     链路审计（完整 trace，JSON）

对话图（借鉴 ThoughtDAG 的「连线即上下文」，MIT，作者 Xia Chen）：
- messages.parent_id 构成对话 DAG：user 行的 parent_id 指向它接续的那一轮
  user 行（对话主线）；assistant 行的 parent_id 指向它回答的那条 user 行。
- messages.muted = 1 表示该轮被剪除：保留在库里可看，但不进入下一轮 prompt。
- mainline() 沿 parent 链回溯出当前分支的上下文 —— 连线决定模型看见什么。
"""
import json
import os
import sqlite3
import time
import uuid

import config

_SCHEMA = """
CREATE TABLE IF NOT EXISTS sessions (
  id TEXT PRIMARY KEY,
  title TEXT,
  created_at TEXT,
  updated_at TEXT
);
CREATE TABLE IF NOT EXISTS messages (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  session_id TEXT NOT NULL,
  role TEXT NOT NULL,
  content TEXT,
  agent TEXT,
  verdict TEXT,
  coverage TEXT,
  created_at TEXT
);
CREATE TABLE IF NOT EXISTS audit (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  session_id TEXT,
  question TEXT,
  result_json TEXT,
  created_at TEXT
);
CREATE INDEX IF NOT EXISTS idx_msg_session ON messages(session_id, id);
"""

_conn = None


def _migrate():
    """旧库无损升级：messages 加 trace / thinking 列（存调用过程与思考过程），
    再加 parent_id / muted 列（对话图连线与剪枝），旧线性数据回填成默认链。"""
    c = _get_conn()
    for col in ("trace", "thinking"):
        try:
            c.execute("ALTER TABLE messages ADD COLUMN %s TEXT" % col)
        except Exception:                              # noqa: BLE001 已存在
            pass
    cols = {r[1] for r in c.execute("PRAGMA table_info(messages)")}
    fresh = "parent_id" not in cols
    if fresh:
        try:
            c.execute("ALTER TABLE messages ADD COLUMN parent_id INTEGER")
            c.execute("ALTER TABLE messages ADD COLUMN muted INTEGER DEFAULT 0")
        except Exception:                              # noqa: BLE001 已存在
            pass
        _backfill_edges(c)
    c.commit()


def _backfill_edges(c):
    """旧线性数据补连线：assistant 挂到它前面最近的 user 轮，user 挂到上一轮 user。
    回填后旧行为不变：mainline 回溯出来的就是原来的线性历史。"""
    rows = c.execute("SELECT id, role, parent_id FROM messages ORDER BY id").fetchall()
    last_user = None
    for r in rows:
        if r["parent_id"] is not None:
            if r["role"] == "user":
                last_user = r["id"]
            continue
        if r["role"] == "user":
            c.execute("UPDATE messages SET parent_id=? WHERE id=?", (last_user, r["id"]))
            last_user = r["id"]
        else:
            c.execute("UPDATE messages SET parent_id=? WHERE id=?", (last_user, r["id"]))
    c.commit()


def _now():
    return time.strftime("%Y-%m-%d %H:%M:%S")


def _get_conn():
    global _conn
    if _conn is None:
        os.makedirs(os.path.dirname(config.STORE_PATH), exist_ok=True)
        _conn = sqlite3.connect(config.STORE_PATH, check_same_thread=False)
        _conn.row_factory = sqlite3.Row
        _conn.executescript(_SCHEMA)
        _conn.commit()
    return _conn


def new_session(title="新对话"):
    sid = uuid.uuid4().hex[:12]
    c = _get_conn()
    c.execute("INSERT INTO sessions(id,title,created_at,updated_at) VALUES(?,?,?,?)",
              (sid, title, _now(), _now()))
    c.commit()
    return sid


def ensure_session(sid):
    if not sid:
        return new_session()
    row = _get_conn().execute("SELECT id FROM sessions WHERE id=?", (sid,)).fetchone()
    if row:
        return sid
    # 客户端指定了 id 但库里还没有：就用这个 id 建，
    # 否则会换成随机 id 返回，调用方按原 id 续聊时每次都变成新会话（上下文全丢）。
    c = _get_conn()
    c.execute("INSERT INTO sessions(id,title,created_at,updated_at) VALUES(?,?,?,?)",
              (sid, "新对话", _now(), _now()))
    c.commit()
    return sid


def add_message(sid, role, content, agent=None, verdict=None, coverage=None,
                trace=None, thinking=None, parent_id=None, muted=0):
    """写入一条消息并返回它的行 id。

    parent_id 语义（缺省自动补线性链，老调用方零改动）：
    - user 行：接续哪一轮 user（None = 接本会话最后一轮）
    - assistant 行：回答哪条 user（None = 挂到本会话最后一轮 user）
    """
    c = _get_conn()
    _migrate()
    if parent_id is None:
        row = c.execute("SELECT id FROM messages WHERE session_id=? AND role='user' "
                        "ORDER BY id DESC LIMIT 1", (sid,)).fetchone()
        parent_id = row["id"] if row else None
    c.execute("INSERT INTO messages(session_id,role,content,agent,verdict,coverage,trace,thinking,"
              "parent_id,muted,created_at) VALUES(?,?,?,?,?,?,?,?,?,?,?)",
              (sid, role, content, agent, verdict, coverage,
               json.dumps(trace or [], ensure_ascii=False),
               thinking or "", parent_id, 1 if muted else 0, _now()))
    c.execute("UPDATE sessions SET updated_at=? WHERE id=?", (_now(), sid))
    c.commit()
    return c.execute("SELECT last_insert_rowid()").fetchone()[0]


def get_message(mid):
    row = _get_conn().execute("SELECT * FROM messages WHERE id=?", (mid,)).fetchone()
    return dict(row) if row else None


def set_muted(mid, muted):
    """剪枝开关：muted 的轮次留在库里可看，但不进入下一轮模型上下文。"""
    c = _get_conn()
    c.execute("UPDATE messages SET muted=? WHERE id=?", (1 if muted else 0, mid))
    c.commit()
    return c.execute("SELECT changes()").fetchone()[0]


def mainline(sid, leaf=None, limit=30):
    """沿 parent 链回溯「当前分支」的问答历史（ThoughtDAG 主线语义）。

    - leaf 缺省 = 会话最后一轮 user；传 leaf = 从那一轮往下接（分支）
    - 每轮 = 一条 user + 其 parent_id 指向它的 assistant 回复
    - muted 轮次跳过；返回顺序与旧 history() 一致，可直接喂 orchestrator
    """
    c = _get_conn()
    _migrate()
    if leaf is None:
        row = c.execute("SELECT id FROM messages WHERE session_id=? AND role='user' "
                        "ORDER BY id DESC LIMIT 1", (sid,)).fetchone()
        if not row:
            return []
        leaf = row["id"]
    chain = []
    seen = set()
    cur = leaf
    while cur is not None and cur not in seen and len(chain) < limit * 2 + 8:
        seen.add(cur)
        row = c.execute("SELECT id, role, content, parent_id, muted FROM messages "
                        "WHERE id=? AND session_id=?", (cur, sid)).fetchone()
        if row is None:
            break
        if not row["muted"]:
            turn = [{"role": "user", "content": row["content"]}]
            for a in c.execute("SELECT role, content FROM messages "
                               "WHERE session_id=? AND parent_id=? AND role='assistant' "
                               "ORDER BY id", (sid, cur)).fetchall():
                turn.append({"role": a["role"], "content": a["content"]})
            chain.append(turn)
        cur = row["parent_id"]
    out = []
    for turn in reversed(chain):           # 组序反转，组内保持 问→答
        out.extend(turn)
    return out


def branch_messages(sid, turn):
    """某一分支的主线消息（含 muted 轮次，带 id / parent_id / muted，给前端画树）。"""
    c = _get_conn()
    _migrate()
    try:
        turn = int(turn)
    except (TypeError, ValueError):
        return []
    cols = ("id, role, content, agent, verdict, coverage, trace, thinking, "
            "parent_id, muted, created_at")
    ids = []
    seen = set()
    cur = turn
    while cur is not None and cur not in seen:
        seen.add(cur)
        row = c.execute("SELECT id, parent_id, role FROM messages "
                        "WHERE id=? AND session_id=?", (cur, sid)).fetchone()
        if row is None or row["role"] != "user":
            break
        ids.append(row["id"])
        cur = row["parent_id"]
    ids.reverse()
    out = []
    for uid in ids:
        urow = c.execute("SELECT %s FROM messages WHERE id=?" % cols, (uid,)).fetchone()
        if urow:
            out.append(_msg_row(urow))
        for arow in c.execute("SELECT %s FROM messages "
                              "WHERE session_id=? AND parent_id=? AND role='assistant' "
                              "ORDER BY id" % cols, (sid, uid)).fetchall():
            out.append(_msg_row(arow))
    return out


def _msg_row(r):
    d = dict(r)
    try:
        d["trace"] = json.loads(d.get("trace") or "[]")
    except Exception:                                  # noqa: BLE001
        d["trace"] = []
    return d


def add_audit(sid, question, result):
    c = _get_conn()
    c.execute("INSERT INTO audit(session_id,question,result_json,created_at) VALUES(?,?,?,?)",
              (sid, question, json.dumps(result, ensure_ascii=False), _now()))
    c.commit()


def history(sid, limit=20):
    rows = _get_conn().execute(
        "SELECT role, content FROM messages WHERE session_id=? ORDER BY id DESC LIMIT ?",
        (sid, limit)).fetchall()
    return [{"role": r["role"], "content": r["content"]} for r in reversed(rows)]


def messages(sid, limit=200):
    """全量消息（含所有分支），带 id / parent_id / muted 供前端画对话树。"""
    _migrate()
    rows = _get_conn().execute(
        "SELECT id, role, content, agent, verdict, coverage, trace, thinking, "
        "parent_id, muted, created_at FROM messages "
        "WHERE session_id=? ORDER BY id LIMIT ?", (sid, limit)).fetchall()
    out = []
    for r in rows:
        d = dict(r)
        try:
            d["trace"] = json.loads(d.get("trace") or "[]")
        except Exception:                              # noqa: BLE001
            d["trace"] = []
        out.append(d)
    return out


def sessions(limit=30):
    rows = _get_conn().execute(
        "SELECT s.id, s.title, s.created_at, s.updated_at, "
        "(SELECT COUNT(*) FROM messages m WHERE m.session_id=s.id) AS n "
        "FROM sessions s ORDER BY s.updated_at DESC LIMIT ?", (limit,)).fetchall()
    return [dict(r) for r in rows]


def rename(sid, title):
    c = _get_conn()
    c.execute("UPDATE sessions SET title=? WHERE id=?", (title[:40], sid))
    c.commit()


def stats():
    c = _get_conn()
    return {
        "sessions": c.execute("SELECT COUNT(*) FROM sessions").fetchone()[0],
        "messages": c.execute("SELECT COUNT(*) FROM messages").fetchone()[0],
        "audits": c.execute("SELECT COUNT(*) FROM audit").fetchone()[0],
    }
