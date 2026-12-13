.class Lme/ki5k/imsui/MainActivity$1;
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
    .line 45
    iput-object p1, p0, Lme/ki5k/imsui/MainActivity$1;->this$0:Lme/ki5k/imsui/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .prologue
    const/4 v0, 0x0

    .line 46
    iget-object v1, p0, Lme/ki5k/imsui/MainActivity$1;->this$0:Lme/ki5k/imsui/MainActivity;

    invoke-static {v1}, Lme/ki5k/imsui/CallState;->ui(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "tel_off"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    .line 47
    iget-object v2, p0, Lme/ki5k/imsui/MainActivity$1;->this$0:Lme/ki5k/imsui/MainActivity;

    invoke-static {v2}, Lme/ki5k/imsui/CallState;->ui(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "tel_off"

    if-nez v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    invoke-interface {v2, v3, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 48
    iget-object v0, p0, Lme/ki5k/imsui/MainActivity$1;->this$0:Lme/ki5k/imsui/MainActivity;

    invoke-static {v0, v1}, Lme/ki5k/imsui/ImsConnectionService;->setMarker(Landroid/content/Context;Z)V

    .line 49
    iget-object v0, p0, Lme/ki5k/imsui/MainActivity$1;->this$0:Lme/ki5k/imsui/MainActivity;

    invoke-virtual {v0}, Lme/ki5k/imsui/MainActivity;->refresh()V

    .line 50
    return-void
.end method
