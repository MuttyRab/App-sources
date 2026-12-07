.class Llite/code/qin/MainActivity$2;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Llite/code/qin/MainActivity;->guardReconnect()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Llite/code/qin/MainActivity;

.field final synthetic val$html:Ljava/lang/String;

.field final synthetic val$until:J

.field final synthetic val$url:Ljava/lang/String;

.field final synthetic val$want:I


# direct methods
.method constructor <init>(Llite/code/qin/MainActivity;JLjava/lang/String;ILjava/lang/String;)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1485
    iput-object p1, p0, Llite/code/qin/MainActivity$2;->this$0:Llite/code/qin/MainActivity;

    iput-wide p2, p0, Llite/code/qin/MainActivity$2;->val$until:J

    iput-object p4, p0, Llite/code/qin/MainActivity$2;->val$url:Ljava/lang/String;

    iput p5, p0, Llite/code/qin/MainActivity$2;->val$want:I

    iput-object p6, p0, Llite/code/qin/MainActivity$2;->val$html:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$run$0$lite-code-qin-MainActivity$2(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 1492
    # invokes: Llite/code/qin/MainActivity;->readyCount(Ljava/lang/String;)I
    invoke-static {p4}, Llite/code/qin/MainActivity;->access$2800(Ljava/lang/String;)I

    move-result p4

    .line 1493
    iget-object v0, p0, Llite/code/qin/MainActivity$2;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->shell:Landroid/webkit/WebView;
    invoke-static {v0}, Llite/code/qin/MainActivity;->access$1000(Llite/code/qin/MainActivity;)Landroid/webkit/WebView;

    move-result-object v0

    if-nez v0, :cond_1c

    mul-int/lit8 p1, p1, 0x6

    div-int/lit8 p1, p1, 0xa

    if-ge p4, p1, :cond_1c

    .line 1494
    iget-object p1, p0, Llite/code/qin/MainActivity$2;->this$0:Llite/code/qin/MainActivity;

    # invokes: Llite/code/qin/MainActivity;->attachShell(Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {p1, p2, p3}, Llite/code/qin/MainActivity;->access$4600(Llite/code/qin/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 1495
    iget-object p1, p0, Llite/code/qin/MainActivity$2;->this$0:Llite/code/qin/MainActivity;

    # invokes: Llite/code/qin/MainActivity;->startPolling()V
    invoke-static {p1}, Llite/code/qin/MainActivity;->access$2000(Llite/code/qin/MainActivity;)V

    .line 1497
    :cond_1c
    iget-object p1, p0, Llite/code/qin/MainActivity$2;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {p1}, Llite/code/qin/MainActivity;->access$1800(Llite/code/qin/MainActivity;)Landroid/os/Handler;

    move-result-object p1

    const-wide/16 p2, 0x190

    invoke-virtual {p1, p0, p2, p3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public run()V
    .registers 6

    .line 1487
    iget-object v0, p0, Llite/code/qin/MainActivity$2;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;
    invoke-static {v0}, Llite/code/qin/MainActivity;->access$2500(Llite/code/qin/MainActivity;)Landroid/webkit/WebView;

    move-result-object v0

    if-eqz v0, :cond_44

    iget-object v0, p0, Llite/code/qin/MainActivity$2;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->online:Z
    invoke-static {v0}, Llite/code/qin/MainActivity;->access$1500(Llite/code/qin/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_44

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Llite/code/qin/MainActivity$2;->val$until:J

    cmp-long v0, v0, v2

    if-gtz v0, :cond_44

    iget-object v0, p0, Llite/code/qin/MainActivity$2;->val$url:Ljava/lang/String;

    iget-object v1, p0, Llite/code/qin/MainActivity$2;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;
    invoke-static {v1}, Llite/code/qin/MainActivity;->access$2500(Llite/code/qin/MainActivity;)Landroid/webkit/WebView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Llite/code/qin/MainActivity;->samePage(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2d

    goto :goto_44

    .line 1491
    :cond_2d
    iget-object v0, p0, Llite/code/qin/MainActivity$2;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;
    invoke-static {v0}, Llite/code/qin/MainActivity;->access$2500(Llite/code/qin/MainActivity;)Landroid/webkit/WebView;

    move-result-object v0

    iget v1, p0, Llite/code/qin/MainActivity$2;->val$want:I

    iget-object v2, p0, Llite/code/qin/MainActivity$2;->val$html:Ljava/lang/String;

    iget-object v3, p0, Llite/code/qin/MainActivity$2;->val$url:Ljava/lang/String;

    new-instance v4, Llite/code/qin/MainActivity$2$$ExternalSyntheticLambda0;

    invoke-direct {v4, p0, v1, v2, v3}, Llite/code/qin/MainActivity$2$$ExternalSyntheticLambda0;-><init>(Llite/code/qin/MainActivity$2;ILjava/lang/String;Ljava/lang/String;)V

    const-string v1, "(function(){var d=document;if(/^(Just a moment|Attention Required|One more step)/.test(d.title)||window._cf_chl_opt)return \'blocked\';if(/\\/(login|signup|magic-link|onboarding)/.test(location.pathname))return \'blocked\';if(d.readyState===\'loading\')return \'wait\';var e=[].slice.call(d.querySelectorAll(\'textarea,[contenteditable=\"true\"]\')).filter(function(x){return x.offsetParent!==null});var m=d.querySelector(\'main\');if(!m&&!e.length)return \'wait\';m=m||d.body;return \'ready:\'+m.getElementsByTagName(\'*\').length+\':\'+(e.length?1:0);})()"

    invoke-virtual {v0, v1, v4}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void

    .line 1488
    :cond_44
    :goto_44
    iget-object v0, p0, Llite/code/qin/MainActivity$2;->this$0:Llite/code/qin/MainActivity;

    const/4 v1, 0x0

    # setter for: Llite/code/qin/MainActivity;->freezeHtml:Ljava/lang/String;
    invoke-static {v0, v1}, Llite/code/qin/MainActivity;->access$4502(Llite/code/qin/MainActivity;Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method
