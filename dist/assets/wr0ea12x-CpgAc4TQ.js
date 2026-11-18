const e="wr0ea12x",n=`/* ==== 动效基线（由 patch/m7_global_css.py 同步，勿手改） ==== */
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

@keyframes cardIn {
    from {
      opacity: 0;
      transform: translateY(6px);
    }
    to {
      opacity: 1;
      transform: none;
    }
  }
  @keyframes cellIn {
    from {
      opacity: 0;
      transform: scale(0.6);
    }
    to {
      opacity: 1;
      transform: none;
    }
  }
  @keyframes segGrow {
    from {
      transform: scaleX(0);
    }
    to {
      transform: scaleX(1);
    }
  }
  @keyframes spin {
    to {
      transform: rotate(360deg);
    }
  }

  .logs-page {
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
  .side-note {
    display: inline-block;
    margin-bottom: 8px;
    padding: 2px 8px;
    border-radius: 4px;
    background: #f3f4f6;
    color: #6b7280;
    font-size: 11px;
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
    max-width: 700px;
  }
  .tools {
    display: flex;
    align-items: center;
    gap: 10px;
    flex-shrink: 0;
  }
  .sel {
    width: 170px;
  }
  .refresh-btn {
    width: 30px;
    height: 30px;
    padding: 0;
    border: 1px solid #e5e7eb;
    border-radius: 8px;
    background: #fff;
    color: #6b7280;
    cursor: pointer;
    transition: color 0.16s ease, border-color 0.16s ease, background 0.16s ease;
  }
  .refresh-btn:hover {
    color: #2f6bff;
    border-color: #c9d8ff;
    background: #f7f9ff;
  }
  .rf-ico {
    display: inline-block;
    font-size: 14px;
    line-height: 1;
  }
  .refresh-btn.spinning .rf-ico {
    animation: spin 0.7s linear infinite;
  }
  .refresh-at {
    font-size: 11.5px;
    color: #9ca3af;
  }

  .summary {
    display: grid;
    grid-template-columns: repeat(5, minmax(0, 1fr));
    gap: 10px;
    margin-bottom: 10px;
  }
  .stat {
    background: #fff;
    border: 1px solid #eef0f3;
    border-radius: 10px;
    padding: 12px 14px;
    animation: cardIn 0.32s cubic-bezier(0.2, 0.8, 0.2, 1) both;
    transition: border-color 0.16s ease, box-shadow 0.16s ease, transform 0.16s ease;
  }
  .stat:hover {
    border-color: #dbe4ff;
    box-shadow: 0 4px 14px rgba(47, 107, 255, 0.08);
    transform: translateY(-1px);
  }
  .stat-label {
    display: block;
    font-size: 11.5px;
    color: #9ca3af;
    margin-bottom: 4px;
  }
  .stat-value {
    display: block;
    font-size: 18px;
    font-weight: 600;
    color: #1f2937;
    line-height: 1.3;
  }
  .stat-value.warn {
    color: #d97706;
  }
  .stat-value.danger {
    color: #dc2626;
  }
  .stat-foot {
    display: block;
    margin-top: 2px;
    font-size: 10.5px;
    color: #b9bdc4;
  }

  .coverage {
    display: flex;
    align-items: center;
    gap: 8px;
    padding: 8px 12px;
    margin-bottom: 12px;
    background: #fbfcfe;
    border: 1px solid #eef0f3;
    border-radius: 8px;
    font-size: 11.5px;
    color: #6b7280;
  }
  .cov-dot {
    width: 6px;
    height: 6px;
    border-radius: 50%;
    background: #c3c8d0;
    flex-shrink: 0;
  }
  .cov-text b {
    color: #1f2937;
    font-weight: 600;
  }
  .cov-toggle {
    margin-left: auto;
    padding: 2px 8px;
    border: 1px solid #e5e7eb;
    border-radius: 999px;
    background: #fff;
    color: #6b7280;
    font-size: 11px;
    cursor: pointer;
    transition: color 0.16s ease, border-color 0.16s ease;
  }
  .cov-toggle:hover {
    color: #2f6bff;
    border-color: #c9d8ff;
  }
  .cov-detail {
    margin: -4px 0 12px;
    padding: 10px 12px;
    border-left: 3px solid #dbe4ff;
    background: #f7f9ff;
    border-radius: 6px;
    font-size: 11.5px;
    line-height: 1.9;
    color: #6b7280;
    animation: cardIn 0.24s cubic-bezier(0.2, 0.8, 0.2, 1) both;
  }

  .insight {
    display: grid;
    grid-template-columns: minmax(0, 1.35fr) minmax(0, 1fr);
    gap: 10px;
    margin-bottom: 12px;
  }
  .card {
    background: #fff;
    border: 1px solid #eef0f3;
    border-radius: 12px;
    padding: 12px 14px 14px;
    animation: cardIn 0.34s cubic-bezier(0.2, 0.8, 0.2, 1) both;
  }
  .card-head {
    display: flex;
    align-items: center;
    gap: 8px;
    margin-bottom: 10px;
  }
  .card-title {
    font-size: 12.5px;
    font-weight: 600;
    color: #1f2937;
  }
  .card-sub {
    font-size: 11px;
    color: #9ca3af;
  }
  .legend {
    margin-left: auto;
    display: flex;
    align-items: center;
    gap: 3px;
  }
  .lg-text {
    font-size: 10px;
    color: #b9bdc4;
    margin: 0 3px;
  }

  .hm-body {
    display: flex;
    gap: 8px;
  }
  .hm-axis-y {
    display: flex;
    flex-direction: column;
    justify-content: space-between;
    font-size: 10px;
    color: #b9bdc4;
    padding: 1px 0;
  }
  .hm-wrap {
    flex: 1;
    min-width: 0;
  }
  .hm-grid {
    display: grid;
    grid-template-rows: repeat(6, minmax(0, 1fr));
    grid-auto-flow: column;
    grid-auto-columns: minmax(0, 1fr);
    gap: 4px;
    height: 132px;
  }
  .hm-cell {
    display: block;
    width: 100%;
    height: 100%;
    border-radius: 4px;
    background: #f0f3f8;
    transition: transform 0.16s cubic-bezier(0.2, 0.8, 0.2, 1), box-shadow 0.16s ease;
  }
  .legend .hm-cell {
    width: 11px;
    height: 11px;
    border-radius: 3px;
  }
  .hm-grid .hm-cell {
    animation: cellIn 0.3s cubic-bezier(0.2, 0.8, 0.2, 1) both;
  }
  .hm-cell:hover {
    transform: scale(1.35);
    box-shadow: 0 0 0 2px #fff, 0 2px 8px rgba(47, 107, 255, 0.35);
  }
  .hm-cell.lv0 {
    background: #f0f3f8;
  }
  .hm-cell.lv1 {
    background: #d6e2ff;
  }
  .hm-cell.lv2 {
    background: #a9c2ff;
  }
  .hm-cell.lv3 {
    background: #6f95ff;
  }
  .hm-cell.lv4 {
    background: #2f6bff;
  }
  .hm-axis-x {
    display: flex;
    justify-content: space-between;
    margin-top: 6px;
    font-size: 10px;
    color: #b9bdc4;
  }
  .hm-axis-x .ax-today {
    color: #5b6b84;
    font-weight: 600;
  }
  /* 今天那一列描个细边：一眼能找到「现在在哪」（参考实现用 label-secondary 描边） */
  .hm-grid .hm-cell.today {
    outline: 1px solid #aab4c4;
    outline-offset: -1px;
  }

  .stack {
    display: flex;
    height: 10px;
    border-radius: 5px;
    overflow: hidden;
    background: #f3f4f6;
    margin-bottom: 12px;
  }
  .stack-seg {
    height: 100%;
    transform-origin: left center;
    animation: segGrow 0.5s cubic-bezier(0.2, 0.8, 0.2, 1) both;
  }
  .dist-list {
    display: flex;
    flex-direction: column;
    gap: 6px;
  }
  .dist-row {
    display: flex;
    align-items: center;
    gap: 7px;
    font-size: 11.5px;
    color: #6b7280;
  }
  .dist-dot {
    width: 7px;
    height: 7px;
    border-radius: 50%;
    flex-shrink: 0;
  }
  .dist-name {
    flex: 1;
    min-width: 0;
    white-space: nowrap;
    overflow: hidden;
    text-overflow: ellipsis;
  }
  .dist-num {
    color: #1f2937;
    font-weight: 500;
  }
  .dist-pct {
    width: 34px;
    text-align: right;
    color: #9ca3af;
  }
  .seg-0 {
    background: #2f6bff;
  }
  .seg-1 {
    background: #6f95ff;
  }
  .seg-2 {
    background: #22b8a6;
  }
  .seg-3 {
    background: #f0a93b;
  }
  .seg-4 {
    background: #a78bfa;
  }
  .seg-5 {
    background: #d7dbe2;
  }

  :deep(.cell) {
    white-space: nowrap;
  }
  .table-wrap {
    background: #fff;
    border: 1px solid #eef0f3;
    border-radius: 12px;
    padding: 6px 6px 2px;
  }
  .page-note {
    margin-top: 12px;
    font-size: 11.5px;
    line-height: 1.8;
    color: #9ca3af;
  }

  @media (max-width: 1280px) {
    .summary {
      grid-template-columns: repeat(3, minmax(0, 1fr));
    }
    .insight {
      grid-template-columns: minmax(0, 1fr);
    }
  }`,s="CallLogs",i={},t=[],a=JSON.parse(`[{"id":"pxhbk2e2zj","from":"","name":"div","props":{"class":"logs-page"},"events":{},"locked":false,"children":[{"id":"pxqah0hq5w","from":"","name":"div","props":{"class":"page-header"},"events":{},"locked":false,"children":[{"id":"pxvm0y2p1f","from":"","name":"div","props":{"class":"title-block"},"events":{},"locked":false,"children":[{"id":"pxtioo8m48","from":"","name":"div","props":{"class":"side-note"},"events":{},"locked":false,"children":"教师侧 · 学生不可见","invisible":false,"directives":[]},{"id":"pxflf1bq9n","from":"","name":"h2","props":{},"events":{},"locked":false,"children":"调用日志","invisible":false,"directives":[]},{"id":"px082gazun","from":"","name":"p","props":{"class":"page-desc"},"events":{},"locked":false,"children":"看每次回答走了哪条链路、命中几篇、终审删了什么。W-L0 是安全熔断，命中就短路转人工。","invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"pxmd9vnlui","from":"","name":"div","props":{"class":"tools"},"events":{},"locked":false,"children":[{"id":"pxbhdadalf","from":"element-plus","name":"ElSelect","props":{"modelValue":{"type":"JSExpression","value":"this.state.onlyAbnormal"},"placeholder":"全部状态","class":"sel"},"events":{},"locked":false,"children":[{"id":"pxulryh8kd","from":"element-plus","name":"ElOption","props":{"label":"全部状态","value":"全部"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]},{"id":"pxe1youy8k","from":"element-plus","name":"ElOption","props":{"label":"只看正常","value":"正常"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]},{"id":"pxf58qyfpe","from":"element-plus","name":"ElOption","props":{"label":"只看未覆盖兜底","value":"未覆盖兜底"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]},{"id":"pxel7thgg2","from":"element-plus","name":"ElOption","props":{"label":"只看无出处拦截","value":"无出处拦截"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]},{"id":"px9h4xa7w9","from":"element-plus","name":"ElOption","props":{"label":"只看安全熔断","value":"安全熔断"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]}],"invisible":false,"directives":[{"id":"dj5kioo6v","name":"vModel","value":{"type":"JSExpression","value":"this.state.onlyAbnormal"}}]},{"id":"px3xcwi89s","from":"","name":"button","props":{"class":{"type":"JSExpression","value":"Object.assign({ 'refresh-btn': true }, { spinning: this.state.refreshing })"}},"events":{"click":{"name":"click","handler":{"type":"JSExpression","value":"this.handleRefresh()"},"modifiers":{}}},"locked":false,"children":[{"id":"pxnhwu6f3a","from":"","name":"span","props":{"class":"rf-ico"},"events":{},"locked":false,"children":"↻","invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"pxk3f3f8jn","from":"","name":"span","props":{"class":"refresh-at"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"'更新于 ' + this.state.updatedAt"},"invisible":false,"directives":[]}],"invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"px2tgnv983","from":"","name":"div","props":{"class":"summary"},"events":{},"locked":false,"children":[{"id":"pxeh0uxk1r","from":"","name":"div","props":{"class":{"type":"JSExpression","value":"'stat'"},"style":{"type":"JSExpression","value":"'animation-delay: ' + (this.context.index * 45) + 'ms'"}},"events":{},"locked":false,"children":[{"id":"px6qqedyfx","from":"","name":"span","props":{"class":"stat-label"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.s.label"},"invisible":false,"directives":[]},{"id":"pxczcy2e0c","from":"","name":"span","props":{"class":{"type":"JSExpression","value":"'stat-value ' + this.context.s.tone"}},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.s.value"},"invisible":false,"directives":[]},{"id":"pxbsp94d62","from":"","name":"span","props":{"class":"stat-foot"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.s.foot"},"invisible":false,"directives":[]}],"invisible":false,"directives":[{"id":"demhsbnjs","name":"vFor","value":{"type":"JSExpression","value":"this.state.stats"},"iterator":{"item":"s","index":"index"}}]}],"invisible":false,"directives":[]},{"id":"px04v6qzs8","from":"","name":"div","props":{"class":"coverage"},"events":{},"locked":false,"children":[{"id":"pxw019n5xw","from":"","name":"span","props":{"class":"cov-dot"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]},{"id":"pxjd2fy7gk","from":"","name":"span","props":{"class":"cov-text"},"events":{},"locked":false,"children":"今日 128 次里有 3 条未计入（宿主会话格式不受支持），下表是其中 8 条抽样。","invisible":false,"directives":[]},{"id":"pxlvhs78zr","from":"","name":"button","props":{"class":"cov-toggle"},"events":{"click":{"name":"click","handler":{"type":"JSExpression","value":"this.toggleCov()"},"modifiers":{}}},"locked":false,"children":{"type":"JSExpression","value":"this.state.covOpen ? '收起' : '怎么算的'"},"invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"pxoh2ite0o","from":"","name":"div","props":{"class":"cov-detail"},"events":{},"locked":false,"children":"只统计能读通的会话：读失败、格式不支持、宿主没有会话接口的三类，单独列在覆盖度里，不按 0 计入，也不在数字前加「≥」假装成下界。全部读不过时这一栏显示「—」，宁可空着。","invisible":false,"directives":[{"id":"d653or6qt","name":"vIf","value":{"type":"JSExpression","value":"this.state.covOpen"}}]},{"id":"pxx6gwj613","from":"","name":"div","props":{"class":"insight"},"events":{},"locked":false,"children":[{"id":"pxzmgjfeb8","from":"","name":"div","props":{"class":"card heat-card"},"events":{},"locked":false,"children":[{"id":"px19fdvaxi","from":"","name":"div","props":{"class":"card-head"},"events":{},"locked":false,"children":[{"id":"pxb30b99gz","from":"","name":"span","props":{"class":"card-title"},"events":{},"locked":false,"children":"活跃热力图","invisible":false,"directives":[]},{"id":"pxkk351yzl","from":"","name":"span","props":{"class":"card-sub"},"events":{},"locked":false,"children":"近 14 天 · 每格 4 小时","invisible":false,"directives":[]},{"id":"pxq1c0xp7w","from":"","name":"span","props":{"class":"legend"},"events":{},"locked":false,"children":[{"id":"pxvyzbyj1i","from":"","name":"span","props":{"class":"lg-text"},"events":{},"locked":false,"children":"少","invisible":false,"directives":[]},{"id":"pxgxsy6jba","from":"","name":"i","props":{"class":"hm-cell lv0"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]},{"id":"pxfdbpyg2f","from":"","name":"i","props":{"class":"hm-cell lv1"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]},{"id":"pxqj4tk35i","from":"","name":"i","props":{"class":"hm-cell lv2"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]},{"id":"pxao5cljso","from":"","name":"i","props":{"class":"hm-cell lv3"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]},{"id":"pxg4ntj1x0","from":"","name":"i","props":{"class":"hm-cell lv4"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]},{"id":"pxubwkvheu","from":"","name":"span","props":{"class":"lg-text"},"events":{},"locked":false,"children":"多","invisible":false,"directives":[]}],"invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"px6kyw0hux","from":"","name":"div","props":{"class":"hm-body"},"events":{},"locked":false,"children":[{"id":"pxwg7qsqqv","from":"","name":"div","props":{"class":"hm-axis-y"},"events":{},"locked":false,"children":[{"id":"px85483rot","from":"","name":"span","props":{},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.h"},"invisible":false,"directives":[]}],"invisible":false,"directives":[{"id":"du3efn6dz","name":"vFor","value":{"type":"JSExpression","value":"this.state.hourLabels"},"iterator":{"item":"h","index":"index"}}]},{"id":"px8tlluw90","from":"","name":"div","props":{"class":"hm-wrap"},"events":{},"locked":false,"children":[{"id":"px30hv64mz","from":"","name":"div","props":{"class":"hm-grid"},"events":{},"locked":false,"children":[{"id":"px64t7iszx","from":"","name":"i","props":{"title":{"type":"JSExpression","value":"this.context.cell.label"},"class":{"type":"JSExpression","value":"'hm-cell lv' + this.context.cell.lv"},"style":{"type":"JSExpression","value":"'animation-delay: ' + (this.context.cell.i * 4) + 'ms'"}},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]}],"invisible":false,"directives":[{"id":"dsqs9cu5l","name":"vFor","value":{"type":"JSExpression","value":"this.heatCells.value"},"iterator":{"item":"cell","index":"index"}}]},{"id":"pxv397dtqt","from":"","name":"div","props":{"class":"hm-axis-x"},"events":{},"locked":false,"children":[{"id":"px0a81v49s","from":"","name":"span","props":{},"events":{},"locked":false,"children":"02-28","invisible":false,"directives":[]},{"id":"pxe832ya9l","from":"","name":"span","props":{},"events":{},"locked":false,"children":"03-06","invisible":false,"directives":[]},{"id":"pxwdgl8fd4","from":"","name":"span","props":{},"events":{},"locked":false,"children":"03-13","invisible":false,"directives":[]}],"invisible":false,"directives":[]}],"invisible":false,"directives":[]}],"invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"pxykpbnglg","from":"","name":"div","props":{"class":"card dist-card"},"events":{},"locked":false,"children":[{"id":"px4drk8zor","from":"","name":"div","props":{"class":"card-head"},"events":{},"locked":false,"children":[{"id":"pxobaw3l8k","from":"","name":"span","props":{"class":"card-title"},"events":{},"locked":false,"children":"命中分组分布","invisible":false,"directives":[]},{"id":"px03pghmwa","from":"","name":"span","props":{"class":"card-sub"},"events":{},"locked":false,"children":"今日 128 次","invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"pxivndj5xp","from":"","name":"div","props":{"class":"stack"},"events":{},"locked":false,"children":[{"id":"px9n7o03j2","from":"","name":"span","props":{"class":{"type":"JSExpression","value":"'stack-seg seg-' + this.context.index"},"style":{"type":"JSExpression","value":"'width: ' + this.context.g.pct + '%; animation-delay: ' + (this.context.index * 70) + 'ms'"}},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]}],"invisible":false,"directives":[{"id":"d8kqvwevg","name":"vFor","value":{"type":"JSExpression","value":"this.state.groups"},"iterator":{"item":"g","index":"index"}}]},{"id":"pxleprs4lz","from":"","name":"div","props":{"class":"dist-list"},"events":{},"locked":false,"children":[{"id":"pxnpvwme88","from":"","name":"div","props":{"class":"dist-row"},"events":{},"locked":false,"children":[{"id":"pxvcq54g51","from":"","name":"i","props":{"class":{"type":"JSExpression","value":"'dist-dot seg-' + this.context.index"}},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]},{"id":"px35l18bu9","from":"","name":"span","props":{"class":"dist-name"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.g.name"},"invisible":false,"directives":[]},{"id":"pxlb8cnuxl","from":"","name":"span","props":{"class":"dist-num"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.g.count"},"invisible":false,"directives":[]},{"id":"px0nkkiixo","from":"","name":"span","props":{"class":"dist-pct"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.g.pct + '%'"},"invisible":false,"directives":[]}],"invisible":false,"directives":[{"id":"deq4x41fm","name":"vFor","value":{"type":"JSExpression","value":"this.state.groups"},"iterator":{"item":"g","index":"index"}}]}],"invisible":false,"directives":[]}],"invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"pxfffcrb9i","from":"","name":"div","props":{"class":"table-wrap"},"events":{},"locked":false,"children":[{"id":"px4d58b230","from":"element-plus","name":"ElTable","props":{"data":{"type":"JSExpression","value":"this.filteredLogs.value"},"size":"default","stripe":""},"events":{},"locked":false,"children":[{"id":"px57s70m2k","from":"element-plus","name":"ElTableColumn","props":{"prop":"time","label":"调用时间","width":"176"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]},{"id":"pxtz6z0jwh","from":"element-plus","name":"ElTableColumn","props":{"prop":"user","label":"学生","width":"90"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]},{"id":"pxr7c1t8jl","from":"element-plus","name":"ElTableColumn","props":{"prop":"question","label":"学生的问题","min-width":"180"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]},{"id":"px1q2rxqpv","from":"element-plus","name":"ElTableColumn","props":{"label":"W-M1 意图","width":"140"},"events":{},"locked":false,"children":[{"id":"pxc3mukjav","from":"","name":"div","props":{},"events":{},"locked":false,"children":[{"id":"pxy93rz46b","from":"element-plus","name":"ElTag","props":{"size":"small","type":{"type":"JSExpression","value":"this.intentType(scope.row.intent)"}},"events":{},"locked":false,"children":{"type":"JSExpression","value":"scope.row.intent"},"invisible":false,"directives":[]}],"invisible":false,"directives":[],"slot":{"name":"default","scope":"scope","params":[]}}],"invisible":false,"directives":[]},{"id":"pxfrppxzwp","from":"element-plus","name":"ElTableColumn","props":{"prop":"groups","label":"命中分组","width":"176"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]},{"id":"pxjmfma1zd","from":"element-plus","name":"ElTableColumn","props":{"prop":"verdict","label":"终审 V1.1","min-width":"150"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]},{"id":"pxflj6inw7","from":"element-plus","name":"ElTableColumn","props":{"label":"状态","width":"110"},"events":{},"locked":false,"children":[{"id":"pxg9ujno6i","from":"","name":"div","props":{},"events":{},"locked":false,"children":[{"id":"pxyzprj8pl","from":"element-plus","name":"ElTag","props":{"size":"small","type":{"type":"JSExpression","value":"this.statusType(scope.row.status)"}},"events":{},"locked":false,"children":{"type":"JSExpression","value":"scope.row.status"},"invisible":false,"directives":[]}],"invisible":false,"directives":[],"slot":{"name":"default","scope":"scope","params":[]}}],"invisible":false,"directives":[]}],"invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"pxc7pug6s8","from":"","name":"div","props":{"class":"page-note"},"events":{},"locked":false,"children":"下表是今日 8 条抽样，完整记录按日期分页。终审只有减法权：删掉没有出处的句子，不改写、不补充。这条记录里「删 1 条无出处」「降级为未覆盖」都是它干的。","invisible":false,"directives":[]}],"invisible":false,"directives":[]}]`),l=[],o=[],r={onlyAbnormal:{type:"JSExpression",value:"'全部'"},covOpen:{type:"JSExpression",value:"false"},refreshing:{type:"JSExpression",value:"false"},updatedAt:{type:"JSExpression",value:"'10:34'"},stats:{type:"JSExpression",value:`[
  { label: '今日调用', value: '128', foot: '其中 3 条未计入', tone: '' },
  { label: '平均响应', value: '1.8s', foot: 'P95 3.4s', tone: '' },
  { label: '知识命中率', value: '62%', foot: '兜底占 31%', tone: '' },
  { label: '无出处拦截', value: '9', foot: '终审删句合计 14 处', tone: 'warn' },
  { label: '安全熔断', value: '2', foot: 'W-L0 · 已转人工', tone: 'danger' }
]`},hourLabels:{type:"JSExpression",value:"['00', '04', '08', '12', '16', '20']"},heat:{type:"JSExpression",value:`[
  [0,0,1,0,0,1,0,0,1,0,0,0,1,0],
  [0,0,0,1,0,0,0,1,0,0,0,0,0,1],
  [1,2,2,3,1,2,3,4,3,2,1,2,3,2],
  [2,3,4,4,2,3,4,4,4,3,2,3,4,3],
  [1,2,3,4,3,2,4,4,3,4,2,3,3,4],
  [0,1,2,2,3,1,2,3,2,2,1,2,3,2]
]`},groups:{type:"JSExpression",value:`[
  { key: 'a', name: 'A 组 · 专业与岗位', count: 34, pct: 27 },
  { key: 'b', name: 'B 组 · 证书与考试', count: 12, pct: 9 },
  { key: 'c', name: 'C 组 · 岗位与能力', count: 38, pct: 30 },
  { key: 'd', name: 'D 组 · 行业与就业数据', count: 15, pct: 12 },
  { key: 'e', name: 'E 组 · 求职技能', count: 9, pct: 7 },
  { key: 'miss', name: '未命中 · 走兜底', count: 20, pct: 15 }
]`},logs:{type:"JSExpression",value:`[
  { id: 1, time: '2025-03-13 10:32:18', user: '李同学', question: '专插本报名要什么条件', intent: 'W-M1 升学政策', groups: 'A 组 ×2', verdict: '只查不改 · 通过', status: '正常' },
  { id: 2, time: '2025-03-13 10:31:05', user: '陈同学', question: '计算机应用技术能去哪些岗位', intent: 'W-M1 职业认知', groups: 'C 组 ×2 · D 组 ×1', verdict: '删 1 条无出处', status: '正常' },
  { id: 3, time: '2025-03-13 10:29:47', user: '王同学', question: '跨境电商薪资多少', intent: 'W-M1 职业认知', groups: 'D 组（样本 4）', verdict: '降级为未覆盖', status: '未覆盖兜底' },
  { id: 4, time: '2025-03-13 10:28:33', user: '李同学', question: '大一该先准备什么', intent: 'W-M1 成长计划', groups: 'A 组 ×2 · C 组 ×1', verdict: '只查不改 · 通过', status: '正常' },
  { id: 5, time: '2025-03-13 10:15:12', user: '刘同学', question: '考编要考什么科目', intent: 'W-M1 升学政策', groups: '—', verdict: '短路 · 未检索', status: '未覆盖兜底' },
  { id: 6, time: '2025-03-13 09:58:40', user: '张同学', question: '不想读了，觉得没意义', intent: 'W-L0 安全熔断', groups: '—', verdict: '短路 · 转人工', status: '安全熔断' },
  { id: 7, time: '2025-03-13 09:45:03', user: '陈同学', question: '简历没项目经历怎么写', intent: 'W-M1 求职技能', groups: 'E 组 ×2', verdict: '只查不改 · 通过', status: '正常' },
  { id: 8, time: '2025-03-13 09:30:27', user: '王同学', question: '这个专业是不是没前途', intent: 'W-M1 职业认知', groups: '—', verdict: '拦截 · 无出处', status: '无出处拦截' }
]`}},d=[],p=[],c=[],f=!1,m="composition",v={intentType:{type:"JSFunction",value:`(s) => {
  if (s.indexOf('W-L0') > -1) return 'danger';
  if (s.indexOf('升学') > -1) return 'warning';
  if (s.indexOf('成长') > -1) return 'info';
  return 'primary';
}`},statusType:{type:"JSFunction",value:`(s) => {
  if (s === '正常') return 'success';
  if (s === '未覆盖兜底') return 'warning';
  if (s === '安全熔断') return 'danger';
  return 'info';
}`},handleRefresh:{type:"JSFunction",value:`() => {
  if (this.state.refreshing) return;
  this.state.refreshing = true;
  const self = this;
  setTimeout(() => {
    self.state.refreshing = false;
    const t = new Date();
    const pad = (n) => String(n).padStart(2, '0');
    self.state.updatedAt = pad(t.getHours()) + ':' + pad(t.getMinutes());
  }, 700);
}`},toggleCov:{type:"JSFunction",value:`() => {
  this.state.covOpen = !this.state.covOpen;
}`}},x={},b={filteredLogs:{type:"JSFunction",value:`() => {
  if (this.state.onlyAbnormal === '全部') return this.state.logs;
  return this.state.logs.filter((l) => l.status === this.state.onlyAbnormal);
}`},heatCells:{type:"JSFunction",value:`() => {
  const out = [];
  const H = this.state.heat;
  const L = this.state.hourLabels;
  for (let d = 0; d < 14; d++) {
    for (let h = 0; h < 6; h++) {
      out.push({
        i: d * 6 + h,
        lv: H[h][d],
        label: '第 ' + (d + 1) + ' 天 · ' + L[h] + ':00 时段 · ' + (H[h][d] * 7) + ' 次'
      });
    }
  }
  return out;
}`}},h={},u={},g="1794457930808",k=[],y={},w=!0,E={id:e,css:n,name:s,refs:i,emits:t,nodes:a,props:l,slots:o,state:r,watch:d,expose:p,inject:c,locked:f,apiMode:m,methods:v,provide:x,computed:b,reactives:h,lifeCycles:u,__VERSION__:g,composables:k,dataSources:y,__VTJ_BLOCK__:w};export{g as __VERSION__,w as __VTJ_BLOCK__,m as apiMode,k as composables,b as computed,n as css,y as dataSources,E as default,t as emits,p as expose,e as id,c as inject,u as lifeCycles,f as locked,v as methods,s as name,a as nodes,l as props,x as provide,h as reactives,i as refs,o as slots,r as state,d as watch};
