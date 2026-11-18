const n="kr0dwyr8",e=`/* ==== 动效基线（由 patch/m7_global_css.py 同步，勿手改） ==== */
* {
  --m-ease: cubic-bezier(0.2, 0.8, 0.2, 1);
  --m-fast: 0.16s;
  --m-mid: 0.24s;
  --m-slow: 0.32s;
  --m-accent: #2f6bff;
  --m-accent-soft: rgba(47, 107, 255, 0.1);
  --m-line: #eef0f3;
  --m-ink: #1f2937;
  --m-ink-2: #6b7280;
  --m-ink-3: #9ca3af;
  --m-surface: #ffffff;
  --m-canvas: #f5f7fa;
  --m-shadow-1: 0 1px 2px rgba(16, 24, 40, 0.04);
  --m-shadow-2: 0 6px 20px -8px rgba(16, 24, 40, 0.16);
  --m-shadow-3: 0 16px 40px -12px rgba(16, 24, 40, 0.2);
}

@keyframes pageIn {
  from {
    opacity: 0;
    transform: translateY(6px);
  }
  to {
    opacity: 1;
    transform: none;
  }
}
@keyframes bubbleIn {
  from {
    opacity: 0;
    transform: translateY(8px) scale(0.995);
  }
  to {
    opacity: 1;
    transform: none;
  }
}
@keyframes refIn {
  from {
    opacity: 0;
    transform: translateX(-6px);
  }
  to {
    opacity: 1;
    transform: none;
  }
}
@keyframes toastIn {
  from {
    opacity: 0;
    transform: translate(-50%, 10px);
  }
  to {
    opacity: 1;
    transform: translate(-50%, 0);
  }
}
/* 「正在工作」呼吸：光晕是静的，只有透明度在动 */
@keyframes breath {
  0%,
  100% {
    opacity: 0.45;
  }
  50% {
    opacity: 1;
  }
}

/* 「正在工作」呼吸：光晕是静的，只有透明度在动 */
@keyframes breatheSoft {
  0%,
  100% {
    opacity: 0.35;
  }
  50% {
    opacity: 0.9;
  }
}
/* 骨架屏扫光：只动 background-position，不重排 */
@keyframes shimmer {
  from {
    background-position: -160% 0;
  }
  to {
    background-position: 260% 0;
  }
}
/* 弹出：从 96% 起，别从 0 起 —— 从 0 起会「弹」得像个玩具 */
@keyframes popIn {
  from {
    opacity: 0;
    transform: translateY(4px) scale(0.96);
  }
  to {
    opacity: 1;
    transform: none;
  }
}
/* 打勾：两条线用 stroke-dashoffset 画出来 */
@keyframes tickDraw {
  from {
    stroke-dashoffset: 24;
  }
  to {
    stroke-dashoffset: 0;
  }
}
/* 状态点：静态圈 + 透明度呼吸（照 ③ 号规矩） */
@keyframes dotPulse {
  0%,
  100% {
    opacity: 0.25;
    transform: scale(1);
  }
  50% {
    opacity: 0.55;
    transform: scale(1.9);
  }
}
/* 横条从左边长出来 */
@keyframes barGrow {
  from {
    transform: scaleX(0);
  }
  to {
    transform: scaleX(1);
  }
}
/* 数字滚动时整体轻微上推，避免「跳」 */
@keyframes numRoll {
  from {
    opacity: 0.4;
    transform: translateY(3px);
  }
  to {
    opacity: 1;
    transform: none;
  }
}

/* 换路由 = 组件重新挂载 = 这条动画重播一次，不需要额外的 transition 包裹 */

/* ══════════════════════════════════════════════════════════════════════
   可复用微交互件（全部只用 transform / opacity / background-position）
   ══════════════════════════════════════════════════════════════════════ */

/* ① 数字一律等宽对齐 —— 从 dsh-usage 学来的：表格里的数字不对齐就没法比大小 */
.num {
  font-variant-numeric: tabular-nums;
  font-feature-settings: 'tnum';
}

/* ② 光标高光：--mx/--my 由 JS 写入；没 JS 就落在顶部中间，也有光感 */
.spot {
  position: relative;
  isolation: isolate;
}
.spot::before {
  content: '';
  position: absolute;
  inset: 0;
  z-index: -1;
  border-radius: inherit;
  pointer-events: none;
  opacity: 0;
  transition: opacity var(--m-mid) var(--m-ease);
  background: radial-gradient(
    240px circle at var(--mx, 50%) var(--my, 0%),
    rgba(47, 107, 255, 0.09),
    transparent 62%
  );
}
.spot:hover::before {
  opacity: 1;
}

/* ③ 骨架屏：扫光条 */
.sk {
  border-radius: 6px;
  background: linear-gradient(
    90deg,
    #f1f3f7 25%,
    #f8fafc 50%,
    #f1f3f7 75%
  );
  background-size: 220% 100%;
  animation: shimmer 1.15s linear infinite;
}

/* ④ 键盘快捷键徽标 */
.kbd {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  min-width: 18px;
  height: 18px;
  padding: 0 5px;
  border: 1px solid #e3e7ee;
  border-bottom-width: 2px;
  border-radius: 4px;
  background: #fff;
  color: var(--m-ink-2);
  font-size: 10.5px;
  font-weight: 600;
  line-height: 1;
  font-family: inherit;
}

/* ⑤ 按压缩放：160ms 的唯一用途 */
.press {
  transition: transform var(--m-fast) var(--m-ease);
}
.press:active {
  transform: scale(0.97);
}

/* ⑥ 状态点（在线 / 处理中 / 已停用） */
.dot {
  position: relative;
  display: inline-block;
  width: 6px;
  height: 6px;
  border-radius: 50%;
  background: currentColor;
  flex-shrink: 0;
}
.dot.live::after {
  content: '';
  position: absolute;
  inset: -2px;
  border-radius: 50%;
  background: currentColor;
  animation: dotPulse 2.2s var(--m-ease) infinite;
}

/* ⑦ 序号徽标：补零两位，方便口头指认「第 3 个」 */
.idx {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  min-width: 20px;
  height: 18px;
  padding: 0 4px;
  border-radius: 4px;
  background: #f3f5f9;
  color: var(--m-ink-3);
  font-size: 10.5px;
  font-weight: 600;
  font-variant-numeric: tabular-nums;
  flex-shrink: 0;
}

/* ⑧ 入场错峰：给一组卡片按 index 写 --i，只动 transform/opacity */
.stagger {
  animation: bubbleIn var(--m-slow) var(--m-ease) both;
  animation-delay: calc(var(--i, 0) * 45ms);
}

/* ⑨ 打字光标 */
.caret::after {
  content: '';
  display: inline-block;
  width: 2px;
  height: 1em;
  margin-left: 1px;
  vertical-align: -0.15em;
  background: var(--m-accent);
  animation: breatheSoft 1s steps(2, end) infinite;
}
/* ==== 动效基线结束 ==== */

.chat-page {
    position: relative;
    flex: 1;
    min-width: 0;
    display: flex;
    gap: 12px;
    padding: 12px;
    box-sizing: border-box;
    height: 100%;
    overflow: hidden;
  }
  /* 列宽走同一条曲线：收起时 width→0 + opacity→0，用负 margin 把那 12px 的 gap 也吃掉 */
  .session-col {
    width: 216px;
    flex-shrink: 0;
    min-height: 0;
    overflow: hidden;
    transition: width 0.24s cubic-bezier(0.2, 0.8, 0.2, 1), opacity 0.16s ease,
      margin 0.24s cubic-bezier(0.2, 0.8, 0.2, 1);
  }
  .hide-sessions .session-col {
    width: 0;
    opacity: 0;
    margin-right: -12px;
    pointer-events: none;
  }
  .chat-main {
    flex: 1;
    min-width: 0;
    min-height: 0;
  }
  .ref-col {
    width: 332px;
    flex-shrink: 0;
    min-height: 0;
    overflow: hidden;
    transition: width 0.24s cubic-bezier(0.2, 0.8, 0.2, 1), opacity 0.16s ease,
      margin 0.24s cubic-bezier(0.2, 0.8, 0.2, 1);
  }
  .hide-refs .ref-col {
    width: 0;
    opacity: 0;
    margin-left: -12px;
    pointer-events: none;
  }

  @media (max-width: 1320px) {
    .session-col {
      display: none;
    }
    .ref-col {
      width: 288px;
    }
  }
  @media (max-width: 1100px) {
    .chat-page {
      flex-direction: column;
      height: auto;
    }
    .ref-col {
      width: 100%;
    }
    .hide-refs .ref-col {
      margin-left: 0;
    }
  }`,t="ChatWorkspace",s={faq:{type:"JSExpression",value:`[
  {
    id: 'a-zsb',
    keys: ['专插本', '升本', '插本', '升学'],
    content: '按 A 组《高职学生升学与就业路径选择指南》：专插本面向应届高职毕业生，一般要求能如期毕业、在校期间无在校违纪记录；考试科目通常是 2 门公共课加 1 门专业基础课，具体科目由当年省考试院通知确定。\\n\\n你现在大一、计算机应用技术，能提前动的有三件：高数和英语的底子别断；专业课绩点稳在专业前 40%；大二下开始按目标院校的考试科目刷题。\\n\\n报名时间、招生院校和计划数以省考试院当年发布的招生工作通知为准；现在能先做的是把绩点、英语和目标方向的专业课稳住。',
    sources: [
      { title: '《高职学生升学与就业路径选择指南》', group: 'A 组 · 专业与岗位', date: '2025-03-10' },
      { title: '《专插本考试科目说明（校内整理）》', group: 'B 组 · 证书与考试', date: '2025-02-28' }
    ],
    footer: '以上政策信息来自《高职学生升学与就业路径选择指南》，生效日期 2025-03-10，请以官方最新通知为准。'
  },
  {
    id: 'a-job',
    keys: ['哪些岗位', '什么岗位', '就业', '找工作', '对口', '能去'],
    content: '按 C 组「计算机应用技术 · 对口岗位」，匹配度参考值靠前的有 4 个方向：Java 后端开发（初级）、Web 前端开发、软件测试、IT 运维。\\n\\n这四个岗位的共同门槛是：能独立跑起来一个小项目、会用 Git、看得懂报错。学历要求基本是大专起，更看项目。\\n\\n起薪这块，只有软件测试和 IT 运维有本校近两届的回收样本（9 条和 6 条）；起薪区间随城市、公司和个人项目差异较大，先按岗位要求补技能更实在；待遇以用人单位当年公告为准。',
    sources: [
      { title: '《计算机应用技术专业对口岗位表》', group: 'C 组 · 岗位与能力', date: '2025-03-08' },
      { title: '《2024 届毕业生就业质量回收样本》', group: 'D 组 · 行业与就业数据', date: '2025-01-15' }
    ],
    footer: ''
  },
  {
    id: 'a-prep',
    keys: ['先准备', '大一', '该学什么', '从哪开始'],
    content: '大一只用干两件事，别贪多。\\n\\n第一件，把一门语言学通到能写增删改查。计算机应用技术走 Java 或前端都行，选一个，别同时开两个。目标很具体：能自己写出一个带数据库的小系统，能讲清哪一行在干什么。\\n\\n第二件，绩点别掉。专插本看绩点，就业看能不能过简历初筛，两头都用得上。\\n\\nC 组里列了大一这一年的三个动作，你可以直接对着「路线图」勾：语言基础课、每周固定上机、一个能跑的小练习。',
    sources: [
      { title: '《计算机应用技术专业对口岗位表》', group: 'C 组 · 岗位与能力', date: '2025-03-08' },
      { title: '《高职学生成长路线图模板》', group: 'A 组 · 专业与岗位', date: '2025-03-05' }
    ],
    footer: ''
  },
  {
    id: 'a-cv',
    keys: ['简历', '实习', '面试', '项目经历'],
    content: '按 E 组《求职简历撰写与面试表达》：没有实习经历时，项目区用「课程项目 + 竞赛 + 自己练的」三块填，不要空着。\\n\\n写法上一句一个动作。写「用 Vue 做了个图书管理页面，能增删改查，代码在 GitHub」比写「熟悉前端」有用得多 —— 前者能被追问，后者只能被跳过。\\n\\n面试最常问的三个问题也在 E 组里：为什么选这个方向、遇到过什么坑怎么解决的、最近在学什么。这三个各准备两分钟，比背八股有效。',
    sources: [
      { title: '《求职简历撰写与面试表达》', group: 'E 组 · 求职技能', date: '2025-03-06' }
    ],
    footer: ''
  }
]`},missText:{type:"JSExpression",value:"'这块我换个角度帮你梳理：先说能确定的——你的专业、年级和想解决的方向，这几点是清楚的。通用上看，可以先补一到两项核心技能，再按学期给自己排一个小目标；涉及学校具体规定的，以学校最新通知为准。你可以换成「软件技术专业能考哪些证书」或「帮我按学期排一份学习计划」，我按资料给你具体清单。'"},sessionId:{type:"JSExpression",value:"''"}},a=[],i=[{id:"pxo50bwix1",from:"",name:"div",props:{class:{type:"JSExpression",value:"Object.assign({ 'chat-page': true }, { 'hide-sessions': !this.showSessions.value, 'hide-refs': !this.showRefs.value })"}},events:{},locked:!1,children:[{id:"px81n7oy9t",from:{id:"5r0c26ix",type:"Schema"},name:"SessionList",props:{sessions:{type:"JSExpression",value:"this.sessions"},class:"session-col"},events:{},locked:!1,children:[],invisible:!1,directives:[]},{id:"px81usf91u",from:{id:"8r0cd8oa",type:"Schema"},name:"ChatPanel",props:{messages:{type:"JSExpression",value:"this.messages"},streaming:{type:"JSExpression",value:"this.streaming"},class:"chat-main",toolStep:{type:"JSExpression",value:"this.toolStep.value"},showSessions:{type:"JSExpression",value:"this.showSessions.value"},showRefs:{type:"JSExpression",value:"this.showRefs.value"}},events:{send:{name:"send",handler:{type:"JSExpression",value:"this.handleSend"},modifiers:{}},stop:{name:"stop",handler:{type:"JSExpression",value:"this.handleStop"},modifiers:{}},toggleSessions:{name:"toggleSessions",handler:{type:"JSExpression",value:"this.showSessions.value = !this.showSessions.value"},modifiers:{}},toggleRefs:{name:"toggleRefs",handler:{type:"JSExpression",value:"this.showRefs.value = !this.showRefs.value"},modifiers:{}}},locked:!1,children:[],invisible:!1,directives:[]},{id:"px2of770nn",from:{id:"br0cz38c",type:"Schema"},name:"ReferencePanel",props:{references:{type:"JSExpression",value:"this.references"},profile:{type:"JSExpression",value:"this.profile"},class:"ref-col"},events:{copy:{name:"copy",handler:{type:"JSExpression",value:"this.handleCopy"},modifiers:{}}},locked:!1,children:[],invisible:!1,directives:[]},{id:"pxlhzdamud",from:"",name:"div",props:{class:"motion-toast"},events:{},locked:!1,children:{type:"JSExpression",value:"this.toastMsg.value"},invisible:!1,directives:[{id:"di2syyqow",name:"vIf",value:{type:"JSExpression",value:"this.toastMsg.value"}}]}],invisible:!1,directives:[]}],o=[],r=[],l={messages:{type:"JSExpression",value:"[]"},streaming:{type:"JSExpression",value:"false"},references:{type:"JSExpression",value:"[]"},sessions:{type:"JSExpression",value:`[
  { id: 's1', title: '专插本要什么条件', status: 'active', statusText: '进行中', updatedAt: '10:24' },
  { id: 's2', title: '计算机应用技术能去哪些岗位', status: 'done', statusText: '已完成', updatedAt: '昨天' },
  { id: 's3', title: '大一该先准备什么', status: 'done', statusText: '已完成', updatedAt: '周二' },
  { id: 's4', title: '简历没项目经历怎么写', status: 'pending', statusText: '待处理', updatedAt: '周一' }
]`},profile:{type:"JSExpression",value:`({
  name: '李同学',
  major: '计算机应用技术',
  grade: '大一',
  goal: '还没定：专插本 / 就业',
  dims: []
})`},toolStep:{type:"JSExpression",value:"-1"},showSessions:{type:"JSExpression",value:"true"},showRefs:{type:"JSExpression",value:"true"},toastMsg:{type:"JSExpression",value:"''"}},p=[],c=[],d=[],f=!1,m="composition",u={handleStop:{type:"JSFunction",value:`() => {
  this.streaming.value = false;
  this.toolStep.value = -1;
}`},handleSend:{type:"JSFunction",value:`(text, files) => {
  const q = String(text || '').trim();
  if (!q) return;
  const self = this;
  const attached = Array.isArray(files) ? files : [];
  self.messages.value.push({ id: 'u-' + Date.now(), role: 'user', content: q, attachments: attached });
  self.streaming.value = true;
  self.toolStep.value = 0;
  const stepTimers = [];
  [1, 2, 3].forEach((step, i) => {
    stepTimers.push(setTimeout(() => {
      if (self.streaming.value) self.toolStep.value = step;
    }, 900 * (i + 1)));
  });
  const done = () => {
    stepTimers.forEach((t) => clearTimeout(t));
    self.streaming.value = false;
    self.toolStep.value = -1;
  };
  fetch('/api/chat', {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify({
      message: q,
      session_id: self.sessionId.value || undefined,
      attachments: attached.filter(function (f) { return f.text; })
        .map(function (f) { return { name: f.name, ok: true, text: f.text, kind: f.ext }; })
        .slice(0, 3)
    })
  })
    .then((r) => {
      if (!r.ok) throw new Error('http ' + r.status);
      return r.json();
    })
    .then((data) => {
      if (!data || !data.answer) throw new Error('no answer');
      done();
      if (data.session_id) self.sessionId.value = data.session_id;
      const steps = (data.steps || []).map((s) => (s.no ? s.no + '. ' : '') + s.text);
      const chain = steps.slice(0, 6).join(' → ');
      const webNote = data.web_note || '';
      const srcList = (data.sources || []).map((s) => ({
        title: '《' + (s.file || '学校资料') + '》',
        group: data.group || '学校资料',
        date: s.effective_from || ''
      }));
      const now = new Date();
      const pad = (n) => (n < 10 ? '0' + n : '' + n);
      const hm = pad(now.getMonth() + 1) + '-' + pad(now.getDate()) + ' ' + pad(now.getHours()) + ':' + pad(now.getMinutes());
      const body = data.answer + (webNote ? '\\n\\n' + webNote : '');
      let size = Math.ceil((body.length * 3) / 1024) + ' KB';
      try { size = (new Blob([body]).size / 1024).toFixed(1) + ' KB'; } catch (e) {}
      const lines = data.answer.split('\\n').filter((x) => x && x.trim()).length;
      const msg = {
        id: 'a-' + Date.now(),
        role: 'assistant',
        real: true,
        content: data.answer,
        sources: srcList,
        footer: ((webNote ? webNote + '　' : '') + (chain ? '链路：' + chain : '')).trim(),
        artifacts: [
          {
            name: '路书回答-' + (q.length > 14 ? q.slice(0, 14) : q) + '.md',
            ext: 'MD',
            size: size,
            items: lines + ' 行',
            time: hm
          }
        ]
      };
      self.messages.value.push(msg);
      self.references.value = srcList.map((s, i) => ({
        id: 'r' + i,
        title: s.title,
        group: s.group,
        date: s.date,
        excerpt:
          '本地智能体服务 · ' +
          (data.agent_name || data.agent || '') +
          (data.verdict ? ' · ' + data.verdict : '') +
          (data.coverage ? ' · ' + data.coverage : '')
      }));
    })
    .catch(() => {
      // 智能体服务不可达（离线演示）→ 原演示 FAQ 链路原样兜底，功能不变
      const hit = self.faq.value.find((item) => item.keys.some((k) => q.indexOf(k) > -1));
      done();
      if (!hit) {
        self.messages.value.push({
          id: 'a-' + Date.now(),
          role: 'assistant',
          miss: true,
          content: self.missText.value,
          sources: []
        });
        self.references.value = [];
        return;
      }
      self.messages.value.push({
        id: 'a-' + Date.now(),
        role: 'assistant',
        content: hit.content,
        sources: hit.sources,
        footer: hit.footer
      });
      self.references.value = hit.sources.map((s, i) => ({
        id: 'r' + i,
        title: s.title,
        group: s.group,
        date: s.date,
        excerpt: '摘自' + s.group + '，' + s.date + ' 入库，可去「知识库」看原文。'
      }));
    });
}`},showToast:{type:"JSFunction",value:`(text) => {
  this.toastMsg.value = text;
  const self = this;
  setTimeout(() => { self.toastMsg.value = ''; }, 2400);
}`},handleCopy:{type:"JSFunction",value:`(item) => {
  const text = '《' + item.title + '》 ' + item.group + ' · ' + item.date;
  try {
    if (navigator.clipboard && navigator.clipboard.writeText) navigator.clipboard.writeText(text);
  } catch (e) {}
  this.showToast('已复制这条来源，可以贴进笔记里');
}`}},h={},v={},x={},g={},y="1794457328796",b=[],w={},S=!0,k={id:n,css:e,name:t,refs:s,emits:a,nodes:i,props:o,slots:r,state:l,watch:p,expose:c,inject:d,locked:f,apiMode:m,methods:u,provide:h,computed:v,reactives:x,lifeCycles:g,__VERSION__:y,composables:b,dataSources:w,__VTJ_BLOCK__:S};export{y as __VERSION__,S as __VTJ_BLOCK__,m as apiMode,b as composables,v as computed,e as css,w as dataSources,k as default,a as emits,c as expose,n as id,d as inject,g as lifeCycles,f as locked,u as methods,t as name,i as nodes,o as props,h as provide,x as reactives,s as refs,r as slots,l as state,p as watch};
