.class public final synthetic Llite/code/qin/MainActivity$LiveBridge$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Llite/code/qin/MainActivity;


# direct methods
.method public synthetic constructor <init>(Llite/code/qin/MainActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llite/code/qin/MainActivity$LiveBridge$$ExternalSyntheticLambda6;->f$0:Llite/code/qin/MainActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Llite/code/qin/MainActivity$LiveBridge$$ExternalSyntheticLambda6;->f$0:Llite/code/qin/MainActivity;

    invoke-static {v0}, Llite/code/qin/MainActivity$LiveBridge;->lambda$openPicker$6(Llite/code/qin/MainActivity;)V

    return-void
.end method
