.class Lme/ki5k/imsui/ImsConnectionService$1;
.super Ljava/lang/Object;
.source "ImsConnectionService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lme/ki5k/imsui/ImsConnectionService;->ring(Landroid/content/Context;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$c:Landroid/content/Context;

.field final synthetic val$number:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 62
    iput-object p1, p0, Lme/ki5k/imsui/ImsConnectionService$1;->val$c:Landroid/content/Context;

    iput-object p2, p0, Lme/ki5k/imsui/ImsConnectionService$1;->val$number:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 63
    sget-boolean v0, Lme/ki5k/imsui/ImsConnectionService;->reported:Z

    if-eqz v0, :cond_0

    sget-boolean v0, Lme/ki5k/imsui/ImsConnectionService;->got:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lme/ki5k/imsui/ImsConnectionService$1;->val$c:Landroid/content/Context;

    iget-object v1, p0, Lme/ki5k/imsui/ImsConnectionService$1;->val$number:Ljava/lang/String;

    invoke-static {v0, v1}, Lme/ki5k/imsui/ImsConnectionService;->fallback(Landroid/content/Context;Ljava/lang/String;)V

    .line 64
    :cond_0
    return-void
.end method
