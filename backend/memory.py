# -*- coding: utf-8 -*-
"""长期记忆与学生画像（跨会话）

参考 astrbot_plugin_private_companion 的记忆分层（person / episodes / pinned /
reflection），落到路书场景只保留三件对学生真正有用的事：

  facts     稳定事实：专业、年级、学期、目标路径、关注主题（带命中次数）
  episodes  共同经历：问过什么、得到过什么结论、办成过什么
  emotions  情绪轨迹：只记录可观察的表达，不做诊断、不贴标签

设计约束：
- 写入是确定性抽取（正则 + 实体规则），不调模型，保证每轮都能落、成本为零；
- 召回按「关键词命中数 + 新近度」排序，不引入向量库；
- 只记学生自己说过的话推导出来的内容，不推测性格、不做画像结论；
- 与会话解耦：student_id 跨会话稳定，换新对话也记得你。
"""
import re
import time

import entities
import store

_SCHEMA = """
CREATE TABLE IF NOT EXISTS students (
  id TEXT PRIMARY KEY,
  created_at TEXT,
  last_seen TEXT,
  turns INTEGER DEFAULT 0
);
CREATE TABLE IF NOT EXISTS student_facts (
  student_id TEXT NOT NULL,
  fkey TEXT NOT NULL,
  value TEXT,
  hits INTEGER DEFAULT 1,
  first_at TEXT,
  last_at TEXT,
  PRIMARY KEY (student_id, fkey)
);
CREATE TABLE IF NOT EXISTS episodes (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  student_id TEXT NOT NULL,
  kind TEXT,
  summary TEXT,
  occurred_at TEXT
);
CREATE TABLE IF NOT EXISTS emotions (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  student_id TEXT NOT NULL,
  label TEXT,
  intensity INTEGER DEFAULT 1,
  evidence TEXT,
  occurred_at TEXT
);
CREATE TABLE IF NOT EXISTS proactive_log (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  student_id TEXT NOT NULL,
  pkey TEXT,
  text TEXT,
  sent_at TEXT
);
CREATE INDEX IF NOT EXISTS idx_ep_student ON episodes(student_id, id);
CREATE INDEX IF NOT EXISTS idx_emo_student ON emotions(student_id, id);
CREATE INDEX IF NOT EXISTS idx_pro_student ON proactive_log(student_id, id);
"""

_inited = False


def _now():
    return time.strftime("%Y-%m-%d %H:%M:%S")


def _conn():
    global _inited
    c = store._get_conn()
    if not _inited:
        c.executescript(_SCHEMA)
        c.commit()
        _inited = True
    return c


# ---------------------------------------------------------------- 学生
def ensure(student_id):
    sid = (student_id or "").strip() or "local"
    c = _conn()
    row = c.execute("SELECT id FROM students WHERE id=?", (sid,)).fetchone()
    if not row:
        c.execute("INSERT INTO students(id,created_at,last_seen,turns) VALUES(?,?,?,0)",
                  (sid, _now(), _now()))
    else:
        c.execute("UPDATE students SET last_seen=? WHERE id=?", (_now(), sid))
    c.commit()
    return sid


def _touch(sid):
    c = _conn()
    c.execute("UPDATE students SET turns=turns+1, last_seen=? WHERE id=?", (_now(), sid))
    c.commit()


# ---------------------------------------------------------------- 事实写入
def _put_fact(sid, key, value):
    if not value:
        return False
    value = str(value).strip()
    if not value:
        return False
    c = _conn()
    row = c.execute("SELECT value FROM student_facts WHERE student_id=? AND fkey=?",
                    (sid, key)).fetchone()
    if row:
        same = (row["value"] or "") == value
        c.execute("UPDATE student_facts SET value=?, hits=hits+?, last_at=? "
                  "WHERE student_id=? AND fkey=?",
                  (value, 1 if same else 1, _now(), sid, key))
        changed = not same
    else:
        c.execute("INSERT INTO student_facts(student_id,fkey,value,hits,first_at,last_at) "
                  "VALUES(?,?,?,1,?,?)", (sid, key, value, _now(), _now()))
        changed = True
    c.commit()
    return changed


# 目标路径的常见表述 → 标准值（只认学生自己说的）
_GOAL_WORDS = [
    ("专插本", ("专插本", "插本")),
    ("专升本", ("专升本",)),
    ("就业", ("就业", "找工作", "上班", "实习")),
    ("考编", ("考编", "考公", "编制", "公务员")),
    ("考研", ("考研",)),
]

# 关注主题词 → 标准名（与 gov_group 的分组口径一致，不自创分类）
_TOPIC_WORDS = [
    ("岗位", ("岗位", "就业方向", "干什么", "能去哪些")),
    ("课程", ("课程", "学什么", "学分", "学时")),
    ("证书", ("证书", "考证", "1+X")),
    ("升学", ("专插本", "专升本", "三二分段", "升学")),
    ("生活", ("宿舍", "食堂", "报修", "校园卡", "快递")),
    ("政务", ("在读证明", "成绩单", "请假", "奖助", "盖章")),
    ("收费", ("学费", "住宿费", "资助")),
    ("区域", ("大湾区", "行情", "就业环境")),
    ("求职", ("简历", "面试", "三方", "试用期")),
]


def observe(student_id, text, ent=None):
    """每轮调用：从这一句里抽出稳定事实写进画像。返回本轮新增/变更的键。"""
    sid = ensure(student_id)
    ent = ent or {}
    changed = []
    if ent.get("major") and _put_fact(sid, "major", ent["major"]):
        changed.append("major")
    if ent.get("grade") and _put_fact(sid, "grade", ent["grade"]):
        changed.append("grade")
    if ent.get("semester") and _put_fact(sid, "semester", ent["semester"]):
        changed.append("semester")
    if ent.get("path") and _put_fact(sid, "path", ent["path"]):
        changed.append("path")

    t = text or ""
    for name, words in _GOAL_WORDS:
        if any(w in t for w in words):
            if _put_fact(sid, "goal", name):
                changed.append("goal")
            break
    for name, words in _TOPIC_WORDS:
        if any(w in t for w in words):
            _put_fact(sid, "topic:" + name, "1")
            break
    _touch(sid)
    return changed


def note_episode(student_id, kind, summary):
    """记一条共同经历（问过什么、得到什么结论）。同一天同一句不重复写。"""
    sid = ensure(student_id)
    summary = re.sub(r"\s+", " ", (summary or "")).strip()[:200]
    if not summary:
        return
    c = _conn()
    dup = c.execute("SELECT 1 FROM episodes WHERE student_id=? AND summary=? "
                    "AND substr(occurred_at,1,10)=substr(?,1,10)",
                    (sid, summary, _now())).fetchone()
    if dup:
        return
    c.execute("INSERT INTO episodes(student_id,kind,summary,occurred_at) VALUES(?,?,?,?)",
              (sid, kind or "qa", summary, _now()))
    c.commit()


# ---------------------------------------------------------------- 读取
def facts(student_id):
    c = _conn()
    rows = c.execute("SELECT fkey, value, hits, first_at, last_at FROM student_facts "
                     "WHERE student_id=? ORDER BY hits DESC, last_at DESC",
                     (ensure(student_id),)).fetchall()
    return [dict(r) for r in rows]


def profile(student_id):
    sid = ensure(student_id)
    fs = {f["fkey"]: f for f in facts(sid)}
    c = _conn()
    eps = [dict(r) for r in c.execute(
        "SELECT kind, summary, occurred_at FROM episodes WHERE student_id=? "
        "ORDER BY id DESC LIMIT 6", (sid,)).fetchall()]
    emo = c.execute("SELECT label, COUNT(*) n FROM emotions WHERE student_id=? "
                    "AND occurred_at>=? GROUP BY label ORDER BY n DESC LIMIT 1",
                    (sid, time.strftime("%Y-%m-%d", time.localtime(time.time() - 14 * 86400)))
                    ).fetchone()
    turns = c.execute("SELECT turns, created_at FROM students WHERE id=?", (sid,)).fetchone()
    topics = sorted(
        [(k.split(":", 1)[1], v["hits"]) for k, v in fs.items() if k.startswith("topic:")],
        key=lambda x: -x[1])
    grade = int((fs.get("grade") or {}).get("value") or 0) or None
    semester = int((fs.get("semester") or {}).get("value") or 0) or None
    if not semester and grade:            # 只知道年级时，「这学期」= 该年级第一学期
        semester = min(grade * 2 - 1, 6)
    return {
        "student_id": sid,
        "major": (fs.get("major") or {}).get("value"),
        "grade": grade,
        "semester": semester,
        "path": (fs.get("path") or {}).get("value"),
        "goal": (fs.get("goal") or {}).get("value"),
        "topics": topics[:4],
        "turns": (turns["turns"] if turns else 0),
        "since": (turns["created_at"] if turns else ""),
        "episodes": eps,
        "recent_emotion": (emo["label"] if emo else None),
    }


def context_text(student_id):
    """注入子智能体的一段画像说明（≤120 字）；没有画像返回空串。"""
    p = profile(student_id)
    parts = []
    if p["major"]:
        who = p["major"]
        if p["grade"]:
            who += " %s" % {1: "大一", 2: "大二", 3: "大三"}.get(p["grade"], "大%d" % p["grade"])
        if p["semester"]:
            who += "（第 %d 学期）" % p["semester"]
        parts.append("专业年级：" + who)
    if p["goal"] or p["path"]:
        parts.append("目标：" + (p["goal"] or p["path"]))
    if p["topics"]:
        parts.append("关注过：" + "、".join("%s(%d)" % (t, n) for t, n in p["topics"]))
    if not parts:
        return ""
    tail = ""
    if p["episodes"]:
        tail = "；上次聊到「%s」" % _clip(p["episodes"][0]["summary"], 24)
    return ("【学生画像 · 跨会话记忆】" + "；".join(parts) + tail +
            "。可以直接用这些信息答话，不必再问一遍；但不要把画像当成事实出处。")


def recall(student_id, query, k=4):
    """按关键词命中 + 新近度召回相关记忆，用于「你上次问过…」这类承接。"""
    sid = ensure(student_id)
    toks = [t for t in re.findall(r"[一-鿿]{2,4}|[A-Za-z0-9]{2,}", query or "")][:8]
    if not toks:
        return []
    c = _conn()
    rows = c.execute("SELECT kind, summary, occurred_at FROM episodes WHERE student_id=? "
                     "ORDER BY id DESC LIMIT 60", (sid,)).fetchall()
    out = []
    for i, r in enumerate(rows):
        s = r["summary"] or ""
        score = sum(1 for t in toks if t in s)
        if score:
            out.append((score - i * 0.02, dict(r)))
    out.sort(key=lambda x: -x[0])
    return [x[1] for x in out[:k]]


def _clip(s, n):
    s = re.sub(r"\s+", " ", (s or "").strip())
    return s if len(s) <= n else s[:n] + "…"
