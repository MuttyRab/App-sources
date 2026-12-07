.class Llite/code/qin/MainActivity$5;
.super Landroid/webkit/WebViewClient;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Llite/code/qin/MainActivity;->attachShell(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Llite/code/qin/MainActivity;


# direct methods
.method constructor <init>(Llite/code/qin/MainActivity;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1998
    iput-object p1, p0, Llite/code/qin/MainActivity$5;->this$0:Llite/code/qin/MainActivity;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .registers 5

    .line 2030
    iget-object p2, p0, Llite/code/qin/MainActivity$5;->this$0:Llite/code/qin/MainActivity;

    # invokes: Llite/code/qin/MainActivity;->pendingChoices()Lorg/json/JSONObject;
    invoke-static {p2}, Llite/code/qin/MainActivity;->access$5800(Llite/code/qin/MainActivity;)Lorg/json/JSONObject;

    move-result-object p2

    const-string v0, "Model"

    const-string v1, ""

    invoke-virtual {p2, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 2031
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "(function(draft,model){var d=document;function qsc(d){var out=[];[].forEach.call(d.querySelectorAll(\'*\'),function(n){if(n.scrollHeight>n.clientHeight+40&&n.clientHeight>80){var s=getComputedStyle(n).overflowY;if(s===\'auto\'||s===\'scroll\')out.push(n)}});return out};function qmt(d){var best=null;[].forEach.call(d.querySelectorAll(\'button,[role=combobox],[aria-haspopup]\'),function(b){var t=(b.innerText||b.getAttribute(\'aria-label\')||\'\');if(/\\b(opus|sonnet|haiku|fable)\\b/i.test(t)&&t.length<80&&b.offsetParent!==null){if(!best||b.hasAttribute(\'aria-haspopup\'))best=b}});return best}function qmi(d){return [].slice.call(d.querySelectorAll(\'[role=option],[role=menuitemradio],[role=menuitem],[role=radio],[data-vaul-drawer] button,[role=dialog] button,[role=listbox]>*\'))}function qml(n){return (n.innerText||\'\').trim().split(\'\\n\').map(function(x){return x.trim()}).filter(Boolean)}function qmo(d){var out=[],seen={},tb=qmt(d),tt=tb?(tb.innerText||\'\'):\'\';qmi(d).forEach(function(n){var ls=qml(n);if(!ls.length)return;var l=ls[0];if(!/\\b(opus|sonnet|haiku|fable)\\b/i.test(ls.join(\' \'))||seen[l]||l.length>60)return;seen[l]=1;var c=n.getAttribute(\'aria-checked\')===\'true\'||n.getAttribute(\'aria-selected\')===\'true\'||n.getAttribute(\'data-state\')===\'checked\'||(tt&&tt.indexOf(l)>=0);out.push({l:l,s:ls.slice(1).join(\' \').slice(0,120),c:!!c})});return out}var QSEL=\'button,[role=option],[role=menuitemradio],[role=menuitemcheckbox],[role=menuitem],[role=radio],[role=switch],[role=tab],[role=checkbox]\';var QMR=/\\b(opus|sonnet|haiku|fable)\\b/i;function qsh(d){var c=[].filter.call(d.querySelectorAll(\'[data-vaul-drawer],[role=dialog],[role=menu],[role=listbox],[data-radix-popper-content-wrapper]\'),function(n){var b=n.getBoundingClientRect();return b.width>0&&b.height>0&&b.right>0&&b.left<innerWidth&&b.bottom>0&&b.top<innerHeight});return c[c.length-1]||null}function qitems(s){var all=[].slice.call(s.querySelectorAll(QSEL));return all.filter(function(n){if(/close|dismiss|back/i.test(n.getAttribute(\'aria-label\')||\'\'))return false;var p=n.parentElement;while(p&&p!==s){if(all.indexOf(p)>=0)return false;p=p.parentElement}var l=qml(n);return l.length&&l[0].length<=40})}function qsel(n){var a=function(k){return n.getAttribute(k)},ds=a(\'data-state\');return a(\'aria-checked\')===\'true\'||a(\'aria-selected\')===\'true\'||a(\'aria-pressed\')===\'true\'||ds===\'checked\'||ds===\'on\'||ds===\'active\'||!!n.querySelector(\'[data-state=checked],[aria-checked=true]\')}function qtitle(g,s){var e=g;for(var up=0;up<4&&e&&e!==s;up++){var p=e.previousElementSibling;while(p){var t=(p.innerText||\'\').trim();if(t&&t.length<=30&&t.indexOf(\'\\n\')<0&&!p.querySelector(QSEL)&&!p.matches(QSEL))return t;p=p.previousElementSibling}e=e.parentElement}return \'\'}function qread(d){var s=qsh(d);if(!s)return null;var it=qitems(s),tb=qmt(d),tt=tb?(tb.innerText||\'\'):\'\',groups=[],keys=[],mg={t:\'Model\',k:\'radio\',i:[]};it.forEach(function(n){var ls=qml(n),l=ls[0],item={l:l,s:ls.slice(1).join(\' \').slice(0,100),c:qsel(n)},role=n.getAttribute(\'role\')||\'\';if(QMR.test(ls.join(\' \'))){if(!mg.i.some(function(x){return x.l===l}))mg.i.push(item);return}var g=n.parentElement;while(g&&g!==s&&it.filter(function(x){return g.contains(x)}).length<2)g=g.parentElement;var ix=keys.indexOf(g);if(ix<0){keys.push(g);groups.push({t:qtitle(g,s)||\'Options\',k:/switch|checkbox/.test(role)?\'toggle\':\'radio\',i:[]});ix=groups.length-1}if(!groups[ix].i.some(function(x){return x.l===l}))groups[ix].i.push(item)});if(mg.i.length&&tt){var best=null;mg.i.forEach(function(x){var k=tt.indexOf(x.l);if(k>=0&&!/[0-9.]/.test(tt.charAt(k+x.l.length)||\'\')&&(!best||x.l.length>best.l.length))best=x});if(best)mg.i.forEach(function(x){x.c=(x===best)})}var out=[];if(mg.i.length)out.push(mg);groups.forEach(function(g){if(g.i.length)out.push(g)});return out}function qmopen(d,b){window.__qdrive=1;[].forEach.call(d.body.children,function(c){c.setAttribute(\'data-qkeep\',\'\')});d.documentElement.classList.add(\'__qh\');[\'pointerdown\',\'mousedown\',\'pointerup\',\'mouseup\'].forEach(function(t){var E=(t.indexOf(\'pointer\')===0&&window.PointerEvent)?PointerEvent:MouseEvent;b.dispatchEvent(new E(t,{bubbles:true,cancelable:true,button:0,pointerId:1,pointerType:\'mouse\',isPrimary:true}))});b.click()}function qmdone(d){setTimeout(function(){d.documentElement.classList.remove(\'__qh\');window.__qdrive=0},400)}function qmclose(d){if([].some.call(d.querySelectorAll(\'[data-vaul-drawer],[role=dialog],[role=menu],[role=listbox]\'),function(n){var b=n.getBoundingClientRect();return b.width>0&&b.height>0&&b.right>0&&b.left<innerWidth&&b.bottom>0&&b.top<innerHeight})){[d.activeElement||d.body,d.body,d].forEach(function(t){t.dispatchEvent(new KeyboardEvent(\'keydown\',{key:\'Escape\',code:\'Escape\',keyCode:27,bubbles:true}))})}};var mt=qmt(d);if(mt){mt.removeAttribute(\'disabled\');mt.addEventListener(\'click\',function(ev){ev.preventDefault();ev.stopPropagation();QinShell.pickModel()},true)}window.__qSetModel=function(L){var b=qmt(d);if(!b)return;var w=d.createTreeWalker(b,NodeFilter.SHOW_TEXT),n;while(n=w.nextNode()){if(/\\b(opus|sonnet|haiku|fable)\\b/i.test(n.nodeValue)){n.nodeValue=L;return}}};if(model)window.__qSetModel(model);window.__qSetDraft=function(t){if(e.tagName===\'TEXTAREA\')e.value=t;else{ph();e.innerText=t}QinShell.draft(t)};[].forEach.call(d.querySelectorAll(\'[data-qs]\'),function(n){n.scrollTop=+n.getAttribute(\'data-qs\')});var els=[].slice.call(d.querySelectorAll(\'textarea,[contenteditable=\"true\"]\')).filter(function(x){return x.offsetParent!==null});var e=els[els.length-1];if(!e)return;function txt(){return e.tagName===\'TEXTAREA\'?e.value:e.innerText}function ph(){e.classList.remove(\'is-empty\',\'is-editor-empty\');[].forEach.call(e.querySelectorAll(\'.is-empty,.is-editor-empty,[data-placeholder]\'),function(n){n.classList.remove(\'is-empty\',\'is-editor-empty\');n.removeAttribute(\'data-placeholder\')})}function clr(){if(e.tagName===\'TEXTAREA\')e.value=\'\';else e.innerHTML=\'<p><br></p>\'}if(e.tagName===\'TEXTAREA\'){e.removeAttribute(\'disabled\');e.removeAttribute(\'readonly\');}if(draft){if(e.tagName===\'TEXTAREA\')e.value=draft;else{ph();e.innerText=draft}}e.addEventListener(\'input\',function(){ph();QinShell.draft(txt())});var scope=e.closest(\'form\')||e.parentElement.parentElement.parentElement||d;var b=scope.querySelector(\'button[aria-label*=\"send\" i],button[type=submit]\')||d.querySelector(\'button[aria-label*=\"send\" i]\');function go(ev){if(ev){ev.preventDefault();ev.stopPropagation()}var t=txt().trim();if(!t)return;QinShell.send(t);QinShell.draft(\'\');clr();var sc=qsc(d).sort(function(a,b){return b.clientHeight-a.clientHeight})[0]||d.scrollingElement;var m=d.createElement(\'div\');m.textContent=t;m.style.cssText=\'margin:12px 12px 12px auto;max-width:85%;width:fit-content;padding:10px 14px;border-radius:16px;background:rgba(128,128,128,.2);white-space:pre-wrap;overflow-wrap:anywhere;font-size:1rem\';(sc.firstElementChild&&sc!==d.scrollingElement?sc.firstElementChild:d.body).appendChild(m);sc.scrollTop=sc.scrollHeight}if(b){b.removeAttribute(\'disabled\');b.disabled=false;b.addEventListener(\'click\',go,true)}var f=e.closest(\'form\');if(f)f.addEventListener(\'submit\',go,true);})("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Llite/code/qin/MainActivity$5;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->shellDraft:Ljava/lang/String;
    invoke-static {v1}, Llite/code/qin/MainActivity;->access$4800(Llite/code/qin/MainActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ")"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 2032
    const-string p2, "(function(){var w=window;w.__qF=true;var QPOP=\'[data-vaul-drawer],[role=dialog],[role=menu],[role=listbox],[data-radix-popper-content-wrapper]\';var qpop=function(d){return [].some.call(d.querySelectorAll(QPOP),function(n){var b=n.getBoundingClientRect();return b.width>0&&b.height>0&&b.right>0&&b.left<innerWidth&&b.bottom>0&&b.top<innerHeight})};var qbusy=function(){return Date.now()-(w.__qTapAt||0)<2500||qpop(document)};if(!w.__qTapL){w.__qTapL=1;[\'pointerdown\',\'touchstart\'].forEach(function(t){document.addEventListener(t,function(){w.__qTapAt=Date.now()},true)})}var qmods=[],qtimers=[];function qset(n,props){if(!n.__qo){n.__qo=1;qmods.push([n,n.getAttribute(\'style\')])}for(var k in props)n.style.setProperty(k,props[k],\'important\')}function qreset(){qmods.forEach(function(m){var n=m[0];n.__qo=0;n.__qf=0;if(m[1]===null)n.removeAttribute(\'style\');else n.setAttribute(\'style\',m[1])});qmods=[]}w.__qmodsGet=function(){return qmods};w.__qFixNow=function(){qfix()};function qfix(){var d=document,vh=w.innerHeight,vw=w.innerWidth;if(!d.body||vh<50||w.__qL===false)return;if(/^(Just a moment|Attention Required)/.test(d.title))return;if(qbusy()){clearTimeout(w.__qDefT);w.__qDefT=setTimeout(qfix,1500);return}var comp=[].some.call(d.querySelectorAll(\'textarea,[contenteditable=\"true\"]\'),function(x){if(x.offsetParent===null)return false;var b=x.getBoundingClientRect();return b.bottom>0&&b.top<vh&&b.right>0&&b.left<vw&&b.width>vw*0.4});var pth=location.pathname;comp=comp||/^\\/(chat|new)(\\/|$)/.test(pth)||/^\\/code\\/?$/.test(pth)||/^\\/code\\/(session_|[0-9a-f]{8}-)/.test(pth)||/^\\/project\\/[^\\/]+\\/?$/.test(pth);var rf=parseFloat(getComputedStyle(d.body).fontSize)||16;[].forEach.call(d.querySelectorAll(\'[role=tablist],[role=radiogroup]\'),function(t){if(t.__qf)return;var tr=t.getBoundingClientRect();if(t.scrollWidth<=t.clientWidth+2&&tr.left>=-1&&tr.right<=vw+1)return;t.__qf=1;qset(t,{\'overflow-x\':\'auto\',\'justify-content\':\'flex-start\',\'max-width\':\'100%\',\'flex-wrap\':\'nowrap\',\'scrollbar-width\':\'none\'});if(tr.left<-1)qset(t,{\'margin-left\':\'0\',\'margin-right\':\'0\'});[].forEach.call(t.children,function(k){qset(k,{\'flex-shrink\':\'0\'})});if(t.parentElement)qset(t.parentElement,{\'max-width\':\'100%\',\'min-width\':\'0\'})});var all=comp?d.querySelectorAll(\'header,nav,h1,h2,[class*=sticky],[class*=fixed],[class*=top-0],[role=presentation],[role=presentation]>*\'):d.querySelectorAll(\'body *\'),pins=[];for(var i=0;i<all.length;i++){var e=all[i];if(e.__qf)continue;var r=e.getBoundingClientRect();if(r.width<2||r.height<2)continue;if(r.left<-2&&r.right>0&&r.width<vw*2&&e.parentElement&&e.parentElement!==d.body&&!e.closest(QPOP+\',[data-state=open]\')){e.__qf=1;qset(e,{\'margin-left\':\'0\',\'margin-right\':\'0\',\'max-width\':\'100%\',\'min-width\':\'0\',\'overflow-x\':\'auto\',\'scrollbar-width\':\'none\'});var pe=e.parentElement;if(!pe.__qf){pe.__qf=1;qset(pe,{\'justify-content\':\'flex-start\',\'max-width\':\'100%\',\'min-width\':\'0\'})}continue}if(r.top<vh*0.6&&r.height>18&&r.height<vh*0.4&&e.childElementCount<=2){var tx=(e.textContent||\'\').trim();if(tx&&tx.length<40){var fs=parseFloat(getComputedStyle(e).fontSize);if(fs>Math.max(rf*1.35,vw*0.1)){e.__qf=1;qset(e,{\'font-size\':(Math.max(rf*1.2,vw*0.085)/(w.__qZ||1))+\'px\',\'line-height\':\'1.2\'});continue}}}if(r.width>vw*0.6&&r.left>-2&&r.right<vw+2&&r.bottom>0&&r.top<vh*0.5&&r.bottom<=vh*0.95&&r.height>16){var ps=getComputedStyle(e).position;if((ps===\'sticky\'||ps===\'fixed\')&&!e.closest(\'[data-radix-popper-content-wrapper],[role=menu],[role=listbox],[role=dialog],[role=tooltip]\')&&!(ps===\'fixed\'&&!e.closest(\'main\'))&&!(e.getAttribute(\'role\')===\'presentation\'&&ps!==\'sticky\')&&!(ps===\'fixed\'&&r.top>vh*0.15)&&!e.closest(QPOP+\',[data-state=open]\')&&!e.querySelector(\'[role=menu],[role=menuitem],[role=option],[role=listbox],[role=dialog],input[type=file]\'))pins.push([e,r])}}pins=pins.filter(function(p){return !pins.some(function(q){return q!==p&&q[0].contains(p[0])})});var tot=0;pins.forEach(function(p){tot+=p[1].height});if(tot>vh*0.28)pins.forEach(function(p){p[0].__qf=1;qset(p[0],{position:\'relative\',top:\'auto\'})});if(comp)return;var els=d.querySelectorAll(\'body *\');for(var j=0;j<els.length;j++){var e=els[j];if(e.__qf||!e.clientWidth)continue;if(e.scrollWidth>e.clientWidth+4){var c1=getComputedStyle(e);if((c1.display===\'flex\'||c1.display===\'inline-flex\')&&c1.flexWrap===\'nowrap\'&&c1.overflowX===\'visible\'&&c1.flexDirection.indexOf(\'row\')===0&&e.getAttribute(\'role\')!==\'tablist\'){e.__qf=1;qset(e,{\'flex-wrap\':\'wrap\',\'row-gap\':\'4px\',\'max-width\':\'100%\'});continue}}if(e.scrollHeight-e.clientHeight>6&&e.clientHeight>0&&e.getBoundingClientRect().width>vw*0.4&&(e.textContent||\'\').trim()){var c2=getComputedStyle(e);if(c2.overflowY===\'visible\'&&c2.position!==\'absolute\'&&c2.position!==\'fixed\'){e.__qf=1;qset(e,{height:\'auto\',\'min-height\':e.clientHeight+\'px\',\'max-height\':\'none\'})}}}var SKIP=\'[role=dialog],[role=menu],[role=listbox],[role=tablist],[data-radix-popper-content-wrapper],[data-vaul-drawer],pre,code,table,textarea,select\';var sa=d.querySelectorAll(\'body *\');for(var k=0;k<sa.length;k++){var s=sa[k];if(s.__qflat)continue;var h=s.clientHeight;if(h<40||h>vh*0.6||s.scrollHeight<=h+20)continue;var r=s.getBoundingClientRect();if(r.width<vw*0.6||r.bottom<vh*0.5)continue;var oy=getComputedStyle(s).overflowY;if(oy!==\'auto\'&&oy!==\'scroll\')continue;if(s.closest(SKIP))continue;var a=s.parentElement,chain=[];while(a&&a!==d.body&&a!==d.documentElement&&a.clientHeight<vh*0.8){chain.push(a);a=a.parentElement}if(!a||a===d.body||a===d.documentElement)continue;s.__qflat=1;[s].concat(chain).forEach(function(n){n.__qflat=1;qset(n,{overflow:\'visible\',height:\'auto\',\'max-height\':\'none\',flex:\'none\'})});qset(a,{\'overflow-y\':\'auto\',\'overscroll-behavior\':\'contain\'})}if(w.__qF)[].forEach.call(d.querySelectorAll(\'ul,ol,[role=list],[role=grid],main div\'),function(l){if(l.__qcv||l.childElementCount<30)return;l.__qcv=1;[].forEach.call(l.children,function(c){qset(c,{\'content-visibility\':\'auto\',\'contain-intrinsic-size\':\'auto 96px\'})})})}w.__qFixNav=function(){if(qbusy()){clearTimeout(w.__qNavT);w.__qNavT=setTimeout(function(){w.__qFixNav()},1500);return}qtimers.forEach(clearTimeout);qreset();qtimers=[600,2000,4500].map(function(t){return setTimeout(function(){qfix();try{w.__qChk&&w.__qChk()}catch(x){}},t)});qtimers.push(setTimeout(function(){try{w.__qUnmaskAll&&w.__qUnmaskAll()}catch(x){}},900))};var qsAt=0;document.addEventListener(\'scroll\',function(ev){var t=ev.target;if(!t||!t.clientHeight||t.__qf)return;if(t.clientHeight<w.innerHeight*0.6){var n=Date.now();if(n-qsAt>3000){qsAt=n;setTimeout(qfix,50)}}},true);w.addEventListener(\'resize\',function(){clearTimeout(w.__qrz);w.__qrz=setTimeout(w.__qFixNav,300)});w.__qFixNav();})()"

    invoke-virtual {p1, p2, v0}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method public onRenderProcessGone(Landroid/webkit/WebView;Landroid/webkit/RenderProcessGoneDetail;)Z
    .registers 4

    .line 2021
    iget-object p2, p0, Llite/code/qin/MainActivity$5;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->shell:Landroid/webkit/WebView;
    invoke-static {p2}, Llite/code/qin/MainActivity;->access$1000(Llite/code/qin/MainActivity;)Landroid/webkit/WebView;

    move-result-object p2

    const/4 v0, 0x0

    if-ne p2, p1, :cond_e

    iget-object p2, p0, Llite/code/qin/MainActivity$5;->this$0:Llite/code/qin/MainActivity;

    # setter for: Llite/code/qin/MainActivity;->shell:Landroid/webkit/WebView;
    invoke-static {p2, v0}, Llite/code/qin/MainActivity;->access$1002(Llite/code/qin/MainActivity;Landroid/webkit/WebView;)Landroid/webkit/WebView;

    .line 2022
    :cond_e
    iget-object p2, p0, Llite/code/qin/MainActivity$5;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->spareShell:Landroid/webkit/WebView;
    invoke-static {p2}, Llite/code/qin/MainActivity;->access$5700(Llite/code/qin/MainActivity;)Landroid/webkit/WebView;

    move-result-object p2

    if-ne p2, p1, :cond_1b

    iget-object p2, p0, Llite/code/qin/MainActivity$5;->this$0:Llite/code/qin/MainActivity;

    # setter for: Llite/code/qin/MainActivity;->spareShell:Landroid/webkit/WebView;
    invoke-static {p2, v0}, Llite/code/qin/MainActivity;->access$5702(Llite/code/qin/MainActivity;Landroid/webkit/WebView;)Landroid/webkit/WebView;

    .line 2023
    :cond_1b
    iget-object p2, p0, Llite/code/qin/MainActivity$5;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->root:Landroid/widget/FrameLayout;
    invoke-static {p2}, Llite/code/qin/MainActivity;->access$2200(Llite/code/qin/MainActivity;)Landroid/widget/FrameLayout;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 2024
    invoke-virtual {p1}, Landroid/webkit/WebView;->destroy()V

    const/4 p1, 0x1

    return p1
.end method

.method public shouldInterceptRequest(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Landroid/webkit/WebResourceResponse;
    .registers 10

    .line 2011
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_2c

    .line 2012
    # invokes: Llite/code/qin/MainActivity;->isTracker(Ljava/lang/String;)Z
    invoke-static {p1}, Llite/code/qin/MainActivity;->access$600(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2c

    .line 2013
    new-instance p1, Landroid/webkit/WebResourceResponse;

    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    new-instance v6, Ljava/io/ByteArrayInputStream;

    const/4 p2, 0x0

    new-array p2, p2, [B

    invoke-direct {v6, p2}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    const-string v1, "text/plain"

    const-string v2, "utf-8"

    const/16 v3, 0xcc

    const-string v4, "No Content"

    move-object v0, p1

    invoke-direct/range {v0 .. v6}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/util/Map;Ljava/io/InputStream;)V

    return-object p1

    :cond_2c
    const/4 p1, 0x0

    return-object p1
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z
    .registers 5

    .line 2002
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2003
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object v0

    # invokes: Llite/code/qin/MainActivity;->isInternal(Landroid/net/Uri;)Z
    invoke-static {v0}, Llite/code/qin/MainActivity;->access$700(Landroid/net/Uri;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_1d

    iget-object p1, p0, Llite/code/qin/MainActivity$5;->this$0:Llite/code/qin/MainActivity;

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object p2

    # invokes: Llite/code/qin/MainActivity;->openExternal(Landroid/net/Uri;)V
    invoke-static {p1, p2}, Llite/code/qin/MainActivity;->access$800(Llite/code/qin/MainActivity;Landroid/net/Uri;)V

    return v1

    .line 2004
    :cond_1d
    iget-object p2, p0, Llite/code/qin/MainActivity$5;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->shellUrl:Ljava/lang/String;
    invoke-static {p2}, Llite/code/qin/MainActivity;->access$5000(Llite/code/qin/MainActivity;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Llite/code/qin/MainActivity;->samePage(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_2a

    return v1

    .line 2005
    :cond_2a
    iget-object p2, p0, Llite/code/qin/MainActivity$5;->this$0:Llite/code/qin/MainActivity;

    # invokes: Llite/code/qin/MainActivity;->goTo(Ljava/lang/String;)V
    invoke-static {p2, p1}, Llite/code/qin/MainActivity;->access$5600(Llite/code/qin/MainActivity;Ljava/lang/String;)V

    return v1
.end method
