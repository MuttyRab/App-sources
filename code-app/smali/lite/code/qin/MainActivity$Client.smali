.class Llite/code/qin/MainActivity$Client;
.super Landroid/webkit/WebViewClient;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Llite/code/qin/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Client"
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

    .line 541
    iput-object p1, p0, Llite/code/qin/MainActivity$Client;->this$0:Llite/code/qin/MainActivity;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Llite/code/qin/MainActivity;Llite/code/qin/MainActivity$1;)V
    .registers 3

    .line 541
    invoke-direct {p0, p1}, Llite/code/qin/MainActivity$Client;-><init>(Llite/code/qin/MainActivity;)V

    return-void
.end method


# virtual methods
.method public doUpdateVisitedHistory(Landroid/webkit/WebView;Ljava/lang/String;Z)V
    .registers 8

    .line 598
    iget-object p3, p0, Llite/code/qin/MainActivity$Client;->this$0:Llite/code/qin/MainActivity;

    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_f

    const-string v0, ""

    goto :goto_17

    :cond_f
    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    :goto_17
    # setter for: Llite/code/qin/MainActivity;->curPath:Ljava/lang/String;
    invoke-static {p3, v0}, Llite/code/qin/MainActivity;->access$502(Llite/code/qin/MainActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 599
    iget-object p3, p0, Llite/code/qin/MainActivity$Client;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->lastUrl:Ljava/lang/String;
    invoke-static {p3}, Llite/code/qin/MainActivity;->access$1200(Llite/code/qin/MainActivity;)Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3}, Llite/code/qin/MainActivity;->samePage(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p3

    xor-int/lit8 p3, p3, 0x1

    if-eqz p3, :cond_2e

    .line 600
    const-string v0, "window.__qFixNav&&window.__qFixNav()"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 603
    :cond_2e
    iget-object p1, p0, Llite/code/qin/MainActivity$Client;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->online:Z
    invoke-static {p1}, Llite/code/qin/MainActivity;->access$1500(Llite/code/qin/MainActivity;)Z

    move-result p1

    if-eqz p1, :cond_5e

    if-eqz p3, :cond_5e

    iget-object p1, p0, Llite/code/qin/MainActivity$Client;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->shell:Landroid/webkit/WebView;
    invoke-static {p1}, Llite/code/qin/MainActivity;->access$1000(Llite/code/qin/MainActivity;)Landroid/webkit/WebView;

    move-result-object p1

    if-nez p1, :cond_5e

    iget-object p1, p0, Llite/code/qin/MainActivity$Client;->this$0:Llite/code/qin/MainActivity;

    # invokes: Llite/code/qin/MainActivity;->hasPage(Ljava/lang/String;)Z
    invoke-static {p1, p2}, Llite/code/qin/MainActivity;->access$1600(Llite/code/qin/MainActivity;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_5e

    .line 605
    iget-object p1, p0, Llite/code/qin/MainActivity$Client;->this$0:Llite/code/qin/MainActivity;

    # invokes: Llite/code/qin/MainActivity;->savedLen(Ljava/lang/String;)I
    invoke-static {p1, p2}, Llite/code/qin/MainActivity;->access$1700(Llite/code/qin/MainActivity;Ljava/lang/String;)I

    move-result p1

    .line 606
    iget-object p3, p0, Llite/code/qin/MainActivity$Client;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {p3}, Llite/code/qin/MainActivity;->access$1800(Llite/code/qin/MainActivity;)Landroid/os/Handler;

    move-result-object p3

    new-instance v0, Llite/code/qin/MainActivity$Client$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p2, p1}, Llite/code/qin/MainActivity$Client$$ExternalSyntheticLambda1;-><init>(Llite/code/qin/MainActivity$Client;Ljava/lang/String;I)V

    const-wide/16 v1, 0xfa

    invoke-virtual {p3, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 618
    :cond_5e
    iget-object p1, p0, Llite/code/qin/MainActivity$Client;->this$0:Llite/code/qin/MainActivity;

    # setter for: Llite/code/qin/MainActivity;->lastUrl:Ljava/lang/String;
    invoke-static {p1, p2}, Llite/code/qin/MainActivity;->access$1202(Llite/code/qin/MainActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 619
    iget-object p1, p0, Llite/code/qin/MainActivity$Client;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->online:Z
    invoke-static {p1}, Llite/code/qin/MainActivity;->access$1500(Llite/code/qin/MainActivity;)Z

    move-result p1

    if-nez p1, :cond_86

    iget-object p1, p0, Llite/code/qin/MainActivity$Client;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->shell:Landroid/webkit/WebView;
    invoke-static {p1}, Llite/code/qin/MainActivity;->access$1000(Llite/code/qin/MainActivity;)Landroid/webkit/WebView;

    move-result-object p1

    if-nez p1, :cond_86

    iget-object p1, p0, Llite/code/qin/MainActivity$Client;->this$0:Llite/code/qin/MainActivity;

    # invokes: Llite/code/qin/MainActivity;->hasPage(Ljava/lang/String;)Z
    invoke-static {p1, p2}, Llite/code/qin/MainActivity;->access$1600(Llite/code/qin/MainActivity;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_86

    .line 620
    iget-object p1, p0, Llite/code/qin/MainActivity$Client;->this$0:Llite/code/qin/MainActivity;

    # invokes: Llite/code/qin/MainActivity;->showShell(Ljava/lang/String;)Z
    invoke-static {p1, p2}, Llite/code/qin/MainActivity;->access$1900(Llite/code/qin/MainActivity;Ljava/lang/String;)Z

    .line 621
    iget-object p1, p0, Llite/code/qin/MainActivity$Client;->this$0:Llite/code/qin/MainActivity;

    # invokes: Llite/code/qin/MainActivity;->startPolling()V
    invoke-static {p1}, Llite/code/qin/MainActivity;->access$2000(Llite/code/qin/MainActivity;)V

    goto :goto_a3

    .line 622
    :cond_86
    iget-object p1, p0, Llite/code/qin/MainActivity$Client;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->online:Z
    invoke-static {p1}, Llite/code/qin/MainActivity;->access$1500(Llite/code/qin/MainActivity;)Z

    move-result p1

    if-nez p1, :cond_a3

    iget-object p1, p0, Llite/code/qin/MainActivity$Client;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->shell:Landroid/webkit/WebView;
    invoke-static {p1}, Llite/code/qin/MainActivity;->access$1000(Llite/code/qin/MainActivity;)Landroid/webkit/WebView;

    move-result-object p1

    if-eqz p1, :cond_a3

    iget-object p1, p0, Llite/code/qin/MainActivity$Client;->this$0:Llite/code/qin/MainActivity;

    # invokes: Llite/code/qin/MainActivity;->hasPage(Ljava/lang/String;)Z
    invoke-static {p1, p2}, Llite/code/qin/MainActivity;->access$1600(Llite/code/qin/MainActivity;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_a3

    .line 623
    iget-object p1, p0, Llite/code/qin/MainActivity$Client;->this$0:Llite/code/qin/MainActivity;

    # invokes: Llite/code/qin/MainActivity;->showShell(Ljava/lang/String;)Z
    invoke-static {p1, p2}, Llite/code/qin/MainActivity;->access$1900(Llite/code/qin/MainActivity;Ljava/lang/String;)Z

    .line 625
    :cond_a3
    :goto_a3
    iget-object p1, p0, Llite/code/qin/MainActivity$Client;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->online:Z
    invoke-static {p1}, Llite/code/qin/MainActivity;->access$1500(Llite/code/qin/MainActivity;)Z

    move-result p1

    if-eqz p1, :cond_e9

    invoke-static {p2}, Llite/code/qin/MainActivity;->saveable(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_e9

    .line 626
    iget-object p1, p0, Llite/code/qin/MainActivity$Client;->this$0:Llite/code/qin/MainActivity;

    # invokes: Llite/code/qin/MainActivity;->pageIndex()Lorg/json/JSONObject;
    invoke-static {p1}, Llite/code/qin/MainActivity;->access$2100(Llite/code/qin/MainActivity;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-static {p2}, Llite/code/qin/MainActivity;->pageKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-nez p1, :cond_c7

    const-wide v0, 0x7fffffffffffffffL

    goto :goto_d2

    .line 627
    :cond_c7
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-string p3, "t"

    invoke-virtual {p1, p3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v2

    sub-long/2addr v0, v2

    :goto_d2
    const-wide/32 v2, 0x1d4c0

    cmp-long p1, v0, v2

    if-lez p1, :cond_e9

    .line 629
    iget-object p1, p0, Llite/code/qin/MainActivity$Client;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {p1}, Llite/code/qin/MainActivity;->access$1800(Llite/code/qin/MainActivity;)Landroid/os/Handler;

    move-result-object p1

    new-instance p3, Llite/code/qin/MainActivity$Client$$ExternalSyntheticLambda2;

    invoke-direct {p3, p0, p2}, Llite/code/qin/MainActivity$Client$$ExternalSyntheticLambda2;-><init>(Llite/code/qin/MainActivity$Client;Ljava/lang/String;)V

    const-wide/16 v0, 0xfa0

    invoke-virtual {p1, p3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_e9
    return-void
.end method

.method synthetic lambda$doUpdateVisitedHistory$0$lite-code-qin-MainActivity$Client(ILjava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 609
    iget-object v0, p0, Llite/code/qin/MainActivity$Client;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->shell:Landroid/webkit/WebView;
    invoke-static {v0}, Llite/code/qin/MainActivity;->access$1000(Llite/code/qin/MainActivity;)Landroid/webkit/WebView;

    move-result-object v0

    if-nez v0, :cond_1a

    # invokes: Llite/code/qin/MainActivity;->readyCount(Ljava/lang/String;)I
    invoke-static {p3}, Llite/code/qin/MainActivity;->access$2800(Ljava/lang/String;)I

    move-result p3

    div-int/lit8 p1, p1, 0x2

    if-ge p3, p1, :cond_1a

    .line 610
    iget-object p1, p0, Llite/code/qin/MainActivity$Client;->this$0:Llite/code/qin/MainActivity;

    # invokes: Llite/code/qin/MainActivity;->showShell(Ljava/lang/String;)Z
    invoke-static {p1, p2}, Llite/code/qin/MainActivity;->access$1900(Llite/code/qin/MainActivity;Ljava/lang/String;)Z

    .line 611
    iget-object p1, p0, Llite/code/qin/MainActivity$Client;->this$0:Llite/code/qin/MainActivity;

    # invokes: Llite/code/qin/MainActivity;->startPolling()V
    invoke-static {p1}, Llite/code/qin/MainActivity;->access$2000(Llite/code/qin/MainActivity;)V

    :cond_1a
    return-void
.end method

.method synthetic lambda$doUpdateVisitedHistory$1$lite-code-qin-MainActivity$Client(Ljava/lang/String;I)V
    .registers 5

    .line 607
    iget-object v0, p0, Llite/code/qin/MainActivity$Client;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;
    invoke-static {v0}, Llite/code/qin/MainActivity;->access$2500(Llite/code/qin/MainActivity;)Landroid/webkit/WebView;

    move-result-object v0

    if-eqz v0, :cond_31

    iget-object v0, p0, Llite/code/qin/MainActivity$Client;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->shell:Landroid/webkit/WebView;
    invoke-static {v0}, Llite/code/qin/MainActivity;->access$1000(Llite/code/qin/MainActivity;)Landroid/webkit/WebView;

    move-result-object v0

    if-nez v0, :cond_31

    iget-object v0, p0, Llite/code/qin/MainActivity$Client;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;
    invoke-static {v0}, Llite/code/qin/MainActivity;->access$2500(Llite/code/qin/MainActivity;)Landroid/webkit/WebView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Llite/code/qin/MainActivity;->samePage(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_21

    goto :goto_31

    .line 608
    :cond_21
    iget-object v0, p0, Llite/code/qin/MainActivity$Client;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;
    invoke-static {v0}, Llite/code/qin/MainActivity;->access$2500(Llite/code/qin/MainActivity;)Landroid/webkit/WebView;

    move-result-object v0

    new-instance v1, Llite/code/qin/MainActivity$Client$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p2, p1}, Llite/code/qin/MainActivity$Client$$ExternalSyntheticLambda0;-><init>(Llite/code/qin/MainActivity$Client;ILjava/lang/String;)V

    const-string p1, "(function(){var d=document;if(/^(Just a moment|Attention Required|One more step)/.test(d.title)||window._cf_chl_opt)return \'blocked\';if(/\\/(login|signup|magic-link|onboarding)/.test(location.pathname))return \'blocked\';if(d.readyState===\'loading\')return \'wait\';var e=[].slice.call(d.querySelectorAll(\'textarea,[contenteditable=\"true\"]\')).filter(function(x){return x.offsetParent!==null});var m=d.querySelector(\'main\');if(!m&&!e.length)return \'wait\';m=m||d.body;return \'ready:\'+m.getElementsByTagName(\'*\').length+\':\'+(e.length?1:0);})()"

    invoke-virtual {v0, p1, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    :cond_31
    :goto_31
    return-void
.end method

.method synthetic lambda$doUpdateVisitedHistory$2$lite-code-qin-MainActivity$Client(Ljava/lang/String;)V
    .registers 6

    .line 630
    iget-object v0, p0, Llite/code/qin/MainActivity$Client;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;
    invoke-static {v0}, Llite/code/qin/MainActivity;->access$2500(Llite/code/qin/MainActivity;)Landroid/webkit/WebView;

    move-result-object v0

    if-eqz v0, :cond_2e

    iget-object v0, p0, Llite/code/qin/MainActivity$Client;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;
    invoke-static {v0}, Llite/code/qin/MainActivity;->access$2500(Llite/code/qin/MainActivity;)Landroid/webkit/WebView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Llite/code/qin/MainActivity;->samePage(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2e

    .line 631
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object p1, p0, Llite/code/qin/MainActivity$Client;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->lastTouch:J
    invoke-static {p1}, Llite/code/qin/MainActivity;->access$2600(Llite/code/qin/MainActivity;)J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x9c4

    cmp-long p1, v0, v2

    if-lez p1, :cond_2e

    iget-object p1, p0, Llite/code/qin/MainActivity$Client;->this$0:Llite/code/qin/MainActivity;

    # invokes: Llite/code/qin/MainActivity;->savePage()V
    invoke-static {p1}, Llite/code/qin/MainActivity;->access$2700(Llite/code/qin/MainActivity;)V

    :cond_2e
    return-void
.end method

.method public onPageCommitVisible(Landroid/webkit/WebView;Ljava/lang/String;)V
    .registers 3

    .line 577
    iget-object p1, p0, Llite/code/qin/MainActivity$Client;->this$0:Llite/code/qin/MainActivity;

    # invokes: Llite/code/qin/MainActivity;->inject()V
    invoke-static {p1}, Llite/code/qin/MainActivity;->access$1300(Llite/code/qin/MainActivity;)V

    return-void
.end method

.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .registers 3

    .line 582
    iget-object p1, p0, Llite/code/qin/MainActivity$Client;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->bar:Landroid/widget/ProgressBar;
    invoke-static {p1}, Llite/code/qin/MainActivity;->access$1100(Llite/code/qin/MainActivity;)Landroid/widget/ProgressBar;

    move-result-object p1

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 583
    iget-object p1, p0, Llite/code/qin/MainActivity$Client;->this$0:Llite/code/qin/MainActivity;

    # invokes: Llite/code/qin/MainActivity;->inject()V
    invoke-static {p1}, Llite/code/qin/MainActivity;->access$1300(Llite/code/qin/MainActivity;)V

    return-void
.end method

.method public onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .registers 6

    .line 569
    iget-object p1, p0, Llite/code/qin/MainActivity$Client;->this$0:Llite/code/qin/MainActivity;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    # setter for: Llite/code/qin/MainActivity;->loadStartedAt:J
    invoke-static {p1, v0, v1}, Llite/code/qin/MainActivity;->access$902(Llite/code/qin/MainActivity;J)J

    .line 570
    iget-object p1, p0, Llite/code/qin/MainActivity$Client;->this$0:Llite/code/qin/MainActivity;

    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p3

    invoke-virtual {p3}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p3

    if-nez p3, :cond_18

    const-string p3, ""

    goto :goto_20

    :cond_18
    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p3

    invoke-virtual {p3}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p3

    :goto_20
    # setter for: Llite/code/qin/MainActivity;->curPath:Ljava/lang/String;
    invoke-static {p1, p3}, Llite/code/qin/MainActivity;->access$502(Llite/code/qin/MainActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 571
    iget-object p1, p0, Llite/code/qin/MainActivity$Client;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->bar:Landroid/widget/ProgressBar;
    invoke-static {p1}, Llite/code/qin/MainActivity;->access$1100(Llite/code/qin/MainActivity;)Landroid/widget/ProgressBar;

    move-result-object p1

    iget-object p3, p0, Llite/code/qin/MainActivity$Client;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->shell:Landroid/webkit/WebView;
    invoke-static {p3}, Llite/code/qin/MainActivity;->access$1000(Llite/code/qin/MainActivity;)Landroid/webkit/WebView;

    move-result-object p3

    if-nez p3, :cond_33

    const/4 p3, 0x0

    goto :goto_35

    :cond_33
    const/16 p3, 0x8

    :goto_35
    invoke-virtual {p1, p3}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 572
    iget-object p1, p0, Llite/code/qin/MainActivity$Client;->this$0:Llite/code/qin/MainActivity;

    # setter for: Llite/code/qin/MainActivity;->lastUrl:Ljava/lang/String;
    invoke-static {p1, p2}, Llite/code/qin/MainActivity;->access$1202(Llite/code/qin/MainActivity;Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method

.method public onReceivedError(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;Landroid/webkit/WebResourceError;)V
    .registers 4

    .line 588
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->isForMainFrame()Z

    move-result p1

    if-eqz p1, :cond_13

    iget-object p1, p0, Llite/code/qin/MainActivity$Client;->this$0:Llite/code/qin/MainActivity;

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p2

    # invokes: Llite/code/qin/MainActivity;->onLiveFailed(Ljava/lang/String;)V
    invoke-static {p1, p2}, Llite/code/qin/MainActivity;->access$1400(Llite/code/qin/MainActivity;Ljava/lang/String;)V

    :cond_13
    return-void
.end method

.method public onReceivedHttpError(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;Landroid/webkit/WebResourceResponse;)V
    .registers 4

    .line 593
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->isForMainFrame()Z

    move-result p1

    if-eqz p1, :cond_1b

    invoke-virtual {p3}, Landroid/webkit/WebResourceResponse;->getStatusCode()I

    move-result p1

    const/16 p3, 0x1f4

    if-lt p1, p3, :cond_1b

    iget-object p1, p0, Llite/code/qin/MainActivity$Client;->this$0:Llite/code/qin/MainActivity;

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p2

    # invokes: Llite/code/qin/MainActivity;->onLiveFailed(Ljava/lang/String;)V
    invoke-static {p1, p2}, Llite/code/qin/MainActivity;->access$1400(Llite/code/qin/MainActivity;Ljava/lang/String;)V

    :cond_1b
    return-void
.end method

.method public onRenderProcessGone(Landroid/webkit/WebView;Landroid/webkit/RenderProcessGoneDetail;)Z
    .registers 4

    .line 640
    invoke-virtual {p1}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_b

    invoke-virtual {p1}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object p2

    goto :goto_11

    :cond_b
    iget-object p2, p0, Llite/code/qin/MainActivity$Client;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->lastUrl:Ljava/lang/String;
    invoke-static {p2}, Llite/code/qin/MainActivity;->access$1200(Llite/code/qin/MainActivity;)Ljava/lang/String;

    move-result-object p2

    .line 641
    :goto_11
    iget-object v0, p0, Llite/code/qin/MainActivity$Client;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->root:Landroid/widget/FrameLayout;
    invoke-static {v0}, Llite/code/qin/MainActivity;->access$2200(Llite/code/qin/MainActivity;)Landroid/widget/FrameLayout;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 642
    invoke-virtual {p1}, Landroid/webkit/WebView;->destroy()V

    .line 643
    iget-object p1, p0, Llite/code/qin/MainActivity$Client;->this$0:Llite/code/qin/MainActivity;

    invoke-virtual {p1}, Llite/code/qin/MainActivity;->isFinishing()Z

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_27

    return v0

    .line 644
    :cond_27
    iget-object p1, p0, Llite/code/qin/MainActivity$Client;->this$0:Llite/code/qin/MainActivity;

    # invokes: Llite/code/qin/MainActivity;->createWebView()V
    invoke-static {p1}, Llite/code/qin/MainActivity;->access$2300(Llite/code/qin/MainActivity;)V

    .line 645
    iget-object p1, p0, Llite/code/qin/MainActivity$Client;->this$0:Llite/code/qin/MainActivity;

    # invokes: Llite/code/qin/MainActivity;->showShell()Z
    invoke-static {p1}, Llite/code/qin/MainActivity;->access$2400(Llite/code/qin/MainActivity;)Z

    .line 646
    iget-object p1, p0, Llite/code/qin/MainActivity$Client;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;
    invoke-static {p1}, Llite/code/qin/MainActivity;->access$2500(Llite/code/qin/MainActivity;)Landroid/webkit/WebView;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 647
    iget-object p1, p0, Llite/code/qin/MainActivity$Client;->this$0:Llite/code/qin/MainActivity;

    # invokes: Llite/code/qin/MainActivity;->startPolling()V
    invoke-static {p1}, Llite/code/qin/MainActivity;->access$2000(Llite/code/qin/MainActivity;)V

    return v0
.end method

.method public shouldInterceptRequest(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Landroid/webkit/WebResourceResponse;
    .registers 12

    .line 544
    iget-object p1, p0, Llite/code/qin/MainActivity$Client;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->blockTrackers:Z
    invoke-static {p1}, Llite/code/qin/MainActivity;->access$400(Llite/code/qin/MainActivity;)Z

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_a

    return-object v0

    .line 545
    :cond_a
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_15

    return-object v0

    .line 548
    :cond_15
    const-string p2, "m.stripe.network"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    const/4 v1, 0x0

    if-nez p2, :cond_39

    const-string p2, "m.stripe.com"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_39

    const-string p2, "r.stripe.com"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_39

    const-string p2, "q.stripe.com"

    .line 549
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_37

    goto :goto_39

    :cond_37
    move p2, v1

    goto :goto_3a

    :cond_39
    :goto_39
    const/4 p2, 0x1

    :goto_3a
    if-eqz p2, :cond_4b

    .line 550
    iget-object v2, p0, Llite/code/qin/MainActivity$Client;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->curPath:Ljava/lang/String;
    invoke-static {v2}, Llite/code/qin/MainActivity;->access$500(Llite/code/qin/MainActivity;)Ljava/lang/String;

    move-result-object v2

    const-string v3, ".*(billing|upgrade|subscri|plan|payment|checkout|pricing|team|enterprise).*"

    invoke-virtual {v2, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4b

    return-object v0

    :cond_4b
    if-nez p2, :cond_54

    .line 551
    # invokes: Llite/code/qin/MainActivity;->isTracker(Ljava/lang/String;)Z
    invoke-static {p1}, Llite/code/qin/MainActivity;->access$600(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_54

    return-object v0

    .line 552
    :cond_54
    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    .line 553
    const-string p1, "Access-Control-Allow-Origin"

    const-string p2, "*"

    invoke-interface {v7, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 554
    new-instance p1, Landroid/webkit/WebResourceResponse;

    new-instance v8, Ljava/io/ByteArrayInputStream;

    new-array p2, v1, [B

    invoke-direct {v8, p2}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    const-string v3, "text/plain"

    const-string v4, "utf-8"

    const/16 v5, 0xcc

    const-string v6, "No Content"

    move-object v2, p1

    invoke-direct/range {v2 .. v8}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/util/Map;Ljava/io/InputStream;)V

    return-object p1
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z
    .registers 4

    .line 560
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->isForMainFrame()Z

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_8

    return v0

    .line 561
    :cond_8
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object p1

    .line 562
    # invokes: Llite/code/qin/MainActivity;->isInternal(Landroid/net/Uri;)Z
    invoke-static {p1}, Llite/code/qin/MainActivity;->access$700(Landroid/net/Uri;)Z

    move-result p2

    if-eqz p2, :cond_13

    return v0

    .line 563
    :cond_13
    iget-object p2, p0, Llite/code/qin/MainActivity$Client;->this$0:Llite/code/qin/MainActivity;

    # invokes: Llite/code/qin/MainActivity;->openExternal(Landroid/net/Uri;)V
    invoke-static {p2, p1}, Llite/code/qin/MainActivity;->access$800(Llite/code/qin/MainActivity;Landroid/net/Uri;)V

    const/4 p1, 0x1

    return p1
.end method
