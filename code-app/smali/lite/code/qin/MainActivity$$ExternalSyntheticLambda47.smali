.class public final synthetic Llite/code/qin/MainActivity$$ExternalSyntheticLambda47;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field public final synthetic f$0:Llite/code/qin/MainActivity;


# direct methods
.method public synthetic constructor <init>(Llite/code/qin/MainActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llite/code/qin/MainActivity$$ExternalSyntheticLambda47;->f$0:Llite/code/qin/MainActivity;

    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 4

    .line 0
    iget-object v0, p0, Llite/code/qin/MainActivity$$ExternalSyntheticLambda47;->f$0:Llite/code/qin/MainActivity;

    invoke-virtual {v0, p1, p2}, Llite/code/qin/MainActivity;->lambda$createWebView$6$lite-code-qin-MainActivity(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
