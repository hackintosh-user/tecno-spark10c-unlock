.class Lme/ki5k/imsui/VolteService$2;
.super Landroid/content/BroadcastReceiver;
.source "VolteService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lme/ki5k/imsui/VolteService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lme/ki5k/imsui/VolteService;


# direct methods
.method constructor <init>(Lme/ki5k/imsui/VolteService;)V
    .locals 0

    .prologue
    .line 22
    iput-object p1, p0, Lme/ki5k/imsui/VolteService$2;->this$0:Lme/ki5k/imsui/VolteService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    .prologue
    .line 23
    iget-object v0, p0, Lme/ki5k/imsui/VolteService$2;->this$0:Lme/ki5k/imsui/VolteService;

    const-string v1, "?"

    iput-object v1, v0, Lme/ki5k/imsui/VolteService;->lastMode:Ljava/lang/String;

    iget-object v0, p0, Lme/ki5k/imsui/VolteService$2;->this$0:Lme/ki5k/imsui/VolteService;

    invoke-virtual {v0}, Lme/ki5k/imsui/VolteService;->tick()V

    return-void
.end method
