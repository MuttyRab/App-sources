.class public final synthetic Llite/code/qin/MainActivity$$ExternalSyntheticLambda22;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BiConsumer;


# instance fields
.field public final synthetic f$0:Ljava/util/List;

.field public final synthetic f$1:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Ljava/util/List;Ljava/util/List;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llite/code/qin/MainActivity$$ExternalSyntheticLambda22;->f$0:Ljava/util/List;

    iput-object p2, p0, Llite/code/qin/MainActivity$$ExternalSyntheticLambda22;->f$1:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 5

    .line 0
    iget-object v0, p0, Llite/code/qin/MainActivity$$ExternalSyntheticLambda22;->f$0:Ljava/util/List;

    iget-object v1, p0, Llite/code/qin/MainActivity$$ExternalSyntheticLambda22;->f$1:Ljava/util/List;

    check-cast p1, Ljava/lang/String;

    check-cast p2, Ljava/lang/Runnable;

    invoke-static {v0, v1, p1, p2}, Llite/code/qin/MainActivity;->lambda$showMenu$9(Ljava/util/List;Ljava/util/List;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method
