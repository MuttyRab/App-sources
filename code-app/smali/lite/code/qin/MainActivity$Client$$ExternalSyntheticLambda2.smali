.class public final synthetic Llite/code/qin/MainActivity$Client$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Llite/code/qin/MainActivity$Client;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Llite/code/qin/MainActivity$Client;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llite/code/qin/MainActivity$Client$$ExternalSyntheticLambda2;->f$0:Llite/code/qin/MainActivity$Client;

    iput-object p2, p0, Llite/code/qin/MainActivity$Client$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Llite/code/qin/MainActivity$Client$$ExternalSyntheticLambda2;->f$0:Llite/code/qin/MainActivity$Client;

    iget-object v1, p0, Llite/code/qin/MainActivity$Client$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    invoke-virtual {v0, v1}, Llite/code/qin/MainActivity$Client;->lambda$doUpdateVisitedHistory$2$lite-code-qin-MainActivity$Client(Ljava/lang/String;)V

    return-void
.end method
