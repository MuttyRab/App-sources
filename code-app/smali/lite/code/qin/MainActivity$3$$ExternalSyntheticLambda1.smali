.class public final synthetic Llite/code/qin/MainActivity$3$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Llite/code/qin/MainActivity$3;

.field public final synthetic f$1:Landroid/net/ConnectivityManager;


# direct methods
.method public synthetic constructor <init>(Llite/code/qin/MainActivity$3;Landroid/net/ConnectivityManager;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llite/code/qin/MainActivity$3$$ExternalSyntheticLambda1;->f$0:Llite/code/qin/MainActivity$3;

    iput-object p2, p0, Llite/code/qin/MainActivity$3$$ExternalSyntheticLambda1;->f$1:Landroid/net/ConnectivityManager;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Llite/code/qin/MainActivity$3$$ExternalSyntheticLambda1;->f$0:Llite/code/qin/MainActivity$3;

    iget-object v1, p0, Llite/code/qin/MainActivity$3$$ExternalSyntheticLambda1;->f$1:Landroid/net/ConnectivityManager;

    invoke-virtual {v0, v1}, Llite/code/qin/MainActivity$3;->lambda$onLost$1$lite-code-qin-MainActivity$3(Landroid/net/ConnectivityManager;)V

    return-void
.end method
