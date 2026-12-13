.class Lme/ki5k/imsui/InCallActivity$8;
.super Ljava/lang/Object;
.source "InCallActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lme/ki5k/imsui/InCallActivity;->renderControls()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lme/ki5k/imsui/InCallActivity;


# direct methods
.method constructor <init>(Lme/ki5k/imsui/InCallActivity;)V
    .locals 0

    .prologue
    .line 269
    iput-object p1, p0, Lme/ki5k/imsui/InCallActivity$8;->this$0:Lme/ki5k/imsui/InCallActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .prologue
    .line 269
    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity$8;->this$0:Lme/ki5k/imsui/InCallActivity;

    const-string v1, "speaker"

    const-string v2, "speaker"

    invoke-virtual {v0, v1, v2}, Lme/ki5k/imsui/InCallActivity;->toggle(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
