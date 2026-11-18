const n="sr0ne7wq",e=`/* ==== 动效基线（由 patch/m7_global_css.py 同步，勿手改） ==== */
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

.self-page {
    flex: 1;
    min-width: 0;
    overflow-y: auto;
    padding: 18px 20px 24px;
    box-sizing: border-box;
  }
  .self-header {
    display: flex;
    align-items: flex-start;
    justify-content: space-between;
    gap: 16px;
    margin-bottom: 14px;
  }
  .title-block h2 {
    margin: 0 0 6px;
    font-size: 18px;
    color: #1f2937;
  }
  .self-desc {
    margin: 0;
    font-size: 12.5px;
    line-height: 1.8;
    color: #6b7280;
    max-width: 700px;
  }
  .progress-chip {
    flex-shrink: 0;
    font-size: 12px;
    color: #2f6bff;
    background: #eef3fe;
    border-radius: 14px;
    padding: 4px 12px;
  }
  .self-form {
    display: flex;
    flex-direction: column;
    gap: 12px;
    max-width: 880px;
  }
  .dim-block {
    background: #fff;
    border: 1px solid #eef0f3;
    border-radius: 12px;
    padding: 14px 18px;
  }
  .dim-head {
    display: flex;
    align-items: baseline;
    gap: 8px;
    margin-bottom: 4px;
  }
  .dim-name {
    font-size: 13.5px;
    font-weight: 600;
    color: #1f2937;
  }
  .dim-count {
    font-size: 11px;
    color: #9ca3af;
  }
  .q-row {
    display: flex;
    align-items: center;
    gap: 10px;
    padding: 7px 0;
  }
  .q-idx {
    flex-shrink: 0;
    width: 20px;
    height: 20px;
    line-height: 20px;
    text-align: center;
    border-radius: 50%;
    background: #f3f4f6;
    color: #6b7280;
    font-size: 11px;
  }
  .q-text {
    flex: 1;
    min-width: 0;
    font-size: 13px;
    color: #374151;
    line-height: 1.7;
  }
  .q-rate {
    flex-shrink: 0;
  }
  .self-actions {
    display: flex;
    justify-content: flex-end;
    gap: 10px;
    padding: 4px 0 20px;
  }
  .self-result {
    max-width: 720px;
  }
  .result-card {
    background: #fff;
    border: 1px solid #eef0f3;
    border-radius: 12px;
    padding: 18px 20px;
  }
  .result-title {
    display: block;
    font-size: 14px;
    font-weight: 600;
    color: #1f2937;
  }
  .result-sub {
    display: block;
    margin-top: 4px;
    font-size: 11.5px;
    color: #9ca3af;
  }
  .score-row {
    display: flex;
    align-items: center;
    gap: 10px;
    margin-top: 12px;
  }
  .score-name {
    width: 76px;
    flex-shrink: 0;
    font-size: 12.5px;
    color: #4b5563;
  }
  .score-track {
    flex: 1;
    height: 8px;
    background: #f3f4f6;
    border-radius: 4px;
    overflow: hidden;
  }
  .score-fill {
    height: 100%;
    background: #2f6bff;
    border-radius: 4px;
  }
  .score-val {
    width: 42px;
    text-align: right;
    font-size: 12px;
    color: #6b7280;
  }
  .result-note {
    margin: 16px 0 0;
    padding: 10px 12px;
    background: #f7f8fa;
    border-radius: 6px;
    font-size: 12px;
    line-height: 1.8;
    color: #6b7280;
  }
  .result-actions {
    display: flex;
    gap: 10px;
    margin-top: 14px;
  }`,s="SelfAssessment",i={showResult:{type:"JSExpression",value:"false"}},t=[],a=[{id:"pxebfqkl6a",from:"",name:"div",props:{class:"self-page"},events:{},locked:!1,children:[{id:"pxhyrqhypd",from:"",name:"div",props:{class:"self-header"},events:{},locked:!1,children:[{id:"pxdf3tchqo",from:"",name:"div",props:{class:"self-title"},events:{},locked:!1,children:[{id:"px7cs6x2qy",from:"",name:"h2",props:{},events:{},locked:!1,children:"认识自己",invisible:!1,directives:[]},{id:"px8gzbd0p7",from:"",name:"p",props:{class:"self-desc"},events:{},locked:!1,children:"12 道题，六类。1 = 完全不像我，5 = 很像我。结果只把偏好摆出来看，不做判定、不给类型名。",invisible:!1,directives:[]}],invisible:!1,directives:[]},{id:"pxf2yjrl9g",from:"",name:"span",props:{class:"self-progress"},events:{},locked:!1,children:{type:"JSExpression",value:"this.answered.value + ' / 12 已答'"},invisible:!1,directives:[]}],invisible:!1,directives:[]},{id:"px9rdesqea",from:"",name:"div",props:{class:"self-body"},events:{},locked:!1,children:[{id:"pxlfevxz5t",from:"",name:"div",props:{class:"self-form"},events:{},locked:!1,children:[{id:"pxewdo8jdz",from:"",name:"div",props:{class:"dim-block"},events:{},locked:!1,children:[{id:"px5yi3ekz8",from:"",name:"div",props:{class:"dim-head"},events:{},locked:!1,children:[{id:"px2ik6l4hg",from:"",name:"span",props:{class:"dim-name"},events:{},locked:!1,children:{type:"JSExpression",value:"this.context.g.name"},invisible:!1,directives:[]},{id:"px2bf3c0rj",from:"",name:"span",props:{class:"dim-count"},events:{},locked:!1,children:{type:"JSExpression",value:"this.context.g.items.length + ' 题'"},invisible:!1,directives:[]}],invisible:!1,directives:[]},{id:"pxz1hy4d3n",from:"",name:"div",props:{class:"q-list"},events:{},locked:!1,children:[{id:"pxv2xffm84",from:"",name:"div",props:{class:"q-row"},events:{},locked:!1,children:[{id:"px5d467hg5",from:"",name:"span",props:{class:"q-idx"},events:{},locked:!1,children:{type:"JSExpression",value:"this.context.i + 1"},invisible:!1,directives:[]},{id:"pxmd2f8c5p",from:"",name:"span",props:{class:"q-text"},events:{},locked:!1,children:{type:"JSExpression",value:"this.context.q.text"},invisible:!1,directives:[]},{id:"pxnjifoy6p",from:"element-plus",name:"ElRate",props:{max:"5",size:"large",class:"q-rate"},events:{},locked:!1,children:[],invisible:!1,directives:[{id:"doufsa66u",name:"vModel",value:{type:"JSExpression",value:"this.context.q.score"}}]}],invisible:!1,directives:[{id:"d91qb0unz",name:"vFor",value:{type:"JSExpression",value:"this.context.g.items"},iterator:{item:"q",index:"i"}}]}],invisible:!1,directives:[]}],invisible:!1,directives:[{id:"d32f0t6l4",name:"vFor",value:{type:"JSExpression",value:"this.dimGroups.value"},iterator:{item:"g",index:"index"}}]},{id:"pxnkl8oh3v",from:"",name:"div",props:{class:"self-actions"},events:{},locked:!1,children:[{id:"pxwrceajzn",from:"element-plus",name:"ElButton",props:{},events:{click:{name:"click",handler:{type:"JSExpression",value:"this.handleReset"},modifiers:{}}},locked:!1,children:"重新作答",invisible:!1,directives:[]},{id:"pxbywmofs9",from:"element-plus",name:"ElButton",props:{type:"primary"},events:{click:{name:"click",handler:{type:"JSExpression",value:"this.handleSubmit"},modifiers:{}}},locked:!1,children:"看结果",invisible:!1,directives:[]}],invisible:!1,directives:[]}],invisible:!1,directives:[{id:"dw9knq0zg",name:"vIf",value:{type:"JSExpression",value:"!this.showResult.value"}}]},{id:"pxaoeiws0n",from:"",name:"div",props:{class:"self-result"},events:{},locked:!1,children:[{id:"pxl5ksq8kn",from:"",name:"div",props:{class:"result-card"},events:{},locked:!1,children:[{id:"px3srahya0",from:"",name:"span",props:{class:"result-title"},events:{},locked:!1,children:"六类相对分",invisible:!1,directives:[]},{id:"pxsld675e2",from:"",name:"span",props:{class:"result-sub"},events:{},locked:!1,children:"相对分只表示你在六类里更偏向哪边，不表示能力强弱。",invisible:!1,directives:[]},{id:"pxevto3cdo",from:"",name:"div",props:{class:"score-row"},events:{},locked:!1,children:[{id:"pxzwrph73j",from:"",name:"span",props:{class:"score-name"},events:{},locked:!1,children:{type:"JSExpression",value:"this.context.s.name"},invisible:!1,directives:[]},{id:"pxwrhma3hz",from:"",name:"div",props:{class:"score-track"},events:{},locked:!1,children:[{id:"px17new6mm",from:"",name:"div",props:{class:"score-fill",style:{type:"JSExpression",value:"'width:' + this.context.s.rel + '%'"}},events:{},locked:!1,children:[],invisible:!1,directives:[]}],invisible:!1,directives:[]},{id:"pxto25wxow",from:"",name:"span",props:{class:"score-val"},events:{},locked:!1,children:{type:"JSExpression",value:"this.context.s.rel + '%'"},invisible:!1,directives:[]}],invisible:!1,directives:[{id:"d27odbbek",name:"vFor",value:{type:"JSExpression",value:"this.dimScores.value"},iterator:{item:"s",index:"index"}}]},{id:"pxabr3xl21",from:"",name:"p",props:{class:"result-note"},events:{},locked:!1,children:"这只是把你刚才的选择摆出来看，不是测评结论，也不代表你适合或不适合什么。",invisible:!1,directives:[]},{id:"pxh0znczza",from:"",name:"div",props:{class:"result-actions"},events:{},locked:!1,children:[{id:"pxbaifsopy",from:"element-plus",name:"ElButton",props:{type:"primary"},events:{click:{name:"click",handler:{type:"JSExpression",value:"this.handleToCareer"},modifiers:{}}},locked:!1,children:"拿这份结果去看岗位",invisible:!1,directives:[]},{id:"px8yoygf3c",from:"element-plus",name:"ElButton",props:{},events:{click:{name:"click",handler:{type:"JSExpression",value:"this.handleReset"},modifiers:{}}},locked:!1,children:"重新作答",invisible:!1,directives:[]}],invisible:!1,directives:[]}],invisible:!1,directives:[]}],invisible:!1,directives:[{id:"dk4hxje0y",name:"vIf",value:{type:"JSExpression",value:"this.showResult.value"}}]}],invisible:!1,directives:[]}],invisible:!1,directives:[]}],r=[],o=[],l={questions:{type:"JSExpression",value:`[
  { idx: 0, dim: '动手实践', text: '拆装、调试、把坏掉的东西弄好，这类事我愿意花时间', score: 0 },
  { idx: 1, dim: '动手实践', text: '比起先把文档看完，我更愿意直接上手试', score: 0 },
  { idx: 2, dim: '逻辑分析', text: '一个报错我能顺着往下查，非搞明白为什么不可', score: 0 },
  { idx: 3, dim: '逻辑分析', text: '数据、表格、规律这类需要坐得住的事，我不排斥', score: 0 },
  { idx: 4, dim: '创意表达', text: '做海报、短视频、页面这种要「好看」的东西，我有兴趣', score: 0 },
  { idx: 5, dim: '创意表达', text: '我常能想出让别人觉得新鲜的点子', score: 0 },
  { idx: 6, dim: '沟通协作', text: '我愿意主动去问、去把话说清楚', score: 0 },
  { idx: 7, dim: '沟通协作', text: '小组作业里，我常是那个把大家串起来的人', score: 0 },
  { idx: 8, dim: '组织统筹', text: '排计划、盯进度、把事情推着往前走，我愿意做', score: 0 },
  { idx: 9, dim: '组织统筹', text: '给我一个目标，我能自己拆成几步', score: 0 },
  { idx: 10, dim: '细节规范', text: '按规范一步步来、不漏步骤，我做得住', score: 0 },
  { idx: 11, dim: '细节规范', text: '错别字、对不齐这种小问题，我一眼能看出来', score: 0 }
]`}},d=[],c=[],p=[],f=!1,m="composition",x={handleSubmit:{type:"JSFunction",value:`() => {
  if (this.answered.value < 12) {
    this.$message.warning('还剩 ' + (12 - this.answered.value) + ' 题没答');
    return;
  }
  this.showResult.value = true;
}`},handleReset:{type:"JSFunction",value:`() => {
  this.state.questions.forEach((q) => {
    q.score = 0;
  });
  this.showResult.value = false;
}`},handleToCareer:{type:"JSFunction",value:`() => {
  this.$router.push('/page/career-library');
}`}},v={},h={answered:{type:"JSFunction",value:`() => {
  return this.state.questions.filter((q) => q.score > 0).length;
}`},dimGroups:{type:"JSFunction",value:`() => {
  const order = ['动手实践', '逻辑分析', '创意表达', '沟通协作', '组织统筹', '细节规范'];
  return order.map((name) => ({
    name: name,
    items: this.state.questions.filter((q) => q.dim === name)
  }));
}`},dimScores:{type:"JSFunction",value:`() => {
  const groups = this.dimGroups.value;
  const totals = groups.map((g) => ({
    name: g.name,
    score: g.items.reduce((a, q) => a + (q.score || 0), 0)
  }));
  const max = Math.max.apply(null, totals.map((t) => t.score));
  return totals.map((t) => ({
    name: t.name,
    score: t.score,
    rel: max > 0 ? Math.round((t.score / max) * 100) : 0
  }));
}`}},u={},b={},g="1794500000000",k=[],y={},w=!1,S={id:n,css:e,name:s,refs:i,emits:t,nodes:a,props:r,slots:o,state:l,watch:d,expose:c,inject:p,locked:f,apiMode:m,methods:x,provide:v,computed:h,reactives:u,lifeCycles:b,__VERSION__:g,composables:k,dataSources:y,__VTJ_BLOCK__:w};export{g as __VERSION__,w as __VTJ_BLOCK__,m as apiMode,k as composables,h as computed,e as css,y as dataSources,S as default,t as emits,c as expose,n as id,p as inject,b as lifeCycles,f as locked,x as methods,s as name,a as nodes,r as props,v as provide,u as reactives,i as refs,o as slots,l as state,d as watch};
