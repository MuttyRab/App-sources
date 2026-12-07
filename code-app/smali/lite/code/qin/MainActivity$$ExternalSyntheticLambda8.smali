.class public final synthetic Llite/code/qin/MainActivity$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Llite/code/qin/MainActivity;

.field public final synthetic f$1:Landroid/content/pm/PackageInfo;


# direct methods
.method public synthetic constructor <init>(Llite/code/qin/MainActivity;Landroid/content/pm/PackageInfo;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llite/code/qin/MainActivity$$ExternalSyntheticLambda8;->f$0:Llite/code/qin/MainActivity;

    iput-object p2, p0, Llite/code/qin/MainActivity$$ExternalSyntheticLambda8;->f$1:Landroid/content/pm/PackageInfo;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    .line 0
    iget-object v0, p0, Llite/code/qin/MainActivity$$ExternalSyntheticLambda8;->f$0:Llite/code/qin/MainActivity;

    iget-object v1, p0, Llite/code/qin/MainActivity$$ExternalSyntheticLambda8;->f$1:Landroid/content/pm/PackageInfo;

    invoke-virtual {v0, v1, p1, p2}, Llite/code/qin/MainActivity;->lambda$checkWebView$27$lite-code-qin-MainActivity(Landroid/content/pm/PackageInfo;Landroid/content/DialogInterface;I)V

    return-void
.end method
