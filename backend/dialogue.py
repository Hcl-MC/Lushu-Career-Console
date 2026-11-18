# -*- coding: utf-8 -*-
"""多轮对话推进（承接句 / 信息补充句 / 寒暄）

画布没给「然后呢」「大二」「嗯」这类没有业务内容的句子定义出口。它们原来被当成
检索语句丢进 U2，检索必然空手 → 每次都回同一句兜底话术，学生的感受就是
「不能继续对话、回复是固定的」。这里把它们分成四类，一律不进检索，改为基于
已收集实体与上文话题往前推一层：

  greet    寒暄 / 应答（你好、嗯、谢谢）  → 用当前话题接住
  continue 承接（然后呢、继续、还有吗）  → 话题链推进下一层：岗位→课程→证书→升学
  info     只报专业 / 年级（软件技术、大二）→ 确认记住的信息 + 该专业真实入口菜单
  vague    有问句没有信息（我该怎么办）  → 给带该专业的具体问法示例

原则：内容全部直读 maj_* 表字段，不靠模型生成，也不自创事实；
读不到就明说未覆盖，不允许为了「显得有话说」而编。
"""
import re
import time

import entities
import kb
import webctx

_GREET = ("你好", "您好", "hi", "hello", "在吗", "在么", "哈喽", "嗨", "早上好",
          "中午好", "下午好", "晚上好", "嗯", "哦", "好的", "好", "可以", "行",
          "谢谢", "多谢", "明白", "知道", "收到", "ok", "okay", "哈哈", "对", "是的")

_CONTINUE = ("然后呢", "然后", "接着", "继续", "还有呢", "还有吗", "还有别的", "还有啥",
             "再讲", "多说", "详细", "具体点", "展开", "下一个", "其他呢", "别的呢",
             "接着说", "再来点", "往下", "就这", "完呢")

_LAYERS = ("jobs", "courses", "certs", "paths")

_LAYER_WORDS = {
    "jobs": ("岗位", "就业方向", "可投", "岗位群", "干什么", "去向", "职业"),
    "courses": ("课程", "学分", "学什么", "课时", "上课", "课表"),
    "certs": ("证书", "考证", "1+x", "资格证"),
    "paths": ("专插本", "专升本", "升学", "三二分段", "考编", "考研", "通道"),
}

_THANKS = ("谢谢", "多谢", "感谢", "thanks", "thankyou", "辛苦了")

# 收尾句：学生已经在道别，不要再用「下一步：…」把他拉回来（互道晚安的循环就是这么来的）
_CLOSING = {
    "晚安": ("晚安，明天想起什么再来。", "晚安，早点睡。", "晚安，明天聊。"),
    "早点休息": ("好，早点休息。", "去睡吧，别熬。"),
    "拜拜": ("好，回头见。", "拜拜，有事随时来。"),
    "再见": ("好，回头见。", "再见，随时找我。"),
    "先这样": ("行，需要的时候叫我。", "好，那就先这样。"),
    "没事了": ("行，需要的时候叫我。", "好，那我先不打扰你。"),
    "我走了": ("好，路上小心。", "行，注意安全。"),
    "下次聊": ("好，下次聊。", "行，下次接着聊。"),
    "不聊了": ("行，随时找我。", "好，那我先撤了。"),
}

_LAYER_CN = {"jobs": "岗位", "courses": "课程", "certs": "证书", "paths": "升学"}


def normalize(text):
    return re.sub(r"[\s？?。！!，,、~～…\.·:：；;“”\"'（）()]+", "", text or "")


# 明确方向词：短句里出现这些，一定是业务问题，不能当「没信息」的闲聊处理。
# 「计算机网络技术能考什么证」只有 12 个字，原来被判成 vague，压根不走检索，
# 模型只能凭先验说「我库里没有」——这是绕过主链的一条暗路。
_BIZ_WORDS = ("证书", "考证", "竞赛", "比赛", "赛事", "岗", "就业", "薪资", "工资",
              "课程", "课表", "学费", "宿舍", "食堂", "报名", "政策", "前景", "实习",
              "简历", "面试", "升学", "专插本", "专升本", "考编", "专业", "学院",
              "学分", "奖学金", "助学", "社团", "军训", "开学", "毕业")


def _has_biz(text, ent):
    """有业务名词就算业务句，交给正常链路（这里只判「没有业务内容」的句子）。"""
    import groups
    if any(w in text for w in _BIZ_WORDS):
        return True
    # 「考什么证 / 有啥证」：单字「证」也算业务，但排掉「保证 / 证明 / 验证」这类词
    if "证" in text and not any(w in text for w in ("保证", "证明", "验证", "证实", "证据")):
        return True
    if groups.detect_group(text, ent):
        return True
    for _aid, words in groups.INTENT_AGENT:
        if any(w in text for w in words):
            return True
    return False


def classify(text, ent, history=None):
    """返回 greet / continue / info / vague；业务句返回 None（走正常链路）。"""
    t = normalize(text)
    if not t:
        return "vague"
    if _has_biz(text, ent):
        return None
    short = len(t) <= 14
    if not short:
        return None
    if any(w in t for w in _CONTINUE):
        return "continue"
    if any(w in t for w in _CLOSING):
        return "closing"
    if any(t.startswith(w) or t == w for w in _THANKS):
        return "thanks"
    if t in _GREET or any(t.startswith(w) for w in _GREET if len(w) >= 2):
        return "greet"
    # 天气 / 最新消息这类跟学校无关的日常问题：交给模型正常聊，别塞「问法示例」
    if webctx.wants_weather(t) or webctx.wants_search(t) or any(
            w in t for w in ("几点", "几号", "星期几", "周几", "讲个笑话", "聊聊天",
                             "陪我聊", "好无聊", "翻译一下")):
        return "smalltalk"
    # 有疑问形式但没有业务名词：给问法示例，别把「我想问问」当成交代过专业
    if any(w in t for w in ("问问", "问一下", "怎么", "什么", "如何", "为什么", "吗")):
        return "vague"
    if ent and (ent.get("major") or ent.get("grade") or ent.get("semester")
                or ent.get("path")):
        return "info"
    return "vague"


# ---------------------------------------------------------------- 文本工具
def _cn_grade(g):
    return {1: "大一", 2: "大二", 3: "大三", 4: "大四"}.get(g, "大%s" % g)


def _clip(s, n):
    s = re.sub(r"\s+", " ", (s or "").strip())
    return s if len(s) <= n else s[:n] + "…"


def _src_line(facts):
    s = ((facts or {}).get("source") or {})
    f = s.get("file") or ""
    if not f:
        return ""
    f = re.sub(r"[（(].*?[）)]", "", f)
    eff = re.sub(r"[（(].*?[）)]", "", s.get("effective_from") or "") or "见文件标注"
    return "来源：《%s》（%s）" % (f, eff)


def _sources(facts):
    s = ((facts or {}).get("source") or {})
    if not s.get("file"):
        return []
    return [{"file": s["file"], "effective_from": s.get("effective_from") or "见文件标注",
             "doc_id": "MAJOR_" + ((facts or {}).get("code") or "")}]


def _ident(ent, major):
    """「软件技术 · 大二（第 3 学期）」这类身份串。"""
    parts = []
    if major:
        parts.append(major)
    if ent.get("grade"):
        parts.append(_cn_grade(ent["grade"]))
    sem = ent.get("semester")
    tail = "（第 %d 学期）" % sem if sem else ""
    return " · ".join(parts) + tail


# ---------------------------------------------------------------- 分层内容
def _course_items(courses, limit=3):
    """先排专业课，再排通识课；学分为空就不写学分，不留「-」。"""
    def rank(c):
        return 0 if "专业" in (c[3] or "") else 1
    out = []
    for name, credit, _h, _m in sorted(courses, key=rank)[:limit]:
        suffix = "（%s 学分）" % credit if credit else ""
        out.append(_clip(name, 14) + suffix)
    return out


def _layer_body(layer, facts, ent, offset=0):
    """取某一层的真实条目；没有就返回 ("", []) 。offset 用于同一层换一段继续讲。"""
    if layer == "jobs":
        items = ["%s：%s" % (g, _clip(c, 30)) for g, c in facts["jobs"] if c]
        return "岗位", items[offset:], len(items)
    if layer == "courses":
        sem = ent.get("semester") or (min(facts["courses"]) if facts["courses"] else None)
        courses = facts["courses"].get(sem) or []
        if not courses and facts["courses"]:
            sem = min(facts["courses"])
            courses = facts["courses"][sem]
        items = _course_items(courses, limit=99)
        return "第 %s 学期课程" % (sem or "-"), items[offset:], len(items)
    if layer == "certs":
        items = ["%s（%s，%s）" % (_clip(n, 16), _clip(i, 14) or "颁发机构未标注", l or "等级未标注")
                 for n, i, l in facts["certs"]]
        return "证书", items[offset:], len(items)
    if layer == "paths":
        # 只报库里有记载的升学/编制路径；「就业充分覆盖」属岗位层，不在这里充数
        items = ["%s：%s" % (p, cov) for p, cov, _note in facts["paths"]
                 if cov and "未覆盖" not in cov and "就业" not in p]
        return "升学与编制路径", items[offset:], len(items)
    return "", [], 0


def _layer_has(layer, facts):
    if not facts:
        return False
    if layer == "courses":
        return any(facts["courses"].values())
    if layer == "paths":
        return any(p[1] and "未覆盖" not in p[1] and "就业" not in p for p in facts["paths"])
    return bool(facts.get(layer))


def _first_layer(facts):
    for l in _LAYERS:
        if _layer_has(l, facts):
            return l
    return None


def _next_layer(cur, facts, skip=()):
    """沿 岗位→课程→证书→升学 推进，跳过库里没有的层与刚讲过的层。"""
    if cur in _LAYERS:
        i = _LAYERS.index(cur)
        order = _LAYERS[i + 1:] + _LAYERS[:i]
    else:
        order = list(_LAYERS)
    for l in order:
        if l in skip:
            continue
        if _layer_has(l, facts):
            return l
    for l in order:                      # 全讲过了就从头再来
        if _layer_has(l, facts):
            return l
    return None


def _layer_count(history, layer):
    """这一层在最近几条回答里已经讲过几次（决定接着讲第几条）。"""
    cnt = 0
    for m in reversed(list(history or [])[-8:]):
        if m.get("role") != "assistant":
            continue
        lines = [ln.strip() for ln in (m.get("content") or "").splitlines() if ln.strip()]
        head = " ".join(lines[:2]).lower()
        if any(w in head for w in _LAYER_WORDS.get(layer, ())):
            cnt += 1
    return cnt


def _seen_layers(history, n=4):
    """最近几条回答已经讲过的层，避免「继续」原地打转。"""
    out = set()
    cnt = 0
    for m in reversed(history or []):
        if m.get("role") != "assistant":
            continue
        lines = [ln.strip() for ln in (m.get("content") or "").splitlines() if ln.strip()]
        head = " ".join(lines[:2]).lower()
        for layer in _LAYERS:
            if any(w in head for w in _LAYER_WORDS[layer]):
                out.add(layer)
        cnt += 1
        if cnt >= n:
            break
    return out


def _topic_layer(history):
    """上文最后一条实质回答讲的是哪一层：只读结论行，避免被「接着说证书」这类
    提示语带偏层。"""
    for m in reversed(history or []):
        if m.get("role") != "assistant":
            continue
        lines = [ln.strip() for ln in (m.get("content") or "").splitlines() if ln.strip()]
        head = " ".join(lines[:2]).lower() if lines else ""
        for layer in ("jobs", "courses", "certs", "paths"):
            if any(w in head for w in _LAYER_WORDS[layer]):
                return layer
    return None


# ---------------------------------------------------------------- 四类回复
def _info(major, facts, ent):
    who = _ident(ent, major) or "你"
    if not facts:
        if major:
            return ("结论：记住了：%s。这个专业的岗位/课程/证书没有单独成册，我不凭印象编。\n"
                    "下一步：现在能查的是它属于哪个学院、招生与收费口径；细化清单要等资料补齐，"
                    "也可以找学院教务员要培养方案。" % who, [], "info 无专业册")
        return ("结论：记住了：%s。\n"
                "下一步：告诉我专业名，我才能给对应课程和岗位——每个专业都不一样。"
                % who, [], "info 无专业")

    jobs_n = len(facts["jobs"])
    course_n = sum(len(v) for v in facts["courses"].values())
    cert_n = len(facts["certs"])
    path_n = len([p for p in facts["paths"] if p[1] and "未覆盖" not in p[1]])

    head = ("结论：记住了：%s。这个专业库里有 %d 条岗位说明、%d 门课、%d 个证书、%d 条升学路径的记载。"
            % (who, jobs_n, course_n, cert_n, path_n))

    pts = []

    def add(label, items, n=2):
        if items:
            pts.append("%s：%s" % (label, "；".join(items[:n])))

    jobs = [_clip(c, 26) for _g, c in facts["jobs"] if c]
    add("岗位群", jobs, 1)
    sem = ent.get("semester")
    courses = facts["courses"].get(sem) if sem else None
    if not courses and facts["courses"]:
        courses = facts["courses"][min(facts["courses"])]
    if courses:
        add("课程", _course_items(courses, 3), 3)
    add("证书", [_clip(n, 14) for n, _i, _l in facts["certs"]], 2)

    body = head
    if pts:
        body += "\n要点：\n" + "\n".join("%d. %s" % (i + 1, p) for i, p in enumerate(pts[:3]))
    body += ("\n下一步：说「岗位」「课程」「证书」「升学」任一个我就展开，或者说「排计划」"
             "我给你按学期能勾选的清单。")
    src = _src_line(facts)
    if src:
        body += "\n" + src
    return body, _sources(facts), "info 专业入口菜单"


def _continue(major, facts, ent, history):
    if not facts:
        return _vague(major)
    cur = _topic_layer(history)
    seen = _seen_layers(history) - {cur}
    nxt = _next_layer(cur, facts, skip=seen) or _next_layer(cur, facts) or _first_layer(facts)
    # 这一层讲过一次就接着往下翻，别把同样三条再念一遍
    offset = 3 * _layer_count(history, nxt)
    label, items, total = _layer_body(nxt, facts, ent, offset=offset)
    if not items:
        label, items, total = _layer_body(nxt, facts, ent, offset=0)
    if not items:
        return _vague(major)

    who = _ident(ent, major) or major or ""
    body = "结论：接着上面说 %s 的%s——库里有 %d 条。\n" % (who, label, total)
    body += "要点：\n" + "\n".join(
        "%d. %s" % (i + 1, it) for i, it in enumerate(items[:3]))
    rest = total - offset - 3
    if rest > 0:
        body += "\n（还有 %d 条，要就说「继续」）" % rest
    more = _next_layer(nxt, facts)
    tail = "下一步：接着说「%s」" % _LAYER_CN.get(more, "继续") if more else "下一步："
    body += tail + "；也可以说「排计划」按学期排。"
    src = _src_line(facts)
    if src:
        body += "\n" + src
    return body, _sources(facts), "continue → %s" % _LAYER_CN.get(nxt, "岗位")


def _closing(text):
    """收尾：只回一句，不再追问、不给「下一步」，避免互道晚安形成死循环。"""
    t = normalize(text)
    for w, cands in _CLOSING.items():
        if w in t:
            # 同一句话也换着说：用时间片做种子，几句里轮一个，不是随机会话间跳来跳去
            i = (len(t) + int(time.time()) // 3600) % len(cands)
            return cands[i], [], "closing 收尾（不再追问）"
    return "好，随时找我。", [], "closing 收尾"


def _greet(major, facts, ent, history, thanks=False):
    pre = "不客气。" if thanks else "在。"
    if thanks:
        layers = "岗位 / 课程 / 证书" + (
            " / 升学" if facts and _layer_has("paths", facts) else "")
        return ("%s还有想看的就是一句话的事——%s都能接着看。\n"
                "下一步：也可以说「排计划」，我按学期给你能勾选的清单。"
                % (pre, layers), [], "thanks")
    if major and facts:
        cur = _topic_layer(history)
        nxt = _next_layer(cur, facts) or _first_layer(facts)
        label = _LAYER_CN.get(nxt, "岗位")
        return ("%s接着 %s 说——你现在能直接看的是%s这一块。\n"
                "下一步：回「%s」我就展开，或者说「排计划」给你按学期排。"
                % (pre, _ident(ent, major), label, label), [], "greet 承接话题")
    if major:
        return ("%s%s 先按专业群共性给你讲：就业方向、要补的技能、能考的证都能聊。\n"
                "下一步：说一个你最想先解决的方向，我按学期给你排；也可以直接问课程怎么学。"
                % (pre, _ident(ent, major)), [], "greet 按专业群正向承接")
    return ("%s说一个方向我就往下讲：\n"
            "· 你的专业 + 年级（课程、岗位、证书按专业走）\n"
            "· 或者直接问：宿舍、专插本、在读证明、课程怎么学这些都能聊。" % pre, [], "greet 无实体")


def _vague(major):
    if major:
        return ("结论：这句我还看不出具体要查什么，但 %s 的资料我手上有。\n"
                "下一步：可以这样说——\n"
                "· 「%s 这学期该做什么」\n· 「%s 能去哪些岗位」\n· 「%s 要考哪些证」"
                % (major, major, major, major), [], "vague 带专业示例")
    try:
        ms = list(kb.majors_with_code())
    except Exception:                                     # noqa: BLE001
        ms = []
    a = ms[0] if ms else "软件技术"
    b = ms[1] if len(ms) > 1 else a
    return ("结论：这句我还判断不了要查什么，给你几个我确实能答的例子。\n"
            "下一步：\n· 「%s 大二这学期该做什么」\n· 「%s 能去哪些岗位」\n"
            "· 「专插本和就业怎么选」\n带上专业和年级，我答得更准。" % (a, b), [], "vague 通用示例")


# ---------------------------------------------------------------- 对外入口
def handle(text, ent, history=None):
    """本轮若是无业务内容的短句 → (answer, sources, note, verdict)；否则 None。

    verdict：vague 属于「还缺信息」用 clarify；其余是已经给出内容，用 direct
    （字段直读，不经模型生成，不走终审改写）。
    """
    kind = classify(text, ent or {}, history)
    if not kind:
        return None
    ent = ent or {}
    major = ent.get("major")
    facts = kb.major_facts(major) if major else None
    if kind == "closing":
        ans, srcs, note = _closing(text)
    elif kind == "greet":
        ans, srcs, note = _greet(major, facts, ent, history)
    elif kind == "thanks":
        ans, srcs, note = _greet(major, facts, ent, history, thanks=True)
    elif kind == "continue":
        ans, srcs, note = _continue(major, facts, ent, history)
    elif kind == "info":
        ans, srcs, note = _info(major, facts, ent)
    else:
        ans, srcs, note = _vague(major)
    return ans, srcs, note, ("clarify" if kind == "vague" else "direct")


# ---------------------------------------------------------------- 给模型的「本轮任务」
# 上面那些 _greet / _continue / _info / _vague 只在模型不可用时兜底；
# 正常情况下这一层只描述「学生在干什么 + 手上有哪些真材料」，措辞交给模型。
_BRIEF = {
    "greet": ("学生刚打招呼或应了一声。用一句自然的话接住，别用「在」「你好」这种模板开头；"
              "如果手上有他专业的材料，顺着往下带一层，不要重念上一条已经说过的内容。"),
    "thanks": "学生在道谢。回一句轻的就行，不用再把资料铺一遍，也别硬塞新问题。",
    "continue": ("学生让你接着说。开头必须明确承接上文（「接着上面说」「再往下说」"
                 "「刚才说到」都可以，别直接抛新段落），往下推进一层，不要重复刚才讲过的条目。"),
    "info": ("学生只报了身份（专业/年级），没提具体问题。确认你记住了他的情况，"
             "然后挑他最该关心的两三个方向带一句，让他知道能问什么。"),
    "vague": ("学生这句话没说清要查什么。用一句话问回去，顺手给两三个具体问法当例子，"
              "优先用他自己专业里真实存在的方向；不要长篇解释。"),
    "smalltalk": ("这是跟学校无关的日常问题，正常聊就行，有实时信息就用上。"
                  "别硬扯回专业，也别编校内数据。"),
    "closing": "学生在道别。只回一句，别再抛问题。",
}


def brief(text, ent, history=None):
    """返回本轮给模型的指令与素材线索；业务句返回 None（走正常检索链路）。

    结构：{kind, mode, brief, layer, items, total, offset, note}
    """
    kind = classify(text, ent or {}, history)
    if not kind:
        return None
    ent = ent or {}
    major = ent.get("major")
    facts = kb.major_facts(major) if major else None
    d = {"kind": kind, "mode": kind, "brief": _BRIEF.get(kind, ""),
         "major": major, "who": _ident(ent, major),
         "layer": None, "label": "", "items": [], "total": 0, "note": ""}

    if kind in ("greet", "continue") and major and facts:
        cur = _topic_layer(history)
        seen = _seen_layers(history) - {cur}
        if kind == "continue":
            nxt = (_next_layer(cur, facts, skip=seen) or _next_layer(cur, facts)
                   or _first_layer(facts))
            offset = 3 * _layer_count(history, nxt)
            label, items, total = _layer_body(nxt, facts, ent, offset=offset)
            if not items:
                offset = 0
                label, items, total = _layer_body(nxt, facts, ent, offset=0)
        else:
            nxt = (_next_layer(cur, facts, skip=seen) or _first_layer(facts))
            offset = 0
            label, items, total = _layer_body(nxt, facts, ent, offset=0)
        if items:
            d.update({"layer": nxt, "label": label, "items": items,
                      "total": total, "offset": offset,
                      "note": "%s 承接%s（%d 条，本次取 %d–%d）"
                              % (kind, label, total, offset + 1, offset + len(items))})
    elif kind == "info":
        avail = []
        if facts:
            for l in _LAYERS:
                _lb, its, tot = _layer_body(l, facts, ent, offset=0)
                if its:
                    avail.append("%s %d 条" % (_LAYER_CN.get(l, l), tot))
        d["note"] = "info 确认身份；可展开：" + ("、".join(avail) if avail else "无专业资料册")

    d["materials"] = ""      # 由调用方（orchestrator）用 talk.major_materials 拼
    return d
