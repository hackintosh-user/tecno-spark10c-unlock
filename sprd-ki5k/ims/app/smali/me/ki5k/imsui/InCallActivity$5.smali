.class Lme/ki5k/imsui/InCallActivity$5;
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
    .line 258
    iput-object p1, p0, Lme/ki5k/imsui/InCallActivity$5;->this$0:Lme/ki5k/imsui/InCallActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .prologue
    .line 258
    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity$5;->this$0:Lme/ki5k/imsui/InCallActivity;

    invoke-virtual {v0}, Lme/ki5k/imsui/InCallActivity;->decline()V

    return-void
.end method
