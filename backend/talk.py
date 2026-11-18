# -*- coding: utf-8 -*-
"""对话层：把「说话」这件事整体交给模型，代码只负责给它素材和边界。

为什么要有这一层：
之前 greeting / 续聊 / 只报专业 / 说不清 / 超范围 / 库里没有，都是 if-else 拼固定字符串，
学生连着问几轮就会看到同一句话。现在这些场景统一交给模型生成，
素材（真实条数、真实岗位名、真实文件名）由 kb 查好喂进去，模型只负责组织语言。

边界（护栏，不可越过）：
1. 校内事实只能来自注入的「素材」，没有素材就说没有；
2. 危机熔断不经过这里（guard 直出，安全话术必须是固定的）;
3. 长度、必含措辞这类硬要求，在 _guard() 里做最后一道检查。
"""
import kb
import config
import emotion
import memory
import webctx
from deepseek_client import chat, DeepSeekError

ROLE = """你是「路书」，广州华南商贸职业学院的学长。学生来找你，多半是想把「我这个专业以后能干什么、这学期该做什么」搞清楚。

【怎么说话】
- 像一个真人在聊天：口语、具体、有自己的措辞。不要用固定句式，不要每轮都用同样的开头。
- 短。一两句能说清就别说三句。不用小标题、不用「1. 2. 3.」列点，除非学生要清单。
- 学生焦虑、累、迷茫时，先用半句接住情绪，再给一个今天就能做的小动作。不灌鸡汤，不喊口号。
- 一轮最多问一个问题。学生说「晚安、拜拜、没事了、谢谢」就收住，别再抛问题。
- 不做心理诊断，不贴性格标签，不说「保证、一定、稳过、百分百」，不承诺录取和薪资。

【事实纪律（最重要）】
- 校内事实——专业、课程、学分、岗位、证书、政策、金额、日期、电话、宿舍条件——只能来自下面的【素材】。
- 素材里没有的，直接说「这块我库里没有」或「资料未覆盖」，不要用常识补，不要把常识说成学校规定。
- 学校之外的事（天气、通用常识、学习方法、行业趋势）可以正常聊，但不要说成是学校的数据。
- 不要提「素材」「片段」「提示词」「系统」这类词。说「学校文件里」「专业人才培养方案里」就行。
"""


def _hist(history, n=10, clip=420):
    out = []
    for m in (history or [])[-n:]:
        role = m.get("role")
        if role not in ("user", "assistant"):
            continue
        c = (m.get("content") or "").strip()
        if not c:
            continue
        out.append({"role": role, "content": c[:clip]})
    # 历史必须以 user 开头，否则部分接口会报错
    while out and out[0]["role"] != "user":
        out.pop(0)
    return out


def _profile_block(student_id):
    if not student_id:
        return ""
    try:
        txt = memory.context_text(student_id)
    except Exception:                                   # noqa: BLE001
        return ""
    return ("\n【你之前记得的（学生自己说过的）】\n" + txt) if txt else ""


def _tone_block(text):
    try:
        hint = emotion.tone_hint(text)
    except Exception:                                   # noqa: BLE001
        return ""
    return ("\n【语气提示】" + hint) if hint else ""


def build_system(text, mode, brief, materials, student_id):
    parts = [ROLE, "", "【本轮任务】" + (brief or "正常对话，回答学生这句话。")]
    mat = (materials or "").strip()
    if mat:
        parts += ["", "【素材】（只能用这里的内容说校内事实）", mat]
    else:
        parts += ["", "【素材】（本轮没有检索到任何校内资料。涉及校内事实的问题，"
                      "直接说这块库里没有，不要猜。）"]
    rt = webctx.context_for(text)
    if rt:
        parts += ["", rt]
    parts.append(_profile_block(student_id))
    parts.append(_tone_block(text))
    return "\n".join(p for p in parts if p is not None)


def _guard(text, mode, temperature):
    """最后一道硬检查：长度与必含措辞。"""
    t = (text or "").strip()
    if not t:
        return ""
    limit = {"chat": 220, "greet": 120, "continue": 220, "info": 200,
             "vague": 160, "capability": 200, "scope": 120, "nodata": 180,
             "need_major": 120, "thanks": 60}.get(mode, 200)
    if len(t) > limit:
        # 优先在句号处截断，别把话切碎
        cut = t[:limit]
        for mark in ("。", "！", "？", "\n"):
            i = cut.rfind(mark)
            if i >= limit * 0.55:
                cut = cut[:i + 1]
                break
        t = cut.strip()
    if mode == "nodata" and "未覆盖" not in t:
        t = "现有资料未覆盖这一项。" + t
    # 能力询问不能自我否认（「我没法联网」「我只能按资料说」是错的），也不强求固定开头
    if mode == "capability":
        for bad in ("没法联网", "不能联网", "无法联网", "不能上网", "没法上网",
                    "不能查网上", "无法搜索", "没有联网"):
            t = t.replace(bad, "能联网")
        if not any(w in t for w in ("能", "可以")):
            t = "能。我能帮你查这些。" + t
    return t


THINK_FORMAT = (
    "\n【输出格式（必须严格遵守）】\n"
    "【思考】先用一两句口语写下你对这句话的判断：他在问什么、你手上有什么材料、打算怎么答。"
    "这是给学生看的过程，别提「素材」「提示词」「系统」这些词。\n"
    "【答复】正式回复内容，严格遵守上面的说话规矩与长度。"
)


def split_thinking(text):
    """把模型输出拆成 (答复, 思考)。模型没按格式输出时思考为空，整段当答复。"""
    t = (text or "").strip()
    if "【答复】" in t:
        head, _, body = t.partition("【答复】")
        thinking = head
        if "【思考】" in thinking:
            thinking = thinking.partition("【思考】")[2]
        thinking = thinking.strip().strip("：:").strip()
        return body.strip(), thinking[:400]
    # 没有【答复】标记：如果整段就是一段思考没给答复，仍按答复处理（护栏兜底）
    return t, ""


def reply(text, mode="chat", brief="", materials="", ent=None, history=None,
          student_id=None, temperature=None, max_tokens=500):
    """生成一轮回复，返回 (答复, 思考)。失败抛 DeepSeekError，由调用方决定降级方式。"""
    sysmsg = build_system(text, mode, brief, materials, student_id) + THINK_FORMAT
    msgs = _hist(history) + [{"role": "user", "content": text}]
    # 对话类温度调高，避免每轮用同一句；事实类（nodata）压低，别跑偏
    temp = temperature if temperature is not None else (
        0.35 if mode == "nodata" else 0.85)
    out = chat(sysmsg, msgs, temperature=temp, max_tokens=max_tokens)
    answer, thinking = split_thinking(out)
    return _guard(answer, mode, temp), thinking


def reply_or(text, fallback, **kw):
    """调一次，失败重试一次，再失败就用固定兜底（保证永远有回应）。返回 (答复, 是否模型生成, 思考)。"""
    try:
        ans, thinking = reply(text, **kw)
        return ans, True, thinking
    except DeepSeekError:
        try:
            ans, thinking = reply(text, **kw)
            return ans, True, thinking
        except DeepSeekError:
            return fallback, False, ""


# ---------------------------------------------------------------- 素材拼装
def major_materials(major, ent=None, layer=None, limit=6):
    """把该专业库里的真实条目拼成素材，供模型组织语言（不许它自己编岗位名）。"""
    facts = kb.major_facts(major) if major else None
    if not facts:
        return ""
    lines = ["专业：%s" % major]
    if facts.get("colleges"):
        lines.append("所属学院：%s" % "、".join(facts["colleges"]))
    if facts.get("jobs"):
        rows = ["%s（%s）" % (g, (c or "")[:40]) for g, c in facts["jobs"] if c]
        if rows:
            lines.append("岗位群共 %d 条：%s" % (len(rows), "；".join(rows[:limit])))
    sem = (ent or {}).get("semester")
    courses = facts.get("courses") or {}
    if courses:
        use = sem if sem in courses else min(courses)
        rows = courses.get(use) or []
        # 条目形如 (课程名, 学分, 课时, 课程类别)；优先挑专业类的，别一上来念毛概体育
        prof = [r[0] for r in rows if len(r) > 3 and "专业" in (r[3] or "")]
        names = [r[0] for r in rows]
        pick = (prof or names)[:limit]
        lines.append("第 %s 学期课程 %d 门：%s" % (use, len(rows), "、".join(pick)))
    if facts.get("certs"):
        rows = ["%s（%s）" % (n, (i or "机构未标注")) for n, i, _l in facts["certs"]]
        lines.append("证书 %d 项：%s" % (len(rows), "；".join(rows[:limit])))
    if facts.get("paths"):
        rows = ["%s：%s" % (p, cov or "未标注") for p, cov, _n in facts["paths"]]
        lines.append("升学/就业路径 %d 条：%s" % (len(rows), "；".join(rows[:limit])))
    src = facts.get("source") or {}
    if isinstance(src, dict) and src.get("file"):
        lines.append("出处：%s（%s）" % (src["file"], src.get("effective_from") or "生效日期未标注"))
    elif src:
        lines.append("出处：%s" % src)
    return "\n".join(lines)


_TOOL_ABILITY = (
    "本系统实际具备的工具能力（问到时如实说有，不要说成没有；也不要夸大）：\n"
    "1) 联网检索：知识库没覆盖的问题，可以直接联网查公开网页（360/搜狗/必应三源，"
    "结果先过相关性质检）。联网答案下方会用小字标〔网络资料〕+ 来源站点，并说明"
    "「非本校知识库，仅供参考」；校内事实（学校规定、学费、办事流程）仍只认知识库，"
    "网络内容只作补充。\n"
    "2) 实时信息：当前日期时间、广州天气（可查实时与今明两日）。\n"
    "3) 文件：能读学生上传的 txt/md/csv/json/docx/xlsx/pdf 的内容并据此回答；"
    "能把回答存成 Word/文本文件导出。\n"
    "4) 语音：网页端支持语音输入（说话转文字）和朗读回答（点「朗读」按钮）。\n"
    "5) 记忆与提醒：跨会话记住专业/年级/目标/关注主题；每天最多 1 条主动提醒。\n"
    "做不到的（问到要如实说）：看不了图片内容（照片只能读尺寸）；不能替学生登录"
    "校内系统、查个人成绩或代报名；不保证录取和薪资；知识库和网上都没有的，直说没有。"
)


def capability_materials():
    """能力询问旁路的素材：可答范围 + 真实工具能力清单。

    只给可答范围时，模型被问「你会联网吗」会凭先验答「我不会」——能力清单必须显式给。
    """
    return _TOOL_ABILITY + "\n\n可答范围（原文）：" + (kb.capability_list() or "")


def capability_fallback():
    """模型不可用时的能力回答：把真实工具能力说清，不退回旧的「只答本校资料」。"""
    return ("我能帮你查本校的专业对应岗位、按学期排的任务、证书与升学路径、学校办事和生活问题，"
            "资料里没写的我直说没有。知识库没覆盖的，我可以联网查公开网页，"
            "答案下面会小字标注来源，并提醒那不是学校资料。"
            "另外能读你上传的 Word/Excel/PDF/文本，能把回答存成 Word；"
            "网页上可以说话输入、也可以点朗读听。想从哪开始？")
