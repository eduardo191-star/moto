.class Lcom/android/server/display/RampAnimator$DualRampAnimator$1;
.super Ljava/lang/Object;
.source "RampAnimator.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/display/RampAnimator$DualRampAnimator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/display/RampAnimator$DualRampAnimator;


# direct methods
.method constructor <init>(Lcom/android/server/display/RampAnimator$DualRampAnimator;)V
    .registers 2
    .param p1, "this$0"    # Lcom/android/server/display/RampAnimator$DualRampAnimator;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 337
    .local p0, "this":Lcom/android/server/display/RampAnimator$DualRampAnimator$1;, "Lcom/android/server/display/RampAnimator$DualRampAnimator$1;"
    iput-object p1, p0, Lcom/android/server/display/RampAnimator$DualRampAnimator$1;->this$0:Lcom/android/server/display/RampAnimator$DualRampAnimator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 340
    .local p0, "this":Lcom/android/server/display/RampAnimator$DualRampAnimator$1;, "Lcom/android/server/display/RampAnimator$DualRampAnimator$1;"
    iget-object v0, p0, Lcom/android/server/display/RampAnimator$DualRampAnimator$1;->this$0:Lcom/android/server/display/RampAnimator$DualRampAnimator;

    invoke-static {v0}, Lcom/android/server/display/RampAnimator$DualRampAnimator;->-$$Nest$fgetmChoreographer(Lcom/android/server/display/RampAnimator$DualRampAnimator;)Landroid/view/Choreographer;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Choreographer;->getFrameTimeNanos()J

    move-result-wide v0

    .line 341
    .local v0, "frameTimeNanos":J
    iget-object v2, p0, Lcom/android/server/display/RampAnimator$DualRampAnimator$1;->this$0:Lcom/android/server/display/RampAnimator$DualRampAnimator;

    invoke-static {v2}, Lcom/android/server/display/RampAnimator$DualRampAnimator;->-$$Nest$fgetmDpController(Lcom/android/server/display/RampAnimator$DualRampAnimator;)Lcom/android/server/display/DisplayPowerController;

    move-result-object v2

    const/4 v3, 0x0

    if-nez v2, :cond_15

    move v2, v3

    goto :goto_1f

    :cond_15
    iget-object v2, p0, Lcom/android/server/display/RampAnimator$DualRampAnimator$1;->this$0:Lcom/android/server/display/RampAnimator$DualRampAnimator;

    invoke-static {v2}, Lcom/android/server/display/RampAnimator$DualRampAnimator;->-$$Nest$fgetmDpController(Lcom/android/server/display/RampAnimator$DualRampAnimator;)Lcom/android/server/display/DisplayPowerController;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/server/display/DisplayPowerController;->isAppliedDimming()Z

    move-result v2

    .line 342
    .local v2, "isDimming":Z
    :goto_1f
    iget-object v4, p0, Lcom/android/server/display/RampAnimator$DualRampAnimator$1;->this$0:Lcom/android/server/display/RampAnimator$DualRampAnimator;

    invoke-static {v4}, Lcom/android/server/display/RampAnimator$DualRampAnimator;->-$$Nest$fgetmFirst(Lcom/android/server/display/RampAnimator$DualRampAnimator;)Lcom/android/server/display/RampAnimator;

    move-result-object v4

    invoke-static {v4, v0, v1, v2}, Lcom/android/server/display/RampAnimator;->-$$Nest$mperformNextAnimationStep(Lcom/android/server/display/RampAnimator;JZ)V

    .line 343
    iget-object v4, p0, Lcom/android/server/display/RampAnimator$DualRampAnimator$1;->this$0:Lcom/android/server/display/RampAnimator$DualRampAnimator;

    invoke-static {v4}, Lcom/android/server/display/RampAnimator$DualRampAnimator;->-$$Nest$fgetmSecond(Lcom/android/server/display/RampAnimator$DualRampAnimator;)Lcom/android/server/display/RampAnimator;

    move-result-object v4

    invoke-static {v4, v0, v1, v2}, Lcom/android/server/display/RampAnimator;->-$$Nest$mperformNextAnimationStep(Lcom/android/server/display/RampAnimator;JZ)V

    .line 344
    iget-object v4, p0, Lcom/android/server/display/RampAnimator$DualRampAnimator$1;->this$0:Lcom/android/server/display/RampAnimator$DualRampAnimator;

    invoke-virtual {v4}, Lcom/android/server/display/RampAnimator$DualRampAnimator;->isAnimating()Z

    move-result v4

    if-eqz v4, :cond_3f

    .line 345
    iget-object v3, p0, Lcom/android/server/display/RampAnimator$DualRampAnimator$1;->this$0:Lcom/android/server/display/RampAnimator$DualRampAnimator;

    invoke-static {v3}, Lcom/android/server/display/RampAnimator$DualRampAnimator;->-$$Nest$mpostAnimationCallback(Lcom/android/server/display/RampAnimator$DualRampAnimator;)V

    goto :goto_55

    .line 347
    :cond_3f
    iget-object v4, p0, Lcom/android/server/display/RampAnimator$DualRampAnimator$1;->this$0:Lcom/android/server/display/RampAnimator$DualRampAnimator;

    invoke-static {v4}, Lcom/android/server/display/RampAnimator$DualRampAnimator;->-$$Nest$fgetmListener(Lcom/android/server/display/RampAnimator$DualRampAnimator;)Lcom/android/server/display/RampAnimator$Listener;

    move-result-object v4

    if-eqz v4, :cond_50

    .line 348
    iget-object v4, p0, Lcom/android/server/display/RampAnimator$DualRampAnimator$1;->this$0:Lcom/android/server/display/RampAnimator$DualRampAnimator;

    invoke-static {v4}, Lcom/android/server/display/RampAnimator$DualRampAnimator;->-$$Nest$fgetmListener(Lcom/android/server/display/RampAnimator$DualRampAnimator;)Lcom/android/server/display/RampAnimator$Listener;

    move-result-object v4

    invoke-interface {v4}, Lcom/android/server/display/RampAnimator$Listener;->onAnimationEnd()V

    .line 350
    :cond_50
    iget-object v4, p0, Lcom/android/server/display/RampAnimator$DualRampAnimator$1;->this$0:Lcom/android/server/display/RampAnimator$DualRampAnimator;

    invoke-static {v4, v3}, Lcom/android/server/display/RampAnimator$DualRampAnimator;->-$$Nest$fputmAwaitingCallback(Lcom/android/server/display/RampAnimator$DualRampAnimator;Z)V

    .line 352
    :goto_55
    return-void
.end method
