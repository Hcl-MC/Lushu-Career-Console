const e="qr0e8iq5",n=`/* ==== 动效基线（由 patch/m7_global_css.py 同步，勿手改） ==== */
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

.career-library-page {
  height: 100%;
  display: flex;
  flex-direction: column;
  padding: 8px 4px;
  box-sizing: border-box;
  background: #fff;
  border-radius: 12px;
}
.career-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 18px 22px 14px;
  border-bottom: 1px solid #f0f1f3;
  flex-shrink: 0;
}
.career-title h2 {
  margin: 0;
  font-size: 20px;
  font-weight: 700;
  color: #1f2937;
}
.career-desc {
  margin: 6px 0 0;
  font-size: 13px;
  color: #6b7280;
}
.career-tools {
  display: flex;
  align-items: center;
  gap: 12px;
}
.career-search {
  width: 240px;
}
.career-select {
  width: 140px;
}
.career-empty {
  flex: 1;
  display: flex;
  align-items: center;
  justify-content: center;
}
.career-grid {
  flex: 1;
  display: grid;
  grid-template-columns: repeat(2, 1fr);
  gap: 16px;
  padding: 20px 22px;
  overflow-y: auto;
  align-content: start;
}
.career-card {
  padding: 16px;
  border: 1px solid #eef0f3;
  border-radius: 10px;
  background: #fff;
  transition: border-color 0.2s, box-shadow 0.2s;
  cursor: default;
}
.career-card:hover {
  border-color: #c7d7fe;
  box-shadow: 0 6px 16px rgba(47, 107, 255, 0.08);
}
.career-card-top {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 10px;
}
.career-badges {
  display: flex;
  align-items: center;
  gap: 8px;
}
.career-name {
  margin: 0 0 8px;
  font-size: 15px;
  font-weight: 600;
  color: #111827;
  line-height: 1.4;
}
.career-summary {
  margin: 0 0 12px;
  font-size: 13px;
  line-height: 1.6;
  color: #6b7280;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
}
.career-info {
  display: flex;
  gap: 20px;
  margin-bottom: 12px;
  font-size: 12px;
  color: #4b5563;
}
.info-item {
  white-space: nowrap;
}
.career-skills {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
  margin-bottom: 14px;
}
.skill-tag {
  background: #f5f7fa;
  border-color: #e5e7eb;
  color: #4b5563;
}
.career-actions {
  display: flex;
  justify-content: flex-end;
  padding-top: 4px;
}
.career-pagination {
  flex-shrink: 0;
  display: flex;
  justify-content: center;
  padding: 12px 0 14px;
}

/* ---- 补丁新增 ---- */
.path-compare {
  background: #fff;
  border: 1px solid #eef0f3;
  border-radius: 12px;
  padding: 14px 16px;
  margin-bottom: 14px;
}
.path-compare-head { display: flex; align-items: baseline; gap: 8px; margin-bottom: 10px; }
.path-compare-title { font-size: 14px; font-weight: 600; color: #1f2937; }
.path-compare-sub { font-size: 11.5px; color: #9ca3af; }
.path-grid { display: grid; grid-template-columns: repeat(3, minmax(0, 1fr)); gap: 10px; }
.path-card {
  border: 1px solid #eef0f3;
  border-radius: 8px;
  padding: 10px 12px;
  background: #fbfcfe;
}
.path-card.miss { background: #fffdf7; border-color: #ffe0a3; }
.path-name { display: block; font-size: 13px; font-weight: 600; color: #2f6bff; margin-bottom: 6px; }
.path-card.miss .path-name { color: #a86a00; }
.path-row { display: flex; gap: 6px; font-size: 12px; line-height: 1.7; }
.path-k { flex-shrink: 0; width: 56px; color: #9ca3af; }
.path-v { color: #4b5563; }
.career-tip { font-size: 11.5px; color: #9ca3af; }
.career-why { margin-top: 8px; padding-top: 8px; border-top: 1px dashed #eef0f3; }
.why-title { display: block; font-size: 11.5px; color: #9ca3af; margin-bottom: 4px; }
.why-item { display: flex; gap: 4px; font-size: 12px; line-height: 1.7; color: #374151; }
.why-dot { color: #2f6bff; }
.career-gap { margin-top: 6px; font-size: 12px; line-height: 1.7; }
.gap-title {
  display: inline-block; margin-right: 6px; padding: 0 6px; border-radius: 4px;
  background: #fff2e8; color: #b25b00; font-size: 11px;
}
.gap-text { color: #4b5563; }
.career-source { margin-top: 8px; font-size: 11px; color: #b9bdc4; }

/* ---- 补丁新增 ---- */
.path-row { margin-bottom: 4px; }
.path-row:last-child { margin-bottom: 0; }



/* ---- 补丁新增 ---- */
.path-compare {
  background: #fff;
  border: 1px solid #eef0f3;
  border-radius: 12px;
  padding: 14px 16px;
  margin-bottom: 14px;
}
.path-compare-head { display: flex; align-items: baseline; gap: 8px; margin-bottom: 10px; }
.path-compare-title { font-size: 14px; font-weight: 600; color: #1f2937; }
.path-compare-sub { font-size: 11.5px; color: #9ca3af; }
.path-grid { display: grid; grid-template-columns: repeat(3, minmax(0, 1fr)); gap: 10px; }
.path-card {
  border: 1px solid #eef0f3;
  border-radius: 8px;
  padding: 10px 12px;
  background: #fbfcfe;
}
.path-card.miss { background: #fffdf7; border-color: #ffe0a3; }
.path-name { display: block; font-size: 13px; font-weight: 600; color: #2f6bff; margin-bottom: 6px; }
.path-card.miss .path-name { color: #a86a00; }
.path-row { display: flex; gap: 6px; font-size: 12px; line-height: 1.7; }
.path-k { flex-shrink: 0; width: 56px; color: #9ca3af; }
.path-v { color: #4b5563; }
.career-tip { font-size: 11.5px; color: #9ca3af; }
.career-why { margin-top: 8px; padding-top: 8px; border-top: 1px dashed #eef0f3; }
.why-title { display: block; font-size: 11.5px; color: #9ca3af; margin-bottom: 4px; }
.why-item { display: flex; gap: 4px; font-size: 12px; line-height: 1.7; color: #374151; }
.why-dot { color: #2f6bff; }
.career-gap { margin-top: 6px; font-size: 12px; line-height: 1.7; }
.gap-title {
  display: inline-block; margin-right: 6px; padding: 0 6px; border-radius: 4px;
  background: #fff2e8; color: #b25b00; font-size: 11px;
}
.gap-text { color: #4b5563; }
.career-source { margin-top: 8px; font-size: 11px; color: #b9bdc4; }

/* ---- 补丁新增 ---- */
.path-row { margin-bottom: 4px; }
.path-row:last-child { margin-bottom: 0; }

/* ---- 岗位卡匹配度行内条 ---- */
@keyframes careerBar { from { transform: scaleX(0); } to { transform: scaleX(1); } }
@keyframes careerIn { from { opacity: 0; transform: translateY(8px); } to { opacity: 1; transform: none; } }
.career-card { animation: careerIn .34s cubic-bezier(.2,.8,.2,1) both; }
.career-card:hover { border-color: #dbe4ff; box-shadow: 0 6px 20px rgba(47,107,255,.09); }
.career-match { display: flex; align-items: center; gap: 8px; margin: 2px 0 10px; }
.career-match-label { font-size: 11px; color: #9ca3af; flex-shrink: 0; }
.career-match-track { flex: 1; min-width: 0; height: 5px; border-radius: 3px; background: #f1f4f9; overflow: hidden; }
.career-match-track i { display: block; height: 100%; border-radius: 3px; background: linear-gradient(90deg, #a9c2ff, #2f6bff); transform-origin: left center; animation: careerBar .55s cubic-bezier(.2,.8,.2,1) both; }
.career-match-val { width: 34px; text-align: right; font-size: 11.5px; font-weight: 600; color: #2f6bff; flex-shrink: 0; }

/* ==== 以下由 patch/m0_css.py 从 .vue 同步 ==== */
.career-page {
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
    max-width: 720px;
  }
  .tip {
    flex-shrink: 0;
    font-size: 11.5px;
    color: #9ca3af;
    background: #fff;
    border: 1px solid #eef0f3;
    border-radius: 8px;
    padding: 8px 12px;
    max-width: 240px;
    line-height: 1.6;
  }
  .path-compare {
    background: #fff;
    border: 1px solid #eef0f3;
    border-radius: 12px;
    padding: 14px 16px;
    margin-bottom: 14px;
  }
  .path-head {
    display: flex;
    align-items: baseline;
    gap: 8px;
    margin-bottom: 10px;
  }
  .path-title {
    font-size: 14px;
    font-weight: 600;
    color: #1f2937;
  }
  .path-sub {
    font-size: 11.5px;
    color: #9ca3af;
  }
  .path-grid {
    display: grid;
    grid-template-columns: repeat(3, minmax(0, 1fr));
    gap: 10px;
  }
  .path-card {
    border: 1px solid #eef0f3;
    border-radius: 8px;
    padding: 10px 12px;
    background: #fbfcfe;
  }
  .path-card.miss {
    background: #fffdf7;
    border-color: #ffe0a3;
  }
  .path-name {
    display: block;
    font-size: 13px;
    font-weight: 600;
    color: #2f6bff;
    margin-bottom: 6px;
  }
  .path-card.miss .path-name {
    color: #a86a00;
  }
  .path-row {
    display: flex;
    gap: 6px;
    font-size: 12px;
    line-height: 1.6;
    margin-bottom: 4px;
  }
  .path-row:last-child {
    margin-bottom: 0;
  }
  .path-k {
    flex-shrink: 0;
    width: 56px;
    color: #9ca3af;
  }
  .path-v {
    color: #4b5563;
  }
  .toolbar {
    display: flex;
    align-items: center;
    gap: 10px;
    margin-bottom: 12px;
  }
  .search {
    width: 220px;
  }
  .sel {
    width: 140px;
  }
  .count {
    font-size: 11.5px;
    color: #9ca3af;
  }
  .job-grid {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
    gap: 12px;
  }
  .job-card {
    background: #fff;
    border: 1px solid #eef0f3;
    border-radius: 12px;
    padding: 14px 16px;
    display: flex;
    flex-direction: column;
    animation: jobIn 0.34s cubic-bezier(0.2, 0.8, 0.2, 1) both;
    transition: border-color 0.16s ease, box-shadow 0.16s ease, transform 0.16s ease;
  }
  .job-card:hover {
    border-color: #dbe4ff;
    box-shadow: 0 6px 20px rgba(47, 107, 255, 0.09);
    transform: translateY(-2px);
  }
  @keyframes jobIn {
    from {
      opacity: 0;
      transform: translateY(8px);
    }
    to {
      opacity: 1;
      transform: none;
    }
  }
  @keyframes barGrow {
    from {
      transform: scaleX(0);
    }
    to {
      transform: scaleX(1);
    }
  }
  .match-row {
    display: flex;
    align-items: center;
    gap: 8px;
    margin: 2px 0 10px;
  }
  .match-label {
    font-size: 11px;
    color: #9ca3af;
    flex-shrink: 0;
  }
  .match-track {
    flex: 1;
    height: 5px;
    min-width: 0;
    border-radius: 3px;
    background: #f1f4f9;
    overflow: hidden;
  }
  .match-track i {
    display: block;
    height: 100%;
    border-radius: 3px;
    background: linear-gradient(90deg, #a9c2ff, #2f6bff);
    transform-origin: left center;
    animation: barGrow 0.55s cubic-bezier(0.2, 0.8, 0.2, 1) both;
  }
  .match-val {
    width: 34px;
    text-align: right;
    font-size: 11.5px;
    font-weight: 600;
    color: #2f6bff;
    flex-shrink: 0;
  }
  .job-top {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 8px;
  }
  .badges {
    display: flex;
    gap: 6px;
  }
  .job-name {
    margin: 10px 0 6px;
    font-size: 15px;
    color: #1f2937;
  }
  .job-summary {
    margin: 0 0 10px;
    font-size: 12.5px;
    line-height: 1.75;
    color: #6b7280;
  }
  .job-info {
    display: flex;
    gap: 16px;
    font-size: 12px;
    color: #4b5563;
  }
  .job-skills {
    display: flex;
    flex-wrap: wrap;
    gap: 6px;
    margin-top: 10px;
  }
  .why {
    margin-top: 10px;
    padding-top: 10px;
    border-top: 1px dashed #eef0f3;
  }
  .why-title {
    display: block;
    font-size: 11.5px;
    color: #9ca3af;
    margin-bottom: 4px;
  }
  .why-item {
    display: flex;
    gap: 4px;
    font-size: 12px;
    line-height: 1.7;
    color: #374151;
  }
  .why-dot {
    color: #2f6bff;
  }
  .gap {
    margin-top: 8px;
    font-size: 12px;
    line-height: 1.7;
  }
  .gap-title {
    display: inline-block;
    margin-right: 6px;
    padding: 0 6px;
    border-radius: 4px;
    background: #fff2e8;
    color: #b25b00;
    font-size: 11px;
  }
  .gap-text {
    color: #4b5563;
  }
  .job-source {
    margin-top: 10px;
    font-size: 11px;
    color: #b9bdc4;
  }
  /* ▲ 展开到最高：同一条事实摊成三步 */
  .job-more {
    margin-top: 10px;
    align-self: flex-start;
    display: inline-flex;
    align-items: center;
    gap: 4px;
    padding: 2px 8px;
    border: 1px solid #e7ecf5;
    border-radius: 6px;
    background: #fff;
    color: #6b7280;
    font-size: 11px;
    font-family: inherit;
    cursor: pointer;
    transition:
      color var(--m-fast) var(--m-ease),
      border-color var(--m-fast) var(--m-ease),
      background var(--m-fast) var(--m-ease);
  }
  .job-more:hover {
    color: #2f6bff;
    border-color: #cfdcff;
    background: #f7f9ff;
  }
  .jm-chev {
    font-size: 9px;
    transition: transform var(--m-fast) var(--m-ease);
  }
  .jm-chev.open {
    transform: rotate(180deg);
  }
  .job-detail {
    margin-top: 8px;
    padding: 8px 10px;
    border-radius: 8px;
    background: #fbfcff;
    border: 1px solid #eef3fc;
    animation: refIn 0.22s var(--m-ease) both;
  }
  .jd-row {
    display: flex;
    gap: 7px;
    padding: 3px 0;
    font-size: 11.5px;
    line-height: 1.7;
    color: #4b5563;
  }
  .jd-text {
    flex: 1;
    min-width: 0;
  }
  .jd-note {
    margin-top: 5px;
    padding-top: 5px;
    border-top: 1px dashed #e6ecf8;
    font-size: 10.5px;
    color: #a8b0bd;
  }
  .page-note {
    margin-top: 14px;
    font-size: 11.5px;
    line-height: 1.8;
    color: #9ca3af;
  }
/* ==== .vue 同步结束 ==== */`,a="CareerLibrary",r={paths:{type:"JSExpression",value:`[
  {
    key: 'job',
    name: '直接就业',
    threshold: '大专学历 + 一个能演示的项目',
    time: '大三上开始投递，边实习边定岗',
    risk: '起薪偏低，岗位集中在中小公司',
    covered: true
  },
  {
    key: 'zsb',
    name: '专插本',
    threshold: '应届毕业 + 无违纪 + 通过省考试院考试',
    time: '2 年全日制本科',
    risk: '名额少、专业受限，需提前确认目标院校',
    covered: true
  },
  {
    key: 'kb',
    name: '考编 / 考公',
    threshold: '以当年招考公告为准',
    time: '以当年招考公告为准',
    risk: '名额与专业限制需提前确认目标院校',
    covered: false
  }
]`}},i=[],s=JSON.parse(`[{"id":"t0ir0e95qs","from":"","name":"div","props":{"class":"career-library-page"},"events":{},"locked":false,"children":[{"id":"t0jr0e95qs","from":"","name":"div","props":{"class":"career-header"},"events":{},"locked":false,"children":[{"id":"t0kr0e95qs","from":"","name":"div","props":{"class":"career-title"},"events":{},"locked":false,"children":[{"id":"t0lr0e95qs","from":"","name":"h2","props":{},"events":{},"locked":false,"children":"职业库","invisible":false,"directives":[]},{"id":"t0mr0e95qs","from":"","name":"p","props":{"class":"career-desc"},"events":{},"locked":false,"children":"本专业的对口岗位，以及就业 / 专插本 / 考编三条路的差别。每个数字都标了来源，没有样本的不给数字。","invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"t0nr0e95qs","from":"","name":"div","props":{"class":"career-tools"},"events":{},"locked":false,"children":[{"id":"t0or0e95qt","from":"element-plus","name":"ElInput","props":{"class":"career-search","clearable":"","placeholder":"搜索职业名称或技能"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[{"id":"t1fr0e95vl","name":"vModel","value":{"type":"JSExpression","value":"this.state.keyword"}}]},{"id":"t0pr0e95qt","from":"element-plus","name":"ElSelect","props":{"class":"career-select","placeholder":"全部领域"},"events":{},"locked":false,"children":[{"id":"pxej1p8uto","from":"element-plus","name":"ElOption","props":{"label":"全部","value":"全部"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]},{"id":"px1loqyoz8","from":"element-plus","name":"ElOption","props":{"label":"后端","value":"后端"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]},{"id":"pxfy1b5drz","from":"element-plus","name":"ElOption","props":{"label":"前端","value":"前端"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]},{"id":"pxh6c7knnq","from":"element-plus","name":"ElOption","props":{"label":"测试","value":"测试"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]},{"id":"pxdght0cfx","from":"element-plus","name":"ElOption","props":{"label":"运维","value":"运维"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]},{"id":"px0mtfg0f3","from":"element-plus","name":"ElOption","props":{"label":"电商","value":"电商"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]}],"invisible":false,"directives":[{"id":"t1gr0e95vl","name":"vModel","value":{"type":"JSExpression","value":"this.state.category"}}]}],"invisible":false,"directives":[]},{"id":"pxox5w8i6s","from":"","name":"div","props":{"class":"career-tip"},"events":{},"locked":false,"children":"匹配度是按知识库要求项逐条比对算出来的参考值，不是录取概率。","invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"px5fkcm6xz","from":"","name":"div","props":{"class":"path-compare"},"events":{},"locked":false,"children":[{"id":"px951lbady","from":"","name":"div","props":{"class":"path-compare-head"},"events":{},"locked":false,"children":[{"id":"pxdc9036tt","from":"","name":"span","props":{"class":"path-compare-title"},"events":{},"locked":false,"children":"三条路的差别","invisible":false,"directives":[]},{"id":"pxu2v5cv6o","from":"","name":"span","props":{"class":"path-compare-sub"},"events":{},"locked":false,"children":"就业与专插本按校本资料梳理；考编相关以当年招考公告为准","invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"pxqbcxx1og","from":"","name":"div","props":{"class":"path-grid"},"events":{},"locked":false,"children":[{"id":"pxj3z2egw5","from":"","name":"div","props":{"class":"path-card"},"events":{},"locked":false,"children":[{"id":"pxxoyzikru","from":"","name":"span","props":{"class":"path-name"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.p.name"},"invisible":false,"directives":[]},{"id":"pxrc3yp20x","from":"","name":"div","props":{"class":"path-row"},"events":{},"locked":false,"children":[{"id":"pxze654b1c","from":"","name":"span","props":{"class":"path-k"},"events":{},"locked":false,"children":"起步门槛","invisible":false,"directives":[]},{"id":"px4dhc1zc0","from":"","name":"span","props":{"class":"path-v"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.p.threshold"},"invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"pxgchkjgrw","from":"","name":"div","props":{"class":"path-row"},"events":{},"locked":false,"children":[{"id":"pxgrs0l9e3","from":"","name":"span","props":{"class":"path-k"},"events":{},"locked":false,"children":"时间成本","invisible":false,"directives":[]},{"id":"pxobievz07","from":"","name":"span","props":{"class":"path-v"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.p.time"},"invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"px6u08et3p","from":"","name":"div","props":{"class":"path-row"},"events":{},"locked":false,"children":[{"id":"pxm7k5co5t","from":"","name":"span","props":{"class":"path-k"},"events":{},"locked":false,"children":"主要风险","invisible":false,"directives":[]},{"id":"pxjx3i4q68","from":"","name":"span","props":{"class":"path-v"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.p.risk"},"invisible":false,"directives":[]}],"invisible":false,"directives":[]}],"invisible":false,"directives":[{"id":"dt5x62s45","name":"vFor","value":{"type":"JSExpression","value":"this.paths.value"},"iterator":{"item":"p","index":"index"}}]}],"invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"t0vr0e95qt","from":"","name":"div","props":{"class":"career-empty"},"events":{},"locked":false,"children":[{"id":"t0wr0e95qt","from":"element-plus","name":"ElEmpty","props":{"description":"没有找到匹配的职业，换个关键词试试"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]}],"invisible":false,"directives":[{"id":"t1hr0e95vl","name":"vIf","value":{"type":"JSExpression","value":"this.filteredCareers.value.length === 0"}}]},{"id":"t0xr0e95qt","from":"","name":"div","props":{"class":"career-grid"},"events":{},"locked":false,"children":[{"id":"t0yr0e95qt","from":"","name":"div","props":{"key":{"type":"JSExpression","value":"this.context.career.id"},"class":"career-card spot","style":{"type":"JSExpression","value":"'animation-delay: ' + (this.context.index * 45) + 'ms'"}},"events":{},"locked":false,"children":[{"id":"t0zr0e95qt","from":"","name":"div","props":{"class":"career-card-top"},"events":{},"locked":false,"children":[{"id":"t10r0e95qt","from":"element-plus","name":"ElTag","props":{"size":"small","effect":"plain"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.career.category"},"invisible":false,"directives":[]},{"id":"t11r0e95qt","from":"","name":"div","props":{"class":"career-badges"},"events":{},"locked":false,"children":[{"id":"t13r0e95qt","from":"element-plus","name":"ElTag","props":{"size":"small","type":{"type":"JSExpression","value":"this.getDemandType(this.context.career.demand)"}},"events":{},"locked":false,"children":[{"id":"t1lr0e95vl","from":"","name":"span","props":{},"events":{},"locked":false,"children":[{"id":"t1mr0e95vl","from":"","name":"span","props":{},"events":{},"locked":false,"children":"需求 ","invisible":false,"directives":[]},{"id":"t1nr0e95vl","from":"","name":"span","props":{},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.career.demand"},"invisible":false,"directives":[]}],"invisible":false,"directives":[]}],"invisible":false,"directives":[]}],"invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"t14r0e95qt","from":"","name":"h3","props":{"class":"career-name"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.career.name"},"invisible":false,"directives":[]},{"id":"t15r0e95qt","from":"","name":"p","props":{"class":"career-summary"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.career.summary"},"invisible":false,"directives":[]},{"id":"px8y7gzg54","from":"","name":"div","props":{"class":"career-match"},"events":{},"locked":false,"children":[{"id":"px3uu928g0","from":"","name":"span","props":{"class":"career-match-label"},"events":{},"locked":false,"children":"匹配度参考","invisible":false,"directives":[]},{"id":"pxgox6z9of","from":"","name":"span","props":{"class":"career-match-track"},"events":{},"locked":false,"children":[{"id":"pxoypspzn6","from":"","name":"i","props":{"style":{"type":"JSExpression","value":"'width: ' + this.context.career.match"}},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"pxoqjw5ruy","from":"","name":"span","props":{"class":"career-match-val"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.career.match"},"invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"t16r0e95qt","from":"","name":"div","props":{"class":"career-info"},"events":{},"locked":false,"children":[{"id":"t17r0e95qt","from":"","name":"span","props":{"class":"info-item"},"events":{},"locked":false,"children":[{"id":"t1or0e95vl","from":"","name":"span","props":{},"events":{},"locked":false,"children":[{"id":"t1pr0e95vl","from":"","name":"span","props":{},"events":{},"locked":false,"children":"薪资：","invisible":false,"directives":[]},{"id":"t1qr0e95vl","from":"","name":"span","props":{},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.career.salary"},"invisible":false,"directives":[]}],"invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"t18r0e95qt","from":"","name":"span","props":{"class":"info-item"},"events":{},"locked":false,"children":[{"id":"t1rr0e95vl","from":"","name":"span","props":{},"events":{},"locked":false,"children":[{"id":"t1sr0e95vl","from":"","name":"span","props":{},"events":{},"locked":false,"children":"经验：","invisible":false,"directives":[]},{"id":"t1tr0e95vl","from":"","name":"span","props":{},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.career.experience"},"invisible":false,"directives":[]}],"invisible":false,"directives":[]}],"invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"px7tignodh","from":"","name":"div","props":{"class":"career-why"},"events":{},"locked":false,"children":[{"id":"pxoxv71z7f","from":"","name":"span","props":{"class":"why-title"},"events":{},"locked":false,"children":"为什么推荐","invisible":false,"directives":[]},{"id":"pxvfm3bl3p","from":"","name":"div","props":{"class":"why-item"},"events":{},"locked":false,"children":[{"id":"pxmcwfr078","from":"","name":"span","props":{"class":"why-dot"},"events":{},"locked":false,"children":"·","invisible":false,"directives":[]},{"id":"px1urngdbm","from":"","name":"span","props":{},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.r"},"invisible":false,"directives":[]}],"invisible":false,"directives":[{"id":"d9ecfsoax","name":"vFor","value":{"type":"JSExpression","value":"this.context.career.reasons"},"iterator":{"item":"r","index":"index"}}]}],"invisible":false,"directives":[]},{"id":"px1af0vn91","from":"","name":"div","props":{"class":"career-gap"},"events":{},"locked":false,"children":[{"id":"px8ht3o7f0","from":"","name":"span","props":{"class":"gap-title"},"events":{},"locked":false,"children":"还差什么","invisible":false,"directives":[]},{"id":"pxbi66ch1r","from":"","name":"span","props":{"class":"gap-text"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.career.gap"},"invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"t19r0e95qt","from":"","name":"div","props":{"class":"career-skills"},"events":{},"locked":false,"children":[{"id":"t1ar0e95qt","from":"element-plus","name":"ElTag","props":{"key":{"type":"JSExpression","value":"this.context.skill"},"size":"small","class":"skill-tag"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.skill"},"invisible":false,"directives":[{"id":"t1ur0e95vl","name":"vFor","value":{"type":"JSExpression","value":"this.context.career.skills"},"iterator":{"item":"skill","index":"index"}}]}],"invisible":false,"directives":[]},{"id":"t1br0e95qt","from":"","name":"div","props":{"class":"career-actions"},"events":{},"locked":false,"children":[{"id":"t1cr0e95qt","from":"element-plus","name":"ElButton","props":{"size":"small","type":"primary","plain":""},"events":{"click":{"name":"click","handler":{"type":"JSExpression","value":"this.handleAnalyze(this.context.career)"},"modifiers":{}}},"locked":false,"children":"看能力对照","invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"pxwsu7ij8a","from":"","name":"div","props":{"class":"career-source"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.career.source"},"invisible":false,"directives":[]},{"id":"pxbmnp45ia","from":"","name":"button","props":{"class":"job-more press"},"events":{"click":{"type":"JSFunction","value":"() => this.toggleCareerDetail(career.id)"}},"locked":false,"children":[{"id":"pxflquyin4","from":"","name":"span","props":{"class":"jm-label"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.opened.value[career.id] ? '收起' : '展开细看'"},"invisible":false,"directives":[]},{"id":"pxk649h62s","from":"","name":"span","props":{"class":"jm-chev"},"events":{},"locked":false,"children":"▾","invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"pxxana8n56","from":"","name":"div","props":{"class":"job-detail"},"events":{},"locked":false,"children":[{"id":"pxj5rnktnw","from":"","name":"div","props":{"class":"jd-row"},"events":{},"locked":false,"children":[{"id":"pxf0pxio2h","from":"","name":"span","props":{"class":"idx"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"String(li + 1).padStart(2, \\"0\\")"},"invisible":false,"directives":[]},{"id":"pxl9fsnwab","from":"","name":"span","props":{"class":"jd-text"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"line"},"invisible":false,"directives":[]}],"invisible":false,"directives":[{"id":"dom7v8sct","name":"vFor","value":{"type":"JSExpression","value":"this.careerDetailLines(career)"},"iterator":{"item":"line","index":"li"}}]},{"id":"px6r8cpun9","from":"","name":"div","props":{"class":"jd-note"},"events":{},"locked":false,"children":[{"id":"px5nqjel8q","from":"","name":"span","props":{},"events":{},"locked":false,"children":"这三条都能在知识库对上原文，不是额外的建议。","invisible":false,"directives":[]}],"invisible":false,"directives":[]}],"invisible":false,"directives":[{"id":"dhf6piwwz","name":"vIf","value":{"type":"JSExpression","value":"this.opened.value[career.id]"}}]}],"invisible":false,"directives":[{"id":"t1vr0e95vl","name":"vFor","value":{"type":"JSExpression","value":"this.pagedCareers.value"},"iterator":{"item":"career","index":"index"}}]}],"invisible":false,"directives":[{"id":"t1wr0e95vl","name":"vElse","value":true}]},{"id":"t1dr0e95qt","from":"","name":"div","props":{"class":"career-pagination"},"events":{},"locked":false,"children":[{"id":"t1er0e95qt","from":"element-plus","name":"ElPagination","props":{"total":{"type":"JSExpression","value":"this.filteredCareers.value.length"},"layout":"prev, pager, next","page-size":{"type":"JSExpression","value":"this.state.pageSize"}},"events":{},"locked":false,"children":[],"invisible":false,"directives":[{"id":"t1xr0e95vl","arg":"current-page","name":"vModel","value":{"type":"JSExpression","value":"this.state.currentPage"}}]}],"invisible":false,"directives":[{"id":"t1yr0e95vl","name":"vIf","value":{"type":"JSExpression","value":"this.filteredCareers.value.length > 0"}}]}],"invisible":false,"directives":[]}]`),t=[],o=[],l={careers:{type:"JSExpression",value:`[
  {
    id: 1,
    name: 'Java 后端开发（初级）',
    category: '后端',
    match: '82%',
    demand: '中',
    salary: '',
    salaryNote: '薪资以招聘平台实时发布为准',
    experience: '0–1 年',
    summary: '写接口、连数据库、把业务逻辑落到能跑的代码上。中小公司居多，看项目不看学校。',
    skills: ['Java 基础', 'MySQL', 'Git'],
    reasons: [
      'C 组岗位表列了 7 项要求，你在校期间能覆盖 5 项（Java 基础、MySQL、Git、Linux 常用命令、一个框架）',
      '本校近两届去向里有 6 人进了中小公司后端岗，这条路是通的'
    ],
    gap: '还差一个能讲清楚的项目，和一次真实的接口联调经历',
    source: '《计算机应用技术专业对口岗位表》C 组 · 2025-03-08'
  },
  {
    id: 2,
    name: 'Web 前端开发',
    category: '前端',
    match: '78%',
    demand: '高',
    salary: '6–9K',
    salaryNote: '本校样本 12 条',
    experience: '0–1 年',
    summary: '把设计稿做成页面，调接口、处理交互。入门门槛相对低，作品能直接看。',
    skills: ['HTML/CSS', 'JavaScript', 'Vue'],
    reasons: [
      'C 组把前端列为「作品可替代经验」的岗位，在校做的页面能直接放进作品集',
      '本校 12 条回收样本里，9 条在毕业前有过自主项目'
    ],
    gap: '还差一个部署上线、能发链接给人看的作品',
    source: '《计算机应用技术专业对口岗位表》C 组 · 2025-03-08'
  },
  {
    id: 3,
    name: '软件测试',
    category: '测试',
    match: '74%',
    demand: '高',
    salary: '5–8K',
    salaryNote: '本校样本 9 条',
    experience: '0–1 年',
    summary: '写用例、跑回归、提缺陷单。对细心程度要求高，入门比开发平缓。',
    skills: ['测试用例', '缺陷管理', '基础 SQL'],
    reasons: [
      'C 组列出的能力项里，测试岗对算法要求最低，更看你有没有耐心把流程走完',
      'D 组样本显示这个岗位近两届招聘量稳定，专科可投'
    ],
    gap: '还差一次完整的用例设计练习（从需求到缺陷单走一遍）',
    source: '《2024 届毕业生就业质量回收样本》D 组 · 2025-01-15'
  },
  {
    id: 4,
    name: 'IT 运维 / 桌面运维',
    category: '运维',
    match: '70%',
    demand: '中',
    salary: '5–7K',
    salaryNote: '本校样本 6 条',
    experience: '0–1 年',
    summary: '管机房、装系统、处理日常故障。稳定，但要能接受值班和琐碎。',
    skills: ['Windows/Linux', '网络基础', '故障排查'],
    reasons: [
      'C 组把这个岗位列为「上手快、需求稳」的方向，适合先就业再择业',
      '本校 6 条样本里，4 条来自校企合作单位'
    ],
    gap: '还差一张网络或系统方向的入门证书，或一次校内机房维护经历',
    source: '《计算机应用技术专业对口岗位表》C 组 · 2025-03-08'
  },
  {
    id: 5,
    name: '电商运营专员',
    category: '电商',
    match: '80%',
    demand: '高',
    salary: '5–8K',
    salaryNote: '本校样本 11 条',
    experience: '应届可投',
    summary: '管店铺日常、做活动、看数据。电子商务专业的对口主方向。',
    skills: ['店铺后台', '活动策划', 'Excel 数据'],
    reasons: [
      'C 组把电商运营列为电子商务专业匹配度最高的岗位，专业课程能直接对上',
      '本校 11 条样本里，7 条在大三实习后转正'
    ],
    gap: '还差一次真实店铺的运营数据复盘（哪怕是校园店铺）',
    source: '《电子商务专业对口岗位表》C 组 · 2025-03-09'
  },
  {
    id: 6,
    name: '跨境电商运营',
    category: '电商',
    match: '76%',
    demand: '中',
    salary: '',
    salaryNote: '薪资以招聘平台实时发布为准',
    experience: '0–1 年',
    summary: '面向海外平台的选品、上架、投放。英语要求比国内运营高。',
    skills: ['平台规则', '选品', '英语读写'],
    reasons: [
      'C 组把跨境电商单列，因为它对英语的要求和国内运营不是一个标准',
      'D 组提到这个方向近两年岗位数在涨，但本校回收样本不足 5 条'
    ],
    gap: '还差英语能力的证明（四级或平台实操），否则简历初筛容易被跳过',
    source: '《电子商务专业对口岗位表》C 组 · 2025-03-09'
  }
]`},keyword:{type:"JSExpression",value:"''"},category:{type:"JSExpression",value:"'all'"},pageSize:{type:"JSExpression",value:"6"},currentPage:{type:"JSExpression",value:"1"},opened:{type:"JSExpression",value:"{}"}},p=[],c=[],d=[],f=!1,m="composition",x={getMatchType:{type:"JSFunction",value:`(match) => {
  const value = Number(match.replace('%', ''));
  if (value >= 90) return 'danger';
  if (value >= 85) return 'warning';
  return 'primary';
}`},getDemandType:{type:"JSFunction",value:`(demand) => {
  if (demand === '高') return 'danger';
  if (demand === '中') return 'warning';
  return 'info';
}`},handleAnalyze:{type:"JSFunction",value:`(career) => {
  this.$message.info(
    career.name + '：' + career.reasons.length + ' 条理由、1 条差距，来源是' + career.source
  );
}`},salaryText:{type:"JSFunction",value:`(career) => {
  return career.salary ? career.salary + '（' + career.salaryNote + '）' : '薪资以招聘平台实时发布为准';
}`},toggleCareerDetail:{type:"JSFunction",value:`(id) => {
  const o = this.opened.value;
  o[id] = !o[id];
}`},careerDetailLines:{type:"JSFunction",value:`(career) => {
  const skills = (career.skills || []).join(' / ');
  return [
    '门槛：' + (career.experience || '以招聘要求为准') + '；核心技能 ' + skills + '。',
    '本轮要补的：' + (career.gap || '先补一项核心技能'),
    career.salary
      ? '薪资口径：' + career.salary + '，来源说明为「' + (career.salaryNote || '') + '」。'
      : '薪资口径：本校近两届回收样本不足 5 条，按事实规则留空，不给区间。'
  ];
}`}},v={},h={pagedCareers:{type:"JSFunction",value:`() => {
  const start = (this.state.currentPage - 1) * this.state.pageSize;
  return this.filteredCareers.value.slice(start, start + this.state.pageSize);
}`},filteredCareers:{type:"JSFunction",value:`() => {
  const keyword = this.state.keyword.trim().toLowerCase();
  let list = this.state.careers;
  if (this.state.category !== 'all') {
    list = list.filter((career) => career.category === this.state.category);
  }
  if (keyword) {
    list = list.filter(
      (career) =>
        career.name.toLowerCase().includes(keyword) ||
        career.skills.some((skill) => skill.toLowerCase().includes(keyword))
    );
  }
  return list;
}`}},b={},g={},u="1794457865323",y=[],k={},w=!0,z={id:e,css:n,name:a,refs:r,emits:i,nodes:s,props:t,slots:o,state:l,watch:p,expose:c,inject:d,locked:f,apiMode:m,methods:x,provide:v,computed:h,reactives:b,lifeCycles:g,__VERSION__:u,composables:y,dataSources:k,__VTJ_BLOCK__:w};export{u as __VERSION__,w as __VTJ_BLOCK__,m as apiMode,y as composables,h as computed,n as css,k as dataSources,z as default,i as emits,c as expose,e as id,d as inject,g as lifeCycles,f as locked,x as methods,a as name,s as nodes,t as props,v as provide,b as reactives,r as refs,o as slots,l as state,p as watch};
