.class public Lcom/mediatek/boostfwk/policy/frame/FrameDecision;
.super Ljava/lang/Object;
.source "FrameDecision.java"

# interfaces
.implements Lcom/mediatek/boostfwk/info/ScrollState$ScrollStateListener;
.implements Lcom/mediatek/boostfwk/info/ActivityInfo$ActivityChangeListener;


# static fields
.field private static final blacklist LOCK:Ljava/lang/Object;

.field private static final blacklist TAG:Ljava/lang/String; = "FrameDecision"

.field private static blacklist mInstance:Lcom/mediatek/boostfwk/policy/frame/FrameDecision;


# instance fields
.field private final blacklist DEP_MODE_ADD_SPECIFIC_TASK:I

.field private final blacklist DEP_MODE_DEFAULT:I

.field private final blacklist DEP_MODE_DEL_SPECIFIC_TASK:I

.field private final blacklist FRAME_ADD_DEP:I

.field private final blacklist FRAME_BEGIN:I

.field private final blacklist FRAME_DO_FRAME_END:I

.field private final blacklist FRAME_END:I

.field private final blacklist FRAME_MUTIL_BUFFER:I

.field private final blacklist FRAME_STATUS_FLING:I

.field private final blacklist FRAME_STATUS_INFLATE:I

.field private final blacklist FRAME_STATUS_INPUT:I

.field private final blacklist FRAME_STATUS_OBTAINVIEW:I

.field private final blacklist FRAME_STATUS_OTHERS:I

.field private final blacklist FRAME_UNUSUAL:I

.field private final blacklist INVALID_FRAME_ID:J

.field private final blacklist PAGE_TYPE_FLUTTER:I

.field private final blacklist PAGE_TYPE_HWUI:I

.field private final blacklist PAGE_TYPE_WEBVIEW:I

.field private blacklist mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

.field private blacklist mClearFrameHint:Z

.field private blacklist mEnbaleFrameTracking:Z

.field private blacklist mForceCtrl:Z

.field private blacklist mFrameDrawnCount:I

.field private blacklist mFrameRequestTraversalCount:I

.field private blacklist mFrameStatus:I

.field private blacklist mLastFrameBeginFrameId:J

.field private blacklist mLastHWUIDoFrameStep:I

.field private blacklist mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

.field private blacklist mRenderThreadTid:I

.field private blacklist mStartListenFrameHint:Z


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 68
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->LOCK:Ljava/lang/Object;

    .line 69
    const/4 v0, 0x0

    sput-object v0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mInstance:Lcom/mediatek/boostfwk/policy/frame/FrameDecision;

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 8

    .line 124
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    .line 73
    const-wide/32 v0, -0x80000000

    iput-wide v0, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->INVALID_FRAME_ID:J

    .line 75
    const/4 v2, -0x2

    iput v2, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->FRAME_MUTIL_BUFFER:I

    .line 76
    const/4 v2, -0x1

    iput v2, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->FRAME_UNUSUAL:I

    .line 77
    const/4 v3, 0x0

    iput v3, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->FRAME_BEGIN:I

    .line 78
    const/4 v4, 0x1

    iput v4, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->FRAME_END:I

    .line 79
    const/4 v5, 0x2

    iput v5, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->FRAME_DO_FRAME_END:I

    .line 80
    const/4 v6, 0x3

    iput v6, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->FRAME_ADD_DEP:I

    .line 82
    iput v3, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->PAGE_TYPE_HWUI:I

    .line 83
    iput v4, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->PAGE_TYPE_FLUTTER:I

    .line 84
    iput v5, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->PAGE_TYPE_WEBVIEW:I

    .line 86
    iput v3, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->DEP_MODE_DEFAULT:I

    .line 87
    iput v4, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->DEP_MODE_DEL_SPECIFIC_TASK:I

    .line 88
    iput v5, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->DEP_MODE_ADD_SPECIFIC_TASK:I

    .line 90
    iput v3, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mFrameDrawnCount:I

    .line 91
    iput v3, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mFrameRequestTraversalCount:I

    .line 92
    iput v2, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mLastHWUIDoFrameStep:I

    .line 93
    iput-wide v0, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mLastFrameBeginFrameId:J

    .line 95
    iput-boolean v3, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mEnbaleFrameTracking:Z

    .line 96
    iput-boolean v3, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mStartListenFrameHint:Z

    .line 97
    iput-boolean v3, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mForceCtrl:Z

    .line 98
    iput-boolean v3, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mClearFrameHint:Z

    .line 101
    const/high16 v0, -0x80000000

    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mRenderThreadTid:I

    .line 104
    iput v3, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mFrameStatus:I

    .line 105
    iput v4, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->FRAME_STATUS_OBTAINVIEW:I

    .line 106
    iput v5, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->FRAME_STATUS_INFLATE:I

    .line 107
    const/4 v0, 0x4

    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->FRAME_STATUS_INPUT:I

    .line 108
    const/16 v0, 0x8

    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->FRAME_STATUS_FLING:I

    .line 109
    const/16 v1, 0x10

    iput v1, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->FRAME_STATUS_OTHERS:I

    .line 125
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v1

    if-le v1, v5, :cond_67

    .line 126
    invoke-static {p0}, Lcom/mediatek/boostfwk/info/ScrollState;->registerScrollStateListener(Lcom/mediatek/boostfwk/info/ScrollState$ScrollStateListener;)V

    .line 127
    invoke-static {}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getInstance()Lcom/mediatek/boostfwk/info/ActivityInfo;

    move-result-object v1

    iput-object v1, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    .line 128
    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    invoke-virtual {v1, p0}, Lcom/mediatek/boostfwk/info/ActivityInfo;->registerActivityListener(Lcom/mediatek/boostfwk/info/ActivityInfo$ActivityChangeListener;)V

    .line 129
    sget-boolean v1, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    invoke-static {v0, v1}, Lcom/mediatek/boostfwk/info/ActivityInfo;->updateSBEMask(IZ)I

    .line 131
    :cond_67
    return-void
.end method

.method private blacklist frameStatus2String()Ljava/lang/String;
    .registers 5

    .line 303
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_7

    .line 304
    const-string v0, ""

    return-object v0

    .line 306
    :cond_7
    iget v0, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mFrameStatus:I

    shr-int/lit8 v0, v0, 0x10

    .line 307
    .local v0, "status":I
    const-string v1, "FrameStatus: "

    .line 308
    .local v1, "result":Ljava/lang/String;
    and-int/lit8 v2, v0, 0x2

    if-eqz v2, :cond_24

    .line 309
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " FRAME_STATUS_OBTAINVIEW |"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 311
    :cond_24
    and-int/lit8 v2, v0, 0x4

    if-eqz v2, :cond_3b

    .line 312
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " FRAME_STATUS_INFLATE |"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 314
    :cond_3b
    and-int/lit8 v2, v0, 0x1

    if-eqz v2, :cond_52

    .line 315
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " FRAME_STATUS_INPUT |"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 317
    :cond_52
    and-int/lit8 v2, v0, 0x8

    if-eqz v2, :cond_69

    .line 318
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " FRAME_STATUS_FLING |"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 320
    :cond_69
    and-int/lit8 v2, v0, 0x10

    if-eqz v2, :cond_80

    .line 321
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " FRAME_STATUS_OTHERS |"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 323
    :cond_80
    return-object v1
.end method

.method public static blacklist getInstance()Lcom/mediatek/boostfwk/policy/frame/FrameDecision;
    .registers 2

    .line 114
    sget-object v0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mInstance:Lcom/mediatek/boostfwk/policy/frame/FrameDecision;

    if-nez v0, :cond_17

    .line 115
    sget-object v0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 116
    :try_start_7
    sget-object v1, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mInstance:Lcom/mediatek/boostfwk/policy/frame/FrameDecision;

    if-nez v1, :cond_12

    .line 117
    new-instance v1, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;

    invoke-direct {v1}, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;-><init>()V

    sput-object v1, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mInstance:Lcom/mediatek/boostfwk/policy/frame/FrameDecision;

    .line 119
    :cond_12
    monitor-exit v0

    goto :goto_17

    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_14

    throw v1

    .line 121
    :cond_17
    :goto_17
    sget-object v0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mInstance:Lcom/mediatek/boostfwk/policy/frame/FrameDecision;

    return-object v0
.end method

.method private blacklist getRenderThreadTid()I
    .registers 3

    .line 327
    iget v0, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mRenderThreadTid:I

    const/high16 v1, -0x80000000

    if-ne v0, v1, :cond_10

    .line 328
    invoke-static {}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getInstance()Lcom/mediatek/boostfwk/info/ActivityInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getRenderThreadTid()I

    move-result v0

    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mRenderThreadTid:I

    .line 330
    :cond_10
    iget v0, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mRenderThreadTid:I

    return v0
.end method

.method private blacklist notifyFPSGoFrame(JII)I
    .registers 23
    .param p1, "frameId"    # J
    .param p3, "frameStatus"    # I
    .param p4, "pageType"    # I

    .line 263
    move-object/from16 v0, p0

    move-wide/from16 v10, p1

    move/from16 v12, p3

    iget-object v1, v0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    if-nez v1, :cond_10

    .line 264
    invoke-static {}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->getInstance()Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    move-result-object v1

    iput-object v1, v0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    .line 266
    :cond_10
    invoke-direct/range {p0 .. p0}, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->getRenderThreadTid()I

    move-result v13

    .line 267
    .local v13, "renderThreadTid":I
    const-string v1, "FrameDecision"

    if-gez v13, :cond_23

    .line 268
    sget-boolean v2, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v2, :cond_21

    .line 269
    const-string v2, "invalid renderThreadTid"

    invoke-static {v1, v2}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 271
    :cond_21
    const/4 v1, -0x1

    return v1

    .line 273
    :cond_23
    const-wide/16 v2, 0x0

    cmp-long v2, v10, v2

    if-gez v2, :cond_49

    sget-boolean v2, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v2, :cond_49

    .line 274
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "mRenderThread "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "hint for prefetch frame"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 276
    :cond_49
    sget-boolean v2, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v2, :cond_8c

    .line 277
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "hint for frame ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move/from16 v14, p4

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "] frameId="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " status="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " renderThreadTid="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 279
    invoke-direct/range {p0 .. p0}, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->frameStatus2String()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 277
    invoke-static {v1, v2}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceBeginAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_8e

    .line 276
    :cond_8c
    move/from16 v14, p4

    .line 282
    :goto_8e
    const/4 v1, 0x0

    .line 283
    .local v1, "specificTaskSize":I
    const/4 v2, 0x1

    .line 284
    .local v2, "mode":I
    const-string v3, ""

    .line 285
    .local v3, "specificTask":Ljava/lang/String;
    if-nez v12, :cond_c2

    iget-object v4, v0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    invoke-virtual {v4}, Lcom/mediatek/boostfwk/info/ActivityInfo;->isAOSPPageDesign()Z

    move-result v4

    if-nez v4, :cond_c2

    .line 286
    iget-object v4, v0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    invoke-virtual {v4}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getSpecificRenderStr()Ljava/lang/String;

    move-result-object v3

    .line 287
    iget-object v4, v0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    invoke-virtual {v4}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getSpecificRenderSize()I

    move-result v1

    .line 288
    iget-object v4, v0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    const/16 v5, 0x100

    invoke-virtual {v4, v5}, Lcom/mediatek/boostfwk/info/ActivityInfo;->isPage(I)Z

    move-result v4

    if-eqz v4, :cond_bc

    .line 289
    const-string v3, "JavaScriptThrea"

    .line 290
    const/4 v1, 0x1

    .line 291
    const/4 v2, 0x2

    move v15, v1

    move/from16 v16, v2

    move-object/from16 v17, v3

    goto :goto_c7

    .line 288
    :cond_bc
    move v15, v1

    move/from16 v16, v2

    move-object/from16 v17, v3

    goto :goto_c7

    .line 296
    :cond_c2
    move v15, v1

    move/from16 v16, v2

    move-object/from16 v17, v3

    .end local v1    # "specificTaskSize":I
    .end local v2    # "mode":I
    .end local v3    # "specificTask":Ljava/lang/String;
    .local v15, "specificTaskSize":I
    .local v16, "mode":I
    .local v17, "specificTask":Ljava/lang/String;
    :goto_c7
    iget-object v1, v0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mPowerHalWrap:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    iget v9, v0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mFrameStatus:I

    move/from16 v2, v16

    move-object/from16 v3, v17

    move v4, v15

    move v5, v13

    move/from16 v6, p3

    move-wide/from16 v7, p1

    invoke-virtual/range {v1 .. v9}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->mtkNotifyFrame(ILjava/lang/String;IIIJI)I

    move-result v1

    .line 298
    .local v1, "result":I
    invoke-static {}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceEnd()V

    .line 299
    return v1
.end method

.method private blacklist onDoFrameBegin(J)V
    .registers 6
    .param p1, "frameId"    # J

    .line 147
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mEnbaleFrameTracking:Z

    if-eqz v0, :cond_3a

    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mStartListenFrameHint:Z

    if-nez v0, :cond_9

    goto :goto_3a

    .line 150
    :cond_9
    const/4 v0, 0x0

    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mFrameStatus:I

    .line 151
    iput-wide p1, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mLastFrameBeginFrameId:J

    .line 152
    invoke-direct {p0, p1, p2, v0, v0}, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->notifyFPSGoFrame(JII)I

    move-result v0

    .line 153
    .local v0, "capacity":I
    const/16 v1, 0x64

    if-gt v0, v1, :cond_39

    if-lez v0, :cond_39

    .line 154
    iget-object v1, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    invoke-virtual {v1, v0}, Lcom/mediatek/boostfwk/info/ActivityInfo;->recordLastFrameCapacity(I)V

    .line 155
    sget-boolean v1, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v1, :cond_39

    .line 156
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "last capacity is "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "FrameDecision"

    invoke-static {v2, v1}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 159
    :cond_39
    return-void

    .line 148
    .end local v0    # "capacity":I
    :cond_3a
    :goto_3a
    return-void
.end method

.method private blacklist onDoFrameEnd(J)V
    .registers 10
    .param p1, "frameId"    # J

    .line 162
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mClearFrameHint:Z

    const-wide/32 v1, -0x80000000

    if-nez v0, :cond_15

    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mEnbaleFrameTracking:Z

    if-eqz v0, :cond_4a

    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mStartListenFrameHint:Z

    if-eqz v0, :cond_4a

    iget-wide v3, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mLastFrameBeginFrameId:J

    cmp-long v0, v3, v1

    if-eqz v0, :cond_4a

    .line 167
    :cond_15
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mClearFrameHint:Z

    .line 168
    iget v3, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mLastHWUIDoFrameStep:I

    const/4 v4, -0x1

    const/4 v5, 0x3

    if-lt v3, v5, :cond_3f

    iget v3, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mFrameDrawnCount:I

    if-nez v3, :cond_23

    goto :goto_3f

    .line 172
    :cond_23
    iget v3, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mFrameDrawnCount:I

    iget v6, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mFrameRequestTraversalCount:I

    if-ge v3, v6, :cond_34

    iget v3, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mFrameRequestTraversalCount:I

    const/4 v6, 0x1

    if-le v3, v6, :cond_34

    .line 174
    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mFrameStatus:I

    .line 176
    invoke-direct {p0, p1, p2, v6, v0}, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->notifyFPSGoFrame(JII)I

    goto :goto_44

    .line 177
    :cond_34
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v3

    if-le v3, v5, :cond_44

    .line 178
    const/4 v3, 0x2

    invoke-direct {p0, p1, p2, v3, v0}, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->notifyFPSGoFrame(JII)I

    goto :goto_44

    .line 169
    :cond_3f
    :goto_3f
    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mFrameStatus:I

    .line 171
    invoke-direct {p0, p1, p2, v4, v0}, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->notifyFPSGoFrame(JII)I

    .line 180
    :cond_44
    :goto_44
    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mFrameDrawnCount:I

    .line 181
    iput v4, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mLastHWUIDoFrameStep:I

    .line 182
    iput-wide v1, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mLastFrameBeginFrameId:J

    .line 184
    :cond_4a
    return-void
.end method

.method private blacklist updateSBEMask(ZI)V
    .registers 5
    .param p1, "add"    # Z
    .param p2, "mask"    # I

    .line 405
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_26

    .line 406
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateSBEMask: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FrameDecision"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 408
    :cond_26
    invoke-static {p2, p1}, Lcom/mediatek/boostfwk/info/ActivityInfo;->updateSBEMask(IZ)I

    move-result v0

    invoke-static {v0}, Landroid/view/ThreadedRenderer;->needFrameCompleteHint(I)V

    .line 409
    return-void
.end method


# virtual methods
.method public blacklist isEnableFrameTracking()Z
    .registers 2

    .line 401
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mEnbaleFrameTracking:Z

    return v0
.end method

.method public blacklist isObtianViewOrFlutter(J)Z
    .registers 6
    .param p1, "frameId"    # J

    .line 187
    iget-wide v0, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mLastFrameBeginFrameId:J

    cmp-long v0, v0, p1

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    .line 188
    return v1

    .line 190
    :cond_8
    iget v0, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mFrameStatus:I

    shr-int/lit8 v0, v0, 0x10

    .line 191
    .local v0, "mFrameFlags":I
    and-int/lit8 v2, v0, 0x1

    if-nez v2, :cond_14

    and-int/lit8 v2, v0, 0x2

    if-eqz v2, :cond_15

    :cond_14
    const/4 v1, 0x1

    :cond_15
    return v1
.end method

.method public blacklist onAllActivityPaused(Landroid/content/Context;)V
    .registers 6
    .param p1, "c"    # Landroid/content/Context;

    .line 381
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mEnbaleFrameTracking:Z

    if-eqz v0, :cond_19

    .line 382
    iget-wide v0, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mLastFrameBeginFrameId:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    const/4 v1, 0x0

    if-lez v0, :cond_13

    .line 383
    iget-wide v2, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mLastFrameBeginFrameId:J

    const/4 v0, -0x1

    invoke-direct {p0, v2, v3, v0, v1}, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->notifyFPSGoFrame(JII)I

    .line 385
    :cond_13
    const/4 v0, 0x2

    invoke-direct {p0, v1, v0}, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->updateSBEMask(ZI)V

    .line 386
    iput-boolean v1, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mEnbaleFrameTracking:Z

    .line 388
    :cond_19
    return-void
.end method

.method public blacklist onChange(Landroid/content/Context;)V
    .registers 4
    .param p1, "c"    # Landroid/content/Context;

    .line 368
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mStartListenFrameHint:Z

    .line 369
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isFrameDecisionForAll()Z

    move-result v1

    if-eqz v1, :cond_c

    .line 370
    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mEnbaleFrameTracking:Z

    goto :goto_15

    .line 371
    :cond_c
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isDisableFrameDecision()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 372
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mEnbaleFrameTracking:Z

    .line 374
    :cond_15
    :goto_15
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mEnbaleFrameTracking:Z

    const/4 v1, 0x2

    invoke-direct {p0, v0, v1}, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->updateSBEMask(ZI)V

    .line 376
    const/high16 v0, -0x80000000

    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mRenderThreadTid:I

    .line 377
    return-void
.end method

.method public blacklist onDoFrame(ZJ)V
    .registers 6
    .param p1, "begin"    # Z
    .param p2, "frameId"    # J

    .line 135
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_34

    .line 136
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "begin="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " mEnableDecision="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mEnbaleFrameTracking:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " mStartListenFrameHint="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mStartListenFrameHint:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FrameDecision"

    invoke-static {v1, v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 139
    :cond_34
    if-eqz p1, :cond_3a

    .line 140
    invoke-direct {p0, p2, p3}, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->onDoFrameBegin(J)V

    goto :goto_3d

    .line 142
    :cond_3a
    invoke-direct {p0, p2, p3}, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->onDoFrameEnd(J)V

    .line 144
    :goto_3d
    return-void
.end method

.method public blacklist onDoFrameStep(ZILcom/mediatek/boostfwk/scenario/frame/FrameScenario;)V
    .registers 11
    .param p1, "begin"    # Z
    .param p2, "step"    # I
    .param p3, "scenario"    # Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    .line 229
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mEnbaleFrameTracking:Z

    if-eqz v0, :cond_97

    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mStartListenFrameHint:Z

    if-nez v0, :cond_a

    goto/16 :goto_97

    .line 232
    :cond_a
    const-string v0, "FrameDecision"

    if-eqz p1, :cond_78

    .line 233
    const/4 v1, 0x3

    if-ne p2, v1, :cond_96

    .line 234
    invoke-virtual {p3}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->getTraversalCallbackCount()I

    move-result v1

    iput v1, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mFrameRequestTraversalCount:I

    .line 235
    sget-boolean v1, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v1, :cond_33

    .line 236
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "check skip frame:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mFrameRequestTraversalCount:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceBegin(Ljava/lang/String;)V

    .line 238
    :cond_33
    iget v1, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mFrameRequestTraversalCount:I

    const/4 v2, 0x1

    if-le v1, v2, :cond_74

    .line 241
    iget v1, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mFrameRequestTraversalCount:I

    sub-int/2addr v1, v2

    shl-int/lit8 v1, v1, 0x10

    .line 242
    .local v1, "skipFrameCount":I
    invoke-virtual {p3}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->getFrameId()J

    move-result-wide v2

    .line 244
    .local v2, "frameId":J
    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-lez v4, :cond_4f

    const-wide/16 v4, 0x3e8

    rem-long v4, v2, v4

    long-to-int v4, v4

    shl-int/lit8 v4, v4, 0x14

    goto :goto_50

    :cond_4f
    const/4 v4, 0x0

    .line 245
    .local v4, "frameIdMask":I
    :goto_50
    sget-boolean v5, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v5, :cond_6e

    .line 246
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "skip frame:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    or-int v6, v1, v4

    or-int/lit8 v6, v6, 0x4

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 249
    :cond_6e
    or-int/lit8 v0, v1, 0x4

    or-int/2addr v0, v4

    invoke-static {v0}, Landroid/view/ThreadedRenderer;->needFrameCompleteHint(I)V

    .line 252
    .end local v1    # "skipFrameCount":I
    .end local v2    # "frameId":J
    .end local v4    # "frameIdMask":I
    :cond_74
    invoke-static {}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceEnd()V

    goto :goto_96

    .line 255
    :cond_78
    iput p2, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mLastHWUIDoFrameStep:I

    .line 256
    sget-boolean v1, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v1, :cond_96

    .line 257
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mLastHWUIDoFrameStep="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mLastHWUIDoFrameStep:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 260
    :cond_96
    :goto_96
    return-void

    .line 230
    :cond_97
    :goto_97
    return-void
.end method

.method public blacklist onFling(ZZ)V
    .registers 4
    .param p1, "fling"    # Z
    .param p2, "isAOSP"    # Z

    .line 357
    const/high16 v0, 0x80000

    invoke-virtual {p0, v0, p1}, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->updateFrameStatus(IZ)I

    .line 358
    return-void
.end method

.method public blacklist onFrameStatus(Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;)V
    .registers 6
    .param p1, "scenario"    # Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    .line 196
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v0

    const/4 v1, 0x3

    if-le v0, v1, :cond_1e

    iget-wide v0, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mLastFrameBeginFrameId:J

    const-wide/32 v2, -0x80000000

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1e

    .line 198
    invoke-virtual {p1}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->getScenarioAction()I

    move-result v0

    const/4 v1, 0x7

    if-ne v0, v1, :cond_1e

    .line 199
    const/4 v0, 0x1

    .line 201
    .local v0, "flag":I
    shl-int/lit8 v0, v0, 0x10

    .line 202
    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->updateFrameStatus(IZ)I

    .line 204
    .end local v0    # "flag":I
    :cond_1e
    return-void
.end method

.method public blacklist onScroll(Z)V
    .registers 9
    .param p1, "scrolling"    # Z

    .line 336
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mForceCtrl:Z

    if-nez v0, :cond_3f

    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isFrameDecisionForScrolling()Z

    move-result v0

    if-eqz v0, :cond_3f

    .line 337
    iput-boolean p1, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mEnbaleFrameTracking:Z

    .line 339
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isEnableFrameRescue()Z

    move-result v0

    const/4 v1, 0x2

    if-nez v0, :cond_18

    .line 340
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mEnbaleFrameTracking:Z

    invoke-direct {p0, v0, v1}, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->updateSBEMask(ZI)V

    .line 342
    :cond_18
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mEnbaleFrameTracking:Z

    const/4 v2, 0x1

    if-nez v0, :cond_27

    iget-wide v3, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mLastFrameBeginFrameId:J

    const-wide/16 v5, 0x0

    cmp-long v0, v3, v5

    if-lez v0, :cond_27

    .line 344
    iput-boolean v2, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mClearFrameHint:Z

    .line 346
    :cond_27
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v0

    const/4 v3, 0x4

    if-lt v0, v3, :cond_3f

    iget-object v0, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mActivityInfo:Lcom/mediatek/boostfwk/info/ActivityInfo;

    .line 347
    const/16 v3, 0x80

    invoke-virtual {v0, v3}, Lcom/mediatek/boostfwk/info/ActivityInfo;->isPage(I)Z

    move-result v0

    if-eqz v0, :cond_3f

    .line 349
    iput-boolean v2, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mStartListenFrameHint:Z

    .line 350
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mEnbaleFrameTracking:Z

    invoke-direct {p0, v0, v1}, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->updateSBEMask(ZI)V

    .line 353
    :cond_3f
    return-void
.end method

.method public blacklist onScrollWhenTouch(Z)V
    .registers 3
    .param p1, "scrolling"    # Z

    .line 362
    const/high16 v0, 0x40000

    invoke-virtual {p0, v0, p1}, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->updateFrameStatus(IZ)I

    .line 363
    return-void
.end method

.method public blacklist perfromDraw()V
    .registers 2

    .line 222
    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mEnbaleFrameTracking:Z

    if-eqz v0, :cond_10

    iget-boolean v0, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mStartListenFrameHint:Z

    if-nez v0, :cond_9

    goto :goto_10

    .line 225
    :cond_9
    iget v0, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mFrameDrawnCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mFrameDrawnCount:I

    .line 226
    return-void

    .line 223
    :cond_10
    :goto_10
    return-void
.end method

.method public blacklist setStartFrameTracking(Z)V
    .registers 3
    .param p1, "start"    # Z

    .line 391
    iput-boolean p1, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mForceCtrl:Z

    .line 392
    iput-boolean p1, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mEnbaleFrameTracking:Z

    .line 393
    const/4 v0, 0x2

    invoke-direct {p0, p1, v0}, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->updateSBEMask(ZI)V

    .line 394
    return-void
.end method

.method public blacklist setStartListenFrameHint(Z)V
    .registers 2
    .param p1, "start"    # Z

    .line 397
    iput-boolean p1, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mStartListenFrameHint:Z

    .line 398
    return-void
.end method

.method public declared-synchronized blacklist updateFrameStatus(IZ)I
    .registers 6
    .param p1, "mask"    # I
    .param p2, "add"    # Z

    monitor-enter p0

    .line 207
    :try_start_1
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->getBoostFwkVersion()I

    move-result v0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_3b

    const/4 v1, 0x3

    if-gt v0, v1, :cond_b

    .line 208
    monitor-exit p0

    const/4 v0, 0x0

    return v0

    .line 210
    :cond_b
    if-eqz p2, :cond_13

    .line 211
    :try_start_d
    iget v0, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mFrameStatus:I

    or-int/2addr v0, p1

    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mFrameStatus:I

    goto :goto_19

    .line 213
    .end local p0    # "this":Lcom/mediatek/boostfwk/policy/frame/FrameDecision;
    :cond_13
    iget v0, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mFrameStatus:I

    not-int v1, p1

    and-int/2addr v0, v1

    iput v0, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mFrameStatus:I

    .line 215
    :goto_19
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_37

    .line 216
    const-string v0, "FrameDecision"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updateFrameStatus to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mFrameStatus:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mediatek/boostfwk/utils/LogUtil;->traceAndMLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 218
    :cond_37
    iget v0, p0, Lcom/mediatek/boostfwk/policy/frame/FrameDecision;->mFrameStatus:I
    :try_end_39
    .catchall {:try_start_d .. :try_end_39} :catchall_3b

    monitor-exit p0

    return v0

    .line 206
    .end local p1    # "mask":I
    .end local p2    # "add":Z
    :catchall_3b
    move-exception p1

    monitor-exit p0

    throw p1
.end method
