.class public Landroid/window/BackProgressAnimator;
.super Ljava/lang/Object;
.source "BackProgressAnimator.java"

# interfaces
.implements Lcom/android/internal/dynamicanimation/animation/DynamicAnimation$OnAnimationUpdateListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/window/BackProgressAnimator$ProgressCallback;
    }
.end annotation


# static fields
.field private static final blacklist FLING_FRICTION:F = 8.0f

.field private static final blacklist PROGRESS_PROP:Landroid/util/FloatProperty;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/FloatProperty<",
            "Landroid/window/BackProgressAnimator;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist SCALE_FACTOR:F = 100.0f


# instance fields
.field private blacklist mBackAnimationInProgress:Z

.field private blacklist mBackCancelledFinishRunnable:Ljava/lang/Runnable;

.field private blacklist mBackInvokedFinishRunnable:Ljava/lang/Runnable;

.field private blacklist mBackInvokedFlingAnim:Lcom/android/internal/dynamicanimation/animation/FlingAnimation;

.field private blacklist mCallback:Landroid/window/BackProgressAnimator$ProgressCallback;

.field private blacklist mLastBackEvent:Landroid/window/BackMotionEvent;

.field private final blacklist mOnAnimationEndListener:Lcom/android/internal/dynamicanimation/animation/DynamicAnimation$OnAnimationEndListener;

.field private final blacklist mOnBackInvokedFlingUpdateListener:Lcom/android/internal/dynamicanimation/animation/DynamicAnimation$OnAnimationUpdateListener;

.field private blacklist mProgress:F

.field private final blacklist mSpring:Lcom/android/internal/dynamicanimation/animation/SpringAnimation;

.field private blacklist mVelocity:F


# direct methods
.method public static synthetic blacklist $r8$lambda$AI1VajbXHN_9ecXtRjpdejyS_AM(Landroid/window/BackProgressAnimator;Lcom/android/internal/dynamicanimation/animation/DynamicAnimation;ZFF)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Landroid/window/BackProgressAnimator;->lambda$new$0(Lcom/android/internal/dynamicanimation/animation/DynamicAnimation;ZFF)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$MHTUtloOIRCL6kWKAy6Hn09BL7s(Landroid/window/BackProgressAnimator;Lcom/android/internal/dynamicanimation/animation/DynamicAnimation;FF)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Landroid/window/BackProgressAnimator;->lambda$new$1(Lcom/android/internal/dynamicanimation/animation/DynamicAnimation;FF)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mgetProgress(Landroid/window/BackProgressAnimator;)F
    .registers 1

    invoke-direct {p0}, Landroid/window/BackProgressAnimator;->getProgress()F

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$msetProgress(Landroid/window/BackProgressAnimator;F)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/window/BackProgressAnimator;->setProgress(F)V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 2

    .line 77
    new-instance v0, Landroid/window/BackProgressAnimator$1;

    const-string/jumbo v1, "progress"

    invoke-direct {v0, v1}, Landroid/window/BackProgressAnimator$1;-><init>(Ljava/lang/String;)V

    sput-object v0, Landroid/window/BackProgressAnimator;->PROGRESS_PROP:Landroid/util/FloatProperty;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 4

    .line 102
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    const/4 v0, 0x0

    iput v0, p0, Landroid/window/BackProgressAnimator;->mProgress:F

    .line 51
    iput v0, p0, Landroid/window/BackProgressAnimator;->mVelocity:F

    .line 53
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/window/BackProgressAnimator;->mBackAnimationInProgress:Z

    .line 59
    new-instance v0, Landroid/window/BackProgressAnimator$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Landroid/window/BackProgressAnimator$$ExternalSyntheticLambda0;-><init>(Landroid/window/BackProgressAnimator;)V

    iput-object v0, p0, Landroid/window/BackProgressAnimator;->mOnAnimationEndListener:Lcom/android/internal/dynamicanimation/animation/DynamicAnimation$OnAnimationEndListener;

    .line 65
    new-instance v0, Landroid/window/BackProgressAnimator$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Landroid/window/BackProgressAnimator$$ExternalSyntheticLambda1;-><init>(Landroid/window/BackProgressAnimator;)V

    iput-object v0, p0, Landroid/window/BackProgressAnimator;->mOnBackInvokedFlingUpdateListener:Lcom/android/internal/dynamicanimation/animation/DynamicAnimation$OnAnimationUpdateListener;

    .line 103
    new-instance v0, Lcom/android/internal/dynamicanimation/animation/SpringAnimation;

    sget-object v1, Landroid/window/BackProgressAnimator;->PROGRESS_PROP:Landroid/util/FloatProperty;

    invoke-direct {v0, p0, v1}, Lcom/android/internal/dynamicanimation/animation/SpringAnimation;-><init>(Ljava/lang/Object;Landroid/util/FloatProperty;)V

    iput-object v0, p0, Landroid/window/BackProgressAnimator;->mSpring:Lcom/android/internal/dynamicanimation/animation/SpringAnimation;

    .line 104
    iget-object v0, p0, Landroid/window/BackProgressAnimator;->mSpring:Lcom/android/internal/dynamicanimation/animation/SpringAnimation;

    invoke-virtual {v0, p0}, Lcom/android/internal/dynamicanimation/animation/SpringAnimation;->addUpdateListener(Lcom/android/internal/dynamicanimation/animation/DynamicAnimation$OnAnimationUpdateListener;)Lcom/android/internal/dynamicanimation/animation/DynamicAnimation;

    .line 105
    iget-object v0, p0, Landroid/window/BackProgressAnimator;->mSpring:Lcom/android/internal/dynamicanimation/animation/SpringAnimation;

    new-instance v1, Lcom/android/internal/dynamicanimation/animation/SpringForce;

    invoke-direct {v1}, Lcom/android/internal/dynamicanimation/animation/SpringForce;-><init>()V

    .line 106
    const v2, 0x44bb8000    # 1500.0f

    invoke-virtual {v1, v2}, Lcom/android/internal/dynamicanimation/animation/SpringForce;->setStiffness(F)Lcom/android/internal/dynamicanimation/animation/SpringForce;

    move-result-object v1

    .line 107
    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Lcom/android/internal/dynamicanimation/animation/SpringForce;->setDampingRatio(F)Lcom/android/internal/dynamicanimation/animation/SpringForce;

    move-result-object v1

    .line 105
    invoke-virtual {v0, v1}, Lcom/android/internal/dynamicanimation/animation/SpringAnimation;->setSpring(Lcom/android/internal/dynamicanimation/animation/SpringForce;)Lcom/android/internal/dynamicanimation/animation/SpringAnimation;

    .line 108
    return-void
.end method

.method private blacklist getProgress()F
    .registers 2

    .line 74
    iget v0, p0, Landroid/window/BackProgressAnimator;->mProgress:F

    return v0
.end method

.method private blacklist invokeBackCancelledRunnable()V
    .registers 3

    .line 235
    iget-object v0, p0, Landroid/window/BackProgressAnimator;->mSpring:Lcom/android/internal/dynamicanimation/animation/SpringAnimation;

    iget-object v1, p0, Landroid/window/BackProgressAnimator;->mOnAnimationEndListener:Lcom/android/internal/dynamicanimation/animation/DynamicAnimation$OnAnimationEndListener;

    invoke-virtual {v0, v1}, Lcom/android/internal/dynamicanimation/animation/SpringAnimation;->removeEndListener(Lcom/android/internal/dynamicanimation/animation/DynamicAnimation$OnAnimationEndListener;)V

    .line 236
    iget-object v0, p0, Landroid/window/BackProgressAnimator;->mBackCancelledFinishRunnable:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 237
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/window/BackProgressAnimator;->mBackCancelledFinishRunnable:Ljava/lang/Runnable;

    .line 238
    return-void
.end method

.method private blacklist invokeBackInvokedRunnable()V
    .registers 3

    .line 241
    iget-object v0, p0, Landroid/window/BackProgressAnimator;->mBackInvokedFlingAnim:Lcom/android/internal/dynamicanimation/animation/FlingAnimation;

    iget-object v1, p0, Landroid/window/BackProgressAnimator;->mOnBackInvokedFlingUpdateListener:Lcom/android/internal/dynamicanimation/animation/DynamicAnimation$OnAnimationUpdateListener;

    invoke-virtual {v0, v1}, Lcom/android/internal/dynamicanimation/animation/FlingAnimation;->removeUpdateListener(Lcom/android/internal/dynamicanimation/animation/DynamicAnimation$OnAnimationUpdateListener;)V

    .line 242
    iget-object v0, p0, Landroid/window/BackProgressAnimator;->mBackInvokedFlingAnim:Lcom/android/internal/dynamicanimation/animation/FlingAnimation;

    iget-object v1, p0, Landroid/window/BackProgressAnimator;->mOnAnimationEndListener:Lcom/android/internal/dynamicanimation/animation/DynamicAnimation$OnAnimationEndListener;

    invoke-virtual {v0, v1}, Lcom/android/internal/dynamicanimation/animation/FlingAnimation;->removeEndListener(Lcom/android/internal/dynamicanimation/animation/DynamicAnimation$OnAnimationEndListener;)V

    .line 243
    iget-object v0, p0, Landroid/window/BackProgressAnimator;->mBackInvokedFinishRunnable:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 244
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/window/BackProgressAnimator;->mBackInvokedFinishRunnable:Ljava/lang/Runnable;

    .line 245
    return-void
.end method

.method private synthetic blacklist lambda$new$0(Lcom/android/internal/dynamicanimation/animation/DynamicAnimation;ZFF)V
    .registers 6
    .param p1, "animation"    # Lcom/android/internal/dynamicanimation/animation/DynamicAnimation;
    .param p2, "canceled"    # Z
    .param p3, "value"    # F
    .param p4, "velocity"    # F

    .line 61
    iget-object v0, p0, Landroid/window/BackProgressAnimator;->mBackCancelledFinishRunnable:Ljava/lang/Runnable;

    if-eqz v0, :cond_7

    invoke-direct {p0}, Landroid/window/BackProgressAnimator;->invokeBackCancelledRunnable()V

    .line 62
    :cond_7
    iget-object v0, p0, Landroid/window/BackProgressAnimator;->mBackInvokedFinishRunnable:Ljava/lang/Runnable;

    if-eqz v0, :cond_e

    invoke-direct {p0}, Landroid/window/BackProgressAnimator;->invokeBackInvokedRunnable()V

    .line 63
    :cond_e
    invoke-virtual {p0}, Landroid/window/BackProgressAnimator;->reset()V

    .line 64
    return-void
.end method

.method private synthetic blacklist lambda$new$1(Lcom/android/internal/dynamicanimation/animation/DynamicAnimation;FF)V
    .registers 4
    .param p1, "animation"    # Lcom/android/internal/dynamicanimation/animation/DynamicAnimation;
    .param p2, "progress"    # F
    .param p3, "velocity"    # F

    .line 66
    invoke-direct {p0, p2, p3}, Landroid/window/BackProgressAnimator;->updateProgressValue(FF)V

    return-void
.end method

.method private blacklist setProgress(F)V
    .registers 2
    .param p1, "progress"    # F

    .line 70
    iput p1, p0, Landroid/window/BackProgressAnimator;->mProgress:F

    .line 71
    return-void
.end method

.method private blacklist updateProgressValue(FF)V
    .registers 9
    .param p1, "progress"    # F
    .param p2, "velocity"    # F

    .line 225
    iput p2, p0, Landroid/window/BackProgressAnimator;->mVelocity:F

    .line 226
    iget-object v0, p0, Landroid/window/BackProgressAnimator;->mLastBackEvent:Landroid/window/BackMotionEvent;

    if-eqz v0, :cond_30

    iget-object v0, p0, Landroid/window/BackProgressAnimator;->mCallback:Landroid/window/BackProgressAnimator$ProgressCallback;

    if-eqz v0, :cond_30

    iget-boolean v0, p0, Landroid/window/BackProgressAnimator;->mBackAnimationInProgress:Z

    if-nez v0, :cond_f

    goto :goto_30

    .line 229
    :cond_f
    iget-object v0, p0, Landroid/window/BackProgressAnimator;->mCallback:Landroid/window/BackProgressAnimator$ProgressCallback;

    new-instance v1, Landroid/window/BackEvent;

    iget-object v2, p0, Landroid/window/BackProgressAnimator;->mLastBackEvent:Landroid/window/BackMotionEvent;

    .line 230
    invoke-virtual {v2}, Landroid/window/BackMotionEvent;->getTouchX()F

    move-result v2

    iget-object v3, p0, Landroid/window/BackProgressAnimator;->mLastBackEvent:Landroid/window/BackMotionEvent;

    invoke-virtual {v3}, Landroid/window/BackMotionEvent;->getTouchY()F

    move-result v3

    const/high16 v4, 0x42c80000    # 100.0f

    div-float v4, p1, v4

    iget-object v5, p0, Landroid/window/BackProgressAnimator;->mLastBackEvent:Landroid/window/BackMotionEvent;

    .line 231
    invoke-virtual {v5}, Landroid/window/BackMotionEvent;->getSwipeEdge()I

    move-result v5

    invoke-direct {v1, v2, v3, v4, v5}, Landroid/window/BackEvent;-><init>(FFFI)V

    .line 229
    invoke-interface {v0, v1}, Landroid/window/BackProgressAnimator$ProgressCallback;->onProgressUpdate(Landroid/window/BackEvent;)V

    .line 232
    return-void

    .line 227
    :cond_30
    :goto_30
    return-void
.end method


# virtual methods
.method public blacklist getVelocity()F
    .registers 3

    .line 221
    iget v0, p0, Landroid/window/BackProgressAnimator;->mVelocity:F

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr v0, v1

    return v0
.end method

.method blacklist isBackAnimationInProgress()Z
    .registers 2

    .line 214
    iget-boolean v0, p0, Landroid/window/BackProgressAnimator;->mBackAnimationInProgress:Z

    return v0
.end method

.method public blacklist onAnimationUpdate(Lcom/android/internal/dynamicanimation/animation/DynamicAnimation;FF)V
    .registers 5
    .param p1, "animation"    # Lcom/android/internal/dynamicanimation/animation/DynamicAnimation;
    .param p2, "value"    # F
    .param p3, "velocity"    # F

    .line 92
    iget-object v0, p0, Landroid/window/BackProgressAnimator;->mBackInvokedFinishRunnable:Ljava/lang/Runnable;

    if-nez v0, :cond_7

    invoke-direct {p0, p2, p3}, Landroid/window/BackProgressAnimator;->updateProgressValue(FF)V

    .line 93
    :cond_7
    return-void
.end method

.method public blacklist onBackCancelled(Ljava/lang/Runnable;)V
    .registers 4
    .param p1, "finishCallback"    # Ljava/lang/Runnable;

    .line 199
    iput-object p1, p0, Landroid/window/BackProgressAnimator;->mBackCancelledFinishRunnable:Ljava/lang/Runnable;

    .line 200
    iget-object v0, p0, Landroid/window/BackProgressAnimator;->mSpring:Lcom/android/internal/dynamicanimation/animation/SpringAnimation;

    iget-object v1, p0, Landroid/window/BackProgressAnimator;->mOnAnimationEndListener:Lcom/android/internal/dynamicanimation/animation/DynamicAnimation$OnAnimationEndListener;

    invoke-virtual {v0, v1}, Lcom/android/internal/dynamicanimation/animation/SpringAnimation;->addEndListener(Lcom/android/internal/dynamicanimation/animation/DynamicAnimation$OnAnimationEndListener;)Lcom/android/internal/dynamicanimation/animation/DynamicAnimation;

    .line 201
    iget-object v0, p0, Landroid/window/BackProgressAnimator;->mSpring:Lcom/android/internal/dynamicanimation/animation/SpringAnimation;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/internal/dynamicanimation/animation/SpringAnimation;->animateToFinalPosition(F)V

    .line 202
    return-void
.end method

.method public blacklist onBackInvoked(Ljava/lang/Runnable;)V
    .registers 7
    .param p1, "finishCallback"    # Ljava/lang/Runnable;

    .line 175
    iput-object p1, p0, Landroid/window/BackProgressAnimator;->mBackInvokedFinishRunnable:Ljava/lang/Runnable;

    .line 176
    iget-object v0, p0, Landroid/window/BackProgressAnimator;->mSpring:Lcom/android/internal/dynamicanimation/animation/SpringAnimation;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/internal/dynamicanimation/animation/SpringAnimation;->animateToFinalPosition(F)V

    .line 178
    new-instance v0, Lcom/android/internal/dynamicanimation/animation/FlingAnimation;

    new-instance v2, Lcom/android/internal/dynamicanimation/animation/FloatValueHolder;

    invoke-direct {v2}, Lcom/android/internal/dynamicanimation/animation/FloatValueHolder;-><init>()V

    invoke-direct {v0, v2}, Lcom/android/internal/dynamicanimation/animation/FlingAnimation;-><init>(Lcom/android/internal/dynamicanimation/animation/FloatValueHolder;)V

    iget v2, p0, Landroid/window/BackProgressAnimator;->mProgress:F

    .line 179
    invoke-virtual {v0, v2}, Lcom/android/internal/dynamicanimation/animation/FlingAnimation;->setStartValue(F)Lcom/android/internal/dynamicanimation/animation/DynamicAnimation;

    move-result-object v0

    check-cast v0, Lcom/android/internal/dynamicanimation/animation/FlingAnimation;

    .line 180
    const/high16 v2, 0x41000000    # 8.0f

    invoke-virtual {v0, v2}, Lcom/android/internal/dynamicanimation/animation/FlingAnimation;->setFriction(F)Lcom/android/internal/dynamicanimation/animation/FlingAnimation;

    move-result-object v0

    iget v2, p0, Landroid/window/BackProgressAnimator;->mVelocity:F

    .line 181
    invoke-virtual {v0, v2}, Lcom/android/internal/dynamicanimation/animation/FlingAnimation;->setStartVelocity(F)Lcom/android/internal/dynamicanimation/animation/FlingAnimation;

    move-result-object v0

    .line 182
    invoke-virtual {v0, v1}, Lcom/android/internal/dynamicanimation/animation/FlingAnimation;->setMinValue(F)Lcom/android/internal/dynamicanimation/animation/FlingAnimation;

    move-result-object v0

    .line 183
    const/high16 v1, 0x42c80000    # 100.0f

    invoke-virtual {v0, v1}, Lcom/android/internal/dynamicanimation/animation/FlingAnimation;->setMaxValue(F)Lcom/android/internal/dynamicanimation/animation/FlingAnimation;

    move-result-object v0

    iput-object v0, p0, Landroid/window/BackProgressAnimator;->mBackInvokedFlingAnim:Lcom/android/internal/dynamicanimation/animation/FlingAnimation;

    .line 184
    iget-object v0, p0, Landroid/window/BackProgressAnimator;->mBackInvokedFlingAnim:Lcom/android/internal/dynamicanimation/animation/FlingAnimation;

    iget-object v1, p0, Landroid/window/BackProgressAnimator;->mOnBackInvokedFlingUpdateListener:Lcom/android/internal/dynamicanimation/animation/DynamicAnimation$OnAnimationUpdateListener;

    invoke-virtual {v0, v1}, Lcom/android/internal/dynamicanimation/animation/FlingAnimation;->addUpdateListener(Lcom/android/internal/dynamicanimation/animation/DynamicAnimation$OnAnimationUpdateListener;)Lcom/android/internal/dynamicanimation/animation/DynamicAnimation;

    .line 185
    iget-object v0, p0, Landroid/window/BackProgressAnimator;->mBackInvokedFlingAnim:Lcom/android/internal/dynamicanimation/animation/FlingAnimation;

    iget-object v1, p0, Landroid/window/BackProgressAnimator;->mOnAnimationEndListener:Lcom/android/internal/dynamicanimation/animation/DynamicAnimation$OnAnimationEndListener;

    invoke-virtual {v0, v1}, Lcom/android/internal/dynamicanimation/animation/FlingAnimation;->addEndListener(Lcom/android/internal/dynamicanimation/animation/DynamicAnimation$OnAnimationEndListener;)Lcom/android/internal/dynamicanimation/animation/DynamicAnimation;

    .line 186
    iget-object v0, p0, Landroid/window/BackProgressAnimator;->mBackInvokedFlingAnim:Lcom/android/internal/dynamicanimation/animation/FlingAnimation;

    invoke-virtual {v0}, Lcom/android/internal/dynamicanimation/animation/FlingAnimation;->start()V

    .line 188
    iget-object v0, p0, Landroid/window/BackProgressAnimator;->mBackInvokedFlingAnim:Lcom/android/internal/dynamicanimation/animation/FlingAnimation;

    .line 189
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Choreographer;->getLastFrameTimeNanos()J

    move-result-wide v1

    const-wide/32 v3, 0xf4240

    div-long/2addr v1, v3

    .line 188
    invoke-virtual {v0, v1, v2}, Lcom/android/internal/dynamicanimation/animation/FlingAnimation;->doAnimationFrame(J)Z

    .line 190
    return-void
.end method

.method public blacklist onBackProgressed(Landroid/window/BackMotionEvent;)V
    .registers 5
    .param p1, "event"    # Landroid/window/BackMotionEvent;

    .line 116
    iget-boolean v0, p0, Landroid/window/BackProgressAnimator;->mBackAnimationInProgress:Z

    if-nez v0, :cond_5

    .line 117
    return-void

    .line 119
    :cond_5
    iput-object p1, p0, Landroid/window/BackProgressAnimator;->mLastBackEvent:Landroid/window/BackMotionEvent;

    .line 120
    iget-object v0, p0, Landroid/window/BackProgressAnimator;->mSpring:Lcom/android/internal/dynamicanimation/animation/SpringAnimation;

    if-nez v0, :cond_c

    .line 121
    return-void

    .line 123
    :cond_c
    iget-object v0, p0, Landroid/window/BackProgressAnimator;->mSpring:Lcom/android/internal/dynamicanimation/animation/SpringAnimation;

    invoke-virtual {p1}, Landroid/window/BackMotionEvent;->getProgress()F

    move-result v1

    const/high16 v2, 0x42c80000    # 100.0f

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Lcom/android/internal/dynamicanimation/animation/SpringAnimation;->animateToFinalPosition(F)V

    .line 124
    return-void
.end method

.method public blacklist onBackStarted(Landroid/window/BackMotionEvent;Landroid/window/BackProgressAnimator$ProgressCallback;)V
    .registers 4
    .param p1, "event"    # Landroid/window/BackMotionEvent;
    .param p2, "callback"    # Landroid/window/BackProgressAnimator$ProgressCallback;

    .line 134
    iput-object p1, p0, Landroid/window/BackProgressAnimator;->mLastBackEvent:Landroid/window/BackMotionEvent;

    .line 135
    iput-object p2, p0, Landroid/window/BackProgressAnimator;->mCallback:Landroid/window/BackProgressAnimator$ProgressCallback;

    .line 136
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/window/BackProgressAnimator;->mBackAnimationInProgress:Z

    .line 137
    const/4 v0, 0x0

    invoke-direct {p0, v0, v0}, Landroid/window/BackProgressAnimator;->updateProgressValue(FF)V

    .line 138
    return-void
.end method

.method public blacklist removeOnBackCancelledFinishCallback()V
    .registers 3

    .line 208
    iget-object v0, p0, Landroid/window/BackProgressAnimator;->mSpring:Lcom/android/internal/dynamicanimation/animation/SpringAnimation;

    iget-object v1, p0, Landroid/window/BackProgressAnimator;->mOnAnimationEndListener:Lcom/android/internal/dynamicanimation/animation/DynamicAnimation$OnAnimationEndListener;

    invoke-virtual {v0, v1}, Lcom/android/internal/dynamicanimation/animation/SpringAnimation;->removeEndListener(Lcom/android/internal/dynamicanimation/animation/DynamicAnimation$OnAnimationEndListener;)V

    .line 209
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/window/BackProgressAnimator;->mBackCancelledFinishRunnable:Ljava/lang/Runnable;

    .line 210
    return-void
.end method

.method public blacklist reset()V
    .registers 4

    .line 144
    iget-object v0, p0, Landroid/window/BackProgressAnimator;->mBackCancelledFinishRunnable:Ljava/lang/Runnable;

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    .line 146
    invoke-direct {p0, v1, v1}, Landroid/window/BackProgressAnimator;->updateProgressValue(FF)V

    .line 147
    invoke-direct {p0}, Landroid/window/BackProgressAnimator;->invokeBackCancelledRunnable()V

    goto :goto_13

    .line 148
    :cond_c
    iget-object v0, p0, Landroid/window/BackProgressAnimator;->mBackInvokedFinishRunnable:Ljava/lang/Runnable;

    if-eqz v0, :cond_13

    .line 149
    invoke-direct {p0}, Landroid/window/BackProgressAnimator;->invokeBackInvokedRunnable()V

    .line 151
    :cond_13
    :goto_13
    iget-object v0, p0, Landroid/window/BackProgressAnimator;->mBackInvokedFlingAnim:Lcom/android/internal/dynamicanimation/animation/FlingAnimation;

    const/4 v2, 0x0

    if-eqz v0, :cond_1f

    .line 152
    iget-object v0, p0, Landroid/window/BackProgressAnimator;->mBackInvokedFlingAnim:Lcom/android/internal/dynamicanimation/animation/FlingAnimation;

    invoke-virtual {v0}, Lcom/android/internal/dynamicanimation/animation/FlingAnimation;->cancel()V

    .line 153
    iput-object v2, p0, Landroid/window/BackProgressAnimator;->mBackInvokedFlingAnim:Lcom/android/internal/dynamicanimation/animation/FlingAnimation;

    .line 155
    :cond_1f
    iget-object v0, p0, Landroid/window/BackProgressAnimator;->mSpring:Lcom/android/internal/dynamicanimation/animation/SpringAnimation;

    invoke-virtual {v0, v1}, Lcom/android/internal/dynamicanimation/animation/SpringAnimation;->animateToFinalPosition(F)V

    .line 156
    iget-object v0, p0, Landroid/window/BackProgressAnimator;->mSpring:Lcom/android/internal/dynamicanimation/animation/SpringAnimation;

    invoke-virtual {v0}, Lcom/android/internal/dynamicanimation/animation/SpringAnimation;->canSkipToEnd()Z

    move-result v0

    if-eqz v0, :cond_32

    .line 157
    iget-object v0, p0, Landroid/window/BackProgressAnimator;->mSpring:Lcom/android/internal/dynamicanimation/animation/SpringAnimation;

    invoke-virtual {v0}, Lcom/android/internal/dynamicanimation/animation/SpringAnimation;->skipToEnd()V

    goto :goto_37

    .line 160
    :cond_32
    iget-object v0, p0, Landroid/window/BackProgressAnimator;->mSpring:Lcom/android/internal/dynamicanimation/animation/SpringAnimation;

    invoke-virtual {v0}, Lcom/android/internal/dynamicanimation/animation/SpringAnimation;->cancel()V

    .line 162
    :goto_37
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/window/BackProgressAnimator;->mBackAnimationInProgress:Z

    .line 163
    iput-object v2, p0, Landroid/window/BackProgressAnimator;->mLastBackEvent:Landroid/window/BackMotionEvent;

    .line 164
    iput-object v2, p0, Landroid/window/BackProgressAnimator;->mCallback:Landroid/window/BackProgressAnimator$ProgressCallback;

    .line 165
    iput v1, p0, Landroid/window/BackProgressAnimator;->mProgress:F

    .line 166
    return-void
.end method
