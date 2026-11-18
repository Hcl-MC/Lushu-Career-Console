const n="er0d043h",e=`/* ==== 动效基线（由 patch/m7_global_css.py 同步，勿手改） ==== */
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

.login-page {
    min-height: 100vh;
    display: flex;
    align-items: center;
    justify-content: center;
    background: #f5f7fa;
    font-family: 'PingFang SC', 'Microsoft YaHei', sans-serif;
  }
  .login-bg {
    width: 100%;
    max-width: 960px;
    padding: 24px;
    box-sizing: border-box;
  }
  .login-container {
    display: flex;
    background: #fff;
    border-radius: 16px;
    box-shadow: 0 20px 50px rgba(15, 23, 42, 0.09);
    overflow: hidden;
  }
  .brand-panel {
    flex: 0 0 46%;
    padding: 48px 36px;
    background: linear-gradient(160deg, #1e3a8a 0%, #2f6bff 100%);
    color: #fff;
    display: flex;
    flex-direction: column;
  }
  .brand-logo {
    display: flex;
    align-items: center;
    gap: 10px;
    margin-bottom: 20px;
  }
  .logo-icon {
    font-size: 30px;
  }
  .brand-name {
    font-size: 26px;
    font-weight: 700;
    letter-spacing: 1px;
  }
  .brand-slogan {
    font-size: 16px;
    opacity: 0.9;
    margin-bottom: 16px;
  }
  .brand-desc {
    font-size: 13px;
    line-height: 1.7;
    opacity: 0.75;
    margin-bottom: 28px;
  }
  .brand-features {
    display: flex;
    flex-direction: column;
    gap: 12px;
  }
  .feature-item {
    display: flex;
    align-items: center;
    gap: 8px;
    font-size: 13px;
    opacity: 0.85;
  }
  .feature-dot {
    width: 6px;
    height: 6px;
    border-radius: 50%;
    background: #8ab4ff;
    flex-shrink: 0;
  }
  .form-panel {
    flex: 1;
    padding: 48px 40px;
    display: flex;
    flex-direction: column;
    justify-content: center;
  }
  .form-header {
    margin-bottom: 28px;
  }
  .form-title {
    font-size: 24px;
    font-weight: 700;
    color: #1f2937;
    margin-bottom: 8px;
  }
  .form-subtitle {
    font-size: 13px;
    color: #6b7280;
  }
  .form-role {
    display: flex;
    background: #f3f4f6;
    border-radius: 8px;
    padding: 4px;
    margin-bottom: 22px;
  }
  .role-btn {
    flex: 1;
    padding: 9px 0;
    border: none;
    border-radius: 6px;
    background: transparent;
    font-size: 13px;
    color: #6b7280;
    cursor: pointer;
    transition: all 0.2s ease;
  }
  .role-btn.active {
    background: #fff;
    color: #2f6bff;
    font-weight: 600;
    box-shadow: 0 1px 4px rgba(0, 0, 0, 0.08);
  }
  .form-field {
    margin-bottom: 18px;
  }
  .field-label {
    display: block;
    font-size: 13px;
    color: #374151;
    margin-bottom: 7px;
    font-weight: 500;
  }
  .field-input {
    width: 100%;
    height: 42px;
    padding: 0 14px;
    border: 1px solid #e5e7eb;
    border-radius: 8px;
    font-size: 14px;
    color: #1f2937;
    outline: none;
    box-sizing: border-box;
    transition:
      border-color 0.2s ease,
      box-shadow 0.2s ease;
  }
  .field-input:focus {
    border-color: #2f6bff;
    box-shadow: 0 0 0 3px rgba(47, 107, 255, 0.1);
  }
  .field-input::placeholder {
    color: #9ca3af;
  }
  .form-remember {
    margin-bottom: 18px;
  }
  .remember-label {
    display: flex;
    align-items: center;
    gap: 7px;
    font-size: 13px;
    color: #6b7280;
    cursor: pointer;
  }
  .remember-checkbox {
    width: 15px;
    height: 15px;
    accent-color: #2f6bff;
    cursor: pointer;
  }
  .form-error {
    padding: 8px 12px;
    border-radius: 6px;
    background: #fef2f2;
    color: #dc2626;
    font-size: 12px;
    margin-bottom: 14px;
  }
  .login-btn {
    width: 100%;
    height: 44px;
    border: none;
    border-radius: 8px;
    background: #2f6bff;
    color: #fff;
    font-size: 15px;
    font-weight: 600;
    cursor: pointer;
    letter-spacing: 2px;
    transition: background 0.2s ease;
  }
  .login-btn:hover {
    background: #1e56d6;
  }
  .login-btn:disabled {
    background: #a5b9e8;
    cursor: not-allowed;
  }
  .form-footer {
    margin-top: 18px;
    text-align: center;
    font-size: 11px;
    color: #9ca3af;
  }`,s="Login",i={loading:{type:"JSExpression",value:"false"},roleOptions:{type:"JSExpression",value:`[
  { value: 'student', label: '学生' },
  { value: 'teacher', label: '教师 / 管理员' }
]`}},r=[],a=[{id:"sxpr0d0lvi",from:"",name:"div",props:{class:"login-page"},events:{},locked:!1,children:[{id:"sxqr0d0lvi",from:"",name:"div",props:{class:"login-bg"},events:{},locked:!1,children:[{id:"sxrr0d0lvi",from:"",name:"div",props:{class:"login-container"},events:{},locked:!1,children:[{id:"syfr0d0m02",from:"",name:"div",props:{class:"brand-panel"},events:{},locked:!1,children:[{id:"sygr0d0m02",from:"",name:"div",props:{class:"brand-logo"},events:{},locked:!1,children:[{id:"syhr0d0m02",from:"",name:"span",props:{class:"logo-icon"},events:{},locked:!1,children:"🧭",invisible:!1,directives:[]},{id:"syir0d0m02",from:"",name:"span",props:{class:"brand-name"},events:{},locked:!1,children:"路书",invisible:!1,directives:[]}],invisible:!1,directives:[]},{id:"syjr0d0m02",from:"",name:"div",props:{class:"brand-slogan"},events:{},locked:!1,children:"AI 职业规划智能体",invisible:!1,directives:[]},{id:"sykr0d0m02",from:"",name:"div",props:{class:"brand-desc"},events:{},locked:!1,children:"面向高职学生自己的职业规划工作台：认识自己、看清路、把目标拆到学期。",invisible:!1,directives:[]},{id:"sylr0d0m02",from:"",name:"div",props:{class:"brand-features"},events:{},locked:!1,children:[{id:"symr0d0m02",from:"",name:"div",props:{class:"feature-item"},events:{},locked:!1,children:[{id:"synr0d0m02",from:"",name:"span",props:{class:"feature-dot"},events:{},locked:!1,children:[],invisible:!1,directives:[]},{id:"syor0d0m02",from:"",name:"span",props:{},events:{},locked:!1,children:"只答知识库里有的 · 带来源",invisible:!1,directives:[]}],invisible:!1,directives:[]},{id:"sypr0d0m02",from:"",name:"div",props:{class:"feature-item"},events:{},locked:!1,children:[{id:"syqr0d0m02",from:"",name:"span",props:{class:"feature-dot"},events:{},locked:!1,children:[],invisible:!1,directives:[]},{id:"syrr0d0m02",from:"",name:"span",props:{},events:{},locked:!1,children:"本校回收样本 · 标样本量",invisible:!1,directives:[]}],invisible:!1,directives:[]},{id:"sysr0d0m02",from:"",name:"div",props:{class:"feature-item"},events:{},locked:!1,children:[{id:"sytr0d0m02",from:"",name:"span",props:{class:"feature-dot"},events:{},locked:!1,children:[],invisible:!1,directives:[]},{id:"syur0d0m02",from:"",name:"span",props:{},events:{},locked:!1,children:"按学期拆的路线图",invisible:!1,directives:[]}],invisible:!1,directives:[]}],invisible:!1,directives:[]}],invisible:!1,directives:[]},{id:"sxsr0d0lvi",from:"",name:"div",props:{class:"form-panel"},events:{},locked:!1,children:[{id:"sxtr0d0lvi",from:"",name:"div",props:{class:"form-header"},events:{},locked:!1,children:[{id:"sxur0d0lvi",from:"",name:"div",props:{class:"form-title"},events:{},locked:!1,children:"登录路书",invisible:!1,directives:[]},{id:"sxvr0d0lvi",from:"",name:"div",props:{class:"form-subtitle"},events:{},locked:!1,children:"用学号登录。这是给你自己用的，不是教师后台。",invisible:!1,directives:[]}],invisible:!1,directives:[]},{id:"sxwr0d0lvi",from:"",name:"div",props:{class:"form-body"},events:{},locked:!1,children:[{id:"sxxr0d0lvi",from:"",name:"div",props:{class:"form-role"},events:{},locked:!1,children:[{id:"sxyr0d0lvj",from:"",name:"button",props:{key:{type:"JSExpression",value:"this.context.role.value"},type:"button",class:{type:"JSExpression",value:`Object.assign(
  { 'role-btn': true },
  { active: this.state.role === this.context.role.value }
)`}},events:{click:{name:"click",handler:{type:"JSFunction",value:"() => (this.state.role = this.context.role.value)"},modifiers:{}}},locked:!1,children:{type:"JSExpression",value:"this.context.role.label"},invisible:!1,directives:[{id:"syvr0d0m03",name:"vFor",value:{type:"JSExpression",value:"this.roleOptions.value"},iterator:{item:"role",index:"index"}}]}],invisible:!1,directives:[]},{id:"sxzr0d0lvj",from:"",name:"div",props:{class:"form-field"},events:{},locked:!1,children:[{id:"sy0r0d0lvj",from:"",name:"label",props:{class:"field-label"},events:{},locked:!1,children:"账号",invisible:!1,directives:[]},{id:"sy1r0d0lvj",from:"",name:"input",props:{type:"text",class:"field-input",placeholder:"请输入学号 / 工号"},events:{keyup:{name:"keyup",handler:{type:"JSFunction",value:"this.handleLogin"},modifiers:{enter:!0}}},locked:!1,children:[],invisible:!1,directives:[{id:"sywr0d0m03",name:"vModel",value:{type:"JSExpression",value:"this.state.username"}}]}],invisible:!1,directives:[]},{id:"sy2r0d0lvj",from:"",name:"div",props:{class:"form-field"},events:{},locked:!1,children:[{id:"sy3r0d0lvj",from:"",name:"label",props:{class:"field-label"},events:{},locked:!1,children:"密码",invisible:!1,directives:[]},{id:"sy4r0d0lvj",from:"",name:"input",props:{type:"password",class:"field-input",placeholder:"请输入密码"},events:{keyup:{name:"keyup",handler:{type:"JSFunction",value:"this.handleLogin"},modifiers:{enter:!0}}},locked:!1,children:[],invisible:!1,directives:[{id:"syxr0d0m03",name:"vModel",value:{type:"JSExpression",value:"this.state.password"}}]}],invisible:!1,directives:[]},{id:"sy5r0d0lvj",from:"",name:"div",props:{class:"form-remember"},events:{},locked:!1,children:[{id:"sy6r0d0lvj",from:"",name:"label",props:{class:"remember-label"},events:{},locked:!1,children:[{id:"sy7r0d0lvj",from:"",name:"input",props:{type:"checkbox",class:"remember-checkbox"},events:{},locked:!1,children:[],invisible:!1,directives:[{id:"syyr0d0m03",name:"vModel",value:{type:"JSExpression",value:"this.state.remember"}}]},{id:"sy8r0d0lvj",from:"",name:"span",props:{},events:{},locked:!1,children:"记住登录状态",invisible:!1,directives:[]}],invisible:!1,directives:[]}],invisible:!1,directives:[]},{id:"sy9r0d0lvj",from:"",name:"div",props:{class:"form-error"},events:{},locked:!1,children:{type:"JSExpression",value:"this.state.errorMsg"},invisible:!1,directives:[{id:"syzr0d0m03",name:"vIf",value:{type:"JSExpression",value:"this.state.errorMsg"}}]},{id:"syar0d0lvj",from:"",name:"button",props:{type:"button",class:"login-btn",disabled:{type:"JSExpression",value:"this.loading.value"}},events:{click:{name:"click",handler:{type:"JSFunction",value:"this.handleLogin"},modifiers:{}}},locked:!1,children:[{id:"sybr0d0lvj",from:"",name:"span",props:{},events:{},locked:!1,children:"登 录",invisible:!1,directives:[{id:"sz0r0d0m03",name:"vIf",value:{type:"JSExpression",value:"!this.loading.value"}}]},{id:"sycr0d0lvj",from:"",name:"span",props:{},events:{},locked:!1,children:"登录中…",invisible:!1,directives:[{id:"sz1r0d0m03",name:"vElse",value:!0}]}],invisible:!1,directives:[]},{id:"sydr0d0lvj",from:"",name:"div",props:{class:"form-footer"},events:{},locked:!1,children:[{id:"syer0d0lvj",from:"",name:"span",props:{},events:{},locked:!1,children:"演示环境：学生账号直接进；教师账号在「教师入口」里看链路。",invisible:!1,directives:[]}],invisible:!1,directives:[]}],invisible:!1,directives:[]}],invisible:!1,directives:[]}],invisible:!1,directives:[]}],invisible:!1,directives:[]}],invisible:!1,directives:[]}],o=[],t=[],l={role:{type:"JSExpression",value:"'student'"},errorMsg:{type:"JSExpression",value:"''"},password:{type:"JSExpression",value:"''"},remember:{type:"JSExpression",value:"true"},username:{type:"JSExpression",value:"''"}},d=[],f=[],c=[],p=!1,m="composition",v={handleLogin:{type:"JSFunction",value:`() => {
  if (!this.state.username.trim()) {
    this.state.errorMsg = '请输入账号';
    return;
  }
  if (!this.state.password.trim()) {
    this.state.errorMsg = '请输入密码';
    return;
  }
  this.state.errorMsg = '';
  this.loading.value = true;
  setTimeout(() => {
    this.loading.value = false;
    if (this.state.role === 'teacher') {
      this.$router.push('/page/kb-manage');
    } else {
      this.$router.push('/page/chat-workspace');
    }
  }, 800);
}`}},b={},x={},u={},h={},g="1794455786678",y=[],k={},w=!0,S={id:n,css:e,name:s,refs:i,emits:r,nodes:a,props:o,slots:t,state:l,watch:d,expose:f,inject:c,locked:p,apiMode:m,methods:v,provide:b,computed:x,reactives:u,lifeCycles:h,__VERSION__:g,composables:y,dataSources:k,__VTJ_BLOCK__:w};export{g as __VERSION__,w as __VTJ_BLOCK__,m as apiMode,y as composables,x as computed,e as css,k as dataSources,S as default,r as emits,f as expose,n as id,c as inject,h as lifeCycles,p as locked,v as methods,s as name,a as nodes,o as props,b as provide,u as reactives,i as refs,t as slots,l as state,d as watch};
