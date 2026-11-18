# -*- coding: utf-8 -*-
"""主动提醒（不是群发问候）

参考插件的 proactive 链路（候选 → 时机/配额/免打扰 → 发送前复核），
落到路书场景只保留「对学生真有推进作用」的候选，而且每条都必须能指回库里的记录：

  节点   maj_key_node      本学期有实训/证书/赛事的节点
  证书   maj_certificate   本专业可考的证，还没聊过
  升学   maj_path_coverage 目标路径只覆盖一部分（要早问归口部门）
  续聊   episodes          上次聊到一半的话题

硬约束：22:00–08:00 不推；每天最多 1 条；同一候选 7 天内不重复；
没有专业画像不推（不猜）。所有文案只看库字段，不自创日期与数字。
"""
import time

import kb
import memory

# ---------------- 配置（与插件的 rhythm / budget 对应，但只留必要项）
QUIET_START = 22          # 免打扰开始（含）
QUIET_END = 8             # 免打扰结束（不含）
DAILY_BUDGET = 1          # 每天最多几条
COOLDOWN_DAYS = 7         # 同一候选冷却天数


def _now():
    return time.localtime()


def in_quiet_hours(now=None):
    h = (now or _now()).tm_hour
    return h >= QUIET_START or h < QUIET_END


def _sent_today(sid):
    c = memory._conn()
    return c.execute(
        "SELECT COUNT(*) FROM proactive_log WHERE student_id=? AND substr(sent_at,1,10)=?",
        (sid, time.strftime("%Y-%m-%d", _now()))).fetchone()[0]


def _cooled(sid, pkey):
    c = memory._conn()
    since = time.strftime("%Y-%m-%d %H:%M:%S",
                          time.localtime(time.time() - COOLDOWN_DAYS * 86400))
    row = c.execute("SELECT 1 FROM proactive_log WHERE student_id=? AND pkey=? "
                    "AND sent_at>=?", (sid, pkey, since)).fetchone()
    return bool(row)


def _log(sid, pkey, text):
    c = memory._conn()
    c.execute("INSERT INTO proactive_log(student_id,pkey,text,sent_at) VALUES(?,?,?,?)",
              (sid, pkey, text, time.strftime("%Y-%m-%d %H:%M:%S", _now())))
    c.commit()


# ---------------------------------------------------------------- 候选
def _semester_of(profile):
    if profile.get("semester"):
        return profile["semester"]
    if profile.get("grade"):
        return min(profile["grade"] * 2 - 1, 6)
    return None


def _node_cand(profile):
    major = profile.get("major")
    code = kb._MAJOR2CODE.get(major) if major else None
    sem = _semester_of(profile)
    if not code or not sem or not kb.available():
        return None
    rows = kb._get_conn().execute(
        "SELECT node_type, detail FROM maj_key_node WHERE major_id=? AND semester=? "
        "ORDER BY id", (code, sem)).fetchall()
    picked = [r for r in rows if r["detail"] and any(
        k in (r["node_type"] or "") for k in ("实践", "实训", "赛", "证", "实习", "考核"))]
    if not picked:
        return None
    r = picked[0]
    detail = r["detail"].strip()[:24]
    return {
        "key": "node:%s:%s:%s" % (code, sem, detail),
        "kind": "节点",
        "title": "第 %d 学期的节点" % sem,
        "text": "第 %d 学期有「%s」（%s）。要不要现在把这块排进你的学期清单？"
                % (sem, detail, (r["node_type"] or "").strip() or "常规"),
        "why": "maj_key_node · %s" % major,
        "ask": "%s第 %d 学期有哪些实训和考核" % (major, sem),
        "priority": 1,
    }


def _cert_cand(profile):
    major = profile.get("major")
    code = kb._MAJOR2CODE.get(major) if major else None
    if not code or not kb.available():
        return None
    rows = kb._get_conn().execute(
        "SELECT cert_name, cert_level FROM maj_certificate WHERE major_id=? ORDER BY seq",
        (code,)).fetchall()
    done = {v["value"] for v in memory.facts(profile["student_id"])
            if v["fkey"].startswith("topic:证书")}
    if not rows:
        return None
    r = rows[0]
    if done:
        return {
            "key": "cert:%s:next" % code,
            "kind": "证书",
            "title": "证书清单",
            "text": "上次聊过证书了。本专业库里有 %d 个证，第一个是「%s」（%s），"
                    "要不要看哪个学期适合考？" % (len(rows), r["cert_name"], r["cert_level"] or "等级未标注"),
            "why": "maj_certificate · %s" % major,
            "ask": "%s要考哪些证" % major,
            "priority": 3,
        }
    return {
        "key": "cert:%s:first" % code,
        "kind": "证书",
        "title": "可考证书",
        "text": "本专业库里有 %d 个可考证书，第一个是「%s」（%s）。要不要看看报考与学期安排？"
                % (len(rows), r["cert_name"], r["cert_level"] or "等级未标注"),
        "why": "maj_certificate · %s" % major,
        "ask": "%s要考哪些证" % major,
        "priority": 2,
    }


def _path_cand(profile):
    major = profile.get("major")
    code = kb._MAJOR2CODE.get(major) if major else None
    if not code or not kb.available():
        return None
    rows = kb._get_conn().execute(
        "SELECT path, coverage, note FROM maj_path_coverage WHERE major_id=? "
        "AND coverage LIKE '%部分%' ORDER BY path_code", (code,)).fetchall()
    if not rows:
        return None
    r = rows[0]
    return {
        "key": "path:%s:%s" % (code, r["path"]),
        "kind": "升学",
        "title": "%s 只覆盖一部分" % r["path"],
        "text": "%s在你专业只覆盖一部分（缺报名条件、科目这类细节），越早问招生就业处越稳。" % r["path"],
        "why": "maj_path_coverage · %s" % major,
        "ask": "%s怎么准备" % r["path"],
        "priority": 2,
    }


def _resume_cand(profile):
    eps = profile.get("episodes") or []
    if not eps:
        return None
    last = eps[0]
    gap_days = _days_since(last.get("occurred_at"))
    if gap_days is None or gap_days < 3:
        return None
    return {
        "key": "resume:%s" % (last.get("occurred_at") or "")[:10],
        "kind": "续聊",
        "title": "%d 天没见了" % gap_days,
        "text": "上次你问的是「%s」。现在有进展了吗？需要我接着往下讲就说一声。"
                % (last.get("summary") or "")[:40],
        "why": "episodes · 共同经历",
        "ask": (last.get("summary") or "").replace("问过：", ""),
        "priority": 0,
    }


def _days_since(stamp):
    if not stamp:
        return None
    try:
        t = time.mktime(time.strptime(stamp[:19], "%Y-%m-%d %H:%M:%S"))
    except ValueError:
        return None
    return int((time.time() - t) // 86400)


# ---------------------------------------------------------------- 对外
def candidates(student_id):
    """按优先级列出候选（已过滤冷却），供页面展示或测试调用。"""
    p = memory.profile(student_id)
    if not p.get("major"):
        return []
    out = []
    for fn in (_resume_cand, _node_cand, _cert_cand, _path_cand):
        try:
            c = fn(p)
        except Exception:                                  # noqa: BLE001
            c = None
        if c and not _cooled(p["student_id"], c["key"]):
            out.append(c)
    out.sort(key=lambda x: x["priority"])
    return out


def pick(student_id, now=None):
    """返回本轮该推的一条；不该推返回 (None, 原因)。"""
    sid = memory.ensure(student_id)
    if in_quiet_hours(now):
        return None, "免打扰时段（%02d:00–%02d:00）" % (QUIET_START, QUIET_END)
    if _sent_today(sid) >= DAILY_BUDGET:
        return None, "今日已达上限 %d 条" % DAILY_BUDGET
    cs = candidates(sid)
    if not cs:
        return None, "没有可用候选（或都在冷却期）"
    c = cs[0]
    _log(sid, c["key"], c["text"])
    return c, "ok"


def daily(student_id, now=None):
    """页面打开时调用：今天推过就返回那条，没推过就按配额挑一条。

    这样刷新页面不会把配额刷掉，也不会重复推同一条。
    """
    sid = memory.ensure(student_id)
    c = memory._conn()
    row = c.execute(
        "SELECT pkey, text, sent_at FROM proactive_log WHERE student_id=? "
        "AND substr(sent_at,1,10)=? ORDER BY id DESC LIMIT 1",
        (sid, time.strftime("%Y-%m-%d", now or _now()))).fetchone()
    if row:
        return ({"key": row["pkey"], "kind": "今日已推", "title": "今天已经提醒过",
                 "text": row["text"], "why": "proactive_log", "sent_at": row["sent_at"]},
                "今天已推过，不重复")
    return pick(sid, now)


def stats(student_id):
    c = memory._conn()
    sid = memory.ensure(student_id)
    n = c.execute("SELECT COUNT(*) FROM proactive_log WHERE student_id=?", (sid,)).fetchone()[0]
    last = c.execute("SELECT text, sent_at FROM proactive_log WHERE student_id=? "
                     "ORDER BY id DESC LIMIT 1", (sid,)).fetchone()
    return {"sent_total": n,
            "sent_today": _sent_today(sid),
            "quiet": in_quiet_hours(),
            "last": (dict(last) if last else None)}
