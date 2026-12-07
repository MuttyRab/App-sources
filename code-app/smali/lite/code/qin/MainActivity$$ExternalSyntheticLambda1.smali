.class public final synthetic Llite/code/qin/MainActivity$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/webkit/ValueCallback;


# instance fields
.field public final synthetic f$0:Llite/code/qin/MainActivity;

.field public final synthetic f$1:I

.field public final synthetic f$2:Landroid/webkit/WebView;


# direct methods
.method public synthetic constructor <init>(Llite/code/qin/MainActivity;ILandroid/webkit/WebView;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llite/code/qin/MainActivity$$ExternalSyntheticLambda1;->f$0:Llite/code/qin/MainActivity;

    iput p2, p0, Llite/code/qin/MainActivity$$ExternalSyntheticLambda1;->f$1:I

    iput-object p3, p0, Llite/code/qin/MainActivity$$ExternalSyntheticLambda1;->f$2:Landroid/webkit/WebView;

    return-void
.end method


# virtual methods
.method public final onReceiveValue(Ljava/lang/Object;)V
    .registers 5

    .line 0
    iget-object v0, p0, Llite/code/qin/MainActivity$$ExternalSyntheticLambda1;->f$0:Llite/code/qin/MainActivity;

    iget v1, p0, Llite/code/qin/MainActivity$$ExternalSyntheticLambda1;->f$1:I

    iget-object v2, p0, Llite/code/qin/MainActivity$$ExternalSyntheticLambda1;->f$2:Landroid/webkit/WebView;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, v1, v2, p1}, Llite/code/qin/MainActivity;->lambda$liftFor$30$lite-code-qin-MainActivity(ILandroid/webkit/WebView;Ljava/lang/String;)V

    return-void
.end method
