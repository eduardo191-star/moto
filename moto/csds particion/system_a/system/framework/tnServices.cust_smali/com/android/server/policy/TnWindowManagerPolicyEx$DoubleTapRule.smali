.class final Lcom/android/server/policy/TnWindowManagerPolicyEx$DoubleTapRule;
.super Lcom/android/server/policy/TnWindowManagerPolicyEx$KeyRule;
.source "TnWindowManagerPolicyEx.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/policy/TnWindowManagerPolicyEx;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "DoubleTapRule"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/policy/TnWindowManagerPolicyEx;


# direct methods
.method constructor <init>(Lcom/android/server/policy/TnWindowManagerPolicyEx;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 484
    iput-object p1, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx$DoubleTapRule;->this$0:Lcom/android/server/policy/TnWindowManagerPolicyEx;

    .line 485
    const/16 p1, 0xfa

    invoke-direct {p0, p1}, Lcom/android/server/policy/TnWindowManagerPolicyEx$KeyRule;-><init>(I)V

    .line 486
    return-void
.end method


# virtual methods
.method protected getTag()Ljava/lang/String;
    .registers 2

    .line 499
    const-string v0, "DoubleTap"

    return-object v0
.end method

.method protected onAction()V
    .registers 2

    .line 490
    iget-object v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx$DoubleTapRule;->this$0:Lcom/android/server/policy/TnWindowManagerPolicyEx;

    invoke-static {v0}, Lcom/android/server/policy/TnWindowManagerPolicyEx;->-$$Nest$fgetmIsDoubleTapEnabled(Lcom/android/server/policy/TnWindowManagerPolicyEx;)Z

    move-result v0

    if-nez v0, :cond_9

    .line 491
    return-void

    .line 494
    :cond_9
    iget-object v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx$DoubleTapRule;->this$0:Lcom/android/server/policy/TnWindowManagerPolicyEx;

    invoke-static {v0}, Lcom/android/server/policy/TnWindowManagerPolicyEx;->-$$Nest$mwakeUpScreen(Lcom/android/server/policy/TnWindowManagerPolicyEx;)V

    .line 495
    return-void
.end method
