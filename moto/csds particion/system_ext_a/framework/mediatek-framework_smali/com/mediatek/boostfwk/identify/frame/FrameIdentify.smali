.class public Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;
.super Lcom/mediatek/boostfwk/identify/BaseIdentify;
.source "FrameIdentify.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/boostfwk/identify/frame/FrameIdentify$FrameStateListener;
    }
.end annotation


# static fields
.field private static final blacklist BOOST_FWK_VERSION:I

.field private static final blacklist TAG:Ljava/lang/String; = "FrameIdentify"

.field private static blacklist mFrameIntervalMs:J

.field private static blacklist mIsDoFrameBegin:Z

.field private static blacklist mIsOnVsyncCheck:Z

.field private static blacklist mLimitVsyncTime:J

.field private static blacklist mRefreshRate:F

.field private static blacklist sInstance:Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;

.field private static blacklist slock:Ljava/lang/Object;


# instance fields
.field private blacklist mFramePolicy:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;

.field private blacklist mFrameStateListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mediatek/boostfwk/identify/frame/FrameIdentify$FrameStateListener;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mScrollingFramePrefetcher:Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 70
    const/4 v0, 0x0

    sput-object v0, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->sInstance:Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;

    .line 71
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->slock:Ljava/lang/Object;

    .line 72
    const/4 v0, 0x0

    sput-boolean v0, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->mIsOnVsyncCheck:Z

    .line 73
    sput-boolean v0, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->mIsDoFrameBegin:Z

    .line 75
    const/4 v0, 0x0

    sput v0, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->mRefreshRate:F

    .line 76
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->mFrameIntervalMs:J

    .line 77
    sput-wide v0, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->mLimitVsyncTime:J

    .line 78
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v0

    sput v0, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->BOOST_FWK_VERSION:I

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 3

    .line 94
    invoke-direct {p0}, Lcom/mediatek/boostfwk/identify/BaseIdentify;-><init>()V

    .line 79
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->mFramePolicy:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;

    .line 80
    iput-object v0, p0, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->mScrollingFramePrefetcher:Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;

    .line 81
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->mFrameStateListeners:Ljava/util/List;

    .line 95
    iget-object v0, p0, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->mFramePolicy:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;

    if-nez v0, :cond_31

    .line 96
    sget v0, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->BOOST_FWK_VERSION:I

    const/4 v1, 0x4

    if-lt v0, v1, :cond_1f

    .line 97
    invoke-static {}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;->getInstance()Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->mFramePolicy:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;

    goto :goto_31

    .line 98
    :cond_1f
    sget v0, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->BOOST_FWK_VERSION:I

    const/4 v1, 0x2

    if-lt v0, v1, :cond_2b

    .line 99
    invoke-static {}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;->getInstance()Lcom/mediatek/boostfwk/policy/frame/FramePolicyV2;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->mFramePolicy:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;

    goto :goto_31

    .line 101
    :cond_2b
    invoke-static {}, Lcom/mediatek/boostfwk/policy/frame/FramePolicy;->getInstance()Lcom/mediatek/boostfwk/policy/frame/FramePolicy;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->mFramePolicy:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;

    .line 104
    :cond_31
    :goto_31
    iget-object v0, p0, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->mScrollingFramePrefetcher:Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;

    if-nez v0, :cond_3b

    .line 105
    invoke-static {}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->getInstance()Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->mScrollingFramePrefetcher:Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;

    .line 107
    :cond_3b
    return-void
.end method

.method private blacklist boostBeginEndCheck(I)Z
    .registers 3
    .param p1, "status"    # I

    .line 270
    if-nez p1, :cond_4

    const/4 v0, 0x1

    goto :goto_5

    :cond_4
    const/4 v0, 0x0

    :goto_5
    return v0
.end method

.method private blacklist checkStartFrameTracking(Ljava/lang/String;)V
    .registers 5
    .param p1, "pkgName"    # Ljava/lang/String;

    .line 192
    invoke-static {}, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->getInstance()Lcom/mediatek/boostfwk/policy/frame/FrameDecision;

    move-result-object v0

    .line 193
    .local v0, "decision":Lcom/mediatek/boostfwk/policy/frame/FrameDecision;
    if-eqz p1, :cond_2d

    const-string v1, ""

    if-eq p1, v1, :cond_2d

    const-string v1, "android"

    invoke-virtual {v1, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d

    .line 194
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v1

    const/4 v2, 0x3

    if-ne v1, v2, :cond_2d

    sget-object v1, Lcom/mediatek/boostfwk/utils/Config;->FRAME_TRACKING_LIST:Ljava/util/ArrayList;

    .line 195
    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2d

    .line 196
    const-string v1, "FrameIdentify"

    invoke-static {v1, p1}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 197
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->setStartFrameTracking(Z)V

    .line 198
    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->setStartListenFrameHint(Z)V

    .line 200
    :cond_2d
    return-void
.end method

.method private blacklist doFrameCheck(IJLcom/mediatek/boostfwk/scenario/frame/FrameScenario;)V
    .registers 16
    .param p1, "status"    # I
    .param p2, "frameId"    # J
    .param p4, "scenario"    # Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    .line 203
    invoke-direct {p0}, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->doFrameInit()Z

    move-result v0

    .line 204
    .local v0, "init":Z
    invoke-static {}, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->getInstance()Lcom/mediatek/boostfwk/policy/frame/FrameDecision;

    move-result-object v1

    .line 205
    .local v1, "frameDecision":Lcom/mediatek/boostfwk/policy/frame/FrameDecision;
    sget v2, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->BOOST_FWK_VERSION:I

    const/4 v3, 0x1

    if-le v2, v3, :cond_30

    .line 206
    if-nez v0, :cond_17

    invoke-virtual {v1}, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->isEnableFrameTracking()Z

    move-result v2

    if-eqz v2, :cond_16

    goto :goto_17

    :cond_16
    const/4 v3, 0x0

    :cond_17
    :goto_17
    invoke-virtual {p4, v3}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setIsListenFrameHint(Z)V

    .line 207
    invoke-static {}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->getInstance()Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->getFling()Z

    move-result v2

    invoke-virtual {p4, v2}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setFling(Z)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    .line 208
    sget-boolean v2, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->FEATURE_ENABLE:Z

    invoke-virtual {p4, v2}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setSFPEnable(Z)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v2

    sget-boolean v3, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->PRE_ANIM_ENABLE:Z

    .line 209
    invoke-virtual {v2, v3}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setPreAnimEnable(Z)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    .line 211
    :cond_30
    invoke-direct {p0, p1}, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->boostBeginEndCheck(I)Z

    move-result v2

    sput-boolean v2, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->mIsOnVsyncCheck:Z

    .line 214
    sget v2, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->BOOST_FWK_VERSION:I

    const/4 v3, 0x2

    if-le v2, v3, :cond_47

    .line 215
    sget-boolean v2, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->mIsOnVsyncCheck:Z

    if-nez v2, :cond_42

    .line 216
    invoke-virtual {p4}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->resetTraversalCallbackCount()V

    .line 218
    :cond_42
    sget-boolean v2, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->mIsOnVsyncCheck:Z

    invoke-virtual {v1, v2, p2, p3}, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->onDoFrame(ZJ)V

    .line 223
    :cond_47
    if-eqz v0, :cond_59

    .line 224
    iget-object v3, p0, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->mFramePolicy:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;

    sget-boolean v4, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->mIsOnVsyncCheck:Z

    .line 225
    invoke-virtual {p4}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->getVsyncWakeupTimeNanos()J

    move-result-wide v7

    invoke-virtual {p4}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->getVsyncDeadlineNanos()J

    move-result-wide v9

    .line 224
    move-wide v5, p2

    invoke-virtual/range {v3 .. v10}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->doFrameHint(ZJJJ)V

    .line 229
    :cond_59
    iget-object v2, p0, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->mFrameStateListeners:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_5f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_71

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify$FrameStateListener;

    .line 230
    .local v3, "frameStateListener":Lcom/mediatek/boostfwk/identify/frame/FrameIdentify$FrameStateListener;
    sget-boolean v4, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->mIsOnVsyncCheck:Z

    invoke-interface {v3, p2, p3, v4}, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify$FrameStateListener;->onFrameStateChange(JZ)V

    .line 231
    .end local v3    # "frameStateListener":Lcom/mediatek/boostfwk/identify/frame/FrameIdentify$FrameStateListener;
    goto :goto_5f

    .line 232
    :cond_71
    return-void
.end method

.method private blacklist doFrameInit()Z
    .registers 4

    .line 260
    invoke-static {}, Lcom/mediatek/boostfwk/info/ScrollState;->getRefreshRate()F

    move-result v0

    sput v0, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->mRefreshRate:F

    .line 261
    const/high16 v0, 0x447a0000    # 1000.0f

    sget v1, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->mRefreshRate:F

    div-float/2addr v0, v1

    float-to-long v0, v0

    sput-wide v0, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->mFrameIntervalMs:J

    .line 262
    iget-object v0, p0, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->mFramePolicy:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;

    sget-wide v1, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->mFrameIntervalMs:J

    long-to-float v1, v1

    invoke-virtual {v0, v1}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->initLimitTime(F)Z

    move-result v0

    return v0
.end method

.method private blacklist doFrameRequestNextVsync()V
    .registers 2

    .line 255
    iget-object v0, p0, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->mFramePolicy:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->onRequestNextVsync()V

    .line 256
    iget-object v0, p0, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->mScrollingFramePrefetcher:Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->onRequestNextVsync()V

    .line 257
    return-void
.end method

.method private blacklist doFrameStepCheck(IILcom/mediatek/boostfwk/scenario/frame/FrameScenario;)V
    .registers 8
    .param p1, "status"    # I
    .param p2, "step"    # I
    .param p3, "scenario"    # Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    .line 235
    invoke-direct {p0}, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->isBeginFrameAction()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x3

    if-nez v0, :cond_18

    .line 237
    sget v0, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->BOOST_FWK_VERSION:I

    if-le v0, v2, :cond_17

    if-ne v1, p2, :cond_17

    .line 239
    iget-object v0, p0, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->mFramePolicy:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;

    invoke-direct {p0, p1}, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->boostBeginEndCheck(I)Z

    move-result v1

    invoke-virtual {v0, v1, p2}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->doFrameStepHint(ZI)V

    .line 241
    :cond_17
    return-void

    .line 243
    :cond_18
    invoke-static {}, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->getInstance()Lcom/mediatek/boostfwk/policy/frame/FrameDecision;

    move-result-object v0

    invoke-direct {p0, p1}, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->boostBeginEndCheck(I)Z

    move-result v3

    invoke-virtual {v0, v3, p2, p3}, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->onDoFrameStep(ZILcom/mediatek/boostfwk/scenario/frame/FrameScenario;)V

    .line 244
    iget-object v0, p0, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->mFramePolicy:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;

    invoke-direct {p0, p1}, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->boostBeginEndCheck(I)Z

    move-result v3

    invoke-virtual {v0, v3, p2}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->doFrameStepHint(ZI)V

    .line 246
    sget-boolean v0, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->FEATURE_ENABLE:Z

    if-eqz v0, :cond_49

    if-ne v2, p2, :cond_49

    .line 248
    invoke-virtual {p3}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->getTraversalCallbackCount()I

    move-result v0

    if-le v0, v1, :cond_49

    .line 249
    invoke-static {}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getInstance()Lcom/mediatek/boostfwk/info/ActivityInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/info/ActivityInfo;->isMutilDrawPage()Z

    move-result v0

    if-nez v0, :cond_49

    .line 250
    invoke-static {}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getInstance()Lcom/mediatek/boostfwk/info/ActivityInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/info/ActivityInfo;->markAsMutilDrawPage()V

    .line 252
    :cond_49
    return-void
.end method

.method private blacklist doScrollingFramePrefetcher(ILcom/mediatek/boostfwk/scenario/frame/FrameScenario;)V
    .registers 14
    .param p1, "status"    # I
    .param p2, "scenario"    # Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    .line 274
    invoke-direct {p0, p1}, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->boostBeginEndCheck(I)Z

    move-result v0

    .line 275
    .local v0, "isBegin":Z
    if-eqz v0, :cond_5e

    .line 276
    const/4 v1, 0x1

    sput-boolean v1, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->mIsDoFrameBegin:Z

    .line 279
    sget-boolean v2, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->mIsOnVsyncCheck:Z

    if-nez v2, :cond_58

    invoke-virtual {p2}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->getFrameId()J

    move-result-wide v2

    const-wide/16 v4, -0x1

    cmp-long v2, v2, v4

    if-nez v2, :cond_58

    .line 281
    invoke-direct {p0}, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->doFrameInit()Z

    move-result v2

    invoke-virtual {p2, v2}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setIsListenFrameHint(Z)V

    .line 282
    sput-boolean v1, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->mIsOnVsyncCheck:Z

    .line 283
    iget-object v3, p0, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->mFramePolicy:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;

    invoke-virtual {p2}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->getFrameId()J

    move-result-wide v5

    const-wide/16 v7, -0x1

    const-wide/16 v9, -0x1

    const/4 v4, 0x1

    invoke-virtual/range {v3 .. v10}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->doFrameHint(ZJJJ)V

    .line 284
    sget v2, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->BOOST_FWK_VERSION:I

    const/4 v3, 0x2

    if-le v2, v3, :cond_3e

    .line 285
    invoke-static {}, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->getInstance()Lcom/mediatek/boostfwk/policy/frame/FrameDecision;

    move-result-object v2

    invoke-virtual {p2}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->getFrameId()J

    move-result-wide v3

    invoke-virtual {v2, v1, v3, v4}, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->onDoFrame(ZJ)V

    .line 288
    :cond_3e
    iget-object v2, p0, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->mFrameStateListeners:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_44
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_58

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify$FrameStateListener;

    .line 289
    .local v3, "frameStateListener":Lcom/mediatek/boostfwk/identify/frame/FrameIdentify$FrameStateListener;
    invoke-virtual {p2}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->getFrameId()J

    move-result-wide v4

    invoke-interface {v3, v4, v5, v1}, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify$FrameStateListener;->onFrameStateChange(JZ)V

    .line 290
    .end local v3    # "frameStateListener":Lcom/mediatek/boostfwk/identify/frame/FrameIdentify$FrameStateListener;
    goto :goto_44

    .line 292
    :cond_58
    iget-object v1, p0, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->mScrollingFramePrefetcher:Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;

    invoke-virtual {v1, p2}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->doScrollingFramePrefetcher(Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;)V

    goto :goto_6a

    .line 293
    :cond_5e
    sget-boolean v1, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->mIsDoFrameBegin:Z

    if-eqz v1, :cond_6a

    .line 294
    const/4 v1, 0x0

    sput-boolean v1, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->mIsDoFrameBegin:Z

    .line 295
    iget-object v1, p0, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->mScrollingFramePrefetcher:Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;

    invoke-virtual {v1, v0, p2}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->onFrameEnd(ZLcom/mediatek/boostfwk/scenario/frame/FrameScenario;)V

    .line 297
    :cond_6a
    :goto_6a
    return-void
.end method

.method private blacklist doScrollingFramePrefetcherPreAnim(Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;)V
    .registers 3
    .param p1, "scenario"    # Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    .line 300
    iget-object v0, p0, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->mScrollingFramePrefetcher:Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/policy/frame/ScrollingFramePrefetcher;->isPreAnimation()Z

    move-result v0

    invoke-virtual {p1, v0}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setPreAnim(Z)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    .line 301
    return-void
.end method

.method public static blacklist getInstance()Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;
    .registers 2

    .line 84
    sget-object v0, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->sInstance:Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;

    if-nez v0, :cond_17

    .line 85
    sget-object v0, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->slock:Ljava/lang/Object;

    monitor-enter v0

    .line 86
    :try_start_7
    sget-object v1, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->sInstance:Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;

    if-nez v1, :cond_12

    .line 87
    new-instance v1, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;

    invoke-direct {v1}, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;-><init>()V

    sput-object v1, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->sInstance:Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;

    .line 89
    :cond_12
    monitor-exit v0

    goto :goto_17

    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_14

    throw v1

    .line 91
    :cond_17
    :goto_17
    sget-object v0, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->sInstance:Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;

    return-object v0
.end method

.method private blacklist isBeginFrameAction()Z
    .registers 2

    .line 266
    sget-boolean v0, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->mIsOnVsyncCheck:Z

    return v0
.end method

.method private blacklist notifyFramePerformDrawFinish(Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;)V
    .registers 4
    .param p1, "scenario"    # Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    .line 162
    sget v0, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->BOOST_FWK_VERSION:I

    const/4 v1, 0x2

    if-le v0, v1, :cond_c

    .line 163
    invoke-static {}, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->getInstance()Lcom/mediatek/boostfwk/policy/frame/FrameDecision;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->perfromDraw()V

    .line 165
    :cond_c
    return-void
.end method

.method private blacklist notifyFrameUpdateView(Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;)V
    .registers 5
    .param p1, "scenario"    # Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    .line 168
    sget v0, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->BOOST_FWK_VERSION:I

    const/4 v1, 0x3

    if-le v0, v1, :cond_16

    .line 169
    invoke-static {}, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->getInstance()Lcom/mediatek/boostfwk/policy/frame/FrameDecision;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->onFrameStatus(Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;)V

    .line 170
    iget-object v0, p0, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->mFramePolicy:Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;

    const/4 v1, 0x1

    invoke-virtual {p1}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->getScenarioAction()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/mediatek/boostfwk/policy/frame/BaseFramePolicy;->doFrameStepHint(ZI)V

    .line 172
    :cond_16
    return-void
.end method

.method private blacklist updateRenderInfo(Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;)V
    .registers 5
    .param p1, "scenario"    # Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    .line 175
    invoke-virtual {p1}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->getRenderThreadTid()I

    move-result v0

    .line 176
    .local v0, "renderThreadTid":I
    if-lez v0, :cond_19

    .line 177
    invoke-static {}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getInstance()Lcom/mediatek/boostfwk/info/ActivityInfo;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/mediatek/boostfwk/info/ActivityInfo;->setRenderThreadTid(I)V

    .line 178
    sget v1, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->BOOST_FWK_VERSION:I

    const/4 v2, 0x2

    if-le v1, v2, :cond_19

    .line 180
    invoke-virtual {p1}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->checkStartFrameTracking(Ljava/lang/String;)V

    .line 183
    :cond_19
    sget-boolean v1, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v1, :cond_35

    .line 184
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "init renderThreadTid="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "FrameIdentify"

    invoke-static {v2, v1}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 186
    :cond_35
    invoke-static {}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getInstance()Lcom/mediatek/boostfwk/info/ActivityInfo;

    move-result-object v1

    invoke-virtual {p1}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->getThreadedRendererAndClear()Landroid/view/ThreadedRenderer;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/mediatek/boostfwk/info/ActivityInfo;->setThreadedRenderer(Landroid/view/ThreadedRenderer;)V

    .line 187
    invoke-static {}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getInstance()Lcom/mediatek/boostfwk/info/ActivityInfo;

    move-result-object v1

    invoke-virtual {p1}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->getViewBufferQueueAndClear()Landroid/graphics/BLASTBufferQueue;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/mediatek/boostfwk/info/ActivityInfo;->setBufferQueue(Landroid/graphics/BLASTBufferQueue;)V

    .line 188
    return-void
.end method


# virtual methods
.method public blacklist dispatchScenario(Lcom/mediatek/boostfwk/scenario/BasicScenario;)Z
    .registers 9
    .param p1, "basicScenario"    # Lcom/mediatek/boostfwk/scenario/BasicScenario;

    .line 116
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->disableFrameIdentify()Z

    move-result v0

    if-nez v0, :cond_7a

    if-nez p1, :cond_a

    goto/16 :goto_7a

    .line 119
    :cond_a
    move-object v0, p1

    check-cast v0, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    .line 121
    .local v0, "scenario":Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;
    invoke-virtual {v0}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->getScenarioAction()I

    move-result v1

    .line 122
    .local v1, "action":I
    invoke-virtual {v0}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->getBoostStatus()I

    move-result v2

    .line 123
    .local v2, "status":I
    invoke-virtual {v0}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->getFrameStep()I

    move-result v3

    .line 124
    .local v3, "frameStep":I
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isBoostFwkLogEnable()Z

    move-result v4

    const-string v5, "FrameIdentify"

    if-eqz v4, :cond_4b

    .line 125
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Frame action dispatcher to = "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " status = "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, ", frame step = "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 129
    :cond_4b
    packed-switch v1, :pswitch_data_7c

    .line 155
    const-string v4, "Not found dispatcher frame action."

    invoke-static {v5, v4}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogw(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_78

    .line 152
    :pswitch_54
    invoke-direct {p0, v0}, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->notifyFrameUpdateView(Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;)V

    .line 153
    goto :goto_78

    .line 149
    :pswitch_58
    invoke-direct {p0, v0}, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->notifyFramePerformDrawFinish(Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;)V

    .line 150
    goto :goto_78

    .line 146
    :pswitch_5c
    invoke-direct {p0, v0}, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->doScrollingFramePrefetcherPreAnim(Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;)V

    .line 147
    goto :goto_78

    .line 143
    :pswitch_60
    invoke-direct {p0, v2, v0}, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->doScrollingFramePrefetcher(ILcom/mediatek/boostfwk/scenario/frame/FrameScenario;)V

    .line 144
    goto :goto_78

    .line 140
    :pswitch_64
    invoke-direct {p0, v0}, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->updateRenderInfo(Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;)V

    .line 141
    goto :goto_78

    .line 137
    :pswitch_68
    invoke-direct {p0}, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->doFrameRequestNextVsync()V

    .line 138
    goto :goto_78

    .line 134
    :pswitch_6c
    invoke-direct {p0, v2, v3, v0}, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->doFrameStepCheck(IILcom/mediatek/boostfwk/scenario/frame/FrameScenario;)V

    .line 135
    goto :goto_78

    .line 131
    :pswitch_70
    invoke-virtual {v0}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->getFrameId()J

    move-result-wide v4

    invoke-direct {p0, v2, v4, v5, v0}, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->doFrameCheck(IJLcom/mediatek/boostfwk/scenario/frame/FrameScenario;)V

    .line 132
    nop

    .line 158
    :goto_78
    const/4 v4, 0x1

    return v4

    .line 117
    .end local v0    # "scenario":Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;
    .end local v1    # "action":I
    .end local v2    # "status":I
    .end local v3    # "frameStep":I
    :cond_7a
    :goto_7a
    const/4 v0, 0x0

    return v0

    :pswitch_data_7c
    .packed-switch 0x0
        :pswitch_70
        :pswitch_6c
        :pswitch_68
        :pswitch_64
        :pswitch_60
        :pswitch_5c
        :pswitch_58
        :pswitch_54
    .end packed-switch
.end method

.method public blacklist registerFrameStateListener(Lcom/mediatek/boostfwk/identify/frame/FrameIdentify$FrameStateListener;)V
    .registers 3
    .param p1, "listener"    # Lcom/mediatek/boostfwk/identify/frame/FrameIdentify$FrameStateListener;

    .line 308
    if-nez p1, :cond_3

    .line 309
    return-void

    .line 311
    :cond_3
    iget-object v0, p0, Lcom/mediatek/boostfwk/identify/frame/FrameIdentify;->mFrameStateListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 312
    return-void
.end method
