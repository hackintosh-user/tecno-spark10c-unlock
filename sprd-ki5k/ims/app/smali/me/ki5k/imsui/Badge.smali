.class public Lme/ki5k/imsui/Badge;
.super Ljava/lang/Object;
.source "Badge.java"


# instance fields
.field added:Z

.field anchor:Landroid/graphics/Rect;

.field badge:Landroid/widget/TextView;

.field final ctx:Landroid/content/Context;

.field hidden:Z

.field sig:Ljava/lang/String;

.field final type:I

.field final wm:Landroid/view/WindowManager;


# direct methods
.method constructor <init>(Landroid/content/Context;I)V
    .locals 1

    .prologue
    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    const-string v0, ""

    iput-object v0, p0, Lme/ki5k/imsui/Badge;->sig:Ljava/lang/String;

    .line 30
    iput-object p1, p0, Lme/ki5k/imsui/Badge;->ctx:Landroid/content/Context;

    .line 31
    iput p2, p0, Lme/ki5k/imsui/Badge;->type:I

    .line 32
    const-class v0, Landroid/view/WindowManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lme/ki5k/imsui/Badge;->wm:Landroid/view/WindowManager;

    .line 33
    return-void
.end method

.method static enabled(Landroid/content/Context;)Z
    .locals 3

    :try_start_0
    const-string v0, "imsui"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "badge"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    const/4 v0, 0x1

    return v0
.end method

.method static label(Z)Ljava/lang/String;
    .locals 1

    if-eqz p0, :cond_0

    const-string v0, "VoLTE logo: on (tap to turn off)"

    return-object v0

    :cond_0
    const-string v0, "VoLTE logo: off (tap to turn on)"

    return-object v0
.end method


# virtual methods
.method autoOx()I
    .locals 5

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 49
    iget-object v0, p0, Lme/ki5k/imsui/Badge;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    .line 50
    const-string v0, "bluetooth_on"

    invoke-static {v4, v0, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v1, :cond_3

    move v0, v1

    .line 51
    :goto_0
    const-string v3, "wifi_on"

    invoke-static {v4, v3, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v3

    if-eqz v3, :cond_0

    move v2, v1

    .line 52
    :cond_0
    const-string v3, "status_bar_show_battery_percent"

    invoke-static {v4, v3, v1}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v3

    if-ne v3, v1, :cond_4

    const/16 v3, 0x31

    .line 53
    :goto_1
    if-eqz v2, :cond_7

    add-int/lit8 v2, v3, 0x13

    .line 54
    :goto_2
    add-int/lit8 v2, v2, 0x17

    .line 55
    const-string v3, "mobile_data"

    invoke-static {v4, v3, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v3

    if-ne v3, v1, :cond_1

    invoke-virtual {p0}, Lme/ki5k/imsui/Badge;->onWifi()Z

    move-result v1

    if-eqz v1, :cond_5

    :cond_1
    move v1, v2

    .line 56
    :goto_3
    if-eqz v0, :cond_6

    add-int/lit8 v0, v1, 0xf

    .line 57
    :goto_4
    invoke-virtual {p0}, Lme/ki5k/imsui/Badge;->kg()Z

    move-result v1

    if-eqz v1, :cond_2

    add-int/lit8 v0, v0, 0x6

    .line 58
    :cond_2
    add-int/lit8 v0, v0, 0xb

    return v0

    :cond_3
    move v0, v2

    .line 50
    goto :goto_0

    .line 52
    :cond_4
    const/16 v3, 0x26

    goto :goto_1

    .line 55
    :cond_5
    add-int/lit8 v1, v2, 0x16

    goto :goto_3

    :cond_6
    move v0, v1

    .line 56
    goto :goto_4

    :cond_7
    move v2, v3

    goto :goto_2
.end method

.method fitNone(Landroid/view/WindowManager$LayoutParams;)V
    .locals 5

    .prologue
    .line 80
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "setFitInsetsTypes"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    const/4 v3, 0x0

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v2, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-virtual {v0, p1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 83
    :goto_0
    return-void

    .line 81
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method kg()Z
    .locals 2

    .prologue
    .line 42
    :try_start_0
    iget-object v0, p0, Lme/ki5k/imsui/Badge;->ctx:Landroid/content/Context;

    const-class v1, Landroid/app/KeyguardManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/KeyguardManager;

    invoke-virtual {v0}, Landroid/app/KeyguardManager;->isKeyguardLocked()Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    .line 44
    :goto_0
    return v0

    .line 43
    :catch_0
    move-exception v0

    .line 44
    const/4 v0, 0x0

    goto :goto_0
.end method

.method onWifi()Z
    .locals 4

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 63
    :try_start_0
    iget-object v0, p0, Lme/ki5k/imsui/Badge;->ctx:Landroid/content/Context;

    const-class v3, Landroid/net/ConnectivityManager;

    invoke-virtual {v0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 64
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v0

    .line 65
    if-eqz v0, :cond_0

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    if-eqz v0, :cond_0

    move v0, v1

    .line 67
    :goto_0
    return v0

    :cond_0
    move v0, v2

    .line 65
    goto :goto_0

    .line 66
    :catch_0
    move-exception v0

    move v0, v2

    .line 67
    goto :goto_0
.end method

.method setAnchor(Landroid/graphics/Rect;Z)V
    .locals 1

    .prologue
    .line 36
    if-nez p1, :cond_0

    const/4 v0, 0x0

    :goto_0
    iput-object v0, p0, Lme/ki5k/imsui/Badge;->anchor:Landroid/graphics/Rect;

    .line 37
    iput-boolean p2, p0, Lme/ki5k/imsui/Badge;->hidden:Z

    .line 38
    return-void

    .line 36
    :cond_0
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0, p1}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    goto :goto_0
.end method

.method setField(Landroid/view/WindowManager$LayoutParams;Ljava/lang/String;I)V
    .locals 1

    .prologue
    .line 73
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, p1, p3}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 76
    :goto_0
    return-void

    .line 74
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method update(ZZ)V
    .locals 12

    .prologue
    const/4 v7, -0x1

    const/4 v0, 0x1

    const/4 v6, 0x0

    iget-object v0, p0, Lme/ki5k/imsui/Badge;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lme/ki5k/imsui/Badge;->enabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    .line 87
    :cond_0
    if-nez p1, :cond_2

    .line 88
    :try_start_0
    iget-boolean v0, p0, Lme/ki5k/imsui/Badge;->added:Z

    if-eqz v0, :cond_1

    .line 89
    iget-object v0, p0, Lme/ki5k/imsui/Badge;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lme/ki5k/imsui/Badge;->badge:Landroid/widget/TextView;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    .line 90
    const/4 v0, 0x0

    iput-boolean v0, p0, Lme/ki5k/imsui/Badge;->added:Z

    .line 91
    const-string v0, ""

    iput-object v0, p0, Lme/ki5k/imsui/Badge;->sig:Ljava/lang/String;

    .line 150
    :cond_1
    :goto_0
    return-void

    .line 95
    :cond_2
    iget-object v1, p0, Lme/ki5k/imsui/Badge;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v8, v1, Landroid/util/DisplayMetrics;->density:F

    .line 96
    iget-object v1, p0, Lme/ki5k/imsui/Badge;->ctx:Landroid/content/Context;

    invoke-static {v1}, Lme/ki5k/imsui/CallState;->ui(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v9

    .line 97
    const-string v1, "oh_override"

    const/16 v2, 0xd

    invoke-interface {v9, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v8

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 98
    int-to-float v1, v2

    const/high16 v3, 0x40800000    # 4.0f

    mul-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 99
    const-string v3, "ay_override"

    const/4 v4, 0x0

    invoke-interface {v9, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v8

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 102
    iget-object v4, p0, Lme/ki5k/imsui/Badge;->anchor:Landroid/graphics/Rect;

    if-eqz v4, :cond_5

    .line 103
    iget-object v4, p0, Lme/ki5k/imsui/Badge;->ctx:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 104
    const/high16 v5, -0x3fa00000    # -3.5f

    mul-float/2addr v5, v8

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    .line 105
    iget-object v9, p0, Lme/ki5k/imsui/Badge;->anchor:Landroid/graphics/Rect;

    iget v9, v9, Landroid/graphics/Rect;->left:I

    sub-int v5, v9, v5

    sub-int/2addr v4, v5

    .line 106
    iget-object v5, p0, Lme/ki5k/imsui/Badge;->anchor:Landroid/graphics/Rect;

    iget v5, v5, Landroid/graphics/Rect;->top:I

    iget-object v9, p0, Lme/ki5k/imsui/Badge;->anchor:Landroid/graphics/Rect;

    iget v9, v9, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v5, v9

    div-int/lit8 v5, v5, 0x2

    const v9, 0x3f8ccccd    # 1.1f

    mul-float/2addr v8, v9

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    sub-int/2addr v5, v8

    .line 107
    div-int/lit8 v8, v2, 0x2

    sub-int/2addr v5, v8

    add-int/2addr v3, v5

    move v9, v3

    move v10, v4

    .line 116
    :goto_1
    iget-boolean v3, p0, Lme/ki5k/imsui/Badge;->hidden:Z

    if-eqz v3, :cond_8

    iget-object v3, p0, Lme/ki5k/imsui/Badge;->anchor:Landroid/graphics/Rect;

    if-nez v3, :cond_8

    move v8, v0

    .line 117
    :goto_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "/"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "/"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "/"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "/"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 118
    iget-boolean v3, p0, Lme/ki5k/imsui/Badge;->added:Z

    if-eqz v3, :cond_3

    iget-object v3, p0, Lme/ki5k/imsui/Badge;->sig:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 119
    :cond_3
    iput-object v0, p0, Lme/ki5k/imsui/Badge;->sig:Ljava/lang/String;

    .line 120
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    iget v3, p0, Lme/ki5k/imsui/Badge;->type:I

    const v4, 0x80318

    const/4 v5, -0x3

    invoke-direct/range {v0 .. v5}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 121
    const v1, 0x800035

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 122
    iput v10, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 123
    iput v9, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 124
    invoke-virtual {p0, v0}, Lme/ki5k/imsui/Badge;->fitNone(Landroid/view/WindowManager$LayoutParams;)V

    .line 125
    const-string v1, "layoutInDisplayCutoutMode"

    const/4 v3, 0x3

    invoke-virtual {p0, v0, v1, v3}, Lme/ki5k/imsui/Badge;->setField(Landroid/view/WindowManager$LayoutParams;Ljava/lang/String;I)V

    .line 126
    const-string v1, "VoLTE badge"

    invoke-virtual {v0, v1}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    .line 127
    iget-object v1, p0, Lme/ki5k/imsui/Badge;->badge:Landroid/widget/TextView;

    if-nez v1, :cond_4

    .line 128
    new-instance v1, Landroid/widget/TextView;

    iget-object v3, p0, Lme/ki5k/imsui/Badge;->ctx:Landroid/content/Context;

    invoke-direct {v1, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lme/ki5k/imsui/Badge;->badge:Landroid/widget/TextView;

    .line 129
    iget-object v1, p0, Lme/ki5k/imsui/Badge;->badge:Landroid/widget/TextView;

    const-string v3, "VoLTEs"

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 130
    iget-object v1, p0, Lme/ki5k/imsui/Badge;->badge:Landroid/widget/TextView;

    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 131
    iget-object v1, p0, Lme/ki5k/imsui/Badge;->badge:Landroid/widget/TextView;

    const/16 v3, 0x11

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 132
    iget-object v1, p0, Lme/ki5k/imsui/Badge;->badge:Landroid/widget/TextView;

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 133
    iget-object v1, p0, Lme/ki5k/imsui/Badge;->badge:Landroid/widget/TextView;

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 134
    iget-object v1, p0, Lme/ki5k/imsui/Badge;->badge:Landroid/widget/TextView;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v9, 0x0

    invoke-virtual {v1, v3, v4, v5, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 136
    :cond_4
    iget-object v1, p0, Lme/ki5k/imsui/Badge;->badge:Landroid/widget/TextView;

    const/4 v3, 0x0

    int-to-float v2, v2

    const v4, 0x3f5c28f6    # 0.86f

    mul-float/2addr v2, v4

    invoke-virtual {v1, v3, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 137
    iget-object v2, p0, Lme/ki5k/imsui/Badge;->badge:Landroid/widget/TextView;

    if-eqz p2, :cond_9

    sget v1, Lme/ki5k/imsui/CallReceiver;->GREEN:I

    :goto_3
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 138
    iget-object v2, p0, Lme/ki5k/imsui/Badge;->badge:Landroid/widget/TextView;

    if-eqz v8, :cond_a

    const/4 v1, 0x4

    :goto_4
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 139
    iget-boolean v1, p0, Lme/ki5k/imsui/Badge;->added:Z

    if-nez v1, :cond_b

    .line 140
    iget-object v1, p0, Lme/ki5k/imsui/Badge;->wm:Landroid/view/WindowManager;

    iget-object v2, p0, Lme/ki5k/imsui/Badge;->badge:Landroid/widget/TextView;

    invoke-interface {v1, v2, v0}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 141
    const/4 v0, 0x1

    iput-boolean v0, p0, Lme/ki5k/imsui/Badge;->added:Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_0

    .line 146
    :catch_0
    move-exception v0

    .line 147
    iput-boolean v6, p0, Lme/ki5k/imsui/Badge;->added:Z

    .line 148
    const-string v0, ""

    iput-object v0, p0, Lme/ki5k/imsui/Badge;->sig:Ljava/lang/String;

    goto/16 :goto_0

    .line 109
    :cond_5
    :try_start_1
    iget-object v3, p0, Lme/ki5k/imsui/Badge;->ctx:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const-string v4, "status_bar_height"

    const-string v5, "dimen"

    const-string v10, "android"

    invoke-virtual {v3, v4, v5, v10}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    .line 110
    if-lez v3, :cond_7

    iget-object v4, p0, Lme/ki5k/imsui/Badge;->ctx:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    move v5, v3

    .line 111
    :goto_5
    const-string v3, "ox_override"

    const/4 v4, -0x1

    invoke-interface {v9, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 112
    if-gez v3, :cond_6

    invoke-virtual {p0}, Lme/ki5k/imsui/Badge;->autoOx()I

    move-result v3

    .line 113
    :cond_6
    int-to-float v3, v3

    mul-float/2addr v3, v8

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v4

    .line 114
    sub-int v3, v5, v2

    div-int/lit8 v3, v3, 0x2

    const v5, 0x3fb33333    # 1.4f

    const-string v10, "ay_override"

    const/4 v11, 0x0

    invoke-interface {v9, v10, v11}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v9

    int-to-float v9, v9

    add-float/2addr v5, v9

    mul-float/2addr v5, v8

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    add-int/2addr v3, v5

    move v9, v3

    move v10, v4

    goto/16 :goto_1

    .line 110
    :cond_7
    const/high16 v3, 0x41c00000    # 24.0f

    mul-float/2addr v3, v8

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    move v5, v3

    goto :goto_5

    :cond_8
    move v8, v6

    .line 116
    goto/16 :goto_2

    :cond_9
    move v1, v7

    .line 137
    goto :goto_3

    :cond_a
    move v1, v6

    .line 138
    goto :goto_4

    .line 143
    :cond_b
    iget-object v1, p0, Lme/ki5k/imsui/Badge;->wm:Landroid/view/WindowManager;

    iget-object v2, p0, Lme/ki5k/imsui/Badge;->badge:Landroid/widget/TextView;

    invoke-interface {v1, v2, v0}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_0
.end method
