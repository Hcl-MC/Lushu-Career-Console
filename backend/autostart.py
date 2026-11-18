# -*- coding: utf-8 -*-
"""开机/手动自启动守门（wscript 隐藏调用，无黑窗）。

规则：
- 端口 8765 已有服务在监听 → 直接退出，绝不重复启动；
- 没在跑 → 启动 server.py，stdout/stderr 全部追加进 server.log（排障看它）。

用法：
  python autostart.py          # 手动补拉服务
  wscript start_server.vbs     # 隐藏窗口（启动文件夹里放的就是它）
"""
import os
import socket
import subprocess
import sys

PORT = 8765
HERE = os.path.dirname(os.path.abspath(__file__))

s = socket.socket()
s.settimeout(1)
alive = s.connect_ex(("127.0.0.1", PORT)) == 0
s.close()
if alive:
    sys.exit(0)                       # 已在跑，别动它

log = open(os.path.join(HERE, "server.log"), "ab")
subprocess.Popen(
    [sys.executable, os.path.join(HERE, "server.py")],
    cwd=HERE, stdout=log, stderr=subprocess.STDOUT,
    creationflags=getattr(subprocess, "CREATE_NO_WINDOW", 0))
