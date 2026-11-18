const n="nr0dxtni",e=`/* ==== 动效基线（由 patch/m7_global_css.py 同步，勿手改） ==== */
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

.kb-page {
    flex: 1;
    min-width: 0;
    overflow-y: auto;
    padding: 18px 20px 24px;
    box-sizing: border-box;
  }
  .page-header {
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
  .page-desc {
    margin: 0;
    font-size: 12.5px;
    line-height: 1.8;
    color: #6b7280;
  }
  .kb-stat {
    margin-top: 6px;
    font-size: 11.5px;
    color: #9ca3af;
  }
  .tools {
    display: flex;
    gap: 10px;
    flex-shrink: 0;
  }
  .search {
    width: 200px;
  }
  .sel {
    width: 170px;
  }
  .doc-grid {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
    gap: 12px;
  }
  .doc-card {
    background: #fff;
    border: 1px solid #eef0f3;
    border-radius: 12px;
    padding: 14px 16px;
  }
  .doc-top {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 8px;
  }
  .citations {
    font-size: 11px;
    color: #9ca3af;
  }
  .doc-title {
    margin: 10px 0 6px;
    font-size: 14.5px;
    color: #1f2937;
    line-height: 1.5;
  }
  .doc-summary {
    margin: 0;
    font-size: 12.5px;
    line-height: 1.75;
    color: #6b7280;
    min-height: 44px;
  }
  .doc-foot {
    display: flex;
    align-items: center;
    justify-content: space-between;
    margin-top: 12px;
    padding-top: 10px;
    border-top: 1px dashed #eef0f3;
  }
  .date {
    font-size: 11px;
    color: #b9bdc4;
  }
  .action {
    font-size: 11.5px;
    color: #2f6bff;
    cursor: pointer;
  }
  .pager {
    display: flex;
    justify-content: flex-end;
    margin-top: 14px;
  }
  .empty {
    background: #fff;
    border: 1px solid #eef0f3;
    border-radius: 12px;
    padding: 40px 0;
  }`,t="KnowledgeBase",i={},s=[],a=[{id:"szhr0e8dy0",from:"",name:"div",props:{class:"knowledge-base-page"},events:{},locked:!1,children:[{id:"szir0e8dy0",from:"",name:"div",props:{class:"kb-header"},events:{},locked:!1,children:[{id:"szjr0e8dy0",from:"",name:"div",props:{class:"kb-title"},events:{},locked:!1,children:[{id:"szkr0e8dy0",from:"",name:"h2",props:{},events:{},locked:!1,children:"知识库",invisible:!1,directives:[]},{id:"szlr0e8dy0",from:"",name:"p",props:{class:"kb-desc"},events:{},locked:!1,children:"A–E 五组共 37 篇。对话里的回答只能引这里的内容，没有的就是没有。",invisible:!1,directives:[]}],invisible:!1,directives:[]},{id:"szmr0e8dy0",from:"",name:"div",props:{class:"kb-tools"},events:{},locked:!1,children:[{id:"sznr0e8dy0",from:"element-plus",name:"ElInput",props:{class:"kb-search",clearable:"",placeholder:"搜索文档关键词"},events:{},locked:!1,children:[],invisible:!1,directives:[{id:"t08r0e8e1o",name:"vModel",value:{type:"JSExpression",value:"this.state.keyword"}}]},{id:"szor0e8dy0",from:"element-plus",name:"ElSelect",props:{class:"kb-select",placeholder:"全部分类"},events:{},locked:!1,children:[{id:"px7i469olq",from:"element-plus",name:"ElOption",props:{label:"全部",value:"全部"},events:{},locked:!1,children:[],invisible:!1,directives:[]},{id:"pxca45m03x",from:"element-plus",name:"ElOption",props:{label:"A 专业与岗位",value:"A 专业与岗位"},events:{},locked:!1,children:[],invisible:!1,directives:[]},{id:"pxr0o0lucs",from:"element-plus",name:"ElOption",props:{label:"B 证书与考试",value:"B 证书与考试"},events:{},locked:!1,children:[],invisible:!1,directives:[]},{id:"pxkmxdxuqh",from:"element-plus",name:"ElOption",props:{label:"C 岗位与能力",value:"C 岗位与能力"},events:{},locked:!1,children:[],invisible:!1,directives:[]},{id:"px8hy5w5gc",from:"element-plus",name:"ElOption",props:{label:"D 行业与就业数据",value:"D 行业与就业数据"},events:{},locked:!1,children:[],invisible:!1,directives:[]},{id:"pxp2nxhwds",from:"element-plus",name:"ElOption",props:{label:"E 求职技能",value:"E 求职技能"},events:{},locked:!1,children:[],invisible:!1,directives:[]}],invisible:!1,directives:[{id:"t09r0e8e1o",name:"vModel",value:{type:"JSExpression",value:"this.state.category"}}]}],invisible:!1,directives:[]},{id:"pxr7oybz2u",from:"",name:"div",props:{class:"kb-stat"},events:{},locked:!1,children:"37 篇 · 5 组 · 最近更新 2025-03-09",invisible:!1,directives:[]}],invisible:!1,directives:[]},{id:"szur0e8dy0",from:"",name:"div",props:{class:"kb-empty"},events:{},locked:!1,children:[{id:"szvr0e8dy0",from:"element-plus",name:"ElEmpty",props:{description:"没有找到匹配文档，换个关键词试试"},events:{},locked:!1,children:[],invisible:!1,directives:[]}],invisible:!1,directives:[{id:"t0ar0e8e1o",name:"vIf",value:{type:"JSExpression",value:"this.filteredDocs.value.length === 0"}}]},{id:"szwr0e8dy0",from:"",name:"div",props:{class:"kb-doc-grid"},events:{},locked:!1,children:[{id:"szxr0e8dy0",from:"",name:"div",props:{key:{type:"JSExpression",value:"this.context.doc.id"},class:"doc-card spot stagger",style:{type:"JSExpression",value:"{ '--i': this.context.index }"}},events:{},locked:!1,children:[{id:"szyr0e8dy0",from:"",name:"div",props:{class:"doc-card-top"},events:{},locked:!1,children:[{id:"pxnxof29nv",from:"",name:"span",props:{class:"idx"},events:{},locked:!1,children:{type:"JSExpression",value:'String((this.currentPage.value - 1) * this.pageSize.value + this.context.index + 1).padStart(2, "0")'},invisible:!1,directives:[]},{id:"szzr0e8dy0",from:"element-plus",name:"ElTag",props:{size:"small",type:{type:"JSExpression",value:"this.getTagType(this.context.doc.category)"}},events:{},locked:!1,children:{type:"JSExpression",value:"this.context.doc.category"},invisible:!1,directives:[]},{id:"t00r0e8dy4",from:"",name:"span",props:{class:"doc-citation"},events:{},locked:!1,children:[{id:"t0br0e8e1o",from:"",name:"span",props:{},events:{},locked:!1,children:[{id:"t0cr0e8e1o",from:"",name:"span",props:{},events:{},locked:!1,children:"引用 ",invisible:!1,directives:[]},{id:"t0dr0e8e1o",from:"",name:"span",props:{},events:{},locked:!1,children:{type:"JSExpression",value:"this.context.doc.citations"},invisible:!1,directives:[]}],invisible:!1,directives:[]}],invisible:!1,directives:[]}],invisible:!1,directives:[]},{id:"t01r0e8dy5",from:"",name:"h3",props:{class:"doc-title"},events:{},locked:!1,children:{type:"JSExpression",value:"this.context.doc.title"},invisible:!1,directives:[]},{id:"t02r0e8dy5",from:"",name:"p",props:{class:"doc-summary"},events:{},locked:!1,children:{type:"JSExpression",value:"this.context.doc.summary"},invisible:!1,directives:[]},{id:"t03r0e8dy5",from:"",name:"div",props:{class:"doc-meta"},events:{},locked:!1,children:[{id:"t04r0e8dy5",from:"",name:"span",props:{class:"doc-date"},events:{},locked:!1,children:{type:"JSExpression",value:"this.context.doc.updatedAt"},invisible:!1,directives:[]},{id:"t05r0e8dy5",from:"",name:"span",props:{class:"doc-action"},events:{click:{name:"click",handler:{type:"JSExpression",value:"this.handlePreview(this.context.doc)"},modifiers:{}}},locked:!1,children:"查看 →",invisible:!1,directives:[]}],invisible:!1,directives:[]}],invisible:!1,directives:[{id:"t0er0e8e1o",name:"vFor",value:{type:"JSExpression",value:"this.pagedDocs.value"},iterator:{item:"doc",index:"index"}}]}],invisible:!1,directives:[{id:"t0fr0e8e1o",name:"vElse",value:!0}]},{id:"t06r0e8dy5",from:"",name:"div",props:{class:"kb-pagination"},events:{},locked:!1,children:[{id:"t07r0e8dy5",from:"element-plus",name:"ElPagination",props:{total:{type:"JSExpression",value:"this.filteredDocs.value.length"},layout:"prev, pager, next","page-size":{type:"JSExpression",value:"this.state.pageSize"}},events:{},locked:!1,children:[],invisible:!1,directives:[{id:"t0gr0e8e1o",arg:"current-page",name:"vModel",value:{type:"JSExpression",value:"this.state.currentPage"}}]}],invisible:!1,directives:[{id:"t0hr0e8e1o",name:"vIf",value:{type:"JSExpression",value:"this.filteredDocs.value.length > 0"}}]}],invisible:!1,directives:[]}],o=[],r=[],l={docs:{type:"JSExpression",value:`[
  {
    id: 1,
    title: '计算机应用技术专业对口岗位表',
    category: 'A 专业与岗位',
    summary: '列出本专业 12 个对口岗位、能力项与学历要求，含本校近两届去向。',
    citations: 46,
    updatedAt: '2025-03-08'
  },
  {
    id: 2,
    title: '电子商务专业对口岗位表',
    category: 'A 专业与岗位',
    summary: '电商运营、跨境电商、客服主管三类岗位的能力项与起薪样本。',
    citations: 38,
    updatedAt: '2025-03-09'
  },
  {
    id: 3,
    title: '高职学生成长路线图模板',
    category: 'A 专业与岗位',
    summary: '按学期拆任务的模板，含目标一句话、任务清单、证书挂载位置。',
    citations: 31,
    updatedAt: '2025-03-05'
  },
  {
    id: 4,
    title: '专插本考试科目说明（校内整理）',
    category: 'B 证书与考试',
    summary: '公共课与专业基础课的科目构成，注明以省考试院当年通知为准。',
    citations: 27,
    updatedAt: '2025-02-28'
  },
  {
    id: 5,
    title: '1+X Web 前端开发（初级）考核要求',
    category: 'B 证书与考试',
    summary: '考核模块、实操时长与通过标准，附备考顺序建议。',
    citations: 22,
    updatedAt: '2025-02-26'
  },
  {
    id: 6,
    title: '全国计算机等级考试二级说明',
    category: 'B 证书与考试',
    summary: '考试科目、报名时间窗口与常见误区。',
    citations: 19,
    updatedAt: '2025-02-24'
  },
  {
    id: 7,
    title: 'Java 后端开发岗位能力清单',
    category: 'C 岗位与能力',
    summary: '7 项要求逐条拆解：语法、数据库、Git、Linux、框架、接口联调、排错。',
    citations: 35,
    updatedAt: '2025-03-07'
  },
  {
    id: 8,
    title: 'Web 前端开发岗位能力清单',
    category: 'C 岗位与能力',
    summary: '页面还原、交互、接口对接三层能力项，附作品集建议。',
    citations: 33,
    updatedAt: '2025-03-07'
  },
  {
    id: 9,
    title: '软件测试岗位能力清单',
    category: 'C 岗位与能力',
    summary: '用例设计、缺陷管理、回归流程，对算法要求较低。',
    citations: 24,
    updatedAt: '2025-03-06'
  },
  {
    id: 10,
    title: '2024 届毕业生就业质量回收样本',
    category: 'D 行业与就业数据',
    summary: '本校 213 条回收样本的岗位分布、起薪区间与专业对口率。',
    citations: 58,
    updatedAt: '2025-01-15'
  },
  {
    id: 11,
    title: '珠三角中小软件企业招聘观察',
    category: 'D 行业与就业数据',
    summary: '近 12 个月招聘要求变化，专科可投岗位占比。',
    citations: 21,
    updatedAt: '2025-03-02'
  },
  {
    id: 12,
    title: '求职简历撰写与面试表达',
    category: 'E 求职技能',
    summary: '无实习经历时的简历写法，附 20 个结构化面试常见问题。',
    citations: 41,
    updatedAt: '2025-03-06'
  },
  {
    id: 13,
    title: '结构化面试常见问题（20 题）',
    category: 'E 求职技能',
    summary: '按「动机 / 经历 / 复盘 / 规划」四类归好的问题与回答框架。',
    citations: 29,
    updatedAt: '2025-03-04'
  }
]`},keyword:{type:"JSExpression",value:"''"},category:{type:"JSExpression",value:"'all'"},pageSize:{type:"JSExpression",value:"6"},currentPage:{type:"JSExpression",value:"1"}},d=[],c=[],p=[],f=!1,m="composition",v={getTagType:{type:"JSFunction",value:`(category) => {
  const map = {
    'A 专业与岗位': 'primary',
    'B 证书与考试': 'warning',
    'C 岗位与能力': 'success',
    'D 行业与就业数据': 'info',
    'E 求职技能': 'danger'
  };
  return map[category] || 'info';
}`},handlePreview:{type:"JSFunction",value:"(doc) => {\n  this.$message.info(`正在准备《${doc.title}》预览`);\n}"}},u={},y={pagedDocs:{type:"JSFunction",value:`() => {
  const start = (this.state.currentPage - 1) * this.state.pageSize;
  return this.filteredDocs.value.slice(start, start + this.state.pageSize);
}`},filteredDocs:{type:"JSFunction",value:`() => {
  const keyword = this.state.keyword.trim().toLowerCase();
  let list = this.state.docs;
  if (this.state.category !== 'all') {
    list = list.filter((doc) => doc.category === this.state.category);
  }
  if (keyword) {
    list = list.filter(
      (doc) =>
        doc.title.toLowerCase().includes(keyword) ||
        doc.summary.toLowerCase().includes(keyword)
    );
  }
  return list;
}`}},x={},h={},g="1794457829288",b=[],k={},E=!0,S={id:n,css:e,name:t,refs:i,emits:s,nodes:a,props:o,slots:r,state:l,watch:d,expose:c,inject:p,locked:f,apiMode:m,methods:v,provide:u,computed:y,reactives:x,lifeCycles:h,__VERSION__:g,composables:b,dataSources:k,__VTJ_BLOCK__:E};export{g as __VERSION__,E as __VTJ_BLOCK__,m as apiMode,b as composables,y as computed,e as css,k as dataSources,S as default,s as emits,c as expose,n as id,p as inject,h as lifeCycles,f as locked,v as methods,t as name,a as nodes,o as props,u as provide,x as reactives,i as refs,r as slots,l as state,d as watch};
