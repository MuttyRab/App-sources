.class Llite/code/qin/MainActivity$LiveBridge;
.super Ljava/lang/Object;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Llite/code/qin/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LiveBridge"
.end annotation


# instance fields
.field final synthetic this$0:Llite/code/qin/MainActivity;


# direct methods
.method private constructor <init>(Llite/code/qin/MainActivity;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 1132
    iput-object p1, p0, Llite/code/qin/MainActivity$LiveBridge;->this$0:Llite/code/qin/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Llite/code/qin/MainActivity;Llite/code/qin/MainActivity$1;)V
    .registers 3

    .line 1132
    invoke-direct {p0, p1}, Llite/code/qin/MainActivity$LiveBridge;-><init>(Llite/code/qin/MainActivity;)V

    return-void
.end method

.method static synthetic lambda$openPicker$6(Llite/code/qin/MainActivity;)V
    .registers 1

    .line 1196
    # invokes: Llite/code/qin/MainActivity;->showModelPicker()V
    invoke-static {p0}, Llite/code/qin/MainActivity;->access$3700(Llite/code/qin/MainActivity;)V

    return-void
.end method

.method static synthetic lambda$tap$10(Llite/code/qin/MainActivity;)V
    .registers 1

    .line 1221
    # invokes: Llite/code/qin/MainActivity;->haptic()V
    invoke-static {p0}, Llite/code/qin/MainActivity;->access$3300(Llite/code/qin/MainActivity;)V

    return-void
.end method


# virtual methods
.method public blank(Ljava/lang/String;)V
    .registers 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1185
    iget-object v0, p0, Llite/code/qin/MainActivity$LiveBridge;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {v0}, Llite/code/qin/MainActivity;->access$1800(Llite/code/qin/MainActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Llite/code/qin/MainActivity$LiveBridge$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1}, Llite/code/qin/MainActivity$LiveBridge$$ExternalSyntheticLambda3;-><init>(Llite/code/qin/MainActivity$LiveBridge;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public copy(Ljava/lang/String;)V
    .registers 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1226
    iget-object v0, p0, Llite/code/qin/MainActivity$LiveBridge;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {v0}, Llite/code/qin/MainActivity;->access$1800(Llite/code/qin/MainActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Llite/code/qin/MainActivity$LiveBridge$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Llite/code/qin/MainActivity$LiveBridge$$ExternalSyntheticLambda1;-><init>(Llite/code/qin/MainActivity$LiveBridge;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$blank$5$lite-code-qin-MainActivity$LiveBridge(Ljava/lang/String;)V
    .registers 3

    .line 1188
    iget-object v0, p0, Llite/code/qin/MainActivity$LiveBridge;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;
    invoke-static {v0}, Llite/code/qin/MainActivity;->access$2500(Llite/code/qin/MainActivity;)Landroid/webkit/WebView;

    move-result-object v0

    if-eqz v0, :cond_33

    iget-object v0, p0, Llite/code/qin/MainActivity$LiveBridge;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->shell:Landroid/webkit/WebView;
    invoke-static {v0}, Llite/code/qin/MainActivity;->access$1000(Llite/code/qin/MainActivity;)Landroid/webkit/WebView;

    move-result-object v0

    if-nez v0, :cond_33

    iget-object v0, p0, Llite/code/qin/MainActivity$LiveBridge;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;
    invoke-static {v0}, Llite/code/qin/MainActivity;->access$2500(Llite/code/qin/MainActivity;)Landroid/webkit/WebView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Llite/code/qin/MainActivity;->samePage(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_33

    iget-object v0, p0, Llite/code/qin/MainActivity$LiveBridge;->this$0:Llite/code/qin/MainActivity;

    # invokes: Llite/code/qin/MainActivity;->hasPage(Ljava/lang/String;)Z
    invoke-static {v0, p1}, Llite/code/qin/MainActivity;->access$1600(Llite/code/qin/MainActivity;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_29

    goto :goto_33

    .line 1189
    :cond_29
    iget-object v0, p0, Llite/code/qin/MainActivity$LiveBridge;->this$0:Llite/code/qin/MainActivity;

    # invokes: Llite/code/qin/MainActivity;->showShell(Ljava/lang/String;)Z
    invoke-static {v0, p1}, Llite/code/qin/MainActivity;->access$1900(Llite/code/qin/MainActivity;Ljava/lang/String;)Z

    .line 1190
    iget-object p1, p0, Llite/code/qin/MainActivity$LiveBridge;->this$0:Llite/code/qin/MainActivity;

    # invokes: Llite/code/qin/MainActivity;->startPolling()V
    invoke-static {p1}, Llite/code/qin/MainActivity;->access$2000(Llite/code/qin/MainActivity;)V

    :cond_33
    :goto_33
    return-void
.end method

.method synthetic lambda$copy$11$lite-code-qin-MainActivity$LiveBridge(Ljava/lang/String;)V
    .registers 4

    .line 1227
    iget-object v0, p0, Llite/code/qin/MainActivity$LiveBridge;->this$0:Llite/code/qin/MainActivity;

    const-class v1, Landroid/content/ClipboardManager;

    invoke-virtual {v0, v1}, Llite/code/qin/MainActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 1228
    const-string v1, "Claude"

    invoke-static {v1, p1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 1229
    iget-object p1, p0, Llite/code/qin/MainActivity$LiveBridge;->this$0:Llite/code/qin/MainActivity;

    # invokes: Llite/code/qin/MainActivity;->haptic()V
    invoke-static {p1}, Llite/code/qin/MainActivity;->access$3300(Llite/code/qin/MainActivity;)V

    .line 1230
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x21

    if-ge p1, v0, :cond_25

    iget-object p1, p0, Llite/code/qin/MainActivity$LiveBridge;->this$0:Llite/code/qin/MainActivity;

    const-string v0, "Copied"

    # invokes: Llite/code/qin/MainActivity;->toast(Ljava/lang/String;)V
    invoke-static {p1, v0}, Llite/code/qin/MainActivity;->access$3100(Llite/code/qin/MainActivity;Ljava/lang/String;)V

    :cond_25
    return-void
.end method

.method synthetic lambda$openSheetFor$3$lite-code-qin-MainActivity$LiveBridge(Ljava/lang/String;)V
    .registers 5

    .line 1174
    iget-object v0, p0, Llite/code/qin/MainActivity$LiveBridge;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;
    invoke-static {v0}, Llite/code/qin/MainActivity;->access$2500(Llite/code/qin/MainActivity;)Landroid/webkit/WebView;

    move-result-object v0

    if-eqz v0, :cond_29

    iget-object v0, p0, Llite/code/qin/MainActivity$LiveBridge;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;
    invoke-static {v0}, Llite/code/qin/MainActivity;->access$2500(Llite/code/qin/MainActivity;)Landroid/webkit/WebView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "(function(id){var d=document;function qmt(d){var best=null;[].forEach.call(d.querySelectorAll(\'button,[role=combobox],[aria-haspopup]\'),function(b){var t=(b.innerText||b.getAttribute(\'aria-label\')||\'\');if(/\\b(opus|sonnet|haiku|fable)\\b/i.test(t)&&t.length<80&&b.offsetParent!==null){if(!best||b.hasAttribute(\'aria-haspopup\'))best=b}});return best}function qmi(d){return [].slice.call(d.querySelectorAll(\'[role=option],[role=menuitemradio],[role=menuitem],[role=radio],[data-vaul-drawer] button,[role=dialog] button,[role=listbox]>*\'))}function qml(n){return (n.innerText||\'\').trim().split(\'\\n\').map(function(x){return x.trim()}).filter(Boolean)}function qmo(d){var out=[],seen={},tb=qmt(d),tt=tb?(tb.innerText||\'\'):\'\';qmi(d).forEach(function(n){var ls=qml(n);if(!ls.length)return;var l=ls[0];if(!/\\b(opus|sonnet|haiku|fable)\\b/i.test(ls.join(\' \'))||seen[l]||l.length>60)return;seen[l]=1;var c=n.getAttribute(\'aria-checked\')===\'true\'||n.getAttribute(\'aria-selected\')===\'true\'||n.getAttribute(\'data-state\')===\'checked\'||(tt&&tt.indexOf(l)>=0);out.push({l:l,s:ls.slice(1).join(\' \').slice(0,120),c:!!c})});return out}var QSEL=\'button,[role=option],[role=menuitemradio],[role=menuitemcheckbox],[role=menuitem],[role=radio],[role=switch],[role=tab],[role=checkbox]\';var QMR=/\\b(opus|sonnet|haiku|fable)\\b/i;function qsh(d){var c=[].filter.call(d.querySelectorAll(\'[data-vaul-drawer],[role=dialog],[role=menu],[role=listbox],[data-radix-popper-content-wrapper]\'),function(n){var b=n.getBoundingClientRect();return b.width>0&&b.height>0&&b.right>0&&b.left<innerWidth&&b.bottom>0&&b.top<innerHeight});return c[c.length-1]||null}function qitems(s){var all=[].slice.call(s.querySelectorAll(QSEL));return all.filter(function(n){if(/close|dismiss|back/i.test(n.getAttribute(\'aria-label\')||\'\'))return false;var p=n.parentElement;while(p&&p!==s){if(all.indexOf(p)>=0)return false;p=p.parentElement}var l=qml(n);return l.length&&l[0].length<=40})}function qsel(n){var a=function(k){return n.getAttribute(k)},ds=a(\'data-state\');return a(\'aria-checked\')===\'true\'||a(\'aria-selected\')===\'true\'||a(\'aria-pressed\')===\'true\'||ds===\'checked\'||ds===\'on\'||ds===\'active\'||!!n.querySelector(\'[data-state=checked],[aria-checked=true]\')}function qtitle(g,s){var e=g;for(var up=0;up<4&&e&&e!==s;up++){var p=e.previousElementSibling;while(p){var t=(p.innerText||\'\').trim();if(t&&t.length<=30&&t.indexOf(\'\\n\')<0&&!p.querySelector(QSEL)&&!p.matches(QSEL))return t;p=p.previousElementSibling}e=e.parentElement}return \'\'}function qread(d){var s=qsh(d);if(!s)return null;var it=qitems(s),tb=qmt(d),tt=tb?(tb.innerText||\'\'):\'\',groups=[],keys=[],mg={t:\'Model\',k:\'radio\',i:[]};it.forEach(function(n){var ls=qml(n),l=ls[0],item={l:l,s:ls.slice(1).join(\' \').slice(0,100),c:qsel(n)},role=n.getAttribute(\'role\')||\'\';if(QMR.test(ls.join(\' \'))){if(!mg.i.some(function(x){return x.l===l}))mg.i.push(item);return}var g=n.parentElement;while(g&&g!==s&&it.filter(function(x){return g.contains(x)}).length<2)g=g.parentElement;var ix=keys.indexOf(g);if(ix<0){keys.push(g);groups.push({t:qtitle(g,s)||\'Options\',k:/switch|checkbox/.test(role)?\'toggle\':\'radio\',i:[]});ix=groups.length-1}if(!groups[ix].i.some(function(x){return x.l===l}))groups[ix].i.push(item)});if(mg.i.length&&tt){var best=null;mg.i.forEach(function(x){var k=tt.indexOf(x.l);if(k>=0&&!/[0-9.]/.test(tt.charAt(k+x.l.length)||\'\')&&(!best||x.l.length>best.l.length))best=x});if(best)mg.i.forEach(function(x){x.c=(x===best)})}var out=[];if(mg.i.length)out.push(mg);groups.forEach(function(g){if(g.i.length)out.push(g)});return out}function qmopen(d,b){window.__qdrive=1;[].forEach.call(d.body.children,function(c){c.setAttribute(\'data-qkeep\',\'\')});d.documentElement.classList.add(\'__qh\');[\'pointerdown\',\'mousedown\',\'pointerup\',\'mouseup\'].forEach(function(t){var E=(t.indexOf(\'pointer\')===0&&window.PointerEvent)?PointerEvent:MouseEvent;b.dispatchEvent(new E(t,{bubbles:true,cancelable:true,button:0,pointerId:1,pointerType:\'mouse\',isPrimary:true}))});b.click()}function qmdone(d){setTimeout(function(){d.documentElement.classList.remove(\'__qh\');window.__qdrive=0},400)}function qmclose(d){if([].some.call(d.querySelectorAll(\'[data-vaul-drawer],[role=dialog],[role=menu],[role=listbox]\'),function(n){var b=n.getBoundingClientRect();return b.width>0&&b.height>0&&b.right>0&&b.left<innerWidth&&b.bottom>0&&b.top<innerHeight})){[d.activeElement||d.body,d.body,d].forEach(function(t){t.dispatchEvent(new KeyboardEvent(\'keydown\',{key:\'Escape\',code:\'Escape\',keyCode:27,bubbles:true}))})}};var b=d.querySelector(\'[data-qtrig=\"\'+id+\'\"]\');if(!b)return \'none\';qmopen(d,b);setTimeout(function(){var r=null;try{r=qread(d)}catch(x){}try{QinLive.sheetFor(id,JSON.stringify(r||[]))}catch(x){}qmclose(d);qmdone(d)},550);return \'ok\'})("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    :cond_29
    return-void
.end method

.method synthetic lambda$overlay$0$lite-code-qin-MainActivity$LiveBridge(Z)V
    .registers 3

    .line 1136
    iget-object v0, p0, Llite/code/qin/MainActivity$LiveBridge;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->sheetSoft:Z
    invoke-static {v0}, Llite/code/qin/MainActivity;->access$4300(Llite/code/qin/MainActivity;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    :cond_9
    if-nez p1, :cond_16

    .line 1138
    iget-object p1, p0, Llite/code/qin/MainActivity$LiveBridge;->this$0:Llite/code/qin/MainActivity;

    const/4 v0, 0x0

    # setter for: Llite/code/qin/MainActivity;->sheetSoft:Z
    invoke-static {p1, v0}, Llite/code/qin/MainActivity;->access$4302(Llite/code/qin/MainActivity;Z)Z

    .line 1139
    iget-object p1, p0, Llite/code/qin/MainActivity$LiveBridge;->this$0:Llite/code/qin/MainActivity;

    # invokes: Llite/code/qin/MainActivity;->setSoftDraw(Z)V
    invoke-static {p1, v0}, Llite/code/qin/MainActivity;->access$4400(Llite/code/qin/MainActivity;Z)V

    :cond_16
    return-void
.end method

.method synthetic lambda$peek$9$lite-code-qin-MainActivity$LiveBridge(Ljava/lang/String;)V
    .registers 5

    .line 0
    if-eqz p1, :cond_52

    .line 1212
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_52

    iget-object v0, p0, Llite/code/qin/MainActivity$LiveBridge;->this$0:Llite/code/qin/MainActivity;

    invoke-virtual {v0}, Llite/code/qin/MainActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_15

    goto :goto_52

    .line 1213
    :cond_15
    iget-object v0, p0, Llite/code/qin/MainActivity$LiveBridge;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->peekDlg:Landroid/app/AlertDialog;
    invoke-static {v0}, Llite/code/qin/MainActivity;->access$3400(Llite/code/qin/MainActivity;)Landroid/app/AlertDialog;

    move-result-object v0

    if-eqz v0, :cond_2a

    iget-object v0, p0, Llite/code/qin/MainActivity$LiveBridge;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->peekDlg:Landroid/app/AlertDialog;
    invoke-static {v0}, Llite/code/qin/MainActivity;->access$3400(Llite/code/qin/MainActivity;)Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_2a

    return-void

    .line 1214
    :cond_2a
    iget-object v0, p0, Llite/code/qin/MainActivity$LiveBridge;->this$0:Llite/code/qin/MainActivity;

    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Llite/code/qin/MainActivity$LiveBridge;->this$0:Llite/code/qin/MainActivity;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v1, "OK"

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    # setter for: Llite/code/qin/MainActivity;->peekDlg:Landroid/app/AlertDialog;
    invoke-static {v0, p1}, Llite/code/qin/MainActivity;->access$3402(Llite/code/qin/MainActivity;Landroid/app/AlertDialog;)Landroid/app/AlertDialog;

    .line 1215
    iget-object p1, p0, Llite/code/qin/MainActivity$LiveBridge;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->peekDlg:Landroid/app/AlertDialog;
    invoke-static {p1}, Llite/code/qin/MainActivity;->access$3400(Llite/code/qin/MainActivity;)Landroid/app/AlertDialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    :cond_52
    :goto_52
    return-void
.end method

.method synthetic lambda$queue$2$lite-code-qin-MainActivity$LiveBridge(Ljava/lang/String;)V
    .registers 5

    .line 0
    if-eqz p1, :cond_56

    .line 1162
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_56

    .line 1163
    :cond_d
    iget-object v0, p0, Llite/code/qin/MainActivity$LiveBridge;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->pending:Ljava/lang/String;
    invoke-static {v0}, Llite/code/qin/MainActivity;->access$3900(Llite/code/qin/MainActivity;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_16

    goto :goto_30

    :cond_16
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Llite/code/qin/MainActivity$LiveBridge;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->pending:Ljava/lang/String;
    invoke-static {v2}, Llite/code/qin/MainActivity;->access$3900(Llite/code/qin/MainActivity;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_30
    iget-object v1, p0, Llite/code/qin/MainActivity$LiveBridge;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;
    invoke-static {v1}, Llite/code/qin/MainActivity;->access$2500(Llite/code/qin/MainActivity;)Landroid/webkit/WebView;

    move-result-object v1

    if-eqz v1, :cond_43

    iget-object v1, p0, Llite/code/qin/MainActivity$LiveBridge;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;
    invoke-static {v1}, Llite/code/qin/MainActivity;->access$2500(Llite/code/qin/MainActivity;)Landroid/webkit/WebView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v1

    goto :goto_44

    :cond_43
    const/4 v1, 0x0

    :goto_44
    # invokes: Llite/code/qin/MainActivity;->setPending(Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v0, p1, v1}, Llite/code/qin/MainActivity;->access$4000(Llite/code/qin/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 1164
    iget-object p1, p0, Llite/code/qin/MainActivity$LiveBridge;->this$0:Llite/code/qin/MainActivity;

    # invokes: Llite/code/qin/MainActivity;->haptic()V
    invoke-static {p1}, Llite/code/qin/MainActivity;->access$3300(Llite/code/qin/MainActivity;)V

    .line 1165
    iget-object p1, p0, Llite/code/qin/MainActivity$LiveBridge;->this$0:Llite/code/qin/MainActivity;

    # invokes: Llite/code/qin/MainActivity;->updatePill()V
    invoke-static {p1}, Llite/code/qin/MainActivity;->access$4100(Llite/code/qin/MainActivity;)V

    .line 1166
    iget-object p1, p0, Llite/code/qin/MainActivity$LiveBridge;->this$0:Llite/code/qin/MainActivity;

    # invokes: Llite/code/qin/MainActivity;->startPolling()V
    invoke-static {p1}, Llite/code/qin/MainActivity;->access$2000(Llite/code/qin/MainActivity;)V

    :cond_56
    :goto_56
    return-void
.end method

.method synthetic lambda$share$8$lite-code-qin-MainActivity$LiveBridge(Ljava/lang/String;)V
    .registers 3

    .line 1206
    iget-object v0, p0, Llite/code/qin/MainActivity$LiveBridge;->this$0:Llite/code/qin/MainActivity;

    # invokes: Llite/code/qin/MainActivity;->nativeShare(Ljava/lang/String;)V
    invoke-static {v0, p1}, Llite/code/qin/MainActivity;->access$3500(Llite/code/qin/MainActivity;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$sheet$1$lite-code-qin-MainActivity$LiveBridge(Ljava/lang/String;)V
    .registers 3

    .line 1148
    iget-object v0, p0, Llite/code/qin/MainActivity$LiveBridge;->this$0:Llite/code/qin/MainActivity;

    # invokes: Llite/code/qin/MainActivity;->onSheetState(Ljava/lang/String;)V
    invoke-static {v0, p1}, Llite/code/qin/MainActivity;->access$4200(Llite/code/qin/MainActivity;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$sheetFor$4$lite-code-qin-MainActivity$LiveBridge(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 1180
    iget-object v0, p0, Llite/code/qin/MainActivity$LiveBridge;->this$0:Llite/code/qin/MainActivity;

    # invokes: Llite/code/qin/MainActivity;->showGenericSheet(Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v0, p1, p2}, Llite/code/qin/MainActivity;->access$3800(Llite/code/qin/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$theme$7$lite-code-qin-MainActivity$LiveBridge(Ljava/lang/String;)V
    .registers 3

    .line 1201
    iget-object v0, p0, Llite/code/qin/MainActivity$LiveBridge;->this$0:Llite/code/qin/MainActivity;

    # invokes: Llite/code/qin/MainActivity;->applyThemeColor(Ljava/lang/String;)V
    invoke-static {v0, p1}, Llite/code/qin/MainActivity;->access$3600(Llite/code/qin/MainActivity;Ljava/lang/String;)V

    return-void
.end method

.method public models(Ljava/lang/String;)V
    .registers 5
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    if-eqz p1, :cond_27

    .line 1154
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x4e20

    if-ge v0, v1, :cond_27

    .line 1155
    iget-object v0, p0, Llite/code/qin/MainActivity$LiveBridge;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;
    invoke-static {v0}, Llite/code/qin/MainActivity;->access$3200(Llite/code/qin/MainActivity;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "models"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "modelsAt"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_27
    return-void
.end method

.method public openPicker()V
    .registers 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1196
    iget-object v0, p0, Llite/code/qin/MainActivity$LiveBridge;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {v0}, Llite/code/qin/MainActivity;->access$1800(Llite/code/qin/MainActivity;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Llite/code/qin/MainActivity$LiveBridge;->this$0:Llite/code/qin/MainActivity;

    new-instance v2, Llite/code/qin/MainActivity$LiveBridge$$ExternalSyntheticLambda6;

    invoke-direct {v2, v1}, Llite/code/qin/MainActivity$LiveBridge$$ExternalSyntheticLambda6;-><init>(Llite/code/qin/MainActivity;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public openSheetFor(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1173
    iget-object p2, p0, Llite/code/qin/MainActivity$LiveBridge;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {p2}, Llite/code/qin/MainActivity;->access$1800(Llite/code/qin/MainActivity;)Landroid/os/Handler;

    move-result-object p2

    new-instance v0, Llite/code/qin/MainActivity$LiveBridge$$ExternalSyntheticLambda10;

    invoke-direct {v0, p0, p1}, Llite/code/qin/MainActivity$LiveBridge$$ExternalSyntheticLambda10;-><init>(Llite/code/qin/MainActivity$LiveBridge;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public overlay(Z)V
    .registers 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1135
    iget-object v0, p0, Llite/code/qin/MainActivity$LiveBridge;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {v0}, Llite/code/qin/MainActivity;->access$1800(Llite/code/qin/MainActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Llite/code/qin/MainActivity$LiveBridge$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0, p1}, Llite/code/qin/MainActivity$LiveBridge$$ExternalSyntheticLambda9;-><init>(Llite/code/qin/MainActivity$LiveBridge;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public peek(Ljava/lang/String;)V
    .registers 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1211
    iget-object v0, p0, Llite/code/qin/MainActivity$LiveBridge;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {v0}, Llite/code/qin/MainActivity;->access$1800(Llite/code/qin/MainActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Llite/code/qin/MainActivity$LiveBridge$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0, p1}, Llite/code/qin/MainActivity$LiveBridge$$ExternalSyntheticLambda11;-><init>(Llite/code/qin/MainActivity$LiveBridge;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public queue(Ljava/lang/String;)V
    .registers 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1161
    iget-object v0, p0, Llite/code/qin/MainActivity$LiveBridge;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {v0}, Llite/code/qin/MainActivity;->access$1800(Llite/code/qin/MainActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Llite/code/qin/MainActivity$LiveBridge$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, p1}, Llite/code/qin/MainActivity$LiveBridge$$ExternalSyntheticLambda7;-><init>(Llite/code/qin/MainActivity$LiveBridge;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public share(Ljava/lang/String;)V
    .registers 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1206
    iget-object v0, p0, Llite/code/qin/MainActivity$LiveBridge;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {v0}, Llite/code/qin/MainActivity;->access$1800(Llite/code/qin/MainActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Llite/code/qin/MainActivity$LiveBridge$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0, p1}, Llite/code/qin/MainActivity$LiveBridge$$ExternalSyntheticLambda8;-><init>(Llite/code/qin/MainActivity$LiveBridge;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public sheet(Ljava/lang/String;)V
    .registers 6
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    if-eqz p1, :cond_36

    .line 1146
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const v1, 0x9c40

    if-ge v0, v1, :cond_36

    .line 1147
    iget-object v0, p0, Llite/code/qin/MainActivity$LiveBridge;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;
    invoke-static {v0}, Llite/code/qin/MainActivity;->access$3200(Llite/code/qin/MainActivity;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "sheet"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "modelsAt"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1148
    iget-object v0, p0, Llite/code/qin/MainActivity$LiveBridge;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {v0}, Llite/code/qin/MainActivity;->access$1800(Llite/code/qin/MainActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Llite/code/qin/MainActivity$LiveBridge$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p1}, Llite/code/qin/MainActivity$LiveBridge$$ExternalSyntheticLambda4;-><init>(Llite/code/qin/MainActivity$LiveBridge;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_36
    return-void
.end method

.method public sheetFor(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1180
    iget-object v0, p0, Llite/code/qin/MainActivity$LiveBridge;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {v0}, Llite/code/qin/MainActivity;->access$1800(Llite/code/qin/MainActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Llite/code/qin/MainActivity$LiveBridge$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1, p2}, Llite/code/qin/MainActivity$LiveBridge$$ExternalSyntheticLambda2;-><init>(Llite/code/qin/MainActivity$LiveBridge;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public tap()V
    .registers 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1221
    iget-object v0, p0, Llite/code/qin/MainActivity$LiveBridge;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {v0}, Llite/code/qin/MainActivity;->access$1800(Llite/code/qin/MainActivity;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Llite/code/qin/MainActivity$LiveBridge;->this$0:Llite/code/qin/MainActivity;

    new-instance v2, Llite/code/qin/MainActivity$LiveBridge$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1}, Llite/code/qin/MainActivity$LiveBridge$$ExternalSyntheticLambda0;-><init>(Llite/code/qin/MainActivity;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public theme(Ljava/lang/String;)V
    .registers 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1201
    iget-object v0, p0, Llite/code/qin/MainActivity$LiveBridge;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {v0}, Llite/code/qin/MainActivity;->access$1800(Llite/code/qin/MainActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Llite/code/qin/MainActivity$LiveBridge$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1}, Llite/code/qin/MainActivity$LiveBridge$$ExternalSyntheticLambda5;-><init>(Llite/code/qin/MainActivity$LiveBridge;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
