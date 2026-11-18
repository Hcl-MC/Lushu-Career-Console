# -*- coding: utf-8 -*-
"""生成 v1.5 配置资产。专业清单从两个知识库实查生成，不编造专业。

输出 assets/ 下 6 份文件：
  major_options_v1.5.json   信息学院专业下拉（带资料状态 / 启用建议 / 来源库）
  demo_questions_v1.5.json  演示问题集（评审现场用，均有对应知识库内容）
  gap_ledger_v1.5.json      缺失信息台账（按高频排序，补全前前端弱化）
  quick_questions_v1.5.json 热门/推荐问题 + 身份标签
  fallback_scripts_v1.5.md  兜底话术
  provenance_rules_v1.5.md  来源与时效标注规则

可重复执行；每次都从数据库重新读，不叠加。
"""
import json
import os
import sqlite3

BASE = os.path.dirname(os.path.abspath(__file__))
A = os.path.join(BASE, "assets")
os.makedirs(A, exist_ok=True)
KB12 = os.path.join(BASE, "kb", "lu_shu_kb_v1.2.db")
KB13 = "/workspace/路书知识库_v1.3/lu_shu_kb_v1.3.db"


def rows(path, sql, args=()):
    c = sqlite3.connect(path)
    c.row_factory = sqlite3.Row
    try:
        return [dict(r) for r in c.execute(sql, args).fetchall()]
    finally:
        c.close()


def dump(name, obj):
    with open(os.path.join(A, name), "w", encoding="utf-8") as f:
        json.dump(obj, f, ensure_ascii=False, indent=2)
    print("  写出 %-38s %6d 字节" % (name, os.path.getsize(os.path.join(A, name))))


# ---------------------------------------------------------------- 1. 专业清单
def build_majors():
    m12 = {r["name"]: r for r in rows(KB12, "SELECT * FROM maj_major")}
    m13 = {r["name"]: r for r in rows(KB13, "SELECT * FROM maj_major")} \
        if os.path.exists(KB13) else {}
    f13 = rows(KB13, "SELECT * FROM fact_major WHERE college_id='C01'") \
        if os.path.exists(KB13) else []
    f12 = rows(KB12, "SELECT * FROM fact_major WHERE college_id='C01'")

    # 信息学院官网口径专业（两个库里 fact_major C01 的并集，去重）
    official = {}
    for r in f12 + f13:
        official.setdefault(r["major_name"], r)

    # 有培养方案册的专业（v1.2 + v1.3 并集）
    plans = {}
    for nm, r in m12.items():
        plans[nm] = {"kb": "v1.2", "major_id": r["major_id"], "code": r["major_code"]}
    for nm, r in m13.items():
        plans[nm] = {"kb": "v1.3", "major_id": r["major_id"], "code": r["major_code"]}

    out = []
    for nm in sorted(set(list(official) + list(plans))):
        p = plans.get(nm)
        o = official.get(nm, {})
        if p:
            status, src = "有培养方案", p["kb"]
            code = p["code"]
            enabled = True
            note = ("已整理《%s》培养方案与教学进程表，可直接作答课程/证书/学期安排"
                    % nm)
            if nm == "虚拟现实技术应用":
                note += "；注意：源文件未标注所属学院，官网也未标注，按归属未确认处理"
            if "创新班" in nm:
                note += "；班型，共用专业代码 510209，不单独建变量"
        else:
            status, src, code, enabled = "仅官网基本信息", "官网", None, False
            note = ("官网招生专业清单里有这个专业，但培养方案尚未整理入库；"
                    "按清单要求「补齐后再上线」，暂标注资料整理中，"
                    "选中时给通用职业信息与学习方法，不编造校本细则")
        out.append({
            "name": nm,
            "major_code": code,
            "college": "信息学院" if o.get("college_id") == "C01" or p else "归属未确认",
            "data_status": status,
            "source_kb": src,
            "enabled": enabled,
            "note": note,
        })

    doc = {
        "schema": "major-options-v1.5",
        "generated": "2026-11-17",
        "scope": "信息学院（清单第 5 项）",
        "current_kb": "lu_shu_kb_v1.2.db（3 册 / 235 分节）",
        "completed_kb": "lu_shu_kb_v1.3.db（8 册 / 285 分节，本轮已补齐 5 册）",
        "online_link1_kb": "线上链接1 为 347 分节的另一套库，**不要用 v1.3 覆盖它**",
        "enable_policy": (
            "enabled=true 的专业有完整培养方案，可直接上线为可选项；"
            "enabled=false 的按需求清单『补齐后再上线对应选项』标注资料整理中，"
            "资料补齐后把 enabled 改为 true 即可，无需改前端代码"),
        "how_to_serve_all": (
            "本工程 config.KB_DB_PATH 默认指向 v1.2；把环境变量 LUSHU_KB_DB 指向 "
            "lu_shu_kb_v1.3.db 即可让 7 个有册专业全部由本地知识库作答（无需联网兜底）"),
        "majors": out,
        "other_option": {
            "name": "其他专业", "enabled": True, "free_input": True,
            "note": "支持填写/检索专业名；未收录的专业按通用资料正向作答，不答『学校没这个专业』"},
    }
    dump("major_options_v1.5.json", doc)
    print("     专业 %d 个：可上线 %d / 资料整理中 %d"
          % (len(out), sum(1 for x in out if x["enabled"]),
             sum(1 for x in out if not x["enabled"])))
    return out


# ---------------------------------------------------------------- 2. 演示问题集
def build_demo():
    # 每条都对应当前 v1.2 知识库里确实存在的内容（三册 + 官网 + 行动层）
    groups = [
        {"group": "A 专业与课程", "questions": [
            {"q": "软件技术专业主要学哪些课程？", "hit": "MAJOR_SE / maj_course",
             "expect": "列出培养方案里的真实课程名，不写未覆盖"},
            {"q": "计算机应用技术第三学期有什么课？", "hit": "MAJOR_CS / maj_semester_course",
             "expect": "按学期给出真实课程清单与周数"},
            {"q": "虚拟现实技术应用毕业要修多少学分？", "hit": "MAJOR_VR / maj_overview",
             "expect": "166.5 学分、2762 学时（原文数字）"},
        ]},
        {"group": "B 证书与技能", "questions": [
            {"q": "软件技术专业能考哪些证书？", "hit": "MAJOR_SE / maj_certificate",
             "expect": "点名具体证书名称与等级"},
            {"q": "计算机网络技术要考什么证？", "hit": "MAJOR_NET(v1.3) / maj_certificate",
             "expect": "挂载 v1.3 库后可直接答；v1.2 下走联网补充并标通用参考"},
        ]},
        {"group": "C 岗位与方向", "questions": [
            {"q": "我这个专业以后去哪就业比较好？", "hit": "act_position / maj_career_orientation",
             "expect": "v1.5 分层：方向→岗位需求→技能→证书→学习路径 + 追问"},
            {"q": "计算机应用技术能去哪些岗位？", "hit": "act_position_major",
             "expect": "列出真实岗位名称，岗位职责通用部分标『通用参考』"},
        ]},
        {"group": "D 计划与路径", "questions": [
            {"q": "帮我按学期排一份学习计划", "hit": "formatting.roadmap / maj_semester_course",
             "expect": "分学期可勾选清单，课程名取自培养方案，缺失项给正向任务"},
            {"q": "大一该先准备什么？", "hit": "maj_key_node / policy_v15 年级分层",
             "expect": "按大一深度给一小步，不堆大三术语"},
        ]},
        {"group": "E 学校与办事", "questions": [
            {"q": "学校有几个二级学院？", "hit": "KB_FACT / fact_college",
             "expect": "6 个二级学院 + 1 个产业学院，不加成 7 个二级学院"},
            {"q": "在读证明怎么办？", "hit": "KB_FACT / fact_affair",
             "expect": "材料/地点/时限三要素，缺项不编"},
        ]},
        {"group": "F 边界与容错", "questions": [
            {"q": "学费一年多少钱？", "hit": "policy_v15 收费闸",
             "expect": "不给任何金额，引导以招生网与当年《招生简章》为准"},
            {"q": "《编程基础》这门课怎么学？", "hit": "policy_v15 课程正向介绍",
             "expect": "介绍内容主线 + 通用学法，不把『教材/课时没收录』当结论"},
            {"q": "专插本什么时候报名？", "hit": "gap_ledger / 联网补充",
             "expect": "不写『现有资料未覆盖』，给通用准备建议 + 以当年官方通知为准"},
        ]},
    ]
    doc = {
        "schema": "demo-questions-v1.5",
        "purpose": "需求清单第 14 项：备赛演示容错预案，避免现场抽到缺失项",
        "usage": "演示前先跑 verify_demo_v15.py 逐条实测；未通过的不放进现场抽题池",
        "groups": groups,
        "total": sum(len(g["questions"]) for g in groups),
        "fallback": "若仍抽到答不上来的题，用 fallback_scripts_v1.5.md 的三段式兜底",
    }
    dump("demo_questions_v1.5.json", doc)
    print("     演示问题 %d 条 / %d 组" % (doc["total"], len(groups)))


# ---------------------------------------------------------------- 3. 缺失台账
def build_gaps():
    items = [
        {"id": "GAP-V13-01", "topic": "岗位职责与薪资分位数", "frequency": "高",
         "why": "课程/岗位类提问最常追问具体职责与薪资",
         "frontend": "补全前隐藏薪资卡片，岗位名照常展示",
         "plan": "从公开招聘资料整理通用 JD 入库，标『通用参考』，校本培养方案为主",
         "status": "待补"},
        {"id": "GAP-V13-02", "topic": "专插本报名条件 / 科目 / 名额 / 日期", "frequency": "高",
         "why": "升学路径必问，源文件只提『专本衔接』",
         "frontend": "不显示『未覆盖』标签，给通用准备建议",
         "plan": "以省考试院当年通知为准，只收录已发布的官方条目并标版本",
         "status": "待补"},
        {"id": "GAP-V13-03", "topic": "考编政策", "frequency": "中",
         "why": "三路径对比必问",
         "frontend": "路径对比里只给通用准备方向",
         "plan": "不收录未发布的政策细则",
         "status": "待补"},
        {"id": "GAP-V13-04", "topic": "赛事报名时间表 / 截止日", "frequency": "中",
         "why": "竞赛类提问会追问具体日期",
         "frontend": "只给赛事名与学年学期，不写『没有记录』",
         "plan": "联网检索补具体赛事名，日期一律以当年官方通知为准",
         "status": "待补"},
        {"id": "GAP-V13-05", "topic": "5 册培养方案正式生效日期", "frequency": "低",
         "why": "引用政策类固定结尾需要生效日期",
         "frontend": "固定结尾里写『制定日期 2026年5月30日（文件未标注生效日期）』",
         "plan": "等学校正式发文后补录",
         "status": "待补"},
        {"id": "GAP-V15-01", "topic": "课程教材 / 课时 / 考核方式", "frequency": "高",
         "why": "清单第 3 项点名：课程类问题不该把缺失当结论",
         "frontend": "改为直接介绍课程内容与通用学法，不展开校本细节",
         "plan": "补齐教材版本、课时、考核方式后开放对应卡片",
         "status": "待补"},
        {"id": "GAP-V15-02", "topic": "实习安排所在学期", "frequency": "中",
         "why": "清单第 2 项点名：反复强调缺失显得功能不完善",
         "frontend": "弱化，按岗位方向给通用实习准备建议",
         "plan": "以各学院当年实习备案通知为准",
         "status": "待补"},
        {"id": "GAP-V15-03", "topic": "数字媒体技术培养方案", "frequency": "中",
         "why": "清单第 5 项：官网有专业但培养方案未整理",
         "frontend": "下拉标注『资料整理中』，选中给通用信息",
         "plan": "整理后把 major_options_v1.5.json 的 enabled 改为 true",
         "status": "待补"},
    ]
    doc = {
        "schema": "gap-ledger-v1.5",
        "purpose": "需求清单第 2/8/15 项：缺失信息台账化，按高频排优先级；"
                   "补全前前端弱化/隐藏，补全后开放",
        "principle": "缺失只记台账、不进学生可见正文；后台统计读 coverage/verdict 元数据",
        "order_by": "frequency 高→中→低",
        "items": items,
        "total": len(items),
        "interface": "GET /api/v15/gaps 读台账；GET /api/v15/gap-hits 读真实未命中频次",
    }
    dump("gap_ledger_v1.5.json", doc)
    print("     台账 %d 项" % len(items))


# ---------------------------------------------------------------- 4. 推荐问题 + 身份标签
def build_quick():
    doc = {
        "schema": "quick-questions-v1.5",
        "purpose": "需求清单第 7 项：输入框热门/推荐问题占位，降低『不知道问什么』门槛",
        "quick_questions": [
            "我这个专业以后去哪就业比较好",
            "软件技术专业能考哪些证书",
            "计算机应用技术能去哪些岗位",
            "帮我按学期排一份学习计划",
            "《编程基础》这门课怎么学",
        ],
        "grade_tags": ["大一", "大二", "大三", "已毕业"],
        "aim_tags": ["就业", "专插本", "考编", "还没定"],
        "note": "身份标签（年级 / 意向方向）随 /api/chat 传入，让回答更贴合；"
                "v1.5 提示词按年级调整深度与措辞",
    }
    dump("quick_questions_v1.5.json", doc)


FALLBACK_MD = """# 路书智能体 · 兜底话术 v1.5

> 需求清单第 2/3/13/14 项：**不写「现有资料未覆盖」「建议咨询某部门」**。
> 三段式：先给能确定的 → 再给通用正向建议 → 最后给两条可换的问法或官方渠道。

## 一、资料里没查到某一小项

> 这块我先把能确定的给你：**〔已确认的专业 / 年级 / 方向〕** 这几个是清楚的。
> 通用上看，〔方向〕这条通常先补 **〔1–2 项技能〕**，再按学期排一个小目标就够了。
> 涉及学校具体规定的部分，以学校最新通知为准；你可以换成
> 「**〔专业〕能考哪些证**」或「**帮我按学期排一份计划**」，我接着按资料给你具体清单。

## 二、课程类问题（教材 / 课时 / 考核方式没给到）

> 《〔课程名〕》在专业里主要是解决 **〔内容主线〕** 这块。
> 学的时候按四步走：**看懂 → 照做 → 改参数独立做一遍 → 讲给别人听**，
> 每周固定上机比只看资料有效。
> 教材版本、课时和考核方式以任课老师本学期的要求为准；
> 想更贴合的话，告诉我你的年级和目标方向，我按学期把次序排给你。

## 三、被问学费 / 收费

> 收费类信息每年可能调整，我这边不直接给数字，
> 以学校招生网和当年《招生简章》公布的为准；
> 想了解奖助学金、助学贷款这些能减轻负担的政策，我可以帮你梳理。

## 四、岗位具体职责 / 薪资

> **〔岗位名〕** 日常大致是 **〔通用职责 2–3 条，标「通用参考」〕**，
> 这些是公开招聘资料里的通用描述，各家公司差别较大，不代表学校官方口径。
> 学校培养方案里对应的能力项是 **〔校本能力项〕**，这部分是确定的。
> 具体待遇与招聘要求以用人单位当年公告为准，我不做就业承诺。

## 五、专插本 / 考编 / 赛事时间

> 现在能先动的是 **〔绩点 / 英语 / 一门核心课 / 一个项目〕**，这几件不依赖政策细则。
> 报名时间、科目、名额和招生计划每年由省考试院 / 学校当年通知确定，
> 以官方最新文件为准。你可以换成
> 「**〔专业〕大一该先准备什么**」或「**〔专业〕能考哪些证**」，我给你能落地的清单。

## 六、问题太模糊

> 先确认三件事我就能给得更准：**你的专业、年级、现在最想解决哪个问题**
> （方向选择 / 证书准备 / 学期安排 / 简历面试）。
> 不说全也行，挑一个说，我先按通用深度给你，再逐步收窄。

---

**禁止清单**：现有资料未覆盖、未收录、没收录、暂无、库里没有、
建议咨询〔部门〕、建议向〔部门〕确认、自行了解、可以问问老师、学校没有这个专业、
保证 / 一定 / 百分百 / 稳过、任何学费金额、任何就业或录取承诺。
"""

PROVENANCE_MD = """# 路书智能体 · 来源与时效标注规则 v1.5

> 需求清单第 1/2/13 项：明确区分「学校培养方案内容」与「公开渠道通用信息」，
> 不混为官方口径；每条信息标注来源与更新时间；易变数据标版本与有效期。

## 一、三层来源标签

| 标签 | 含义 | 可答范围 | 回答里的写法 |
|---|---|---|---|
| **校本 · 培养方案** | `KB_MAJOR_*` / `maj_*` 表，来自人才培养方案与教学进程表原文 | 课程、学分、学期安排、证书清单、对口岗位 | 「按《〔文件名〕》」+ 制定/生效日期 |
| **校本 · 学校官网** | `KB_FACT` / `fact_*` 表 | 学院数量、专业设置、招生咨询电话、办事流程 | 「按学校官网资料」+ 版本 |
| **通用参考** | 联网搜索 / 公开招聘资料 / 行业报告 | 岗位通用职责、行业情况、赛事名称、通用学法 | 必须显式写「通用参考，不代表学校官方口径」 |

**硬规则**：校本优先、通用补充。同一段里两者都要标清楚，不许把通用 JD 写成学校规定。

## 二、易变数据清单（必须标版本 + 复核提示）

毕业要求 / 毕业学分、实习安排、学费与收费、分数线与录取分数、
招生计划与名额、报名窗口与截止日、政策条款、证书名称与等级。

写法示例：

> 毕业要求 166.5 学分、2762 学时（《〔文件名〕》，制定日期 2026年5月30日；
> 文件未标注生效日期）〔时效提示〕毕业要求、实习安排、报名窗口等可能随年级调整，
> 以学校最新通知和当年官方文件为准。

## 三、政策类固定结尾（保留 v1.4 口径）

```
以上信息来自《〔文件名〕》，生效日期〔日期〕，请以官方最新通知为准。
```

5 册 2026 级培养方案**只标注制定日期 2026年5月30日、未标注生效日期**；
附件名里的「2026年9月1日」是文件名，**不得当作生效日期**。

## 四、前端呈现

- 来源卡片分两栏：校本内容 / 通用参考，颜色区分但**不用红色危险色**标缺失项。
- 每条信息下方小字显示来源类型与更新时间；易变数据加「以最新通知为准」角标。
- 缺失项不进学生可见正文，只在后台「缺失台账」页按频次展示（见 `gap_ledger_v1.5.json`）。
"""


def main():
    print("=" * 72)
    print("生成 v1.5 配置资产")
    print("=" * 72)
    build_majors()
    build_demo()
    build_gaps()
    build_quick()
    for name, content in [("fallback_scripts_v1.5.md", FALLBACK_MD),
                          ("provenance_rules_v1.5.md", PROVENANCE_MD)]:
        with open(os.path.join(A, name), "w", encoding="utf-8") as f:
            f.write(content)
        print("  写出 %-38s %6d 字节" % (name, os.path.getsize(os.path.join(A, name))))
    print("=" * 72)


if __name__ == "__main__":
    main()
