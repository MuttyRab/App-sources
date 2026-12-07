.class public final synthetic Llite/code/qin/MainActivity$$ExternalSyntheticLambda40;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/webkit/ValueCallback;


# instance fields
.field public final synthetic f$0:Llite/code/qin/MainActivity;


# direct methods
.method public synthetic constructor <init>(Llite/code/qin/MainActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llite/code/qin/MainActivity$$ExternalSyntheticLambda40;->f$0:Llite/code/qin/MainActivity;

    return-void
.end method


# virtual methods
.method public final onReceiveValue(Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object v0, p0, Llite/code/qin/MainActivity$$ExternalSyntheticLambda40;->f$0:Llite/code/qin/MainActivity;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, p1}, Llite/code/qin/MainActivity;->lambda$openEmbedded$23$lite-code-qin-MainActivity(Ljava/lang/String;)V

    return-void
.end method
