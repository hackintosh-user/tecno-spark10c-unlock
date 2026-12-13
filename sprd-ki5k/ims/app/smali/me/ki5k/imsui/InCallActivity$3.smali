.class Lme/ki5k/imsui/InCallActivity$3;
.super Ljava/lang/Thread;
.source "InCallActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lme/ki5k/imsui/InCallActivity;->loadContact()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lme/ki5k/imsui/InCallActivity;

.field final synthetic val$n:Ljava/lang/String;


# direct methods
.method constructor <init>(Lme/ki5k/imsui/InCallActivity;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 117
    iput-object p1, p0, Lme/ki5k/imsui/InCallActivity$3;->this$0:Lme/ki5k/imsui/InCallActivity;

    iput-object p2, p0, Lme/ki5k/imsui/InCallActivity$3;->val$n:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 118
    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity$3;->this$0:Lme/ki5k/imsui/InCallActivity;

    iget-object v1, p0, Lme/ki5k/imsui/InCallActivity$3;->val$n:Ljava/lang/String;

    invoke-static {v0, v1}, Lme/ki5k/imsui/Contacts;->lookup(Landroid/content/Context;Ljava/lang/String;)Lme/ki5k/imsui/Contacts$Info;

    move-result-object v0

    .line 119
    iget-object v1, p0, Lme/ki5k/imsui/InCallActivity$3;->this$0:Lme/ki5k/imsui/InCallActivity;

    new-instance v2, Lme/ki5k/imsui/InCallActivity$3$1;

    invoke-direct {v2, p0, v0}, Lme/ki5k/imsui/InCallActivity$3$1;-><init>(Lme/ki5k/imsui/InCallActivity$3;Lme/ki5k/imsui/Contacts$Info;)V

    invoke-virtual {v1, v2}, Lme/ki5k/imsui/InCallActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 120
    return-void
.end method
