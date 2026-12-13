.class Lme/ki5k/imsui/MainActivity$4;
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
    .line 58
    iput-object p1, p0, Lme/ki5k/imsui/MainActivity$4;->this$0:Lme/ki5k/imsui/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .prologue
    .line 59
    iget-object v0, p0, Lme/ki5k/imsui/MainActivity$4;->this$0:Lme/ki5k/imsui/MainActivity;

    const-string v1, "ring"

    invoke-static {v0, v1}, Lme/ki5k/imsui/Root;->command(Landroid/content/Context;Ljava/lang/String;)V

    .line 60
    return-void
.end method
