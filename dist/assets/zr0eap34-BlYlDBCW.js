const e="zr0eap34",n=`/* ==== 动效基线（由 patch/m7_global_css.py 同步，勿手改） ==== */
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

.km-page {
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
    gap: 10px;
    flex-shrink: 0;
  }
  .search {
    width: 180px;
  }
  .sel {
    width: 170px;
  }
  .stats {
    display: grid;
    grid-template-columns: repeat(4, minmax(0, 1fr));
    gap: 10px;
    margin-bottom: 14px;
  }
  .stat {
    background: #fff;
    border: 1px solid #eef0f3;
    border-radius: 10px;
    padding: 12px 14px;
  }
  .stat-label {
    display: block;
    font-size: 11.5px;
    color: #9ca3af;
    margin-bottom: 4px;
  }
  .stat-value {
    font-size: 18px;
    font-weight: 600;
    color: #1f2937;
  }
  .stat-value.warn {
    color: #d97706;
  }
  .stat-value.ok {
    color: #16a34a;
  }
  .stat-value.danger {
    color: #dc2626;
  }
  .table-wrap {
    background: #fff;
    border: 1px solid #eef0f3;
    border-radius: 12px;
    padding: 6px 6px 2px;
  }
  .done-hint {
    font-size: 11.5px;
    color: #b9bdc4;
  }
  .form {
    display: flex;
    flex-direction: column;
    gap: 14px;
  }
  .row {
    display: flex;
    align-items: flex-start;
    gap: 12px;
  }
  .label {
    width: 64px;
    flex-shrink: 0;
    font-size: 12.5px;
    color: #6b7280;
    line-height: 32px;
  }
  .row > :last-child {
    flex: 1;
    min-width: 0;
  }
  .upload {
    width: 100%;
  }
  .upload-tip {
    text-align: center;
    padding: 12px 0;
  }
  .upload-icon {
    font-size: 22px;
  }
  .upload-tip p {
    margin: 6px 0 0;
    font-size: 12px;
    color: #6b7280;
  }
  .upload-tip em {
    color: #2f6bff;
    font-style: normal;
  }`,s="KbManager",t={},i=[],l=JSON.parse(`[{"id":"t52r0ebw0t","from":"","name":"div","props":{"class":"kb-manager-page"},"events":{},"locked":false,"children":[{"id":"t53r0ebw0t","from":"","name":"div","props":{"class":"km-header"},"events":{},"locked":false,"children":[{"id":"pxh3c8lskw","from":"","name":"div","props":{"class":"side-note"},"events":{},"locked":false,"children":"教师侧 · 学生不可见","invisible":false,"directives":[]},{"id":"t54r0ebw0t","from":"","name":"div","props":{"class":"km-title"},"events":{},"locked":false,"children":[{"id":"t55r0ebw0t","from":"","name":"h2","props":{},"events":{},"locked":false,"children":"知识库管理","invisible":false,"directives":[]},{"id":"t56r0ebw0t","from":"","name":"p","props":{"class":"km-desc"},"events":{},"locked":false,"children":"教师侧 · 学生不可见。上传后必须过 front-matter 校验（title / group / source / effective_date），缺一项就驳回。","invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"t57r0ebw0t","from":"","name":"div","props":{"class":"km-tools"},"events":{},"locked":false,"children":[{"id":"t58r0ebw0t","from":"element-plus","name":"ElInput","props":{"class":"km-search","clearable":"","placeholder":"搜索标题或上传人"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[{"id":"t78r0ebw6g","name":"vModel","value":{"type":"JSExpression","value":"this.state.keyword"}}]},{"id":"t59r0ebw0t","from":"element-plus","name":"ElSelect","props":{"class":"km-select","placeholder":"全部分类"},"events":{},"locked":false,"children":[{"id":"pxsbu87zcm","from":"element-plus","name":"ElOption","props":{"label":"全部","value":"全部"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]},{"id":"pxxjrqdj1m","from":"element-plus","name":"ElOption","props":{"label":"A 专业与岗位","value":"A 专业与岗位"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]},{"id":"px43iu3vk5","from":"element-plus","name":"ElOption","props":{"label":"B 证书与考试","value":"B 证书与考试"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]},{"id":"pxkex7fs60","from":"element-plus","name":"ElOption","props":{"label":"C 岗位与能力","value":"C 岗位与能力"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]},{"id":"pxfkj52ak7","from":"element-plus","name":"ElOption","props":{"label":"D 行业与就业数据","value":"D 行业与就业数据"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]},{"id":"pxgve286mu","from":"element-plus","name":"ElOption","props":{"label":"E 求职技能","value":"E 求职技能"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]}],"invisible":false,"directives":[{"id":"t79r0ebw6g","name":"vModel","value":{"type":"JSExpression","value":"this.state.category"}}]},{"id":"t5gr0ebw0t","from":"element-plus","name":"ElButton","props":{"type":"primary"},"events":{"click":{"name":"click","handler":{"type":"JSFunction","value":"() => (this.state.uploadVisible = true)"},"modifiers":{}}},"locked":false,"children":"上传文档","invisible":false,"directives":[]}],"invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"t5hr0ebw0t","from":"","name":"div","props":{"class":"km-stats"},"events":{},"locked":false,"children":[{"id":"t5ir0ebw0t","from":"","name":"div","props":{"class":"stat-item"},"events":{},"locked":false,"children":[{"id":"t5jr0ebw0t","from":"","name":"span","props":{"class":"stat-label"},"events":{},"locked":false,"children":"文档总数","invisible":false,"directives":[]},{"id":"t5kr0ebw0t","from":"","name":"span","props":{"class":"stat-value"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.stats.value.total"},"invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"t5lr0ebw0t","from":"","name":"div","props":{"class":"stat-item"},"events":{},"locked":false,"children":[{"id":"t5mr0ebw0t","from":"","name":"span","props":{"class":"stat-label"},"events":{},"locked":false,"children":"待审核","invisible":false,"directives":[]},{"id":"t5nr0ebw0t","from":"","name":"span","props":{"class":"stat-value warning"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.stats.value.pending"},"invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"t5or0ebw0t","from":"","name":"div","props":{"class":"stat-item"},"events":{},"locked":false,"children":[{"id":"t5pr0ebw0t","from":"","name":"span","props":{"class":"stat-label"},"events":{},"locked":false,"children":"已发布","invisible":false,"directives":[]},{"id":"t5qr0ebw0t","from":"","name":"span","props":{"class":"stat-value success"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.stats.value.published"},"invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"t5rr0ebw0t","from":"","name":"div","props":{"class":"stat-item"},"events":{},"locked":false,"children":[{"id":"t5sr0ebw0t","from":"","name":"span","props":{"class":"stat-label"},"events":{},"locked":false,"children":"已驳回","invisible":false,"directives":[]},{"id":"t5tr0ebw0t","from":"","name":"span","props":{"class":"stat-value danger"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.stats.value.rejected"},"invisible":false,"directives":[]}],"invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"t5ur0ebw0t","from":"","name":"div","props":{"class":"km-table-wrap"},"events":{},"locked":false,"children":[{"id":"t5vr0ebw0t","from":"element-plus","name":"ElTable","props":{"data":{"type":"JSExpression","value":"this.pagedDocs.value"},"class":"km-table","height":"100%","stripe":""},"events":{},"locked":false,"children":[{"id":"t5wr0ebw0t","from":"element-plus","name":"ElTableColumn","props":{"prop":"title","label":"文档标题","min-width":"180","show-overflow-tooltip":""},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]},{"id":"t5xr0ebw0t","from":"element-plus","name":"ElTableColumn","props":{"prop":"category","label":"分类","width":"110"},"events":{},"locked":false,"children":[{"id":"t5zr0ebw0t","from":"element-plus","name":"ElTag","slot":{"name":"default","scope":"scope","params":[]},"props":{"size":"small","effect":"plain"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"scope.row.category"},"invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"t60r0ebw0t","from":"element-plus","name":"ElTableColumn","props":{"prop":"uploader","label":"上传人","width":"100"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]},{"id":"t61r0ebw0t","from":"element-plus","name":"ElTableColumn","props":{"prop":"source","label":"来源","width":"140","show-overflow-tooltip":""},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]},{"id":"t62r0ebw0t","from":"element-plus","name":"ElTableColumn","props":{"prop":"status","label":"状态","width":"100"},"events":{},"locked":false,"children":[{"id":"t64r0ebw0u","from":"element-plus","name":"ElTag","slot":{"name":"default","scope":"scope","params":[]},"props":{"size":"small","type":{"type":"JSExpression","value":"this.getStatusType(scope.row.status)"}},"events":{},"locked":false,"children":{"type":"JSExpression","value":"scope.row.status"},"invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"t65r0ebw0u","from":"element-plus","name":"ElTableColumn","props":{"prop":"updatedAt","label":"更新时间","width":"160"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]},{"id":"t66r0ebw0u","from":"element-plus","name":"ElTableColumn","props":{"align":"center","label":"操作","width":"130"},"events":{},"locked":false,"children":[{"id":"t68r0ebw0u","from":"element-plus","name":"ElButton","slot":{"name":"default","scope":"scope","params":[]},"props":{"link":"","size":"small","type":"primary"},"events":{"click":{"name":"click","handler":{"type":"JSExpression","value":"this.handleApprove(scope.row)"},"modifiers":{}}},"locked":false,"children":" 审核通过 ","invisible":false,"directives":[{"id":"t7ar0ebw6g","name":"vIf","value":{"type":"JSExpression","value":"scope.row.status === '待审核'"}}]},{"id":"t6ar0ebw0u","from":"element-plus","name":"ElButton","slot":{"name":"default","scope":"scope","params":[]},"props":{"link":"","size":"small","type":"warning"},"events":{"click":{"name":"click","handler":{"type":"JSExpression","value":"this.handleReject(scope.row)"},"modifiers":{}}},"locked":false,"children":" 驳回 ","invisible":false,"directives":[{"id":"t7br0ebw6g","name":"vIf","value":{"type":"JSExpression","value":"scope.row.status === '待审核'"}}]},{"id":"t6cr0ebw0u","from":"","name":"span","slot":{"name":"default","scope":"scope","params":[]},"props":{"class":"done-hint"},"events":{},"locked":false,"children":"已完成","invisible":false,"directives":[{"id":"t7cr0ebw6g","name":"vIf","value":{"type":"JSExpression","value":"scope.row.status !== '待审核'"}}]}],"invisible":false,"directives":[]}],"invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"t6dr0ebw0u","from":"","name":"div","props":{"class":"km-pagination"},"events":{},"locked":false,"children":[{"id":"t6er0ebw0u","from":"element-plus","name":"ElPagination","props":{"total":{"type":"JSExpression","value":"this.filteredDocs.value.length"},"layout":"prev, pager, next, sizes","page-size":{"type":"JSExpression","value":"this.state.pageSize"},"page-sizes":{"type":"JSExpression","value":"[10, 20, 50]"}},"events":{},"locked":false,"children":[],"invisible":false,"directives":[{"id":"t7dr0ebw6g","arg":"current-page","name":"vModel","value":{"type":"JSExpression","value":"this.state.currentPage"}}]}],"invisible":false,"directives":[]},{"id":"t6fr0ebw0u","from":"element-plus","name":"ElDialog","props":{"title":"上传知识文档","width":"540px"},"events":{},"locked":false,"children":[{"id":"t6gr0ebw0u","from":"","name":"div","props":{"class":"upload-form"},"events":{},"locked":false,"children":[{"id":"t6hr0ebw0u","from":"","name":"div","props":{"class":"form-row"},"events":{},"locked":false,"children":[{"id":"t6ir0ebw0u","from":"","name":"span","props":{"class":"form-label"},"events":{},"locked":false,"children":"文档标题","invisible":false,"directives":[]},{"id":"t6jr0ebw0u","from":"element-plus","name":"ElInput","props":{"placeholder":"请输入文档标题"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[{"id":"t7er0ebw6g","name":"vModel","value":{"type":"JSExpression","value":"this.state.uploadForm.title"}}]}],"invisible":false,"directives":[]},{"id":"t6kr0ebw0u","from":"","name":"div","props":{"class":"form-row"},"events":{},"locked":false,"children":[{"id":"t6lr0ebw0u","from":"","name":"span","props":{"class":"form-label"},"events":{},"locked":false,"children":"文档分类","invisible":false,"directives":[]},{"id":"t6mr0ebw0u","from":"element-plus","name":"ElSelect","props":{"style":{"type":"JSExpression","value":"({ width: '100%' })"},"placeholder":"请选择分类"},"events":{},"locked":false,"children":[{"id":"t6nr0ebw0u","from":"element-plus","name":"ElOption","props":{"label":"职业认知","value":"职业认知"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]},{"id":"t6or0ebw0u","from":"element-plus","name":"ElOption","props":{"label":"行业趋势","value":"行业趋势"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]},{"id":"t6pr0ebw0u","from":"element-plus","name":"ElOption","props":{"label":"升学政策","value":"升学政策"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]},{"id":"t6qr0ebw0u","from":"element-plus","name":"ElOption","props":{"label":"求职技能","value":"求职技能"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]},{"id":"t6rr0ebw0u","from":"element-plus","name":"ElOption","props":{"label":"成长计划","value":"成长计划"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[]}],"invisible":false,"directives":[{"id":"t7fr0ebw6g","name":"vModel","value":{"type":"JSExpression","value":"this.state.uploadForm.category"}}]}],"invisible":false,"directives":[]},{"id":"t6sr0ebw0u","from":"","name":"div","props":{"class":"form-row"},"events":{},"locked":false,"children":[{"id":"t6tr0ebw0u","from":"","name":"span","props":{"class":"form-label"},"events":{},"locked":false,"children":"文档文件","invisible":false,"directives":[]},{"id":"t6ur0ebw0u","from":"element-plus","name":"ElUpload","props":{"drag":"","class":"upload-area","limit":{"type":"JSExpression","value":"1"},"accept":".md,.txt,.pdf","auto-upload":{"type":"JSExpression","value":"false"}},"events":{},"locked":false,"children":[{"id":"t6vr0ebw0u","from":"","name":"div","props":{"class":"upload-tip"},"events":{},"locked":false,"children":[{"id":"t6wr0ebw0u","from":"","name":"span","props":{"class":"upload-icon"},"events":{},"locked":false,"children":"📄","invisible":false,"directives":[]},{"id":"t6xr0ebw0u","from":"","name":"p","props":{},"events":{},"locked":false,"children":[{"id":"t7gr0ebw6g","from":"","name":"span","props":{},"events":{},"locked":false,"children":"将文件拖拽到这里，或 ","invisible":false,"directives":[]},{"id":"t6yr0ebw0u","from":"","name":"em","props":{},"events":{},"locked":false,"children":"点击上传","invisible":false,"directives":[]}],"invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"t70r0ebw0u","from":"","name":"div","slot":{"name":"tip","scope":"","params":[]},"props":{"class":"el-upload__tip"},"events":{},"locked":false,"children":"仅支持 .md / .txt / .pdf；front-matter 必填 title / group / source / effective_date","invisible":false,"directives":[]}],"invisible":false,"directives":[{"id":"t7hr0ebw6g","arg":"file-list","name":"vModel","value":{"type":"JSExpression","value":"this.state.uploadForm.files"}}]}],"invisible":false,"directives":[]},{"id":"t71r0ebw0u","from":"","name":"div","props":{"class":"form-row"},"events":{},"locked":false,"children":[{"id":"t72r0ebw0u","from":"","name":"span","props":{"class":"form-label"},"events":{},"locked":false,"children":"备注","invisible":false,"directives":[]},{"id":"t73r0ebw0u","from":"element-plus","name":"ElInput","props":{"rows":{"type":"JSExpression","value":"3"},"type":"textarea","placeholder":"请输入文档说明或来源备注"},"events":{},"locked":false,"children":[],"invisible":false,"directives":[{"id":"t7ir0ebw6g","name":"vModel","value":{"type":"JSExpression","value":"this.state.uploadForm.remark"}}]}],"invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"t75r0ebw0u","from":"element-plus","name":"ElButton","slot":{"name":"footer","scope":"","params":[]},"props":{},"events":{"click":{"name":"click","handler":{"type":"JSFunction","value":"() => (this.state.uploadVisible = false)"},"modifiers":{}}},"locked":false,"children":"取消","invisible":false,"directives":[]},{"id":"t77r0ebw0u","from":"element-plus","name":"ElButton","slot":{"name":"footer","scope":"","params":[]},"props":{"type":"primary"},"events":{"click":{"name":"click","handler":{"type":"JSFunction","value":"this.handleSubmitUpload"},"modifiers":{}}},"locked":false,"children":"提交校验","invisible":false,"directives":[]}],"invisible":false,"directives":[{"id":"t7jr0ebw6g","name":"vModel","value":{"type":"JSExpression","value":"this.state.uploadVisible"}}]}],"invisible":false,"directives":[]}]`),a=[],r=[],o={docs:{type:"JSExpression",value:`[
  {
    id: 1,
    title: '计算机应用技术专业对口岗位表',
    category: 'A 专业与岗位',
    uploader: '王老师',
    source: 'C 组岗位调研',
    status: '已发布',
    updatedAt: '2025-03-08 16:20:08'
  },
  {
    id: 2,
    title: '电子商务专业对口岗位表',
    category: 'A 专业与岗位',
    uploader: '李老师',
    source: '企业访谈整理',
    status: '已发布',
    updatedAt: '2025-03-09 14:32:45'
  },
  {
    id: 3,
    title: '专插本考试科目说明（校内整理）',
    category: 'B 证书与考试',
    uploader: '张老师',
    source: '教务处整理',
    status: '已发布',
    updatedAt: '2025-02-28 09:12:31'
  },
  {
    id: 4,
    title: '1+X Web 前端开发（初级）考核要求',
    category: 'B 证书与考试',
    uploader: '刘老师',
    source: '证书管理中心',
    status: '待审核',
    updatedAt: '2025-03-13 08:45:22'
  },
  {
    id: 5,
    title: '2024 届毕业生就业质量回收样本',
    category: 'D 行业与就业数据',
    uploader: '陈老师',
    source: '就业质量报告',
    status: '已发布',
    updatedAt: '2025-01-15 10:05:14'
  },
  {
    id: 6,
    title: '珠三角中小软件企业招聘观察',
    category: 'D 行业与就业数据',
    uploader: '赵老师',
    source: '招聘平台观测',
    status: '待审核',
    updatedAt: '2025-03-13 09:12:56'
  },
  {
    id: 7,
    title: '求职简历撰写与面试表达',
    category: 'E 求职技能',
    uploader: '孙老师',
    source: '就业指导中心',
    status: '已驳回',
    updatedAt: '2025-03-12 17:48:56'
  },
  {
    id: 8,
    title: 'Java 后端开发岗位能力清单',
    category: 'C 岗位与能力',
    uploader: '周老师',
    source: '岗位拆解（缺 source 字段）',
    status: '待审核',
    updatedAt: '2025-03-13 10:02:49'
  }
]`},keyword:{type:"JSExpression",value:"''"},category:{type:"JSExpression",value:"'all'"},pageSize:{type:"JSExpression",value:"10"},uploadForm:{type:"JSExpression",value:"({ title: '', category: '', files: [], remark: '' })"},currentPage:{type:"JSExpression",value:"1"},uploadVisible:{type:"JSExpression",value:"false"}},p=[],d=[],c=[],f=!1,m="composition",v={handleReject:{type:"JSFunction",value:"(row) => {\n  row.status = '已驳回';\n  this.$message.warning(`《${row.title}》已驳回`);\n}"},getStatusType:{type:"JSFunction",value:`(status) => {
  if (status === '已发布') return 'success';
  if (status === '待审核') return 'warning';
  if (status === '已驳回') return 'danger';
  return 'info';
}`},handleApprove:{type:"JSFunction",value:"(row) => {\n  row.status = '已发布';\n  this.$message.success(`《${row.title}》已审核通过`);\n}"},handleSubmitUpload:{type:"JSFunction",value:`() => {
  const files = this.state.uploadForm.files;
  if (!this.state.uploadForm.title.trim()) {
    this.$message.error('请填写文档标题');
    return;
  }
  if (!this.state.uploadForm.category) {
    this.$message.error('请选择文档分类');
    return;
  }
  if (files.length === 0) {
    this.$message.error('请上传文档文件');
    return;
  }
  const file = files[0];
  if (file.name === 'bad.md') {
    this.$message.error(
      'front-matter 校验失败：缺少必填字段 source，文档已被拒绝入库'
    );
    return;
  }
  this.$message.success('文档上传成功，已进入待审核队列');
  this.state.uploadVisible = false;
  this.state.uploadForm.title = '';
  this.state.uploadForm.category = '';
  this.state.uploadForm.files = [];
  this.state.uploadForm.remark = '';
}`}},u={},b={stats:{type:"JSFunction",value:`() => {
  return {
    total: this.state.docs.length,
    pending: this.state.docs.filter((item) => item.status === '待审核').length,
    published: this.state.docs.filter((item) => item.status === '已发布').length,
    rejected: this.state.docs.filter((item) => item.status === '已驳回').length
  };
}`},pagedDocs:{type:"JSFunction",value:`() => {
  const start = (this.state.currentPage - 1) * this.state.pageSize;
  return this.filteredDocs.value.slice(start, start + this.state.pageSize);
}`},filteredDocs:{type:"JSFunction",value:`() => {
  const keyword = this.state.keyword.trim().toLowerCase();
  let list = this.state.docs;
  if (this.state.category !== 'all') {
    list = list.filter((item) => item.category === this.state.category);
  }
  if (keyword) {
    list = list.filter(
      (item) =>
        item.title.toLowerCase().includes(keyword) ||
        item.uploader.toLowerCase().includes(keyword)
    );
  }
  return list;
}`}},h={},k={},g="1794457992734",w=[],x={},y=!0,E={id:e,css:n,name:s,refs:t,emits:i,nodes:l,props:a,slots:r,state:o,watch:p,expose:d,inject:c,locked:f,apiMode:m,methods:v,provide:u,computed:b,reactives:h,lifeCycles:k,__VERSION__:g,composables:w,dataSources:x,__VTJ_BLOCK__:y};export{g as __VERSION__,y as __VTJ_BLOCK__,m as apiMode,w as composables,b as computed,n as css,x as dataSources,E as default,i as emits,d as expose,e as id,c as inject,k as lifeCycles,f as locked,v as methods,s as name,l as nodes,a as props,u as provide,h as reactives,t as refs,r as slots,o as state,p as watch};
