.class Llite/code/qin/MainActivity$3;
.super Landroid/net/ConnectivityManager$NetworkCallback;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Llite/code/qin/MainActivity;->registerNetwork()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Llite/code/qin/MainActivity;

.field final synthetic val$cm:Landroid/net/ConnectivityManager;


# direct methods
.method constructor <init>(Llite/code/qin/MainActivity;Landroid/net/ConnectivityManager;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 1519
    iput-object p1, p0, Llite/code/qin/MainActivity$3;->this$0:Llite/code/qin/MainActivity;

    iput-object p2, p0, Llite/code/qin/MainActivity$3;->val$cm:Landroid/net/ConnectivityManager;

    invoke-direct {p0}, Landroid/net/ConnectivityManager$NetworkCallback;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onCapabilitiesChanged$0$lite-code-qin-MainActivity$3(Z)V
    .registers 3

    .line 1524
    iget-object v0, p0, Llite/code/qin/MainActivity$3;->this$0:Llite/code/qin/MainActivity;

    # invokes: Llite/code/qin/MainActivity;->netState(Z)V
    invoke-static {v0, p1}, Llite/code/qin/MainActivity;->access$4700(Llite/code/qin/MainActivity;Z)V

    return-void
.end method

.method synthetic lambda$onLost$1$lite-code-qin-MainActivity$3(Landroid/net/ConnectivityManager;)V
    .registers 4

    .line 1530
    invoke-virtual {p1}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object p1

    .line 1531
    iget-object v0, p0, Llite/code/qin/MainActivity$3;->this$0:Llite/code/qin/MainActivity;

    if-eqz p1, :cond_16

    const/16 v1, 0x10

    invoke-virtual {p1, v1}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result p1

    if-eqz p1, :cond_16

    const/4 p1, 0x1

    goto :goto_17

    :cond_16
    const/4 p1, 0x0

    :goto_17
    # invokes: Llite/code/qin/MainActivity;->netState(Z)V
    invoke-static {v0, p1}, Llite/code/qin/MainActivity;->access$4700(Llite/code/qin/MainActivity;Z)V

    return-void
.end method

.method public onCapabilitiesChanged(Landroid/net/Network;Landroid/net/NetworkCapabilities;)V
    .registers 4

    const/16 p1, 0xc

    .line 1522
    invoke-virtual {p2, p1}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result p1

    if-eqz p1, :cond_12

    const/16 p1, 0x10

    .line 1523
    invoke-virtual {p2, p1}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result p1

    if-eqz p1, :cond_12

    const/4 p1, 0x1

    goto :goto_13

    :cond_12
    const/4 p1, 0x0

    .line 1524
    :goto_13
    iget-object p2, p0, Llite/code/qin/MainActivity$3;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {p2}, Llite/code/qin/MainActivity;->access$1800(Llite/code/qin/MainActivity;)Landroid/os/Handler;

    move-result-object p2

    new-instance v0, Llite/code/qin/MainActivity$3$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Llite/code/qin/MainActivity$3$$ExternalSyntheticLambda0;-><init>(Llite/code/qin/MainActivity$3;Z)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onLost(Landroid/net/Network;)V
    .registers 4

    .line 1529
    iget-object p1, p0, Llite/code/qin/MainActivity$3;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->ui:Landroid/os/Handler;
    invoke-static {p1}, Llite/code/qin/MainActivity;->access$1800(Llite/code/qin/MainActivity;)Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Llite/code/qin/MainActivity$3;->val$cm:Landroid/net/ConnectivityManager;

    new-instance v1, Llite/code/qin/MainActivity$3$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, v0}, Llite/code/qin/MainActivity$3$$ExternalSyntheticLambda1;-><init>(Llite/code/qin/MainActivity$3;Landroid/net/ConnectivityManager;)V

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
