const n="5r0c26ix",e=`/* ==== 动效基线（由 patch/m7_global_css.py 同步，勿手改） ==== */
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

.session-list {
    display: flex;
    flex-direction: column;
    height: 100%;
    background: #f8fafc;
    border-radius: 12px;
    overflow: hidden;
  }
  .session-header {
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 14px 14px 8px;
  }
  .session-title {
    display: flex;
    align-items: center;
    gap: 8px;
    font-size: 14px;
    font-weight: 600;
    color: #1f2937;
  }
  .session-count {
    font-size: 11px;
    color: #2f6bff;
    background: #eef3fe;
    border-radius: 10px;
    padding: 1px 8px;
  }
  .create-btn {
    width: 26px;
    height: 26px;
    border: none;
    border-radius: 7px;
    background: #2f6bff;
    color: #fff;
    font-size: 18px;
    line-height: 1;
    cursor: pointer;
    display: flex;
    align-items: center;
    justify-content: center;
    transition: background 0.2s ease;
  }
  .create-btn:hover {
    background: #1e56d6;
  }
  .search-box {
    position: relative;
    margin: 0 12px 8px;
  }
  .search-icon {
    position: absolute;
    left: 10px;
    top: 50%;
    transform: translateY(-50%);
    width: 12px;
    height: 12px;
    border: 1.5px solid #9ca3af;
    border-radius: 50%;
    pointer-events: none;
  }
  .search-icon::after {
    content: '';
    position: absolute;
    right: -4px;
    bottom: -3px;
    width: 5px;
    height: 1.5px;
    background: #9ca3af;
    transform: rotate(45deg);
    border-radius: 2px;
  }
  .search-input {
    width: 100%;
    height: 32px;
    padding: 0 10px 0 30px;
    border: 1px solid #e5e7eb;
    border-radius: 8px;
    background: #fff;
    font-size: 12px;
    color: #1f2937;
    outline: none;
    transition:
      border-color 0.2s ease,
      box-shadow 0.2s ease;
    box-sizing: border-box;
  }
  .search-input:focus {
    border-color: #2f6bff;
    box-shadow: 0 0 0 3px rgba(47, 107, 255, 0.1);
  }
  .search-input::placeholder {
    color: #9ca3af;
  }
  .session-list-body {
    flex: 1;
    overflow-y: auto;
    padding: 0 8px 12px;
  }
  .session-item {
    padding: 10px 12px;
    border-radius: 8px;
    cursor: pointer;
    margin-bottom: 4px;
    transition: background 0.2s ease;
  }
  .session-item:hover {
    background: #eef2f7;
  }
  .session-item.active {
    background: #eef3fe;
  }
  .session-item-main {
    min-width: 0;
  }
  .session-name {
    font-size: 13px;
    font-weight: 500;
    color: #1f2937;
    white-space: nowrap;
    overflow: hidden;
    text-overflow: ellipsis;
  }
  .session-meta {
    display: flex;
    align-items: center;
    gap: 8px;
    margin-top: 5px;
  }
  .session-tag {
    font-size: 10px;
    padding: 1px 6px;
    border-radius: 4px;
    line-height: 1.4;
  }
  .tag-active {
    color: #2f6bff;
    background: #e0e7ff;
  }
  .tag-done {
    color: #16a34a;
    background: #dcfce7;
  }
  .tag-pending {
    color: #d97706;
    background: #fef3c7;
  }
  .session-time {
    font-size: 10px;
    color: #9ca3af;
  }
  .empty-tip {
    text-align: center;
    padding: 24px 0;
    font-size: 12px;
    color: #9ca3af;
  }`,s="SessionList",t={searchText:{type:"JSExpression",value:"''"}},i=[{name:"search",params:[]},{name:"select",params:[]},{name:"create",params:[]}],a=[{id:"subr0cd3ch",from:"",name:"div",props:{class:"session-list"},events:{},locked:!1,children:[{id:"sucr0cd3ch",from:"",name:"div",props:{class:"session-header"},events:{},locked:!1,children:[{id:"sudr0cd3ch",from:"",name:"div",props:{class:"session-title"},events:{},locked:!1,children:[{id:"suer0cd3ch",from:"",name:"span",props:{},events:{},locked:!1,children:"我的提问",invisible:!1,directives:[]},{id:"sufr0cd3ch",from:"",name:"span",props:{class:"session-count"},events:{},locked:!1,children:{type:"JSExpression",value:"this.filteredSessions.value.length"},invisible:!1,directives:[]}],invisible:!1,directives:[]},{id:"sugr0cd3ch",from:"",name:"button",props:{class:"create-btn",title:"新建会话"},events:{click:{name:"click",handler:{type:"JSFunction",value:"this.handleCreate"},modifiers:{}}},locked:!1,children:"＋",invisible:!1,directives:[]}],invisible:!1,directives:[]},{id:"suhr0cd3ch",from:"",name:"div",props:{class:"search-box"},events:{},locked:!1,children:[{id:"suir0cd3ch",from:"",name:"span",props:{class:"search-icon"},events:{},locked:!1,children:[],invisible:!1,directives:[]},{id:"sujr0cd3ch",from:"",name:"input",props:{type:"text",class:"search-input",placeholder:"搜我问过的问题"},events:{input:{name:"input",handler:{type:"JSFunction",value:"this.handleSearch"},modifiers:{}}},locked:!1,children:[],invisible:!1,directives:[{id:"susr0cd3f5",name:"vModel",value:{type:"JSExpression",value:"this.searchText.value"}}]}],invisible:!1,directives:[]},{id:"sukr0cd3ch",from:"",name:"div",props:{class:"session-list-body"},events:{},locked:!1,children:[{id:"sulr0cd3ch",from:"",name:"div",props:{key:{type:"JSExpression",value:"this.context.item.id"},class:{type:"JSExpression",value:`Object.assign(
  { 'session-item': true },
  { active: this.context.item.id === this.activeId }
)`}},events:{click:{name:"click",handler:{type:"JSExpression",value:"this.handleSelect(this.context.item)"},modifiers:{}}},locked:!1,children:[{id:"sumr0cd3ch",from:"",name:"div",props:{class:"session-item-main"},events:{},locked:!1,children:[{id:"sunr0cd3ch",from:"",name:"div",props:{class:"session-name"},events:{},locked:!1,children:{type:"JSExpression",value:"this.context.item.title"},invisible:!1,directives:[]},{id:"suor0cd3ch",from:"",name:"div",props:{class:"session-meta"},events:{},locked:!1,children:[{id:"supr0cd3ch",from:"",name:"span",props:{class:"session-tag"},events:{},locked:!1,children:{type:"JSExpression",value:"this.context.item.statusText"},invisible:!1,directives:[]},{id:"suqr0cd3ch",from:"",name:"span",props:{class:"session-time"},events:{},locked:!1,children:{type:"JSExpression",value:"this.context.item.updatedAt"},invisible:!1,directives:[]}],invisible:!1,directives:[]}],invisible:!1,directives:[]}],invisible:!1,directives:[{id:"sutr0cd3f5",name:"vFor",value:{type:"JSExpression",value:"this.filteredSessions.value"},iterator:{item:"item",index:"index"}}]},{id:"surr0cd3ch",from:"",name:"div",props:{class:"empty-tip"},events:{},locked:!1,children:"还没有提问，右边问一句试试",invisible:!1,directives:[{id:"suur0cd3f5",name:"vIf",value:{type:"JSExpression",value:"this.filteredSessions.value.length === 0"}}]}],invisible:!1,directives:[]}],invisible:!1,directives:[]}],o=[{name:"sessions",type:"Array",default:{type:"JSExpression",value:`() => [
  { id: 's1', title: '专插本要什么条件', status: 'active', statusText: '进行中', updatedAt: '10:24' },
  { id: 's2', title: '计算机应用技术能去哪些岗位', status: 'done', statusText: '已完成', updatedAt: '昨天' },
  { id: 's3', title: '大一该先准备什么', status: 'done', statusText: '已完成', updatedAt: '周二' },
  { id: 's4', title: '简历没项目经历怎么写', status: 'pending', statusText: '待处理', updatedAt: '周一' }
]`},required:!1},{name:"activeId",type:"String",default:{type:"JSExpression",value:"'s1'"},required:!1}],r=[],c={},d=[],l=[],p=[],f=!1,m="composition",u={handleCreate:{type:"JSFunction",value:`() => {
  this.$emit('create');
}`},handleSearch:{type:"JSFunction",value:`() => {
  this.$emit('search', this.searchText.value);
}`},handleSelect:{type:"JSFunction",value:`(item) => {
  this.$emit('select', item);
}`}},h={},x={filteredSessions:{type:"JSFunction",value:`() => {
  const keyword = this.searchText.value.trim();
  if (!keyword) return this.sessions;
  return this.sessions.filter((item) => {
    return item.title.indexOf(keyword) > -1;
  });
}`}},v={},b={},g="1794454689560",y=[],k={},S=!0,w={id:n,css:e,name:s,refs:t,emits:i,nodes:a,props:o,slots:r,state:c,watch:d,expose:l,inject:p,locked:f,apiMode:m,methods:u,provide:h,computed:x,reactives:v,lifeCycles:b,__VERSION__:g,composables:y,dataSources:k,__VTJ_BLOCK__:S};export{g as __VERSION__,S as __VTJ_BLOCK__,m as apiMode,y as composables,x as computed,e as css,k as dataSources,w as default,i as emits,l as expose,n as id,p as inject,b as lifeCycles,f as locked,u as methods,s as name,a as nodes,o as props,h as provide,v as reactives,t as refs,r as slots,c as state,d as watch};
