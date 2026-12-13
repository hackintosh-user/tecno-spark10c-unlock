.class Lme/ki5k/imsui/ImsConnectionService$ImsConnection;
.super Landroid/telecom/Connection;
.source "ImsConnectionService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lme/ki5k/imsui/ImsConnectionService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ImsConnection"
.end annotation


# instance fields
.field final c:Landroid/content/Context;

.field muted:Z

.field speaker:Z


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/net/Uri;)V
    .locals 1

    .prologue
    .line 113
    invoke-direct {p0}, Landroid/telecom/Connection;-><init>()V

    .line 114
    iput-object p1, p0, Lme/ki5k/imsui/ImsConnectionService$ImsConnection;->c:Landroid/content/Context;

    .line 115
    const/4 v0, 0x1

    invoke-virtual {p0, p2, v0}, Lme/ki5k/imsui/ImsConnectionService$ImsConnection;->setAddress(Landroid/net/Uri;I)V

    .line 116
    const/16 v0, 0x40

    invoke-virtual {p0, v0}, Lme/ki5k/imsui/ImsConnectionService$ImsConnection;->setConnectionCapabilities(I)V

    .line 117
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lme/ki5k/imsui/ImsConnectionService$ImsConnection;->setAudioModeIsVoip(Z)V

    .line 118
    invoke-virtual {p0}, Lme/ki5k/imsui/ImsConnectionService$ImsConnection;->setRinging()V

    .line 119
    return-void
.end method


# virtual methods
.method finish()V
    .locals 2

    .prologue
    .line 122
    invoke-virtual {p0}, Lme/ki5k/imsui/ImsConnectionService$ImsConnection;->getState()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    const/4 v0, 0x1

    .line 123
    :goto_0
    new-instance v1, Landroid/telecom/DisconnectCause;

    if-eqz v0, :cond_2

    const/4 v0, 0x5

    :goto_1
    invoke-direct {v1, v0}, Landroid/telecom/DisconnectCause;-><init>(I)V

    invoke-virtual {p0, v1}, Lme/ki5k/imsui/ImsConnectionService$ImsConnection;->setDisconnected(Landroid/telecom/DisconnectCause;)V

    .line 124
    invoke-virtual {p0}, Lme/ki5k/imsui/ImsConnectionService$ImsConnection;->destroy()V

    .line 125
    sget-object v0, Lme/ki5k/imsui/ImsConnectionService;->current:Lme/ki5k/imsui/ImsConnectionService$ImsConnection;

    if-ne v0, p0, :cond_0

    const/4 v0, 0x0

    sput-object v0, Lme/ki5k/imsui/ImsConnectionService;->current:Lme/ki5k/imsui/ImsConnectionService$ImsConnection;

    .line 126
    :cond_0
    return-void

    .line 122
    :cond_1
    const/4 v0, 0x0

    goto :goto_0

    .line 123
    :cond_2
    const/4 v0, 0x3

    goto :goto_1
.end method

.method public onAbort()V
    .locals 0

    .prologue
    .line 145
    invoke-virtual {p0}, Lme/ki5k/imsui/ImsConnectionService$ImsConnection;->onDisconnect()V

    return-void
.end method

.method public onAnswer()V
    .locals 2

    .prologue
    .line 128
    iget-object v0, p0, Lme/ki5k/imsui/ImsConnectionService$ImsConnection;->c:Landroid/content/Context;

    const-string v1, "answer"

    invoke-static {v0, v1}, Lme/ki5k/imsui/Root;->command(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {p0}, Lme/ki5k/imsui/ImsConnectionService$ImsConnection;->setActive()V

    return-void
.end method

.method public onAnswer(I)V
    .locals 0

    .prologue
    .line 129
    invoke-virtual {p0}, Lme/ki5k/imsui/ImsConnectionService$ImsConnection;->onAnswer()V

    return-void
.end method

.method public onCallAudioStateChanged(Landroid/telecom/CallAudioState;)V
    .locals 6

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 149
    invoke-virtual {p1}, Landroid/telecom/CallAudioState;->getRoute()I

    move-result v0

    const/16 v3, 0x8

    if-ne v0, v3, :cond_2

    move v0, v1

    .line 150
    :goto_0
    iget-boolean v3, p0, Lme/ki5k/imsui/ImsConnectionService$ImsConnection;->speaker:Z

    if-eq v0, v3, :cond_0

    iput-boolean v0, p0, Lme/ki5k/imsui/ImsConnectionService$ImsConnection;->speaker:Z

    iget-object v3, p0, Lme/ki5k/imsui/ImsConnectionService$ImsConnection;->c:Landroid/content/Context;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "speaker"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    if-eqz v0, :cond_3

    move v0, v1

    :goto_1
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lme/ki5k/imsui/Root;->command(Landroid/content/Context;Ljava/lang/String;)V

    .line 151
    :cond_0
    invoke-virtual {p1}, Landroid/telecom/CallAudioState;->isMuted()Z

    move-result v0

    iget-boolean v3, p0, Lme/ki5k/imsui/ImsConnectionService$ImsConnection;->muted:Z

    if-eq v0, v3, :cond_1

    invoke-virtual {p1}, Landroid/telecom/CallAudioState;->isMuted()Z

    move-result v0

    iput-boolean v0, p0, Lme/ki5k/imsui/ImsConnectionService$ImsConnection;->muted:Z

    iget-object v0, p0, Lme/ki5k/imsui/ImsConnectionService$ImsConnection;->c:Landroid/content/Context;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "mute"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-boolean v4, p0, Lme/ki5k/imsui/ImsConnectionService$ImsConnection;->muted:Z

    if-eqz v4, :cond_4

    :goto_2
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lme/ki5k/imsui/Root;->command(Landroid/content/Context;Ljava/lang/String;)V

    .line 152
    :cond_1
    return-void

    :cond_2
    move v0, v2

    .line 149
    goto :goto_0

    :cond_3
    move v0, v2

    .line 150
    goto :goto_1

    :cond_4
    move v1, v2

    .line 151
    goto :goto_2
.end method

.method public onDisconnect()V
    .locals 2

    .prologue
    .line 139
    iget-object v0, p0, Lme/ki5k/imsui/ImsConnectionService$ImsConnection;->c:Landroid/content/Context;

    const-string v1, "hangup"

    invoke-static {v0, v1}, Lme/ki5k/imsui/Root;->command(Landroid/content/Context;Ljava/lang/String;)V

    .line 140
    new-instance v0, Landroid/telecom/DisconnectCause;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Landroid/telecom/DisconnectCause;-><init>(I)V

    invoke-virtual {p0, v0}, Lme/ki5k/imsui/ImsConnectionService$ImsConnection;->setDisconnected(Landroid/telecom/DisconnectCause;)V

    .line 141
    invoke-virtual {p0}, Lme/ki5k/imsui/ImsConnectionService$ImsConnection;->destroy()V

    .line 142
    sget-object v0, Lme/ki5k/imsui/ImsConnectionService;->current:Lme/ki5k/imsui/ImsConnectionService$ImsConnection;

    if-ne v0, p0, :cond_0

    const/4 v0, 0x0

    sput-object v0, Lme/ki5k/imsui/ImsConnectionService;->current:Lme/ki5k/imsui/ImsConnectionService$ImsConnection;

    .line 143
    :cond_0
    return-void
.end method

.method public onReject()V
    .locals 2

    .prologue
    .line 132
    iget-object v0, p0, Lme/ki5k/imsui/ImsConnectionService$ImsConnection;->c:Landroid/content/Context;

    const-string v1, "reject"

    invoke-static {v0, v1}, Lme/ki5k/imsui/Root;->command(Landroid/content/Context;Ljava/lang/String;)V

    .line 133
    new-instance v0, Landroid/telecom/DisconnectCause;

    const/4 v1, 0x6

    invoke-direct {v0, v1}, Landroid/telecom/DisconnectCause;-><init>(I)V

    invoke-virtual {p0, v0}, Lme/ki5k/imsui/ImsConnectionService$ImsConnection;->setDisconnected(Landroid/telecom/DisconnectCause;)V

    .line 134
    invoke-virtual {p0}, Lme/ki5k/imsui/ImsConnectionService$ImsConnection;->destroy()V

    .line 135
    sget-object v0, Lme/ki5k/imsui/ImsConnectionService;->current:Lme/ki5k/imsui/ImsConnectionService$ImsConnection;

    if-ne v0, p0, :cond_0

    const/4 v0, 0x0

    sput-object v0, Lme/ki5k/imsui/ImsConnectionService;->current:Lme/ki5k/imsui/ImsConnectionService$ImsConnection;

    .line 136
    :cond_0
    return-void
.end method
