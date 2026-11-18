/* 链接2（VSCWG36C44）真实页面适配版 —— 2026-11-18
   原则：贴着页面原有文案插入；不新增任何颜色/背景/边框/色块；文字色完全继承父级；
        不加工具条、不加弹窗、不改原 12 题、不动数据库。
   真实路由：kb-upload / chat-workspace / self-assessment
   真实 DOM：.card / .message-list > .opener / .doc-item（knowledge-base 不动）
*/
(function () {
  'use strict';
  if (window.__LS14__) return;
  window.__LS14__ = { version: 'link2-real-20261118', upload: 0, tag: 0, self: 0 };

  var st = document.createElement('style');
  st.setAttribute('data-ls14', 'style');
  st.textContent = [
    '.ls14-tip{font-size:11px;line-height:1.75;opacity:.72;margin:8px 0 0}',
    '.ls14-tip b{font-weight:600}',
    '.ls14-list{font-size:11px;line-height:1.75;margin:3px 0 0;padding-left:12px}',
    '.ls14-role{font-size:11px;opacity:.7;margin-right:6px;font-weight:400}',
    '.ls14-note{font-size:11px;line-height:1.75;opacity:.72;margin:8px 0 0}'
  ].join('');
  document.head.appendChild(st);

  function findText(needle) {
    var w = document.createTreeWalker(document.body, NodeFilter.SHOW_TEXT, null, false), n;
    while ((n = w.nextNode())) {
      if (n.nodeValue && n.nodeValue.indexOf(needle) >= 0) return n.parentElement;
    }
    return null;
  }
  function after(host, node) {
    if (!host || !host.parentNode) return false;
    host.parentNode.insertBefore(node, host.nextSibling);
    return true;
  }
  function el(tag, cls, html) {
    var e = document.createElement(tag);
    if (cls) e.className = cls;
    if (html) e.innerHTML = html;
    return e;
  }

  // A. 上传知识库页：贴着「内置知识库不会被动到」补三者身份区别
  function injectUpload() {
    if (document.querySelector('[data-ls14="upload"]')) return;
    if (location.hash.indexOf('kb-upload') < 0) return;
    var host = findText('内置知识库不会被动到') || findText('自建知识库 · 上传后立即参与检索');
    if (!host) return;
    var box = el('div', 'ls14-tip');
    box.setAttribute('data-ls14', 'upload');
    box.innerHTML =
      '<b>谁说的 · 三样东西分开看</b>' +
      '<div class="ls14-list">' +
      '你传的材料 → 只进「自建知识库」，参与检索，不动学校入库原文。<br>' +
      'AI 的回答 → 只引知识库原文并带来源文件名，不会把你传的材料当成学校结论。<br>' +
      '学校原文 → 在「知识库」页读，14 篇 / 361 章节，一个字都不是后补的。' +
      '</div>';
    if (after(host, box)) window.__LS14__.upload++;
  }

  // B. 对话页：消息前加「你说的 / AI 说的」纯文字小字
  function tagMessages() {
    if (location.hash.indexOf('chat-workspace') < 0) return;
    var ml = document.querySelector('.message-list');
    if (!ml) return;
    Array.prototype.forEach.call(ml.children, function (item) {
      if (item.nodeType !== 1 || item.hasAttribute('data-ls14-role')) return;
      var c = String(item.className || '') + ' ' + String(item.getAttribute('data-role') || '');
      var isUser = /(^|[\s-])(user|mine|self|me|ask|question|q)([\s-]|$)/i.test(c);
      var span = el('span', 'ls14-role');
      span.textContent = isUser ? '你说的' : 'AI 说的';
      item.insertBefore(span, item.firstChild);
      item.setAttribute('data-ls14-role', '1');
      window.__LS14__.tag++;
    });
  }

  // C. 认识自己：12 题与国际量表并列说明，不替换原有 12 题
  function injectSelf() {
    if (document.querySelector('[data-ls14="self"]')) return;
    if (location.hash.indexOf('self-assessment') < 0) return;
    var host = findText('结果只把偏好摆出来看') || findText('12 道题，六类');
    if (!host) return;
    var n = el('div', 'ls14-note');
    n.setAttribute('data-ls14', 'self');
    n.innerHTML = '另有国际量表 OEJTS 1.2（32 题 · 4 维 · 16 型 · CC BY-NC-SA 4.0，非官方 MBTI®）。' +
      '上面 12 题是校本六类偏好自评，不做判定、不给类型名；两者并列，结果互不覆盖。';
    if (after(host, n)) window.__LS14__.self++;
  }

  function apply() { injectUpload(); tagMessages(); injectSelf(); }
  apply();
  var obs = new MutationObserver(function () { apply(); });
  obs.observe(document.body, { childList: true, subtree: true });
  window.addEventListener('hashchange', function () { setTimeout(apply, 150); });
  window.__LS14__.apply = apply;
})();
