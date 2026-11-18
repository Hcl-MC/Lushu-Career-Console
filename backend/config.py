# -*- coding: utf-8 -*-
"""路书智能体 · DeepSeek 配置

API Key 优先级：环境变量 DEEPSEEK_API_KEY > 同目录 .env 文件。
"""
import os

BASE_DIR = os.path.dirname(os.path.abspath(__file__))


def _load_env_file():
    env_path = os.path.join(BASE_DIR, ".env")
    if not os.path.exists(env_path):
        return
    with open(env_path, encoding="utf-8") as f:
        for line in f:
            line = line.strip()
            if not line or line.startswith("#") or "=" not in line:
                continue
            k, _, v = line.partition("=")
            os.environ.setdefault(k.strip(), v.strip().strip('"').strip("'"))


_load_env_file()

API_KEY = os.environ.get("DEEPSEEK_API_KEY", "")
BASE_URL = os.environ.get("DEEPSEEK_BASE_URL", "https://api.deepseek.com")
MODEL = os.environ.get("DEEPSEEK_MODEL", "deepseek-chat")

# 生成参数：路由与终审要稳定，温度压低
TEMPERATURE = 0.3
MAX_TOKENS = 1200
TIMEOUT_SEC = 60

# 知识库 SQLite（画布 DATA-04 指定的库名）；把 lu_shu_kb_v1.2.db 放进 kb/ 即自动挂载
KB_DIR = os.path.join(BASE_DIR, "kb")
KB_DB_PATH = os.path.join(KB_DIR, "lu_shu_kb_v1.2.db")

# 画布导出提示词（由 _提示词导出.py 生成）
# v1.5：提示词升级为 prompts_v1.5.json（v1.3 原文件保留，可一键回滚）
PROMPTS_JSON = os.path.join(BASE_DIR, "prompts", "prompts_v1.5.json")

# v1.5 新增配置资产（工作台侧）
ASSETS_DIR = os.path.join(BASE_DIR, "assets")
DEMO_QUESTIONS_PATH = os.path.join(ASSETS_DIR, "demo_questions_v1.5.json")
MAJOR_OPTIONS_PATH = os.path.join(ASSETS_DIR, "major_options_v1.5.json")
GAP_LEDGER_PATH = os.path.join(ASSETS_DIR, "gap_ledger_v1.5.json")
FALLBACK_SCRIPTS_PATH = os.path.join(ASSETS_DIR, "fallback_scripts_v1.5.md")
PROVENANCE_RULES_PATH = os.path.join(ASSETS_DIR, "provenance_rules_v1.5.md")

# 会话/审计持久化（本地 SQLite）
DATA_DIR = os.path.join(BASE_DIR, "data")
STORE_PATH = os.path.join(DATA_DIR, "lushu_sessions.db")

# Web 服务（学生端界面 + 内部链路面板）
WEB_HOST = os.environ.get("LUSHU_HOST", "127.0.0.1")
WEB_PORT = int(os.environ.get("LUSHU_PORT", "8765"))
WEB_DIR = os.path.join(BASE_DIR, "web")

# 画布文件（验收一致性校验 C1–C5 用；缺失时跳过错源校验）
CANVAS_PATH = os.path.join(os.path.dirname(BASE_DIR), "版本管理", "v1.3",
                           "路书_2026-11-13 v1.3.canvas")
