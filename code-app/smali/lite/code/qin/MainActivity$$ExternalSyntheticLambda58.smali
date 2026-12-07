.class public final synthetic Llite/code/qin/MainActivity$$ExternalSyntheticLambda58;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Llite/code/qin/MainActivity;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Landroid/widget/CompoundButton;

.field public final synthetic f$3:Ljava/util/List;

.field public final synthetic f$4:Ljava/lang/String;

.field public final synthetic f$5:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Llite/code/qin/MainActivity;ZLandroid/widget/CompoundButton;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llite/code/qin/MainActivity$$ExternalSyntheticLambda58;->f$0:Llite/code/qin/MainActivity;

    iput-boolean p2, p0, Llite/code/qin/MainActivity$$ExternalSyntheticLambda58;->f$1:Z

    iput-object p3, p0, Llite/code/qin/MainActivity$$ExternalSyntheticLambda58;->f$2:Landroid/widget/CompoundButton;

    iput-object p4, p0, Llite/code/qin/MainActivity$$ExternalSyntheticLambda58;->f$3:Ljava/util/List;

    iput-object p5, p0, Llite/code/qin/MainActivity$$ExternalSyntheticLambda58;->f$4:Ljava/lang/String;

    iput-object p6, p0, Llite/code/qin/MainActivity$$ExternalSyntheticLambda58;->f$5:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 9

    .line 0
    iget-object v0, p0, Llite/code/qin/MainActivity$$ExternalSyntheticLambda58;->f$0:Llite/code/qin/MainActivity;

    iget-boolean v1, p0, Llite/code/qin/MainActivity$$ExternalSyntheticLambda58;->f$1:Z

    iget-object v2, p0, Llite/code/qin/MainActivity$$ExternalSyntheticLambda58;->f$2:Landroid/widget/CompoundButton;

    iget-object v3, p0, Llite/code/qin/MainActivity$$ExternalSyntheticLambda58;->f$3:Ljava/util/List;

    iget-object v4, p0, Llite/code/qin/MainActivity$$ExternalSyntheticLambda58;->f$4:Ljava/lang/String;

    iget-object v5, p0, Llite/code/qin/MainActivity$$ExternalSyntheticLambda58;->f$5:Ljava/lang/String;

    move-object v6, p1

    invoke-virtual/range {v0 .. v6}, Llite/code/qin/MainActivity;->lambda$showGenericSheet$53$lite-code-qin-MainActivity(ZLandroid/widget/CompoundButton;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Landroid/view/View;)V

    return-void
.end method
