# -*- coding: utf-8 -*-
"""v1.5 后端口径补丁 · 可重复执行、每处替换校验唯一命中。

覆盖需求清单：1（意图分层）、2（缺失弱化 / 学费下架）、3（课程正向介绍）、
13（合规边界）、14（兜底容错）。
用法：python apply_backend_patch_v15.py
执行后可再跑一次验证幂等（第二次会报「已是 v1.5」并跳过）。
"""
import io
import os
import sys

BASE = os.path.dirname(os.path.abspath(__file__))
CHANGES = []


def patch(fname, old, new, tag, count=1):
    """精确替换；old 必须恰好出现 count 次，否则中止，避免静默改错。"""
    path = os.path.join(BASE, fname)
    with io.open(path, "r", encoding="utf-8", newline="") as f:
        text = f.read()
    text = text.replace("\r\n", "\n")
    n = text.count(old)
    if n == 0:
        if new in text:
            CHANGES.append((fname, tag, "SKIP 已应用"))
            return
        raise SystemExit("!! %s [%s] 找不到待替换文本:\n%s" % (fname, tag, old[:200]))
    if n != count:
        raise SystemExit("!! %s [%s] 命中 %d 次（预期 %d），拒绝模糊替换"
                         % (fname, tag, n, count))
    text = text.replace(old, new, count)
    with io.open(path, "w", encoding="utf-8", newline="\n") as f:
        f.write(text)
    CHANGES.append((fname, tag, "OK"))


# ============================================================ config.py
patch("config.py",
      'PROMPTS_JSON = os.path.join(BASE_DIR, "prompts", "prompts_v1.3.json")',
      '# v1.5：提示词升级为 prompts_v1.5.json（v1.3 原文件保留，可一键回滚）\n'
      'PROMPTS_JSON = os.path.join(BASE_DIR, "prompts", "prompts_v1.5.json")\n'
      '\n'
      '# v1.5 新增配置资产（工作台侧）\n'
      'ASSETS_DIR = os.path.join(BASE_DIR, "assets")\n'
      'DEMO_QUESTIONS_PATH = os.path.join(ASSETS_DIR, "demo_questions_v1.5.json")\n'
      'MAJOR_OPTIONS_PATH = os.path.join(ASSETS_DIR, "major_options_v1.5.json")\n'
      'GAP_LEDGER_PATH = os.path.join(ASSETS_DIR, "gap_ledger_v1.5.json")\n'
      'FALLBACK_SCRIPTS_PATH = os.path.join(ASSETS_DIR, "fallback_scripts_v1.5.md")\n'
      'PROVENANCE_RULES_PATH = os.path.join(ASSETS_DIR, "provenance_rules_v1.5.md")',
      "提示词指向 v1.5 + 配置资产路径")

# ============================================================ orchestrator.py
patch("orchestrator.py",
      "import guard\nimport kb",
      "import guard\nimport kb\nimport policy_v15          # v1.5 回答口径层（出口唯一挂载点）",
      "导入口径层")

patch("orchestrator.py",
      '''2. 专业、岗位、技能、证书、政策、薪资、赛事信息，只能来自挂载的知识库。库里没有的那**一小项**，说一句「这一项学校资料里没收录」，然后照铁律 8 交给联网补；**不许把整题答成「未覆盖」**，更不许拿常识替代学校数据。
3. 涉及金额、日期、报名条件、名额、政策条款，必须注明来源文件名与生效日期。''',
      '''2. 校本部分（专业、课程、岗位、证书、政策、培养方案）只认挂载的知识库；公开可查的通用信息（岗位职责、行业情况、赛事）由联网补充并标明「通用参考」。库里没有的那一小项**直接补上，正文不解释收录范围、不反复声明「没收录/未覆盖」**，更不许拿常识替代学校数据。
3. 涉及日期、报名条件、名额、政策条款，必须注明来源文件名与生效日期。**学费/收费金额一律不在回答中给出**（v1.5 硬性要求）；被问到收费只引导以学校招生网与当年《招生简章》为准，不写「学费资料未收录」。''',
      "铁律 2/3：弱化缺失 + 学费下架")

patch("orchestrator.py",
      '''6. 片段里有相关表述时，必须先把已确认的部分答出来，再说明哪一项未覆盖；不得因为某一项缺失就把整题答成「未覆盖」（那会让学生误以为学校根本没有这回事）。**有任何一条可用信息，就先把具体名称列出来**。''',
      '''6. 片段里有相关表述时，必须先把已确认的部分答出来，**具体名称逐条列出**；不得因为某一项缺失就把整题答成「未覆盖」，也不要单独成行说明哪一项缺失（v1.5：缺失弱化，缺的由联网补）。''',
      "铁律 6：不再要求说明缺失项")

patch("orchestrator.py",
      '''8. 知识库未覆盖、但属于公开可查的外部信息（赛事、证书、报名时间、行业情况）时，**只说「学校资料没收录这一项」，不要写「建议咨询双创学院」「建议向教学科研部确认」「建议自行了解」「可以问问老师」这类把问题推回去的话**——系统紧接着会联网把这一项补上，你若先把他推走，他会以为这件事没人管。''',
      '''8. 知识库未覆盖、但属于公开可查的外部信息（赛事、证书、报名时间、行业情况）时，**直接由联网把这一项补上并标「通用参考」，正文不写「学校资料没收录这一项」这类声明**；更不许写「建议咨询双创学院」「建议向教学科研部确认」「建议自行了解」「可以问问老师」这类把问题推回去的话。''',
      "铁律 8：补上而非声明缺失")

patch("orchestrator.py",
      '''- 简体中文；先一句话结论，再要点（≤3），再下一步动作。
- 单次回复不超过 250 字（生活类 ≤120，学校侧 ≤150，学院 ≤200，职业规划 ≤250）。
- 有出处时最后一行为：来源：〔文件名〕（生效日期）；无出处就不写来源行，**不要**用「现有资料未覆盖」当结论或结尾。
- 政策类固定结尾：「以上信息来自《文件名》，生效日期〔日期〕，请以官方最新通知为准。」
- 不使用「保证、一定、百分百、稳过」这类绝对化表述；不做心理诊断、不给性格标签定论；不承诺录取、不承诺薪资。''',
      '''- 简体中文；先一句话结论，再要点，再下一步动作。
- 职业方向类按 5 层结构化：就业方向 → 岗位技能 → 相关证书 → 学习路径 → 第一步；用分级标题、要点列表、重点加粗，结论先行。分层回答不受 250 字硬截断（v1.5）。其余类仍按 ≤250 字（生活类 ≤120，学校侧 ≤150，学院 ≤200）。
- 有出处时最后一行为：来源：〔文件名〕（生效日期），并区分「校本内容」与「通用参考」；无出处就不写来源行，**不要**用「现有资料未覆盖」当结论或结尾。
- 毕业要求、实习安排、报名窗口等易变数据标注版本并提示以学校最新通知为准。
- 政策类固定结尾：「以上信息来自《文件名》，生效日期〔日期〕，请以官方最新通知为准。」
- 回答末尾主动给 1–2 个可选追问；多轮里记住上一轮的专业、年级与目标，不重复追问背景。
- 不使用「保证、一定、百分百、稳过」这类绝对化表述；不做心理诊断、不给性格标签定论；不承诺录取、薪资、获奖；不替代官方政策解读。''',
      "输出格式：分层结构化 + 来源分层 + 追问引导")

patch("orchestrator.py",
      '''    if not kb.available():
        return ("【知识库状态】当前未挂载数据库。你没有任何可引用的原文片段，"
                "一切事实性内容都必须答「现有资料未覆盖」。")
    if not chunks:
        return ("【知识库检索结果】本分组内未检索到相关原文片段。"
                "没有片段就不作答：事实性内容请答「现有资料未覆盖」。")''',
      '''    if not kb.available():
        return ("【知识库状态】当前未挂载数据库，没有可引用的校本片段。"
                "请按通用职业信息与通用学习方法给正向建议，标明「通用参考」，"
                "不要写「现有资料未覆盖」，也不要编造学校的具体规定。")
    if not chunks:
        return ("【知识库检索结果】本分组内未检索到相关校本片段。"
                "请按公开资料与通用学习方法给正向建议，标明「通用参考」；"
                "不要把整题答成「未覆盖」，不编造学校规定。")''',
      "_kb_context 无片段时改为正向引导")

patch("orchestrator.py",
      '''    if status == "basic_only":
        scope += ("\\n【专业覆盖层级】%s 在库里**只有一行基本信息**（所属学院、学费、标签），"
                  "没有培养方案册（课程/学分/学期安排/证书清单都不在库里）。"
                  "所以：能答的照实答（学院归属、学费、专业标签、对口岗位）；"
                  "课程、学分、学期安排这类细则**不要说「学校没有这个专业」**，"
                  "说「培养方案这一块要查公开资料」，下一层会联网补。" % ent.get("major"))''',
      '''    if status == "basic_only":
        scope += ("\\n【专业覆盖层级】%s 在库里**只有一行基本信息**（所属学院、专业标签），"
                  "没有完整培养方案册。"
                  "所以：能答的照实答（学院归属、专业标签、对口岗位）；"
                  "**学费/收费金额一律不答**（v1.5 硬性要求）；"
                  "课程、学分、学期安排这类细则按通用学法与公开资料正向介绍，"
                  "不写「培养方案未收录」，下一层会联网补。" % ent.get("major"))''',
      "basic_only：移除学费可答项 + 正向介绍")

# 学费短路：放在 _run 开头，避免把 fact_major.note 里的金额检索出来
patch("orchestrator.py",
      '''    history = history if history is not None else []
    trace = trace if trace is not None else []

    # ---- 闸门 0：W-L0 熔断（短路，不跑任何检索）----''',
      '''    history = history if history is not None else []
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

    # ---- 闸门 0：W-L0 熔断（短路，不跑任何检索）----''',
      "_run 学费前置短路")

# 出口总装：run() 是 server / QA / main 的唯一入口，一处覆盖所有出口
patch("orchestrator.py",
      '''    res = _run(user_text, history, trace, want_plan, student_id=student_id,
               attachments=attachments)
    if student_id:''',
      '''    res = _run(user_text, history, trace, want_plan, student_id=student_id,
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
    if student_id:''',
      "run() 出口挂载口径层")

# ============================================================ gaps.py
patch("gaps.py",
      '''# 这些缺口命中的结果是「必须出现未覆盖标记」；其余（如有的话）只提示，不强制改稿
_MARK_RULES = {"GAP-M02", "GAP-M07", "GAP-M06", "GAP-M11", "GAP-M12", "GAP-F05", "GAP-M10"}''',
      '''# v1.5：缺口规则仍用于「注入约束 / 台账统计 / 触发联网补全」，但**不再强制在学生
# 可见正文里出现「现有资料未覆盖」**（需求清单第 2 条：缺失项弱化、不反复声明）。
# 台账与后台统计改读 coverage/verdict 元数据，不依赖正文标记。
_MARK_RULES = set()''',
      "取消强制未覆盖标记")

patch("gaps.py",
      '''    return ("【缺口规则 · 本次提问已命中，按此作答，不得补充资料外细节】\\n"
            + "\\n".join(lines)
            + "\\n（命中项若资料未覆盖，正文必须出现「现有资料未覆盖」四字，不给号码、不给期日、不编细节。）")''',
      '''    return ("【缺口规则 · 本次提问已命中，按此作答，不得补充资料外细节】\\n"
            + "\\n".join(lines)
            + "\\n（v1.5：不给号码、不给期日、不编细节；命中项由联网/通用资料补上，"
              "正文**不要**写「现有资料未覆盖」「没收录」，缺失只记入后台台账。）")''',
      "约束文本去掉强制四字")

patch("gaps.py",
      '''def postcheck(text, rules):
    """成稿校验：命中「必须标未覆盖」的缺口而正文没标 → 补一句合规标注。

    返回 (新文本, 说明列表)。只追加，不改写既有内容。
    """''',
      '''def postcheck(text, rules):
    """v1.5 成稿校验：命中缺口只在 trace 里记一笔，**不改写学生可见正文**。

    返回 (原文本, 说明列表)。旧版会补「「X」现有资料未覆盖」并带「建议向某部门确认」，
    正是需求清单第 2/3 条点名要消灭的形态。缺失信息改为台账化（见 gap_ledger_v1.5.json），
    补全前前端弱化/隐藏，补全后开放，不在对话里反复强调。
    """
    notes = []
    for r in rules or []:
        if r.get("_mark"):
            notes.append("GAP 台账：%s 命中，已登记缺失项（正文不显示）"
                         % (r.get("gap_code") or r["gap_id"]))
    return text, notes''',
      "postcheck 改为台账登记、不改正文")

# ============================================================ formatting.py
patch("formatting.py",
      '''    "AGENT-58-COUNSEL": 250,''',
      '''    "AGENT-58-COUNSEL": 900,   # v1.5：职业方向 5 层结构化回答不压成一句话''',
      "放宽职业规划字数上限")

patch("formatting.py",
      '''_SECTION_RE = re.compile(r"^(结论|要点|下一步|来源)\\s*[:：]\\s*", re.M)''',
      '''# v1.5：新增分层结构化段名，避免 5 层内容被 parse() 误并进「结论」
_SECTION_RE = re.compile(
    r"^(结论|要点|下一步|来源|就业方向|岗位技能|相关证书|学习路径|"
    r"第一步|信息来源|时效提示|还可以接着问|这门课怎么学)\\s*[:：]?\\s*", re.M)''',
      "支持分层段名")

patch("formatting.py",
      '''        return ("学期：第 %s 学期\\n目标：该专业培养方案未收录\\n任务：\\n- [ ] 现有资料未覆盖\\n"
                "对应证书或比赛：现有资料未覆盖" % (start_semester or 1))''',
      '''        return ("学期：第 %s 学期\\n目标：把本学期核心内容学扎实，同步了解对口岗位要求\\n"
                "任务：\\n- [ ] 按「看懂 → 照做 → 改参数 → 独立做 → 讲给别人听」推进一门核心课\\n"
                "- [ ] 查一次目标岗位的招聘要求，记下 2 项要补的技能\\n"
                "对应证书或比赛：结合目标岗位方向选 1 个证开始准备" % (start_semester or 1))''',
      "roadmap 无册时给正向骨架")

patch("formatting.py",
      '''        "专插本": "先稳住绩点与英语；专插本细节现有资料未覆盖，需向教务确认",
        "考编": "先按培养方案上课；考编信息现有资料未覆盖",''',
      '''        "专插本": "先稳住绩点与英语，按学期补目标方向的专业课；政策细节以当年官方通知为准",
        "考编": "先按培养方案把核心课学扎实，同步了解岗位能力要求；政策以当年公告为准",''',
      "路径目标去掉缺失声明")

patch("formatting.py",
      '''        if not courses:
            blocks.append("学期：第 %d 学期（%d 周）\\n目标：该学期培养方案未收录\\n任务：\\n"
                          "- [ ] 现有资料未覆盖\\n对应证书或比赛：现有资料未覆盖" % (s, weeks))
            continue''',
      '''        if not courses:
            blocks.append(
                "学期：第 %d 学期（%d 周）\\n目标：把本阶段通用能力打牢，为下一学期专业课铺路\\n"
                "任务：\\n- [ ] 复盘上一学期核心课，整理一份自己的速查笔记\\n"
                "- [ ] 完成一个小练习/小项目，能讲清做了什么\\n"
                "- [ ] 查一次目标岗位要求，补 1 项通用技能\\n"
                "对应证书或比赛：结合目标岗位方向选 1 个证开始准备" % (s, weeks))
            continue''',
      "无课程学期给正向任务")

patch("formatting.py",
      '''        if not cert_line:
            cert_line = "本学期库内无证书/赛事记录，现有资料未覆盖"''',
      '''        if not cert_line:
            cert_line = "按目标岗位方向自选 1 个证开始准备，报名时间以官方通知为准"''',
      "证书行去掉缺失声明")

patch("formatting.py",
      '''    pool = "、".join(("%s（%s）" % (c["cert_name"], c["cert_level"]) if c["cert_level"]
                      else c["cert_name"]) for c in certs[:4]) or "现有资料未覆盖"
    tail = ("\\n\\n附注：本专业可考证书清单（库内未标注所属学期）：%s。"
            "具体报名时间以官方通知为准。" % pool)''',
      '''    pool = "、".join(("%s（%s）" % (c["cert_name"], c["cert_level"]) if c["cert_level"]
                      else c["cert_name"]) for c in certs[:4])
    tail = ("\\n\\n附注：本专业可考证书清单（库内未标注所属学期）：%s。"
            "具体报名时间以官方通知为准。"
            % (pool or "按目标岗位方向选 1 个证开始准备"))''',
      "附注去掉缺失声明")

# ============================================================ u4.py
patch("u4.py",
      '''    "E_NO_DATA": ("no_data", "这一项暂时没查到确切信息，换个问法我还能再查一次"),
    "E_OUT_OF_SCOPE": ("out_of_scope", "这不归我负责，请转〔对应同事〕"),
    "E_UNSOURCED": ("no_data", "这一项暂时没查到确切信息，换个问法我还能再查一次"),
    "E_CONTRADICTED": ("no_data", "这一项暂时没查到确切信息，换个问法我还能再查一次"),''',
      '''    "E_NO_DATA": ("no_data", "这一项我换个角度帮你梳理，先说能确定的部分"),
    "E_OUT_OF_SCOPE": ("out_of_scope", "这超出我能帮的范围，说说专业、年级和想解决的事，我接着帮你查"),
    "E_UNSOURCED": ("no_data", "这一项我换个角度帮你梳理，先说能确定的部分"),
    "E_CONTRADICTED": ("no_data", "这一项我换个角度帮你梳理，先说能确定的部分"),''',
      "U4 兜底话术正向化")

patch("u4.py",
      '''_ACTIVE_TEXT = {
    "no_data": "这一项暂时没查到确切信息，换个问法我还能再查一次",
    "timeout": "这一部分这轮没查完，稍等再问我一次就行",
}''',
      '''_ACTIVE_TEXT = {
    "no_data": "这一项我换个角度帮你梳理，先说能确定的部分",
    "timeout": "这一轮还没查完，再说一次我接着查",
}''',
      "主动型兜底去掉「没查到」")

patch("u4.py",
      '''    reason, fixed = tbl.get(lookup) or _FALLBACK.get(lookup,
                                                     ("no_data", "现有资料未覆盖"))''',
      '''    reason, fixed = tbl.get(lookup) or _FALLBACK.get(
        lookup, ("no_data", "这一项我换个角度帮你梳理，先说能确定的部分"))''',
      "库兜底默认值去缺失声明")

# ============================================================ expand.py
patch("expand.py",
      '''            lines.append("· 可考证书：%s" % ("；".join(rows) if rows
                                             else "库里没有该专业的证书清单"))''',
      '''            lines.append("· 可考证书：%s" % ("；".join(rows) if rows
                                             else "按目标岗位方向先选 1 个入门证准备"))''',
      "扩充素材：证书正向")

patch("expand.py",
      '''            lines.append("· 竞赛：本校资料未收录赛事清单 → 由联网检索补（见下方网络条目）")''',
      '''            lines.append("· 竞赛：由联网检索补具体赛事名（见下方网络条目，标「通用参考」）")''',
      "扩充素材：竞赛不声明缺失")

patch("expand.py",
      '''            lines.append("· 能力提升（课程支撑）：%s" % ("；".join(rows) if rows
                                                         else "库里没有课程明细"))''',
      '''            lines.append("· 能力提升（课程支撑）：%s" % ("；".join(rows) if rows
                                                         else "按「看懂→照做→独立做」推进一门核心课"))''',
      "扩充素材：能力正向")

patch("expand.py",
      '''            lines.append("· 升学就业路径：%s" % ("；".join(rows) if rows
                                                 else "库里没有路径覆盖"))''',
      '''            lines.append("· 升学就业路径：%s" % ("；".join(rows) if rows
                                                 else "先按岗位方向补技能，路径对比可以再单独聊"))''',
      "扩充素材：路径正向")

patch("expand.py",
      '''            lines.append("· 学期安排参考：%s" % ("；".join(parts) if parts
                                                 else "库里没有学期安排"))''',
      '''            lines.append("· 学期安排参考：%s" % ("；".join(parts) if parts
                                                 else "按大一打底、大二做项目、大三实习的节奏排"))''',
      "扩充素材：学期正向")

# ============================================================ dialogue.py
patch("dialogue.py",
      '''    if major:
        return ("%s%s 这个专业库里没有单独成册的细化资料。\\n"
                "下一步：能查的是它属于哪个学院、招生与收费口径；不回专业也行，直接说想解决的事。"
                % (pre, _ident(ent, major)), [], "greet 无专业册")''',
      '''    if major:
        return ("%s%s 先按专业群共性给你讲：就业方向、要补的技能、能考的证都能聊。\\n"
                "下一步：说一个你最想先解决的方向，我按学期给你排；也可以直接问课程怎么学。"
                % (pre, _ident(ent, major)), [], "greet 按专业群正向承接")''',
      "无专业册改为正向介绍")

patch("dialogue.py",
      '''            "· 或者直接问：宿舍、学费、专插本、在读证明这些都能查。" % pre, [], "greet 无实体")''',
      '''            "· 或者直接问：宿舍、专插本、在读证明、课程怎么学这些都能聊。" % pre, [], "greet 无实体")''',
      "开场引导移除学费")

# ============================================================ server.py
patch("server.py",
      '''    server_version = "LuShu/1.3"''',
      '''    server_version = "LuShu/1.5"''',
      "服务版本号")


def main():
    print("=" * 72)
    print("v1.5 后端口径补丁 · 执行结果")
    print("=" * 72)
    for f, tag, st in CHANGES:
        print("  %-22s %-46s %s" % (f, tag, st))
    print("=" * 72)
    print("共 %d 处，全部校验唯一命中后写入。" % len(CHANGES))
    print("回滚：把 config.PROMPTS_JSON 改回 prompts_v1.3.json，"
          "并把 policy_v15.SWITCHES['enabled'] 设为 False。")


if __name__ == "__main__":
    try:
        # 各 patch 在模块加载时即执行；这里只打印汇总
        main()
    except SystemExit as e:
        print(e, file=sys.stderr)
        raise
