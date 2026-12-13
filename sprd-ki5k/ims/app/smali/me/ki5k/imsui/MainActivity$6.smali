.class Lme/ki5k/imsui/MainActivity$6;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lme/ki5k/imsui/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lme/ki5k/imsui/MainActivity;


# direct methods
.method constructor <init>(Lme/ki5k/imsui/MainActivity;)V
    .locals 0

    .prologue
    .line 64
    iput-object p1, p0, Lme/ki5k/imsui/MainActivity$6;->this$0:Lme/ki5k/imsui/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .prologue
    .line 65
    iget-object v0, p0, Lme/ki5k/imsui/MainActivity$6;->this$0:Lme/ki5k/imsui/MainActivity;

    iget-object v0, v0, Lme/ki5k/imsui/MainActivity;->status:Landroid/widget/TextView;

    iget-object v1, p0, Lme/ki5k/imsui/MainActivity$6;->this$0:Lme/ki5k/imsui/MainActivity;

    invoke-static {v1}, Lme/ki5k/imsui/Root;->tailLog(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 66
    return-void
.end method
