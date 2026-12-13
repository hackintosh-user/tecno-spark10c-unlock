.class public Lme/ki5k/imsui/BadgeAccService;
.super Landroid/accessibilityservice/AccessibilityService;
.source "BadgeAccService.java"


# static fields
.field static final BAR:Ljava/lang/String; = "com.android.systemui:id/status_bar"

.field static final ICONS:Ljava/lang/String; = "com.android.systemui:id/statusIcons"

.field static final UI:Ljava/lang/String; = "com.android.systemui"

.field static volatile running:Z


# instance fields
.field active:Z

.field badge:Lme/ki5k/imsui/Badge;

.field final burst:Ljava/lang/Runnable;

.field burstUntil:J

.field bursting:Z

.field final h:Landroid/os/Handler;

.field final poll:Ljava/lang/Runnable;

.field show:Z

.field stateAt:J


# direct methods
.method public constructor <init>()V
    .locals 6

    .prologue
    const-wide/16 v4, 0x0

    const/4 v2, 0x0

    .line 13
    invoke-direct {p0}, Landroid/accessibilityservice/AccessibilityService;-><init>()V

    .line 19
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lme/ki5k/imsui/BadgeAccService;->h:Landroid/os/Handler;

    .line 20
    iput-wide v4, p0, Lme/ki5k/imsui/BadgeAccService;->burstUntil:J

    .line 21
    iput-boolean v2, p0, Lme/ki5k/imsui/BadgeAccService;->bursting:Z

    .line 22
    iput-wide v4, p0, Lme/ki5k/imsui/BadgeAccService;->stateAt:J

    .line 23
    iput-boolean v2, p0, Lme/ki5k/imsui/BadgeAccService;->show:Z

    .line 24
    iput-boolean v2, p0, Lme/ki5k/imsui/BadgeAccService;->active:Z

    .line 26
    new-instance v0, Lme/ki5k/imsui/BadgeAccService$1;

    invoke-direct {v0, p0}, Lme/ki5k/imsui/BadgeAccService$1;-><init>(Lme/ki5k/imsui/BadgeAccService;)V

    iput-object v0, p0, Lme/ki5k/imsui/BadgeAccService;->poll:Ljava/lang/Runnable;

    .line 34
    new-instance v0, Lme/ki5k/imsui/BadgeAccService$2;

    invoke-direct {v0, p0}, Lme/ki5k/imsui/BadgeAccService$2;-><init>(Lme/ki5k/imsui/BadgeAccService;)V

    iput-object v0, p0, Lme/ki5k/imsui/BadgeAccService;->burst:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method find([Landroid/graphics/Rect;)V
    .locals 8

    .prologue
    const/4 v1, 0x1

    const/4 v7, 0x0

    const/4 v0, 0x0

    .line 70
    aput-object v0, p1, v7

    .line 71
    aput-object v0, p1, v1

    .line 75
    :try_start_0
    invoke-virtual {p0}, Lme/ki5k/imsui/BadgeAccService;->getWindows()Ljava/util/List;

    move-result-object v1

    .line 76
    if-eqz v1, :cond_0

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 101
    :cond_0
    :goto_0
    return-void

    .line 78
    :cond_1
    const/4 v2, 0x1

    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    aput-object v3, p1, v2

    .line 79
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v4

    move-object v1, v0

    move-object v3, v0

    :cond_2
    :try_start_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/accessibility/AccessibilityWindowInfo;

    .line 80
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityWindowInfo;->getRoot()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    .line 81
    if-eqz v0, :cond_2

    .line 82
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v2

    .line 83
    if-eqz v2, :cond_2

    const-string v5, "com.android.systemui"

    invoke-virtual {v5, v2}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 84
    const-string v2, "com.android.systemui:id/statusIcons"

    invoke-virtual {v0, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->findAccessibilityNodeInfosByViewId(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 85
    if-eqz v0, :cond_2

    .line 86
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_3
    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 87
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 88
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    .line 89
    invoke-virtual {v0, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 90
    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v6

    if-lez v6, :cond_3

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v6

    if-lez v6, :cond_3

    iget v6, v2, Landroid/graphics/Rect;->bottom:I

    if-lez v6, :cond_3

    .line 91
    invoke-virtual {p0, v0}, Lme/ki5k/imsui/BadgeAccService;->fromStatusBar(Landroid/view/accessibility/AccessibilityNodeInfo;)Z
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    move-result v0

    if-eqz v0, :cond_4

    move-object v0, v1

    move-object v3, v2

    :goto_2
    move-object v1, v0

    .line 96
    goto :goto_1

    :cond_4
    move-object v0, v2

    .line 94
    goto :goto_2

    :cond_5
    move-object v0, v3

    .line 100
    :goto_3
    if-eqz v0, :cond_6

    :goto_4
    aput-object v0, p1, v7

    goto :goto_0

    .line 98
    :catch_0
    move-exception v1

    move-object v1, v0

    move-object v3, v0

    :goto_5
    move-object v0, v3

    goto :goto_3

    :cond_6
    move-object v0, v1

    .line 100
    goto :goto_4

    .line 98
    :catch_1
    move-exception v0

    goto :goto_5
.end method

.method fromStatusBar(Landroid/view/accessibility/AccessibilityNodeInfo;)Z
    .locals 5

    .prologue
    const/4 v0, 0x0

    .line 57
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getParent()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v2

    move v1, v0

    .line 59
    :goto_0
    if-eqz v2, :cond_0

    const/16 v3, 0xa

    if-ge v1, v3, :cond_0

    .line 60
    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->getViewIdResourceName()Ljava/lang/String;

    move-result-object v3

    .line 61
    if-eqz v3, :cond_1

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "com.android.systemui:id/status_bar"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 v0, 0x1

    .line 65
    :cond_0
    return v0

    .line 62
    :cond_1
    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->getParent()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v2

    .line 63
    add-int/lit8 v1, v1, 0x1

    .line 64
    goto :goto_0
.end method

.method kick()V
    .locals 4

    .prologue
    .line 115
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x258

    add-long/2addr v0, v2

    iput-wide v0, p0, Lme/ki5k/imsui/BadgeAccService;->burstUntil:J

    .line 116
    iget-boolean v0, p0, Lme/ki5k/imsui/BadgeAccService;->bursting:Z

    if-nez v0, :cond_0

    .line 117
    const/4 v0, 0x1

    iput-boolean v0, p0, Lme/ki5k/imsui/BadgeAccService;->bursting:Z

    .line 118
    iget-object v0, p0, Lme/ki5k/imsui/BadgeAccService;->h:Landroid/os/Handler;

    iget-object v1, p0, Lme/ki5k/imsui/BadgeAccService;->burst:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 120
    :cond_0
    return-void
.end method

.method public onAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V
    .locals 2

    .prologue
    .line 132
    if-nez p1, :cond_1

    .line 135
    :cond_0
    :goto_0
    return-void

    .line 133
    :cond_1
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v0

    .line 134
    if-eqz v0, :cond_0

    const-string v1, "com.android.systemui"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lme/ki5k/imsui/BadgeAccService;->kick()V

    goto :goto_0
.end method

.method public onDestroy()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 143
    sput-boolean v2, Lme/ki5k/imsui/BadgeAccService;->running:Z

    .line 144
    iget-object v0, p0, Lme/ki5k/imsui/BadgeAccService;->h:Landroid/os/Handler;

    iget-object v1, p0, Lme/ki5k/imsui/BadgeAccService;->poll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 145
    iget-object v0, p0, Lme/ki5k/imsui/BadgeAccService;->h:Landroid/os/Handler;

    iget-object v1, p0, Lme/ki5k/imsui/BadgeAccService;->burst:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 146
    iget-object v0, p0, Lme/ki5k/imsui/BadgeAccService;->badge:Lme/ki5k/imsui/Badge;

    if-eqz v0, :cond_0

    .line 147
    iget-object v0, p0, Lme/ki5k/imsui/BadgeAccService;->badge:Lme/ki5k/imsui/Badge;

    invoke-virtual {v0, v2, v2}, Lme/ki5k/imsui/Badge;->update(ZZ)V

    .line 149
    :cond_0
    invoke-super {p0}, Landroid/accessibilityservice/AccessibilityService;->onDestroy()V

    .line 150
    return-void
.end method

.method public onInterrupt()V
    .locals 0

    .prologue
    .line 139
    return-void
.end method

.method protected onServiceConnected()V
    .locals 2

    .prologue
    .line 124
    invoke-super {p0}, Landroid/accessibilityservice/AccessibilityService;->onServiceConnected()V

    .line 125
    new-instance v0, Lme/ki5k/imsui/Badge;

    const/16 v1, 0x7f0

    invoke-direct {v0, p0, v1}, Lme/ki5k/imsui/Badge;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lme/ki5k/imsui/BadgeAccService;->badge:Lme/ki5k/imsui/Badge;

    .line 126
    const/4 v0, 0x1

    sput-boolean v0, Lme/ki5k/imsui/BadgeAccService;->running:Z

    .line 127
    iget-object v0, p0, Lme/ki5k/imsui/BadgeAccService;->h:Landroid/os/Handler;

    iget-object v1, p0, Lme/ki5k/imsui/BadgeAccService;->poll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 128
    return-void
.end method

.method readState()V
    .locals 8

    .prologue
    const/4 v1, 0x0

    .line 47
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 48
    iget-wide v4, p0, Lme/ki5k/imsui/BadgeAccService;->stateAt:J

    sub-long v4, v2, v4

    const-wide/16 v6, 0x190

    cmp-long v0, v4, v6

    if-gez v0, :cond_0

    .line 54
    :goto_0
    return-void

    .line 49
    :cond_0
    iput-wide v2, p0, Lme/ki5k/imsui/BadgeAccService;->stateAt:J

    .line 50
    invoke-static {p0}, Lme/ki5k/imsui/Root;->daemonState(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v0

    .line 51
    if-nez v0, :cond_2

    const-string v0, "down"

    .line 52
    :goto_1
    const-string v2, "down"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    const/4 v1, 0x1

    :cond_1
    iput-boolean v1, p0, Lme/ki5k/imsui/BadgeAccService;->show:Z

    .line 53
    const-string v1, "active"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    iput-boolean v0, p0, Lme/ki5k/imsui/BadgeAccService;->active:Z

    goto :goto_0

    .line 51
    :cond_2
    aget-object v0, v0, v1

    goto :goto_1
.end method

.method tick()V
    .locals 6

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 104
    iget-object v0, p0, Lme/ki5k/imsui/BadgeAccService;->badge:Lme/ki5k/imsui/Badge;

    if-nez v0, :cond_0

    .line 112
    :goto_0
    return-void

    .line 105
    :cond_0
    invoke-virtual {p0}, Lme/ki5k/imsui/BadgeAccService;->readState()V

    .line 106
    const/4 v0, 0x2

    new-array v3, v0, [Landroid/graphics/Rect;

    .line 107
    invoke-virtual {p0, v3}, Lme/ki5k/imsui/BadgeAccService;->find([Landroid/graphics/Rect;)V

    .line 108
    aget-object v0, v3, v1

    if-eqz v0, :cond_1

    move v0, v1

    .line 110
    :goto_1
    iget-object v4, p0, Lme/ki5k/imsui/BadgeAccService;->badge:Lme/ki5k/imsui/Badge;

    aget-object v5, v3, v2

    if-eqz v0, :cond_2

    aget-object v0, v3, v2

    if-nez v0, :cond_2

    :goto_2
    invoke-virtual {v4, v5, v1}, Lme/ki5k/imsui/Badge;->setAnchor(Landroid/graphics/Rect;Z)V

    .line 111
    iget-object v0, p0, Lme/ki5k/imsui/BadgeAccService;->badge:Lme/ki5k/imsui/Badge;

    iget-boolean v1, p0, Lme/ki5k/imsui/BadgeAccService;->show:Z

    iget-boolean v2, p0, Lme/ki5k/imsui/BadgeAccService;->active:Z

    invoke-virtual {v0, v1, v2}, Lme/ki5k/imsui/Badge;->update(ZZ)V

    goto :goto_0

    :cond_1
    move v0, v2

    .line 108
    goto :goto_1

    :cond_2
    move v1, v2

    .line 110
    goto :goto_2
.end method
