const e="8r0cd8oa",n=`/* ==== 动效基线（由 patch/m7_global_css.py 同步，勿手改） ==== */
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

/* 这条曲线和全局那条是同一个：起步快、收尾软 */
  @keyframes msgIn {
    from {
      opacity: 0;
      transform: translateY(8px) scale(0.995);
    }
    to {
      opacity: 1;
      transform: none;
    }
  }
  @keyframes srcIn {
    from {
      opacity: 0;
      transform: translateX(-6px);
    }
    to {
      opacity: 1;
      transform: none;
    }
  }
  @keyframes chipIn {
    from {
      opacity: 0;
      transform: translateY(4px);
    }
    to {
      opacity: 1;
      transform: none;
    }
  }
  /* 「正在工作」呼吸：光晕是静态的，只有透明度在动（动 box-shadow 会吃满 GPU） */
  @keyframes chainBreath {
    0%,
    100% {
      opacity: 0.45;
    }
    50% {
      opacity: 1;
    }
  }

  .chat-panel {
    display: flex;
    flex-direction: column;
    height: 100%;
    background: #fff;
    border: 1px solid #eef0f3;
    border-radius: 12px;
    overflow: hidden;
    box-sizing: border-box;
  }
  .chat-header {
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 14px 18px;
    border-bottom: 1px solid #f0f1f3;
    flex-shrink: 0;
  }
  .header-title {
    font-size: 15px;
    font-weight: 600;
    color: #1f2937;
    margin-right: 10px;
  }
  .header-subtitle {
    font-size: 11.5px;
    color: #9ca3af;
  }
  .header-actions {
    display: flex;
    align-items: center;
    gap: 8px;
  }
  .header-status {
    font-size: 11.5px;
    color: #2f6bff;
  }
  .view-btn {
    width: 26px;
    height: 24px;
    padding: 0;
    border: 1px solid #eef0f3;
    border-radius: 6px;
    background: #fff;
    color: #6b7280;
    font-size: 12px;
    line-height: 1;
    cursor: pointer;
    transition: color 0.16s ease, border-color 0.16s ease, background 0.16s ease;
  }
  .view-btn:hover {
    color: #2f6bff;
    border-color: #c9d8ff;
    background: #f7f9ff;
  }
  .view-btn.off {
    color: #c3c8d0;
    background: #f7f8fa;
    border-color: #f0f1f3;
  }
  .view-btn:active {
    transform: scale(0.94);
  }

  /* ── 检索链 ── */
  .chain {
    display: flex;
    gap: 6px;
    padding: 10px 18px 0;
    border-bottom: 1px solid #f5f6f8;
    background: #fbfcfe;
    flex-shrink: 0;
  }
  .chain-step {
    position: relative;
    flex: 1;
    min-width: 0;
    display: flex;
    align-items: center;
    gap: 6px;
    padding-bottom: 10px;
    font-size: 11.5px;
    color: #c3c8d0;
    transition: color 0.24s cubic-bezier(0.2, 0.8, 0.2, 1);
  }
  .chain-step::after {
    content: '';
    position: absolute;
    left: 0;
    right: 10px;
    bottom: 0;
    height: 3px;
    border-radius: 3px;
    background: #eef0f3;
    transform-origin: left center;
    transition: background 0.24s ease;
  }
  .chain-dot {
    width: 16px;
    height: 16px;
    flex-shrink: 0;
    border-radius: 50%;
    border: 1px solid #e5e7eb;
    background: #fff;
    font-size: 9.5px;
    line-height: 14px;
    text-align: center;
    color: #b9bdc4;
    transition: all 0.24s cubic-bezier(0.2, 0.8, 0.2, 1);
  }
  .chain-text {
    white-space: nowrap;
    overflow: hidden;
    text-overflow: ellipsis;
  }
  .chain-step.done {
    color: #6b7280;
  }
  .chain-step.done::after {
    background: #c9d8ff;
  }
  .chain-step.done .chain-dot {
    border-color: #c9d8ff;
    background: #eef3fe;
    color: #2f6bff;
  }
  .chain-step.active {
    color: #2f6bff;
    font-weight: 600;
  }
  .chain-step.active .chain-dot {
    border-color: #2f6bff;
    background: #2f6bff;
    color: #fff;
  }
  .chain-step.active::after {
    background: #2f6bff;
    box-shadow: 0 0 12px rgba(47, 107, 255, 0.85), 0 0 4px rgba(47, 107, 255, 0.85);
    animation: chainBreath 1.2s ease-in-out infinite;
  }

  .message-list {
    flex: 1;
    min-height: 0;
    overflow-y: auto;
    padding: 18px;
  }
  .opener {
    padding: 4px 2px 0;
  }
  .opener-title {
    font-size: 19px;
    font-weight: 600;
    color: #1f2937;
    margin: 0 0 10px;
  }
  .opener-lede {
    font-size: 13px;
    line-height: 1.8;
    color: #4b5563;
    margin: 0 0 8px;
  }
  .opener-form {
    display: flex;
    flex-wrap: wrap;
    gap: 8px;
    margin: 18px 0 12px;
  }
  .opener-select {
    width: 148px;
  }
  .chips {
    display: flex;
    flex-wrap: wrap;
    gap: 8px;
  }
  .chip {
    padding: 6px 12px;
    border: 1px solid #e5e7eb;
    border-radius: 16px;
    background: #fff;
    color: #374151;
    font-size: 12.5px;
    cursor: pointer;
    animation: chipIn 0.3s cubic-bezier(0.2, 0.8, 0.2, 1) both;
    transition: border-color 0.16s ease, color 0.16s ease, background 0.16s ease,
      transform 0.16s cubic-bezier(0.2, 0.8, 0.2, 1);
  }
  .chip:hover {
    border-color: #2f6bff;
    color: #2f6bff;
    background: #f4f7ff;
    transform: translateY(-1px);
  }
  .chip:active {
    transform: translateY(0) scale(0.98);
  }
  .message-item {
    display: flex;
    gap: 10px;
    margin-bottom: 18px;
    animation: msgIn 0.32s cubic-bezier(0.2, 0.8, 0.2, 1) both;
  }
  .avatar {
    width: 30px;
    height: 30px;
    flex-shrink: 0;
    border-radius: 50%;
    background: #eef3fe;
    color: #2f6bff;
    font-size: 12px;
    font-weight: 600;
    display: flex;
    align-items: center;
    justify-content: center;
  }
  .bubble {
    flex: 1;
    min-width: 0;
    border: 1px solid #eef0f3;
    border-radius: 10px;
    padding: 12px 14px;
    background: #fcfdff;
  }
  .bubble-content {
    font-size: 13px;
    line-height: 1.85;
    color: #374151;
    white-space: pre-wrap;
  }
  .bubble.miss {
    background: #fffdf7;
    border: 1px dashed #ffd591;
  }
  .bubble.miss .bubble-content {
    color: #8a4b00;
  }

  /* ── 推理轨迹 ───────────────────────────────────────────── */
  .trace {
    margin: -2px 0 10px;
    border: 1px solid #edf1f8;
    border-radius: 8px;
    background: #fbfcff;
    overflow: hidden;
  }
  .trace-head {
    display: flex;
    align-items: center;
    gap: 6px;
    width: 100%;
    padding: 6px 9px;
    border: none;
    background: transparent;
    cursor: pointer;
    font-family: inherit;
    text-align: left;
    color: #6b7280;
    transition: background var(--m-fast) var(--m-ease);
  }
  .trace-head:hover {
    background: #f4f7ff;
  }
  .trace-ico {
    color: #2f6bff;
    font-size: 11px;
  }
  .trace-label {
    flex: 1;
    font-size: 11.5px;
    font-variant-numeric: tabular-nums;
  }
  .trace-toggle {
    font-size: 11px;
    color: #2f6bff;
  }
  .trace-chev {
    font-size: 12px;
    color: #c3cbd8;
    transition: transform var(--m-fast) var(--m-ease);
  }
  .trace-chev.open {
    transform: rotate(90deg);
  }
  .trace-body {
    padding: 2px 9px 7px;
    border-top: 1px dashed #e8eefb;
  }
  .trace-row {
    display: flex;
    align-items: center;
    gap: 7px;
    padding: 3px 0;
    font-size: 11.5px;
    color: #4b5563;
    animation: refIn 0.24s var(--m-ease) both;
  }
  .trace-group {
    flex: 1;
    min-width: 0;
  }
  .trace-hit {
    padding: 0 5px;
    border-radius: 3px;
    background: #eaf6ee;
    color: #2f9e6a;
    font-size: 10px;
  }
  .trace-foot {
    margin-top: 4px;
    font-size: 10.5px;
    color: #a8b0bd;
    line-height: 1.6;
  }

  /* ── 悬停工具条 ──────────────────────────────────────────── */
  .msg-tools {
    display: flex;
    gap: 6px;
    margin-top: 8px;
    height: 0;
    overflow: hidden;
    opacity: 0;
    transition:
      opacity var(--m-fast) var(--m-ease),
      height var(--m-fast) var(--m-ease);
  }
  .message-item:hover .msg-tools {
    height: 22px;
    opacity: 1;
  }
  .mt-btn {
    padding: 1px 8px;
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
  .mt-btn:hover {
    color: #2f6bff;
    border-color: #cfdcff;
    background: #f7f9ff;
  }
  .mt-btn.ok {
    color: #2f9e6a;
    border-color: #bfe6cd;
    background: #f2fbf5;
  }
  .mt-btn.reading {
    color: #2f6bff;
    border-color: #c3d3fb;
    background: #f2f6ff;
    animation: readPulse 1.4s ease-in-out infinite;
  }
  @keyframes readPulse {
    50% {
      box-shadow: 0 0 0 3px rgba(47, 107, 255, 0.1);
    }
  }

  /* 用户气泡下挂的附件条 */
  .msg-files {
    display: flex;
    flex-wrap: wrap;
    gap: 5px;
    margin-top: 8px;
  }
  .mf-item {
    display: inline-flex;
    align-items: center;
    gap: 5px;
    max-width: 220px;
    padding: 3px 7px 3px 4px;
    border: 1px solid #e6ecf7;
    border-radius: 6px;
    background: #f8faff;
    font-size: 11px;
    color: #4a5566;
  }
  .mf-ico {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    width: 18px;
    height: 16px;
    border-radius: 3px;
    background: #e8f0ff;
    color: #2f6bff;
    font-size: 8px;
    font-weight: 700;
  }
  .mf-name {
    overflow: hidden;
    text-overflow: ellipsis;
    white-space: nowrap;
  }
  .mf-chunks {
    flex-shrink: 0;
    color: #a3acba;
    font-variant-numeric: tabular-nums;
  }

  /* 英文摘要 */
  .en-sum {
    margin-top: 10px;
    padding: 9px 11px;
    border: 1px solid #e8ecf5;
    border-left: 3px solid #8fa8e8;
    border-radius: 6px;
    background: #f8fafd;
  }
  .en-tag {
    margin-bottom: 4px;
    font-size: 10px;
    letter-spacing: 0.04em;
    color: #8d99ad;
  }
  .en-body {
    font-size: 12px;
    line-height: 1.72;
    color: #4b5768;
  }
  .sources {
    margin-top: 10px;
    padding-top: 8px;
    border-top: 1px dashed #e5e7eb;
  }
  .sources .ref-title {
    font-size: 11.5px;
    color: #9ca3af;
    margin-bottom: 4px;
  }
  .sources .ref-item {
    font-size: 12px;
    color: #2f6bff;
    line-height: 1.75;
    animation: srcIn 0.3s cubic-bezier(0.2, 0.8, 0.2, 1) both;
  }
  .sources .ref-meta {
    margin-left: 6px;
    color: #9ca3af;
    font-size: 11px;
  }
  .policy-footer {
    margin-top: 10px;
    padding: 8px 10px;
    background: #f7f8fa;
    border-left: 3px solid #d1d5db;
    border-radius: 4px;
    font-size: 11.5px;
    line-height: 1.7;
    color: #6b7280;
  }
  .input-area {
    flex-shrink: 0;
    display: flex;
    flex-direction: column;
    gap: 8px;
    border-top: 1px solid #f0f1f3;
    padding: 12px 16px 14px;
  }
  .input-shell {
    display: flex;
    flex-direction: column;
  }
  .voice-line {
    display: flex;
    align-items: center;
    gap: 7px;
    padding: 5px 9px;
    border-radius: 7px;
    background: #f4f7fd;
    border: 1px solid #e3eaf8;
    font-size: 11.5px;
    color: #4b5768;
  }
  .vl-dot {
    width: 6px;
    height: 6px;
    border-radius: 50%;
    background: #2f6bff;
    animation: vlPulse 1.1s ease-in-out infinite;
  }
  .vl-text {
    min-width: 0;
    overflow: hidden;
    text-overflow: ellipsis;
  }
  @keyframes vlPulse {
    50% {
      opacity: 0.3;
    }
  }
  .vline-enter-active {
    animation: vlIn 0.18s var(--m-ease) both;
  }
  .vline-leave-active {
    transition: opacity 0.14s linear;
  }
  .vline-leave-to {
    opacity: 0;
  }
  @keyframes vlIn {
    from {
      opacity: 0;
      transform: translateY(-3px);
    }
  }
  .ia-left {
    display: flex;
    align-items: center;
    gap: 8px;
    flex: 1;
    min-width: 0;
  }
  .input-textarea {
    width: 100%;
    border: 1px solid #e5e7eb;
    border-radius: 8px;
    padding: 10px 12px;
    font-size: 13px;
    line-height: 1.7;
    color: #1f2937;
    resize: none;
    outline: none;
    box-sizing: border-box;
    font-family: inherit;
    transition: border-color 0.16s ease, box-shadow 0.16s ease;
  }
  .input-textarea:focus {
    border-color: #2f6bff;
    box-shadow: 0 0 0 3px rgba(47, 107, 255, 0.1);
  }
  .input-actions {
    display: flex;
    align-items: center;
    gap: 10px;
    margin-top: 8px;
  }
  .input-tip {
    flex: 1;
    font-size: 11px;
    color: #9ca3af;
  }
  .send-btn {
    padding: 6px 20px;
    border: none;
    border-radius: 7px;
    background: #2f6bff;
    color: #fff;
    font-size: 13px;
    cursor: pointer;
    transition: background 0.16s ease, transform 0.16s cubic-bezier(0.2, 0.8, 0.2, 1),
      box-shadow 0.16s ease;
  }
  .send-btn:hover {
    background: #1e56d6;
    box-shadow: 0 4px 12px rgba(47, 107, 255, 0.28);
  }
  .send-btn:active {
    transform: scale(0.97);
  }
  .stop-btn {
    padding: 6px 20px;
    border: 1px solid #e5e7eb;
    border-radius: 7px;
    background: #fff;
    color: #6b7280;
    font-size: 13px;
    cursor: pointer;
    transition: transform 0.16s cubic-bezier(0.2, 0.8, 0.2, 1), border-color 0.16s ease;
  }
  .stop-btn:active {
    transform: scale(0.97);
  }

/* ---- 补丁新增 ---- */
/* 附件区 */
.attach-tray { display: flex; flex-direction: column; gap: 7px; }
.chips { display: flex; flex-wrap: wrap; gap: 6px; }
.file-chip {
  display: flex; align-items: flex-start; gap: 7px; max-width: 264px;
  padding: 6px 7px; border: 1px solid #e8ebf0; border-radius: 8px; background: #fafbfd;
}
.fc-ico {
  width: 22px; height: 22px; flex-shrink: 0; display: inline-flex; align-items: center; justify-content: center;
  border-radius: 5px; background: #eef3ff; color: #2f6bff; font-size: 9px; font-weight: 700;
}
.fc-main { display: flex; flex-direction: column; gap: 2px; min-width: 0; }
.fc-name { font-size: 12px; color: #1f2733; max-width: 178px; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
.fc-meta { font-size: 10.5px; color: #98a1b0; font-variant-numeric: tabular-nums; }
.fc-meta .sep { color: #d0d6e0; }
.fc-st { color: #2c8a4b; }
.fc-x { flex-shrink: 0; border: none; background: transparent; color: #b6bec9; font-size: 14px; cursor: pointer; }
.tray-foot { display: flex; align-items: center; gap: 8px; }
.tray-btn {
  display: inline-flex; align-items: center; gap: 4px; height: 26px; padding: 0 9px;
  border: 1px dashed #d8dee8; border-radius: 7px; background: #fff; color: #5a6473; font-size: 12px; cursor: pointer;
}
.tb-ico { font-size: 12px; }
.tb-count {
  display: inline-flex; align-items: center; justify-content: center;
  min-width: 15px; height: 15px; padding: 0 4px; border-radius: 999px;
  background: #eef3ff; color: #2f6bff; font-size: 10px;
}
.tray-note { font-size: 10.5px; color: #b0b8c4; }
.tray-clear { margin-left: auto; font-size: 10.5px; color: #98a1b0; text-decoration: underline dotted; cursor: pointer; }

/* 语音按钮 */
.voice-btn {
  display: inline-flex; align-items: center; justify-content: center;
  width: 28px; height: 28px; padding: 0; border: 1px solid #e3e8ef; border-radius: 50%;
  background: #fff; color: #6b7585; cursor: pointer;
  transition: color .16s cubic-bezier(.2,.8,.2,1), border-color .16s cubic-bezier(.2,.8,.2,1);
}
.voice-btn:hover { color: #2f6bff; border-color: #c3d3fb; background: #f6f9ff; }

/* 用户气泡下的附件条 */
.msg-files { display: flex; flex-wrap: wrap; gap: 5px; margin-top: 8px; }
.mf-item {
  display: inline-flex; align-items: center; gap: 5px; padding: 3px 7px 3px 4px;
  border: 1px solid #e6ecf7; border-radius: 6px; background: #f8faff; font-size: 11px; color: #4a5566;
}
.mf-ico {
  display: inline-flex; align-items: center; justify-content: center;
  width: 18px; height: 16px; border-radius: 3px; background: #e8f0ff; color: #2f6bff;
  font-size: 8px; font-weight: 700;
}
.mf-chunks { color: #a3acba; font-variant-numeric: tabular-nums; }

/* 产物卡 */
.artifacts { margin-top: 12px; padding-top: 10px; border-top: 1px dashed #e9edf3; }
.art-head { display: flex; align-items: center; gap: 6px; margin-bottom: 7px; }
.art-title { font-size: 11px; font-weight: 600; letter-spacing: .06em; color: #8a94a6; }
.art-count {
  display: inline-flex; align-items: center; justify-content: center;
  min-width: 15px; height: 15px; padding: 0 4px; border-radius: 999px;
  background: #eef3ff; color: #2f6bff; font-size: 10px;
}
.art-list { display: flex; flex-direction: column; gap: 6px; }
.art-card {
  display: flex; align-items: center; gap: 9px; padding: 8px 9px;
  border: 1px solid #e9edf3; border-radius: 9px; background: #fff;
  animation: artIn .24s cubic-bezier(.2,.8,.2,1) both;
}
.art-ico {
  flex-shrink: 0; display: inline-flex; align-items: center; justify-content: center;
  width: 30px; height: 30px; border-radius: 7px;
  background: #eef3ff; color: #2f6bff; font-size: 9px; font-weight: 700;
}
.art-main { flex: 1; min-width: 0; }
.art-name { font-size: 12.5px; color: #1f2733; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
.art-meta { display: flex; align-items: center; gap: 5px; margin-top: 2px; font-size: 10.5px; color: #98a1b0; }
.art-meta .sep { color: #ccd3dd; }
.art-acts { display: flex; gap: 4px; }
.aa { height: 24px; padding: 0 8px; border: 1px solid #e6eaf1; border-radius: 6px; background: #fff; color: #5a6473; font-size: 11px; cursor: pointer; }
.aa.primary { color: #2f6bff; border-color: #c9d8fb; background: #f4f8ff; }
.art-note { display: block; margin-top: 6px; font-size: 10px; color: #b6bec9; }
@keyframes artIn { from { opacity: 0; transform: translateY(4px); } }
@media (prefers-reduced-motion: reduce) { .art-card { animation: none; } }
`,i="ChatPanel",s={inputText:{type:"JSExpression",value:"''"},major:{type:"JSExpression",value:"'计算机应用技术'"},grade:{type:"JSExpression",value:"'大一'"},aim:{type:"JSExpression",value:"''"},chainSteps:{type:"JSExpression",value:"['U1 理解问题', 'U2 检索知识库', 'U3 终审核验', '出口 · 联网/兜底']"}},t=[{name:"send",params:[]},{name:"stop",params:[]},{name:"clear",params:[]},{name:"toggleSessions",params:[]},{name:"toggleRefs",params:[]}],a=JSON.parse(`[{"id":"pxeirp7rvk","from":"","name":"div","props":{"class":"chat-panel"},"events":{},"locked":false,"children":[{"id":"px1fgcoh4l","from":"","name":"div","props":{"class":"chat-header"},"events":{},"locked":false,"children":[{"id":"pxssc700km","from":"","name":"div","props":{"class":"header-left"},"events":{},"locked":false,"children":[{"id":"px23kveipa","from":"","name":"span","props":{"class":"header-title"},"events":{},"locked":false,"children":"对话","invisible":false,"directives":[]},{"id":"pxbso6fypg","from":"","name":"span","props":{"class":"header-subtitle"},"events":{},"locked":false,"children":"懂你的问题 · 给能落地的下一步","invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"pxb9rvo70v","from":"","name":"div","props":{"class":"header-actions"},"events":{},"locked":false,"children":[{"id":"pxzwll1oqi","from":"","name":"span","props":{"class":"header-status"},"events":{},"locked":false,"children":"生成中…","invisible":false,"directives":[{"id":"dnq6gkyjr","name":"vIf","value":{"type":"JSExpression","value":"this.streaming"}}]},{"id":"pxj5ozzyvk","from":"","name":"button","props":{"title":"显示 / 隐藏「我的提问」列","class":{"type":"JSExpression","value":"Object.assign({ 'view-btn': true }, { off: !this.showSessions })"}},"events":{"click":{"name":"click","handler":{"type":"JSExpression","value":"this.toggleSessions()"},"modifiers":{}}},"locked":false,"children":["◧"],"invisible":false,"directives":[]},{"id":"pxftb2afq3","from":"","name":"button","props":{"title":"显示 / 隐藏「来源」栏","class":{"type":"JSExpression","value":"Object.assign({ 'view-btn': true }, { off: !this.showRefs })"}},"events":{"click":{"name":"click","handler":{"type":"JSExpression","value":"this.toggleRefs()"},"modifiers":{}}},"locked":false,"children":["◨"],"invisible":false,"directives":[]}],"invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"pxahyfn51u","from":"","name":"div","props":{"class":"chain"},"events":{},"locked":false,"children":[{"id":"px70d27flu","from":"","name":"div","props":{"class":{"type":"JSExpression","value":"Object.assign({ 'chain-step': true }, { done: this.context.index < this.toolStep, active: this.context.index === this.toolStep })"}},"events":{},"locked":false,"children":[{"id":"pxenqe99cc","from":"","name":"span","props":{"class":"chain-dot"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.index < this.toolStep ? '✓' : (this.context.index + 1)"},"invisible":false,"directives":[]},{"id":"px0ipbou1l","from":"","name":"span","props":{"class":"chain-text"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.step"},"invisible":false,"directives":[]}],"invisible":false,"directives":[{"id":"dlaf8spta","name":"vFor","value":{"type":"JSExpression","value":"this.chainSteps.value"},"iterator":{"item":"step","index":"index"}}]}],"invisible":false,"directives":[{"id":"d493z5xq2","name":"vIf","value":{"type":"JSExpression","value":"this.streaming"}}]},{"id":"pxq8sshq4z","from":"","name":"div","props":{"class":"message-list"},"events":{},"locked":false,"children":[{"id":"pxi79nb9lm","from":"","name":"div","props":{"class":"opener"},"events":{},"locked":false,"children":[{"id":"px3yrhf7hv","from":"","name":"h2","props":{"class":"opener-title"},"events":{},"locked":false,"children":"你好，我是路书","invisible":false,"directives":[]},{"id":"pxgd2oehk7","from":"","name":"p","props":{"class":"opener-lede"},"events":{},"locked":false,"children":"我能做三件事：陪你认识自己（12 道自评）、看清本专业的岗位与三条路、把目标拆成按学期的路线图。","invisible":false,"directives":[]},{"id":"px5wty70m1","from":"","name":"p","props":{"class":"opener-lede"},"events":{},"locked":false,"children":"我不做性格定论，也不承诺录取或薪资；政策和数据只按本项目资料回答，具体以学校最新通知为准。先告诉我三件事：你的专业、年级，还有现在最想解决哪个问题？","invisible":false,"directives":[]},{"id":"pxepluit2r","from":"","name":"div","props":{"class":"opener-form"},"events":{},"locked":false,"children":[{"id":"pxrg15udjz","from":"element-plus","name":"ElSelect","props":{"placeholder":"你的专业","class":"opener-select"},"events":{},"locked":false,"children":[{"id":"v15opt1","from":"element-plus","name":"ElOption","props":{"label":"软件技术","value":"软件技术"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]},{"id":"v15opt2","from":"element-plus","name":"ElOption","props":{"label":"计算机应用技术","value":"计算机应用技术"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]},{"id":"v15opt3","from":"element-plus","name":"ElOption","props":{"label":"计算机网络技术","value":"计算机网络技术"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]},{"id":"v15opt4","from":"element-plus","name":"ElOption","props":{"label":"人工智能技术应用","value":"人工智能技术应用"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]},{"id":"v15opt5","from":"element-plus","name":"ElOption","props":{"label":"人工智能技术应用（创新班）","value":"人工智能技术应用（创新班）"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]},{"id":"v15opt6","from":"element-plus","name":"ElOption","props":{"label":"物联网应用技术","value":"物联网应用技术"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]},{"id":"v15opt7","from":"element-plus","name":"ElOption","props":{"label":"无人机应用技术","value":"无人机应用技术"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]},{"id":"v15opt8","from":"element-plus","name":"ElOption","props":{"label":"虚拟现实技术应用","value":"虚拟现实技术应用"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]},{"id":"v15opt9","from":"element-plus","name":"ElOption","props":{"label":"其他专业","value":"其他专业"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]}],"invisible":false,"directives":[{"id":"dvbjv5uf2","name":"vModel","value":{"type":"JSExpression","value":"this.major.value"}}]},{"id":"pxuuxopzjq","from":"element-plus","name":"ElSelect","props":{"placeholder":"你的年级","class":"opener-select"},"events":{},"locked":false,"children":[{"id":"px4e183qe6","from":"element-plus","name":"ElOption","props":{"label":"大一","value":"大一"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]},{"id":"pxxel5eing","from":"element-plus","name":"ElOption","props":{"label":"大二","value":"大二"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]},{"id":"px6fi0fzh1","from":"element-plus","name":"ElOption","props":{"label":"大三","value":"大三"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]}],"invisible":false,"directives":[{"id":"dcms9n1ge","name":"vModel","value":{"type":"JSExpression","value":"this.grade.value"}}]},{"id":"pxccdz59q0","from":"element-plus","name":"ElSelect","props":{"placeholder":"现在最想解决","class":"opener-select"},"events":{},"locked":false,"children":[{"id":"pxqqqcddvo","from":"element-plus","name":"ElOption","props":{"label":"不知道往哪走","value":"不知道往哪走"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]},{"id":"pxkvd6wrol","from":"element-plus","name":"ElOption","props":{"label":"想确认能去哪些岗位","value":"想确认能去哪些岗位"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]},{"id":"pxsxkrl5uw","from":"element-plus","name":"ElOption","props":{"label":"想准备专插本","value":"想准备专插本"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]},{"id":"pxup20jzxr","from":"element-plus","name":"ElOption","props":{"label":"想找实习、改简历","value":"想找实习、改简历"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]}],"invisible":false,"directives":[{"id":"dl9yn8rwx","name":"vModel","value":{"type":"JSExpression","value":"this.aim.value"}}]},{"id":"pxev4f3wu8","from":"element-plus","name":"ElButton","props":{"type":"primary","class":"opener-start"},"events":{"click":{"name":"click","handler":{"type":"JSExpression","value":"this.handleStart"},"modifiers":{}}},"locked":false,"children":"开始","invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"pxdrxzxxxx","from":"","name":"div","props":{"class":"chips"},"events":{},"locked":false,"children":[{"id":"px1d8amykq","from":"","name":"button","props":{"class":"chip","style":"animation-delay: 0ms"},"events":{"click":{"name":"click","handler":{"type":"JSExpression","value":"this.handleQuick('专插本报名要什么条件')"},"modifiers":{}}},"locked":false,"children":"专插本报名要什么条件","invisible":false,"directives":[]},{"id":"pxrzty3oyw","from":"","name":"button","props":{"class":"chip","style":"animation-delay: 50ms"},"events":{"click":{"name":"click","handler":{"type":"JSExpression","value":"this.handleQuick('计算机应用技术能去哪些岗位')"},"modifiers":{}}},"locked":false,"children":"计算机应用技术能去哪些岗位","invisible":false,"directives":[]},{"id":"pxuq1rvr2d","from":"","name":"button","props":{"class":"chip","style":"animation-delay: 100ms"},"events":{"click":{"name":"click","handler":{"type":"JSExpression","value":"this.handleQuick('大一该先准备什么')"},"modifiers":{}}},"locked":false,"children":"大一该先准备什么","invisible":false,"directives":[]},{"id":"px77pxp6e8","from":"","name":"button","props":{"class":"chip","style":"animation-delay: 150ms"},"events":{"click":{"name":"click","handler":{"type":"JSExpression","value":"this.handleQuick('简历没项目经历怎么写')"},"modifiers":{}}},"locked":false,"children":"简历没项目经历怎么写","invisible":false,"directives":[]}],"invisible":false,"directives":[]}],"invisible":false,"directives":[{"id":"dcb2pbg7u","name":"vIf","value":{"type":"JSExpression","value":"this.messages.length === 0"}}]},{"id":"pxqpkeqawz","from":"","name":"div","props":{"class":"message-item"},"events":{},"locked":false,"children":[{"id":"pxf3x7t1lr","from":"","name":"div","props":{"class":"avatar"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.msg.role === 'user' ? '我' : '路'"},"invisible":false,"directives":[]},{"id":"px5jiw1809","from":"","name":"div","props":{"class":{"type":"JSExpression","value":"Object.assign({ bubble: true }, { miss: !!this.context.msg.miss })"}},"events":{},"locked":false,"children":[{"id":"pxq7vupjoz","from":"","name":"div","props":{"class":"bubble-content"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.msg.content"},"invisible":false,"directives":[]},{"id":"pxbzsb4djc","from":"","name":"div","props":{"class":"msg-files"},"events":{},"locked":false,"children":[{"id":"pxcu5m1o0i","from":"","name":"span","props":{"class":"mf-item"},"events":{},"locked":false,"children":[{"id":"pxdmiuyn5s","from":"","name":"span","props":{"class":"mf-ico"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.att.ext"},"invisible":false,"directives":[]},{"id":"pxq3xqs74b","from":"","name":"span","props":{"class":"mf-name"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.att.name"},"invisible":false,"directives":[]},{"id":"pxnzc6e17y","from":"","name":"span","props":{"class":"mf-chunks"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.att.chunks"},"invisible":false,"directives":[]}],"invisible":false,"directives":[]}],"invisible":false,"directives":[{"id":"devwrnyio","name":"vFor","value":{"type":"JSExpression","value":"this.context.msg.attachments"},"iterator":{"item":"att","index":"index"}}]},{"id":"pxthtjukv6","from":"","name":"div","props":{"class":"sources"},"events":{},"locked":false,"children":[{"id":"pxv4hrva9s","from":"","name":"div","props":{"class":"ref-title"},"events":{},"locked":false,"children":"📚 来源","invisible":false,"directives":[]},{"id":"pxoi20f0ja","from":"","name":"div","props":{"class":"ref-item","style":{"type":"JSExpression","value":"'animation-delay: ' + (this.context.index * 60) + 'ms'"}},"events":{},"locked":false,"children":[{"id":"pxnfnw0xjz","from":"","name":"span","props":{},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.src.title"},"invisible":false,"directives":[]},{"id":"pxooaf1osl","from":"","name":"span","props":{"class":"ref-meta"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.src.group + ' · ' + this.context.src.date"},"invisible":false,"directives":[]}],"invisible":false,"directives":[{"id":"d2cicln19","name":"vFor","value":{"type":"JSExpression","value":"this.context.msg.sources"},"iterator":{"item":"src","index":"index"}}]}],"invisible":false,"directives":[{"id":"djn9rbra7","name":"vIf","value":{"type":"JSExpression","value":"this.context.msg.sources && this.context.msg.sources.length"}}]},{"id":"px4r0egd05","from":"","name":"div","props":{"class":"policy-footer"},"events":{},"locked":false,"children":[{"id":"px7h7iipqw","from":"","name":"span","props":{},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.msg.footer"},"invisible":false,"directives":[]}],"invisible":false,"directives":[{"id":"d51204o2d","name":"vIf","value":{"type":"JSExpression","value":"this.context.msg.footer"}}]},{"id":"pxfrmntz0a","from":"","name":"div","props":{"class":"artifacts"},"events":{},"locked":false,"children":[{"id":"pxtfpysoaz","from":"","name":"div","props":{"class":"art-head"},"events":{},"locked":false,"children":[{"id":"px9arx6i15","from":"","name":"span","props":{"class":"art-title"},"events":{},"locked":false,"children":"本次产出","invisible":false,"directives":[]},{"id":"pxvz6fxmfc","from":"","name":"span","props":{"class":"art-count"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.msg.artifacts.length"},"invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"pxn4finpz1","from":"","name":"div","props":{"class":"art-list"},"events":{},"locked":false,"children":[{"id":"pxhnn7cfh1","from":"","name":"div","props":{"class":"art-card"},"events":{},"locked":false,"children":[{"id":"pxru8llw4i","from":"","name":"span","props":{"class":"art-ico"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.item.ext"},"invisible":false,"directives":[]},{"id":"pxqpg1cmlf","from":"","name":"div","props":{"class":"art-main"},"events":{},"locked":false,"children":[{"id":"pxvjridbi1","from":"","name":"div","props":{"class":"art-name"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.item.name"},"invisible":false,"directives":[]},{"id":"px8zbotfqa","from":"","name":"div","props":{"class":"art-meta"},"events":{},"locked":false,"children":[{"id":"pxuuuqtig9","from":"","name":"span","props":{},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.item.size"},"invisible":false,"directives":[]},{"id":"px6vm7g3rs","from":"","name":"span","props":{"class":"sep"},"events":{},"locked":false,"children":" · ","invisible":false,"directives":[]},{"id":"px8hym7kev","from":"","name":"span","props":{},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.item.items"},"invisible":false,"directives":[]},{"id":"pxbvczqu92","from":"","name":"span","props":{"class":"sep"},"events":{},"locked":false,"children":" · ","invisible":false,"directives":[]},{"id":"pxr2lwbrl0","from":"","name":"span","props":{},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.item.time"},"invisible":false,"directives":[]}],"invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"pxqmmgbv19","from":"","name":"div","props":{"class":"art-acts"},"events":{},"locked":false,"children":[{"id":"px71hfdtnx","from":"","name":"button","props":{"type":"button","class":"aa"},"events":{"click":{"type":"JSFunction","value":"() => {\\n  this.$message.info('预览：就地摊开前 40 行');\\n}"}},"locked":false,"children":"预览","invisible":false,"directives":[]},{"id":"px0fxxxook","from":"","name":"button","props":{"type":"button","class":"aa primary"},"events":{"click":{"type":"JSFunction","value":"() => {\\n  this.$message.success('已开始下载');\\n}"}},"locked":false,"children":"下载","invisible":false,"directives":[]}],"invisible":false,"directives":[]}],"invisible":false,"directives":[{"id":"d55mgsq7g","name":"vFor","value":{"type":"JSExpression","value":"this.context.msg.artifacts"},"iterator":{"item":"item","index":"index"}}]}],"invisible":false,"directives":[]},{"id":"pxcpszrt4w","from":"","name":"span","props":{"class":"art-note"},"events":{},"locked":false,"children":"演示环境：链接只在本机有效","invisible":false,"directives":[]}],"invisible":false,"directives":[{"id":"dynvnlfds","name":"vIf","value":{"type":"JSExpression","value":"this.context.msg.artifacts && this.context.msg.artifacts.length"}}]}],"invisible":false,"directives":[]}],"invisible":false,"directives":[{"id":"d252xocqp","name":"vFor","value":{"type":"JSExpression","value":"this.messages"},"iterator":{"item":"msg","index":"index"}}]}],"invisible":false,"directives":[]},{"id":"pxtklpugog","from":"","name":"div","props":{"class":"input-area"},"events":{},"locked":false,"children":[{"id":"pxev8fhwwr","from":"","name":"div","props":{"class":"attach-tray"},"events":{},"locked":false,"children":[{"id":"px4b7fpsk2","from":"","name":"div","props":{"class":"chips"},"events":{},"locked":false,"children":[{"id":"pxnw1n1mfl","from":"","name":"div","props":{"class":"file-chip"},"events":{},"locked":false,"children":[{"id":"pxjqstde63","from":"","name":"span","props":{"class":"fc-ico"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.item.ext"},"invisible":false,"directives":[]},{"id":"pxqo01p3ds","from":"","name":"span","props":{"class":"fc-main"},"events":{},"locked":false,"children":[{"id":"pxra2q304j","from":"","name":"span","props":{"class":"fc-name"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.item.name"},"invisible":false,"directives":[]},{"id":"pxuzib98xg","from":"","name":"span","props":{"class":"fc-meta"},"events":{},"locked":false,"children":[{"id":"px62f781ig","from":"","name":"span","props":{},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.item.size"},"invisible":false,"directives":[]},{"id":"pxt0xkpsst","from":"","name":"span","props":{"class":"sep"},"events":{},"locked":false,"children":" · ","invisible":false,"directives":[]},{"id":"px7fgpgqn5","from":"","name":"span","props":{"class":"fc-st"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.item.note"},"invisible":false,"directives":[]}],"invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"px5pc5fcn8","from":"","name":"button","props":{"class":"fc-x"},"events":{},"locked":false,"children":"×","invisible":false,"directives":[]}],"invisible":false,"directives":[{"id":"de4zz1tcj","name":"vFor","value":{"type":"JSExpression","value":"this.attachments.value"},"iterator":{"item":"item","index":"index"}}]}],"invisible":false,"directives":[]},{"id":"pxdty3qaju","from":"","name":"div","props":{"class":"tray-foot"},"events":{},"locked":false,"children":[{"id":"px42sovubv","from":"","name":"button","props":{"type":"button","class":"tray-btn"},"events":{"click":{"type":"JSFunction","value":"() => {\\n  this.$message.info('选择文件 / 拖进来 / Ctrl+V 粘贴，三条路都通');\\n}"}},"locked":false,"children":[{"id":"pxtej5wy1z","from":"","name":"span","props":{"class":"tb-ico"},"events":{},"locked":false,"children":"＋","invisible":false,"directives":[]},{"id":"px9ldprox3","from":"","name":"span","props":{},"events":{},"locked":false,"children":"附件","invisible":false,"directives":[]},{"id":"pxstq2q0ov","from":"","name":"span","props":{"class":"tb-count"},"events":{},"locked":false,"children":"2","invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"pxe0yx9cwb","from":"","name":"span","props":{"class":"tray-note"},"events":{},"locked":false,"children":"上传与解析不计额度","invisible":false,"directives":[]},{"id":"pxfck5do78","from":"","name":"span","props":{"class":"tray-clear"},"events":{},"locked":false,"children":"全部移除","invisible":false,"directives":[]}],"invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"px6ndm8e8w","from":"","name":"textarea","props":{"rows":"2","placeholder":"问专业、问岗位、问升学政策都行","class":"input-textarea"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[{"id":"d8wwq6sov","name":"vModel","value":{"type":"JSExpression","value":"this.inputText.value"}}]},{"id":"pxnqytioa8","from":"","name":"div","props":{"class":"input-actions"},"events":{},"locked":false,"children":[{"id":"pxm0o5gijd","from":"","name":"button","props":{"type":"button","title":"语音输入","class":"voice-btn"},"events":{"click":{"type":"JSFunction","value":"() => {\\n  this.$message.info('语音输入：浏览器支持识别时直接转文字，不支持就走演示输入');\\n}"}},"locked":false,"children":[{"id":"pxyqqjt2bc","from":"","name":"svg","props":{"viewBox":"0 0 16 16","width":"13","height":"13"},"events":{},"locked":false,"children":[{"id":"pxtnnytvw7","from":"","name":"path","props":{"d":"M8 2.2c.9 0 1.6.7 1.6 1.6v3.4c0 .9-.7 1.6-1.6 1.6S6.4 8.1 6.4 7.2V3.8c0-.9.7-1.6 1.6-1.6Z","fill":"currentColor"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]},{"id":"pxjco9sgkm","from":"","name":"path","props":{"d":"M4.2 7.1v.6a3.8 3.8 0 0 0 7.6 0v-.6M8 11.5V14M6 14h4","fill":"none","stroke":"currentColor","stroke-width":"1.2","stroke-linecap":"round"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]}],"invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"pxwxwuddgu","from":"","name":"span","props":{"class":"input-tip"},"events":{},"locked":false,"children":"Enter 发送 · Shift + Enter 换行","invisible":false,"directives":[]},{"id":"pxr0p9c18l","from":"","name":"button","props":{"class":"send-btn"},"events":{"click":{"name":"click","handler":{"type":"JSExpression","value":"this.handleSend"},"modifiers":{}}},"locked":false,"children":"发送","invisible":false,"directives":[{"id":"dtr0h0htu","name":"vIf","value":{"type":"JSExpression","value":"!this.streaming"}}]},{"id":"pxpenxyd9m","from":"","name":"button","props":{"class":"stop-btn"},"events":{"click":{"name":"click","handler":{"type":"JSExpression","value":"this.handleStop"},"modifiers":{}}},"locked":false,"children":"停止","invisible":false,"directives":[{"id":"d7icjhur4","name":"vElse","value":true}]}],"invisible":false,"directives":[]}],"invisible":false,"directives":[]}],"invisible":false,"directives":[]}]`),r=[{name:"messages",type:"Array",default:{type:"JSExpression",value:"() => []"},required:!1},{name:"streaming",type:"Boolean",default:{type:"JSExpression",value:"false"},required:!1},{name:"toolStep",type:"Number",default:{type:"JSExpression",value:"-1"},required:!1},{name:"showSessions",type:"Boolean",default:{type:"JSExpression",value:"true"},required:!1},{name:"showRefs",type:"Boolean",default:{type:"JSExpression",value:"true"},required:!1}],o=[],l={attachments:{type:"JSExpression",value:`[
  { name: '成绩单-2024-2025.pdf', ext: 'PDF', size: '175.8 KB', note: '已读 3 段' },
  { name: '简历初稿.md', ext: 'MD', size: '74 B', note: '已读 8 段' }
]`},messages:{type:"JSExpression",value:"[]"}},p=[{id:"suxr0cyyfm",deep:!0,source:{type:"JSFunction",value:"() => [this.messages.length, this.streaming, this.toolStatus]"},handler:{type:"JSFunction",value:`async () => {
  await this.$nextTick();
  if (this.messageListRef.value) {
    this.messageListRef.value.scrollTop = this.messageListRef.value.scrollHeight;
  }
}`},immediate:!1}],c=[],d=[],f=!1,m="composition",x={handleSend:{type:"JSFunction",value:`() => {
  const text = this.inputText.value.trim();
  if (!text || this.streaming) return;
  this.$emit('send', text);
  this.inputText.value = '';
}`},handleStop:{type:"JSFunction",value:`() => {
  this.$emit('stop');
}`},handleQuick:{type:"JSFunction",value:`(text) => {
  if (this.streaming) return;
  this.$emit('send', text);
}`},handleStart:{type:"JSFunction",value:`() => {
  const major = this.major.value || '我的专业';
  const grade = this.grade.value || '现在';
  const aim = this.aim.value || '不知道往哪走';
  this.$emit('send', '我是' + major + '的' + grade + '学生，现在最想解决的问题是：' + aim);
}`},toggleSessions:{type:"JSFunction",value:`() => {
  try { this.$emit('toggleSessions'); } catch (e) {}
}`},toggleRefs:{type:"JSFunction",value:`() => {
  try { this.$emit('toggleRefs'); } catch (e) {}
}`}},v={},b={},h={},u={},g="1794455710099",k=[],y={},w=!0,S={id:e,css:n,name:i,refs:s,emits:t,nodes:a,props:r,slots:o,state:l,watch:p,expose:c,inject:d,locked:f,apiMode:m,methods:x,provide:v,computed:b,reactives:h,lifeCycles:u,__VERSION__:g,composables:k,dataSources:y,__VTJ_BLOCK__:w};export{g as __VERSION__,w as __VTJ_BLOCK__,m as apiMode,k as composables,b as computed,n as css,y as dataSources,S as default,t as emits,c as expose,e as id,d as inject,u as lifeCycles,f as locked,x as methods,i as name,a as nodes,r as props,v as provide,h as reactives,s as refs,o as slots,l as state,p as watch};
