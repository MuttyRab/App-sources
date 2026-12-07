.class public final synthetic Llite/code/qin/MainActivity$$ExternalSyntheticLambda41;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Llite/code/qin/MainActivity;

.field public final synthetic f$1:Landroid/webkit/WebView;


# direct methods
.method public synthetic constructor <init>(Llite/code/qin/MainActivity;Landroid/webkit/WebView;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llite/code/qin/MainActivity$$ExternalSyntheticLambda41;->f$0:Llite/code/qin/MainActivity;

    iput-object p2, p0, Llite/code/qin/MainActivity$$ExternalSyntheticLambda41;->f$1:Landroid/webkit/WebView;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Llite/code/qin/MainActivity$$ExternalSyntheticLambda41;->f$0:Llite/code/qin/MainActivity;

    iget-object v1, p0, Llite/code/qin/MainActivity$$ExternalSyntheticLambda41;->f$1:Landroid/webkit/WebView;

    invoke-virtual {v0, v1}, Llite/code/qin/MainActivity;->lambda$hideShell$41$lite-code-qin-MainActivity(Landroid/webkit/WebView;)V

    return-void
.end method
