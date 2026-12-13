.class Lme/ki5k/imsui/InCallActivity$1;
.super Landroid/content/BroadcastReceiver;
.source "InCallActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lme/ki5k/imsui/InCallActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lme/ki5k/imsui/InCallActivity;


# direct methods
.method constructor <init>(Lme/ki5k/imsui/InCallActivity;)V
    .locals 0

    .prologue
    .line 35
    iput-object p1, p0, Lme/ki5k/imsui/InCallActivity$1;->this$0:Lme/ki5k/imsui/InCallActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    .prologue
    .line 36
    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity$1;->this$0:Lme/ki5k/imsui/InCallActivity;

    invoke-virtual {v0}, Lme/ki5k/imsui/InCallActivity;->finish()V

    return-void
.end method
