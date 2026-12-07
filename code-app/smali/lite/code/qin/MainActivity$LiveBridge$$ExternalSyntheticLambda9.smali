.class public final synthetic Llite/code/qin/MainActivity$LiveBridge$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Llite/code/qin/MainActivity$LiveBridge;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Llite/code/qin/MainActivity$LiveBridge;Z)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llite/code/qin/MainActivity$LiveBridge$$ExternalSyntheticLambda9;->f$0:Llite/code/qin/MainActivity$LiveBridge;

    iput-boolean p2, p0, Llite/code/qin/MainActivity$LiveBridge$$ExternalSyntheticLambda9;->f$1:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Llite/code/qin/MainActivity$LiveBridge$$ExternalSyntheticLambda9;->f$0:Llite/code/qin/MainActivity$LiveBridge;

    iget-boolean v1, p0, Llite/code/qin/MainActivity$LiveBridge$$ExternalSyntheticLambda9;->f$1:Z

    invoke-virtual {v0, v1}, Llite/code/qin/MainActivity$LiveBridge;->lambda$overlay$0$lite-code-qin-MainActivity$LiveBridge(Z)V

    return-void
.end method
