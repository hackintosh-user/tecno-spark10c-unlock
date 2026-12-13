.class Lme/ki5k/imsui/BadgeAccService$2;
.super Ljava/lang/Object;
.source "BadgeAccService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lme/ki5k/imsui/BadgeAccService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lme/ki5k/imsui/BadgeAccService;


# direct methods
.method constructor <init>(Lme/ki5k/imsui/BadgeAccService;)V
    .locals 0

    .prologue
    .line 34
    iput-object p1, p0, Lme/ki5k/imsui/BadgeAccService$2;->this$0:Lme/ki5k/imsui/BadgeAccService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    .line 37
    iget-object v0, p0, Lme/ki5k/imsui/BadgeAccService$2;->this$0:Lme/ki5k/imsui/BadgeAccService;

    invoke-virtual {v0}, Lme/ki5k/imsui/BadgeAccService;->tick()V

    .line 38
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lme/ki5k/imsui/BadgeAccService$2;->this$0:Lme/ki5k/imsui/BadgeAccService;

    iget-wide v2, v2, Lme/ki5k/imsui/BadgeAccService;->burstUntil:J

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    .line 39
    iget-object v0, p0, Lme/ki5k/imsui/BadgeAccService$2;->this$0:Lme/ki5k/imsui/BadgeAccService;

    iget-object v0, v0, Lme/ki5k/imsui/BadgeAccService;->h:Landroid/os/Handler;

    const-wide/16 v2, 0x32

    invoke-virtual {v0, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 43
    :goto_0
    return-void

    .line 41
    :cond_0
    iget-object v0, p0, Lme/ki5k/imsui/BadgeAccService$2;->this$0:Lme/ki5k/imsui/BadgeAccService;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lme/ki5k/imsui/BadgeAccService;->bursting:Z

    goto :goto_0
.end method
