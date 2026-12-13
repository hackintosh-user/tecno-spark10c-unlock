.class public Lme/ki5k/imsui/InCallActivity;
.super Landroid/app/Activity;
.source "InCallActivity.java"


# static fields
.field static final RED:I


# instance fields
.field avatar:Landroid/widget/ImageView;

.field badge:Landroid/widget/ImageView;

.field col:Landroid/widget/LinearLayout;

.field controls:Landroid/widget/LinearLayout;

.field final endRx:Landroid/content/BroadcastReceiver;

.field final h:Landroid/os/Handler;

.field hold:J

.field info:Lme/ki5k/imsui/Contacts$Info;

.field mode:Ljava/lang/String;

.field name:Landroid/widget/TextView;

.field number:Ljava/lang/String;

.field final poll:Ljava/lang/Runnable;

.field pulses:[Landroid/animation/ObjectAnimator;

.field ring1:Landroid/view/View;

.field ring2:Landroid/view/View;

.field ringtone:Landroid/media/Ringtone;

.field root:Landroid/widget/FrameLayout;

.field state:Landroid/widget/TextView;

.field sub:Landroid/widget/TextView;

.field test:Z

.field timer:Landroid/widget/TextView;

.field vib:Landroid/os/Vibrator;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .prologue
    .line 20
    const/16 v0, 0xe5

    const/16 v1, 0x48

    const/16 v2, 0x4d

    invoke-static {v0, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lme/ki5k/imsui/InCallActivity;->RED:I

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .prologue
    .line 19
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 21
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lme/ki5k/imsui/InCallActivity;->h:Landroid/os/Handler;

    .line 22
    const-string v0, ""

    iput-object v0, p0, Lme/ki5k/imsui/InCallActivity;->number:Ljava/lang/String;

    const-string v0, "ring"

    iput-object v0, p0, Lme/ki5k/imsui/InCallActivity;->mode:Ljava/lang/String;

    .line 31
    const/4 v0, 0x0

    new-array v0, v0, [Landroid/animation/ObjectAnimator;

    iput-object v0, p0, Lme/ki5k/imsui/InCallActivity;->pulses:[Landroid/animation/ObjectAnimator;

    .line 35
    new-instance v0, Lme/ki5k/imsui/InCallActivity$1;

    invoke-direct {v0, p0}, Lme/ki5k/imsui/InCallActivity$1;-><init>(Lme/ki5k/imsui/InCallActivity;)V

    iput-object v0, p0, Lme/ki5k/imsui/InCallActivity;->endRx:Landroid/content/BroadcastReceiver;

    .line 38
    new-instance v0, Lme/ki5k/imsui/InCallActivity$2;

    invoke-direct {v0, p0}, Lme/ki5k/imsui/InCallActivity$2;-><init>(Lme/ki5k/imsui/InCallActivity;)V

    iput-object v0, p0, Lme/ki5k/imsui/InCallActivity;->poll:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method answer()V
    .locals 4

    .prologue
    .line 62
    invoke-virtual {p0}, Lme/ki5k/imsui/InCallActivity;->stopRing()V

    .line 63
    const-string v0, "answer"

    invoke-static {p0, v0}, Lme/ki5k/imsui/Root;->command(Landroid/content/Context;Ljava/lang/String;)V

    .line 64
    const-class v0, Landroid/app/NotificationManager;

    invoke-virtual {p0, v0}, Lme/ki5k/imsui/InCallActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    const/16 v1, 0x1092

    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->cancel(I)V

    .line 65
    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->number:Ljava/lang/String;

    invoke-static {p0, v0}, Lme/ki5k/imsui/CallState;->active(Landroid/content/Context;Ljava/lang/String;)V

    .line 66
    const-string v0, "active"

    iput-object v0, p0, Lme/ki5k/imsui/InCallActivity;->mode:Ljava/lang/String;

    .line 67
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x9c4

    add-long/2addr v0, v2

    iput-wide v0, p0, Lme/ki5k/imsui/InCallActivity;->hold:J

    .line 68
    invoke-virtual {p0}, Lme/ki5k/imsui/InCallActivity;->render()V

    .line 69
    return-void
.end method

.method build()V
    .locals 11

    .prologue
    const/4 v10, -0x2

    const/high16 v9, 0x43300000    # 176.0f

    const/4 v8, -0x1

    const/16 v7, 0xff

    const/4 v6, 0x0

    .line 146
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lme/ki5k/imsui/InCallActivity;->root:Landroid/widget/FrameLayout;

    .line 147
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lme/ki5k/imsui/InCallActivity;->col:Landroid/widget/LinearLayout;

    .line 148
    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->col:Landroid/widget/LinearLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 149
    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->col:Landroid/widget/LinearLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 151
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 152
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 153
    new-instance v1, Landroid/widget/ImageView;

    invoke-direct {v1, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lme/ki5k/imsui/InCallActivity;->badge:Landroid/widget/ImageView;

    .line 154
    iget-object v1, p0, Lme/ki5k/imsui/InCallActivity;->badge:Landroid/widget/ImageView;

    const v2, 0x7f020009

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 155
    iget-object v1, p0, Lme/ki5k/imsui/InCallActivity;->badge:Landroid/widget/ImageView;

    const/16 v2, 0xe6

    invoke-static {v2, v7, v7, v7}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v1, v2, v3}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 156
    iget-object v1, p0, Lme/ki5k/imsui/InCallActivity;->badge:Landroid/widget/ImageView;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x41600000    # 14.0f

    invoke-virtual {p0, v3}, Lme/ki5k/imsui/InCallActivity;->dp(F)I

    move-result v3

    int-to-float v3, v3

    const v4, 0x405147ae    # 3.27f

    mul-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    const/high16 v4, 0x41600000    # 14.0f

    invoke-virtual {p0, v4}, Lme/ki5k/imsui/InCallActivity;->dp(F)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 157
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lme/ki5k/imsui/InCallActivity;->state:Landroid/widget/TextView;

    .line 158
    iget-object v1, p0, Lme/ki5k/imsui/InCallActivity;->state:Landroid/widget/TextView;

    const/16 v2, 0xc8

    invoke-static {v2, v7, v7, v7}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v1, p0, Lme/ki5k/imsui/InCallActivity;->state:Landroid/widget/TextView;

    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 159
    iget-object v1, p0, Lme/ki5k/imsui/InCallActivity;->state:Landroid/widget/TextView;

    const/high16 v2, 0x41200000    # 10.0f

    invoke-virtual {p0, v2}, Lme/ki5k/imsui/InCallActivity;->dp(F)I

    move-result v2

    invoke-virtual {v1, v2, v6, v6, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 160
    iget-object v1, p0, Lme/ki5k/imsui/InCallActivity;->state:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 161
    iget-object v1, p0, Lme/ki5k/imsui/InCallActivity;->col:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 162
    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->col:Landroid/widget/LinearLayout;

    new-instance v1, Landroid/widget/Space;

    invoke-direct {v1, p0}, Landroid/widget/Space;-><init>(Landroid/content/Context;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, 0x1

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v2, v3, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 164
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 165
    invoke-virtual {p0}, Lme/ki5k/imsui/InCallActivity;->ringView()Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lme/ki5k/imsui/InCallActivity;->ring1:Landroid/view/View;

    invoke-virtual {p0}, Lme/ki5k/imsui/InCallActivity;->ringView()Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lme/ki5k/imsui/InCallActivity;->ring2:Landroid/view/View;

    .line 166
    iget-object v1, p0, Lme/ki5k/imsui/InCallActivity;->ring1:Landroid/view/View;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {p0, v9}, Lme/ki5k/imsui/InCallActivity;->dp(F)I

    move-result v3

    invoke-virtual {p0, v9}, Lme/ki5k/imsui/InCallActivity;->dp(F)I

    move-result v4

    const/16 v5, 0x11

    invoke-direct {v2, v3, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 167
    iget-object v1, p0, Lme/ki5k/imsui/InCallActivity;->ring2:Landroid/view/View;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {p0, v9}, Lme/ki5k/imsui/InCallActivity;->dp(F)I

    move-result v3

    invoke-virtual {p0, v9}, Lme/ki5k/imsui/InCallActivity;->dp(F)I

    move-result v4

    const/16 v5, 0x11

    invoke-direct {v2, v3, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 168
    new-instance v1, Landroid/widget/ImageView;

    invoke-direct {v1, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lme/ki5k/imsui/InCallActivity;->avatar:Landroid/widget/ImageView;

    .line 169
    iget-object v1, p0, Lme/ki5k/imsui/InCallActivity;->avatar:Landroid/widget/ImageView;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {p0, v9}, Lme/ki5k/imsui/InCallActivity;->dp(F)I

    move-result v3

    invoke-virtual {p0, v9}, Lme/ki5k/imsui/InCallActivity;->dp(F)I

    move-result v4

    const/16 v5, 0x11

    invoke-direct {v2, v3, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 170
    iget-object v1, p0, Lme/ki5k/imsui/InCallActivity;->col:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x438c0000    # 280.0f

    invoke-virtual {p0, v3}, Lme/ki5k/imsui/InCallActivity;->dp(F)I

    move-result v3

    const/high16 v4, 0x438c0000    # 280.0f

    invoke-virtual {p0, v4}, Lme/ki5k/imsui/InCallActivity;->dp(F)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 172
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lme/ki5k/imsui/InCallActivity;->name:Landroid/widget/TextView;

    .line 173
    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->name:Landroid/widget/TextView;

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->name:Landroid/widget/TextView;

    const/high16 v1, 0x42000000    # 32.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->name:Landroid/widget/TextView;

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 174
    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->name:Landroid/widget/TextView;

    const-string v1, "sans-serif-medium"

    invoke-static {v1, v6}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 175
    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->name:Landroid/widget/TextView;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMaxLines(I)V

    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->name:Landroid/widget/TextView;

    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 176
    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->col:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lme/ki5k/imsui/InCallActivity;->name:Landroid/widget/TextView;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v8, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 177
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lme/ki5k/imsui/InCallActivity;->sub:Landroid/widget/TextView;

    .line 178
    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->sub:Landroid/widget/TextView;

    const/16 v1, 0xaa

    invoke-static {v1, v7, v7, v7}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->sub:Landroid/widget/TextView;

    const/high16 v1, 0x41880000    # 17.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->sub:Landroid/widget/TextView;

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 179
    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->sub:Landroid/widget/TextView;

    const/high16 v1, 0x40c00000    # 6.0f

    invoke-virtual {p0, v1}, Lme/ki5k/imsui/InCallActivity;->dp(F)I

    move-result v1

    invoke-virtual {v0, v6, v1, v6, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 180
    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->col:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lme/ki5k/imsui/InCallActivity;->sub:Landroid/widget/TextView;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v8, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 181
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lme/ki5k/imsui/InCallActivity;->timer:Landroid/widget/TextView;

    .line 182
    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->timer:Landroid/widget/TextView;

    sget v1, Lme/ki5k/imsui/CallReceiver;->GREEN:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->timer:Landroid/widget/TextView;

    const/high16 v1, 0x41b00000    # 22.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->timer:Landroid/widget/TextView;

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 183
    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->timer:Landroid/widget/TextView;

    const-string v1, "tnum"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setFontFeatureSettings(Ljava/lang/String;)V

    .line 184
    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->timer:Landroid/widget/TextView;

    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {p0, v1}, Lme/ki5k/imsui/InCallActivity;->dp(F)I

    move-result v1

    invoke-virtual {v0, v6, v1, v6, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 185
    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->col:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lme/ki5k/imsui/InCallActivity;->timer:Landroid/widget/TextView;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v8, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 187
    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->col:Landroid/widget/LinearLayout;

    new-instance v1, Landroid/widget/Space;

    invoke-direct {v1, p0}, Landroid/widget/Space;-><init>(Landroid/content/Context;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, 0x1

    const v4, 0x3fa66666    # 1.3f

    invoke-direct {v2, v3, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 188
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lme/ki5k/imsui/InCallActivity;->controls:Landroid/widget/LinearLayout;

    .line 189
    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->controls:Landroid/widget/LinearLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 190
    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->controls:Landroid/widget/LinearLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 191
    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->col:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lme/ki5k/imsui/InCallActivity;->controls:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v8, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 193
    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->root:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lme/ki5k/imsui/InCallActivity;->col:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v8, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 194
    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->root:Landroid/widget/FrameLayout;

    new-instance v1, Lme/ki5k/imsui/InCallActivity$4;

    invoke-direct {v1, p0}, Lme/ki5k/imsui/InCallActivity$4;-><init>(Lme/ki5k/imsui/InCallActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 200
    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {p0, v0}, Lme/ki5k/imsui/InCallActivity;->setContentView(Landroid/view/View;)V

    .line 201
    return-void
.end method

.method circleButton(IIIILjava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;
    .locals 8

    .prologue
    const/16 v7, 0xff

    const/4 v3, 0x1

    const/4 v6, 0x0

    .line 125
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 126
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 127
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 128
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 129
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    invoke-virtual {v2, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 130
    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 131
    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 132
    invoke-virtual {v2, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v2, p3, v3}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 133
    int-to-float v3, p4

    const v4, 0x3e8f5c29    # 0.28f

    mul-float/2addr v3, v4

    invoke-virtual {p0, v3}, Lme/ki5k/imsui/InCallActivity;->dp(F)I

    move-result v3

    .line 134
    invoke-virtual {v2, v3, v3, v3, v3}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 135
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    int-to-float v4, p4

    invoke-virtual {p0, v4}, Lme/ki5k/imsui/InCallActivity;->dp(F)I

    move-result v4

    int-to-float v5, p4

    invoke-virtual {p0, v5}, Lme/ki5k/imsui/InCallActivity;->dp(F)I

    move-result v5

    invoke-direct {v3, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 136
    invoke-virtual {v1, p6}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 137
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    int-to-float v3, p4

    invoke-virtual {p0, v3}, Lme/ki5k/imsui/InCallActivity;->dp(F)I

    move-result v3

    int-to-float v4, p4

    invoke-virtual {p0, v4}, Lme/ki5k/imsui/InCallActivity;->dp(F)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 138
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 139
    invoke-virtual {v1, p5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v2, 0xc8

    invoke-static {v2, v7, v7, v7}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v2, 0x41500000    # 13.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 140
    const/high16 v2, 0x41200000    # 10.0f

    invoke-virtual {p0, v2}, Lme/ki5k/imsui/InCallActivity;->dp(F)I

    move-result v2

    invoke-virtual {v1, v6, v2, v6, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 141
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 142
    return-object v0
.end method

.method decline()V
    .locals 2

    .prologue
    .line 72
    invoke-virtual {p0}, Lme/ki5k/imsui/InCallActivity;->stopRing()V

    .line 73
    const-string v0, "reject"

    invoke-static {p0, v0}, Lme/ki5k/imsui/Root;->command(Landroid/content/Context;Ljava/lang/String;)V

    .line 74
    const-class v0, Landroid/app/NotificationManager;

    invoke-virtual {p0, v0}, Lme/ki5k/imsui/InCallActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    const/16 v1, 0x1092

    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->cancel(I)V

    .line 75
    invoke-static {p0}, Lme/ki5k/imsui/CallState;->idle(Landroid/content/Context;)V

    .line 76
    invoke-virtual {p0}, Lme/ki5k/imsui/InCallActivity;->finish()V

    .line 77
    return-void
.end method

.method dp(F)I
    .locals 1

    .prologue
    .line 40
    invoke-virtual {p0}, Lme/ki5k/imsui/InCallActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method hangup()V
    .locals 1

    .prologue
    .line 80
    const-string v0, "hangup"

    invoke-static {p0, v0}, Lme/ki5k/imsui/Root;->command(Landroid/content/Context;Ljava/lang/String;)V

    .line 81
    invoke-static {p0}, Lme/ki5k/imsui/CallState;->idle(Landroid/content/Context;)V

    .line 82
    invoke-virtual {p0}, Lme/ki5k/imsui/InCallActivity;->finish()V

    .line 83
    return-void
.end method

.method loadContact()V
    .locals 2

    .prologue
    .line 116
    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->number:Ljava/lang/String;

    .line 117
    new-instance v1, Lme/ki5k/imsui/InCallActivity$3;

    invoke-direct {v1, p0, v0}, Lme/ki5k/imsui/InCallActivity$3;-><init>(Lme/ki5k/imsui/InCallActivity;Ljava/lang/String;)V

    .line 120
    invoke-virtual {v1}, Lme/ki5k/imsui/InCallActivity$3;->start()V

    .line 121
    return-void
.end method

.method public onBackPressed()V
    .locals 2

    .prologue
    .line 317
    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->mode:Ljava/lang/String;

    const-string v1, "active"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lme/ki5k/imsui/InCallActivity;->moveTaskToBack(Z)Z

    .line 318
    :cond_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .prologue
    const/4 v0, 0x1

    const/4 v2, 0x0

    .line 281
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 282
    invoke-virtual {p0, v0}, Lme/ki5k/imsui/InCallActivity;->setShowWhenLocked(Z)V

    .line 283
    invoke-virtual {p0, v0}, Lme/ki5k/imsui/InCallActivity;->setTurnScreenOn(Z)V

    .line 284
    invoke-virtual {p0}, Lme/ki5k/imsui/InCallActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x80

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 285
    invoke-virtual {p0}, Lme/ki5k/imsui/InCallActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 286
    invoke-virtual {p0}, Lme/ki5k/imsui/InCallActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 287
    invoke-virtual {p0}, Lme/ki5k/imsui/InCallActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/Window;->setDecorFitsSystemWindows(Z)V

    .line 288
    invoke-virtual {p0}, Lme/ki5k/imsui/InCallActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "test"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lme/ki5k/imsui/InCallActivity;->test:Z

    .line 289
    invoke-virtual {p0}, Lme/ki5k/imsui/InCallActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "number"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lme/ki5k/imsui/InCallActivity;->number:Ljava/lang/String;

    .line 290
    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->number:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, ""

    iput-object v0, p0, Lme/ki5k/imsui/InCallActivity;->number:Ljava/lang/String;

    .line 291
    :cond_0
    invoke-static {p0}, Lme/ki5k/imsui/Root;->daemonState(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v0

    .line 292
    if-eqz v0, :cond_1

    aget-object v1, v0, v2

    const-string v2, "active"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v0, "active"

    :goto_0
    iput-object v0, p0, Lme/ki5k/imsui/InCallActivity;->mode:Ljava/lang/String;

    .line 293
    invoke-virtual {p0}, Lme/ki5k/imsui/InCallActivity;->build()V

    .line 294
    invoke-virtual {p0}, Lme/ki5k/imsui/InCallActivity;->render()V

    .line 295
    invoke-virtual {p0}, Lme/ki5k/imsui/InCallActivity;->loadContact()V

    .line 296
    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->h:Landroid/os/Handler;

    new-instance v1, Lme/ki5k/imsui/InCallActivity$10;

    invoke-direct {v1, p0}, Lme/ki5k/imsui/InCallActivity$10;-><init>(Lme/ki5k/imsui/InCallActivity;)V

    const-wide/16 v2, 0x384

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 301
    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->endRx:Landroid/content/BroadcastReceiver;

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "me.ki5k.imsui.END_UI"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x4

    invoke-virtual {p0, v0, v1, v2}, Lme/ki5k/imsui/InCallActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 302
    return-void

    .line 292
    :cond_1
    invoke-static {p0}, Lme/ki5k/imsui/CallState;->mode(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "active"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    if-nez v0, :cond_2

    const-string v0, "active"

    goto :goto_0

    :cond_2
    const-string v0, "ring"

    goto :goto_0
.end method

.method protected onDestroy()V
    .locals 2

    .prologue
    .line 322
    invoke-virtual {p0}, Lme/ki5k/imsui/InCallActivity;->stopRing()V

    .line 323
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lme/ki5k/imsui/InCallActivity;->pulse(Z)V

    .line 324
    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->h:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 325
    :try_start_0
    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->endRx:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lme/ki5k/imsui/InCallActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 326
    :goto_0
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 327
    return-void

    .line 325
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 2

    .prologue
    .line 309
    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V

    .line 310
    invoke-virtual {p0, p1}, Lme/ki5k/imsui/InCallActivity;->setIntent(Landroid/content/Intent;)V

    .line 311
    const-string v0, "number"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 312
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    iput-object v0, p0, Lme/ki5k/imsui/InCallActivity;->number:Ljava/lang/String;

    invoke-virtual {p0}, Lme/ki5k/imsui/InCallActivity;->loadContact()V

    .line 313
    :cond_0
    return-void
.end method

.method protected onPause()V
    .locals 2

    .prologue
    .line 305
    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->h:Landroid/os/Handler;

    iget-object v1, p0, Lme/ki5k/imsui/InCallActivity;->poll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    return-void
.end method

.method protected onResume()V
    .locals 2

    .prologue
    .line 304
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->h:Landroid/os/Handler;

    iget-object v1, p0, Lme/ki5k/imsui/InCallActivity;->poll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method paintIdentity()V
    .locals 8

    .prologue
    const/4 v5, 0x3

    const/4 v6, 0x2

    const/4 v7, 0x1

    const/4 v1, 0x0

    .line 231
    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->info:Lme/ki5k/imsui/Contacts$Info;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->info:Lme/ki5k/imsui/Contacts$Info;

    iget-object v0, v0, Lme/ki5k/imsui/Contacts$Info;->name:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->info:Lme/ki5k/imsui/Contacts$Info;

    iget-object v0, v0, Lme/ki5k/imsui/Contacts$Info;->name:Ljava/lang/String;

    .line 232
    :goto_0
    iget-object v2, p0, Lme/ki5k/imsui/InCallActivity;->name:Landroid/widget/TextView;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 233
    iget-object v2, p0, Lme/ki5k/imsui/InCallActivity;->sub:Landroid/widget/TextView;

    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->info:Lme/ki5k/imsui/Contacts$Info;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->info:Lme/ki5k/imsui/Contacts$Info;

    iget-object v0, v0, Lme/ki5k/imsui/Contacts$Info;->name:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->number:Ljava/lang/String;

    invoke-static {v0}, Lme/ki5k/imsui/Contacts;->pretty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_1
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 234
    iget-object v2, p0, Lme/ki5k/imsui/InCallActivity;->sub:Landroid/widget/TextView;

    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->info:Lme/ki5k/imsui/Contacts$Info;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->info:Lme/ki5k/imsui/Contacts$Info;

    iget-object v0, v0, Lme/ki5k/imsui/Contacts$Info;->name:Ljava/lang/String;

    if-eqz v0, :cond_2

    move v0, v1

    :goto_2
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 235
    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->avatar:Landroid/widget/ImageView;

    iget-object v2, p0, Lme/ki5k/imsui/InCallActivity;->info:Lme/ki5k/imsui/Contacts$Info;

    iget-object v3, p0, Lme/ki5k/imsui/InCallActivity;->number:Ljava/lang/String;

    const/high16 v4, 0x43300000    # 176.0f

    invoke-virtual {p0, v4}, Lme/ki5k/imsui/InCallActivity;->dp(F)I

    move-result v4

    invoke-static {p0, v2, v3, v4}, Lme/ki5k/imsui/Contacts;->avatar(Landroid/content/Context;Lme/ki5k/imsui/Contacts$Info;Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 236
    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->info:Lme/ki5k/imsui/Contacts$Info;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->info:Lme/ki5k/imsui/Contacts$Info;

    iget-object v0, v0, Lme/ki5k/imsui/Contacts$Info;->name:Ljava/lang/String;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->info:Lme/ki5k/imsui/Contacts$Info;

    iget-object v0, v0, Lme/ki5k/imsui/Contacts$Info;->name:Ljava/lang/String;

    .line 237
    :goto_3
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    rem-int/lit16 v0, v0, 0x168

    int-to-float v0, v0

    .line 238
    new-array v2, v5, [F

    aput v0, v2, v1

    const v3, 0x3f0ccccd    # 0.55f

    aput v3, v2, v7

    const v3, 0x3ea3d70a    # 0.32f

    aput v3, v2, v6

    invoke-static {v2}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v2

    .line 239
    new-array v3, v5, [F

    aput v0, v3, v1

    const v0, 0x3f333333    # 0.7f

    aput v0, v3, v7

    const v0, 0x3d75c28f    # 0.06f

    aput v0, v3, v6

    invoke-static {v3}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v0

    .line 240
    iget-object v3, p0, Lme/ki5k/imsui/InCallActivity;->root:Landroid/widget/FrameLayout;

    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    sget-object v5, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    new-array v6, v6, [I

    aput v2, v6, v1

    aput v0, v6, v7

    invoke-direct {v4, v5, v6}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 241
    return-void

    .line 231
    :cond_0
    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->number:Ljava/lang/String;

    invoke-static {v0}, Lme/ki5k/imsui/Contacts;->pretty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_0

    .line 233
    :cond_1
    const-string v0, ""

    goto :goto_1

    .line 234
    :cond_2
    const/16 v0, 0x8

    goto :goto_2

    .line 236
    :cond_3
    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->number:Ljava/lang/String;

    goto :goto_3
.end method

.method pulse(Z)V
    .locals 12

    .prologue
    .line 212
    iget-object v1, p0, Lme/ki5k/imsui/InCallActivity;->pulses:[Landroid/animation/ObjectAnimator;

    array-length v2, v1

    const/4 v0, 0x0

    :goto_0
    if-ge v0, v2, :cond_0

    aget-object v3, v1, v0

    invoke-virtual {v3}, Landroid/animation/ObjectAnimator;->cancel()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 213
    :cond_0
    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->ring1:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->ring2:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 214
    if-nez p1, :cond_1

    const/4 v0, 0x0

    new-array v0, v0, [Landroid/animation/ObjectAnimator;

    iput-object v0, p0, Lme/ki5k/imsui/InCallActivity;->pulses:[Landroid/animation/ObjectAnimator;

    .line 228
    :goto_1
    return-void

    .line 215
    :cond_1
    const/4 v0, 0x2

    new-array v2, v0, [Landroid/view/View;

    const/4 v0, 0x0

    iget-object v1, p0, Lme/ki5k/imsui/InCallActivity;->ring1:Landroid/view/View;

    aput-object v1, v2, v0

    const/4 v0, 0x1

    iget-object v1, p0, Lme/ki5k/imsui/InCallActivity;->ring2:Landroid/view/View;

    aput-object v1, v2, v0

    .line 216
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 217
    const/4 v0, 0x0

    move v1, v0

    :goto_2
    const/4 v0, 0x2

    if-ge v1, v0, :cond_3

    .line 218
    const/4 v0, 0x3

    new-array v4, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    const-string v5, "scaleX"

    aput-object v5, v4, v0

    const/4 v0, 0x1

    const-string v5, "scaleY"

    aput-object v5, v4, v0

    const/4 v0, 0x2

    const-string v5, "alpha"

    aput-object v5, v4, v0

    .line 219
    const/4 v0, 0x3

    new-array v5, v0, [[F

    const/4 v0, 0x0

    const/4 v6, 0x2

    new-array v6, v6, [F

    fill-array-data v6, :array_0

    aput-object v6, v5, v0

    const/4 v0, 0x1

    const/4 v6, 0x2

    new-array v6, v6, [F

    fill-array-data v6, :array_1

    aput-object v6, v5, v0

    const/4 v0, 0x2

    const/4 v6, 0x2

    new-array v6, v6, [F

    fill-array-data v6, :array_2

    aput-object v6, v5, v0

    .line 220
    const/4 v0, 0x0

    :goto_3
    const/4 v6, 0x3

    if-ge v0, v6, :cond_2

    .line 221
    aget-object v6, v2, v1

    aget-object v7, v4, v0

    aget-object v8, v5, v0

    invoke-static {v6, v7, v8}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v6

    .line 222
    const-wide/16 v8, 0x708

    invoke-virtual {v6, v8, v9}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    const/4 v7, -0x1

    invoke-virtual {v6, v7}, Landroid/animation/ObjectAnimator;->setRepeatCount(I)V

    .line 223
    new-instance v7, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v7}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v6, v7}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    int-to-long v8, v1

    const-wide/16 v10, 0x384

    mul-long/2addr v8, v10

    invoke-virtual {v6, v8, v9}, Landroid/animation/ObjectAnimator;->setStartDelay(J)V

    .line 224
    invoke-virtual {v6}, Landroid/animation/ObjectAnimator;->start()V

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 220
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 217
    :cond_2
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_2

    .line 227
    :cond_3
    const/4 v0, 0x0

    new-array v0, v0, [Landroid/animation/ObjectAnimator;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/animation/ObjectAnimator;

    iput-object v0, p0, Lme/ki5k/imsui/InCallActivity;->pulses:[Landroid/animation/ObjectAnimator;

    goto/16 :goto_1

    .line 219
    nop

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x3fc66666    # 1.55f
    .end array-data

    :array_1
    .array-data 4
        0x3f800000    # 1.0f
        0x3fc66666    # 1.55f
    .end array-data

    :array_2
    .array-data 4
        0x3f333333    # 0.7f
        0x0
    .end array-data
.end method

.method render()V
    .locals 3

    .prologue
    .line 244
    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->mode:Ljava/lang/String;

    const-string v1, "ring"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 245
    iget-object v2, p0, Lme/ki5k/imsui/InCallActivity;->state:Landroid/widget/TextView;

    if-eqz v1, :cond_0

    const-string v0, "Incoming call"

    :goto_0
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 246
    iget-object v2, p0, Lme/ki5k/imsui/InCallActivity;->timer:Landroid/widget/TextView;

    if-eqz v1, :cond_1

    const/16 v0, 0x8

    :goto_1
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 247
    invoke-virtual {p0, v1}, Lme/ki5k/imsui/InCallActivity;->pulse(Z)V

    .line 248
    invoke-virtual {p0}, Lme/ki5k/imsui/InCallActivity;->paintIdentity()V

    .line 249
    invoke-virtual {p0}, Lme/ki5k/imsui/InCallActivity;->renderControls()V

    .line 250
    return-void

    .line 245
    :cond_0
    const-string v0, "On call"

    goto :goto_0

    .line 246
    :cond_1
    const/4 v0, 0x0

    goto :goto_1
.end method

.method renderControls()V
    .locals 10

    .prologue
    .line 253
    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->controls:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 254
    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->mode:Ljava/lang/String;

    const-string v1, "ring"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 255
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 256
    const/16 v0, 0x11

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 257
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, 0x0

    const/4 v1, -0x2

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v8, v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 258
    const v1, 0x7f020002

    sget v2, Lme/ki5k/imsui/InCallActivity;->RED:I

    const/4 v3, -0x1

    const/16 v4, 0x4c

    const-string v5, "Decline"

    new-instance v6, Lme/ki5k/imsui/InCallActivity$5;

    invoke-direct {v6, p0}, Lme/ki5k/imsui/InCallActivity$5;-><init>(Lme/ki5k/imsui/InCallActivity;)V

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Lme/ki5k/imsui/InCallActivity;->circleButton(IIIILjava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v7, v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 259
    const/high16 v1, 0x7f020000

    sget v2, Lme/ki5k/imsui/CallReceiver;->GREEN:I

    const/4 v3, -0x1

    const/16 v4, 0x4c

    const-string v5, "Answer"

    new-instance v6, Lme/ki5k/imsui/InCallActivity$6;

    invoke-direct {v6, p0}, Lme/ki5k/imsui/InCallActivity$6;-><init>(Lme/ki5k/imsui/InCallActivity;)V

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Lme/ki5k/imsui/InCallActivity;->circleButton(IIIILjava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v7, v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 260
    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->controls:Landroid/widget/LinearLayout;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 277
    :goto_0
    return-void

    .line 262
    :cond_0
    const-string v0, "mute"

    invoke-static {p0, v0}, Lme/ki5k/imsui/CallState;->flag(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    const-string v1, "speaker"

    invoke-static {p0, v1}, Lme/ki5k/imsui/CallState;->flag(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v7

    .line 263
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 264
    const/16 v1, 0x11

    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 265
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, 0x0

    const/4 v2, -0x2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v9, v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 266
    if-eqz v0, :cond_1

    const v1, 0x7f020006

    :goto_1
    if-eqz v0, :cond_2

    const/4 v2, -0x1

    .line 267
    :goto_2
    if-eqz v0, :cond_3

    const/high16 v3, -0x1000000

    :goto_3
    const/16 v4, 0x40

    const-string v5, "Mute"

    new-instance v6, Lme/ki5k/imsui/InCallActivity$7;

    invoke-direct {v6, p0}, Lme/ki5k/imsui/InCallActivity$7;-><init>(Lme/ki5k/imsui/InCallActivity;)V

    move-object v0, p0

    .line 266
    invoke-virtual/range {v0 .. v6}, Lme/ki5k/imsui/InCallActivity;->circleButton(IIIILjava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v8, v0, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 268
    const v1, 0x7f020008

    if-eqz v7, :cond_4

    const/4 v2, -0x1

    .line 269
    :goto_4
    if-eqz v7, :cond_5

    const/high16 v3, -0x1000000

    :goto_5
    const/16 v4, 0x40

    const-string v5, "Speaker"

    new-instance v6, Lme/ki5k/imsui/InCallActivity$8;

    invoke-direct {v6, p0}, Lme/ki5k/imsui/InCallActivity$8;-><init>(Lme/ki5k/imsui/InCallActivity;)V

    move-object v0, p0

    .line 268
    invoke-virtual/range {v0 .. v6}, Lme/ki5k/imsui/InCallActivity;->circleButton(IIIILjava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v8, v0, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 270
    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->controls:Landroid/widget/LinearLayout;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 271
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 272
    const/16 v0, 0x11

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 273
    const/4 v0, 0x0

    const/high16 v1, 0x42100000    # 36.0f

    invoke-virtual {p0, v1}, Lme/ki5k/imsui/InCallActivity;->dp(F)I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {v7, v0, v1, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 274
    const v1, 0x7f020002

    sget v2, Lme/ki5k/imsui/InCallActivity;->RED:I

    const/4 v3, -0x1

    const/16 v4, 0x4c

    const-string v5, "End call"

    new-instance v6, Lme/ki5k/imsui/InCallActivity$9;

    invoke-direct {v6, p0}, Lme/ki5k/imsui/InCallActivity$9;-><init>(Lme/ki5k/imsui/InCallActivity;)V

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Lme/ki5k/imsui/InCallActivity;->circleButton(IIIILjava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 275
    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->controls:Landroid/widget/LinearLayout;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_0

    .line 266
    :cond_1
    const v1, 0x7f020005

    goto :goto_1

    :cond_2
    const/16 v2, 0x32

    const/16 v3, 0xff

    const/16 v4, 0xff

    const/16 v5, 0xff

    invoke-static {v2, v3, v4, v5}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    goto/16 :goto_2

    .line 267
    :cond_3
    const/4 v3, -0x1

    goto/16 :goto_3

    .line 268
    :cond_4
    const/16 v0, 0x32

    const/16 v2, 0xff

    const/16 v3, 0xff

    const/16 v4, 0xff

    invoke-static {v0, v2, v3, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    goto :goto_4

    .line 269
    :cond_5
    const/4 v3, -0x1

    goto :goto_5
.end method

.method ringView()Landroid/view/View;
    .locals 5

    .prologue
    const/16 v4, 0xff

    .line 204
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 205
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 206
    const/high16 v2, 0x40000000    # 2.0f

    invoke-virtual {p0, v2}, Lme/ki5k/imsui/InCallActivity;->dp(F)I

    move-result v2

    const/16 v3, 0x96

    invoke-static {v3, v4, v4, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 207
    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 208
    return-object v0
.end method

.method startRing()V
    .locals 3

    .prologue
    .line 45
    const/4 v0, 0x1

    :try_start_0
    invoke-static {v0}, Landroid/media/RingtoneManager;->getDefaultUri(I)Landroid/net/Uri;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/media/RingtoneManager;->getRingtone(Landroid/content/Context;Landroid/net/Uri;)Landroid/media/Ringtone;

    move-result-object v0

    iput-object v0, p0, Lme/ki5k/imsui/InCallActivity;->ringtone:Landroid/media/Ringtone;

    .line 46
    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->ringtone:Landroid/media/Ringtone;

    new-instance v1, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v1}, Landroid/media/AudioAttributes$Builder;-><init>()V

    const/4 v2, 0x6

    invoke-virtual {v1, v2}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v1

    const/4 v2, 0x0

    .line 47
    invoke-virtual {v1, v2}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v1

    .line 46
    invoke-virtual {v0, v1}, Landroid/media/Ringtone;->setAudioAttributes(Landroid/media/AudioAttributes;)V

    .line 48
    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->ringtone:Landroid/media/Ringtone;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/media/Ringtone;->setLooping(Z)V

    .line 49
    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->ringtone:Landroid/media/Ringtone;

    invoke-virtual {v0}, Landroid/media/Ringtone;->play()V

    .line 50
    const-class v0, Landroid/os/Vibrator;

    invoke-virtual {p0, v0}, Lme/ki5k/imsui/InCallActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Vibrator;

    iput-object v0, p0, Lme/ki5k/imsui/InCallActivity;->vib:Landroid/os/Vibrator;

    .line 51
    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->vib:Landroid/os/Vibrator;

    const/4 v1, 0x4

    new-array v1, v1, [J

    fill-array-data v1, :array_0

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroid/os/VibrationEffect;->createWaveform([JI)Landroid/os/VibrationEffect;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Vibrator;->vibrate(Landroid/os/VibrationEffect;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 53
    :goto_0
    return-void

    .line 52
    :catch_0
    move-exception v0

    goto :goto_0

    .line 51
    nop

    :array_0
    .array-data 8
        0x0
        0x320
        0x320
        0x320
    .end array-data
.end method

.method stopRing()V
    .locals 1

    .prologue
    .line 56
    :try_start_0
    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->ringtone:Landroid/media/Ringtone;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->ringtone:Landroid/media/Ringtone;

    invoke-virtual {v0}, Landroid/media/Ringtone;->stop()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    .line 57
    :cond_0
    :goto_0
    :try_start_1
    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->vib:Landroid/os/Vibrator;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->vib:Landroid/os/Vibrator;

    invoke-virtual {v0}, Landroid/os/Vibrator;->cancel()V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    .line 58
    :cond_1
    :goto_1
    return-void

    .line 57
    :catch_0
    move-exception v0

    goto :goto_1

    .line 56
    :catch_1
    move-exception v0

    goto :goto_0
.end method

.method sync()V
    .locals 13

    .prologue
    const/4 v12, 0x2

    const-wide/16 v2, 0x0

    const/4 v11, 0x1

    const/4 v10, 0x0

    const-wide/16 v8, 0x3c

    .line 94
    invoke-static {p0}, Lme/ki5k/imsui/Root;->daemonState(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v0

    .line 96
    iget-boolean v1, p0, Lme/ki5k/imsui/InCallActivity;->test:Z

    if-eqz v1, :cond_3

    iget-object v1, p0, Lme/ki5k/imsui/InCallActivity;->mode:Ljava/lang/String;

    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->number:Ljava/lang/String;

    .line 99
    :goto_0
    const-string v4, "idle"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    const-string v4, "down"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 100
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    iget-wide v6, p0, Lme/ki5k/imsui/InCallActivity;->hold:J

    cmp-long v1, v4, v6

    if-gtz v1, :cond_1

    iget-object v1, p0, Lme/ki5k/imsui/InCallActivity;->mode:Ljava/lang/String;

    const-string v4, "active"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    :cond_1
    invoke-virtual {p0}, Lme/ki5k/imsui/InCallActivity;->stopRing()V

    invoke-virtual {p0}, Lme/ki5k/imsui/InCallActivity;->finish()V

    .line 113
    :cond_2
    :goto_1
    return-void

    .line 97
    :cond_3
    if-eqz v0, :cond_4

    aget-object v1, v0, v10

    aget-object v0, v0, v11

    goto :goto_0

    .line 98
    :cond_4
    invoke-static {p0}, Lme/ki5k/imsui/CallState;->mode(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0}, Lme/ki5k/imsui/CallState;->number(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 101
    :cond_5
    iget-object v4, p0, Lme/ki5k/imsui/InCallActivity;->mode:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_7

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    iget-wide v6, p0, Lme/ki5k/imsui/InCallActivity;->hold:J

    cmp-long v4, v4, v6

    if-lez v4, :cond_7

    .line 102
    iput-object v1, p0, Lme/ki5k/imsui/InCallActivity;->mode:Ljava/lang/String;

    .line 103
    const-string v4, "active"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-static {p0, v0}, Lme/ki5k/imsui/CallState;->active(Landroid/content/Context;Ljava/lang/String;)V

    .line 104
    :cond_6
    invoke-virtual {p0}, Lme/ki5k/imsui/InCallActivity;->render()V

    .line 106
    :cond_7
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_8

    iget-object v1, p0, Lme/ki5k/imsui/InCallActivity;->number:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    iput-object v0, p0, Lme/ki5k/imsui/InCallActivity;->number:Ljava/lang/String;

    invoke-virtual {p0}, Lme/ki5k/imsui/InCallActivity;->loadContact()V

    .line 107
    :cond_8
    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity;->mode:Ljava/lang/String;

    const-string v1, "active"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 108
    invoke-static {p0}, Lme/ki5k/imsui/CallState;->start(Landroid/content/Context;)J

    move-result-wide v0

    .line 109
    cmp-long v4, v0, v2

    if-lez v4, :cond_9

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long v0, v4, v0

    const-wide/16 v4, 0x3e8

    div-long/2addr v0, v4

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    .line 110
    :goto_2
    iget-object v2, p0, Lme/ki5k/imsui/InCallActivity;->timer:Landroid/widget/TextView;

    const-wide/16 v4, 0xe10

    cmp-long v3, v0, v4

    if-ltz v3, :cond_a

    const-string v3, "%d:%02d:%02d"

    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/Object;

    const-wide/16 v6, 0xe10

    div-long v6, v0, v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    aput-object v5, v4, v10

    div-long v6, v0, v8

    rem-long/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    aput-object v5, v4, v11

    rem-long/2addr v0, v8

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    aput-object v0, v4, v12

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    :goto_3
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_1

    :cond_9
    move-wide v0, v2

    .line 109
    goto :goto_2

    .line 111
    :cond_a
    const-string v3, "%02d:%02d"

    new-array v4, v12, [Ljava/lang/Object;

    div-long v6, v0, v8

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    aput-object v5, v4, v10

    rem-long/2addr v0, v8

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    aput-object v0, v4, v11

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_3
.end method

.method toggle(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .prologue
    .line 86
    invoke-static {p0, p1}, Lme/ki5k/imsui/CallState;->flag(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 87
    :goto_0
    invoke-static {p0, p1, v0}, Lme/ki5k/imsui/CallState;->setFlag(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 88
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-eqz v0, :cond_1

    const-string v0, "1"

    :goto_1
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lme/ki5k/imsui/Root;->command(Landroid/content/Context;Ljava/lang/String;)V

    .line 89
    invoke-virtual {p0}, Lme/ki5k/imsui/InCallActivity;->renderControls()V

    .line 90
    return-void

    .line 86
    :cond_0
    const/4 v0, 0x0

    goto :goto_0

    .line 88
    :cond_1
    const-string v0, "0"

    goto :goto_1
.end method
