.class Lme/ki5k/imsui/BadgeAccService$1;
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
    .line 26
    iput-object p1, p0, Lme/ki5k/imsui/BadgeAccService$1;->this$0:Lme/ki5k/imsui/BadgeAccService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    .line 29
    iget-object v0, p0, Lme/ki5k/imsui/BadgeAccService$1;->this$0:Lme/ki5k/imsui/BadgeAccService;

    invoke-virtual {v0}, Lme/ki5k/imsui/BadgeAccService;->tick()V

    .line 30
    iget-object v0, p0, Lme/ki5k/imsui/BadgeAccService$1;->this$0:Lme/ki5k/imsui/BadgeAccService;

    iget-object v0, v0, Lme/ki5k/imsui/BadgeAccService;->h:Landroid/os/Handler;

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 31
    return-void
.end method
