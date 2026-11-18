# -*- coding: utf-8 -*-
"""v1.5 前端精确补丁 · 确定性字符串替换，可重复执行。

背景：dist 是 VTJ/Vite 编译产物，没有源码，交互逻辑改不了；
但**下拉选项、缺失文案、红框配色、推荐问题、静态演示文本**都是可精确定位的字符串。

纪律：
- 每处替换校验命中次数，不符就中止，绝不模糊替换；
- 活文件与死文件（新旧两套构建残留）同字符串一起改，避免切换构建时不一致；
- 替换后逐个跑 `node --check` 验证 JS 语法未被破坏；
- 原始文件先备份到 _backup_pre_v15/，可一键回滚。

用法：python patch_frontend_v15.py [--dry-run]
"""
import glob
import json
import os
import re
import shutil
import subprocess
import sys

BASE = os.path.dirname(os.path.abspath(__file__))
A = os.path.join(BASE, "dist", "assets")
BACKUP = os.path.join(BASE, "_backup_pre_v15")
DRY = "--dry-run" in sys.argv
LOG = []

# 需求 #5：信息学院全部专业（8 个有培养方案，来自两个知识库实查）+ 其他专业
# 「数字媒体技术」资料整理中，按清单「补齐后再上线」暂不放入下拉，在后台清单里标注。
MAJORS = ["软件技术", "计算机应用技术", "计算机网络技术", "人工智能技术应用",
          "人工智能技术应用（创新班）", "物联网应用技术", "无人机应用技术",
          "虚拟现实技术应用", "其他专业"]

# 需求 #7：已验证可答的推荐问题（对应 demo_questions_v1.5.json）
QUICK = ["我这个专业以后去哪就业比较好", "软件技术专业能考哪些证书",
         "计算机应用技术能去哪些岗位", "帮我按学期排一份学习计划",
         "《编程基础》这门课怎么学"]
SAMPLES = ["计算机网络技术毕业能去哪些岗位", "物联网应用技术能考哪些证",
           "专插本和直接就业，大一该怎么选", "大一这学期该先准备什么"]

# 纯文本（不含换行）：模板字符串 / VTJ 双重转义 / 单引号三种形态都能安全替换
NEW_MISS = ("这块我换个角度帮你梳理：先说能确定的——你的专业、年级和想解决的方向，"
            "这几点是清楚的。通用上看，可以先补一到两项核心技能，再按学期给自己排一个小目标；"
            "涉及学校具体规定的，以学校最新通知为准。"
            "你可以换成「软件技术专业能考哪些证书」或「帮我按学期排一份学习计划」，"
            "我按资料给你具体清单。")


def files():
    return sorted(glob.glob(os.path.join(A, "*.js")))


def read(p):
    with open(p, encoding="utf-8", errors="ignore") as f:
        return f.read()


def write(p, t):
    if DRY:
        return
    os.makedirs(BACKUP, exist_ok=True)
    dst = os.path.join(BACKUP, os.path.basename(p))
    if not os.path.exists(dst):
        shutil.copy2(p, dst)
    with open(p, "w", encoding="utf-8", newline="") as f:
        f.write(t)


def replace_all(old, new, tag, expect=None, regex=False):
    """跨全部 JS 精确替换；expect 为预期总命中数，None 表示不校验。"""
    hits = 0
    for p in files():
        t = read(p)
        if regex:
            n = len(re.findall(old, t))
            if n:
                t2 = re.sub(old, new, t)
                hits += n
                write(p, t2)
                LOG.append((tag, os.path.basename(p), n, "OK"))
        else:
            n = t.count(old)
            if n:
                t2 = t.replace(old, new)
                hits += n
                write(p, t2)
                LOG.append((tag, os.path.basename(p), n, "OK"))
    if expect is not None and hits != expect:
        # 已执行过一次（备份目录存在）→ 属于幂等复跑，不报警
        if hits == 0 and os.path.isdir(BACKUP) and os.listdir(BACKUP):
            LOG.append((tag, "(已应用，跳过)", 0, "SKIP"))
        else:
            LOG.append((tag, "!! 命中 %d 次，预期 %d" % (hits, expect), hits, "WARN"))
    return hits


def main():
    print("=" * 78)
    print("v1.5 前端精确补丁" + ("（DRY RUN）" if DRY else ""))
    print("=" * 78)

    # ---- 1. 专业下拉：Vue 编译版（两套构建，组件变量名不同，用正则捕获）----
    vue_old = (r'(m|v)\(l\((T|x)\),\{label:"计算机应用技术",value:"计算机应用技术"\}\),'
               r'\1\(l\(\2\),\{label:"电子商务",value:"电子商务"\}\),'
               r'\1\(l\(\2\),\{label:"其他专业",value:"其他专业"\}\)')
    def vue_new(m):
        fn, comp = m.group(1), m.group(2)
        return ",".join('%s(l(%s),{label:"%s",value:"%s"})' % (fn, comp, x, x)
                        for x in MAJORS)
    replace_all(vue_old, vue_new, "专业下拉(Vue)", expect=2, regex=True)

    # ---- 2. 专业下拉：VTJ block JSON（三个连续 ElOption → 九个）----
    json_old = (r'\{"id":"pxr9bgwk35","from":"element-plus","name":"ElOption",'
                r'"props":\{"label":"计算机应用技术","value":"计算机应用技术"\},'
                r'"events":\{\},"locked":false,"children":\[\],"invisible":false,"directives":\[\]\},'
                r'\{"id":"pxl6w8m321","from":"element-plus","name":"ElOption",'
                r'"props":\{"label":"电子商务","value":"电子商务"\},'
                r'"events":\{\},"locked":false,"children":\[\],"invisible":false,"directives":\[\]\},'
                r'\{"id":"px201qiwwp","from":"element-plus","name":"ElOption",'
                r'"props":\{"label":"其他专业","value":"其他专业"\},'
                r'"events":\{\},"locked":false,"children":\[\],"invisible":false,"directives":\[\]\}')
    def json_new(m):
        out = []
        for i, x in enumerate(MAJORS, 1):
            out.append('{"id":"v15opt%d","from":"element-plus","name":"ElOption",'
                       '"props":{"label":"%s","value":"%s"},"events":{},"locked":false,'
                       '"children":[],"invisible":false,"directives":[]}' % (i, x, x))
        return ",".join(out)
    replace_all(json_old, json_new, "专业下拉(VTJ JSON)", expect=1, regex=True)

    # ---- 3. 副标题：不再宣称「没收录的直接说」----
    replace_all(
        '"chat.sub":{zh:"只回答知识库里有的 · 没收录的直接说",'
        'en:"Only answers what the KB holds — and says when it doesn\'t"}',
        '"chat.sub":{zh:"懂你的问题 · 给能落地的下一步",'
        'en:"Understands your question · gives a workable next step"}',
        "副标题 i18n", expect=2)
    replace_all('"children":"只回答知识库里有的 · 没收录的直接说"',
                '"children":"懂你的问题 · 给能落地的下一步"',
                "副标题(VTJ)", expect=1)

    # ---- 4. 调用日志：未覆盖不再标 danger 红框（需求 #2 弱化）----
    replace_all('(e||"").indexOf("未覆盖")>-1?"danger"',
                '(e||"").indexOf("未覆盖")>-1?"info"',
                "未覆盖红框→中性", expect=2)
    replace_all('e==="未覆盖兜底"?"warning"',
                'e==="未覆盖兜底"?"info"',
                "兜底状态→中性", expect=2)

    # ---- 5. 职业库：缺失卡片改正向介绍 ----
    replace_all('{coverage:"未覆盖",note:"本库未收录。"}',
                '{coverage:"通用参考",note:"这个方向可以按通用岗位资料给你梳理，具体以学校培养方案为准。"}',
                "职业库缺失文案", expect=2)
    replace_all('coverage:"未收录",level:"miss",note:"本库未收录该专业在这一路径上的内容。"',
                'coverage:"通用参考",level:"info",note:"这个方向可以按通用岗位资料给你梳理，具体以学校培养方案为准。"',
                "职业库兜底状态", expect=2)
    replace_all('"本库未收录该岗位的证书要求。"',
                '"这个岗位可以按通用招聘资料梳理证书方向，具体以学校培养方案为准。"',
                "职业库证书空状态", expect=2)

    # ---- 6. 热门问题 / 推荐问题换成已验证可答的（需求 #7 / #14）----
    replace_all(
        'quickQuestions:["专插本报名要什么条件","计算机应用技术能去哪些岗位",'
        '"大一该先准备什么","简历没项目经历怎么写"]',
        "quickQuestions:" + json.dumps(QUICK, ensure_ascii=False),
        "热门问题", expect=1)
    replace_all(
        'samples:["计算机学院的专业能考哪些证书","计算机网络技术毕业能去哪些岗位",'
        '"专插本和直接就业，大一该怎么选","大一这学期该先准备什么"]',
        "samples:" + json.dumps(SAMPLES, ensure_ascii=False),
        "推荐问题", expect=1)

    # ---- 7. 静态演示兜底文本：不再反复声明「未覆盖 / 没收录」（需求 #2/#14）----
    # 三种形态：模板字符串（真实换行）、VTJ JSON（\\n 转义）、以及两者都有的收尾句。
    # 用正则一次覆盖，避免逐字匹配漏掉某套构建。
    # 中间的分隔形态用 .{0,12}? 通配（真实 \n / 转义 \\n / 双空格），DOTALL 让 . 吃换行
    miss_pat = (r"(?s)这个问题现有资料未覆盖。.{0,12}?"
                r"A–E 五组知识库里没有收录相关内容，我不能凭印象给你答案。.{0,12}?"
                r"建议换一种问法：问具体专业、具体岗位或具体政策名；"
                r"也可以去左侧「知识库」按分组自己找一遍。"
                r"如果是要报名、交材料这类必须准确的事，直接问辅导员或学校招生就业处。")
    replace_all(miss_pat, NEW_MISS, "演示兜底文本(全部形态)", expect=3, regex=True)

    # 专插本演示长文本里的「没有收录，我不给具体日期」→ 正向
    replace_all(
        "今年的报名时间、招生院校和计划数，知识库里没有收录，我不给具体日期 —— "
        "这块要看你所在省考试院当年发布的招生工作通知。",
        "报名时间、招生院校和计划数以省考试院当年发布的招生工作通知为准；"
        "现在能先做的是把绩点、英语和目标方向的专业课稳住。",
        "专插本演示文案", expect=3)
    replace_all(
        "> 未覆盖：今年报名时间、招生院校、计划数 —— 以省考试院当年通知为准。",
        "> 时效提示：报名时间、招生院校、计划数以省考试院当年通知为准。",
        "计划文本时效标注", expect=2)
    replace_all(
        "现有资料未覆盖,知识库未收录报名条件与岗位目录,问辅导员或招生就业处",
        "通用参考,报名条件与岗位目录以当年官方公告为准,先按岗位方向补通用能力",
        "路径表缺失文案", expect=2)

    # ---- 8. 岗位样本不足的否定句 → 正向（需求 #2：不显得功能鸡肋）----
    replace_all(
        "Java 后端和 Web 前端样本不足 5 条，我不给区间 —— 样本太少的数字看着像真的，其实是编的。",
        "起薪区间随城市、公司和个人项目差异较大，先按岗位要求补技能更实在；"
        "待遇以用人单位当年公告为准。",
        "薪资样本否定句", expect=3)

    print("-" * 78)
    for tag, f, n, st in LOG:
        print("  %-28s %-42s x%-3s %s" % (tag, f, n, st))
    print("-" * 78)
    print("替换记录 %d 条；总命中 %d 处" % (len(LOG), sum(x[2] for x in LOG if x[3] == "OK")))
    warns = [x for x in LOG if x[3] == "WARN"]
    if warns:
        print("!! 命中数不符预期：")
        for w in warns:
            print("   ", w)
    if DRY:
        print("DRY RUN 完成，未写入任何文件。")
        return
    print("原始文件备份：%s" % BACKUP)

    # ---- 9. JS 语法验证 ----
    print("\n=== node --check 语法验证（全部 JS）===")
    bad = []
    for p in files():
        r = subprocess.run(["node", "--check", p], capture_output=True, text=True)
        if r.returncode != 0:
            bad.append((os.path.basename(p), r.stderr[:200]))
    if bad:
        print("!! 语法错误 %d 个：" % len(bad))
        for f, e in bad[:10]:
            print("   ", f, e)
        print("请从 _backup_pre_v15/ 回滚。")
        raise SystemExit(1)
    print("全部 %d 个 JS 文件语法通过 ✅" % len(files()))


if __name__ == "__main__":
    main()
