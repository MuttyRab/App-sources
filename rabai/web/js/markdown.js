// Markdown rendering: GitHub-flavored Markdown, code highlighting, math, and
// an incremental renderer that only rebuilds the blocks that changed while a
// reply streams in (important on slow CPUs).
import { Marked } from "../vendor/marked.esm.js";
import DOMPurify from "../vendor/purify.es.mjs";
import { escapeHtml } from "./util.js";
import { icon } from "./icons.js";

const LANG_ALIASES = { js: "javascript", ts: "typescript", py: "python", sh: "bash", shell: "bash", zsh: "bash", ps1: "powershell", yml: "yaml", md: "markdown", "c++": "cpp", "c#": "csharp", cs: "csharp", rs: "rust", golang: "go", html: "xml", vue: "xml", jsonc: "json" };

class LRU {
  constructor(max) {
    this.max = max;
    this.map = new Map();
  }
  get(k) {
    const v = this.map.get(k);
    if (v !== undefined) {
      this.map.delete(k);
      this.map.set(k, v);
    }
    return v;
  }
  set(k, v) {
    this.map.set(k, v);
    if (this.map.size > this.max) this.map.delete(this.map.keys().next().value);
  }
}

const hlCache = new LRU(400);
const mathCache = new LRU(400);

function highlight(code, lang) {
  const hljs = window.hljs;
  const l = LANG_ALIASES[lang] || lang;
  const key = l + "\u0000" + code;
  const hit = hlCache.get(key);
  if (hit) return hit;
  let out;
  try {
    if (hljs && l && hljs.getLanguage(l)) out = hljs.highlight(code, { language: l, ignoreIllegals: true }).value;
    else if (hljs && code.length < 20000) out = hljs.highlightAuto(code).value;
  } catch {}
  out = out || escapeHtml(code);
  hlCache.set(key, out);
  return out;
}

function renderMath(tex, display) {
  const key = (display ? "D" : "I") + tex;
  const hit = mathCache.get(key);
  if (hit) return hit;
  let out;
  if (window.katex) {
    try {
      out = window.katex.renderToString(tex, { displayMode: display, throwOnError: false, output: "htmlAndMathml", strict: "ignore" });
    } catch {}
  }
  out = out || `<code class="math-fallback">${escapeHtml(tex)}</code>`;
  mathCache.set(key, out);
  return out;
}

// Streaming state for the current render pass.
let streamingLastCode = false;

const marked = new Marked({ gfm: true, breaks: true });

marked.use({
  extensions: [
    {
      name: "mathBlock",
      level: "block",
      start: (src) => src.match(/\$\$|\\\[/)?.index,
      tokenizer(src) {
        const m = /^\$\$([\s\S]+?)\$\$/.exec(src) || /^\\\[([\s\S]+?)\\\]/.exec(src);
        if (m) return { type: "mathBlock", raw: m[0], text: m[1].trim() };
      },
      renderer: (t) => `<div class="math-block">${renderMath(t.text, true)}</div>`,
    },
    {
      name: "mathInline",
      level: "inline",
      start: (src) => src.match(/\$|\\\(/)?.index,
      tokenizer(src) {
        let m = /^\\\(([\s\S]+?)\\\)/.exec(src);
        if (m) return { type: "mathInline", raw: m[0], text: m[1].trim() };
        m = /^\$\$([^$]+?)\$\$/.exec(src);
        if (m) return { type: "mathInline", raw: m[0], text: m[1].trim(), display: true };
        // $x$: no space just inside the dollars, and not followed by a digit
        // (so "$5 and $10" stays plain text).
        m = /^\$(?!\s)((?:\\\$|[^$\n])+?)(?<!\s)\$(?!\d)/.exec(src);
        if (m) return { type: "mathInline", raw: m[0], text: m[1] };
      },
      renderer: (t) => renderMath(t.text, !!t.display),
    },
  ],
  renderer: {
    code({ text, lang, raw }) {
      let language = (lang || "").trim().split(/\s+/)[0].toLowerCase();
      const open = streamingLastCode && !/(```|~~~)\s*$/.test(raw.trimEnd());
      const name = currentFileName;
      if (name && (!language || FILE_NAME.test(language))) language = EXT_LANG[extOf(name)] || "";
      const body = open ? escapeHtml(text) : highlight(text, language);
      const copy = `<button type="button" class="code-copy" aria-label="Copy code">${icon("copy", 16)}<span>Copy</span></button>`;
      const code = `<pre><code class="hljs${language ? " language-" + escapeHtml(language) : ""}">${body}</code></pre>`;
      if (name) return fileBlock(name, text, open, copy, code);
      const label = escapeHtml(language || "text");
      return `<div class="code-block"><div class="code-head"><span class="code-lang">${label}</span>${copy}</div>${code}</div>`;
    },
    html({ text }) {
      return escapeHtml(text);
    },
    table(token) {
      const head = token.header.map((c) => `<th${c.align ? ` style="text-align:${c.align}"` : ""}>${this.parser.parseInline(c.tokens)}</th>`).join("");
      const rows = token.rows
        .map((r) => "<tr>" + r.map((c) => `<td${c.align ? ` style="text-align:${c.align}"` : ""}>${this.parser.parseInline(c.tokens)}</td>`).join("") + "</tr>")
        .join("");
      return `<div class="table-wrap"><table><thead><tr>${head}</tr></thead><tbody>${rows}</tbody></table></div>`;
    },
    link({ href, title, tokens }) {
      const text = this.parser.parseInline(tokens);
      const safe = /^(https?:|mailto:)/i.test(href || "") ? href : null;
      if (!safe) return text;
      return `<a href="${escapeHtml(safe)}" target="_blank" rel="noopener noreferrer"${title ? ` title="${escapeHtml(title)}"` : ""}>${text}</a>`;
    },
    image({ text }) {
      return escapeHtml(text ? `[image: ${text}]` : "");
    },
  },
});

const PURIFY = { ADD_ATTR: ["target"], FORBID_TAGS: ["style", "form", "input", "textarea", "select", "iframe"] };

function sanitize(html) {
  return DOMPurify.sanitize(html, PURIFY);
}

// ---------- files in replies ----------
// A code block becomes a downloadable file (like ChatGPT's file results) when
// it is named: ```html index.html, ```index.html, a "index.html:" line just
// before it, or when the user asked for a file.

const FILE_NAME = /^[\w][\w.\- ]{0,80}\.[a-z0-9]{1,8}$/i;
const EXT_LANG = { html: "html", htm: "html", css: "css", js: "javascript", mjs: "javascript", ts: "typescript", tsx: "typescript", jsx: "javascript", py: "python", json: "json", csv: "csv", tsv: "csv", md: "markdown", txt: "text", sh: "bash", ps1: "powershell", bat: "bat", xml: "xml", svg: "xml", yaml: "yaml", yml: "yaml", sql: "sql", java: "java", c: "c", h: "c", cpp: "cpp", cs: "csharp", go: "go", rs: "rust", rb: "ruby", php: "php", toml: "toml", ini: "ini", swift: "swift", kt: "kotlin", lua: "lua", r: "r" };
const LANG_EXT = { html: "html", xml: "xml", css: "css", javascript: "js", js: "js", typescript: "ts", ts: "ts", python: "py", py: "py", json: "json", csv: "csv", markdown: "md", md: "md", text: "txt", txt: "txt", plaintext: "txt", bash: "sh", sh: "sh", shell: "sh", zsh: "sh", powershell: "ps1", ps1: "ps1", bat: "bat", sql: "sql", yaml: "yaml", yml: "yaml", java: "java", c: "c", cpp: "cpp", "c++": "cpp", csharp: "cs", cs: "cs", go: "go", golang: "go", rust: "rs", rs: "rs", ruby: "rb", php: "php", svg: "svg", jsx: "jsx", tsx: "tsx", toml: "toml", ini: "ini", swift: "swift", kotlin: "kt", lua: "lua", r: "r", vue: "vue" };
const BASE_NAME = { html: "index", css: "styles", js: "script", ts: "script", jsx: "App", tsx: "App", py: "main", json: "data", csv: "data", md: "document", txt: "notes", sh: "script", ps1: "script", bat: "script", sql: "query", yaml: "config", toml: "config", ini: "config", svg: "image", xml: "data" };
const KIND = { html: "HTML", htm: "HTML", css: "CSS", js: "JavaScript", ts: "TypeScript", py: "Python", json: "JSON", csv: "Spreadsheet (CSV)", tsv: "Spreadsheet (TSV)", md: "Markdown", txt: "Text", sh: "Shell script", ps1: "PowerShell", bat: "Batch file", xml: "XML", svg: "SVG image", yaml: "YAML", yml: "YAML", sql: "SQL" };
const OPENABLE = new Set(["html", "htm", "svg", "txt", "md", "csv", "tsv", "json", "xml", "log", "css", "yaml", "yml", "ini", "toml"]);

let currentFileName = "";
let labelIndex = -1;

const extOf = (name) => (name.match(/\.([a-z0-9]+)$/i)?.[1] || "").toLowerCase();

function fileBlock(name, text, writing, copy, code) {
  const ext = extOf(name);
  const kind = KIND[ext] || ext.toUpperCase() + " file";
  const bytes = new TextEncoder().encode(text).length;
  const size = bytes < 1024 ? `${bytes} B` : bytes < 1048576 ? `${(bytes / 1024).toFixed(bytes < 10240 ? 1 : 0)} KB` : `${(bytes / 1048576).toFixed(1)} MB`;
  const cls = { html: "web", htm: "web", svg: "web", css: "web", csv: "sheet", tsv: "sheet", json: "data", xml: "data", md: "doc", txt: "doc", py: "code", js: "code", ts: "code" }[ext] || "code";
  const ico = { sheet: "file-spreadsheet", doc: "file-text", web: "file-code", data: "file-code" }[cls] || "file-code";
  const dis = writing ? " disabled" : "";
  const openBtn = OPENABLE.has(ext) ? `<button type="button" class="file-btn file-open" aria-label="Open ${escapeHtml(name)}"${dis}>${icon("external-link", 16)}<span>Open</span></button>` : "";
  return `<div class="code-block file-block${writing ? " writing" : ""}" data-name="${escapeHtml(name)}"><div class="file-head"><span class="file-ico ${cls}">${icon(ico, 20)}</span><span class="file-meta"><span class="file-name">${escapeHtml(name)}</span><span class="file-kind">${writing ? "Writing…" : escapeHtml(`${kind} · ${size}`)}</span></span><span class="file-actions">${copy}${openBtn}<button type="button" class="file-btn file-download primary" aria-label="Download ${escapeHtml(name)}"${dis}>${icon("download", 16)}<span>Download</span></button></span></div>${code}</div>`;
}

/** The file name a code token should have, if it's a file. */
function fileNameFor(tokens, i, wantFile) {
  const t = tokens[i];
  const info = (t.lang || "").trim();
  const attr = info.match(/\b(?:file(?:name)?|title|name)=["']?([^"'\s]+)["']?/i);
  if (attr && FILE_NAME.test(attr[1])) return attr[1];
  const parts = info.split(/\s+/);
  if (parts[1] && FILE_NAME.test(parts[1]) && !parts[1].includes(" ")) return parts[1];
  if (parts[0] && FILE_NAME.test(parts[0]) && EXT_LANG[extOf(parts[0])]) return parts[0];
  // A label just before the block: "index.html:", "**index.html**", "### `app.py`".
  for (let j = i - 1; j >= 0; j--) {
    const p = tokens[j];
    if (p.type === "space") continue;
    if (p.type === "heading" || p.type === "paragraph") {
      const m = p.raw.trim().match(/^(?:#{1,6}\s*)?(?:file(?:name)?\s*:\s*)?[*_`]*([\w][\w.\-]{0,80}\.[a-z0-9]{1,8})[*_`]*:?$/i);
      if (m && EXT_LANG[extOf(m[1])]) {
        labelIndex = j; // the card shows the name, so the label line is hidden
        return m[1];
      }
    }
    break;
  }
  if (!wantFile) return "";
  const lang = parts[0].toLowerCase();
  const ext = LANG_EXT[lang];
  if (!ext || (t.text || "").split("\n").length < 2) return "";
  // Name it after its kind, numbering repeats: index.html, index-2.html.
  let n = 0;
  for (let j = 0; j < i; j++) if (tokens[j].type === "code" && LANG_EXT[(tokens[j].lang || "").trim().split(/\s+/)[0].toLowerCase()] === ext) n++;
  const base = BASE_NAME[ext] || "file";
  return n ? `${base}-${n + 1}.${ext}` : `${base}.${ext}`;
}

/** Renders Markdown to sanitized HTML in one go (for finished messages). */
export function renderMarkdown(text) {
  streamingLastCode = false;
  return sanitize(marked.parse(text || ""));
}

/**
 * Renders Markdown into el, reusing the DOM of top-level blocks that haven't
 * changed since the previous call. Returns the element.
 */
export function renderInto(el, text, streaming = false, opts = {}) {
  const tokens = marked.lexer(text || "");
  const prev = el._mdRaw || [];
  let same = 0;
  while (same < prev.length && same < tokens.length && prev[same] === tokens[same].raw && !(streaming && same === tokens.length - 1)) same++;
  // Drop blocks from the first changed one onward.
  while (el.children.length > same) el.lastElementChild.remove();
  for (let i = same; i < tokens.length; i++) {
    const t = tokens[i];
    if (t.type === "space") {
      el.append(blockEl(""));
      continue;
    }
    streamingLastCode = streaming && i === tokens.length - 1 && t.type === "code";
    labelIndex = -1;
    currentFileName = t.type === "code" && opts.files !== false ? fileNameFor(tokens, i, !!opts.wantFile) : "";
    const part = [t];
    part.links = tokens.links;
    el.append(blockEl(sanitize(marked.parser(part))));
    if (labelIndex >= 0) el.children[labelIndex]?.classList.add("file-label");
  }
  streamingLastCode = false;
  currentFileName = "";
  el._mdRaw = tokens.map((t) => t.raw);
  return el;
}

function blockEl(html) {
  const d = document.createElement("div");
  d.className = "md-block";
  d.innerHTML = html;
  return d;
}

/** Resets the incremental cache (when a message is re-rendered from scratch). */
export function resetRender(el) {
  el._mdRaw = null;
  el.replaceChildren();
}
