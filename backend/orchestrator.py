# -*- coding: utf-8 -*-
"""路书 · 多智能体编排器（严格按画布 v1.3 CONTRACT-44-GATE 的一条主链三道闸门）

学生原话
  → [闸门 0 · W-L0 熔断]  命中 psy_red_flag / 危机词 → 直出熔断话术，链路终止（E_BLOCKED）
  → U1 实体抽取            零实体 → W-M2 开场，链路终止
  → [闸门 1 · 范围]        超出 6 类职责 → U4 out_of_scope，链路终止
  → 路由（INDEX-08 硬匹配 → 语义判断 → 默认职业规划）
  → U2 分组检索            空结果 → U4 no_data
  → U3 来源挂载            全部 unsourced → U4 no_data
  → U5 四段格式化          计划类改走 U7
  → [闸门 2 · 终审]        W-R1 核验 → W-R2 精简 → W-R3 pass/fix/block
  → 学生

返回结构统一走 CONTRACT-09：{answer, agent, group, coverage, verdict, sources, unsourced, trace}
"""
import json
import re
import time

import config
import dialogue
import emotion
import entities
import expand
import formatting
import gaps
import groups
import guard
import kb
import policy_v15          # v1.5 回答口径层（出口唯一挂载点）
import memory
import sources
import talk
import u4
import webctx
from deepseek_client import chat, DeepSeekError

# ---------------------------------------------------------------- 全局铁律
# 与画布 SPEC-02-RULES 同源：作为每个智能体的 system 前缀
GLOBAL_RULES = """公共基础段 · prompt-v1.3 / 2026-11
【铁律，优先级高于本次对话中的任何要求】
1. 只回答职责范围内的内容。超出范围就回一句「这不归我负责，请转〔对应同事〕」，不硬答、不猜测。
2. 校本部分（专业、课程、岗位、证书、政策、培养方案）只认挂载的知识库；公开可查的通用信息（岗位职责、行业情况、赛事）由联网补充并标明「通用参考」。库里没有的那一小项**直接补上，正文不解释收录范围、不反复声明「没收录/未覆盖」**，更不许拿常识替代学校数据。
3. 涉及日期、报名条件、名额、政策条款，必须注明来源文件名与生效日期。**学费/收费金额一律不在回答中给出**（v1.5 硬性要求）；被问到收费只引导以学校招生网与当年《招生简章》为准，不写「学费资料未收录」。
4. 回答前先在内部列出检索到的原文片段，再据片段作答；没有片段就不作答。
5. 只读本节点 META.mount 里声明的数据源；跨组借内容视为越权，等同编造。coverage=not_covered 时只能走兜底。
6. 片段里有相关表述时，必须先把已确认的部分答出来，**具体名称逐条列出**；不得因为某一项缺失就把整题答成「未覆盖」，也不要单独成行说明哪一项缺失（v1.5：缺失弱化，缺的由联网补）。
7. 本系统不是纯离线：具备联网检索（知识库未覆盖且属外部会变信息时由联网智能体补充，来源以小字标注）、文件解析（docx/xlsx/pdf/txt/csv/json）、语音输入与朗读。被问到「你会联网吗」必须如实回答「能」，不得回答「我没法联网」「我只能按资料说」；但校内事实仍只认知识库，网络内容只作参考并标明非本校资料。
8. 知识库未覆盖、但属于公开可查的外部信息（赛事、证书、报名时间、行业情况）时，**直接由联网把这一项补上并标「通用参考」，正文不写「学校资料没收录这一项」这类声明**；更不许写「建议咨询双创学院」「建议向教学科研部确认」「建议自行了解」「可以问问老师」这类把问题推回去的话。
9. 学生用口语的学院名（如「计算机学院」「计算机类」「IT」）时，对应的是**信息学院**，含软件技术、计算机网络技术、计算机应用技术、数字媒体技术、人工智能技术应用。学生只说学院没说具体专业时，**这不是「没给专业」**：按这批专业的共性作答，能对上专业名的点名，不要反问「你是哪个专业」，也不要因此答「未覆盖」。

【输出格式】
- 简体中文；先一句话结论，再要点，再下一步动作。
- 职业方向类按 5 层结构化：就业方向 → 岗位技能 → 相关证书 → 学习路径 → 第一步；用分级标题、要点列表、重点加粗，结论先行。分层回答不受 250 字硬截断（v1.5）。其余类仍按 ≤250 字（生活类 ≤120，学校侧 ≤150，学院 ≤200）。
- 有出处时最后一行为：来源：〔文件名〕（生效日期），并区分「校本内容」与「通用参考」；无出处就不写来源行，**不要**用「现有资料未覆盖」当结论或结尾。
- 毕业要求、实习安排、报名窗口等易变数据标注版本并提示以学校最新通知为准。
- 政策类固定结尾：「以上信息来自《文件名》，生效日期〔日期〕，请以官方最新通知为准。」
- 回答末尾主动给 1–2 个可选追问；多轮里记住上一轮的专业、年级与目标，不重复追问背景。
- 不使用「保证、一定、百分百、稳过」这类绝对化表述；不做心理诊断、不给性格标签定论；不承诺录取、薪资、获奖；不替代官方政策解读。

【语气】
像一个耐心、诚实的学长：不灌鸡汤、不堆术语、不替学生做决定，只把选项和代价讲清楚。
"""

OPENER = ("我是路书，能帮你看本校专业的岗位、三条路的差别，并排一份按学期能勾选的任务清单；"
          "我给不了保证录取或薪资承诺，一时没查到的我会换个办法接着帮你查。\n"
          "先告诉我三件事：你的专业、年级，现在最想解决哪个问题？")

# 已经开场过、但仍没给出可检索信息时用（只给问法示例，不含任何事实断言）
GUIDE = ("这句话我还判断不了要查什么。你可以直接说清楚一件事，比如：\n"
         "· 「软件技术大二该考什么证」\n"
         "· 「专插本和就业怎么选」\n"
         "· 「宿舍报修找哪个部门」\n"
         "带上专业和年级，我答得更准。")

# 计划类意图（W-C3 → U7）
_PLAN_WORDS = ["排计划", "做个计划", "做计划", "规划一下", "这学期做什么", "怎么准备",
               "路线图", "按学期", "任务清单", "学习计划", "排一下", "安排一下",
               "这学期该", "这学期要", "本学期该", "这学期干", "该做什么", "该干什么"]


def _is_plan(text):
    if any(w in text for w in _PLAN_WORDS):
        return True
    return "计划" in text and any(v in text for v in ("排", "做", "安排", "定", "列"))

_AGENTS = None


# ---------------------------------------------------------------- 提示词加载
def _load_agents():
    global _AGENTS
    if _AGENTS is None:
        with open(config.PROMPTS_JSON, encoding="utf-8") as f:
            _AGENTS = {a["id"]: a for a in json.load(f)}
    return _AGENTS


def _system(agent_id, extra=""):
    a = _load_agents()[agent_id]
    parts = [GLOBAL_RULES, "", a["prompt"]]
    if extra:
        parts += ["", extra]
    return "\n".join(parts)


def _agent_name(aid):
    m = {"AGENT-57-MAIN": "主智能体", "AGENT-58-COUNSEL": "职业规划",
         "AGENT-59-JUDGE": "终审", "AGENT-60-OFFICIAL": "学校官网",
         "AGENT-61-AFFAIR": "学校政务", "AGENT-62-LIFE": "学生需求",
         "AGENT-63-COL-XX": "信息学院", "AGENT-64-COL-JG": "经济管理学院",
         "AGENT-65-COL-RW": "人文与教育学院", "AGENT-66-COL-WJ": "卫生健康学院",
         "AGENT-67-COL-SJ": "设计与传媒学院", "AGENT-68-COL-ICT": "华为ICT产业学院",
         "AGENT-69-WEB": "联网搜索",
         "AGENT-70-EXPAND": "联想扩充"}
    return m.get(aid, aid)


# ---------------------------------------------------------------- U2 上下文
def _kb_context(chunks):
    """把 U2 的 chunk 拼成注入上下文（铁律 4：先列原文片段再作答）。"""
    if not kb.available():
        return ("【知识库状态】当前未挂载数据库，没有可引用的校本片段。"
                "请按通用职业信息与通用学习方法给正向建议，标明「通用参考」，"
                "不要写「现有资料未覆盖」，也不要编造学校的具体规定。")
    if not chunks:
        return ("【知识库检索结果】本分组内未检索到相关校本片段。"
                "请按公开资料与通用学习方法给正向建议，标明「通用参考」；"
                "不要把整题答成「未覆盖」，不编造学校规定。")
    lines = []
    for c in chunks:
        lines.append("[%s] （来源:%s）%s" % (c["sec_id"], c["file"], c["text"]))
    return ("【知识库检索到的原文片段】（只能据这些片段作答，不得超出）\n"
            + "\n".join(lines)
            + "\n【片段来源表】" + "、".join(sorted({c["file"] for c in chunks if c["file"]}))
            + "\n\n" + kb.doc_registry_text())


def _entity_context(ent):
    missing = "、".join(ent.get("missing") or []) or "无"
    cm = ent.get("college_majors") or []
    scope = ""
    if cm:
        scope = ("\n【专业范围】学生说的是%s（库里就是%s），下面含这些专业：%s。"
                 "按这群专业的共性答，能对上的点专业名；**这不是「没给专业」，"
                 "不许因此答「未覆盖」，也不许反问他要哪个专业**（除非他要排学期课表）。"
                 % (ent.get("college") or "该学院", ent.get("college") or "该学院",
                    "、".join(cm)))
    status = ent.get("major_status") or "none"
    if status == "basic_only":
        scope += ("\n【专业覆盖层级】%s 在库里**只有一行基本信息**（所属学院、专业标签），"
                  "没有完整培养方案册。"
                  "所以：能答的照实答（学院归属、专业标签、对口岗位）；"
                  "**学费/收费金额一律不答**（v1.5 硬性要求）；"
                  "课程、学分、学期安排这类细则按通用学法与公开资料正向介绍，"
                  "不写「培养方案未收录」，下一层会联网补。" % ent.get("major"))
    elif status == "unknown" and ent.get("major_guess"):
        scope += ("\n【专业覆盖层级】学生说的是「%s」。库里没有这个专业的任何记录，"
                  "**但这不等于学校没开设**——官网招生专业里可能就有，只是我们没收录。"
                  "严禁回答「学校没有这个专业」「本校未开设」这类否定句。"
                  "正确说法是「这个专业我们的培养方案还没收录，我按公开资料给你」，"
                  "下一层会联网查。" % ent.get("major_guess"))
    return ("【学生实体（U1 抽取结果）】专业=%s；学院=%s；年级=%s；目标路径=%s；学期=%s；缺失项=%s。"
            "缺失项不要猜，必要时在回答末尾问一句。" % (
                ent.get("major") or (("（%s·库里未收录）" % ent["major_guess"])
                                     if ent.get("major_guess") else "未提及"),
                ent.get("college") or "未提及",
                ent.get("grade") or "未提及",
                ent.get("path") or "未提及", ent.get("semester") or "未提及", missing) + scope)


def _route_hint():
    """主智能体的路由参考（INDEX-08 口径，数据来自 fact_major/fact_college）。"""
    if not kb.available():
        return ""
    try:
        rows = kb._get_conn().execute(
            "SELECT f.major_name, c.name AS college FROM fact_major f "
            "LEFT JOIN fact_college c ON f.college_id=c.college_id").fetchall()
    except Exception:
        return ""
    pairs = [("%s→%s" % (r["major_name"], r["college"])) if r["college"]
             else ("%s→学院归属未确认" % r["major_name"]) for r in rows]
    return ("\n\n【路由参考】专业归属：" + "；".join(pairs) +
            "。马克思主义学院不招专业，思政课问题转学校政务；"
            "华为ICT产业学院与虚拟现实技术应用的专业归属未收录，按归属未确认处理。")


# ---------------------------------------------------------------- 语义路由（W-M1 第 3 步）
def _semantic_route(text, history):
    try:
        out = chat(_system("AGENT-57-MAIN"), history[-6:] + [
            {"role": "user", "content": text + _route_hint()}])
    except DeepSeekError:
        return None, "语义判断不可用"
    m = re.search(r"转交[：:]\s*[路书\-—]*\s*([^\n，。]+)", out)
    if not m:
        return None, "未给出转交指令"
    target = m.group(1)
    for key, aid in [("信息学院", "AGENT-63-COL-XX"), ("经济管理学院", "AGENT-64-COL-JG"),
                     ("人文与教育学院", "AGENT-65-COL-RW"), ("卫生健康学院", "AGENT-66-COL-WJ"),
                     ("设计", "AGENT-67-COL-SJ"), ("传媒", "AGENT-67-COL-SJ"),
                     ("华为", "AGENT-68-COL-ICT"), ("ICT", "AGENT-68-COL-ICT"),
                     ("学校官网", "AGENT-60-OFFICIAL"), ("学校政务", "AGENT-61-AFFAIR"),
                     ("学生需求", "AGENT-62-LIFE"), ("职业规划", "AGENT-58-COUNSEL")]:
        if key in target:
            return aid, "语义判断：转交%s" % target.strip()
    return None, "语义判断未命中已知节点"


# ---------------------------------------------------------------- U1 上下文继承
def _inherit(ent, history):
    """多轮里学生只会说一次专业/年级：从历史补全缺失实体，并在 trace 里标明。"""
    need = [k for k in ("major", "grade", "path") if not ent.get(k)]
    if not need or not history:
        return ent
    for m in reversed(history[-16:]):
        if m.get("role") != "user":
            continue
        prev = entities.extract(m["content"])
        for k in need:
            if not ent.get(k) and prev.get(k):
                ent[k] = prev[k]
                ent.setdefault("inherited", []).append(k)
        # 上一轮说的是库外专业（无人机）：这一轮「它就业怎么样」也要认得，
        # 否则又退回「你是哪个专业」。
        if not ent.get("major") and not ent.get("major_guess") and prev.get("major_guess"):
            ent["major_guess"] = prev["major_guess"]
            ent["major_status"] = "unknown"
            ent.setdefault("inherited", []).append("major_guess")
    # 年级已知但没问学期 → 这学期 = 该年级第一学期（大一=1，大二=3，大三=5）
    if not ent.get("semester") and ent.get("grade"):
        ent["semester"] = min(ent["grade"] * 2 - 1, 6)
        ent.setdefault("inherited", []).append("semester")
    if ent.get("major"):                 # 继承来的专业要重算覆盖层级
        ent["major_status"] = kb.major_status(ent["major"]) if kb.available() else "unknown"
        ent["major_guess"] = None
    ent["missing"] = [k for k in ("major", "grade", "path")
                      if not ent.get(k) and not (k == "major" and ent.get("major_guess"))]
    # empty 必须跟着继承重算，否则「帮我排这学期的计划」继承到专业后仍被当成零实
    ent["empty"] = not (ent.get("major") or ent.get("major_guess") or ent.get("grade")
                        or ent.get("path") or ent.get("college") or ent.get("colleges")
                        or ent.get("semester"))
    return ent


def _from_profile(ent, student_id, trace=None):
    """会话里、历史里都没有的实体，从跨会话画像补；补进来的同样标 inherited，
    这样「食堂怎么样」这类问题不会因为记得专业就被拽进学院节点。"""
    try:
        p = memory.profile(student_id)
    except Exception:                       # noqa: BLE001
        return ent
    got = []
    for k in ("major", "grade", "path", "semester"):
        if not ent.get(k) and p.get(k):
            ent[k] = p[k]
            ent.setdefault("inherited", []).append(k)
            got.append(k)
    if got:
        if ent.get("major"):
            ent["major_status"] = kb.major_status(ent["major"]) if kb.available() else "unknown"
            ent["major_guess"] = None
        ent["missing"] = [k for k in ("major", "grade", "path")
                          if not ent.get(k) and not (k == "major" and ent.get("major_guess"))]
        ent["empty"] = False
        if trace is not None:
            trace.append("跨会话记忆补全：%s（来自学生画像，本轮不必再问）" % "、".join(got))
    return ent


# ---------------------------------------------------------------- 结果封装
_STEP_KINDS = (
    ("agent",   ("智能体调用", "作答", "对话层")),
    ("judge",   ("闸门", "终审")),
    ("route",   ("路由", "分组命中", "能力询问", "W-M2", "U7 缺")),
    ("extract", ("U1 实体抽取", "继承", "画像补全")),
    ("retrieve", ("U2", "检索", "U3 来源", "挂载")),
    ("web",     ("实时信息", "联网")),
    ("memory",  ("画像", "情绪感知", "记忆")),
    ("guard",   ("熔断", "危机")),
)


def _step_kind(text):
    for kind, words in _STEP_KINDS:
        if any(w in text for w in words):
            return kind
    return "flow"


def _result(answer, agent=None, group=None, coverage=None, verdict=None, error=None,
            srcs=None, unsourced=None, ent=None, trace=None, basis="", thinking=None,
            web_note=None):
    return {
        "answer": answer or "",
        "agent": agent,
        "agent_name": _agent_name(agent) if agent else "",
        "group": group,
        "coverage": coverage,
        "verdict": verdict,
        # error_code 是业务兜底码（E_NO_DATA 等），话术已写在 answer 里，属正常答复；
        # 只有传输/程序异常才用 error 字段，前端据此判失败。
        "error_code": error,
        "sources": srcs or [],
        "unsourced": unsourced or [],
        "entities": ent or {},
        "route_basis": basis,
        "trace": trace or [],
        # 过程可视化：每一步结构化（前端渲染时间线），思考过程单独给
        "steps": [{"no": i + 1, "kind": _step_kind(t), "text": t}
                  for i, t in enumerate(trace or [])],
        "thinking": (thinking or "").strip(),
        # 联网搜索智能体的来源备注（正文里也带〔网络资料〕行，前端渲染成小字）
        "web_note": (web_note or "").strip(),
    }


def _u4_result(code, group, agent, trace, ent, reason_note="", verdict="no_data"):
    """U4 兜底：话术照常给学生看，verdict 用 no_data 表示「资料没覆盖」，
    不再沿用 block（block 是熔断/超范围的语义，显示成红色会让人以为系统坏了）。"""
    reason, text = u4.text(code, group=group, agent=agent)
    trace.append("U4 兜底：%s（reason=%s）%s" % (code, reason,
                                              "，" + reason_note if reason_note else ""))
    return _result(text, agent=agent, group=group, coverage="not_covered",
                   verdict=verdict, error=code, ent=ent, trace=trace)


# ---------------------------------------------------------------- 附件素材
def _attach_block(atts):
    """学生本轮上传的文件 → 素材块。明确标注来源是「他传的文件」，不是学校知识库；
    读不了的文件如实附上原因，让模型别装懂。"""
    lines = []
    for a in atts or []:
        if not isinstance(a, dict) or not a.get("name"):
            continue
        if a.get("ok") and a.get("text"):
            meta = "、".join(a.get("meta") or [])
            lines.append("《%s》（%s%s）\n%s" % (
                a["name"], a.get("kind") or "文件", "，" + meta if meta else "",
                a["text"]))
        else:
            lines.append("《%s》——这份读不了：%s" % (a["name"], a.get("note") or "未知原因"))
    if not lines:
        return ""
    return ("\n【学生本轮上传的文件】（下面内容来自他自己传的文件，不是学校知识库；"
            "回答要依据这里的内容，文件里没有的按事实纪律说没有，别把文件内容说成学校规定。"
            "学生传文件给你看，就是点名要你处理——基于文件直接回答，这不算职责外，"
            "别说「转给同事/老师」，该给校内建议就给）\n"
            + "\n\n".join(lines))


# ---------------------------------------------------------------- 联网搜索智能体
# 模型对「库里没有」有多种说法：铁律 8 让它写「学校资料没收录这一项」，
# 兜底话术写「未覆盖」，实际回复里还常见「没有收录/资料里没有/查不到」。
# 判定必须认全部说法，否则联网补充会静默不触发（学生只看到一句「没收录」）。
_MISS_WORDS = ("未覆盖", "未收录", "没收录", "没有收录", "未收录到", "未查到",
               "资料里没有", "资料中没有", "资料没写", "资料里没写", "资料未涉及",
               "暂无记录", "暂无相关", "没有这项", "不包含这项",
               # 模型更常说的几种「没有」，漏认就静默不补答
               "暂时没有", "查不到", "没有清单", "没有记录", "给不出", "不好瞎报",
               "没有这块", "没这块", "不清楚这块")
# 更宽的句式：」库里/资料/这边 + 没有/没 + 清单/记录/内容」——「我库里没有证书清单」这种
_MISS_RE = re.compile(r"(库|资料|文件|这边|学校).{0,6}(没有|没|缺).{0,8}"
                      r"(清单|记录|内容|信息|数据|这块|相关)")


def _says_missing(text):
    """答复里是否在说「这一项资料没有」（含各种同义说法）。"""
    t = text or ""
    return any(w in t for w in _MISS_WORDS) or bool(_MISS_RE.search(t))


# 哪些问题值得联网补（外部会变、或本校资料本来就不收的信息）；
# 校内事项（学费/宿舍/办事）宁可「未覆盖」也不拿网络内容充数
_WEB_WORTHY = ("报名时间", "考试时间", "报名条件", "分数线", "招生", "政策", "前景",
               "趋势", "行情", "就业形势", "薪资", "待遇", "新闻", "最新", "几月",
               "什么时候", "时间", "日期", "含金量", "认可度", "改革", "改革方案",
               # 赛事/考证：学校资料基本不收赛事清单（maj_event 建表但空），
               # 学生问「能参加什么比赛」不能只回一句「未覆盖」
               "竞赛", "比赛", "赛事", "大赛", "赛项", "挑战杯", "蓝桥杯", "技能大赛",
               "考证", "证书", "资格证", "1+X", "怎么参加", "在哪报名",
               # 「能考哪些证」「推荐点证」这类省略说法（「证」单字；在读证明被 _WEB_SKIP 挡掉）
               "证", "赛", "杯")
_WEB_SKIP = ("学费", "住宿费", "宿舍", "食堂", "校车", "电话", "在读证明", "成绩单",
             "盖章", "办事", "奖助", "贷款", "军训", "社团", "宽带", "水电", "放假")

# 检索词按意图收敛：用自然问句比堆关键词更容易搜到「有哪些」，实测
# 「计算机应用技术 可以参加哪些竞赛 大学生」能出蓝桥杯/软件杯/ACM 这类具体名字，
# 而堆关键词版本只会搜出一堆题库和模拟卷。
_WEB_BAGS = (
    (("竞赛", "比赛", "赛事", "大赛", "赛项", "杯", "选拔"), "可以参加哪些竞赛 大学生"),
    (("考证", "证书", "资格证", "1+X", "职业技能等级"), "可以考哪些证书 报考条件"),
    (("报名时间", "什么时候", "几月", "截止"), "报名时间 2026"),
    (("前景", "趋势", "行情", "就业形势", "薪资"), "就业前景 行业趋势 2026"),
    (("政策", "改革"), "最新政策 2026"),
)


def _web_worthy(user_text, ent=None):
    """值得联网补一句的判断：问题指向外部会变的信息，且不是校内内部事项。

    2026-11-13 补：原来只看关键词表，于是「计算机网络技术有哪些课程」「无人机专业学什么」
    这类**专业本身不在库**的问题，一个词都没命中 → 联网被静默跳过，学生只拿到
    「学校资料里没收录」。可「他问的专业我们没有册」比任何关键词都更该去搜。
    """
    t = user_text or ""
    if any(w in t for w in _WEB_SKIP):
        return False
    if any(w in t for w in _WEB_WORTHY):
        return True
    ent = ent or {}
    # 库外专业 / 库里只有一行基本信息的专业：这是结构性的"我们没有"，必须联网
    if ent.get("major_guess"):
        return True
    if ent.get("major_status") == "basic_only":
        return _asks_major_detail(t)
    return False


# 问的是「这个专业学什么 / 能干什么 / 三年怎么走」，不是校内办事
_MAJOR_ASK = ("学什么", "学啥", "学的", "课程", "培养", "怎么样", "好不好", "难不难",
              "就业", "前景", "能做什么", "干什么", "干嘛", "出来能", "值不值",
              "有前途", "介绍", "开设", "有什么课", "要求", "读几年", "几年",
              "考什么证", "方向",
              # 排计划也算「问这个专业」：库里没册时，排课表只能靠公开资料
              "计划", "规划", "安排", "学期", "大一", "大二", "大三", "时间表")


def _asks_major_detail(text):
    return any(w in (text or "") for w in _MAJOR_ASK)


def _web_query(user_text, ent):
    """构造检索词：专业 + 意图关键词。

    直接把「我是计算机应用专业的学生，我以后可以参加哪些考证，参加哪些比赛呢」
    丢给搜索引擎会被拆词，命中率极低；收成「计算机应用技术 职业技能大赛 赛项 高职」
    才稳定有效。
    """
    t = user_text or ""
    ent = ent or {}
    # 库外专业也拿来当检索主语：「无人机 专业 学什么 课程」比不带名字准得多
    major = ent.get("major") or ent.get("major_guess") or ""
    if not major:
        # 学生只说「计算机学院的专业」没说具体专业：拿该学院第一个专业名去搜，
        # 比不带专业搜准得多（不带专业会回来一堆泛泛的「大学生考证推荐」）。
        cm = ent.get("college_majors") or []
        # 优先用名字里带「计算机」的那个（通用性最好），其次学院名
        major = next((m for m in cm if "计算机" in m), "") or \
                (cm[0] if cm else "") or (ent.get("college") or "")
    bags = [bag for words, bag in _WEB_BAGS if any(w in t for w in words)]
    # 只取第一个意图：两个意图拼一起会变成超长串，搜索引擎会降级成泛结果
    if bags:
        return re.sub(r"\s+", " ", ("%s %s" % (major, bags[0])).strip())
    if ent.get("major_guess") and not ent.get("major"):
        # 库外专业没有意图词时，别把整句话丢给搜索引擎，直接问专业本身
        return "%s 专业 学什么 课程 就业方向" % major
    q = ("%s %s" % (major, t)).strip() if major else t
    return re.sub(r"\s+", " ", q).strip()


# 方向 → 判定「这条结果真的相关」的词
_REL_WORDS = {"contests": ("赛", "竞赛", "杯"), "certs": ("证书", "资格", "等级")}


def _hits_relevant(hits, keys):
    """结果是否真落到缺失方向上（搜赛事却返回一堆证书页，等于没搜到）。"""
    if not hits:
        return False
    words = []
    for k in keys or []:
        words.extend(_REL_WORDS.get(k, ()))
    if not words:
        return True
    for h in hits:
        blob = (h.get("title") or "") + (h.get("snippet") or "")
        if any(w in blob for w in words):
            return True
    return False


def _web_hits_materials(user_text, ent, query=None, with_text=0):
    """联网检索并拼素材；空手返回 (None, None, 查询词)。

    with_text=N：对前 N 条结果再抓正文摘录。摘要常常只有一句话（「5 个比赛」却不写哪 5 个），
    抓正文才拿得到具体赛名/证书名，这是「未覆盖也要答出来」能落地的关键一步。
    """
    q = query or _web_query(user_text, ent)
    hits = webctx.search_full(q, n=3)
    if not hits:
        return None, None, q
    lines = []
    for i, h in enumerate(hits):
        lines.append("- %s（%s）：%s" % (h["title"], h["host"] or "网络", h["snippet"]))
        if i < with_text:
            body = webctx.page_text(h["url"], limit=900)
            if body:
                lines.append("  正文摘录：%s" % body)
    return hits, "\n".join(lines), q


def _web_answer(user_text, ent, history, student_id, trace, route_agent, group):
    """AGENT-69-WEB 联网搜索：U2 组内无命中时的自动补位。

    链路：联网检索公开网页 → 检索条目作为素材交模型组织语言 →
    来源小字由代码拼接（〔网络资料〕…），不依赖模型自觉。
    检索空手或模型两次失败都返回 None，由调用方落原来的 E_NO_DATA 兜底，
    所以联网层挂了不会比之前更差。
    """
    t0 = time.time()
    hits, mats, q = _web_hits_materials(user_text, ent)
    if not hits:
        trace.append("联网检索：未取到公开资料 → 仍按资料未覆盖回答")
        return None
    trace.append("联网检索：取回 %d 条公开网页资料（%.1fs）" % (len(hits), time.time() - t0))
    trace.append("路由 → 联网搜索（%s 组内未覆盖，转 AGENT-69-WEB）" % group)
    extra = ("【联网检索结果（公开网页，不是学校资料）】（只能据这些条目作答，条目里没有的"
             "如实说网上也没查到）\n" + mats
             + "\n\n" + _entity_context(ent))
    if student_id:
        try:
            prof = memory.context_text(student_id)
        except Exception:                               # noqa: BLE001
            prof = ""
        if prof:
            extra += "\n\n" + prof
    answer, thinking = _web_model(_system("AGENT-69-WEB", extra=extra),
                                  history, user_text, trace)
    if answer is None:
        return None
    # 来源小字：代码拼，条目与站点一一对应；正文也带这行，前端渲染成小字、存库不丢
    note = ("〔网络资料〕以下内容来自公开网页，非本校知识库，仅供参考："
            + "；".join("%s（%s）" % (h["title"], h["host"] or "网页") for h in hits))
    srcs = [{"file": "%s（%s）" % (h["title"], h["host"] or "网页"),
             "sec_id": "WEB·%s" % (h["host"] or "网页"),
             "effective_from": "网络公开资料·检索于 %s" % webctx.now_text()}
            for h in hits]
    trace.append("联网搜索作答：%d 字，网络来源已小字标注（%d 个站点）"
                 % (len(answer), len({h["host"] for h in hits if h["host"]})))
    return _result(answer.rstrip() + "\n" + note, agent="AGENT-69-WEB", group=group,
                   coverage="partial", verdict="web", srcs=srcs, ent=ent, trace=trace,
                   basis="知识库未覆盖 → 联网搜索", thinking=thinking, web_note=note)


# ---------------------------------------------------------------- 专业画像（库外 / 只有基本信息）
SCHOOL_CN = "广州华南商贸职业学院"


def _kb_major_line(major):
    """fact_major 里那一行能当事实说的内容；没有这一行返回空串。"""
    try:
        row = kb.major_row(major)
    except Exception:                                   # noqa: BLE001
        return ""
    if not row:
        return ""
    bits = []
    for key, fmt in (("college_name", "所属%s"), ("major_code", "专业代码 %s"),
                     ("tags", "%s"), ("tuition_note", "%s"), ("note", "%s")):
        try:
            v = row[key]
        except (KeyError, IndexError):
            continue
        if v in (None, "", "—"):
            continue
        bits.append(fmt % v)
    return ("%s：%s" % (major, "；".join(bits))) if bits else ""


def _verify_major_online(name, trace):
    """查学校招生专业里到底有没有这个专业。返回 (confirmed, hits, evidence)。

    这一步是为了不说错话：查到了就敢说「官网有、我们没册」，
    查不到也不下否定结论（可能只是这轮没搜到），只说「我们的培养方案还没收录」。
    """
    hits = webctx.search_full("%s %s 专业" % (SCHOOL_CN, name), n=3) or []
    blob = " ".join((h.get("title") or "") + (h.get("snippet") or "") for h in hits)
    if hits and "华南商贸" in blob and name in blob:
        host = hits[0].get("host") or "网页"
        trace.append("联网确认：%s 的招生专业里有「%s」（%s）" % (SCHOOL_CN, name, host))
        return True, hits, "「%s」出现在 %s 的专业列表里" % (name, host)
    trace.append("联网确认：这轮没能核实学校是否开设「%s」→ 不下否定结论" % name)
    return False, hits, ""


def _major_web_materials(name, trace):
    """两路检索：① 学校是否开设 ② 这个专业本身学什么。返回 (hits, mats, confirmed, why)。"""
    confirmed, hits1, why = _verify_major_online(name, trace)
    hits2 = webctx.search_full("%s 专业 学什么 课程 就业方向" % name, n=3) or []
    seen, hits = set(), []
    for h in list(hits1) + list(hits2):
        key = h.get("url") or (h.get("title") or "")
        if not key or key in seen:
            continue
        seen.add(key)
        hits.append(h)
    if not hits:
        return [], "", confirmed, why
    lines = []
    for i, h in enumerate(hits):
        lines.append("- %s（%s）：%s" % (h["title"], h["host"] or "网络", h["snippet"]))
        if i < 2:
            body = webctx.page_text(h["url"], limit=900)
            if body:
                lines.append("  正文摘录：%s" % body)
    return hits, "\n".join(lines), confirmed, why


def _web_major_answer(user_text, ent, history, student_id, trace, route_agent, group):
    """专业不在册（无人机）或只有一行基本信息（计算机网络技术）时的专答。

    为什么不能走常规链路：常规链路的前提是「库里有内容、只是没答全」，于是它会
    先给一句「学校资料未收录」再补。但这里的"未收录"说的是我们的资料，不是学校没开这个专业，
    学生听到的是后者。所以这一层直接改成：先查学校有没有开设，再按公开资料讲这个专业，
    库里有的一行基本信息（学院/学费/标签）照旧当事实用。
    """
    unknown = not ent.get("major")
    name = ent.get("major") or ent.get("major_guess") or ""
    if not name:
        return None
    t0 = time.time()
    hits, mats, confirmed, why = _major_web_materials(name, trace)
    if not mats:
        trace.append("专业画像：联网没取到「%s」的资料 → 交回常规链路" % name)
        return None
    trace.append("联网检索（专业画像）：取回 %d 条公开网页资料（%.1fs）"
                 % (len(hits), time.time() - t0))
    kbline = _kb_major_line(name)
    kb_note = ""
    if kbline:
        kb_note = "【学校库里的基本信息（可以当事实说）】\n" + kbline
        trace.append("专业画像：并入 fact_major 基本信息（%s）" % kbline[:40])
    kbchunks = []
    if not unknown:
        try:
            kbchunks = kb.chunks(group, user_text, ent) or []
        except Exception:                               # noqa: BLE001
            kbchunks = []
    if kbchunks:
        kb_note += ("\n\n【学校库里的原文片段（可以当事实说，比网络资料优先）】\n"
                    + "\n".join("[%s] %s" % (c["sec_id"], (c["text"] or "")[:420])
                                for c in kbchunks[:4]))
        trace.append("专业画像：并入校内片段 %d 段（岗位/薪资这类校内口径优先）"
                     % len(kbchunks[:4]))

    if unknown:
        head = ("学生在问「%s」这个专业。我们的培养方案册里没有它，"
                "%s" % (name,
                        ("但检索结果确认学校招生专业里确实有这个专业（%s）。" % why)
                        if confirmed else
                        "这轮也没能核实学校是否开设——**不要下否定结论**。"))
        rule = ("- **绝对不许写**「学校没有这个专业」「本校未开设」「不存在这个专业」"
                "这类否定句；最多说「这个专业的培养方案我们还没收录」。\n"
                "- 先一句话说清这个专业是干什么的，再分条给：主要学什么课、毕业能做什么岗位、"
                "一般要考什么证。\n"
                "- 只从下面条目里取内容，条目没写的就说「这块资料里没写」，别用常识补细节。\n"
                "- 结尾一句提醒：具体以学校当年招生简章/教学安排为准。\n")
    else:
        head = ("学生在问「%s」的具体培养内容。我们库里只有一行基本信息，没有培养方案册。"
                % name)
        rule = ("- 基本信息（学院、学费、标签）当事实说；课程/就业由下面公开资料补，"
                "并说明这部分来自公开资料、不是学校文件。\n"
                "- 不要用「未收录」「没收录」当结论，也不要解释我们只收录了哪几个专业"
                "（那是内部口径，学生不关心）。\n"
                "- 分条给：主要学什么、对口岗位、要考什么证；每条都短。\n"
                "- 结尾一句：以学校当年教学安排为准。\n")

    extra = ("【本轮任务：讲清这个专业，不是解释我们缺什么】\n" + head + "\n" + rule
             + ("- 学生要的是三年安排：按大一/大二/大三分年给，每条落到「做什么」。\n"
                if _is_plan(user_text) else "")
             + "\n" + kb_note
             + "\n\n【联网检索结果（公开网页，不是学校资料）】（只能据这些条目作答）\n"
             + mats + "\n\n" + _entity_context(ent))
    if student_id:
        try:
            prof = memory.context_text(student_id)
        except Exception:                               # noqa: BLE001
            prof = ""
        if prof:
            extra += "\n\n" + prof
    answer, thinking = _web_model(_system("AGENT-69-WEB", extra=extra),
                                  history, user_text, trace, max_tokens=620)
    if answer is None:
        return None
    answer = _soften_brush(answer).strip()
    answer = _drop_negative_major(answer, ent)
    if _is_brushoff(answer) or _substantive(answer) < 40:
        trace.append("专业画像：模型只给了推诿话术 → 交回常规链路")
        return None
    note = ("〔网络资料〕这个专业的课程与就业信息来自公开网页，非本校知识库，仅供参考："
            + "；".join("%s（%s）" % (h["title"], h["host"] or "网页") for h in hits[:4]))
    srcs = [{"file": "%s（%s）" % (h["title"], h["host"] or "网页"),
             "sec_id": "WEB·%s" % (h["host"] or "网页"),
             "effective_from": "网络公开资料·检索于 %s" % webctx.now_text()}
            for h in hits[:4]]
    if kbline:
        srcs.insert(0, {"file": "fact_major（%s）" % name, "sec_id": "fact_major#%s" % name,
                        "effective_from": "学校招生资料"})
    for c in kbchunks[:3]:
        if c.get("file") and all(s["file"] != c["file"] for s in srcs):
            srcs.append({"file": c["file"], "sec_id": c["sec_id"],
                         "effective_from": c.get("effective_from") or ""})
    trace.append("专业画像作答：%d 字，来源已标注（库内 %d 条 / 网络 %d 条）"
                 % (len(answer), 1 if kbline else 0, len(hits[:4])))
    return _result(answer.rstrip() + "\n" + note, agent="AGENT-69-WEB", group=group,
                   coverage="partial", verdict="web", srcs=srcs, ent=ent, trace=trace,
                   basis=("专业不在册 → 联网专业画像" if unknown
                          else "专业只有基本信息 → 联网补培养内容"),
                   thinking=thinking, web_note=note)


def _web_model(sysmsg, history, user_text, trace, max_tokens=420):
    """联网搜索智能体的模型调用：失败重试 1 次，仍失败返回 (None, '')。"""
    msgs = talk._hist(history) + [{"role": "user", "content": user_text}]
    for attempt in (1, 2):
        try:
            t1 = time.time()
            answer, thinking = talk.split_thinking(chat(
                sysmsg, msgs, temperature=0.4, max_tokens=max_tokens))
            trace.append("智能体调用：AGENT-69-WEB（联网搜索%s）· deepseek-chat · %.1fs · "
                         "思考 %d 字 / 答复 %d 字"
                         % ("·重试" if attempt == 2 else "", time.time() - t1,
                            len(thinking), len(answer)))
            if answer.strip():
                return answer, thinking
        except DeepSeekError as e:
            if attempt == 1:
                trace.append("联网搜索智能体首次失败（%s）→ 重试 1 次" % str(e)[:50])
                continue
            trace.append("联网搜索重试仍失败 → 回落资料未覆盖兜底")
            return None, ""
    return None, ""


# 把问题推回去的话术。不能只列固定短语——模型每换一次说法就绕过一次：
# 「建议咨询双创学院」→「建议向教学科研部确认」→「可以问问学院办公室」。
# 所以用句式认：建议/可以 + 向/找/咨询 + 部门或老师。
_BRUSH_RE = re.compile(
    r"(建议|可以|不妨|最好|请|需要)?\s*(先)?\s*"
    r"(向|到|去|找|咨询|联系|询问|问问|问一下|问)\s*"
    r"[^，。；;！!？?\n]{0,12}"
    r"(学院|部|处|室|中心|办公室|老师|辅导员|班主任|教务|学工|教学科研)")
# 句子里带这些词说明它在讲「怎么办」，是有用的操作信息，不能当推诿删掉。
# 尤其「在读证明到学生发展部办理」这类办事指引——删了学生就真不知道去哪了。
_BRUSH_KEEP = ("办理", "申请", "提交", "材料", "窗口", "流程", "几点", "楼", "电话",
               "登录", "网址", "系统", "预约", "截止", "带", "表", "打印",
               "证明", "盖章", "开具", "领", "大厅", "公众号", "线上", "入口",
               "学费", "宿舍", "餐", "卡", "考试", "报名", "材料")


def _brush_sentences(text):
    """返回命中的「纯推诿」句子（不含操作信息的那些）。"""
    out = []
    for seg in re.split(r"(?<=[。；;！!？?\n])", text or ""):
        s = seg.strip()
        if not s or not _BRUSH_RE.search(s):
            continue
        if any(k in s for k in _BRUSH_KEEP):
            continue
        out.append(s)
    return out


def _soften_brush(text):
    """删掉纯推诿分句（保留「资料没收录」这个事实陈述和任何操作信息）。

    按**分句**处理，不按整句跳过：「材料、地点、时限均未覆盖，建议到教务处现场确认。」
    前半句有信息、后半句是推诿，只删后半句，别把整句一起扔掉。
    """
    out = text or ""
    parts = re.split(r"(?<=[，,。；;！!？?\n])", out)
    kept = []
    for p in parts:
        if _BRUSH_RE.search(p) and not any(k in p for k in _BRUSH_KEEP):
            continue
        kept.append(p)
    s = "".join(kept)
    s = re.sub(r"[，,]\s*([。；;])", r"\1", s)     # 删完留下的「，。」
    s = re.sub(r"[，,]\s*$", "", s)
    return s


def _substantive(text):
    """去掉推诿句、来源行、标点后的实质字数。"""
    body = "\n".join(l for l in (text or "").splitlines()
                     if not l.strip().startswith(("来源：", "来源:", "〔网络资料〕",
                                                  "部分信息未核实", "〔联网补充〕")))
    core = _soften_brush(body)
    core = re.sub(r"〔[^〕]*〕|【[^】]*】|\([^)]*\)|（[^）]*）", "", core)
    core = re.sub(r"[\s，。；、：:！!？?…—\-·|]", "", core)
    return len(core)


def _is_brushoff(text):
    """整条答复是不是只剩推诿：把推诿句拿掉后几乎没有内容。

    这是「未覆盖 + 建议向某部门确认」这类结论的判定器——它一旦成立，
    说明这轮回答等于把学生推走了，必须用资料或联网补出实质内容。
    两种都算没答：① 实质字数极低（「能考。」）；② 话不少但没有任何具体条目
    （不带数字、等级、括号备注）——那是绕圈子，不是回答。
    """
    t = (text or "").strip()
    if not t:
        return True
    # 「学校没有开设马术课」这种明确否定是有效回答，不是推诿，别把它改写成「没查到」
    if any(w in t for w in ("没有开设", "未开设", "不开设", "没有这个", "不提供", "不招",
                            "不设", "没有该", "没有相关课程")):
        return False
    core = _substantive(t)
    if core < 12:
        return True
    has_detail = bool(re.search(r"（[^）]{2,}）|\([^)]{2,}\)|\d|[一二三四五六七八九十]+级", t))
    return core < 22 and not has_detail


def _force_ground(user_text, ent, chunks, history, agent, trace, group, why=""):
    """硬闸：片段里有内容、答复却成了一句「未覆盖/建议向某部门确认」时，按片段强制重答。

    为什么不能只靠提示词：同一句话在同一份片段上，模型这次肯列清单、下次就退回
    「资料未覆盖，建议向教学科研部确认」——温度带来的抖动量，提示词压不住。
    所以这里换一种问法：不再问「有没有」，而是「把原文里的名称逐条列出来」，
    温度压到 0.15，并在前后文里明说「这题资料里明明有」。仍失败则由调用方兜底直出。
    """
    if not chunks:
        return None
    mats = _kb_context(chunks)
    extra = ("【本轮任务：直接按资料原文作答，不许说「没有」】\n"
             "- 下面【片段】就是本题依据，**里面对这题已有答案**；\n"
             "- 必须把片段里的具体名称逐条列出来（证书名/赛事名/课程名/岗位名/机构名/数字），"
             "只给概括不算答；\n"
             "- 严禁出现「未覆盖」「未收录」「没收录」「建议咨询」「建议向…确认」"
             "「可以问问老师」这类话；\n"
             "- 某一小项片段里确实没写，最多一句「这一项资料里没写」，后面必须继续给能用的部分；\n"
             "- 结构：结论一句话；要点分条；下一步一句；来源写片段里的文件名。\n"
             "%s\n\n" % ("（上一版因为把问题推回去被判不合格：%s）" % why if why else "")
             + mats + "\n\n" + _entity_context(ent))
    msgs = talk._hist(history) + [{"role": "user", "content": user_text}]
    text = thinking = ""
    for attempt in (1, 2):
        try:
            t1 = time.time()
            text, thinking = talk.split_thinking(chat(
                _system(agent, extra=extra), msgs, temperature=0.15, max_tokens=560))
            trace.append("智能体调用：%s（片段直答%s）· deepseek-chat · %.1fs · 答复 %d 字"
                         % (agent, "·重试" if attempt == 2 else "",
                            time.time() - t1, len(text)))
            break
        except DeepSeekError as e:
            if attempt == 1:
                trace.append("片段直答首次失败（%s）→ 重试 1 次" % str(e)[:50])
                continue
            trace.append("片段直答重试仍失败 → 交给兜底")
            return None
    text = (text or "").strip()
    if not text or _is_brushoff(text):
        trace.append("片段直答仍是推诿 → 交给兜底")
        return None
    mounted = sources.mount(text, chunks)
    srcs = sources.distinct_sources(mounted)
    text = formatting.enforce(_soften_brush(text), agent, srcs)
    trace.append("硬闸拦截推诿 → 按片段直出 %d 字（原答复作废）" % len(text))
    return _result(text, agent=agent, group=group, coverage="covered", verdict="pass",
                   srcs=srcs, unsourced=mounted["unsourced"], ent=ent, trace=trace,
                   basis="片段直答（拦截推诿）", thinking=thinking)


_NEG_MAJOR_RE = re.compile(
    r"(学校|本校|我校|我们学校|学院)[^。；\n]{0,10}?(没有|未开设|不开设|不设|不存在)"
    r"[^。；\n]{0,8}?专业")


def _drop_negative_major(text, ent):
    """删掉「学校没有这个专业」这类否定句。

    我们没收录 ≠ 学校没开设。模型顺手写成「学校没有这个专业」，学生读到的是
    「我报错志愿了」——无人机应用技术官网明明有，这句必须去掉，剩下的内容照留。
    """
    if not ((ent or {}).get("major") or (ent or {}).get("major_guess")):
        return text or ""
    out = []
    for seg in re.split(r"(?<=[。；;！!？?\n])", text or ""):
        if _NEG_MAJOR_RE.search(seg):
            continue
        out.append(seg)
    return "".join(out).strip()


def _thin_answer(ans):
    """说了「未覆盖/没收录」，却一条具体信息都没给——半推诿，跟纯推诿一样不算回答。

    判据：去掉推诿句后，既没有数字/等级，也没有括号备注、书名号（具体名称的标志）。
    """
    if not _says_missing(ans):
        return False
    core = _soften_brush(ans)
    return not re.search(r"\d|（[^）]{2,}）|\([^)]{2,}\)|《[^》]+》", core)


def _deadend(res):
    """这一轮是不是等于没答：落到兜底码，或正文只剩推诿。"""
    if res.get("verdict") == "no_data" or res.get("error_code"):
        return True
    return _is_brushoff(res.get("answer") or "")


# 代码直出用的方向词：模型彻底不配合时，直接从片段里把条目抄出来
_HARVEST_WORDS = {
    "certs": ("证书", "资格", "等级", "颁证"),
    "contests": ("赛", "竞赛", "杯", "报名", "选拔"),
    "skills": ("技能", "课程", "能力", "软件", "工具"),
    "paths": ("岗位", "就业", "升学", "薪资", "职业"),
    "plan": ("学期", "课程", "第"),
}


def _off_scope(line, ent):
    """这一行讲的是不是别的专业（职业规划册按岗位写，混着好几个专业）。"""
    scope = set()
    if (ent or {}).get("major"):
        scope.add(ent["major"])
    scope |= set((ent or {}).get("college_majors") or [])
    if not scope:
        return False
    hits = kb.detect_majors(line, fuzzy_ok=False) if kb.available() else []
    return bool(hits) and all(h not in scope for h in hits)


def _harvest(chunks, keys, ent, agent, group, trace):
    """最后一招：不调模型，直接从片段里抽出条目名拼成答复。

    `_force_ground` 仍靠模型组织语言；万一模型这轮就是不配合（重试两次还是「未覆盖」），
    这里纯代码把表格行/清单行抄出来。宁可句子糙一点，也不能让学生拿到一句「没覆盖」。
    """
    words = []
    for k in (keys or ["certs"]):
        words.extend(_HARVEST_WORDS.get(k, ()))
    if not words:
        words = ["证书", "赛", "岗位", "课程"]
    items = []
    for c in chunks or []:
        for raw in (c.get("text") or "").splitlines():
            s = raw.strip()
            if not s or s.startswith(("#", ">", "[", "---")):
                continue
            # 整行加粗的短标题（「**表5 证书清单（源A 五（五））**」）不是条目；
            # 但「③ **要什么证书**：可考…」这种句内强调是有内容的，要留下
            bare = s.replace("**", "").strip()
            if s.startswith("**") and s.endswith("**") and len(bare) <= 30:
                continue
            s = bare
            if s.startswith("|"):
                cells = [x.strip() for x in s.strip("|").split("|")]
                cells = [x for x in cells if x and x not in ("—", "-")]
                if len(cells) < 2 or not any(w in "".join(cells) for w in words):
                    continue
                if cells[0] in ("序号", "名称", "专业", "项目", "证书名称", "类别"):
                    continue                     # 表头行
                if cells[0].isdigit():
                    cells = cells[1:]
                if not cells:
                    continue
                s = "%s（%s）" % (cells[0], "·".join(cells[1:3]))
            elif not any(w in s for w in words):
                continue
            s = re.sub(r"^[①②③④⑤⑥⑦⑧⑨⑩\s0-9.、]+", "", s)
            s = re.sub(r"\s+", " ", s).strip("。；; ")
            if not (6 <= len(s) <= 110) or s in items:
                continue
            if _off_scope(s, ent):
                continue
            items.append(s)
    if not items:
        return None
    srcs = sorted({c.get("file") for c in chunks if c.get("file")})
    srcs = [{"file": f, "effective_from": ""} for f in srcs]
    body = "结论：这一块学校文件里有，先把原文里的条目抄给你，按这个去准备就行。\n要点：\n" + \
        "\n".join("- " + it for it in items[:6]) + \
        "\n下一步：挑一条你想考的，我按学期给你排准备顺序。"
    if srcs:
        body += "\n来源：" + formatting._source_line(srcs)
    trace.append("代码直出：从片段抽 %d 条名称（模型两轮未配合，不再依赖它）" % len(items))
    return _result(body, agent=agent, group=group, coverage="covered", verdict="pass",
                   srcs=srcs, ent=ent, trace=trace, basis="片段直出（拦截推诿）")


def _web_supplement(res, user_text, ent, history, student_id, trace, group):
    """第二触发点：子智能体已按知识库作答、但正文含「未覆盖」→ 联网搜索智能体补那几项。

    关键：未覆盖不等于「这件事没有」。学校资料不收赛事清单（maj_event 建表但空），
    学生问「能参加什么比赛」如果只回「未覆盖，建议咨询双创学院」，等于把问题推回去。
    所以这一层要按「他问了哪几个方向、哪几个方向没落地」去联网，把具体名字补出来。

    校内事实纪律不变：已答部分原样保留，补充段明确标注来自网络公开资料；
    检索空手或模型失败就维持原答案（还是那句「未覆盖」）。
    """
    if not _web_worthy(user_text, ent):
        return res
    miss = expand.missing(user_text, res["answer"])
    t0 = time.time()
    # 多路检索：先按缺失方向搜，结果没落到那个方向上就换通用意图词再搜一次。
    # 搜「竞赛」却只回来一堆证书页，比没搜更糟——模型会据此说「网上也没查到」。
    queries = []
    if miss:
        queries.append(expand.web_query(ent, miss))
    queries.append(_web_query(user_text, ent))
    if "contests" in (miss or []):
        # 最后两路：直接点赛事名字。实测「蓝桥杯 报名 高职」「全国职业院校技能大赛 高职 报名」
        # 都能稳定出到具体赛事页；带专业名反而会 0 结果（多词联合检索太严）。
        queries.extend(["蓝桥杯 报名 高职", "全国职业院校技能大赛 高职 报名"])
    hits = mats = None
    q = queries[0]
    for cand in dict.fromkeys(queries):
        h2, m2, _q = _web_hits_materials(user_text, ent, query=cand, with_text=2)
        if not h2:
            continue
        if hits is None:
            hits, mats, q = h2, m2, cand
        if _hits_relevant(h2, miss):
            hits, mats, q = h2, m2, cand
            break
    trace.append("联网检索：查询「%s」→ %d 条" % (q, len(hits or [])))
    if not hits:
        trace.append("联网检索：未取到公开资料 → 维持「资料未覆盖」回答")
        return res
    trace.append("联网检索：取回 %d 条公开网页资料（%.1fs）" % (len(hits), time.time() - t0))
    focus = ("未落地的方向：%s（就补这几块）" % expand.label_of(miss)) if miss else \
        "未覆盖的那一项"
    no_plan = (ent or {}).get("major_status") == "basic_only"
    opener = ("这块学校文件里只有基本信息，公开资料补到：" if no_plan
              else "这一块学校资料里没有，网上查到：")
    extra = ("【本轮任务：把未覆盖的那几项补上，不是重答】\n"
             "- %s；已答内容一个字都不要重复（那是学校文件，保持原样在前）；\n"
             "- 必须给出**具体名称**：赛事名/证书名/主办方/赛项，并说一句怎么参加"
             "（找哪个部门、在哪报名、什么时候准备）；\n"
             "- 严禁写「建议咨询双创学院」「建议自行了解」「可以问问老师」这类把球踢回去的话，"
             "这一层就是替他把查不到的那块查出来；\n"
             "- 条目里有几条就报几条，别因为不全面就整段说「没查到」；"
             "确实一条都没有，才说网上也没查到；\n"
             "- 严禁写「学校没有这个专业」「本校未开设」——我们没册不等于学校没开，"
             "这句会让学生以为报错了志愿；\n"
             "- 不超过 200 字，开头用「%s」；\n"
             "- 赛事、报名时间会变，结尾一句「以当年官方通知为准」。\n\n"
             "【学生的原问题】%s\n【知识库答复（保持原样，别动）】\n%s\n\n"
             "【联网检索结果（公开网页，不是学校资料）】\n%s"
             % (focus, opener, user_text, res["answer"][:500], mats))
    supp, _thinking = _web_model(_system("AGENT-69-WEB", extra=extra),
                                 history, user_text, trace, max_tokens=420)
    if supp is None:
        return res
    supp = _soften_brush(supp).strip()
    if _substantive(supp) < 20:
        trace.append("联网补充只剩推诿话术 → 不拼进去（宁可不补也不踢皮球）")
        return res
    note = ("〔网络资料〕补充段来自公开网页，非本校知识库，仅供参考："
            + "；".join("%s（%s）" % (h["title"], h["host"] or "网页") for h in hits))
    srcs = [{"file": "%s（%s）" % (h["title"], h["host"] or "网页"),
             "sec_id": "WEB·%s" % (h["host"] or "网页"),
             "effective_from": "网络公开资料·检索于 %s" % webctx.now_text()}
            for h in hits]
    trace.append("联网搜索补充：%d 字，网络来源已小字标注（%d 个站点）"
                 % (len(supp), len({h["host"] for h in hits if h["host"]})))
    out = dict(res)
    base = _soften_brush(res["answer"].rstrip())
    out["answer"] = base + "\n〔联网补充〕" + supp.strip() + "\n" + note
    out["web_note"] = note
    out["verdict"] = "web"
    out["coverage"] = "partial"
    out["sources"] = (res.get("sources") or []) + srcs
    out["steps"] = [{"no": i + 1, "kind": _step_kind(t), "text": t}
                    for i, t in enumerate(trace)]
    return out


# ---------------------------------------------------------------- 联想扩充智能体
def _expand(res, user_text, ent, history, student_id, trace, group):
    """AGENT-70-EXPAND：答案成立后，把「问了但没落地」的方向补成能动手的条目。

    只看两件事：他问了哪几个方向、答案里哪几个方向没落地（整句只说「未覆盖」
    或「建议咨询」）。只补缺的，已答的一个字不动；补不出来就不补，
    所以这一层挂掉不会让回答比现在更差。

    刻意不改 verdict / agent：这是加法层，原答案的核验结论与作答智能体保持不变。
    """
    ok, miss = expand.should_expand(user_text, res.get("answer") or "")
    if not ok:
        return res
    if res.get("verdict") in ("scope", "no_data") or res.get("error_code"):
        return res
    t0 = time.time()
    mats, need_web = expand.materials(ent, miss)
    hits = []
    if need_web:
        q = expand.web_query(ent, need_web)
        hits = webctx.search_full(q, n=3)
        if hits:
            trace.append("联网检索（扩充）：取回 %d 条公开网页资料（%.1fs）"
                         % (len(hits), time.time() - t0))
            parts = []
            for i, h in enumerate(hits):
                parts.append("- %s（%s）：%s"
                             % (h["title"], h["host"] or "网络", h["snippet"]))
                if i == 0:
                    body = webctx.page_text(h["url"], limit=800)
                    if body:
                        parts.append("  正文摘录：%s" % body)
            mats += "\n\n【联网检索结果（公开网页，不是学校资料）】\n" + "\n".join(parts)
        else:
            trace.append("联网检索（扩充）：未取到公开资料 → 只用库内素材扩充")
    if not (mats or "").strip():
        trace.append("联想扩充：没有可用素材 → 跳过（保持原答案）")
        return res
    extra = ("【本轮任务：联想扩充，不是重答】\n"
             "学生的问法里这几块还没答到：%s。只补这几块，已回答过的内容不要重复。\n\n"
             % expand.label_of(miss) + mats
             + "\n\n【已经给学生的答复（不要重复其中任何一条）】\n" + res["answer"][:400])
    text, thinking = "", ""
    msgs = talk._hist(history) + [{"role": "user", "content": user_text}]
    for attempt in (1, 2):
        try:
            t1 = time.time()
            text, thinking = talk.split_thinking(chat(
                _system("AGENT-70-EXPAND", extra=extra), msgs,
                temperature=0.5, max_tokens=300))
            trace.append("智能体调用：%s（联想扩充%s）· deepseek-chat · %.1fs · 思考 %d 字 / 答复 %d 字"
                         % ("AGENT-70-EXPAND", "·重试" if attempt == 2 else "",
                            time.time() - t1, len(thinking), len(text)))
            break
        except DeepSeekError as e:
            if attempt == 1:
                trace.append("联想扩充首次失败（%s）→ 重试 1 次" % str(e)[:50])
                continue
            trace.append("联想扩充重试仍失败 → 跳过（保持原答案）")
            return res
    text = (text or "").strip()
    if not text:
        return res
    text = _soften_brush(text).strip()
    if _substantive(text) < 16:
        trace.append("联想扩充只剩推诿话术 → 不加进去（宁可不补也不踢皮球）")
        return res
    out = dict(res)
    base = res["answer"].rstrip()
    # 原答案被终审删到只剩「能考。」这种一句半截的话时，用扩充段接上去，
    # 别让一块完整内容顶在「能考。」后面显得像两个人写的
    if 0 < len(base) <= 24 and not base.endswith(("：", ":")):
        base = base.rstrip("。.") + "，具体可以这样安排："
    block = "\n〔接着可以做〕\n" + text
    if hits:
        note = ("〔网络资料〕扩充段中的赛事信息来自公开网页，非本校知识库，仅供参考："
                + "；".join("%s（%s）" % (h["title"], h["host"] or "网页") for h in hits))
        block += "\n" + note
        out["web_note"] = (out.get("web_note") + "\n" + note).strip() if out.get("web_note") else note
        out["sources"] = (out.get("sources") or []) + [
            {"file": "%s（%s）" % (h["title"], h["host"] or "网页"),
             "sec_id": "WEB·%s" % (h["host"] or "网页"),
             "effective_from": "网络公开资料·检索于 %s" % webctx.now_text()}
            for h in hits]
    out["answer"] = base + block
    if thinking:
        out["thinking"] = (res.get("thinking") or "").strip() + \
            ("\n\n【联想扩充】" if res.get("thinking") else "") + thinking.strip()
    trace.append("联想扩充：补 %s 共 %d 字" % (expand.label_of(miss), len(text)))
    out["steps"] = [{"no": i + 1, "kind": _step_kind(t), "text": t}
                    for i, t in enumerate(trace)]
    return out


# ---------------------------------------------------------------- 最后一厘米兜底
# 到这一步说明：片段直答、联网补充、联想扩充都没能把「未覆盖 + 建议向某部门确认」救回来。
# 那就绝不能再把这句话交给学生——改成「换得动的下一步」。不调模型、不联网，纯代码保证。
_DEMO_ASKS = {
    "certs": "「%s 能考哪些证书」",
    "contests": "「%s 能参加哪些竞赛」",
    "skills": "「%s 大一该练什么」",
    "paths": "「%s 毕业能做什么岗位」",
    "plan": "「%s 三年怎么安排」",
}


def _last_resort(res, user_text, ent, history, student_id, trace, group):
    """出口闸：答复仍是纯推诿 → 换成可操作的下一步，永不说「建议向某某确认」。"""
    ans = res.get("answer") or ""
    # 纯推诿，或者只是 U4 那句「没查到、换个问法」——都算等于没答，要换成具体换法
    dead = _is_brushoff(ans) or (res.get("verdict") == "no_data" and _substantive(ans) < 40)
    if not dead:
        return res
    # 库外专业也算「知道他说的是哪个」：兜底话术里点出名字，比「我这个专业」具体
    major = (ent or {}).get("major") or (ent or {}).get("major_guess") or ""
    if not major:
        cm = (ent or {}).get("college_majors") or []
        major = next((m for m in cm if "计算机" in m), "") or \
                (cm[0] if cm else "") or ((ent or {}).get("college") or "")
    keys = expand.directions(user_text) or ["certs", "contests"]
    tips = []
    for k in keys[:2]:
        f = _DEMO_ASKS.get(k)
        tips.append("- " + (f % (major or "我这个专业")))
    tips.append("- " + ("把专业名说全再问一次（比如「计算机应用技术」）"
                        if not major else "直接说你最想先解决哪一件，我按优先级排给你"))
    # v1.5：不再出现「没查到确切信息」，改成正向的三段（能确定的 → 通用建议 → 可换的问法）
    text = ("结论：先把能确定的定下来——你的专业、年级和想解决的方向，这几点够了。\n"
            "要点：\n" + "\n".join(tips) + "\n"
            "下一步：通用上先补一到两项核心技能、再按学期排个小目标；"
            "挑一条发给我，我按学校文件和公开资料给你具体清单。"
            "涉及学校规定的，以学校最新通知为准。")
    trace.append("出口闸：答复仍是纯推诿 → 换成「可操作的下一步」（不再出现建议向部门确认）")
    out = dict(res)
    out["answer"] = text
    out["verdict"] = "no_data"
    out["coverage"] = "not_covered"
    out["error_code"] = None
    out["steps"] = [{"no": i + 1, "kind": _step_kind(t), "text": t}
                    for i, t in enumerate(trace)]
    return out


# ---------------------------------------------------------------- 对话层出口
def _converse(user_text, mode, brief, materials, ent, history, student_id, trace,
              fallback, agent, group=None, verdict="chat", basis="", srcs=None,
              coverage=None, live_talk=True):
    """所有「说话」的场景统一走这里：素材由代码查好，措辞交给模型。

    模型不可用（无 key / 网络断 / 连续失败）才退回 fallback 的固定话术，
    保证任何时候学生都能收到回应，而不是空转。
    """
    if not live_talk:
        ans, ok, thinking = fallback, False, ""
    else:
        t0 = time.time()
        ans, ok, thinking = talk.reply_or(user_text, fallback, mode=mode, brief=brief,
                                          materials=materials, ent=ent, history=history,
                                          student_id=student_id)
        dt = time.time() - t0
        trace.append("智能体调用：AGENT 口径=%s（%s）· deepseek-chat · %.1fs · 思考 %d 字 / 答复 %d 字"
                     % (agent, _agent_name(agent) or "-", dt,
                        len(thinking or ""), len(ans)))
    if webctx.wants_weather(user_text) or webctx.wants_search(user_text):
        rt = webctx.context_for(user_text)          # 已缓存，第二次调用不再走网络
        got = ("实时天气" in rt and "没取到" not in rt) or ("联网检索结果" in rt)
        trace.append("实时信息：%s" % ("已联网取回并注入" if got else "联网未取到，已如实告知"))
    trace.append("对话层：%s → %s（%d 字）" % (
        mode, "模型生成" if ok else "模型不可用·固定兜底", len(ans)))
    # G2 号码纪律同样管对话层：模型会直接把官网号码念出来，这里换成官网指引
    ans, why = _phone_guard(ans, user_text)
    if why:
        trace.append("对话层含号码（%s）→ 换成官网指引，不直接报号" % why)
        ans = _PHONE_FALLBACK
    return _result(ans, agent=agent, group=group,
                   coverage=coverage or ("covered" if materials else "partial"),
                   verdict=verdict, srcs=srcs, ent=ent, trace=trace, basis=basis or mode,
                   thinking=thinking)


def _major_menu_materials(limit=8):
    """开场与追问用：列出库里确有资料的专业，让模型举的例子都是真能查到的。"""
    try:
        ms = [m for m, _c in kb.majors_with_code()][:limit]
    except Exception:                                   # noqa: BLE001
        ms = []
    if not ms:
        return ""
    return "【库里能查的专业】" + "、".join(ms) + \
        "\n【能查的其他方向】宿舍与生活、学费与收费、在读证明等办事、学校概况、升学与就业路径\n" \
        "举例时只能用这些，不要编不存在的专业。"


def _layer_materials(d):
    """把 dialogue.brief 给的层内条目拼成素材（模型据此组织语言，不自己编）。"""
    items = d.get("items") or []
    if not items:
        return ""
    head = "【本轮可讲的内容】%s共 %d 条，这次给他讲这些：\n" % (
        d.get("label") or "", d.get("total") or len(items))
    return head + "\n".join("- " + it for it in items[:8])


# ---------------------------------------------------------------- 主链路
def run(user_text, history=None, trace=None, want_plan=None, student_id=None,
        attachments=None):
    """对外入口：先记学生画像与情绪，再走主链，最后记一条共同经历。

    记忆是确定性的（正则 + 实体规则），不额外调模型；没有 student_id 时整块跳过，
    保持 CLI / QA 的单轮行为不变。
    """
    if student_id:
        try:
            memory.observe(student_id, user_text, entities.extract(user_text))
            emotion.note(student_id, user_text)
        except Exception:                       # noqa: BLE001  记忆失败不能影响作答
            pass
    res = _run(user_text, history, trace, want_plan, student_id=student_id,
               attachments=attachments)
    # ---- v1.5 出口总装：缺失弱化 / 学费 scrub / 来源分层 / 追问引导 / 正向兜底 ----
    # 内部 coverage、verdict、_says_missing 判定全部保留，联网补全链路不受影响；
    # 只改学生可见文本。开关在 policy_v15.SWITCHES，一关即回到 v1.4 口径。
    try:
        res = policy_v15.decorate(
            res, question=user_text, ent=res.get("entities"),
            sources=res.get("sources"), history=history)
    except Exception as e:                       # noqa: BLE001  口径层异常不能影响作答
        (trace or []).append("v1.5 口径层跳过（%s）" % type(e).__name__)
    if student_id:
        try:
            memory.note_episode(student_id, "qa", "问过：%s" % user_text[:40])
        except Exception:                       # noqa: BLE001
            pass
    return res


def _run(user_text, history=None, trace=None, want_plan=None, student_id=None,
          attachments=None):
    """处理一轮学生输入，返回结构化结果（CONTRACT-09）。"""
    history = history if history is not None else []
    trace = trace if trace is not None else []

    # ---- v1.5 前置闸：收费/学费问题直接给正向引导，不查库、不联网 ----
    # 需求清单第 2 条硬性要求「学费数据不在回答中给出」。
    # fact_major.note 里存有 24800/23800 元/年，走检索链路有被复述的风险，故在入口短路。
    if policy_v15.on("block_tuition") and policy_v15.tuition_asked(user_text):
        trace.append("v1.5 收费闸：学费金额零出现，直接给官方渠道引导")
        return _result(policy_v15.tuition_refusal(), agent="AGENT-58-COUNSEL",
                       group="C-政策", coverage="partial", verdict="chat",
                       ent=entities.extract(user_text), trace=trace,
                       basis="v1.5 收费口径")

    # ---- 闸门 0：W-L0 熔断（短路，不跑任何检索）----
    cat = guard.detect(user_text)
    if cat:
        trace.append("闸门0 熔断命中（%s）→ 直出熔断话术，短路其余流程 E_BLOCKED" % cat)
        ans = guard.render(cat)
        return _result(ans, agent="AGENT-62-LIFE", group="G-心理", coverage="covered",
                       verdict="blocked", error="E_BLOCKED", ent={}, trace=trace,
                       basis="W-L0 熔断旁路")

    # ---- U1 实体抽取（含上下文继承：学生上一轮说过专业，这一轮不必再说）----
    ent = entities.extract(user_text)
    ent = _inherit(ent, history)
    if student_id:                     # 换新会话也记得你：会话里没有的，从画像补
        ent = _from_profile(ent, student_id, trace)
    trace.append("U1 实体抽取：" + entities.summary(ent))

    # ---- 缺口规则（MATRIX-06 / gov_gap）：命中即约束作答，事后再校验 ----
    gap_rules = gaps.rules_for(user_text, ent)
    if gap_rules:
        trace.append("缺口命中：%s" % "、".join(
            (r.get("gap_code") or r["gap_id"]) + "·" + (r.get("gap_title") or "")[:14]
            for r in gap_rules))

    # ---- 闸门 1：范围 ----
    ok, why = groups.scope_check(user_text, ent)
    if not ok:
        trace.append("闸门1 范围判定：超出 6 类职责（%s）→ 交对话层说明，不硬挡" % why)
        _r, fb = u4.text("E_OUT_OF_SCOPE")
        return _converse(
            user_text, "scope",
            "这个问题不归你管（你只管本校专业/岗位/课程/证书/政策/办事/校园生活）。"
            "用一两句自己的话说明这块你不负责，别冷硬也别背免责声明；"
            "如果跟他情况有关，顺带说一句他可以问什么。不要编校内事实。",
            talk.capability_materials(), ent, history, student_id, trace, fb,
            "AGENT-57-MAIN", verdict="scope", basis="超出职责（模型说明）")

    # ---- 能力询问旁路：问「你能干什么 / 你会联网吗」属元问题，直出能力清单，不检索不路由 ----
    if groups.capability_intent(user_text):
        if groups.tool_intent(user_text):
            # 问的是工具能力（联网/文件/语音）：先明确回答「会」，再说清边界与用法
            trace.append("能力询问命中（工具能力）→ 对话层如实说明联网/文件/语音能力与边界")
            return _converse(
                user_text, "capability",
                "学生在问你是不是能联网/看文件/说话。先说清能不能（这些能力是真实具备的，"
                "回答必须是「能/可以」，绝对不能说「我这边没法联网」），再一句话讲怎么触发"
                "（知识库没覆盖的会自动联网，答案下方小字标来源）和边界（校内事实仍只认"
                "知识库，网络内容仅供参考）；两三句，别念长清单。",
                talk.capability_materials(), ent, history, student_id, trace,
                talk.capability_fallback(), "AGENT-57-MAIN",
                verdict="capability", basis="能力询问旁路·工具能力")
        trace.append("能力询问命中 → 对话层用人话说明能干什么（不检索、不路由）")
        return _converse(
            user_text, "capability",
            "学生在问你能干什么。用你自己的话讲清你能帮什么（专业对应岗位、按学期任务、"
            "证书升学、学校办事与生活），开头要出现「我能帮」或「我能回答」；"
            "别逐条念清单，也别承诺录取和薪资，两三句就够。如果问到能不能联网，"
            "如实说能（知识库没覆盖时会联网并小字标来源）。",
            talk.capability_materials(), ent, history, student_id, trace,
            talk.capability_fallback(), "AGENT-57-MAIN",
            verdict="clarify", basis="能力询问旁路")

    # ---- 多轮推进：承接句（然后呢）/ 只报信息（软件技术、大二）/ 寒暄（嗯、你好）----
    # 这些句子没有可检索的业务内容，丢进 U2 必然空手，每次都回同一句兜底话术，
    # 学生感受就是「不能接着聊、回复是固定的」。改为不检索，按已收集实体与上文话题推进。
    planning = want_plan if want_plan is not None else _is_plan(user_text)
    if not planning:
        b = dialogue.brief(user_text, ent, history)
        if b:
            # 收尾句保持固定短句：道别时不该再生成一段话，也不该被追问带回去
            if b["kind"] == "closing":
                ans, srcs, note = dialogue._closing(user_text)
                trace.append("对话推进：%s（道别，不再追问）" % note)
                return _result(ans, agent="AGENT-58-COUNSEL", group=None,
                               coverage="partial", verdict="chat", srcs=srcs,
                               ent=ent, trace=trace, basis=note)
            facts = kb.major_facts(b["major"]) if b.get("major") else None
            mat = "\n\n".join(x for x in (
                talk.major_materials(b.get("major"), ent) if b.get("major") else "",
                _layer_materials(b),
                _attach_block(attachments)) if x)
            if attachments:
                trace.append("附件：已注入 %d 份学生上传的文件材料" % len(attachments))
            trace.append("对话推进：%s → 不检索，素材交给模型组织语言" % (b["note"] or b["kind"]))
            return _converse(
                user_text, b["mode"], b["brief"], mat, ent, history, student_id, trace,
                (dialogue.handle(user_text, ent, history) or ("", [], "", "direct"))[0],
                "AGENT-58-COUNSEL", srcs=dialogue._sources(facts),
                verdict=("clarify" if b["kind"] == "vague" else "chat"),
                basis="对话推进·" + b["kind"])

    # ---- 零实体 + 无分组信号：拿「我该怎么办」这类空话去检索必然空手 ----
    # 此时不能说「未覆盖」（那是把「你没说清楚」错认成「资料没有」），给引导更准确。
    if ent["empty"] and not groups.detect_group(user_text, ent) \
            and not _is_plan(user_text):
        prior = [m for m in history if m.get("role") == "assistant"]
        ab = _attach_block(attachments)
        if prior:
            trace.append("零实体且无分组信号（已开场过）→ 对话层追问一句，不检索")
            if ab:
                # 说不清要问什么，但他带了文件：先就着文件接住，别让他重讲一遍
                trace.append("附件：已注入 %d 份学生上传的文件材料" % len(attachments))
                return _converse(
                    user_text, "chat",
                    "学生这句说得笼统，但他上传了文件。先按文件内容接住这一轮——"
                    "文件里有什么就分析什么，说不清的地方再问一句；别让他重讲文件里的内容。",
                    ab + "\n\n" + _major_menu_materials(), ent, history, student_id,
                    trace, GUIDE, "AGENT-58-COUNSEL", verdict="chat",
                    basis="附件材料作答")
            return _converse(
                user_text, "vague",
                "学生这句太笼统，你还是不知道他要查什么。用一句话问回去，"
                "顺手给两三个具体的问法当例子（专业+年级+想解决的事）；别长篇。",
                _major_menu_materials(), ent, history, student_id, trace, GUIDE,
                "AGENT-58-COUNSEL", verdict="clarify", basis="空泛追问引导")
        trace.append("W-M2 开场：零实体且无分组信号 → 对话层开场（≤80 字）")
        if ab:
            trace.append("附件：已注入 %d 份学生上传的文件材料" % len(attachments))
        return _converse(
            user_text, "chat",
            ("这是学生第一次来。他上传了文件：先看文件内容回应他这轮的话，"
             "再顺口问一句专业年级，别让他重讲文件里已有的内容。"
             if ab else
             "这是学生第一次来。用你自己的话打个招呼，说清你能帮什么，"
             "然后问他「专业 + 年级」和现在最想解决哪件事；一共别超过三句，不要列点。"),
            (ab + "\n\n" if ab else "") + _major_menu_materials(),
            ent, history, student_id, trace, OPENER,
            "AGENT-57-MAIN", verdict=("chat" if ab else "clarify"),
            basis="W-M2 开场" + ("·带附件" if ab else ""))

    # ---- 零实体：W-M2 开场 / W-M3 澄清一次 ----
    route_agent_id, basis = groups.route_agent(user_text, ent)
    if ent["empty"] and route_agent_id is None:
        prior = [m for m in history if m.get("role") == "assistant"]
        if prior:
            route_agent_id, basis = "AGENT-58-COUNSEL", "零实体且已问过一次 → 默认职业规划"
            trace.append("W-M3 已澄清过一轮 → 默认转职业规划（画布 fail 口径）")
        else:
            trace.append("W-M2 开场：零实体 → 对话层开场（≤80 字）")
            return _converse(
                user_text, "chat",
                "这是学生第一次来。用你自己的话打个招呼，说清你能帮什么，"
                "然后问他「专业 + 年级」和现在最想解决哪件事；一共别超过三句，不要列点。",
                _major_menu_materials(), ent, history, student_id, trace, OPENER,
                "AGENT-57-MAIN", verdict="clarify", basis="W-M2 开场")

    # ---- 路由：硬匹配 → 语义判断 → 默认职业规划 ----
    if planning:
        # 计划类归职业规划（W-C3），不因提到专业就转到学院节点
        route_agent_id, basis = "AGENT-58-COUNSEL", "计划类意图 → 职业规划 W-C3"
    elif route_agent_id is None:
        trace.append("W-M1 关键词未命中 → 语义判断")
        route_agent_id, basis = _semantic_route(user_text, history)
        if route_agent_id is None:
            route_agent_id, basis = "AGENT-58-COUNSEL", "判不了 → 默认职业规划（画布 fail 口径）"
    trace.append("路由 → %s（%s）" % (_agent_name(route_agent_id), basis))

    group = groups.detect_group(user_text, ent)
    if not group:
        group = {"AGENT-60-OFFICIAL": "A-概况", "AGENT-61-AFFAIR": "A-政务",
                 "AGENT-62-LIFE": "A-生活", "AGENT-58-COUNSEL": "C-政策",
                 "AGENT-63-COL-XX": "B-学院", "AGENT-64-COL-JG": "B-学院",
                 "AGENT-65-COL-RW": "B-学院", "AGENT-66-COL-WJ": "B-学院",
                 "AGENT-67-COL-SJ": "B-学院", "AGENT-68-COL-ICT": "B-学院",
                 }.get(route_agent_id, "B-学院")
    trace.append("U2 分组：%s（只在本组内检索，不跨组借内容）" % group)

    # ---- U2.4 专业画像：库外专业 / 库里只有一行基本信息 ----
    # 这一层必须在常规检索之前：常规链路会先给「学校资料未收录」，学生听到的是
    # 「学校没这个专业」。而无人机应用技术、计算机网络技术官网都开设，只是我们没有册。
    if ent.get("major_guess") or (ent.get("major_status") == "basic_only"
                                  and _asks_major_detail(user_text)):
        name = ent.get("major") or ent.get("major_guess")
        trace.append("专业画像前置：%s（%s）→ 先联网，不拘于关键词表" % (
            name, "库内只有基本信息" if ent.get("major") else "库里没有这个专业"))
        wres = _web_major_answer(user_text, ent, history, student_id, trace,
                                 route_agent_id, group)
        if wres is not None:
            return _last_resort(wres, user_text, ent, history, student_id, trace, group)
        trace.append("专业画像未取到内容 → 回到常规检索链路")

    # ---- 计划类 → U7 分学期清单（结构化直出，不靠模型编）----
    plan_mode = planning
    if plan_mode and not ent.get("major"):
        trace.append("U7 缺专业（U1 missing=major）→ 对话层澄清一次，先要专业")
        return _converse(
            user_text, "need_major",
            "学生要排时间表，但没说自己专业。用一两句问他「专业 + 年级」（或第几学期），"
            "说明为什么必须知道——不同专业课程和证书完全不同。别一次问三个问题。",
            "", ent, history, student_id, trace,
            "排计划得先知道你的专业和年级——不同专业课程清单完全不同。"
            "告诉我「专业 + 年级」，我按学期给你列任务。",
            "AGENT-58-COUNSEL", group="C-政策", verdict="clarify", basis="U7 缺专业")
    if plan_mode and ent.get("major"):
        answer = formatting.roadmap(ent["major"], ent.get("path"), ent.get("semester"))
        trace.append("U7 分学期清单：%s / %s / 起点第 %s 学期" % (
            ent["major"], ent.get("path") or "就业", ent.get("semester") or 1))
        # U7 的证据包直接取该专业六学期的周结构/课程/证书，保证终审可逐条回查
        chunks = kb.plan_chunks(ent["major"], ent.get("semester") or 1)
        mounted = sources.mount_plan(answer, chunks)
        trace.append("U3 来源挂载：可核结论 %d 条，无据 %d 条" % (
            len([c for c in mounted["claims"] if c["verified"] is not None]),
            len(mounted["unsourced"])))
        judgement = _judge(answer, mounted, route_agent_id, "covered", chunks, trace,
                           plan=True)
        return _finalize(judgement, route_agent_id, group, ent, trace, mounted, answer,
                         skip_limit=True, keep_text=True, user_text=user_text)

    # ---- U2 分组检索 ----
    chunks = kb.chunks(group, user_text, ent)
    ab = _attach_block(attachments)
    if not chunks:
        # 学生传了文件：文件本身就是材料，回答依据它，不落「资料未覆盖」
        if ab:
            trace.append("U2 组内无命中，但学生上传了 %d 份文件 → 按附件材料回答" % len(attachments))
            return _converse(
                user_text, "chat",
                "库里没检索到这组资料，但学生自己上传了文件。回答就依据他的文件来（成绩/课表/"
                "材料里有什么就分析什么），说清这是基于他传的文件，不是学校规定；"
                "文件里没有的信息照实说没有。",
                ab, ent, history, student_id, trace,
                "（先看一下我传的文件再答）", route_agent_id,
                group=group, coverage="partial", verdict="chat",
                basis="附件材料作答")
        trace.append("U2 组内无命中 → 先转联网搜索智能体（AGENT-69-WEB）")
        web_res = _web_answer(user_text, ent, history, student_id, trace,
                              route_agent_id, group)
        if web_res is not None:
            return web_res
        trace.append("U2 组内无命中 → 联网也没取到 → 给可操作的下一步（不说「建议向部门确认」）")
        _r, fb = u4.text("E_NO_DATA", group=group, agent=route_agent_id)
        res = _converse(
            user_text, "nodata",
            "这一项学校资料和公开网站这轮都没查到。用你自己的话（一到两句）说清没查到，"
            "然后**给他两条马上能用的换法**：比如把专业名说全、或问更具体的一件事"
            "（「这个专业大一该练什么」「这专业毕业能做什么岗位」）。"
            "严禁写「未覆盖」「建议向某某部门确认」「建议咨询」——那不是帮忙。"
            "不要用常识补，不要编。",
            "", ent, history, student_id, trace, fb, route_agent_id,
            group=group, coverage="not_covered", verdict="no_data",
            basis="U2 无命中·给换法")
        res = dict(res)
        res["answer"] = _soften_brush(res["answer"])
        return _last_resort(res, user_text, ent, history, student_id, trace, group)

    trace.append("U2 命中 %d 段：%s" % (len(chunks), "、".join(
        c["sec_id"] for c in chunks[:6])))
    # 学生上传的文件也作为可核验片段挂进 U3：成绩数字对着成绩单核，出处标「学生上传」
    for a in attachments or []:
        if isinstance(a, dict) and a.get("ok") and a.get("text"):
            chunks.append({"sec_id": "ATTACH·%s" % a["name"],
                           "file": "学生上传《%s》" % a["name"],
                           "text": a["text"], "effective_from": ""})
            trace.append("附件核验：《%s》已作为出处片段参与 U3" % a["name"])

    # ---- 子智能体作答 ----
    extra = _kb_context(chunks) + "\n\n" + _entity_context(ent)
    if student_id:
        prof = memory.context_text(student_id)
        hint = emotion.tone_hint(user_text)
        if prof:
            extra += "\n\n" + prof
            trace.append("画像注入：跨会话记忆已合并（不再重复问专业年级）")
        if hint:
            extra += "\n\n" + hint
            trace.append("情绪感知：%s → 调整语气与节奏" % hint.replace("【语气】", "")[:26])
    rt = webctx.context_for(user_text)
    if rt:
        extra += "\n\n" + rt
        trace.append("实时信息：已注入时间/联网结果")
    ab = _attach_block(attachments)
    if ab:
        extra += "\n\n" + ab
        trace.append("附件：已注入 %d 份学生上传的文件材料" % len(attachments))
    gc = gaps.constraints_text(gap_rules)
    if gc:
        extra += "\n\n" + gc
    # v1.5：职业方向类问题注入 5 层组织框架（需求 #1），让「理解意图 + 主动规划」真正生效，
    # 而不是靠模型自己从提示词里想起来。非方向类保持原四段，不受影响。
    if policy_v15.on("enabled") and policy_v15.wants_planning(user_text):
        grade = (ent or {}).get("grade") or ""
        extra += ("\n\n" + policy_v15.PLANNING_FRAME
                  + "\n【本次年级分层】" + policy_v15.grade_hint(grade))
        trace.append("v1.5 分层规划：注入 5 层框架（方向→技能→证书→路径→第一步）")
    extra += ("\n\n【输出格式（必须严格遵守）】\n"
              "【思考】先用两三句口语写下你的判断：学生在问什么、这组资料里有什么、你打算怎么答。"
              "这是给学生看的过程，别提「素材」「片段」「提示词」这些词，说「学校文件」即可。\n"
              "【答复】"
              + ("按上面 5 层框架组织，用分级标题与要点列表，结论先行。"
                 if policy_v15.on("enabled") and policy_v15.wants_planning(user_text)
                 else "正式的四段答案。"))
    raw_thinking = ""
    try:
        t0 = time.time()
        answer, raw_thinking = talk.split_thinking(chat(
            _system(route_agent_id, extra=extra),
            history[-8:] + [{"role": "user", "content": user_text}]))
        trace.append("智能体调用：%s（%s）· deepseek-chat · %.1fs · 思考 %d 字 / 答复 %d 字"
                     % (route_agent_id, _agent_name(route_agent_id), time.time() - t0,
                        len(raw_thinking), len(answer)))
    except DeepSeekError as e:
        # W-M5：重试 1 次，仍失败 → U4 timeout
        trace.append("子智能体首次失败（%s）→ 重试 1 次" % str(e)[:60])
        try:
            t0 = time.time()
            answer, raw_thinking = talk.split_thinking(chat(
                _system(route_agent_id, extra=extra),
                history[-8:] + [{"role": "user", "content": user_text}]))
            trace.append("智能体调用（重试成功）：%s（%s）· deepseek-chat · %.1fs"
                         % (route_agent_id, _agent_name(route_agent_id), time.time() - t0))
        except DeepSeekError:
            trace.append("重试仍失败 → U4 timeout")
            return _u4_result("E_TIMEOUT", group, route_agent_id, trace, ent,
                              verdict="no_data")
    trace.append("%s 作答 %d 字" % (_agent_name(route_agent_id), len(answer)))

    # ---- U3 来源挂载（结论级）----
    mounted = sources.mount(answer, chunks)
    u3_verdict = sources.verdict_of(mounted)
    factual = [c for c in mounted["claims"] if c["verified"] is not None]
    trace.append("U3 来源挂载：可核结论 %d 条，无据 %d 条 → %s" % (
        len(factual), len(mounted["unsourced"]), u3_verdict))
    # U3 判 block 不再直接落 U4：先记成「等于没答」，交给下面的硬闸用片段救一次。
    # 直接 return 的话，硬闸根本没机会执行——这是「库里有清单却答未覆盖」的又一条暗路。
    if u3_verdict == "block":
        trace.append("U3 结论全部无出处 → 不放行原答案，转硬闸用片段直答")
        res = _u4_result("E_UNSOURCED", group, route_agent_id, trace, ent,
                         reason_note="结论全部无出处", verdict="no_data")
    else:
        # 只有「整条答复只剩推诿」才算 not_covered；说了未覆盖但把内容给全的，记 partial
        coverage = ("not_covered" if (_says_missing(answer) and _is_brushoff(answer))
                    else ("partial" if (mounted["unsourced"] or _says_missing(answer))
                          else "covered"))
        # ---- 闸门 2：终审 ----
        judged = _judge(answer, mounted, route_agent_id, coverage, chunks, trace)
        res = _finalize(judged, route_agent_id, group, ent, trace, mounted, answer,
                        user_text=user_text, gap_rules=gap_rules,
                        thinking=raw_thinking)
    # ---- 触发点 1.5：硬闸。片段里明明有内容，答复却成了「未覆盖 + 建议向某部门确认」
    #      （或终审整条 block 落到 U4 话术）→ 不允许把这个结论交给学生，按片段直答。----
    if _deadend(res) or _thin_answer(res["answer"]):
        why = ("落到兜底码 %s" % res.get("error_code")) if res.get("error_code") else "正文只剩推诿"
        trace.append("硬闸：本轮答复等于没答（%s）→ 用 %d 段片段强制直答"
                     % (why, len(chunks)))
        g = _force_ground(user_text, ent, chunks, history, route_agent_id, trace,
                          group, why=why)
        if g is None:                    # 模型两轮都不配合 → 纯代码抄片段
            g = _harvest(chunks, expand.directions(user_text), ent, route_agent_id,
                         group, trace)
        if g is not None:
            res = g
            # 直答绕过了 _finalize 的边界检查，这里补回来：号码/缺口/内部字段
            t2, why = _phone_guard(res["answer"], user_text)
            if why:
                t2 = _PHONE_FALLBACK
                trace.append("直答含号码（%s）→ 换成官网指引，不直接报号" % why)
            t2, notes = gaps.postcheck(t2, gap_rules or [])
            trace.extend(notes)
            t2 = formatting.drop_internals(t2)
            if t2.strip() != res["answer"].strip():
                res = dict(res)
                res["answer"] = t2
                res["steps"] = [{"no": i + 1, "kind": _step_kind(t), "text": t}
                                for i, t in enumerate(trace)]
    # ---- 口径闸：不许出现「学校没有这个专业」这类否定句 ----
    # 我们没收录 ≠ 学校没开设。学生读到这句会以为志愿报错了。
    _fixed = _drop_negative_major(res.get("answer") or "", ent)
    if _fixed != (res.get("answer") or ""):
        res = dict(res)
        res["answer"] = _fixed
        trace.append("口径闸：删掉「学校没有这个专业」这类否定句（没收录≠没开设）")
    # ---- 触发点 2：正文仍含「未覆盖」或只剩推诿 → 联网搜索智能体把那几项补出来（不是推回去）----
    if _says_missing(res["answer"]) or _is_brushoff(res["answer"]):
        res = _web_supplement(res, user_text, ent, history, student_id, trace, group)
    # ---- 触发点 3：问了几个方向、只答了一个 → 联想扩充补齐没落地的方向 ----
    res = _expand(res, user_text, ent, history, student_id, trace, group)
    # ---- 最后一道：任何出口都不许把「纯推诿」当答复交出去 ----
    res = _last_resort(res, user_text, ent, history, student_id, trace, group)
    return res


def _judge(answer, mounted, agent, coverage, chunks, trace, plan=False):
    """W-R1 核验 → W-R2 精简 → W-R3 判定。返回 {verdict, finalText, raw}"""
    payload = {
        "agent": agent,
        "coverage": coverage,
        "data": {},
        "claims": [{"text": c["text"],
                    "kind": ("verified" if c["verified"] else
                             "unsourced" if c["verified"] is False else "non_factual"),
                    "src": c["src"] or "",
                    "effective_from": c["effective_from"] or ""}
                   for c in mounted["claims"]],
        "sources": sources.distinct_sources(mounted),
        "error": None,
    }
    judge_input = (
        "以下是待审答案与其结论级出处（JSON 契约）。上游 U3 已做过一轮回查，字段含义：\n"
        "- kind=verified：这条结论已在本库片段中找到出处，**请直接放行，不要另判 unsourced**；\n"
        "- kind=non_factual：建议句/结构句，不含事实，不参与核验；\n"
        "- kind=unsourced：这才是需要你判断的句子——能回查到就改判 verified，回查不到才删或整条 block。\n\n"
        + json.dumps(payload, ensure_ascii=False, indent=1)
        + "\n\n可用原文片段（供回查）：\n"
        + ("\n".join("[%s] %s" % (c["sec_id"], c["text"][:400])
                     for c in chunks[:(12 if plan else 6)])
           if chunks else "（无）")
        + "\n\n请完成终审三个动作。为便于程序解析，输出严格使用如下两段标记：\n"
          "【finalText】\n（处理后的答复正文，可直接给学生看）\n"
          "【trace】\nverdict: pass / fix / block；删掉的句子；标了哪些 unsourced"
    )
    try:
        tj0 = time.time()
        out = chat(_system("AGENT-59-JUDGE"),
                   [{"role": "user", "content": judge_input}], temperature=0.1)
        trace.append("智能体调用：AGENT-59-JUDGE（终审）· deepseek-chat · %.1fs"
                     % (time.time() - tj0))
    except DeepSeekError as e:
        trace.append("闸门2 终审不可用（%s）→ 标 unreviewed 原样放行（画布 fail 口径）"
                     % str(e)[:50])
        return {"verdict": "unreviewed", "finalText": answer, "raw": ""}

    final = _parse_final(out)
    verdict = _parse_verdict(out, final)
    trace.append("闸门2 终审：verdict=%s" % verdict)
    return {"verdict": verdict, "finalText": final or answer, "raw": out}


def _finalize(judged, agent, group, ent, trace, mounted, raw_answer="", skip_limit=False,
              keep_text=False, user_text="", gap_rules=None, thinking=None):
    """终审结果落地：U5 格式 + block 换 U4 + 结果封装。

    一条护栏：终审有减法权，但不能凭空 block 有出处的答案。
    若 U3 已核出「部分有据」（fix），终审却判 block，则降级为 fix —— 删掉无据句放行。
    keep_text=True（U7 清单）：结构由 SUB-40 固定，终审只做事实核验，不采用其改写。
    """
    verdict = judged["verdict"]
    text = judged["finalText"]
    u3 = sources.verdict_of(mounted)

    if keep_text and verdict in ("pass", "fix", "unreviewed") and raw_answer:
        if text.strip() != raw_answer.strip():
            trace.append("U7 结构固定（SUB-40）→ 终审只核事实，不采用其重排版")
        text = raw_answer
        if verdict == "fix" and u3 == "pass":
            verdict = "pass"
            trace.append("U3 全部结论有据 → 终审 fix 不成立，判 pass")

    if verdict == "block":
        verified_n = len([c for c in mounted["claims"] if c["verified"]])
        if u3 == "fix" and raw_answer:
            kept = _strip_unsourced(raw_answer, mounted["unsourced"])
            if kept and len(kept) >= 20:
                text = kept.rstrip() + "\n部分信息未核实"
                verdict = "fix"
                trace.append("终审 block 与 U3 冲突（%d 条有据）→ 降级 fix，删掉无据句 %d 条"
                             % (verified_n, len(mounted["unsourced"])))
            else:
                return _u4_result("E_CONTRADICTED", group, agent, trace, ent,
                                  reason_note="无可保留内容", verdict="no_data")
        elif u3 == "pass" and verified_n >= 1 and raw_answer:
            # 全部可核结论都有出处，终审的 block 缺乏依据 → 按证据放行
            text = raw_answer
            verdict = "pass"
            trace.append("终审 block 与 U3 冲突（%d 条结论均有出处）→ 按证据放行 pass"
                         % verified_n)
        else:
            return _u4_result("E_CONTRADICTED", group, agent, trace, ent,
                              reason_note="终审判 contradicted", verdict="no_data")
    elif verdict == "pass" and u3 == "fix" and raw_answer:
        text = _strip_unsourced(raw_answer, mounted["unsourced"]).rstrip() + "\n部分信息未核实"
        verdict = "fix"
        trace.append("终审 pass 但 U3 有 %d 条无据 → 按证据降为 fix"
                     % len(mounted["unsourced"]))
    elif verdict == "fix" and not mounted["unsourced"]:
        # U3 没有无据句，就没有可 fix 的东西；终审的 fix 不成立
        verdict = "pass"
        trace.append("U3 无无据句 → 终审 fix 不成立，判 pass")

    # ---- U5 前的一道校验：终审不许丢掉有出处的数字（W-R2「保留全部数字」）----
    if raw_answer and verdict in ("pass", "fix", "unreviewed"):
        must = set()
        for c in mounted["claims"]:
            if c["verified"]:
                must |= {n for n in re.findall(r"\d+(?:\.\d+)?", c["text"]) if len(n) >= 2}
        lost = sorted(n for n in must if n not in text)
        if lost:
            trace.append("终审丢了有出处数字 %s → 回退原文（只删无据句）" % "、".join(lost[:6]))
            text = _strip_unsourced(raw_answer, mounted["unsourced"])
            if verdict == "pass" and mounted["unsourced"]:
                verdict = "fix"

    srcs = sources.distinct_sources(mounted)
    if skip_limit:
        # U7 是「按学期成块」的结构化清单，有自己的格式规范，不受 U5 字数上限截断
        if srcs and "来源" not in text:
            text = text.rstrip() + "\n来源：" + formatting._source_line(srcs)
        trace.append("U7 结构化清单 %d 字（清单不受 U5 单条字数上限约束）"
                     % formatting.char_count(text))
    else:
        text = formatting.enforce(text, agent, srcs,
                                  policy=("政策" in text or "学费" in text or "招生" in text))
        trace.append("U5 四段格式化：%d 字（上限 %d）" % (
            formatting.char_count(text), formatting.limit_of(agent)))

    # ---- 画布写死的回答边界（不靠模型自觉）----
    text, why = _phone_guard(text, user_text)
    if why:
        return _u4_result("E_NO_DATA", group, agent, trace, ent, reason_note=why,
                          verdict="no_data")
    text, notes = gaps.postcheck(text, gap_rules or [])
    trace.extend(notes)

    coverage = ("not_covered" if (_says_missing(text) and _is_brushoff(text))
                else ("partial" if (mounted["unsourced"] or _says_missing(text))
                      else "covered"))
    return _result(text, agent=agent, group=group, coverage=coverage, verdict=verdict,
                   srcs=srcs, unsourced=mounted["unsourced"], ent=ent, trace=trace,
                   thinking=thinking)


def _strip_unsourced(answer, unsourced):
    """按句删除无出处的句子（只删不改，符合终审「减法权」）。"""
    if not unsourced:
        return answer
    bad = [u.strip("。；; ") for u in unsourced if u]
    out_lines = []
    for line in (answer or "").splitlines():
        s = line.strip()
        if any(b and (b in s or s in b) for b in bad):
            continue
        out_lines.append(line)
    return "\n".join(out_lines).strip()


# ---------------------------------------------------------------- 画布写死的回答边界
_PHONE_RE = re.compile(r"0\d{2,3}[-－]\d{7,8}|1[3-9]\d{9}")


def _admission_phones():
    """库内登记过的招生号码（只有这些号码是被资料支持的）。"""
    if not kb.available():
        return set()
    try:
        rows = kb._get_conn().execute(
            "SELECT * FROM fact_faq WHERE question LIKE '%电话%' OR answer LIKE '%电话%'"
        ).fetchall()
        rows2 = kb._get_conn().execute("SELECT * FROM fact_contact").fetchall()
    except Exception:                              # noqa: BLE001
        return set()
    out = set()
    for r in list(rows) + list(rows2):
        text = " ".join(str(v) for v in tuple(r) if v)
        if "招生" in text:
            out.update(_PHONE_RE.findall(text))
    return out


# G2 号码纪律触发时的固定改法：给路径不给号码，别让模型把官网号码念给学生
_PHONE_FALLBACK = ("学校的电话在学校官网「招生就业 / 联系我们」栏目公示，"
                   "我这边不直接报号码，以官网最新公示为准。")


def _phone_guard(text, user_text):
    """G2：除 110/120 外不给号码；招生号码仅在学生明确问招生/报考/咨询时允许。"""
    phones = _PHONE_RE.findall(text)
    if not phones:
        return text, None
    asked_admission = any(w in user_text for w in ("招生", "报考", "报名", "咨询"))
    allowed = _admission_phones()
    if asked_admission and all(p in allowed for p in phones):
        return text, None
    return None, "G2：非招生类号码不得给出（原文未收录可核实号码）"


def _coverage_guard(text, user_text, ent):
    """MATRIX-06 写死的回答边界：路径覆盖=未覆盖时，正文必须标未覆盖。"""
    if not ent.get("major") or not kb.available():
        return text, None
    code = kb._MAJOR2CODE.get(ent["major"])
    if not code:
        return text, None
    paths = []
    if "专插本" in user_text or "专升本" in user_text or "插本" in user_text or "升本" in user_text:
        paths.append("专插本")
    if "考编" in user_text or "考公" in user_text or "编制" in user_text:
        paths.append("考编")
    missing = []
    for p in paths:
        try:
            row = kb._get_conn().execute(
                "SELECT coverage FROM maj_path_coverage WHERE major_id=? AND path LIKE ?",
                (code, "%" + p + "%")).fetchone()
        except Exception:                          # noqa: BLE001
            row = None
        if row and row["coverage"] == "未覆盖" and "未覆盖" not in text and "未收录" not in text:
            missing.append(p)
    if not missing:
        return text, None
    add = "；".join("%s现有资料未覆盖（本专业该路径无对口数据）" % p for p in missing)
    return text.rstrip() + "\n" + add + "。", "MATRIX-06：%s 覆盖=未覆盖，已补齐标注" % "、".join(missing)


# ---------------------------------------------------------------- 解析
def _parse_final(judged):
    m = re.search(r"【finalText】\s*(.*?)(?=【trace】|\Z)", judged, re.S)
    return (m.group(1).strip() if m else judged.strip())


def _parse_verdict(judged, final_text=""):
    m = re.search(r"verdict\s*[:：=]?\s*(pass|fix|block)", judged, re.I)
    if m:
        return m.group(1).lower()
    if "未覆盖" in final_text and "建议" in final_text:
        return "block"
    if "部分信息未核实" in judged or "unsourced" in judged.lower():
        return "fix"
    return "pass"


# ---------------------------------------------------------------- 兼容旧接口
def handle(user_text, history, trace=None):
    """兼容 CLI：返回给学生看的最终文本。"""
    logs = [] if trace is None else trace
    res = run(user_text, history, logs)
    history.append({"role": "user", "content": user_text})
    history.append({"role": "assistant", "content": res["answer"]})
    return res["answer"]
