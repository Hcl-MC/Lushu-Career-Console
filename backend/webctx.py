# -*- coding: utf-8 -*-
"""实时上下文：把「现在是几点」「今天天气」这类模型自己不知道的事，联网取回来。

设计原则：
- 只在需要时才请求（天气类才查天气），不让每轮对话都等网络；
- 全部有超时上限，失败就静默跳过，绝不因为查天气失败而答不出话。
"""
import json
import re
import time
import urllib.parse
import urllib.request
from html import unescape

_WEEK = ("周一", "周二", "周三", "周四", "周五", "周六", "周日")

# 学校在广州（增城），默认就按广州查
DEFAULT_CITY = "Guangzhou"
DEFAULT_CITY_CN = "广州"

_WEATHER_WORDS = ("天气", "气温", "下雨", "带伞", "降温", "升温", "台风", "几度",
                  "多少度", "冷不冷", "热不热", "穿什么", "雾霾", "湿度")

# 需要「最新消息」类问题才走联网检索
_SEARCH_WORDS = ("新闻", "最新", "实时", "今天发生", "最近发生", "股价", "汇率",
                 "油价", "热搜", "开奖", "赛程", "比分", "发布了", "刚刚")


def now_text():
    t = time.localtime()
    return "%d 年 %d 月 %d 日（%s）%02d:%02d" % (
        t.tm_year, t.tm_mon, t.tm_mday, _WEEK[t.tm_wday], t.tm_hour, t.tm_min)


def wants_weather(text):
    return any(w in (text or "") for w in _WEATHER_WORDS)


def wants_search(text):
    return any(w in (text or "") for w in _SEARCH_WORDS)


_CN_DESC = {
    "sunny": "晴", "clear": "晴", "partly cloudy": "多云", "cloudy": "阴",
    "overcast": "阴", "mist": "薄雾", "fog": "雾", "haze": "霾",
    "smoky haze": "烟霾", "patchy rain nearby": "局部有雨", "light rain": "小雨",
    "moderate rain": "中雨", "heavy rain": "大雨", "light drizzle": "毛毛雨",
    "thundery outbreaks in nearby": "局部雷阵雨", "patchy light rain": "零星小雨",
}


def _cn_desc(s):
    k = (s or "").strip().lower()
    for e, c in _CN_DESC.items():
        if e in k:
            return c
    return s or ""


_CACHE = {}
_CACHE_TTL = 600          # 天气/检索结果缓存 10 分钟


def _cached(key, fn):
    now = time.time()
    hit = _CACHE.get(key)
    if hit and now - hit[0] < _CACHE_TTL:
        return hit[1]
    val = fn()
    if val:
        _CACHE[key] = (now, val)
    return val


# 广州增城
_LAT, _LON = 23.13, 113.26

# WMO 天气代码 → 中文
_WMO = {
    0: "晴", 1: "晴间多云", 2: "多云", 3: "阴", 45: "雾", 48: "冻雾",
    51: "毛毛雨", 53: "小雨", 55: "中雨", 56: "冻雨", 57: "冻雨",
    61: "小雨", 63: "中雨", 65: "大雨", 66: "冻雨", 67: "冻雨",
    71: "小雪", 73: "中雪", 75: "大雪", 77: "雪粒",
    80: "阵雨", 81: "强阵雨", 82: "暴雨", 85: "阵雪", 86: "强阵雪",
    95: "雷阵雨", 96: "雷阵雨伴冰雹", 99: "雷暴伴冰雹",
}


def weather(city=DEFAULT_CITY, city_cn=DEFAULT_CITY_CN, timeout=6):
    """返回一句实时天气；失败返回空串。带 10 分钟缓存，两个源互为备份。"""
    return _cached("w:" + city, lambda: _weather_openmeteo(city_cn, timeout)
                   or _weather(city, city_cn, timeout))


def _weather_openmeteo(city_cn, timeout):
    url = ("https://api.open-meteo.com/v1/forecast?latitude=%s&longitude=%s"
           "&current=temperature_2m,relative_humidity_2m,apparent_temperature,weather_code"
           "&daily=temperature_2m_max,temperature_2m_min"
           "&timezone=Asia%%2FShanghai&forecast_days=2" % (_LAT, _LON))
    try:
        req = urllib.request.Request(url, headers={"User-Agent": "lushu/1.0"})
        with urllib.request.urlopen(req, timeout=timeout) as r:
            j = json.loads(r.read().decode("utf-8", "replace"))
        cur = j.get("current") or {}
        if cur.get("temperature_2m") is None:
            return ""
        code = int(cur.get("weather_code") or 0)
        txt = "%s实时天气：%s，气温 %s℃" % (
            city_cn, _WMO.get(code, "天气状况未知"), round(cur["temperature_2m"]))
        if cur.get("apparent_temperature") is not None:
            txt += "（体感 %s℃）" % round(cur["apparent_temperature"])
        if cur.get("relative_humidity_2m") is not None:
            txt += "，湿度 %s%%" % round(cur["relative_humidity_2m"])
        d = j.get("daily") or {}
        hi, lo = d.get("temperature_2m_max") or [], d.get("temperature_2m_min") or []
        if hi and lo:
            txt += "；今天 %s–%s℃" % (round(lo[0]), round(hi[0]))
            if len(hi) > 1:
                txt += "；明天 %s–%s℃" % (round(lo[1]), round(hi[1]))
        return txt
    except Exception:                                   # noqa: BLE001
        return ""


def _weather(city, city_cn, timeout):
    url = "https://wttr.in/%s?format=j1&lang=zh" % urllib.parse.quote(city)
    try:
        req = urllib.request.Request(url, headers={"User-Agent": "curl/8"})
        with urllib.request.urlopen(req, timeout=timeout) as r:
            j = json.loads(r.read().decode("utf-8", "replace"))
        cur = j["current_condition"][0]
        desc = _cn_desc(cur["weatherDesc"][0]["value"])
        parts = ["%s实时天气：%s，气温 %s℃" % (city_cn, desc, cur.get("temp_C", "?"))]
        if cur.get("FeelsLikeC") and cur["FeelsLikeC"] != cur.get("temp_C"):
            parts[0] += "（体感 %s℃）" % cur["FeelsLikeC"]
        if cur.get("humidity"):
            parts[0] += "，湿度 %s%%" % cur["humidity"]
        days = j.get("weather") or []
        if days:
            d0 = days[0]
            parts.append("今天 %s–%s℃" % (d0.get("mintempC", "?"), d0.get("maxtempC", "?")))
            if len(days) > 1:
                d1 = days[1]
                parts.append("明天 %s–%s℃" % (d1.get("mintempC", "?"), d1.get("maxtempC", "?")))
        return "；".join(parts)
    except Exception:                                  # noqa: BLE001
        return ""


def _strip(html):
    s = re.sub(r"<[^>]+>", "", html or "")
    for a, b in (("&nbsp;", " "), ("&ensp;", " "), ("&emsp;", " "), ("&amp;", "&"),
                 ("&quot;", '"'), ("&#39;", "'"), ("&lt;", "<"), ("&gt;", ">"),
                 ("&#0183;", "·"), ("&middot;", "·")):
        s = s.replace(a, b)
    # 中文站点的标点大量以数字实体出现（&#xff1a; 是「：」），不解开会污染正文
    s = unescape(s)
    return re.sub(r"\s+", " ", s).strip()


def search_full(query, n=3, timeout=8):
    """带出处的联网检索：[{title, snippet, url, host}]；失败返回 []。带 10 分钟缓存。

    供联网搜索智能体（AGENT-69-WEB）用：出处（站点名）由代码抽取，
    回答下方的来源小字以这里的 host 为准，不依赖模型自觉。

    双源链：搜狗（中文相关性好，但连续请求易被反爬）→ 必应（稳定，但中文
    长词常被拆成单字词，返回字典页垃圾结果）。两源结果都要过相关性质检：
    标题/摘要里必须真的出现查询里的关键词，否则视为无效，如实返回空。
    """
    hits = _cached("sf:%s:%d" % (query, n), lambda: _search_chain(query, n, timeout))
    out = []
    for t, s, u in hits or []:
        host = ""
        try:
            host = urllib.parse.urlparse(u).netloc.lower().replace("www.", "")
        except Exception:                               # noqa: BLE001
            pass
        out.append({"title": t, "snippet": s, "url": u, "host": host})
    return out


def search(query, n=3, timeout=8):
    """旧接口：只给 (标题, 摘要) 二元组。"""
    return [(h["title"], h["snippet"]) for h in search_full(query, n, timeout)]


# 问题里的虚词不算关键词，质检时不能拿它们充数
_QUERY_STOP = ("怎么样", "怎么", "什么", "如何", "哪些", "现在", "可以", "应该",
               "请问", "一下", "能不", "帮我", "有没有", "是不是", "我想", "知道")


def _query_terms(query):
    terms = [t for t in re.split(r"[\s,，。？?！!、；;：:]+", query or "")
             if len(t) >= 2 and t not in _QUERY_STOP]
    return terms or [t for t in (query or "").split() if t]


def _bigrams(term):
    return [term[i:i + 2] for i in range(len(term) - 1)] or [term]


def _hits_ok(hits, query):
    """质检：结果必须和查询真相关，防止单字字典页混进来。

    做法：挑出信息量最大的关键词（非纯数字、双字组合最多），要求至少一条
    命中包含它的 ≥2 个双字组合（短词就要求整词出现）。
    「2026」「广东」这类泛词就算撞上字典页也过不了这道。
    """
    if not hits:
        return False
    terms = [t for t in _query_terms(query) if not t.isdigit()]
    if not terms:
        terms = _query_terms(query)
    counts = {t: len(_bigrams(t)) for t in terms}
    maxbg = max(counts.values()) if counts else 0
    core = [t for t, n in counts.items() if n == maxbg] or terms
    for term in core:
        bgs = [b for b in _bigrams(term) if not b.isdigit()]
        need = 2 if len(bgs) >= 2 else 1
        for h in hits:
            text = h[0] + h[1]
            got = sum(1 for b in bgs if b in text)
            if got >= need:
                return True
    return False


def _search_chain(query, n, timeout):
    for fn in (_search_so, _search_sogou, _search_bing):
        try:
            hits = fn(query, n, timeout)
        except Exception:                               # noqa: BLE001
            hits = []
        if _hits_ok(hits, query):
            return hits
    return []


def _search_so(query, n, timeout):
    """360 搜索主源：中文相关性好、暂无严格反爬。返回 (标题, 摘要, 链接) 三元组。

    链接优先取 data-url/data-mdurl（真实地址）；href 多为 so.com 跳转链。
    摘要只有日期的弱结果直接丢弃（标题再好也带不出可转述的内容）。
    """
    url = "https://www.so.com/s?" + urllib.parse.urlencode({"q": query})
    req = urllib.request.Request(url, headers={
        "User-Agent": ("Mozilla/5.0 (Windows NT 10.0; Win64; x64) "
                       "AppleWebKit/537.36 (KHTML, like Gecko) Chrome/122 Safari/537.36"),
        "Accept-Language": "zh-CN,zh;q=0.9"})
    with urllib.request.urlopen(req, timeout=timeout) as r:
        raw = r.read().decode("utf-8", "replace")
    body = re.sub(r"<(style|script)[^>]*>.*?</\1>", "", raw, flags=re.S)
    out = []
    for blk in re.split(r'<li class="res-list"', body)[1:n + 6]:
        m = re.search(r'<h3[^>]*>\s*<a[^>]+href="([^"]+)"[^>]*>(.*?)</a>', blk, re.S)
        if not m:
            continue
        title = _strip(m.group(2))
        dm = re.search(r'data-(?:md)?url="([^"]+)"', blk)
        link = (dm.group(1) if dm else m.group(1)).replace("&amp;", "&")
        sm = re.search(r'class="[^"]*(?:res-desc|desc|summary)[^"]*"[^>]*>'
                       r"(.*?)</(?:p|div|span)>", blk, re.S)
        snippet = _strip(sm.group(1))[:180] if sm else ""
        if title and len(snippet) >= 20:      # 纯日期的弱摘要不带内容，丢弃
            out.append((title[:60], snippet, link))
        if len(out) >= n:
            break
    return out


def _search_sogou(query, n, timeout):
    """搜狗主源：中文相关性好。返回 (标题, 摘要, 链接) 三元组；被反爬时返回 []。"""
    url = "https://www.sogou.com/web?" + urllib.parse.urlencode({"query": query})
    req = urllib.request.Request(url, headers={
        "User-Agent": ("Mozilla/5.0 (Windows NT 10.0; Win64; x64) "
                       "AppleWebKit/537.36 (KHTML, like Gecko) Chrome/122 Safari/537.36"),
        "Accept-Language": "zh-CN,zh;q=0.9"})
    with urllib.request.urlopen(req, timeout=timeout) as r:
        body = r.read().decode("utf-8", "replace")
    if len(body) < 20000:            # 反爬跳转页只有 3-4KB
        return []
    out = []
    for blk in re.split(r'<div[^>]+class="[^"]*vrwrap', body)[1:n + 6]:
        tm = (re.search(r"<h3[^>]*>\s*<a[^>]*>(.*?)</a>", blk, re.S)
              or re.search(r"titleWrap[^>]*>.*?<a[^>]*>(.*?)</a>", blk, re.S))
        um = (re.search(r'<h3[^>]*>\s*<a[^>]+href="([^"]+)"', blk, re.S)
              or re.search(r'titleWrap[^>]*>.*?<a[^>]+href="([^"]+)"', blk, re.S))
        sm = re.search(r'class="[^"]*(?:content|str_info|text-info)[^"]*"[^>]*>(.*?)</div>',
                       blk, re.S)
        title = _strip(tm.group(1)) if tm else ""
        snippet = _strip(sm.group(1))[:180] if sm else ""
        link = (um.group(1) if um else "").replace("&amp;", "&")
        if title and snippet:
            out.append((title[:60], snippet, link))
        if len(out) >= n:
            break
    return out


def _search_bing(query, n, timeout):
    """必应备源：稳定但中文长词常被拆成单字。返回 (标题, 摘要, 链接) 三元组；失败返回 []。"""
    url = "https://www.bing.com/search?" + urllib.parse.urlencode(
        {"q": query, "setlang": "zh-CN", "count": str(n + 2)})
    try:
        req = urllib.request.Request(url, headers={
            "User-Agent": ("Mozilla/5.0 (Windows NT 10.0; Win64; x64) "
                           "AppleWebKit/537.36 (KHTML, like Gecko) Chrome/122 Safari/537.36"),
            "Accept-Language": "zh-CN,zh;q=0.9",
        })
        with urllib.request.urlopen(req, timeout=timeout) as r:
            body = r.read().decode("utf-8", "replace")
    except Exception:                                  # noqa: BLE001
        return []
    out = []
    for block in re.findall(r'<li class="b_algo".*?</li>', body, re.S)[:n + 3]:
        tm = re.search(r"<h2[^>]*>(.*?)</h2>", block, re.S)
        pm = re.search(r'<p[^>]*>(.*?)</p>', block, re.S)
        title = _strip(tm.group(1)) if tm else ""
        snippet = _strip(pm.group(1)) if pm else ""
        um = re.search(r'<h2[^>]*>\s*<a[^>]+href="([^"]+)"', block, re.S)
        link = (um.group(1) if um else "").strip()
        if title and snippet:
            out.append((title[:60], snippet[:160], link))
        if len(out) >= n:
            break
    return out


def page_text(url, limit=1200, timeout=8):
    """抓搜索结果页的正文并压成纯文本；失败返回空串。

    为什么需要：检索只给的标题和摘要经常没干货——搜「计算机类大学生可以参加哪些比赛」，
    标题写着「5 个比赛」，摘要里一个赛事名都没有，模型只能说「网上也没查到具体名称」。
    点进去抓正文，才有「蓝桥杯」「中国软件杯」这些学生真正要的名字。
    """
    if not url or not url.startswith("http"):
        return ""
    key = "page:%s" % url
    return _cached(key, lambda: _page_text(url, limit, timeout))


def _page_text(url, limit, timeout):
    try:
        req = urllib.request.Request(url, headers={
            "User-Agent": ("Mozilla/5.0 (Windows NT 10.0; Win64; x64) "
                           "AppleWebKit/537.36 (KHTML, like Gecko) Chrome/122 Safari/537.36"),
            "Accept-Language": "zh-CN,zh;q=0.9",
            "Accept": "text/html,application/xhtml+xml",
        })
        with urllib.request.urlopen(req, timeout=timeout) as r:
            raw = r.read()
    except Exception:                                   # noqa: BLE001
        return ""
    try:
        html = raw.decode("utf-8")
    except UnicodeDecodeError:
        html = raw.decode("gb18030", "replace")
    # 优先取语义容器，避免把导航、评论、推荐位一起抓进来
    for pat in (r'<article[^>]*>(.*?)</article>',
                r'<div[^>]+id="content_views"[^>]*>(.*?)</div>',
                r'<div[^>]+class="[^"]*(?:article|content|main)[^"]*"[^>]*>(.*?)</div>',
                r'<body[^>]*>(.*?)</body>'):
        m = re.search(pat, html, re.S | re.I)
        if m and len(_strip(m.group(1))) > 120:
            html = m.group(1)
            break
    text = _strip(re.sub(r"<(script|style|nav|header|footer)[^>]*>.*?</\1>", " ",
                         html, flags=re.S | re.I))
    if len(text) < 60:
        return ""
    return text[:limit]


def context_for(text, city_cn=None):
    """按问题内容拼一段实时上下文；没有可给的返回空串。"""
    parts = ["【现在】%s" % now_text()]
    if wants_weather(text):
        w = weather(city_cn=city_cn or DEFAULT_CITY_CN)
        if w:
            parts.append("【联网实时天气】" + w)
        else:
            parts.append("【联网实时天气】这次没取到（接口超时）。如实说没查到，不要凭印象猜天气。")
    if wants_search(text):
        hits = search_full(text)
        if hits:
            parts.append("【联网检索结果（仅供参考，来源为公开网页，准确性需保留）】\n"
                         + "\n".join("- %s（%s）：%s" % (h["title"], h["host"] or "网络", h["snippet"])
                                     for h in hits))
        else:
            parts.append("【联网检索】这次没取到结果。如实说没查到最新消息，不要编。")
    return "\n".join(parts)
