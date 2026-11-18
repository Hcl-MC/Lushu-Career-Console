const e="mr0e9k2p",s=`
.materials-page {
  flex: 1;
  min-width: 0;
  overflow: auto;
  padding: 18px 22px 26px;
  box-sizing: border-box;
  background: #f5f7fa;
}
.mp-head { display: flex; align-items: flex-start; gap: 16px; margin-bottom: 14px; }
.mph-left { flex: 1; min-width: 0; }
.mp-title { margin: 0; font-size: 19px; font-weight: 600; color: #1b2431; }
.mp-lede { margin: 5px 0 0; max-width: 660px; font-size: 12.5px; line-height: 1.7; color: #7d8797; }
.mph-acts { display: flex; align-items: center; gap: 8px; flex-shrink: 0; }
.mp-go, .export-btn {
  height: 28px; padding: 0 11px; border-radius: 7px; font-size: 12px; cursor: pointer;
  border: 1px solid #cfdcfb; background: #f4f8ff; color: #2f6bff;
  transition: background .16s cubic-bezier(.2,.8,.2,1), border-color .16s cubic-bezier(.2,.8,.2,1);
}
.export-btn { border-color: #e4e9f0; background: #fff; color: #4a5566; }
.mp-go:hover { background: #eaf1ff; border-color: #b9cdfd; }
.export-btn:hover { color: #2f6bff; border-color: #c3d3fb; background: #f6f9ff; }

.mp-stats { display: grid; grid-template-columns: repeat(4, minmax(0, 1fr)); gap: 10px; margin-bottom: 16px; }
.stat {
  padding: 11px 13px; border: 1px solid #eef1f6; border-radius: 10px; background: #fff;
  animation: statIn .32s cubic-bezier(.2,.8,.2,1) both;
}
.stat:nth-child(2) { animation-delay: 55ms; }
.stat:nth-child(3) { animation-delay: 110ms; }
.stat:nth-child(4) { animation-delay: 165ms; }
.stat-label { display: block; font-size: 11px; color: #939cab; }
.stat-value { display: block; margin: 3px 0 2px; font-size: 24px; font-weight: 600; color: #1b2431; line-height: 1.2; }
.stat-value .num { font-variant-numeric: tabular-nums; }
.stat-unit { margin-left: 2px; font-style: normal; font-size: 12px; font-weight: 500; color: #9aa3b2; }
.stat-foot { font-size: 10.5px; color: #b3bac6; }

.mp-cols { display: grid; grid-template-columns: minmax(0, 1.1fr) minmax(0, 1fr); gap: 12px; align-items: start; }
.panel { border: 1px solid #eef1f6; border-radius: 12px; background: #fff; overflow: hidden; }
.panel-head { display: flex; align-items: center; gap: 7px; padding: 10px 13px; border-bottom: 1px solid #f3f5f9; }
.ph-title { font-size: 13px; font-weight: 600; color: #26303d; }
.ph-count {
  display: inline-flex; align-items: center; justify-content: center;
  min-width: 17px; height: 16px; padding: 0 5px; border-radius: 999px;
  background: #eef3ff; color: #2f6bff; font-size: 10px; font-variant-numeric: tabular-nums;
}
.ph-hint { margin-left: auto; font-size: 10px; color: #b6bec9; }

.rows { display: flex; flex-direction: column; }
.row {
  display: flex; align-items: center; gap: 9px; padding: 9px 13px;
  border-bottom: 1px solid #f7f8fb; transition: background .14s linear;
}
.row:last-child { border-bottom: none; }
.row:hover { background: #fbfcfe; }
.row-ico {
  flex-shrink: 0; display: inline-flex; align-items: center; justify-content: center;
  width: 28px; height: 28px; border-radius: 6px;
  background: #eef3ff; color: #2f6bff; font-size: 8.5px; font-weight: 700;
}
.row-ico.out { background: #eaf7ef; color: #2c8a4b; }
.row-main { flex: 1; min-width: 0; }
.row-name { font-size: 12.5px; color: #1f2733; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
.row-meta { display: flex; align-items: center; gap: 5px; margin-top: 2px; font-size: 10.5px; color: #9aa3b2; font-variant-numeric: tabular-nums; }
.row-meta .dot { color: #d0d6e0; }
.badge { flex-shrink: 0; padding: 2px 6px; border-radius: 4px; background: #f0faf3; color: #2c8a4b; font-size: 10px; }
.mini-btn {
  flex-shrink: 0; height: 24px; line-height: 22px; padding: 0 8px;
  border: 1px solid #e6eaf1; border-radius: 6px; background: #fff;
  color: #5a6473; font-size: 11px; cursor: pointer;
}
.mini-btn.primary { color: #2f6bff; border-color: #c9d8fb; background: #f4f8ff; }
.row-x { flex-shrink: 0; border: none; background: transparent; color: #c3cad5; font-size: 14px; cursor: pointer; }
.mp-foot { margin: 14px 2px 0; font-size: 11px; line-height: 1.7; color: #a8b1bf; }
@keyframes statIn { from { opacity: 0; transform: translateY(5px); } }
@media (max-width: 1180px) {
  .mp-stats { grid-template-columns: repeat(2, minmax(0, 1fr)); }
  .mp-cols { grid-template-columns: minmax(0, 1fr); }
}
@media (prefers-reduced-motion: reduce) {
  .stat { animation: none; }
}
`,i="Materials",n={},a=[],l=JSON.parse(`[{"id":"pxbqfo2kav","from":"","name":"div","props":{"class":"materials-page"},"events":{},"locked":false,"children":[{"id":"pxlgmqixu1","from":"","name":"div","props":{"class":"mp-head"},"events":{},"locked":false,"children":[{"id":"pxh6ziineu","from":"","name":"div","props":{"class":"mph-left"},"events":{},"locked":false,"children":[{"id":"pxiqvc4v43","from":"","name":"h2","props":{"class":"mp-title"},"events":{},"locked":false,"children":"材料与产出","invisible":false,"directives":[]},{"id":"pxcuu4n3ly","from":"","name":"p","props":{"class":"mp-lede"},"events":{},"locked":false,"children":"你给的材料在这边，我给你的文件在那边。两边都不动额度，也不改 A–E 的出处规则。","invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"pxvjzkguiz","from":"","name":"div","props":{"class":"mph-acts"},"events":{},"locked":false,"children":[{"id":"pxlyxtxm9d","from":"","name":"button","props":{"class":"mp-go"},"events":{"click":{"type":"JSFunction","value":"() => {\\n  this.$router.push('/page/chat-workspace');\\n}"}},"locked":false,"children":"＋ 去对话里上传","invisible":false,"directives":[]},{"id":"pxktugcg9m","from":"","name":"button","props":{"type":"button","class":"export-btn"},"events":{"click":{"type":"JSFunction","value":"() => {\\n  this.$message.info('导出菜单：CSV / Markdown / 复制为表格');\\n}"}},"locked":false,"children":"⇩ 导出","invisible":false,"directives":[]}],"invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"pxg8qpgs59","from":"","name":"div","props":{"class":"mp-stats"},"events":{},"locked":false,"children":[{"id":"pxv7psgbg5","from":"","name":"div","props":{"class":"stat"},"events":{},"locked":false,"children":[{"id":"pxxqt1qydm","from":"","name":"span","props":{"class":"stat-label"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.stats.value[0].label"},"invisible":false,"directives":[]},{"id":"pxy0j13ylb","from":"","name":"span","props":{"class":"stat-value"},"events":{},"locked":false,"children":[{"id":"px5rns0n4q","from":"","name":"span","props":{"class":"num"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.stats.value[0].value"},"invisible":false,"directives":[]},{"id":"pxl52scto0","from":"","name":"em","props":{"class":"stat-unit"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.stats.value[0].unit"},"invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"pxp5xk1dq8","from":"","name":"span","props":{"class":"stat-foot"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.stats.value[0].foot"},"invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"px3ycv7sny","from":"","name":"div","props":{"class":"stat"},"events":{},"locked":false,"children":[{"id":"pxwradj53n","from":"","name":"span","props":{"class":"stat-label"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.stats.value[1].label"},"invisible":false,"directives":[]},{"id":"px67s6vj6q","from":"","name":"span","props":{"class":"stat-value"},"events":{},"locked":false,"children":[{"id":"pxcyort57z","from":"","name":"span","props":{"class":"num"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.stats.value[1].value"},"invisible":false,"directives":[]},{"id":"pxn9ub4ycq","from":"","name":"em","props":{"class":"stat-unit"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.stats.value[1].unit"},"invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"pxpno404wg","from":"","name":"span","props":{"class":"stat-foot"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.stats.value[1].foot"},"invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"pxvpetbxn8","from":"","name":"div","props":{"class":"stat"},"events":{},"locked":false,"children":[{"id":"pxqgzydkwl","from":"","name":"span","props":{"class":"stat-label"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.stats.value[2].label"},"invisible":false,"directives":[]},{"id":"pxb04valbt","from":"","name":"span","props":{"class":"stat-value"},"events":{},"locked":false,"children":[{"id":"px0mvul78g","from":"","name":"span","props":{"class":"num"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.stats.value[2].value"},"invisible":false,"directives":[]},{"id":"px1xdjqcoy","from":"","name":"em","props":{"class":"stat-unit"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.stats.value[2].unit"},"invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"pxhmrnadjw","from":"","name":"span","props":{"class":"stat-foot"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.stats.value[2].foot"},"invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"pxofal8pf6","from":"","name":"div","props":{"class":"stat"},"events":{},"locked":false,"children":[{"id":"pxjzzaamp6","from":"","name":"span","props":{"class":"stat-label"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.stats.value[3].label"},"invisible":false,"directives":[]},{"id":"pxzkognmtp","from":"","name":"span","props":{"class":"stat-value"},"events":{},"locked":false,"children":[{"id":"pxcyutpm15","from":"","name":"span","props":{"class":"num"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.stats.value[3].value"},"invisible":false,"directives":[]},{"id":"pxyt9ef1db","from":"","name":"em","props":{"class":"stat-unit"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.stats.value[3].unit"},"invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"px554co872","from":"","name":"span","props":{"class":"stat-foot"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.stats.value[3].foot"},"invisible":false,"directives":[]}],"invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"px4rprmlc0","from":"","name":"div","props":{"class":"mp-cols"},"events":{},"locked":false,"children":[{"id":"pxt3qdxamg","from":"","name":"section","props":{"class":"panel"},"events":{},"locked":false,"children":[{"id":"px69d3yo93","from":"","name":"div","props":{"class":"panel-head"},"events":{},"locked":false,"children":[{"id":"pxyrrn2r4j","from":"","name":"span","props":{"class":"ph-title"},"events":{},"locked":false,"children":"我的材料","invisible":false,"directives":[]},{"id":"pxdowl7r84","from":"","name":"span","props":{"class":"ph-count"},"events":{},"locked":false,"children":"4","invisible":false,"directives":[]},{"id":"px94evtq1w","from":"","name":"span","props":{"class":"ph-hint"},"events":{},"locked":false,"children":"上传与解析不计额度","invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"pxf1e32v28","from":"","name":"div","props":{"class":"rows"},"events":{},"locked":false,"children":[{"id":"px4aqiq9cx","from":"","name":"div","props":{"class":"row"},"events":{},"locked":false,"children":[{"id":"px043jawqs","from":"","name":"span","props":{"class":"row-ico"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.item.ext"},"invisible":false,"directives":[]},{"id":"pxfag8v5jo","from":"","name":"div","props":{"class":"row-main"},"events":{},"locked":false,"children":[{"id":"pxvi1xgitq","from":"","name":"div","props":{"class":"row-name"},"events":{},"locked":false,"children":[{"id":"pxma17vh8o","from":"","name":"span","props":{},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.item.name"},"invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"pxvqeiaxft","from":"","name":"div","props":{"class":"row-meta"},"events":{},"locked":false,"children":[{"id":"pxsaxmeo54","from":"","name":"span","props":{},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.item.size"},"invisible":false,"directives":[]},{"id":"pxyz7gy1sx","from":"","name":"span","props":{"class":"dot"},"events":{},"locked":false,"children":"·","invisible":false,"directives":[]},{"id":"px3bk9f54l","from":"","name":"span","props":{},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.item.time"},"invisible":false,"directives":[]}],"invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"pxwzh5eow1","from":"","name":"span","props":{"class":"badge"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.item.note"},"invisible":false,"directives":[]},{"id":"px2v6uznl3","from":"","name":"button","props":{"class":"row-x"},"events":{},"locked":false,"children":"×","invisible":false,"directives":[]}],"invisible":false,"directives":[{"id":"de8fxw27g","name":"vFor","value":{"type":"JSExpression","value":"this.files.value"},"iterator":{"item":"item","index":"index"}}]}],"invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"pximwd4i0c","from":"","name":"section","props":{"class":"panel"},"events":{},"locked":false,"children":[{"id":"px1r9p55xs","from":"","name":"div","props":{"class":"panel-head"},"events":{},"locked":false,"children":[{"id":"pxor5ikwsd","from":"","name":"span","props":{"class":"ph-title"},"events":{},"locked":false,"children":"产出的文件","invisible":false,"directives":[]},{"id":"pxf0441chm","from":"","name":"span","props":{"class":"ph-count"},"events":{},"locked":false,"children":"2","invisible":false,"directives":[]},{"id":"px0b7dvhb4","from":"","name":"span","props":{"class":"ph-hint"},"events":{},"locked":false,"children":"演示环境：链接只在本机有效","invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"px3ur5xbkn","from":"","name":"div","props":{"class":"rows"},"events":{},"locked":false,"children":[{"id":"pxd2ebfwv6","from":"","name":"div","props":{"class":"row"},"events":{},"locked":false,"children":[{"id":"pxp4w0ksmn","from":"","name":"span","props":{"class":"row-ico out"},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.item.ext"},"invisible":false,"directives":[]},{"id":"px787ls28e","from":"","name":"div","props":{"class":"row-main"},"events":{},"locked":false,"children":[{"id":"pxrxtwpsy2","from":"","name":"div","props":{"class":"row-name"},"events":{},"locked":false,"children":[{"id":"px3mpzddau","from":"","name":"span","props":{},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.item.name"},"invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"pxniv2iqry","from":"","name":"div","props":{"class":"row-meta"},"events":{},"locked":false,"children":[{"id":"pxeosgkjdr","from":"","name":"span","props":{},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.item.size"},"invisible":false,"directives":[]},{"id":"pxt3gk43le","from":"","name":"span","props":{"class":"dot"},"events":{},"locked":false,"children":"·","invisible":false,"directives":[]},{"id":"pxy9c935x2","from":"","name":"span","props":{},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.item.note"},"invisible":false,"directives":[]},{"id":"pxtlwjb48f","from":"","name":"span","props":{"class":"dot"},"events":{},"locked":false,"children":"·","invisible":false,"directives":[]},{"id":"pxy6nqyf17","from":"","name":"span","props":{},"events":{},"locked":false,"children":{"type":"JSExpression","value":"this.context.item.time"},"invisible":false,"directives":[]}],"invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"pxoq7j1xy7","from":"","name":"span","props":{"class":"mini-btn"},"events":{},"locked":false,"children":"预览","invisible":false,"directives":[]},{"id":"pxpdnt3riq","from":"","name":"span","props":{"class":"mini-btn primary"},"events":{},"locked":false,"children":"下载","invisible":false,"directives":[]}],"invisible":false,"directives":[{"id":"dfupegc5t","name":"vFor","value":{"type":"JSExpression","value":"this.outputs.value"},"iterator":{"item":"item","index":"index"}}]}],"invisible":false,"directives":[]}],"invisible":false,"directives":[]}],"invisible":false,"directives":[]},{"id":"pxs2pcaciq","from":"","name":"p","props":{"class":"mp-foot"},"events":{},"locked":false,"children":"材料只作补充，出处仍只认 A–E 五组；产出文件由回答内容拆成，不额外写入未经资料核实的数字。","invisible":false,"directives":[]}],"invisible":false,"directives":[]}]`),t=[],o=[],r={files:{type:"JSExpression",value:`[
  { name: '成绩单-2024-2025.pdf', ext: 'PDF', kind: 'doc', size: '175.8 KB', note: '已读 3 段', time: '11-12 22:30', bad: false },
  { name: '简历初稿.md', ext: 'MD', kind: 'text', size: '74 B', note: '已读 8 段', time: '11-12 22:30', bad: false },
  { name: '课程表.xlsx', ext: 'XLS', kind: 'sheet', size: '39.1 KB', note: '已读 10 段', time: '11-12 22:31', bad: false },
  { name: '安装包.exe', ext: 'EXE', kind: 'doc', size: '2.0 KB', note: '暂不支持这个格式', time: '11-12 22:31', bad: true }
]`},outputs:{type:"JSExpression",value:`[
  { name: '专插本准备清单.md', ext: 'MD', size: '697 B', note: '12 行', time: '11-12 22:34' },
  { name: '升学就业路径对照.csv', ext: 'CSV', size: '578 B', note: '4 行', time: '11-12 22:34' }
]`},stats:{type:"JSExpression",value:`[
  { label: '材料', value: '4', unit: ' 份', foot: '1 份没读成' },
  { label: '已解析', value: '3', unit: ' 份', foot: '共 21 段' },
  { label: '产出', value: '2', unit: ' 份', foot: '清单 / 表格 / 说明' },
  { label: '合计大小', value: '215 KB', unit: '', foot: '都在本地，没上传服务器' }
]`}},p=[],d=[],c=[],f=!1,v="composition",m={},x={},b={},h={},u={},k=17945e8,g=[],y={},w=!1,z={id:e,css:s,name:i,refs:n,emits:a,nodes:l,props:t,slots:o,state:r,watch:p,expose:d,inject:c,locked:f,apiMode:v,methods:m,provide:x,computed:b,reactives:h,lifeCycles:u,__VERSION__:k,composables:g,dataSources:y,__VTJ_BLOCK__:w};export{k as __VERSION__,w as __VTJ_BLOCK__,v as apiMode,g as composables,b as computed,s as css,y as dataSources,z as default,a as emits,d as expose,e as id,c as inject,u as lifeCycles,f as locked,m as methods,i as name,l as nodes,t as props,x as provide,h as reactives,n as refs,o as slots,r as state,p as watch};
