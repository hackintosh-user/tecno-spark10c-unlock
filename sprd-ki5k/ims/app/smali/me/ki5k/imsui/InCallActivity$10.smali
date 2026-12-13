.class Lme/ki5k/imsui/InCallActivity$10;
.super Ljava/lang/Object;
.source "InCallActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lme/ki5k/imsui/InCallActivity;->onCreate(Landroid/os/Bundle;)V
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
    .line 296
    iput-object p1, p0, Lme/ki5k/imsui/InCallActivity$10;->this$0:Lme/ki5k/imsui/InCallActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .prologue
    const/4 v1, 0x0

    .line 297
    .line 298
    :try_start_0
    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity$10;->this$0:Lme/ki5k/imsui/InCallActivity;

    const-class v2, Landroid/app/NotificationManager;

    invoke-virtual {v0, v2}, Lme/ki5k/imsui/InCallActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    invoke-virtual {v0}, Landroid/app/NotificationManager;->getActiveNotifications()[Landroid/service/notification/StatusBarNotification;

    move-result-object v3

    array-length v4, v3
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move v2, v1

    move v0, v1

    :goto_0
    if-ge v2, v4, :cond_1

    :try_start_1
    aget-object v1, v3, v2

    invoke-virtual {v1}, Landroid/service/notification/StatusBarNotification;->getId()I
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    move-result v1

    const/16 v5, 0x1092

    if-ne v1, v5, :cond_0

    const/4 v0, 0x1

    :cond_0
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_0

    :catch_0
    move-exception v0

    move v0, v1

    .line 299
    :cond_1
    :goto_1
    if-nez v0, :cond_2

    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity$10;->this$0:Lme/ki5k/imsui/InCallActivity;

    iget-object v0, v0, Lme/ki5k/imsui/InCallActivity;->mode:Ljava/lang/String;

    const-string v1, "ring"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity$10;->this$0:Lme/ki5k/imsui/InCallActivity;

    invoke-virtual {v0}, Lme/ki5k/imsui/InCallActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity$10;->this$0:Lme/ki5k/imsui/InCallActivity;

    invoke-virtual {v0}, Lme/ki5k/imsui/InCallActivity;->startRing()V

    .line 300
    :cond_2
    return-void

    .line 298
    :catch_1
    move-exception v1

    goto :goto_1
.end method
