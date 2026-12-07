.class public final synthetic Llite/code/qin/MainActivity$$ExternalSyntheticLambda59;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/webkit/ValueCallback;


# instance fields
.field public final synthetic f$0:Llite/code/qin/MainActivity;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Llite/code/qin/MainActivity;Ljava/lang/String;Z)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llite/code/qin/MainActivity$$ExternalSyntheticLambda59;->f$0:Llite/code/qin/MainActivity;

    iput-object p2, p0, Llite/code/qin/MainActivity$$ExternalSyntheticLambda59;->f$1:Ljava/lang/String;

    iput-boolean p3, p0, Llite/code/qin/MainActivity$$ExternalSyntheticLambda59;->f$2:Z

    return-void
.end method


# virtual methods
.method public final onReceiveValue(Ljava/lang/Object;)V
    .registers 5

    .line 0
    iget-object v0, p0, Llite/code/qin/MainActivity$$ExternalSyntheticLambda59;->f$0:Llite/code/qin/MainActivity;

    iget-object v1, p0, Llite/code/qin/MainActivity$$ExternalSyntheticLambda59;->f$1:Ljava/lang/String;

    iget-boolean v2, p0, Llite/code/qin/MainActivity$$ExternalSyntheticLambda59;->f$2:Z

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, v1, v2, p1}, Llite/code/qin/MainActivity;->lambda$savePage$36$lite-code-qin-MainActivity(Ljava/lang/String;ZLjava/lang/String;)V

    return-void
.end method
