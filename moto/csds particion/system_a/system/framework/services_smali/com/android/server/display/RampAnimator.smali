.class Lcom/android/server/display/RampAnimator;
.super Ljava/lang/Object;
.source "RampAnimator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/display/RampAnimator$Clock;,
        Lcom/android/server/display/RampAnimator$DualRampAnimator;,
        Lcom/android/server/display/RampAnimator$Listener;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private mAnimatedValue:F

.field private mAnimating:Z

.field private mAnimationDecreaseMaxTimeSecs:F

.field private mAnimationIncreaseMaxTimeSecs:F

.field private final mClock:Lcom/android/server/display/RampAnimator$Clock;

.field private mCurrentValue:F

.field private mFirstTime:Z

.field private mIsIncreasing:Z

.field private mLastFrameTimeNanos:J

.field private final mObject:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field private final mProperty:Landroid/util/FloatProperty;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/FloatProperty<",
            "TT;>;"
        }
    .end annotation
.end field

.field private mRate:F

.field private mTargetHlgValue:F

.field private mTargetLinearValue:F

.field private mUnisocDisplayPowerController2:Lcom/android/server/display/UnisocDisplayPowerController2;


# direct methods
.method static bridge synthetic -$$Nest$mperformNextAnimationStep(Lcom/android/server/display/RampAnimator;JZ)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/display/RampAnimator;->performNextAnimationStep(JZ)V

    return-void
.end method

.method constructor <init>(Ljava/lang/Object;Landroid/util/FloatProperty;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Landroid/util/FloatProperty<",
            "TT;>;)V"
        }
    .end annotation

    .line 60
    .local p0, "this":Lcom/android/server/display/RampAnimator;, "Lcom/android/server/display/RampAnimator<TT;>;"
    .local p1, "object":Ljava/lang/Object;, "TT;"
    .local p2, "property":Landroid/util/FloatProperty;, "Landroid/util/FloatProperty<TT;>;"
    new-instance v0, Lcom/android/server/display/RampAnimator$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/server/display/RampAnimator$$ExternalSyntheticLambda0;-><init>()V

    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/display/RampAnimator;-><init>(Ljava/lang/Object;Landroid/util/FloatProperty;Lcom/android/server/display/RampAnimator$Clock;)V

    .line 61
    return-void
.end method

.method constructor <init>(Ljava/lang/Object;Landroid/util/FloatProperty;Lcom/android/server/display/RampAnimator$Clock;)V
    .registers 5
    .param p3, "clock"    # Lcom/android/server/display/RampAnimator$Clock;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Landroid/util/FloatProperty<",
            "TT;>;",
            "Lcom/android/server/display/RampAnimator$Clock;",
            ")V"
        }
    .end annotation

    .line 63
    .local p0, "this":Lcom/android/server/display/RampAnimator;, "Lcom/android/server/display/RampAnimator<TT;>;"
    .local p1, "object":Ljava/lang/Object;, "TT;"
    .local p2, "property":Landroid/util/FloatProperty;, "Landroid/util/FloatProperty<TT;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/server/display/RampAnimator;->mFirstTime:Z

    .line 56
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/server/display/RampAnimator;->mIsIncreasing:Z

    .line 64
    iput-object p1, p0, Lcom/android/server/display/RampAnimator;->mObject:Ljava/lang/Object;

    .line 65
    iput-object p2, p0, Lcom/android/server/display/RampAnimator;->mProperty:Landroid/util/FloatProperty;

    .line 66
    iput-object p3, p0, Lcom/android/server/display/RampAnimator;->mClock:Lcom/android/server/display/RampAnimator$Clock;

    .line 67
    return-void
.end method

.method private performNextAnimationStep(JZ)V
    .registers 11
    .param p1, "frameTimeNanos"    # J
    .param p3, "isDimming"    # Z

    .line 189
    .local p0, "this":Lcom/android/server/display/RampAnimator;, "Lcom/android/server/display/RampAnimator<TT;>;"
    iget-wide v0, p0, Lcom/android/server/display/RampAnimator;->mLastFrameTimeNanos:J

    sub-long v0, p1, v0

    long-to-float v0, v0

    const v1, 0x3089705f    # 1.0E-9f

    mul-float/2addr v0, v1

    .line 190
    .local v0, "timeDelta":F
    iput-wide p1, p0, Lcom/android/server/display/RampAnimator;->mLastFrameTimeNanos:J

    .line 196
    invoke-static {}, Landroid/animation/ValueAnimator;->getDurationScale()F

    move-result v1

    .line 197
    .local v1, "scale":F
    const/4 v2, 0x0

    cmpl-float v2, v1, v2

    const/4 v3, 0x0

    if-nez v2, :cond_1a

    .line 199
    iget v2, p0, Lcom/android/server/display/RampAnimator;->mTargetHlgValue:F

    iput v2, p0, Lcom/android/server/display/RampAnimator;->mAnimatedValue:F

    goto :goto_42

    .line 201
    :cond_1a
    iget v2, p0, Lcom/android/server/display/RampAnimator;->mRate:F

    mul-float/2addr v2, v0

    div-float/2addr v2, v1

    .line 202
    .local v2, "amount":F
    iget v4, p0, Lcom/android/server/display/RampAnimator;->mTargetHlgValue:F

    iget v5, p0, Lcom/android/server/display/RampAnimator;->mCurrentValue:F

    cmpl-float v4, v4, v5

    if-lez v4, :cond_35

    .line 203
    iget v4, p0, Lcom/android/server/display/RampAnimator;->mAnimatedValue:F

    add-float/2addr v4, v2

    iget v5, p0, Lcom/android/server/display/RampAnimator;->mTargetHlgValue:F

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    iput v4, p0, Lcom/android/server/display/RampAnimator;->mAnimatedValue:F

    .line 204
    const/4 v4, 0x1

    iput-boolean v4, p0, Lcom/android/server/display/RampAnimator;->mIsIncreasing:Z

    goto :goto_42

    .line 206
    :cond_35
    iget v4, p0, Lcom/android/server/display/RampAnimator;->mAnimatedValue:F

    sub-float/2addr v4, v2

    iget v5, p0, Lcom/android/server/display/RampAnimator;->mTargetHlgValue:F

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    iput v4, p0, Lcom/android/server/display/RampAnimator;->mAnimatedValue:F

    .line 207
    iput-boolean v3, p0, Lcom/android/server/display/RampAnimator;->mIsIncreasing:Z

    .line 211
    .end local v2    # "amount":F
    :goto_42
    iget v2, p0, Lcom/android/server/display/RampAnimator;->mCurrentValue:F

    .line 212
    .local v2, "oldCurrentValue":F
    iget v4, p0, Lcom/android/server/display/RampAnimator;->mAnimatedValue:F

    iput v4, p0, Lcom/android/server/display/RampAnimator;->mCurrentValue:F

    .line 214
    iget v4, p0, Lcom/android/server/display/RampAnimator;->mCurrentValue:F

    cmpl-float v4, v2, v4

    if-eqz v4, :cond_69

    .line 215
    iget v4, p0, Lcom/android/server/display/RampAnimator;->mCurrentValue:F

    invoke-direct {p0, v4}, Lcom/android/server/display/RampAnimator;->setPropertyValue(F)V

    .line 216
    const/high16 v4, 0x3f800000    # 1.0f

    iput v4, p0, Lcom/android/server/display/RampAnimator;->mRate:F

    .line 218
    if-nez p3, :cond_69

    iget-object v4, p0, Lcom/android/server/display/RampAnimator;->mUnisocDisplayPowerController2:Lcom/android/server/display/UnisocDisplayPowerController2;

    if-eqz v4, :cond_69

    .line 219
    iget-object v4, p0, Lcom/android/server/display/RampAnimator;->mUnisocDisplayPowerController2:Lcom/android/server/display/UnisocDisplayPowerController2;

    iget v5, p0, Lcom/android/server/display/RampAnimator;->mCurrentValue:F

    iget-boolean v6, p0, Lcom/android/server/display/RampAnimator;->mIsIncreasing:Z

    invoke-virtual {v4, v5, v6}, Lcom/android/server/display/UnisocDisplayPowerController2;->refreshRate(FZ)F

    move-result v4

    iput v4, p0, Lcom/android/server/display/RampAnimator;->mRate:F

    .line 223
    :cond_69
    iget v4, p0, Lcom/android/server/display/RampAnimator;->mTargetHlgValue:F

    iget v5, p0, Lcom/android/server/display/RampAnimator;->mCurrentValue:F

    cmpl-float v4, v4, v5

    if-nez v4, :cond_73

    .line 224
    iput-boolean v3, p0, Lcom/android/server/display/RampAnimator;->mAnimating:Z

    .line 226
    :cond_73
    return-void
.end method

.method private setAnimationTarget(FFFF)Z
    .registers 10
    .param p1, "targetLinear"    # F
    .param p2, "rate"    # F
    .param p3, "maxIncreaseTimeSecs"    # F
    .param p4, "maxDecreaseTimeSecs"    # F

    .line 107
    .local p0, "this":Lcom/android/server/display/RampAnimator;, "Lcom/android/server/display/RampAnimator<TT;>;"
    invoke-static {p1}, Lcom/android/internal/display/BrightnessUtils;->convertLinearToGamma(F)F

    move-result v0

    .line 113
    .local v0, "target":F
    iget-boolean v1, p0, Lcom/android/server/display/RampAnimator;->mFirstTime:Z

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    if-nez v1, :cond_f

    cmpg-float v1, p2, v4

    if-gtz v1, :cond_11

    :cond_f
    goto/16 :goto_8f

    .line 127
    :cond_11
    iget v1, p0, Lcom/android/server/display/RampAnimator;->mCurrentValue:F

    cmpl-float v1, v0, v1

    if-lez v1, :cond_2b

    cmpl-float v1, p3, v4

    if-lez v1, :cond_2b

    iget v1, p0, Lcom/android/server/display/RampAnimator;->mCurrentValue:F

    sub-float v1, v0, v1

    div-float/2addr v1, p2

    cmpl-float v1, v1, p3

    if-lez v1, :cond_2b

    .line 129
    iget v1, p0, Lcom/android/server/display/RampAnimator;->mCurrentValue:F

    sub-float v1, v0, v1

    div-float p2, v1, p3

    goto :goto_42

    .line 130
    :cond_2b
    iget v1, p0, Lcom/android/server/display/RampAnimator;->mCurrentValue:F

    cmpg-float v1, v0, v1

    if-gez v1, :cond_42

    cmpl-float v1, p4, v4

    if-lez v1, :cond_42

    iget v1, p0, Lcom/android/server/display/RampAnimator;->mCurrentValue:F

    sub-float/2addr v1, v0

    div-float/2addr v1, p2

    cmpl-float v1, v1, p4

    if-lez v1, :cond_42

    .line 132
    iget v1, p0, Lcom/android/server/display/RampAnimator;->mCurrentValue:F

    sub-float/2addr v1, v0

    div-float p2, v1, p4

    .line 142
    :cond_42
    :goto_42
    iget-boolean v1, p0, Lcom/android/server/display/RampAnimator;->mAnimating:Z

    if-eqz v1, :cond_68

    iget v1, p0, Lcom/android/server/display/RampAnimator;->mRate:F

    cmpl-float v1, p2, v1

    if-gtz v1, :cond_68

    iget v1, p0, Lcom/android/server/display/RampAnimator;->mCurrentValue:F

    cmpg-float v1, v0, v1

    if-gtz v1, :cond_5a

    iget v1, p0, Lcom/android/server/display/RampAnimator;->mCurrentValue:F

    iget v4, p0, Lcom/android/server/display/RampAnimator;->mTargetHlgValue:F

    cmpg-float v1, v1, v4

    if-lez v1, :cond_68

    :cond_5a
    iget v1, p0, Lcom/android/server/display/RampAnimator;->mTargetHlgValue:F

    iget v4, p0, Lcom/android/server/display/RampAnimator;->mCurrentValue:F

    cmpg-float v1, v1, v4

    if-gtz v1, :cond_6a

    iget v1, p0, Lcom/android/server/display/RampAnimator;->mCurrentValue:F

    cmpg-float v1, v1, v0

    if-gtz v1, :cond_6a

    .line 146
    :cond_68
    iput p2, p0, Lcom/android/server/display/RampAnimator;->mRate:F

    .line 149
    :cond_6a
    iget v1, p0, Lcom/android/server/display/RampAnimator;->mTargetHlgValue:F

    cmpl-float v1, v1, v0

    if-eqz v1, :cond_71

    move v3, v2

    :cond_71
    move v1, v3

    .line 150
    .local v1, "changed":Z
    iput v0, p0, Lcom/android/server/display/RampAnimator;->mTargetHlgValue:F

    .line 151
    iput p1, p0, Lcom/android/server/display/RampAnimator;->mTargetLinearValue:F

    .line 154
    iget-boolean v3, p0, Lcom/android/server/display/RampAnimator;->mAnimating:Z

    if-nez v3, :cond_8e

    iget v3, p0, Lcom/android/server/display/RampAnimator;->mCurrentValue:F

    cmpl-float v3, v0, v3

    if-eqz v3, :cond_8e

    .line 155
    iput-boolean v2, p0, Lcom/android/server/display/RampAnimator;->mAnimating:Z

    .line 156
    iget v2, p0, Lcom/android/server/display/RampAnimator;->mCurrentValue:F

    iput v2, p0, Lcom/android/server/display/RampAnimator;->mAnimatedValue:F

    .line 157
    iget-object v2, p0, Lcom/android/server/display/RampAnimator;->mClock:Lcom/android/server/display/RampAnimator$Clock;

    invoke-interface {v2}, Lcom/android/server/display/RampAnimator$Clock;->nanoTime()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/android/server/display/RampAnimator;->mLastFrameTimeNanos:J

    .line 160
    :cond_8e
    return v1

    .line 114
    .end local v1    # "changed":Z
    :goto_8f
    iget-boolean v1, p0, Lcom/android/server/display/RampAnimator;->mFirstTime:Z

    if-nez v1, :cond_99

    iget v1, p0, Lcom/android/server/display/RampAnimator;->mCurrentValue:F

    cmpl-float v1, v0, v1

    if-eqz v1, :cond_9a

    :cond_99
    goto :goto_9b

    .line 124
    :cond_9a
    return v3

    .line 115
    :goto_9b
    iput-boolean v3, p0, Lcom/android/server/display/RampAnimator;->mFirstTime:Z

    .line 116
    iput v4, p0, Lcom/android/server/display/RampAnimator;->mRate:F

    .line 117
    iput v0, p0, Lcom/android/server/display/RampAnimator;->mTargetHlgValue:F

    .line 118
    iput p1, p0, Lcom/android/server/display/RampAnimator;->mTargetLinearValue:F

    .line 119
    iput v0, p0, Lcom/android/server/display/RampAnimator;->mCurrentValue:F

    .line 120
    invoke-direct {p0, v0}, Lcom/android/server/display/RampAnimator;->setPropertyValue(F)V

    .line 121
    iput-boolean v3, p0, Lcom/android/server/display/RampAnimator;->mAnimating:Z

    .line 122
    return v2
.end method

.method private setPropertyValue(F)V
    .registers 5
    .param p1, "val"    # F

    .line 178
    .local p0, "this":Lcom/android/server/display/RampAnimator;, "Lcom/android/server/display/RampAnimator<TT;>;"
    iget v0, p0, Lcom/android/server/display/RampAnimator;->mTargetHlgValue:F

    cmpl-float v0, p1, v0

    if-nez v0, :cond_9

    iget v0, p0, Lcom/android/server/display/RampAnimator;->mTargetLinearValue:F

    goto :goto_d

    :cond_9
    invoke-static {p1}, Lcom/android/internal/display/BrightnessUtils;->convertGammaToLinear(F)F

    move-result v0

    .line 181
    .local v0, "linearVal":F
    :goto_d
    iget-object v1, p0, Lcom/android/server/display/RampAnimator;->mProperty:Landroid/util/FloatProperty;

    iget-object v2, p0, Lcom/android/server/display/RampAnimator;->mObject:Ljava/lang/Object;

    invoke-virtual {v1, v2, v0}, Landroid/util/FloatProperty;->setValue(Ljava/lang/Object;F)V

    .line 182
    return-void
.end method


# virtual methods
.method isAnimating()Z
    .registers 2

    .line 167
    .local p0, "this":Lcom/android/server/display/RampAnimator;, "Lcom/android/server/display/RampAnimator<TT;>;"
    iget-boolean v0, p0, Lcom/android/server/display/RampAnimator;->mAnimating:Z

    return v0
.end method

.method performNextAnimationStep(J)V
    .registers 4
    .param p1, "frameTimeNanos"    # J

    .line 185
    .local p0, "this":Lcom/android/server/display/RampAnimator;, "Lcom/android/server/display/RampAnimator<TT;>;"
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/display/RampAnimator;->performNextAnimationStep(JZ)V

    .line 186
    return-void
.end method

.method setAnimationTarget(FFZ)Z
    .registers 7
    .param p1, "targetLinear"    # F
    .param p2, "rate"    # F
    .param p3, "ignoreAnimationLimits"    # Z

    .line 100
    .local p0, "this":Lcom/android/server/display/RampAnimator;, "Lcom/android/server/display/RampAnimator<TT;>;"
    const/4 v0, 0x0

    if-eqz p3, :cond_5

    move v1, v0

    goto :goto_7

    :cond_5
    iget v1, p0, Lcom/android/server/display/RampAnimator;->mAnimationIncreaseMaxTimeSecs:F

    .line 101
    .local v1, "maxIncreaseTimeSecs":F
    :goto_7
    if-eqz p3, :cond_a

    goto :goto_c

    :cond_a
    iget v0, p0, Lcom/android/server/display/RampAnimator;->mAnimationDecreaseMaxTimeSecs:F

    .line 102
    .local v0, "maxDecreaseTimeSecs":F
    :goto_c
    invoke-direct {p0, p1, p2, v1, v0}, Lcom/android/server/display/RampAnimator;->setAnimationTarget(FFFF)Z

    move-result v2

    return v2
.end method

.method setAnimationTimeLimits(JJ)V
    .registers 10
    .param p1, "animationRampIncreaseMaxTimeMillis"    # J
    .param p3, "animationRampDecreaseMaxTimeMillis"    # J

    .line 80
    .local p0, "this":Lcom/android/server/display/RampAnimator;, "Lcom/android/server/display/RampAnimator<TT;>;"
    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    const/4 v3, 0x0

    const/high16 v4, 0x447a0000    # 1000.0f

    if-lez v2, :cond_c

    .line 81
    long-to-float v2, p1

    div-float/2addr v2, v4

    goto :goto_d

    :cond_c
    move v2, v3

    :goto_d
    iput v2, p0, Lcom/android/server/display/RampAnimator;->mAnimationIncreaseMaxTimeSecs:F

    .line 82
    cmp-long v0, p3, v0

    if-lez v0, :cond_17

    .line 83
    long-to-float v0, p3

    div-float v3, v0, v4

    goto :goto_18

    :cond_17
    nop

    :goto_18
    iput v3, p0, Lcom/android/server/display/RampAnimator;->mAnimationDecreaseMaxTimeSecs:F

    .line 84
    return-void
.end method

.method public setUnisocDisplayPowerController(Lcom/android/server/display/UnisocDisplayPowerController2;)V
    .registers 2
    .param p1, "controller"    # Lcom/android/server/display/UnisocDisplayPowerController2;

    .line 71
    .local p0, "this":Lcom/android/server/display/RampAnimator;, "Lcom/android/server/display/RampAnimator<TT;>;"
    iput-object p1, p0, Lcom/android/server/display/RampAnimator;->mUnisocDisplayPowerController2:Lcom/android/server/display/UnisocDisplayPowerController2;

    .line 72
    return-void
.end method
