.class public Llite/code/qin/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Llite/code/qin/MainActivity$LiveBridge;,
        Llite/code/qin/MainActivity$Client;,
        Llite/code/qin/MainActivity$Chrome;,
        Llite/code/qin/MainActivity$Bridge;
    }
.end annotation


# static fields
.field private static final ACCENT:I = -0x2688a9

.field private static final APPLY_JS:Ljava/lang/String; = "(function(L){var d=document;function qmt(d){var best=null;[].forEach.call(d.querySelectorAll(\'button,[role=combobox],[aria-haspopup]\'),function(b){var t=(b.innerText||b.getAttribute(\'aria-label\')||\'\');if(/\\b(opus|sonnet|haiku|fable)\\b/i.test(t)&&t.length<80&&b.offsetParent!==null){if(!best||b.hasAttribute(\'aria-haspopup\'))best=b}});return best}function qmi(d){return [].slice.call(d.querySelectorAll(\'[role=option],[role=menuitemradio],[role=menuitem],[role=radio],[data-vaul-drawer] button,[role=dialog] button,[role=listbox]>*\'))}function qml(n){return (n.innerText||\'\').trim().split(\'\\n\').map(function(x){return x.trim()}).filter(Boolean)}function qmo(d){var out=[],seen={},tb=qmt(d),tt=tb?(tb.innerText||\'\'):\'\';qmi(d).forEach(function(n){var ls=qml(n);if(!ls.length)return;var l=ls[0];if(!/\\b(opus|sonnet|haiku|fable)\\b/i.test(ls.join(\' \'))||seen[l]||l.length>60)return;seen[l]=1;var c=n.getAttribute(\'aria-checked\')===\'true\'||n.getAttribute(\'aria-selected\')===\'true\'||n.getAttribute(\'data-state\')===\'checked\'||(tt&&tt.indexOf(l)>=0);out.push({l:l,s:ls.slice(1).join(\' \').slice(0,120),c:!!c})});return out}var QSEL=\'button,[role=option],[role=menuitemradio],[role=menuitemcheckbox],[role=menuitem],[role=radio],[role=switch],[role=tab],[role=checkbox]\';var QMR=/\\b(opus|sonnet|haiku|fable)\\b/i;function qsh(d){var c=[].filter.call(d.querySelectorAll(\'[data-vaul-drawer],[role=dialog],[role=menu],[role=listbox],[data-radix-popper-content-wrapper]\'),function(n){var b=n.getBoundingClientRect();return b.width>0&&b.height>0&&b.right>0&&b.left<innerWidth&&b.bottom>0&&b.top<innerHeight});return c[c.length-1]||null}function qitems(s){var all=[].slice.call(s.querySelectorAll(QSEL));return all.filter(function(n){if(/close|dismiss|back/i.test(n.getAttribute(\'aria-label\')||\'\'))return false;var p=n.parentElement;while(p&&p!==s){if(all.indexOf(p)>=0)return false;p=p.parentElement}var l=qml(n);return l.length&&l[0].length<=40})}function qsel(n){var a=function(k){return n.getAttribute(k)},ds=a(\'data-state\');return a(\'aria-checked\')===\'true\'||a(\'aria-selected\')===\'true\'||a(\'aria-pressed\')===\'true\'||ds===\'checked\'||ds===\'on\'||ds===\'active\'||!!n.querySelector(\'[data-state=checked],[aria-checked=true]\')}function qtitle(g,s){var e=g;for(var up=0;up<4&&e&&e!==s;up++){var p=e.previousElementSibling;while(p){var t=(p.innerText||\'\').trim();if(t&&t.length<=30&&t.indexOf(\'\\n\')<0&&!p.querySelector(QSEL)&&!p.matches(QSEL))return t;p=p.previousElementSibling}e=e.parentElement}return \'\'}function qread(d){var s=qsh(d);if(!s)return null;var it=qitems(s),tb=qmt(d),tt=tb?(tb.innerText||\'\'):\'\',groups=[],keys=[],mg={t:\'Model\',k:\'radio\',i:[]};it.forEach(function(n){var ls=qml(n),l=ls[0],item={l:l,s:ls.slice(1).join(\' \').slice(0,100),c:qsel(n)},role=n.getAttribute(\'role\')||\'\';if(QMR.test(ls.join(\' \'))){if(!mg.i.some(function(x){return x.l===l}))mg.i.push(item);return}var g=n.parentElement;while(g&&g!==s&&it.filter(function(x){return g.contains(x)}).length<2)g=g.parentElement;var ix=keys.indexOf(g);if(ix<0){keys.push(g);groups.push({t:qtitle(g,s)||\'Options\',k:/switch|checkbox/.test(role)?\'toggle\':\'radio\',i:[]});ix=groups.length-1}if(!groups[ix].i.some(function(x){return x.l===l}))groups[ix].i.push(item)});if(mg.i.length&&tt){var best=null;mg.i.forEach(function(x){var k=tt.indexOf(x.l);if(k>=0&&!/[0-9.]/.test(tt.charAt(k+x.l.length)||\'\')&&(!best||x.l.length>best.l.length))best=x});if(best)mg.i.forEach(function(x){x.c=(x===best)})}var out=[];if(mg.i.length)out.push(mg);groups.forEach(function(g){if(g.i.length)out.push(g)});return out}function qmopen(d,b){window.__qdrive=1;[].forEach.call(d.body.children,function(c){c.setAttribute(\'data-qkeep\',\'\')});d.documentElement.classList.add(\'__qh\');[\'pointerdown\',\'mousedown\',\'pointerup\',\'mouseup\'].forEach(function(t){var E=(t.indexOf(\'pointer\')===0&&window.PointerEvent)?PointerEvent:MouseEvent;b.dispatchEvent(new E(t,{bubbles:true,cancelable:true,button:0,pointerId:1,pointerType:\'mouse\',isPrimary:true}))});b.click()}function qmdone(d){setTimeout(function(){d.documentElement.classList.remove(\'__qh\');window.__qdrive=0},400)}function qmclose(d){if([].some.call(d.querySelectorAll(\'[data-vaul-drawer],[role=dialog],[role=menu],[role=listbox]\'),function(n){var b=n.getBoundingClientRect();return b.width>0&&b.height>0&&b.right>0&&b.left<innerWidth&&b.bottom>0&&b.top<innerHeight})){[d.activeElement||d.body,d.body,d].forEach(function(t){t.dispatchEvent(new KeyboardEvent(\'keydown\',{key:\'Escape\',code:\'Escape\',keyCode:27,bubbles:true}))})}};var b=qmt(d);if(!b)return \'none\';var i=0;function step(){if(i>=L.length){setTimeout(function(){try{if(!qsh(d))qmopen(d,qmt(d)||b)}catch(x){}setTimeout(function(){try{var r=qread(d);if(r&&r.length)QinLive.sheet(JSON.stringify(r))}catch(x){}qmclose(d);qmdone(d)},450)},250);return}if(!qsh(d))qmopen(d,qmt(d)||b);setTimeout(function(){var s=qsh(d);if(s){var it=qitems(s);for(var k=0;k<it.length;k++){if(qml(it[k])[0]===L[i]){it[k].click();break}}}i++;setTimeout(step,350)},450)}step();return \'applying\';})("

.field private static final CLOSE_OVERLAY_JS:Ljava/lang/String; = "(function(){var d=document;if(![].some.call(d.querySelectorAll(\'[data-vaul-drawer],[role=dialog],[role=menu],[role=listbox],[data-radix-popper-content-wrapper]\'),function(n){var b=n.getBoundingClientRect();return b.width>0&&b.height>0&&b.right>0&&b.left<innerWidth&&b.bottom>0&&b.top<innerHeight}))return false;[d.activeElement||d.body,d.body,d].forEach(function(t){t.dispatchEvent(new KeyboardEvent(\'keydown\',{key:\'Escape\',code:\'Escape\',keyCode:27,bubbles:true}))});return true})()"

.field private static final DRAFT_JS:Ljava/lang/String; = "(function(t){var d=document;var els=[].slice.call(d.querySelectorAll(\'textarea,[contenteditable=\"true\"]\')).filter(function(x){return x.offsetParent!==null});var e=els[els.length-1];if(!e)return \'none\';function val(){return e.tagName===\'TEXTAREA\'?e.value:e.innerText}function n(x){return x.replace(/\\s+/g,\' \').trim()}function end(){e.focus();if(e.tagName===\'TEXTAREA\'){e.selectionStart=e.selectionEnd=e.value.length}else{var r=d.createRange();r.selectNodeContents(e);r.collapse(false);var s=getSelection();s.removeAllRanges();s.addRange(r)}}if(!n(t))return \'ok\';if(n(val()).indexOf(n(t))>=0){end();return \'ok\'}end();if(e.tagName===\'TEXTAREA\'){var set=Object.getOwnPropertyDescriptor(HTMLTextAreaElement.prototype,\'value\').set;set.call(e,(e.value?e.value+\'\\n\':\'\')+t);e.dispatchEvent(new Event(\'input\',{bubbles:true}))}else{d.execCommand(\'insertText\',false,t)}return n(val()).indexOf(n(t))>=0?\'ok\':\'retry\'})("

.field private static final FIND_SCROLLERS:Ljava/lang/String; = "function qsc(d){var out=[];[].forEach.call(d.querySelectorAll(\'*\'),function(n){if(n.scrollHeight>n.clientHeight+40&&n.clientHeight>80){var s=getComputedStyle(n).overflowY;if(s===\'auto\'||s===\'scroll\')out.push(n)}});return out}"

.field private static final FOCUS_JS:Ljava/lang/String; = "(function(){var e=document.activeElement;while(e&&e.shadowRoot&&e.shadowRoot.activeElement)e=e.shadowRoot.activeElement;if(!e||e===document.body||e===document.documentElement)return -1;var r=e.getBoundingClientRect(),v=window.visualViewport,k=v?v.scale:1,o=v?v.offsetTop:0;return Math.round((r.bottom-o)*k*devicePixelRatio);})()"

.field private static final FRAMES_JS:Ljava/lang/String; = "(function(){var out=[];[].forEach.call(document.querySelectorAll(\'iframe\'),function(f){var r=f.getBoundingClientRect();if(r.width<40||r.height<40)return;var s=f.src||\'\';if(!/^https?:/.test(s))return;var t=(f.title||f.getAttribute(\'aria-label\')||\'\').trim();if(!t){try{t=new URL(s).host}catch(x){t=s}}out.push({t:t.slice(0,60),u:s,y:Math.round(r.top)})});return JSON.stringify(out)})()"

.field private static final GEN_APPLY_JS:Ljava/lang/String; = "(function(id,L){var d=document;function qmt(d){var best=null;[].forEach.call(d.querySelectorAll(\'button,[role=combobox],[aria-haspopup]\'),function(b){var t=(b.innerText||b.getAttribute(\'aria-label\')||\'\');if(/\\b(opus|sonnet|haiku|fable)\\b/i.test(t)&&t.length<80&&b.offsetParent!==null){if(!best||b.hasAttribute(\'aria-haspopup\'))best=b}});return best}function qmi(d){return [].slice.call(d.querySelectorAll(\'[role=option],[role=menuitemradio],[role=menuitem],[role=radio],[data-vaul-drawer] button,[role=dialog] button,[role=listbox]>*\'))}function qml(n){return (n.innerText||\'\').trim().split(\'\\n\').map(function(x){return x.trim()}).filter(Boolean)}function qmo(d){var out=[],seen={},tb=qmt(d),tt=tb?(tb.innerText||\'\'):\'\';qmi(d).forEach(function(n){var ls=qml(n);if(!ls.length)return;var l=ls[0];if(!/\\b(opus|sonnet|haiku|fable)\\b/i.test(ls.join(\' \'))||seen[l]||l.length>60)return;seen[l]=1;var c=n.getAttribute(\'aria-checked\')===\'true\'||n.getAttribute(\'aria-selected\')===\'true\'||n.getAttribute(\'data-state\')===\'checked\'||(tt&&tt.indexOf(l)>=0);out.push({l:l,s:ls.slice(1).join(\' \').slice(0,120),c:!!c})});return out}var QSEL=\'button,[role=option],[role=menuitemradio],[role=menuitemcheckbox],[role=menuitem],[role=radio],[role=switch],[role=tab],[role=checkbox]\';var QMR=/\\b(opus|sonnet|haiku|fable)\\b/i;function qsh(d){var c=[].filter.call(d.querySelectorAll(\'[data-vaul-drawer],[role=dialog],[role=menu],[role=listbox],[data-radix-popper-content-wrapper]\'),function(n){var b=n.getBoundingClientRect();return b.width>0&&b.height>0&&b.right>0&&b.left<innerWidth&&b.bottom>0&&b.top<innerHeight});return c[c.length-1]||null}function qitems(s){var all=[].slice.call(s.querySelectorAll(QSEL));return all.filter(function(n){if(/close|dismiss|back/i.test(n.getAttribute(\'aria-label\')||\'\'))return false;var p=n.parentElement;while(p&&p!==s){if(all.indexOf(p)>=0)return false;p=p.parentElement}var l=qml(n);return l.length&&l[0].length<=40})}function qsel(n){var a=function(k){return n.getAttribute(k)},ds=a(\'data-state\');return a(\'aria-checked\')===\'true\'||a(\'aria-selected\')===\'true\'||a(\'aria-pressed\')===\'true\'||ds===\'checked\'||ds===\'on\'||ds===\'active\'||!!n.querySelector(\'[data-state=checked],[aria-checked=true]\')}function qtitle(g,s){var e=g;for(var up=0;up<4&&e&&e!==s;up++){var p=e.previousElementSibling;while(p){var t=(p.innerText||\'\').trim();if(t&&t.length<=30&&t.indexOf(\'\\n\')<0&&!p.querySelector(QSEL)&&!p.matches(QSEL))return t;p=p.previousElementSibling}e=e.parentElement}return \'\'}function qread(d){var s=qsh(d);if(!s)return null;var it=qitems(s),tb=qmt(d),tt=tb?(tb.innerText||\'\'):\'\',groups=[],keys=[],mg={t:\'Model\',k:\'radio\',i:[]};it.forEach(function(n){var ls=qml(n),l=ls[0],item={l:l,s:ls.slice(1).join(\' \').slice(0,100),c:qsel(n)},role=n.getAttribute(\'role\')||\'\';if(QMR.test(ls.join(\' \'))){if(!mg.i.some(function(x){return x.l===l}))mg.i.push(item);return}var g=n.parentElement;while(g&&g!==s&&it.filter(function(x){return g.contains(x)}).length<2)g=g.parentElement;var ix=keys.indexOf(g);if(ix<0){keys.push(g);groups.push({t:qtitle(g,s)||\'Options\',k:/switch|checkbox/.test(role)?\'toggle\':\'radio\',i:[]});ix=groups.length-1}if(!groups[ix].i.some(function(x){return x.l===l}))groups[ix].i.push(item)});if(mg.i.length&&tt){var best=null;mg.i.forEach(function(x){var k=tt.indexOf(x.l);if(k>=0&&!/[0-9.]/.test(tt.charAt(k+x.l.length)||\'\')&&(!best||x.l.length>best.l.length))best=x});if(best)mg.i.forEach(function(x){x.c=(x===best)})}var out=[];if(mg.i.length)out.push(mg);groups.forEach(function(g){if(g.i.length)out.push(g)});return out}function qmopen(d,b){window.__qdrive=1;[].forEach.call(d.body.children,function(c){c.setAttribute(\'data-qkeep\',\'\')});d.documentElement.classList.add(\'__qh\');[\'pointerdown\',\'mousedown\',\'pointerup\',\'mouseup\'].forEach(function(t){var E=(t.indexOf(\'pointer\')===0&&window.PointerEvent)?PointerEvent:MouseEvent;b.dispatchEvent(new E(t,{bubbles:true,cancelable:true,button:0,pointerId:1,pointerType:\'mouse\',isPrimary:true}))});b.click()}function qmdone(d){setTimeout(function(){d.documentElement.classList.remove(\'__qh\');window.__qdrive=0},400)}function qmclose(d){if([].some.call(d.querySelectorAll(\'[data-vaul-drawer],[role=dialog],[role=menu],[role=listbox]\'),function(n){var b=n.getBoundingClientRect();return b.width>0&&b.height>0&&b.right>0&&b.left<innerWidth&&b.bottom>0&&b.top<innerHeight})){[d.activeElement||d.body,d.body,d].forEach(function(t){t.dispatchEvent(new KeyboardEvent(\'keydown\',{key:\'Escape\',code:\'Escape\',keyCode:27,bubbles:true}))})}};var b=d.querySelector(\'[data-qtrig=\"\'+id+\'\"]\');if(!b)return \'none\';qmopen(d,b);setTimeout(function(){var s=qsh(d);if(s){var it=qitems(s);for(var k=0;k<it.length;k++){if(qml(it[k])[0]===L){it[k].click();break}}}setTimeout(function(){qmclose(d);qmdone(d)},300)},450);return \'ok\'})("

.field private static final GEN_PROBE_JS:Ljava/lang/String; = "(function(id){var d=document;function qmt(d){var best=null;[].forEach.call(d.querySelectorAll(\'button,[role=combobox],[aria-haspopup]\'),function(b){var t=(b.innerText||b.getAttribute(\'aria-label\')||\'\');if(/\\b(opus|sonnet|haiku|fable)\\b/i.test(t)&&t.length<80&&b.offsetParent!==null){if(!best||b.hasAttribute(\'aria-haspopup\'))best=b}});return best}function qmi(d){return [].slice.call(d.querySelectorAll(\'[role=option],[role=menuitemradio],[role=menuitem],[role=radio],[data-vaul-drawer] button,[role=dialog] button,[role=listbox]>*\'))}function qml(n){return (n.innerText||\'\').trim().split(\'\\n\').map(function(x){return x.trim()}).filter(Boolean)}function qmo(d){var out=[],seen={},tb=qmt(d),tt=tb?(tb.innerText||\'\'):\'\';qmi(d).forEach(function(n){var ls=qml(n);if(!ls.length)return;var l=ls[0];if(!/\\b(opus|sonnet|haiku|fable)\\b/i.test(ls.join(\' \'))||seen[l]||l.length>60)return;seen[l]=1;var c=n.getAttribute(\'aria-checked\')===\'true\'||n.getAttribute(\'aria-selected\')===\'true\'||n.getAttribute(\'data-state\')===\'checked\'||(tt&&tt.indexOf(l)>=0);out.push({l:l,s:ls.slice(1).join(\' \').slice(0,120),c:!!c})});return out}var QSEL=\'button,[role=option],[role=menuitemradio],[role=menuitemcheckbox],[role=menuitem],[role=radio],[role=switch],[role=tab],[role=checkbox]\';var QMR=/\\b(opus|sonnet|haiku|fable)\\b/i;function qsh(d){var c=[].filter.call(d.querySelectorAll(\'[data-vaul-drawer],[role=dialog],[role=menu],[role=listbox],[data-radix-popper-content-wrapper]\'),function(n){var b=n.getBoundingClientRect();return b.width>0&&b.height>0&&b.right>0&&b.left<innerWidth&&b.bottom>0&&b.top<innerHeight});return c[c.length-1]||null}function qitems(s){var all=[].slice.call(s.querySelectorAll(QSEL));return all.filter(function(n){if(/close|dismiss|back/i.test(n.getAttribute(\'aria-label\')||\'\'))return false;var p=n.parentElement;while(p&&p!==s){if(all.indexOf(p)>=0)return false;p=p.parentElement}var l=qml(n);return l.length&&l[0].length<=40})}function qsel(n){var a=function(k){return n.getAttribute(k)},ds=a(\'data-state\');return a(\'aria-checked\')===\'true\'||a(\'aria-selected\')===\'true\'||a(\'aria-pressed\')===\'true\'||ds===\'checked\'||ds===\'on\'||ds===\'active\'||!!n.querySelector(\'[data-state=checked],[aria-checked=true]\')}function qtitle(g,s){var e=g;for(var up=0;up<4&&e&&e!==s;up++){var p=e.previousElementSibling;while(p){var t=(p.innerText||\'\').trim();if(t&&t.length<=30&&t.indexOf(\'\\n\')<0&&!p.querySelector(QSEL)&&!p.matches(QSEL))return t;p=p.previousElementSibling}e=e.parentElement}return \'\'}function qread(d){var s=qsh(d);if(!s)return null;var it=qitems(s),tb=qmt(d),tt=tb?(tb.innerText||\'\'):\'\',groups=[],keys=[],mg={t:\'Model\',k:\'radio\',i:[]};it.forEach(function(n){var ls=qml(n),l=ls[0],item={l:l,s:ls.slice(1).join(\' \').slice(0,100),c:qsel(n)},role=n.getAttribute(\'role\')||\'\';if(QMR.test(ls.join(\' \'))){if(!mg.i.some(function(x){return x.l===l}))mg.i.push(item);return}var g=n.parentElement;while(g&&g!==s&&it.filter(function(x){return g.contains(x)}).length<2)g=g.parentElement;var ix=keys.indexOf(g);if(ix<0){keys.push(g);groups.push({t:qtitle(g,s)||\'Options\',k:/switch|checkbox/.test(role)?\'toggle\':\'radio\',i:[]});ix=groups.length-1}if(!groups[ix].i.some(function(x){return x.l===l}))groups[ix].i.push(item)});if(mg.i.length&&tt){var best=null;mg.i.forEach(function(x){var k=tt.indexOf(x.l);if(k>=0&&!/[0-9.]/.test(tt.charAt(k+x.l.length)||\'\')&&(!best||x.l.length>best.l.length))best=x});if(best)mg.i.forEach(function(x){x.c=(x===best)})}var out=[];if(mg.i.length)out.push(mg);groups.forEach(function(g){if(g.i.length)out.push(g)});return out}function qmopen(d,b){window.__qdrive=1;[].forEach.call(d.body.children,function(c){c.setAttribute(\'data-qkeep\',\'\')});d.documentElement.classList.add(\'__qh\');[\'pointerdown\',\'mousedown\',\'pointerup\',\'mouseup\'].forEach(function(t){var E=(t.indexOf(\'pointer\')===0&&window.PointerEvent)?PointerEvent:MouseEvent;b.dispatchEvent(new E(t,{bubbles:true,cancelable:true,button:0,pointerId:1,pointerType:\'mouse\',isPrimary:true}))});b.click()}function qmdone(d){setTimeout(function(){d.documentElement.classList.remove(\'__qh\');window.__qdrive=0},400)}function qmclose(d){if([].some.call(d.querySelectorAll(\'[data-vaul-drawer],[role=dialog],[role=menu],[role=listbox]\'),function(n){var b=n.getBoundingClientRect();return b.width>0&&b.height>0&&b.right>0&&b.left<innerWidth&&b.bottom>0&&b.top<innerHeight})){[d.activeElement||d.body,d.body,d].forEach(function(t){t.dispatchEvent(new KeyboardEvent(\'keydown\',{key:\'Escape\',code:\'Escape\',keyCode:27,bubbles:true}))})}};var b=d.querySelector(\'[data-qtrig=\"\'+id+\'\"]\');if(!b)return \'none\';qmopen(d,b);setTimeout(function(){var r=null;try{r=qread(d)}catch(x){}try{QinLive.sheetFor(id,JSON.stringify(r||[]))}catch(x){}qmclose(d);qmdone(d)},550);return \'ok\'})("

.field private static final HOME:Ljava/lang/String; = "https://claude.ai/code"

.field static final LAYOUT_JS:Ljava/lang/String; = "var QPOP=\'[data-vaul-drawer],[role=dialog],[role=menu],[role=listbox],[data-radix-popper-content-wrapper]\';var qpop=function(d){return [].some.call(d.querySelectorAll(QPOP),function(n){var b=n.getBoundingClientRect();return b.width>0&&b.height>0&&b.right>0&&b.left<innerWidth&&b.bottom>0&&b.top<innerHeight})};var qbusy=function(){return Date.now()-(w.__qTapAt||0)<2500||qpop(document)};if(!w.__qTapL){w.__qTapL=1;[\'pointerdown\',\'touchstart\'].forEach(function(t){document.addEventListener(t,function(){w.__qTapAt=Date.now()},true)})}var qmods=[],qtimers=[];function qset(n,props){if(!n.__qo){n.__qo=1;qmods.push([n,n.getAttribute(\'style\')])}for(var k in props)n.style.setProperty(k,props[k],\'important\')}function qreset(){qmods.forEach(function(m){var n=m[0];n.__qo=0;n.__qf=0;if(m[1]===null)n.removeAttribute(\'style\');else n.setAttribute(\'style\',m[1])});qmods=[]}w.__qmodsGet=function(){return qmods};w.__qFixNow=function(){qfix()};function qfix(){var d=document,vh=w.innerHeight,vw=w.innerWidth;if(!d.body||vh<50||w.__qL===false)return;if(/^(Just a moment|Attention Required)/.test(d.title))return;if(qbusy()){clearTimeout(w.__qDefT);w.__qDefT=setTimeout(qfix,1500);return}var comp=[].some.call(d.querySelectorAll(\'textarea,[contenteditable=\"true\"]\'),function(x){if(x.offsetParent===null)return false;var b=x.getBoundingClientRect();return b.bottom>0&&b.top<vh&&b.right>0&&b.left<vw&&b.width>vw*0.4});var pth=location.pathname;comp=comp||/^\\/(chat|new)(\\/|$)/.test(pth)||/^\\/code\\/?$/.test(pth)||/^\\/code\\/(session_|[0-9a-f]{8}-)/.test(pth)||/^\\/project\\/[^\\/]+\\/?$/.test(pth);var rf=parseFloat(getComputedStyle(d.body).fontSize)||16;[].forEach.call(d.querySelectorAll(\'[role=tablist],[role=radiogroup]\'),function(t){if(t.__qf)return;var tr=t.getBoundingClientRect();if(t.scrollWidth<=t.clientWidth+2&&tr.left>=-1&&tr.right<=vw+1)return;t.__qf=1;qset(t,{\'overflow-x\':\'auto\',\'justify-content\':\'flex-start\',\'max-width\':\'100%\',\'flex-wrap\':\'nowrap\',\'scrollbar-width\':\'none\'});if(tr.left<-1)qset(t,{\'margin-left\':\'0\',\'margin-right\':\'0\'});[].forEach.call(t.children,function(k){qset(k,{\'flex-shrink\':\'0\'})});if(t.parentElement)qset(t.parentElement,{\'max-width\':\'100%\',\'min-width\':\'0\'})});var all=comp?d.querySelectorAll(\'header,nav,h1,h2,[class*=sticky],[class*=fixed],[class*=top-0],[role=presentation],[role=presentation]>*\'):d.querySelectorAll(\'body *\'),pins=[];for(var i=0;i<all.length;i++){var e=all[i];if(e.__qf)continue;var r=e.getBoundingClientRect();if(r.width<2||r.height<2)continue;if(r.left<-2&&r.right>0&&r.width<vw*2&&e.parentElement&&e.parentElement!==d.body&&!e.closest(QPOP+\',[data-state=open]\')){e.__qf=1;qset(e,{\'margin-left\':\'0\',\'margin-right\':\'0\',\'max-width\':\'100%\',\'min-width\':\'0\',\'overflow-x\':\'auto\',\'scrollbar-width\':\'none\'});var pe=e.parentElement;if(!pe.__qf){pe.__qf=1;qset(pe,{\'justify-content\':\'flex-start\',\'max-width\':\'100%\',\'min-width\':\'0\'})}continue}if(r.top<vh*0.6&&r.height>18&&r.height<vh*0.4&&e.childElementCount<=2){var tx=(e.textContent||\'\').trim();if(tx&&tx.length<40){var fs=parseFloat(getComputedStyle(e).fontSize);if(fs>Math.max(rf*1.35,vw*0.1)){e.__qf=1;qset(e,{\'font-size\':(Math.max(rf*1.2,vw*0.085)/(w.__qZ||1))+\'px\',\'line-height\':\'1.2\'});continue}}}if(r.width>vw*0.6&&r.left>-2&&r.right<vw+2&&r.bottom>0&&r.top<vh*0.5&&r.bottom<=vh*0.95&&r.height>16){var ps=getComputedStyle(e).position;if((ps===\'sticky\'||ps===\'fixed\')&&!e.closest(\'[data-radix-popper-content-wrapper],[role=menu],[role=listbox],[role=dialog],[role=tooltip]\')&&!(ps===\'fixed\'&&!e.closest(\'main\'))&&!(e.getAttribute(\'role\')===\'presentation\'&&ps!==\'sticky\')&&!(ps===\'fixed\'&&r.top>vh*0.15)&&!e.closest(QPOP+\',[data-state=open]\')&&!e.querySelector(\'[role=menu],[role=menuitem],[role=option],[role=listbox],[role=dialog],input[type=file]\'))pins.push([e,r])}}pins=pins.filter(function(p){return !pins.some(function(q){return q!==p&&q[0].contains(p[0])})});var tot=0;pins.forEach(function(p){tot+=p[1].height});if(tot>vh*0.28)pins.forEach(function(p){p[0].__qf=1;qset(p[0],{position:\'relative\',top:\'auto\'})});if(comp)return;var els=d.querySelectorAll(\'body *\');for(var j=0;j<els.length;j++){var e=els[j];if(e.__qf||!e.clientWidth)continue;if(e.scrollWidth>e.clientWidth+4){var c1=getComputedStyle(e);if((c1.display===\'flex\'||c1.display===\'inline-flex\')&&c1.flexWrap===\'nowrap\'&&c1.overflowX===\'visible\'&&c1.flexDirection.indexOf(\'row\')===0&&e.getAttribute(\'role\')!==\'tablist\'){e.__qf=1;qset(e,{\'flex-wrap\':\'wrap\',\'row-gap\':\'4px\',\'max-width\':\'100%\'});continue}}if(e.scrollHeight-e.clientHeight>6&&e.clientHeight>0&&e.getBoundingClientRect().width>vw*0.4&&(e.textContent||\'\').trim()){var c2=getComputedStyle(e);if(c2.overflowY===\'visible\'&&c2.position!==\'absolute\'&&c2.position!==\'fixed\'){e.__qf=1;qset(e,{height:\'auto\',\'min-height\':e.clientHeight+\'px\',\'max-height\':\'none\'})}}}var SKIP=\'[role=dialog],[role=menu],[role=listbox],[role=tablist],[data-radix-popper-content-wrapper],[data-vaul-drawer],pre,code,table,textarea,select\';var sa=d.querySelectorAll(\'body *\');for(var k=0;k<sa.length;k++){var s=sa[k];if(s.__qflat)continue;var h=s.clientHeight;if(h<40||h>vh*0.6||s.scrollHeight<=h+20)continue;var r=s.getBoundingClientRect();if(r.width<vw*0.6||r.bottom<vh*0.5)continue;var oy=getComputedStyle(s).overflowY;if(oy!==\'auto\'&&oy!==\'scroll\')continue;if(s.closest(SKIP))continue;var a=s.parentElement,chain=[];while(a&&a!==d.body&&a!==d.documentElement&&a.clientHeight<vh*0.8){chain.push(a);a=a.parentElement}if(!a||a===d.body||a===d.documentElement)continue;s.__qflat=1;[s].concat(chain).forEach(function(n){n.__qflat=1;qset(n,{overflow:\'visible\',height:\'auto\',\'max-height\':\'none\',flex:\'none\'})});qset(a,{\'overflow-y\':\'auto\',\'overscroll-behavior\':\'contain\'})}if(w.__qF)[].forEach.call(d.querySelectorAll(\'ul,ol,[role=list],[role=grid],main div\'),function(l){if(l.__qcv||l.childElementCount<30)return;l.__qcv=1;[].forEach.call(l.children,function(c){qset(c,{\'content-visibility\':\'auto\',\'contain-intrinsic-size\':\'auto 96px\'})})})}w.__qFixNav=function(){if(qbusy()){clearTimeout(w.__qNavT);w.__qNavT=setTimeout(function(){w.__qFixNav()},1500);return}qtimers.forEach(clearTimeout);qreset();qtimers=[600,2000,4500].map(function(t){return setTimeout(function(){qfix();try{w.__qChk&&w.__qChk()}catch(x){}},t)});qtimers.push(setTimeout(function(){try{w.__qUnmaskAll&&w.__qUnmaskAll()}catch(x){}},900))};var qsAt=0;document.addEventListener(\'scroll\',function(ev){var t=ev.target;if(!t||!t.clientHeight||t.__qf)return;if(t.clientHeight<w.innerHeight*0.6){var n=Date.now();if(n-qsAt>3000){qsAt=n;setTimeout(qfix,50)}}},true);w.addEventListener(\'resize\',function(){clearTimeout(w.__qrz);w.__qrz=setTimeout(w.__qFixNav,300)});w.__qFixNav();"

.field private static final LEN_JS:Ljava/lang/String; = "(function(){var m=document.querySelector(\'main\')||document.body;return m?m.textContent.length:0})()"

.field static final MASKGUARD_JS:Ljava/lang/String; = "(function(){var w=window;if(w.__qMG)return;w.__qMG=1;w.__qMGRuns=0;function off(n){var b=n.getBoundingClientRect();if(b.width<40||b.height<16)return;var cs=getComputedStyle(n);var m=(cs.webkitMaskImage||\'\')+\' \'+(cs.maskImage||\'\');if(m.indexOf(\'gradient\')<0)return;n.setAttribute(\'data-qnomask\',\'\');n.style.setProperty(\'-webkit-mask-image\',\'none\',\'important\');n.style.setProperty(\'mask-image\',\'none\',\'important\')}function run(){try{w.__qMGRuns++;var H=innerHeight,W=innerWidth;var L=document.querySelectorAll(\'[role=presentation],[role=presentation] div,[role=group],[role=radiogroup] div,[role=feed],[role=log],main,[data-vaul-drawer] div,[data-radix-popper-content-wrapper] div,[class*=mask],[style*=mask]\');for(var i=0;i<L.length&&i<700;i++){var n=L[i];if(n.hasAttribute(\'data-qnomask\'))continue;var b=n.getBoundingClientRect();if(b.bottom<-H||b.top>2*H||b.right<0||b.left>W)continue;off(n)}[].forEach.call(document.querySelectorAll(\'main [role=presentation]\'),function(c){if(c.__qpin)return;if(c.closest(\'[data-radix-popper-content-wrapper],[role=menu],[role=listbox],[role=dialog]\'))return;var cs=getComputedStyle(c);if(cs.position!==\'sticky\')return;var r=c.getBoundingClientRect();if(r.height>H*0.25&&r.top<H*0.5&&r.top>=0&&r.width>W*0.6){c.__qpin=1;c.style.setProperty(\'position\',\'relative\',\'important\');c.style.setProperty(\'top\',\'auto\',\'important\')}});grow();}catch(e){w.__qMGErr=String(e).slice(0,200)}}function grow(){var H=innerHeight;[].forEach.call(document.querySelectorAll(\'main [role=presentation],[role=alertdialog],[role=dialog]\'),function(card){if(card.closest(\'[data-radix-popper-content-wrapper],[role=menu],[role=listbox]\'))return;var cb=card.getBoundingClientRect();if(cb.width<=0||cb.right<=0||cb.left>=innerWidth||cb.bottom<0||cb.top>H)return;if(card.querySelectorAll(\'a[href]\').length>10)return;[].forEach.call(card.querySelectorAll(\'div,pre,p,section,ul,ol,code,span\'),function(e){if(e.__qgrow)return;var ch=e.clientHeight,sh=e.scrollHeight;if(ch<8||ch>H*0.25||sh<=ch+20)return;var oy=getComputedStyle(e).overflowY;if(oy!==\'auto\'&&oy!==\'scroll\')return;e.__qgrow=1;var want=Math.max(ch,Math.min(sh-6,Math.round(H*0.5)));[\'height\',\'min-height\',\'max-height\'].forEach(function(k){e.style.setProperty(k,want+\'px\',\'important\')});e.style.setProperty(\'flex\',\'0 0 auto\',\'important\');for(var a=e.parentElement;a&&a!==card.parentElement;a=a.parentElement){var cs=getComputedStyle(a);if(cs.maxHeight!==\'none\')a.style.setProperty(\'max-height\',\'none\',\'important\');if((cs.overflowY===\'hidden\'||cs.overflowY===\'clip\')&&a.clientHeight<want+8)a.style.setProperty(\'height\',\'auto\',\'important\')}})})}setTimeout(run,300);setInterval(run,1500);var QMR=/\\b(opus|sonnet|haiku|fable)\\b/i,sgq=0;function onScreen(n){var b=n.getBoundingClientRect();return b.width>0&&b.height>0&&b.right>0&&b.left<innerWidth&&b.bottom>0&&b.top<innerHeight}function sheetGuard(){sgq=0;if(w.__qdrive||document.documentElement.classList.contains(\'__qh\'))return;[].forEach.call(document.querySelectorAll(\'[data-vaul-drawer],[role=dialog],[role=menu],[role=listbox]\'),function(n){if(n.__qsg||!onScreen(n))return;var t=n.textContent||\'\',b=n.getBoundingClientRect();var hits=(t.match(/(opus|sonnet|haiku|fable)/gi)||[]).length;if(hits<2||n.querySelectorAll(\'a[href]\').length>10)return;n.__qsg=1;[document.activeElement||document.body,document.body,document].forEach(function(x){x.dispatchEvent(new KeyboardEvent(\'keydown\',{key:\'Escape\',code:\'Escape\',keyCode:27,bubbles:true}))});try{QinLive.openPicker()}catch(x){}})}var pk={at:0,roots:[],txt:\'\',el:null};function isUsage(b){if(!b)return false;var lab=(b.getAttribute(\'aria-label\')||\'\')+\' \'+(b.getAttribute(\'title\')||\'\');if(/usage|limit|quota|remaining|plan/i.test(lab))return true;return !(b.textContent||\'\').trim()&&b.querySelectorAll(\'circle\').length>=2}function hover(b){[\'pointerover\',\'pointerenter\',\'mouseover\',\'mouseenter\'].forEach(function(t){var E=(t.indexOf(\'pointer\')===0&&window.PointerEvent)?PointerEvent:MouseEvent;b.dispatchEvent(new E(t,{bubbles:t.indexOf(\'enter\')<0,cancelable:true,pointerType:\'mouse\',isPrimary:true}))})}function pkVis(){return pk.el&&pk.el.isConnected&&onScreen(pk.el)}function consider(n){if(!pk.at||Date.now()-pk.at>2500||!n||n.nodeType!==1)return;if(n.closest(\'[role=feed],[role=log],[contenteditable]\'))return;var r=n.getBoundingClientRect();if(r.width<40||r.height<16||!onScreen(n))return;var t=(n.innerText||\'\').trim();if(t.length<4||t.length>3000)return;var top=n;while(top.parentElement&&top.parentElement!==document.body)top=top.parentElement;var newRoot=pk.roots.indexOf(top)<0;var pos=getComputedStyle(n).position;if(!newRoot&&pos!==\'fixed\'&&pos!==\'absolute\'&&!n.closest(\'[role=tooltip],[role=dialog],[data-radix-popper-content-wrapper],[data-state=open]\'))return;if(t.length>=pk.txt.length){pk.txt=t;pk.el=n}}function pkFinish(){if(pk.txt&&!pkVis()){try{QinLive.peek(pk.txt)}catch(x){}}pk.at=0;pk.el=null;pk.txt=\'\'}[\'touchstart\',\'pointerdown\',\'mousedown\'].forEach(function(et){document.addEventListener(et,function(ev){var b=ev.target&&ev.target.closest&&ev.target.closest(\'button\');if(!isUsage(b)||Date.now()-pk.at<800)return;pk.at=Date.now();pk.roots=[].slice.call(document.body.children);pk.txt=\'\';pk.el=null;[350,800,1300].forEach(function(d){setTimeout(function(){if(!pkVis())hover(b)},d)});setTimeout(pkFinish,2600)},true)});function pkObs(){new MutationObserver(function(rs){if(!pk.at)return;for(var i=0;i<rs.length;i++){var r=rs[i];if(r.type===\'childList\'){for(var j=0;j<r.addedNodes.length;j++){var a=r.addedNodes[j];consider(a);if(a.nodeType===1&&a.querySelectorAll){var q=a.querySelectorAll(\'[role=tooltip],[role=dialog],[data-state=open],div\');for(var k=0;k<q.length&&k<40;k++)consider(q[k])}}}else consider(r.target)}}).observe(document.body,{childList:true,subtree:true,attributes:true,attributeFilter:[\'data-state\',\'hidden\',\'style\',\'class\']})}if(document.body)pkObs();else document.addEventListener(\'DOMContentLoaded\',pkObs);function peekWatch(){}function mo(){new MutationObserver(function(){if(!sgq)sgq=setTimeout(function(){sheetGuard();peekWatch();try{grow()}catch(x){}},60)}).observe(document.body,{childList:true,subtree:true,attributes:true,attributeFilter:[\'data-state\',\'style\',\'class\']})}if(document.body)mo();else document.addEventListener(\'DOMContentLoaded\',mo)})()"

.field static final MASK_JS:Ljava/lang/String; = "if(w.__qForceMask){var qmd={};w.__qMaskFix=function(css){var out=\'\',re=/([^{}@;]+)\\{([^{}]*\\bmask[^{}]*)\\}/g,m;while((m=re.exec(css))){var body=m[2];if(!/(^|;)\\s*mask/.test(body))continue;body=body.replace(/(^|;)\\s*mask-composite\\s*:\\s*intersect/g,\'$1-webkit-mask-composite:source-in\').replace(/(^|;)\\s*mask-composite\\s*:\\s*exclude/g,\'$1-webkit-mask-composite:xor\').replace(/(^|;)\\s*mask-composite\\s*:\\s*subtract/g,\'$1-webkit-mask-composite:source-out\').replace(/(^|;)\\s*mask-composite\\s*:\\s*add/g,\'$1-webkit-mask-composite:source-over\').replace(/(^|;)\\s*mask(-image|-size|-position|-repeat|-origin|-clip|-mode)?\\s*:/g,function(a,s,sub){return s+\'-webkit-mask\'+(sub||\'\')+\':\'});out+=m[1]+\'{\'+body+\'}\\n\'}return out};var qmp=function(){[].forEach.call(document.querySelectorAll(\'link[rel=stylesheet],style:not([data-q])\'),function(n){var k=n.href||n;if(n.href?qmd[k]:n.__qm)return;if(n.href)qmd[k]=1;else n.__qm=1;var p=n.href?fetch(n.href).then(function(r){return r.text()}):Promise.resolve(n.textContent||\'\');p.then(function(css){var out=w.__qMaskFix(css);if(out){var st=document.createElement(\'style\');st.setAttribute(\'data-q\',\'mask\');st.textContent=out;(document.head||document.documentElement).appendChild(st)}}).catch(function(){})})};setTimeout(qmp,800);setTimeout(qmp,4000);w.__qMaskScan=qmp}"

.field private static final MAX_PAGES:I = 0x28

.field private static final MAX_PAGE_BYTES:J = 0xf00000L

.field private static final MIN_WEBVIEW:I = 0x73

.field private static final MODEL_FNS:Ljava/lang/String; = "function qmt(d){var best=null;[].forEach.call(d.querySelectorAll(\'button,[role=combobox],[aria-haspopup]\'),function(b){var t=(b.innerText||b.getAttribute(\'aria-label\')||\'\');if(/\\b(opus|sonnet|haiku|fable)\\b/i.test(t)&&t.length<80&&b.offsetParent!==null){if(!best||b.hasAttribute(\'aria-haspopup\'))best=b}});return best}function qmi(d){return [].slice.call(d.querySelectorAll(\'[role=option],[role=menuitemradio],[role=menuitem],[role=radio],[data-vaul-drawer] button,[role=dialog] button,[role=listbox]>*\'))}function qml(n){return (n.innerText||\'\').trim().split(\'\\n\').map(function(x){return x.trim()}).filter(Boolean)}function qmo(d){var out=[],seen={},tb=qmt(d),tt=tb?(tb.innerText||\'\'):\'\';qmi(d).forEach(function(n){var ls=qml(n);if(!ls.length)return;var l=ls[0];if(!/\\b(opus|sonnet|haiku|fable)\\b/i.test(ls.join(\' \'))||seen[l]||l.length>60)return;seen[l]=1;var c=n.getAttribute(\'aria-checked\')===\'true\'||n.getAttribute(\'aria-selected\')===\'true\'||n.getAttribute(\'data-state\')===\'checked\'||(tt&&tt.indexOf(l)>=0);out.push({l:l,s:ls.slice(1).join(\' \').slice(0,120),c:!!c})});return out}var QSEL=\'button,[role=option],[role=menuitemradio],[role=menuitemcheckbox],[role=menuitem],[role=radio],[role=switch],[role=tab],[role=checkbox]\';var QMR=/\\b(opus|sonnet|haiku|fable)\\b/i;function qsh(d){var c=[].filter.call(d.querySelectorAll(\'[data-vaul-drawer],[role=dialog],[role=menu],[role=listbox],[data-radix-popper-content-wrapper]\'),function(n){var b=n.getBoundingClientRect();return b.width>0&&b.height>0&&b.right>0&&b.left<innerWidth&&b.bottom>0&&b.top<innerHeight});return c[c.length-1]||null}function qitems(s){var all=[].slice.call(s.querySelectorAll(QSEL));return all.filter(function(n){if(/close|dismiss|back/i.test(n.getAttribute(\'aria-label\')||\'\'))return false;var p=n.parentElement;while(p&&p!==s){if(all.indexOf(p)>=0)return false;p=p.parentElement}var l=qml(n);return l.length&&l[0].length<=40})}function qsel(n){var a=function(k){return n.getAttribute(k)},ds=a(\'data-state\');return a(\'aria-checked\')===\'true\'||a(\'aria-selected\')===\'true\'||a(\'aria-pressed\')===\'true\'||ds===\'checked\'||ds===\'on\'||ds===\'active\'||!!n.querySelector(\'[data-state=checked],[aria-checked=true]\')}function qtitle(g,s){var e=g;for(var up=0;up<4&&e&&e!==s;up++){var p=e.previousElementSibling;while(p){var t=(p.innerText||\'\').trim();if(t&&t.length<=30&&t.indexOf(\'\\n\')<0&&!p.querySelector(QSEL)&&!p.matches(QSEL))return t;p=p.previousElementSibling}e=e.parentElement}return \'\'}function qread(d){var s=qsh(d);if(!s)return null;var it=qitems(s),tb=qmt(d),tt=tb?(tb.innerText||\'\'):\'\',groups=[],keys=[],mg={t:\'Model\',k:\'radio\',i:[]};it.forEach(function(n){var ls=qml(n),l=ls[0],item={l:l,s:ls.slice(1).join(\' \').slice(0,100),c:qsel(n)},role=n.getAttribute(\'role\')||\'\';if(QMR.test(ls.join(\' \'))){if(!mg.i.some(function(x){return x.l===l}))mg.i.push(item);return}var g=n.parentElement;while(g&&g!==s&&it.filter(function(x){return g.contains(x)}).length<2)g=g.parentElement;var ix=keys.indexOf(g);if(ix<0){keys.push(g);groups.push({t:qtitle(g,s)||\'Options\',k:/switch|checkbox/.test(role)?\'toggle\':\'radio\',i:[]});ix=groups.length-1}if(!groups[ix].i.some(function(x){return x.l===l}))groups[ix].i.push(item)});if(mg.i.length&&tt){var best=null;mg.i.forEach(function(x){var k=tt.indexOf(x.l);if(k>=0&&!/[0-9.]/.test(tt.charAt(k+x.l.length)||\'\')&&(!best||x.l.length>best.l.length))best=x});if(best)mg.i.forEach(function(x){x.c=(x===best)})}var out=[];if(mg.i.length)out.push(mg);groups.forEach(function(g){if(g.i.length)out.push(g)});return out}function qmopen(d,b){window.__qdrive=1;[].forEach.call(d.body.children,function(c){c.setAttribute(\'data-qkeep\',\'\')});d.documentElement.classList.add(\'__qh\');[\'pointerdown\',\'mousedown\',\'pointerup\',\'mouseup\'].forEach(function(t){var E=(t.indexOf(\'pointer\')===0&&window.PointerEvent)?PointerEvent:MouseEvent;b.dispatchEvent(new E(t,{bubbles:true,cancelable:true,button:0,pointerId:1,pointerType:\'mouse\',isPrimary:true}))});b.click()}function qmdone(d){setTimeout(function(){d.documentElement.classList.remove(\'__qh\');window.__qdrive=0},400)}function qmclose(d){if([].some.call(d.querySelectorAll(\'[data-vaul-drawer],[role=dialog],[role=menu],[role=listbox]\'),function(n){var b=n.getBoundingClientRect();return b.width>0&&b.height>0&&b.right>0&&b.left<innerWidth&&b.bottom>0&&b.top<innerHeight})){[d.activeElement||d.body,d.body,d].forEach(function(t){t.dispatchEvent(new KeyboardEvent(\'keydown\',{key:\'Escape\',code:\'Escape\',keyCode:27,bubbles:true}))})}}"

.field private static final OUTLINE_JS:Ljava/lang/String; = "(function(){var out=[],n=0,vh=innerHeight,vw=innerWidth;function walk(e,dep){if(n>600)return;var r=e.getBoundingClientRect();if(r.width>0&&(r.right<=0||r.left>=vw||r.bottom<=-vh||r.top>=vh*4)){out.push(Array(Math.min(dep,30)+1).join(\' \')+\'[offscreen] \'+e.tagName.toLowerCase()+(e.getAttribute(\'role\')?\'[r=\'+e.getAttribute(\'role\')+\']\':\'\')+\' \'+Math.round(r.left)+\',\'+Math.round(r.top)+\' \'+Math.round(r.width)+\'x\'+Math.round(r.height));n++;return}if(r.width>=8&&r.height>=8){var cs=getComputedStyle(e),t=\'\';if(e.childElementCount===0)t=(e.textContent||\'\').trim().slice(0,18);out.push(Array(Math.min(dep,30)+1).join(\' \')+e.tagName.toLowerCase()+(e.getAttribute(\'role\')?\'[r=\'+e.getAttribute(\'role\')+\']\':\'\')+\' \'+Math.round(r.left)+\',\'+Math.round(r.top)+\' \'+Math.round(r.width)+\'x\'+Math.round(r.height)+(cs.position!==\'static\'?\' p=\'+cs.position:\'\')+(cs.overflowY!==\'visible\'?\' oy=\'+cs.overflowY:\'\')+(cs.overflowX!==\'visible\'?\' ox=\'+cs.overflowX:\'\')+(cs.display.indexOf(\'flex\')>=0?\' flex\':\'\')+(cs.display.indexOf(\'grid\')>=0?\' grid\':\'\')+(e.scrollHeight>e.clientHeight+4?\' sh=\'+e.scrollHeight:\'\')+\' fs=\'+parseFloat(cs.fontSize)+((e.getAttribute(\'style\')||\'\').indexOf(\'important\')>=0?\' *fixed-by-app\':\'\')+(function(){var m=(cs.webkitMaskImage||\'\')+(cs.maskImage||\'\');m=m.replace(/none/g,\'\');return m?(\' MASK=\'+(m.indexOf(\'gradient\')>=0?\'gradient\':m.indexOf(\'url\')>=0?\'url\':\'other\')):\'\'})()+(e.hasAttribute(\'data-qnomask\')?\' mask-removed-by-app\':\'\')+(cs.filter&&cs.filter!==\'none\'?\' filter\':\'\')+(cs.mixBlendMode&&cs.mixBlendMode!==\'normal\'?\' blend=\'+cs.mixBlendMode:\'\')+(cs.clipPath&&cs.clipPath!==\'none\'?\' clippath\':\'\')+(function(){var o=\'\';[\'::before\',\'::after\'].forEach(function(ps){try{var q=getComputedStyle(e,ps);if(!q.content||q.content===\'none\')return;var mm=(q.webkitMaskImage||\'\')+(q.maskImage||\'\');mm=mm.replace(/none/g,\'\');var bg=q.backgroundColor!==\'rgba(0, 0, 0, 0)\'?q.backgroundColor.replace(/ /g,\'\'):\'\';if(mm||bg||(q.backgroundImage&&q.backgroundImage!==\'none\'))o+=\' \'+ps+\'[\'+(bg?\'bg=\'+bg:\'\')+(q.backgroundImage&&q.backgroundImage!==\'none\'?\' bgimg\':\'\')+(mm?\' mask\':\'\')+\']\'}catch(x){}});return r.width*r.height>8000?o:\'\'})()+(cs.backgroundColor&&cs.backgroundColor!==\'rgba(0, 0, 0, 0)\'&&r.width*r.height>8000?\' bg=\'+cs.backgroundColor.replace(/ /g,\'\'):\'\')+(cs.backgroundImage&&cs.backgroundImage!==\'none\'&&r.width*r.height>8000?\' bgimg\':\'\')+(e.tagName===\'IFRAME\'?\' src=\'+(e.getAttribute(\'src\')||(e.hasAttribute(\'srcdoc\')?\'srcdoc\':\'none\')).slice(0,40):\'\')+(e.tagName===\'CANVAS\'?\' canvas\':\'\')+(parseFloat(cs.opacity)<1?\' op=\'+cs.opacity:\'\')+(t?\' \"\'+t+\'\"\':\'\'));n++}for(var c=e.firstElementChild;c;c=c.nextElementSibling)walk(c,dep+1)}walk(document.body,0);var W=window;return \'v\'+(W.__qVer||\'?\')+\' \'+location.host+location.pathname+\' \'+vw+\'x\'+vh+\' dpr=\'+devicePixelRatio+\'\\nstatus: block=\'+(typeof W.__qA)+\' fix=\'+(typeof W.__qFixNow)+\' unmask=\'+(typeof W.__qUnmaskHot)+\' guard=\'+(W.__qMGRuns||0)+\' removed=\'+document.querySelectorAll(\'[data-qnomask]\').length+\' idle=\'+(typeof W.requestIdleCallback)+\' ua=\'+(navigator.userAgent.match(/Chrome\\/[0-9.]+/)||[\'?\'])[0]+(W.__qErr?\'\\nERROR: \'+W.__qErr:\'\')+(W.__qErr2?\'\\nERROR2: \'+W.__qErr2:\'\')+(W.__qMGErr?\'\\nGUARD ERROR: \'+W.__qMGErr:\'\')+\'\\n\'+out.join(\'\\n\')})()"

.field private static final PAGE_JS:Ljava/lang/String; = "(function(){var d=document;if(window._cf_chl_opt||/^(Just a moment|Attention Required)/.test(d.title))return null;var sc=[];[].forEach.call(d.querySelectorAll(\'main *\'),function(n){if(n.scrollTop>0)sc.push(n)});sc.forEach(function(n){n.setAttribute(\'data-qs\',n.scrollTop)});var qm=(window.__qmodsGet&&window.__qmodsGet())||[];qm.forEach(function(m,i){m[0].setAttribute(\'data-qmi\',i)});var os=[].slice.call(d.querySelectorAll(\'style\'));var c=d.documentElement.cloneNode(true);qm.forEach(function(m){m[0].removeAttribute(\'data-qmi\')});[].forEach.call(c.querySelectorAll(\'[data-qmi]\'),function(n){var o=qm[+n.getAttribute(\'data-qmi\')][1];if(o===null)n.removeAttribute(\'style\');else n.setAttribute(\'style\',o);n.removeAttribute(\'data-qmi\')});sc.forEach(function(n){n.removeAttribute(\'data-qs\')});var cs=[].slice.call(c.querySelectorAll(\'style\'));os.forEach(function(s,i){try{if(!s.textContent&&s.sheet&&cs[i]){var t=\'\';[].forEach.call(s.sheet.cssRules,function(r){t+=r.cssText+\'\\n\'});cs[i].textContent=t}}catch(x){}});[].forEach.call(c.querySelectorAll(\'script,noscript,iframe,object,embed,video,audio,link[rel=preload],link[rel=modulepreload],link[rel=prefetch],link[rel=manifest],[data-radix-popper-content-wrapper],[role=dialog],[role=menu],[role=listbox],[data-vaul-overlay],[role=tooltip],button[aria-label*=bottom i],button[aria-label*=scroll i],[aria-busy=true] svg[class*=animate-spin]\'),function(n){n.remove()});[].forEach.call(c.querySelectorAll(\'[onclick],[onload],[onerror],[onmouseover],[onfocus],[onsubmit],[oninput],[onchange],[href^=\"javascript:\" i],[src^=\"javascript:\" i]\'),function(n){[\'onclick\',\'onload\',\'onerror\',\'onmouseover\',\'onfocus\',\'onsubmit\',\'oninput\',\'onchange\'].forEach(function(a){n.removeAttribute(a)});if(/^\\s*javascript:/i.test(n.getAttribute(\'href\')||\'\'))n.removeAttribute(\'href\');if(/^\\s*javascript:/i.test(n.getAttribute(\'src\')||\'\'))n.removeAttribute(\'src\')});var big=null;[].forEach.call(c.querySelectorAll(\'main *\'),function(n){if(n.childElementCount>60&&(!big||n.childElementCount>big.childElementCount))big=n});if(big)while(big.childElementCount>60)big.removeChild(big.firstElementChild);var bd=c.querySelector(\'body\');if(bd)bd.style.pointerEvents=\'\';var h=\'<!doctype html>\'+c.outerHTML;if(h.length>1200000)return null;var m=d.querySelector(\'main\')||d.body;return {h:h,n:m?m.getElementsByTagName(\'*\').length:0};})()"

.field private static final PROBE_JS:Ljava/lang/String; = "(function(){var d=document;function qmt(d){var best=null;[].forEach.call(d.querySelectorAll(\'button,[role=combobox],[aria-haspopup]\'),function(b){var t=(b.innerText||b.getAttribute(\'aria-label\')||\'\');if(/\\b(opus|sonnet|haiku|fable)\\b/i.test(t)&&t.length<80&&b.offsetParent!==null){if(!best||b.hasAttribute(\'aria-haspopup\'))best=b}});return best}function qmi(d){return [].slice.call(d.querySelectorAll(\'[role=option],[role=menuitemradio],[role=menuitem],[role=radio],[data-vaul-drawer] button,[role=dialog] button,[role=listbox]>*\'))}function qml(n){return (n.innerText||\'\').trim().split(\'\\n\').map(function(x){return x.trim()}).filter(Boolean)}function qmo(d){var out=[],seen={},tb=qmt(d),tt=tb?(tb.innerText||\'\'):\'\';qmi(d).forEach(function(n){var ls=qml(n);if(!ls.length)return;var l=ls[0];if(!/\\b(opus|sonnet|haiku|fable)\\b/i.test(ls.join(\' \'))||seen[l]||l.length>60)return;seen[l]=1;var c=n.getAttribute(\'aria-checked\')===\'true\'||n.getAttribute(\'aria-selected\')===\'true\'||n.getAttribute(\'data-state\')===\'checked\'||(tt&&tt.indexOf(l)>=0);out.push({l:l,s:ls.slice(1).join(\' \').slice(0,120),c:!!c})});return out}var QSEL=\'button,[role=option],[role=menuitemradio],[role=menuitemcheckbox],[role=menuitem],[role=radio],[role=switch],[role=tab],[role=checkbox]\';var QMR=/\\b(opus|sonnet|haiku|fable)\\b/i;function qsh(d){var c=[].filter.call(d.querySelectorAll(\'[data-vaul-drawer],[role=dialog],[role=menu],[role=listbox],[data-radix-popper-content-wrapper]\'),function(n){var b=n.getBoundingClientRect();return b.width>0&&b.height>0&&b.right>0&&b.left<innerWidth&&b.bottom>0&&b.top<innerHeight});return c[c.length-1]||null}function qitems(s){var all=[].slice.call(s.querySelectorAll(QSEL));return all.filter(function(n){if(/close|dismiss|back/i.test(n.getAttribute(\'aria-label\')||\'\'))return false;var p=n.parentElement;while(p&&p!==s){if(all.indexOf(p)>=0)return false;p=p.parentElement}var l=qml(n);return l.length&&l[0].length<=40})}function qsel(n){var a=function(k){return n.getAttribute(k)},ds=a(\'data-state\');return a(\'aria-checked\')===\'true\'||a(\'aria-selected\')===\'true\'||a(\'aria-pressed\')===\'true\'||ds===\'checked\'||ds===\'on\'||ds===\'active\'||!!n.querySelector(\'[data-state=checked],[aria-checked=true]\')}function qtitle(g,s){var e=g;for(var up=0;up<4&&e&&e!==s;up++){var p=e.previousElementSibling;while(p){var t=(p.innerText||\'\').trim();if(t&&t.length<=30&&t.indexOf(\'\\n\')<0&&!p.querySelector(QSEL)&&!p.matches(QSEL))return t;p=p.previousElementSibling}e=e.parentElement}return \'\'}function qread(d){var s=qsh(d);if(!s)return null;var it=qitems(s),tb=qmt(d),tt=tb?(tb.innerText||\'\'):\'\',groups=[],keys=[],mg={t:\'Model\',k:\'radio\',i:[]};it.forEach(function(n){var ls=qml(n),l=ls[0],item={l:l,s:ls.slice(1).join(\' \').slice(0,100),c:qsel(n)},role=n.getAttribute(\'role\')||\'\';if(QMR.test(ls.join(\' \'))){if(!mg.i.some(function(x){return x.l===l}))mg.i.push(item);return}var g=n.parentElement;while(g&&g!==s&&it.filter(function(x){return g.contains(x)}).length<2)g=g.parentElement;var ix=keys.indexOf(g);if(ix<0){keys.push(g);groups.push({t:qtitle(g,s)||\'Options\',k:/switch|checkbox/.test(role)?\'toggle\':\'radio\',i:[]});ix=groups.length-1}if(!groups[ix].i.some(function(x){return x.l===l}))groups[ix].i.push(item)});if(mg.i.length&&tt){var best=null;mg.i.forEach(function(x){var k=tt.indexOf(x.l);if(k>=0&&!/[0-9.]/.test(tt.charAt(k+x.l.length)||\'\')&&(!best||x.l.length>best.l.length))best=x});if(best)mg.i.forEach(function(x){x.c=(x===best)})}var out=[];if(mg.i.length)out.push(mg);groups.forEach(function(g){if(g.i.length)out.push(g)});return out}function qmopen(d,b){window.__qdrive=1;[].forEach.call(d.body.children,function(c){c.setAttribute(\'data-qkeep\',\'\')});d.documentElement.classList.add(\'__qh\');[\'pointerdown\',\'mousedown\',\'pointerup\',\'mouseup\'].forEach(function(t){var E=(t.indexOf(\'pointer\')===0&&window.PointerEvent)?PointerEvent:MouseEvent;b.dispatchEvent(new E(t,{bubbles:true,cancelable:true,button:0,pointerId:1,pointerType:\'mouse\',isPrimary:true}))});b.click()}function qmdone(d){setTimeout(function(){d.documentElement.classList.remove(\'__qh\');window.__qdrive=0},400)}function qmclose(d){if([].some.call(d.querySelectorAll(\'[data-vaul-drawer],[role=dialog],[role=menu],[role=listbox]\'),function(n){var b=n.getBoundingClientRect();return b.width>0&&b.height>0&&b.right>0&&b.left<innerWidth&&b.bottom>0&&b.top<innerHeight})){[d.activeElement||d.body,d.body,d].forEach(function(t){t.dispatchEvent(new KeyboardEvent(\'keydown\',{key:\'Escape\',code:\'Escape\',keyCode:27,bubbles:true}))})}};var b=qmt(d);if(!b)return \'none\';qmopen(d,b);setTimeout(function(){try{var r=qread(d);if(r&&r.length)QinLive.sheet(JSON.stringify(r))}catch(x){}qmclose(d);qmdone(d)},550);return \'probing\';})()"

.field private static final READY_JS:Ljava/lang/String; = "(function(){var d=document;if(/^(Just a moment|Attention Required|One more step)/.test(d.title)||window._cf_chl_opt)return \'blocked\';if(/\\/(login|signup|magic-link|onboarding)/.test(location.pathname))return \'blocked\';if(d.readyState===\'loading\')return \'wait\';var e=[].slice.call(d.querySelectorAll(\'textarea,[contenteditable=\"true\"]\')).filter(function(x){return x.offsetParent!==null});var m=d.querySelector(\'main\');if(!m&&!e.length)return \'wait\';m=m||d.body;return \'ready:\'+m.getElementsByTagName(\'*\').length+\':\'+(e.length?1:0);})()"

.field private static final REQ_FILE:I = 0x7

.field private static final SETTLE_JS:Ljava/lang/String; = "(function(){return (Date.now()-(window.__qLastMut||0))+\':\'+(window.__qMut||0)})()"

.field private static final SHELL_JS:Ljava/lang/String; = "(function(draft,model){var d=document;function qsc(d){var out=[];[].forEach.call(d.querySelectorAll(\'*\'),function(n){if(n.scrollHeight>n.clientHeight+40&&n.clientHeight>80){var s=getComputedStyle(n).overflowY;if(s===\'auto\'||s===\'scroll\')out.push(n)}});return out};function qmt(d){var best=null;[].forEach.call(d.querySelectorAll(\'button,[role=combobox],[aria-haspopup]\'),function(b){var t=(b.innerText||b.getAttribute(\'aria-label\')||\'\');if(/\\b(opus|sonnet|haiku|fable)\\b/i.test(t)&&t.length<80&&b.offsetParent!==null){if(!best||b.hasAttribute(\'aria-haspopup\'))best=b}});return best}function qmi(d){return [].slice.call(d.querySelectorAll(\'[role=option],[role=menuitemradio],[role=menuitem],[role=radio],[data-vaul-drawer] button,[role=dialog] button,[role=listbox]>*\'))}function qml(n){return (n.innerText||\'\').trim().split(\'\\n\').map(function(x){return x.trim()}).filter(Boolean)}function qmo(d){var out=[],seen={},tb=qmt(d),tt=tb?(tb.innerText||\'\'):\'\';qmi(d).forEach(function(n){var ls=qml(n);if(!ls.length)return;var l=ls[0];if(!/\\b(opus|sonnet|haiku|fable)\\b/i.test(ls.join(\' \'))||seen[l]||l.length>60)return;seen[l]=1;var c=n.getAttribute(\'aria-checked\')===\'true\'||n.getAttribute(\'aria-selected\')===\'true\'||n.getAttribute(\'data-state\')===\'checked\'||(tt&&tt.indexOf(l)>=0);out.push({l:l,s:ls.slice(1).join(\' \').slice(0,120),c:!!c})});return out}var QSEL=\'button,[role=option],[role=menuitemradio],[role=menuitemcheckbox],[role=menuitem],[role=radio],[role=switch],[role=tab],[role=checkbox]\';var QMR=/\\b(opus|sonnet|haiku|fable)\\b/i;function qsh(d){var c=[].filter.call(d.querySelectorAll(\'[data-vaul-drawer],[role=dialog],[role=menu],[role=listbox],[data-radix-popper-content-wrapper]\'),function(n){var b=n.getBoundingClientRect();return b.width>0&&b.height>0&&b.right>0&&b.left<innerWidth&&b.bottom>0&&b.top<innerHeight});return c[c.length-1]||null}function qitems(s){var all=[].slice.call(s.querySelectorAll(QSEL));return all.filter(function(n){if(/close|dismiss|back/i.test(n.getAttribute(\'aria-label\')||\'\'))return false;var p=n.parentElement;while(p&&p!==s){if(all.indexOf(p)>=0)return false;p=p.parentElement}var l=qml(n);return l.length&&l[0].length<=40})}function qsel(n){var a=function(k){return n.getAttribute(k)},ds=a(\'data-state\');return a(\'aria-checked\')===\'true\'||a(\'aria-selected\')===\'true\'||a(\'aria-pressed\')===\'true\'||ds===\'checked\'||ds===\'on\'||ds===\'active\'||!!n.querySelector(\'[data-state=checked],[aria-checked=true]\')}function qtitle(g,s){var e=g;for(var up=0;up<4&&e&&e!==s;up++){var p=e.previousElementSibling;while(p){var t=(p.innerText||\'\').trim();if(t&&t.length<=30&&t.indexOf(\'\\n\')<0&&!p.querySelector(QSEL)&&!p.matches(QSEL))return t;p=p.previousElementSibling}e=e.parentElement}return \'\'}function qread(d){var s=qsh(d);if(!s)return null;var it=qitems(s),tb=qmt(d),tt=tb?(tb.innerText||\'\'):\'\',groups=[],keys=[],mg={t:\'Model\',k:\'radio\',i:[]};it.forEach(function(n){var ls=qml(n),l=ls[0],item={l:l,s:ls.slice(1).join(\' \').slice(0,100),c:qsel(n)},role=n.getAttribute(\'role\')||\'\';if(QMR.test(ls.join(\' \'))){if(!mg.i.some(function(x){return x.l===l}))mg.i.push(item);return}var g=n.parentElement;while(g&&g!==s&&it.filter(function(x){return g.contains(x)}).length<2)g=g.parentElement;var ix=keys.indexOf(g);if(ix<0){keys.push(g);groups.push({t:qtitle(g,s)||\'Options\',k:/switch|checkbox/.test(role)?\'toggle\':\'radio\',i:[]});ix=groups.length-1}if(!groups[ix].i.some(function(x){return x.l===l}))groups[ix].i.push(item)});if(mg.i.length&&tt){var best=null;mg.i.forEach(function(x){var k=tt.indexOf(x.l);if(k>=0&&!/[0-9.]/.test(tt.charAt(k+x.l.length)||\'\')&&(!best||x.l.length>best.l.length))best=x});if(best)mg.i.forEach(function(x){x.c=(x===best)})}var out=[];if(mg.i.length)out.push(mg);groups.forEach(function(g){if(g.i.length)out.push(g)});return out}function qmopen(d,b){window.__qdrive=1;[].forEach.call(d.body.children,function(c){c.setAttribute(\'data-qkeep\',\'\')});d.documentElement.classList.add(\'__qh\');[\'pointerdown\',\'mousedown\',\'pointerup\',\'mouseup\'].forEach(function(t){var E=(t.indexOf(\'pointer\')===0&&window.PointerEvent)?PointerEvent:MouseEvent;b.dispatchEvent(new E(t,{bubbles:true,cancelable:true,button:0,pointerId:1,pointerType:\'mouse\',isPrimary:true}))});b.click()}function qmdone(d){setTimeout(function(){d.documentElement.classList.remove(\'__qh\');window.__qdrive=0},400)}function qmclose(d){if([].some.call(d.querySelectorAll(\'[data-vaul-drawer],[role=dialog],[role=menu],[role=listbox]\'),function(n){var b=n.getBoundingClientRect();return b.width>0&&b.height>0&&b.right>0&&b.left<innerWidth&&b.bottom>0&&b.top<innerHeight})){[d.activeElement||d.body,d.body,d].forEach(function(t){t.dispatchEvent(new KeyboardEvent(\'keydown\',{key:\'Escape\',code:\'Escape\',keyCode:27,bubbles:true}))})}};var mt=qmt(d);if(mt){mt.removeAttribute(\'disabled\');mt.addEventListener(\'click\',function(ev){ev.preventDefault();ev.stopPropagation();QinShell.pickModel()},true)}window.__qSetModel=function(L){var b=qmt(d);if(!b)return;var w=d.createTreeWalker(b,NodeFilter.SHOW_TEXT),n;while(n=w.nextNode()){if(/\\b(opus|sonnet|haiku|fable)\\b/i.test(n.nodeValue)){n.nodeValue=L;return}}};if(model)window.__qSetModel(model);window.__qSetDraft=function(t){if(e.tagName===\'TEXTAREA\')e.value=t;else{ph();e.innerText=t}QinShell.draft(t)};[].forEach.call(d.querySelectorAll(\'[data-qs]\'),function(n){n.scrollTop=+n.getAttribute(\'data-qs\')});var els=[].slice.call(d.querySelectorAll(\'textarea,[contenteditable=\"true\"]\')).filter(function(x){return x.offsetParent!==null});var e=els[els.length-1];if(!e)return;function txt(){return e.tagName===\'TEXTAREA\'?e.value:e.innerText}function ph(){e.classList.remove(\'is-empty\',\'is-editor-empty\');[].forEach.call(e.querySelectorAll(\'.is-empty,.is-editor-empty,[data-placeholder]\'),function(n){n.classList.remove(\'is-empty\',\'is-editor-empty\');n.removeAttribute(\'data-placeholder\')})}function clr(){if(e.tagName===\'TEXTAREA\')e.value=\'\';else e.innerHTML=\'<p><br></p>\'}if(e.tagName===\'TEXTAREA\'){e.removeAttribute(\'disabled\');e.removeAttribute(\'readonly\');}if(draft){if(e.tagName===\'TEXTAREA\')e.value=draft;else{ph();e.innerText=draft}}e.addEventListener(\'input\',function(){ph();QinShell.draft(txt())});var scope=e.closest(\'form\')||e.parentElement.parentElement.parentElement||d;var b=scope.querySelector(\'button[aria-label*=\"send\" i],button[type=submit]\')||d.querySelector(\'button[aria-label*=\"send\" i]\');function go(ev){if(ev){ev.preventDefault();ev.stopPropagation()}var t=txt().trim();if(!t)return;QinShell.send(t);QinShell.draft(\'\');clr();var sc=qsc(d).sort(function(a,b){return b.clientHeight-a.clientHeight})[0]||d.scrollingElement;var m=d.createElement(\'div\');m.textContent=t;m.style.cssText=\'margin:12px 12px 12px auto;max-width:85%;width:fit-content;padding:10px 14px;border-radius:16px;background:rgba(128,128,128,.2);white-space:pre-wrap;overflow-wrap:anywhere;font-size:1rem\';(sc.firstElementChild&&sc!==d.scrollingElement?sc.firstElementChild:d.body).appendChild(m);sc.scrollTop=sc.scrollHeight}if(b){b.removeAttribute(\'disabled\');b.disabled=false;b.addEventListener(\'click\',go,true)}var f=e.closest(\'form\');if(f)f.addEventListener(\'submit\',go,true);})("

.field private static final TEXT:[I

.field private static final TRACKERS:[Ljava/lang/String;

.field static final VERSION:Ljava/lang/String; = "1.45"

.field private static final WIDTHS:[I

.field private static final WIDTH_LABELS:[Ljava/lang/String;


# instance fields
.field private applyTries:I

.field private bar:Landroid/widget/ProgressBar;

.field private volatile blockTrackers:Z

.field private composerSeenAt:J

.field private volatile curPath:Ljava/lang/String;

.field private errorView:Landroid/widget/TextView;

.field private final expect:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private fileCb:Landroid/webkit/ValueCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/webkit/ValueCallback<",
            "[",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation
.end field

.field private freezeCount:I

.field private freezeHtml:Ljava/lang/String;

.field private freezeUrl:Ljava/lang/String;

.field private final goOffline:Ljava/lang/Runnable;

.field private hangStrikes:I

.field private imeLift:I

.field private final lastSaveKey:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private volatile lastShellInput:J

.field private lastTouch:J

.field private lastUrl:Ljava/lang/String;

.field private liveComposer:Z

.field private liveFailed:Z

.field private loadStartedAt:J

.field private longBack:Z

.field private netCb:Landroid/net/ConnectivityManager$NetworkCallback;

.field private online:Z

.field private onlineSince:J

.field private peekDlg:Landroid/app/AlertDialog;

.field private pending:Ljava/lang/String;

.field private pickerDlg:Landroid/app/AlertDialog;

.field private pickerHead:Landroid/widget/TextView;

.field private final pickerMarks:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/widget/CompoundButton;",
            ">;>;"
        }
    .end annotation
.end field

.field private pill:Landroid/widget/TextView;

.field private polling:Z

.field private prefs:Landroid/content/SharedPreferences;

.field private probedModels:Z

.field private progress:I

.field private reloads:I

.field private root:Landroid/widget/FrameLayout;

.field private final savedAt:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private savedMut:I

.field private savedMutUrl:Ljava/lang/String;

.field private final settleSaver:Ljava/lang/Runnable;

.field private sheetSoft:Z

.field private shell:Landroid/webkit/WebView;

.field private volatile shellDraft:Ljava/lang/String;

.field private shellLoading:Z

.field private shellUrl:Ljava/lang/String;

.field private softNow:Z

.field private spareShell:Landroid/webkit/WebView;

.field private final ui:Landroid/os/Handler;

.field private watchBase:I

.field private watchGen:I

.field private watchLast:I

.field private watchStable:I

.field private watching:Z

.field private web:Landroid/webkit/WebView;


# direct methods
.method public static synthetic $r8$lambda$5SCVtAJebk2Rf0ImCU9iLmg2eZg(Llite/code/qin/MainActivity;)V
    .registers 1

    invoke-direct {p0}, Llite/code/qin/MainActivity;->showAbout()V

    return-void
.end method

.method public static synthetic $r8$lambda$8TfAVPEOtQBzA2ao4Vtq5JAEkV8(Llite/code/qin/MainActivity;)V
    .registers 1

    invoke-direct {p0}, Llite/code/qin/MainActivity;->resetSiteData()V

    return-void
.end method

.method public static synthetic $r8$lambda$9LJa_VcwOnMA3Prjm8Jb21s9J04(Llite/code/qin/MainActivity;)V
    .registers 1

    invoke-direct {p0}, Llite/code/qin/MainActivity;->openEmbedded()V

    return-void
.end method

.method public static synthetic $r8$lambda$P7D8NRNHHZ1pjN13dMEd0_xfUVk(Llite/code/qin/MainActivity;)V
    .registers 1

    invoke-direct {p0}, Llite/code/qin/MainActivity;->poll()V

    return-void
.end method

.method public static synthetic $r8$lambda$SZ7zPJB7bQkVj3-AdOSp9-yUyz4(Llite/code/qin/MainActivity;)V
    .registers 1

    invoke-direct {p0}, Llite/code/qin/MainActivity;->showGoTo()V

    return-void
.end method

.method public static synthetic $r8$lambda$jDUu6BG4vp7QRhzIFr2TSMFkB8M(Llite/code/qin/MainActivity;)V
    .registers 1

    invoke-direct {p0}, Llite/code/qin/MainActivity;->copyLayout()V

    return-void
.end method

.method public static synthetic $r8$lambda$mP3nRPlbfYHpNk6i8hZ8hN82doQ(Llite/code/qin/MainActivity;)V
    .registers 1

    invoke-direct {p0}, Llite/code/qin/MainActivity;->pickText()V

    return-void
.end method

.method public static synthetic $r8$lambda$pZk6LJwqeh_XFmvwqmN5JSKKthA(Llite/code/qin/MainActivity;)V
    .registers 1

    invoke-direct {p0}, Llite/code/qin/MainActivity;->pickWidth()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 30

    const/16 v0, 0x168

    const/16 v1, 0x190

    const/4 v2, 0x0

    const/16 v3, 0x140

    .line 76
    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v0

    sput-object v0, Llite/code/qin/MainActivity;->WIDTHS:[I

    .line 77
    const-string v0, "360 px (small)"

    const-string v1, "400 px (smallest)"

    const-string v2, "Phone\'s display size (largest, recommended)"

    const-string v3, "320 px (smaller)"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Llite/code/qin/MainActivity;->WIDTH_LABELS:[Ljava/lang/String;

    const/4 v0, 0x7

    .line 80
    new-array v0, v0, [I

    fill-array-data v0, :array_64

    sput-object v0, Llite/code/qin/MainActivity;->TEXT:[I

    .line 1040
    const-string v28, "heap.io"

    const-string v29, "heapanalytics.com"

    const-string v1, "segment.io"

    const-string v2, "segment.com"

    const-string v3, "segmentapis.com"

    const-string v4, "sentry.io"

    const-string v5, "sentry-cdn.com"

    const-string v6, "google-analytics.com"

    const-string v7, "googletagmanager.com"

    const-string v8, "doubleclick.net"

    const-string v9, "googleadservices.com"

    const-string v10, "googlesyndication.com"

    const-string v11, "intercom.io"

    const-string v12, "intercomcdn.com"

    const-string v13, "intercomassets.com"

    const-string v14, "datadoghq.com"

    const-string v15, "datadoghq-browser-agent.com"

    const-string v16, "facebook.net"

    const-string v17, "hotjar.com"

    const-string v18, "fullstory.com"

    const-string v19, "redditstatic.com"

    const-string v20, "reddit.com"

    const-string v21, "ads.linkedin.com"

    const-string v22, "snap.licdn.com"

    const-string v23, "analytics.tiktok.com"

    const-string v24, "bat.bing.com"

    const-string v25, "clarity.ms"

    const-string v26, "amplitude.com"

    const-string v27, "mixpanel.com"

    filled-new-array/range {v1 .. v29}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Llite/code/qin/MainActivity;->TRACKERS:[Ljava/lang/String;

    return-void

    :array_64
    .array-data 4
        0x0
        0x64
        0x73
        0x82
        0x96
        0xaf
        0xc8
    .end array-data
.end method

.method public constructor <init>()V
    .registers 4

    .line 68
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 89
    const-string v0, "https://claude.ai/code"

    iput-object v0, p0, Llite/code/qin/MainActivity;->lastUrl:Ljava/lang/String;

    .line 93
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Llite/code/qin/MainActivity;->ui:Landroid/os/Handler;

    const/4 v0, -0x1

    .line 178
    iput v0, p0, Llite/code/qin/MainActivity;->watchBase:I

    iput v0, p0, Llite/code/qin/MainActivity;->watchLast:I

    const/4 v1, 0x1

    .line 1035
    iput-boolean v1, p0, Llite/code/qin/MainActivity;->blockTrackers:Z

    .line 1037
    const-string v2, ""

    iput-object v2, p0, Llite/code/qin/MainActivity;->curPath:Ljava/lang/String;

    .line 1291
    iput-object v2, p0, Llite/code/qin/MainActivity;->shellDraft:Ljava/lang/String;

    .line 1293
    iput-boolean v1, p0, Llite/code/qin/MainActivity;->online:Z

    .line 1424
    new-instance v1, Llite/code/qin/MainActivity$$ExternalSyntheticLambda13;

    invoke-direct {v1, p0}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda13;-><init>(Llite/code/qin/MainActivity;)V

    iput-object v1, p0, Llite/code/qin/MainActivity;->goOffline:Ljava/lang/Runnable;

    .line 1856
    iput v0, p0, Llite/code/qin/MainActivity;->savedMut:I

    .line 1858
    new-instance v0, Llite/code/qin/MainActivity$4;

    invoke-direct {v0, p0}, Llite/code/qin/MainActivity$4;-><init>(Llite/code/qin/MainActivity;)V

    iput-object v0, p0, Llite/code/qin/MainActivity;->settleSaver:Ljava/lang/Runnable;

    .line 1900
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Llite/code/qin/MainActivity;->lastSaveKey:Ljava/util/Map;

    .line 1901
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Llite/code/qin/MainActivity;->savedAt:Ljava/util/Map;

    .line 2351
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Llite/code/qin/MainActivity;->pickerMarks:Ljava/util/Map;

    .line 2352
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Llite/code/qin/MainActivity;->expect:Ljava/util/Map;

    return-void
.end method

.method static synthetic access$1000(Llite/code/qin/MainActivity;)Landroid/webkit/WebView;
    .registers 1

    .line 68
    iget-object p0, p0, Llite/code/qin/MainActivity;->shell:Landroid/webkit/WebView;

    return-object p0
.end method

.method static synthetic access$1002(Llite/code/qin/MainActivity;Landroid/webkit/WebView;)Landroid/webkit/WebView;
    .registers 2

    .line 68
    iput-object p1, p0, Llite/code/qin/MainActivity;->shell:Landroid/webkit/WebView;

    return-object p1
.end method

.method static synthetic access$1100(Llite/code/qin/MainActivity;)Landroid/widget/ProgressBar;
    .registers 1

    .line 68
    iget-object p0, p0, Llite/code/qin/MainActivity;->bar:Landroid/widget/ProgressBar;

    return-object p0
.end method

.method static synthetic access$1200(Llite/code/qin/MainActivity;)Ljava/lang/String;
    .registers 1

    .line 68
    iget-object p0, p0, Llite/code/qin/MainActivity;->lastUrl:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1202(Llite/code/qin/MainActivity;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 68
    iput-object p1, p0, Llite/code/qin/MainActivity;->lastUrl:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1300(Llite/code/qin/MainActivity;)V
    .registers 1

    .line 68
    invoke-direct {p0}, Llite/code/qin/MainActivity;->inject()V

    return-void
.end method

.method static synthetic access$1400(Llite/code/qin/MainActivity;Ljava/lang/String;)V
    .registers 2

    .line 68
    invoke-direct {p0, p1}, Llite/code/qin/MainActivity;->onLiveFailed(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1500(Llite/code/qin/MainActivity;)Z
    .registers 1

    .line 68
    iget-boolean p0, p0, Llite/code/qin/MainActivity;->online:Z

    return p0
.end method

.method static synthetic access$1600(Llite/code/qin/MainActivity;Ljava/lang/String;)Z
    .registers 2

    .line 68
    invoke-direct {p0, p1}, Llite/code/qin/MainActivity;->hasPage(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1700(Llite/code/qin/MainActivity;Ljava/lang/String;)I
    .registers 2

    .line 68
    invoke-direct {p0, p1}, Llite/code/qin/MainActivity;->savedLen(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static synthetic access$1800(Llite/code/qin/MainActivity;)Landroid/os/Handler;
    .registers 1

    .line 68
    iget-object p0, p0, Llite/code/qin/MainActivity;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$1900(Llite/code/qin/MainActivity;Ljava/lang/String;)Z
    .registers 2

    .line 68
    invoke-direct {p0, p1}, Llite/code/qin/MainActivity;->showShell(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$2000(Llite/code/qin/MainActivity;)V
    .registers 1

    .line 68
    invoke-direct {p0}, Llite/code/qin/MainActivity;->startPolling()V

    return-void
.end method

.method static synthetic access$2100(Llite/code/qin/MainActivity;)Lorg/json/JSONObject;
    .registers 1

    .line 68
    invoke-direct {p0}, Llite/code/qin/MainActivity;->pageIndex()Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2200(Llite/code/qin/MainActivity;)Landroid/widget/FrameLayout;
    .registers 1

    .line 68
    iget-object p0, p0, Llite/code/qin/MainActivity;->root:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static synthetic access$2300(Llite/code/qin/MainActivity;)V
    .registers 1

    .line 68
    invoke-direct {p0}, Llite/code/qin/MainActivity;->createWebView()V

    return-void
.end method

.method static synthetic access$2400(Llite/code/qin/MainActivity;)Z
    .registers 1

    .line 68
    invoke-direct {p0}, Llite/code/qin/MainActivity;->showShell()Z

    move-result p0

    return p0
.end method

.method static synthetic access$2500(Llite/code/qin/MainActivity;)Landroid/webkit/WebView;
    .registers 1

    .line 68
    iget-object p0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    return-object p0
.end method

.method static synthetic access$2600(Llite/code/qin/MainActivity;)J
    .registers 3

    .line 68
    iget-wide v0, p0, Llite/code/qin/MainActivity;->lastTouch:J

    return-wide v0
.end method

.method static synthetic access$2700(Llite/code/qin/MainActivity;)V
    .registers 1

    .line 68
    invoke-direct {p0}, Llite/code/qin/MainActivity;->savePage()V

    return-void
.end method

.method static synthetic access$2800(Ljava/lang/String;)I
    .registers 1

    .line 68
    invoke-static {p0}, Llite/code/qin/MainActivity;->readyCount(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static synthetic access$2902(Llite/code/qin/MainActivity;I)I
    .registers 2

    .line 68
    iput p1, p0, Llite/code/qin/MainActivity;->progress:I

    return p1
.end method

.method static synthetic access$3000(Llite/code/qin/MainActivity;)Landroid/webkit/ValueCallback;
    .registers 1

    .line 68
    iget-object p0, p0, Llite/code/qin/MainActivity;->fileCb:Landroid/webkit/ValueCallback;

    return-object p0
.end method

.method static synthetic access$3002(Llite/code/qin/MainActivity;Landroid/webkit/ValueCallback;)Landroid/webkit/ValueCallback;
    .registers 2

    .line 68
    iput-object p1, p0, Llite/code/qin/MainActivity;->fileCb:Landroid/webkit/ValueCallback;

    return-object p1
.end method

.method static synthetic access$302(Llite/code/qin/MainActivity;I)I
    .registers 2

    .line 68
    iput p1, p0, Llite/code/qin/MainActivity;->hangStrikes:I

    return p1
.end method

.method static synthetic access$304(Llite/code/qin/MainActivity;)I
    .registers 2

    .line 68
    iget v0, p0, Llite/code/qin/MainActivity;->hangStrikes:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Llite/code/qin/MainActivity;->hangStrikes:I

    return v0
.end method

.method static synthetic access$3100(Llite/code/qin/MainActivity;Ljava/lang/String;)V
    .registers 2

    .line 68
    invoke-direct {p0, p1}, Llite/code/qin/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3200(Llite/code/qin/MainActivity;)Landroid/content/SharedPreferences;
    .registers 1

    .line 68
    iget-object p0, p0, Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;

    return-object p0
.end method

.method static synthetic access$3300(Llite/code/qin/MainActivity;)V
    .registers 1

    .line 68
    invoke-direct {p0}, Llite/code/qin/MainActivity;->haptic()V

    return-void
.end method

.method static synthetic access$3400(Llite/code/qin/MainActivity;)Landroid/app/AlertDialog;
    .registers 1

    .line 68
    iget-object p0, p0, Llite/code/qin/MainActivity;->peekDlg:Landroid/app/AlertDialog;

    return-object p0
.end method

.method static synthetic access$3402(Llite/code/qin/MainActivity;Landroid/app/AlertDialog;)Landroid/app/AlertDialog;
    .registers 2

    .line 68
    iput-object p1, p0, Llite/code/qin/MainActivity;->peekDlg:Landroid/app/AlertDialog;

    return-object p1
.end method

.method static synthetic access$3500(Llite/code/qin/MainActivity;Ljava/lang/String;)V
    .registers 2

    .line 68
    invoke-direct {p0, p1}, Llite/code/qin/MainActivity;->nativeShare(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3600(Llite/code/qin/MainActivity;Ljava/lang/String;)V
    .registers 2

    .line 68
    invoke-direct {p0, p1}, Llite/code/qin/MainActivity;->applyThemeColor(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3700(Llite/code/qin/MainActivity;)V
    .registers 1

    .line 68
    invoke-direct {p0}, Llite/code/qin/MainActivity;->showModelPicker()V

    return-void
.end method

.method static synthetic access$3800(Llite/code/qin/MainActivity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 68
    invoke-direct {p0, p1, p2}, Llite/code/qin/MainActivity;->showGenericSheet(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3900(Llite/code/qin/MainActivity;)Ljava/lang/String;
    .registers 1

    .line 68
    iget-object p0, p0, Llite/code/qin/MainActivity;->pending:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$400(Llite/code/qin/MainActivity;)Z
    .registers 1

    .line 68
    iget-boolean p0, p0, Llite/code/qin/MainActivity;->blockTrackers:Z

    return p0
.end method

.method static synthetic access$4000(Llite/code/qin/MainActivity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 68
    invoke-direct {p0, p1, p2}, Llite/code/qin/MainActivity;->setPending(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$4100(Llite/code/qin/MainActivity;)V
    .registers 1

    .line 68
    invoke-direct {p0}, Llite/code/qin/MainActivity;->updatePill()V

    return-void
.end method

.method static synthetic access$4200(Llite/code/qin/MainActivity;Ljava/lang/String;)V
    .registers 2

    .line 68
    invoke-direct {p0, p1}, Llite/code/qin/MainActivity;->onSheetState(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$4300(Llite/code/qin/MainActivity;)Z
    .registers 1

    .line 68
    iget-boolean p0, p0, Llite/code/qin/MainActivity;->sheetSoft:Z

    return p0
.end method

.method static synthetic access$4302(Llite/code/qin/MainActivity;Z)Z
    .registers 2

    .line 68
    iput-boolean p1, p0, Llite/code/qin/MainActivity;->sheetSoft:Z

    return p1
.end method

.method static synthetic access$4400(Llite/code/qin/MainActivity;Z)V
    .registers 2

    .line 68
    invoke-direct {p0, p1}, Llite/code/qin/MainActivity;->setSoftDraw(Z)V

    return-void
.end method

.method static synthetic access$4502(Llite/code/qin/MainActivity;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 68
    iput-object p1, p0, Llite/code/qin/MainActivity;->freezeHtml:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$4600(Llite/code/qin/MainActivity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 68
    invoke-direct {p0, p1, p2}, Llite/code/qin/MainActivity;->attachShell(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$4700(Llite/code/qin/MainActivity;Z)V
    .registers 2

    .line 68
    invoke-direct {p0, p1}, Llite/code/qin/MainActivity;->netState(Z)V

    return-void
.end method

.method static synthetic access$4800(Llite/code/qin/MainActivity;)Ljava/lang/String;
    .registers 1

    .line 68
    iget-object p0, p0, Llite/code/qin/MainActivity;->shellDraft:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$4802(Llite/code/qin/MainActivity;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 68
    iput-object p1, p0, Llite/code/qin/MainActivity;->shellDraft:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$4902(Llite/code/qin/MainActivity;J)J
    .registers 3

    .line 68
    iput-wide p1, p0, Llite/code/qin/MainActivity;->lastShellInput:J

    return-wide p1
.end method

.method static synthetic access$500(Llite/code/qin/MainActivity;)Ljava/lang/String;
    .registers 1

    .line 68
    iget-object p0, p0, Llite/code/qin/MainActivity;->curPath:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$5000(Llite/code/qin/MainActivity;)Ljava/lang/String;
    .registers 1

    .line 68
    iget-object p0, p0, Llite/code/qin/MainActivity;->shellUrl:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$502(Llite/code/qin/MainActivity;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 68
    iput-object p1, p0, Llite/code/qin/MainActivity;->curPath:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$5100(Llite/code/qin/MainActivity;)Z
    .registers 1

    .line 68
    iget-boolean p0, p0, Llite/code/qin/MainActivity;->liveFailed:Z

    return p0
.end method

.method static synthetic access$5200(Llite/code/qin/MainActivity;)I
    .registers 1

    .line 68
    iget p0, p0, Llite/code/qin/MainActivity;->savedMut:I

    return p0
.end method

.method static synthetic access$5202(Llite/code/qin/MainActivity;I)I
    .registers 2

    .line 68
    iput p1, p0, Llite/code/qin/MainActivity;->savedMut:I

    return p1
.end method

.method static synthetic access$5300(Llite/code/qin/MainActivity;)Ljava/lang/String;
    .registers 1

    .line 68
    iget-object p0, p0, Llite/code/qin/MainActivity;->savedMutUrl:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$5302(Llite/code/qin/MainActivity;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 68
    iput-object p1, p0, Llite/code/qin/MainActivity;->savedMutUrl:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$5400(Llite/code/qin/MainActivity;Z)V
    .registers 2

    .line 68
    invoke-direct {p0, p1}, Llite/code/qin/MainActivity;->savePage(Z)V

    return-void
.end method

.method static synthetic access$5600(Llite/code/qin/MainActivity;Ljava/lang/String;)V
    .registers 2

    .line 68
    invoke-direct {p0, p1}, Llite/code/qin/MainActivity;->goTo(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$5700(Llite/code/qin/MainActivity;)Landroid/webkit/WebView;
    .registers 1

    .line 68
    iget-object p0, p0, Llite/code/qin/MainActivity;->spareShell:Landroid/webkit/WebView;

    return-object p0
.end method

.method static synthetic access$5702(Llite/code/qin/MainActivity;Landroid/webkit/WebView;)Landroid/webkit/WebView;
    .registers 2

    .line 68
    iput-object p1, p0, Llite/code/qin/MainActivity;->spareShell:Landroid/webkit/WebView;

    return-object p1
.end method

.method static synthetic access$5800(Llite/code/qin/MainActivity;)Lorg/json/JSONObject;
    .registers 1

    .line 68
    invoke-direct {p0}, Llite/code/qin/MainActivity;->pendingChoices()Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$600(Ljava/lang/String;)Z
    .registers 1

    .line 68
    invoke-static {p0}, Llite/code/qin/MainActivity;->isTracker(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$700(Landroid/net/Uri;)Z
    .registers 1

    .line 68
    invoke-static {p0}, Llite/code/qin/MainActivity;->isInternal(Landroid/net/Uri;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$800(Llite/code/qin/MainActivity;Landroid/net/Uri;)V
    .registers 2

    .line 68
    invoke-direct {p0, p1}, Llite/code/qin/MainActivity;->openExternal(Landroid/net/Uri;)V

    return-void
.end method

.method static synthetic access$902(Llite/code/qin/MainActivity;J)J
    .registers 3

    .line 68
    iput-wide p1, p0, Llite/code/qin/MainActivity;->loadStartedAt:J

    return-wide p1
.end method

.method private applyKeyboardMode()V
    .registers 5

    .line 1074
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_27

    .line 1075
    invoke-virtual {p0}, Llite/code/qin/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/Window;->setDecorFitsSystemWindows(Z)V

    .line 1076
    invoke-virtual {p0}, Llite/code/qin/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 1078
    iget-object v0, p0, Llite/code/qin/MainActivity;->root:Landroid/widget/FrameLayout;

    new-instance v1, Llite/code/qin/MainActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda0;-><init>(Llite/code/qin/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 1088
    iget-object v0, p0, Llite/code/qin/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->requestApplyInsets()V

    goto :goto_3f

    .line 1090
    :cond_27
    invoke-virtual {p0}, Llite/code/qin/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 1091
    iget-object v1, p0, Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "pan"

    const/4 v3, 0x1

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_39

    const/16 v1, 0x20

    goto :goto_3b

    :cond_39
    const/16 v1, 0x10

    :goto_3b
    or-int/2addr v1, v3

    .line 1090
    invoke-virtual {v0, v1}, Landroid/view/Window;->setSoftInputMode(I)V

    :goto_3f
    return-void
.end method

.method private applySettings()V
    .registers 3

    .line 380
    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    if-nez v0, :cond_5

    return-void

    .line 381
    :cond_5
    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-direct {p0}, Llite/code/qin/MainActivity;->textZoom()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setTextZoom(I)V

    .line 382
    invoke-direct {p0}, Llite/code/qin/MainActivity;->inject()V

    return-void
.end method

.method private applyThemeColor(Ljava/lang/String;)V
    .registers 10

    .line 1237
    const-string v0, "(\\d+),\\s*(\\d+),\\s*(\\d+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    if-nez p1, :cond_a

    const-string p1, ""

    :cond_a
    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 1238
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-nez v0, :cond_15

    return-void

    :cond_15
    const/4 v0, 0x1

    .line 1239
    invoke-virtual {p1, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x2

    invoke-virtual {p1, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x3

    invoke-virtual {p1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    shl-int/lit8 v3, v1, 0x10

    const/high16 v4, -0x1000000

    or-int/2addr v3, v4

    shl-int/lit8 v4, v2, 0x8

    or-int/2addr v3, v4

    or-int/2addr v3, p1

    const-wide v4, 0x3fd322d0e5604189L    # 0.299

    int-to-double v6, v1

    mul-double/2addr v6, v4

    const-wide v4, 0x3fe2c8b439581062L    # 0.587

    int-to-double v1, v2

    mul-double/2addr v1, v4

    add-double/2addr v6, v1

    const-wide v1, 0x3fbd2f1a9fbe76c9L    # 0.114

    int-to-double v4, p1

    mul-double/2addr v4, v1

    add-double/2addr v6, v4

    const-wide v1, 0x4062c00000000000L    # 150.0

    cmpl-double p1, v6, v1

    const/4 v1, 0x0

    if-lez p1, :cond_5b

    goto :goto_5c

    :cond_5b
    move v0, v1

    .line 1242
    :goto_5c
    invoke-virtual {p0}, Llite/code/qin/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v3}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 1243
    invoke-virtual {p0}, Llite/code/qin/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v3}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 1244
    iget-object p1, p0, Llite/code/qin/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v3}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 1245
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    if-lt p1, v2, :cond_8f

    invoke-virtual {p0}, Llite/code/qin/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object p1

    if-eqz p1, :cond_8f

    .line 1248
    invoke-virtual {p0}, Llite/code/qin/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object p1

    const/16 v2, 0x18

    if-eqz v0, :cond_8c

    move v1, v2

    :cond_8c
    invoke-interface {p1, v1, v2}, Landroid/view/WindowInsetsController;->setSystemBarsAppearance(II)V

    .line 1250
    :cond_8f
    iget-object p1, p0, Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "barColor"

    invoke-interface {p1, v0, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private attachShell(Ljava/lang/String;Ljava/lang/String;)V
    .registers 11

    .line 1965
    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    if-nez v0, :cond_5

    return-void

    .line 1966
    :cond_5
    iget-object v1, p0, Llite/code/qin/MainActivity;->shell:Landroid/webkit/WebView;

    if-eqz v1, :cond_16

    .line 1967
    iput-object p2, p0, Llite/code/qin/MainActivity;->shellUrl:Ljava/lang/String;

    .line 1968
    const-string v4, "text/html"

    const-string v5, "utf-8"

    move-object v2, p2

    move-object v3, p1

    move-object v6, p2

    invoke-virtual/range {v1 .. v6}, Landroid/webkit/WebView;->loadDataWithBaseURL(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 1971
    :cond_16
    iput-object p2, p0, Llite/code/qin/MainActivity;->shellUrl:Ljava/lang/String;

    .line 1972
    iget-object v0, p0, Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "draft"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Llite/code/qin/MainActivity;->shellDraft:Ljava/lang/String;

    .line 1973
    iget-object v0, p0, Llite/code/qin/MainActivity;->spareShell:Landroid/webkit/WebView;

    const/16 v7, 0x8

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_64

    .line 1975
    iput-object v1, p0, Llite/code/qin/MainActivity;->spareShell:Landroid/webkit/WebView;

    .line 1976
    invoke-virtual {v0}, Landroid/webkit/WebView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    const/high16 v1, 0x3f800000    # 1.0f

    .line 1977
    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setAlpha(F)V

    .line 1978
    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->setVisibility(I)V

    .line 1979
    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    invoke-direct {p0}, Llite/code/qin/MainActivity;->textZoom()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setTextZoom(I)V

    .line 1980
    iput-object v0, p0, Llite/code/qin/MainActivity;->shell:Landroid/webkit/WebView;

    .line 1981
    const-string v4, "text/html"

    const-string v5, "utf-8"

    move-object v1, v0

    move-object v2, p2

    move-object v3, p1

    move-object v6, p2

    invoke-virtual/range {v1 .. v6}, Landroid/webkit/WebView;->loadDataWithBaseURL(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1982
    iget-object p1, p0, Llite/code/qin/MainActivity;->bar:Landroid/widget/ProgressBar;

    invoke-virtual {p1, v7}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 1983
    iget-object p1, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->getTranslationY()F

    move-result p1

    invoke-virtual {v0, p1}, Landroid/webkit/WebView;->setTranslationY(F)V

    return-void

    .line 1986
    :cond_64
    new-instance v0, Landroid/webkit/WebView;

    invoke-direct {v0, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    .line 1987
    invoke-direct {p0}, Llite/code/qin/MainActivity;->bgColor()I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    .line 1988
    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->setVerticalScrollBarEnabled(Z)V

    .line 1989
    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v3

    const/4 v4, 0x1

    .line 1990
    invoke-virtual {v3, v4}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 1991
    invoke-virtual {v3, v4}, Landroid/webkit/WebSettings;->setCacheMode(I)V

    .line 1992
    invoke-virtual {v3, v4}, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V

    .line 1993
    invoke-virtual {v3, v4}, Landroid/webkit/WebSettings;->setLoadWithOverviewMode(Z)V

    .line 1994
    invoke-virtual {v3, v2}, Landroid/webkit/WebSettings;->setSupportZoom(Z)V

    .line 1995
    invoke-virtual {v3, v2}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    .line 1996
    invoke-direct {p0}, Llite/code/qin/MainActivity;->textZoom()I

    move-result v2

    invoke-virtual {v3, v2}, Landroid/webkit/WebSettings;->setTextZoom(I)V

    .line 1997
    new-instance v2, Llite/code/qin/MainActivity$Bridge;

    invoke-direct {v2, p0, v1}, Llite/code/qin/MainActivity$Bridge;-><init>(Llite/code/qin/MainActivity;Llite/code/qin/MainActivity$1;)V

    const-string v1, "QinShell"

    invoke-virtual {v0, v2, v1}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1998
    new-instance v1, Llite/code/qin/MainActivity$5;

    invoke-direct {v1, p0}, Llite/code/qin/MainActivity$5;-><init>(Llite/code/qin/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 2035
    iget-object v1, p0, Llite/code/qin/MainActivity;->root:Landroid/widget/FrameLayout;

    iget-object v2, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->indexOfChild(Landroid/view/View;)I

    move-result v2

    add-int/2addr v2, v4

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 2036
    const-string v4, "text/html"

    const-string v5, "utf-8"

    move-object v1, v0

    move-object v2, p2

    move-object v3, p1

    move-object v6, p2

    invoke-virtual/range {v1 .. v6}, Landroid/webkit/WebView;->loadDataWithBaseURL(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2037
    iput-object v0, p0, Llite/code/qin/MainActivity;->shell:Landroid/webkit/WebView;

    .line 2038
    iget-object p1, p0, Llite/code/qin/MainActivity;->bar:Landroid/widget/ProgressBar;

    invoke-virtual {p1, v7}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 2039
    iget-object p1, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->getTranslationY()F

    move-result p1

    invoke-virtual {v0, p1}, Landroid/webkit/WebView;->setTranslationY(F)V

    return-void
.end method

.method private bgColor()I
    .registers 2

    .line 2610
    invoke-direct {p0}, Llite/code/qin/MainActivity;->isNight()Z

    move-result v0

    if-eqz v0, :cond_a

    const v0, -0xd9d9dc

    goto :goto_d

    :cond_a
    const v0, -0x5060b

    :goto_d
    return v0
.end method

.method private buildPill()V
    .registers 6

    .line 1383
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Llite/code/qin/MainActivity;->pill:Landroid/widget/TextView;

    const/high16 v1, 0x41500000    # 13.0f

    .line 1384
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1385
    iget-object v0, p0, Llite/code/qin/MainActivity;->pill:Landroid/widget/TextView;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1386
    iget-object v0, p0, Llite/code/qin/MainActivity;->pill:Landroid/widget/TextView;

    const/16 v1, 0xc

    invoke-direct {p0, v1}, Llite/code/qin/MainActivity;->dp(I)I

    move-result v2

    const/4 v3, 0x5

    invoke-direct {p0, v3}, Llite/code/qin/MainActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v1}, Llite/code/qin/MainActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, v3}, Llite/code/qin/MainActivity;->dp(I)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1387
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v1, -0x1fcccccf

    .line 1388
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 v1, 0xe

    .line 1389
    invoke-direct {p0, v1}, Llite/code/qin/MainActivity;->dp(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1390
    iget-object v1, p0, Llite/code/qin/MainActivity;->pill:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1391
    iget-object v0, p0, Llite/code/qin/MainActivity;->pill:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1392
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x2

    const/16 v2, 0x31

    invoke-direct {v0, v1, v1, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/4 v1, 0x6

    .line 1393
    invoke-direct {p0, v1}, Llite/code/qin/MainActivity;->dp(I)I

    move-result v1

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 1394
    iget-object v1, p0, Llite/code/qin/MainActivity;->root:Landroid/widget/FrameLayout;

    iget-object v2, p0, Llite/code/qin/MainActivity;->pill:Landroid/widget/TextView;

    invoke-virtual {v1, v2, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private check(Ljava/lang/String;Z)Ljava/lang/String;
    .registers 4

    .line 809
    iget-object v0, p0, Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_b

    const-string p1, "\u2713 "

    goto :goto_d

    :cond_b
    const-string p1, "   "

    :goto_d
    return-object p1
.end method

.method private checkWebView()V
    .registers 6

    .line 985
    invoke-direct {p0}, Llite/code/qin/MainActivity;->webViewMajor()I

    move-result v0

    if-ltz v0, :cond_65

    const/16 v1, 0x73

    if-ge v0, v1, :cond_65

    .line 986
    iget-object v1, p0, Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const/4 v2, 0x0

    const-string v3, "warnedWv"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    if-ne v1, v0, :cond_16

    goto :goto_65

    .line 987
    :cond_16
    iget-object v1, p0, Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v3, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 988
    invoke-static {}, Landroid/webkit/WebView;->getCurrentWebViewPackage()Landroid/content/pm/PackageInfo;

    move-result-object v1

    .line 989
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v3, "WebView is too old"

    .line 990
    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "This phone\'s web engine is version "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ". claude.ai and its Cloudflare check need version 115 or newer, so pages load slowly and verification can hang.\n\nUpdate \"Android System WebView\" (or Chrome), then reopen this app.\n\n"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 994
    invoke-direct {p0}, Llite/code/qin/MainActivity;->webViewInfo()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 991
    invoke-virtual {v2, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v2, Llite/code/qin/MainActivity$$ExternalSyntheticLambda8;

    invoke-direct {v2, p0, v1}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda8;-><init>(Llite/code/qin/MainActivity;Landroid/content/pm/PackageInfo;)V

    .line 995
    const-string v1, "Update"

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Later"

    const/4 v2, 0x0

    .line 1003
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1004
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :cond_65
    :goto_65
    return-void
.end method

.method private choose(Ljava/lang/String;Ljava/lang/String;)V
    .registers 9

    const-string v0, "Using when online: "

    .line 2408
    iget-object v1, p0, Llite/code/qin/MainActivity;->shell:Landroid/webkit/WebView;

    const/4 v2, 0x0

    const-string v3, ")"

    if-nez v1, :cond_53

    iget-object v1, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    if-eqz v1, :cond_53

    iget-boolean v1, p0, Llite/code/qin/MainActivity;->online:Z

    if-eqz v1, :cond_53

    .line 2409
    iget-object v0, p0, Llite/code/qin/MainActivity;->expect:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x0

    .line 2410
    iput p1, p0, Llite/code/qin/MainActivity;->applyTries:I

    .line 2411
    iget-object p1, p0, Llite/code/qin/MainActivity;->pickerHead:Landroid/widget/TextView;

    if-eqz p1, :cond_33

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Switching to "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\u2026"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2412
    :cond_33
    iget-object p1, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "(function(L){var d=document;function qmt(d){var best=null;[].forEach.call(d.querySelectorAll(\'button,[role=combobox],[aria-haspopup]\'),function(b){var t=(b.innerText||b.getAttribute(\'aria-label\')||\'\');if(/\\b(opus|sonnet|haiku|fable)\\b/i.test(t)&&t.length<80&&b.offsetParent!==null){if(!best||b.hasAttribute(\'aria-haspopup\'))best=b}});return best}function qmi(d){return [].slice.call(d.querySelectorAll(\'[role=option],[role=menuitemradio],[role=menuitem],[role=radio],[data-vaul-drawer] button,[role=dialog] button,[role=listbox]>*\'))}function qml(n){return (n.innerText||\'\').trim().split(\'\\n\').map(function(x){return x.trim()}).filter(Boolean)}function qmo(d){var out=[],seen={},tb=qmt(d),tt=tb?(tb.innerText||\'\'):\'\';qmi(d).forEach(function(n){var ls=qml(n);if(!ls.length)return;var l=ls[0];if(!/\\b(opus|sonnet|haiku|fable)\\b/i.test(ls.join(\' \'))||seen[l]||l.length>60)return;seen[l]=1;var c=n.getAttribute(\'aria-checked\')===\'true\'||n.getAttribute(\'aria-selected\')===\'true\'||n.getAttribute(\'data-state\')===\'checked\'||(tt&&tt.indexOf(l)>=0);out.push({l:l,s:ls.slice(1).join(\' \').slice(0,120),c:!!c})});return out}var QSEL=\'button,[role=option],[role=menuitemradio],[role=menuitemcheckbox],[role=menuitem],[role=radio],[role=switch],[role=tab],[role=checkbox]\';var QMR=/\\b(opus|sonnet|haiku|fable)\\b/i;function qsh(d){var c=[].filter.call(d.querySelectorAll(\'[data-vaul-drawer],[role=dialog],[role=menu],[role=listbox],[data-radix-popper-content-wrapper]\'),function(n){var b=n.getBoundingClientRect();return b.width>0&&b.height>0&&b.right>0&&b.left<innerWidth&&b.bottom>0&&b.top<innerHeight});return c[c.length-1]||null}function qitems(s){var all=[].slice.call(s.querySelectorAll(QSEL));return all.filter(function(n){if(/close|dismiss|back/i.test(n.getAttribute(\'aria-label\')||\'\'))return false;var p=n.parentElement;while(p&&p!==s){if(all.indexOf(p)>=0)return false;p=p.parentElement}var l=qml(n);return l.length&&l[0].length<=40})}function qsel(n){var a=function(k){return n.getAttribute(k)},ds=a(\'data-state\');return a(\'aria-checked\')===\'true\'||a(\'aria-selected\')===\'true\'||a(\'aria-pressed\')===\'true\'||ds===\'checked\'||ds===\'on\'||ds===\'active\'||!!n.querySelector(\'[data-state=checked],[aria-checked=true]\')}function qtitle(g,s){var e=g;for(var up=0;up<4&&e&&e!==s;up++){var p=e.previousElementSibling;while(p){var t=(p.innerText||\'\').trim();if(t&&t.length<=30&&t.indexOf(\'\\n\')<0&&!p.querySelector(QSEL)&&!p.matches(QSEL))return t;p=p.previousElementSibling}e=e.parentElement}return \'\'}function qread(d){var s=qsh(d);if(!s)return null;var it=qitems(s),tb=qmt(d),tt=tb?(tb.innerText||\'\'):\'\',groups=[],keys=[],mg={t:\'Model\',k:\'radio\',i:[]};it.forEach(function(n){var ls=qml(n),l=ls[0],item={l:l,s:ls.slice(1).join(\' \').slice(0,100),c:qsel(n)},role=n.getAttribute(\'role\')||\'\';if(QMR.test(ls.join(\' \'))){if(!mg.i.some(function(x){return x.l===l}))mg.i.push(item);return}var g=n.parentElement;while(g&&g!==s&&it.filter(function(x){return g.contains(x)}).length<2)g=g.parentElement;var ix=keys.indexOf(g);if(ix<0){keys.push(g);groups.push({t:qtitle(g,s)||\'Options\',k:/switch|checkbox/.test(role)?\'toggle\':\'radio\',i:[]});ix=groups.length-1}if(!groups[ix].i.some(function(x){return x.l===l}))groups[ix].i.push(item)});if(mg.i.length&&tt){var best=null;mg.i.forEach(function(x){var k=tt.indexOf(x.l);if(k>=0&&!/[0-9.]/.test(tt.charAt(k+x.l.length)||\'\')&&(!best||x.l.length>best.l.length))best=x});if(best)mg.i.forEach(function(x){x.c=(x===best)})}var out=[];if(mg.i.length)out.push(mg);groups.forEach(function(g){if(g.i.length)out.push(g)});return out}function qmopen(d,b){window.__qdrive=1;[].forEach.call(d.body.children,function(c){c.setAttribute(\'data-qkeep\',\'\')});d.documentElement.classList.add(\'__qh\');[\'pointerdown\',\'mousedown\',\'pointerup\',\'mouseup\'].forEach(function(t){var E=(t.indexOf(\'pointer\')===0&&window.PointerEvent)?PointerEvent:MouseEvent;b.dispatchEvent(new E(t,{bubbles:true,cancelable:true,button:0,pointerId:1,pointerType:\'mouse\',isPrimary:true}))});b.click()}function qmdone(d){setTimeout(function(){d.documentElement.classList.remove(\'__qh\');window.__qdrive=0},400)}function qmclose(d){if([].some.call(d.querySelectorAll(\'[data-vaul-drawer],[role=dialog],[role=menu],[role=listbox]\'),function(n){var b=n.getBoundingClientRect();return b.width>0&&b.height>0&&b.right>0&&b.left<innerWidth&&b.bottom>0&&b.top<innerHeight})){[d.activeElement||d.body,d.body,d].forEach(function(t){t.dispatchEvent(new KeyboardEvent(\'keydown\',{key:\'Escape\',code:\'Escape\',keyCode:27,bubbles:true}))})}};var b=qmt(d);if(!b)return \'none\';var i=0;function step(){if(i>=L.length){setTimeout(function(){try{if(!qsh(d))qmopen(d,qmt(d)||b)}catch(x){}setTimeout(function(){try{var r=qread(d);if(r&&r.length)QinLive.sheet(JSON.stringify(r))}catch(x){}qmclose(d);qmdone(d)},450)},250);return}if(!qsh(d))qmopen(d,qmt(d)||b);setTimeout(function(){var s=qsh(d);if(s){var it=qitems(s);for(var k=0;k<it.length;k++){if(qml(it[k])[0]===L[i]){it[k].click();break}}}i++;setTimeout(step,350)},450)}step();return \'applying\';})("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v1, p2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    goto :goto_bb

    .line 2414
    :cond_53
    invoke-direct {p0}, Llite/code/qin/MainActivity;->pendingChoices()Lorg/json/JSONObject;

    move-result-object v1

    .line 2415
    :try_start_57
    invoke-virtual {v1, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_5a
    .catch Ljava/lang/Exception; {:try_start_57 .. :try_end_5a} :catch_5a

    .line 2416
    :catch_5a
    iget-object v4, p0, Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const-string v5, "pchoices"

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v4, v5, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2417
    const-string v1, "Model"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_91

    iget-object p1, p0, Llite/code/qin/MainActivity;->shell:Landroid/webkit/WebView;

    if-eqz p1, :cond_91

    .line 2418
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "window.__qSetModel&&window.__qSetModel("

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p2}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 2420
    :cond_91
    iget-object p1, p0, Llite/code/qin/MainActivity;->pickerHead:Landroid/widget/TextView;

    if-eqz p1, :cond_bb

    .line 2421
    :try_start_95
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance v0, Lorg/json/JSONArray;

    iget-object v1, p0, Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "sheet"

    const-string v3, "[]"

    .line 2422
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    invoke-direct {p0}, Llite/code/qin/MainActivity;->pendingChoices()Lorg/json/JSONObject;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Llite/code/qin/MainActivity;->currentSummary(Lorg/json/JSONArray;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 2421
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_bb
    .catch Ljava/lang/Exception; {:try_start_95 .. :try_end_bb} :catch_bb

    :catch_bb
    :cond_bb
    :goto_bb
    return-void
.end method

.method private copyLayout()V
    .registers 4

    .line 848
    iget-object v0, p0, Llite/code/qin/MainActivity;->shell:Landroid/webkit/WebView;

    if-eqz v0, :cond_5

    goto :goto_7

    :cond_5
    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    :goto_7
    if-nez v0, :cond_a

    return-void

    .line 850
    :cond_a
    new-instance v1, Llite/code/qin/MainActivity$$ExternalSyntheticLambda44;

    invoke-direct {v1, p0}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda44;-><init>(Llite/code/qin/MainActivity;)V

    const-string v2, "(function(){var out=[],n=0,vh=innerHeight,vw=innerWidth;function walk(e,dep){if(n>600)return;var r=e.getBoundingClientRect();if(r.width>0&&(r.right<=0||r.left>=vw||r.bottom<=-vh||r.top>=vh*4)){out.push(Array(Math.min(dep,30)+1).join(\' \')+\'[offscreen] \'+e.tagName.toLowerCase()+(e.getAttribute(\'role\')?\'[r=\'+e.getAttribute(\'role\')+\']\':\'\')+\' \'+Math.round(r.left)+\',\'+Math.round(r.top)+\' \'+Math.round(r.width)+\'x\'+Math.round(r.height));n++;return}if(r.width>=8&&r.height>=8){var cs=getComputedStyle(e),t=\'\';if(e.childElementCount===0)t=(e.textContent||\'\').trim().slice(0,18);out.push(Array(Math.min(dep,30)+1).join(\' \')+e.tagName.toLowerCase()+(e.getAttribute(\'role\')?\'[r=\'+e.getAttribute(\'role\')+\']\':\'\')+\' \'+Math.round(r.left)+\',\'+Math.round(r.top)+\' \'+Math.round(r.width)+\'x\'+Math.round(r.height)+(cs.position!==\'static\'?\' p=\'+cs.position:\'\')+(cs.overflowY!==\'visible\'?\' oy=\'+cs.overflowY:\'\')+(cs.overflowX!==\'visible\'?\' ox=\'+cs.overflowX:\'\')+(cs.display.indexOf(\'flex\')>=0?\' flex\':\'\')+(cs.display.indexOf(\'grid\')>=0?\' grid\':\'\')+(e.scrollHeight>e.clientHeight+4?\' sh=\'+e.scrollHeight:\'\')+\' fs=\'+parseFloat(cs.fontSize)+((e.getAttribute(\'style\')||\'\').indexOf(\'important\')>=0?\' *fixed-by-app\':\'\')+(function(){var m=(cs.webkitMaskImage||\'\')+(cs.maskImage||\'\');m=m.replace(/none/g,\'\');return m?(\' MASK=\'+(m.indexOf(\'gradient\')>=0?\'gradient\':m.indexOf(\'url\')>=0?\'url\':\'other\')):\'\'})()+(e.hasAttribute(\'data-qnomask\')?\' mask-removed-by-app\':\'\')+(cs.filter&&cs.filter!==\'none\'?\' filter\':\'\')+(cs.mixBlendMode&&cs.mixBlendMode!==\'normal\'?\' blend=\'+cs.mixBlendMode:\'\')+(cs.clipPath&&cs.clipPath!==\'none\'?\' clippath\':\'\')+(function(){var o=\'\';[\'::before\',\'::after\'].forEach(function(ps){try{var q=getComputedStyle(e,ps);if(!q.content||q.content===\'none\')return;var mm=(q.webkitMaskImage||\'\')+(q.maskImage||\'\');mm=mm.replace(/none/g,\'\');var bg=q.backgroundColor!==\'rgba(0, 0, 0, 0)\'?q.backgroundColor.replace(/ /g,\'\'):\'\';if(mm||bg||(q.backgroundImage&&q.backgroundImage!==\'none\'))o+=\' \'+ps+\'[\'+(bg?\'bg=\'+bg:\'\')+(q.backgroundImage&&q.backgroundImage!==\'none\'?\' bgimg\':\'\')+(mm?\' mask\':\'\')+\']\'}catch(x){}});return r.width*r.height>8000?o:\'\'})()+(cs.backgroundColor&&cs.backgroundColor!==\'rgba(0, 0, 0, 0)\'&&r.width*r.height>8000?\' bg=\'+cs.backgroundColor.replace(/ /g,\'\'):\'\')+(cs.backgroundImage&&cs.backgroundImage!==\'none\'&&r.width*r.height>8000?\' bgimg\':\'\')+(e.tagName===\'IFRAME\'?\' src=\'+(e.getAttribute(\'src\')||(e.hasAttribute(\'srcdoc\')?\'srcdoc\':\'none\')).slice(0,40):\'\')+(e.tagName===\'CANVAS\'?\' canvas\':\'\')+(parseFloat(cs.opacity)<1?\' op=\'+cs.opacity:\'\')+(t?\' \"\'+t+\'\"\':\'\'));n++}for(var c=e.firstElementChild;c;c=c.nextElementSibling)walk(c,dep+1)}walk(document.body,0);var W=window;return \'v\'+(W.__qVer||\'?\')+\' \'+location.host+location.pathname+\' \'+vw+\'x\'+vh+\' dpr=\'+devicePixelRatio+\'\\nstatus: block=\'+(typeof W.__qA)+\' fix=\'+(typeof W.__qFixNow)+\' unmask=\'+(typeof W.__qUnmaskHot)+\' guard=\'+(W.__qMGRuns||0)+\' removed=\'+document.querySelectorAll(\'[data-qnomask]\').length+\' idle=\'+(typeof W.requestIdleCallback)+\' ua=\'+(navigator.userAgent.match(/Chrome\\/[0-9.]+/)||[\'?\'])[0]+(W.__qErr?\'\\nERROR: \'+W.__qErr:\'\')+(W.__qErr2?\'\\nERROR2: \'+W.__qErr2:\'\')+(W.__qMGErr?\'\\nGUARD ERROR: \'+W.__qMGErr:\'\')+\'\\n\'+out.join(\'\\n\')})()"

    invoke-virtual {v0, v2, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method private createWebView()V
    .registers 6

    .line 310
    new-instance v0, Landroid/webkit/WebView;

    invoke-direct {v0, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    .line 311
    invoke-direct {p0}, Llite/code/qin/MainActivity;->bgColor()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    .line 312
    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 313
    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setVerticalScrollBarEnabled(Z)V

    .line 314
    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setHorizontalScrollBarEnabled(Z)V

    .line 315
    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Landroid/webkit/WebView;->setFocusable(Z)V

    .line 316
    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0, v3}, Landroid/webkit/WebView;->setFocusableInTouchMode(Z)V

    .line 318
    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    const/4 v4, 0x2

    invoke-virtual {v0, v4, v1}, Landroid/webkit/WebView;->setRendererPriorityPolicy(IZ)V

    .line 320
    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    .line 321
    invoke-virtual {v0, v3}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 322
    invoke-virtual {v0, v3}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 323
    invoke-virtual {v0, v3}, Landroid/webkit/WebSettings;->setDatabaseEnabled(Z)V

    .line 324
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setCacheMode(I)V

    .line 325
    invoke-virtual {v0, v3}, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V

    .line 326
    invoke-virtual {v0, v3}, Landroid/webkit/WebSettings;->setLoadWithOverviewMode(Z)V

    .line 327
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setSupportZoom(Z)V

    .line 328
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setBuiltInZoomControls(Z)V

    .line 329
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setDisplayZoomControls(Z)V

    .line 330
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setSupportMultipleWindows(Z)V

    .line 331
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setJavaScriptCanOpenWindowsAutomatically(Z)V

    .line 332
    invoke-virtual {v0, v3}, Landroid/webkit/WebSettings;->setMediaPlaybackRequiresUserGesture(Z)V

    .line 333
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setGeolocationEnabled(Z)V

    .line 334
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    .line 335
    invoke-virtual {v0, v3}, Landroid/webkit/WebSettings;->setAllowContentAccess(Z)V

    .line 336
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setOffscreenPreRaster(Z)V

    .line 337
    invoke-virtual {v0, v3}, Landroid/webkit/WebSettings;->setLoadsImagesAutomatically(Z)V

    .line 338
    invoke-virtual {v0, v3}, Landroid/webkit/WebSettings;->setMixedContentMode(I)V

    .line 340
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v0

    .line 341
    invoke-virtual {v0, v3}, Landroid/webkit/CookieManager;->setAcceptCookie(Z)V

    .line 342
    iget-object v2, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0, v2, v3}, Landroid/webkit/CookieManager;->setAcceptThirdPartyCookies(Landroid/webkit/WebView;Z)V

    .line 343
    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v2, Llite/code/qin/MainActivity$LiveBridge;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Llite/code/qin/MainActivity$LiveBridge;-><init>(Llite/code/qin/MainActivity;Llite/code/qin/MainActivity$1;)V

    const-string v4, "QinLive"

    invoke-virtual {v0, v2, v4}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 344
    iput-boolean v1, p0, Llite/code/qin/MainActivity;->softNow:Z

    .line 345
    invoke-direct {p0, v1}, Llite/code/qin/MainActivity;->setSoftDraw(Z)V

    .line 347
    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v2, Llite/code/qin/MainActivity$Client;

    invoke-direct {v2, p0, v3}, Llite/code/qin/MainActivity$Client;-><init>(Llite/code/qin/MainActivity;Llite/code/qin/MainActivity$1;)V

    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 348
    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v2, Llite/code/qin/MainActivity$$ExternalSyntheticLambda47;

    invoke-direct {v2, p0}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda47;-><init>(Llite/code/qin/MainActivity;)V

    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 355
    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v2, Llite/code/qin/MainActivity$Chrome;

    invoke-direct {v2, p0, v3}, Llite/code/qin/MainActivity$Chrome;-><init>(Llite/code/qin/MainActivity;Llite/code/qin/MainActivity$1;)V

    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 356
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    if-lt v0, v2, :cond_bd

    .line 357
    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v2, Llite/code/qin/MainActivity$1;

    invoke-direct {v2, p0}, Llite/code/qin/MainActivity$1;-><init>(Llite/code/qin/MainActivity;)V

    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->setWebViewRenderProcessClient(Landroid/webkit/WebViewRenderProcessClient;)V

    .line 373
    :cond_bd
    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v2, Llite/code/qin/MainActivity$$ExternalSyntheticLambda48;

    invoke-direct {v2, p0}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda48;-><init>(Llite/code/qin/MainActivity;)V

    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->setDownloadListener(Landroid/webkit/DownloadListener;)V

    .line 375
    invoke-direct {p0}, Llite/code/qin/MainActivity;->applySettings()V

    .line 376
    iget-object v0, p0, Llite/code/qin/MainActivity;->root:Landroid/widget/FrameLayout;

    iget-object v2, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0, v2, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;I)V

    return-void
.end method

.method private currentSummary(Lorg/json/JSONArray;Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 12

    .line 2357
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    :goto_7
    if-eqz p1, :cond_a4

    .line 2358
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_a4

    .line 2359
    invoke-virtual {p1, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_a0

    .line 2360
    const-string v4, "k"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "toggle"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_25

    goto/16 :goto_a0

    .line 2361
    :cond_25
    const-string v4, "t"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz p2, :cond_38

    .line 2362
    invoke-virtual {p2, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_38

    invoke-virtual {p2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    goto :goto_39

    :cond_38
    const/4 v5, 0x0

    :goto_39
    if-nez v5, :cond_64

    .line 2364
    const-string v6, "i"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    move v6, v1

    :goto_42
    if-eqz v3, :cond_64

    .line 2365
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v6, v7, :cond_64

    .line 2366
    invoke-virtual {v3, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "c"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_61

    invoke-virtual {v3, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    const-string v5, "l"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    goto :goto_64

    :cond_61
    add-int/lit8 v6, v6, 0x1

    goto :goto_42

    :cond_64
    :goto_64
    if-nez v5, :cond_67

    goto :goto_a0

    .line 2370
    :cond_67
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_72

    const-string v3, " \u00b7 "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2371
    :cond_72
    const-string v3, "Model"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_9d

    const-string v3, "Options"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_83

    goto :goto_9d

    :cond_83
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :cond_9d
    :goto_9d
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_a0
    :goto_a0
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_7

    .line 2373
    :cond_a4
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private deliver(Ljava/lang/String;Z)V
    .registers 5

    .line 2529
    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    if-nez v0, :cond_5

    return-void

    .line 2530
    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "(function(t,send){var d=document;var els=[].slice.call(d.querySelectorAll(\'textarea,[contenteditable=\"true\"]\')).filter(function(x){return x.offsetParent!==null});var e=els[els.length-1];if(!e)return \'none\';e.focus();if(e.tagName===\'TEXTAREA\'){var set=Object.getOwnPropertyDescriptor(HTMLTextAreaElement.prototype,\'value\').set;set.call(e,(e.value?e.value+\'\\n\':\'\')+t);e.dispatchEvent(new Event(\'input\',{bubbles:true}));}else{d.execCommand(\'insertText\',false,t);}if(!send)return \'drafted\';var tries=0;(function click(){tries++;var f=e.closest(\'form\')||e.parentElement.parentElement.parentElement||d;var b=f.querySelector(\'button[aria-label*=\"send\" i],button[type=submit]\')||d.querySelector(\'button[aria-label*=\"send\" i]\');if(b&&!b.disabled){window.__qdrive=1;b.click();window.__qdrive=0;var pb=d.getElementById(\'__qpendbox\');if(pb)pb.remove();}else if(tries<15){setTimeout(click,200);}else{e.dispatchEvent(new KeyboardEvent(\'keydown\',{key:\'Enter\',code:\'Enter\',keyCode:13,which:13,bubbles:true,cancelable:true}));}})();return \'sent\';})("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 2543
    invoke-static {p1}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ","

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2544
    iget-object p2, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    const/4 v0, 0x0

    invoke-virtual {p2, p1, v0}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method private doSavePage(Ljava/lang/String;)V
    .registers 4

    .line 1904
    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    if-nez v0, :cond_5

    return-void

    .line 1905
    :cond_5
    new-instance v1, Llite/code/qin/MainActivity$$ExternalSyntheticLambda53;

    invoke-direct {v1, p0, p1}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda53;-><init>(Llite/code/qin/MainActivity;Ljava/lang/String;)V

    const-string p1, "(function(){var d=document;if(window._cf_chl_opt||/^(Just a moment|Attention Required)/.test(d.title))return null;var sc=[];[].forEach.call(d.querySelectorAll(\'main *\'),function(n){if(n.scrollTop>0)sc.push(n)});sc.forEach(function(n){n.setAttribute(\'data-qs\',n.scrollTop)});var qm=(window.__qmodsGet&&window.__qmodsGet())||[];qm.forEach(function(m,i){m[0].setAttribute(\'data-qmi\',i)});var os=[].slice.call(d.querySelectorAll(\'style\'));var c=d.documentElement.cloneNode(true);qm.forEach(function(m){m[0].removeAttribute(\'data-qmi\')});[].forEach.call(c.querySelectorAll(\'[data-qmi]\'),function(n){var o=qm[+n.getAttribute(\'data-qmi\')][1];if(o===null)n.removeAttribute(\'style\');else n.setAttribute(\'style\',o);n.removeAttribute(\'data-qmi\')});sc.forEach(function(n){n.removeAttribute(\'data-qs\')});var cs=[].slice.call(c.querySelectorAll(\'style\'));os.forEach(function(s,i){try{if(!s.textContent&&s.sheet&&cs[i]){var t=\'\';[].forEach.call(s.sheet.cssRules,function(r){t+=r.cssText+\'\\n\'});cs[i].textContent=t}}catch(x){}});[].forEach.call(c.querySelectorAll(\'script,noscript,iframe,object,embed,video,audio,link[rel=preload],link[rel=modulepreload],link[rel=prefetch],link[rel=manifest],[data-radix-popper-content-wrapper],[role=dialog],[role=menu],[role=listbox],[data-vaul-overlay],[role=tooltip],button[aria-label*=bottom i],button[aria-label*=scroll i],[aria-busy=true] svg[class*=animate-spin]\'),function(n){n.remove()});[].forEach.call(c.querySelectorAll(\'[onclick],[onload],[onerror],[onmouseover],[onfocus],[onsubmit],[oninput],[onchange],[href^=\"javascript:\" i],[src^=\"javascript:\" i]\'),function(n){[\'onclick\',\'onload\',\'onerror\',\'onmouseover\',\'onfocus\',\'onsubmit\',\'oninput\',\'onchange\'].forEach(function(a){n.removeAttribute(a)});if(/^\\s*javascript:/i.test(n.getAttribute(\'href\')||\'\'))n.removeAttribute(\'href\');if(/^\\s*javascript:/i.test(n.getAttribute(\'src\')||\'\'))n.removeAttribute(\'src\')});var big=null;[].forEach.call(c.querySelectorAll(\'main *\'),function(n){if(n.childElementCount>60&&(!big||n.childElementCount>big.childElementCount))big=n});if(big)while(big.childElementCount>60)big.removeChild(big.firstElementChild);var bd=c.querySelector(\'body\');if(bd)bd.style.pointerEvents=\'\';var h=\'<!doctype html>\'+c.outerHTML;if(h.length>1200000)return null;var m=d.querySelector(\'main\')||d.body;return {h:h,n:m?m.getElementsByTagName(\'*\').length:0};})()"

    invoke-virtual {v0, p1, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method private download(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 9

    const-string v0, "Downloading "

    .line 2584
    invoke-static {p1}, Landroid/webkit/URLUtil;->isNetworkUrl(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_e

    .line 2585
    const-string p1, "This download type isn\'t supported here"

    invoke-direct {p0, p1}, Llite/code/qin/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 2589
    :cond_e
    :try_start_e
    invoke-static {p1, p3, p4}, Landroid/webkit/URLUtil;->guessFileName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 2590
    new-instance v1, Landroid/app/DownloadManager$Request;

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/app/DownloadManager$Request;-><init>(Landroid/net/Uri;)V

    .line 2591
    const-string v2, "Cookie"

    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v3

    invoke-virtual {v3, p1}, Landroid/webkit/CookieManager;->getCookie(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, v2, p1}, Landroid/app/DownloadManager$Request;->addRequestHeader(Ljava/lang/String;Ljava/lang/String;)Landroid/app/DownloadManager$Request;

    .line 2592
    const-string p1, "User-Agent"

    invoke-virtual {v1, p1, p2}, Landroid/app/DownloadManager$Request;->addRequestHeader(Ljava/lang/String;Ljava/lang/String;)Landroid/app/DownloadManager$Request;

    .line 2593
    invoke-virtual {v1, p4}, Landroid/app/DownloadManager$Request;->setMimeType(Ljava/lang/String;)Landroid/app/DownloadManager$Request;

    .line 2594
    invoke-virtual {v1, p3}, Landroid/app/DownloadManager$Request;->setTitle(Ljava/lang/CharSequence;)Landroid/app/DownloadManager$Request;

    const/4 p1, 0x1

    .line 2595
    invoke-virtual {v1, p1}, Landroid/app/DownloadManager$Request;->setNotificationVisibility(I)Landroid/app/DownloadManager$Request;

    .line 2596
    sget-object p1, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-virtual {v1, p1, p3}, Landroid/app/DownloadManager$Request;->setDestinationInExternalPublicDir(Ljava/lang/String;Ljava/lang/String;)Landroid/app/DownloadManager$Request;

    .line 2597
    const-string p1, "download"

    invoke-virtual {p0, p1}, Llite/code/qin/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/DownloadManager;

    invoke-virtual {p1, v1}, Landroid/app/DownloadManager;->enqueue(Landroid/app/DownloadManager$Request;)J

    .line 2598
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Llite/code/qin/MainActivity;->toast(Ljava/lang/String;)V
    :try_end_56
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_56} :catch_57

    goto :goto_5c

    .line 2600
    :catch_57
    const-string p1, "Download failed"

    invoke-direct {p0, p1}, Llite/code/qin/MainActivity;->toast(Ljava/lang/String;)V

    :goto_5c
    return-void
.end method

.method private dp(I)I
    .registers 3

    int-to-float p1, p1

    .line 2614
    invoke-virtual {p0}, Llite/code/qin/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private fg()I
    .registers 2

    .line 2520
    invoke-direct {p0}, Llite/code/qin/MainActivity;->isNight()Z

    move-result v0

    if-eqz v0, :cond_a

    const v0, -0x171924

    goto :goto_d

    :cond_a
    const v0, -0xc2c2c6

    :goto_d
    return v0
.end method

.method private freezePage()V
    .registers 4

    .line 1456
    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_24

    iget-object v1, p0, Llite/code/qin/MainActivity;->shell:Landroid/webkit/WebView;

    if-nez v1, :cond_24

    iget-boolean v1, p0, Llite/code/qin/MainActivity;->liveFailed:Z

    if-eqz v1, :cond_d

    goto :goto_24

    .line 1457
    :cond_d
    invoke-virtual {v0}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v0

    .line 1458
    invoke-static {v0}, Llite/code/qin/MainActivity;->saveable(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_18

    return-void

    .line 1459
    :cond_18
    iget-object v1, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v2, Llite/code/qin/MainActivity$$ExternalSyntheticLambda11;

    invoke-direct {v2, p0, v0}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda11;-><init>(Llite/code/qin/MainActivity;Ljava/lang/String;)V

    const-string v0, "(function(){var d=document;if(window._cf_chl_opt||/^(Just a moment|Attention Required)/.test(d.title))return null;var sc=[];[].forEach.call(d.querySelectorAll(\'main *\'),function(n){if(n.scrollTop>0)sc.push(n)});sc.forEach(function(n){n.setAttribute(\'data-qs\',n.scrollTop)});var qm=(window.__qmodsGet&&window.__qmodsGet())||[];qm.forEach(function(m,i){m[0].setAttribute(\'data-qmi\',i)});var os=[].slice.call(d.querySelectorAll(\'style\'));var c=d.documentElement.cloneNode(true);qm.forEach(function(m){m[0].removeAttribute(\'data-qmi\')});[].forEach.call(c.querySelectorAll(\'[data-qmi]\'),function(n){var o=qm[+n.getAttribute(\'data-qmi\')][1];if(o===null)n.removeAttribute(\'style\');else n.setAttribute(\'style\',o);n.removeAttribute(\'data-qmi\')});sc.forEach(function(n){n.removeAttribute(\'data-qs\')});var cs=[].slice.call(c.querySelectorAll(\'style\'));os.forEach(function(s,i){try{if(!s.textContent&&s.sheet&&cs[i]){var t=\'\';[].forEach.call(s.sheet.cssRules,function(r){t+=r.cssText+\'\\n\'});cs[i].textContent=t}}catch(x){}});[].forEach.call(c.querySelectorAll(\'script,noscript,iframe,object,embed,video,audio,link[rel=preload],link[rel=modulepreload],link[rel=prefetch],link[rel=manifest],[data-radix-popper-content-wrapper],[role=dialog],[role=menu],[role=listbox],[data-vaul-overlay],[role=tooltip],button[aria-label*=bottom i],button[aria-label*=scroll i],[aria-busy=true] svg[class*=animate-spin]\'),function(n){n.remove()});[].forEach.call(c.querySelectorAll(\'[onclick],[onload],[onerror],[onmouseover],[onfocus],[onsubmit],[oninput],[onchange],[href^=\"javascript:\" i],[src^=\"javascript:\" i]\'),function(n){[\'onclick\',\'onload\',\'onerror\',\'onmouseover\',\'onfocus\',\'onsubmit\',\'oninput\',\'onchange\'].forEach(function(a){n.removeAttribute(a)});if(/^\\s*javascript:/i.test(n.getAttribute(\'href\')||\'\'))n.removeAttribute(\'href\');if(/^\\s*javascript:/i.test(n.getAttribute(\'src\')||\'\'))n.removeAttribute(\'src\')});var big=null;[].forEach.call(c.querySelectorAll(\'main *\'),function(n){if(n.childElementCount>60&&(!big||n.childElementCount>big.childElementCount))big=n});if(big)while(big.childElementCount>60)big.removeChild(big.firstElementChild);var bd=c.querySelector(\'body\');if(bd)bd.style.pointerEvents=\'\';var h=\'<!doctype html>\'+c.outerHTML;if(h.length>1200000)return null;var m=d.querySelector(\'main\')||d.body;return {h:h,n:m?m.getElementsByTagName(\'*\').length:0};})()"

    invoke-virtual {v1, v0, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    :cond_24
    :goto_24
    return-void
.end method

.method private goBack()V
    .registers 4

    .line 748
    iget-object v0, p0, Llite/code/qin/MainActivity;->shell:Landroid/webkit/WebView;

    if-eqz v0, :cond_9

    const/4 v0, 0x1

    .line 749
    invoke-direct {p0, v0}, Llite/code/qin/MainActivity;->hideShell(Z)V

    return-void

    .line 752
    :cond_9
    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_22

    iget-object v0, p0, Llite/code/qin/MainActivity;->errorView:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_22

    .line 753
    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v1, Llite/code/qin/MainActivity$$ExternalSyntheticLambda54;

    invoke-direct {v1, p0}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda54;-><init>(Llite/code/qin/MainActivity;)V

    const-string v2, "(function(){var d=document;if(![].some.call(d.querySelectorAll(\'[data-vaul-drawer],[role=dialog],[role=menu],[role=listbox],[data-radix-popper-content-wrapper]\'),function(n){var b=n.getBoundingClientRect();return b.width>0&&b.height>0&&b.right>0&&b.left<innerWidth&&b.bottom>0&&b.top<innerHeight}))return false;[d.activeElement||d.body,d.body,d].forEach(function(t){t.dispatchEvent(new KeyboardEvent(\'keydown\',{key:\'Escape\',code:\'Escape\',keyCode:27,bubbles:true}))});return true})()"

    invoke-virtual {v0, v2, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void

    .line 758
    :cond_22
    invoke-direct {p0}, Llite/code/qin/MainActivity;->navigateBack()V

    return-void
.end method

.method private goTo(Ljava/lang/String;)V
    .registers 4

    .line 1544
    invoke-direct {p0, p1}, Llite/code/qin/MainActivity;->hasPage(Ljava/lang/String;)Z

    move-result v0

    .line 1545
    iget-boolean v1, p0, Llite/code/qin/MainActivity;->online:Z

    if-eqz v1, :cond_1d

    if-eqz v0, :cond_e

    .line 1546
    invoke-direct {p0, p1}, Llite/code/qin/MainActivity;->showShell(Ljava/lang/String;)Z

    goto :goto_12

    :cond_e
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Llite/code/qin/MainActivity;->hideShell(Z)V

    .line 1547
    :goto_12
    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_19

    invoke-virtual {v0, p1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 1548
    :cond_19
    invoke-direct {p0}, Llite/code/qin/MainActivity;->startPolling()V

    goto :goto_2f

    :cond_1d
    if-eqz v0, :cond_2a

    .line 1550
    invoke-direct {p0, p1}, Llite/code/qin/MainActivity;->showShell(Ljava/lang/String;)Z

    .line 1551
    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_2f

    invoke-virtual {v0, p1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    goto :goto_2f

    .line 1553
    :cond_2a
    const-string p1, "Not saved for offline yet"

    invoke-direct {p0, p1}, Llite/code/qin/MainActivity;->toast(Ljava/lang/String;)V

    :cond_2f
    :goto_2f
    return-void
.end method

.method private guardReconnect()V
    .registers 12

    .line 1481
    iget-object v0, p0, Llite/code/qin/MainActivity;->freezeHtml:Ljava/lang/String;

    if-eqz v0, :cond_30

    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_30

    iget-object v1, p0, Llite/code/qin/MainActivity;->freezeUrl:Ljava/lang/String;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Llite/code/qin/MainActivity;->samePage(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_15

    goto :goto_30

    .line 1482
    :cond_15
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x4e20

    add-long v6, v0, v2

    .line 1483
    iget-object v10, p0, Llite/code/qin/MainActivity;->freezeHtml:Ljava/lang/String;

    iget-object v8, p0, Llite/code/qin/MainActivity;->freezeUrl:Ljava/lang/String;

    .line 1484
    iget v9, p0, Llite/code/qin/MainActivity;->freezeCount:I

    .line 1485
    new-instance v0, Llite/code/qin/MainActivity$2;

    move-object v4, v0

    move-object v5, p0

    invoke-direct/range {v4 .. v10}, Llite/code/qin/MainActivity$2;-><init>(Llite/code/qin/MainActivity;JLjava/lang/String;ILjava/lang/String;)V

    .line 1501
    iget-object v1, p0, Llite/code/qin/MainActivity;->ui:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_30
    :goto_30
    const/4 v0, 0x0

    .line 1481
    iput-object v0, p0, Llite/code/qin/MainActivity;->freezeHtml:Ljava/lang/String;

    return-void
.end method

.method private handOver()V
    .registers 9

    .line 2148
    iget-object v0, p0, Llite/code/qin/MainActivity;->shell:Landroid/webkit/WebView;

    const/4 v1, 0x0

    if-eqz v0, :cond_2c

    iget-boolean v0, p0, Llite/code/qin/MainActivity;->probedModels:Z

    if-nez v0, :cond_2c

    .line 2149
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-object v0, p0, Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "modelsAt"

    const-wide/16 v5, 0x0

    invoke-interface {v0, v4, v5, v6}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v4

    sub-long/2addr v2, v4

    const-wide/32 v4, 0x5265c00

    cmp-long v0, v2, v4

    if-lez v0, :cond_2c

    const/4 v0, 0x1

    .line 2150
    iput-boolean v0, p0, Llite/code/qin/MainActivity;->probedModels:Z

    .line 2151
    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    const-string v2, "(function(){var d=document;function qmt(d){var best=null;[].forEach.call(d.querySelectorAll(\'button,[role=combobox],[aria-haspopup]\'),function(b){var t=(b.innerText||b.getAttribute(\'aria-label\')||\'\');if(/\\b(opus|sonnet|haiku|fable)\\b/i.test(t)&&t.length<80&&b.offsetParent!==null){if(!best||b.hasAttribute(\'aria-haspopup\'))best=b}});return best}function qmi(d){return [].slice.call(d.querySelectorAll(\'[role=option],[role=menuitemradio],[role=menuitem],[role=radio],[data-vaul-drawer] button,[role=dialog] button,[role=listbox]>*\'))}function qml(n){return (n.innerText||\'\').trim().split(\'\\n\').map(function(x){return x.trim()}).filter(Boolean)}function qmo(d){var out=[],seen={},tb=qmt(d),tt=tb?(tb.innerText||\'\'):\'\';qmi(d).forEach(function(n){var ls=qml(n);if(!ls.length)return;var l=ls[0];if(!/\\b(opus|sonnet|haiku|fable)\\b/i.test(ls.join(\' \'))||seen[l]||l.length>60)return;seen[l]=1;var c=n.getAttribute(\'aria-checked\')===\'true\'||n.getAttribute(\'aria-selected\')===\'true\'||n.getAttribute(\'data-state\')===\'checked\'||(tt&&tt.indexOf(l)>=0);out.push({l:l,s:ls.slice(1).join(\' \').slice(0,120),c:!!c})});return out}var QSEL=\'button,[role=option],[role=menuitemradio],[role=menuitemcheckbox],[role=menuitem],[role=radio],[role=switch],[role=tab],[role=checkbox]\';var QMR=/\\b(opus|sonnet|haiku|fable)\\b/i;function qsh(d){var c=[].filter.call(d.querySelectorAll(\'[data-vaul-drawer],[role=dialog],[role=menu],[role=listbox],[data-radix-popper-content-wrapper]\'),function(n){var b=n.getBoundingClientRect();return b.width>0&&b.height>0&&b.right>0&&b.left<innerWidth&&b.bottom>0&&b.top<innerHeight});return c[c.length-1]||null}function qitems(s){var all=[].slice.call(s.querySelectorAll(QSEL));return all.filter(function(n){if(/close|dismiss|back/i.test(n.getAttribute(\'aria-label\')||\'\'))return false;var p=n.parentElement;while(p&&p!==s){if(all.indexOf(p)>=0)return false;p=p.parentElement}var l=qml(n);return l.length&&l[0].length<=40})}function qsel(n){var a=function(k){return n.getAttribute(k)},ds=a(\'data-state\');return a(\'aria-checked\')===\'true\'||a(\'aria-selected\')===\'true\'||a(\'aria-pressed\')===\'true\'||ds===\'checked\'||ds===\'on\'||ds===\'active\'||!!n.querySelector(\'[data-state=checked],[aria-checked=true]\')}function qtitle(g,s){var e=g;for(var up=0;up<4&&e&&e!==s;up++){var p=e.previousElementSibling;while(p){var t=(p.innerText||\'\').trim();if(t&&t.length<=30&&t.indexOf(\'\\n\')<0&&!p.querySelector(QSEL)&&!p.matches(QSEL))return t;p=p.previousElementSibling}e=e.parentElement}return \'\'}function qread(d){var s=qsh(d);if(!s)return null;var it=qitems(s),tb=qmt(d),tt=tb?(tb.innerText||\'\'):\'\',groups=[],keys=[],mg={t:\'Model\',k:\'radio\',i:[]};it.forEach(function(n){var ls=qml(n),l=ls[0],item={l:l,s:ls.slice(1).join(\' \').slice(0,100),c:qsel(n)},role=n.getAttribute(\'role\')||\'\';if(QMR.test(ls.join(\' \'))){if(!mg.i.some(function(x){return x.l===l}))mg.i.push(item);return}var g=n.parentElement;while(g&&g!==s&&it.filter(function(x){return g.contains(x)}).length<2)g=g.parentElement;var ix=keys.indexOf(g);if(ix<0){keys.push(g);groups.push({t:qtitle(g,s)||\'Options\',k:/switch|checkbox/.test(role)?\'toggle\':\'radio\',i:[]});ix=groups.length-1}if(!groups[ix].i.some(function(x){return x.l===l}))groups[ix].i.push(item)});if(mg.i.length&&tt){var best=null;mg.i.forEach(function(x){var k=tt.indexOf(x.l);if(k>=0&&!/[0-9.]/.test(tt.charAt(k+x.l.length)||\'\')&&(!best||x.l.length>best.l.length))best=x});if(best)mg.i.forEach(function(x){x.c=(x===best)})}var out=[];if(mg.i.length)out.push(mg);groups.forEach(function(g){if(g.i.length)out.push(g)});return out}function qmopen(d,b){window.__qdrive=1;[].forEach.call(d.body.children,function(c){c.setAttribute(\'data-qkeep\',\'\')});d.documentElement.classList.add(\'__qh\');[\'pointerdown\',\'mousedown\',\'pointerup\',\'mouseup\'].forEach(function(t){var E=(t.indexOf(\'pointer\')===0&&window.PointerEvent)?PointerEvent:MouseEvent;b.dispatchEvent(new E(t,{bubbles:true,cancelable:true,button:0,pointerId:1,pointerType:\'mouse\',isPrimary:true}))});b.click()}function qmdone(d){setTimeout(function(){d.documentElement.classList.remove(\'__qh\');window.__qdrive=0},400)}function qmclose(d){if([].some.call(d.querySelectorAll(\'[data-vaul-drawer],[role=dialog],[role=menu],[role=listbox]\'),function(n){var b=n.getBoundingClientRect();return b.width>0&&b.height>0&&b.right>0&&b.left<innerWidth&&b.bottom>0&&b.top<innerHeight})){[d.activeElement||d.body,d.body,d].forEach(function(t){t.dispatchEvent(new KeyboardEvent(\'keydown\',{key:\'Escape\',code:\'Escape\',keyCode:27,bubbles:true}))})}};var b=qmt(d);if(!b)return \'none\';qmopen(d,b);setTimeout(function(){try{var r=qread(d);if(r&&r.length)QinLive.sheet(JSON.stringify(r))}catch(x){}qmclose(d);qmdone(d)},550);return \'probing\';})()"

    invoke-virtual {v0, v2, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    const/16 v0, 0x3e8

    goto :goto_2d

    :cond_2c
    const/4 v0, 0x0

    .line 2154
    :goto_2d
    invoke-direct {p0}, Llite/code/qin/MainActivity;->pendingChoices()Lorg/json/JSONObject;

    move-result-object v2

    .line 2155
    invoke-virtual {v2}, Lorg/json/JSONObject;->length()I

    move-result v3

    if-lez v3, :cond_90

    .line 2156
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    .line 2157
    const-string v4, "Model"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_4b

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 2158
    :cond_4b
    invoke-virtual {v2}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v5

    .line 2159
    :cond_4f
    :goto_4f
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_69

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_4f

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_4f

    .line 2160
    :cond_69
    invoke-virtual {v3}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v2

    .line 2161
    iget-object v4, p0, Llite/code/qin/MainActivity;->ui:Landroid/os/Handler;

    new-instance v5, Llite/code/qin/MainActivity$$ExternalSyntheticLambda15;

    invoke-direct {v5, p0, v2}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda15;-><init>(Llite/code/qin/MainActivity;Ljava/lang/String;)V

    int-to-long v6, v0

    invoke-virtual {v4, v5, v6, v7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 2162
    iget-object v2, p0, Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v4, "pchoices"

    invoke-interface {v2, v4}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2163
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v2

    mul-int/lit16 v2, v2, 0x320

    add-int/lit16 v2, v2, 0x384

    add-int/2addr v0, v2

    .line 2165
    :cond_90
    iget-object v2, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v2}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v2

    .line 2166
    iget-object v3, p0, Llite/code/qin/MainActivity;->pending:Ljava/lang/String;

    if-eqz v3, :cond_ba

    iget-boolean v3, p0, Llite/code/qin/MainActivity;->liveComposer:Z

    if-eqz v3, :cond_ba

    invoke-direct {p0}, Llite/code/qin/MainActivity;->pendingUrl()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v2}, Llite/code/qin/MainActivity;->samePage(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_ba

    .line 2167
    iget-object v3, p0, Llite/code/qin/MainActivity;->pending:Ljava/lang/String;

    .line 2168
    invoke-direct {p0, v1}, Llite/code/qin/MainActivity;->setPending(Ljava/lang/String;)V

    .line 2169
    iget-object v1, p0, Llite/code/qin/MainActivity;->ui:Landroid/os/Handler;

    new-instance v4, Llite/code/qin/MainActivity$$ExternalSyntheticLambda16;

    invoke-direct {v4, p0, v3}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda16;-><init>(Llite/code/qin/MainActivity;Ljava/lang/String;)V

    int-to-long v5, v0

    invoke-virtual {v1, v4, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    add-int/lit16 v0, v0, 0x5dc

    .line 2172
    :cond_ba
    iget-object v1, p0, Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "draftUrl"

    const-string v4, ""

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2173
    iget-boolean v3, p0, Llite/code/qin/MainActivity;->liveComposer:Z

    if-eqz v3, :cond_e0

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_d4

    invoke-static {v1, v2}, Llite/code/qin/MainActivity;->samePage(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_e0

    .line 2175
    :cond_d4
    iget-object v1, p0, Llite/code/qin/MainActivity;->ui:Landroid/os/Handler;

    new-instance v2, Llite/code/qin/MainActivity$$ExternalSyntheticLambda17;

    invoke-direct {v2, p0}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda17;-><init>(Llite/code/qin/MainActivity;)V

    int-to-long v3, v0

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_11f

    .line 2178
    :cond_e0
    iget-object v1, p0, Llite/code/qin/MainActivity;->shell:Landroid/webkit/WebView;

    const-string v2, "draft"

    if-eqz v1, :cond_fd

    iget-object v1, p0, Llite/code/qin/MainActivity;->shellDraft:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_fd

    iget-object v1, p0, Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v3, p0, Llite/code/qin/MainActivity;->shellDraft:Ljava/lang/String;

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2179
    :cond_fd
    iput-object v4, p0, Llite/code/qin/MainActivity;->shellDraft:Ljava/lang/String;

    .line 2180
    iget-object v1, p0, Llite/code/qin/MainActivity;->ui:Landroid/os/Handler;

    new-instance v3, Llite/code/qin/MainActivity$$ExternalSyntheticLambda18;

    invoke-direct {v3, p0}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda18;-><init>(Llite/code/qin/MainActivity;)V

    add-int/lit8 v0, v0, 0x78

    int-to-long v5, v0

    invoke-virtual {v1, v3, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 2181
    iget-object v0, p0, Llite/code/qin/MainActivity;->pending:Ljava/lang/String;

    if-nez v0, :cond_11c

    iget-object v0, p0, Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0, v2, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_11f

    :cond_11c
    invoke-direct {p0}, Llite/code/qin/MainActivity;->startPolling()V

    :cond_11f
    :goto_11f
    return-void
.end method

.method private handleShared(Landroid/content/Intent;)Z
    .registers 8

    const/4 v0, 0x0

    if-eqz p1, :cond_b2

    .line 159
    const-string v1, "android.intent.action.SEND"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_11

    goto/16 :goto_b2

    .line 160
    :cond_11
    const-string v1, "android.intent.extra.TEXT"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    if-eqz v1, :cond_b1

    .line 161
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_26

    goto/16 :goto_b1

    .line 162
    :cond_26
    const-string v3, "android.intent.action.MAIN"

    invoke-virtual {p1, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 163
    iget-object p1, p0, Llite/code/qin/MainActivity;->shell:Landroid/webkit/WebView;

    const-string v3, "\n"

    if-eqz p1, :cond_70

    .line 164
    iget-object p1, p0, Llite/code/qin/MainActivity;->shellDraft:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_3a

    goto :goto_4e

    :cond_3a
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Llite/code/qin/MainActivity;->shellDraft:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_4e
    iput-object v1, p0, Llite/code/qin/MainActivity;->shellDraft:Ljava/lang/String;

    .line 165
    iget-object p1, p0, Llite/code/qin/MainActivity;->shell:Landroid/webkit/WebView;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "window.__qSetDraft&&window.__qSetDraft("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Llite/code/qin/MainActivity;->shellDraft:Ljava/lang/String;

    invoke-static {v1}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    goto :goto_b1

    .line 166
    :cond_70
    iget-object p1, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    if-eqz p1, :cond_7e

    iget p1, p0, Llite/code/qin/MainActivity;->progress:I

    const/16 v4, 0x64

    if-lt p1, v4, :cond_7e

    .line 167
    invoke-direct {p0, v1, v0}, Llite/code/qin/MainActivity;->deliver(Ljava/lang/String;Z)V

    goto :goto_b1

    .line 169
    :cond_7e
    iget-object p1, p0, Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v0, ""

    const-string v4, "draft"

    invoke-interface {p1, v4, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 170
    iget-object v0, p0, Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_95

    goto :goto_a7

    :cond_95
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_a7
    invoke-interface {v0, v4, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 171
    invoke-direct {p0}, Llite/code/qin/MainActivity;->startPolling()V

    :cond_b1
    :goto_b1
    return v2

    :cond_b2
    :goto_b2
    return v0
.end method

.method private haptic()V
    .registers 3

    .line 1267
    iget-object v0, p0, Llite/code/qin/MainActivity;->root:Landroid/widget/FrameLayout;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->performHapticFeedback(I)Z

    return-void
.end method

.method private hasPage(Ljava/lang/String;)Z
    .registers 4

    if-eqz p1, :cond_1c

    .line 1350
    invoke-direct {p0}, Llite/code/qin/MainActivity;->pageIndex()Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {p1}, Llite/code/qin/MainActivity;->pageKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1c

    invoke-direct {p0, p1}, Llite/code/qin/MainActivity;->pageFileFor(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_1c

    const/4 p1, 0x1

    goto :goto_1d

    :cond_1c
    const/4 p1, 0x0

    :goto_1d
    return p1
.end method

.method private hideShell(Z)V
    .registers 6

    .line 2045
    iget-object v0, p0, Llite/code/qin/MainActivity;->shell:Landroid/webkit/WebView;

    if-nez v0, :cond_5

    return-void

    :cond_5
    const/4 v1, 0x0

    .line 2047
    iput-object v1, p0, Llite/code/qin/MainActivity;->shell:Landroid/webkit/WebView;

    .line 2048
    iput-object v1, p0, Llite/code/qin/MainActivity;->shellUrl:Ljava/lang/String;

    .line 2049
    iget-object v1, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    if-eqz v1, :cond_11

    invoke-virtual {v1}, Landroid/webkit/WebView;->requestFocus()Z

    .line 2050
    :cond_11
    new-instance v1, Llite/code/qin/MainActivity$$ExternalSyntheticLambda41;

    invoke-direct {v1, p0, v0}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda41;-><init>(Llite/code/qin/MainActivity;Landroid/webkit/WebView;)V

    if-eqz p1, :cond_2b

    .line 2060
    invoke-virtual {v0}, Landroid/webkit/WebView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v2, 0xb4

    invoke-virtual {p1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    goto :goto_2e

    .line 2061
    :cond_2b
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    .line 2062
    :goto_2e
    invoke-direct {p0}, Llite/code/qin/MainActivity;->updatePill()V

    return-void
.end method

.method private declared-synchronized indexPage(Ljava/lang/String;I)V
    .registers 9

    monitor-enter p0

    .line 1360
    :try_start_1
    invoke-direct {p0}, Llite/code/qin/MainActivity;->pageIndex()Lorg/json/JSONObject;

    move-result-object v0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_99

    .line 1362
    :try_start_5
    invoke-static {p1}, Llite/code/qin/MainActivity;->pageKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "u"

    invoke-virtual {v2, v3, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v2, "n"

    invoke-virtual {p1, v2, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p1

    const-string p2, "t"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {p1, p2, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1363
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 1364
    invoke-virtual {v0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object p2

    .line 1365
    :goto_30
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_40

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_30

    .line 1367
    :cond_40
    new-instance p2, Llite/code/qin/MainActivity$$ExternalSyntheticLambda57;

    invoke-direct {p2, v0}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda57;-><init>(Lorg/json/JSONObject;)V

    invoke-static {p1, p2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    const-wide/16 v1, 0x0

    const/4 p2, 0x0

    .line 1369
    :goto_4b
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-ge p2, v3, :cond_84

    .line 1370
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "u"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1371
    invoke-direct {p0, v3}, Llite/code/qin/MainActivity;->pageFileFor(Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    .line 1372
    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v4

    add-long/2addr v1, v4

    const/16 v4, 0x28

    if-ge p2, v4, :cond_75

    const-wide/32 v4, 0xf00000

    cmp-long v4, v1, v4

    if-lez v4, :cond_81

    .line 1374
    :cond_75
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 1375
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;
    :try_end_81
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_81} :catch_84
    .catchall {:try_start_5 .. :try_end_81} :catchall_99

    :cond_81
    add-int/lit8 p2, p2, 0x1

    goto :goto_4b

    .line 1379
    :catch_84
    :cond_84
    :try_start_84
    iget-object p1, p0, Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "pages"

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_97
    .catchall {:try_start_84 .. :try_end_97} :catchall_99

    .line 1380
    monitor-exit p0

    return-void

    :catchall_99
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private inject()V
    .registers 7

    .line 387
    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    if-nez v0, :cond_5

    return-void

    .line 388
    :cond_5
    invoke-virtual {v0}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_e

    move-object v0, v1

    goto :goto_16

    .line 389
    :cond_e
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v0

    :goto_16
    if-eqz v0, :cond_8c

    .line 390
    const-string v2, "claude.ai"

    invoke-static {v0, v2}, Llite/code/qin/MainActivity;->is(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_29

    const-string v2, "claude.com"

    invoke-static {v0, v2}, Llite/code/qin/MainActivity;->is(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_29

    goto :goto_8c

    .line 391
    :cond_29
    iget-object v0, p0, Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "w2"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 392
    iget-object v2, p0, Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "fast3"

    const/4 v4, 0x1

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    .line 393
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "(function(){var w=window;w.__qW="

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ";w.__qF="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ";w.__qOnline="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v0, p0, Llite/code/qin/MainActivity;->online:Z

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ";w.__qL="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "layout"

    .line 394
    invoke-interface {v0, v2, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ";w.__qZ="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Llite/code/qin/MainActivity;->textZoom()I

    move-result v0

    int-to-float v0, v0

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr v0, v2

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, ";w.__qVer=\'1.45\';if(!w.__qA){try{w.__qA=function(){var d=document,h=d.head;if(!h)return;var m=d.querySelector(\'meta[name=viewport]\');if(!m){m=d.createElement(\'meta\');m.name=\'viewport\';h.appendChild(m);}if(m.__o===undefined)m.__o=m.getAttribute(\'content\')||\'width=device-width,initial-scale=1\';var ch=/^(Just a moment|Attention Required|One more step)/.test(d.title)||!!w._cf_chl_opt||location.pathname.indexOf(\'/cdn-cgi/\')==0;var W=ch?0:w.__qW,sw=screen.width,c;if(W>0&&sw<W){var k=(sw/W).toFixed(4);c=\'width=\'+W+\',initial-scale=\'+k+\',minimum-scale=\'+k+\',maximum-scale=\'+k+\',user-scalable=no,interactive-widget=resizes-content\';}else c=m.__o;if(m.getAttribute(\'content\')!==c)m.setAttribute(\'content\',c);var nf=d.getElementById(\'__qn\');if(!ch){if(!nf){nf=d.createElement(\'style\');nf.id=\'__qn\';nf.textContent=\'html body [data-qnomask][data-qnomask][data-qnomask]{-webkit-mask-image:none!important;mask-image:none!important}html{-webkit-tap-highlight-color:transparent;touch-action:manipulation;overscroll-behavior-y:none}html,body{overflow-x:clip!important}button,[role=button],[role=tab],[role=menuitem],[role=menuitemradio],[role=option],nav,header{-webkit-user-select:none;user-select:none;-webkit-touch-callout:none}html.__qh [data-vaul-drawer],html.__qh [data-vaul-overlay],html.__qh [role=dialog],html.__qh [role=menu],html.__qh [role=listbox],html.__qh [data-radix-popper-content-wrapper],html.__qh [data-state=open][class*=fixed],html.__qh body>:not([data-qkeep]){opacity:0!important;pointer-events:none!important}pre{white-space:pre-wrap!important;overflow-wrap:anywhere!important}img,video,iframe,input,select,textarea{max-width:100%}main table{display:block;max-width:100%;overflow-x:auto}p,li,td,th,h1,h2,h3,h4,a,span{overflow-wrap:break-word}[data-radix-popper-content-wrapper]{max-width:100vw!important}[role=dialog],[role=menu],[role=listbox],[data-radix-popper-content-wrapper]>*{max-width:calc(100vw - 8px)!important}[data-vaul-drawer],[data-vaul-drawer] *,[role=dialog],[role=dialog] *,[data-radix-popper-content-wrapper] *{-webkit-backdrop-filter:none!important;backdrop-filter:none!important;filter:none!important;will-change:auto!important}\';h.appendChild(nf);}}else if(nf)nf.remove();var st=d.getElementById(\'__qcss\');if(w.__qF&&!ch){if(!st){st=d.createElement(\'style\');st.id=\'__qcss\';st.textContent=\'*,*::before,*::after{-webkit-backdrop-filter:none!important;backdrop-filter:none!important;scroll-behavior:auto!important}[role=dialog] a[href*=\"/chat/\"],[role=dialog] a[href*=\"/code/\"],[role=dialog] a[href*=\"/project/\"]{content-visibility:auto;contain-intrinsic-size:auto 44px}*:not([data-vaul-drawer]):not([data-vaul-overlay]){will-change:auto!important}img{content-visibility:auto}\';h.appendChild(st);}}else if(st)st.remove();};new MutationObserver(function(){w.__qA()}).observe(document.documentElement,{childList:true,subtree:false});if(document.head)new MutationObserver(function(){w.__qA()}).observe(document.head,{childList:true,attributes:true,subtree:true,attributeFilter:[\'content\']});w.addEventListener(\'resize\',function(){w.__qA()});function qmt(d){var best=null;[].forEach.call(d.querySelectorAll(\'button,[role=combobox],[aria-haspopup]\'),function(b){var t=(b.innerText||b.getAttribute(\'aria-label\')||\'\');if(/\\b(opus|sonnet|haiku|fable)\\b/i.test(t)&&t.length<80&&b.offsetParent!==null){if(!best||b.hasAttribute(\'aria-haspopup\'))best=b}});return best}function qmi(d){return [].slice.call(d.querySelectorAll(\'[role=option],[role=menuitemradio],[role=menuitem],[role=radio],[data-vaul-drawer] button,[role=dialog] button,[role=listbox]>*\'))}function qml(n){return (n.innerText||\'\').trim().split(\'\\n\').map(function(x){return x.trim()}).filter(Boolean)}function qmo(d){var out=[],seen={},tb=qmt(d),tt=tb?(tb.innerText||\'\'):\'\';qmi(d).forEach(function(n){var ls=qml(n);if(!ls.length)return;var l=ls[0];if(!/\\b(opus|sonnet|haiku|fable)\\b/i.test(ls.join(\' \'))||seen[l]||l.length>60)return;seen[l]=1;var c=n.getAttribute(\'aria-checked\')===\'true\'||n.getAttribute(\'aria-selected\')===\'true\'||n.getAttribute(\'data-state\')===\'checked\'||(tt&&tt.indexOf(l)>=0);out.push({l:l,s:ls.slice(1).join(\' \').slice(0,120),c:!!c})});return out}var QSEL=\'button,[role=option],[role=menuitemradio],[role=menuitemcheckbox],[role=menuitem],[role=radio],[role=switch],[role=tab],[role=checkbox]\';var QMR=/\\b(opus|sonnet|haiku|fable)\\b/i;function qsh(d){var c=[].filter.call(d.querySelectorAll(\'[data-vaul-drawer],[role=dialog],[role=menu],[role=listbox],[data-radix-popper-content-wrapper]\'),function(n){var b=n.getBoundingClientRect();return b.width>0&&b.height>0&&b.right>0&&b.left<innerWidth&&b.bottom>0&&b.top<innerHeight});return c[c.length-1]||null}function qitems(s){var all=[].slice.call(s.querySelectorAll(QSEL));return all.filter(function(n){if(/close|dismiss|back/i.test(n.getAttribute(\'aria-label\')||\'\'))return false;var p=n.parentElement;while(p&&p!==s){if(all.indexOf(p)>=0)return false;p=p.parentElement}var l=qml(n);return l.length&&l[0].length<=40})}function qsel(n){var a=function(k){return n.getAttribute(k)},ds=a(\'data-state\');return a(\'aria-checked\')===\'true\'||a(\'aria-selected\')===\'true\'||a(\'aria-pressed\')===\'true\'||ds===\'checked\'||ds===\'on\'||ds===\'active\'||!!n.querySelector(\'[data-state=checked],[aria-checked=true]\')}function qtitle(g,s){var e=g;for(var up=0;up<4&&e&&e!==s;up++){var p=e.previousElementSibling;while(p){var t=(p.innerText||\'\').trim();if(t&&t.length<=30&&t.indexOf(\'\\n\')<0&&!p.querySelector(QSEL)&&!p.matches(QSEL))return t;p=p.previousElementSibling}e=e.parentElement}return \'\'}function qread(d){var s=qsh(d);if(!s)return null;var it=qitems(s),tb=qmt(d),tt=tb?(tb.innerText||\'\'):\'\',groups=[],keys=[],mg={t:\'Model\',k:\'radio\',i:[]};it.forEach(function(n){var ls=qml(n),l=ls[0],item={l:l,s:ls.slice(1).join(\' \').slice(0,100),c:qsel(n)},role=n.getAttribute(\'role\')||\'\';if(QMR.test(ls.join(\' \'))){if(!mg.i.some(function(x){return x.l===l}))mg.i.push(item);return}var g=n.parentElement;while(g&&g!==s&&it.filter(function(x){return g.contains(x)}).length<2)g=g.parentElement;var ix=keys.indexOf(g);if(ix<0){keys.push(g);groups.push({t:qtitle(g,s)||\'Options\',k:/switch|checkbox/.test(role)?\'toggle\':\'radio\',i:[]});ix=groups.length-1}if(!groups[ix].i.some(function(x){return x.l===l}))groups[ix].i.push(item)});if(mg.i.length&&tt){var best=null;mg.i.forEach(function(x){var k=tt.indexOf(x.l);if(k>=0&&!/[0-9.]/.test(tt.charAt(k+x.l.length)||\'\')&&(!best||x.l.length>best.l.length))best=x});if(best)mg.i.forEach(function(x){x.c=(x===best)})}var out=[];if(mg.i.length)out.push(mg);groups.forEach(function(g){if(g.i.length)out.push(g)});return out}function qmopen(d,b){window.__qdrive=1;[].forEach.call(d.body.children,function(c){c.setAttribute(\'data-qkeep\',\'\')});d.documentElement.classList.add(\'__qh\');[\'pointerdown\',\'mousedown\',\'pointerup\',\'mouseup\'].forEach(function(t){var E=(t.indexOf(\'pointer\')===0&&window.PointerEvent)?PointerEvent:MouseEvent;b.dispatchEvent(new E(t,{bubbles:true,cancelable:true,button:0,pointerId:1,pointerType:\'mouse\',isPrimary:true}))});b.click()}function qmdone(d){setTimeout(function(){d.documentElement.classList.remove(\'__qh\');window.__qdrive=0},400)}function qmclose(d){if([].some.call(d.querySelectorAll(\'[data-vaul-drawer],[role=dialog],[role=menu],[role=listbox]\'),function(n){var b=n.getBoundingClientRect();return b.width>0&&b.height>0&&b.right>0&&b.left<innerWidth&&b.bottom>0&&b.top<innerHeight})){[d.activeElement||d.body,d.body,d].forEach(function(t){t.dispatchEvent(new KeyboardEvent(\'keydown\',{key:\'Escape\',code:\'Escape\',keyCode:27,bubbles:true}))})}}var MT={DIV:1,SECTION:1,UL:1,OL:1,NAV:1,ASIDE:1,MAIN:1,ARTICLE:1,FORM:1,FIELDSET:1,HEADER:1,FOOTER:1};function qmaskOff(n){if(!MT[n.tagName]){n.__qmd=1;return}var b=n.getBoundingClientRect();if(b.width<40||b.height<16)return;n.__qmd=1;var cs=getComputedStyle(n),m=(cs.webkitMaskImage||\'\')+\' \'+(cs.maskImage||\'\');if(m.indexOf(\'gradient\')<0)return;n.setAttribute(\'data-qnomask\',\'\');n.style.setProperty(\'-webkit-mask-image\',\'none\',\'important\');n.style.setProperty(\'mask-image\',\'none\',\'important\')}var ric=window.requestIdleCallback||function(f){return setTimeout(function(){f({timeRemaining:function(){return 6}})},60)};var qq=[],qrun=0;function qsched(){if(!qrun){qrun=1;ric(qpump,{timeout:2000})}}function qpump(dl){qrun=0;var t0=Date.now();while(qq.length&&(dl.timeRemaining()>3||Date.now()-t0<3)){var n=qq.shift();if(n&&n.isConnected)qmaskOff(n)}if(qq.length)qsched()}function qenq(n,deep){if(!n||n.nodeType!==1||qq.length>5000)return;qq.push(n);if(deep&&n.getElementsByTagName){var d=n.getElementsByTagName(\'div\');for(var i=0,k=0;i<d.length&&k<150&&qq.length<5000;i++){if(!d[i].__qmd){qq.push(d[i]);k++}}}qsched()}function qwatch(){new MutationObserver(function(rs){for(var i=0;i<rs.length;i++){var r=rs[i];if(r.type===\'childList\'){for(var j=0;j<r.addedNodes.length;j++)qenq(r.addedNodes[j],true)}else{var t=r.target,v=t.getAttribute(r.attributeName)||\'\';if(/mask|fade|gradient/i.test(v)){t.__qmd=0;qenq(t,false)}}}}).observe(document.body,{childList:true,subtree:true,attributes:true,attributeFilter:[\'style\',\'class\']})}if(document.body)qwatch();else document.addEventListener(\'DOMContentLoaded\',qwatch);w.__qUnmaskAll=function(){if(document.body)qenq(document.body,true)};w.__qUnmaskHot=function(force){var c=0,H=innerHeight,W=innerWidth;[].forEach.call(document.querySelectorAll(\'[role=presentation],[role=radiogroup],[role=tablist],[data-vaul-drawer],main\'),function(n){var b=n.getBoundingClientRect();if(b.bottom<0||b.top>H||b.right<0||b.left>W)return;for(var p=n,k=0;p&&p!==document.documentElement&&k<14;p=p.parentElement,k++){if(!p.hasAttribute(\'data-qnomask\')&&(force||!p.__qmd))qenq(p,false)}});[].some.call(document.querySelectorAll(\'[class*=mask],[style*=mask],[role=group],[role=presentation],[role=feed],[role=log],[role=dialog],[role=presentation] div,[role=menu],[role=listbox],[role=radiogroup],[role=radiogroup] div,[role=tablist],[data-vaul-drawer] div,[data-radix-popper-content-wrapper] div\'),function(n){if(n.hasAttribute(\'data-qnomask\')||!(force||!n.__qmd))return false;var b=n.getBoundingClientRect();if(b.bottom<0||b.top>H||b.right<0||b.left>W)return false;qenq(n,false);return ++c>=200})};setTimeout(w.__qUnmaskAll,500);var ov=false,tq=0,hotAt=0;function chk(){tq=0;try{var hf=Date.now()-hotAt>2000;if(hf)hotAt=Date.now();w.__qUnmaskHot(hf)}catch(x){}var o=[].some.call(document.querySelectorAll(\'[data-vaul-drawer],[role=dialog],[role=menu],[role=listbox],[data-radix-popper-content-wrapper]\'),function(n){var b=n.getBoundingClientRect();return b.width>0&&b.height>0&&b.right>0&&b.left<innerWidth&&b.bottom>0&&b.top<innerHeight});if(o&&!document.documentElement.classList.contains(\'__qh\'))[].forEach.call(document.querySelectorAll(\'[role=menu],[role=dialog],[role=listbox],[data-vaul-drawer],[data-radix-popper-content-wrapper]>*\'),function(n){if(n.getAttribute(\'data-state\')===\'closed\')return;var b=n.getBoundingClientRect();if(!(b.width>0&&b.height>0&&b.right>0&&b.left<innerWidth&&b.bottom>0&&b.top<innerHeight))return;var cs=getComputedStyle(n);if(parseFloat(cs.opacity)<0.05||cs.visibility===\'hidden\'){n.style.setProperty(\'opacity\',\'1\',\'important\');n.style.setProperty(\'visibility\',\'visible\',\'important\');n.style.setProperty(\'animation\',\'none\',\'important\')}});if(o!==ov){ov=o;try{QinLive.overlay(o)}catch(x){}if(o&&!w.__qdrive)setTimeout(function(){try{var s0=qsh(document);if(s0&&QMR.test(s0.textContent||\'\')&&s0.querySelectorAll(QSEL).length<60){var r=qread(document);if(r&&r.length)QinLive.sheet(JSON.stringify(r))}}catch(x){}},400)}}var lastBg=\'\';function th(){try{var c=getComputedStyle(document.body).backgroundColor;if(c&&c!==lastBg&&c!==\'rgba(0, 0, 0, 0)\'){lastBg=c;QinLive.theme(c)}}catch(x){}}var bgMax=0,bgPath=\'\',bgAt=0;function bguard(){var m=document.querySelector(\'main\')||document.body;if(!m)return;var p=location.pathname;if(p!==bgPath){bgPath=p;bgMax=0}var n=m.getElementsByTagName(\'*\').length;if(n>bgMax){bgMax=n;return}if(bgMax>300&&n<bgMax*0.3&&Date.now()-bgAt>8000){var t=m.textContent.length;if(t<400){bgAt=Date.now();try{QinLive.blank(location.href)}catch(x){}}}}w.__qMut=0;w.__qLastMut=Date.now();var fxAt=0;w.__qChk=chk;var thAt=0;function sch(){w.__qMut++;w.__qLastMut=Date.now();if(!tq)tq=setTimeout(function(){bguard();chk();var n=Date.now();if(n-thAt>3000){thAt=n;th()}if(n-fxAt>8000&&w.__qFixNow){fxAt=n;try{w.__qFixNow()}catch(x){}}if(w.__qF){[].forEach.call(document.querySelectorAll(\'[contenteditable=true]:not([spellcheck]),textarea:not([spellcheck])\'),function(e){e.setAttribute(\'spellcheck\',\'false\')})}},450)}var qlt=null,qlr=null,qla=0;function qtrig(target){var n=Date.now();if(target===qlt&&n-qla<1500)return qlr;qlt=target;qla=n;qlr=qtrig0(target);return qlr}function qtrig0(target){var b=target&&target.closest&&target.closest(\'button,[role=combobox]\');if(!b)return null;var tx=b.textContent||\'\',lab=(b.getAttribute(\'aria-label\')||\'\')+\' \'+(b.getAttribute(\'data-testid\')||\'\')+\' \'+(b.getAttribute(\'title\')||\'\');if(/sidebar|navigation|menu|close|back/i.test(lab))return null;if(tx.length<80&&QMR.test(tx)){b.__qm=1;return b}if(b.closest(\'[data-vaul-drawer],[role=dialog],[role=menu],[role=listbox],[data-radix-popper-content-wrapper]\'))return null;if(!b.hasAttribute(\'aria-haspopup\')&&!b.hasAttribute(\'aria-expanded\'))return null;if(/attach|upload|file|add|plus|tool|connector|more|menu|close|photo|image|camera|insert|clip/i.test(lab+\' \'+tx)||/^\\s*\\+\\s*$/.test(tx))return null;if(!tx.trim())return null;var c=[].filter.call(document.querySelectorAll(\'textarea,[contenteditable=\"true\"]\'),function(x){return x.offsetParent!==null}).pop();if(!c)return null;var f=c.closest(\'form\');if(f&&f.contains(b))return b;var br=b.getBoundingClientRect(),cr=c.getBoundingClientRect();return (br.top>cr.top-20&&br.top-cr.bottom<140)?b:null}var sbAt=0;document.addEventListener(\'click\',function(ev){var b=ev.target&&ev.target.closest&&ev.target.closest(\'button\');if(!b)return;var lab=(b.getAttribute(\'aria-label\')||\'\')+\' \'+(b.getAttribute(\'data-testid\')||\'\');if(!/sidebar/i.test(lab)&&!(b.closest(\'aside\')&&b.getBoundingClientRect().left<60&&b.getBoundingClientRect().top<60))return;var n=Date.now();if(n-sbAt<1000){ev.stopPropagation();ev.stopImmediatePropagation();ev.preventDefault();return}sbAt=n;try{QinLive.tap()}catch(x){}},true);var qtn=0;[\'pointerdown\',\'mousedown\',\'touchstart\',\'touchend\',\'pointerup\',\'mouseup\',\'click\'].forEach(function(t){document.addEventListener(t,function(ev){if(w.__qdrive)return;var b=qtrig(ev.target);if(!b)return;ev.stopPropagation();ev.stopImmediatePropagation();if(t.indexOf(\'touch\')<0)ev.preventDefault();if(t===\'click\'){try{if(b.__qm)QinLive.openPicker();else{if(!b.getAttribute(\'data-qtrig\'))b.setAttribute(\'data-qtrig\',String(++qtn));QinLive.openSheetFor(b.getAttribute(\'data-qtrig\'),(b.innerText||b.getAttribute(\'aria-label\')||\'\').trim().slice(0,30))}}catch(x){}}},true)});try{navigator.share=function(o){try{QinLive.share(JSON.stringify(o||{}))}catch(x){}return Promise.resolve()};navigator.canShare=function(){return true}}catch(x){}try{var wt=function(t){try{QinLive.copy(String(t))}catch(x){}return Promise.resolve()};if(navigator.clipboard)navigator.clipboard.writeText=wt;else Object.defineProperty(navigator,\'clipboard\',{configurable:true,value:{writeText:wt,readText:function(){return Promise.reject(new Error(\'unsupported\'))}}})}catch(x){}setTimeout(th,300);if(w.__qForceMask){var qmd={};w.__qMaskFix=function(css){var out=\'\',re=/([^{}@;]+)\\{([^{}]*\\bmask[^{}]*)\\}/g,m;while((m=re.exec(css))){var body=m[2];if(!/(^|;)\\s*mask/.test(body))continue;body=body.replace(/(^|;)\\s*mask-composite\\s*:\\s*intersect/g,\'$1-webkit-mask-composite:source-in\').replace(/(^|;)\\s*mask-composite\\s*:\\s*exclude/g,\'$1-webkit-mask-composite:xor\').replace(/(^|;)\\s*mask-composite\\s*:\\s*subtract/g,\'$1-webkit-mask-composite:source-out\').replace(/(^|;)\\s*mask-composite\\s*:\\s*add/g,\'$1-webkit-mask-composite:source-over\').replace(/(^|;)\\s*mask(-image|-size|-position|-repeat|-origin|-clip|-mode)?\\s*:/g,function(a,s,sub){return s+\'-webkit-mask\'+(sub||\'\')+\':\'});out+=m[1]+\'{\'+body+\'}\\n\'}return out};var qmp=function(){[].forEach.call(document.querySelectorAll(\'link[rel=stylesheet],style:not([data-q])\'),function(n){var k=n.href||n;if(n.href?qmd[k]:n.__qm)return;if(n.href)qmd[k]=1;else n.__qm=1;var p=n.href?fetch(n.href).then(function(r){return r.text()}):Promise.resolve(n.textContent||\'\');p.then(function(css){var out=w.__qMaskFix(css);if(out){var st=document.createElement(\'style\');st.setAttribute(\'data-q\',\'mask\');st.textContent=out;(document.head||document.documentElement).appendChild(st)}}).catch(function(){})})};setTimeout(qmp,800);setTimeout(qmp,4000);w.__qMaskScan=qmp}var QPOP=\'[data-vaul-drawer],[role=dialog],[role=menu],[role=listbox],[data-radix-popper-content-wrapper]\';var qpop=function(d){return [].some.call(d.querySelectorAll(QPOP),function(n){var b=n.getBoundingClientRect();return b.width>0&&b.height>0&&b.right>0&&b.left<innerWidth&&b.bottom>0&&b.top<innerHeight})};var qbusy=function(){return Date.now()-(w.__qTapAt||0)<2500||qpop(document)};if(!w.__qTapL){w.__qTapL=1;[\'pointerdown\',\'touchstart\'].forEach(function(t){document.addEventListener(t,function(){w.__qTapAt=Date.now()},true)})}var qmods=[],qtimers=[];function qset(n,props){if(!n.__qo){n.__qo=1;qmods.push([n,n.getAttribute(\'style\')])}for(var k in props)n.style.setProperty(k,props[k],\'important\')}function qreset(){qmods.forEach(function(m){var n=m[0];n.__qo=0;n.__qf=0;if(m[1]===null)n.removeAttribute(\'style\');else n.setAttribute(\'style\',m[1])});qmods=[]}w.__qmodsGet=function(){return qmods};w.__qFixNow=function(){qfix()};function qfix(){var d=document,vh=w.innerHeight,vw=w.innerWidth;if(!d.body||vh<50||w.__qL===false)return;if(/^(Just a moment|Attention Required)/.test(d.title))return;if(qbusy()){clearTimeout(w.__qDefT);w.__qDefT=setTimeout(qfix,1500);return}var comp=[].some.call(d.querySelectorAll(\'textarea,[contenteditable=\"true\"]\'),function(x){if(x.offsetParent===null)return false;var b=x.getBoundingClientRect();return b.bottom>0&&b.top<vh&&b.right>0&&b.left<vw&&b.width>vw*0.4});var pth=location.pathname;comp=comp||/^\\/(chat|new)(\\/|$)/.test(pth)||/^\\/code\\/?$/.test(pth)||/^\\/code\\/(session_|[0-9a-f]{8}-)/.test(pth)||/^\\/project\\/[^\\/]+\\/?$/.test(pth);var rf=parseFloat(getComputedStyle(d.body).fontSize)||16;[].forEach.call(d.querySelectorAll(\'[role=tablist],[role=radiogroup]\'),function(t){if(t.__qf)return;var tr=t.getBoundingClientRect();if(t.scrollWidth<=t.clientWidth+2&&tr.left>=-1&&tr.right<=vw+1)return;t.__qf=1;qset(t,{\'overflow-x\':\'auto\',\'justify-content\':\'flex-start\',\'max-width\':\'100%\',\'flex-wrap\':\'nowrap\',\'scrollbar-width\':\'none\'});if(tr.left<-1)qset(t,{\'margin-left\':\'0\',\'margin-right\':\'0\'});[].forEach.call(t.children,function(k){qset(k,{\'flex-shrink\':\'0\'})});if(t.parentElement)qset(t.parentElement,{\'max-width\':\'100%\',\'min-width\':\'0\'})});var all=comp?d.querySelectorAll(\'header,nav,h1,h2,[class*=sticky],[class*=fixed],[class*=top-0],[role=presentation],[role=presentation]>*\'):d.querySelectorAll(\'body *\'),pins=[];for(var i=0;i<all.length;i++){var e=all[i];if(e.__qf)continue;var r=e.getBoundingClientRect();if(r.width<2||r.height<2)continue;if(r.left<-2&&r.right>0&&r.width<vw*2&&e.parentElement&&e.parentElement!==d.body&&!e.closest(QPOP+\',[data-state=open]\')){e.__qf=1;qset(e,{\'margin-left\':\'0\',\'margin-right\':\'0\',\'max-width\':\'100%\',\'min-width\':\'0\',\'overflow-x\':\'auto\',\'scrollbar-width\':\'none\'});var pe=e.parentElement;if(!pe.__qf){pe.__qf=1;qset(pe,{\'justify-content\':\'flex-start\',\'max-width\':\'100%\',\'min-width\':\'0\'})}continue}if(r.top<vh*0.6&&r.height>18&&r.height<vh*0.4&&e.childElementCount<=2){var tx=(e.textContent||\'\').trim();if(tx&&tx.length<40){var fs=parseFloat(getComputedStyle(e).fontSize);if(fs>Math.max(rf*1.35,vw*0.1)){e.__qf=1;qset(e,{\'font-size\':(Math.max(rf*1.2,vw*0.085)/(w.__qZ||1))+\'px\',\'line-height\':\'1.2\'});continue}}}if(r.width>vw*0.6&&r.left>-2&&r.right<vw+2&&r.bottom>0&&r.top<vh*0.5&&r.bottom<=vh*0.95&&r.height>16){var ps=getComputedStyle(e).position;if((ps===\'sticky\'||ps===\'fixed\')&&!e.closest(\'[data-radix-popper-content-wrapper],[role=menu],[role=listbox],[role=dialog],[role=tooltip]\')&&!(ps===\'fixed\'&&!e.closest(\'main\'))&&!(e.getAttribute(\'role\')===\'presentation\'&&ps!==\'sticky\')&&!(ps===\'fixed\'&&r.top>vh*0.15)&&!e.closest(QPOP+\',[data-state=open]\')&&!e.querySelector(\'[role=menu],[role=menuitem],[role=option],[role=listbox],[role=dialog],input[type=file]\'))pins.push([e,r])}}pins=pins.filter(function(p){return !pins.some(function(q){return q!==p&&q[0].contains(p[0])})});var tot=0;pins.forEach(function(p){tot+=p[1].height});if(tot>vh*0.28)pins.forEach(function(p){p[0].__qf=1;qset(p[0],{position:\'relative\',top:\'auto\'})});if(comp)return;var els=d.querySelectorAll(\'body *\');for(var j=0;j<els.length;j++){var e=els[j];if(e.__qf||!e.clientWidth)continue;if(e.scrollWidth>e.clientWidth+4){var c1=getComputedStyle(e);if((c1.display===\'flex\'||c1.display===\'inline-flex\')&&c1.flexWrap===\'nowrap\'&&c1.overflowX===\'visible\'&&c1.flexDirection.indexOf(\'row\')===0&&e.getAttribute(\'role\')!==\'tablist\'){e.__qf=1;qset(e,{\'flex-wrap\':\'wrap\',\'row-gap\':\'4px\',\'max-width\':\'100%\'});continue}}if(e.scrollHeight-e.clientHeight>6&&e.clientHeight>0&&e.getBoundingClientRect().width>vw*0.4&&(e.textContent||\'\').trim()){var c2=getComputedStyle(e);if(c2.overflowY===\'visible\'&&c2.position!==\'absolute\'&&c2.position!==\'fixed\'){e.__qf=1;qset(e,{height:\'auto\',\'min-height\':e.clientHeight+\'px\',\'max-height\':\'none\'})}}}var SKIP=\'[role=dialog],[role=menu],[role=listbox],[role=tablist],[data-radix-popper-content-wrapper],[data-vaul-drawer],pre,code,table,textarea,select\';var sa=d.querySelectorAll(\'body *\');for(var k=0;k<sa.length;k++){var s=sa[k];if(s.__qflat)continue;var h=s.clientHeight;if(h<40||h>vh*0.6||s.scrollHeight<=h+20)continue;var r=s.getBoundingClientRect();if(r.width<vw*0.6||r.bottom<vh*0.5)continue;var oy=getComputedStyle(s).overflowY;if(oy!==\'auto\'&&oy!==\'scroll\')continue;if(s.closest(SKIP))continue;var a=s.parentElement,chain=[];while(a&&a!==d.body&&a!==d.documentElement&&a.clientHeight<vh*0.8){chain.push(a);a=a.parentElement}if(!a||a===d.body||a===d.documentElement)continue;s.__qflat=1;[s].concat(chain).forEach(function(n){n.__qflat=1;qset(n,{overflow:\'visible\',height:\'auto\',\'max-height\':\'none\',flex:\'none\'})});qset(a,{\'overflow-y\':\'auto\',\'overscroll-behavior\':\'contain\'})}if(w.__qF)[].forEach.call(d.querySelectorAll(\'ul,ol,[role=list],[role=grid],main div\'),function(l){if(l.__qcv||l.childElementCount<30)return;l.__qcv=1;[].forEach.call(l.children,function(c){qset(c,{\'content-visibility\':\'auto\',\'contain-intrinsic-size\':\'auto 96px\'})})})}w.__qFixNav=function(){if(qbusy()){clearTimeout(w.__qNavT);w.__qNavT=setTimeout(function(){w.__qFixNav()},1500);return}qtimers.forEach(clearTimeout);qreset();qtimers=[600,2000,4500].map(function(t){return setTimeout(function(){qfix();try{w.__qChk&&w.__qChk()}catch(x){}},t)});qtimers.push(setTimeout(function(){try{w.__qUnmaskAll&&w.__qUnmaskAll()}catch(x){}},900))};var qsAt=0;document.addEventListener(\'scroll\',function(ev){var t=ev.target;if(!t||!t.clientHeight||t.__qf)return;if(t.clientHeight<w.innerHeight*0.6){var n=Date.now();if(n-qsAt>3000){qsAt=n;setTimeout(qfix,50)}}},true);w.addEventListener(\'resize\',function(){clearTimeout(w.__qrz);w.__qrz=setTimeout(w.__qFixNav,300)});w.__qFixNav();function qcomp(){var els=[].slice.call(document.querySelectorAll(\'textarea,[contenteditable=\"true\"]\')).filter(function(x){return x.offsetParent!==null});return els[els.length-1]}function qoff(){return w.__qOnline===false||navigator.onLine===false}function qisSend(t){var b=t&&t.closest&&t.closest(\'button\');var e=qcomp();if(!b||!e)return false;if(/send/i.test(b.getAttribute(\'aria-label\')||\'\'))return true;var f=e.closest(\'form\');return b.type===\'submit\'&&!!f&&f.contains(b)}function qbox(){var x=document.getElementById(\'__qpendbox\');if(!x){x=document.createElement(\'div\');x.id=\'__qpendbox\';x.style.cssText=\'position:fixed;left:8px;right:8px;z-index:2147483646;display:flex;flex-direction:column;align-items:flex-end;gap:6px;pointer-events:none\';document.body.appendChild(x)}var e=qcomp();x.style.bottom=(e?Math.max(8,window.innerHeight-e.getBoundingClientRect().top+8):80)+\'px\';return x}function qqueue(ev){var e=qcomp();if(!e)return;var t=(e.tagName===\'TEXTAREA\'?e.value:e.innerText).trim();if(!t)return;ev.preventDefault();ev.stopPropagation();ev.stopImmediatePropagation();try{QinLive.queue(t)}catch(x){}if(e.tagName===\'TEXTAREA\'){var set=Object.getOwnPropertyDescriptor(HTMLTextAreaElement.prototype,\'value\').set;set.call(e,\'\');e.dispatchEvent(new Event(\'input\',{bubbles:true}))}else{e.focus();document.execCommand(\'selectAll\');document.execCommand(\'delete\')}var m=document.createElement(\'div\');m.style.cssText=\'max-width:85%;padding:8px 12px;border-radius:14px;background:rgba(128,128,128,.25);color:inherit;white-space:pre-wrap;overflow-wrap:anywhere;font-size:1rem;backdrop-filter:none\';m.textContent=t;var s2=document.createElement(\'div\');s2.style.cssText=\'font-size:.75rem;opacity:.7;margin-top:3px\';s2.textContent=\'Waiting for connection \u00b7 sends automatically\';m.appendChild(s2);qbox().appendChild(m)}document.addEventListener(\'click\',function(ev){if(w.__qdrive||!qoff())return;if(qisSend(ev.target))qqueue(ev)},true);document.addEventListener(\'submit\',function(ev){if(w.__qdrive||!qoff())return;qqueue(ev)},true);if(document.body)new MutationObserver(sch).observe(document.body,{childList:true,subtree:true,attributes:true,attributeFilter:[\'role\',\'data-state\']});else document.addEventListener(\'DOMContentLoaded\',function(){new MutationObserver(sch).observe(document.body,{childList:true,subtree:true,attributes:true,attributeFilter:[\'role\',\'data-state\']})});}catch(e){w.__qErr=String((e&&(e.stack||e.message))||e).slice(0,400)}}try{w.__qA&&w.__qA()}catch(e){w.__qErr2=String(e).slice(0,200)}})();"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 537
    iget-object v2, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v2, v0, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 538
    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    const-string v2, "(function(){var w=window;if(w.__qMG)return;w.__qMG=1;w.__qMGRuns=0;function off(n){var b=n.getBoundingClientRect();if(b.width<40||b.height<16)return;var cs=getComputedStyle(n);var m=(cs.webkitMaskImage||\'\')+\' \'+(cs.maskImage||\'\');if(m.indexOf(\'gradient\')<0)return;n.setAttribute(\'data-qnomask\',\'\');n.style.setProperty(\'-webkit-mask-image\',\'none\',\'important\');n.style.setProperty(\'mask-image\',\'none\',\'important\')}function run(){try{w.__qMGRuns++;var H=innerHeight,W=innerWidth;var L=document.querySelectorAll(\'[role=presentation],[role=presentation] div,[role=group],[role=radiogroup] div,[role=feed],[role=log],main,[data-vaul-drawer] div,[data-radix-popper-content-wrapper] div,[class*=mask],[style*=mask]\');for(var i=0;i<L.length&&i<700;i++){var n=L[i];if(n.hasAttribute(\'data-qnomask\'))continue;var b=n.getBoundingClientRect();if(b.bottom<-H||b.top>2*H||b.right<0||b.left>W)continue;off(n)}[].forEach.call(document.querySelectorAll(\'main [role=presentation]\'),function(c){if(c.__qpin)return;if(c.closest(\'[data-radix-popper-content-wrapper],[role=menu],[role=listbox],[role=dialog]\'))return;var cs=getComputedStyle(c);if(cs.position!==\'sticky\')return;var r=c.getBoundingClientRect();if(r.height>H*0.25&&r.top<H*0.5&&r.top>=0&&r.width>W*0.6){c.__qpin=1;c.style.setProperty(\'position\',\'relative\',\'important\');c.style.setProperty(\'top\',\'auto\',\'important\')}});grow();}catch(e){w.__qMGErr=String(e).slice(0,200)}}function grow(){var H=innerHeight;[].forEach.call(document.querySelectorAll(\'main [role=presentation],[role=alertdialog],[role=dialog]\'),function(card){if(card.closest(\'[data-radix-popper-content-wrapper],[role=menu],[role=listbox]\'))return;var cb=card.getBoundingClientRect();if(cb.width<=0||cb.right<=0||cb.left>=innerWidth||cb.bottom<0||cb.top>H)return;if(card.querySelectorAll(\'a[href]\').length>10)return;[].forEach.call(card.querySelectorAll(\'div,pre,p,section,ul,ol,code,span\'),function(e){if(e.__qgrow)return;var ch=e.clientHeight,sh=e.scrollHeight;if(ch<8||ch>H*0.25||sh<=ch+20)return;var oy=getComputedStyle(e).overflowY;if(oy!==\'auto\'&&oy!==\'scroll\')return;e.__qgrow=1;var want=Math.max(ch,Math.min(sh-6,Math.round(H*0.5)));[\'height\',\'min-height\',\'max-height\'].forEach(function(k){e.style.setProperty(k,want+\'px\',\'important\')});e.style.setProperty(\'flex\',\'0 0 auto\',\'important\');for(var a=e.parentElement;a&&a!==card.parentElement;a=a.parentElement){var cs=getComputedStyle(a);if(cs.maxHeight!==\'none\')a.style.setProperty(\'max-height\',\'none\',\'important\');if((cs.overflowY===\'hidden\'||cs.overflowY===\'clip\')&&a.clientHeight<want+8)a.style.setProperty(\'height\',\'auto\',\'important\')}})})}setTimeout(run,300);setInterval(run,1500);var QMR=/\\b(opus|sonnet|haiku|fable)\\b/i,sgq=0;function onScreen(n){var b=n.getBoundingClientRect();return b.width>0&&b.height>0&&b.right>0&&b.left<innerWidth&&b.bottom>0&&b.top<innerHeight}function sheetGuard(){sgq=0;if(w.__qdrive||document.documentElement.classList.contains(\'__qh\'))return;[].forEach.call(document.querySelectorAll(\'[data-vaul-drawer],[role=dialog],[role=menu],[role=listbox]\'),function(n){if(n.__qsg||!onScreen(n))return;var t=n.textContent||\'\',b=n.getBoundingClientRect();var hits=(t.match(/(opus|sonnet|haiku|fable)/gi)||[]).length;if(hits<2||n.querySelectorAll(\'a[href]\').length>10)return;n.__qsg=1;[document.activeElement||document.body,document.body,document].forEach(function(x){x.dispatchEvent(new KeyboardEvent(\'keydown\',{key:\'Escape\',code:\'Escape\',keyCode:27,bubbles:true}))});try{QinLive.openPicker()}catch(x){}})}var pk={at:0,roots:[],txt:\'\',el:null};function isUsage(b){if(!b)return false;var lab=(b.getAttribute(\'aria-label\')||\'\')+\' \'+(b.getAttribute(\'title\')||\'\');if(/usage|limit|quota|remaining|plan/i.test(lab))return true;return !(b.textContent||\'\').trim()&&b.querySelectorAll(\'circle\').length>=2}function hover(b){[\'pointerover\',\'pointerenter\',\'mouseover\',\'mouseenter\'].forEach(function(t){var E=(t.indexOf(\'pointer\')===0&&window.PointerEvent)?PointerEvent:MouseEvent;b.dispatchEvent(new E(t,{bubbles:t.indexOf(\'enter\')<0,cancelable:true,pointerType:\'mouse\',isPrimary:true}))})}function pkVis(){return pk.el&&pk.el.isConnected&&onScreen(pk.el)}function consider(n){if(!pk.at||Date.now()-pk.at>2500||!n||n.nodeType!==1)return;if(n.closest(\'[role=feed],[role=log],[contenteditable]\'))return;var r=n.getBoundingClientRect();if(r.width<40||r.height<16||!onScreen(n))return;var t=(n.innerText||\'\').trim();if(t.length<4||t.length>3000)return;var top=n;while(top.parentElement&&top.parentElement!==document.body)top=top.parentElement;var newRoot=pk.roots.indexOf(top)<0;var pos=getComputedStyle(n).position;if(!newRoot&&pos!==\'fixed\'&&pos!==\'absolute\'&&!n.closest(\'[role=tooltip],[role=dialog],[data-radix-popper-content-wrapper],[data-state=open]\'))return;if(t.length>=pk.txt.length){pk.txt=t;pk.el=n}}function pkFinish(){if(pk.txt&&!pkVis()){try{QinLive.peek(pk.txt)}catch(x){}}pk.at=0;pk.el=null;pk.txt=\'\'}[\'touchstart\',\'pointerdown\',\'mousedown\'].forEach(function(et){document.addEventListener(et,function(ev){var b=ev.target&&ev.target.closest&&ev.target.closest(\'button\');if(!isUsage(b)||Date.now()-pk.at<800)return;pk.at=Date.now();pk.roots=[].slice.call(document.body.children);pk.txt=\'\';pk.el=null;[350,800,1300].forEach(function(d){setTimeout(function(){if(!pkVis())hover(b)},d)});setTimeout(pkFinish,2600)},true)});function pkObs(){new MutationObserver(function(rs){if(!pk.at)return;for(var i=0;i<rs.length;i++){var r=rs[i];if(r.type===\'childList\'){for(var j=0;j<r.addedNodes.length;j++){var a=r.addedNodes[j];consider(a);if(a.nodeType===1&&a.querySelectorAll){var q=a.querySelectorAll(\'[role=tooltip],[role=dialog],[data-state=open],div\');for(var k=0;k<q.length&&k<40;k++)consider(q[k])}}}else consider(r.target)}}).observe(document.body,{childList:true,subtree:true,attributes:true,attributeFilter:[\'data-state\',\'hidden\',\'style\',\'class\']})}if(document.body)pkObs();else document.addEventListener(\'DOMContentLoaded\',pkObs);function peekWatch(){}function mo(){new MutationObserver(function(){if(!sgq)sgq=setTimeout(function(){sheetGuard();peekWatch();try{grow()}catch(x){}},60)}).observe(document.body,{childList:true,subtree:true,attributes:true,attributeFilter:[\'data-state\',\'style\',\'class\']})}if(document.body)mo();else document.addEventListener(\'DOMContentLoaded\',mo)})()"

    invoke-virtual {v0, v2, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    :cond_8c
    :goto_8c
    return-void
.end method

.method private static is(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4

    .line 2563
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1d

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1b

    goto :goto_1d

    :cond_1b
    const/4 p0, 0x0

    goto :goto_1e

    :cond_1d
    :goto_1d
    const/4 p0, 0x1

    :goto_1e
    return p0
.end method

.method private static isInternal(Landroid/net/Uri;)Z
    .registers 4

    .line 2550
    invoke-virtual {p0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v0

    .line 2551
    const-string v1, "https"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_16

    const-string v1, "http"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_16

    return v2

    .line 2552
    :cond_16
    invoke-virtual {p0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_1d

    return v2

    .line 2554
    :cond_1d
    const-string v0, "claude.ai"

    invoke-static {p0, v0}, Llite/code/qin/MainActivity;->is(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_65

    const-string v0, "claude.com"

    invoke-static {p0, v0}, Llite/code/qin/MainActivity;->is(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_65

    const-string v0, "anthropic.com"

    invoke-static {p0, v0}, Llite/code/qin/MainActivity;->is(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_65

    const-string v0, "github.com"

    .line 2555
    invoke-static {p0, v0}, Llite/code/qin/MainActivity;->is(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_65

    const-string v0, "accounts.google.com"

    .line 2556
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_65

    const-string v0, "appleid.apple.com"

    .line 2557
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_65

    const-string v0, "cloudflare.com"

    .line 2558
    invoke-static {p0, v0}, Llite/code/qin/MainActivity;->is(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_65

    const-string v0, "claudeusercontent.com"

    .line 2559
    invoke-static {p0, v0}, Llite/code/qin/MainActivity;->is(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_65

    const-string v0, "claude.site"

    invoke-static {p0, v0}, Llite/code/qin/MainActivity;->is(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_66

    :cond_65
    const/4 v2, 0x1

    :cond_66
    return v2
.end method

.method private isNight()Z
    .registers 3

    .line 2605
    invoke-virtual {p0}, Llite/code/qin/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v0, v0, 0x30

    const/16 v1, 0x20

    if-ne v0, v1, :cond_12

    const/4 v0, 0x1

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    :goto_13
    return v0
.end method

.method private static isTracker(Ljava/lang/String;)Z
    .registers 6

    .line 1050
    sget-object v0, Llite/code/qin/MainActivity;->TRACKERS:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_5
    if-ge v3, v1, :cond_14

    aget-object v4, v0, v3

    invoke-static {p0, v4}, Llite/code/qin/MainActivity;->is(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_11

    const/4 p0, 0x1

    return p0

    :cond_11
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    :cond_14
    return v2
.end method

.method static synthetic lambda$indexPage$31(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)I
    .registers 6

    .line 1367
    invoke-virtual {p0, p2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    const-string v0, "t"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v1

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide p0

    invoke-static {v1, v2, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$showMenu$19(Ljava/util/List;Landroid/content/DialogInterface;I)V
    .registers 3

    .line 804
    invoke-interface {p0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Runnable;

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$showMenu$9(Ljava/util/List;Ljava/util/List;Ljava/lang/String;Ljava/lang/Runnable;)V
    .registers 4

    .line 778
    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {p1, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private liftFor(I)V
    .registers 4

    .line 1105
    iput p1, p0, Llite/code/qin/MainActivity;->imeLift:I

    .line 1106
    iget-object v0, p0, Llite/code/qin/MainActivity;->shell:Landroid/webkit/WebView;

    if-eqz v0, :cond_7

    goto :goto_9

    :cond_7
    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    :goto_9
    if-nez v0, :cond_c

    return-void

    :cond_c
    if-nez p1, :cond_13

    const/4 p1, 0x0

    .line 1109
    invoke-direct {p0, p1}, Llite/code/qin/MainActivity;->setLift(I)V

    return-void

    .line 1112
    :cond_13
    new-instance v1, Llite/code/qin/MainActivity$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1, v0}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda1;-><init>(Llite/code/qin/MainActivity;ILandroid/webkit/WebView;)V

    const-string p1, "(function(){var e=document.activeElement;while(e&&e.shadowRoot&&e.shadowRoot.activeElement)e=e.shadowRoot.activeElement;if(!e||e===document.body||e===document.documentElement)return -1;var r=e.getBoundingClientRect(),v=window.visualViewport,k=v?v.scale:1,o=v?v.offsetTop:0;return Math.round((r.bottom-o)*k*devicePixelRatio);})()"

    invoke-virtual {v0, p1, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method private migratePages()V
    .registers 8

    .line 1337
    iget-object v0, p0, Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "pagesVer"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v3, 0x2

    if-lt v0, v3, :cond_d

    return-void

    .line 1338
    :cond_d
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Llite/code/qin/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v4

    const-string v5, "pages"

    invoke-direct {v0, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1339
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_29

    .line 1340
    array-length v4, v0

    :goto_1f
    if-ge v2, v4, :cond_29

    aget-object v6, v0, v2

    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_1f

    .line 1341
    :cond_29
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Llite/code/qin/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v2

    const-string v4, "page.html"

    invoke-direct {v0, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 1342
    iget-object v0, p0, Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v5}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private muted()I
    .registers 2

    .line 2524
    invoke-direct {p0}, Llite/code/qin/MainActivity;->isNight()Z

    move-result v0

    if-eqz v0, :cond_a

    const v0, -0x595c66

    goto :goto_d

    :cond_a
    const v0, -0x8c8e95

    :goto_d
    return v0
.end method

.method private nativeShare(Ljava/lang/String;)V
    .registers 6

    .line 1255
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 1256
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "text"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "url"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 1257
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1
    :try_end_2d
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_2d} :catch_64

    const-string v2, "title"

    if-eqz v1, :cond_35

    :try_start_31
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1258
    :cond_35
    new-instance v1, Landroid/content/Intent;

    const-string v3, "android.intent.action.SEND"

    invoke-direct {v1, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v3, "text/plain"

    invoke-virtual {v1, v3}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const-string v3, "android.intent.extra.TEXT"

    invoke-virtual {v1, v3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 1259
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_5b

    const-string v1, "android.intent.extra.SUBJECT"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :cond_5b
    const/4 v0, 0x0

    .line 1260
    invoke-static {p1, v0}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Llite/code/qin/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_63
    .catch Ljava/lang/Exception; {:try_start_31 .. :try_end_63} :catch_64

    goto :goto_69

    .line 1262
    :catch_64
    const-string p1, "Couldn\'t share"

    invoke-direct {p0, p1}, Llite/code/qin/MainActivity;->toast(Ljava/lang/String;)V

    :goto_69
    return-void
.end method

.method private navigateBack()V
    .registers 3

    .line 762
    iget-object v0, p0, Llite/code/qin/MainActivity;->errorView:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_f

    .line 763
    iget-object v0, p0, Llite/code/qin/MainActivity;->errorView:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 765
    :cond_f
    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_1f

    invoke-virtual {v0}, Landroid/webkit/WebView;->canGoBack()Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 766
    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->goBack()V

    goto :goto_23

    :cond_1f
    const/4 v0, 0x1

    .line 769
    invoke-virtual {p0, v0}, Llite/code/qin/MainActivity;->moveTaskToBack(Z)Z

    :goto_23
    return-void
.end method

.method private netState(Z)V
    .registers 5

    .line 1428
    iget-object v0, p0, Llite/code/qin/MainActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Llite/code/qin/MainActivity;->goOffline:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    if-eqz p1, :cond_e

    const/4 p1, 0x1

    .line 1429
    invoke-direct {p0, p1}, Llite/code/qin/MainActivity;->setOnline(Z)V

    goto :goto_1b

    .line 1430
    :cond_e
    iget-boolean p1, p0, Llite/code/qin/MainActivity;->online:Z

    if-eqz p1, :cond_1b

    iget-object p1, p0, Llite/code/qin/MainActivity;->ui:Landroid/os/Handler;

    iget-object v0, p0, Llite/code/qin/MainActivity;->goOffline:Ljava/lang/Runnable;

    const-wide/16 v1, 0xfa0

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1b
    :goto_1b
    return-void
.end method

.method private notifyReply(Ljava/lang/String;)V
    .registers 7

    .line 225
    :try_start_0
    new-instance v0, Lorg/json/JSONTokener;

    invoke-direct {v0, p1}, Lorg/json/JSONTokener;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lorg/json/JSONTokener;->nextValue()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_d} :catch_e

    goto :goto_10

    :catch_e
    const-string p1, ""

    .line 226
    :goto_10
    const-class v0, Landroid/app/NotificationManager;

    invoke-virtual {p0, v0}, Llite/code/qin/MainActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 227
    new-instance v1, Landroid/app/NotificationChannel;

    const-string v2, "Claude replies"

    const/4 v3, 0x3

    const-string v4, "replies"

    invoke-direct {v1, v4, v2, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 229
    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 230
    new-instance v1, Landroid/content/Intent;

    const-class v2, Llite/code/qin/MainActivity;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v2, 0x20000000

    .line 231
    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v1

    const/high16 v2, 0x4000000

    const/4 v3, 0x1

    .line 230
    invoke-static {p0, v3, v1, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    .line 233
    new-instance v2, Landroid/app/Notification$Builder;

    invoke-direct {v2, p0, v4}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const v4, 0x7f020001

    .line 234
    invoke-virtual {v2, v4}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v2

    const-string v4, "Claude replied"

    .line 235
    invoke-virtual {v2, v4}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v2

    .line 236
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_54

    const-string v4, "Tap to open"

    goto :goto_55

    :cond_54
    move-object v4, p1

    :goto_55
    invoke-virtual {v2, v4}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v2

    new-instance v4, Landroid/app/Notification$BigTextStyle;

    invoke-direct {v4}, Landroid/app/Notification$BigTextStyle;-><init>()V

    .line 237
    invoke-virtual {v4, p1}, Landroid/app/Notification$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 238
    invoke-virtual {p1, v1}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 239
    invoke-virtual {p1, v3}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 240
    invoke-virtual {p1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    const/4 v1, 0x2

    .line 241
    :try_start_73
    invoke-virtual {v0, v1, p1}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V
    :try_end_76
    .catch Ljava/lang/Exception; {:try_start_73 .. :try_end_76} :catch_76

    :catch_76
    return-void
.end method

.method private onLiveFailed()V
    .registers 2

    .line 1569
    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v0

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    invoke-direct {p0, v0}, Llite/code/qin/MainActivity;->onLiveFailed(Ljava/lang/String;)V

    return-void
.end method

.method private onLiveFailed(Ljava/lang/String;)V
    .registers 5

    const/4 v0, 0x1

    .line 1572
    iput-boolean v0, p0, Llite/code/qin/MainActivity;->liveFailed:Z

    if-eqz p1, :cond_6

    goto :goto_f

    .line 1573
    :cond_6
    iget-object p1, p0, Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v0, "last"

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_f
    invoke-direct {p0, p1}, Llite/code/qin/MainActivity;->showShell(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_2e

    .line 1574
    iget-object p1, p0, Llite/code/qin/MainActivity;->errorView:Landroid/widget/TextView;

    iget-boolean v0, p0, Llite/code/qin/MainActivity;->online:Z

    if-eqz v0, :cond_1e

    const-string v0, "Can\'t reach claude.ai\n\nTap to retry"

    goto :goto_20

    .line 1575
    :cond_1e
    const-string v0, "You\'re offline\n\nThis page hasn\'t been saved for offline use yet.\nPress Back to return."

    .line 1574
    :goto_20
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1576
    iget-object p1, p0, Llite/code/qin/MainActivity;->errorView:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1577
    iget-object p1, p0, Llite/code/qin/MainActivity;->errorView:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->requestFocus()Z

    .line 1579
    :cond_2e
    invoke-direct {p0}, Llite/code/qin/MainActivity;->updatePill()V

    .line 1580
    iget-boolean p1, p0, Llite/code/qin/MainActivity;->online:Z

    if-eqz p1, :cond_41

    iget-object p1, p0, Llite/code/qin/MainActivity;->ui:Landroid/os/Handler;

    new-instance v0, Llite/code/qin/MainActivity$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda6;-><init>(Llite/code/qin/MainActivity;)V

    const-wide/16 v1, 0xfa0

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_41
    return-void
.end method

.method private onSheetState(Ljava/lang/String;)V
    .registers 15

    .line 2379
    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0, p1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_5} :catch_111

    .line 2380
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    .line 2381
    :goto_c
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    const/4 v4, 0x0

    if-ge v2, v3, :cond_91

    .line 2382
    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 2383
    const-string v5, "t"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 2384
    const-string v6, "i"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    .line 2385
    iget-object v6, p0, Llite/code/qin/MainActivity;->pickerMarks:Ljava/util/Map;

    invoke-interface {v6, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map;

    move v7, v1

    :goto_2c
    if-eqz v3, :cond_8d

    .line 2386
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v7, v8, :cond_8d

    .line 2387
    invoke-virtual {v3, v7}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    .line 2388
    const-string v9, "l"

    if-nez v6, :cond_3e

    move-object v10, v4

    goto :goto_48

    :cond_3e
    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-interface {v6, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/widget/CompoundButton;

    .line 2389
    :goto_48
    const-string v11, "c"

    if-eqz v10, :cond_5b

    iget-object v12, p0, Llite/code/qin/MainActivity;->expect:Ljava/util/Map;

    invoke-interface {v12, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_5b

    invoke-virtual {v8, v11}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v12

    invoke-virtual {v10, v12}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 2390
    :cond_5b
    iget-object v10, p0, Llite/code/qin/MainActivity;->expect:Ljava/util/Map;

    invoke-interface {v10, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_8a

    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iget-object v10, p0, Llite/code/qin/MainActivity;->expect:Ljava/util/Map;

    invoke-interface {v10, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_8a

    .line 2391
    invoke-virtual {v8, v11}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_7f

    iget-object v8, p0, Llite/code/qin/MainActivity;->expect:Ljava/util/Map;

    invoke-interface {v8, v5}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_8a

    :cond_7f
    iget-object v8, p0, Llite/code/qin/MainActivity;->expect:Ljava/util/Map;

    invoke-interface {v8, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-interface {p1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_8a
    :goto_8a
    add-int/lit8 v7, v7, 0x1

    goto :goto_2c

    :cond_8d
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_c

    .line 2395
    :cond_91
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_d6

    iget v2, p0, Llite/code/qin/MainActivity;->applyTries:I

    const/4 v3, 0x2

    if-ge v2, v3, :cond_d6

    iget-object v3, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    if-eqz v3, :cond_d6

    add-int/lit8 v2, v2, 0x1

    .line 2396
    iput v2, p0, Llite/code/qin/MainActivity;->applyTries:I

    .line 2397
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 2398
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_ad
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_bd

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_ad

    .line 2399
    :cond_bd
    iget-object p1, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "(function(L){var d=document;function qmt(d){var best=null;[].forEach.call(d.querySelectorAll(\'button,[role=combobox],[aria-haspopup]\'),function(b){var t=(b.innerText||b.getAttribute(\'aria-label\')||\'\');if(/\\b(opus|sonnet|haiku|fable)\\b/i.test(t)&&t.length<80&&b.offsetParent!==null){if(!best||b.hasAttribute(\'aria-haspopup\'))best=b}});return best}function qmi(d){return [].slice.call(d.querySelectorAll(\'[role=option],[role=menuitemradio],[role=menuitem],[role=radio],[data-vaul-drawer] button,[role=dialog] button,[role=listbox]>*\'))}function qml(n){return (n.innerText||\'\').trim().split(\'\\n\').map(function(x){return x.trim()}).filter(Boolean)}function qmo(d){var out=[],seen={},tb=qmt(d),tt=tb?(tb.innerText||\'\'):\'\';qmi(d).forEach(function(n){var ls=qml(n);if(!ls.length)return;var l=ls[0];if(!/\\b(opus|sonnet|haiku|fable)\\b/i.test(ls.join(\' \'))||seen[l]||l.length>60)return;seen[l]=1;var c=n.getAttribute(\'aria-checked\')===\'true\'||n.getAttribute(\'aria-selected\')===\'true\'||n.getAttribute(\'data-state\')===\'checked\'||(tt&&tt.indexOf(l)>=0);out.push({l:l,s:ls.slice(1).join(\' \').slice(0,120),c:!!c})});return out}var QSEL=\'button,[role=option],[role=menuitemradio],[role=menuitemcheckbox],[role=menuitem],[role=radio],[role=switch],[role=tab],[role=checkbox]\';var QMR=/\\b(opus|sonnet|haiku|fable)\\b/i;function qsh(d){var c=[].filter.call(d.querySelectorAll(\'[data-vaul-drawer],[role=dialog],[role=menu],[role=listbox],[data-radix-popper-content-wrapper]\'),function(n){var b=n.getBoundingClientRect();return b.width>0&&b.height>0&&b.right>0&&b.left<innerWidth&&b.bottom>0&&b.top<innerHeight});return c[c.length-1]||null}function qitems(s){var all=[].slice.call(s.querySelectorAll(QSEL));return all.filter(function(n){if(/close|dismiss|back/i.test(n.getAttribute(\'aria-label\')||\'\'))return false;var p=n.parentElement;while(p&&p!==s){if(all.indexOf(p)>=0)return false;p=p.parentElement}var l=qml(n);return l.length&&l[0].length<=40})}function qsel(n){var a=function(k){return n.getAttribute(k)},ds=a(\'data-state\');return a(\'aria-checked\')===\'true\'||a(\'aria-selected\')===\'true\'||a(\'aria-pressed\')===\'true\'||ds===\'checked\'||ds===\'on\'||ds===\'active\'||!!n.querySelector(\'[data-state=checked],[aria-checked=true]\')}function qtitle(g,s){var e=g;for(var up=0;up<4&&e&&e!==s;up++){var p=e.previousElementSibling;while(p){var t=(p.innerText||\'\').trim();if(t&&t.length<=30&&t.indexOf(\'\\n\')<0&&!p.querySelector(QSEL)&&!p.matches(QSEL))return t;p=p.previousElementSibling}e=e.parentElement}return \'\'}function qread(d){var s=qsh(d);if(!s)return null;var it=qitems(s),tb=qmt(d),tt=tb?(tb.innerText||\'\'):\'\',groups=[],keys=[],mg={t:\'Model\',k:\'radio\',i:[]};it.forEach(function(n){var ls=qml(n),l=ls[0],item={l:l,s:ls.slice(1).join(\' \').slice(0,100),c:qsel(n)},role=n.getAttribute(\'role\')||\'\';if(QMR.test(ls.join(\' \'))){if(!mg.i.some(function(x){return x.l===l}))mg.i.push(item);return}var g=n.parentElement;while(g&&g!==s&&it.filter(function(x){return g.contains(x)}).length<2)g=g.parentElement;var ix=keys.indexOf(g);if(ix<0){keys.push(g);groups.push({t:qtitle(g,s)||\'Options\',k:/switch|checkbox/.test(role)?\'toggle\':\'radio\',i:[]});ix=groups.length-1}if(!groups[ix].i.some(function(x){return x.l===l}))groups[ix].i.push(item)});if(mg.i.length&&tt){var best=null;mg.i.forEach(function(x){var k=tt.indexOf(x.l);if(k>=0&&!/[0-9.]/.test(tt.charAt(k+x.l.length)||\'\')&&(!best||x.l.length>best.l.length))best=x});if(best)mg.i.forEach(function(x){x.c=(x===best)})}var out=[];if(mg.i.length)out.push(mg);groups.forEach(function(g){if(g.i.length)out.push(g)});return out}function qmopen(d,b){window.__qdrive=1;[].forEach.call(d.body.children,function(c){c.setAttribute(\'data-qkeep\',\'\')});d.documentElement.classList.add(\'__qh\');[\'pointerdown\',\'mousedown\',\'pointerup\',\'mouseup\'].forEach(function(t){var E=(t.indexOf(\'pointer\')===0&&window.PointerEvent)?PointerEvent:MouseEvent;b.dispatchEvent(new E(t,{bubbles:true,cancelable:true,button:0,pointerId:1,pointerType:\'mouse\',isPrimary:true}))});b.click()}function qmdone(d){setTimeout(function(){d.documentElement.classList.remove(\'__qh\');window.__qdrive=0},400)}function qmclose(d){if([].some.call(d.querySelectorAll(\'[data-vaul-drawer],[role=dialog],[role=menu],[role=listbox]\'),function(n){var b=n.getBoundingClientRect();return b.width>0&&b.height>0&&b.right>0&&b.left<innerWidth&&b.bottom>0&&b.top<innerHeight})){[d.activeElement||d.body,d.body,d].forEach(function(t){t.dispatchEvent(new KeyboardEvent(\'keydown\',{key:\'Escape\',code:\'Escape\',keyCode:27,bubbles:true}))})}};var b=qmt(d);if(!b)return \'none\';var i=0;function step(){if(i>=L.length){setTimeout(function(){try{if(!qsh(d))qmopen(d,qmt(d)||b)}catch(x){}setTimeout(function(){try{var r=qread(d);if(r&&r.length)QinLive.sheet(JSON.stringify(r))}catch(x){}qmclose(d);qmdone(d)},450)},250);return}if(!qsh(d))qmopen(d,qmt(d)||b);setTimeout(function(){var s=qsh(d);if(s){var it=qitems(s);for(var k=0;k<it.length;k++){if(qml(it[k])[0]===L[i]){it[k].click();break}}}i++;setTimeout(step,350)},450)}step();return \'applying\';})("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1, v4}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    goto :goto_f8

    .line 2400
    :cond_d6
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_f8

    .line 2401
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Couldn\'t switch to "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Llite/code/qin/MainActivity;->toast(Ljava/lang/String;)V

    .line 2402
    iget-object p1, p0, Llite/code/qin/MainActivity;->expect:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->clear()V

    .line 2404
    :cond_f8
    :goto_f8
    iget-object p1, p0, Llite/code/qin/MainActivity;->pickerHead:Landroid/widget/TextView;

    if-eqz p1, :cond_111

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Using: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0, v4}, Llite/code/qin/MainActivity;->currentSummary(Lorg/json/JSONArray;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :catch_111
    :cond_111
    return-void
.end method

.method private openEmbedded()V
    .registers 4

    .line 889
    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    if-nez v0, :cond_5

    return-void

    .line 890
    :cond_5
    new-instance v1, Llite/code/qin/MainActivity$$ExternalSyntheticLambda40;

    invoke-direct {v1, p0}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda40;-><init>(Llite/code/qin/MainActivity;)V

    const-string v2, "(function(){var out=[];[].forEach.call(document.querySelectorAll(\'iframe\'),function(f){var r=f.getBoundingClientRect();if(r.width<40||r.height<40)return;var s=f.src||\'\';if(!/^https?:/.test(s))return;var t=(f.title||f.getAttribute(\'aria-label\')||\'\').trim();if(!t){try{t=new URL(s).host}catch(x){t=s}}out.push({t:t.slice(0,60),u:s,y:Math.round(r.top)})});return JSON.stringify(out)})()"

    invoke-virtual {v0, v2, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method private openExternal(Landroid/net/Uri;)V
    .registers 4

    .line 2575
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 2576
    const-string p1, "android.intent.category.BROWSABLE"

    invoke-virtual {v0, p1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 2577
    invoke-virtual {p0, v0}, Llite/code/qin/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_f
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_f} :catch_10

    goto :goto_15

    .line 2579
    :catch_10
    const-string p1, "No app can open this link"

    invoke-direct {p0, p1}, Llite/code/qin/MainActivity;->toast(Ljava/lang/String;)V

    :goto_15
    return-void
.end method

.method private pageFileFor(Ljava/lang/String;)Ljava/io/File;
    .registers 9

    .line 1323
    const-string v0, ".html"

    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Llite/code/qin/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "pages"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1324
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_16

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 1326
    :cond_16
    :try_start_16
    const-string v2, "SHA-1"

    invoke-static {v2}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v2

    .line 1327
    invoke-static {p1}, Llite/code/qin/MainActivity;->pageKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v3, v4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v2

    .line 1328
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v4, 0x0

    :goto_30
    const/16 v5, 0xa

    if-ge v4, v5, :cond_4a

    .line 1329
    const-string v5, "%02x"

    aget-byte v6, v2, v4

    invoke-static {v6}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v5, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_30

    .line 1330
    :cond_4a
    new-instance v2, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_5e
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_5e} :catch_5f

    return-object v2

    .line 1332
    :catch_5f
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p1}, Llite/code/qin/MainActivity;->pageKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v2
.end method

.method private pageIndex()Lorg/json/JSONObject;
    .registers 5

    .line 1346
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    iget-object v1, p0, Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "pages"

    const-string v3, "{}"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_f} :catch_10

    return-object v0

    :catch_10
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    return-object v0
.end method

.method static pageKey(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    if-nez p0, :cond_5

    .line 1303
    const-string p0, ""

    return-object p0

    .line 1304
    :cond_5
    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    .line 1305
    invoke-virtual {p0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    const-string v1, "/"

    if-eqz v0, :cond_21

    invoke-virtual {p0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1c

    goto :goto_21

    :cond_1c
    invoke-virtual {p0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    goto :goto_22

    :cond_21
    :goto_21
    move-object v0, v1

    .line 1306
    :goto_22
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x1

    if-le v2, v3, :cond_39

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_39

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v3

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 1307
    :cond_39
    invoke-virtual {p0}, Landroid/net/Uri;->getQuery()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_57

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "?"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/net/Uri;->getQuery()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_57
    return-object v0
.end method

.method private pendingChoices()Lorg/json/JSONObject;
    .registers 5

    .line 2218
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    iget-object v1, p0, Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "pchoices"

    const-string v3, "{}"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_f} :catch_10

    return-object v0

    :catch_10
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    return-object v0
.end method

.method private pendingUrl()Ljava/lang/String;
    .registers 4

    .line 1421
    iget-object v0, p0, Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "last"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "pendingUrl"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private pickText()V
    .registers 8

    .line 948
    iget-object v0, p0, Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "t2"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 949
    sget-object v1, Llite/code/qin/MainActivity;->TEXT:[I

    array-length v1, v1

    new-array v1, v1, [Ljava/lang/String;

    move v3, v2

    .line 950
    :goto_f
    sget-object v4, Llite/code/qin/MainActivity;->TEXT:[I

    array-length v5, v4

    if-ge v2, v5, :cond_46

    .line 951
    aget v5, v4, v2

    if-nez v5, :cond_29

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Follow phone setting ("

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0}, Llite/code/qin/MainActivity;->systemTextZoom()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "%, recommended)"

    goto :goto_35

    :cond_29
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    aget v6, v4, v2

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "%"

    :goto_35
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v1, v2

    .line 952
    aget v4, v4, v2

    if-ne v4, v0, :cond_43

    move v3, v2

    :cond_43
    add-int/lit8 v2, v2, 0x1

    goto :goto_f

    .line 954
    :cond_46
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "Text size"

    .line 955
    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v2, Llite/code/qin/MainActivity$$ExternalSyntheticLambda7;

    invoke-direct {v2, p0}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda7;-><init>(Llite/code/qin/MainActivity;)V

    .line 956
    invoke-virtual {v0, v1, v3, v2}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 961
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private pickWidth()V
    .registers 6

    .line 926
    iget-object v0, p0, Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "w2"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    move v1, v2

    .line 927
    :goto_a
    sget-object v3, Llite/code/qin/MainActivity;->WIDTHS:[I

    array-length v4, v3

    if-ge v2, v4, :cond_17

    aget v3, v3, v2

    if-ne v3, v0, :cond_14

    move v1, v2

    :cond_14
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    .line 928
    :cond_17
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "Layout width"

    .line 929
    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    sget-object v2, Llite/code/qin/MainActivity;->WIDTH_LABELS:[Ljava/lang/String;

    new-instance v3, Llite/code/qin/MainActivity$$ExternalSyntheticLambda12;

    invoke-direct {v3, p0}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda12;-><init>(Llite/code/qin/MainActivity;)V

    .line 930
    invoke-virtual {v0, v2, v1, v3}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 935
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private poll()V
    .registers 4

    .line 2082
    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_18

    invoke-virtual {p0}, Llite/code/qin/MainActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_18

    .line 2083
    :cond_b
    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v1, Llite/code/qin/MainActivity$$ExternalSyntheticLambda46;

    invoke-direct {v1, p0}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda46;-><init>(Llite/code/qin/MainActivity;)V

    const-string v2, "(function(){var d=document;if(/^(Just a moment|Attention Required|One more step)/.test(d.title)||window._cf_chl_opt)return \'blocked\';if(/\\/(login|signup|magic-link|onboarding)/.test(location.pathname))return \'blocked\';if(d.readyState===\'loading\')return \'wait\';var e=[].slice.call(d.querySelectorAll(\'textarea,[contenteditable=\"true\"]\')).filter(function(x){return x.offsetParent!==null});var m=d.querySelector(\'main\');if(!m&&!e.length)return \'wait\';m=m||d.body;return \'ready:\'+m.getElementsByTagName(\'*\').length+\':\'+(e.length?1:0);})()"

    invoke-virtual {v0, v2, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void

    :cond_18
    :goto_18
    const/4 v0, 0x0

    .line 2082
    iput-boolean v0, p0, Llite/code/qin/MainActivity;->polling:Z

    return-void
.end method

.method private readPage(Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    .line 1925
    invoke-direct {p0, p1}, Llite/code/qin/MainActivity;->pageFileFor(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    .line 1926
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_46

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/32 v4, 0x3d0900

    cmp-long v0, v2, v4

    if-lez v0, :cond_17

    goto :goto_46

    .line 1927
    :cond_17
    :try_start_17
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_1c} :catch_46

    .line 1928
    :try_start_1c
    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v2

    long-to-int p1, v2

    new-array v2, p1, [B

    const/4 v3, 0x0

    move v4, v3

    :goto_25
    if-ge v4, p1, :cond_31

    sub-int v5, p1, v4

    .line 1930
    invoke-virtual {v0, v2, v4, v5}, Ljava/io/FileInputStream;->read([BII)I

    move-result v5

    if-lez v5, :cond_31

    add-int/2addr v4, v5

    goto :goto_25

    .line 1931
    :cond_31
    new-instance p1, Ljava/lang/String;

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p1, v2, v3, v4, v5}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V
    :try_end_38
    .catchall {:try_start_1c .. :try_end_38} :catchall_3c

    .line 1932
    :try_start_38
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_3b
    .catch Ljava/lang/Exception; {:try_start_38 .. :try_end_3b} :catch_46

    return-object p1

    :catchall_3c
    move-exception p1

    .line 1927
    :try_start_3d
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_40
    .catchall {:try_start_3d .. :try_end_40} :catchall_41

    goto :goto_45

    :catchall_41
    move-exception v0

    :try_start_42
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_45
    throw p1
    :try_end_46
    .catch Ljava/lang/Exception; {:try_start_42 .. :try_end_46} :catch_46

    :catch_46
    :cond_46
    :goto_46
    return-object v1
.end method

.method private static readyCount(Ljava/lang/String;)I
    .registers 4

    const/4 v0, 0x0

    .line 1506
    const-string v1, ""

    if-nez p0, :cond_6

    goto :goto_c

    :cond_6
    :try_start_6
    const-string v2, "\""

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    .line 1507
    :goto_c
    const-string p0, "ready"

    invoke-virtual {v1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_15

    return v0

    .line 1508
    :cond_15
    const-string p0, ":"

    invoke-virtual {v1, p0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x1

    aget-object p0, p0, v1

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_22
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_22} :catch_23

    return p0

    :catch_23
    return v0
.end method

.method private registerNetwork()V
    .registers 4

    .line 1515
    const-class v0, Landroid/net/ConnectivityManager;

    invoke-virtual {p0, v0}, Llite/code/qin/MainActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 1516
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v1

    if-eqz v1, :cond_1c

    const/16 v2, 0xc

    .line 1517
    invoke-virtual {v1, v2}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v1

    if-eqz v1, :cond_1c

    const/4 v1, 0x1

    goto :goto_1d

    :cond_1c
    const/4 v1, 0x0

    :goto_1d
    iput-boolean v1, p0, Llite/code/qin/MainActivity;->online:Z

    .line 1518
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Llite/code/qin/MainActivity;->onlineSince:J

    .line 1519
    new-instance v1, Llite/code/qin/MainActivity$3;

    invoke-direct {v1, p0, v0}, Llite/code/qin/MainActivity$3;-><init>(Llite/code/qin/MainActivity;Landroid/net/ConnectivityManager;)V

    iput-object v1, p0, Llite/code/qin/MainActivity;->netCb:Landroid/net/ConnectivityManager$NetworkCallback;

    .line 1536
    :try_start_2c
    invoke-virtual {v0, v1}, Landroid/net/ConnectivityManager;->registerDefaultNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V
    :try_end_2f
    .catch Ljava/lang/Exception; {:try_start_2c .. :try_end_2f} :catch_30

    goto :goto_33

    :catch_30
    const/4 v0, 0x0

    .line 1538
    iput-object v0, p0, Llite/code/qin/MainActivity;->netCb:Landroid/net/ConnectivityManager$NetworkCallback;

    :goto_33
    return-void
.end method

.method private reloadLive()V
    .registers 4

    .line 1558
    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    if-nez v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x0

    .line 1559
    iput-boolean v0, p0, Llite/code/qin/MainActivity;->liveFailed:Z

    .line 1560
    iget-object v0, p0, Llite/code/qin/MainActivity;->errorView:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1561
    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2a

    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Llite/code/qin/MainActivity;->saveable(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2a

    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v0

    goto :goto_33

    :cond_2a
    iget-object v0, p0, Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "last"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_33
    if-nez v0, :cond_37

    .line 1562
    const-string v0, "https://claude.ai/code"

    .line 1563
    :cond_37
    invoke-direct {p0, v0}, Llite/code/qin/MainActivity;->showShell(Ljava/lang/String;)Z

    .line 1564
    iget-object v1, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v1, v0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 1565
    invoke-direct {p0}, Llite/code/qin/MainActivity;->updatePill()V

    .line 1566
    invoke-direct {p0}, Llite/code/qin/MainActivity;->startPolling()V

    return-void
.end method

.method private replyTick(I)V
    .registers 4

    .line 203
    iget-boolean v0, p0, Llite/code/qin/MainActivity;->watching:Z

    if-eqz v0, :cond_17

    iget v0, p0, Llite/code/qin/MainActivity;->watchGen:I

    if-ne p1, v0, :cond_17

    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    if-nez v0, :cond_d

    goto :goto_17

    .line 204
    :cond_d
    new-instance v1, Llite/code/qin/MainActivity$$ExternalSyntheticLambda19;

    invoke-direct {v1, p0, p1}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda19;-><init>(Llite/code/qin/MainActivity;I)V

    const-string p1, "(function(){var m=document.querySelector(\'main\')||document.body;return m?m.textContent.length:0})()"

    invoke-virtual {v0, p1, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    :cond_17
    :goto_17
    return-void
.end method

.method private resetSiteData()V
    .registers 4

    .line 1008
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "Clear cookies, cache and site storage? You\'ll need to log in again."

    .line 1009
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Llite/code/qin/MainActivity$$ExternalSyntheticLambda14;

    invoke-direct {v1, p0}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda14;-><init>(Llite/code/qin/MainActivity;)V

    .line 1010
    const-string v2, "Reset"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Cancel"

    const/4 v2, 0x0

    .line 1020
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1021
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method static samePage(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 2

    if-eqz p0, :cond_14

    if-eqz p1, :cond_14

    .line 1312
    invoke-static {p0}, Llite/code/qin/MainActivity;->pageKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1}, Llite/code/qin/MainActivity;->pageKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_14

    const/4 p0, 0x1

    goto :goto_15

    :cond_14
    const/4 p0, 0x0

    :goto_15
    return p0
.end method

.method private savePage()V
    .registers 2

    const/4 v0, 0x0

    .line 1880
    invoke-direct {p0, v0}, Llite/code/qin/MainActivity;->savePage(Z)V

    return-void
.end method

.method private savePage(Z)V
    .registers 5

    .line 1883
    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_33

    iget-object v1, p0, Llite/code/qin/MainActivity;->shell:Landroid/webkit/WebView;

    if-nez v1, :cond_33

    iget-boolean v1, p0, Llite/code/qin/MainActivity;->liveFailed:Z

    if-eqz v1, :cond_d

    goto :goto_33

    .line 1884
    :cond_d
    invoke-virtual {v0}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v0

    .line 1885
    invoke-static {v0}, Llite/code/qin/MainActivity;->saveable(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_18

    return-void

    .line 1886
    :cond_18
    iget-object v1, p0, Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "last"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1887
    iget-object v1, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v2, Llite/code/qin/MainActivity$$ExternalSyntheticLambda59;

    invoke-direct {v2, p0, v0, p1}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda59;-><init>(Llite/code/qin/MainActivity;Ljava/lang/String;Z)V

    const-string p1, "(function(){var m=document.querySelector(\'main\')||document.body;return m?m.textContent.length:0})()"

    invoke-virtual {v1, p1, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    :cond_33
    :goto_33
    return-void
.end method

.method static saveable(Ljava/lang/String;)Z
    .registers 3

    const/4 v0, 0x0

    if-eqz p0, :cond_27

    .line 1317
    const-string v1, "https://claude.ai/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_14

    const-string v1, "https://claude.com/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_14

    goto :goto_27

    .line 1318
    :cond_14
    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_26

    .line 1319
    const-string v1, "^/(login|signup|logout|magic-link|onboarding|cdn-cgi|oauth|invite).*"

    invoke-virtual {p0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_27

    :cond_26
    const/4 v0, 0x1

    :cond_27
    :goto_27
    return v0
.end method

.method private savedLen(Ljava/lang/String;)I
    .registers 3

    .line 1354
    invoke-direct {p0}, Llite/code/qin/MainActivity;->pageIndex()Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {p1}, Llite/code/qin/MainActivity;->pageKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-nez p1, :cond_10

    const/4 p1, 0x0

    goto :goto_16

    .line 1355
    :cond_10
    const-string v0, "n"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    :goto_16
    return p1
.end method

.method private setLift(I)V
    .registers 4

    .line 1124
    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_9

    neg-int v1, p1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setTranslationY(F)V

    .line 1125
    :cond_9
    iget-object v0, p0, Llite/code/qin/MainActivity;->shell:Landroid/webkit/WebView;

    if-eqz v0, :cond_12

    neg-int p1, p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/webkit/WebView;->setTranslationY(F)V

    :cond_12
    return-void
.end method

.method private setOnline(Z)V
    .registers 6

    .line 1434
    iget-boolean v0, p0, Llite/code/qin/MainActivity;->online:Z

    if-eqz p1, :cond_c

    if-nez v0, :cond_c

    .line 1435
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Llite/code/qin/MainActivity;->onlineSince:J

    .line 1436
    :cond_c
    iput-boolean p1, p0, Llite/code/qin/MainActivity;->online:Z

    .line 1439
    iget-object v1, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    if-eqz v1, :cond_29

    .line 1440
    invoke-virtual {v1, p1}, Landroid/webkit/WebView;->setNetworkAvailable(Z)V

    .line 1441
    iget-object v1, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "window.__qOnline="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 1443
    :cond_29
    invoke-direct {p0}, Llite/code/qin/MainActivity;->updatePill()V

    if-eqz v0, :cond_33

    if-nez p1, :cond_33

    .line 1444
    invoke-direct {p0}, Llite/code/qin/MainActivity;->freezePage()V

    :cond_33
    if-eqz p1, :cond_3c

    .line 1446
    iget-boolean v0, p0, Llite/code/qin/MainActivity;->liveFailed:Z

    if-eqz v0, :cond_3c

    invoke-direct {p0}, Llite/code/qin/MainActivity;->reloadLive()V

    :cond_3c
    if-eqz p1, :cond_45

    .line 1447
    iget-object p1, p0, Llite/code/qin/MainActivity;->pending:Ljava/lang/String;

    if-eqz p1, :cond_45

    invoke-direct {p0}, Llite/code/qin/MainActivity;->startPolling()V

    :cond_45
    return-void
.end method

.method private setPending(Ljava/lang/String;)V
    .registers 3

    const/4 v0, 0x0

    .line 1408
    invoke-direct {p0, p1, v0}, Llite/code/qin/MainActivity;->setPending(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private setPending(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 1411
    iput-object p1, p0, Llite/code/qin/MainActivity;->pending:Ljava/lang/String;

    .line 1412
    const-string v0, "pending"

    const-string v1, "pendingUrl"

    if-nez p1, :cond_1a

    iget-object p1, p0, Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_34

    .line 1414
    :cond_1a
    iget-object v2, p0, Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    if-eqz p2, :cond_31

    .line 1415
    iget-object v0, p0, Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_31

    invoke-interface {p1, v1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 1416
    :cond_31
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :goto_34
    return-void
.end method

.method private setSoftDraw(Z)V
    .registers 4

    .line 1276
    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_f

    iget-boolean v1, p0, Llite/code/qin/MainActivity;->softNow:Z

    if-ne p1, v1, :cond_9

    goto :goto_f

    .line 1277
    :cond_9
    iput-boolean p1, p0, Llite/code/qin/MainActivity;->softNow:Z

    const/4 v1, 0x0

    .line 1279
    invoke-virtual {v0, p1, v1}, Landroid/webkit/WebView;->setLayerType(ILandroid/graphics/Paint;)V

    :cond_f
    :goto_f
    return-void
.end method

.method private showAbout()V
    .registers 4

    .line 1025
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "Code 1.45"

    .line 1026
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "WebView: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1027
    invoke-direct {p0}, Llite/code/qin/MainActivity;->webViewInfo()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n\nUser agent:\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    .line 1028
    invoke-virtual {v2}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v2

    invoke-virtual {v2}, Landroid/webkit/WebSettings;->getUserAgentString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1027
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "OK"

    const/4 v2, 0x0

    .line 1029
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1030
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private showGenericSheet(Ljava/lang/String;Ljava/lang/String;)V
    .registers 26

    move-object/from16 v7, p0

    .line 2440
    :try_start_2
    new-instance v0, Lorg/json/JSONArray;

    move-object/from16 v1, p2

    invoke-direct {v0, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_9} :catch_a

    goto :goto_f

    :catch_a
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    :goto_f
    move-object v8, v0

    .line 2441
    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-nez v0, :cond_1c

    .line 2442
    const-string v0, "Couldn\'t read this menu. Try again in a moment."

    invoke-direct {v7, v0}, Llite/code/qin/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 2445
    :cond_1c
    new-instance v9, Landroid/widget/ScrollView;

    invoke-direct {v9, v7}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 2446
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v11, 0x1

    .line 2447
    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v12, 0x8

    .line 2448
    invoke-direct {v7, v12}, Llite/code/qin/MainActivity;->dp(I)I

    move-result v0

    const/4 v13, 0x4

    invoke-direct {v7, v13}, Llite/code/qin/MainActivity;->dp(I)I

    move-result v1

    const/4 v14, 0x0

    invoke-virtual {v10, v14, v0, v14, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2449
    invoke-virtual {v9, v10}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    move v15, v14

    .line 2450
    :goto_3d
    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v0

    const/4 v1, 0x0

    if-ge v15, v0, :cond_1e6

    .line 2451
    invoke-virtual {v8, v15}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_4b

    goto :goto_51

    .line 2452
    :cond_4b
    const-string v1, "i"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    :goto_51
    move-object v6, v1

    if-eqz v6, :cond_1dc

    .line 2453
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-nez v1, :cond_5c

    goto/16 :goto_1dc

    .line 2454
    :cond_5c
    const-string v1, "k"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "toggle"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v16

    .line 2455
    const-string v1, "t"

    const-string v2, "Options"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2456
    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v1

    const/16 v5, 0x10

    const v4, -0x2688a9

    const/16 v3, 0x14

    if-gt v1, v11, :cond_83

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_be

    .line 2457
    :cond_83
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2458
    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v0, 0x41400000    # 12.0f

    .line 2459
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextSize(F)V

    const v0, 0x3d75c28f    # 0.06f

    .line 2460
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 2461
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2462
    invoke-direct {v7, v3}, Llite/code/qin/MainActivity;->dp(I)I

    move-result v0

    invoke-virtual {v10}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-nez v2, :cond_ab

    move v2, v13

    goto :goto_ac

    :cond_ab
    move v2, v5

    :goto_ac
    invoke-direct {v7, v2}, Llite/code/qin/MainActivity;->dp(I)I

    move-result v2

    invoke-direct {v7, v3}, Llite/code/qin/MainActivity;->dp(I)I

    move-result v12

    invoke-direct {v7, v13}, Llite/code/qin/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {v1, v0, v2, v12, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2463
    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2465
    :cond_be
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    move v4, v14

    .line 2466
    :goto_c4
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge v4, v0, :cond_1dc

    .line 2467
    invoke-virtual {v6, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_de

    move/from16 v20, v3

    move/from16 v17, v4

    move/from16 v18, v5

    move-object/from16 v22, v6

    move v13, v14

    const v21, -0x2688a9

    goto/16 :goto_1cf

    .line 2469
    :cond_de
    const-string v1, "l"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 2470
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2471
    invoke-virtual {v1, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2472
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v5, 0xe

    .line 2473
    invoke-direct {v7, v5}, Llite/code/qin/MainActivity;->dp(I)I

    move-result v5

    const/4 v13, 0x6

    invoke-direct {v7, v13}, Llite/code/qin/MainActivity;->dp(I)I

    move-result v14

    invoke-direct {v7, v3}, Llite/code/qin/MainActivity;->dp(I)I

    move-result v11

    invoke-direct {v7, v13}, Llite/code/qin/MainActivity;->dp(I)I

    move-result v13

    invoke-virtual {v1, v5, v14, v11, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/16 v5, 0x30

    .line 2474
    invoke-direct {v7, v5}, Llite/code/qin/MainActivity;->dp(I)I

    move-result v5

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 2475
    new-instance v5, Landroid/util/TypedValue;

    invoke-direct {v5}, Landroid/util/TypedValue;-><init>()V

    .line 2476
    invoke-virtual/range {p0 .. p0}, Llite/code/qin/MainActivity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v11

    const v13, 0x101030e

    const/4 v14, 0x1

    invoke-virtual {v11, v13, v5, v14}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 2477
    iget v5, v5, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 2478
    invoke-virtual {v1, v14}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    if-eqz v16, :cond_12e

    .line 2480
    new-instance v5, Landroid/widget/CheckBox;

    invoke-direct {v5, v7}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    goto :goto_133

    :cond_12e
    new-instance v5, Landroid/widget/RadioButton;

    invoke-direct {v5, v7}, Landroid/widget/RadioButton;-><init>(Landroid/content/Context;)V

    .line 2481
    :goto_133
    const-string v11, "c"

    invoke-virtual {v0, v11}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v11

    invoke-virtual {v5, v11}, Landroid/widget/CompoundButton;->setChecked(Z)V

    const/4 v11, 0x0

    .line 2482
    invoke-virtual {v5, v11}, Landroid/widget/CompoundButton;->setClickable(Z)V

    .line 2483
    invoke-virtual {v5, v11}, Landroid/widget/CompoundButton;->setFocusable(Z)V

    const v13, -0x2688a9

    .line 2484
    invoke-static {v13}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v14

    invoke-virtual {v5, v14}, Landroid/widget/CompoundButton;->setButtonTintList(Landroid/content/res/ColorStateList;)V

    .line 2485
    invoke-interface {v12, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2486
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2487
    new-instance v14, Landroid/widget/LinearLayout;

    invoke-direct {v14, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v13, 0x1

    .line 2488
    invoke-virtual {v14, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v13, 0x8

    .line 2489
    invoke-direct {v7, v13}, Llite/code/qin/MainActivity;->dp(I)I

    move-result v3

    invoke-virtual {v14, v3, v11, v11, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2490
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2491
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v11, 0x41800000    # 16.0f

    .line 2492
    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2493
    invoke-direct/range {p0 .. p0}, Llite/code/qin/MainActivity;->fg()I

    move-result v11

    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2494
    invoke-virtual {v14, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2495
    const-string v3, "s"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2496
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_19f

    .line 2497
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2498
    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v0, 0x41500000    # 13.0f

    .line 2499
    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2500
    invoke-direct/range {p0 .. p0}, Llite/code/qin/MainActivity;->muted()I

    move-result v0

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2501
    invoke-virtual {v14, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2503
    :cond_19f
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v13, 0x0

    invoke-direct {v0, v13, v3, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2504
    new-instance v11, Llite/code/qin/MainActivity$$ExternalSyntheticLambda58;

    move-object v0, v11

    move-object v14, v1

    move-object/from16 v1, p0

    move-object/from16 v19, v2

    move/from16 v2, v16

    const/16 v20, 0x14

    move-object v3, v5

    move/from16 v17, v4

    const v21, -0x2688a9

    move-object v4, v12

    const/16 v18, 0x10

    move-object/from16 v5, p1

    move-object/from16 v22, v6

    move-object/from16 v6, v19

    invoke-direct/range {v0 .. v6}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda58;-><init>(Llite/code/qin/MainActivity;ZLandroid/widget/CompoundButton;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v14, v11}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2513
    invoke-virtual {v10, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :goto_1cf
    add-int/lit8 v4, v17, 0x1

    move v14, v13

    move/from16 v5, v18

    move/from16 v3, v20

    move-object/from16 v6, v22

    const/4 v11, 0x1

    const/4 v13, 0x4

    goto/16 :goto_c4

    :cond_1dc
    :goto_1dc
    move v13, v14

    add-int/lit8 v15, v15, 0x1

    move v14, v13

    const/4 v11, 0x1

    const/16 v12, 0x8

    const/4 v13, 0x4

    goto/16 :goto_3d

    .line 2516
    :cond_1e6
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, v7}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v9}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v2, "Done"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private showGoTo()V
    .registers 8

    .line 915
    const-string v0, "Artifacts"

    const-string v1, "Settings"

    const-string v2, "Claude Code"

    const-string v3, "Chats"

    const-string v4, "Projects"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 916
    const-string v1, "https://claude.ai/artifacts"

    const-string v2, "https://claude.ai/settings"

    const-string v3, "https://claude.ai/code"

    const-string v4, "https://claude.ai/recents"

    const-string v5, "https://claude.ai/projects"

    filled-new-array {v3, v4, v5, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x5

    .line 918
    new-array v3, v2, [Ljava/lang/CharSequence;

    const/4 v4, 0x0

    :goto_20
    if-ge v4, v2, :cond_4c

    .line 920
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v6, v0, v4

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v6, p0, Llite/code/qin/MainActivity;->online:Z

    if-nez v6, :cond_3e

    aget-object v6, v1, v4

    invoke-direct {p0, v6}, Llite/code/qin/MainActivity;->hasPage(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_3b

    const-string v6, "  \u00b7 saved"

    goto :goto_40

    :cond_3b
    const-string v6, "  \u00b7 not saved"

    goto :goto_40

    :cond_3e
    const-string v6, ""

    :goto_40
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_20

    .line 922
    :cond_4c
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "Go to"

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v2, Llite/code/qin/MainActivity$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0, v1}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda5;-><init>(Llite/code/qin/MainActivity;[Ljava/lang/String;)V

    invoke-virtual {v0, v3, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private showMenu()V
    .registers 7

    .line 776
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 777
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 778
    new-instance v2, Llite/code/qin/MainActivity$$ExternalSyntheticLambda22;

    invoke-direct {v2, v0, v1}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda22;-><init>(Ljava/util/List;Ljava/util/List;)V

    .line 779
    new-instance v3, Llite/code/qin/MainActivity$$ExternalSyntheticLambda31;

    invoke-direct {v3, p0}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda31;-><init>(Llite/code/qin/MainActivity;)V

    const-string v4, "Go to\u2026"

    invoke-interface {v2, v4, v3}, Ljava/util/function/BiConsumer;->accept(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 780
    new-instance v3, Llite/code/qin/MainActivity$$ExternalSyntheticLambda32;

    invoke-direct {v3, p0}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda32;-><init>(Llite/code/qin/MainActivity;)V

    const-string v4, "Reload"

    invoke-interface {v2, v4, v3}, Ljava/util/function/BiConsumer;->accept(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 781
    new-instance v3, Llite/code/qin/MainActivity$$ExternalSyntheticLambda33;

    invoke-direct {v3, p0}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda33;-><init>(Llite/code/qin/MainActivity;)V

    const-string v4, "Open embedded window\u2026"

    invoke-interface {v2, v4, v3}, Ljava/util/function/BiConsumer;->accept(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 782
    new-instance v3, Llite/code/qin/MainActivity$$ExternalSyntheticLambda34;

    invoke-direct {v3, p0}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda34;-><init>(Llite/code/qin/MainActivity;)V

    const-string v4, "Copy page layout (send to Claude to fix a page)"

    invoke-interface {v2, v4, v3}, Ljava/util/function/BiConsumer;->accept(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 783
    new-instance v3, Llite/code/qin/MainActivity$$ExternalSyntheticLambda35;

    invoke-direct {v3, p0}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda35;-><init>(Llite/code/qin/MainActivity;)V

    const-string v4, "Text size\u2026"

    invoke-interface {v2, v4, v3}, Ljava/util/function/BiConsumer;->accept(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 784
    new-instance v3, Llite/code/qin/MainActivity$$ExternalSyntheticLambda36;

    invoke-direct {v3, p0}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda36;-><init>(Llite/code/qin/MainActivity;)V

    const-string v4, "Layout width\u2026"

    invoke-interface {v2, v4, v3}, Ljava/util/function/BiConsumer;->accept(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 785
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "layout"

    const/4 v5, 0x1

    invoke-direct {p0, v4, v5}, Llite/code/qin/MainActivity;->check(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "Fix page layouts for small screen"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Llite/code/qin/MainActivity$$ExternalSyntheticLambda37;

    invoke-direct {v4, p0}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda37;-><init>(Llite/code/qin/MainActivity;)V

    invoke-interface {v2, v3, v4}, Ljava/util/function/BiConsumer;->accept(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 786
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "fast3"

    invoke-direct {p0, v4, v5}, Llite/code/qin/MainActivity;->check(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "Smooth mode (no blur, lighter drawing)"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Llite/code/qin/MainActivity$$ExternalSyntheticLambda38;

    invoke-direct {v4, p0}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda38;-><init>(Llite/code/qin/MainActivity;)V

    invoke-interface {v2, v3, v4}, Ljava/util/function/BiConsumer;->accept(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 787
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "keep"

    invoke-direct {p0, v4, v5}, Llite/code/qin/MainActivity;->check(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "Keep loaded in background"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Llite/code/qin/MainActivity$$ExternalSyntheticLambda39;

    invoke-direct {v4, p0}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda39;-><init>(Llite/code/qin/MainActivity;)V

    invoke-interface {v2, v3, v4}, Ljava/util/function/BiConsumer;->accept(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 788
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "block"

    invoke-direct {p0, v4, v5}, Llite/code/qin/MainActivity;->check(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "Block trackers (faster)"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Llite/code/qin/MainActivity$$ExternalSyntheticLambda23;

    invoke-direct {v4, p0}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda23;-><init>(Llite/code/qin/MainActivity;)V

    invoke-interface {v2, v3, v4}, Ljava/util/function/BiConsumer;->accept(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 793
    iget-object v3, p0, Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "pan"

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_d5

    const-string v3, "lift page above keyboard (current)"

    goto :goto_d7

    :cond_d5
    const-string v3, "shrink page (current)"

    :goto_d7
    const-string v4, "Keyboard: "

    invoke-virtual {v4, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Llite/code/qin/MainActivity$$ExternalSyntheticLambda24;

    invoke-direct {v4, p0}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda24;-><init>(Llite/code/qin/MainActivity;)V

    invoke-interface {v2, v3, v4}, Ljava/util/function/BiConsumer;->accept(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 798
    new-instance v3, Llite/code/qin/MainActivity$$ExternalSyntheticLambda25;

    invoke-direct {v3, p0}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda25;-><init>(Llite/code/qin/MainActivity;)V

    const-string v4, "Open in browser"

    invoke-interface {v2, v4, v3}, Ljava/util/function/BiConsumer;->accept(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 799
    new-instance v3, Llite/code/qin/MainActivity$$ExternalSyntheticLambda26;

    invoke-direct {v3, p0}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda26;-><init>(Llite/code/qin/MainActivity;)V

    const-string v4, "Free memory"

    invoke-interface {v2, v4, v3}, Ljava/util/function/BiConsumer;->accept(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 800
    new-instance v3, Llite/code/qin/MainActivity$$ExternalSyntheticLambda27;

    invoke-direct {v3, p0}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda27;-><init>(Llite/code/qin/MainActivity;)V

    const-string v4, "Reset site data (fixes stuck verification)"

    invoke-interface {v2, v4, v3}, Ljava/util/function/BiConsumer;->accept(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 801
    new-instance v3, Llite/code/qin/MainActivity$$ExternalSyntheticLambda28;

    invoke-direct {v3, p0}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda28;-><init>(Llite/code/qin/MainActivity;)V

    const-string v4, "About / WebView version"

    invoke-interface {v2, v4, v3}, Ljava/util/function/BiConsumer;->accept(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 802
    new-instance v3, Llite/code/qin/MainActivity$$ExternalSyntheticLambda29;

    invoke-direct {v3, p0}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda29;-><init>(Llite/code/qin/MainActivity;)V

    const-string v4, "Quit"

    invoke-interface {v2, v4, v3}, Ljava/util/function/BiConsumer;->accept(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 803
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/String;

    .line 804
    invoke-interface {v0, v3}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/CharSequence;

    new-instance v3, Llite/code/qin/MainActivity$$ExternalSyntheticLambda30;

    invoke-direct {v3, v1}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda30;-><init>(Ljava/util/List;)V

    invoke-virtual {v2, v0, v3}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 805
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private showModelPicker()V
    .registers 29

    move-object/from16 v8, p0

    .line 2229
    iget-object v0, v8, Llite/code/qin/MainActivity;->pickerDlg:Landroid/app/AlertDialog;

    if-eqz v0, :cond_d

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_d

    return-void

    .line 2231
    :cond_d
    :try_start_d
    new-instance v0, Lorg/json/JSONArray;

    iget-object v1, v8, Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "sheet"

    const-string v3, "[]"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_1c} :catch_1d

    goto :goto_22

    .line 2232
    :catch_1d
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    :goto_22
    move-object v9, v0

    .line 2233
    iget-object v0, v8, Llite/code/qin/MainActivity;->shell:Landroid/webkit/WebView;

    const/4 v10, 0x1

    const/4 v11, 0x0

    if-nez v0, :cond_2f

    iget-object v0, v8, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_2f

    move v12, v10

    goto :goto_30

    :cond_2f
    move v12, v11

    .line 2234
    :goto_30
    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v0

    const-string v13, "(function(){var d=document;function qmt(d){var best=null;[].forEach.call(d.querySelectorAll(\'button,[role=combobox],[aria-haspopup]\'),function(b){var t=(b.innerText||b.getAttribute(\'aria-label\')||\'\');if(/\\b(opus|sonnet|haiku|fable)\\b/i.test(t)&&t.length<80&&b.offsetParent!==null){if(!best||b.hasAttribute(\'aria-haspopup\'))best=b}});return best}function qmi(d){return [].slice.call(d.querySelectorAll(\'[role=option],[role=menuitemradio],[role=menuitem],[role=radio],[data-vaul-drawer] button,[role=dialog] button,[role=listbox]>*\'))}function qml(n){return (n.innerText||\'\').trim().split(\'\\n\').map(function(x){return x.trim()}).filter(Boolean)}function qmo(d){var out=[],seen={},tb=qmt(d),tt=tb?(tb.innerText||\'\'):\'\';qmi(d).forEach(function(n){var ls=qml(n);if(!ls.length)return;var l=ls[0];if(!/\\b(opus|sonnet|haiku|fable)\\b/i.test(ls.join(\' \'))||seen[l]||l.length>60)return;seen[l]=1;var c=n.getAttribute(\'aria-checked\')===\'true\'||n.getAttribute(\'aria-selected\')===\'true\'||n.getAttribute(\'data-state\')===\'checked\'||(tt&&tt.indexOf(l)>=0);out.push({l:l,s:ls.slice(1).join(\' \').slice(0,120),c:!!c})});return out}var QSEL=\'button,[role=option],[role=menuitemradio],[role=menuitemcheckbox],[role=menuitem],[role=radio],[role=switch],[role=tab],[role=checkbox]\';var QMR=/\\b(opus|sonnet|haiku|fable)\\b/i;function qsh(d){var c=[].filter.call(d.querySelectorAll(\'[data-vaul-drawer],[role=dialog],[role=menu],[role=listbox],[data-radix-popper-content-wrapper]\'),function(n){var b=n.getBoundingClientRect();return b.width>0&&b.height>0&&b.right>0&&b.left<innerWidth&&b.bottom>0&&b.top<innerHeight});return c[c.length-1]||null}function qitems(s){var all=[].slice.call(s.querySelectorAll(QSEL));return all.filter(function(n){if(/close|dismiss|back/i.test(n.getAttribute(\'aria-label\')||\'\'))return false;var p=n.parentElement;while(p&&p!==s){if(all.indexOf(p)>=0)return false;p=p.parentElement}var l=qml(n);return l.length&&l[0].length<=40})}function qsel(n){var a=function(k){return n.getAttribute(k)},ds=a(\'data-state\');return a(\'aria-checked\')===\'true\'||a(\'aria-selected\')===\'true\'||a(\'aria-pressed\')===\'true\'||ds===\'checked\'||ds===\'on\'||ds===\'active\'||!!n.querySelector(\'[data-state=checked],[aria-checked=true]\')}function qtitle(g,s){var e=g;for(var up=0;up<4&&e&&e!==s;up++){var p=e.previousElementSibling;while(p){var t=(p.innerText||\'\').trim();if(t&&t.length<=30&&t.indexOf(\'\\n\')<0&&!p.querySelector(QSEL)&&!p.matches(QSEL))return t;p=p.previousElementSibling}e=e.parentElement}return \'\'}function qread(d){var s=qsh(d);if(!s)return null;var it=qitems(s),tb=qmt(d),tt=tb?(tb.innerText||\'\'):\'\',groups=[],keys=[],mg={t:\'Model\',k:\'radio\',i:[]};it.forEach(function(n){var ls=qml(n),l=ls[0],item={l:l,s:ls.slice(1).join(\' \').slice(0,100),c:qsel(n)},role=n.getAttribute(\'role\')||\'\';if(QMR.test(ls.join(\' \'))){if(!mg.i.some(function(x){return x.l===l}))mg.i.push(item);return}var g=n.parentElement;while(g&&g!==s&&it.filter(function(x){return g.contains(x)}).length<2)g=g.parentElement;var ix=keys.indexOf(g);if(ix<0){keys.push(g);groups.push({t:qtitle(g,s)||\'Options\',k:/switch|checkbox/.test(role)?\'toggle\':\'radio\',i:[]});ix=groups.length-1}if(!groups[ix].i.some(function(x){return x.l===l}))groups[ix].i.push(item)});if(mg.i.length&&tt){var best=null;mg.i.forEach(function(x){var k=tt.indexOf(x.l);if(k>=0&&!/[0-9.]/.test(tt.charAt(k+x.l.length)||\'\')&&(!best||x.l.length>best.l.length))best=x});if(best)mg.i.forEach(function(x){x.c=(x===best)})}var out=[];if(mg.i.length)out.push(mg);groups.forEach(function(g){if(g.i.length)out.push(g)});return out}function qmopen(d,b){window.__qdrive=1;[].forEach.call(d.body.children,function(c){c.setAttribute(\'data-qkeep\',\'\')});d.documentElement.classList.add(\'__qh\');[\'pointerdown\',\'mousedown\',\'pointerup\',\'mouseup\'].forEach(function(t){var E=(t.indexOf(\'pointer\')===0&&window.PointerEvent)?PointerEvent:MouseEvent;b.dispatchEvent(new E(t,{bubbles:true,cancelable:true,button:0,pointerId:1,pointerType:\'mouse\',isPrimary:true}))});b.click()}function qmdone(d){setTimeout(function(){d.documentElement.classList.remove(\'__qh\');window.__qdrive=0},400)}function qmclose(d){if([].some.call(d.querySelectorAll(\'[data-vaul-drawer],[role=dialog],[role=menu],[role=listbox]\'),function(n){var b=n.getBoundingClientRect();return b.width>0&&b.height>0&&b.right>0&&b.left<innerWidth&&b.bottom>0&&b.top<innerHeight})){[d.activeElement||d.body,d.body,d].forEach(function(t){t.dispatchEvent(new KeyboardEvent(\'keydown\',{key:\'Escape\',code:\'Escape\',keyCode:27,bubbles:true}))})}};var b=qmt(d);if(!b)return \'none\';qmopen(d,b);setTimeout(function(){try{var r=qread(d);if(r&&r.length)QinLive.sheet(JSON.stringify(r))}catch(x){}qmclose(d);qmdone(d)},550);return \'probing\';})()"

    const/4 v14, 0x0

    if-nez v0, :cond_53

    if-eqz v12, :cond_4d

    .line 2236
    iget-object v0, v8, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0, v13, v14}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 2237
    iget-object v0, v8, Llite/code/qin/MainActivity;->ui:Landroid/os/Handler;

    new-instance v1, Llite/code/qin/MainActivity$$ExternalSyntheticLambda2;

    invoke-direct {v1, v8}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda2;-><init>(Llite/code/qin/MainActivity;)V

    const-wide/16 v2, 0x44c

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_52

    .line 2242
    :cond_4d
    const-string v0, "Open the model list once while online; after that it works offline too"

    invoke-direct {v8, v0}, Llite/code/qin/MainActivity;->toast(Ljava/lang/String;)V

    :goto_52
    return-void

    .line 2246
    :cond_53
    invoke-direct/range {p0 .. p0}, Llite/code/qin/MainActivity;->pendingChoices()Lorg/json/JSONObject;

    move-result-object v15

    .line 2247
    iget-object v0, v8, Llite/code/qin/MainActivity;->pickerMarks:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 2249
    new-instance v7, Landroid/widget/ScrollView;

    invoke-direct {v7, v8}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 2250
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2251
    invoke-virtual {v6, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v5, 0x4

    .line 2252
    invoke-direct {v8, v5}, Llite/code/qin/MainActivity;->dp(I)I

    move-result v0

    invoke-direct {v8, v5}, Llite/code/qin/MainActivity;->dp(I)I

    move-result v1

    invoke-virtual {v6, v11, v0, v11, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2253
    invoke-virtual {v7, v6}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 2255
    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v0

    new-array v4, v0, [Ljava/util/List;

    move v3, v11

    .line 2256
    :goto_7f
    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v0

    const/16 v1, 0x14

    if-ge v3, v0, :cond_29f

    .line 2257
    invoke-virtual {v9, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_8f

    goto/16 :goto_27e

    .line 2259
    :cond_8f
    const-string v14, "t"

    const-string v10, "Options"

    invoke-virtual {v0, v14, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 2260
    const-string v14, "k"

    invoke-virtual {v0, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    const-string v2, "toggle"

    invoke-virtual {v2, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    .line 2261
    const-string v2, "i"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    if-eqz v2, :cond_27e

    .line 2262
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-nez v0, :cond_b3

    goto/16 :goto_27e

    .line 2263
    :cond_b3
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    aput-object v0, v4, v3

    .line 2265
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2266
    sget-object v11, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v10, v11}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v11, 0x41400000    # 12.0f

    .line 2267
    invoke-virtual {v0, v11}, Landroid/widget/TextView;->setTextSize(F)V

    const v11, 0x3d75c28f    # 0.06f

    .line 2268
    invoke-virtual {v0, v11}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const v11, -0x2688a9

    .line 2269
    invoke-virtual {v0, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2270
    invoke-direct {v8, v1}, Llite/code/qin/MainActivity;->dp(I)I

    move-result v11

    invoke-virtual {v6}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v17

    if-nez v17, :cond_e6

    const/16 v5, 0x8

    goto :goto_e8

    :cond_e6
    const/16 v5, 0x10

    :goto_e8
    invoke-direct {v8, v5}, Llite/code/qin/MainActivity;->dp(I)I

    move-result v5

    move-object/from16 v20, v7

    invoke-direct {v8, v1}, Llite/code/qin/MainActivity;->dp(I)I

    move-result v7

    move-object/from16 v18, v13

    const/4 v1, 0x4

    invoke-direct {v8, v1}, Llite/code/qin/MainActivity;->dp(I)I

    move-result v13

    invoke-virtual {v0, v11, v5, v7, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2271
    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2273
    invoke-virtual {v15, v10}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_10b

    invoke-virtual {v15, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v11, v0

    goto :goto_10c

    :cond_10b
    const/4 v11, 0x0

    :goto_10c
    const/4 v13, 0x0

    .line 2274
    :goto_10d
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge v13, v0, :cond_271

    .line 2275
    invoke-virtual {v2, v13}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_132

    move/from16 v27, v1

    move-object/from16 v17, v2

    move/from16 v23, v3

    move-object/from16 v24, v4

    move-object/from16 v21, v9

    move-object/from16 v16, v10

    move-object/from16 v25, v11

    move-object/from16 v26, v15

    move-object/from16 v10, v20

    const/16 v19, 0x8

    const/16 v22, 0x10

    move-object v15, v6

    goto/16 :goto_25a

    .line 2277
    :cond_132
    const-string v5, "l"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 2278
    const-string v5, "s"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v11, :cond_145

    .line 2279
    invoke-virtual {v11, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    goto :goto_14b

    :cond_145
    const-string v1, "c"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    .line 2281
    :goto_14b
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object/from16 v23, v2

    const/4 v2, 0x0

    .line 2282
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 2283
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    move-object/from16 v16, v6

    const/16 v2, 0xe

    .line 2284
    invoke-direct {v8, v2}, Llite/code/qin/MainActivity;->dp(I)I

    move-result v6

    const/4 v2, 0x6

    move-object/from16 v25, v11

    invoke-direct {v8, v2}, Llite/code/qin/MainActivity;->dp(I)I

    move-result v11

    move-object/from16 v21, v9

    move-object/from16 v26, v15

    const/16 v15, 0x14

    invoke-direct {v8, v15}, Llite/code/qin/MainActivity;->dp(I)I

    move-result v9

    invoke-direct {v8, v2}, Llite/code/qin/MainActivity;->dp(I)I

    move-result v2

    invoke-virtual {v1, v6, v11, v9, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/16 v2, 0x30

    .line 2285
    invoke-direct {v8, v2}, Llite/code/qin/MainActivity;->dp(I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 2286
    new-instance v2, Landroid/util/TypedValue;

    invoke-direct {v2}, Landroid/util/TypedValue;-><init>()V

    .line 2287
    invoke-virtual/range {p0 .. p0}, Llite/code/qin/MainActivity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v6

    const v9, 0x101030e

    const/4 v11, 0x1

    invoke-virtual {v6, v9, v2, v11}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 2288
    iget v2, v2, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 2289
    invoke-virtual {v1, v11}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 2290
    invoke-virtual {v1, v11}, Landroid/widget/LinearLayout;->setClickable(Z)V

    if-eqz v14, :cond_1a7

    .line 2293
    new-instance v2, Landroid/widget/CheckBox;

    invoke-direct {v2, v8}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    goto :goto_1ac

    :cond_1a7
    new-instance v2, Landroid/widget/RadioButton;

    invoke-direct {v2, v8}, Landroid/widget/RadioButton;-><init>(Landroid/content/Context;)V

    :goto_1ac
    move-object v6, v2

    .line 2294
    invoke-virtual {v6, v0}, Landroid/widget/CompoundButton;->setChecked(Z)V

    const/4 v0, 0x0

    .line 2295
    invoke-virtual {v6, v0}, Landroid/widget/CompoundButton;->setClickable(Z)V

    .line 2296
    invoke-virtual {v6, v0}, Landroid/widget/CompoundButton;->setFocusable(Z)V

    const v9, -0x2688a9

    .line 2297
    invoke-static {v9}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/widget/CompoundButton;->setButtonTintList(Landroid/content/res/ColorStateList;)V

    .line 2298
    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2299
    aget-object v0, v4, v3

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2300
    iget-object v0, v8, Llite/code/qin/MainActivity;->pickerMarks:Ljava/util/Map;

    invoke-interface {v0, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    if-nez v0, :cond_1dd

    .line 2301
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iget-object v2, v8, Llite/code/qin/MainActivity;->pickerMarks:Ljava/util/Map;

    invoke-interface {v2, v10, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2302
    :cond_1dd
    invoke-interface {v0, v7, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2304
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v11, 0x1

    .line 2305
    invoke-virtual {v0, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x8

    .line 2306
    invoke-direct {v8, v2}, Llite/code/qin/MainActivity;->dp(I)I

    move-result v9

    const/4 v2, 0x0

    invoke-virtual {v0, v9, v2, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2307
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2308
    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v9, 0x41800000    # 16.0f

    .line 2309
    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2310
    invoke-direct/range {p0 .. p0}, Llite/code/qin/MainActivity;->fg()I

    move-result v9

    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2311
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2312
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_227

    .line 2313
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2314
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v5, 0x41500000    # 13.0f

    .line 2315
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2316
    invoke-direct/range {p0 .. p0}, Llite/code/qin/MainActivity;->muted()I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2317
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2319
    :cond_227
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v11, 0x0

    invoke-direct {v2, v11, v5, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2322
    new-instance v9, Llite/code/qin/MainActivity$$ExternalSyntheticLambda3;

    move-object v0, v9

    move-object v11, v1

    const/4 v5, 0x4

    move-object/from16 v1, p0

    move-object/from16 v17, v23

    const/16 v19, 0x8

    const/16 v22, 0x10

    move v2, v14

    move/from16 v23, v3

    move-object v3, v6

    move-object/from16 v24, v4

    move/from16 v27, v5

    move/from16 v5, v23

    move-object/from16 v15, v16

    move-object v6, v10

    move-object/from16 v16, v10

    move-object/from16 v10, v20

    invoke-direct/range {v0 .. v7}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda3;-><init>(Llite/code/qin/MainActivity;ZLandroid/widget/CompoundButton;[Ljava/util/List;ILjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v11, v9}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2332
    invoke-virtual {v15, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :goto_25a
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v20, v10

    move-object v6, v15

    move-object/from16 v10, v16

    move-object/from16 v2, v17

    move-object/from16 v9, v21

    move/from16 v3, v23

    move-object/from16 v4, v24

    move-object/from16 v11, v25

    move-object/from16 v15, v26

    move/from16 v1, v27

    goto/16 :goto_10d

    :cond_271
    move/from16 v27, v1

    move/from16 v23, v3

    move-object/from16 v24, v4

    move-object/from16 v21, v9

    move-object/from16 v26, v15

    move-object/from16 v10, v20

    goto :goto_28b

    :cond_27e
    :goto_27e
    move/from16 v23, v3

    move-object/from16 v24, v4

    move/from16 v27, v5

    move-object v10, v7

    move-object/from16 v21, v9

    move-object/from16 v18, v13

    move-object/from16 v26, v15

    :goto_28b
    move-object v15, v6

    add-int/lit8 v3, v23, 0x1

    move-object v7, v10

    move-object v6, v15

    move-object/from16 v13, v18

    move-object/from16 v9, v21

    move-object/from16 v4, v24

    move-object/from16 v15, v26

    move/from16 v5, v27

    const/4 v10, 0x1

    const/4 v11, 0x0

    const/4 v14, 0x0

    goto/16 :goto_7f

    :cond_29f
    move-object v10, v7

    move-object/from16 v21, v9

    move-object/from16 v18, v13

    move-object/from16 v26, v15

    move-object v15, v6

    .line 2335
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, v8, Llite/code/qin/MainActivity;->pickerHead:Landroid/widget/TextView;

    const/high16 v1, 0x41700000    # 15.0f

    .line 2336
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2337
    iget-object v0, v8, Llite/code/qin/MainActivity;->pickerHead:Landroid/widget/TextView;

    invoke-direct/range {p0 .. p0}, Llite/code/qin/MainActivity;->fg()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2338
    iget-object v0, v8, Llite/code/qin/MainActivity;->pickerHead:Landroid/widget/TextView;

    const/16 v1, 0x14

    invoke-direct {v8, v1}, Llite/code/qin/MainActivity;->dp(I)I

    move-result v2

    const/16 v3, 0xe

    invoke-direct {v8, v3}, Llite/code/qin/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {v8, v1}, Llite/code/qin/MainActivity;->dp(I)I

    move-result v1

    const/4 v4, 0x2

    invoke-direct {v8, v4}, Llite/code/qin/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v2, v3, v1, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    move-object/from16 v1, v21

    if-eqz v12, :cond_2dc

    const/4 v0, 0x0

    goto :goto_2de

    :cond_2dc
    move-object/from16 v0, v26

    .line 2339
    :goto_2de
    invoke-direct {v8, v1, v0}, Llite/code/qin/MainActivity;->currentSummary(Lorg/json/JSONArray;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v0

    .line 2340
    iget-object v1, v8, Llite/code/qin/MainActivity;->pickerHead:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v12, :cond_2ee

    const-string v3, "Using: "

    goto :goto_2f0

    :cond_2ee
    const-string v3, "Using when online: "

    :goto_2f0
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2341
    iget-object v0, v8, Llite/code/qin/MainActivity;->pickerHead:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v15, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    .line 2342
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, v8}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v10}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Done"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, v8, Llite/code/qin/MainActivity;->pickerDlg:Landroid/app/AlertDialog;

    .line 2343
    new-instance v1, Llite/code/qin/MainActivity$$ExternalSyntheticLambda4;

    invoke-direct {v1, v8}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda4;-><init>(Llite/code/qin/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 2344
    iget-object v0, v8, Llite/code/qin/MainActivity;->pickerDlg:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    if-eqz v12, :cond_32f

    .line 2345
    iget-object v0, v8, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    move-object/from16 v1, v18

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    :cond_32f
    return-void
.end method

.method private showShell()Z
    .registers 4

    .line 1944
    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_15

    invoke-virtual {v0}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Llite/code/qin/MainActivity;->saveable(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_15

    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v0

    goto :goto_1e

    :cond_15
    iget-object v0, p0, Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "last"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1945
    :goto_1e
    invoke-direct {p0, v0}, Llite/code/qin/MainActivity;->showShell(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method private showShell(Ljava/lang/String;)Z
    .registers 5

    if-eqz p1, :cond_2c

    .line 1950
    invoke-direct {p0, p1}, Llite/code/qin/MainActivity;->hasPage(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_2c

    .line 1951
    :cond_9
    iget-object v0, p0, Llite/code/qin/MainActivity;->shell:Landroid/webkit/WebView;

    const/4 v1, 0x1

    if-eqz v0, :cond_17

    iget-object v0, p0, Llite/code/qin/MainActivity;->shellUrl:Ljava/lang/String;

    invoke-static {v0, p1}, Llite/code/qin/MainActivity;->samePage(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_17

    return v1

    .line 1952
    :cond_17
    iget-boolean v0, p0, Llite/code/qin/MainActivity;->shellLoading:Z

    if-eqz v0, :cond_1c

    return v1

    .line 1953
    :cond_1c
    iput-boolean v1, p0, Llite/code/qin/MainActivity;->shellLoading:Z

    .line 1954
    new-instance v0, Ljava/lang/Thread;

    new-instance v2, Llite/code/qin/MainActivity$$ExternalSyntheticLambda10;

    invoke-direct {v2, p0, p1}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda10;-><init>(Llite/code/qin/MainActivity;Ljava/lang/String;)V

    invoke-direct {v0, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1960
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return v1

    :cond_2c
    :goto_2c
    const/4 p1, 0x0

    return p1
.end method

.method private startPolling()V
    .registers 5

    .line 2066
    iget-boolean v0, p0, Llite/code/qin/MainActivity;->polling:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    .line 2067
    iput-boolean v0, p0, Llite/code/qin/MainActivity;->polling:Z

    const-wide/16 v0, 0x0

    .line 2068
    iput-wide v0, p0, Llite/code/qin/MainActivity;->composerSeenAt:J

    .line 2069
    iget-object v0, p0, Llite/code/qin/MainActivity;->ui:Landroid/os/Handler;

    new-instance v1, Llite/code/qin/MainActivity$$ExternalSyntheticLambda45;

    invoke-direct {v1, p0}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda45;-><init>(Llite/code/qin/MainActivity;)V

    const-wide/16 v2, 0x190

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private startReplyWatch()V
    .registers 6

    .line 185
    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_3c

    iget-object v1, p0, Llite/code/qin/MainActivity;->shell:Landroid/webkit/WebView;

    if-eqz v1, :cond_9

    goto :goto_3c

    .line 186
    :cond_9
    invoke-virtual {v0}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3c

    .line 187
    const-string v1, "https://claude.ai/code"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_20

    const-string v1, "https://claude.ai/chat"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_20

    goto :goto_3c

    :cond_20
    const/4 v0, 0x1

    .line 188
    iput-boolean v0, p0, Llite/code/qin/MainActivity;->watching:Z

    const/4 v1, -0x1

    .line 189
    iput v1, p0, Llite/code/qin/MainActivity;->watchBase:I

    .line 190
    iput v1, p0, Llite/code/qin/MainActivity;->watchLast:I

    const/4 v1, 0x0

    .line 191
    iput v1, p0, Llite/code/qin/MainActivity;->watchStable:I

    .line 192
    iget v1, p0, Llite/code/qin/MainActivity;->watchGen:I

    add-int/2addr v1, v0

    iput v1, p0, Llite/code/qin/MainActivity;->watchGen:I

    .line 193
    iget-object v0, p0, Llite/code/qin/MainActivity;->ui:Landroid/os/Handler;

    new-instance v2, Llite/code/qin/MainActivity$$ExternalSyntheticLambda61;

    invoke-direct {v2, p0, v1}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda61;-><init>(Llite/code/qin/MainActivity;I)V

    const-wide/16 v3, 0xfa0

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_3c
    :goto_3c
    return-void
.end method

.method private stopReplyWatch()V
    .registers 3

    const/4 v0, 0x0

    .line 197
    iput-boolean v0, p0, Llite/code/qin/MainActivity;->watching:Z

    .line 198
    iget v0, p0, Llite/code/qin/MainActivity;->watchGen:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Llite/code/qin/MainActivity;->watchGen:I

    .line 199
    const-class v0, Landroid/app/NotificationManager;

    invoke-virtual {p0, v0}, Llite/code/qin/MainActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->cancel(I)V

    return-void
.end method

.method private systemTextZoom()I
    .registers 3

    .line 939
    invoke-virtual {p0}, Llite/code/qin/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->fontScale:F

    const/high16 v1, 0x42c80000    # 100.0f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method private textZoom()I
    .registers 4

    .line 943
    iget-object v0, p0, Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "t2"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-nez v0, :cond_f

    .line 944
    invoke-direct {p0}, Llite/code/qin/MainActivity;->systemTextZoom()I

    move-result v0

    :cond_f
    return v0
.end method

.method private toast(Ljava/lang/String;)V
    .registers 3

    const/4 v0, 0x0

    .line 2618
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private toggle(Ljava/lang/String;ZZ)V
    .registers 6

    .line 813
    iget-object v0, p0, Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p0, Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1, p1, p2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2

    xor-int/lit8 p2, p2, 0x1

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    if-eqz p3, :cond_1e

    .line 814
    iget-object p1, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    if-eqz p1, :cond_1e

    invoke-virtual {p1}, Landroid/webkit/WebView;->reload()V

    :cond_1e
    return-void
.end method

.method private transferDraft(I)V
    .registers 7

    .line 2198
    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    if-nez v0, :cond_5

    return-void

    .line 2199
    :cond_5
    iget-object v0, p0, Llite/code/qin/MainActivity;->shell:Landroid/webkit/WebView;

    const-string v1, ""

    if-eqz v0, :cond_e

    iget-object v0, p0, Llite/code/qin/MainActivity;->shellDraft:Ljava/lang/String;

    goto :goto_16

    :cond_e
    iget-object v0, p0, Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "draft"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2200
    :goto_16
    iget-object v2, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "(function(t){var d=document;var els=[].slice.call(d.querySelectorAll(\'textarea,[contenteditable=\"true\"]\')).filter(function(x){return x.offsetParent!==null});var e=els[els.length-1];if(!e)return \'none\';function val(){return e.tagName===\'TEXTAREA\'?e.value:e.innerText}function n(x){return x.replace(/\\s+/g,\' \').trim()}function end(){e.focus();if(e.tagName===\'TEXTAREA\'){e.selectionStart=e.selectionEnd=e.value.length}else{var r=d.createRange();r.selectNodeContents(e);r.collapse(false);var s=getSelection();s.removeAllRanges();s.addRange(r)}}if(!n(t))return \'ok\';if(n(val()).indexOf(n(t))>=0){end();return \'ok\'}end();if(e.tagName===\'TEXTAREA\'){var set=Object.getOwnPropertyDescriptor(HTMLTextAreaElement.prototype,\'value\').set;set.call(e,(e.value?e.value+\'\\n\':\'\')+t);e.dispatchEvent(new Event(\'input\',{bubbles:true}))}else{d.execCommand(\'insertText\',false,t)}return n(val()).indexOf(n(t))>=0?\'ok\':\'retry\'})("

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-nez v0, :cond_22

    goto :goto_23

    :cond_22
    move-object v1, v0

    :goto_23
    invoke-static {v1}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Llite/code/qin/MainActivity$$ExternalSyntheticLambda20;

    invoke-direct {v1, p0, p1}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda20;-><init>(Llite/code/qin/MainActivity;I)V

    invoke-virtual {v2, v0, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method private updateKeepAlive()V
    .registers 5

    .line 1056
    new-instance v0, Landroid/content/Intent;

    const-class v1, Llite/code/qin/KeepAlive;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 1058
    :try_start_7
    iget-object v1, p0, Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "keep"

    const/4 v3, 0x1

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-virtual {p0, v0}, Llite/code/qin/MainActivity;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_19

    .line 1059
    :cond_16
    invoke-virtual {p0, v0}, Llite/code/qin/MainActivity;->stopService(Landroid/content/Intent;)Z
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_19} :catch_19

    :catch_19
    :goto_19
    return-void
.end method

.method private updatePill()V
    .registers 3

    .line 1398
    iget-object v0, p0, Llite/code/qin/MainActivity;->pill:Landroid/widget/TextView;

    if-nez v0, :cond_5

    return-void

    .line 1400
    :cond_5
    const-string v1, "Offline"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1401
    iget-object v0, p0, Llite/code/qin/MainActivity;->pill:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method private urlFrom(Landroid/content/Intent;)Ljava/lang/String;
    .registers 4

    const/4 v0, 0x0

    if-eqz p1, :cond_8

    .line 2567
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    goto :goto_9

    :cond_8
    move-object p1, v0

    :goto_9
    if-eqz p1, :cond_16

    .line 2568
    invoke-static {p1}, Llite/code/qin/MainActivity;->isInternal(Landroid/net/Uri;)Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 2569
    :cond_16
    iget-object p1, p0, Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "last"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 2570
    invoke-static {p1}, Llite/code/qin/MainActivity;->saveable(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_25

    goto :goto_27

    :cond_25
    const-string p1, "https://claude.ai/code"

    :goto_27
    return-object p1
.end method

.method private webViewInfo()Ljava/lang/String;
    .registers 4

    .line 969
    invoke-static {}, Landroid/webkit/WebView;->getCurrentWebViewPackage()Landroid/content/pm/PackageInfo;

    move-result-object v0

    if-nez v0, :cond_9

    .line 970
    const-string v0, "unknown"

    goto :goto_21

    :cond_9
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, v0, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_21
    return-object v0
.end method

.method private webViewMajor()I
    .registers 4

    .line 974
    invoke-static {}, Landroid/webkit/WebView;->getCurrentWebViewPackage()Landroid/content/pm/PackageInfo;

    move-result-object v0

    const/4 v1, -0x1

    if-eqz v0, :cond_1c

    .line 975
    iget-object v2, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    if-nez v2, :cond_c

    goto :goto_1c

    .line 977
    :cond_c
    :try_start_c
    iget-object v0, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    const-string v2, "\\."

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    aget-object v0, v0, v2

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_1b
    .catch Ljava/lang/NumberFormatException; {:try_start_c .. :try_end_1b} :catch_1c

    return v0

    :catch_1c
    :cond_1c
    :goto_1c
    return v1
.end method


# virtual methods
.method synthetic lambda$applyKeyboardMode$29$lite-code-qin-MainActivity(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .registers 9

    .line 1079
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object v0

    .line 1080
    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    move-result v1

    invoke-virtual {p2, v1}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object p2

    .line 1081
    iget-object v1, p0, Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "pan"

    const/4 v3, 0x1

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    .line 1082
    iget v2, v0, Landroid/graphics/Insets;->bottom:I

    if-eqz v1, :cond_1e

    goto :goto_24

    :cond_1e
    iget v3, p2, Landroid/graphics/Insets;->bottom:I

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 1083
    :goto_24
    iget v3, v0, Landroid/graphics/Insets;->left:I

    iget v4, v0, Landroid/graphics/Insets;->top:I

    iget v5, v0, Landroid/graphics/Insets;->right:I

    invoke-virtual {p1, v3, v4, v5, v2}, Landroid/view/View;->setPadding(IIII)V

    const/4 p1, 0x0

    if-eqz v1, :cond_39

    .line 1084
    iget p2, p2, Landroid/graphics/Insets;->bottom:I

    iget v0, v0, Landroid/graphics/Insets;->bottom:I

    sub-int/2addr p2, v0

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 1085
    :cond_39
    invoke-direct {p0, p1}, Llite/code/qin/MainActivity;->liftFor(I)V

    .line 1086
    sget-object p1, Landroid/view/WindowInsets;->CONSUMED:Landroid/view/WindowInsets;

    return-object p1
.end method

.method synthetic lambda$checkWebView$27$lite-code-qin-MainActivity(Landroid/content/pm/PackageInfo;Landroid/content/DialogInterface;I)V
    .registers 6

    .line 0
    const-string p2, "market://details?id="

    if-eqz p1, :cond_7

    .line 996
    iget-object p1, p1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    goto :goto_9

    :cond_7
    const-string p1, "com.google.android.webview"

    .line 998
    :goto_9
    :try_start_9
    new-instance p3, Landroid/content/Intent;

    const-string v0, "android.intent.action.VIEW"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    invoke-direct {p3, v0, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, p3}, Llite/code/qin/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_23
    .catch Landroid/content/ActivityNotFoundException; {:try_start_9 .. :try_end_23} :catch_24

    goto :goto_39

    .line 1000
    :catch_24
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "https://play.google.com/store/apps/details?id="

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {p0, p1}, Llite/code/qin/MainActivity;->openExternal(Landroid/net/Uri;)V

    :goto_39
    return-void
.end method

.method synthetic lambda$copyLayout$20$lite-code-qin-MainActivity(Ljava/lang/String;)V
    .registers 5

    .line 852
    :try_start_0
    new-instance v0, Lorg/json/JSONTokener;

    invoke-direct {v0, p1}, Lorg/json/JSONTokener;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lorg/json/JSONTokener;->nextValue()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_d} :catch_e

    goto :goto_12

    :catch_e
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 853
    :goto_12
    const-class v0, Landroid/content/ClipboardManager;

    invoke-virtual {p0, v0}, Llite/code/qin/MainActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 854
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Page layout from Code app "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "Page layout"

    invoke-static {v1, p1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 855
    const-string p1, "Page layout copied. Paste it into your chat with Claude."

    invoke-direct {p0, p1}, Llite/code/qin/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$createWebView$5$lite-code-qin-MainActivity()V
    .registers 2

    .line 351
    iget v0, p0, Llite/code/qin/MainActivity;->imeLift:I

    invoke-direct {p0, v0}, Llite/code/qin/MainActivity;->liftFor(I)V

    return-void
.end method

.method synthetic lambda$createWebView$6$lite-code-qin-MainActivity(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 5

    .line 349
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Llite/code/qin/MainActivity;->lastTouch:J

    .line 350
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 p2, 0x1

    if-ne p1, p2, :cond_1d

    iget p1, p0, Llite/code/qin/MainActivity;->imeLift:I

    if-lez p1, :cond_1d

    .line 351
    iget-object p1, p0, Llite/code/qin/MainActivity;->ui:Landroid/os/Handler;

    new-instance p2, Llite/code/qin/MainActivity$$ExternalSyntheticLambda55;

    invoke-direct {p2, p0}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda55;-><init>(Llite/code/qin/MainActivity;)V

    const-wide/16 v0, 0xfa

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1d
    const/4 p1, 0x0

    return p1
.end method

.method synthetic lambda$createWebView$7$lite-code-qin-MainActivity(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V
    .registers 7

    .line 373
    invoke-direct {p0, p1, p2, p3, p4}, Llite/code/qin/MainActivity;->download(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$doSavePage$37$lite-code-qin-MainActivity(Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    .line 1910
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 1911
    const-string p1, "h"

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1912
    invoke-direct {p0, p2}, Llite/code/qin/MainActivity;->pageFileFor(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    .line 1913
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ".tmp"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1914
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_2e
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_2e} :catch_54

    .line 1915
    :try_start_2e
    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_37
    .catchall {:try_start_2e .. :try_end_37} :catchall_4a

    .line 1916
    :try_start_37
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    .line 1917
    invoke-virtual {v2, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p1

    if-eqz p1, :cond_54

    const-string p1, "n"

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    invoke-direct {p0, p2, p1}, Llite/code/qin/MainActivity;->indexPage(Ljava/lang/String;I)V
    :try_end_49
    .catch Ljava/lang/Exception; {:try_start_37 .. :try_end_49} :catch_54

    goto :goto_54

    :catchall_4a
    move-exception p1

    .line 1914
    :try_start_4b
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_4e
    .catchall {:try_start_4b .. :try_end_4e} :catchall_4f

    goto :goto_53

    :catchall_4f
    move-exception p2

    :try_start_50
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_53
    throw p1
    :try_end_54
    .catch Ljava/lang/Exception; {:try_start_50 .. :try_end_54} :catch_54

    :catch_54
    :cond_54
    :goto_54
    return-void
.end method

.method synthetic lambda$doSavePage$38$lite-code-qin-MainActivity(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 0
    if-eqz p2, :cond_31

    .line 1906
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0xa

    if-lt v0, v1, :cond_31

    const-string v0, "null"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    goto :goto_31

    .line 1907
    :cond_13
    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    if-nez v0, :cond_19

    const/4 v0, 0x0

    goto :goto_1d

    :cond_19
    invoke-virtual {v0}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v0

    :goto_1d
    invoke-static {p1, v0}, Llite/code/qin/MainActivity;->samePage(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_24

    return-void

    .line 1908
    :cond_24
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Llite/code/qin/MainActivity$$ExternalSyntheticLambda21;

    invoke-direct {v1, p0, p2, p1}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda21;-><init>(Llite/code/qin/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1920
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :cond_31
    :goto_31
    return-void
.end method

.method synthetic lambda$freezePage$33$lite-code-qin-MainActivity(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 8

    .line 1470
    :try_start_0
    invoke-direct {p0, p1}, Llite/code/qin/MainActivity;->pageFileFor(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 1471
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".tmp"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1472
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_23} :catch_43

    :try_start_23
    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_2c
    .catchall {:try_start_23 .. :try_end_2c} :catchall_39

    :try_start_2c
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 1473
    invoke-virtual {v1, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p2

    if-eqz p2, :cond_43

    invoke-direct {p0, p1, p3}, Llite/code/qin/MainActivity;->indexPage(Ljava/lang/String;I)V
    :try_end_38
    .catch Ljava/lang/Exception; {:try_start_2c .. :try_end_38} :catch_43

    goto :goto_43

    :catchall_39
    move-exception p1

    .line 1472
    :try_start_3a
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_3d
    .catchall {:try_start_3a .. :try_end_3d} :catchall_3e

    goto :goto_42

    :catchall_3e
    move-exception p2

    :try_start_3f
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_42
    throw p1
    :try_end_43
    .catch Ljava/lang/Exception; {:try_start_3f .. :try_end_43} :catch_43

    :catch_43
    :cond_43
    :goto_43
    return-void
.end method

.method synthetic lambda$freezePage$34$lite-code-qin-MainActivity(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 0
    if-eqz p2, :cond_39

    .line 1460
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0xa

    if-lt v0, v1, :cond_39

    const-string v0, "null"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    goto :goto_39

    .line 1462
    :cond_13
    :try_start_13
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 1463
    const-string p2, "h"

    invoke-virtual {v0, p2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Llite/code/qin/MainActivity;->freezeHtml:Ljava/lang/String;

    .line 1464
    iput-object p1, p0, Llite/code/qin/MainActivity;->freezeUrl:Ljava/lang/String;

    .line 1465
    const-string p2, "n"

    invoke-virtual {v0, p2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p2

    iput p2, p0, Llite/code/qin/MainActivity;->freezeCount:I

    .line 1466
    iget-object v0, p0, Llite/code/qin/MainActivity;->freezeHtml:Ljava/lang/String;

    .line 1468
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Llite/code/qin/MainActivity$$ExternalSyntheticLambda52;

    invoke-direct {v2, p0, p1, v0, p2}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda52;-><init>(Llite/code/qin/MainActivity;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1475
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V
    :try_end_39
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_39} :catch_39

    :catch_39
    :cond_39
    :goto_39
    return-void
.end method

.method synthetic lambda$goBack$8$lite-code-qin-MainActivity(Ljava/lang/String;)V
    .registers 3

    .line 754
    const-string v0, "true"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_b

    invoke-direct {p0}, Llite/code/qin/MainActivity;->navigateBack()V

    :cond_b
    return-void
.end method

.method synthetic lambda$handOver$43$lite-code-qin-MainActivity(Ljava/lang/String;)V
    .registers 5

    .line 2161
    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "(function(L){var d=document;function qmt(d){var best=null;[].forEach.call(d.querySelectorAll(\'button,[role=combobox],[aria-haspopup]\'),function(b){var t=(b.innerText||b.getAttribute(\'aria-label\')||\'\');if(/\\b(opus|sonnet|haiku|fable)\\b/i.test(t)&&t.length<80&&b.offsetParent!==null){if(!best||b.hasAttribute(\'aria-haspopup\'))best=b}});return best}function qmi(d){return [].slice.call(d.querySelectorAll(\'[role=option],[role=menuitemradio],[role=menuitem],[role=radio],[data-vaul-drawer] button,[role=dialog] button,[role=listbox]>*\'))}function qml(n){return (n.innerText||\'\').trim().split(\'\\n\').map(function(x){return x.trim()}).filter(Boolean)}function qmo(d){var out=[],seen={},tb=qmt(d),tt=tb?(tb.innerText||\'\'):\'\';qmi(d).forEach(function(n){var ls=qml(n);if(!ls.length)return;var l=ls[0];if(!/\\b(opus|sonnet|haiku|fable)\\b/i.test(ls.join(\' \'))||seen[l]||l.length>60)return;seen[l]=1;var c=n.getAttribute(\'aria-checked\')===\'true\'||n.getAttribute(\'aria-selected\')===\'true\'||n.getAttribute(\'data-state\')===\'checked\'||(tt&&tt.indexOf(l)>=0);out.push({l:l,s:ls.slice(1).join(\' \').slice(0,120),c:!!c})});return out}var QSEL=\'button,[role=option],[role=menuitemradio],[role=menuitemcheckbox],[role=menuitem],[role=radio],[role=switch],[role=tab],[role=checkbox]\';var QMR=/\\b(opus|sonnet|haiku|fable)\\b/i;function qsh(d){var c=[].filter.call(d.querySelectorAll(\'[data-vaul-drawer],[role=dialog],[role=menu],[role=listbox],[data-radix-popper-content-wrapper]\'),function(n){var b=n.getBoundingClientRect();return b.width>0&&b.height>0&&b.right>0&&b.left<innerWidth&&b.bottom>0&&b.top<innerHeight});return c[c.length-1]||null}function qitems(s){var all=[].slice.call(s.querySelectorAll(QSEL));return all.filter(function(n){if(/close|dismiss|back/i.test(n.getAttribute(\'aria-label\')||\'\'))return false;var p=n.parentElement;while(p&&p!==s){if(all.indexOf(p)>=0)return false;p=p.parentElement}var l=qml(n);return l.length&&l[0].length<=40})}function qsel(n){var a=function(k){return n.getAttribute(k)},ds=a(\'data-state\');return a(\'aria-checked\')===\'true\'||a(\'aria-selected\')===\'true\'||a(\'aria-pressed\')===\'true\'||ds===\'checked\'||ds===\'on\'||ds===\'active\'||!!n.querySelector(\'[data-state=checked],[aria-checked=true]\')}function qtitle(g,s){var e=g;for(var up=0;up<4&&e&&e!==s;up++){var p=e.previousElementSibling;while(p){var t=(p.innerText||\'\').trim();if(t&&t.length<=30&&t.indexOf(\'\\n\')<0&&!p.querySelector(QSEL)&&!p.matches(QSEL))return t;p=p.previousElementSibling}e=e.parentElement}return \'\'}function qread(d){var s=qsh(d);if(!s)return null;var it=qitems(s),tb=qmt(d),tt=tb?(tb.innerText||\'\'):\'\',groups=[],keys=[],mg={t:\'Model\',k:\'radio\',i:[]};it.forEach(function(n){var ls=qml(n),l=ls[0],item={l:l,s:ls.slice(1).join(\' \').slice(0,100),c:qsel(n)},role=n.getAttribute(\'role\')||\'\';if(QMR.test(ls.join(\' \'))){if(!mg.i.some(function(x){return x.l===l}))mg.i.push(item);return}var g=n.parentElement;while(g&&g!==s&&it.filter(function(x){return g.contains(x)}).length<2)g=g.parentElement;var ix=keys.indexOf(g);if(ix<0){keys.push(g);groups.push({t:qtitle(g,s)||\'Options\',k:/switch|checkbox/.test(role)?\'toggle\':\'radio\',i:[]});ix=groups.length-1}if(!groups[ix].i.some(function(x){return x.l===l}))groups[ix].i.push(item)});if(mg.i.length&&tt){var best=null;mg.i.forEach(function(x){var k=tt.indexOf(x.l);if(k>=0&&!/[0-9.]/.test(tt.charAt(k+x.l.length)||\'\')&&(!best||x.l.length>best.l.length))best=x});if(best)mg.i.forEach(function(x){x.c=(x===best)})}var out=[];if(mg.i.length)out.push(mg);groups.forEach(function(g){if(g.i.length)out.push(g)});return out}function qmopen(d,b){window.__qdrive=1;[].forEach.call(d.body.children,function(c){c.setAttribute(\'data-qkeep\',\'\')});d.documentElement.classList.add(\'__qh\');[\'pointerdown\',\'mousedown\',\'pointerup\',\'mouseup\'].forEach(function(t){var E=(t.indexOf(\'pointer\')===0&&window.PointerEvent)?PointerEvent:MouseEvent;b.dispatchEvent(new E(t,{bubbles:true,cancelable:true,button:0,pointerId:1,pointerType:\'mouse\',isPrimary:true}))});b.click()}function qmdone(d){setTimeout(function(){d.documentElement.classList.remove(\'__qh\');window.__qdrive=0},400)}function qmclose(d){if([].some.call(d.querySelectorAll(\'[data-vaul-drawer],[role=dialog],[role=menu],[role=listbox]\'),function(n){var b=n.getBoundingClientRect();return b.width>0&&b.height>0&&b.right>0&&b.left<innerWidth&&b.bottom>0&&b.top<innerHeight})){[d.activeElement||d.body,d.body,d].forEach(function(t){t.dispatchEvent(new KeyboardEvent(\'keydown\',{key:\'Escape\',code:\'Escape\',keyCode:27,bubbles:true}))})}};var b=qmt(d);if(!b)return \'none\';var i=0;function step(){if(i>=L.length){setTimeout(function(){try{if(!qsh(d))qmopen(d,qmt(d)||b)}catch(x){}setTimeout(function(){try{var r=qread(d);if(r&&r.length)QinLive.sheet(JSON.stringify(r))}catch(x){}qmclose(d);qmdone(d)},450)},250);return}if(!qsh(d))qmopen(d,qmt(d)||b);setTimeout(function(){var s=qsh(d);if(s){var it=qitems(s);for(var k=0;k<it.length;k++){if(qml(it[k])[0]===L[i]){it[k].click();break}}}i++;setTimeout(step,350)},450)}step();return \'applying\';})("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method synthetic lambda$handOver$44$lite-code-qin-MainActivity(Ljava/lang/String;)V
    .registers 3

    .line 0
    const/4 v0, 0x1

    .line 2169
    invoke-direct {p0, p1, v0}, Llite/code/qin/MainActivity;->deliver(Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$handOver$45$lite-code-qin-MainActivity()V
    .registers 2

    .line 0
    const/4 v0, 0x0

    .line 2175
    invoke-direct {p0, v0}, Llite/code/qin/MainActivity;->transferDraft(I)V

    return-void
.end method

.method synthetic lambda$handOver$46$lite-code-qin-MainActivity()V
    .registers 2

    .line 0
    const/4 v0, 0x1

    .line 2180
    invoke-direct {p0, v0}, Llite/code/qin/MainActivity;->hideShell(Z)V

    return-void
.end method

.method synthetic lambda$hideShell$41$lite-code-qin-MainActivity(Landroid/webkit/WebView;)V
    .registers 3

    .line 2051
    iget-object v0, p0, Llite/code/qin/MainActivity;->spareShell:Landroid/webkit/WebView;

    if-nez v0, :cond_17

    invoke-virtual {p0}, Llite/code/qin/MainActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_17

    const/16 v0, 0x8

    .line 2052
    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setVisibility(I)V

    .line 2053
    const-string v0, "about:blank"

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 2054
    iput-object p1, p0, Llite/code/qin/MainActivity;->spareShell:Landroid/webkit/WebView;

    goto :goto_1f

    .line 2056
    :cond_17
    iget-object v0, p0, Llite/code/qin/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 2057
    invoke-virtual {p1}, Landroid/webkit/WebView;->destroy()V

    :goto_1f
    return-void
.end method

.method synthetic lambda$liftFor$30$lite-code-qin-MainActivity(ILandroid/webkit/WebView;Ljava/lang/String;)V
    .registers 6

    .line 1113
    iget v0, p0, Llite/code/qin/MainActivity;->imeLift:I

    if-eq v0, p1, :cond_5

    return-void

    :cond_5
    if-nez p3, :cond_a

    .line 1115
    :try_start_7
    const-string p3, "-1"

    goto :goto_12

    :cond_a
    const-string v0, "\""

    const-string v1, ""

    invoke-virtual {p3, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p3

    :goto_12
    invoke-static {p3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p3
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_16} :catch_17

    goto :goto_18

    :catch_17
    const/4 p3, -0x1

    .line 1117
    :goto_18
    invoke-virtual {p2}, Landroid/webkit/WebView;->getHeight()I

    move-result p2

    sub-int/2addr p2, p1

    if-gez p3, :cond_21

    move p3, p1

    goto :goto_29

    :cond_21
    const/16 v0, 0x8

    .line 1118
    invoke-direct {p0, v0}, Llite/code/qin/MainActivity;->dp(I)I

    move-result v0

    add-int/2addr p3, v0

    sub-int/2addr p3, p2

    :goto_29
    const/4 p2, 0x0

    .line 1119
    invoke-static {p1, p3}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-direct {p0, p1}, Llite/code/qin/MainActivity;->setLift(I)V

    return-void
.end method

.method synthetic lambda$new$32$lite-code-qin-MainActivity()V
    .registers 2

    .line 0
    const/4 v0, 0x0

    .line 1424
    invoke-direct {p0, v0}, Llite/code/qin/MainActivity;->setOnline(Z)V

    return-void
.end method

.method synthetic lambda$onCreate$0$lite-code-qin-MainActivity(Landroid/view/View;)V
    .registers 2

    .line 128
    invoke-direct {p0}, Llite/code/qin/MainActivity;->reloadLive()V

    return-void
.end method

.method synthetic lambda$onLiveFailed$35$lite-code-qin-MainActivity()V
    .registers 2

    .line 1580
    iget-boolean v0, p0, Llite/code/qin/MainActivity;->liveFailed:Z

    if-eqz v0, :cond_7

    invoke-direct {p0}, Llite/code/qin/MainActivity;->reloadLive()V

    :cond_7
    return-void
.end method

.method synthetic lambda$openEmbedded$21$lite-code-qin-MainActivity([Ljava/lang/String;ILandroid/content/DialogInterface;I)V
    .registers 5

    .line 0
    if-nez p4, :cond_a

    .line 908
    iget-object p3, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    aget-object p1, p1, p2

    invoke-virtual {p3, p1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    goto :goto_13

    .line 909
    :cond_a
    aget-object p1, p1, p2

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {p0, p1}, Llite/code/qin/MainActivity;->openExternal(Landroid/net/Uri;)V

    :goto_13
    return-void
.end method

.method synthetic lambda$openEmbedded$22$lite-code-qin-MainActivity([Ljava/lang/String;[Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .registers 6

    .line 906
    new-instance p3, Landroid/app/AlertDialog$Builder;

    invoke-direct {p3, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    aget-object p1, p1, p4

    invoke-virtual {p3, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string p3, "Open full screen here"

    const-string v0, "Open in browser"

    filled-new-array {p3, v0}, [Ljava/lang/String;

    move-result-object p3

    new-instance v0, Llite/code/qin/MainActivity$$ExternalSyntheticLambda49;

    invoke-direct {v0, p0, p2, p4}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda49;-><init>(Llite/code/qin/MainActivity;[Ljava/lang/String;I)V

    .line 907
    invoke-virtual {p1, p3, v0}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 910
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method synthetic lambda$openEmbedded$23$lite-code-qin-MainActivity(Ljava/lang/String;)V
    .registers 7

    .line 892
    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    new-instance v1, Lorg/json/JSONTokener;

    invoke-direct {v1, p1}, Lorg/json/JSONTokener;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lorg/json/JSONTokener;->nextValue()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_12} :catch_13

    goto :goto_18

    .line 893
    :catch_13
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 894
    :goto_18
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result p1

    if-nez p1, :cond_24

    .line 895
    const-string p1, "No embedded windows that can be opened on this page"

    invoke-direct {p0, p1}, Llite/code/qin/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 898
    :cond_24
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result p1

    new-array p1, p1, [Ljava/lang/String;

    .line 899
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    .line 900
    :goto_31
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_4e

    .line 901
    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 902
    const-string v4, "u"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, p1, v2

    .line 903
    const-string v4, "t"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_31

    .line 905
    :cond_4e
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "Embedded windows"

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v2, Llite/code/qin/MainActivity$$ExternalSyntheticLambda60;

    invoke-direct {v2, p0, v1, p1}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda60;-><init>(Llite/code/qin/MainActivity;[Ljava/lang/String;[Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 910
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method synthetic lambda$pickText$26$lite-code-qin-MainActivity(Landroid/content/DialogInterface;I)V
    .registers 5

    .line 957
    iget-object v0, p0, Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    sget-object v1, Llite/code/qin/MainActivity;->TEXT:[I

    aget p2, v1, p2

    const-string v1, "t2"

    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 958
    invoke-direct {p0}, Llite/code/qin/MainActivity;->applySettings()V

    .line 959
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method

.method synthetic lambda$pickWidth$25$lite-code-qin-MainActivity(Landroid/content/DialogInterface;I)V
    .registers 5

    .line 931
    iget-object v0, p0, Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    sget-object v1, Llite/code/qin/MainActivity;->WIDTHS:[I

    aget p2, v1, p2

    const-string v1, "w2"

    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 932
    iget-object p2, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {p2}, Landroid/webkit/WebView;->reload()V

    .line 933
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method

.method synthetic lambda$poll$42$lite-code-qin-MainActivity(Ljava/lang/String;)V
    .registers 20

    .line 0
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 2084
    const-string v2, ""

    if-nez v1, :cond_a

    move-object v1, v2

    goto :goto_10

    :cond_a
    const-string v3, "\""

    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    .line 2085
    :goto_10
    const-string v3, "ready"

    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    const-wide/16 v4, 0x0

    const/4 v6, 0x2

    const/4 v7, 0x1

    const/4 v8, 0x0

    if-eqz v3, :cond_c4

    iget-boolean v3, v0, Llite/code/qin/MainActivity;->liveFailed:Z

    if-nez v3, :cond_c4

    .line 2086
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    .line 2087
    iget-wide v11, v0, Llite/code/qin/MainActivity;->composerSeenAt:J

    cmp-long v3, v11, v4

    if-nez v3, :cond_2d

    iput-wide v9, v0, Llite/code/qin/MainActivity;->composerSeenAt:J

    .line 2091
    :cond_2d
    :try_start_2d
    const-string v3, ":"

    invoke-virtual {v1, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 2092
    aget-object v3, v1, v7

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3
    :try_end_39
    .catch Ljava/lang/Exception; {:try_start_2d .. :try_end_39} :catch_48

    .line 2093
    :try_start_39
    array-length v11, v1

    if-le v11, v6, :cond_49

    const-string v11, "1"

    aget-object v1, v1, v6

    invoke-virtual {v11, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_44
    .catch Ljava/lang/Exception; {:try_start_39 .. :try_end_44} :catch_49

    if-eqz v1, :cond_49

    move v1, v7

    goto :goto_4a

    :catch_48
    move v3, v8

    :catch_49
    :cond_49
    move v1, v8

    .line 2095
    :goto_4a
    iput-boolean v1, v0, Llite/code/qin/MainActivity;->liveComposer:Z

    .line 2096
    iget-object v1, v0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v1}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v1

    .line 2097
    iget-object v11, v0, Llite/code/qin/MainActivity;->shellUrl:Ljava/lang/String;

    if-eqz v11, :cond_57

    goto :goto_58

    :cond_57
    move-object v11, v1

    :goto_58
    invoke-direct {v0, v11}, Llite/code/qin/MainActivity;->savedLen(Ljava/lang/String;)I

    move-result v11

    .line 2098
    iget v12, v0, Llite/code/qin/MainActivity;->progress:I

    const/16 v13, 0x64

    const-wide/16 v14, 0x5dc

    if-lt v12, v13, :cond_76

    if-lez v3, :cond_76

    mul-int/lit8 v11, v11, 0x6

    div-int/lit8 v11, v11, 0xa

    if-ge v3, v11, :cond_74

    iget-wide v11, v0, Llite/code/qin/MainActivity;->composerSeenAt:J

    sub-long v11, v9, v11

    cmp-long v3, v11, v14

    if-lez v3, :cond_76

    :cond_74
    move v3, v7

    goto :goto_77

    :cond_76
    move v3, v8

    .line 2099
    :goto_77
    iget-object v11, v0, Llite/code/qin/MainActivity;->pending:Ljava/lang/String;

    if-eqz v11, :cond_96

    invoke-direct/range {p0 .. p0}, Llite/code/qin/MainActivity;->pendingUrl()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v1}, Llite/code/qin/MainActivity;->samePage(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_96

    iget-boolean v1, v0, Llite/code/qin/MainActivity;->online:Z

    if-eqz v1, :cond_94

    iget-wide v11, v0, Llite/code/qin/MainActivity;->onlineSince:J

    sub-long v11, v9, v11

    const-wide/16 v16, 0x3e8

    cmp-long v1, v11, v16

    if-lez v1, :cond_94

    goto :goto_96

    :cond_94
    move v1, v8

    goto :goto_97

    :cond_96
    :goto_96
    move v1, v7

    .line 2101
    :goto_97
    iget-object v11, v0, Llite/code/qin/MainActivity;->shell:Landroid/webkit/WebView;

    if-eqz v11, :cond_b3

    iget-boolean v11, v0, Llite/code/qin/MainActivity;->online:Z

    if-eqz v11, :cond_b1

    iget-wide v11, v0, Llite/code/qin/MainActivity;->onlineSince:J

    sub-long v11, v9, v11

    cmp-long v11, v11, v14

    if-lez v11, :cond_b1

    iget-wide v11, v0, Llite/code/qin/MainActivity;->lastShellInput:J

    sub-long/2addr v9, v11

    const-wide/16 v11, 0x4b0

    cmp-long v9, v9, v11

    if-lez v9, :cond_b1

    goto :goto_b3

    :cond_b1
    move v9, v8

    goto :goto_b4

    :cond_b3
    :goto_b3
    move v9, v7

    .line 2102
    :goto_b4
    iget-object v10, v0, Llite/code/qin/MainActivity;->shell:Landroid/webkit/WebView;

    if-eqz v10, :cond_ba

    if-eqz v3, :cond_cf

    :cond_ba
    if-eqz v1, :cond_cf

    if-eqz v9, :cond_cf

    .line 2103
    invoke-direct/range {p0 .. p0}, Llite/code/qin/MainActivity;->handOver()V

    .line 2104
    iput-boolean v8, v0, Llite/code/qin/MainActivity;->polling:Z

    return-void

    .line 2107
    :cond_c4
    const-string v3, "blocked"

    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_cf

    .line 2108
    invoke-direct {v0, v8}, Llite/code/qin/MainActivity;->hideShell(Z)V

    .line 2111
    :cond_cf
    iget-boolean v1, v0, Llite/code/qin/MainActivity;->online:Z

    if-eqz v1, :cond_f6

    iget-object v1, v0, Llite/code/qin/MainActivity;->shell:Landroid/webkit/WebView;

    if-eqz v1, :cond_f6

    iget v1, v0, Llite/code/qin/MainActivity;->reloads:I

    if-ge v1, v6, :cond_f6

    iget-wide v9, v0, Llite/code/qin/MainActivity;->loadStartedAt:J

    cmp-long v1, v9, v4

    if-lez v1, :cond_f6

    .line 2112
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iget-wide v5, v0, Llite/code/qin/MainActivity;->loadStartedAt:J

    sub-long/2addr v3, v5

    const-wide/16 v5, 0x61a8

    cmp-long v1, v3, v5

    if-lez v1, :cond_f6

    .line 2113
    iget v1, v0, Llite/code/qin/MainActivity;->reloads:I

    add-int/2addr v1, v7

    iput v1, v0, Llite/code/qin/MainActivity;->reloads:I

    .line 2114
    invoke-direct/range {p0 .. p0}, Llite/code/qin/MainActivity;->reloadLive()V

    .line 2116
    :cond_f6
    iget-object v1, v0, Llite/code/qin/MainActivity;->shell:Landroid/webkit/WebView;

    if-nez v1, :cond_10f

    iget-object v1, v0, Llite/code/qin/MainActivity;->pending:Ljava/lang/String;

    if-nez v1, :cond_10f

    iget-object v1, v0, Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "draft"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_10f

    .line 2117
    iput-boolean v8, v0, Llite/code/qin/MainActivity;->polling:Z

    return-void

    .line 2121
    :cond_10f
    iget-object v1, v0, Llite/code/qin/MainActivity;->ui:Landroid/os/Handler;

    new-instance v2, Llite/code/qin/MainActivity$$ExternalSyntheticLambda45;

    invoke-direct {v2, v0}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda45;-><init>(Llite/code/qin/MainActivity;)V

    iget-object v3, v0, Llite/code/qin/MainActivity;->shell:Landroid/webkit/WebView;

    if-nez v3, :cond_11d

    const-wide/16 v3, 0x7d0

    goto :goto_11f

    :cond_11d
    const-wide/16 v3, 0x12c

    :goto_11f
    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method synthetic lambda$replyTick$2$lite-code-qin-MainActivity(Ljava/lang/String;)V
    .registers 2

    .line 216
    invoke-direct {p0, p1}, Llite/code/qin/MainActivity;->notifyReply(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$replyTick$3$lite-code-qin-MainActivity(I)V
    .registers 2

    .line 219
    invoke-direct {p0, p1}, Llite/code/qin/MainActivity;->replyTick(I)V

    return-void
.end method

.method synthetic lambda$replyTick$4$lite-code-qin-MainActivity(ILjava/lang/String;)V
    .registers 6

    .line 205
    iget-boolean v0, p0, Llite/code/qin/MainActivity;->watching:Z

    if-eqz v0, :cond_5b

    iget v0, p0, Llite/code/qin/MainActivity;->watchGen:I

    if-eq p1, v0, :cond_9

    goto :goto_5b

    .line 207
    :cond_9
    :try_start_9
    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_d} :catch_e

    goto :goto_f

    :catch_e
    const/4 p2, -0x1

    :goto_f
    if-ltz p2, :cond_4f

    .line 209
    iget v0, p0, Llite/code/qin/MainActivity;->watchBase:I

    if-gez v0, :cond_17

    iput p2, p0, Llite/code/qin/MainActivity;->watchBase:I

    .line 210
    :cond_17
    iget v0, p0, Llite/code/qin/MainActivity;->watchLast:I

    if-ne p2, v0, :cond_20

    iget v0, p0, Llite/code/qin/MainActivity;->watchStable:I

    add-int/lit8 v0, v0, 0x1

    goto :goto_21

    :cond_20
    const/4 v0, 0x0

    :goto_21
    iput v0, p0, Llite/code/qin/MainActivity;->watchStable:I

    .line 211
    iput p2, p0, Llite/code/qin/MainActivity;->watchLast:I

    .line 212
    iget v0, p0, Llite/code/qin/MainActivity;->watchBase:I

    add-int/lit8 v1, v0, 0x14

    if-le p2, v1, :cond_4f

    iget v1, p0, Llite/code/qin/MainActivity;->watchStable:I

    const/4 v2, 0x2

    if-lt v1, v2, :cond_4f

    .line 214
    iput p2, p0, Llite/code/qin/MainActivity;->watchBase:I

    .line 215
    iget-object p2, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "(function(){var m=document.querySelector(\'main\')||document.body;return m.textContent.slice("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ").trim().slice(-160)})()"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Llite/code/qin/MainActivity$$ExternalSyntheticLambda42;

    invoke-direct {v1, p0}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda42;-><init>(Llite/code/qin/MainActivity;)V

    invoke-virtual {p2, v0, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 219
    :cond_4f
    iget-object p2, p0, Llite/code/qin/MainActivity;->ui:Landroid/os/Handler;

    new-instance v0, Llite/code/qin/MainActivity$$ExternalSyntheticLambda43;

    invoke-direct {v0, p0, p1}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda43;-><init>(Llite/code/qin/MainActivity;I)V

    const-wide/16 v1, 0x1f40

    invoke-virtual {p2, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_5b
    :goto_5b
    return-void
.end method

.method synthetic lambda$resetSiteData$28$lite-code-qin-MainActivity(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 1011
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object p1

    const/4 p2, 0x0

    .line 1012
    invoke-virtual {p1, p2}, Landroid/webkit/CookieManager;->removeAllCookies(Landroid/webkit/ValueCallback;)V

    .line 1013
    invoke-virtual {p1}, Landroid/webkit/CookieManager;->flush()V

    .line 1014
    invoke-static {}, Landroid/webkit/WebStorage;->getInstance()Landroid/webkit/WebStorage;

    move-result-object p1

    invoke-virtual {p1}, Landroid/webkit/WebStorage;->deleteAllData()V

    .line 1015
    iget-object p1, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/webkit/WebView;->clearCache(Z)V

    .line 1016
    iget-object p1, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->clearHistory()V

    .line 1017
    iget-object p1, p0, Llite/code/qin/MainActivity;->errorView:Landroid/widget/TextView;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1018
    iget-object p1, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    const-string p2, "https://claude.ai/code"

    invoke-virtual {p1, p2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$savePage$36$lite-code-qin-MainActivity(Ljava/lang/String;ZLjava/lang/String;)V
    .registers 11

    .line 1888
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p1}, Llite/code/qin/MainActivity;->pageKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "#"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 1889
    iget-object v0, p0, Llite/code/qin/MainActivity;->savedAt:Ljava/util/Map;

    invoke-static {p1}, Llite/code/qin/MainActivity;->pageKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    .line 1890
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 1891
    invoke-direct {p0, p1}, Llite/code/qin/MainActivity;->hasPage(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3f

    .line 1892
    iget-object v4, p0, Llite/code/qin/MainActivity;->lastSaveKey:Ljava/util/Map;

    invoke-static {p1}, Llite/code/qin/MainActivity;->pageKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {p3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3f

    return-void

    :cond_3f
    if-eqz v3, :cond_52

    if-nez p2, :cond_52

    if-eqz v0, :cond_52

    .line 1893
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    sub-long v3, v1, v3

    const-wide/16 v5, 0x7530

    cmp-long p2, v3, v5

    if-gez p2, :cond_52

    return-void

    .line 1894
    :cond_52
    iget-object p2, p0, Llite/code/qin/MainActivity;->lastSaveKey:Ljava/util/Map;

    invoke-static {p1}, Llite/code/qin/MainActivity;->pageKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v0, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1895
    iget-object p2, p0, Llite/code/qin/MainActivity;->savedAt:Ljava/util/Map;

    invoke-static {p1}, Llite/code/qin/MainActivity;->pageKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p2, p3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1896
    invoke-direct {p0, p1}, Llite/code/qin/MainActivity;->doSavePage(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$showGenericSheet$53$lite-code-qin-MainActivity(ZLandroid/widget/CompoundButton;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Landroid/view/View;)V
    .registers 8

    .line 2505
    invoke-direct {p0}, Llite/code/qin/MainActivity;->haptic()V

    const/4 p6, 0x1

    if-eqz p1, :cond_f

    .line 2506
    invoke-virtual {p2}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result p1

    xor-int/2addr p1, p6

    invoke-virtual {p2, p1}, Landroid/widget/CompoundButton;->setChecked(Z)V

    goto :goto_2f

    .line 2508
    :cond_f
    invoke-virtual {p2}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result p1

    if-eqz p1, :cond_16

    return-void

    .line 2509
    :cond_16
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_2f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/widget/CompoundButton;

    if-ne p3, p2, :cond_2a

    move v0, p6

    goto :goto_2b

    :cond_2a
    const/4 v0, 0x0

    :goto_2b
    invoke-virtual {p3, v0}, Landroid/widget/CompoundButton;->setChecked(Z)V

    goto :goto_1a

    .line 2511
    :cond_2f
    :goto_2f
    iget-object p1, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    if-eqz p1, :cond_5a

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "(function(id,L){var d=document;function qmt(d){var best=null;[].forEach.call(d.querySelectorAll(\'button,[role=combobox],[aria-haspopup]\'),function(b){var t=(b.innerText||b.getAttribute(\'aria-label\')||\'\');if(/\\b(opus|sonnet|haiku|fable)\\b/i.test(t)&&t.length<80&&b.offsetParent!==null){if(!best||b.hasAttribute(\'aria-haspopup\'))best=b}});return best}function qmi(d){return [].slice.call(d.querySelectorAll(\'[role=option],[role=menuitemradio],[role=menuitem],[role=radio],[data-vaul-drawer] button,[role=dialog] button,[role=listbox]>*\'))}function qml(n){return (n.innerText||\'\').trim().split(\'\\n\').map(function(x){return x.trim()}).filter(Boolean)}function qmo(d){var out=[],seen={},tb=qmt(d),tt=tb?(tb.innerText||\'\'):\'\';qmi(d).forEach(function(n){var ls=qml(n);if(!ls.length)return;var l=ls[0];if(!/\\b(opus|sonnet|haiku|fable)\\b/i.test(ls.join(\' \'))||seen[l]||l.length>60)return;seen[l]=1;var c=n.getAttribute(\'aria-checked\')===\'true\'||n.getAttribute(\'aria-selected\')===\'true\'||n.getAttribute(\'data-state\')===\'checked\'||(tt&&tt.indexOf(l)>=0);out.push({l:l,s:ls.slice(1).join(\' \').slice(0,120),c:!!c})});return out}var QSEL=\'button,[role=option],[role=menuitemradio],[role=menuitemcheckbox],[role=menuitem],[role=radio],[role=switch],[role=tab],[role=checkbox]\';var QMR=/\\b(opus|sonnet|haiku|fable)\\b/i;function qsh(d){var c=[].filter.call(d.querySelectorAll(\'[data-vaul-drawer],[role=dialog],[role=menu],[role=listbox],[data-radix-popper-content-wrapper]\'),function(n){var b=n.getBoundingClientRect();return b.width>0&&b.height>0&&b.right>0&&b.left<innerWidth&&b.bottom>0&&b.top<innerHeight});return c[c.length-1]||null}function qitems(s){var all=[].slice.call(s.querySelectorAll(QSEL));return all.filter(function(n){if(/close|dismiss|back/i.test(n.getAttribute(\'aria-label\')||\'\'))return false;var p=n.parentElement;while(p&&p!==s){if(all.indexOf(p)>=0)return false;p=p.parentElement}var l=qml(n);return l.length&&l[0].length<=40})}function qsel(n){var a=function(k){return n.getAttribute(k)},ds=a(\'data-state\');return a(\'aria-checked\')===\'true\'||a(\'aria-selected\')===\'true\'||a(\'aria-pressed\')===\'true\'||ds===\'checked\'||ds===\'on\'||ds===\'active\'||!!n.querySelector(\'[data-state=checked],[aria-checked=true]\')}function qtitle(g,s){var e=g;for(var up=0;up<4&&e&&e!==s;up++){var p=e.previousElementSibling;while(p){var t=(p.innerText||\'\').trim();if(t&&t.length<=30&&t.indexOf(\'\\n\')<0&&!p.querySelector(QSEL)&&!p.matches(QSEL))return t;p=p.previousElementSibling}e=e.parentElement}return \'\'}function qread(d){var s=qsh(d);if(!s)return null;var it=qitems(s),tb=qmt(d),tt=tb?(tb.innerText||\'\'):\'\',groups=[],keys=[],mg={t:\'Model\',k:\'radio\',i:[]};it.forEach(function(n){var ls=qml(n),l=ls[0],item={l:l,s:ls.slice(1).join(\' \').slice(0,100),c:qsel(n)},role=n.getAttribute(\'role\')||\'\';if(QMR.test(ls.join(\' \'))){if(!mg.i.some(function(x){return x.l===l}))mg.i.push(item);return}var g=n.parentElement;while(g&&g!==s&&it.filter(function(x){return g.contains(x)}).length<2)g=g.parentElement;var ix=keys.indexOf(g);if(ix<0){keys.push(g);groups.push({t:qtitle(g,s)||\'Options\',k:/switch|checkbox/.test(role)?\'toggle\':\'radio\',i:[]});ix=groups.length-1}if(!groups[ix].i.some(function(x){return x.l===l}))groups[ix].i.push(item)});if(mg.i.length&&tt){var best=null;mg.i.forEach(function(x){var k=tt.indexOf(x.l);if(k>=0&&!/[0-9.]/.test(tt.charAt(k+x.l.length)||\'\')&&(!best||x.l.length>best.l.length))best=x});if(best)mg.i.forEach(function(x){x.c=(x===best)})}var out=[];if(mg.i.length)out.push(mg);groups.forEach(function(g){if(g.i.length)out.push(g)});return out}function qmopen(d,b){window.__qdrive=1;[].forEach.call(d.body.children,function(c){c.setAttribute(\'data-qkeep\',\'\')});d.documentElement.classList.add(\'__qh\');[\'pointerdown\',\'mousedown\',\'pointerup\',\'mouseup\'].forEach(function(t){var E=(t.indexOf(\'pointer\')===0&&window.PointerEvent)?PointerEvent:MouseEvent;b.dispatchEvent(new E(t,{bubbles:true,cancelable:true,button:0,pointerId:1,pointerType:\'mouse\',isPrimary:true}))});b.click()}function qmdone(d){setTimeout(function(){d.documentElement.classList.remove(\'__qh\');window.__qdrive=0},400)}function qmclose(d){if([].some.call(d.querySelectorAll(\'[data-vaul-drawer],[role=dialog],[role=menu],[role=listbox]\'),function(n){var b=n.getBoundingClientRect();return b.width>0&&b.height>0&&b.right>0&&b.left<innerWidth&&b.bottom>0&&b.top<innerHeight})){[d.activeElement||d.body,d.body,d].forEach(function(t){t.dispatchEvent(new KeyboardEvent(\'keydown\',{key:\'Escape\',code:\'Escape\',keyCode:27,bubbles:true}))})}};var b=d.querySelector(\'[data-qtrig=\"\'+id+\'\"]\');if(!b)return \'none\';qmopen(d,b);setTimeout(function(){var s=qsh(d);if(s){var it=qitems(s);for(var k=0;k<it.length;k++){if(qml(it[k])[0]===L){it[k].click();break}}}setTimeout(function(){qmclose(d);qmdone(d)},300)},450);return \'ok\'})("

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p4}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, ","

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p5}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, ")"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    :cond_5a
    return-void
.end method

.method synthetic lambda$showGoTo$24$lite-code-qin-MainActivity([Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .registers 4

    .line 922
    aget-object p1, p1, p3

    invoke-direct {p0, p1}, Llite/code/qin/MainActivity;->goTo(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$showMenu$10$lite-code-qin-MainActivity()V
    .registers 3

    .line 780
    iget-object v0, p0, Llite/code/qin/MainActivity;->errorView:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->reload()V

    return-void
.end method

.method synthetic lambda$showMenu$11$lite-code-qin-MainActivity()V
    .registers 3

    .line 785
    const-string v0, "layout"

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1, v1}, Llite/code/qin/MainActivity;->toggle(Ljava/lang/String;ZZ)V

    return-void
.end method

.method synthetic lambda$showMenu$12$lite-code-qin-MainActivity()V
    .registers 3

    .line 786
    const-string v0, "fast3"

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1, v1}, Llite/code/qin/MainActivity;->toggle(Ljava/lang/String;ZZ)V

    return-void
.end method

.method synthetic lambda$showMenu$13$lite-code-qin-MainActivity()V
    .registers 4

    .line 0
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 787
    const-string v2, "keep"

    invoke-direct {p0, v2, v0, v1}, Llite/code/qin/MainActivity;->toggle(Ljava/lang/String;ZZ)V

    invoke-direct {p0}, Llite/code/qin/MainActivity;->updateKeepAlive()V

    return-void
.end method

.method synthetic lambda$showMenu$14$lite-code-qin-MainActivity()V
    .registers 4

    .line 789
    iget-object v0, p0, Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "block"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    xor-int/2addr v0, v2

    iput-boolean v0, p0, Llite/code/qin/MainActivity;->blockTrackers:Z

    .line 790
    iget-object v0, p0, Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-boolean v2, p0, Llite/code/qin/MainActivity;->blockTrackers:Z

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 791
    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->reload()V

    return-void
.end method

.method synthetic lambda$showMenu$15$lite-code-qin-MainActivity()V
    .registers 4

    .line 0
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 794
    const-string v2, "pan"

    invoke-direct {p0, v2, v0, v1}, Llite/code/qin/MainActivity;->toggle(Ljava/lang/String;ZZ)V

    .line 795
    invoke-direct {p0}, Llite/code/qin/MainActivity;->applyKeyboardMode()V

    .line 796
    iget-object v0, p0, Llite/code/qin/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->requestApplyInsets()V

    return-void
.end method

.method synthetic lambda$showMenu$16$lite-code-qin-MainActivity()V
    .registers 2

    .line 798
    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_15

    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-direct {p0, v0}, Llite/code/qin/MainActivity;->openExternal(Landroid/net/Uri;)V

    :cond_15
    return-void
.end method

.method synthetic lambda$showMenu$17$lite-code-qin-MainActivity()V
    .registers 3

    .line 799
    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->clearCache(Z)V

    invoke-static {}, Ljava/lang/System;->gc()V

    const-string v0, "Memory cache cleared"

    invoke-direct {p0, v0}, Llite/code/qin/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$showMenu$18$lite-code-qin-MainActivity()V
    .registers 3

    .line 802
    new-instance v0, Landroid/content/Intent;

    const-class v1, Llite/code/qin/KeepAlive;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Llite/code/qin/MainActivity;->stopService(Landroid/content/Intent;)Z

    invoke-virtual {p0}, Llite/code/qin/MainActivity;->finishAndRemoveTask()V

    return-void
.end method

.method synthetic lambda$showModelPicker$50$lite-code-qin-MainActivity()V
    .registers 4

    .line 2238
    iget-object v0, p0, Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "sheet"

    const-string v2, "[]"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_14

    invoke-direct {p0}, Llite/code/qin/MainActivity;->showModelPicker()V

    goto :goto_19

    .line 2239
    :cond_14
    const-string v0, "Couldn\'t read the model list. Try again in a moment."

    invoke-direct {p0, v0}, Llite/code/qin/MainActivity;->toast(Ljava/lang/String;)V

    :goto_19
    return-void
.end method

.method synthetic lambda$showModelPicker$51$lite-code-qin-MainActivity(ZLandroid/widget/CompoundButton;[Ljava/util/List;ILjava/lang/String;Ljava/lang/String;Landroid/view/View;)V
    .registers 8

    .line 2323
    invoke-direct {p0}, Llite/code/qin/MainActivity;->haptic()V

    const/4 p7, 0x1

    if-eqz p1, :cond_f

    .line 2325
    invoke-virtual {p2}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result p1

    xor-int/2addr p1, p7

    invoke-virtual {p2, p1}, Landroid/widget/CompoundButton;->setChecked(Z)V

    goto :goto_31

    .line 2327
    :cond_f
    invoke-virtual {p2}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result p1

    if-eqz p1, :cond_16

    return-void

    .line 2328
    :cond_16
    aget-object p1, p3, p4

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_31

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/widget/CompoundButton;

    if-ne p3, p2, :cond_2c

    move p4, p7

    goto :goto_2d

    :cond_2c
    const/4 p4, 0x0

    :goto_2d
    invoke-virtual {p3, p4}, Landroid/widget/CompoundButton;->setChecked(Z)V

    goto :goto_1c

    .line 2330
    :cond_31
    :goto_31
    invoke-direct {p0, p5, p6}, Llite/code/qin/MainActivity;->choose(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$showModelPicker$52$lite-code-qin-MainActivity(Landroid/content/DialogInterface;)V
    .registers 2

    .line 0
    const/4 p1, 0x0

    .line 2343
    iput-object p1, p0, Llite/code/qin/MainActivity;->pickerDlg:Landroid/app/AlertDialog;

    iput-object p1, p0, Llite/code/qin/MainActivity;->pickerHead:Landroid/widget/TextView;

    iget-object p1, p0, Llite/code/qin/MainActivity;->pickerMarks:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->clear()V

    return-void
.end method

.method synthetic lambda$showShell$39$lite-code-qin-MainActivity(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 0
    const/4 v0, 0x0

    .line 1957
    iput-boolean v0, p0, Llite/code/qin/MainActivity;->shellLoading:Z

    if-eqz p1, :cond_e

    .line 1958
    invoke-virtual {p0}, Llite/code/qin/MainActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_e

    invoke-direct {p0, p1, p2}, Llite/code/qin/MainActivity;->attachShell(Ljava/lang/String;Ljava/lang/String;)V

    :cond_e
    return-void
.end method

.method synthetic lambda$showShell$40$lite-code-qin-MainActivity(Ljava/lang/String;)V
    .registers 5

    .line 1955
    invoke-direct {p0, p1}, Llite/code/qin/MainActivity;->readPage(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1956
    iget-object v1, p0, Llite/code/qin/MainActivity;->ui:Landroid/os/Handler;

    new-instance v2, Llite/code/qin/MainActivity$$ExternalSyntheticLambda56;

    invoke-direct {v2, p0, v0, p1}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda56;-><init>(Llite/code/qin/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$startReplyWatch$1$lite-code-qin-MainActivity(I)V
    .registers 2

    .line 193
    invoke-direct {p0, p1}, Llite/code/qin/MainActivity;->replyTick(I)V

    return-void
.end method

.method synthetic lambda$transferDraft$47$lite-code-qin-MainActivity()V
    .registers 2

    .line 0
    const/4 v0, 0x1

    .line 2204
    invoke-direct {p0, v0}, Llite/code/qin/MainActivity;->hideShell(Z)V

    return-void
.end method

.method synthetic lambda$transferDraft$48$lite-code-qin-MainActivity(I)V
    .registers 2

    .line 0
    add-int/lit8 p1, p1, 0x1

    .line 2206
    invoke-direct {p0, p1}, Llite/code/qin/MainActivity;->transferDraft(I)V

    return-void
.end method

.method synthetic lambda$transferDraft$49$lite-code-qin-MainActivity(ILjava/lang/String;)V
    .registers 6

    .line 0
    if-eqz p2, :cond_30

    .line 2201
    const-string v0, "ok"

    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_30

    .line 2202
    iget-object p1, p0, Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "draft"

    invoke-interface {p1, p2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "draftUrl"

    invoke-interface {p1, p2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2203
    const-string p1, ""

    iput-object p1, p0, Llite/code/qin/MainActivity;->shellDraft:Ljava/lang/String;

    .line 2204
    iget-object p1, p0, Llite/code/qin/MainActivity;->ui:Landroid/os/Handler;

    new-instance p2, Llite/code/qin/MainActivity$$ExternalSyntheticLambda50;

    invoke-direct {p2, p0}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda50;-><init>(Llite/code/qin/MainActivity;)V

    const-wide/16 v0, 0x78

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_44

    :cond_30
    const/16 p2, 0x8

    if-ge p1, p2, :cond_41

    .line 2206
    iget-object p2, p0, Llite/code/qin/MainActivity;->ui:Landroid/os/Handler;

    new-instance v0, Llite/code/qin/MainActivity$$ExternalSyntheticLambda51;

    invoke-direct {v0, p0, p1}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda51;-><init>(Llite/code/qin/MainActivity;I)V

    const-wide/16 v1, 0x190

    invoke-virtual {p2, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_44

    .line 2208
    :cond_41
    invoke-direct {p0}, Llite/code/qin/MainActivity;->startPolling()V

    :goto_44
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 7

    const/4 v0, 0x7

    if-ne p1, v0, :cond_49

    .line 686
    iget-object v0, p0, Llite/code/qin/MainActivity;->fileCb:Landroid/webkit/ValueCallback;

    if-nez v0, :cond_8

    goto :goto_49

    :cond_8
    const/4 p1, -0x1

    const/4 v0, 0x0

    if-ne p2, p1, :cond_40

    if-eqz p3, :cond_40

    .line 692
    invoke-virtual {p3}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    move-result-object p1

    const/4 p2, 0x0

    if-eqz p1, :cond_30

    .line 693
    invoke-virtual {p1}, Landroid/content/ClipData;->getItemCount()I

    move-result v1

    if-lez v1, :cond_30

    .line 694
    invoke-virtual {p1}, Landroid/content/ClipData;->getItemCount()I

    move-result p3

    new-array v1, p3, [Landroid/net/Uri;

    :goto_21
    if-ge p2, p3, :cond_41

    .line 695
    invoke-virtual {p1, p2}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/ClipData$Item;->getUri()Landroid/net/Uri;

    move-result-object v2

    aput-object v2, v1, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_21

    .line 696
    :cond_30
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_40

    const/4 p1, 0x1

    .line 697
    new-array v1, p1, [Landroid/net/Uri;

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    aput-object p1, v1, p2

    goto :goto_41

    :cond_40
    move-object v1, v0

    .line 700
    :cond_41
    :goto_41
    iget-object p1, p0, Llite/code/qin/MainActivity;->fileCb:Landroid/webkit/ValueCallback;

    invoke-interface {p1, v1}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    .line 701
    iput-object v0, p0, Llite/code/qin/MainActivity;->fileCb:Landroid/webkit/ValueCallback;

    return-void

    .line 687
    :cond_49
    :goto_49
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 2

    .line 302
    invoke-super {p0, p1}, Landroid/app/Activity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 304
    invoke-direct {p0}, Llite/code/qin/MainActivity;->applySettings()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 10

    .line 99
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const/4 v0, 0x0

    .line 100
    invoke-virtual {p0, v0}, Llite/code/qin/MainActivity;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v1

    iput-object v1, p0, Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;

    .line 101
    const-string v2, "block"

    const/4 v3, 0x1

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Llite/code/qin/MainActivity;->blockTrackers:Z

    .line 102
    iget-object v1, p0, Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "soft"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 103
    invoke-direct {p0}, Llite/code/qin/MainActivity;->migratePages()V

    .line 104
    iget-object v1, p0, Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "pending"

    const/4 v4, 0x0

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Llite/code/qin/MainActivity;->pending:Ljava/lang/String;

    .line 106
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Llite/code/qin/MainActivity;->root:Landroid/widget/FrameLayout;

    .line 107
    invoke-direct {p0}, Llite/code/qin/MainActivity;->bgColor()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 109
    new-instance v1, Landroid/widget/ProgressBar;

    const v2, 0x1010078

    invoke-direct {v1, p0, v4, v2}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    iput-object v1, p0, Llite/code/qin/MainActivity;->bar:Landroid/widget/ProgressBar;

    .line 110
    invoke-virtual {v1, v0}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 111
    iget-object v1, p0, Llite/code/qin/MainActivity;->bar:Landroid/widget/ProgressBar;

    const/16 v2, 0x64

    invoke-virtual {v1, v2}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 112
    iget-object v1, p0, Llite/code/qin/MainActivity;->bar:Landroid/widget/ProgressBar;

    const v2, -0x2688a9

    invoke-static {v2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ProgressBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    .line 113
    iget-object v1, p0, Llite/code/qin/MainActivity;->bar:Landroid/widget/ProgressBar;

    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ProgressBar;->setProgressBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 114
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, 0x3

    .line 115
    invoke-direct {p0, v2}, Llite/code/qin/MainActivity;->dp(I)I

    move-result v5

    const/16 v6, 0x30

    const/4 v7, -0x1

    invoke-direct {v1, v7, v5, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 116
    invoke-direct {p0, v3}, Llite/code/qin/MainActivity;->dp(I)I

    move-result v5

    neg-int v5, v5

    iput v5, v1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 117
    iget-object v5, p0, Llite/code/qin/MainActivity;->bar:Landroid/widget/ProgressBar;

    invoke-virtual {v5, v1}, Landroid/widget/ProgressBar;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 119
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Llite/code/qin/MainActivity;->errorView:Landroid/widget/TextView;

    .line 120
    const-string v5, "Can\'t reach claude.ai\n\nPress OK / tap to retry"

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 121
    iget-object v1, p0, Llite/code/qin/MainActivity;->errorView:Landroid/widget/TextView;

    const/16 v5, 0x11

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 122
    iget-object v1, p0, Llite/code/qin/MainActivity;->errorView:Landroid/widget/TextView;

    const/high16 v5, 0x41800000    # 16.0f

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 123
    iget-object v1, p0, Llite/code/qin/MainActivity;->errorView:Landroid/widget/TextView;

    invoke-direct {p0}, Llite/code/qin/MainActivity;->isNight()Z

    move-result v5

    if-eqz v5, :cond_a6

    const v5, -0x171924

    goto :goto_a9

    :cond_a6
    const v5, -0xc2c2c6

    :goto_a9
    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 124
    iget-object v1, p0, Llite/code/qin/MainActivity;->errorView:Landroid/widget/TextView;

    invoke-direct {p0}, Llite/code/qin/MainActivity;->bgColor()I

    move-result v5

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 125
    iget-object v1, p0, Llite/code/qin/MainActivity;->errorView:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 126
    iget-object v1, p0, Llite/code/qin/MainActivity;->errorView:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setClickable(Z)V

    .line 127
    iget-object v1, p0, Llite/code/qin/MainActivity;->errorView:Landroid/widget/TextView;

    const/16 v3, 0x8

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 128
    iget-object v1, p0, Llite/code/qin/MainActivity;->errorView:Landroid/widget/TextView;

    new-instance v3, Llite/code/qin/MainActivity$$ExternalSyntheticLambda9;

    invoke-direct {v3, p0}, Llite/code/qin/MainActivity$$ExternalSyntheticLambda9;-><init>(Llite/code/qin/MainActivity;)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 130
    invoke-direct {p0}, Llite/code/qin/MainActivity;->createWebView()V

    .line 131
    iget-object v1, p0, Llite/code/qin/MainActivity;->root:Landroid/widget/FrameLayout;

    iget-object v3, p0, Llite/code/qin/MainActivity;->bar:Landroid/widget/ProgressBar;

    invoke-virtual {v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 132
    iget-object v1, p0, Llite/code/qin/MainActivity;->root:Landroid/widget/FrameLayout;

    iget-object v3, p0, Llite/code/qin/MainActivity;->errorView:Landroid/widget/TextView;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 133
    invoke-direct {p0}, Llite/code/qin/MainActivity;->buildPill()V

    .line 134
    iget-object v1, p0, Llite/code/qin/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {p0, v1}, Llite/code/qin/MainActivity;->setContentView(Landroid/view/View;)V

    .line 135
    invoke-direct {p0}, Llite/code/qin/MainActivity;->applyKeyboardMode()V

    .line 136
    invoke-direct {p0}, Llite/code/qin/MainActivity;->registerNetwork()V

    if-eqz p1, :cond_fe

    .line 138
    iget-object v1, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v1, p1}, Landroid/webkit/WebView;->restoreState(Landroid/os/Bundle;)Landroid/webkit/WebBackForwardList;

    move-result-object p1

    if-nez p1, :cond_10e

    .line 139
    :cond_fe
    invoke-direct {p0}, Llite/code/qin/MainActivity;->showShell()Z

    .line 140
    iget-object p1, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {p0}, Llite/code/qin/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-direct {p0, v1}, Llite/code/qin/MainActivity;->urlFrom(Landroid/content/Intent;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 142
    :cond_10e
    invoke-direct {p0}, Llite/code/qin/MainActivity;->startPolling()V

    .line 143
    invoke-virtual {p0}, Llite/code/qin/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-direct {p0, p1}, Llite/code/qin/MainActivity;->handleShared(Landroid/content/Intent;)Z

    .line 144
    invoke-direct {p0}, Llite/code/qin/MainActivity;->checkWebView()V

    .line 145
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt p1, v1, :cond_130

    .line 146
    const-string p1, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {p0, p1}, Llite/code/qin/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_130

    .line 147
    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, v2}, Llite/code/qin/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    .line 149
    :cond_130
    iget-object p1, p0, Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "barColor"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    if-eqz p1, :cond_148

    .line 151
    invoke-virtual {p0}, Llite/code/qin/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 152
    invoke-virtual {p0}, Llite/code/qin/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 154
    :cond_148
    new-instance v0, Landroid/app/ActivityManager$TaskDescription;

    if-eqz p1, :cond_14d

    goto :goto_151

    :cond_14d
    invoke-direct {p0}, Llite/code/qin/MainActivity;->bgColor()I

    move-result p1

    :goto_151
    invoke-direct {v0, v4, v4, p1}, Landroid/app/ActivityManager$TaskDescription;-><init>(Ljava/lang/String;Landroid/graphics/Bitmap;I)V

    invoke-virtual {p0, v0}, Llite/code/qin/MainActivity;->setTaskDescription(Landroid/app/ActivityManager$TaskDescription;)V

    return-void
.end method

.method protected onDestroy()V
    .registers 4

    .line 286
    invoke-virtual {p0}, Llite/code/qin/MainActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_10

    new-instance v0, Landroid/content/Intent;

    const-class v1, Llite/code/qin/KeepAlive;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Llite/code/qin/MainActivity;->stopService(Landroid/content/Intent;)Z

    .line 287
    :cond_10
    iget-object v0, p0, Llite/code/qin/MainActivity;->netCb:Landroid/net/ConnectivityManager$NetworkCallback;

    if-eqz v0, :cond_21

    .line 288
    :try_start_14
    const-class v0, Landroid/net/ConnectivityManager;

    invoke-virtual {p0, v0}, Llite/code/qin/MainActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    iget-object v1, p0, Llite/code/qin/MainActivity;->netCb:Landroid/net/ConnectivityManager$NetworkCallback;

    invoke-virtual {v0, v1}, Landroid/net/ConnectivityManager;->unregisterNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_21} :catch_21

    .line 290
    :catch_21
    :cond_21
    iget-object v0, p0, Llite/code/qin/MainActivity;->shell:Landroid/webkit/WebView;

    const/4 v1, 0x0

    if-eqz v0, :cond_32

    iget-object v2, p0, Llite/code/qin/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v0}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    iget-object v0, p0, Llite/code/qin/MainActivity;->shell:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V

    iput-object v1, p0, Llite/code/qin/MainActivity;->shell:Landroid/webkit/WebView;

    .line 291
    :cond_32
    iget-object v0, p0, Llite/code/qin/MainActivity;->spareShell:Landroid/webkit/WebView;

    if-eqz v0, :cond_42

    iget-object v2, p0, Llite/code/qin/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v0}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    iget-object v0, p0, Llite/code/qin/MainActivity;->spareShell:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V

    iput-object v1, p0, Llite/code/qin/MainActivity;->spareShell:Landroid/webkit/WebView;

    .line 292
    :cond_42
    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_52

    .line 293
    iget-object v2, p0, Llite/code/qin/MainActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v0}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 294
    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V

    .line 295
    iput-object v1, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    .line 297
    :cond_52
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .registers 5

    const/4 v0, 0x4

    const/4 v1, 0x1

    if-ne p1, v0, :cond_8

    .line 709
    invoke-virtual {p2}, Landroid/view/KeyEvent;->startTracking()V

    return v1

    :cond_8
    const/16 v0, 0x52

    if-ne p1, v0, :cond_10

    .line 713
    invoke-direct {p0}, Llite/code/qin/MainActivity;->showMenu()V

    return v1

    .line 716
    :cond_10
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public onKeyLongPress(ILandroid/view/KeyEvent;)Z
    .registers 4

    const/4 v0, 0x4

    if-ne p1, v0, :cond_10

    const/4 p1, 0x1

    .line 722
    iput-boolean p1, p0, Llite/code/qin/MainActivity;->longBack:Z

    .line 723
    iget-object p2, p0, Llite/code/qin/MainActivity;->root:Landroid/widget/FrameLayout;

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroid/widget/FrameLayout;->performHapticFeedback(I)Z

    .line 724
    invoke-direct {p0}, Llite/code/qin/MainActivity;->showMenu()V

    return p1

    .line 727
    :cond_10
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyLongPress(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .registers 4

    const/4 v0, 0x4

    if-ne p1, v0, :cond_1c

    .line 733
    iget-boolean p1, p0, Llite/code/qin/MainActivity;->longBack:Z

    const/4 v0, 0x1

    if-eqz p1, :cond_c

    const/4 p1, 0x0

    .line 734
    iput-boolean p1, p0, Llite/code/qin/MainActivity;->longBack:Z

    return v0

    .line 737
    :cond_c
    invoke-virtual {p2}, Landroid/view/KeyEvent;->isTracking()Z

    move-result p1

    if-eqz p1, :cond_1b

    invoke-virtual {p2}, Landroid/view/KeyEvent;->isCanceled()Z

    move-result p1

    if-nez p1, :cond_1b

    invoke-direct {p0}, Llite/code/qin/MainActivity;->goBack()V

    :cond_1b
    return v0

    .line 740
    :cond_1c
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .registers 3

    .line 246
    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V

    .line 247
    invoke-direct {p0, p1}, Llite/code/qin/MainActivity;->handleShared(Landroid/content/Intent;)Z

    move-result v0

    if-eqz v0, :cond_a

    return-void

    .line 248
    :cond_a
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_1f

    .line 249
    invoke-static {p1}, Llite/code/qin/MainActivity;->isInternal(Landroid/net/Uri;)Z

    move-result v0

    if-eqz v0, :cond_1f

    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    :cond_1f
    return-void
.end method

.method protected onPause()V
    .registers 4

    .line 267
    iget-object v0, p0, Llite/code/qin/MainActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Llite/code/qin/MainActivity;->settleSaver:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x1

    .line 268
    invoke-direct {p0, v0}, Llite/code/qin/MainActivity;->savePage(Z)V

    .line 269
    iget-object v0, p0, Llite/code/qin/MainActivity;->shell:Landroid/webkit/WebView;

    if-eqz v0, :cond_20

    iget-object v0, p0, Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "draft"

    iget-object v2, p0, Llite/code/qin/MainActivity;->shellDraft:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 270
    :cond_20
    invoke-direct {p0}, Llite/code/qin/MainActivity;->startReplyWatch()V

    .line 273
    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_2a

    invoke-virtual {v0}, Landroid/webkit/WebView;->onPause()V

    .line 274
    :cond_2a
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/webkit/CookieManager;->flush()V

    .line 275
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    return-void
.end method

.method protected onResume()V
    .registers 5

    .line 254
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 255
    invoke-direct {p0}, Llite/code/qin/MainActivity;->stopReplyWatch()V

    .line 256
    iget-object v0, p0, Llite/code/qin/MainActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Llite/code/qin/MainActivity;->settleSaver:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 257
    iget-object v0, p0, Llite/code/qin/MainActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Llite/code/qin/MainActivity;->settleSaver:Ljava/lang/Runnable;

    const-wide/16 v2, 0xbb8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 258
    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_22

    .line 259
    invoke-virtual {v0}, Landroid/webkit/WebView;->resumeTimers()V

    .line 260
    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->onResume()V

    .line 262
    :cond_22
    invoke-direct {p0}, Llite/code/qin/MainActivity;->updateKeepAlive()V

    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .registers 3

    .line 280
    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 281
    iget-object v0, p0, Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_a

    invoke-virtual {v0, p1}, Landroid/webkit/WebView;->saveState(Landroid/os/Bundle;)Landroid/webkit/WebBackForwardList;

    :cond_a
    return-void
.end method
