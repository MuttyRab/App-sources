// "Copy page layout": a read-only text map of what is on screen, so a layout
// problem can be pasted to Claude and fixed in the next version.
(function () {
  var out = [], n = 0, vh = innerHeight, vw = innerWidth;
  function pad(dep) { return Array(Math.min(dep, 30) + 1).join(' '); }
  function tag(e) {
    var s = e.tagName.toLowerCase();
    if (e.id) s += '#' + e.id;
    if (e.getAttribute('role')) s += '[r=' + e.getAttribute('role') + ']';
    if (e.getAttribute('data-testid')) s += '[t=' + e.getAttribute('data-testid') + ']';
    return s;
  }
  function walk(e, dep) {
    if (n > 700) return;
    var r = e.getBoundingClientRect();
    var box = ' ' + Math.round(r.left) + ',' + Math.round(r.top) + ' ' + Math.round(r.width) + 'x' + Math.round(r.height);
    var off = r.width > 0 && (r.right <= 0 || r.left >= vw || r.bottom <= -vh || r.top >= vh * 3);
    // X scrolls the whole page, so html/body and the big wrappers can sit far above
    // the screen while their contents overflow onto it. Only skip boxes whose
    // contents fit inside them.
    if (off && dep > 0 && e.scrollHeight <= e.clientHeight + 4 && e.scrollWidth <= e.clientWidth + 4) {
      out.push(pad(dep) + '[offscreen] ' + tag(e) + box); n++; return;
    }
    if (off) { out.push(pad(dep) + '[box offscreen, contents may show] ' + tag(e) + box); n++; }
    if (!off && r.width >= 8 && r.height >= 8) {
      var cs = getComputedStyle(e), t = '';
      if (e.childElementCount === 0) t = (e.textContent || '').trim().slice(0, 18);
      out.push(pad(dep) + tag(e) + box +
        (cs.position !== 'static' ? ' p=' + cs.position : '') +
        (cs.overflowY !== 'visible' ? ' oy=' + cs.overflowY : '') +
        (cs.overflowX !== 'visible' ? ' ox=' + cs.overflowX : '') +
        (e.scrollHeight > e.clientHeight + 4 ? ' sh=' + e.scrollHeight : '') +
        ' fs=' + parseFloat(cs.fontSize) +
        ((cs.backdropFilter && cs.backdropFilter !== 'none') ? ' blur' : '') +
        (e.hasAttribute('data-xq-solid') ? ' solid-by-app' : '') +
        (parseFloat(cs.opacity) < 1 ? ' op=' + cs.opacity : '') +
        (e.tagName === 'VIDEO' ? ' video' : '') +
        (t ? ' "' + t + '"' : ''));
      n++;
    }
    for (var c = e.firstElementChild; c; c = c.nextElementSibling) walk(c, dep + 1);
  }
  if (document.body) walk(document.body, 0);
  var W = window, de = document.documentElement, bs = document.body ? getComputedStyle(document.body) : {};
  var vm = document.querySelector('meta[name=viewport]');
  return 'X app v' + (W.__xqVer || '?') + ' ' + location.host + location.pathname + ' ' + vw + 'x' + vh +
    ' dpr=' + devicePixelRatio + ' helper=' + (typeof W.__xqApply) +
    ' ua=' + (navigator.userAgent.match(/Chrome\/[0-9.]+/) || ['?'])[0] +
    '\npage: scrollY=' + Math.round(scrollY) + ' docH=' + de.scrollHeight + ' docW=' + de.scrollWidth +
    ' htmlOverflow=' + getComputedStyle(de).overflow + ' bodyOverflow=' + bs.overflow + ' bodyH=' + bs.height + ' htmlFont=' + getComputedStyle(de).fontSize +
    ' viewport=' + (vm ? vm.getAttribute('content') : 'none') + ' cfg=' + JSON.stringify(W.__xqCfg || null) +
    '\n' + out.join('\n');
})()
