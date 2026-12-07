.class public final synthetic Llite/code/qin/MainActivity$$ExternalSyntheticLambda52;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Llite/code/qin/MainActivity;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Llite/code/qin/MainActivity;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llite/code/qin/MainActivity$$ExternalSyntheticLambda52;->f$0:Llite/code/qin/MainActivity;

    iput-object p2, p0, Llite/code/qin/MainActivity$$ExternalSyntheticLambda52;->f$1:Ljava/lang/String;

    iput-object p3, p0, Llite/code/qin/MainActivity$$ExternalSyntheticLambda52;->f$2:Ljava/lang/String;

    iput p4, p0, Llite/code/qin/MainActivity$$ExternalSyntheticLambda52;->f$3:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Llite/code/qin/MainActivity$$ExternalSyntheticLambda52;->f$0:Llite/code/qin/MainActivity;

    iget-object v1, p0, Llite/code/qin/MainActivity$$ExternalSyntheticLambda52;->f$1:Ljava/lang/String;

    iget-object v2, p0, Llite/code/qin/MainActivity$$ExternalSyntheticLambda52;->f$2:Ljava/lang/String;

    iget v3, p0, Llite/code/qin/MainActivity$$ExternalSyntheticLambda52;->f$3:I

    invoke-virtual {v0, v1, v2, v3}, Llite/code/qin/MainActivity;->lambda$freezePage$33$lite-code-qin-MainActivity(Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method
