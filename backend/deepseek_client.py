# -*- coding: utf-8 -*-
"""DeepSeek Chat API 客户端（OpenAI 兼容协议，仅用标准库）。"""
import json
import urllib.request
import urllib.error

import config


class DeepSeekError(Exception):
    pass


def chat(system_prompt, messages, temperature=None, max_tokens=None):
    """messages: [{"role": "user"/"assistant", "content": ...}, ...]
    返回 assistant 文本。失败抛 DeepSeekError。"""
    if not config.API_KEY:
        raise DeepSeekError("未配置 DEEPSEEK_API_KEY（写入 .env 或环境变量）")

    payload = {
        "model": config.MODEL,
        "messages": [{"role": "system", "content": system_prompt}] + list(messages),
        "temperature": config.TEMPERATURE if temperature is None else temperature,
        "max_tokens": config.MAX_TOKENS if max_tokens is None else max_tokens,
        "stream": False,
    }
    req = urllib.request.Request(
        config.BASE_URL.rstrip("/") + "/chat/completions",
        data=json.dumps(payload, ensure_ascii=False).encode("utf-8"),
        headers={
            "Content-Type": "application/json",
            "Authorization": "Bearer " + config.API_KEY,
        },
        method="POST",
    )
    try:
        with urllib.request.urlopen(req, timeout=config.TIMEOUT_SEC) as resp:
            data = json.loads(resp.read().decode("utf-8"))
    except urllib.error.HTTPError as e:
        body = e.read().decode("utf-8", errors="replace")[:300]
        raise DeepSeekError("HTTP %s: %s" % (e.code, body))
    except urllib.error.URLError as e:
        raise DeepSeekError("网络错误: %s" % e.reason)

    try:
        return data["choices"][0]["message"]["content"].strip()
    except (KeyError, IndexError):
        raise DeepSeekError("返回结构异常: %s" % json.dumps(data, ensure_ascii=False)[:300])
