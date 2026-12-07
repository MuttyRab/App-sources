.class Llite/code/qin/MainActivity$1;
.super Landroid/webkit/WebViewRenderProcessClient;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Llite/code/qin/MainActivity;->createWebView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Llite/code/qin/MainActivity;


# direct methods
.method constructor <init>(Llite/code/qin/MainActivity;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 357
    iput-object p1, p0, Llite/code/qin/MainActivity$1;->this$0:Llite/code/qin/MainActivity;

    invoke-direct {p0}, Landroid/webkit/WebViewRenderProcessClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onRenderProcessResponsive(Landroid/webkit/WebView;Landroid/webkit/WebViewRenderProcess;)V
    .registers 3

    .line 369
    iget-object p1, p0, Llite/code/qin/MainActivity$1;->this$0:Llite/code/qin/MainActivity;

    const/4 p2, 0x0

    # setter for: Llite/code/qin/MainActivity;->hangStrikes:I
    invoke-static {p1, p2}, Llite/code/qin/MainActivity;->access$302(Llite/code/qin/MainActivity;I)I

    return-void
.end method

.method public onRenderProcessUnresponsive(Landroid/webkit/WebView;Landroid/webkit/WebViewRenderProcess;)V
    .registers 4

    if-eqz p2, :cond_14

    .line 361
    iget-object p1, p0, Llite/code/qin/MainActivity$1;->this$0:Llite/code/qin/MainActivity;

    # ++operator for: Llite/code/qin/MainActivity;->hangStrikes:I
    invoke-static {p1}, Llite/code/qin/MainActivity;->access$304(Llite/code/qin/MainActivity;)I

    move-result p1

    const/4 v0, 0x6

    if-lt p1, v0, :cond_14

    .line 362
    iget-object p1, p0, Llite/code/qin/MainActivity$1;->this$0:Llite/code/qin/MainActivity;

    const/4 v0, 0x0

    # setter for: Llite/code/qin/MainActivity;->hangStrikes:I
    invoke-static {p1, v0}, Llite/code/qin/MainActivity;->access$302(Llite/code/qin/MainActivity;I)I

    .line 363
    invoke-virtual {p2}, Landroid/webkit/WebViewRenderProcess;->terminate()Z

    :cond_14
    return-void
.end method
