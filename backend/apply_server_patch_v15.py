# -*- coding: utf-8 -*-
"""server.py 增加 v1.5 工作台接口（可重复执行、唯一命中校验）。"""
import io
import os

BASE = os.path.dirname(os.path.abspath(__file__))
PATH = os.path.join(BASE, "server.py")
LOG = []

with io.open(PATH, "r", encoding="utf-8", newline="") as f:
    t = f.read().replace("\r\n", "\n")


def rep(old, new, tag):
    global t
    if new in t:
        LOG.append((tag, "SKIP 已应用")); return
    if t.count(old) != 1:
        raise SystemExit("!! [%s] 命中 %d 次，拒绝替换" % (tag, t.count(old)))
    t = t.replace(old, new, 1)
    LOG.append((tag, "OK"))


# 1) 导入
rep("import store\nimport stats_api",
    "import store\nimport stats_api\nimport v15_api          # v1.5 工作台新增能力\n"
    "import policy_v15     # v1.5 口径层（供台账记录用）",
    "导入 v15_api")

# 2) 文档头补接口清单
rep("  GET  /api/stats        调用日志真实统计（只读，聚合 audit 表；无估算字段）",
    "  GET  /api/stats        调用日志真实统计（只读，聚合 audit 表；无估算字段）\n"
    "  --- v1.5 新增 ---\n"
    "  GET  /api/v15/majors    信息学院专业下拉（带资料状态）\n"
    "  GET  /api/v15/quick     热门问题 / 身份标签\n"
    "  GET  /api/v15/demo      演示问题集\n"
    "  GET  /api/v15/gaps      缺失信息台账\n"
    "  GET  /api/v15/gap-hits  真实未命中频次\n"
    "  GET  /api/v15/fallback  兜底话术\n"
    "  GET  /api/v15/provenance 来源与时效规则\n"
    "  GET  /api/v15/favorites 收藏列表\n"
    "  GET  /api/v15/plan      规划清单\n"
    "  GET  /api/v15/sessions  对话搜索/筛选\n"
    "  GET  /api/v15/feedback  反馈汇总\n"
    "  POST /api/v15/*         删除/重命名对话、收藏、勾选、反馈、登记缺失",
    "接口清单")

# 3) CORS 允许 DELETE（前端删除对话用 POST，这里顺带放开）
rep('handler.send_header("Access-Control-Allow-Methods", "GET, POST, OPTIONS")',
    'handler.send_header("Access-Control-Allow-Methods", "GET, POST, DELETE, OPTIONS")',
    "CORS 方法")

# 4) GET 分支：在 return 404 前插入 v1.5 只读接口
rep('''            if u.path == "/api/qa":
                if (q.get("run") or ["0"])[0] != "1":
                    return _json(self, {"ok": False, "hint": "加 ?run=1 才真正执行"})
                import qa_suite
                report = qa_suite.run_all()
                return _json(self, report)
            return _json(self, {"error": "not found"}, 404)''',
    '''            if u.path == "/api/qa":
                if (q.get("run") or ["0"])[0] != "1":
                    return _json(self, {"ok": False, "hint": "加 ?run=1 才真正执行"})
                import qa_suite
                report = qa_suite.run_all()
                return _json(self, report)
            # ---------------- v1.5 只读接口 ----------------
            if u.path == "/api/v15/majors":
                return _json(self, v15_api.major_options())
            if u.path == "/api/v15/quick":
                return _json(self, v15_api.quick_questions())
            if u.path == "/api/v15/demo":
                return _json(self, v15_api.demo_questions())
            if u.path == "/api/v15/gaps":
                return _json(self, v15_api.gap_ledger())
            if u.path == "/api/v15/gap-hits":
                return _json(self, v15_api.gap_hits(
                    int((q.get("limit") or ["50"])[0])))
            if u.path == "/api/v15/fallback":
                return _json(self, v15_api.fallback_scripts())
            if u.path == "/api/v15/provenance":
                return _json(self, v15_api.provenance_rules())
            if u.path == "/api/v15/favorites":
                return _json(self, {"favorites": v15_api.favorites()})
            if u.path == "/api/v15/plan":
                return _json(self, {"items": v15_api.plan_get(
                    (q.get("sid") or ["local"])[0])})
            if u.path == "/api/v15/sessions":
                return _json(self, v15_api.search_sessions(
                    keyword=(q.get("q") or [""])[0],
                    status=(q.get("status") or [""])[0]))
            if u.path == "/api/v15/feedback":
                return _json(self, v15_api.feedback_summary())
            return _json(self, {"error": "not found"}, 404)''',
    "GET 分支新增只读接口")

# 5) POST 分支：在 /api/chat 之后、/api/message/mute 之前插入写接口
rep('''            if u.path == "/api/message/mute":''',
    '''            # ---------------- v1.5 写接口 ----------------
            if u.path == "/api/v15/session/delete":
                sid = (data.get("session_id") or "").strip()
                if not sid:
                    return _json(self, {"error": "session_id 为空"}, 400)
                return _json(self, v15_api.delete_session(sid))

            if u.path == "/api/v15/session/rename":
                sid = (data.get("session_id") or "").strip()
                if not sid:
                    return _json(self, {"error": "session_id 为空"}, 400)
                return _json(self, v15_api.rename_session(
                    sid, data.get("title") or "新对话"))

            if u.path == "/api/v15/sessions/cleanup":
                return _json(self, v15_api.cleanup_empty())

            if u.path == "/api/v15/favorite":
                return _json(self, v15_api.add_favorite(
                    data.get("session_id") or "local",
                    data.get("title") or "收藏", data.get("content") or "",
                    data.get("kind") or "answer"))

            if u.path == "/api/v15/favorite/delete":
                return _json(self, v15_api.del_favorite(int(data.get("id") or 0)))

            if u.path == "/api/v15/plan/set":
                return _json(self, v15_api.plan_set(
                    data.get("session_id") or "local",
                    data.get("item_key") or "", data.get("label") or "",
                    bool(data.get("done", True))))

            if u.path == "/api/v15/plan/from-answer":
                return _json(self, v15_api.plan_from_answer(
                    data.get("session_id") or "local",
                    data.get("answer") or ""))

            if u.path == "/api/v15/feedback":
                return _json(self, v15_api.add_feedback(
                    data.get("session_id") or "local",
                    data.get("message_id"), data.get("rating"),
                    data.get("note") or ""))

            if u.path == "/api/v15/gap-hit":
                return _json(self, v15_api.note_gap_hit(
                    data.get("question") or "", data.get("gap_hint") or ""))

            if u.path == "/api/message/mute":''',
    "POST 分支新增写接口")

# 6) 启动时初始化 v1.5 新表
rep('''    srv = ThreadingHTTPServer((host, port), Handler)''',
    '''    try:
        v15_api.init_v15_tables()
        print("[v1.5] 工作台新表就绪（收藏/反馈/规划清单/缺失命中）")
    except Exception as e:                       # noqa: BLE001
        print("[v1.5] 新表初始化跳过：%s" % e)
    srv = ThreadingHTTPServer((host, port), Handler)''',
    "启动初始化新表")

# 7) 记录未命中到台账（在 /api/chat 写审计后追加，不改动回答）
rep('''                    store.add_audit(sid, text, res)
                return _json(self, {"session_id": sid, "turn_id": uid, **res})''',
    '''                    store.add_audit(sid, text, res)
                # v1.5：未命中只记后台台账，学生可见文本不强调缺失
                if res.get("coverage") == "not_covered" or res.get("verdict") == "no_data":
                    try:
                        v15_api.note_gap_hit(text, res.get("route_basis") or "")
                    except Exception:            # noqa: BLE001  台账失败不影响作答
                        pass
                return _json(self, {"session_id": sid, "turn_id": uid, **res})''',
    "未命中自动登记台账")

with io.open(PATH, "w", encoding="utf-8", newline="\n") as f:
    f.write(t)

print("=" * 72)
for tag, st in LOG:
    print("  %-36s %s" % (tag, st))
print("=" * 72)
