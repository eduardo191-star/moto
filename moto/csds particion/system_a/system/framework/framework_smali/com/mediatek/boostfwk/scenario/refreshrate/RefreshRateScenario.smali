.class public Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;
.super Lcom/mediatek/boostfwk/scenario/BasicScenario;
.source "RefreshRateScenario.java"


# instance fields
.field private blacklist mActivityName:Ljava/lang/String;

.field private blacklist mContext:Landroid/content/Context;

.field private blacklist mCurrentDeltaDistance:D

.field private blacklist mCurrentDeltaTime:D

.field private blacklist mCurrentDistance:D

.field private blacklist mCurrentDistanceLower:F

.field private blacklist mCurrentFlingState:I

.field private blacklist mCurrentOffsetTime:F

.field private blacklist mCurrentRefreshRate:I

.field private blacklist mCurrentTime:J

.field private blacklist mCurrentVelocity:F

.field private blacklist mDistanceCoef:F

.field private blacklist mFlingFriction:F

.field private blacklist mFlingRefreshRateChangeIndex:I

.field private blacklist mFlingRefreshRateChangeTimeOffset:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mFlingRefreshRateVSyncTime:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mFrameId:J

.field private blacklist mHasVideo:Z

.field private blacklist mIsActivityStopped:Z

.field private blacklist mIsChangingRefreshRate:Z

.field private blacklist mIsListScrollStateListening:Z

.field private blacklist mIsRefreshRateChangeEnabledWhenFling:Z

.field private blacklist mIsRefreshRateChangeNotFinish:Z

.field private blacklist mIsSmoothFlingEnabled:Z

.field private blacklist mIsVariableRefreshRateEnabled:Z

.field private blacklist mLastCurrentTime:J

.field private blacklist mLastFlingFinishTime:J

.field private blacklist mLastOrigintTime:J

.field private blacklist mLastTouchDownTime:J

.field private blacklist mObject:Ljava/lang/Object;

.field private blacklist mOriginalSplinePosition:[F

.field private blacklist mOriginalSplineTime:[F

.field private blacklist mPhysicalCoeff:F

.field private blacklist mPkgName:Ljava/lang/String;

.field private blacklist mRealSplinePosition:[F

.field private blacklist mScenarioAction:I

.field private blacklist mScenarioId:I

.field private blacklist mSplineDistance:I

.field private blacklist mSplineDuration:I

.field private blacklist mSplineFlingDistance:D

.field private blacklist mTotalOffsetTime:F


# direct methods
.method public constructor blacklist <init>(IILandroid/content/Context;)V
    .registers 7
    .param p1, "scenario"    # I
    .param p2, "action"    # I
    .param p3, "context"    # Landroid/content/Context;

    .line 101
    invoke-direct {p0}, Lcom/mediatek/boostfwk/scenario/BasicScenario;-><init>()V

    .line 72
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mIsSmoothFlingEnabled:Z

    .line 73
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mIsVariableRefreshRateEnabled:Z

    .line 74
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mHasVideo:Z

    .line 77
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mIsRefreshRateChangeEnabledWhenFling:Z

    .line 78
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mIsListScrollStateListening:Z

    .line 79
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mIsRefreshRateChangeNotFinish:Z

    .line 80
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mIsChangingRefreshRate:Z

    .line 81
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mLastFlingFinishTime:J

    .line 82
    iput-wide v1, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mLastTouchDownTime:J

    .line 86
    const-wide/16 v1, -0x1

    iput-wide v1, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mFrameId:J

    .line 87
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mIsActivityStopped:Z

    .line 102
    iput p1, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mScenario:I

    .line 103
    iput p2, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mScenarioAction:I

    .line 104
    iput-object p3, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mContext:Landroid/content/Context;

    .line 105
    return-void
.end method

.method public constructor blacklist <init>(IILjava/lang/String;Landroid/content/Context;)V
    .registers 8
    .param p1, "scenario"    # I
    .param p2, "action"    # I
    .param p3, "packageName"    # Ljava/lang/String;
    .param p4, "context"    # Landroid/content/Context;

    .line 94
    invoke-direct {p0}, Lcom/mediatek/boostfwk/scenario/BasicScenario;-><init>()V

    .line 72
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mIsSmoothFlingEnabled:Z

    .line 73
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mIsVariableRefreshRateEnabled:Z

    .line 74
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mHasVideo:Z

    .line 77
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mIsRefreshRateChangeEnabledWhenFling:Z

    .line 78
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mIsListScrollStateListening:Z

    .line 79
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mIsRefreshRateChangeNotFinish:Z

    .line 80
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mIsChangingRefreshRate:Z

    .line 81
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mLastFlingFinishTime:J

    .line 82
    iput-wide v1, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mLastTouchDownTime:J

    .line 86
    const-wide/16 v1, -0x1

    iput-wide v1, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mFrameId:J

    .line 87
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mIsActivityStopped:Z

    .line 95
    iput p1, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mScenario:I

    .line 96
    iput p2, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mScenarioAction:I

    .line 97
    iput-object p4, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mContext:Landroid/content/Context;

    .line 98
    iput-object p3, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mPkgName:Ljava/lang/String;

    .line 99
    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;

    .line 89
    invoke-direct {p0}, Lcom/mediatek/boostfwk/scenario/BasicScenario;-><init>()V

    .line 72
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mIsSmoothFlingEnabled:Z

    .line 73
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mIsVariableRefreshRateEnabled:Z

    .line 74
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mHasVideo:Z

    .line 77
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mIsRefreshRateChangeEnabledWhenFling:Z

    .line 78
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mIsListScrollStateListening:Z

    .line 79
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mIsRefreshRateChangeNotFinish:Z

    .line 80
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mIsChangingRefreshRate:Z

    .line 81
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mLastFlingFinishTime:J

    .line 82
    iput-wide v1, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mLastTouchDownTime:J

    .line 86
    const-wide/16 v1, -0x1

    iput-wide v1, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mFrameId:J

    .line 87
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mIsActivityStopped:Z

    .line 90
    iput-object p1, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mContext:Landroid/content/Context;

    .line 91
    const/4 v0, 0x6

    iput v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mScenario:I

    .line 92
    return-void
.end method


# virtual methods
.method public blacklist getCurrentDeltaDistance()D
    .registers 3

    .line 157
    iget-wide v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mCurrentDeltaDistance:D

    return-wide v0
.end method

.method public blacklist getCurrentDeltaTime()D
    .registers 3

    .line 185
    iget-wide v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mCurrentDeltaTime:D

    return-wide v0
.end method

.method public blacklist getCurrentDistance()D
    .registers 3

    .line 148
    iget-wide v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mCurrentDistance:D

    return-wide v0
.end method

.method public blacklist getCurrentFlingState()I
    .registers 2

    .line 307
    iget v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mCurrentFlingState:I

    return v0
.end method

.method public blacklist getCurrentOffsetTime()F
    .registers 2

    .line 350
    iget v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mCurrentOffsetTime:F

    return v0
.end method

.method public blacklist getCurrentRefreshrate()I
    .registers 2

    .line 208
    iget v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mCurrentRefreshRate:I

    return v0
.end method

.method public blacklist getCurrentTime()J
    .registers 3

    .line 166
    iget-wide v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mCurrentTime:J

    return-wide v0
.end method

.method public blacklist getCurrentVelocity()F
    .registers 2

    .line 130
    iget v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mCurrentVelocity:F

    return v0
.end method

.method public blacklist getDistanceCoef()F
    .registers 2

    .line 400
    iget v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mDistanceCoef:F

    return v0
.end method

.method public blacklist getFlingFriction()F
    .registers 2

    .line 244
    iget v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mFlingFriction:F

    return v0
.end method

.method public blacklist getFlingRefreshRateChangeIndex()I
    .registers 2

    .line 293
    iget v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mFlingRefreshRateChangeIndex:I

    return v0
.end method

.method public blacklist getFlingRefreshRateChangeTimeOffset()Ljava/util/ArrayList;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    .line 422
    iget-object v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mFlingRefreshRateChangeTimeOffset:Ljava/util/ArrayList;

    return-object v0
.end method

.method public blacklist getFlingRefreshRateVSyncTime()Ljava/util/ArrayList;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    .line 432
    iget-object v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mFlingRefreshRateVSyncTime:Ljava/util/ArrayList;

    return-object v0
.end method

.method public blacklist getFrameId()J
    .registers 3

    .line 442
    iget-wide v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mFrameId:J

    return-wide v0
.end method

.method public blacklist getLastCurrentTime()J
    .registers 3

    .line 175
    iget-wide v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mLastCurrentTime:J

    return-wide v0
.end method

.method public blacklist getLastFlingFinishTime()J
    .registers 3

    .line 382
    iget-wide v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mLastFlingFinishTime:J

    return-wide v0
.end method

.method public blacklist getLastOriginTime()J
    .registers 3

    .line 199
    iget-wide v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mLastOrigintTime:J

    return-wide v0
.end method

.method public blacklist getLastTouchDownTime()J
    .registers 3

    .line 391
    iget-wide v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mLastTouchDownTime:J

    return-wide v0
.end method

.method public blacklist getListScrollStateListening()Z
    .registers 2

    .line 331
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mIsListScrollStateListening:Z

    return v0
.end method

.method public blacklist getOriginalSplinePosition()[F
    .registers 2

    .line 262
    iget-object v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mOriginalSplinePosition:[F

    return-object v0
.end method

.method public blacklist getOriginalSplineTime()[F
    .registers 2

    .line 271
    iget-object v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mOriginalSplineTime:[F

    return-object v0
.end method

.method public blacklist getPhysicalCoeff()F
    .registers 2

    .line 253
    iget v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mPhysicalCoeff:F

    return v0
.end method

.method public blacklist getRealSplinePosition()[F
    .registers 2

    .line 280
    iget-object v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mRealSplinePosition:[F

    return-object v0
.end method

.method public blacklist getRefreshRateChangeEnabledWhenFling()Z
    .registers 2

    .line 322
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mIsRefreshRateChangeEnabledWhenFling:Z

    return v0
.end method

.method public blacklist getRefreshRateChangeNotFinish()Z
    .registers 2

    .line 341
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mIsRefreshRateChangeNotFinish:Z

    return v0
.end method

.method public blacklist getScenarioAction()I
    .registers 2

    .line 139
    iget v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mScenarioAction:I

    return v0
.end method

.method public blacklist getScenarioContext()Landroid/content/Context;
    .registers 2

    .line 108
    iget-object v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method public blacklist getScenarioID()I
    .registers 2

    .line 373
    iget v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mScenarioId:I

    return v0
.end method

.method public blacklist getScenarioObj()Ljava/lang/Object;
    .registers 2

    .line 112
    iget-object v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mObject:Ljava/lang/Object;

    return-object v0
.end method

.method public blacklist getSmoothFlingEnabled()Z
    .registers 2

    .line 289
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mIsSmoothFlingEnabled:Z

    return v0
.end method

.method public blacklist getSplineDistance()I
    .registers 2

    .line 235
    iget v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mSplineDistance:I

    return v0
.end method

.method public blacklist getSplineDuration()I
    .registers 2

    .line 217
    iget v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mSplineDuration:I

    return v0
.end method

.method public blacklist getSplineFlingDistance()D
    .registers 3

    .line 226
    iget-wide v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mSplineFlingDistance:D

    return-wide v0
.end method

.method public blacklist getTotalOffsetTime()F
    .registers 2

    .line 359
    iget v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mTotalOffsetTime:F

    return v0
.end method

.method public blacklist getVariableRefreshRateEnabled()Z
    .registers 2

    .line 121
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mIsVariableRefreshRateEnabled:Z

    return v0
.end method

.method public blacklist hasVideo()Z
    .registers 2

    .line 409
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mHasVideo:Z

    return v0
.end method

.method public blacklist increaseFlingRefreshRateChangeIndex()Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;
    .registers 2

    .line 302
    iget v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mFlingRefreshRateChangeIndex:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mFlingRefreshRateChangeIndex:I

    .line 303
    return-object p0
.end method

.method public blacklist increaseTotalOffsetTime(F)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;
    .registers 3
    .param p1, "totalOffsetTime"    # F

    .line 354
    iget v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mTotalOffsetTime:F

    add-float/2addr v0, p1

    iput v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mTotalOffsetTime:F

    .line 355
    return-object p0
.end method

.method public blacklist isActivityStopped()Z
    .registers 2

    .line 455
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mIsActivityStopped:Z

    return v0
.end method

.method public blacklist isChangingRefreshRate()Z
    .registers 2

    .line 413
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mIsChangingRefreshRate:Z

    return v0
.end method

.method public blacklist resetTotalOffsetTime()Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;
    .registers 2

    .line 363
    const/4 v0, 0x0

    iput v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mTotalOffsetTime:F

    .line 364
    return-object p0
.end method

.method public blacklist setActivityStopped(Z)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;
    .registers 2
    .param p1, "isActivityStopped"    # Z

    .line 450
    iput-boolean p1, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mIsActivityStopped:Z

    .line 451
    return-object p0
.end method

.method public blacklist setCurrentDeltaDistance(D)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;
    .registers 3
    .param p1, "currentDeltaDistance"    # D

    .line 152
    iput-wide p1, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mCurrentDeltaDistance:D

    .line 153
    return-object p0
.end method

.method public blacklist setCurrentDeltaTime(D)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;
    .registers 3
    .param p1, "currentDeltaTime"    # D

    .line 180
    iput-wide p1, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mCurrentDeltaTime:D

    .line 181
    return-object p0
.end method

.method public blacklist setCurrentDistance(D)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;
    .registers 3
    .param p1, "currentDistance"    # D

    .line 143
    iput-wide p1, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mCurrentDistance:D

    .line 144
    return-object p0
.end method

.method public blacklist setCurrentDistanceLower(F)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;
    .registers 3
    .param p1, "distanceResult"    # F

    .line 189
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iput v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mCurrentDistanceLower:F

    .line 190
    return-object p0
.end method

.method public blacklist setCurrentFlingState(I)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;
    .registers 2
    .param p1, "currentFlingState"    # I

    .line 311
    iput p1, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mCurrentFlingState:I

    .line 312
    return-object p0
.end method

.method public blacklist setCurrentOffsetTime(F)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;
    .registers 2
    .param p1, "currentOffsetTime"    # F

    .line 345
    iput p1, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mCurrentOffsetTime:F

    .line 346
    return-object p0
.end method

.method public blacklist setCurrentRefreshrate(I)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;
    .registers 3
    .param p1, "currentRefreshRate"    # I

    .line 203
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result v0

    iput v0, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mCurrentRefreshRate:I

    .line 204
    return-object p0
.end method

.method public blacklist setCurrentTime(J)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;
    .registers 3
    .param p1, "currentTime"    # J

    .line 161
    iput-wide p1, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mCurrentTime:J

    .line 162
    return-object p0
.end method

.method public blacklist setCurrentVelocity(F)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;
    .registers 2
    .param p1, "currentVelocity"    # F

    .line 125
    iput p1, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mCurrentVelocity:F

    .line 126
    return-object p0
.end method

.method public blacklist setDistanceCoef(F)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;
    .registers 2
    .param p1, "distanceCoef"    # F

    .line 395
    iput p1, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mDistanceCoef:F

    .line 396
    return-object p0
.end method

.method public blacklist setFlingFriction(F)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;
    .registers 2
    .param p1, "flingFriction"    # F

    .line 239
    iput p1, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mFlingFriction:F

    .line 240
    return-object p0
.end method

.method public blacklist setFlingRefreshRateChangeIndex(I)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;
    .registers 2
    .param p1, "flingRefreshRateChangeIndex"    # I

    .line 297
    iput p1, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mFlingRefreshRateChangeIndex:I

    .line 298
    return-object p0
.end method

.method public blacklist setFlingRefreshRateChangeTimeOffset(Ljava/util/ArrayList;)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Float;",
            ">;)",
            "Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;"
        }
    .end annotation

    .line 427
    .local p1, "flingRefreshRateChangeTimeOffset":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Float;>;"
    iput-object p1, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mFlingRefreshRateChangeTimeOffset:Ljava/util/ArrayList;

    .line 428
    return-object p0
.end method

.method public blacklist setFlingRefreshRateVSyncTime(Ljava/util/ArrayList;)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Float;",
            ">;)",
            "Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;"
        }
    .end annotation

    .line 437
    .local p1, "flingRefreshRateVSyncTime":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Float;>;"
    iput-object p1, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mFlingRefreshRateVSyncTime:Ljava/util/ArrayList;

    .line 438
    return-object p0
.end method

.method public blacklist setFrameId(J)V
    .registers 3
    .param p1, "frameId"    # J

    .line 446
    iput-wide p1, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mFrameId:J

    .line 447
    return-void
.end method

.method public blacklist setHasVideo(Z)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;
    .registers 2
    .param p1, "hasVideo"    # Z

    .line 404
    iput-boolean p1, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mHasVideo:Z

    .line 405
    return-object p0
.end method

.method public blacklist setIsChangingRefreshRate(Z)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;
    .registers 2
    .param p1, "isChangingRefreshRate"    # Z

    .line 417
    iput-boolean p1, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mIsChangingRefreshRate:Z

    .line 418
    return-object p0
.end method

.method public blacklist setLastCurrentTime(J)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;
    .registers 3
    .param p1, "lastCurrentTime"    # J

    .line 170
    iput-wide p1, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mLastCurrentTime:J

    .line 171
    return-object p0
.end method

.method public blacklist setLastFlingFinishTime(J)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;
    .registers 3
    .param p1, "lastFlingFinishTime"    # J

    .line 377
    iput-wide p1, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mLastFlingFinishTime:J

    .line 378
    return-object p0
.end method

.method public blacklist setLastOriginTime(J)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;
    .registers 3
    .param p1, "lastOriginTime"    # J

    .line 194
    iput-wide p1, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mLastOrigintTime:J

    .line 195
    return-object p0
.end method

.method public blacklist setLastTouchDownTime(J)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;
    .registers 3
    .param p1, "lastTouchDownTime"    # J

    .line 386
    iput-wide p1, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mLastTouchDownTime:J

    .line 387
    return-object p0
.end method

.method public blacklist setListScrollStateListening(Z)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;
    .registers 2
    .param p1, "isListScrollStateListening"    # Z

    .line 326
    iput-boolean p1, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mIsListScrollStateListening:Z

    .line 327
    return-object p0
.end method

.method public blacklist setOriginalSplinePosition([F)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;
    .registers 2
    .param p1, "splinePosition"    # [F

    .line 257
    iput-object p1, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mOriginalSplinePosition:[F

    .line 258
    return-object p0
.end method

.method public blacklist setOriginalSplineTime([F)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;
    .registers 2
    .param p1, "splineTime"    # [F

    .line 266
    iput-object p1, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mOriginalSplineTime:[F

    .line 267
    return-object p0
.end method

.method public blacklist setPhysicalCoeff(F)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;
    .registers 2
    .param p1, "flingFriction"    # F

    .line 248
    iput p1, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mPhysicalCoeff:F

    .line 249
    return-object p0
.end method

.method public blacklist setRealSplinePosition([F)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;
    .registers 2
    .param p1, "realSplinePosition"    # [F

    .line 275
    iput-object p1, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mRealSplinePosition:[F

    .line 276
    return-object p0
.end method

.method public blacklist setRefreshRateChangeEnabledWhenFling(Z)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;
    .registers 2
    .param p1, "isRefreshRateChangeEnabledWhenFling"    # Z

    .line 317
    iput-boolean p1, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mIsRefreshRateChangeEnabledWhenFling:Z

    .line 318
    return-object p0
.end method

.method public blacklist setRefreshRateChangeNotFinish(Z)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;
    .registers 2
    .param p1, "isRefreshRateChangeNotFinish"    # Z

    .line 336
    iput-boolean p1, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mIsRefreshRateChangeNotFinish:Z

    .line 337
    return-object p0
.end method

.method public blacklist setScenarioAction(I)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;
    .registers 2
    .param p1, "scenarioAction"    # I

    .line 134
    iput p1, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mScenarioAction:I

    .line 135
    return-object p0
.end method

.method public blacklist setScenarioID(I)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;
    .registers 2
    .param p1, "id"    # I

    .line 368
    iput p1, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mScenarioId:I

    .line 369
    return-object p0
.end method

.method public blacklist setSmoothFlingEnabled(Z)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;
    .registers 2
    .param p1, "isSmoothFlingEnabled"    # Z

    .line 284
    iput-boolean p1, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mIsSmoothFlingEnabled:Z

    .line 285
    return-object p0
.end method

.method public blacklist setSplineDistance(I)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;
    .registers 2
    .param p1, "splineDistance"    # I

    .line 230
    iput p1, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mSplineDistance:I

    .line 231
    return-object p0
.end method

.method public blacklist setSplineDuration(I)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;
    .registers 2
    .param p1, "splineDuration"    # I

    .line 212
    iput p1, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mSplineDuration:I

    .line 213
    return-object p0
.end method

.method public blacklist setSplineFlingDistance(D)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;
    .registers 3
    .param p1, "splineFlingDistance"    # D

    .line 221
    iput-wide p1, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mSplineFlingDistance:D

    .line 222
    return-object p0
.end method

.method public blacklist setVariableRefreshRateEnabled(Z)Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;
    .registers 2
    .param p1, "isVariableRefreshRateEnabled"    # Z

    .line 116
    iput-boolean p1, p0, Lcom/mediatek/boostfwk/scenario/refreshrate/RefreshRateScenario;->mIsVariableRefreshRateEnabled:Z

    .line 117
    return-object p0
.end method
