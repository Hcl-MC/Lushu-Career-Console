const n="2r0c0a38",e=`/* ==== 动效基线（由 patch/m7_global_css.py 同步，勿手改） ==== */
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

.app-sidebar {
    position: relative;
    width: 264px;
    height: 100%;
    flex-shrink: 0;
    background: #fff;
    display: flex;
    flex-direction: column;
    box-sizing: border-box;
    transition: width 0.24s cubic-bezier(0.2, 0.8, 0.2, 1);
  }
  .app-sidebar.collapsed {
    width: 64px;
  }

  /* ── 折叠把手：贴在右边界外，位置永远不变，箭头转 180° ── */
  .collapse-btn {
    position: absolute;
    right: -11px;
    top: 96px;
    z-index: 6;
    width: 22px;
    height: 44px;
    padding: 0;
    border: 1px solid #eef0f3;
    border-radius: 11px;
    background: #fff;
    color: #9ca3af;
    cursor: pointer;
    display: grid;
    place-items: center;
    box-shadow: 0 1px 4px rgba(20, 25, 35, 0.08);
    transition: color 0.16s ease, box-shadow 0.16s ease, background 0.16s ease;
  }
  .collapse-btn:hover {
    color: #2f6bff;
    background: #f7f9ff;
    box-shadow: 0 2px 10px rgba(47, 107, 255, 0.18);
  }
  .collapse-btn:active {
    transform: scale(0.94);
  }
  .chev {
    font-size: 15px;
    line-height: 1;
    transition: transform 0.24s cubic-bezier(0.2, 0.8, 0.2, 1);
  }
  .chev.flip {
    transform: rotate(180deg);
  }

  .brand {
    height: 64px;
    display: flex;
    align-items: center;
    padding: 0 20px;
    border-bottom: 1px solid #f0f1f3;
    gap: 12px;
    flex-shrink: 0;
    overflow: hidden;
  }
  .brand-logo {
    width: 36px;
    height: 36px;
    background: #2f6bff;
    color: #fff;
    border-radius: 10px;
    display: flex;
    align-items: center;
    justify-content: center;
    font-weight: 700;
    font-size: 16px;
    flex-shrink: 0;
    transition: transform 0.24s cubic-bezier(0.2, 0.8, 0.2, 1);
  }
  .collapsed .brand {
    padding: 0 14px;
  }
  .collapsed .brand-logo {
    transform: scale(0.94);
  }
  .brand-info {
    min-width: 0;
    /* 收起时靠 max-width 过渡：两端都是确定值，能动画；用 auto 动不了 */
    max-width: 180px;
    opacity: 1;
    overflow: hidden;
    white-space: nowrap;
    transition: max-width 0.24s cubic-bezier(0.2, 0.8, 0.2, 1), opacity 0.16s ease,
      transform 0.24s cubic-bezier(0.2, 0.8, 0.2, 1);
  }
  .collapsed .brand-info {
    max-width: 0;
    opacity: 0;
    transform: translateX(-4px);
  }
  .brand-name {
    font-size: 16px;
    font-weight: 600;
    color: #1f2937;
    line-height: 1.2;
  }
  .brand-sub {
    font-size: 11px;
    color: #9ca3af;
    margin-top: 2px;
  }

  .demo-chip {
    margin: 10px 12px 0;
    padding: 6px 10px;
    background: #fff7e6;
    border: 1px solid #ffe0a3;
    border-radius: 6px;
    font-size: 11px;
    line-height: 1.5;
    color: #a86a00;
    overflow: hidden;
    transition: opacity 0.16s ease, max-height 0.24s cubic-bezier(0.2, 0.8, 0.2, 1),
      margin 0.24s cubic-bezier(0.2, 0.8, 0.2, 1),
      padding 0.24s cubic-bezier(0.2, 0.8, 0.2, 1);
    max-height: 80px;
  }
  .collapsed .demo-chip {
    opacity: 0;
    max-height: 0;
    margin-top: 0;
    padding-top: 0;
    padding-bottom: 0;
    border-width: 0;
  }

  .nav {
    flex: 1;
    padding: 4px 8px 12px;
    overflow-y: auto;
    overflow-x: hidden;
  }
  .nav-group-title {
    display: flex;
    padding: 12px 12px 6px;
    font-size: 11px;
    letter-spacing: 0.5px;
    color: #9ca3af;
    white-space: nowrap;
    overflow: hidden;
    transition: opacity 0.16s ease, max-height 0.24s cubic-bezier(0.2, 0.8, 0.2, 1),
      padding 0.24s cubic-bezier(0.2, 0.8, 0.2, 1);
    max-height: 40px;
  }
  .collapsed .nav-group-title {
    opacity: 0;
    max-height: 0;
    padding-top: 0;
    padding-bottom: 0;
  }

  .nav-item {
    position: relative;
    display: flex;
    align-items: center;
    gap: 10px;
    padding: 10px 12px;
    margin-bottom: 4px;
    border-radius: 8px;
    color: #4b5563;
    font-size: 14px;
    cursor: pointer;
    white-space: nowrap;
    transition: background 0.16s ease, color 0.16s ease, padding 0.24s cubic-bezier(0.2, 0.8, 0.2, 1);
  }
  /* 激活指示条：从中间往两头长出来（scaleY 而不是 height，省重排） */
  .nav-item::before {
    content: '';
    position: absolute;
    left: 0;
    top: 50%;
    width: 3px;
    height: 16px;
    margin-top: -8px;
    border-radius: 0 3px 3px 0;
    background: #2f6bff;
    transform: scaleY(0);
    transition: transform 0.24s cubic-bezier(0.2, 0.8, 0.2, 1);
  }
  .nav-item.active::before {
    transform: scaleY(1);
  }
  .nav-item:hover {
    background: #f5f7fa;
    color: #1f2937;
  }
  .nav-item.active {
    background: #eef3fe;
    color: #2f6bff;
    font-weight: 500;
  }
  .nav-item.subtle {
    color: #6b7280;
    font-size: 13px;
  }
  .nav-ico {
    width: 18px;
    text-align: center;
    font-size: 13px;
    flex-shrink: 0;
  }
  .nav-label {
    display: inline-block;
    overflow: hidden;
    white-space: nowrap;
    max-width: 180px;
    transition: max-width 0.24s cubic-bezier(0.2, 0.8, 0.2, 1), opacity 0.16s ease,
      transform 0.24s cubic-bezier(0.2, 0.8, 0.2, 1);
  }
  .collapsed .nav-item {
    padding-left: 0;
    padding-right: 0;
    gap: 0;
    justify-content: center;
  }
  .collapsed .nav-label {
    max-width: 0;
    opacity: 0;
    transform: translateX(-4px);
  }
  .nav-badge {
    margin-left: auto;
    font-size: 10.5px;
    padding: 1px 6px;
    border-radius: 10px;
    background: #eef3fe;
    color: #2f6bff;
    transition: opacity 0.16s ease;
  }
  .collapsed .nav-badge {
    opacity: 0;
    width: 0;
    padding: 0;
    margin: 0;
    overflow: hidden;
  }

  /* 折叠态的浮动标签：绝对定位，不推别人 */
  .nav-tip {
    position: absolute;
    left: 52px;
    top: 50%;
    z-index: 20;
    padding: 4px 9px;
    border-radius: 6px;
    background: #1f2937;
    color: #fff;
    font-size: 12px;
    line-height: 1.4;
    white-space: nowrap;
    opacity: 0;
    pointer-events: none;
    transform: translateY(-50%) translateX(-4px);
    transition: opacity 0.16s ease, transform 0.24s cubic-bezier(0.2, 0.8, 0.2, 1);
    box-shadow: 0 4px 12px rgba(20, 25, 35, 0.16);
  }
  .collapsed .nav-item:hover .nav-tip {
    opacity: 1;
    transform: translateY(-50%) translateX(0);
  }

  .teacher-toggle {
    align-items: center;
    justify-content: space-between;
    cursor: pointer;
    margin-top: 6px;
    border-top: 1px dashed #eef0f3;
    padding-top: 14px;
  }
  .teacher-note {
    font-size: 10.5px;
    color: #b9bdc4;
    letter-spacing: 0;
  }
  .collapsed .teacher-note {
    display: none;
  }
  .teacher-block {
    padding-bottom: 6px;
    overflow: hidden;
  }
  .collapsed .teacher-toggle,
  .collapsed .teacher-block {
    display: none;
  }
  .teacher-hint {
    padding: 0 12px 8px;
    font-size: 11px;
    line-height: 1.6;
    color: #9ca3af;
  }

  .current-user {
    height: 68px;
    flex-shrink: 0;
    border-top: 1px solid #f0f1f3;
    display: flex;
    align-items: center;
    padding: 0 16px;
    gap: 10px;
    overflow: hidden;
    transition: padding 0.24s cubic-bezier(0.2, 0.8, 0.2, 1);
  }
  .collapsed .current-user {
    padding: 0 0;
    justify-content: center;
  }
  /* 状态小字：只有展开时才占高度；折叠时整行收掉，不留空档 */
  .sys-line {
    flex-shrink: 0;
    display: flex;
    align-items: center;
    gap: 6px;
    padding: 0 16px 10px;
    max-height: 30px;
    overflow: hidden;
    color: #2f9e6a;
    transition:
      max-height 0.24s cubic-bezier(0.2, 0.8, 0.2, 1),
      opacity 0.16s ease,
      padding 0.24s cubic-bezier(0.2, 0.8, 0.2, 1);
  }
  .sys-text {
    font-size: 11px;
    color: #9ca3af;
    white-space: nowrap;
    overflow: hidden;
    text-overflow: ellipsis;
  }
  .collapsed .sys-line {
    max-height: 0;
    opacity: 0;
    padding-bottom: 0;
  }
  .user-avatar {
    width: 36px;
    height: 36px;
    border-radius: 50%;
    background: #e0e7ff;
    color: #2f6bff;
    display: flex;
    align-items: center;
    justify-content: center;
    font-weight: 600;
    font-size: 14px;
    flex-shrink: 0;
  }
  .user-info {
    flex: 1;
    min-width: 0;
    max-width: 180px;
    opacity: 1;
    overflow: hidden;
    transition: max-width 0.24s cubic-bezier(0.2, 0.8, 0.2, 1), opacity 0.16s ease;
  }
  .collapsed .user-info {
    max-width: 0;
    opacity: 0;
  }
  .user-name {
    font-size: 14px;
    font-weight: 500;
    color: #1f2937;
    white-space: nowrap;
    overflow: hidden;
    text-overflow: ellipsis;
  }
  .user-role {
    font-size: 11px;
    color: #9ca3af;
    white-space: nowrap;
    overflow: hidden;
    text-overflow: ellipsis;
  }

  @media (max-width: 1100px) {
    .app-sidebar {
      width: 100%;
      flex-direction: row;
      align-items: center;
      height: 64px;
    }
    .app-sidebar.collapsed {
      width: 100%;
    }
    .collapse-btn {
      display: none;
    }
    .brand {
      border-bottom: none;
      height: 64px;
      width: 200px;
    }
    .demo-chip,
    .nav-group-title,
    .teacher-block,
    .nav-tip {
      display: none;
    }
    .nav {
      display: flex;
      align-items: center;
      gap: 4px;
      padding: 0 8px;
      overflow-x: auto;
    }
    .nav-item {
      margin-bottom: 0;
      white-space: nowrap;
      padding: 8px 10px;
      font-size: 13px;
    }
    .nav-item::before {
      display: none;
    }
    .nav-label {
      max-width: 180px !important;
      opacity: 1 !important;
      transform: none !important;
    }
    .current-user {
      border-top: none;
      height: 64px;
      width: 168px;
      padding: 0 16px;
      justify-content: flex-start;
    }
    .user-info {
      max-width: 180px !important;
      opacity: 1 !important;
    }
  }`,i="AppSidebar",a={navItems:{type:"JSExpression",value:`[
  { label: '对话', route: '/page/chat-workspace', icon: '❝' },
  { label: '探索', route: '/page/explore', icon: '❈' },
  { label: '认识自己', route: '/page/self-assessment', icon: '✎' },
  { label: '看清路', route: '/page/career-library', icon: '◎' },
  { label: '路线图', route: '/page/growth-plan', icon: '☰' },
  { label: '知识库', route: '/page/knowledge-base', icon: '▤' }
]`},teacherNav:{type:"JSExpression",value:`[
  { label: '调用日志', route: '/page/call-logs', icon: '≡' },
  { label: '知识库管理', route: '/page/kb-manager', icon: '⚙' }
]`},teacherOpen:{type:"JSExpression",value:"false"},collapsed:{type:"JSExpression",value:"false"}},t=[],s=[{id:"pxtf3x161p",from:"",name:"aside",props:{class:{type:"JSExpression",value:"Object.assign({ 'app-sidebar': true }, { collapsed: this.collapsed.value })"}},events:{},locked:!1,children:[{id:"pxarml1ff5",from:"",name:"div",props:{class:"brand"},events:{},locked:!1,children:[{id:"px3yo1qaab",from:"",name:"div",props:{class:"brand-logo"},events:{},locked:!1,children:"路",invisible:!1,directives:[]},{id:"pxyvdag8lw",from:"",name:"div",props:{class:"brand-info"},events:{},locked:!1,children:[{id:"pxtuknw3pd",from:"",name:"div",props:{class:"brand-name"},events:{},locked:!1,children:"路书工作台",invisible:!1,directives:[]},{id:"pxex5e0l0d",from:"",name:"div",props:{class:"brand-sub"},events:{},locked:!1,children:"你自己的职业规划助手",invisible:!1,directives:[]}],invisible:!1,directives:[]}],invisible:!1,directives:[]},{id:"pxe3q5yxiq",from:"",name:"button",props:{title:{type:"JSExpression",value:"this.collapsed.value ? '展开侧栏' : '收成图标条'"},class:"collapse-btn"},events:{click:{name:"click",handler:{type:"JSExpression",value:"this.toggleCollapse()"},modifiers:{}}},locked:!1,children:[{id:"pxq61m3cje",from:"",name:"span",props:{class:{type:"JSExpression",value:"Object.assign({ chev: true }, { flip: this.collapsed.value })"}},events:{},locked:!1,children:"‹",invisible:!1,directives:[]}],invisible:!1,directives:[]},{id:"px38075qp2",from:"",name:"div",props:{class:"demo-chip"},events:{},locked:!1,children:"已接入智能体服务 · 14 个智能体实时应答",invisible:!1,directives:[]},{id:"px84rol9qc",from:"",name:"nav",props:{class:"nav"},events:{},locked:!1,children:[{id:"pxc2rdud9x",from:"",name:"span",props:{class:"nav-group-title"},events:{},locked:!1,children:"我用得到的",invisible:!1,directives:[]},{id:"pxyai89c63",from:"",name:"div",props:{class:{type:"JSExpression",value:"Object.assign({ 'nav-item': true }, { active: this.isActive(this.context.item.route) })"}},events:{click:{name:"click",handler:{type:"JSExpression",value:"this.handleNav(this.context.item.route)"},modifiers:{}}},locked:!1,children:[{id:"pxpdjkyiq5",from:"",name:"span",props:{class:"nav-ico"},events:{},locked:!1,children:{type:"JSExpression",value:"this.context.item.icon"},invisible:!1,directives:[]},{id:"pxl7lt20lq",from:"",name:"span",props:{class:"nav-label"},events:{},locked:!1,children:{type:"JSExpression",value:"this.context.item.label"},invisible:!1,directives:[]},{id:"pxpceijejp",from:"",name:"span",props:{class:"nav-badge"},events:{},locked:!1,children:"12 题",invisible:!1,directives:[{id:"d33gbwnrn",name:"vIf",value:{type:"JSExpression",value:"this.context.item.route === '/page/self-assessment'"}}]},{id:"pxde8ox2v9",from:"",name:"span",props:{class:"nav-tip"},events:{},locked:!1,children:{type:"JSExpression",value:"this.context.item.label"},invisible:!1,directives:[]}],invisible:!1,directives:[{id:"dsnqez1bh",name:"vFor",value:{type:"JSExpression",value:"this.navItems.value"},iterator:{item:"item",index:"index"}}]},{id:"px017dxm29",from:"",name:"div",props:{class:"nav-group-title teacher-toggle"},events:{click:{name:"click",handler:{type:"JSExpression",value:"this.toggleTeacher"},modifiers:{}}},locked:!1,children:[{id:"px8y0tgg60",from:"",name:"span",props:{class:"nav-label"},events:{},locked:!1,children:"教师入口",invisible:!1,directives:[]},{id:"px1xgo56fa",from:"",name:"span",props:{class:"teacher-note"},events:{},locked:!1,children:{type:"JSExpression",value:"'学生不可见 · ' + (this.teacherOpen.value ? '收起' : '展开')"},invisible:!1,directives:[]}],invisible:!1,directives:[]},{id:"px7zc1urbk",from:"",name:"div",props:{class:"teacher-block"},events:{},locked:!1,children:[{id:"pxobf1but8",from:"",name:"div",props:{class:"teacher-hint"},events:{},locked:!1,children:"这两页是给老师看链路和维护知识库的，学生端不显示。",invisible:!1,directives:[]},{id:"pxthh06byw",from:"",name:"div",props:{class:{type:"JSExpression",value:"Object.assign({ 'nav-item': true, subtle: true }, { active: this.isActive(this.context.item.route) })"}},events:{click:{name:"click",handler:{type:"JSExpression",value:"this.handleNav(this.context.item.route)"},modifiers:{}}},locked:!1,children:[{id:"pxq40n6rec",from:"",name:"span",props:{class:"nav-ico"},events:{},locked:!1,children:{type:"JSExpression",value:"this.context.item.icon"},invisible:!1,directives:[]},{id:"pxbce1wwwx",from:"",name:"span",props:{class:"nav-label"},events:{},locked:!1,children:{type:"JSExpression",value:"this.context.item.label"},invisible:!1,directives:[]},{id:"pxfjoc9xpe",from:"",name:"span",props:{class:"nav-tip"},events:{},locked:!1,children:{type:"JSExpression",value:"this.context.item.label"},invisible:!1,directives:[]}],invisible:!1,directives:[{id:"d24x86084",name:"vFor",value:{type:"JSExpression",value:"this.teacherNav.value"},iterator:{item:"item",index:"index"}}]}],invisible:!1,directives:[{id:"d0e9yt6be",name:"vIf",value:{type:"JSExpression",value:"this.teacherOpen.value"}}]}],invisible:!1,directives:[]},{id:"pxv3gzovdx",from:"",name:"div",props:{class:"current-user"},events:{},locked:!1,children:[{id:"pxgiq5pz7h",from:"",name:"div",props:{class:"user-avatar"},events:{},locked:!1,children:{type:"JSExpression",value:"this.currentUser.avatarText"},invisible:!1,directives:[]},{id:"pxl5h023pm",from:"",name:"div",props:{class:"user-info"},events:{},locked:!1,children:[{id:"px67zty1rf",from:"",name:"div",props:{class:"user-name"},events:{},locked:!1,children:{type:"JSExpression",value:"this.currentUser.name"},invisible:!1,directives:[]},{id:"px4wrtwj21",from:"",name:"div",props:{class:"user-role"},events:{},locked:!1,children:{type:"JSExpression",value:"this.currentUser.role"},invisible:!1,directives:[]}],invisible:!1,directives:[]}],invisible:!1,directives:[]}],invisible:!1,directives:[]}],o=[],r=[],l={},p=[],c=[],d=[],f=!1,m="composition",x={isActive:{type:"JSFunction",value:`(route) => {
  return this.$route.path === route;
}`},handleNav:{type:"JSFunction",value:`(route) => {
  if (this.$route.path !== route) {
    this.$router.push(route);
  }
}`},toggleTeacher:{type:"JSFunction",value:`() => {
  this.teacherOpen.value = !this.teacherOpen.value;
}`},handleLogout:{type:"JSFunction",value:`() => {
  this.$router.push('/page/login');
}`},toggleCollapse:{type:"JSFunction",value:`() => {
  this.collapsed.value = !this.collapsed.value;
}`}},h={},v={},b={currentUser:{type:"JSExpression",value:"({ name: '李同学', role: '计算机应用技术 · 大一', avatarText: '李' })"}},u={},g="1794454171807",y=[],k={},w=!0,z={id:n,css:e,name:i,refs:a,emits:t,nodes:s,props:o,slots:r,state:l,watch:p,expose:c,inject:d,locked:f,apiMode:m,methods:x,provide:h,computed:v,reactives:b,lifeCycles:u,__VERSION__:g,composables:y,dataSources:k,__VTJ_BLOCK__:w};export{g as __VERSION__,w as __VTJ_BLOCK__,m as apiMode,y as composables,v as computed,e as css,k as dataSources,z as default,t as emits,c as expose,n as id,d as inject,u as lifeCycles,f as locked,x as methods,i as name,s as nodes,o as props,h as provide,b as reactives,a as refs,r as slots,l as state,p as watch};
