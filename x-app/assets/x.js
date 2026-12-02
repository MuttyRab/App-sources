// Page helper injected into x.com by the X app. Settings arrive in window.__xqCfg
// before this runs. Rule carried over from the Code app (its 1.44 fix): never
// touch X's popup layer (#layers) or anything with a menu/dialog/listbox/
// presentation role, so menus, sheets, hover cards and toasts behave exactly
// as X built them.
(function () {
  var w = window, d = document;
  // Injected again after every page change: just pick up new settings.
  if (w.__xqApply) { w.__xqApply(); return; }
  var C = w.__xqCfg || {};
  var POPUP = '#layers,[role=menu],[role=dialog],[role=alertdialog],[role=listbox],[role=presentation],[role=tooltip],[data-testid=sheetDialog]';
  function inPopup(n) { return !!(n && n.closest && n.closest(POPUP)); }
  function onScreen(n) {
    var b = n.getBoundingClientRect();
    return b.width > 0 && b.height > 0 && b.right > 0 && b.left < innerWidth && b.bottom > 0 && b.top < innerHeight;
  }
  function call(fn, arg) { try { if (w.XApp) XApp[fn](arg); } catch (e) {} }

  // ---- Viewport: optional fixed layout width (Code app's "Layout width"), no pinch zoom.
  function viewport() {
    var h = d.head; if (!h) return;
    var m = d.querySelector('meta[name=viewport]');
    if (!m) { m = d.createElement('meta'); m.name = 'viewport'; h.appendChild(m); }
    if (m.__o === undefined) m.__o = m.getAttribute('content') || 'width=device-width,initial-scale=1';
    var W = C.width || 0, sw = screen.width, c;
    if (W > 0 && sw < W) {
      var k = (sw / W).toFixed(4);
      c = 'width=' + W + ',initial-scale=' + k + ',minimum-scale=' + k + ',maximum-scale=' + k + ',user-scalable=no';
    } else c = m.__o;
    if (m.getAttribute('content') !== c) m.setAttribute('content', c);
  }

  // ---- Style: touch feel, no sideways page drift, smooth mode.
  function style(id, on, css) {
    var s = d.getElementById(id);
    if (on) {
      if (!s) { s = d.createElement('style'); s.id = id; (d.head || d.documentElement).appendChild(s); }
      if (s.textContent !== css) s.textContent = css;
    } else if (s) s.remove();
  }
  function styles() {
    style('__xq_base', true,
      'html{-webkit-tap-highlight-color:transparent;touch-action:manipulation}' +
      'html,body{overflow-x:clip!important}' +
      'button,[role=button],[role=tab],[role=menuitem],[role=link][data-testid],nav,header{-webkit-user-select:none;user-select:none;-webkit-touch-callout:none}' +
      'pre{white-space:pre-wrap!important;overflow-wrap:anywhere!important}' +
      '[data-xq-solid]{-webkit-backdrop-filter:none!important;backdrop-filter:none!important}');
    style('__xq_smooth', !!C.smooth, '*,*::before,*::after{scroll-behavior:auto!important}');
  }

  // ---- Smooth mode: X blurs what scrolls under its top and bottom bars. Blur is
  // expensive on small phones, so bars that stick to the screen edge get a solid
  // background instead. Popups are left alone.
  var bg = '', blurSel = '', blurAt = 0, blurRules = -1;
  function findBlurRules() {
    // X styles with small generated class names; find the ones that blur.
    var now = Date.now();
    if (now - blurAt < 5000) return;
    blurAt = now;
    var total = 0, sels = [];
    [].forEach.call(d.styleSheets, function (sh) {
      var rs; try { rs = sh.cssRules; } catch (e) { return; }
      if (!rs) return;
      total += rs.length;
      for (var i = 0; i < rs.length; i++) {
        var r = rs[i];
        if (r.style && (r.style.backdropFilter || r.style.webkitBackdropFilter) && r.selectorText) sels.push(r.selectorText);
      }
    });
    if (total === blurRules) return;
    blurRules = total;
    blurSel = sels.join(',');
  }
  function solidBars() {
    if (!C.smooth || !d.body) return;
    findBlurRules();
    var list = [];
    try { if (blurSel) list = d.querySelectorAll(blurSel); } catch (e) { blurSel = ''; }
    var H = innerHeight;
    for (var i = 0; i < list.length && i < 60; i++) {
      var e = list[i];
      if (e.__xqs) continue;
      e.__xqs = 1;
      if (inPopup(e)) continue;
      var pinned = false;
      for (var a = e, k = 0; a && a !== d.body && k < 5; a = a.parentElement, k++) {
        var p = getComputedStyle(a).position;
        if (p === 'sticky' || p === 'fixed') { pinned = true; break; }
      }
      if (!pinned) { e.__xqs = 0; continue; }
      var r = e.getBoundingClientRect();
      if (r.top > 80 && r.bottom < H - 80) { e.__xqs = 0; continue; }
      e.setAttribute('data-xq-solid', '');
      if (bg) e.style.setProperty('background-color', bg, 'important');
    }
  }

  // ---- Status bar colour follows X's theme (Light / Dim / Lights out).
  function theme() {
    try {
      var c = getComputedStyle(d.body).backgroundColor;
      if (c && c !== 'rgba(0, 0, 0, 0)' && c !== bg) {
        bg = c;
        call('theme', c);
        [].forEach.call(d.querySelectorAll('[data-xq-solid]'), function (e) { e.style.setProperty('background-color', bg, 'important'); });
      }
    } catch (e) {}
  }

  // ---- Unread count from the tab title, e.g. "(3) Home / X".
  var lastUnread = -1;
  function unread() {
    var m = /^\((\d+)\+?\)/.exec(d.title || '');
    var n = m ? parseInt(m[1], 10) : 0;
    if (n !== lastUnread) { lastUnread = n; call('unread', String(n)); }
  }
  w.__xqUnread = function () { unread(); return lastUnread; };

  // ---- Share and copy go through Android (X's "Copy link" and "Share post").
  try {
    navigator.share = function (o) { call('share', JSON.stringify(o || {})); return Promise.resolve(); };
    navigator.canShare = function () { return true; };
  } catch (e) {}
  try {
    var wt = function (t) { call('copy', String(t)); return Promise.resolve(); };
    if (navigator.clipboard) navigator.clipboard.writeText = wt;
    else Object.defineProperty(navigator, 'clipboard', { configurable: true, value: { writeText: wt, readText: function () { return Promise.reject(new Error('unsupported')); } } });
  } catch (e) {}

  // ---- Lighter typing: no spellcheck squiggles in the post box (smooth mode).
  function typing() {
    if (!C.smooth) return;
    [].forEach.call(d.querySelectorAll('[contenteditable=true]:not([spellcheck]),textarea:not([spellcheck])'), function (e) { e.setAttribute('spellcheck', 'false'); });
  }

  // ---- Back button: close an open X popup first. Returns true if one was open.
  w.__xqClose = function () {
    var open = [].filter.call(d.querySelectorAll('#layers [role=menu],#layers [role=dialog],#layers [role=listbox],[data-testid=sheetDialog]'), onScreen);
    if (!open.length) return false;
    // One Escape only: it bubbles up to the page, and more than one could also
    // close whatever sits under the menu (like a post being written).
    var t = d.activeElement && d.activeElement !== d.documentElement ? d.activeElement : d.body;
    t.dispatchEvent(new KeyboardEvent('keydown', { key: 'Escape', code: 'Escape', keyCode: 27, which: 27, bubbles: true, cancelable: true }));
    return true;
  };

  // ---- Keep up with X as it changes pages without reloading.
  var tq = 0;
  function tick() {
    tq = 0;
    viewport(); styles(); theme(); unread(); typing();
    try { solidBars(); } catch (e) {}
  }
  function soon() { if (!tq) tq = setTimeout(tick, 400); }
  w.__xqApply = function () {
    C = w.__xqCfg || C;
    var s = d.getElementById('__xq_smooth'); if (s && !C.smooth) s.remove();
    [].forEach.call(d.querySelectorAll('[data-xq-solid]'), function (e) { e.removeAttribute('data-xq-solid'); e.style.removeProperty('background-color'); });
    if (blurSel) try { [].forEach.call(d.querySelectorAll(blurSel), function (e) { e.__xqs = 0; }); } catch (e) {}
    tick();
  };
  function watch() {
    new MutationObserver(soon).observe(d.documentElement, { childList: true, subtree: true });
  }
  if (d.documentElement) watch();
  w.addEventListener('resize', soon);
  tick();
  setTimeout(tick, 1500);
})();
