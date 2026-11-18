var it=Object.defineProperty,lt=Object.defineProperties;var ct=Object.getOwnPropertyDescriptors;var $e=Object.getOwnPropertySymbols;var ut=Object.prototype.hasOwnProperty,dt=Object.prototype.propertyIsEnumerable;var Ee=(h,a,r)=>a in h?it(h,a,{enumerable:!0,configurable:!0,writable:!0,value:r}):h[a]=r,Ae=(h,a)=>{for(var r in a||(a={}))ut.call(a,r)&&Ee(h,r,a[r]);if($e)for(var r of $e(a))dt.call(a,r)&&Ee(h,r,a[r]);return h},je=(h,a)=>lt(h,ct(a));var H=(h,a,r)=>new Promise((I,w)=>{var k=f=>{try{E(r.next(f))}catch(S){w(S)}},C=f=>{try{E(r.throw(f))}catch(S){w(S)}},E=f=>f.done?I(f.value):Promise.resolve(f.value).then(k,C);E((r=r.apply(h,a)).next())});import{S as K}from"./site-data-CzIxNGf6.js";import pt from"./SessionList-CNwqZbNm.js";import vt from"./SessionMap-CARK7YdW.js";import ft from"./ChatPanel-BZNIg9e9.js";import mt from"./ReferencePanel-DXKqdzER.js";import{n as v,u as F}from"./ui-BbXpRxBo.js";import{b as ht}from"./files-C95VTZS4.js";import{d as gt,r as d,y as wt,v as yt,l as re,a2 as Me,c as ie,a as le,b as ce,P as Oe,W as ue,K as St,Q as bt,j as V,o as X}from"./vue-DTXRfEj7.js";import{a as xt}from"./@vtj-web-D5adfpP0.js";import"./@vtj-renderer-By2v7lzR.js";import"./@vtj-core-f2Ln2sv6.js";import"./@vtj-base-8DKQpqxD.js";import"./@vtj-utils-D-SJb8Nk.js";import"./axios-Cc-15rbk.js";import"./vue-router-BeIFttPJ.js";import"./@vtj-icons-DejnG_nr.js";import"./@element-plus-icons-vue-ZTieMt0i.js";import"./@vtj-ui-BjerlK8s.js";import"./element-plus-KkkoQDVB.js";import"./@vueuse-DQSGqEdm.js";import"./lodash-es-Gr5excUO.js";import"./shared-CKepYli9.js";import"./dayjs-Dcv6Rzp4.js";import"./vxe-BA1WqoSy.js";import"./echarts-Dxz1NdIO.js";import"./index-vPFcwCeU.js";import"./AttachTray-D0lYXe-P.js";import"./download-q5UDlbhq.js";import"./GrowBar-KrS9KOPV.js";import"./VoiceButton-BxynYjOW.js";import"./ArtifactList-DIfFJMU1.js";const Tt={class:"chat-main"},De="lushu.chat.cols",Pe="lushu.chat.sessions.v2",It="Not covered by the current materials. Groups A–E hold nothing on this, and I will not answer from impression. Try naming a specific major, job or policy — or look it up under “Knowledge base”. For registration or paperwork, ask your counsellor or the careers office.",kt=`这块我换个角度帮你梳理：先说能确定的——你的专业、年级和想解决的方向，这几点是清楚的。通用上看，可以先补一到两项核心技能，再按学期给自己排一个小目标；涉及学校具体规定的，以学校最新通知为准。你可以换成「软件技术专业能考哪些证书」或「帮我按学期排一份学习计划」，我按资料给你具体清单。`,Ct=gt({__name:"chat-workspace",setup(h){const a=d([]),r=d(!1),I=d(-1),w=d([]),k=V({get:()=>F.showSessions,set:e=>F.showSessions=e}),C=V({get:()=>F.showRefs,set:e=>F.showRefs=e}),E=(()=>{try{return JSON.parse(localStorage.getItem(De)||"{}")||{}}catch(e){return{}}})(),f=d(E.sessionW||216),S=d(E.refsW||332),de=()=>{try{localStorage.setItem(De,JSON.stringify({sessionW:f.value,refsW:S.value}))}catch(e){}};let $=null;const pe=e=>{if(!$)return;const t=e.clientX-$.x,s=$.w0+($.which==="sessions"?t:-t),n=Math.max(150,Math.min(460,Math.round(s)));$.which==="sessions"?f.value=n:S.value=n},q=()=>{$&&de(),$=null,window.removeEventListener("mousemove",pe),window.removeEventListener("mouseup",q),document.body.style.cursor="",document.body.style.userSelect=""},ve=(e,t)=>{t.preventDefault(),$={which:e,x:t.clientX,w0:e==="sessions"?f.value:S.value},window.addEventListener("mousemove",pe),window.addEventListener("mouseup",q),document.body.style.cursor="col-resize",document.body.style.userSelect="none"},fe=e=>{e==="sessions"?f.value=216:S.value=332,de()};wt(()=>q());const _e=e=>{const t=`《${e.title}》 ${e.group} · ${e.date}`;try{navigator.clipboard&&navigator.clipboard.writeText&&navigator.clipboard.writeText(t)}catch(s){}v("已复制："+e.title)},m=d((()=>{try{const e=JSON.parse(localStorage.getItem(Pe)||"[]");return Array.isArray(e)?e:[]}catch(e){return[]}})()),u=d(m.value[0]?m.value[0].id:""),A=d(!1),Y=d({cards:{},edges:{},groups:{}}),O=()=>{try{localStorage.setItem(Pe,JSON.stringify(m.value))}catch(e){}};yt(()=>H(null,null,function*(){if(!m.value.length)try{const e=yield fetch("/api/sessions");if(!e.ok)throw new Error("HTTP "+e.status);const s=((yield e.json()).sessions||[]).slice(0,20).map(n=>({id:n.id,title:n.title||"未命名会话",n:n.n,status:"done",statusText:"已归档",updatedAt:(n.updated_at||"").slice(5,16)}));s.length&&(m.value=s,u.value=s[0].id,O())}catch(e){}}));const D=()=>{const e=new Date;return`${String(e.getHours()).padStart(2,"0")}:${String(e.getMinutes()).padStart(2,"0")}`},W=e=>"lushu.chat.session."+e,P=e=>{try{return JSON.parse(localStorage.getItem(W(e))||"null")||{messages:[],clips:[],sessionId:""}}catch(t){return{messages:[],clips:[],sessionId:""}}},y=(e,t)=>String(e||"").replace(/\s+/g," ").slice(0,t),j=e=>(m.value.find(t=>t.id===e)||{}).title||"关联对话",Q=Me({}),Je=()=>H(null,null,function*(){const e=m.value.filter(t=>!(t.id===u.value?a.value:P(t.id).messages||[]).length&&!Q[t.id]);yield Promise.all(e.slice(0,40).map(t=>H(null,null,function*(){try{const s=yield fetch("/api/history?id="+encodeURIComponent(t.id));if(!s.ok)return;const i=((yield s.json()).messages||[]).filter(p=>p.role==="user"||p.role==="assistant");if(!i.length)return;const l=i.filter(p=>p.role==="user"),x=i.filter(p=>p.role==="assistant");Q[t.id]={firstUser:y(l[0]&&l[0].content,30),lastUser:y(l[l.length-1]&&l[l.length-1].content,30),answer:y(x[0]&&x[0].content,62),n:i.length}}catch(s){}})))});re(A,e=>{e&&Je()});const Ne=V(()=>m.value.map(e=>{const t=e.id===u.value?a.value:P(e.id).messages||[],s=t.length?null:Q[e.id],n=[...t].reverse().find(l=>l.role==="user"),i=[...t].reverse().find(l=>l.role==="assistant");return je(Ae({},e),{title:e.title&&e.title!=="新对话"?e.title:s&&s.firstUser||e.title,summary:(i?y(i.content,62):"")||(s?s.answer:""),nextStep:(n?y(n.content,30):"")||(s?s.lastUser:"")})})),Re=()=>{try{const e=JSON.parse(localStorage.getItem("lushu.profile.dims")||"[]");return Array.isArray(e)?e:[]}catch(e){return[]}},We=Me({name:K.emptyProfile.name,major:K.emptyProfile.major,grade:K.emptyProfile.grade,goal:K.emptyProfile.goal,dims:Re()}),ze=[{id:"zhuanchaben",keys:["专插本","升本","插本","升学"],en:"For a final-year vocational student: graduate on time, no disciplinary record; the exam is usually two general papers plus one subject paper, set by the provincial exam authority each year. Three things you can start now: keep maths and English going, hold your GPA in the top 40% of your major, and from the second half of year two practise against the target college’s subjects. Registration dates, colleges and quotas are not in our knowledge base, so I do not give them.",content:`按 A 组《高职学生升学与就业路径选择指南》：专插本面向应届高职毕业生，一般要求能如期毕业、在校期间无违纪记录；考试科目通常是 2 门公共课加 1 门专业基础课，具体科目由当年省考试院通知确定。

你现在大一、计算机应用技术，能提前动的有三件：高数和英语的底子别断；专业课绩点稳在专业前 40%；大二下开始按目标院校的考试科目刷题。

报名时间、招生院校和计划数以省考试院当年发布的招生工作通知为准；现在能先做的是把绩点、英语和目标方向的专业课稳住。`,sources:[{title:"《高职学生升学与就业路径选择指南》",group:"A 组 · 专业与岗位",date:"2025-03-10"},{title:"《专插本考试科目说明（校内整理）》",group:"B 组 · 证书与考试",date:"2025-02-28"}],footer:"以上政策信息来自《高职学生升学与就业路径选择指南》，生效日期 2025-03-10，请以官方最新通知为准。"},{id:"jobs",keys:["哪些岗位","什么岗位","就业","找工作","对口","能去"],en:"Four directions rank highest for this major: junior Java backend, web frontend, software testing and IT operations. The common bar is shipping one small project on your own, using Git, and being able to read an error message. Salary ranges are only given for software testing (9 samples) and IT operations (6 samples); the other two have fewer than five samples, so no range is given.",content:`按 C 组「计算机应用技术 · 对口岗位」，匹配度参考值靠前的有 4 个方向：Java 后端开发（初级）、Web 前端开发、软件测试、IT 运维。

这四个岗位的共同门槛是：能独立跑起来一个小项目、会用 Git、看得懂报错。学历要求基本是大专起，更看项目。

起薪这块，只有软件测试和 IT 运维有本校近两届的回收样本（9 条和 6 条）；起薪区间随城市、公司和个人项目差异较大，先按岗位要求补技能更实在；待遇以用人单位当年公告为准。`,sources:[{title:"《计算机应用技术专业对口岗位表》",group:"C 组 · 岗位与能力",date:"2025-03-08"},{title:"《2024 届毕业生就业质量回收样本》",group:"D 组 · 行业与就业数据",date:"2025-01-15"}],footer:""},{id:"year1",keys:["先准备","大一","该学什么","从哪开始"],en:"Two things only in year one: get one language to the point of writing create-read-update-delete, and keep your GPA up. Pick Java or frontend — not both. The goal is a small database-backed system you can explain line by line.",content:`大一只用干两件事，别贪多。

第一件，把一门语言学通到能写增删改查。计算机应用技术走 Java 或前端都行，选一个，别同时开两个。目标很具体：能自己写出一个带数据库的小系统，能讲清哪一行在干什么。

第二件，绩点别掉。专插本看绩点，就业看能不能过简历初筛，两头都用得上。

C 组里列了大一这一年的三个动作，你可以直接对着「路线图」勾：语言基础课、每周固定上机、一个能跑的小练习。`,sources:[{title:"《计算机应用技术专业对口岗位表》",group:"C 组 · 岗位与能力",date:"2025-03-08"},{title:"《高职学生成长路线图模板》",group:"A 组 · 专业与岗位",date:"2025-03-05"}],footer:""},{id:"resume",keys:["简历","实习","面试","项目经历"],en:"With no internship, fill the project section from course projects, competitions and self-built work. One action per sentence: “built a library admin page in Vue with full CRUD, code on GitHub” beats “familiar with frontend”. Prepare three answers: why this direction, a bug you hit and how you solved it, what you are learning now.",content:`按 E 组《求职简历撰写与面试表达》：没有实习经历时，项目区用「课程项目 + 竞赛 + 自己练的」三块填，不要空着。

写法上一句一个动作。写「用 Vue 做了个图书管理页面，能增删改查，代码在 GitHub」比写「熟悉前端」有用得多 —— 前者能被追问，后者只能被跳过。

面试最常问的三个问题也在 E 组里：为什么选这个方向、遇到过什么坑怎么解决的、最近在学什么。这三个各准备两分钟，比背八股有效。`,sources:[{title:"《求职简历撰写与面试表达》",group:"E 组 · 求职技能",date:"2025-03-06"}],footer:""}],Be={zhuanchaben:[{name:"专插本准备清单.md",ext:"md",items:12,content:`# 专插本准备清单（大一 → 大二下）

> 依据：《高职学生升学与就业路径选择指南》2025-03-10；《专插本考试科目说明（校内整理）》2025-02-28
> 时效提示：报名时间、招生院校、计划数以省考试院当年通知为准。

## 现在能动的三件
- [ ] 高数、英语不断线：每周各 3 次，每次 40 分钟
- [ ] 专业课绩点稳在专业前 40%
- [ ] 大二下开始按目标院校的考试科目刷题

## 报名条件（指南口径）
- 应届高职毕业生
- 能如期毕业
- 在校期间无违纪记录

## 考试科目
- 2 门公共课 + 1 门专业基础课
- 具体科目由当年省考试院通知确定
`},{name:"升学就业路径对照.csv",ext:"csv",items:4,content:`路径,适合谁,关键门槛,资料覆盖情况,下一步
专插本,想继续读本科的应届高职毕业生,如期毕业 + 无违纪 + 2 门公共课 1 门专业基础课,指南可参考；报名时间与院校计划以当年官方通知为准,按目标院校科目刷题
直接就业,想尽快上岗的,能独立跑起一个小项目 + 会用 Git + 看得懂报错,岗位表已覆盖；两个方向薪资样本不足,先做一个能讲清的项目
考编（事业单位）,想进体制内的,通用参考,报名条件与岗位目录以当年官方公告为准,先按岗位方向补通用能力
`}],jobs:[{name:"计算机应用技术-对口岗位.csv",ext:"csv",items:5,content:`方向,匹配度参考,学历门槛,共同要求,薪资口径
Java 后端开发（初级）,靠前,大专起,能独立跑起小项目 / 会用 Git / 看得懂报错,样本不足 5 条，不给区间
Web 前端开发,靠前,大专起,同上,样本不足 5 条，不给区间
软件测试,靠前,大专起,同上,本校近两届 9 条回收样本
IT 运维,靠前,大专起,同上,本校近两届 6 条回收样本
`},{name:"岗位对照说明.md",ext:"md",items:14,content:`# 岗位对照说明

来源：《计算机应用技术专业对口岗位表》2025-03-08（C 组）；《2024 届毕业生就业质量回收样本》2025-01-15（D 组）。

## 为什么只有两行写了薪资口径
软件测试有 9 条样本、IT 运维有 6 条样本；Java 后端与 Web 前端都不足 5 条。
样本不到 5 条时给区间，看着像真的，其实是编的 —— 所以这两行只写「不给区间」。

## 四个方向的共同门槛
- 能独立跑起来一个小项目
- 会用 Git
- 看得懂报错

学历要求基本是大专起，更看项目。
`}],year1:[{name:"大一行动清单.md",ext:"md",items:10,content:`# 大一行动清单

> 来源：《高职学生成长路线图模板》2025-03-05（A 组）；《计算机应用技术专业对口岗位表》2025-03-08（C 组）

## 只做两件
- [ ] 把一门语言学通到能写增删改查（Java 或前端，选一个）
- [ ] 绩点别掉

## C 组里的三个动作
- [ ] 语言基础课
- [ ] 每周固定上机
- [ ] 一个能跑的小练习

## 验收标准
能自己写出一个带数据库的小系统，能讲清哪一行在干什么。
`}],resume:[{name:"简历检查表.md",ext:"md",items:11,content:`# 简历检查表

> 来源：《求职简历撰写与面试表达》2025-03-06（E 组）

## 项目区（没有实习经历时）
- [ ] 课程项目
- [ ] 竞赛
- [ ] 自己练的

## 写法
- [ ] 一句一个动作
- [ ] 能被追问（做过什么、怎么做的、代码在哪）
- [ ] 不写「熟悉 XX」这类只能被跳过的句子

## 面试三问，各准备两分钟
- [ ] 为什么选这个方向
- [ ] 遇到过什么坑，怎么解决的
- [ ] 最近在学什么
`}]},Z=()=>{const e=new Date,t=s=>s<10?"0"+s:""+s;return t(e.getMonth()+1)+"-"+t(e.getDate())+" "+t(e.getHours())+":"+t(e.getMinutes())},me=e=>{try{return new Blob([e]).size}catch(t){return String(e).length*3}};let _=[];const J=()=>{_.forEach(e=>clearTimeout(e)),_=[]},he=e=>{e.progress=Math.min(100,e.progress+11),e.progress<100?_.push(setTimeout(()=>he(e),110)):(e.progress=100,e.status="done")},Ge=(e,t)=>{const s=Be[t];!s||!s.length||_.push(setTimeout(()=>{e.artifacts=s.map((n,i)=>({id:e.id+"-a"+i,name:n.name,ext:n.ext,items:n.items,content:`> 离线示例产物，非知识库结论；依据与日期仅为示例文本。

`+n.content,size:me(n.content),status:"generating",progress:0,time:Z()})),e.artifacts.forEach(n=>he(n)),ht(e.artifacts)},480))},N=d(""),M=d(null),R=d(""),b=d(""),ge=()=>{a.value.forEach(e=>{e._dim=!1,e._branchOrigin=!1})},Ue=e=>{if(!e.serverId){v("离线演示消息没有存到服务端，连上智能体后再分支");return}const t=B();ge(),M.value=e.serverId,R.value=String(e.content||"").replace(/\s+/g," ").slice(0,18),b.value=e.id;const s=a.value.indexOf(e);a.value.forEach((n,i)=>{i>s&&(n._dim=!0)}),e._branchOrigin=!0,se(t),ne(),v("已从这轮开分支：接下来的对话不带后面的旧内容")},Le=()=>{const e=B();M.value=null,R.value="",b.value="",ge(),se(e),ne()},He=e=>{const t=!e.muted,s=B();fetch("/api/message/mute",{method:"POST",headers:{"Content-Type":"application/json"},body:JSON.stringify({session_id:N.value,message_id:e.serverId,muted:t})}).then(n=>n.json()).then(()=>{e.muted=t,se(s),ne(),v(t?"已剪除：这轮不再带给 AI":"已恢复：这轮重新带入")}).catch(()=>v("智能体服务没连上，稍后再试"))},ee=d(null),te=d(""),g=d([]),z=e=>{if(e)try{localStorage.setItem(W(e),JSON.stringify({messages:a.value,clips:g.value,sessionId:N.value}))}catch(t){}};re(a,()=>z(u.value),{deep:!0}),re(g,()=>z(u.value),{deep:!0});const we=e=>{a.value=e.messages||[],g.value=e.clips||[],N.value=e.sessionId||"",M.value=null,R.value="",b.value="",te.value="",w.value=[],r.value=!1,I.value=-1},ye=e=>{if(!e||e===u.value)return;if(r.value){v("这轮还在回答，等它说完再切换会话");return}z(u.value);const t=P(e);u.value=e,J(),we(t),v("已切到「"+j(e)+"」"+((t.messages||[]).length?"":"（暂无历史消息）"))},Se=e=>{if(r.value)return v("这轮还在回答，等它说完再新建会话"),null;const t="ss-"+Date.now()+"-"+Math.random().toString(36).slice(2,6),s=e&&e.text?[{id:"c-"+Date.now()+"-pipe",text:y(e.text,260),source:"来自「"+(e.fromTitle||"关联对话")+"」的对话摘录",date:"",wired:!1}]:[];z(u.value),m.value.unshift({id:t,title:e&&e.title||"新对话",status:"active",statusText:"进行中",updatedAt:D()});try{localStorage.setItem(W(t),JSON.stringify({messages:[],clips:s,sessionId:""}))}catch(n){}return u.value=t,J(),we({messages:[],clips:s,sessionId:""}),O(),t},Ke=e=>ye(e&&e.id),Fe=()=>{Se({})&&v("已新建会话")},Ve=e=>{ye(e),r.value||(A.value=!1)},Xe=e=>{Se({text:e&&e.text,fromTitle:e&&e.fromId?j(e.fromId):""})&&(A.value=!1,v(e&&e.fromId?"新对话已带上来源摘录：在引用卡里点「接入下一问」才会带入":"已新建会话"))},be=({fromId:e,toId:t,text:s,fromTitle:n},i)=>{const l={id:"c-"+Date.now()+"-"+Math.random().toString(36).slice(2,5),text:y(s,260),source:"管道推送 · 来自「"+(n||j(e))+"」",date:"",wired:!1};if(t===u.value)g.value.push(l);else{const p=P(t);p.clips=(p.clips||[]).concat(l);try{localStorage.setItem(W(t),JSON.stringify(p))}catch(Te){}}const x=m.value.find(p=>p.id===t);x&&(x.updatedAt=D(),O()),i||v("已推送给「"+j(t)+"」：引用卡默认不接入")},qe=e=>{const t=e===u.value?a.value:P(e).messages||[],s=[...t].reverse().find(i=>i.role==="assistant"),n=[...t].reverse().find(i=>i.role==="user");return`【来自「${j(e)}」的更新 · ${D()}】
`+(s?`回答摘录：${y(s.content,70)}
`:"")+(n?`最近一问：${y(n.content,30)}
`:"")+"（对话摘录，非学校资料）"},Ye=()=>{const e=Y.value&&Y.value.edges||{},t=u.value;Object.keys(e).forEach(s=>{const n=e[s];!n||!n.autoSync||n.from!==t||n.to===t||be({fromId:t,toId:n.to,text:qe(t),fromTitle:j(t)},!0)})},B=()=>{const e=a.value.filter(n=>n.role==="user"),t=b.value?e.findIndex(n=>n.id===b.value):-1;return(t>=0?e.slice(0,t+1):e).filter(n=>!n.muted).length},Qe=V(()=>{const e=a.value.filter(n=>n.role==="user"),t=b.value?e.findIndex(n=>n.id===b.value):-1;return(t>=0?e.slice(0,t+1):e).map(n=>({id:n.id,text:String(n.content||"").replace(/\s+/g," ").slice(0,26),excluded:!!n.muted}))}),se=e=>{const t=B()-e;te.value=t===0?"":t>0?`+${t} 轮`:`−${Math.abs(t)} 轮`},ne=()=>{a.value.forEach(e=>{e.role==="assistant"&&e.real&&(e._stale=!0)})},Ze=e=>{const t=a.value.indexOf(e);if(t<0)return;const s=[...a.value.slice(0,t)].reverse().find(n=>n.role==="user");s&&(v("用同一句话再问一次，对比上下文改动后的回答"),xe(String(s.content||""),[],{skipClips:!0}))},et=({text:e})=>{var s,n;const t=String(e||"").replace(/\s+/g," ").slice(0,40);(n=(s=ee.value)==null?void 0:s.setInput)==null||n.call(s,`关于回答里这句「${t}」，我还想问：`),v("已把选中的段落放进输入框，改好再发")},tt=({text:e,msg:t})=>{const s=t&&t.sources&&t.sources[0]||null;g.value.push({id:"c-"+Date.now()+"-"+g.value.length,text:String(e).replace(/\s+/g," ").slice(0,120),source:s?s.title:"上一轮回答",date:s&&s.date||"",wired:!1}),v("已摘成引用卡：来源已挂，默认不接入")},st=e=>{const t=g.value.find(s=>s.id===e.id);t&&(t.wired=!t.wired)},nt=e=>{g.value=g.value.filter(t=>t.id!==e.id)},ot=e=>{var t,s;(s=(t=ee.value)==null?void 0:t.setInput)==null||s.call(t,`关于「${String(e.text).slice(0,40)}」，我还想问：`)},xe=(e,t,s)=>{const n=String(e||"").trim();if(!n)return;J();const i=m.value.find(o=>o.id===u.value);i&&((!i.title||i.title==="新对话")&&(i.title=y(n,18)),i.status="active",i.statusText="进行中",i.updatedAt=D(),O());const l=Array.isArray(t)?t:[],x=s&&s.skipClips?[]:g.value.filter(o=>o.wired),p=x.length?`

〔上一轮摘引·学生摘录，非学校资料〕
`+x.map((o,T)=>`${T+1}. ${o.text}`).join(`
`):"",Te=n+p;x.length&&g.value.forEach(o=>o.wired=!1),a.value.push({id:`u-${Date.now()}`,role:"user",content:n,attachments:l}),r.value=!0,I.value=0,[1,2,3].forEach((o,T)=>{_.push(setTimeout(()=>{r.value&&(I.value=o)},900*(T+1)))});const Ie=()=>{J(),r.value=!1,I.value=-1};fetch("/api/chat",{method:"POST",headers:{"Content-Type":"application/json"},body:JSON.stringify({message:Te,session_id:N.value||void 0,parent_id:M.value||void 0,attachments:l.filter(o=>o.text).map(o=>({name:o.name,ok:!0,text:o.text,kind:o.ext})).slice(0,3)})}).then(o=>{if(!o.ok)throw new Error("http "+o.status);return o.json()}).then(o=>{if(!o||!o.answer)throw new Error("no answer");Ie(),o.session_id&&(N.value=o.session_id);const T=[...a.value].reverse().find(c=>c.role==="user");T&&o.turn_id&&(T.serverId=o.turn_id),M.value&&(M.value=null,R.value="",b.value="");const U=(o.steps||[]).map(c=>(c.no?`${c.no}. `:"")+c.text).slice(0,6).join(" → "),L=o.web_note||"",ke=(o.sources||[]).map(c=>({title:`《${c.file||"学校资料"}》`,group:o.group||"学校资料",date:c.effective_from||""})),Ce=o.answer+(L?`

${L}`:""),rt={id:`a-${Date.now()}`,role:"assistant",real:!0,content:o.answer,sources:ke,footer:`${L?L+"　":""}${U?"链路："+U:""}`.trim(),attachmentsEcho:l,artifacts:[{id:`a-${Date.now()}-a0`,name:`路书回答-${n.length>14?n.slice(0,14):n}.md`,ext:"md",items:o.answer.split(`
`).filter(c=>c&&c.trim()).length,content:Ce,size:me(Ce),status:"done",progress:100,time:Z()}]};a.value.push(rt);const oe=m.value.find(c=>c.id===u.value);oe&&(oe.statusText="已完成",oe.updatedAt=D(),O()),Ye(),w.value=ke.map((c,ae)=>({id:`r${ae}`,title:c.title,group:c.group,date:c.date,excerpt:`本地智能体服务 · ${o.agent_name||o.agent||""}${o.verdict?" · "+o.verdict:""}${o.coverage?" · "+o.coverage:""}`})),l.length&&(w.value=w.value.concat(l.map((c,ae)=>({id:`att${ae}`,title:c.name,group:"你的附件",date:Z().slice(0,5),excerpt:"仅作补充材料，不作为回答出处 —— 出处仍然只认学校知识库与联网来源。",mine:!0}))))}).catch(()=>{const o=ze.find(G=>G.keys.some(U=>n.indexOf(U)>-1));if(Ie(),!o){const G={id:`a-${Date.now()}`,role:"assistant",miss:!0,content:kt,enSummary:It,sources:[]};a.value.push(G),w.value=[];return}const T={id:`a-${Date.now()}`,role:"assistant",demo:!0,content:`【离线示例 · 非知识库结论】

`+o.content,enSummary:o.en,sources:[],footer:"当前未连接智能体，以上为离线示例文本，不带出处、不作为正式回答；连上服务后请重新提问。",attachmentsEcho:l,hitGroups:[]};a.value.push(T),Ge(T,o.id),w.value=[]})},at=()=>{J(),r.value=!1,I.value=-1,a.value.forEach(e=>{e.typing&&e._full&&(e.content=e._full,e.typing=!1),(e.artifacts||[]).forEach(t=>{t.status==="generating"&&(t.progress=100,t.status="done")})})};return(e,t)=>(X(),ie("div",{class:bt(["chat-page",{"hide-sessions":!k.value,"hide-refs":!C.value}])},[le("div",{class:"session-col",style:Oe({width:(k.value?f.value:0)+"px"})},[ce(pt,{sessions:m.value,"active-id":u.value,onSelect:Ke,onCreate:Fe,onOpenMap:t[0]||(t[0]=s=>A.value=!0)},null,8,["sessions","active-id"])],4),k.value?(X(),ie("div",{key:0,class:"splitter",title:"拖动调宽 · 双击复位",onMousedown:t[1]||(t[1]=s=>ve("sessions",s)),onDblclick:t[2]||(t[2]=s=>fe("sessions"))},null,32)):ue("",!0),le("div",Tt,[ce(ft,{ref_key:"chatPanelRef",ref:ee,messages:a.value,streaming:r.value,"tool-step":I.value,"show-sessions":k.value,"show-refs":C.value,"branch-origin":R.value,"branch-from-id":b.value,"context-preview":Qe.value,"context-diff":te.value,clips:g.value,onSend:xe,onStop:at,onToggleSessions:t[3]||(t[3]=s=>k.value=!k.value),onToggleRefs:t[4]||(t[4]=s=>C.value=!C.value),onBranch:Ue,onMute:He,onBranchCancel:Le,onAskSelection:et,onAddClip:tt,onClipToggle:st,onClipToInput:ot,onClipRemove:nt,onRegenerate:Ze},null,8,["messages","streaming","tool-step","show-sessions","show-refs","branch-origin","branch-from-id","context-preview","context-diff","clips"])]),C.value?(X(),ie("div",{key:1,class:"splitter",title:"拖动调宽 · 双击复位",onMousedown:t[5]||(t[5]=s=>ve("refs",s)),onDblclick:t[6]||(t[6]=s=>fe("refs"))},null,32)):ue("",!0),le("aside",{class:"ref-col",style:Oe({width:(C.value?S.value:0)+"px"})},[ce(mt,{references:w.value,profile:We,onCopy:_e},null,8,["references","profile"])],4),A.value?(X(),St(vt,{key:2,sessions:Ne.value,"active-id":u.value,onClose:t[7]||(t[7]=s=>A.value=!1),onSelect:Ve,onCreate:Xe,onPush:be,onState:t[8]||(t[8]=s=>Y.value=s)},null,8,["sessions","active-id"])):ue("",!0)],2))}}),is=xt(Ct,[["__scopeId","data-v-4aab5b58"]]);export{is as default};
