const e="tr0e9af6",n=`/* ==== 动效基线（由 patch/m7_global_css.py 同步，勿手改） ==== */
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

.growth-plan-page {
  height: 100%;
  display: flex;
  flex-direction: column;
  padding: 8px 4px;
  box-sizing: border-box;
  background: #fff;
  border-radius: 12px;
}
.growth-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 18px 22px 14px;
  border-bottom: 1px solid #f0f1f3;
  flex-shrink: 0;
}
.growth-title h2 {
  margin: 0;
  font-size: 20px;
  font-weight: 700;
  color: #1f2937;
}
.growth-desc {
  margin: 6px 0 0;
  font-size: 13px;
  color: #6b7280;
}
.growth-target {
  display: flex;
  align-items: center;
  gap: 10px;
}
.target-label {
  font-size: 13px;
  color: #6b7280;
}
.overview-card {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin: 18px 22px;
  padding: 18px 24px;
  background: #f8faff;
  border: 1px solid #e6efff;
  border-radius: 12px;
  flex-shrink: 0;
}
.overview-title {
  margin: 0;
  font-size: 16px;
  font-weight: 600;
  color: #1f2937;
}
.overview-sub {
  margin: 6px 0 0;
  font-size: 13px;
  color: #6b7280;
}
.growth-content {
  flex: 1;
  display: grid;
  grid-template-columns: 1.2fr 0.8fr;
  gap: 24px;
  padding: 0 22px;
  overflow-y: auto;
}
.block-title {
  margin: 0 0 16px;
  font-size: 15px;
  font-weight: 600;
  color: #1f2937;
}
.growth-timeline {
  padding-left: 4px;
}
.phase-card {
  padding: 14px 16px;
  background: #fff;
  border: 1px solid #eef0f3;
  border-radius: 10px;
  transition: border-color 0.2s, box-shadow 0.2s;
}
.phase-card:hover {
  border-color: #c7d7fe;
  box-shadow: 0 6px 16px rgba(47, 107, 255, 0.08);
}
.phase-done {
  border-color: #d3f0d9;
  background: #f9fefb;
}
.phase-head {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 8px;
}
.phase-name {
  font-size: 14px;
  font-weight: 600;
  color: #111827;
}
.phase-desc {
  margin: 0 0 14px;
  font-size: 13px;
  line-height: 1.6;
  color: #6b7280;
}
.phase-steps {
  display: flex;
  flex-direction: column;
  gap: 10px;
}
.step-item {
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 13px;
  color: #4b5563;
}
.step-dot {
  width: 8px;
  height: 8px;
  border-radius: 50%;
  background: #d1d5db;
  flex-shrink: 0;
}
.step-dot.completed {
  background: #67c23a;
}
.step-cert {
  margin-left: auto;
  padding: 2px 8px;
  font-size: 12px;
  color: #2f6bff;
  background: #eef3ff;
  border-radius: 4px;
}
.skill-list {
  display: flex;
  flex-direction: column;
  gap: 16px;
}
.skill-card {
  padding: 14px 16px;
  border: 1px solid #eef0f3;
  border-radius: 10px;
  background: #fff;
}
.skill-head {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 10px;
}
.skill-name {
  font-size: 14px;
  font-weight: 600;
  color: #111827;
}
.skill-score {
  font-size: 13px;
  font-weight: 600;
  color: #2f6bff;
}
.skill-tip {
  margin: 10px 0 0;
  font-size: 12px;
  line-height: 1.5;
  color: #9ca3af;
}
.plan-actions {
  flex-shrink: 0;
  display: flex;
  justify-content: flex-end;
  gap: 12px;
  padding: 14px 22px 16px;
  border-top: 1px solid #f0f1f3;
}

/* ---- 补丁新增 ---- */
.goal-card {
  display: flex;
  align-items: flex-start;
  gap: 10px;
  background: #eef3fe;
  border: 1px solid #d8e3ff;
  border-radius: 10px;
  padding: 12px 16px;
  margin-bottom: 12px;
}
.goal-label { flex-shrink: 0; font-size: 12px; color: #2f6bff; font-weight: 600; }
.goal-text { font-size: 13px; line-height: 1.8; color: #1f2937; }
.step-item { cursor: pointer; }
.step-item .step-text { transition: color .15s ease; }
.step-item.done .step-text { color: #9ca3af; text-decoration: line-through; }



/* ---- 补丁新增 ---- */
.goal-card {
  display: flex;
  align-items: flex-start;
  gap: 10px;
  background: #eef3fe;
  border: 1px solid #d8e3ff;
  border-radius: 10px;
  padding: 12px 16px;
  margin-bottom: 12px;
}
.goal-label { flex-shrink: 0; font-size: 12px; color: #2f6bff; font-weight: 600; }
.goal-text { font-size: 13px; line-height: 1.8; color: #1f2937; }
.step-item { cursor: pointer; }
.step-item .step-text { transition: color .15s ease; }
.step-item.done .step-text { color: #9ca3af; text-decoration: line-through; }

/* ---- 勾选回报 toast ---- */
@keyframes gToast { from { opacity: 0; transform: translate(-50%, 10px); } to { opacity: 1; transform: translate(-50%, 0); } }
.growth-toast { position: fixed; left: 50%; bottom: 28px; z-index: 40; padding: 8px 16px; border-radius: 8px;
  background: #1f2937; color: #fff; font-size: 12.5px; line-height: 1.5; white-space: nowrap;
  box-shadow: 0 8px 24px rgba(20,25,35,.22); animation: gToast .24s cubic-bezier(.2,.8,.2,1) both; }

/* ==== 以下由 patch/m0_css.py 从 .vue 同步 ==== */
.plan-page {
    position: relative;
    flex: 1;
    min-width: 0;
    overflow-y: auto;
    padding: 18px 20px 24px;
    box-sizing: border-box;
  }
  .motion-toast {
    position: fixed;
    left: 50%;
    bottom: 28px;
    z-index: 40;
    padding: 8px 16px;
    border-radius: 8px;
    background: #1f2937;
    color: #fff;
    font-size: 12.5px;
    line-height: 1.5;
    white-space: nowrap;
    box-shadow: 0 8px 24px rgba(20, 25, 35, 0.22);
    transform: translate(-50%, 0);
  }
  .toast-enter-active {
    transition: opacity 0.16s ease, transform 0.24s cubic-bezier(0.2, 0.8, 0.2, 1);
  }
  .toast-leave-active {
    transition: opacity 0.16s ease, transform 0.16s ease;
  }
  .toast-enter-from,
  .toast-leave-to {
    opacity: 0;
    transform: translate(-50%, 10px);
  }
  .page-header {
    display: flex;
    align-items: flex-start;
    justify-content: space-between;
    gap: 16px;
    margin-bottom: 12px;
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
    max-width: 720px;
  }
  .target {
    flex-shrink: 0;
    display: flex;
    align-items: center;
    gap: 8px;
  }
  .target-label {
    font-size: 12px;
    color: #9ca3af;
  }
  .goal-card {
    display: flex;
    align-items: flex-start;
    gap: 10px;
    background: #eef3fe;
    border: 1px solid #d8e3ff;
    border-radius: 10px;
    padding: 12px 16px;
    margin-bottom: 12px;
  }
  .goal-label {
    flex-shrink: 0;
    font-size: 12px;
    color: #2f6bff;
    font-weight: 600;
  }
  .goal-text {
    font-size: 13px;
    line-height: 1.8;
    color: #1f2937;
  }
  .overview {
    display: flex;
    align-items: center;
    gap: 24px;
    background: #fff;
    border: 1px solid #eef0f3;
    border-radius: 12px;
    padding: 14px 18px;
    margin-bottom: 14px;
  }
  .overview-left h3 {
    margin: 0 0 4px;
    font-size: 14px;
    color: #1f2937;
  }
  .overview-sub {
    margin: 0;
    font-size: 12px;
    color: #6b7280;
  }
  .overview-sub b {
    color: #2f6bff;
  }
  .overview-facts {
    display: flex;
    flex-wrap: wrap;
    gap: 12px;
    margin-top: 7px;
  }
  .ov-fact {
    display: inline-flex;
    align-items: center;
    gap: 5px;
    font-size: 11px;
    color: #9ca3af;
  }
  .ov-dot {
    width: 4px;
    height: 4px;
    border-radius: 50%;
    background: #cfd6e2;
    flex-shrink: 0;
  }
  /* 完成度环 */
  .ring-wrap {
    position: relative;
    flex-shrink: 0;
    width: 86px;
    height: 86px;
    display: flex;
    align-items: center;
    justify-content: center;
  }
  .ring {
    position: absolute;
    inset: 0;
    width: 100%;
    height: 100%;
    transform: rotate(-90deg);
  }
  .ring circle {
    fill: none;
    stroke-width: 5;
    stroke-linecap: round;
  }
  .ring-bg {
    stroke: #eef1f6;
  }
  .ring-fg {
    stroke: #2f6bff;
    stroke-dasharray: 119.38;
    transition: stroke-dashoffset 0.52s cubic-bezier(0.2, 0.8, 0.2, 1);
  }
  .ring-num {
    position: relative;
    font-size: 19px;
    font-weight: 600;
    color: #1f2937;
    letter-spacing: -0.02em;
  }
  .ring-num em {
    font-style: normal;
    font-size: 10px;
    color: #9ca3af;
    margin-left: 1px;
  }
  .columns {
    display: grid;
    grid-template-columns: minmax(0, 1fr) 300px;
    gap: 14px;
  }
  .timeline,
  .skills {
    background: #fff;
    border: 1px solid #eef0f3;
    border-radius: 12px;
    padding: 16px 18px;
  }
  .block-title {
    margin: 0 0 12px;
    font-size: 13.5px;
    color: #1f2937;
  }
  .phase-name {
    font-size: 13.5px;
    font-weight: 600;
    color: #1f2937;
    margin-right: 8px;
  }
  .phase-desc {
    margin: 6px 0 8px;
    font-size: 12px;
    line-height: 1.7;
    color: #6b7280;
  }
  .steps {
    display: flex;
    flex-direction: column;
    gap: 4px;
  }
  .step {
    display: flex;
    align-items: center;
    gap: 8px;
    padding: 5px 0;
    cursor: pointer;
    font-size: 12.5px;
    color: #374151;
  }
  .box {
    width: 15px;
    height: 15px;
    flex-shrink: 0;
    border: 1px solid #d1d5db;
    border-radius: 4px;
    font-size: 10px;
    line-height: 13px;
    text-align: center;
    color: #fff;
  }
  .step.done .box {
    background: #2f6bff;
    border-color: #2f6bff;
  }
  .step.done .step-text {
    color: #9ca3af;
    text-decoration: line-through;
  }
  .cert {
    font-size: 10.5px;
    color: #a86a00;
    background: #fff7e6;
    border-radius: 4px;
    padding: 0 6px;
  }
  .skill-card {
    margin-bottom: 14px;
  }
  .skill-head {
    display: flex;
    align-items: baseline;
    justify-content: space-between;
    margin-bottom: 6px;
  }
  .skill-name {
    font-size: 12.5px;
    color: #374151;
  }
  .skill-score {
    font-size: 12px;
    color: #2f6bff;
  }
  .skill-tip {
    margin: 6px 0 0;
    font-size: 11.5px;
    line-height: 1.7;
    color: #9ca3af;
  }
  .skill-note {
    margin-top: 4px;
    padding-top: 10px;
    border-top: 1px dashed #eef0f3;
    font-size: 11px;
    line-height: 1.7;
    color: #b9bdc4;
  }
  .actions {
    display: flex;
    justify-content: flex-end;
    gap: 10px;
    margin-top: 14px;
  }
/* ==== .vue 同步结束 ==== */`,s="GrowthPlan",i={},t=[],a=JSON.parse(`[{"id":"t1zr0e9wi7","from":"","name":"div","props":{"class":"growth-plan-page"},"events":{},"locked":false,"children":[{"id":"t20r0e9wi7","from":"","name":"div","props":{"class":"growth-header"},"events":{},"locked":false,"children":[{"id":"t21r0e9wi7","from":"","name":"div","props":{"class":"growth-title"},"events":{},"locked":false,"children":[{"id":"t22r0e9wi7","from":"","name":"h2","props":{},"events":{},"locked":false,"children":"成长计划","invisible":false,"directives":[]},{"id":"t23r0e9wi7","from":"","name":"p","props":{"class":"growth-desc"},"events":{},"locked":false,"children":"目标拆到学期：每学期一句话、几件能勾的事、对应的证书或比赛。勾选只存在这台设备上。","invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"t24r0e9wi9","from":"","name":"div","props":{"class":"growth-target"},"events":{},"locked":false,"children":[{"id":"t25r0e9wi9","from":"","name":"span","props":{"class":"target-label"},"events":{},"locked":false,"children":"目标职业","invisible":false,"directives":[]},{"id":"t26r0e9wie","from":"element-plus","name":"ElTag","props":{"type":"primary"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.state.targetCareer"},"invisible":false,"directives":[]}],"invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"t27r0e9wie","from":"","name":"div","props":{"class":"overview-card"},"events":{},"locked":false,"children":[{"id":"t28r0e9wie","from":"","name":"div","props":{"class":"overview-left"},"events":{},"locked":false,"children":[{"id":"t29r0e9wie","from":"","name":"h3","props":{"class":"overview-title"},"events":{},"locked":false,"children":"计划总进度","invisible":false,"directives":[]},{"id":"t2ar0e9wie","from":"","name":"p","props":{"class":"overview-sub"},"events":{},"locked":false,"children":[{"id":"t34r0e9wr1","from":"","name":"span","props":{},"events":{},"locked":false,"children":[{"id":"t35r0e9wr1","from":"","name":"span","props":{},"events":{},"locked":false,"children":"完成 ","invisible":false,"directives":[]},{"id":"t36r0e9wr1","from":"","name":"span","props":{},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.state.completedSteps"},"invisible":false,"directives":[]},{"id":"t37r0e9wr1","from":"","name":"span","props":{},"events":{},"locked":false,"children":" / ","invisible":false,"directives":[]},{"id":"t38r0e9wr1","from":"","name":"span","props":{},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.state.totalSteps"},"invisible":false,"directives":[]},{"id":"t39r0e9wr1","from":"","name":"span","props":{},"events":{},"locked":false,"children":" 个成长任务","invisible":false,"directives":[]}],"invisible":false,"directives":[]}],"invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"t2br0e9wie","from":"","name":"div","props":{"class":"overview-right"},"events":{},"locked":false,"children":[{"id":"pxskkct674","from":"","name":"div","props":{"class":"ring-wrap"},"events":{},"locked":false,"children":[{"id":"pxqt17wwik","from":"","name":"svg","props":{"viewBox":"0 0 48 48","aria-hidden":"true","class":"ring"},"events":{},"locked":false,"children":[{"id":"px39gegany","from":"","name":"circle","props":{"cx":"24","cy":"24","r":"19","class":"ring-bg"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]},{"id":"pxnp7gd6wa","from":"","name":"circle","props":{"cx":"24","cy":"24","r":"19","style":{"type":"JSExpression","value":"{ strokeDashoffset: 119.38 * (1 - (this.overallProgress.value || 0) / 100) }"},"class":"ring-fg"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"pxfygo21mi","from":"","name":"span","props":{"class":"ring-num num"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"(this.overallProgress.value || 0) + \\"%\\""},"invisible":false,"directives":[]}],"invisible":false,"directives":[]}],"invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"pxxpyx9hla","from":"","name":"div","props":{"class":"goal-card"},"events":{},"locked":false,"children":[{"id":"px9dd0iqem","from":"","name":"span","props":{"class":"goal-label"},"events":{},"locked":false,"children":"目标一句话","invisible":false,"directives":[]},{"id":"pxodf4rkz6","from":"","name":"span","props":{"class":"goal-text"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.state.goalSentence"},"invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"t2dr0e9wie","from":"","name":"div","props":{"class":"growth-content"},"events":{},"locked":false,"children":[{"id":"t2er0e9wie","from":"","name":"div","props":{"class":"timeline-block"},"events":{},"locked":false,"children":[{"id":"t2fr0e9wie","from":"","name":"h3","props":{"class":"block-title"},"events":{},"locked":false,"children":"阶段规划","invisible":false,"directives":[]},{"id":"t2gr0e9wie","from":"element-plus","name":"ElTimeline","props":{"class":"growth-timeline"},"events":{},"locked":false,"children":[{"id":"t2hr0e9wie","from":"element-plus","name":"ElTimelineItem","props":{"key":{"type":"JSExpression","value":"this.context.phase.id"},"type":{"type":"JSExpression","value":"this.getPhaseType(this.context.phase.status)"},"hollow":{"type":"JSExpression","value":"this.context.phase.status === 'todo'"},"placement":"top","timestamp":{"type":"JSExpression","value":"this.context.phase.period"}},"events":{},"locked":false,"children":[{"id":"t2ir0e9wie","from":"","name":"div","props":{"class":{"type":"JSExpression","value":"Object.assign(\\n  { 'phase-card': true },\\n  { 'phase-done': this.context.phase.status === 'done' }\\n)"}},"events":{},"locked":false,"children":[{"id":"t2jr0e9wie","from":"","name":"div","props":{"class":"phase-head"},"events":{},"locked":false,"children":[{"id":"t2kr0e9wie","from":"","name":"span","props":{"class":"phase-name"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.phase.name"},"invisible":false,"directives":[]},{"id":"t2lr0e9wie","from":"element-plus","name":"ElTag","props":{"size":"small","type":{"type":"JSExpression","value":"this.getStatusType(this.context.phase.status)"}},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.getStatusLabel(this.context.phase.status)"},"invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"t2mr0e9wie","from":"","name":"p","props":{"class":"phase-desc"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.phase.desc"},"invisible":false,"directives":[]},{"id":"t2nr0e9wie","from":"","name":"div","props":{"class":"phase-steps"},"events":{},"locked":false,"children":[{"id":"t2or0e9wie","from":"","name":"div","props":{"key":{"type":"JSExpression","value":"this.context.step.id"},"class":{"type":"JSExpression","value":"Object.assign({ 'step-item': true }, { done: this.context.step.done })"}},"events":{"click":{"name":"click","handler":{"type":"JSExpression","value":"this.toggleStep(this.context.step)"},"modifiers":{}}},"locked":false,"children":[{"id":"t2pr0e9wie","from":"","name":"span","props":{"class":{"type":"JSExpression","value":"Object.assign({ 'step-dot': true }, { completed: this.context.step.done })"}},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]},{"id":"t2qr0e9wie","from":"","name":"span","props":{"class":"step-text"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.step.label"},"invisible":false,"directives":[]},{"id":"t2rr0e9wie","from":"","name":"span","props":{"class":"step-cert"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.step.cert"},"invisible":false,"directives":[{"id":"t3ar0e9wr1","name":"vIf","value":{"type":"JSExpression","value":"this.context.step.cert"}}]}],"invisible":false,"directives":[{"id":"t3br0e9wr1","name":"vFor","value":{"type":"JSExpression","value":"this.context.phase.steps"},"iterator":{"item":"step","index":"index"}}]}],"invisible":false,"directives":[]}],"invisible":false,"directives":[]}],"invisible":false,"directives":[{"id":"t3cr0e9wr1","name":"vFor","value":{"type":"JSExpression","value":"this.state.phases"},"iterator":{"item":"phase","index":"index"}}]}],"invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"t2sr0e9wie","from":"","name":"div","props":{"class":"skill-block"},"events":{},"locked":false,"children":[{"id":"t2tr0e9wie","from":"","name":"h3","props":{"class":"block-title"},"events":{},"locked":false,"children":"技能增强","invisible":false,"directives":[]},{"id":"t2ur0e9wie","from":"","name":"div","props":{"class":"skill-list"},"events":{},"locked":false,"children":[{"id":"t2vr0e9wie","from":"","name":"div","props":{"key":{"type":"JSExpression","value":"this.context.skill.name"},"class":"skill-card"},"events":{},"locked":false,"children":[{"id":"t2wr0e9wie","from":"","name":"div","props":{"class":"skill-head"},"events":{},"locked":false,"children":[{"id":"t2xr0e9wie","from":"","name":"span","props":{"class":"skill-name"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.skill.name"},"invisible":false,"directives":[]},{"id":"t2yr0e9wie","from":"","name":"span","props":{"class":"skill-score"},"events":{},"locked":false,"children":[{"id":"t3dr0e9wr1","from":"","name":"span","props":{},"events":{},"locked":false,"children":[{"id":"t3er0e9wr1","from":"","name":"span","props":{},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.skill.score"},"invisible":false,"directives":[]},{"id":"t3fr0e9wr1","from":"","name":"span","props":{},"events":{},"locked":false,"children":"%","invisible":false,"directives":[]}],"invisible":false,"directives":[]}],"invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"t2zr0e9wie","from":"element-plus","name":"ElProgress","props":{"color":{"type":"JSExpression","value":"this.context.skill.score > 70 ? '#67c23a' : '#e6a23c'"},"percentage":{"type":"JSExpression","value":"this.context.skill.score"},"stroke-width":{"type":"JSExpression","value":"8"}},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]},{"id":"t30r0e9wie","from":"","name":"p","props":{"class":"skill-tip"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.skill.tip"},"invisible":false,"directives":[]}],"invisible":false,"directives":[{"id":"t3gr0e9wr1","name":"vFor","value":{"type":"JSExpression","value":"this.state.skills"},"iterator":{"item":"skill","index":"index"}}]}],"invisible":false,"directives":[]}],"invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"t31r0e9wie","from":"","name":"div","props":{"class":"plan-actions"},"events":{},"locked":false,"children":[{"id":"t32r0e9wie","from":"element-plus","name":"ElButton","props":{"type":"primary"},"events":{"click":{"name":"click","handler":{"type":"JSFunction","value":"this.handleRefreshPlan"},"modifiers":{}}},"locked":false,"children":"按自评结果重排","invisible":false,"directives":[]},{"id":"t33r0e9wie","from":"element-plus","name":"ElButton","props":{},"events":{"click":{"name":"click","handler":{"type":"JSFunction","value":"this.handleExportPlan"},"modifiers":{}}},"locked":false,"children":"导出计划","invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"px0knx5hqb","from":"","name":"div","props":{"class":"growth-toast"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.state.toastMsg"},"invisible":false,"directives":[{"id":"d2o8txyu1","name":"vIf","value":{"type":"JSExpression","value":"this.state.toastMsg"}}]}],"invisible":false,"directives":[]}]`),r=[],o=[],l={targetCareer:{type:"JSExpression",value:"'Java 后端开发（初级）'"},goalSentence:{type:"JSExpression",value:"'把一门后端语言学通到能写增删改查，绩点稳在专业前 40%，大二下把「专插本还是就业」定下来。'"},totalSteps:{type:"JSExpression",value:"12"},completedSteps:{type:"JSExpression",value:"6"},overallProgress:{type:"JSExpression",value:"50"},phases:{type:"JSExpression",value:`[
  {
    id: 1,
    name: '大一上 · 把底子打住',
    period: '2025-09 ~ 2026-01',
    status: 'done',
    desc: '目标：不挂科，把一门语言的基础语法写熟。',
    steps: [
      { id: 11, label: 'C 语言或 Java 基础课学完，独立写完 3 个小练习', done: true, cert: null },
      { id: 12, label: '每周固定 6 小时上机，不攒到期末', done: true, cert: null },
      { id: 13, label: '把《计算机应用技术专业对口岗位表》读一遍', done: true, cert: null }
    ]
  },
  {
    id: 2,
    name: '大一下 · 能独立跑起一个小项目',
    period: '2026-02 ~ 2026-07',
    status: 'done',
    desc: '目标：从「会语法」到「能做出东西」，把数据库接上。',
    steps: [
      { id: 21, label: 'MySQL 建库建表，写完增删改查', done: true, cert: null },
      { id: 22, label: '用 Git 管一个自己的仓库', done: true, cert: null },
      { id: 23, label: '做完一个课程项目，写清楚 README', done: true, cert: '校内程序设计实训' }
    ]
  },
  {
    id: 3,
    name: '大二上 · 定方向，开始攒作品',
    period: '2026-09 ~ 2027-01',
    status: 'doing',
    desc: '目标：后端或前端选一个，别再摇摆；作品能发链接给人看。',
    steps: [
      { id: 31, label: '选定后端或前端方向，停掉另一个', done: true, cert: null },
      { id: 32, label: '刷 50 道基础面试题（数据结构 + SQL）', done: false, cert: null },
      { id: 33, label: '做一份能演示的作品集，部署上线', done: false, cert: '省级职业院校技能大赛（软件类）' }
    ]
  },
  {
    id: 4,
    name: '大二下 · 专插本还是就业，二选一',
    period: '2027-02 ~ 2027-07',
    status: 'todo',
    desc: '目标：把选择落到具体动作上，而不是一直想着。',
    steps: [
      { id: 41, label: '确认专插本目标院校与考试科目（或确认放弃）', done: false, cert: null },
      { id: 42, label: '选就业：开始投第一份实习', done: false, cert: null },
      { id: 43, label: '更新简历，投 10 家看回音', done: false, cert: '1+X Web 前端开发（初级）' }
    ]
  }
]`},skills:{type:"JSExpression",value:`[
  { name: 'SQL 与数据库设计', score: 70, tip: '能建表写查询，建议补一次索引与慢查询的练习' },
  { name: '一门后端语言（Java）', score: 55, tip: '语法够用，缺的是把接口和数据库串起来的完整项目' },
  { name: '项目表达与简历', score: 30, tip: '还没写过项目介绍，先把大一下那个项目写成 5 行' }
]`},toastMsg:{type:"JSExpression",value:"''"}},p=[],d=[],c=[],f=!1,m="composition",x={getStatusLabel:{type:"JSFunction",value:`(status) => {
  if (status === 'done') return '已完成';
  if (status === 'doing') return '进行中';
  return '待开始';
}`},getStatusType:{type:"JSFunction",value:`(status) => {
  if (status === 'done') return 'success';
  if (status === 'doing') return 'primary';
  return 'info';
}`},toggleStep:{type:"JSFunction",value:`(step) => {
  step.done = !step.done;
  const all = [];
  this.state.phases.forEach((p) => p.steps.forEach((s) => all.push(s)));
  const done = all.filter((s) => s.done).length;
  this.showToast(step.done
    ? '记上了 · 已完成 ' + done + '/' + all.length + ' 项'
    : '已撤回 · 还剩 ' + (all.length - done) + ' 项');
}`},handleExportPlan:{type:"JSFunction",value:`() => {
  this.$message.success('已生成可打印的路线图（演示环境不落盘）');
}`},handleRefreshPlan:{type:"JSFunction",value:`() => {
  this.$message.info('重新生成需要先完成「认识自己」的 12 道自评');
}`},showToast:{type:"JSFunction",value:`(text) => {
  this.state.toastMsg = text;
  const self = this;
  setTimeout(() => { self.state.toastMsg = ''; }, 2200);
}`}},v={},h={},g={},b={},u="1794457900147",k=[],y={},w=!0,S={id:e,css:n,name:s,refs:i,emits:t,nodes:a,props:r,slots:o,state:l,watch:p,expose:d,inject:c,locked:f,apiMode:m,methods:x,provide:v,computed:h,reactives:g,lifeCycles:b,__VERSION__:u,composables:k,dataSources:y,__VTJ_BLOCK__:w};export{u as __VERSION__,w as __VTJ_BLOCK__,m as apiMode,k as composables,h as computed,n as css,y as dataSources,S as default,t as emits,d as expose,e as id,c as inject,b as lifeCycles,f as locked,x as methods,s as name,a as nodes,r as props,v as provide,g as reactives,i as refs,o as slots,l as state,p as watch};
