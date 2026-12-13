.class public Lme/ki5k/imsui/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"


# instance fields
.field status:Landroid/widget/TextView;

.field telBtn:Landroid/widget/Button;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 14
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method btn(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;
    .locals 1

    .prologue
    .line 19
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, p3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 20
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 21
    return-object v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .prologue
    const/16 v2, 0x30

    .line 37
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 38
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 39
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 40
    const/16 v1, 0x60

    invoke-virtual {v0, v2, v1, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 41
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lme/ki5k/imsui/MainActivity;->status:Landroid/widget/TextView;

    .line 42
    iget-object v1, p0, Lme/ki5k/imsui/MainActivity;->status:Landroid/widget/TextView;

    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 43
    iget-object v1, p0, Lme/ki5k/imsui/MainActivity;->status:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 45
    const-string v1, "Phone app"

    new-instance v2, Lme/ki5k/imsui/MainActivity$1;

    invoke-direct {v2, p0}, Lme/ki5k/imsui/MainActivity$1;-><init>(Lme/ki5k/imsui/MainActivity;)V

    invoke-virtual {p0, v0, v1, v2}, Lme/ki5k/imsui/MainActivity;->btn(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v1

    iput-object v1, p0, Lme/ki5k/imsui/MainActivity;->telBtn:Landroid/widget/Button;

    invoke-static {p0}, Lme/ki5k/imsui/Badge;->enabled(Landroid/content/Context;)Z

    move-result v1

    invoke-static {v1}, Lme/ki5k/imsui/Badge;->label(Z)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lme/ki5k/imsui/MainActivity$7;

    invoke-direct {v2, p0}, Lme/ki5k/imsui/MainActivity$7;-><init>(Lme/ki5k/imsui/MainActivity;)V

    invoke-virtual {p0, v0, v1, v2}, Lme/ki5k/imsui/MainActivity;->btn(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    .line 51
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v2, "\nPermissions and tests"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v2, 0x41800000    # 16.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 52
    const-string v1, "Allow draw over apps"

    new-instance v2, Lme/ki5k/imsui/MainActivity$2;

    invoke-direct {v2, p0}, Lme/ki5k/imsui/MainActivity$2;-><init>(Lme/ki5k/imsui/MainActivity;)V

    invoke-virtual {p0, v0, v1, v2}, Lme/ki5k/imsui/MainActivity;->btn(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    .line 55
    const-string v1, "Allow contacts"

    new-instance v2, Lme/ki5k/imsui/MainActivity$3;

    invoke-direct {v2, p0}, Lme/ki5k/imsui/MainActivity$3;-><init>(Lme/ki5k/imsui/MainActivity;)V

    invoke-virtual {p0, v0, v1, v2}, Lme/ki5k/imsui/MainActivity;->btn(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    .line 58
    const-string v1, "Test call screen (through the daemon)"

    new-instance v2, Lme/ki5k/imsui/MainActivity$4;

    invoke-direct {v2, p0}, Lme/ki5k/imsui/MainActivity$4;-><init>(Lme/ki5k/imsui/MainActivity;)V

    invoke-virtual {p0, v0, v1, v2}, Lme/ki5k/imsui/MainActivity;->btn(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    .line 61
    const-string v1, "Test call screen (app only)"

    new-instance v2, Lme/ki5k/imsui/MainActivity$5;

    invoke-direct {v2, p0}, Lme/ki5k/imsui/MainActivity$5;-><init>(Lme/ki5k/imsui/MainActivity;)V

    invoke-virtual {p0, v0, v1, v2}, Lme/ki5k/imsui/MainActivity;->btn(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    .line 64
    const-string v1, "Show daemon log (last lines)"

    new-instance v2, Lme/ki5k/imsui/MainActivity$6;

    invoke-direct {v2, p0}, Lme/ki5k/imsui/MainActivity$6;-><init>(Lme/ki5k/imsui/MainActivity;)V

    invoke-virtual {p0, v0, v1, v2}, Lme/ki5k/imsui/MainActivity;->btn(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    .line 67
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 68
    invoke-virtual {p0, v1}, Lme/ki5k/imsui/MainActivity;->setContentView(Landroid/view/View;)V

    .line 69
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0

    .prologue
    .line 76
    invoke-virtual {p0}, Lme/ki5k/imsui/MainActivity;->refresh()V

    return-void
.end method

.method protected onResume()V
    .locals 3

    .prologue
    .line 72
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 73
    invoke-static {p0}, Lme/ki5k/imsui/CallState;->ui(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "tel_fallback"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 74
    invoke-static {p0}, Lme/ki5k/imsui/CallReceiver;->poke(Landroid/content/Context;)V

    invoke-virtual {p0}, Lme/ki5k/imsui/MainActivity;->refresh()V

    .line 75
    return-void
.end method

.method refresh()V
    .locals 6

    .prologue
    const/4 v5, 0x0

    .line 25
    invoke-static {p0}, Lme/ki5k/imsui/Root;->daemonState(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v1

    .line 26
    const-string v0, "?"

    :try_start_0
    invoke-virtual {p0}, Lme/ki5k/imsui/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {p0}, Lme/ki5k/imsui/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v2

    iget-object v0, v2, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 27
    :goto_0
    iget-object v2, p0, Lme/ki5k/imsui/MainActivity;->status:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "App version: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\nDaemon: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-nez v1, :cond_1

    const-string v0, "no state file yet"

    :goto_1
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nDraw over apps: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 28
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "granted"

    :goto_2
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nContacts: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 29
    const-string v0, "android.permission.READ_CONTACTS"

    invoke-virtual {p0, v0}, Lme/ki5k/imsui/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "granted"

    :goto_3
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nPhone app for incoming calls: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 30
    invoke-static {p0}, Lme/ki5k/imsui/ImsConnectionService;->enabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, "on"

    :goto_4
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nVoLTE badge: automatic position"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 27
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 32
    iget-object v0, p0, Lme/ki5k/imsui/MainActivity;->telBtn:Landroid/widget/Button;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lme/ki5k/imsui/MainActivity;->telBtn:Landroid/widget/Button;

    invoke-static {p0}, Lme/ki5k/imsui/CallState;->ui(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "tel_off"

    invoke-interface {v0, v2, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string v0, "Use the Phone app for incoming calls (now off)"

    :goto_5
    invoke-virtual {v1, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 33
    :cond_0
    return-void

    .line 27
    :cond_1
    aget-object v0, v1, v5

    goto :goto_1

    .line 28
    :cond_2
    const-string v0, "NOT granted"

    goto :goto_2

    .line 29
    :cond_3
    const-string v0, "NOT granted"

    goto :goto_3

    .line 30
    :cond_4
    const-string v0, "off"

    goto :goto_4

    .line 32
    :cond_5
    const-string v0, "Use the Phone app for incoming calls (now on, tap to turn off)"

    goto :goto_5

    .line 26
    :catch_0
    move-exception v2

    goto/16 :goto_0
.end method
