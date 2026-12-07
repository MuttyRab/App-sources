.class Llite/code/qin/MainActivity$4;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Llite/code/qin/MainActivity;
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

    .line 1858
    iput-object p1, p0, Llite/code/qin/MainActivity$4;->this$0:Llite/code/qin/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$run$0$lite-code-qin-MainActivity$4(Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    .line 1866
    :try_start_0
    const-string v0, "\""

    const-string v1, ""

    invoke-virtual {p2, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p2

    const-string v0, ":"

    invoke-virtual {p2, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    .line 1867
    aget-object v0, p2, v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    const/4 v2, 0x1

    .line 1868
    aget-object p2, p2, v2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    .line 1869
    iget-object v3, p0, Llite/code/qin/MainActivity$4;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->savedMut:I
    invoke-static {v3}, Llite/code/qin/MainActivity;->access$5200(Llite/code/qin/MainActivity;)I

    move-result v3

    if-ne p2, v3, :cond_30

    iget-object v3, p0, Llite/code/qin/MainActivity$4;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->savedMutUrl:Ljava/lang/String;
    invoke-static {v3}, Llite/code/qin/MainActivity;->access$5300(Llite/code/qin/MainActivity;)Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v3}, Llite/code/qin/MainActivity;->samePage(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_56

    :cond_30
    const-wide/16 v3, 0x7d0

    cmp-long v0, v0, v3

    if-ltz v0, :cond_56

    .line 1870
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v3, p0, Llite/code/qin/MainActivity$4;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->lastTouch:J
    invoke-static {v3}, Llite/code/qin/MainActivity;->access$2600(Llite/code/qin/MainActivity;)J

    move-result-wide v3

    sub-long/2addr v0, v3

    const-wide/16 v3, 0x5dc

    cmp-long v0, v0, v3

    if-lez v0, :cond_56

    .line 1871
    iget-object v0, p0, Llite/code/qin/MainActivity$4;->this$0:Llite/code/qin/MainActivity;

    # setter for: Llite/code/qin/MainActivity;->savedMut:I
    invoke-static {v0, p2}, Llite/code/qin/MainActivity;->access$5202(Llite/code/qin/MainActivity;I)I

    .line 1872
    iget-object p2, p0, Llite/code/qin/MainActivity$4;->this$0:Llite/code/qin/MainActivity;

    # setter for: Llite/code/qin/MainActivity;->savedMutUrl:Ljava/lang/String;
    invoke-static {p2, p1}, Llite/code/qin/MainActivity;->access$5302(Llite/code/qin/MainActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 1873
    iget-object p1, p0, Llite/code/qin/MainActivity$4;->this$0:Llite/code/qin/MainActivity;

    # invokes: Llite/code/qin/MainActivity;->savePage(Z)V
    invoke-static {p1, v2}, Llite/code/qin/MainActivity;->access$5400(Llite/code/qin/MainActivity;Z)V
    :try_end_56
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_56} :catch_56

    :catch_56
    :cond_56
    return-void
.end method

.method public run()V
    .registers 4

    .line 1860
    iget-object v0, p0, Llite/code/qin/MainActivity$4;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;
    invoke-static {v0}, Llite/code/qin/MainActivity;->access$2500(Llite/code/qin/MainActivity;)Landroid/webkit/WebView;

    move-result-object v0

    if-eqz v0, :cond_57

    iget-object v0, p0, Llite/code/qin/MainActivity$4;->this$0:Llite/code/qin/MainActivity;

    invoke-virtual {v0}, Llite/code/qin/MainActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_57

    .line 1861
    :cond_11
    iget-object v0, p0, Llite/code/qin/MainActivity$4;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {v0}, Llite/code/qin/MainActivity;->access$1800(Llite/code/qin/MainActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0xbb8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1862
    iget-object v0, p0, Llite/code/qin/MainActivity$4;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->shell:Landroid/webkit/WebView;
    invoke-static {v0}, Llite/code/qin/MainActivity;->access$1000(Llite/code/qin/MainActivity;)Landroid/webkit/WebView;

    move-result-object v0

    if-nez v0, :cond_57

    iget-object v0, p0, Llite/code/qin/MainActivity$4;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->liveFailed:Z
    invoke-static {v0}, Llite/code/qin/MainActivity;->access$5100(Llite/code/qin/MainActivity;)Z

    move-result v0

    if-nez v0, :cond_57

    iget-object v0, p0, Llite/code/qin/MainActivity$4;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;
    invoke-static {v0}, Llite/code/qin/MainActivity;->access$2500(Llite/code/qin/MainActivity;)Landroid/webkit/WebView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Llite/code/qin/MainActivity;->saveable(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3d

    goto :goto_57

    .line 1863
    :cond_3d
    iget-object v0, p0, Llite/code/qin/MainActivity$4;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;
    invoke-static {v0}, Llite/code/qin/MainActivity;->access$2500(Llite/code/qin/MainActivity;)Landroid/webkit/WebView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v0

    .line 1864
    iget-object v1, p0, Llite/code/qin/MainActivity$4;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->web:Landroid/webkit/WebView;
    invoke-static {v1}, Llite/code/qin/MainActivity;->access$2500(Llite/code/qin/MainActivity;)Landroid/webkit/WebView;

    move-result-object v1

    new-instance v2, Llite/code/qin/MainActivity$4$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0}, Llite/code/qin/MainActivity$4$$ExternalSyntheticLambda0;-><init>(Llite/code/qin/MainActivity$4;Ljava/lang/String;)V

    const-string v0, "(function(){return (Date.now()-(window.__qLastMut||0))+\':\'+(window.__qMut||0)})()"

    invoke-virtual {v1, v0, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    :cond_57
    :goto_57
    return-void
.end method
