.class Lme/ki5k/imsui/InCallActivity$2;
.super Ljava/lang/Object;
.source "InCallActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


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
    .line 38
    iput-object p1, p0, Lme/ki5k/imsui/InCallActivity$2;->this$0:Lme/ki5k/imsui/InCallActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    .line 38
    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity$2;->this$0:Lme/ki5k/imsui/InCallActivity;

    invoke-virtual {v0}, Lme/ki5k/imsui/InCallActivity;->sync()V

    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity$2;->this$0:Lme/ki5k/imsui/InCallActivity;

    iget-object v0, v0, Lme/ki5k/imsui/InCallActivity;->h:Landroid/os/Handler;

    const-wide/16 v2, 0x258

    invoke-virtual {v0, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
