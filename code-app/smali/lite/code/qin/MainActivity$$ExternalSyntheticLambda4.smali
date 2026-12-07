.class public final synthetic Llite/code/qin/MainActivity$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field public final synthetic f$0:Llite/code/qin/MainActivity;


# direct methods
.method public synthetic constructor <init>(Llite/code/qin/MainActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llite/code/qin/MainActivity$$ExternalSyntheticLambda4;->f$0:Llite/code/qin/MainActivity;

    return-void
.end method


# virtual methods
.method public final onDismiss(Landroid/content/DialogInterface;)V
    .registers 3

    .line 0
    iget-object v0, p0, Llite/code/qin/MainActivity$$ExternalSyntheticLambda4;->f$0:Llite/code/qin/MainActivity;

    invoke-virtual {v0, p1}, Llite/code/qin/MainActivity;->lambda$showModelPicker$52$lite-code-qin-MainActivity(Landroid/content/DialogInterface;)V

    return-void
.end method
