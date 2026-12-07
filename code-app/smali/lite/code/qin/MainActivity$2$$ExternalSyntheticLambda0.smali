.class public final synthetic Llite/code/qin/MainActivity$2$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/webkit/ValueCallback;


# instance fields
.field public final synthetic f$0:Llite/code/qin/MainActivity$2;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Llite/code/qin/MainActivity$2;ILjava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llite/code/qin/MainActivity$2$$ExternalSyntheticLambda0;->f$0:Llite/code/qin/MainActivity$2;

    iput p2, p0, Llite/code/qin/MainActivity$2$$ExternalSyntheticLambda0;->f$1:I

    iput-object p3, p0, Llite/code/qin/MainActivity$2$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    iput-object p4, p0, Llite/code/qin/MainActivity$2$$ExternalSyntheticLambda0;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onReceiveValue(Ljava/lang/Object;)V
    .registers 6

    .line 0
    iget-object v0, p0, Llite/code/qin/MainActivity$2$$ExternalSyntheticLambda0;->f$0:Llite/code/qin/MainActivity$2;

    iget v1, p0, Llite/code/qin/MainActivity$2$$ExternalSyntheticLambda0;->f$1:I

    iget-object v2, p0, Llite/code/qin/MainActivity$2$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    iget-object v3, p0, Llite/code/qin/MainActivity$2$$ExternalSyntheticLambda0;->f$3:Ljava/lang/String;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3, p1}, Llite/code/qin/MainActivity$2;->lambda$run$0$lite-code-qin-MainActivity$2(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
