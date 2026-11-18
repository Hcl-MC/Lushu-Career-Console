#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""路书工作台 · 一键启动（路径无关，Windows / Linux / macOS 通用）
直接运行本文件即可；等价于在项目根目录执行 `python app.py`。
外部端口默认 3000，后端 8765 由 app.py 自动拉起。
"""
import os, sys, runpy
HERE = os.path.dirname(os.path.abspath(__file__))
os.chdir(HERE)
sys.argv = [os.path.join(HERE, "app.py")]
runpy.run_path(os.path.join(HERE, "app.py"), run_name="__main__")
