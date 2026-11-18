var ot=Object.defineProperty,at=Object.defineProperties;var rt=Object.getOwnPropertyDescriptors;var Ie=Object.getOwnPropertySymbols;var it=Object.prototype.hasOwnProperty,lt=Object.prototype.propertyIsEnumerable;var Ce=(p,a,r)=>a in p?ot(p,a,{enumerable:!0,configurable:!0,writable:!0,value:r}):p[a]=r,ke=(p,a)=>{for(var r in a||(a={}))it.call(a,r)&&Ce(p,r,a[r]);if(Ie)for(var r of Ie(a))lt.call(a,r)&&Ce(p,r,a[r]);return p},$e=(p,a)=>at(p,rt(a));var Ee=(p,a,r)=>new Promise((b,h)=>{var x=v=>{try{$(r.next(v))}catch(g){h(g)}},T=v=>{try{$(r.throw(v))}catch(g){h(g)}},$=v=>v.done?b(v.value):Promise.resolve(v.value).then(x,T);$((r=r.apply(p,a)).next())});import{S as K}from"./site-data-CzIxNGf6.js";import ct from"./SessionList-2tGe16gs.js";import ut from"./SessionMap-D4mybSHk.js";import dt from"./ChatPanel-nlzJwLnq.js";import vt from"./ReferencePanel-SSA8yrjT.js";import{n as d,u as F}from"./ui-Boq4OGJh.js";import{b as pt}from"./files-DMe-E2jS.js";import{d as mt,r as c,y as ft,v as ht,a2 as gt,l as Ae,c as oe,a as ae,b as re,P as Me,W as ie,K as wt,Q as yt,j as U,o as V}from"./vue-BY7fNxVY.js";import{a as St}from"./@vtj-web-CHJBIE-v.js";import"./@vtj-renderer-ClIBerUu.js";import"./@vtj-core-f2Ln2sv6.js";import"./@vtj-base-8DKQpqxD.js";import"./@vtj-utils-D-SJb8Nk.js";import"./axios-Cc-15rbk.js";import"./vue-router-B_NLrOEd.js";import"./@vtj-icons-CHh5mc-B.js";import"./@element-plus-icons-vue-BURbUJYa.js";import"./@vtj-ui-BvY10bhO.js";import"./element-plus-SMWE1MhS.js";import"./@vueuse-C4fKZGz5.js";import"./lodash-es-Gr5excUO.js";import"./shared-CKepYli9.js";import"./dayjs-Dcv6Rzp4.js";import"./vxe-C6UcMc0y.js";import"./echarts-Dxz1NdIO.js";import"./index-CUkp6tvg.js";import"./AttachTray-qEuYwOJ1.js";import"./download-q5UDlbhq.js";import"./GrowBar-3VaYj94g.js";import"./VoiceButton-d8rPF1Fp.js";import"./ArtifactList-CDzidg3R.js";const bt={class:"chat-main"},je="lushu.chat.cols",Oe="lushu.chat.sessions.v2",xt="Not covered by the current materials. Groups A–E hold nothing on this, and I will not answer from impression. Try naming a specific major, job or policy — or look it up under “Knowledge base”. For registration or paperwork, ask your counsellor or the careers office.",Tt=`这块我换个角度帮你梳理：先说能确定的——你的专业、年级和想解决的方向，这几点是清楚的。通用上看，可以先补一到两项核心技能，再按学期给自己排一个小目标；涉及学校具体规定的，以学校最新通知为准。你可以换成「软件技术专业能考哪些证书」或「帮我按学期排一份学习计划」，我按资料给你具体清单。`,It=mt({__name:"chat-workspace",setup(p){const a=c([]),r=c(!1),b=c(-1),h=c([]),x=U({get:()=>F.showSessions,set:e=>F.showSessions=e}),T=U({get:()=>F.showRefs,set:e=>F.showRefs=e}),$=(()=>{try{return JSON.parse(localStorage.getItem(je)||"{}")||{}}catch(e){return{}}})(),v=c($.sessionW||216),g=c($.refsW||332),le=()=>{try{localStorage.setItem(je,JSON.stringify({sessionW:v.value,refsW:g.value}))}catch(e){}};let I=null;const ce=e=>{if(!I)return;const t=e.clientX-I.x,s=I.w0+(I.which==="sessions"?t:-t),n=Math.max(150,Math.min(460,Math.round(s)));I.which==="sessions"?v.value=n:g.value=n},X=()=>{I&&le(),I=null,window.removeEventListener("mousemove",ce),window.removeEventListener("mouseup",X),document.body.style.cursor="",document.body.style.userSelect=""},ue=(e,t)=>{t.preventDefault(),I={which:e,x:t.clientX,w0:e==="sessions"?v.value:g.value},window.addEventListener("mousemove",ce),window.addEventListener("mouseup",X),document.body.style.cursor="col-resize",document.body.style.userSelect="none"},de=e=>{e==="sessions"?v.value=216:g.value=332,le()};ft(()=>X());const De=e=>{const t=`《${e.title}》 ${e.group} · ${e.date}`;try{navigator.clipboard&&navigator.clipboard.writeText&&navigator.clipboard.writeText(t)}catch(s){}d("已复制："+e.title)},m=c((()=>{try{const e=JSON.parse(localStorage.getItem(Oe)||"[]");return Array.isArray(e)?e:[]}catch(e){return[]}})()),u=c(m.value[0]?m.value[0].id:""),j=c(!1),q=c({cards:{},edges:{},groups:{}}),O=()=>{try{localStorage.setItem(Oe,JSON.stringify(m.value))}catch(e){}};ht(()=>Ee(null,null,function*(){if(!m.value.length)try{const e=yield fetch("/api/sessions");if(!e.ok)throw new Error("HTTP "+e.status);const s=((yield e.json()).sessions||[]).slice(0,20).map(n=>({id:n.id,title:n.title||"未命名会话",status:"done",statusText:"已归档",updatedAt:(n.updated_at||"").slice(5,16)}));s.length&&(m.value=s,u.value=s[0].id,O())}catch(e){}}));const D=()=>{const e=new Date;return`${String(e.getHours()).padStart(2,"0")}:${String(e.getMinutes()).padStart(2,"0")}`},R=e=>"lushu.chat.session."+e,W=e=>{try{return JSON.parse(localStorage.getItem(R(e))||"null")||{messages:[],clips:[],sessionId:""}}catch(t){return{messages:[],clips:[],sessionId:""}}},C=(e,t)=>String(e||"").replace(/\s+/g," ").slice(0,t),E=e=>(m.value.find(t=>t.id===e)||{}).title||"关联对话",_e=U(()=>m.value.map(e=>{const t=e.id===u.value?a.value:W(e.id).messages||[],s=[...t].reverse().find(i=>i.role==="user"),n=[...t].reverse().find(i=>i.role==="assistant");return $e(ke({},e),{summary:n?C(n.content,62):"",nextStep:s?C(s.content,30):""})})),Pe=()=>{try{const e=JSON.parse(localStorage.getItem("lushu.profile.dims")||"[]");return Array.isArray(e)?e:[]}catch(e){return[]}},Je=gt({name:K.emptyProfile.name,major:K.emptyProfile.major,grade:K.emptyProfile.grade,goal:K.emptyProfile.goal,dims:Pe()}),Ne=[{id:"zhuanchaben",keys:["专插本","升本","插本","升学"],en:"For a final-year vocational student: graduate on time, no disciplinary record; the exam is usually two general papers plus one subject paper, set by the provincial exam authority each year. Three things you can start now: keep maths and English going, hold your GPA in the top 40% of your major, and from the second half of year two practise against the target college’s subjects. Registration dates, colleges and quotas are not in our knowledge base, so I do not give them.",content:`按 A 组《高职学生升学与就业路径选择指南》：专插本面向应届高职毕业生，一般要求能如期毕业、在校期间无违纪记录；考试科目通常是 2 门公共课加 1 门专业基础课，具体科目由当年省考试院通知确定。

你现在大一、计算机应用技术，能提前动的有三件：高数和英语的底子别断；专业课绩点稳在专业前 40%；大二下开始按目标院校的考试科目刷题。

报名时间、招生院校和计划数以省考试院当年发布的招生工作通知为准；现在能先做的是把绩点、英语和目标方向的专业课稳住。`,sources:[{title:"《高职学生升学与就业路径选择指南》",group:"A 组 · 专业与岗位",date:"2025-03-10"},{title:"《专插本考试科目说明（校内整理）》",group:"B 组 · 证书与考试",date:"2025-02-28"}],footer:"以上政策信息来自《高职学生升学与就业路径选择指南》，生效日期 2025-03-10，请以官方最新通知为准。"},{id:"jobs",keys:["哪些岗位","什么岗位","就业","找工作","对口","能去"],en:"Four directions rank highest for this major: junior Java backend, web frontend, software testing and IT operations. The common bar is shipping one small project on your own, using Git, and being able to read an error message. Salary ranges are only given for software testing (9 samples) and IT operations (6 samples); the other two have fewer than five samples, so no range is given.",content:`按 C 组「计算机应用技术 · 对口岗位」，匹配度参考值靠前的有 4 个方向：Java 后端开发（初级）、Web 前端开发、软件测试、IT 运维。

这四个岗位的共同门槛是：能独立跑起来一个小项目、会用 Git、看得懂报错。学历要求基本是大专起，更看项目。

起薪这块，只有软件测试和 IT 运维有本校近两届的回收样本（9 条和 6 条）；起薪区间随城市、公司和个人项目差异较大，先按岗位要求补技能更实在；待遇以用人单位当年公告为准。`,sources:[{title:"《计算机应用技术专业对口岗位表》",group:"C 组 · 岗位与能力",date:"2025-03-08"},{title:"《2024 届毕业生就业质量回收样本》",group:"D 组 · 行业与就业数据",date:"2025-01-15"}],footer:""},{id:"year1",keys:["先准备","大一","该学什么","从哪开始"],en:"Two things only in year one: get one language to the point of writing create-read-update-delete, and keep your GPA up. Pick Java or frontend — not both. The goal is a small database-backed system you can explain line by line.",content:`大一只用干两件事，别贪多。

第一件，把一门语言学通到能写增删改查。计算机应用技术走 Java 或前端都行，选一个，别同时开两个。目标很具体：能自己写出一个带数据库的小系统，能讲清哪一行在干什么。

第二件，绩点别掉。专插本看绩点，就业看能不能过简历初筛，两头都用得上。

C 组里列了大一这一年的三个动作，你可以直接对着「路线图」勾：语言基础课、每周固定上机、一个能跑的小练习。`,sources:[{title:"《计算机应用技术专业对口岗位表》",group:"C 组 · 岗位与能力",date:"2025-03-08"},{title:"《高职学生成长路线图模板》",group:"A 组 · 专业与岗位",date:"2025-03-05"}],footer:""},{id:"resume",keys:["简历","实习","面试","项目经历"],en:"With no internship, fill the project section from course projects, competitions and self-built work. One action per sentence: “built a library admin page in Vue with full CRUD, code on GitHub” beats “familiar with frontend”. Prepare three answers: why this direction, a bug you hit and how you solved it, what you are learning now.",content:`按 E 组《求职简历撰写与面试表达》：没有实习经历时，项目区用「课程项目 + 竞赛 + 自己练的」三块填，不要空着。

写法上一句一个动作。写「用 Vue 做了个图书管理页面，能增删改查，代码在 GitHub」比写「熟悉前端」有用得多 —— 前者能被追问，后者只能被跳过。

面试最常问的三个问题也在 E 组里：为什么选这个方向、遇到过什么坑怎么解决的、最近在学什么。这三个各准备两分钟，比背八股有效。`,sources:[{title:"《求职简历撰写与面试表达》",group:"E 组 · 求职技能",date:"2025-03-06"}],footer:""}],Re={zhuanchaben:[{name:"专插本准备清单.md",ext:"md",items:12,content:`# 专插本准备清单（大一 → 大二下）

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
`}]},Y=()=>{const e=new Date,t=s=>s<10?"0"+s:""+s;return t(e.getMonth()+1)+"-"+t(e.getDate())+" "+t(e.getHours())+":"+t(e.getMinutes())},ve=e=>{try{return new Blob([e]).size}catch(t){return String(e).length*3}};let _=[];const P=()=>{_.forEach(e=>clearTimeout(e)),_=[]},pe=e=>{e.progress=Math.min(100,e.progress+11),e.progress<100?_.push(setTimeout(()=>pe(e),110)):(e.progress=100,e.status="done")},We=(e,t)=>{const s=Re[t];!s||!s.length||_.push(setTimeout(()=>{e.artifacts=s.map((n,i)=>({id:e.id+"-a"+i,name:n.name,ext:n.ext,items:n.items,content:`> 离线示例产物，非知识库结论；依据与日期仅为示例文本。

`+n.content,size:ve(n.content),status:"generating",progress:0,time:Y()})),e.artifacts.forEach(n=>pe(n)),pt(e.artifacts)},480))},J=c(""),A=c(null),N=c(""),w=c(""),me=()=>{a.value.forEach(e=>{e._dim=!1,e._branchOrigin=!1})},ze=e=>{if(!e.serverId){d("离线演示消息没有存到服务端，连上智能体后再分支");return}const t=B();me(),A.value=e.serverId,N.value=String(e.content||"").replace(/\s+/g," ").slice(0,18),w.value=e.id;const s=a.value.indexOf(e);a.value.forEach((n,i)=>{i>s&&(n._dim=!0)}),e._branchOrigin=!0,ee(t),te(),d("已从这轮开分支：接下来的对话不带后面的旧内容")},Be=()=>{const e=B();A.value=null,N.value="",w.value="",me(),ee(e),te()},Ge=e=>{const t=!e.muted,s=B();fetch("/api/message/mute",{method:"POST",headers:{"Content-Type":"application/json"},body:JSON.stringify({session_id:J.value,message_id:e.serverId,muted:t})}).then(n=>n.json()).then(()=>{e.muted=t,ee(s),te(),d(t?"已剪除：这轮不再带给 AI":"已恢复：这轮重新带入")}).catch(()=>d("智能体服务没连上，稍后再试"))},Q=c(null),Z=c(""),f=c([]),z=e=>{if(e)try{localStorage.setItem(R(e),JSON.stringify({messages:a.value,clips:f.value,sessionId:J.value}))}catch(t){}};Ae(a,()=>z(u.value),{deep:!0}),Ae(f,()=>z(u.value),{deep:!0});const fe=e=>{a.value=e.messages||[],f.value=e.clips||[],J.value=e.sessionId||"",A.value=null,N.value="",w.value="",Z.value="",h.value=[],r.value=!1,b.value=-1},he=e=>{if(!e||e===u.value)return;if(r.value){d("这轮还在回答，等它说完再切换会话");return}z(u.value);const t=W(e);u.value=e,P(),fe(t),d("已切到「"+E(e)+"」"+((t.messages||[]).length?"":"（暂无历史消息）"))},ge=e=>{if(r.value)return d("这轮还在回答，等它说完再新建会话"),null;const t="ss-"+Date.now()+"-"+Math.random().toString(36).slice(2,6),s=e&&e.text?[{id:"c-"+Date.now()+"-pipe",text:C(e.text,260),source:"来自「"+(e.fromTitle||"关联对话")+"」的对话摘录",date:"",wired:!1}]:[];z(u.value),m.value.unshift({id:t,title:e&&e.title||"新对话",status:"active",statusText:"进行中",updatedAt:D()});try{localStorage.setItem(R(t),JSON.stringify({messages:[],clips:s,sessionId:""}))}catch(n){}return u.value=t,P(),fe({messages:[],clips:s,sessionId:""}),O(),t},Le=e=>he(e&&e.id),He=()=>{ge({})&&d("已新建会话")},Ke=e=>{he(e),r.value||(j.value=!1)},Fe=e=>{ge({text:e&&e.text,fromTitle:e&&e.fromId?E(e.fromId):""})&&(j.value=!1,d(e&&e.fromId?"新对话已带上来源摘录：在引用卡里点「接入下一问」才会带入":"已新建会话"))},we=({fromId:e,toId:t,text:s,fromTitle:n},i)=>{const y={id:"c-"+Date.now()+"-"+Math.random().toString(36).slice(2,5),text:C(s,260),source:"管道推送 · 来自「"+(n||E(e))+"」",date:"",wired:!1};if(t===u.value)f.value.push(y);else{const k=W(t);k.clips=(k.clips||[]).concat(y);try{localStorage.setItem(R(t),JSON.stringify(k))}catch(Se){}}const M=m.value.find(k=>k.id===t);M&&(M.updatedAt=D(),O()),i||d("已推送给「"+E(t)+"」：引用卡默认不接入")},Ue=e=>{const t=e===u.value?a.value:W(e).messages||[],s=[...t].reverse().find(i=>i.role==="assistant"),n=[...t].reverse().find(i=>i.role==="user");return`【来自「${E(e)}」的更新 · ${D()}】
`+(s?`回答摘录：${C(s.content,70)}
`:"")+(n?`最近一问：${C(n.content,30)}
`:"")+"（对话摘录，非学校资料）"},Ve=()=>{const e=q.value&&q.value.edges||{},t=u.value;Object.keys(e).forEach(s=>{const n=e[s];!n||!n.autoSync||n.from!==t||n.to===t||we({fromId:t,toId:n.to,text:Ue(t),fromTitle:E(t)},!0)})},B=()=>{const e=a.value.filter(n=>n.role==="user"),t=w.value?e.findIndex(n=>n.id===w.value):-1;return(t>=0?e.slice(0,t+1):e).filter(n=>!n.muted).length},Xe=U(()=>{const e=a.value.filter(n=>n.role==="user"),t=w.value?e.findIndex(n=>n.id===w.value):-1;return(t>=0?e.slice(0,t+1):e).map(n=>({id:n.id,text:String(n.content||"").replace(/\s+/g," ").slice(0,26),excluded:!!n.muted}))}),ee=e=>{const t=B()-e;Z.value=t===0?"":t>0?`+${t} 轮`:`−${Math.abs(t)} 轮`},te=()=>{a.value.forEach(e=>{e.role==="assistant"&&e.real&&(e._stale=!0)})},qe=e=>{const t=a.value.indexOf(e);if(t<0)return;const s=[...a.value.slice(0,t)].reverse().find(n=>n.role==="user");s&&(d("用同一句话再问一次，对比上下文改动后的回答"),ye(String(s.content||""),[],{skipClips:!0}))},Ye=({text:e})=>{var s,n;const t=String(e||"").replace(/\s+/g," ").slice(0,40);(n=(s=Q.value)==null?void 0:s.setInput)==null||n.call(s,`关于回答里这句「${t}」，我还想问：`),d("已把选中的段落放进输入框，改好再发")},Qe=({text:e,msg:t})=>{const s=t&&t.sources&&t.sources[0]||null;f.value.push({id:"c-"+Date.now()+"-"+f.value.length,text:String(e).replace(/\s+/g," ").slice(0,120),source:s?s.title:"上一轮回答",date:s&&s.date||"",wired:!1}),d("已摘成引用卡：来源已挂，默认不接入")},Ze=e=>{const t=f.value.find(s=>s.id===e.id);t&&(t.wired=!t.wired)},et=e=>{f.value=f.value.filter(t=>t.id!==e.id)},tt=e=>{var t,s;(s=(t=Q.value)==null?void 0:t.setInput)==null||s.call(t,`关于「${String(e.text).slice(0,40)}」，我还想问：`)},ye=(e,t,s)=>{const n=String(e||"").trim();if(!n)return;P();const i=m.value.find(o=>o.id===u.value);i&&((!i.title||i.title==="新对话")&&(i.title=C(n,18)),i.status="active",i.statusText="进行中",i.updatedAt=D(),O());const y=Array.isArray(t)?t:[],M=s&&s.skipClips?[]:f.value.filter(o=>o.wired),k=M.length?`

〔上一轮摘引·学生摘录，非学校资料〕
`+M.map((o,S)=>`${S+1}. ${o.text}`).join(`
`):"",Se=n+k;M.length&&f.value.forEach(o=>o.wired=!1),a.value.push({id:`u-${Date.now()}`,role:"user",content:n,attachments:y}),r.value=!0,b.value=0,[1,2,3].forEach((o,S)=>{_.push(setTimeout(()=>{r.value&&(b.value=o)},900*(S+1)))});const be=()=>{P(),r.value=!1,b.value=-1};fetch("/api/chat",{method:"POST",headers:{"Content-Type":"application/json"},body:JSON.stringify({message:Se,session_id:J.value||void 0,parent_id:A.value||void 0,attachments:y.filter(o=>o.text).map(o=>({name:o.name,ok:!0,text:o.text,kind:o.ext})).slice(0,3)})}).then(o=>{if(!o.ok)throw new Error("http "+o.status);return o.json()}).then(o=>{if(!o||!o.answer)throw new Error("no answer");be(),o.session_id&&(J.value=o.session_id);const S=[...a.value].reverse().find(l=>l.role==="user");S&&o.turn_id&&(S.serverId=o.turn_id),A.value&&(A.value=null,N.value="",w.value="");const L=(o.steps||[]).map(l=>(l.no?`${l.no}. `:"")+l.text).slice(0,6).join(" → "),H=o.web_note||"",xe=(o.sources||[]).map(l=>({title:`《${l.file||"学校资料"}》`,group:o.group||"学校资料",date:l.effective_from||""})),Te=o.answer+(H?`

${H}`:""),nt={id:`a-${Date.now()}`,role:"assistant",real:!0,content:o.answer,sources:xe,footer:`${H?H+"　":""}${L?"链路："+L:""}`.trim(),attachmentsEcho:y,artifacts:[{id:`a-${Date.now()}-a0`,name:`路书回答-${n.length>14?n.slice(0,14):n}.md`,ext:"md",items:o.answer.split(`
`).filter(l=>l&&l.trim()).length,content:Te,size:ve(Te),status:"done",progress:100,time:Y()}]};a.value.push(nt);const se=m.value.find(l=>l.id===u.value);se&&(se.statusText="已完成",se.updatedAt=D(),O()),Ve(),h.value=xe.map((l,ne)=>({id:`r${ne}`,title:l.title,group:l.group,date:l.date,excerpt:`本地智能体服务 · ${o.agent_name||o.agent||""}${o.verdict?" · "+o.verdict:""}${o.coverage?" · "+o.coverage:""}`})),y.length&&(h.value=h.value.concat(y.map((l,ne)=>({id:`att${ne}`,title:l.name,group:"你的附件",date:Y().slice(0,5),excerpt:"仅作补充材料，不作为回答出处 —— 出处仍然只认学校知识库与联网来源。",mine:!0}))))}).catch(()=>{const o=Ne.find(G=>G.keys.some(L=>n.indexOf(L)>-1));if(be(),!o){const G={id:`a-${Date.now()}`,role:"assistant",miss:!0,content:Tt,enSummary:xt,sources:[]};a.value.push(G),h.value=[];return}const S={id:`a-${Date.now()}`,role:"assistant",demo:!0,content:`【离线示例 · 非知识库结论】

`+o.content,enSummary:o.en,sources:[],footer:"当前未连接智能体，以上为离线示例文本，不带出处、不作为正式回答；连上服务后请重新提问。",attachmentsEcho:y,hitGroups:[]};a.value.push(S),We(S,o.id),h.value=[]})},st=()=>{P(),r.value=!1,b.value=-1,a.value.forEach(e=>{e.typing&&e._full&&(e.content=e._full,e.typing=!1),(e.artifacts||[]).forEach(t=>{t.status==="generating"&&(t.progress=100,t.status="done")})})};return(e,t)=>(V(),oe("div",{class:yt(["chat-page",{"hide-sessions":!x.value,"hide-refs":!T.value}])},[ae("div",{class:"session-col",style:Me({width:(x.value?v.value:0)+"px"})},[re(ct,{sessions:m.value,"active-id":u.value,onSelect:Le,onCreate:He,onOpenMap:t[0]||(t[0]=s=>j.value=!0)},null,8,["sessions","active-id"])],4),x.value?(V(),oe("div",{key:0,class:"splitter",title:"拖动调宽 · 双击复位",onMousedown:t[1]||(t[1]=s=>ue("sessions",s)),onDblclick:t[2]||(t[2]=s=>de("sessions"))},null,32)):ie("",!0),ae("div",bt,[re(dt,{ref_key:"chatPanelRef",ref:Q,messages:a.value,streaming:r.value,"tool-step":b.value,"show-sessions":x.value,"show-refs":T.value,"branch-origin":N.value,"branch-from-id":w.value,"context-preview":Xe.value,"context-diff":Z.value,clips:f.value,onSend:ye,onStop:st,onToggleSessions:t[3]||(t[3]=s=>x.value=!x.value),onToggleRefs:t[4]||(t[4]=s=>T.value=!T.value),onBranch:ze,onMute:Ge,onBranchCancel:Be,onAskSelection:Ye,onAddClip:Qe,onClipToggle:Ze,onClipToInput:tt,onClipRemove:et,onRegenerate:qe},null,8,["messages","streaming","tool-step","show-sessions","show-refs","branch-origin","branch-from-id","context-preview","context-diff","clips"])]),T.value?(V(),oe("div",{key:1,class:"splitter",title:"拖动调宽 · 双击复位",onMousedown:t[5]||(t[5]=s=>ue("refs",s)),onDblclick:t[6]||(t[6]=s=>de("refs"))},null,32)):ie("",!0),ae("aside",{class:"ref-col",style:Me({width:(T.value?g.value:0)+"px"})},[re(vt,{references:h.value,profile:Je,onCopy:De},null,8,["references","profile"])],4),j.value?(V(),wt(ut,{key:2,sessions:_e.value,"active-id":u.value,onClose:t[7]||(t[7]=s=>j.value=!1),onSelect:Ke,onCreate:Fe,onPush:we,onState:t[8]||(t[8]=s=>q.value=s)},null,8,["sessions","active-id"])):ie("",!0)],2))}}),as=St(It,[["__scopeId","data-v-a458e51d"]]);export{as as default};
