// Files in replies: code the model hands over as a file shows as a file card
// with Download and Open, like ChatGPT. Run RabAI with a fresh data folder,
// RABAI_SAVE_DIR=<dir> and RABAI_NO_OPEN=1, then:
//   node e2e/files.cjs <url> <outDir> <saveDir> [live]
// With "live", a real model (RABAI_PICK) is also asked for an HTML file.
const { chromium } = require("playwright");
const fs = require("fs");
const path = require("path");

const [url, outDir = "e2e/out", saveDir, live] = process.argv.slice(2);
fs.mkdirSync(outDir, { recursive: true });
const results = [];
const check = (name, ok, detail = "") => {
  results.push({ name, ok });
  console.log(`${ok ? "PASS" : "FAIL"}  ${name}${detail ? "  — " + String(detail).slice(0, 300) : ""}`);
};

const msg = (id, parent, role, content, extra = {}) => ({ id, parent, children: [], role, content, created: Date.now(), ...extra });
function buildChat(id, title, nodes) {
  const messages = { root: { id: "root", children: [], sel: null } };
  for (const n of nodes) {
    messages[n.id] = n;
    messages[n.parent].children.push(n.id);
    messages[n.parent].sel = n.id;
  }
  return { id, title, created: Date.now(), updated: Date.now(), messages, pinned: false, modelName: "Qwen3 0.6B" };
}

const PAGE = `<!DOCTYPE html>
<html lang="en">
<head><meta charset="utf-8"><title>Hello</title></head>
<body><h1>Hello from RabAI</h1></body>
</html>`;
const REPLY = `Here's your page:

\`\`\`html index.html
${PAGE}
\`\`\`

And a small stylesheet to go with it.

**styles.css**
\`\`\`css
body { font-family: sans-serif; }
h1 { color: tomato; }
\`\`\`

To run it, double-click the file. A plain snippet stays a snippet:

\`\`\`js
console.log("hi");
\`\`\``;

(async () => {
  const browser = await chromium.launch();
  const page = await browser.newPage({ viewport: { width: 1280, height: 860 } });
  const errors = [];
  page.on("pageerror", (e) => errors.push(e.message));
  const shot = (n) => page.screenshot({ path: path.join(outDir, n + ".png") });

  await page.goto(url);
  await page.waitForSelector(".sidebar", { timeout: 30000 });

  // ---- the renderer on its own ----
  const unit = await page.evaluate(async () => {
    const { renderInto } = await import("/js/markdown.js");
    const r = (text, opts, streaming = false) => {
      const el = document.createElement("div");
      renderInto(el, text, streaming, opts);
      return [...el.querySelectorAll(".file-block")].map((b) => ({ name: b.dataset.name, disabled: b.querySelector(".file-download").disabled, open: !!b.querySelector(".file-open"), kind: b.querySelector(".file-kind").textContent }));
    };
    return {
      info: r("```python app.py\nprint(1)\n```"),
      attr: r('```js title="main.js"\nlet a = 1;\n```'),
      bare: r("```notes.txt\nhello\nworld\n```"),
      label: r("index.html:\n\n```html\n<p>x</p>\n```"),
      heading: r("### `data.csv`\n```csv\na,b\n1,2\n```"),
      plain: r("```js\nlet a = 1;\nlet b = 2;\n```"),
      wanted: r("```html\n<p>a</p>\n<p>b</p>\n```\n\n```html\n<p>c</p>\n<p>d</p>\n```", { wantFile: true }),
      oneLiner: r("```bash\nls\n```", { wantFile: true }),
      streaming: r("```html page.html\n<p>still writ", {}, true),
      reasoning: r("```html page.html\n<p>x</p>\n```", { files: false }),
      exe: r("```python run.py\nprint(1)\n```"),
    };
  });
  const names = (k) => unit[k].map((b) => b.name).join(",");
  check("a file name after the language makes a file", names("info") === "app.py", JSON.stringify(unit.info));
  check("title=\"…\" names a file", names("attr") === "main.js");
  check("a bare file name as the language makes a file", names("bare") === "notes.txt");
  check("a \"name:\" line before the code names it", names("label") === "index.html");
  check("a heading with a file name names it", names("heading") === "data.csv");
  check("a plain snippet stays a code block", unit.plain.length === 0);
  check("asked-for files get sensible names", names("wanted") === "index.html,index-2.html", names("wanted"));
  check("one-line commands are not files", unit.oneLiner.length === 0);
  check("a file still being written can't be saved yet", unit.streaming.length === 1 && unit.streaming[0].disabled && /Writing/.test(unit.streaming[0].kind), JSON.stringify(unit.streaming));
  check("thinking text never makes files", unit.reasoning.length === 0);
  check("HTML can be opened, scripts only downloaded", unit.info[0].open === false && unit.label[0].open === true);
  check("the card shows the kind and size", /HTML · \d+ B/.test(unit.label[0].kind), unit.label[0].kind);

  // ---- a saved chat with file results ----
  const chat = buildChat("files", "Hello page", [
    msg("u1", "root", "user", "Make me a hello world page as an HTML file"),
    msg("a1", "u1", "assistant", REPLY, { model: "Qwen3 0.6B", status: "done", wantFile: true, stats: { tps: 9, n: 120 } }),
  ]);
  const other = buildChat("other", "Other chat", [msg("o1", "root", "user", "Hi"), msg("o2", "o1", "assistant", "Hello!", { status: "done" })]);
  for (const c of [other, chat])
    await page.evaluate(async (c) => {
      await fetch("/api/chats/" + c.id, { method: "PUT", headers: { "Content-Type": "application/json" }, body: JSON.stringify(c) });
    }, c);
  await page.reload();
  await page.locator(".chat-item", { hasText: "Hello page" }).first().click();
  await page.waitForSelector(".turn.assistant .file-block", { timeout: 15000 });
  await page.waitForTimeout(300);
  await shot("f01-file-cards");
  const cards = await page.locator(".turn.assistant .file-block").evaluateAll((els) => els.map((e) => e.dataset.name));
  check("the file-name line above a card is hidden", !(await page.locator(".turn.assistant .md-block:not(.file-label)", { hasText: /^styles\.css$/ }).count()));
  check("the reply shows both files as cards", cards.join(",") === "index.html,styles.css", cards.join(","));
  check("the plain snippet keeps the normal code look", (await page.locator(".turn.assistant .code-block:not(.file-block)").count()) === 1);

  // Nothing overlaps inside the card head.
  const overlap = await page.locator(".file-head").first().evaluate((head) => {
    const parts = [...head.querySelectorAll(".file-meta, .file-actions")].map((e) => e.getBoundingClientRect());
    const h = head.getBoundingClientRect();
    return parts[0].right <= parts[1].left + 1 && parts.every((r) => r.right <= h.right + 1 && r.left >= h.left - 1);
  });
  check("the card head doesn't overlap", overlap);

  await page.getByRole("button", { name: "Download index.html" }).click();
  await page.waitForSelector(".toast", { timeout: 10000 });
  const toastText = await page.locator(".toast").first().textContent();
  const saved = path.join(saveDir, "index.html");
  check("Download saves the file", fs.existsSync(saved) && fs.readFileSync(saved, "utf8") === PAGE, toastText);
  check("a toast offers to show it in the folder", /Saved index\.html/.test(toastText) && /Show in folder/.test(toastText), toastText);

  const opened = await page.evaluate(async () => {
    const r = await fetch("/api/files/open", { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ name: "../../evil name.html", content: "<p>x</p>" }) });
    return r.json();
  });
  check("Open writes a safe copy inside RabAI's folder", opened.path && /files[\\/][0-9a-f]+[\\/]evil name\.html$/.test(opened.path) && (/^[A-Z]:\\/.test(opened.path) || fs.readFileSync(opened.path, "utf8") === "<p>x</p>"), JSON.stringify(opened));
  const refused = await page.evaluate(async () => (await fetch("/api/files/open", { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ name: "run.bat", content: "echo" }) })).status);
  check("programs are never opened", refused === 400);
  await page.getByRole("button", { name: "Open index.html" }).click();
  await page.waitForTimeout(500);
  check("the Open button works", !(await page.locator(".toast.error").count()));

  // Each chat keeps its own draft.
  await page.locator("#composer-input").fill("half-written question");
  await page.locator(".chat-item", { hasText: "Other chat" }).first().click();
  await page.waitForTimeout(500);
  const fresh = await page.locator("#composer-input").inputValue();
  await page.locator(".chat-item", { hasText: "Hello page" }).first().click();
  await page.waitForTimeout(500);
  const back = await page.locator("#composer-input").inputValue();
  check("drafts stay with their chat", fresh === "" && back === "half-written question", JSON.stringify([fresh, back]));
  await page.locator("#composer-input").fill("");

  // Dark theme and a narrow window.
  await page.evaluate(() => document.documentElement.setAttribute("data-theme", "dark"));
  await shot("f02-file-cards-dark");
  await page.setViewportSize({ width: 420, height: 860 });
  await page.waitForTimeout(300);
  await shot("f03-file-cards-narrow");
  const fits = await page.locator(".file-block").first().evaluate((b) => b.scrollWidth <= b.clientWidth + 1 && [...b.querySelectorAll(".file-btn")].every((x) => x.getBoundingClientRect().right <= b.getBoundingClientRect().right + 1));
  check("cards fit a narrow window", fits);
  await page.setViewportSize({ width: 1280, height: 860 });
  await page.evaluate(() => document.documentElement.setAttribute("data-theme", "light"));

  // ---- a real model ----
  if (live) {
    await page.goto(url);
    await page.waitForSelector(".center-card", { timeout: 30000 });
    await page.getByRole("button", { name: "Add model files" }).click();
    await page.waitForSelector(".hero-title", { timeout: 300000 });
    await page.locator("#composer-input").fill("Write a tiny hello world web page and give it to me as an HTML file.");
    await page.keyboard.press("Enter");
    await page.waitForSelector(".turn.assistant .file-block:not(.writing)", { timeout: 300000 }).catch(() => {});
    await page.waitForSelector('[aria-label="Send message"]', { timeout: 300000 }).catch(() => {});
    await page.waitForTimeout(500);
    await shot("f04-live");
    const liveCards = await page.locator(".turn.assistant .file-block").evaluateAll((els) => els.map((e) => e.dataset.name));
    check("a real model's HTML comes back as a file", liveCards.some((n) => /\.html?$/.test(n)), liveCards.join(","));
  }

  check("no page errors", errors.length === 0, errors.join(" | "));
  await browser.close();
  const failed = results.filter((r) => !r.ok).length;
  console.log(`\n${results.length - failed}/${results.length} checks passed`);
  process.exit(failed ? 1 : 0);
})().catch((e) => {
  console.error(e);
  process.exit(1);
});
