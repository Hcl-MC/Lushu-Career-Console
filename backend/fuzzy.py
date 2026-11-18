# -*- coding: utf-8 -*-
"""U1.5 模糊匹配层（补在 U1 实体抽取与 U2 检索之间）

为什么要有这一层
----------------
1. **学生不按库里的写法说话。**「计网」「网技」「数媒」「VR」「软技」都是正常口语，
   而 kb.detect_majors 原来只做 `major_name in text` 的精确子串判断，少一个字就抽不到，
   U1 记「没专业」，后面整条链路都按「不知道你问哪个专业」处理，最后落到「资料未覆盖」。
2. **库里没有册的专业，不等于学校没有这个专业。**无人机应用技术、计算机网络技术
   在官网招生专业里是有的，只是我们只有 3 个专业的培养方案册。正确反应是
   「去公开资料查」，而不是「学校没有这个东西」。要把这个判断显式做出来，
   就得先知道学生问的是"一个专业"——模糊层负责认出它。
3. **检索也要模糊。**一个词对不上就整组空手，是「明明库里有却答未收录」的常见成因。

三件事，全部纯规则、零依赖
--------------------------
  match_major(text)   库内专业名模糊匹配（全名 → 别名 → 核心词 → 少字/错字）
  guess_major(text)   匹配不上时，判断他提的是不是"一个专业"，抽出候选名
  expand_query(text)  检索词扩展（别名、专业词），喂给 kb.tokens 提高召回
"""
import difflib
import re

# ---------------------------------------------------------------- 归一化
_FW = {ord(c): ord(c) - 0xFEE0 for c in
       "０１２３４５６７８９ＡＢＣＤＥＦＧＨＩＪＫＬＭＮＯＰＱＲＳＴＵＶＷＸＹＺ"
       "ａｂｃｄｅｆｇｈｉｊｋｌｍｎｏｐｑｒｓｔｕｖｗｘｙｚ"}


def norm(s):
    """全角转半角、去空白、小写。中文不分词，只做同形合并。"""
    s = (s or "").translate(_FW)
    s = s.replace("（", "(").replace("）", ")").replace("，", ",")
    s = re.sub(r"[\s\u3000]+", "", s)
    return s.lower()


# 专业名末尾的通用成分：去掉后剩下的才是"这个专业叫啥"
_TAIL = ("技术应用", "技术", "应用", "专业", "方向", "学科")


def core(name):
    """专业名的核心词：「计算机网络技术」→「计算机网络」，「虚拟现实技术应用」→「虚拟现实」。"""
    n = norm(name)
    for t in _TAIL:
        if n.endswith(t) and len(n) > len(t) + 1:
            return n[:-len(t)]
    return n


# ---------------------------------------------------------------- 别名表
# 键必须是库内真实专业名；值里的说法只要出现在句子里就算命中（不需要「专业」二字）。
# 只收真正指向该专业的说法，不收「计算机」「网络」这种会误伤的泛词（它们放 WEAK）。
ALIASES = {
    "计算机网络技术": ("计网", "网技", "网络技术", "计算机网络", "网路技术", "网络工程"),
    "计算机应用技术": ("计应", "计算机应用", "计算机技术与应用", "计算机应用与技术"),
    "软件技术": ("软技", "软件开发", "软件技术专业", "软件编程"),
    "虚拟现实技术应用": ("虚拟现实", "vr", "虚拟现实技术", "虚拟现实应用"),
    "数字媒体技术": ("数媒", "数字媒体", "数媒技术"),
    "人工智能技术应用": ("人工智能", "ai", "人工智能技术", "智能技术应用"),
    "大数据与会计": ("会计", "大数据会计", "大数据与财会", "会计电算化"),
    "电子商务": ("电商", "电子商贸", "电商技术"),
    "商务英语": ("商英", "商务英文"),
    "护理": ("护理学", "护理专业"),
    "中药学": ("中药", "中药制药"),
}

# 需要「专业/学/读/考」等上下文词才认的弱别名：这些词本身太泛，
# 单凭出现不足以判定「学生在问这个专业」（「网络运维工程师」里的"网络"就不是）。
WEAK = {
    "计算机网络技术": ("网络",),
    "计算机应用技术": ("计算机",),
    "软件技术": ("软件",),
    "数字媒体技术": ("媒体",),
    "人工智能技术应用": ("智能",),
}

# 弱别名出现时，句子里还得有这些词之一，才算在说专业而不是在说别的东西
_CUE = ("专业", "学什么", "学啥", "学的", "课程", "培养", "报考", "招生", "开设",
        "怎么样", "好不好", "难不难", "就业", "前景", "毕业", "介绍", "是什么",
        "能做什么", "干什么", "读", "考")

# 弱别名后面紧接这些词，说明是学院/系/课程名，不是专业
_BLOCK_SUFFIX = ("学院", "系", "部", "课", "工程师", "运维", "安全", "管理", "工程")

# ---------------------------------------------------------------- 常见高职专业词
# 作用只有一个：判断「学生说的这串词像不像一个专业」。
# **不代表本校开设**——认出来之后一律交给联网去查官网/招生简章，代码里不断言。
_MAJOR_HINTS = (
    "无人机", "物联网", "新能源汽车", "汽车检测", "汽车营销", "智能网联",
    "工业机器人", "工业设计", "集成电路", "芯片", "嵌入式",
    "城市轨道交通", "铁道", "民航运输", "航空物流", "航海", "轮机",
    "云计算", "大数据", "网络安全", "信息安全", "区块链", "软件开发",
    "动漫", "游戏设计", "影视", "摄影", "播音", "主持",
    "学前教育", "小学教育", "早期教育", "婴幼儿", "音乐教育", "美术教育",
    "康复治疗", "康复", "药学", "口腔", "医学影像", "医学检验", "助产",
    "建筑工程", "工程造价", "建筑设计", "建筑室内设计", "风景园林",
    "数控", "模具", "机电一体化", "电气自动化", "光伏", "储能", "电梯",
    "智慧健康", "养老服务", "社区管理", "社会工作", "行政管理", "人力资源",
    "酒店管理", "旅游管理", "会展", "烹饪", "物流管理", "供应链",
    "金融科技", "财富管理", "审计", "税务", "投资理财", "保险",
    "法律事务", "书记官", "知识产权",
    "市场营销", "连锁经营", "国际贸易", "关务", "商务日语", "应用英语",
    "视觉传达", "环境艺术", "产品设计", "服装设计", "数字媒体艺术",
    "虚拟现实", "智能控制", "智能制造", "精密制造",
    "跨境电子商务", "直播电商", "网络营销", "移动商务",
)

# 抽出「X专业」时，X 前面可能粘着这些口语前缀，得剥掉
# 长的放前面：「我们学校有无人机专业」要剥成「无人机」，不能剥成「有无人机」
_FILL = ("我们学校有没有", "我们学校有", "学校有没有", "学校有", "有没有开设", "有没有",
         "是否有", "开设有", "开设了", "开设",
         "我想问一下", "我想问", "想问一下", "想问", "我想", "请问", "麻烦问一下", "麻烦",
         "想了解一下", "想了解", "了解一下", "了解", "关于", "学校的", "学校", "我们", "你们",
         "想学", "想读", "想考", "想报", "报考", "报读", "选择", "这个", "那个", "还有",
         "以及", "我的", "我", "学", "读", "上", "问", "一下", "和", "跟", "的")

_PAT_MAJOR = re.compile(r"([\u4e00-\u9fa5A-Za-z0-9]{2,14})\s*(?:这个|那个)?专业")


def _trim(w):
    """剥掉口语前缀：「我想问无人机」→「无人机」。"""
    w = norm(w)
    changed = True
    while changed and w:
        changed = False
        for f in _FILL:
            if w.startswith(f) and len(w) - len(f) >= 2:
                w = w[len(f):]
                changed = True
                break
    return w


def _lcs(a, b):
    """最长公共连续子串长度（中文按字比，够用）。"""
    if not a or not b:
        return 0
    best = 0
    prev = [0] * (len(b) + 1)
    for i in range(1, len(a) + 1):
        cur = [0] * (len(b) + 1)
        ai = a[i - 1]
        for j in range(1, len(b) + 1):
            if ai == b[j - 1]:
                cur[j] = prev[j - 1] + 1
                if cur[j] > best:
                    best = cur[j]
        prev = cur
    return best


def similarity(a, b):
    """0~1 相似度：公共子串占比 与 序列相似度 取大。"""
    a, b = norm(a), norm(b)
    if not a or not b:
        return 0.0
    if a == b:
        return 1.0
    base = _lcs(a, b) / max(len(a), len(b))
    ratio = difflib.SequenceMatcher(None, a, b).ratio() * 0.95
    return max(base, ratio)


# ---------------------------------------------------------------- 专业名模糊匹配
def match_major(text, known, threshold=0.62):
    """在句子里模糊找库内专业。返回 (major, score, method)，找不到 (None, 0.0, "")。

    五级，先强后弱：
      1 全名出现（1.00）
      2 别名出现（0.95 / 0.85 视长度）
      3 弱别名 + 上下文词（0.80）
      4 核心词出现（0.88）
      5 候选片段与专业名/核心词的相似度（≥threshold，method 记「模糊」）
      6 专业名与整句的最长公共子串够长（少字/错字，0.70）
    """
    t = norm(text)
    known = [k for k in (known or []) if k]
    if not t or not known:
        return None, 0.0, ""
    knorm = {norm(k): k for k in known}

    # 1 全名（取最长，避免「数字媒体」压过「数字媒体技术」）
    full = sorted((len(n), n) for n in knorm if n in t)
    if full:
        return knorm[full[-1][1]], 1.0, "全名"

    best = (None, 0.0, "")

    def _upd(major, score, method):
        nonlocal best
        if score > best[1]:
            best = (major, round(score, 2), method)

    # 2 别名
    for real, aliases in ALIASES.items():
        if real not in knorm:
            continue
        for a in aliases:
            na = norm(a)
            if len(na) < 2 or na not in t:
                continue
            _upd(real, 0.95 if len(na) >= 3 else 0.86, "别名·%s" % a)

    # 3 弱别名（要上下文词，且后面不能接「学院/系/课/工程师」）
    cue = any(c in t for c in _CUE)
    if cue:
        for real, aliases in WEAK.items():
            if real not in knorm:
                continue
            for a in aliases:
                na = norm(a)
                if na not in t:
                    continue
                if any((na + s) in t for s in _BLOCK_SUFFIX):
                    continue
                _upd(real, 0.80, "弱别名·%s（有专业上下文）" % a)

    # 4 核心词
    for n, real in knorm.items():
        c = core(n)
        if len(c) >= 3 and c != n and c in t:
            _upd(real, 0.88, "核心词·%s" % c)

    # 5 候选片段模糊
    for cand in major_candidates(text):
        nc = norm(cand)
        if len(nc) < 2:
            continue
        for n, real in knorm.items():
            for ref in {n, core(n)}:
                s = similarity(nc, ref)
                if s >= threshold:
                    _upd(real, min(s, 0.92), "模糊·%s≈%s" % (cand, ref))

    if best[0]:
        return best

    # 6 少字/错字：整句与专业名有较长公共片段
    for n, real in knorm.items():
        lcs = _lcs(n, t)
        if lcs >= 4 and lcs / len(n) >= 0.7:
            _upd(real, 0.70, "少字·命中 %d 字「%s」" % (lcs, n))
    return best


def major_candidates(text):
    """句子里形如「X专业」的名词片段（已剥口语前缀）。返回去重列表。"""
    out = []
    for m in _PAT_MAJOR.finditer(text or ""):
        w = _trim(m.group(1))
        if 2 <= len(w) <= 14:
            out.append(w)
    return list(dict.fromkeys(out))


def hint_words(text):
    """句子里出现的「常见高职专业词」。只用于判断像不像专业，不当事实证明。"""
    t = norm(text)
    return [w for w in _MAJOR_HINTS if norm(w) in t]


def _asks_major(text):
    t = text or ""
    return any(w in t for w in
               ("学什么", "学啥", "怎么样", "好不好", "难不难", "课程", "培养",
                "就业", "前景", "介绍", "是什么", "干什么", "能做什么", "好考",
                "干嘛", "出来能", "值不值", "有前途"))


# 这些词说明问的是行业/市场，不是某个专业的培养内容。
# 没有「X专业」这种明确写法时，光凭出现「大数据」不能断定他在问大数据专业。
_TOPIC_VETO = ("行业", "形势", "趋势", "市场", "需求", "招聘", "岗位需求", "产业",
               "发展前景", "就业环境", "薪资水平")


def guess_major(text, known):
    """库内匹配不上时，判断学生提的是不是"一个专业"。

    返回 (候选名, 依据)；不像专业返回 (None, "")。
    依据只写"为什么判定像专业"，不写"本校有/没有"——那是联网要去查的事。
    """
    kset = {norm(k) for k in (known or [])}
    # 「X专业」是最硬的写法，命中就认
    for cand in major_candidates(text):
        nc = norm(cand)
        if nc in kset:
            continue
        if any(norm(h) in nc or nc in norm(h) for h in _MAJOR_HINTS):
            return cand, "「%s专业」+ 常见专业词" % cand
    t = text or ""
    # 没有「专业」二字时，必须同时满足：出现专业词 + 在问专业本身 + 不是问行业大势
    if any(w in t for w in _TOPIC_VETO):
        return None, ""
    hints = hint_words(t)
    if hints and _asks_major(t):
        w = max(hints, key=len)
        return w, "专业词「%s」+ 求专业信息" % w
    return None, ""


# ---------------------------------------------------------------- 检索词扩展
def expand_query(text):
    """把一个口语问句扩展成"库里写得出来"的词，交给 kb.tokens 做召回。

    例：「计网好就业吗」→ 追加「计算机网络技术」，于是 bigram 能命中「网络」「技术」；
        「无人机专业学什么」→ 追加「无人机」，让段落里的"无人机"能配上。
    """
    t = norm(text)
    if not t:
        return []
    extra = []
    for real, aliases in ALIASES.items():
        for a in aliases:
            if norm(a) in t:
                extra.append(real)
                break
    for real, aliases in WEAK.items():
        for a in aliases:
            if norm(a) in t and any(c in t for c in _CUE):
                extra.append(real)
                break
    extra.extend(hint_words(text))
    extra.extend(major_candidates(text))
    return list(dict.fromkeys(x for x in extra if len(norm(x)) >= 2))
