const e="br0cz38c",n=`/* ==== 动效基线（由 patch/m7_global_css.py 同步，勿手改） ==== */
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
  .reference-panel {
    height: 100%;
    display: flex;
    flex-direction: column;
    background: #fff;
    border: 1px solid #eef0f3;
    border-radius: 12px;
    box-sizing: border-box;
    overflow: hidden;
  }
  .tab-header {
    position: relative;
    display: flex;
    flex-shrink: 0;
    padding: 0 14px;
    border-bottom: 1px solid #f0f1f3;
  }
  .tab-btn {
    flex: 1;
    padding: 12px 0;
    border: none;
    background: transparent;
    color: #6b7280;
    font-size: 12.5px;
    cursor: pointer;
    transition: color 0.16s ease;
  }
  .tab-btn:hover {
    color: #1f2937;
  }
  .tab-btn.active {
    color: #2f6bff;
    font-weight: 500;
  }
  /* 指示条只动 transform，宽度固定 1/3 —— 不需要 JS 量位置 */
  .tab-indicator {
    position: absolute;
    left: 14px;
    bottom: -1px;
    width: calc((100% - 28px) / 3);
    height: 2px;
    border-radius: 2px 2px 0 0;
    background: #2f6bff;
    box-shadow: 0 0 8px rgba(47, 107, 255, 0.55);
    transition: transform 0.24s cubic-bezier(0.2, 0.8, 0.2, 1);
  }
  .tab-content {
    flex: 1;
    min-height: 0;
    overflow-y: auto;
    padding: 14px;
  }
  .section-title {
    font-size: 12px;
    color: #9ca3af;
    margin-bottom: 10px;
    letter-spacing: 0.3px;
  }
  .ref-list {
    display: flex;
    flex-direction: column;
    gap: 10px;
  }
  .ref-card {
    border: 1px solid #eef0f3;
    border-radius: 8px;
    padding: 10px 12px;
    background: #fbfcfe;
    cursor: pointer;
    animation: cardIn 0.3s cubic-bezier(0.2, 0.8, 0.2, 1) both;
    transition: border-color 0.16s ease, background 0.16s ease,
      transform 0.16s cubic-bezier(0.2, 0.8, 0.2, 1), box-shadow 0.16s ease;
  }
  .ref-card:hover {
    border-color: #c9d8ff;
    background: #f7f9ff;
    transform: translateY(-1px);
    box-shadow: 0 4px 14px rgba(47, 107, 255, 0.1);
  }
  .ref-card:active {
    transform: translateY(0) scale(0.995);
  }
  .ref-title {
    font-size: 12.5px;
    font-weight: 600;
    color: #1f2937;
    line-height: 1.6;
  }
  .ref-excerpt {
    margin-top: 4px;
    font-size: 11.5px;
    line-height: 1.7;
    color: #6b7280;
  }
  .ref-meta {
    margin-top: 6px;
    display: flex;
    gap: 8px;
    font-size: 11px;
    color: #9ca3af;
  }
  .kb-list {
    display: flex;
    flex-direction: column;
    gap: 8px;
  }
  .kb-card {
    border: 1px solid #eef0f3;
    border-radius: 8px;
    padding: 9px 12px;
    animation: cardIn 0.3s cubic-bezier(0.2, 0.8, 0.2, 1) both;
  }
  .kb-top {
    display: flex;
    align-items: center;
    justify-content: space-between;
  }
  .kb-name {
    font-size: 12.5px;
    color: #1f2937;
    font-weight: 500;
  }
  .kb-badge {
    font-size: 11px;
    color: #2f6bff;
    background: #eef3fe;
    border-radius: 10px;
    padding: 1px 7px;
  }
  .kb-desc {
    margin-top: 4px;
    font-size: 11.5px;
    line-height: 1.6;
    color: #9ca3af;
  }
  .profile-card {
    border: 1px solid #eef0f3;
    border-radius: 8px;
    padding: 12px;
  }
  .profile-header {
    display: flex;
    align-items: center;
    gap: 10px;
  }
  .profile-avatar {
    width: 34px;
    height: 34px;
    border-radius: 50%;
    background: #e0e7ff;
    color: #2f6bff;
    display: flex;
    align-items: center;
    justify-content: center;
    font-weight: 600;
    font-size: 13px;
  }
  .profile-name {
    font-size: 13px;
    font-weight: 600;
    color: #1f2937;
  }
  .profile-meta {
    font-size: 11.5px;
    color: #9ca3af;
    margin-top: 2px;
  }
  .profile-section {
    margin-top: 12px;
  }
  .profile-label {
    font-size: 11px;
    color: #9ca3af;
    margin-bottom: 4px;
  }
  .profile-value {
    font-size: 12.5px;
    color: #374151;
  }
  .dim-row {
    display: flex;
    align-items: center;
    gap: 8px;
    margin-bottom: 6px;
  }
  .dim-name {
    width: 58px;
    flex-shrink: 0;
    font-size: 11.5px;
    color: #6b7280;
  }
  .dim-track {
    flex: 1;
    height: 6px;
    background: #f3f4f6;
    border-radius: 3px;
    overflow: hidden;
  }
  .dim-fill {
    height: 100%;
    background: #2f6bff;
    border-radius: 3px;
    transform-origin: left center;
    animation: barGrow 0.6s cubic-bezier(0.2, 0.8, 0.2, 1) both;
  }
  @keyframes barGrow {
    from {
      transform: scaleX(0);
    }
    to {
      transform: scaleX(1);
    }
  }
  .dim-hint {
    font-size: 11.5px;
    line-height: 1.7;
    color: #b9bdc4;
  }
  .profile-note {
    margin: 12px 0 0;
    padding-top: 10px;
    border-top: 1px dashed #eef0f3;
    font-size: 11px;
    line-height: 1.7;
    color: #9ca3af;
  }
  .empty {
    padding: 24px 0;
    text-align: center;
    font-size: 12px;
    line-height: 1.8;
    color: #b9bdc4;
  }`,i="ReferencePanel",s={tabs:{type:"JSExpression",value:`[
  { key: 'references', label: '本次来源' },
  { key: 'knowledge', label: '知识库' },
  { key: 'profile', label: '我的档案' }
]`},activeTab:{type:"JSExpression",value:"'references'"}},a=[{name:"tab-change",params:[]},{name:"open-reference",params:[]},{name:"copy",params:[]}],t=[{id:"pxrjbfl2f3",from:"",name:"div",props:{class:"reference-panel"},events:{},locked:!1,children:[{id:"pxomtkb0it",from:"",name:"div",props:{class:"tab-header"},events:{},locked:!1,children:[{id:"pxxilvpn6k",from:"",name:"button",props:{key:{type:"JSExpression",value:"this.context.tab.key"},class:{type:"JSExpression",value:"Object.assign({ 'tab-btn': true }, { active: this.activeTab.value === this.context.tab.key })"}},events:{click:{name:"click",handler:{type:"JSExpression",value:"this.handleTabChange(this.context.tab.key)"},modifiers:{}}},locked:!1,children:{type:"JSExpression",value:"this.context.tab.label"},invisible:!1,directives:[{id:"d5vcgy08t",name:"vFor",value:{type:"JSExpression",value:"this.tabs.value"},iterator:{item:"tab",index:"index"}}]},{id:"pxut1nse1a",from:"",name:"span",props:{style:{type:"JSExpression",value:"'transform: translateX(' + (this.activeIndex.value * 100) + '%)'"},class:"tab-indicator"},events:{},locked:!1,children:[],invisible:!1,directives:[]}],invisible:!1,directives:[]},{id:"px2e50mzyp",from:"",name:"div",props:{class:"tab-content"},events:{},locked:!1,children:[{id:"pxqsdedwi1",from:"",name:"div",props:{class:"panel-section"},events:{},locked:!1,children:[{id:"pxjmexkuqt",from:"",name:"div",props:{class:"section-title"},events:{},locked:!1,children:"本次来源 · 点一条可复制引用",invisible:!1,directives:[]},{id:"px9116ciz0",from:"",name:"div",props:{class:"ref-list"},events:{},locked:!1,children:[{id:"pxx2xdhxmu",from:"",name:"div",props:{class:"ref-card",style:{type:"JSExpression",value:"'animation-delay: ' + (this.context.index * 60) + 'ms'"}},events:{click:{name:"click",handler:{type:"JSExpression",value:"this.handleCopy(this.context.item)"},modifiers:{}}},locked:!1,children:[{id:"px12qyrim4",from:"",name:"div",props:{class:"ref-title"},events:{},locked:!1,children:{type:"JSExpression",value:"this.context.item.title"},invisible:!1,directives:[]},{id:"pxr3kbfjn4",from:"",name:"div",props:{class:"ref-excerpt"},events:{},locked:!1,children:{type:"JSExpression",value:"this.context.item.excerpt"},invisible:!1,directives:[]},{id:"pxfdy4w1ci",from:"",name:"div",props:{class:"ref-meta"},events:{},locked:!1,children:[{id:"px4gn9btra",from:"",name:"span",props:{},events:{},locked:!1,children:{type:"JSExpression",value:"this.context.item.group"},invisible:!1,directives:[]},{id:"pxa2zmfboi",from:"",name:"span",props:{},events:{},locked:!1,children:{type:"JSExpression",value:"this.context.item.date"},invisible:!1,directives:[]}],invisible:!1,directives:[]}],invisible:!1,directives:[{id:"d78lnydch",name:"vFor",value:{type:"JSExpression",value:"this.references"},iterator:{item:"item",index:"index"}}]}],invisible:!1,directives:[]},{id:"pxws0yclc6",from:"",name:"div",props:{class:"empty"},events:{},locked:!1,children:"这次回答没有引用 —— 没有出处的答案，我不给。",invisible:!1,directives:[{id:"d7ap635ss",name:"vIf",value:{type:"JSExpression",value:"!this.references || this.references.length === 0"}}]}],invisible:!1,directives:[{id:"dtgjr8hpn",name:"vIf",value:{type:"JSExpression",value:"this.activeTab.value === 'references'"}}]},{id:"pxfruo6u4y",from:"",name:"div",props:{class:"panel-section"},events:{},locked:!1,children:[{id:"pxprfcgisp",from:"",name:"div",props:{class:"section-title"},events:{},locked:!1,children:"知识库 · A–E 五组 37 篇",invisible:!1,directives:[]},{id:"pxfe9y9xg6",from:"",name:"div",props:{class:"kb-list"},events:{},locked:!1,children:[{id:"pxiabct18f",from:"",name:"div",props:{class:"kb-card",style:{type:"JSExpression",value:"'animation-delay: ' + (this.context.index * 50) + 'ms'"}},events:{},locked:!1,children:[{id:"pxnwuegkfa",from:"",name:"div",props:{class:"kb-top"},events:{},locked:!1,children:[{id:"pxu0ub6qxh",from:"",name:"span",props:{class:"kb-name"},events:{},locked:!1,children:{type:"JSExpression",value:"this.context.kb.name"},invisible:!1,directives:[]},{id:"pxdner9y4g",from:"",name:"span",props:{class:"kb-badge"},events:{},locked:!1,children:{type:"JSExpression",value:"this.context.kb.count + ' 篇'"},invisible:!1,directives:[]}],invisible:!1,directives:[]},{id:"pxir3piglm",from:"",name:"div",props:{class:"kb-desc"},events:{},locked:!1,children:{type:"JSExpression",value:"this.context.kb.description"},invisible:!1,directives:[]}],invisible:!1,directives:[{id:"dlv3o367i",name:"vFor",value:{type:"JSExpression",value:"this.knowledgeList"},iterator:{item:"kb",index:"index"}}]}],invisible:!1,directives:[]}],invisible:!1,directives:[{id:"d1z0av3b6",name:"vIf",value:{type:"JSExpression",value:"this.activeTab.value === 'knowledge'"}}]},{id:"px727t3tjo",from:"",name:"div",props:{class:"panel-section"},events:{},locked:!1,children:[{id:"pxv5urp2ej",from:"",name:"div",props:{class:"section-title"},events:{},locked:!1,children:"我的档案",invisible:!1,directives:[]},{id:"px5xwpc154",from:"",name:"div",props:{class:"profile-card"},events:{},locked:!1,children:[{id:"pxprkdm5d4",from:"",name:"div",props:{class:"profile-header"},events:{},locked:!1,children:[{id:"px2hhszeir",from:"",name:"div",props:{class:"profile-avatar"},events:{},locked:!1,children:{type:"JSExpression",value:"this.profile.name ? this.profile.name.slice(0, 1) : '学'"},invisible:!1,directives:[]},{id:"px0gwtggfc",from:"",name:"div",props:{class:"profile-info"},events:{},locked:!1,children:[{id:"px01c1nkuv",from:"",name:"div",props:{class:"profile-name"},events:{},locked:!1,children:{type:"JSExpression",value:"this.profile.name"},invisible:!1,directives:[]},{id:"px9zs4kv85",from:"",name:"div",props:{class:"profile-meta"},events:{},locked:!1,children:[{id:"pxdh72uwge",from:"",name:"span",props:{},events:{},locked:!1,children:{type:"JSExpression",value:"this.profile.major"},invisible:!1,directives:[]},{id:"px3u9leyc5",from:"",name:"span",props:{},events:{},locked:!1,children:" · ",invisible:!1,directives:[]},{id:"pxci5wwdnj",from:"",name:"span",props:{},events:{},locked:!1,children:{type:"JSExpression",value:"this.profile.grade"},invisible:!1,directives:[]}],invisible:!1,directives:[]}],invisible:!1,directives:[]}],invisible:!1,directives:[]},{id:"pxf5pzy0nf",from:"",name:"div",props:{class:"profile-section"},events:{},locked:!1,children:[{id:"pxm15ntfn5",from:"",name:"div",props:{class:"profile-label"},events:{},locked:!1,children:"现在想解决",invisible:!1,directives:[]},{id:"pxjy3zmi9k",from:"",name:"div",props:{class:"profile-value"},events:{},locked:!1,children:{type:"JSExpression",value:"this.profile.goal"},invisible:!1,directives:[]}],invisible:!1,directives:[]},{id:"pxqkgg18gf",from:"",name:"div",props:{class:"profile-section"},events:{},locked:!1,children:[{id:"pxrxdhxi50",from:"",name:"div",props:{class:"profile-label"},events:{},locked:!1,children:"六类相对分",invisible:!1,directives:[]},{id:"pxva5n2snx",from:"",name:"div",props:{class:"dim-list"},events:{},locked:!1,children:[{id:"pxufrg81t9",from:"",name:"div",props:{class:"dim-row"},events:{},locked:!1,children:[{id:"px37cji4kn",from:"",name:"span",props:{class:"dim-name"},events:{},locked:!1,children:{type:"JSExpression",value:"this.context.d.name"},invisible:!1,directives:[]},{id:"px5g9gohpj",from:"",name:"div",props:{class:"dim-track"},events:{},locked:!1,children:[{id:"pxj3lkg8c5",from:"",name:"div",props:{style:{type:"JSExpression",value:"'width:' + this.context.d.rel + '%'"},class:"dim-fill"},events:{},locked:!1,children:[],invisible:!1,directives:[]}],invisible:!1,directives:[]}],invisible:!1,directives:[{id:"djkzugbil",name:"vFor",value:{type:"JSExpression",value:"this.profile.dims"},iterator:{item:"d",index:"index"}}]}],invisible:!1,directives:[{id:"d8pbjso4u",name:"vIf",value:{type:"JSExpression",value:"this.profile.dims && this.profile.dims.length"}}]},{id:"px3ufjkivn",from:"",name:"div",props:{class:"dim-hint"},events:{},locked:!1,children:"还没做「认识自己」的 12 道题，做完这里会显示六类偏好。",invisible:!1,directives:[{id:"d5mlm2a9t",name:"vElse",value:!0}]}],invisible:!1,directives:[]},{id:"px6ube4bzk",from:"",name:"p",props:{class:"profile-note"},events:{},locked:!1,children:"相对分只表示你在这六类里更偏向哪边，不是测评结论，也不代表你适合或不适合什么。",invisible:!1,directives:[]}],invisible:!1,directives:[]}],invisible:!1,directives:[{id:"dtqh6jdxg",name:"vIf",value:{type:"JSExpression",value:"this.activeTab.value === 'profile'"}}]}],invisible:!1,directives:[]}],invisible:!1,directives:[]}],r=[{name:"references",type:"Array",default:{type:"JSExpression",value:"() => []"},required:!1},{name:"profile",type:"Object",default:{type:"JSExpression",value:`() => ({
  name: '李同学',
  major: '计算机应用技术',
  grade: '大一',
  goal: '还没定：专插本 / 就业',
  dims: []
})`},required:!1},{name:"knowledgeList",type:"Array",default:{type:"JSExpression",value:`() => [
  { id: 'A', name: 'A 专业与岗位', count: 8, description: '各专业对口岗位、能力项与本校去向' },
  { id: 'B', name: 'B 证书与考试', count: 6, description: '1+X、等级考试、专插本科目说明' },
  { id: 'C', name: 'C 岗位与能力', count: 9, description: '按岗位拆到能力项，可逐条对照' },
  { id: 'D', name: 'D 行业与就业数据', count: 7, description: '本校回收样本与招聘观察' },
  { id: 'E', name: 'E 求职技能', count: 7, description: '简历、面试、项目表达' }
]`},required:!1}],o=[],l={},p=[],d=[],c=[],f=!1,m="composition",v={handleTabChange:{type:"JSFunction",value:`(key) => {
  this.activeTab.value = key;
}`},handleCopy:{type:"JSFunction",value:`(item) => {
  try { this.$emit('copy', item); } catch (e) {}
}`}},x={},b={activeIndex:{type:"JSFunction",value:`() => {
  const i = this.tabs.value.findIndex((t) => t.key === this.activeTab.value);
  return i < 0 ? 0 : i;
}`}},h={},u={},k="1794455757499",y=[],g={},w=!0,S={id:e,css:n,name:i,refs:s,emits:a,nodes:t,props:r,slots:o,state:l,watch:p,expose:d,inject:c,locked:f,apiMode:m,methods:v,provide:x,computed:b,reactives:h,lifeCycles:u,__VERSION__:k,composables:y,dataSources:g,__VTJ_BLOCK__:w};export{k as __VERSION__,w as __VTJ_BLOCK__,m as apiMode,y as composables,b as computed,n as css,g as dataSources,S as default,a as emits,d as expose,e as id,c as inject,u as lifeCycles,f as locked,v as methods,i as name,t as nodes,r as props,x as provide,h as reactives,s as refs,o as slots,l as state,p as watch};
