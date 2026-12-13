.class public Lme/ki5k/imsui/CallReceiver;
.super Landroid/content/BroadcastReceiver;
.source "CallReceiver.java"


# static fields
.field static final CH_CALL:Ljava/lang/String; = "ims_call"

.field static final CH_ERR:Ljava/lang/String; = "ims_err"

.field static final CH_RING:Ljava/lang/String; = "ims_ring"

.field static final CH_SVC:Ljava/lang/String; = "ims_svc2"

.field static final GREEN:I

.field static final ID:I = 0x1092

.field static final P:Ljava/lang/String; = "me.ki5k.imsui."


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .prologue
    .line 15
    const/16 v0, 0x2f

    const/16 v1, 0xbf

    const/16 v2, 0x71

    invoke-static {v0, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lme/ki5k/imsui/CallReceiver;->GREEN:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 11
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method static bc(Landroid/content/Context;Ljava/lang/String;I)Landroid/app/PendingIntent;
    .locals 3

    .prologue
    .line 18
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lme/ki5k/imsui/CallReceiver;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "me.ki5k.imsui."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 19
    const/high16 v1, 0xc000000

    invoke-static {p0, p2, v0, v1}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    return-object v0
.end method

.method static channels(Landroid/content/Context;)V
    .locals 9

    .prologue
    const/4 v8, 0x4

    const/4 v7, 0x2

    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 29
    const-class v0, Landroid/app/NotificationManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 30
    new-instance v1, Landroid/app/NotificationChannel;

    const-string v2, "ims_ring"

    const-string v3, "Incoming IMS calls"

    invoke-direct {v1, v2, v3, v8}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 31
    invoke-static {v6}, Landroid/media/RingtoneManager;->getDefaultUri(I)Landroid/net/Uri;

    move-result-object v2

    .line 32
    new-instance v3, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v3}, Landroid/media/AudioAttributes$Builder;-><init>()V

    const/4 v4, 0x6

    invoke-virtual {v3, v4}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v3

    .line 33
    invoke-virtual {v3, v5}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v3

    invoke-virtual {v3}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v3

    .line 32
    invoke-virtual {v1, v2, v3}, Landroid/app/NotificationChannel;->setSound(Landroid/net/Uri;Landroid/media/AudioAttributes;)V

    .line 34
    invoke-virtual {v1, v6}, Landroid/app/NotificationChannel;->enableVibration(Z)V

    .line 35
    new-array v2, v8, [J

    fill-array-data v2, :array_0

    invoke-virtual {v1, v2}, Landroid/app/NotificationChannel;->setVibrationPattern([J)V

    .line 36
    invoke-virtual {v1, v6}, Landroid/app/NotificationChannel;->setLockscreenVisibility(I)V

    .line 37
    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 38
    new-instance v1, Landroid/app/NotificationChannel;

    const-string v2, "ims_call"

    const-string v3, "Ongoing IMS call"

    invoke-direct {v1, v2, v3, v7}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 39
    :try_start_0
    const-string v1, "ims_svc"

    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->deleteNotificationChannel(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 41
    :goto_0
    new-instance v1, Landroid/app/NotificationChannel;

    const-string v2, "ims_svc2"

    const-string v3, "VoLTE background service"

    invoke-direct {v1, v2, v3, v5}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 42
    invoke-virtual {v1, v5}, Landroid/app/NotificationChannel;->setShowBadge(Z)V

    .line 43
    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 44
    new-instance v1, Landroid/app/NotificationChannel;

    const-string v2, "ims_err"

    const-string v3, "VoLTE problems"

    invoke-direct {v1, v2, v3, v7}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 45
    invoke-virtual {v1, v5}, Landroid/app/NotificationChannel;->setShowBadge(Z)V

    .line 46
    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 47
    return-void

    .line 39
    :catch_0
    move-exception v1

    goto :goto_0

    .line 35
    nop

    :array_0
    .array-data 8
        0x0
        0x320
        0x320
        0x320
    .end array-data
.end method

.method static detail(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 57
    invoke-static {p0, p1}, Lme/ki5k/imsui/Contacts;->lookup(Landroid/content/Context;Ljava/lang/String;)Lme/ki5k/imsui/Contacts$Info;

    move-result-object v0

    .line 58
    if-eqz v0, :cond_0

    iget-object v0, v0, Lme/ki5k/imsui/Contacts$Info;->name:Ljava/lang/String;

    if-eqz v0, :cond_0

    invoke-static {p1}, Lme/ki5k/imsui/Contacts;->pretty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    const-string v0, "VoLTE call"

    goto :goto_0
.end method

.method static endUi(Landroid/content/Context;)V
    .locals 2

    .prologue
    .line 103
    new-instance v0, Landroid/content/Intent;

    const-string v1, "me.ki5k.imsui.END_UI"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 104
    return-void
.end method

.method static ongoing(Landroid/content/Context;Ljava/lang/String;J)Landroid/app/Notification;
    .locals 6

    .prologue
    const/4 v4, 0x1

    .line 82
    invoke-static {p0}, Lme/ki5k/imsui/CallReceiver;->channels(Landroid/content/Context;)V

    .line 83
    new-instance v0, Landroid/app/Notification$Builder;

    const-string v1, "ims_call"

    invoke-direct {v0, p0, v1}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const v1, 0x7f020001

    .line 84
    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 85
    invoke-static {p0, p1}, Lme/ki5k/imsui/CallReceiver;->person(Landroid/content/Context;Ljava/lang/String;)Landroid/app/Person;

    move-result-object v1

    const-string v2, "HANGUP"

    const/4 v3, 0x4

    invoke-static {p0, v2, v3}, Lme/ki5k/imsui/CallReceiver;->bc(Landroid/content/Context;Ljava/lang/String;I)Landroid/app/PendingIntent;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/app/Notification$CallStyle;->forOngoingCall(Landroid/app/Person;Landroid/app/PendingIntent;)Landroid/app/Notification$CallStyle;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 86
    invoke-static {p0, p1}, Lme/ki5k/imsui/CallReceiver;->detail(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v0

    const-string v1, "call"

    .line 87
    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setCategory(Ljava/lang/String;)Landroid/app/Notification$Builder;

    move-result-object v0

    sget v1, Lme/ki5k/imsui/CallReceiver;->GREEN:I

    .line 88
    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setColor(I)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 89
    invoke-virtual {v0, v4}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 90
    invoke-virtual {v0, v4}, Landroid/app/Notification$Builder;->setUsesChronometer(Z)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 91
    invoke-virtual {v0, v4}, Landroid/app/Notification$Builder;->setShowWhen(Z)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 92
    const-wide/16 v2, 0x0

    cmp-long v1, p2, v2

    if-lez v1, :cond_0

    :goto_0
    invoke-virtual {v0, p2, p3}, Landroid/app/Notification$Builder;->setWhen(J)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 93
    invoke-virtual {v0, v4}, Landroid/app/Notification$Builder;->setVisibility(I)Landroid/app/Notification$Builder;

    move-result-object v0

    const/4 v1, 0x5

    .line 94
    invoke-static {p0, p1, v1}, Lme/ki5k/imsui/CallReceiver;->screen(Landroid/content/Context;Ljava/lang/String;I)Landroid/app/PendingIntent;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 95
    invoke-virtual {v0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    return-object v0

    .line 92
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    goto :goto_0
.end method

.method static person(Landroid/content/Context;Ljava/lang/String;)Landroid/app/Person;
    .locals 3

    .prologue
    .line 50
    invoke-static {p0, p1}, Lme/ki5k/imsui/Contacts;->lookup(Landroid/content/Context;Ljava/lang/String;)Lme/ki5k/imsui/Contacts$Info;

    move-result-object v1

    .line 51
    if-eqz v1, :cond_0

    iget-object v0, v1, Lme/ki5k/imsui/Contacts$Info;->name:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, v1, Lme/ki5k/imsui/Contacts$Info;->name:Ljava/lang/String;

    .line 52
    :goto_0
    new-instance v2, Landroid/app/Person$Builder;

    invoke-direct {v2}, Landroid/app/Person$Builder;-><init>()V

    invoke-virtual {v2, v0}, Landroid/app/Person$Builder;->setName(Ljava/lang/CharSequence;)Landroid/app/Person$Builder;

    move-result-object v0

    const/16 v2, 0x100

    .line 53
    invoke-static {p0, v1, p1, v2}, Lme/ki5k/imsui/Contacts;->avatar(Landroid/content/Context;Lme/ki5k/imsui/Contacts$Info;Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-static {v1}, Landroid/graphics/drawable/Icon;->createWithBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/drawable/Icon;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/Person$Builder;->setIcon(Landroid/graphics/drawable/Icon;)Landroid/app/Person$Builder;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/Person$Builder;->setImportant(Z)Landroid/app/Person$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Person$Builder;->build()Landroid/app/Person;

    move-result-object v0

    .line 52
    return-object v0

    .line 51
    :cond_0
    invoke-static {p1}, Lme/ki5k/imsui/Contacts;->pretty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method static poke(Landroid/content/Context;)V
    .locals 2

    .prologue
    .line 99
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lme/ki5k/imsui/VolteService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 100
    :goto_0
    return-void

    .line 99
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method static screen(Landroid/content/Context;Ljava/lang/String;I)Landroid/app/PendingIntent;
    .locals 2

    .prologue
    .line 23
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lme/ki5k/imsui/InCallActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "number"

    if-nez p1, :cond_0

    const-string p1, ""

    :cond_0
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const/high16 v1, 0x30000000

    .line 24
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    .line 25
    const/high16 v1, 0xc000000

    invoke-static {p0, p2, v0, v1}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    return-object v0
.end method

.method static showRing(Landroid/content/Context;Ljava/lang/String;)V
    .locals 7

    .prologue
    const/4 v6, 0x1

    .line 62
    invoke-static {p0}, Lme/ki5k/imsui/CallReceiver;->channels(Landroid/content/Context;)V

    .line 63
    invoke-static {p0, p1, v6}, Lme/ki5k/imsui/CallReceiver;->screen(Landroid/content/Context;Ljava/lang/String;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 64
    new-instance v1, Landroid/app/Notification$Builder;

    const-string v2, "ims_ring"

    invoke-direct {v1, p0, v2}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const v2, 0x7f020001

    .line 65
    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 66
    invoke-static {p0, p1}, Lme/ki5k/imsui/CallReceiver;->person(Landroid/content/Context;Ljava/lang/String;)Landroid/app/Person;

    move-result-object v2

    const-string v3, "DECLINE"

    const/4 v4, 0x2

    invoke-static {p0, v3, v4}, Lme/ki5k/imsui/CallReceiver;->bc(Landroid/content/Context;Ljava/lang/String;I)Landroid/app/PendingIntent;

    move-result-object v3

    const-string v4, "ANSWER"

    const/4 v5, 0x3

    invoke-static {p0, v4, v5}, Lme/ki5k/imsui/CallReceiver;->bc(Landroid/content/Context;Ljava/lang/String;I)Landroid/app/PendingIntent;

    move-result-object v4

    invoke-static {v2, v3, v4}, Landroid/app/Notification$CallStyle;->forIncomingCall(Landroid/app/Person;Landroid/app/PendingIntent;Landroid/app/PendingIntent;)Landroid/app/Notification$CallStyle;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 67
    invoke-static {p0, p1}, Lme/ki5k/imsui/CallReceiver;->detail(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    const-string v2, "call"

    .line 68
    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setCategory(Ljava/lang/String;)Landroid/app/Notification$Builder;

    move-result-object v1

    sget v2, Lme/ki5k/imsui/CallReceiver;->GREEN:I

    .line 69
    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setColor(I)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 70
    invoke-virtual {v1, v6}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 71
    invoke-virtual {v1, v6}, Landroid/app/Notification$Builder;->setVisibility(I)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 72
    invoke-virtual {v1, v0, v6}, Landroid/app/Notification$Builder;->setFullScreenIntent(Landroid/app/PendingIntent;Z)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 73
    invoke-virtual {v1, v0}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 74
    invoke-virtual {v0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v1

    .line 75
    iget v0, v1, Landroid/app/Notification;->flags:I

    or-int/lit8 v0, v0, 0x4

    iput v0, v1, Landroid/app/Notification;->flags:I

    .line 76
    const-class v0, Landroid/app/NotificationManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    const/16 v2, 0x1092

    invoke-virtual {v0, v2, v1}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    .line 77
    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 6

    .prologue
    const/16 v5, 0x1092

    .line 108
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    const-string v0, ""

    move-object v1, v0

    .line 109
    :goto_0
    const-string v0, "number"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 110
    const-class v0, Landroid/app/NotificationManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 111
    const/4 v3, -0x1

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v4

    sparse-switch v4, :sswitch_data_0

    :cond_0
    move v1, v3

    :goto_1
    packed-switch v1, :pswitch_data_0

    .line 122
    :goto_2
    return-void

    .line 108
    :cond_1
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "me.ki5k.imsui."

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    goto :goto_0

    .line 111
    :sswitch_0
    const-string v4, "RING"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    goto :goto_1

    :sswitch_1
    const-string v4, "ANSWER"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_1

    :sswitch_2
    const-string v4, "ANSWERED"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x2

    goto :goto_1

    :sswitch_3
    const-string v4, "DECLINE"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x3

    goto :goto_1

    :sswitch_4
    const-string v4, "HANGUP"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x4

    goto :goto_1

    :sswitch_5
    const-string v4, "END"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x5

    goto :goto_1

    .line 113
    :pswitch_0
    invoke-static {p1, v2}, Lme/ki5k/imsui/CallState;->ring(Landroid/content/Context;Ljava/lang/String;)V

    .line 114
    invoke-static {p1}, Lme/ki5k/imsui/ImsConnectionService;->enabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {p1, v2}, Lme/ki5k/imsui/ImsConnectionService;->ring(Landroid/content/Context;Ljava/lang/String;)V

    .line 115
    :goto_3
    invoke-static {p1}, Lme/ki5k/imsui/CallReceiver;->poke(Landroid/content/Context;)V

    goto :goto_2

    .line 114
    :cond_2
    invoke-static {p1, v2}, Lme/ki5k/imsui/CallReceiver;->showRing(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_3

    .line 116
    :pswitch_1
    const-string v1, "answer"

    invoke-static {p1, v1}, Lme/ki5k/imsui/Root;->command(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Landroid/app/NotificationManager;->cancel(I)V

    if-nez v2, :cond_3

    invoke-static {p1}, Lme/ki5k/imsui/CallState;->number(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    :goto_4
    invoke-static {p1, v0}, Lme/ki5k/imsui/CallState;->active(Landroid/content/Context;Ljava/lang/String;)V

    invoke-static {p1}, Lme/ki5k/imsui/CallReceiver;->poke(Landroid/content/Context;)V

    goto :goto_2

    :cond_3
    move-object v0, v2

    goto :goto_4

    .line 117
    :pswitch_2
    invoke-static {p1, v2}, Lme/ki5k/imsui/CallState;->active(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Landroid/app/NotificationManager;->cancel(I)V

    invoke-static {p1}, Lme/ki5k/imsui/CallReceiver;->poke(Landroid/content/Context;)V

    goto :goto_2

    .line 118
    :pswitch_3
    const-string v1, "reject"

    invoke-static {p1, v1}, Lme/ki5k/imsui/Root;->command(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Landroid/app/NotificationManager;->cancel(I)V

    invoke-static {p1}, Lme/ki5k/imsui/CallState;->idle(Landroid/content/Context;)V

    invoke-static {p1}, Lme/ki5k/imsui/CallReceiver;->endUi(Landroid/content/Context;)V

    invoke-static {p1}, Lme/ki5k/imsui/CallReceiver;->poke(Landroid/content/Context;)V

    goto/16 :goto_2

    .line 119
    :pswitch_4
    const-string v1, "hangup"

    invoke-static {p1, v1}, Lme/ki5k/imsui/Root;->command(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Landroid/app/NotificationManager;->cancel(I)V

    invoke-static {p1}, Lme/ki5k/imsui/CallState;->idle(Landroid/content/Context;)V

    invoke-static {p1}, Lme/ki5k/imsui/CallReceiver;->endUi(Landroid/content/Context;)V

    invoke-static {p1}, Lme/ki5k/imsui/CallReceiver;->poke(Landroid/content/Context;)V

    goto/16 :goto_2

    .line 120
    :pswitch_5
    invoke-virtual {v0, v5}, Landroid/app/NotificationManager;->cancel(I)V

    invoke-static {p1}, Lme/ki5k/imsui/CallState;->idle(Landroid/content/Context;)V

    invoke-static {p1}, Lme/ki5k/imsui/CallReceiver;->endUi(Landroid/content/Context;)V

    invoke-static {p1}, Lme/ki5k/imsui/CallReceiver;->poke(Landroid/content/Context;)V

    goto/16 :goto_2

    .line 111
    nop

    :sswitch_data_0
    .sparse-switch
        -0x7946112a -> :sswitch_3
        0x10cbb -> :sswitch_5
        0x266230 -> :sswitch_0
        0x10df44dd -> :sswitch_2
        0x735d33be -> :sswitch_1
        0x7e956e8d -> :sswitch_4
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
    .end packed-switch
.end method
