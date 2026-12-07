.class Llite/code/qin/MainActivity$Chrome;
.super Landroid/webkit/WebChromeClient;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Llite/code/qin/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Chrome"
.end annotation


# instance fields
.field final synthetic this$0:Llite/code/qin/MainActivity;


# direct methods
.method private constructor <init>(Llite/code/qin/MainActivity;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 652
    iput-object p1, p0, Llite/code/qin/MainActivity$Chrome;->this$0:Llite/code/qin/MainActivity;

    invoke-direct {p0}, Landroid/webkit/WebChromeClient;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Llite/code/qin/MainActivity;Llite/code/qin/MainActivity$1;)V
    .registers 3

    .line 652
    invoke-direct {p0, p1}, Llite/code/qin/MainActivity$Chrome;-><init>(Llite/code/qin/MainActivity;)V

    return-void
.end method


# virtual methods
.method public onConsoleMessage(Landroid/webkit/ConsoleMessage;)Z
    .registers 2

    const/4 p1, 0x1

    return p1
.end method

.method public onProgressChanged(Landroid/webkit/WebView;I)V
    .registers 4

    .line 655
    iget-object p1, p0, Llite/code/qin/MainActivity$Chrome;->this$0:Llite/code/qin/MainActivity;

    # setter for: Llite/code/qin/MainActivity;->progress:I
    invoke-static {p1, p2}, Llite/code/qin/MainActivity;->access$2902(Llite/code/qin/MainActivity;I)I

    .line 656
    iget-object p1, p0, Llite/code/qin/MainActivity$Chrome;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->bar:Landroid/widget/ProgressBar;
    invoke-static {p1}, Llite/code/qin/MainActivity;->access$1100(Llite/code/qin/MainActivity;)Landroid/widget/ProgressBar;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 657
    iget-object p1, p0, Llite/code/qin/MainActivity$Chrome;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->bar:Landroid/widget/ProgressBar;
    invoke-static {p1}, Llite/code/qin/MainActivity;->access$1100(Llite/code/qin/MainActivity;)Landroid/widget/ProgressBar;

    move-result-object p1

    const/16 v0, 0x64

    if-ge p2, v0, :cond_23

    iget-object p2, p0, Llite/code/qin/MainActivity$Chrome;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->shell:Landroid/webkit/WebView;
    invoke-static {p2}, Llite/code/qin/MainActivity;->access$1000(Llite/code/qin/MainActivity;)Landroid/webkit/WebView;

    move-result-object p2

    if-eqz p2, :cond_21

    goto :goto_23

    :cond_21
    const/4 p2, 0x0

    goto :goto_25

    :cond_23
    :goto_23
    const/16 p2, 0x8

    :goto_25
    invoke-virtual {p1, p2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    return-void
.end method

.method public onShowFileChooser(Landroid/webkit/WebView;Landroid/webkit/ValueCallback;Landroid/webkit/WebChromeClient$FileChooserParams;)Z
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/webkit/WebView;",
            "Landroid/webkit/ValueCallback<",
            "[",
            "Landroid/net/Uri;",
            ">;",
            "Landroid/webkit/WebChromeClient$FileChooserParams;",
            ")Z"
        }
    .end annotation

    .line 662
    iget-object p1, p0, Llite/code/qin/MainActivity$Chrome;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->fileCb:Landroid/webkit/ValueCallback;
    invoke-static {p1}, Llite/code/qin/MainActivity;->access$3000(Llite/code/qin/MainActivity;)Landroid/webkit/ValueCallback;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_12

    iget-object p1, p0, Llite/code/qin/MainActivity$Chrome;->this$0:Llite/code/qin/MainActivity;

    # getter for: Llite/code/qin/MainActivity;->fileCb:Landroid/webkit/ValueCallback;
    invoke-static {p1}, Llite/code/qin/MainActivity;->access$3000(Llite/code/qin/MainActivity;)Landroid/webkit/ValueCallback;

    move-result-object p1

    invoke-interface {p1, v0}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    .line 663
    :cond_12
    iget-object p1, p0, Llite/code/qin/MainActivity$Chrome;->this$0:Llite/code/qin/MainActivity;

    # setter for: Llite/code/qin/MainActivity;->fileCb:Landroid/webkit/ValueCallback;
    invoke-static {p1, p2}, Llite/code/qin/MainActivity;->access$3002(Llite/code/qin/MainActivity;Landroid/webkit/ValueCallback;)Landroid/webkit/ValueCallback;

    .line 664
    invoke-virtual {p3}, Landroid/webkit/WebChromeClient$FileChooserParams;->createIntent()Landroid/content/Intent;

    move-result-object p1

    .line 665
    invoke-virtual {p3}, Landroid/webkit/WebChromeClient$FileChooserParams;->getMode()I

    move-result p2

    const/4 p3, 0x1

    if-ne p2, p3, :cond_27

    .line 666
    const-string p2, "android.intent.extra.ALLOW_MULTIPLE"

    invoke-virtual {p1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 669
    :cond_27
    :try_start_27
    iget-object p2, p0, Llite/code/qin/MainActivity$Chrome;->this$0:Llite/code/qin/MainActivity;

    const/4 v1, 0x7

    invoke-virtual {p2, p1, v1}, Llite/code/qin/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_2d
    .catch Landroid/content/ActivityNotFoundException; {:try_start_27 .. :try_end_2d} :catch_2e

    return p3

    .line 671
    :catch_2e
    iget-object p1, p0, Llite/code/qin/MainActivity$Chrome;->this$0:Llite/code/qin/MainActivity;

    # setter for: Llite/code/qin/MainActivity;->fileCb:Landroid/webkit/ValueCallback;
    invoke-static {p1, v0}, Llite/code/qin/MainActivity;->access$3002(Llite/code/qin/MainActivity;Landroid/webkit/ValueCallback;)Landroid/webkit/ValueCallback;

    .line 672
    iget-object p1, p0, Llite/code/qin/MainActivity$Chrome;->this$0:Llite/code/qin/MainActivity;

    const-string p2, "No file picker on this phone"

    # invokes: Llite/code/qin/MainActivity;->toast(Ljava/lang/String;)V
    invoke-static {p1, p2}, Llite/code/qin/MainActivity;->access$3100(Llite/code/qin/MainActivity;Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1
.end method
