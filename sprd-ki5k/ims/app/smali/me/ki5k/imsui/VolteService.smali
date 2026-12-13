.class public Lme/ki5k/imsui/VolteService;
.super Landroid/app/Service;
.source "VolteService.java"


# static fields
.field static final EID:I = 0x1094

.field static final NID:I = 0x1093


# instance fields
.field final born:J

.field downSince:J

.field fb:Lme/ki5k/imsui/Badge;

.field final h:Landroid/os/Handler;

.field lastMode:Ljava/lang/String;

.field lastNumber:Ljava/lang/String;

.field lastProblem:Ljava/lang/String;

.field final poll:Ljava/lang/Runnable;

.field final rx:Landroid/content/BroadcastReceiver;


# direct methods
.method public constructor <init>()V
    .locals 2

    .prologue
    .line 12
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 15
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lme/ki5k/imsui/VolteService;->born:J

    .line 16
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lme/ki5k/imsui/VolteService;->downSince:J

    .line 17
    const-string v0, ""

    iput-object v0, p0, Lme/ki5k/imsui/VolteService;->lastProblem:Ljava/lang/String;

    .line 19
    const-string v0, ""

    iput-object v0, p0, Lme/ki5k/imsui/VolteService;->lastMode:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lme/ki5k/imsui/VolteService;->lastNumber:Ljava/lang/String;

    .line 20
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lme/ki5k/imsui/VolteService;->h:Landroid/os/Handler;

    .line 21
    new-instance v0, Lme/ki5k/imsui/VolteService$1;

    invoke-direct {v0, p0}, Lme/ki5k/imsui/VolteService$1;-><init>(Lme/ki5k/imsui/VolteService;)V

    iput-object v0, p0, Lme/ki5k/imsui/VolteService;->poll:Ljava/lang/Runnable;

    .line 22
    new-instance v0, Lme/ki5k/imsui/VolteService$2;

    invoke-direct {v0, p0}, Lme/ki5k/imsui/VolteService$2;-><init>(Lme/ki5k/imsui/VolteService;)V

    iput-object v0, p0, Lme/ki5k/imsui/VolteService;->rx:Landroid/content/BroadcastReceiver;

    return-void
.end method


# virtual methods
.method applyFg()V
    .locals 2

    .prologue
    .line 57
    invoke-virtual {p0}, Lme/ki5k/imsui/VolteService;->current()Landroid/app/Notification;

    move-result-object v0

    .line 58
    const/16 v1, 0x1093

    invoke-virtual {p0, v1, v0}, Lme/ki5k/imsui/VolteService;->startForeground(ILandroid/app/Notification;)V

    .line 59
    const-string v1, "ims_svc2"

    invoke-virtual {v0}, Landroid/app/Notification;->getChannelId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lme/ki5k/imsui/VolteService;->stopForeground(I)V

    .line 60
    :cond_0
    return-void
.end method

.method current()Landroid/app/Notification;
    .locals 4

    .prologue
    .line 87
    invoke-static {p0}, Lme/ki5k/imsui/CallState;->mode(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 88
    const-string v1, "active"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p0}, Lme/ki5k/imsui/ImsConnectionService;->enabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lme/ki5k/imsui/ImsConnectionService;->current:Lme/ki5k/imsui/ImsConnectionService$ImsConnection;

    if-nez v0, :cond_1

    :cond_0
    invoke-static {p0}, Lme/ki5k/imsui/CallState;->number(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0}, Lme/ki5k/imsui/CallState;->start(Landroid/content/Context;)J

    move-result-wide v2

    invoke-static {p0, v0, v2, v3}, Lme/ki5k/imsui/CallReceiver;->ongoing(Landroid/content/Context;Ljava/lang/String;J)Landroid/app/Notification;

    move-result-object v0

    .line 89
    :goto_0
    return-object v0

    :cond_1
    invoke-virtual {p0}, Lme/ki5k/imsui/VolteService;->idleNote()Landroid/app/Notification;

    move-result-object v0

    goto :goto_0
.end method

.method idleNote()Landroid/app/Notification;
    .locals 4

    .prologue
    .line 78
    new-instance v0, Landroid/app/Notification$Builder;

    const-string v1, "ims_svc2"

    invoke-direct {v0, p0, v1}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const v1, 0x7f020001

    .line 79
    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v0

    const-string v1, "VoLTE calls ready"

    .line 80
    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v0

    const/4 v1, 0x1

    .line 81
    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object v0

    const/16 v1, 0x9

    new-instance v2, Landroid/content/Intent;

    const-class v3, Lme/ki5k/imsui/MainActivity;

    invoke-direct {v2, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v3, 0x4000000

    .line 82
    invoke-static {p0, v1, v2, v3}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 83
    invoke-virtual {v0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    .line 78
    return-object v0
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 1

    .prologue
    .line 26
    const/4 v0, 0x0

    return-object v0
.end method

.method public onCreate()V
    .locals 3

    .prologue
    .line 30
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 31
    new-instance v0, Lme/ki5k/imsui/Badge;

    const/16 v1, 0x7f6

    invoke-direct {v0, p0, v1}, Lme/ki5k/imsui/Badge;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lme/ki5k/imsui/VolteService;->fb:Lme/ki5k/imsui/Badge;

    .line 32
    invoke-static {p0}, Lme/ki5k/imsui/CallReceiver;->channels(Landroid/content/Context;)V

    .line 33
    invoke-virtual {p0}, Lme/ki5k/imsui/VolteService;->applyFg()V

    .line 34
    invoke-static {p0}, Lme/ki5k/imsui/ImsConnectionService;->register(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lme/ki5k/imsui/CallState;->ui(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "tel_off"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lme/ki5k/imsui/ImsConnectionService;->setMarker(Landroid/content/Context;Z)V

    .line 35
    :cond_0
    iget-object v0, p0, Lme/ki5k/imsui/VolteService;->rx:Landroid/content/BroadcastReceiver;

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "me.ki5k.imsui.REFRESH"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x4

    invoke-virtual {p0, v0, v1, v2}, Lme/ki5k/imsui/VolteService;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 36
    iget-object v0, p0, Lme/ki5k/imsui/VolteService;->h:Landroid/os/Handler;

    iget-object v1, p0, Lme/ki5k/imsui/VolteService;->poll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 37
    return-void
.end method

.method public onDestroy()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 49
    iget-object v0, p0, Lme/ki5k/imsui/VolteService;->h:Landroid/os/Handler;

    iget-object v1, p0, Lme/ki5k/imsui/VolteService;->poll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 50
    :try_start_0
    iget-object v0, p0, Lme/ki5k/imsui/VolteService;->rx:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lme/ki5k/imsui/VolteService;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 51
    :goto_0
    iget-object v0, p0, Lme/ki5k/imsui/VolteService;->fb:Lme/ki5k/imsui/Badge;

    invoke-virtual {v0, v2, v2}, Lme/ki5k/imsui/Badge;->update(ZZ)V

    .line 52
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 53
    return-void

    .line 50
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 1

    .prologue
    .line 41
    invoke-virtual {p0}, Lme/ki5k/imsui/VolteService;->applyFg()V

    .line 42
    const-string v0, "?"

    iput-object v0, p0, Lme/ki5k/imsui/VolteService;->lastMode:Ljava/lang/String;

    .line 43
    invoke-virtual {p0}, Lme/ki5k/imsui/VolteService;->tick()V

    .line 44
    const/4 v0, 0x1

    return v0
.end method

.method problem(Ljava/lang/String;)V
    .locals 6

    .prologue
    const/16 v5, 0x1094

    .line 63
    iget-object v0, p0, Lme/ki5k/imsui/VolteService;->lastProblem:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 75
    :goto_0
    return-void

    .line 64
    :cond_0
    iput-object p1, p0, Lme/ki5k/imsui/VolteService;->lastProblem:Ljava/lang/String;

    .line 65
    const-class v0, Landroid/app/NotificationManager;

    invoke-virtual {p0, v0}, Lme/ki5k/imsui/VolteService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 66
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0, v5}, Landroid/app/NotificationManager;->cancel(I)V

    goto :goto_0

    .line 67
    :cond_1
    new-instance v1, Landroid/app/Notification$Builder;

    const-string v2, "ims_err"

    invoke-direct {v1, p0, v2}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const v2, 0x7f020001

    .line 68
    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v1

    const-string v2, "VoLTE patch problem"

    .line 69
    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 70
    invoke-virtual {v1, p1}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    new-instance v2, Landroid/app/Notification$BigTextStyle;

    invoke-direct {v2}, Landroid/app/Notification$BigTextStyle;-><init>()V

    .line 71
    invoke-virtual {v2, p1}, Landroid/app/Notification$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    move-result-object v1

    const/4 v2, 0x1

    .line 72
    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    move-result-object v1

    const/16 v2, 0xa

    new-instance v3, Landroid/content/Intent;

    const-class v4, Lme/ki5k/imsui/MainActivity;

    invoke-direct {v3, p0, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v4, 0x4000000

    .line 73
    invoke-static {p0, v2, v3, v4}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 74
    invoke-virtual {v1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v1

    .line 67
    invoke-virtual {v0, v5, v1}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    goto :goto_0
.end method

.method tick()V
    .locals 12

    .prologue
    const/16 v7, 0x1092

    const/4 v3, 0x1

    const-wide/16 v10, 0x0

    const/4 v2, 0x0

    .line 93
    invoke-static {p0}, Lme/ki5k/imsui/Root;->daemonState(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v1

    .line 94
    if-nez v1, :cond_6

    const-string v0, "down"

    move-object v4, v0

    .line 95
    :goto_0
    if-nez v1, :cond_7

    const-string v0, ""

    move-object v1, v0

    .line 97
    :goto_1
    iget-object v0, p0, Lme/ki5k/imsui/VolteService;->lastMode:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lme/ki5k/imsui/VolteService;->lastNumber:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 98
    :cond_0
    iget-object v5, p0, Lme/ki5k/imsui/VolteService;->lastMode:Ljava/lang/String;

    .line 99
    iput-object v4, p0, Lme/ki5k/imsui/VolteService;->lastMode:Ljava/lang/String;

    iput-object v1, p0, Lme/ki5k/imsui/VolteService;->lastNumber:Ljava/lang/String;

    .line 100
    const-class v0, Landroid/app/NotificationManager;

    invoke-virtual {p0, v0}, Lme/ki5k/imsui/VolteService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 101
    invoke-static {v4}, Lme/ki5k/imsui/ImsConnectionService;->onDaemonState(Ljava/lang/String;)V

    .line 102
    const-string v6, "ring"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_8

    .line 103
    invoke-static {p0}, Lme/ki5k/imsui/CallState;->mode(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    const-string v6, "ring"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p0, v1}, Lme/ki5k/imsui/CallState;->ring(Landroid/content/Context;Ljava/lang/String;)V

    .line 104
    :cond_1
    invoke-static {p0}, Lme/ki5k/imsui/ImsConnectionService;->enabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {p0, v1}, Lme/ki5k/imsui/ImsConnectionService;->ring(Landroid/content/Context;Ljava/lang/String;)V

    .line 117
    :cond_2
    :goto_2
    const-string v0, "?"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lme/ki5k/imsui/VolteService;->applyFg()V

    .line 119
    :cond_3
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    .line 120
    const-string v0, "down"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    iget-wide v0, p0, Lme/ki5k/imsui/VolteService;->downSince:J

    cmp-long v0, v0, v10

    if-nez v0, :cond_4

    iput-wide v6, p0, Lme/ki5k/imsui/VolteService;->downSince:J

    .line 121
    :cond_4
    :goto_3
    const-string v0, ""

    .line 122
    iget-wide v8, p0, Lme/ki5k/imsui/VolteService;->downSince:J

    cmp-long v1, v8, v10

    if-lez v1, :cond_d

    iget-wide v8, p0, Lme/ki5k/imsui/VolteService;->downSince:J

    sub-long v8, v6, v8

    const-wide/32 v10, 0x15f90

    cmp-long v1, v8, v10

    if-lez v1, :cond_d

    const-string v0, "The VoLTE daemon is not running, so incoming calls will not ring. Check the module in Magisk and reboot."

    .line 125
    :cond_5
    :goto_4
    invoke-virtual {p0, v0}, Lme/ki5k/imsui/VolteService;->problem(Ljava/lang/String;)V

    .line 127
    sget-boolean v0, Lme/ki5k/imsui/BadgeAccService;->running:Z

    if-eqz v0, :cond_f

    iget-object v0, p0, Lme/ki5k/imsui/VolteService;->fb:Lme/ki5k/imsui/Badge;

    invoke-virtual {v0, v2, v2}, Lme/ki5k/imsui/Badge;->update(ZZ)V

    .line 129
    :goto_5
    return-void

    .line 94
    :cond_6
    aget-object v0, v1, v2

    move-object v4, v0

    goto/16 :goto_0

    .line 95
    :cond_7
    aget-object v0, v1, v3

    move-object v1, v0

    goto/16 :goto_1

    .line 105
    :cond_8
    const-string v6, "active"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_9

    .line 106
    invoke-static {p0, v1}, Lme/ki5k/imsui/CallState;->active(Landroid/content/Context;Ljava/lang/String;)V

    .line 107
    invoke-virtual {v0, v7}, Landroid/app/NotificationManager;->cancel(I)V

    .line 108
    invoke-virtual {p0}, Lme/ki5k/imsui/VolteService;->applyFg()V

    goto :goto_2

    .line 110
    :cond_9
    invoke-static {p0}, Lme/ki5k/imsui/CallState;->mode(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    const-string v6, "ring"

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    invoke-static {p0}, Lme/ki5k/imsui/CallState;->mode(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    const-string v6, "active"

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 111
    :cond_a
    invoke-static {p0}, Lme/ki5k/imsui/CallState;->idle(Landroid/content/Context;)V

    .line 112
    invoke-virtual {v0, v7}, Landroid/app/NotificationManager;->cancel(I)V

    .line 113
    invoke-static {p0}, Lme/ki5k/imsui/CallReceiver;->endUi(Landroid/content/Context;)V

    .line 115
    :cond_b
    invoke-virtual {p0}, Lme/ki5k/imsui/VolteService;->applyFg()V

    goto/16 :goto_2

    .line 120
    :cond_c
    iput-wide v10, p0, Lme/ki5k/imsui/VolteService;->downSince:J

    goto :goto_3

    .line 123
    :cond_d
    invoke-static {p0}, Lme/ki5k/imsui/CallState;->ui(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v5, "tel_fallback"

    invoke-interface {v1, v5, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_e

    const-string v0, "The Phone app did not take an incoming call, so the built-in call screen was used instead."

    goto :goto_4

    .line 124
    :cond_e
    iget-wide v8, p0, Lme/ki5k/imsui/VolteService;->born:J

    sub-long/2addr v6, v8

    const-wide/32 v8, 0x1d4c0

    cmp-long v1, v6, v8

    if-lez v1, :cond_5

    sget-boolean v1, Lme/ki5k/imsui/BadgeAccService;->running:Z

    if-nez v1, :cond_5

    const-string v1, "down"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v0, "The VoLTE badge service is off. Turn on VoLTE badge in Accessibility settings."

    goto :goto_4

    .line 128
    :cond_f
    iget-object v1, p0, Lme/ki5k/imsui/VolteService;->fb:Lme/ki5k/imsui/Badge;

    const-string v0, "down"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    move v0, v2

    :goto_6
    const-string v2, "active"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual {v1, v0, v2}, Lme/ki5k/imsui/Badge;->update(ZZ)V

    goto/16 :goto_5

    :cond_10
    move v0, v3

    goto :goto_6
.end method
