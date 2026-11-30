.class public Landroid/window/BackTouchTracker;
.super Ljava/lang/Object;
.source "BackTouchTracker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/window/BackTouchTracker$TouchTrackerState;
    }
.end annotation


# static fields
.field private static final blacklist LINEAR_DISTANCE:I

.field private static final blacklist PREDICTIVE_BACK_LINEAR_DISTANCE_PROP:Ljava/lang/String; = "persist.wm.debug.predictive_back_linear_distance"


# instance fields
.field private blacklist mInitTouchX:F

.field private blacklist mInitTouchY:F

.field private blacklist mLatestTouchX:F

.field private blacklist mLatestTouchY:F

.field private blacklist mLatestVelocityX:F

.field private blacklist mLatestVelocityY:F

.field private blacklist mLinearDistance:F

.field private blacklist mMaxDistance:F

.field private blacklist mNonLinearFactor:F

.field private blacklist mShouldUpdateStartLocation:Z

.field private blacklist mStartThresholdX:F

.field private blacklist mState:Landroid/window/BackTouchTracker$TouchTrackerState;

.field private blacklist mSwipeEdge:I

.field private blacklist mTriggerBack:Z


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 34
    nop

    .line 35
    const-string/jumbo v0, "persist.wm.debug.predictive_back_linear_distance"

    const/4 v1, -0x1

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Landroid/window/BackTouchTracker;->LINEAR_DISTANCE:I

    .line 34
    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 2

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    sget v0, Landroid/window/BackTouchTracker;->LINEAR_DISTANCE:I

    int-to-float v0, v0

    iput v0, p0, Landroid/window/BackTouchTracker;->mLinearDistance:F

    .line 55
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/window/BackTouchTracker;->mShouldUpdateStartLocation:Z

    .line 56
    sget-object v0, Landroid/window/BackTouchTracker$TouchTrackerState;->INITIAL:Landroid/window/BackTouchTracker$TouchTrackerState;

    iput-object v0, p0, Landroid/window/BackTouchTracker;->mState:Landroid/window/BackTouchTracker$TouchTrackerState;

    return-void
.end method


# virtual methods
.method public blacklist createProgressEvent()Landroid/window/BackMotionEvent;
    .registers 3

    .line 168
    iget v0, p0, Landroid/window/BackTouchTracker;->mLatestTouchX:F

    invoke-virtual {p0, v0}, Landroid/window/BackTouchTracker;->getProgress(F)F

    move-result v0

    .line 169
    .local v0, "progress":F
    invoke-virtual {p0, v0}, Landroid/window/BackTouchTracker;->createProgressEvent(F)Landroid/window/BackMotionEvent;

    move-result-object v1

    return-object v1
.end method

.method public blacklist createProgressEvent(F)Landroid/window/BackMotionEvent;
    .registers 12
    .param p1, "progress"    # F

    .line 241
    new-instance v9, Landroid/window/BackMotionEvent;

    iget v1, p0, Landroid/window/BackTouchTracker;->mLatestTouchX:F

    iget v2, p0, Landroid/window/BackTouchTracker;->mLatestTouchY:F

    iget v4, p0, Landroid/window/BackTouchTracker;->mLatestVelocityX:F

    iget v5, p0, Landroid/window/BackTouchTracker;->mLatestVelocityY:F

    iget-boolean v6, p0, Landroid/window/BackTouchTracker;->mTriggerBack:Z

    iget v7, p0, Landroid/window/BackTouchTracker;->mSwipeEdge:I

    const/4 v8, 0x0

    move-object v0, v9

    move v3, p1

    invoke-direct/range {v0 .. v8}, Landroid/window/BackMotionEvent;-><init>(FFFFFZILandroid/view/RemoteAnimationTarget;)V

    return-object v9
.end method

.method public blacklist createStartEvent(Landroid/view/RemoteAnimationTarget;)Landroid/window/BackMotionEvent;
    .registers 12
    .param p1, "target"    # Landroid/view/RemoteAnimationTarget;

    .line 155
    new-instance v9, Landroid/window/BackMotionEvent;

    iget v1, p0, Landroid/window/BackTouchTracker;->mInitTouchX:F

    iget v2, p0, Landroid/window/BackTouchTracker;->mInitTouchY:F

    iget-boolean v6, p0, Landroid/window/BackTouchTracker;->mTriggerBack:Z

    iget v7, p0, Landroid/window/BackTouchTracker;->mSwipeEdge:I

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, v9

    move-object v8, p1

    invoke-direct/range {v0 .. v8}, Landroid/window/BackMotionEvent;-><init>(FFFFFZILandroid/view/RemoteAnimationTarget;)V

    return-object v9
.end method

.method public blacklist dump(Ljava/io/PrintWriter;Ljava/lang/String;)V
    .registers 5
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .param p2, "prefix"    # Ljava/lang/String;

    .line 266
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "BackTouchTracker state:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 267
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "  mState="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/window/BackTouchTracker;->mState:Landroid/window/BackTouchTracker$TouchTrackerState;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 268
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "  mTriggerBack="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Landroid/window/BackTouchTracker;->mTriggerBack:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 269
    return-void
.end method

.method public blacklist getLinearDistance()F
    .registers 2

    .line 232
    iget v0, p0, Landroid/window/BackTouchTracker;->mLinearDistance:F

    return v0
.end method

.method public blacklist getMaxDistance()F
    .registers 2

    .line 228
    iget v0, p0, Landroid/window/BackTouchTracker;->mMaxDistance:F

    return v0
.end method

.method public blacklist getNonLinearFactor()F
    .registers 2

    .line 236
    iget v0, p0, Landroid/window/BackTouchTracker;->mNonLinearFactor:F

    return v0
.end method

.method public blacklist getProgress(F)F
    .registers 16
    .param p1, "touchX"    # F

    .line 185
    iget-boolean v0, p0, Landroid/window/BackTouchTracker;->mTriggerBack:Z

    if-eqz v0, :cond_7

    iget v0, p0, Landroid/window/BackTouchTracker;->mInitTouchX:F

    goto :goto_9

    :cond_7
    iget v0, p0, Landroid/window/BackTouchTracker;->mStartThresholdX:F

    .line 187
    .local v0, "startX":F
    :goto_9
    iget v1, p0, Landroid/window/BackTouchTracker;->mSwipeEdge:I

    if-nez v1, :cond_10

    .line 188
    sub-float v1, p1, v0

    .local v1, "distance":F
    goto :goto_12

    .line 190
    .end local v1    # "distance":F
    :cond_10
    sub-float v1, v0, p1

    .line 192
    .restart local v1    # "distance":F
    :goto_12
    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 193
    .local v3, "deltaX":F
    iget v4, p0, Landroid/window/BackTouchTracker;->mLinearDistance:F

    .line 194
    .local v4, "linearDistance":F
    invoke-virtual {p0}, Landroid/window/BackTouchTracker;->getMaxDistance()F

    move-result v5

    .line 195
    .local v5, "maxDistance":F
    cmpl-float v6, v5, v2

    const/high16 v7, 0x3f800000    # 1.0f

    if-nez v6, :cond_25

    move v6, v7

    goto :goto_26

    :cond_25
    move v6, v5

    :goto_26
    move v5, v6

    .line 197
    cmpg-float v6, v4, v5

    if-gez v6, :cond_49

    .line 201
    sub-float v6, v5, v4

    .line 202
    .local v6, "nonLinearDistance":F
    iget v8, p0, Landroid/window/BackTouchTracker;->mNonLinearFactor:F

    mul-float/2addr v8, v6

    add-float/2addr v8, v4

    .line 204
    .local v8, "initialTarget":F
    cmpg-float v9, v3, v4

    if-gtz v9, :cond_37

    const/4 v9, 0x1

    goto :goto_38

    :cond_37
    const/4 v9, 0x0

    .line 205
    .local v9, "isLinear":Z
    :goto_38
    if-eqz v9, :cond_3d

    .line 206
    div-float v10, v3, v8

    .local v10, "progress":F
    goto :goto_48

    .line 208
    .end local v10    # "progress":F
    :cond_3d
    sub-float v10, v3, v4

    .line 209
    .local v10, "nonLinearDeltaX":F
    div-float v11, v10, v6

    .line 210
    .local v11, "nonLinearProgress":F
    invoke-static {v8, v5, v11}, Landroid/util/MathUtils;->lerp(FFF)F

    move-result v12

    .line 214
    .local v12, "currentTarget":F
    div-float v13, v3, v12

    move v10, v13

    .line 216
    .end local v6    # "nonLinearDistance":F
    .end local v8    # "initialTarget":F
    .end local v9    # "isLinear":Z
    .end local v11    # "nonLinearProgress":F
    .end local v12    # "currentTarget":F
    .local v10, "progress":F
    :goto_48
    goto :goto_4b

    .line 218
    .end local v10    # "progress":F
    :cond_49
    div-float v10, v3, v5

    .line 220
    .restart local v10    # "progress":F
    :goto_4b
    invoke-static {v10, v2, v7}, Landroid/util/MathUtils;->constrain(FFF)F

    move-result v2

    return v2
.end method

.method public blacklist getTriggerBack()Z
    .registers 2

    .line 90
    iget-boolean v0, p0, Landroid/window/BackTouchTracker;->mTriggerBack:Z

    return v0
.end method

.method public blacklist isActive()Z
    .registers 3

    .line 116
    iget-object v0, p0, Landroid/window/BackTouchTracker;->mState:Landroid/window/BackTouchTracker$TouchTrackerState;

    sget-object v1, Landroid/window/BackTouchTracker$TouchTrackerState;->ACTIVE:Landroid/window/BackTouchTracker$TouchTrackerState;

    if-ne v0, v1, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public blacklist isFinished()Z
    .registers 3

    .line 121
    iget-object v0, p0, Landroid/window/BackTouchTracker;->mState:Landroid/window/BackTouchTracker$TouchTrackerState;

    sget-object v1, Landroid/window/BackTouchTracker$TouchTrackerState;->FINISHED:Landroid/window/BackTouchTracker$TouchTrackerState;

    if-ne v0, v1, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public blacklist isInInitialState()Z
    .registers 3

    .line 111
    iget-object v0, p0, Landroid/window/BackTouchTracker;->mState:Landroid/window/BackTouchTracker$TouchTrackerState;

    sget-object v1, Landroid/window/BackTouchTracker$TouchTrackerState;->INITIAL:Landroid/window/BackTouchTracker$TouchTrackerState;

    if-ne v0, v1, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public blacklist reset()V
    .registers 3

    .line 144
    const/4 v0, 0x0

    iput v0, p0, Landroid/window/BackTouchTracker;->mInitTouchX:F

    .line 145
    iput v0, p0, Landroid/window/BackTouchTracker;->mInitTouchY:F

    .line 146
    iput v0, p0, Landroid/window/BackTouchTracker;->mStartThresholdX:F

    .line 147
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/window/BackTouchTracker;->mTriggerBack:Z

    .line 148
    sget-object v1, Landroid/window/BackTouchTracker$TouchTrackerState;->INITIAL:Landroid/window/BackTouchTracker$TouchTrackerState;

    iput-object v1, p0, Landroid/window/BackTouchTracker;->mState:Landroid/window/BackTouchTracker$TouchTrackerState;

    .line 149
    iput v0, p0, Landroid/window/BackTouchTracker;->mSwipeEdge:I

    .line 150
    iput-boolean v0, p0, Landroid/window/BackTouchTracker;->mShouldUpdateStartLocation:Z

    .line 151
    return-void
.end method

.method public blacklist setGestureStartLocation(FFI)V
    .registers 5
    .param p1, "touchX"    # F
    .param p2, "touchY"    # F
    .param p3, "swipeEdge"    # I

    .line 126
    iput p1, p0, Landroid/window/BackTouchTracker;->mInitTouchX:F

    .line 127
    iput p2, p0, Landroid/window/BackTouchTracker;->mInitTouchY:F

    .line 128
    iput p1, p0, Landroid/window/BackTouchTracker;->mLatestTouchX:F

    .line 129
    iput p2, p0, Landroid/window/BackTouchTracker;->mLatestTouchY:F

    .line 130
    iput p3, p0, Landroid/window/BackTouchTracker;->mSwipeEdge:I

    .line 131
    iget v0, p0, Landroid/window/BackTouchTracker;->mInitTouchX:F

    iput v0, p0, Landroid/window/BackTouchTracker;->mStartThresholdX:F

    .line 132
    return-void
.end method

.method public blacklist setProgressThresholds(FFF)V
    .registers 5
    .param p1, "linearDistance"    # F
    .param p2, "maxDistance"    # F
    .param p3, "nonLinearFactor"    # F

    .line 255
    sget v0, Landroid/window/BackTouchTracker;->LINEAR_DISTANCE:I

    if-ltz v0, :cond_a

    .line 256
    sget v0, Landroid/window/BackTouchTracker;->LINEAR_DISTANCE:I

    int-to-float v0, v0

    iput v0, p0, Landroid/window/BackTouchTracker;->mLinearDistance:F

    goto :goto_c

    .line 258
    :cond_a
    iput p1, p0, Landroid/window/BackTouchTracker;->mLinearDistance:F

    .line 260
    :goto_c
    iput p2, p0, Landroid/window/BackTouchTracker;->mMaxDistance:F

    .line 261
    iput p3, p0, Landroid/window/BackTouchTracker;->mNonLinearFactor:F

    .line 262
    return-void
.end method

.method public blacklist setShouldUpdateStartLocation(Z)V
    .registers 2
    .param p1, "shouldUpdate"    # Z

    .line 101
    iput-boolean p1, p0, Landroid/window/BackTouchTracker;->mShouldUpdateStartLocation:Z

    .line 102
    return-void
.end method

.method public blacklist setState(Landroid/window/BackTouchTracker$TouchTrackerState;)V
    .registers 2
    .param p1, "state"    # Landroid/window/BackTouchTracker$TouchTrackerState;

    .line 106
    iput-object p1, p0, Landroid/window/BackTouchTracker;->mState:Landroid/window/BackTouchTracker$TouchTrackerState;

    .line 107
    return-void
.end method

.method public blacklist setTriggerBack(Z)V
    .registers 3
    .param p1, "triggerBack"    # Z

    .line 82
    iget-boolean v0, p0, Landroid/window/BackTouchTracker;->mTriggerBack:Z

    if-eq v0, p1, :cond_a

    if-nez p1, :cond_a

    .line 83
    iget v0, p0, Landroid/window/BackTouchTracker;->mLatestTouchX:F

    iput v0, p0, Landroid/window/BackTouchTracker;->mStartThresholdX:F

    .line 85
    :cond_a
    iput-boolean p1, p0, Landroid/window/BackTouchTracker;->mTriggerBack:Z

    .line 86
    return-void
.end method

.method public blacklist shouldUpdateStartLocation()Z
    .registers 2

    .line 96
    iget-boolean v0, p0, Landroid/window/BackTouchTracker;->mShouldUpdateStartLocation:Z

    return v0
.end method

.method public blacklist update(FFFF)V
    .registers 8
    .param p1, "touchX"    # F
    .param p2, "touchY"    # F
    .param p3, "velocityX"    # F
    .param p4, "velocityY"    # F

    .line 66
    iget v0, p0, Landroid/window/BackTouchTracker;->mStartThresholdX:F

    cmpg-float v0, p1, v0

    const/4 v1, 0x1

    if-gez v0, :cond_b

    iget v0, p0, Landroid/window/BackTouchTracker;->mSwipeEdge:I

    if-eqz v0, :cond_15

    :cond_b
    iget v0, p0, Landroid/window/BackTouchTracker;->mStartThresholdX:F

    cmpl-float v0, p1, v0

    if-lez v0, :cond_33

    iget v0, p0, Landroid/window/BackTouchTracker;->mSwipeEdge:I

    if-ne v0, v1, :cond_33

    .line 68
    :cond_15
    iput p1, p0, Landroid/window/BackTouchTracker;->mStartThresholdX:F

    .line 69
    iget v0, p0, Landroid/window/BackTouchTracker;->mSwipeEdge:I

    if-nez v0, :cond_23

    iget v0, p0, Landroid/window/BackTouchTracker;->mStartThresholdX:F

    iget v2, p0, Landroid/window/BackTouchTracker;->mInitTouchX:F

    cmpg-float v0, v0, v2

    if-ltz v0, :cond_2f

    :cond_23
    iget v0, p0, Landroid/window/BackTouchTracker;->mSwipeEdge:I

    if-ne v0, v1, :cond_33

    iget v0, p0, Landroid/window/BackTouchTracker;->mStartThresholdX:F

    iget v1, p0, Landroid/window/BackTouchTracker;->mInitTouchX:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_33

    .line 71
    :cond_2f
    iget v0, p0, Landroid/window/BackTouchTracker;->mStartThresholdX:F

    iput v0, p0, Landroid/window/BackTouchTracker;->mInitTouchX:F

    .line 74
    :cond_33
    iput p1, p0, Landroid/window/BackTouchTracker;->mLatestTouchX:F

    .line 75
    iput p2, p0, Landroid/window/BackTouchTracker;->mLatestTouchY:F

    .line 76
    iput p3, p0, Landroid/window/BackTouchTracker;->mLatestVelocityX:F

    .line 77
    iput p4, p0, Landroid/window/BackTouchTracker;->mLatestVelocityY:F

    .line 78
    return-void
.end method

.method public blacklist updateStartLocation()V
    .registers 2

    .line 136
    iget v0, p0, Landroid/window/BackTouchTracker;->mLatestTouchX:F

    iput v0, p0, Landroid/window/BackTouchTracker;->mInitTouchX:F

    .line 137
    iget v0, p0, Landroid/window/BackTouchTracker;->mLatestTouchY:F

    iput v0, p0, Landroid/window/BackTouchTracker;->mInitTouchY:F

    .line 138
    iget v0, p0, Landroid/window/BackTouchTracker;->mInitTouchX:F

    iput v0, p0, Landroid/window/BackTouchTracker;->mStartThresholdX:F

    .line 139
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/window/BackTouchTracker;->mShouldUpdateStartLocation:Z

    .line 140
    return-void
.end method
