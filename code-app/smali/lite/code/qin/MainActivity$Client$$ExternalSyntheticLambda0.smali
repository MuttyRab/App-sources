.class public final synthetic Llite/code/qin/MainActivity$Client$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/webkit/ValueCallback;


# instance fields
.field public final synthetic f$0:Llite/code/qin/MainActivity$Client;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Llite/code/qin/MainActivity$Client;ILjava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llite/code/qin/MainActivity$Client$$ExternalSyntheticLambda0;->f$0:Llite/code/qin/MainActivity$Client;

    iput p2, p0, Llite/code/qin/MainActivity$Client$$ExternalSyntheticLambda0;->f$1:I

    iput-object p3, p0, Llite/code/qin/MainActivity$Client$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onReceiveValue(Ljava/lang/Object;)V
    .registers 5

    .line 0
    iget-object v0, p0, Llite/code/qin/MainActivity$Client$$ExternalSyntheticLambda0;->f$0:Llite/code/qin/MainActivity$Client;

    iget v1, p0, Llite/code/qin/MainActivity$Client$$ExternalSyntheticLambda0;->f$1:I

    iget-object v2, p0, Llite/code/qin/MainActivity$Client$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, v1, v2, p1}, Llite/code/qin/MainActivity$Client;->lambda$doUpdateVisitedHistory$0$lite-code-qin-MainActivity$Client(ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method
