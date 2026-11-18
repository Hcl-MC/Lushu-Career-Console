# -*- coding: utf-8 -*-
"""v1.5 回答口径层 · 需求清单 1/2/3/13 的统一落地

设计原则（重要，改动前请先读）：
1. **内部判定不动，只改学生可见层**。
   orchestrator 里的 _says_missing / _is_brushoff / coverage / verdict 仍按原样工作，
   它们负责触发「联网补充」「联想扩充」「硬闸直答」——这些是把缺失项真正补上的链路，
   砍掉就会退回到一句「没查到」。v1.5 只在最后一道出口把「反复声明缺失」的表述
   换成正向内容，做到清单第 2 条要的「弱化」，同时不牺牲第 3 条要的「补全后显示」。

2. **学费零出现**。清单硬性要求：学费数据不在回答中给出。
   四层拦截：知识库片段注入前过滤 → 铁律明禁 → basic_only 不再把学费列为可答项
   → 本模块 decorate() 出口 scrub。只打「金额+收费语境」，不误伤学分/学时/周数。

3. **来源分层**。校本（培养方案/官网）与公开通用（联网）分开标注，不混为官方口径。
   易变数据（毕业要求、实习安排、报名窗口、政策）补版本与复核提示。

4. **可回滚**。SWITCHES 里总开关一关，即回到 v1.4 口径；便于评审现场对比。

本模块不访问网络、不改数据库，纯文本变换，可被单元测试直接调用。
"""
import re

# ---------------------------------------------------------------- 开关
SWITCHES = {
    "enabled": True,           # 总开关：False = 完全回到 v1.4 行为
    "soften_missing": True,    # 弱化「现有资料未覆盖 / 没收录」类声明
    "block_tuition": True,     # 学费金额零出现
    "followups": True,         # 回答末尾 1–2 个可选追问
    "provenance": True,        # 校本 / 公开通用来源分层标注
    "volatile_note": True,     # 易变数据的版本与复核提示
    "positive_course": True,   # 课程类缺失 → 正向介绍与通用学法
    "fact_guard": True,        # v1.5.1：校本事实题被模型推诿时，用知识库名单原文确定性兜底
}

# ---------------------------------------------------------------- 词表
# 学生不该反复看到的「缺失声明」。注意：只做展示层改写，不碰 coverage/verdict 元数据。
_MISSING_PATTERNS = (
    re.compile(r"[「『]?[^，。；\n]{0,18}现有资料未覆盖[^，。；\n]{0,12}[」』]?[，。；]?\s*"),
    re.compile(r"[「『]?[^，。；\n]{0,18}本库未收录[^，。；\n]{0,12}[」』]?[，。；]?\s*"),
    re.compile(r"这一项学校资料(里)?没收录[，。；]?\s*"),
    re.compile(r"学校资料(里)?没收录这一项[，。；]?\s*"),
    re.compile(r"该(专业|学期)?培养方案未收录[，。；]?\s*"),
    re.compile(r"这一项资料(里)?没(有)?收录[，。；]?\s*"),
    re.compile(r"[^，。；\n]{0,16}库(里|内)(没有|无)[^，。；\n]{0,16}[，。；]?\s*"),
    re.compile(r"库里没有该专业的证书清单[，。；]?\s*"),
    re.compile(r"库里没有(课程明细|路径覆盖|学期安排|该专业的证书清单)[，。；]?\s*"),
)

# 联网智能体 v1.3 提示词第 3 条曾要求写「这块学校资料里没有，以下是网络公开资料，仅供参考」。
# v1.5 改为正向过渡；这里再兜一层，防止模型照旧条款输出。
_WEB_TRANSITION = re.compile(
    r"[^。！？\n]{0,30}(学校资料里没有|资料里没有|库里没有|"
    r"知识库里没有)[^。！？\n]{0,40}(仅供参考|仅作参考|公开资料)[^。！？\n]{0,20}[。！？]?\s*")

# 学费 / 收费金额。只拦「数字 + 元」与「收费/学费 + 数字」，不动学分、学时、周数、样本量
_TUITION_SENT = re.compile(
    r"[^。；\n]{0,60}(学费|收费|元\s*/\s*年|元每年|元\/学年|24800|23800|培训班收费)"
    r"[^。；\n]{0,80}[。；]?\s*", re.I)
_TUITION_NUM = re.compile(r"\d{3,6}\s*元(?:\s*/\s*年|\s*/\s*学年|每年)?")
_TUITION_ASK = re.compile(
    r"(学费|收费|交多少钱|要交多少|一年多少钱|多少钱一年|学费多少|"
    r"一年要交|每年要交|读下来要多少|读一年|费用是多少|住宿费|学杂费)")

# 易变数据关键词（清单第 2 条：毕业要求、学费、实习安排、分数线需标版本与有效期）
_VOLATILE = ("毕业要求", "毕业学分", "实习安排", "岗位实习", "分数线", "录取分数",
             "报名截止", "报名时间", "招生计划", "收费", "学费")

# 校本来源特征（知识库内部文件名 / doc_id）
_SCHOOL_SRC = ("培养方案", "专业册", "学校官网", "KB_FACT", "KB_MAJOR",
               "KB_ACTION", "人才培养方案", "教学进程表", "gov_", "fact_")

# ---------------------------------------------------------------- 通用课程正向介绍素材
# 清单第 3 条：课程类问题不把「库里没收录教材/课时/考核」当结论，改为介绍内容 + 通用学法
_COURSE_GENERIC = {
    "编程": ("先过语法，再用小项目把知识串起来", "每周固定上机、把每个例子自己敲一遍，比看视频有效"),
    "程序设计": ("先过语法，再用小项目把知识串起来", "每周固定上机、把每个例子自己敲一遍，比看视频有效"),
    "基础": ("把概念和基本操作打牢，再往应用走", "按「看懂 → 照做 → 改参数 → 独立做」四步推进"),
    "网络": ("先弄清拓扑与协议分层，再动手配设备", "用模拟器做一遍配置，比只背概念记得牢"),
    "数据库": ("先把建表、增删改查写熟，再学联表与事务", "自己造一份小数据，把每条 SQL 都跑出结果"),
    "网页": ("先 HTML/CSS 布局，再 JS 交互，最后接接口", "照着一个真实页面复刻一遍，作品能直接放进简历"),
    "人工智能": ("先补 Python 与数据处理，再上模型调用", "用一个小数据集跑通完整流程，别停在调包"),
    "无人机": ("先吃透飞行原理与法规，再练操控", "先在模拟器练，再上真机；安全规范优先"),
    "物联网": ("先传感器与组网，再做端云联调", "拿一块开发板把「采集—上报—展示」跑通"),
}

_GENERIC_LEARN = "按「先弄懂概念 → 跟着做一遍 → 独立做一个小东西 → 讲给别人听」四步走，比只看资料更稳。"
_GENERIC_JD_NOTE = ("岗位职责、技能要求这类通用信息可以按公开招聘资料给你参考，"
                    "具体以学校培养方案和用人单位最新要求为准。")


def on(key):
    return bool(SWITCHES.get("enabled")) and bool(SWITCHES.get(key))


# ---------------------------------------------------------------- 学费
def tuition_asked(text):
    return bool(_TUITION_ASK.search(text or ""))


def scrub_tuition(text):
    """把收费金额与收费句从学生可见文本里拿掉；不误伤学分/学时/周数。"""
    if not text:
        return text
    out = _TUITION_SENT.sub("", text)
    out = _TUITION_NUM.sub("", out)
    out = re.sub(r"\n{3,}", "\n\n", out).strip()
    return out


def tuition_refusal():
    """被直接问学费时的正向话术：不给数字，指向官方渠道，不强调「库里没有」。"""
    return ("收费类信息每年可能调整，我这边不直接给数字，"
            "以学校招生网和当年《招生简章》公布的为准；"
            "想了解奖助学金、助学贷款这些能减轻负担的政策，我可以帮你梳理。")


# ---------------------------------------------------------------- 缺失声明弱化
# 模型有时自己写「学校文件里没查到…」「别拿我瞎猜的数当准」——
# 这不是代码生成的缺失声明，但同样违反清单第 2 条。按整句删除，再补正向引导。
# 2026-11-17 21:35 复核扩充：模型实际输出过「我这边没有资料，不好乱讲」「不敢瞎报给你，怕说错」
# 这类自述推诿，旧词表没覆盖，端到端脚本因此误判为通过。
_SELF_MISSING = re.compile(
    r"[^。！？\n]{0,40}(没查到|查不到|没找到|不知道|瞎猜|瞎报|不敢|怕说错|"
    r"不敢给|给不了|这轮没查完|暂时无法|没法确认|猜的数|凭印象|"
    r"没有资料|不好乱讲|乱讲|不瞎编|瞎编|不猜|不好说|没把握)"
    r"[^。！？\n]{0,60}[。！？]?\s*")


def soften_missing(text):
    """删掉重复/突兀的缺失声明，保留已经给出的实质内容。

    不是简单替换成另一句「暂无」——清单明确要求「不突出、不反复声明」，
    所以这里以删除为主；若删完几乎没内容，交给调用方补正向介绍。
    """
    if not text:
        return text
    out = _WEB_TRANSITION.sub("", _SELF_MISSING.sub("", text))
    for pat in _MISSING_PATTERNS:
        out = pat.sub("", out)
    out = re.sub(r"（\s*）|\(\s*\)|〔\s*〕", "", out)
    out = re.sub(r"[；;]{2,}", "；", out)
    out = re.sub(r"\n{3,}", "\n\n", out)
    # 「目标：」「对应证书或比赛：」后面被删空时，补正向内容而不是留空
    out = re.sub(r"目标：\s*\n", "目标：把本学期核心内容学扎实，同步了解对口岗位要求\n", out)
    out = re.sub(r"任务：\s*\n(?=\n|对应|$)", "任务：\n- [ ] %s\n" % _GENERIC_LEARN, out)
    out = re.sub(r"对应证书或比赛：\s*(?=\n|$)",
                 "对应证书或比赛：结合目标岗位方向选 1 个证开始准备\n", out)
    return out.strip()


def positive_course_intro(question, text):
    """课程类问题：补一段课程内容与通用学法，不把校本细节缺失当结论。"""
    if not on("positive_course"):
        return text
    hit = None
    for k, v in _COURSE_GENERIC.items():
        if k in (question or ""):
            hit = v
            break
    if not hit:
        hit = ("先把这门课在专业里的位置和先修关系弄清，再按章节推进", _GENERIC_LEARN)
    block = ("\n〔这门课怎么学〕\n· 内容主线：%s。\n· 通用学法：%s"
             % (hit[0], hit[1]))
    if block.strip() in (text or ""):
        return text
    return (text or "").rstrip() + block


# ---------------------------------------------------------------- 来源分层 / 时效
def provenance_tag(sources=None, agent=None, has_web=False):
    """返回来源分层说明（清单第 1 条：明确区分学校培养方案与公开渠道通用信息）。"""
    if not on("provenance"):
        return ""
    src_names = "、".join(
        str(s.get("file") or "") for s in (sources or []) if isinstance(s, dict))
    school = any(k in src_names for k in _SCHOOL_SRC) or not has_web
    lines = []
    if school:
        lines.append("· 校本内容：来自本校人才培养方案 / 学校官网资料，按原文引用")
    if has_web or (agent and "WEB" in str(agent)):
        lines.append("· 通用参考：来自公开招聘与行业资料，仅作补充，不代表学校官方口径")
    if not lines:
        return ""
    return "〔信息来源〕\n" + "\n".join(lines)


def volatile_note(text):
    """易变数据补版本与复核提示（清单第 2 条）。"""
    if not on("volatile_note"):
        return ""
    if not any(k in (text or "") for k in _VOLATILE):
        return ""
    return "〔时效提示〕毕业要求、实习安排、报名窗口等可能随年级调整，以学校最新通知和当年官方文件为准。"


# ---------------------------------------------------------------- 追问引导
def _kb_has(ent, kind):
    """追问只能指向知识库真有内容的方向（清单第 14 条：演示不抽到缺失项）。"""
    try:
        import kb
        major = (ent or {}).get("major")
        if not major or not kb.available():
            return False
        f = kb.major_facts(major) or {}
        if kind == "certs":
            return bool(f.get("certs"))
        if kind == "courses":
            return bool(f.get("courses"))
        if kind == "jobs":
            return bool(f.get("jobs"))
        if kind == "paths":
            return bool(f.get("paths"))
    except Exception:
        return False
    return False


def followups(question, answer, ent=None, limit=2):
    """生成 1–2 个可选追问。只从「库里确实有内容」的方向里挑，避免把学生引到答不上来的地方。"""
    if not on("followups"):
        return []
    q = question or ""
    a = answer or ""
    pool = []
    if _kb_has(ent, "certs") and not re.search(r"证书|考证|1\+X", a):
        pool.append("要不要看看这个专业能考的证书清单？")
    if _kb_has(ent, "courses"):
        pool.append("想让我按学期排一份学习清单吗？")
    if _kb_has(ent, "jobs") and not re.search(r"岗位|工程师|开发|运维", a):
        pool.append("也可以聊聊这些方向分别要补哪些技能。")
    if not pool:
        # 库里没可用的实体时，给不依赖具体数据的安全追问
        pool = ["你是更想看就业方向，还是想按学期排个计划？",
                "告诉我年级，我能把建议排得更贴近你现在这一步。"]
    # 去重、不超过 limit
    seen, out = set(), []
    for p in pool:
        if p not in seen:
            seen.add(p)
            out.append(p)
        if len(out) >= limit:
            break
    return out


def render_followups(items):
    if not items:
        return ""
    return "\n〔还可以接着问〕\n" + "\n".join("· " + x for x in items)


# ---------------------------------------------------------------- 分层规划框架
# 清单第 1 条：用户问「我这个专业以后去哪就业比较好」时，按 5 层组织，而不是贴一段原文
PLANNING_FRAME = """【职业方向类问题的分层组织要求】
先判断学生真正在问哪一层，再按下面顺序组织，不要一上来贴知识库原文：
1. 就业方向：给出 2–3 个方向，每个方向说清对应的市场岗位 / 工作需求；
2. 岗位技能：每个方向需要掌握的知识与技能（分「先补的」和「后面再补的」）；
3. 相关证书：能考的证书，按方向归好，点名具体证书名称；
4. 学习路径：按学期给出先做什么后做什么，落到大一/大二/大三；
5. 结尾：一句可执行的第一步 + 1–2 个可选追问。
校本资料（培养方案、课程、证书清单）为主，公开招聘的通用岗位职责只作补充并标明「通用参考」。"""

_PLAN_TRIGGERS = ("去哪就业", "就业方向", "以后能做什么", "能做什么工作", "好不好就业",
                  "适合什么方向", "怎么规划", "职业规划", "往哪走", "有前途", "前景")


def wants_planning(question):
    return any(w in (question or "") for w in _PLAN_TRIGGERS)


def grade_hint(grade):
    """清单第 1 条：按年级 / 阶段调整回答深度与措辞。"""
    g = grade or ""
    if "大一" in g or "1" == g.strip():
        return "学生是大一：讲清「现在能动手的一小步」，少用大三才用得上的术语，不堆长期压力。"
    if "大二" in g or "2" == g.strip():
        return "学生是大二：重心放在核心课、第一个项目/证书，给出可量化的阶段目标。"
    if "大三" in g or "3" == g.strip() or "毕业" in g:
        return "学生是大三：直接讲实习、简历、投递与升学抉择，给时间节点，不重复基础概念。"
    return "年级未给：按通用深度作答，结尾顺带问一句年级以便下次更贴合。"


# ---------------------------------------------------------------- 出口总装
def decorate(res, question="", ent=None, sources=None, history=None):
    """orchestrator.run() 出口唯一调用点：把 v1.5 口径统一叠加到结果上。

    返回新的 result dict（不改原对象，方便回滚与对比）。
    """
    if not on("enabled"):
        return res
    out = dict(res)
    text = out.get("answer") or ""

    # 1) 学费：直接问学费时给正向引导；任何情况下都不允许出现金额
    if on("block_tuition"):
        if tuition_asked(question):
            text = tuition_refusal()
            out["verdict"] = "chat"
        else:
            text = scrub_tuition(text)

    # 2) 缺失声明弱化（内部 coverage/verdict 保持不变，后台统计仍可识别未命中）
    if on("soften_missing"):
        softened = soften_missing(text)
        # 删完几乎没内容时**不能回退原文**（原文可能正是「没查到」），
        # 补一段确定可用的正向引导，保证学生永远拿到能落地的东西。
        if len(re.sub(r"\s|[^\u4e00-\u9fff]", "", softened)) < 12:
            softened = (
                "这块我先把能确定的给你：你的专业、年级和想解决的方向，这几点是清楚的。\n"
                "通用上看，可以先补一到两项核心技能，再按学期给自己排一个小目标；"
                "涉及学校具体规定的，以学校最新通知为准。")
        text = softened
        if wants_course(question) and not _has_substance(text):
            text = positive_course_intro(question, text)

    # 2.5) v1.5.1 复核：校本事实题被模型推诿 → 用知识库名单原文确定性兜底
    #     触发条件苛刻（问题命中学院名单类 + 回答含推诿/无数字），正常回答不受影响。
    #     这一步放在来源分层与追问之前，让后续流程继续给它挂来源与追问。
    if on("fact_guard"):
        guarded = fact_guard(question, text)
        if guarded:
            text, fsrc, fnote = guarded
            if fsrc:
                out["sources"] = fsrc
            out["verdict"] = "pass"
            out["route_basis"] = (out.get("route_basis") or "") + " / " + fnote

    # 3) 课程类正向介绍（清单第 3 条）
    if on("positive_course") and wants_course(question):
        text = positive_course_intro(question, text)

    # 4) 来源分层 + 时效提示
    has_web = ("联网补充" in text) or ("通用参考" in text) or \
              (str(out.get("agent") or "").endswith("WEB"))
    bits = []
    tag = provenance_tag(sources or out.get("sources"), out.get("agent"), has_web)
    if tag:
        bits.append(tag)
    vn = volatile_note(text)
    if vn:
        bits.append(vn)
    if bits:
        text = text.rstrip() + "\n" + "\n".join(bits)

    # 5) 追问引导（末尾 1–2 个）
    fu = followups(question, text, ent)
    if fu:
        text = text.rstrip() + render_followups(fu)

    # 6) 兜底：任何出口都不把纯推诿交出去（清单第 14 条）
    if _is_pure_brushoff(text):
        text = ("这块我换个角度帮你梳理：\n"
                "· 先说你现在能确定的：专业与年级；\n"
                "· 再看你更想解决的是方向选择、证书准备还是学期安排；\n"
                "· 涉及学校具体规定的，以学校最新通知为准，我帮你把能查的部分先查清。")

    out["answer"] = text.strip()
    out["policy_v15"] = {"applied": True, "switches": dict(SWITCHES)}
    return out


_COURSE_WORDS = ("怎么学", "如何学", "学什么", "这门课", "课程", "教材", "课时", "考核方式",
                 "编程基础", "好难", "听不懂")
_BRUSH = ("现有资料未覆盖", "建议咨询", "建议向", "自行了解", "我不知道", "没法回答",
          "查不到", "没查到确切信息", "暂无相关记录")


def wants_course(question):
    return any(w in (question or "") for w in _COURSE_WORDS)


def _has_substance(text):
    """有没有一条真正给了内容的句子（不是「目标：」「任务：」这类骨架）。"""
    for line in (text or "").splitlines():
        s = line.strip()
        if len(s) >= 18 and not any(b in s for b in _BRUSH) and "：" not in s[:4]:
            return True
    return False


def _is_pure_brushoff(text):
    body = re.sub(r"[\s\-\[\]〔〕·\n]", "", text or "")
    if len(body) < 8:
        return True
    return all(b in (text or "") for b in ("没", "建议")) and len(body) < 30


# ---------------------------------------------------------------- v1.5.1 事实兜底
# 复核实测：单轮直接调 run() 与全新 session 打 /api/chat 都能答「6 个二级学院」，
# 但模型采样偶发一次把「学校有几个二级学院？」推给教务处（演示题 #10 的 WARN）。
# 需求 #14 要求演示不翻车、需求 #2 禁止把学生推回给某部门，故加确定性兜底：
# 只在「问题命中学院名单类 + 回答推诿/没有数字」时，改用 kb.roster_chunks 的
# fact_college / fact_school 原文切片，带来源文件名与生效日期，不新增任何数字。
_FACT_Q = re.compile(r"二级学院|学院名单|几个.{0,4}学院|哪些.{0,4}学院|多少.{0,4}学院")
_FACT_BRUSH = re.compile(
    r"问下辅导员|问一下辅导员|问下教务处|问一下教务处|问下招生|问一下招生|"
    r"建议咨询|建议向|你要是想确认|不好乱讲|我这边没有资料|我没有资料|"
    r"不敢瞎|不清楚|最准的是|以.{0,8}告知为准")


def fact_guard(question, text):
    """返回 (新答案, 新来源, 说明)；不该兜底时返回 None。"""
    q = question or ""
    if not _FACT_Q.search(q):
        return None
    t = text or ""
    plain = re.sub(r"\s+", "", t)
    push = bool(_FACT_BRUSH.search(t))
    no_number = not re.search(r"\d+\s*个", plain)
    if not (push or (no_number and len(plain) < 60)):
        return None
    try:
        import kb
        rows = kb.roster_chunks(q, "A-概况") or []
    except Exception:
        return None
    if not rows:
        return None
    r = rows[0]
    body = (r.get("text") or "").strip()
    m = re.search(r"二级学院\s*(\d+)\s*个：([^；]+)", body)
    if not m:
        return None
    line = "学校现有 **%s 个二级学院**：%s。" % (m.group(1), m.group(2).strip())
    mi = re.search(r"另设产业学院\s*(\d+)\s*个：([^；]+)", body)
    if mi:
        line += "另设产业学院 %s 个：%s。" % (mi.group(1), mi.group(2).strip())
    eff = r.get("effective_from") or "以学校最新通知为准"
    line += "\n来源：%s（%s）〔校本内容〕" % (r.get("file") or "学校官网资料", eff)
    srcs = [{"file": r.get("file") or "",
             "sec_id": r.get("sec_id") or "fact_college#all",
             "effective_from": eff}]
    return line, srcs, "v1.5.1 事实兜底（fact_college 原文）"
