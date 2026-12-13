.class Lme/ki5k/imsui/MainActivity$3;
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
    .line 55
    iput-object p1, p0, Lme/ki5k/imsui/MainActivity$3;->this$0:Lme/ki5k/imsui/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    .prologue
    const/4 v4, 0x1

    .line 56
    iget-object v0, p0, Lme/ki5k/imsui/MainActivity$3;->this$0:Lme/ki5k/imsui/MainActivity;

    new-array v1, v4, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "android.permission.READ_CONTACTS"

    aput-object v3, v1, v2

    invoke-virtual {v0, v1, v4}, Lme/ki5k/imsui/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    .line 57
    return-void
.end method
