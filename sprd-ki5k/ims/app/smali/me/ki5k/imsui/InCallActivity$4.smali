.class Lme/ki5k/imsui/InCallActivity$4;
.super Ljava/lang/Object;
.source "InCallActivity.java"

# interfaces
.implements Landroid/view/View$OnApplyWindowInsetsListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lme/ki5k/imsui/InCallActivity;->build()V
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
    .line 194
    iput-object p1, p0, Lme/ki5k/imsui/InCallActivity$4;->this$0:Lme/ki5k/imsui/InCallActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 7

    .prologue
    const/high16 v5, 0x41c00000    # 24.0f

    .line 196
    iget-object v0, p0, Lme/ki5k/imsui/InCallActivity$4;->this$0:Lme/ki5k/imsui/InCallActivity;

    iget-object v0, v0, Lme/ki5k/imsui/InCallActivity;->col:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lme/ki5k/imsui/InCallActivity$4;->this$0:Lme/ki5k/imsui/InCallActivity;

    invoke-virtual {v1, v5}, Lme/ki5k/imsui/InCallActivity;->dp(F)I

    move-result v1

    invoke-virtual {p2}, Landroid/view/WindowInsets;->getSystemWindowInsetTop()I

    move-result v2

    iget-object v3, p0, Lme/ki5k/imsui/InCallActivity$4;->this$0:Lme/ki5k/imsui/InCallActivity;

    const/high16 v4, 0x41a00000    # 20.0f

    invoke-virtual {v3, v4}, Lme/ki5k/imsui/InCallActivity;->dp(F)I

    move-result v3

    add-int/2addr v2, v3

    iget-object v3, p0, Lme/ki5k/imsui/InCallActivity$4;->this$0:Lme/ki5k/imsui/InCallActivity;

    invoke-virtual {v3, v5}, Lme/ki5k/imsui/InCallActivity;->dp(F)I

    move-result v3

    invoke-virtual {p2}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    move-result v4

    iget-object v5, p0, Lme/ki5k/imsui/InCallActivity$4;->this$0:Lme/ki5k/imsui/InCallActivity;

    const/high16 v6, 0x42200000    # 40.0f

    invoke-virtual {v5, v6}, Lme/ki5k/imsui/InCallActivity;->dp(F)I

    move-result v5

    add-int/2addr v4, v5

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 197
    return-object p2
.end method
