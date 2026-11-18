# -*- coding: utf-8 -*-
"""在链接2 真实线上页面做内存注入验证：证明正确版本贴的是真实 DOM/文案。
注意：这是内存注入（刷新即消失），不是线上写入，不冒充已上线。"""
import json, re, os
from playwright.sync_api import sync_playwright

B = "https://wbapp-w0ik1tq7xcaput3eakpthe.app.workbuddy.host"
S = "?sharecode=VSCWG36C44"
JS = "/workspace/链接2_正确增强_lushu14.js"
js = open(JS, encoding="utf-8").read()

colors = re.findall(r"#[0-9a-fA-F]{3,8}\b|rgba?\(|hsl\(|background\s*:|border-color\s*:", js)
print("静态检查：颜色/背景/边框色字面量 =", len(colors), colors[:3])

rep = {"colors": colors, "routes": {}}
with sync_playwright() as p:
    b = p.chromium.launch(headless=True, args=["--no-sandbox", "--disable-dev-shm-usage"])
    ctx = b.new_context(viewport={"width": 1440, "height": 900})
    pg = ctx.new_page()
    errs = []
    pg.on("pageerror", lambda e: errs.append(str(e)[:200]))
    pg.goto(B + "/" + S, wait_until="domcontentloaded", timeout=60000)
    pg.wait_for_timeout(1800)
    pg.get_by_text("先逛逛（演示模式）").first.click(timeout=8000)
    pg.wait_for_timeout(2200)

    pg.add_script_tag(content=js)          # 内存注入，不写服务器
    print("注入后 __LS14__ =", pg.evaluate("() => window.__LS14__ && window.__LS14__.version"))

    for route, sel, needle in [
        ("kb-upload", '[data-ls14="upload"]', "谁说的 · 三样东西分开看"),
        ("chat-workspace", ".ls14-role", "AI 说的"),
        ("self-assessment", '[data-ls14="self"]', "OEJTS 1.2"),
    ]:
        pg.evaluate("h => location.hash = '#/page/' + h", route)
        pg.wait_for_timeout(2200)
        pg.evaluate("() => window.__LS14__ && window.__LS14__.apply()")
        pg.wait_for_timeout(600)
        info = pg.evaluate("""(arg) => {
            const e = document.querySelector(arg.sel);
            return {
              hash: location.hash,
              found: !!e,
              text: e ? (e.innerText||'').slice(0,420) : '',
              count: document.querySelectorAll(arg.sel).length,
              ls: window.__LS14__ ? {u:window.__LS14__.upload,t:window.__LS14__.tag,s:window.__LS14__.self} : null,
              body_has_needle: (document.body.innerText||'').indexOf(arg.needle) >= 0
            };
        }""", {"sel": sel, "needle": needle})
        rep["routes"][route] = info
        pg.screenshot(path="/workspace/链接2正确增强_%s.png" % route, full_page=False)
        print("[%s] found=%s count=%s body_has=%s ls=%s" % (
            route, info["found"], info["count"], info["body_has_needle"], info["ls"]))
        if info["text"]:
            print("    ", info["text"][:200].replace("\n", " / "))
    rep["pageerror"] = errs
    b.close()

print("pageerror =", rep["pageerror"])
json.dump(rep, open("/root/.codebuddy/artifact/2f8a7d30-9c21-4f0b-1d73-6eb233e13000/链接2正确增强_验证结果.json", "w", encoding="utf-8"), ensure_ascii=False, indent=2)
ok = all(v["found"] and v["body_has_needle"] for v in rep["routes"].values()) and not rep["colors"] and not errs
print("结论：", "三项全部在链接2 真实页面上生效（内存注入）" if ok else "存在未通过项")
