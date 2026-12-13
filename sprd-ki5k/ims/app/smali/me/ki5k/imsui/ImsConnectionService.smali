.class public Lme/ki5k/imsui/ImsConnectionService;
.super Landroid/telecom/ConnectionService;
.source "ImsConnectionService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lme/ki5k/imsui/ImsConnectionService$ImsConnection;
    }
.end annotation


# static fields
.field static final ACC_ID:Ljava/lang/String; = "sprd_ims"

.field static volatile current:Lme/ki5k/imsui/ImsConnectionService$ImsConnection;

.field static got:Z

.field static final h:Landroid/os/Handler;

.field static reported:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .prologue
    .line 18
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lme/ki5k/imsui/ImsConnectionService;->h:Landroid/os/Handler;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 14
    invoke-direct {p0}, Landroid/telecom/ConnectionService;-><init>()V

    return-void
.end method

.method static enabled(Landroid/content/Context;)Z
    .locals 3

    .prologue
    const/4 v0, 0x0

    .line 45
    invoke-static {p0}, Lme/ki5k/imsui/CallState;->ui(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "tel_off"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {p0}, Lme/ki5k/imsui/ImsConnectionService;->marker(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method static fallback(Landroid/content/Context;Ljava/lang/String;)V
    .locals 3

    .prologue
    const/4 v2, 0x1

    .line 68
    invoke-static {p0}, Lme/ki5k/imsui/CallState;->ui(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "tel_off"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "tel_fallback"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 69
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lme/ki5k/imsui/ImsConnectionService;->setMarker(Landroid/content/Context;Z)V

    .line 70
    invoke-static {p0, p1}, Lme/ki5k/imsui/CallState;->ring(Landroid/content/Context;Ljava/lang/String;)V

    .line 71
    invoke-static {p0, p1}, Lme/ki5k/imsui/CallReceiver;->showRing(Landroid/content/Context;Ljava/lang/String;)V

    .line 73
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lme/ki5k/imsui/InCallActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "number"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const/high16 v1, 0x30000000

    .line 74
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    .line 73
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 76
    :goto_0
    return-void

    .line 75
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method static handle(Landroid/content/Context;)Landroid/telecom/PhoneAccountHandle;
    .locals 3

    .prologue
    .line 21
    new-instance v0, Landroid/telecom/PhoneAccountHandle;

    new-instance v1, Landroid/content/ComponentName;

    const-class v2, Lme/ki5k/imsui/ImsConnectionService;

    invoke-direct {v1, p0, v2}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "sprd_ims"

    invoke-direct {v0, v1, v2}, Landroid/telecom/PhoneAccountHandle;-><init>(Landroid/content/ComponentName;Ljava/lang/String;)V

    return-object v0
.end method

.method static marker(Landroid/content/Context;)Ljava/io/File;
    .locals 3

    .prologue
    .line 35
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "telecom"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method static onDaemonState(Ljava/lang/String;)V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 80
    sget-object v0, Lme/ki5k/imsui/ImsConnectionService;->current:Lme/ki5k/imsui/ImsConnectionService$ImsConnection;

    .line 81
    const-string v1, "idle"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "down"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 82
    :cond_0
    sput-boolean v2, Lme/ki5k/imsui/ImsConnectionService;->reported:Z

    sput-boolean v2, Lme/ki5k/imsui/ImsConnectionService;->got:Z

    .line 83
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lme/ki5k/imsui/ImsConnectionService$ImsConnection;->finish()V

    .line 87
    :cond_1
    :goto_0
    return-void

    .line 84
    :cond_2
    const-string v1, "active"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 85
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lme/ki5k/imsui/ImsConnectionService$ImsConnection;->getState()I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    invoke-virtual {v0}, Lme/ki5k/imsui/ImsConnectionService$ImsConnection;->setActive()V

    goto :goto_0
.end method

.method static register(Landroid/content/Context;)Z
    .locals 2

    .prologue
    .line 26
    :try_start_0
    invoke-static {p0}, Lme/ki5k/imsui/ImsConnectionService;->handle(Landroid/content/Context;)Landroid/telecom/PhoneAccountHandle;

    move-result-object v0

    const-string v1, "VoLTE (sprd ims)"

    invoke-static {v0, v1}, Landroid/telecom/PhoneAccount;->builder(Landroid/telecom/PhoneAccountHandle;Ljava/lang/CharSequence;)Landroid/telecom/PhoneAccount$Builder;

    move-result-object v0

    const/4 v1, 0x2

    .line 27
    invoke-virtual {v0, v1}, Landroid/telecom/PhoneAccount$Builder;->setCapabilities(I)Landroid/telecom/PhoneAccount$Builder;

    move-result-object v0

    const-string v1, "sprdims"

    .line 28
    invoke-virtual {v0, v1}, Landroid/telecom/PhoneAccount$Builder;->addSupportedUriScheme(Ljava/lang/String;)Landroid/telecom/PhoneAccount$Builder;

    move-result-object v0

    .line 29
    invoke-virtual {v0}, Landroid/telecom/PhoneAccount$Builder;->build()Landroid/telecom/PhoneAccount;

    move-result-object v1

    .line 30
    const-class v0, Landroid/telecom/TelecomManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telecom/TelecomManager;

    invoke-virtual {v0, v1}, Landroid/telecom/TelecomManager;->registerPhoneAccount(Landroid/telecom/PhoneAccount;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 31
    const/4 v0, 0x1

    .line 32
    :goto_0
    return v0

    :catch_0
    move-exception v0

    const/4 v0, 0x0

    goto :goto_0
.end method

.method static declared-synchronized ring(Landroid/content/Context;Ljava/lang/String;)V
    .locals 10

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 50
    const-class v4, Lme/ki5k/imsui/ImsConnectionService;

    monitor-enter v4

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    .line 51
    if-nez p1, :cond_0

    const-string v3, ""

    .line 52
    :goto_0
    sget-boolean v0, Lme/ki5k/imsui/ImsConnectionService;->reported:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_1

    .line 65
    :goto_1
    monitor-exit v4

    return-void

    :cond_0
    move-object v3, p1

    .line 51
    goto :goto_0

    .line 53
    :cond_1
    const/4 v0, 0x1

    :try_start_1
    sput-boolean v0, Lme/ki5k/imsui/ImsConnectionService;->reported:Z

    const/4 v0, 0x0

    sput-boolean v0, Lme/ki5k/imsui/ImsConnectionService;->got:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 56
    :try_start_2
    new-instance v6, Landroid/os/Bundle;

    invoke-direct {v6}, Landroid/os/Bundle;-><init>()V

    .line 57
    const-string v7, "android.telecom.extra.INCOMING_CALL_ADDRESS"

    const-string v8, "tel"

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "unknown"

    :goto_2
    const/4 v9, 0x0

    invoke-static {v8, v0, v9}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v6, v7, v0}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 58
    const-class v0, Landroid/telecom/TelecomManager;

    invoke-virtual {v5, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telecom/TelecomManager;

    invoke-static {v5}, Lme/ki5k/imsui/ImsConnectionService;->handle(Landroid/content/Context;)Landroid/telecom/PhoneAccountHandle;

    move-result-object v7

    invoke-virtual {v0, v7, v6}, Landroid/telecom/TelecomManager;->addNewIncomingCall(Landroid/telecom/PhoneAccountHandle;Landroid/os/Bundle;)V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move v0, v1

    .line 61
    :goto_3
    if-nez v0, :cond_3

    :try_start_3
    invoke-static {v5, v3}, Lme/ki5k/imsui/ImsConnectionService;->fallback(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_1

    .line 50
    :catchall_0
    move-exception v0

    monitor-exit v4

    throw v0

    :cond_2
    move-object v0, v3

    .line 57
    goto :goto_2

    .line 60
    :catch_0
    move-exception v0

    move v0, v2

    goto :goto_3

    .line 62
    :cond_3
    :try_start_4
    sget-object v0, Lme/ki5k/imsui/ImsConnectionService;->h:Landroid/os/Handler;

    new-instance v1, Lme/ki5k/imsui/ImsConnectionService$1;

    invoke-direct {v1, v5, v3}, Lme/ki5k/imsui/ImsConnectionService$1;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const-wide/16 v2, 0xfa0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_1
.end method

.method static setMarker(Landroid/content/Context;Z)V
    .locals 3

    .prologue
    .line 39
    :try_start_0
    invoke-static {p0}, Lme/ki5k/imsui/ImsConnectionService;->marker(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    .line 40
    if-eqz p1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/io/File;->setReadable(ZZ)Z

    .line 42
    :goto_0
    return-void

    .line 40
    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->delete()Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 41
    :catch_0
    move-exception v0

    goto :goto_0
.end method


# virtual methods
.method public onCreateIncomingConnection(Landroid/telecom/PhoneAccountHandle;Landroid/telecom/ConnectionRequest;)Landroid/telecom/Connection;
    .locals 3

    .prologue
    .line 91
    const/4 v0, 0x1

    sput-boolean v0, Lme/ki5k/imsui/ImsConnectionService;->got:Z

    .line 92
    invoke-virtual {p2}, Landroid/telecom/ConnectionRequest;->getAddress()Landroid/net/Uri;

    move-result-object v0

    .line 93
    if-nez v0, :cond_0

    invoke-virtual {p2}, Landroid/telecom/ConnectionRequest;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {p2}, Landroid/telecom/ConnectionRequest;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "android.telecom.extra.INCOMING_CALL_ADDRESS"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    .line 94
    :cond_0
    new-instance v1, Lme/ki5k/imsui/ImsConnectionService$ImsConnection;

    invoke-virtual {p0}, Lme/ki5k/imsui/ImsConnectionService;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lme/ki5k/imsui/ImsConnectionService$ImsConnection;-><init>(Landroid/content/Context;Landroid/net/Uri;)V

    .line 95
    sput-object v1, Lme/ki5k/imsui/ImsConnectionService;->current:Lme/ki5k/imsui/ImsConnectionService$ImsConnection;

    .line 96
    return-object v1
.end method

.method public onCreateIncomingConnectionFailed(Landroid/telecom/PhoneAccountHandle;Landroid/telecom/ConnectionRequest;)V
    .locals 2

    .prologue
    .line 101
    sget-boolean v0, Lme/ki5k/imsui/ImsConnectionService;->reported:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lme/ki5k/imsui/ImsConnectionService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0}, Lme/ki5k/imsui/ImsConnectionService;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lme/ki5k/imsui/CallState;->number(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lme/ki5k/imsui/ImsConnectionService;->fallback(Landroid/content/Context;Ljava/lang/String;)V

    .line 102
    :cond_0
    return-void
.end method

.method public onCreateOutgoingConnection(Landroid/telecom/PhoneAccountHandle;Landroid/telecom/ConnectionRequest;)Landroid/telecom/Connection;
    .locals 2

    .prologue
    .line 106
    new-instance v0, Landroid/telecom/DisconnectCause;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/telecom/DisconnectCause;-><init>(I)V

    invoke-static {v0}, Landroid/telecom/Connection;->createFailedConnection(Landroid/telecom/DisconnectCause;)Landroid/telecom/Connection;

    move-result-object v0

    return-object v0
.end method
