const n="hr0d0qx3",e=`/* ==== 动效基线（由 patch/m7_global_css.py 同步，勿手改） ==== */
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

.app-shell {
    display: flex;
    flex-direction: column;
    height: 100vh;
    min-width: 1024px;
    background: #f5f7fa;
    font-family: 'PingFang SC', 'Microsoft YaHei', sans-serif;
    overflow: hidden;
    position: relative;
  }
  .route-progress {
    position: absolute;
    top: 0;
    left: 0;
    z-index: 40;
    display: block;
    width: 100%;
    height: 2px;
    background: linear-gradient(90deg, #2f6bff, #6f9bff);
    transform-origin: left center;
    box-shadow: 0 0 8px rgba(47, 107, 255, 0.45);
    /* 冲到 88% 停一下再补满，然后淡出 —— 一次跑完，不来回动 */
    animation:
      routeGo 0.62s cubic-bezier(0.2, 0.8, 0.2, 1) both,
      routeFade 0.22s linear 0.66s forwards;
  }
  @keyframes routeGo {
    0% {
      transform: scaleX(0);
    }
    55% {
      transform: scaleX(0.72);
    }
    100% {
      transform: scaleX(1);
    }
  }
  @keyframes routeFade {
    to {
      opacity: 0;
    }
  }
  .demo-banner {
    flex-shrink: 0;
    display: flex;
    align-items: center;
    gap: 8px;
    padding: 7px 16px;
    background: #fff7e6;
    border-bottom: 1px solid #ffe0a3;
    font-size: 12px;
    color: #96620a;
  }
  .demo-banner-tag {
    flex-shrink: 0;
    padding: 1px 7px;
    border-radius: 4px;
    background: #ffd591;
    color: #8a4b00;
    font-size: 11px;
    font-weight: 600;
  }
  .banner-keys {
    margin-left: auto;
    display: inline-flex;
    align-items: center;
    gap: 3px;
    flex-shrink: 0;
  }
  .banner-keys em {
    font-style: normal;
    margin-right: 6px;
    color: #b07f2a;
    font-size: 11px;
  }
  .banner-keys .kbd {
    border-color: #ecd9b4;
    background: #fffdf7;
    color: #95702a;
  }
  .main-layout {
    flex: 1;
    min-height: 0;
    display: flex;
    overflow: hidden;
  }
  .left-sidebar {
    width: auto;
    flex: 0 0 auto;
    display: flex;
    flex-direction: column;
    background: #fff;
    border-right: 1px solid #eef0f3;
  }
  .sidebar-top {
    flex: 1;
    min-height: 0;
    /* 不能设 overflow：折叠把手是负偏移贴在边界外的，会被裁掉 */
    overflow: visible;
  }
  .main-content {
    flex: 1;
    min-width: 0;
    display: flex;
    flex-direction: column;
    overflow: hidden;
  }
  .view-host {
    flex: 1;
    min-height: 0;
    display: flex;
    overflow: hidden;
  }
  /* 全局 toast：右下角浮出，带一个画出来的勾 */
  .global-toast {
    position: fixed;
    left: 50%;
    bottom: 28px;
    z-index: 3200;
    transform: translateX(-50%);
    display: flex;
    align-items: center;
    gap: 7px;
    padding: 8px 14px 8px 11px;
    border-radius: 999px;
    background: rgba(24, 30, 42, 0.92);
    color: #fff;
    font-size: 12.5px;
    box-shadow: var(--m-shadow-3);
    animation: toastIn 0.22s var(--m-ease) both;
  }
  .gt-tick {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    width: 16px;
    height: 16px;
    border-radius: 50%;
    background: rgba(255, 255, 255, 0.16);
    color: #8ee6a8;
  }
  .gt-path {
    animation: tickDraw 0.34s cubic-bezier(0.2, 0.8, 0.2, 1) 0.06s both;
  }
  .gtoast-leave-active {
    transition:
      opacity 0.18s linear,
      transform 0.18s var(--m-ease);
  }
  .gtoast-leave-to {
    opacity: 0;
    transform: translate(-50%, 8px);
  }
  @media (max-width: 1100px) {
    .app-shell {
      min-width: 0;
    }
    .banner-keys {
      display: none;
    }
    .main-layout {
      flex-direction: column;
    }
    .left-sidebar {
      width: 100%;
      border-right: none;
      border-bottom: 1px solid #eef0f3;
    }
  }

/* ==== 标签栏 / 命令面板（由 patch/m9_tab_css.py 同步） ==== */
.tabbar {
    flex-shrink: 0;
    display: flex;
    align-items: flex-end;
    gap: 8px;
    padding: 6px 10px 0;
    background: #fff;
    border-bottom: 1px solid var(--m-line);
    position: relative;
    z-index: 5;
  }
  .tab-strip {
    position: relative;
    flex: 1;
    min-width: 0;
    display: flex;
    align-items: flex-end;
    gap: 2px;
    overflow-x: auto;
    overflow-y: hidden;
    scrollbar-width: none;
  }
  .tab-strip::-webkit-scrollbar {
    display: none;
  }
  .tab {
    position: relative;
    flex-shrink: 0;
    display: flex;
    align-items: center;
    gap: 6px;
    height: 30px;
    padding: 0 8px 0 7px;
    border-radius: 7px 7px 0 0;
    color: var(--m-ink-2);
    font-size: 12.5px;
    cursor: pointer;
    user-select: none;
    /* 只动 background / color / transform，不动宽度 */
    transition:
      background var(--m-fast) var(--m-ease),
      color var(--m-fast) var(--m-ease),
      transform var(--m-fast) var(--m-ease);
  }
  .tab:hover {
    background: #f6f8fb;
    color: var(--m-ink);
  }
  .tab.active {
    background: #fff;
    color: var(--m-ink);
    font-weight: 500;
  }
  .tab.dragging {
    transform: scale(1.03);
    background: #fff;
    color: var(--m-accent);
    box-shadow: var(--m-shadow-2);
    z-index: 3;
    cursor: grabbing;
  }
  .tab-idx {
    font-size: 10px;
    color: #c2c8d2;
    font-variant-numeric: tabular-nums;
    transition: color var(--m-fast) var(--m-ease);
  }
  .tab.active .tab-idx {
    color: var(--m-accent);
  }
  .tab-label {
    white-space: nowrap;
  }
  .tab-x {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    width: 15px;
    height: 15px;
    padding: 0;
    border: none;
    border-radius: 4px;
    background: transparent;
    color: #b6bdc9;
    cursor: pointer;
    opacity: 0;
    transform: scale(0.85);
    transition:
      opacity var(--m-fast) var(--m-ease),
      transform var(--m-fast) var(--m-ease),
      background var(--m-fast) var(--m-ease);
  }
  .tab:hover .tab-x,
  .tab.active .tab-x {
    opacity: 1;
    transform: none;
  }
  .tab-x:hover {
    background: #eef1f6;
    color: #e5484d;
  }
  /* 唯一的那条下划线 */
  .tab-ink {
    position: absolute;
    left: 0;
    bottom: 0;
    height: 2px;
    border-radius: 2px 2px 0 0;
    background: var(--m-accent);
    pointer-events: none;
    transition:
      transform var(--m-mid) var(--m-ease),
      width var(--m-mid) var(--m-ease),
      opacity var(--m-fast) linear;
  }
  .tab-tools {
    flex-shrink: 0;
    display: flex;
    align-items: center;
    gap: 6px;
    padding-bottom: 6px;
  }
  .tool-btn {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    width: 24px;
    height: 24px;
    padding: 0;
    border: 1px solid var(--m-line);
    border-radius: 6px;
    background: #fff;
    color: var(--m-ink-2);
    cursor: pointer;
    transition:
      color var(--m-fast) var(--m-ease),
      border-color var(--m-fast) var(--m-ease),
      background var(--m-fast) var(--m-ease);
  }
  .tool-btn:hover {
    color: var(--m-accent);
    border-color: #cfdcff;
    background: #f7f9ff;
  }
  .tab-hint {
    display: inline-flex;
    gap: 2px;
    opacity: 0.9;
  }
  @media (max-width: 1100px) {
    .tab-hint {
      display: none;
    }
  }
/* DSL 版下划线：从左边长出来，不做滑动跟随 */
.tab::after {
  content: '';
  position: absolute;
  left: 6px;
  right: 6px;
  bottom: -1px;
  height: 2px;
  border-radius: 2px 2px 0 0;
  background: var(--m-accent);
  transform: scaleX(0);
  transform-origin: left center;
  transition: transform var(--m-mid) var(--m-ease);
}
.tab.active::after {
  transform: scaleX(1);
}
.tab-ink {
  display: none;
}


.palette-mask {
    position: fixed;
    inset: 0;
    z-index: 3000;
    background: rgba(17, 24, 39, 0.28);
    backdrop-filter: blur(2px);
    display: flex;
    justify-content: center;
    align-items: flex-start;
    padding-top: 12vh;
    animation: fadeMask 0.18s var(--m-ease) both;
  }
  @keyframes fadeMask {
    from {
      opacity: 0;
    }
    to {
      opacity: 1;
    }
  }
  .palette {
    width: 560px;
    max-width: calc(100vw - 40px);
    background: #fff;
    border-radius: 14px;
    box-shadow: var(--m-shadow-3);
    overflow: hidden;
    animation: popIn 0.2s var(--m-ease) both;
  }
  .palette-input {
    display: flex;
    align-items: center;
    gap: 9px;
    padding: 12px 14px;
    border-bottom: 1px solid var(--m-line);
    color: var(--m-ink-3);
  }
  .palette-input input {
    flex: 1;
    min-width: 0;
    border: none;
    outline: none;
    background: transparent;
    font-size: 14px;
    color: var(--m-ink);
    font-family: inherit;
  }
  .palette-input input::placeholder {
    color: #b9c0cc;
  }
  .palette-body {
    max-height: 52vh;
    overflow-y: auto;
    padding: 6px 8px 8px;
  }
  .palette-group {
    padding: 8px 8px 4px;
    font-size: 10.5px;
    font-weight: 600;
    color: var(--m-ink-3);
    letter-spacing: 0.04em;
  }
  .palette-item {
    display: flex;
    align-items: center;
    gap: 10px;
    width: 100%;
    padding: 8px 9px;
    border: none;
    border-radius: 8px;
    background: transparent;
    text-align: left;
    cursor: pointer;
    font-family: inherit;
    transition: background var(--m-fast) var(--m-ease);
  }
  .palette-item.on {
    background: #f2f6ff;
  }
  .pi-icon {
    flex-shrink: 0;
    width: 20px;
    text-align: center;
    font-size: 13px;
    color: var(--m-accent);
  }
  .pi-text {
    flex: 1;
    min-width: 0;
    display: flex;
    align-items: baseline;
    gap: 8px;
  }
  .pi-title {
    font-size: 13px;
    color: var(--m-ink);
    white-space: nowrap;
  }
  .pi-desc {
    font-size: 11.5px;
    color: var(--m-ink-3);
    overflow: hidden;
    text-overflow: ellipsis;
    white-space: nowrap;
  }
  .pi-enter {
    flex-shrink: 0;
    font-size: 11px;
    color: #c8cedb;
    opacity: 0;
    transition: opacity var(--m-fast) var(--m-ease);
  }
  .palette-item.on .pi-enter {
    opacity: 1;
  }
  .palette-empty {
    padding: 26px 12px;
    text-align: center;
    font-size: 12.5px;
    color: var(--m-ink-3);
  }
  .palette-foot {
    display: flex;
    align-items: center;
    gap: 14px;
    padding: 8px 14px;
    border-top: 1px solid var(--m-line);
    background: #fbfcfe;
    font-size: 11px;
    color: var(--m-ink-3);
  }
  .palette-foot span {
    display: inline-flex;
    align-items: center;
    gap: 3px;
  }
  .pf-note {
    margin-left: auto;
  }
/* ==== 标签栏 / 命令面板结束 ==== */

/* ---- 补丁新增 ---- */
.lang-btn {
  display: inline-flex; align-items: center; gap: 5px; height: 26px; padding: 0 8px 0 6px;
  margin-right: 6px; border: 1px solid #e6e9ee; border-radius: 7px; background: #fff;
  color: #4a5566; font-size: 12px; cursor: pointer;
  transition: color .16s cubic-bezier(.2,.8,.2,1), border-color .16s cubic-bezier(.2,.8,.2,1), background .16s cubic-bezier(.2,.8,.2,1);
}
.lang-btn:hover { color: #2f6bff; border-color: #b9cdfd; background: #f4f7ff; }
.lang-globe {
  display: inline-flex; align-items: center; justify-content: center;
  width: 16px; height: 16px; border-radius: 4px;
  background: #eef3ff; color: #2f6bff; font-size: 10px; font-weight: 600;
}
.lang-now { font-variant-numeric: tabular-nums; }
.lang-chev { font-size: 11px; opacity: .5; }
`,t="MainLayout",i={pageList:{type:"JSExpression",value:`[
  { path: '/page/chat-workspace', title: '对话', icon: '❝', desc: '提问 · 带出处的回答' },
  { path: '/page/self-assessment', title: '认识自己', icon: '✎', desc: '12 题 · 六维相对分' },
  { path: '/page/career-library', title: '看清路', icon: '◎', desc: '岗位卡 · 三条路径对比' },
  { path: '/page/growth-plan', title: '路线图', icon: '☰', desc: '目标一句话 · 学期任务' },
  { path: '/page/knowledge-base', title: '知识库', icon: '▤', desc: 'A–E 五组 37 篇' },
  { path: '/page/call-logs', title: '调用日志', icon: '≡', desc: '教师侧 · 意图与命中' },
  { path: '/page/kb-manager', title: '知识库管理', icon: '⚙', desc: '教师侧 · 入库与终审' }
]`}},a=[],s=[{id:"pxahdysaz9",from:"",name:"div",props:{class:"app-shell"},events:{},locked:!1,children:[{id:"pxfdys9jwl",from:"",name:"i",props:{key:{type:"JSExpression",value:"this.progressKey.value"},class:"route-progress"},events:{},locked:!1,children:[],invisible:!1,directives:[{id:"dk2wu0h72",name:"vIf",value:{type:"JSExpression",value:"this.progressKey.value"}}]},{id:"pxp4f1jsoq",from:"",name:"div",props:{class:"demo-banner"},events:{},locked:!1,children:[{id:"pxqj7i4svw",from:"",name:"span",props:{class:"demo-banner-tag"},events:{},locked:!1,children:"演示数据",invisible:!1,directives:[]},{id:"pxc2ycgc1v",from:"",name:"span",props:{},events:{},locked:!1,children:"正式版回答只取 A–E 五组知识库（37 篇）；本页所有数字与案例均为课堂演示用，不构成录取或薪资承诺。",invisible:!1,directives:[]},{id:"pxohfo95cc",from:"",name:"div",props:{class:"banner-keys"},events:{},locked:!1,children:[{id:"pxyigiw8mx",from:"",name:"span",props:{class:"kbd"},events:{},locked:!1,children:"Ctrl",invisible:!1,directives:[]},{id:"pxsqema9sy",from:"",name:"span",props:{class:"kbd"},events:{},locked:!1,children:"K",invisible:!1,directives:[]},{id:"pxb5t97qc8",from:"",name:"em",props:{},events:{},locked:!1,children:"命令面板",invisible:!1,directives:[]},{id:"px9k92jimm",from:"",name:"span",props:{class:"kbd"},events:{},locked:!1,children:"Ctrl",invisible:!1,directives:[]},{id:"px3bc4phzu",from:"",name:"span",props:{class:"kbd"},events:{},locked:!1,children:"B",invisible:!1,directives:[]},{id:"pxtmkbhtsy",from:"",name:"em",props:{},events:{},locked:!1,children:"收起左栏",invisible:!1,directives:[]}],invisible:!1,directives:[]}],invisible:!1,directives:[]},{id:"pxtaphs360",from:"",name:"div",props:{class:"main-layout"},events:{},locked:!1,children:[{id:"pxrwqmzo4h",from:"",name:"aside",props:{class:"left-sidebar"},events:{},locked:!1,children:[{id:"pxb0zha39h",from:"",name:"div",props:{class:"sidebar-top"},events:{},locked:!1,children:[{id:"pxwnrtdgxi",from:"@/components/AppSidebar.vue",name:"AppSidebar",props:{},events:{},locked:!1,children:[],invisible:!1,directives:[]}],invisible:!1,directives:[]}],invisible:!1,directives:[]},{id:"pxsi1j2mw4",from:"",name:"main",props:{class:"main-content"},events:{},locked:!1,children:[{id:"pxr52mfumd",from:"",name:"div",props:{class:"tabbar"},events:{},locked:!1,children:[{id:"pxtx1mqzqy",from:"",name:"div",props:{class:"tab-strip"},events:{},locked:!1,children:[{id:"px9o5c9qu8",from:"",name:"div",props:{class:{type:"JSExpression",value:"['tab', { active: this.current.value === tab.path }]"}},events:{click:{type:"JSFunction",value:"() => this.goTab(tab.path)"}},locked:!1,children:[{id:"pxzn8i8442",from:"",name:"span",props:{class:"tab-idx"},events:{},locked:!1,children:{type:"JSExpression",value:'String(i + 1).padStart(2, "0")'},invisible:!1,directives:[]},{id:"pxhmqyda1x",from:"",name:"span",props:{class:"tab-label"},events:{},locked:!1,children:{type:"JSExpression",value:"tab.title"},invisible:!1,directives:[]},{id:"pxueulxefq",from:"",name:"span",props:{class:"tab-x"},events:{click:{type:"JSFunction",value:"(e) => { e.stopPropagation(); this.closeTab(i); }"}},locked:!1,children:"×",invisible:!1,directives:[{id:"djf1ntqmz",name:"vIf",value:{type:"JSExpression",value:"this.tabs.value.length > 1"}}]}],invisible:!1,directives:[{id:"dtjgw4jof",name:"vFor",value:{type:"JSExpression",value:"this.tabs.value"},iterator:{item:"tab",index:"i"}}]}],invisible:!1,directives:[]},{id:"pxf2jame9e",from:"",name:"div",props:{class:"tab-tools"},events:{},locked:!1,children:[{id:"pxnsqdymv4",from:"",name:"button",props:{type:"button",title:"界面语言",class:"lang-btn"},events:{click:{type:"JSFunction",value:`() => {
  this.$message.info('界面语言：简体中文 / English（英文界面下资料正文仍是中文原文）');
}`}},locked:!1,children:[{id:"px3llgccxi",from:"",name:"span",props:{class:"lang-globe"},events:{},locked:!1,children:"文",invisible:!1,directives:[]},{id:"pxgwkbwevq",from:"",name:"span",props:{class:"lang-now"},events:{},locked:!1,children:"中",invisible:!1,directives:[]},{id:"px7k4qcb2q",from:"",name:"span",props:{class:"lang-chev"},events:{},locked:!1,children:"›",invisible:!1,directives:[]}],invisible:!1,directives:[]},{id:"pxv0kjj1td",from:"",name:"button",props:{title:"命令面板（Ctrl/⌘ + K）",class:"tool-btn"},events:{click:{type:"JSFunction",value:"() => this.openPalette()"}},locked:!1,children:"⌕",invisible:!1,directives:[]},{id:"pxiszwtrom",from:"",name:"span",props:{class:"tab-hint"},events:{},locked:!1,children:"Ctrl K",invisible:!1,directives:[]}],invisible:!1,directives:[]}],invisible:!1,directives:[]},{id:"pxf1p30zft",from:"",name:"div",props:{class:"view-host"},events:{},locked:!1,children:[{id:"pxoklnrt4d",from:"vue-router",name:"RouterView",props:{class:"route-view"},events:{},locked:!1,children:[],invisible:!1,directives:[]}],invisible:!1,directives:[]}],invisible:!1,directives:[]}],invisible:!1,directives:[]},{id:"pxarjxtni1",from:"",name:"div",props:{class:"palette-mask"},events:{"click.self":{type:"JSFunction",value:"() => this.closePalette()"}},locked:!1,children:[{id:"px4y4oo8iy",from:"",name:"div",props:{class:"palette"},events:{},locked:!1,children:[{id:"px4b1nnw5d",from:"",name:"div",props:{class:"palette-input"},events:{},locked:!1,children:[{id:"pxgkep2g69",from:"",name:"span",props:{class:"pi-icon"},events:{},locked:!1,children:"⌕",invisible:!1,directives:[]},{id:"pxi5gnzp7m",from:"",name:"input",props:{placeholder:"去哪个页面…",spellcheck:"false",class:"palette-input-box"},events:{"keydown.enter":{type:"JSFunction",value:"() => this.onPaletteEnter()"}},locked:!1,children:[],invisible:!1,directives:[{id:"d8d1pm5mf",name:"vModel",value:{type:"JSExpression",value:"this.paletteQuery"}}]},{id:"px9h330hfk",from:"",name:"span",props:{class:"kbd"},events:{},locked:!1,children:"Esc",invisible:!1,directives:[]}],invisible:!1,directives:[]},{id:"pxn1vrx0iu",from:"",name:"div",props:{class:"palette-body"},events:{},locked:!1,children:[{id:"px22kkko4s",from:"",name:"div",props:{class:"palette-group"},events:{},locked:!1,children:[{id:"pxhjfswv4n",from:"",name:"span",props:{},events:{},locked:!1,children:"去页面",invisible:!1,directives:[]}],invisible:!1,directives:[]},{id:"pxhth717t3",from:"",name:"button",props:{class:"palette-item"},events:{click:{type:"JSFunction",value:"() => this.runPalette(item)"}},locked:!1,children:[{id:"pxqop6tzmr",from:"",name:"span",props:{class:"pi-icon"},events:{},locked:!1,children:{type:"JSExpression",value:"item.icon"},invisible:!1,directives:[]},{id:"px7fd0pbh7",from:"",name:"span",props:{class:"pi-title"},events:{},locked:!1,children:{type:"JSExpression",value:"item.title"},invisible:!1,directives:[]},{id:"pxeb3y44dr",from:"",name:"span",props:{class:"pi-desc"},events:{},locked:!1,children:{type:"JSExpression",value:"item.desc"},invisible:!1,directives:[]}],invisible:!1,directives:[{id:"djjsshes9",name:"vFor",value:{type:"JSExpression",value:"paletteList"},iterator:{item:"item",index:"pi"}}]}],invisible:!1,directives:[]}],invisible:!1,directives:[]}],invisible:!1,directives:[{id:"dy7nv0u1n",name:"vIf",value:{type:"JSExpression",value:"this.paletteOpen.value"}}]}],invisible:!1,directives:[]}],r=[],o=[],l={tabs:{type:"JSExpression",value:"[{ path: '/page/chat-workspace', title: '对话' }]"},current:{type:"JSExpression",value:"'/page/chat-workspace'"},progressKey:{type:"JSExpression",value:"0"},paletteOpen:{type:"JSExpression",value:"false"},paletteQuery:{type:"JSExpression",value:"''"}},p=[{id:"wb6535bl4",deep:!1,source:{type:"JSFunction",value:"() => this.$route && this.$route.path"},handler:{type:"JSFunction",value:`() => {
  this.syncCurrent();
}`}}],c=[],d=[],f=!1,m="composition",v={goTab:{type:"JSFunction",value:`(path) => {
  const tabs = this.tabs.value;
  this.current.value = path;
  if (!tabs.some((t) => t.path === path)) {
    const meta = (this.pageList || []).find((p) => p.path === path);
    tabs.push({ path: path, title: meta ? meta.title : '页面' });
  }
  this.progressKey.value = this.progressKey.value + 1;
  if (this.$router) this.$router.push(path);
}`},closeTab:{type:"JSFunction",value:`(i) => {
  const tabs = this.tabs.value;
  if (tabs.length <= 1) return;
  const closing = tabs[i];
  tabs.splice(i, 1);
  if (closing.path === this.current.value) {
    const next = tabs[Math.min(i, tabs.length - 1)];
    if (next) this.goTab(next.path);
  }
}`},openPalette:{type:"JSFunction",value:`() => {
  this.paletteQuery.value = '';
  this.paletteOpen.value = true;
}`},closePalette:{type:"JSFunction",value:`() => {
  this.paletteOpen.value = false;
}`},runPalette:{type:"JSFunction",value:`(item) => {
  this.paletteOpen.value = false;
  if (item && item.path) this.goTab(item.path);
}`},onPaletteEnter:{type:"JSFunction",value:`() => {
  const first = this.paletteList[0];
  if (first) this.runPalette(first);
}`},syncCurrent:{type:"JSFunction",value:`() => {
  const p = this.$route && this.$route.path;
  if (!p) return;
  const tabs = this.tabs.value;
  this.current.value = p;
  if (!tabs.some((t) => t.path === p)) {
    const meta = (this.pageList || []).find((x) => x.path === p);
    tabs.push({ path: p, title: meta ? meta.title : '页面' });
  }
}`}},b={},x={paletteList:{type:"JSFunction",value:`() => {
  const q = String(this.paletteQuery.value || '').trim().toLowerCase();
  const all = this.pageList || [];
  if (!q) return all;
  const hit = (text) => {
    let i = 0;
    const t = String(text).toLowerCase();
    for (let k = 0; k < t.length && i < q.length; k++) {
      if (t[k] === q[i]) i++;
    }
    return i === q.length;
  };
  return all.filter((p) => hit(p.title + p.desc));
}`}},h={},u={onMounted:{type:"JSFunction",value:`() => {
  this.syncCurrent();
}`}},g="1794457290420",k=[],y={},w=!0,S={id:n,css:e,name:t,refs:i,emits:a,nodes:s,props:r,slots:o,state:l,watch:p,expose:c,inject:d,locked:f,apiMode:m,methods:v,provide:b,computed:x,reactives:h,lifeCycles:u,__VERSION__:g,composables:k,dataSources:y,__VTJ_BLOCK__:w};export{g as __VERSION__,w as __VTJ_BLOCK__,m as apiMode,k as composables,x as computed,e as css,y as dataSources,S as default,a as emits,c as expose,n as id,d as inject,u as lifeCycles,f as locked,v as methods,t as name,s as nodes,r as props,b as provide,h as reactives,i as refs,o as slots,l as state,p as watch};
