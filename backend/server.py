# -*- coding: utf-8 -*-
"""路书智能体 · HTTP 服务（仅标准库）

接口：
  GET  /                 学生端聊天界面
  GET  /api/health       健康检查（模型、知识库、智能体数量）
  GET  /api/sessions     会话列表
  POST /api/session      新建会话
  GET  /api/history?id=  某会话消息
  POST /api/chat         {session_id, message} → 结构化结果（含内部链路）
  GET  /api/qa?run=1     跑验收用例（QA-70）并返回报告（可选，耗时较长）
  GET  /api/stats        调用日志真实统计（只读，聚合 audit 表；无估算字段）
  --- v1.5 新增 ---
  GET  /api/v15/majors    信息学院专业下拉（带资料状态）
  GET  /api/v15/quick     热门问题 / 身份标签
  GET  /api/v15/demo      演示问题集
  GET  /api/v15/gaps      缺失信息台账
  GET  /api/v15/gap-hits  真实未命中频次
  GET  /api/v15/fallback  兜底话术
  GET  /api/v15/provenance 来源与时效规则
  GET  /api/v15/favorites 收藏列表
  GET  /api/v15/plan      规划清单
  GET  /api/v15/sessions  对话搜索/筛选
  GET  /api/v15/feedback  反馈汇总
  POST /api/v15/*         删除/重命名对话、收藏、勾选、反馈、登记缺失

启动：python server.py [--port 8765] [--host 127.0.0.1]
"""
import json
import os
import re
import sys
import threading
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from urllib.parse import urlparse, parse_qs, quote

import config
import emotion
import explore
import filetools
import kb
import kbapi
import memory
import orchestrator
import proactive
import store
import stats_api
import v15_api          # v1.5 工作台新增能力
import policy_v15     # v1.5 口径层（供台账记录用）

_LOCK = threading.Lock()


def _cors(handler):
    """允许从 file:// 或其它端口的预览面板访问本机服务。"""
    handler.send_header("Access-Control-Allow-Origin", "*")
    handler.send_header("Access-Control-Allow-Methods", "GET, POST, DELETE, OPTIONS")
    handler.send_header("Access-Control-Allow-Headers", "Content-Type")
    handler.send_header("Access-Control-Max-Age", "86400")


def _json(handler, obj, code=200):
    body = json.dumps(obj, ensure_ascii=False).encode("utf-8")
    handler.send_response(code)
    handler.send_header("Content-Type", "application/json; charset=utf-8")
    handler.send_header("Content-Length", str(len(body)))
    handler.send_header("Cache-Control", "no-store")
    _cors(handler)
    handler.end_headers()
    handler.wfile.write(body)


def _file(handler, path, ctype):
    with open(path, "rb") as f:
        body = f.read()
    handler.send_response(200)
    handler.send_header("Content-Type", ctype)
    handler.send_header("Content-Length", str(len(body)))
    handler.send_header("Cache-Control", "no-store")
    _cors(handler)
    handler.end_headers()
    handler.wfile.write(body)


class Handler(BaseHTTPRequestHandler):
    server_version = "LuShu/1.5"

    def log_message(self, fmt, *args):
        if os.environ.get("LUSHU_VERBOSE"):
            sys.stderr.write("[%s] %s\n" % (self.log_date_time_string(), fmt % args))

    # ------------------------------------------------------------ OPTIONS
    def do_OPTIONS(self):
        self.send_response(204)
        _cors(self)
        self.send_header("Content-Length", "0")
        self.end_headers()

    # ------------------------------------------------------------ GET
    def do_GET(self):
        u = urlparse(self.path)
        q = parse_qs(u.query)
        try:
            if u.path in ("/", "/index.html"):
                return _file(self, os.path.join(config.WEB_DIR, "index.html"),
                             "text/html; charset=utf-8")
            if u.path == "/api/health":
                return _json(self, {
                    "ok": True,
                    "model": config.MODEL,
                    "kb": kb.status_note(),
                    "agents": len(orchestrator._load_agents()),
                    "stats": store.stats(),
                })
            if u.path == "/api/sessions":
                return _json(self, {"sessions": store.sessions()})
            if u.path == "/api/history":
                sid = (q.get("id") or [""])[0]
                turn = (q.get("turn") or [""])[0]
                if turn:
                    # 只回某一分支的主线消息（含被剪除轮，前端好显示）
                    return _json(self, {"session_id": sid,
                                        "messages": store.branch_messages(sid, turn)})
                return _json(self, {"session_id": sid, "messages": store.messages(sid)})
            if u.path == "/api/profile":
                sid = (q.get("sid") or ["local"])[0]
                return _json(self, {
                    "profile": memory.profile(sid),
                    "emotions": emotion.trend(sid),
                    "proactive": proactive.stats(sid),
                })
            if u.path == "/api/proactive":
                sid = (q.get("sid") or ["local"])[0]
                cand, why = proactive.daily(sid)
                return _json(self, {"candidate": cand, "reason": why,
                                    "stats": proactive.stats(sid)})
            # ---------------- 工作台只读数据（知识库 / 岗位 / 培养方案 / 指南）
            if u.path == "/api/kb/overview":
                return _json(self, kbapi.overview())
            if u.path == "/api/kb/docs":
                return _json(self, {"docs": kbapi.docs()})
            if u.path == "/api/kb/doc":
                did = (q.get("id") or [""])[0]
                data = kbapi.doc(did)
                if not data:
                    return _json(self, {"error": "doc not found", "id": did}, 404)
                return _json(self, data)
            if u.path == "/api/kb/search":
                kw = (q.get("q") or [""])[0]
                limit = int((q.get("limit") or ["30"])[0])
                return _json(self, {"q": kw, "hits": kbapi.search(kw, limit)})
            if u.path == "/api/kb/tables":
                return _json(self, kbapi.tables())
            if u.path == "/api/careers":
                major = (q.get("major") or [None])[0]
                return _json(self, kbapi.careers(major))
            if u.path == "/api/majors":
                return _json(self, {"majors": kbapi.majors()})
            if u.path == "/api/major":
                mid = (q.get("id") or ["CS"])[0]
                data = kbapi.major_plan(mid)
                if not data:
                    return _json(self, {"error": "major not found", "id": mid}, 404)
                return _json(self, data)
            if u.path == "/api/guides":
                return _json(self, kbapi.guides())
            if u.path == "/api/stats":
                # 只读统计：调用日志页用，聚合 audit 表，不写入任何数据
                try:
                    limit = int((q.get("limit") or ["30"])[0])
                    days = int((q.get("days") or ["14"])[0])
                except ValueError:
                    limit, days = 30, 14
                return _json(self, stats_api.stats(
                    limit=max(1, min(limit, 200)), days=max(7, min(days, 28))))
            if u.path == "/api/qa":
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
            return _json(self, {"error": "not found"}, 404)
        except Exception as e:                     # noqa: BLE001
            return _json(self, {"error": "%s: %s" % (type(e).__name__, e)}, 500)

    # ------------------------------------------------------------ POST
    def do_POST(self):
        u = urlparse(self.path)
        length = int(self.headers.get("Content-Length") or 0)
        raw = self.rfile.read(length) if length else b"{}"
        if u.path == "/api/file":
            # multipart/form-data：二进制 body，不能走 JSON 分支
            try:
                ctype = self.headers.get("Content-Type") or ""
                parts, err = _parse_multipart(ctype, raw)
                if err:
                    return _json(self, {"error": err}, 400)
                name, data = None, b""
                for head, body in parts:
                    fm = re.search(r'filename="([^"]*)"', head)
                    if fm and fm.group(1):
                        name, data = fm.group(1), body
                        break
                if not name:
                    return _json(self, {"error": "没有收到文件"}, 400)
                return _json(self, filetools.extract(name, data))
            except Exception as e:                     # noqa: BLE001
                return _json(self, {"error": "%s: %s" % (type(e).__name__, e)}, 500)

        try:
            data = json.loads(raw.decode("utf-8") or "{}")
        except json.JSONDecodeError:
            return _json(self, {"error": "bad json"}, 400)

        try:
            if u.path == "/api/session":
                sid = store.new_session(data.get("title") or "新对话")
                return _json(self, {"session_id": sid})

            if u.path == "/api/export":
                fmt = (data.get("format") or "docx").lower()
                title = (data.get("title") or "路书导出").strip()[:60]
                text = (data.get("text") or "").strip()
                if not text:
                    return _json(self, {"error": "导出内容为空"}, 400)
                if fmt == "docx":
                    mime = ("application/vnd.openxmlformats-officedocument"
                            ".wordprocessingml.document")
                    blob, ext = filetools.make_docx(title, text), "docx"
                elif fmt == "txt":
                    blob, mime, ext = filetools.make_txt(title, text), \
                        "text/plain; charset=utf-8", "txt"
                else:
                    blob, mime, ext = ("%s\n\n%s" % (title, text)).encode("utf-8"), \
                        "text/markdown; charset=utf-8", "md"
                safe = re.sub(r"[\\/:*?\"<>|]", "_", title) or "lushu"
                self.send_response(200)
                self.send_header("Content-Type", mime)
                self.send_header("Content-Disposition",
                                 "attachment; filename*=UTF-8''%s.%s"
                                 % (quote(safe), ext))
                self.send_header("Content-Length", str(len(blob)))
                self.end_headers()
                self.wfile.write(blob)
                return None

            if u.path == "/api/chat":
                text = (data.get("message") or "").strip()
                if not text:
                    return _json(self, {"error": "message 为空"}, 400)
                sid = store.ensure_session(data.get("session_id"))
                stu = (data.get("student_id") or "").strip() or None
                atts = [a for a in (data.get("attachments") or [])
                        if isinstance(a, dict) and a.get("name")][:3]
                # 分支：parent_id 指定接续哪一轮 user；校验不过就退回线性追加
                parent = data.get("parent_id")
                if parent is not None:
                    row = store.get_message(int(parent))
                    if not row or row.get("session_id") != sid or row.get("role") != "user":
                        parent = None
                with _LOCK:                        # 单进程串行，避免 SQLite 并发写
                    # 上下文只沿当前分支回溯（ThoughtDAG：连线即上下文，剪掉的轮不进模型）
                    hist = store.mainline(sid, leaf=parent, limit=30)
                    uid = store.add_message(sid, "user", text +
                                            ("".join("\n[附件] %s" % a["name"] for a in atts)
                                             if atts else ""), parent_id=parent)
                    res = orchestrator.run(text, hist, student_id=stu, attachments=atts)
                    store.add_message(sid, "assistant", res["answer"],
                                      agent=res.get("agent"), verdict=res.get("verdict"),
                                      coverage=res.get("coverage"),
                                      trace=res.get("steps") or res.get("trace"),
                                      thinking=res.get("thinking"), parent_id=uid)
                    store.add_audit(sid, text, res)
                # v1.5：未命中只记后台台账，学生可见文本不强调缺失
                if res.get("coverage") == "not_covered" or res.get("verdict") == "no_data":
                    try:
                        v15_api.note_gap_hit(text, res.get("route_basis") or "")
                    except Exception:            # noqa: BLE001  台账失败不影响作答
                        pass
                return _json(self, {"session_id": sid, "turn_id": uid, **res})

            # ---------------- v1.5 写接口 ----------------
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

            if u.path == "/api/message/mute":
                # 剪枝：muted 的轮次保留在库里，但不再进入下一轮模型上下文
                sid = store.ensure_session(data.get("session_id"))
                mid = data.get("message_id")
                muted = 1 if data.get("muted", True) else 0
                if mid is None:
                    return _json(self, {"error": "message_id 为空"}, 400)
                row = store.get_message(int(mid))
                if not row or row.get("session_id") != sid:
                    return _json(self, {"error": "message 不在该会话"}, 404)
                store.set_muted(int(mid), muted)
                return _json(self, {"session_id": sid, "message_id": int(mid),
                                    "muted": bool(muted)})

            if u.path == "/api/explore/terms":
                # 探索模式：从一段回答里抽「还能往下点」的术语（不改动 /api/chat 任何行为）
                ans = (data.get("answer") or "").strip()
                if not ans:
                    return _json(self, {"error": "answer 为空"}, 400)
                q = (data.get("question") or "").strip()
                return _json(self, {"terms": explore.terms(q, ans)})

            return _json(self, {"error": "not found"}, 404)
        except Exception as e:                     # noqa: BLE001
            return _json(self, {"error": "%s: %s" % (type(e).__name__, e)}, 500)




def _parse_multipart(ctype, body):
    """极简 multipart/form-data 切分（只需取第一个带 filename 的部件）。"""
    m = re.search(r'boundary="?([^";]+)"?', ctype or "")
    if not m:
        return None, "缺少 boundary（要用 FormData 上传）"
    bnd = b"--" + m.group(1).encode("utf-8")
    parts = []
    for seg in body.split(bnd):
        seg = seg.strip(b"\r\n")
        if not seg or seg == b"--" or seg == b"":
            continue
        head, sep, payload = seg.partition(b"\r\n\r\n")
        if not sep:
            head, sep, payload = seg.partition(b"\n\n")
        if not sep:
            continue
        parts.append((head.decode("utf-8", "replace"), payload))
    return parts, None

def main():
    port = config.WEB_PORT
    host = config.WEB_HOST
    if "--port" in sys.argv:
        port = int(sys.argv[sys.argv.index("--port") + 1])
    if "--host" in sys.argv:
        host = sys.argv[sys.argv.index("--host") + 1]

    try:
        v15_api.init_v15_tables()
        print("[v1.5] 工作台新表就绪（收藏/反馈/规划清单/缺失命中）")
    except Exception as e:                       # noqa: BLE001
        print("[v1.5] 新表初始化跳过：%s" % e)
    srv = ThreadingHTTPServer((host, port), Handler)
    print("路书智能体已启动：http://%s:%d" % (host, port))
    print("模型：%s ｜ %s" % (config.MODEL, kb.status_note()))
    try:
        srv.serve_forever()
    except KeyboardInterrupt:
        print("\n已停止")


if __name__ == "__main__":
    main()
