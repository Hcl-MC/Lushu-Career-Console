#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
路书工作台 v1.5 · 单端口发布入口（静态 dist + /api 反代）

架构与 2026-11-15 v1.4 线上发布一致：
  外部 3000 端口 -> 本进程
    静态资源      -> dist/        （203 个文件，每次请求现读）
    /api/*        -> 127.0.0.1:$BACKEND_PORT（backend/server.py，由本进程拉起）

启动：python3 app.py        （默认 3000；可用 PORT 环境变量覆盖）
停止：直接结束本进程即可，后端子进程随守护线程退出。
"""
import json
import mimetypes
import os
import subprocess
import sys
import threading
import time
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from urllib.error import HTTPError
from urllib.request import Request, urlopen

BASE = os.path.dirname(os.path.abspath(__file__))
DIST = os.path.join(BASE, "dist")
BACKEND_DIR = os.path.join(BASE, "backend")
BACKEND_PORT = int(os.environ.get("BACKEND_PORT", "8765"))
PORT = int(os.environ.get("PORT", "3000"))

# 逐跳首部不能透传（本进程自己重算 Content-Length）
HOP = {"transfer-encoding", "connection", "content-length",
       "content-encoding", "keep-alive", "proxy-authenticate"}


def start_backend():
    env = dict(os.environ)
    env["LUSHU_PORT"] = str(BACKEND_PORT)
    env["LUSHU_HOST"] = "127.0.0.1"
    cmd = [sys.executable, "server.py", "--port", str(BACKEND_PORT),
           "--host", "127.0.0.1"]
    try:
        subprocess.Popen(cmd, cwd=BACKEND_DIR, env=env,
                         stdout=subprocess.DEVNULL, stderr=subprocess.STDOUT)
    except Exception as exc:                                   # noqa: BLE001
        print("[warn] 后端进程启动失败: %s" % exc, flush=True)
        return
    for _ in range(60):
        try:
            urlopen("http://127.0.0.1:%d/api/health" % BACKEND_PORT,
                    timeout=1).read()
            print("[ok] 后端 %d 已就绪" % BACKEND_PORT, flush=True)
            return
        except Exception:                                      # noqa: BLE001
            time.sleep(0.5)
    print("[warn] 后端 30s 内未就绪，/api 将返回 502", flush=True)


class Handler(BaseHTTPRequestHandler):
    protocol_version = "HTTP/1.1"
    server_version = "LushuWorkbench/1.4"

    def log_message(self, fmt, *args):                          # 静默访问日志
        pass

    def _send(self, code, body, headers=None,
              ctype="application/json; charset=utf-8"):
        if isinstance(body, str):
            body = body.encode("utf-8")
        self.send_response(code)
        self.send_header("Content-Type", ctype)
        self.send_header("Content-Length", str(len(body)))
        self.send_header("Cache-Control", "no-store")
        for key, val in (headers or {}).items():
            self.send_header(key, val)
        self.end_headers()
        try:
            self.wfile.write(body)
        except (BrokenPipeError, ConnectionResetError):
            pass

    def _proxy(self, method):
        size = int(self.headers.get("Content-Length") or 0)
        payload = self.rfile.read(size) if size else None
        fwd = {}
        for key, val in self.headers.items():
            if key.lower() in ("content-type", "accept", "authorization",
                               "cookie", "user-agent", "referer"):
                fwd[key] = val
        req = Request("http://127.0.0.1:%d%s" % (BACKEND_PORT, self.path),
                      data=payload, method=method, headers=fwd)
        try:
            with urlopen(req, timeout=180) as resp:
                data = resp.read()
                hdrs = {k: v for k, v in resp.headers.items()
                        if k.lower() not in HOP}
                self._send(resp.status, data, hdrs,
                           resp.headers.get("Content-Type",
                                            "application/json; charset=utf-8"))
        except HTTPError as err:
            data = err.read()
            hdrs = {k: v for k, v in err.headers.items()
                    if k.lower() not in HOP}
            self._send(err.code, data, hdrs,
                       err.headers.get("Content-Type",
                                       "application/json; charset=utf-8"))
        except Exception as exc:                                # noqa: BLE001
            self._send(502, json.dumps(
                {"error": "后端不可达: %s" % exc}, ensure_ascii=False))

    def _static(self):
        rel = self.path.split("?", 1)[0]
        if rel in ("", "/"):
            rel = "/index.html"
        target = os.path.normpath(os.path.join(DIST, rel.lstrip("/")))
        # 目录穿越防护
        if not (target == DIST or target.startswith(DIST + os.sep)):
            return self._send(403, "forbidden", ctype="text/plain; charset=utf-8")
        if not os.path.isfile(target):
            target = os.path.join(DIST, "index.html")           # SPA 回退
        ctype = mimetypes.guess_type(target)[0] or "application/octet-stream"
        if ctype.startswith("text/") or ctype in (
                "application/javascript", "application/json",
                "image/svg+xml"):
            ctype += "; charset=utf-8"
        with open(target, "rb") as fobj:
            self._send(200, fobj.read(), ctype=ctype)

    def do_GET(self):
        if self.path.startswith("/api/"):
            return self._proxy("GET")
        return self._static()

    def do_POST(self):
        if self.path.startswith("/api/"):
            return self._proxy("POST")
        return self._send(404, {"error": "not found"})

    def do_OPTIONS(self):
        self.send_response(204)
        self.send_header("Access-Control-Allow-Origin", "*")
        self.send_header("Access-Control-Allow-Methods", "GET, POST, OPTIONS")
        self.send_header("Access-Control-Allow-Headers", "Content-Type")
        self.send_header("Content-Length", "0")
        self.end_headers()


if __name__ == "__main__":
    threading.Thread(target=start_backend, daemon=True).start()
    srv = ThreadingHTTPServer(("0.0.0.0", PORT), Handler)
    srv.daemon_threads = True
    print("[ok] 路书工作台 v1.5 已启动: http://0.0.0.0:%d" % PORT,
          flush=True)
    srv.serve_forever()
