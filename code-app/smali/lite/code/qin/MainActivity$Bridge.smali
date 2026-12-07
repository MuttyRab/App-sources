.class Llite/code/qin/MainActivity$Bridge;
.super Ljava/lang/Object;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Llite/code/qin/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Bridge"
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

    .line 1583
    iput-object p1, p0, Llite/code/qin/MainActivity$Bridge;->this$0:Llite/code/qin/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Llite/code/qin/MainActivity;Llite/code/qin/MainActivity$1;)V
    .registers 3

    .line 1583
    invoke-direct {p0, p1}, Llite/code/qin/MainActivity$Bridge;-><init>(Llite/code/qin/MainActivity;)V

    return-void
.end method

.method static synthetic lambda$pickModel$1(Llite/code/qin/MainActivity;)V
    .registers 1

    .line 1596
    # invokes: Llite/code/qin/MainActivity;->showModelPicker()V
    invoke-static {p0}, Llite/code/qin/MainActivity;->access$3700(Llite/code/qin/MainActivity;)V

    return-void
.end method


# virtual methods
.method public draft(Ljava/lang/String;)V
    .registers 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1601
    iget-object v0, p0, Llite/code/qin/MainActivity$Bridge;->this$0:Llite/code/qin/MainActivity;

    if-nez p1, :cond_6

    const-string p1, ""

    :cond_6
    # setter for: Llite/code/qin/MainActivity;->shellDraft:Ljava/lang/String;
    invoke-static {v0, p1}, Llite/code/qin/MainActivity;->access$4802(Llite/code/qin/MainActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 1602
    iget-object p1, p0, Llite/code/qin/MainActivity$Bridge;->this$0:Llite/code/qin/MainActivity;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    # setter for: Llite/code/qin/MainActivity;->lastShellInput:J
    invoke-static {p1, v0, v1}, Llite/code/qin/MainActivity;->access$4902(Llite/code/qin/MainActivity;J)J

    .line 1603
    iget-object p1, p0, Llite/code/qin/MainActivity$Bridge;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->shellUrl:Ljava/lang/String;
    invoke-static {p1}, Llite/code/qin/MainActivity;->access$5000(Llite/code/qin/MainActivity;)Ljava/lang/String;

    move-result-object p1

    .line 1604
    iget-object v0, p0, Llite/code/qin/MainActivity$Bridge;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {v0}, Llite/code/qin/MainActivity;->access$1800(Llite/code/qin/MainActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Llite/code/qin/MainActivity$Bridge$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1}, Llite/code/qin/MainActivity$Bridge$$ExternalSyntheticLambda2;-><init>(Llite/code/qin/MainActivity$Bridge;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$draft$2$lite-code-qin-MainActivity$Bridge(Ljava/lang/String;)V
    .registers 5

    .line 1604
    iget-object v0, p0, Llite/code/qin/MainActivity$Bridge;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->prefs:Landroid/content/SharedPreferences;
    invoke-static {v0}, Llite/code/qin/MainActivity;->access$3200(Llite/code/qin/MainActivity;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p0, Llite/code/qin/MainActivity$Bridge;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->shellDraft:Ljava/lang/String;
    invoke-static {v1}, Llite/code/qin/MainActivity;->access$4800(Llite/code/qin/MainActivity;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "draft"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    if-nez p1, :cond_1a

    const-string p1, ""

    :cond_1a
    const-string v1, "draftUrl"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$send$0$lite-code-qin-MainActivity$Bridge(Ljava/lang/String;)V
    .registers 5

    .line 1587
    iget-object v0, p0, Llite/code/qin/MainActivity$Bridge;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->pending:Ljava/lang/String;
    invoke-static {v0}, Llite/code/qin/MainActivity;->access$3900(Llite/code/qin/MainActivity;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_9

    goto :goto_23

    :cond_9
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Llite/code/qin/MainActivity$Bridge;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->pending:Ljava/lang/String;
    invoke-static {v2}, Llite/code/qin/MainActivity;->access$3900(Llite/code/qin/MainActivity;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_23
    iget-object v1, p0, Llite/code/qin/MainActivity$Bridge;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->shellUrl:Ljava/lang/String;
    invoke-static {v1}, Llite/code/qin/MainActivity;->access$5000(Llite/code/qin/MainActivity;)Ljava/lang/String;

    move-result-object v1

    # invokes: Llite/code/qin/MainActivity;->setPending(Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v0, p1, v1}, Llite/code/qin/MainActivity;->access$4000(Llite/code/qin/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 1588
    iget-object p1, p0, Llite/code/qin/MainActivity$Bridge;->this$0:Llite/code/qin/MainActivity;

    # invokes: Llite/code/qin/MainActivity;->updatePill()V
    invoke-static {p1}, Llite/code/qin/MainActivity;->access$4100(Llite/code/qin/MainActivity;)V

    .line 1589
    iget-object p1, p0, Llite/code/qin/MainActivity$Bridge;->this$0:Llite/code/qin/MainActivity;

    # invokes: Llite/code/qin/MainActivity;->startPolling()V
    invoke-static {p1}, Llite/code/qin/MainActivity;->access$2000(Llite/code/qin/MainActivity;)V

    return-void
.end method

.method public pickModel()V
    .registers 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1596
    iget-object v0, p0, Llite/code/qin/MainActivity$Bridge;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {v0}, Llite/code/qin/MainActivity;->access$1800(Llite/code/qin/MainActivity;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Llite/code/qin/MainActivity$Bridge;->this$0:Llite/code/qin/MainActivity;

    new-instance v2, Llite/code/qin/MainActivity$Bridge$$ExternalSyntheticLambda1;

    invoke-direct {v2, v1}, Llite/code/qin/MainActivity$Bridge$$ExternalSyntheticLambda1;-><init>(Llite/code/qin/MainActivity;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public send(Ljava/lang/String;)V
    .registers 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1586
    iget-object v0, p0, Llite/code/qin/MainActivity$Bridge;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {v0}, Llite/code/qin/MainActivity;->access$1800(Llite/code/qin/MainActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Llite/code/qin/MainActivity$Bridge$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Llite/code/qin/MainActivity$Bridge$$ExternalSyntheticLambda0;-><init>(Llite/code/qin/MainActivity$Bridge;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
