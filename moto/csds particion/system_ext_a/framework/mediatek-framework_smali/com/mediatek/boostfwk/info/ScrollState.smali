.class public final Lcom/mediatek/boostfwk/info/ScrollState;
.super Ljava/lang/Object;
.source "ScrollState.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/boostfwk/info/ScrollState$ScrollStateListener;,
        Lcom/mediatek/boostfwk/info/ScrollState$RefreshRateChangedListener;
    }
.end annotation


# static fields
.field private static final blacklist LOCK:Ljava/lang/Object;

.field public static blacklist REFRESHRATE_60:F = 0.0f

.field public static final blacklist SCROLL_STATUS_FLING_AOSP:I = 0x4

.field public static final blacklist SCROLL_STATUS_FLING_GESTURE:I = 0x8

.field public static final blacklist SCROLL_STATUS_HORIZONTAL:I = 0x20

.field public static final blacklist SCROLL_STATUS_INPUT:I = 0x2

.field public static final blacklist SCROLL_STATUS_NON_SCROLL:I = 0x0

.field public static final blacklist SCROLL_STATUS_SCROLLING:I = 0x1

.field public static final blacklist SCROLL_STATUS_VERTICAL:I = 0x10

.field private static final blacklist SCROL_TRACE_COOKIE:I

.field private static final blacklist TAG:Ljava/lang/String; = "ScrollState"

.field private static final blacklist TOUCH_TRACE_COOKIE:I

.field private static blacklist mCurT3ScrollData:Lcom/mediatek/boostfwk/info/ScrollMbrainSync$T3Data;

.field private static blacklist mDisplayListener:Landroid/hardware/display/DisplayManager$DisplayListener;

.field private static blacklist mIsAOSPFling:Z

.field private static blacklist mIsScrolling:Z

.field private static blacklist mRefreshRate:F

.field private static blacklist mRefreshRateListeners:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/mediatek/boostfwk/info/ScrollState$RefreshRateChangedListener;",
            ">;"
        }
    .end annotation
.end field

.field private static blacklist mScrollStateListeners:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/mediatek/boostfwk/info/ScrollState$ScrollStateListener;",
            ">;"
        }
    .end annotation
.end field

.field private static blacklist mScrollStatus:I


# direct methods
.method static bridge synthetic blacklist -$$Nest$smnotifyRefreshRateChangedIfNeeded()V
    .registers 0

    invoke-static {}, Lcom/mediatek/boostfwk/info/ScrollState;->notifyRefreshRateChangedIfNeeded()V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 3

    .line 59
    const-class v0, Lcom/mediatek/boostfwk/info/ScrollState;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    const v2, 0x8235

    add-int/2addr v1, v2

    sput v1, Lcom/mediatek/boostfwk/info/ScrollState;->SCROL_TRACE_COOKIE:I

    .line 60
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    const v1, 0xd903

    add-int/2addr v0, v1

    sput v0, Lcom/mediatek/boostfwk/info/ScrollState;->TOUCH_TRACE_COOKIE:I

    .line 63
    const/high16 v0, 0x42700000    # 60.0f

    sput v0, Lcom/mediatek/boostfwk/info/ScrollState;->REFRESHRATE_60:F

    .line 64
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    sput-object v0, Lcom/mediatek/boostfwk/info/ScrollState;->mScrollStateListeners:Ljava/util/ArrayList;

    .line 65
    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0x8

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    sput-object v0, Lcom/mediatek/boostfwk/info/ScrollState;->mRefreshRateListeners:Ljava/util/ArrayList;

    .line 66
    const/4 v0, 0x0

    sput-object v0, Lcom/mediatek/boostfwk/info/ScrollState;->mDisplayListener:Landroid/hardware/display/DisplayManager$DisplayListener;

    .line 67
    const/high16 v0, -0x40800000    # -1.0f

    sput v0, Lcom/mediatek/boostfwk/info/ScrollState;->mRefreshRate:F

    .line 68
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/mediatek/boostfwk/info/ScrollState;->LOCK:Ljava/lang/Object;

    .line 72
    const/4 v0, 0x0

    sput-boolean v0, Lcom/mediatek/boostfwk/info/ScrollState;->mIsScrolling:Z

    .line 73
    sput-boolean v0, Lcom/mediatek/boostfwk/info/ScrollState;->mIsAOSPFling:Z

    .line 83
    sput v0, Lcom/mediatek/boostfwk/info/ScrollState;->mScrollStatus:I

    .line 86
    new-instance v0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync$T3Data;

    invoke-direct {v0}, Lcom/mediatek/boostfwk/info/ScrollMbrainSync$T3Data;-><init>()V

    sput-object v0, Lcom/mediatek/boostfwk/info/ScrollState;->mCurT3ScrollData:Lcom/mediatek/boostfwk/info/ScrollMbrainSync$T3Data;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist getFling()Z
    .registers 1

    .line 184
    sget-boolean v0, Lcom/mediatek/boostfwk/info/ScrollState;->mIsAOSPFling:Z

    return v0
.end method

.method public static blacklist getRefreshRate()F
    .registers 2

    .line 342
    sget v0, Lcom/mediatek/boostfwk/info/ScrollState;->mRefreshRate:F

    const/high16 v1, -0x40800000    # -1.0f

    cmpl-float v0, v0, v1

    if-nez v0, :cond_1a

    .line 343
    invoke-static {}, Landroid/hardware/display/DisplayManagerGlobal;->getInstance()Landroid/hardware/display/DisplayManagerGlobal;

    move-result-object v0

    .line 344
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/hardware/display/DisplayManagerGlobal;->getDisplayInfo(I)Landroid/view/DisplayInfo;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/DisplayInfo;->getRefreshRate()F

    move-result v0

    .line 345
    .local v0, "refreshRate":F
    sput v0, Lcom/mediatek/boostfwk/info/ScrollState;->mRefreshRate:F

    .line 346
    invoke-static {}, Lcom/mediatek/boostfwk/info/ScrollState;->registerDisplyListenerIfNeeded()V

    .line 349
    .end local v0    # "refreshRate":F
    :cond_1a
    sget v0, Lcom/mediatek/boostfwk/info/ScrollState;->mRefreshRate:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_25

    .line 350
    sget v0, Lcom/mediatek/boostfwk/info/ScrollState;->REFRESHRATE_60:F

    sput v0, Lcom/mediatek/boostfwk/info/ScrollState;->mRefreshRate:F

    .line 352
    :cond_25
    sget v0, Lcom/mediatek/boostfwk/info/ScrollState;->mRefreshRate:F

    return v0
.end method

.method public static blacklist isScrolling()Z
    .registers 2

    .line 239
    sget v0, Lcom/mediatek/boostfwk/info/ScrollState;->mScrollStatus:I

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-eqz v0, :cond_7

    goto :goto_8

    :cond_7
    const/4 v1, 0x0

    :goto_8
    return v1
.end method

.method public static blacklist isScrollingWhenInput()Z
    .registers 1

    .line 235
    sget v0, Lcom/mediatek/boostfwk/info/ScrollState;->mScrollStatus:I

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public static blacklist isStatus(I)Z
    .registers 2
    .param p0, "status"    # I

    .line 243
    sget v0, Lcom/mediatek/boostfwk/info/ScrollState;->mScrollStatus:I

    and-int/2addr v0, p0

    if-eqz v0, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    return v0
.end method

.method private static blacklist notfiyMbrainScrolling()V
    .registers 4

    .line 171
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isEnableSBEMbrain()Z

    move-result v0

    if-eqz v0, :cond_39

    sget-object v0, Lcom/mediatek/boostfwk/info/ScrollState;->mCurT3ScrollData:Lcom/mediatek/boostfwk/info/ScrollMbrainSync$T3Data;

    iget-wide v0, v0, Lcom/mediatek/boostfwk/info/ScrollMbrainSync$T3Data;->mScrollEndTime:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_39

    .line 172
    invoke-static {}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getInstance()Lcom/mediatek/boostfwk/info/ActivityInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getRenderThreadTid()I

    move-result v0

    .line 173
    .local v0, "renderthread":I
    if-lez v0, :cond_34

    .line 174
    sget-object v1, Lcom/mediatek/boostfwk/info/ScrollState;->mCurT3ScrollData:Lcom/mediatek/boostfwk/info/ScrollMbrainSync$T3Data;

    invoke-static {}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getInstance()Lcom/mediatek/boostfwk/info/ActivityInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mediatek/boostfwk/info/ActivityInfo;->getRenderThreadTid()I

    move-result v2

    int-to-long v2, v2

    iput-wide v2, v1, Lcom/mediatek/boostfwk/info/ScrollMbrainSync$T3Data;->mRenderTid:J

    .line 175
    sget-object v1, Lcom/mediatek/boostfwk/info/ScrollState;->mCurT3ScrollData:Lcom/mediatek/boostfwk/info/ScrollMbrainSync$T3Data;

    invoke-virtual {v1}, Lcom/mediatek/boostfwk/info/ScrollMbrainSync$T3Data;->getCopy()Lcom/mediatek/boostfwk/info/ScrollMbrainSync$T3Data;

    move-result-object v1

    .line 176
    .local v1, "curT2Data":Lcom/mediatek/boostfwk/info/ScrollMbrainSync$T3Data;
    invoke-static {}, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->getInstance()Lcom/mediatek/boostfwk/info/ScrollMbrainSync;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/mediatek/boostfwk/info/ScrollMbrainSync;->onSendToMbrain(Lcom/mediatek/boostfwk/info/ScrollMbrainSync$T3Data;)V

    .line 179
    .end local v1    # "curT2Data":Lcom/mediatek/boostfwk/info/ScrollMbrainSync$T3Data;
    :cond_34
    sget-object v1, Lcom/mediatek/boostfwk/info/ScrollState;->mCurT3ScrollData:Lcom/mediatek/boostfwk/info/ScrollMbrainSync$T3Data;

    invoke-virtual {v1}, Lcom/mediatek/boostfwk/info/ScrollMbrainSync$T3Data;->clear()V

    .line 181
    .end local v0    # "renderthread":I
    :cond_39
    return-void
.end method

.method private static declared-synchronized blacklist notifyRefreshRateChangedIfNeeded()V
    .registers 6

    const-class v0, Lcom/mediatek/boostfwk/info/ScrollState;

    monitor-enter v0

    .line 295
    const/4 v1, 0x0

    .line 296
    .local v1, "displayId":I
    :try_start_4
    invoke-static {}, Landroid/hardware/display/DisplayManagerGlobal;->getInstance()Landroid/hardware/display/DisplayManagerGlobal;

    move-result-object v2

    .line 297
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/hardware/display/DisplayManagerGlobal;->getDisplayInfo(I)Landroid/view/DisplayInfo;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/DisplayInfo;->getRefreshRate()F

    move-result v2

    .line 298
    .local v2, "refreshRate":F
    sget v3, Lcom/mediatek/boostfwk/info/ScrollState;->mRefreshRate:F

    cmpl-float v3, v2, v3

    if-eqz v3, :cond_33

    .line 299
    sput v2, Lcom/mediatek/boostfwk/info/ScrollState;->mRefreshRate:F

    .line 300
    const v3, 0x4e6e6b28    # 1.0E9f

    div-float/2addr v3, v2

    .line 301
    .local v3, "frameIntervalNanos":F
    sget-object v4, Lcom/mediatek/boostfwk/info/ScrollState;->mRefreshRateListeners:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_23
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_33

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/mediatek/boostfwk/info/ScrollState$RefreshRateChangedListener;

    .line 302
    .local v5, "listener":Lcom/mediatek/boostfwk/info/ScrollState$RefreshRateChangedListener;
    invoke-interface {v5, v1, v2, v3}, Lcom/mediatek/boostfwk/info/ScrollState$RefreshRateChangedListener;->onDisplayRefreshRateChanged(IFF)V
    :try_end_32
    .catchall {:try_start_4 .. :try_end_32} :catchall_35

    .line 303
    .end local v5    # "listener":Lcom/mediatek/boostfwk/info/ScrollState$RefreshRateChangedListener;
    goto :goto_23

    .line 305
    .end local v3    # "frameIntervalNanos":F
    :cond_33
    monitor-exit v0

    return-void

    .line 294
    .end local v1    # "displayId":I
    .end local v2    # "refreshRate":F
    :catchall_35
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static blacklist onGestureFling(Z)V
    .registers 5
    .param p0, "fling"    # Z

    .line 199
    sget-object v0, Lcom/mediatek/boostfwk/info/ScrollState;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 200
    const/16 v1, 0x8

    :try_start_5
    invoke-static {v1, p0}, Lcom/mediatek/boostfwk/info/ScrollState;->updateScrollState(IZ)I

    .line 201
    sget-object v1, Lcom/mediatek/boostfwk/info/ScrollState;->mScrollStateListeners:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mediatek/boostfwk/info/ScrollState$ScrollStateListener;

    .line 202
    .local v2, "scrollStateListener":Lcom/mediatek/boostfwk/info/ScrollState$ScrollStateListener;
    const/4 v3, 0x0

    invoke-interface {v2, p0, v3}, Lcom/mediatek/boostfwk/info/ScrollState$ScrollStateListener;->onFling(ZZ)V

    .line 203
    .end local v2    # "scrollStateListener":Lcom/mediatek/boostfwk/info/ScrollState$ScrollStateListener;
    goto :goto_e

    .line 204
    :cond_1f
    monitor-exit v0

    .line 205
    return-void

    .line 204
    :catchall_21
    move-exception v1

    monitor-exit v0
    :try_end_23
    .catchall {:try_start_5 .. :try_end_23} :catchall_21

    throw v1
.end method

.method public static blacklist onScrollWhenMove(Z)V
    .registers 5
    .param p0, "start"    # Z

    .line 212
    const/4 v0, 0x2

    invoke-static {v0, p0}, Lcom/mediatek/boostfwk/info/ScrollState;->updateScrollState(IZ)I

    .line 213
    const-string v0, "ScrollingWhenMove"

    const-wide/16 v1, 0x8

    if-eqz p0, :cond_10

    .line 214
    sget v3, Lcom/mediatek/boostfwk/info/ScrollState;->TOUCH_TRACE_COOKIE:I

    invoke-static {v1, v2, v0, v3}, Landroid/os/Trace;->asyncTraceBegin(JLjava/lang/String;I)V

    goto :goto_15

    .line 216
    :cond_10
    sget v3, Lcom/mediatek/boostfwk/info/ScrollState;->TOUCH_TRACE_COOKIE:I

    invoke-static {v1, v2, v0, v3}, Landroid/os/Trace;->asyncTraceEnd(JLjava/lang/String;I)V

    .line 218
    :goto_15
    return-void
.end method

.method public static blacklist onScrolling()Z
    .registers 1

    .line 118
    sget-boolean v0, Lcom/mediatek/boostfwk/info/ScrollState;->mIsScrolling:Z

    return v0
.end method

.method private static blacklist registerDisplyListenerIfNeeded()V
    .registers 8

    .line 309
    sget-object v0, Lcom/mediatek/boostfwk/info/ScrollState;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 310
    :try_start_3
    sget-object v1, Lcom/mediatek/boostfwk/info/ScrollState;->mDisplayListener:Landroid/hardware/display/DisplayManager$DisplayListener;

    if-eqz v1, :cond_9

    .line 311
    monitor-exit v0

    return-void

    .line 313
    :cond_9
    new-instance v1, Lcom/mediatek/boostfwk/info/ScrollState$1;

    invoke-direct {v1}, Lcom/mediatek/boostfwk/info/ScrollState$1;-><init>()V

    sput-object v1, Lcom/mediatek/boostfwk/info/ScrollState;->mDisplayListener:Landroid/hardware/display/DisplayManager$DisplayListener;

    .line 329
    invoke-static {}, Landroid/app/ActivityThread;->currentPackageName()Ljava/lang/String;

    move-result-object v1

    .line 330
    .local v1, "packgeName":Ljava/lang/String;
    if-eqz v1, :cond_28

    .line 331
    invoke-static {}, Landroid/hardware/display/DisplayManagerGlobal;->getInstance()Landroid/hardware/display/DisplayManagerGlobal;

    move-result-object v2

    sget-object v3, Lcom/mediatek/boostfwk/info/ScrollState;->mDisplayListener:Landroid/hardware/display/DisplayManager$DisplayListener;

    new-instance v4, Landroid/os/Handler;

    invoke-direct {v4}, Landroid/os/Handler;-><init>()V

    const-wide/16 v5, 0x4

    move-object v7, v1

    invoke-virtual/range {v2 .. v7}, Landroid/hardware/display/DisplayManagerGlobal;->registerDisplayListener(Landroid/hardware/display/DisplayManager$DisplayListener;Landroid/os/Handler;JLjava/lang/String;)V

    goto :goto_2f

    .line 336
    :cond_28
    const-string v2, "ScrollState"

    const-string v3, "sbe not control this app for current packagename null."

    invoke-static {v2, v3}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLoge(Ljava/lang/String;Ljava/lang/String;)V

    .line 338
    .end local v1    # "packgeName":Ljava/lang/String;
    :goto_2f
    monitor-exit v0

    .line 339
    return-void

    .line 338
    :catchall_31
    move-exception v1

    monitor-exit v0
    :try_end_33
    .catchall {:try_start_3 .. :try_end_33} :catchall_31

    throw v1
.end method

.method public static blacklist registerRefreshRateChangedListener(Lcom/mediatek/boostfwk/info/ScrollState$RefreshRateChangedListener;)V
    .registers 2
    .param p0, "listener"    # Lcom/mediatek/boostfwk/info/ScrollState$RefreshRateChangedListener;

    .line 280
    if-nez p0, :cond_3

    .line 281
    return-void

    .line 284
    :cond_3
    sget-object v0, Lcom/mediatek/boostfwk/info/ScrollState;->mRefreshRateListeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 285
    return-void
.end method

.method public static blacklist registerScrollStateListener(Lcom/mediatek/boostfwk/info/ScrollState$ScrollStateListener;)V
    .registers 3
    .param p0, "listener"    # Lcom/mediatek/boostfwk/info/ScrollState$ScrollStateListener;

    .line 100
    if-nez p0, :cond_3

    .line 101
    return-void

    .line 103
    :cond_3
    sget-object v0, Lcom/mediatek/boostfwk/info/ScrollState;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 104
    :try_start_6
    sget-object v1, Lcom/mediatek/boostfwk/info/ScrollState;->mScrollStateListeners:Ljava/util/ArrayList;

    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 105
    monitor-exit v0

    .line 106
    return-void

    .line 105
    :catchall_d
    move-exception v1

    monitor-exit v0
    :try_end_f
    .catchall {:try_start_6 .. :try_end_f} :catchall_d

    throw v1
.end method

.method public static blacklist scrollStatus2Str()Ljava/lang/String;
    .registers 3

    .line 247
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-nez v0, :cond_7

    .line 248
    const-string v0, ""

    return-object v0

    .line 250
    :cond_7
    const-string v0, ""

    .line 251
    .local v0, "result":Ljava/lang/String;
    const/4 v1, 0x0

    invoke-static {v1}, Lcom/mediatek/boostfwk/info/ScrollState;->isStatus(I)Z

    move-result v1

    if-eqz v1, :cond_14

    .line 252
    const-string v0, "SCROLL_STATUS_NON_SCROLL"

    goto/16 :goto_a2

    .line 253
    :cond_14
    const/4 v1, 0x1

    invoke-static {v1}, Lcom/mediatek/boostfwk/info/ScrollState;->isStatus(I)Z

    move-result v1

    if-eqz v1, :cond_a2

    .line 254
    const-string v0, "SCROLL_STATUS_SCROLLING"

    .line 255
    const/4 v1, 0x2

    invoke-static {v1}, Lcom/mediatek/boostfwk/info/ScrollState;->isStatus(I)Z

    move-result v1

    if-eqz v1, :cond_37

    .line 256
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " & SCROLL_STATUS_INPUT"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 258
    :cond_37
    const/4 v1, 0x4

    invoke-static {v1}, Lcom/mediatek/boostfwk/info/ScrollState;->isStatus(I)Z

    move-result v1

    if-eqz v1, :cond_51

    .line 259
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " & SCROLL_STATUS_FLING_AOSP"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 261
    :cond_51
    const/16 v1, 0x8

    invoke-static {v1}, Lcom/mediatek/boostfwk/info/ScrollState;->isStatus(I)Z

    move-result v1

    if-eqz v1, :cond_6c

    .line 262
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " & SCROLL_STATUS_FLING_GESTURE"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 264
    :cond_6c
    const/16 v1, 0x10

    invoke-static {v1}, Lcom/mediatek/boostfwk/info/ScrollState;->isStatus(I)Z

    move-result v1

    if-eqz v1, :cond_87

    .line 265
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " & SCROLL_STATUS_VERTICAL"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 267
    :cond_87
    const/16 v1, 0x20

    invoke-static {v1}, Lcom/mediatek/boostfwk/info/ScrollState;->isStatus(I)Z

    move-result v1

    if-eqz v1, :cond_a2

    .line 268
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " & SCROLL_STATUS_HORIZONTAL"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 271
    :cond_a2
    :goto_a2
    return-object v0
.end method

.method public static blacklist setFling(Z)V
    .registers 6
    .param p0, "fling"    # Z

    .line 189
    sput-boolean p0, Lcom/mediatek/boostfwk/info/ScrollState;->mIsAOSPFling:Z

    .line 190
    sget-object v0, Lcom/mediatek/boostfwk/info/ScrollState;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 191
    const/4 v1, 0x4

    :try_start_6
    invoke-static {v1, p0}, Lcom/mediatek/boostfwk/info/ScrollState;->updateScrollState(IZ)I

    .line 192
    sget-object v1, Lcom/mediatek/boostfwk/info/ScrollState;->mScrollStateListeners:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_22

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mediatek/boostfwk/info/ScrollState$ScrollStateListener;

    .line 193
    .local v2, "scrollStateListener":Lcom/mediatek/boostfwk/info/ScrollState$ScrollStateListener;
    sget-boolean v3, Lcom/mediatek/boostfwk/info/ScrollState;->mIsAOSPFling:Z

    const/4 v4, 0x1

    invoke-interface {v2, v3, v4}, Lcom/mediatek/boostfwk/info/ScrollState$ScrollStateListener;->onFling(ZZ)V

    .line 194
    .end local v2    # "scrollStateListener":Lcom/mediatek/boostfwk/info/ScrollState$ScrollStateListener;
    goto :goto_f

    .line 195
    :cond_22
    monitor-exit v0

    .line 196
    return-void

    .line 195
    :catchall_24
    move-exception v1

    monitor-exit v0
    :try_end_26
    .catchall {:try_start_6 .. :try_end_26} :catchall_24

    throw v1
.end method

.method public static blacklist setHorizontal()V
    .registers 2

    .line 128
    const/16 v0, 0x20

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/mediatek/boostfwk/info/ScrollState;->updateScrollState(IZ)I

    .line 129
    return-void
.end method

.method public static blacklist setScrolling(ZLjava/lang/String;)Z
    .registers 11
    .param p0, "scroll"    # Z
    .param p1, "msg"    # Ljava/lang/String;

    .line 138
    sget-boolean v0, Lcom/mediatek/boostfwk/info/ScrollState;->mIsScrolling:Z

    .line 139
    .local v0, "last":Z
    sput-boolean p0, Lcom/mediatek/boostfwk/info/ScrollState;->mIsScrolling:Z

    .line 140
    sget-object v1, Lcom/mediatek/boostfwk/info/ScrollState;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 141
    :try_start_7
    sget-boolean v2, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v2, :cond_2b

    .line 142
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "scroll state changed to "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " because:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/boostfwk/utils/LogUtil;->trace(Ljava/lang/String;)V

    .line 144
    :cond_2b
    sget-boolean v2, Lcom/mediatek/boostfwk/info/ScrollState;->mIsScrolling:Z

    const/4 v3, 0x0

    if-eq v0, v2, :cond_8c

    .line 145
    sget-object v2, Lcom/mediatek/boostfwk/info/ScrollState;->mScrollStateListeners:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_36
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_48

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mediatek/boostfwk/info/ScrollState$ScrollStateListener;

    .line 146
    .local v4, "scrollStateListener":Lcom/mediatek/boostfwk/info/ScrollState$ScrollStateListener;
    sget-boolean v5, Lcom/mediatek/boostfwk/info/ScrollState;->mIsScrolling:Z

    invoke-interface {v4, v5}, Lcom/mediatek/boostfwk/info/ScrollState$ScrollStateListener;->onScroll(Z)V

    .line 147
    .end local v4    # "scrollStateListener":Lcom/mediatek/boostfwk/info/ScrollState$ScrollStateListener;
    goto :goto_36

    .line 148
    :cond_48
    sget-boolean v2, Lcom/mediatek/boostfwk/info/ScrollState;->mIsScrolling:Z

    const-wide/16 v4, 0x8

    const/4 v6, 0x1

    if-eqz v2, :cond_6a

    .line 149
    sget-boolean v2, Lcom/mediatek/boostfwk/info/ScrollState;->mIsScrolling:Z

    invoke-static {v6, v2}, Lcom/mediatek/boostfwk/info/ScrollState;->updateScrollState(IZ)I

    .line 150
    const-string v2, "Scrolling"

    sget v3, Lcom/mediatek/boostfwk/info/ScrollState;->SCROL_TRACE_COOKIE:I

    invoke-static {v4, v5, v2, v3}, Landroid/os/Trace;->asyncTraceBegin(JLjava/lang/String;I)V

    .line 151
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isEnableSBEMbrain()Z

    move-result v2

    if-eqz v2, :cond_87

    .line 152
    sget-object v2, Lcom/mediatek/boostfwk/info/ScrollState;->mCurT3ScrollData:Lcom/mediatek/boostfwk/info/ScrollMbrainSync$T3Data;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iput-wide v3, v2, Lcom/mediatek/boostfwk/info/ScrollMbrainSync$T3Data;->mScrollStartTime:J

    goto :goto_87

    .line 155
    :cond_6a
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isEnableSBEMbrain()Z

    move-result v2

    if-eqz v2, :cond_7e

    .line 156
    sget-object v2, Lcom/mediatek/boostfwk/info/ScrollState;->mCurT3ScrollData:Lcom/mediatek/boostfwk/info/ScrollMbrainSync$T3Data;

    sget v7, Lcom/mediatek/boostfwk/info/ScrollState;->mScrollStatus:I

    iput v7, v2, Lcom/mediatek/boostfwk/info/ScrollMbrainSync$T3Data;->mScrollType:I

    .line 157
    sget-object v2, Lcom/mediatek/boostfwk/info/ScrollState;->mCurT3ScrollData:Lcom/mediatek/boostfwk/info/ScrollMbrainSync$T3Data;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    iput-wide v7, v2, Lcom/mediatek/boostfwk/info/ScrollMbrainSync$T3Data;->mScrollEndTime:J

    .line 159
    :cond_7e
    sput v3, Lcom/mediatek/boostfwk/info/ScrollState;->mScrollStatus:I

    .line 160
    const-string v2, "Scrolling"

    sget v3, Lcom/mediatek/boostfwk/info/ScrollState;->SCROL_TRACE_COOKIE:I

    invoke-static {v4, v5, v2, v3}, Landroid/os/Trace;->asyncTraceEnd(JLjava/lang/String;I)V

    .line 162
    :cond_87
    :goto_87
    invoke-static {}, Lcom/mediatek/boostfwk/info/ScrollState;->notfiyMbrainScrolling()V

    .line 163
    monitor-exit v1

    return v6

    .line 165
    :cond_8c
    monitor-exit v1

    .line 166
    return v3

    .line 165
    :catchall_8e
    move-exception v2

    monitor-exit v1
    :try_end_90
    .catchall {:try_start_7 .. :try_end_90} :catchall_8e

    throw v2
.end method

.method public static blacklist setVertical()V
    .registers 2

    .line 123
    const/16 v0, 0x10

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/mediatek/boostfwk/info/ScrollState;->updateScrollState(IZ)I

    .line 124
    return-void
.end method

.method public static blacklist unregisterRefreshRateChangedListener(Lcom/mediatek/boostfwk/info/ScrollState$RefreshRateChangedListener;)V
    .registers 2
    .param p0, "listener"    # Lcom/mediatek/boostfwk/info/ScrollState$RefreshRateChangedListener;

    .line 288
    if-nez p0, :cond_3

    .line 289
    return-void

    .line 291
    :cond_3
    sget-object v0, Lcom/mediatek/boostfwk/info/ScrollState;->mRefreshRateListeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 292
    return-void
.end method

.method public static blacklist unregisterScrollStateListener(Lcom/mediatek/boostfwk/info/ScrollState$ScrollStateListener;)V
    .registers 3
    .param p0, "listener"    # Lcom/mediatek/boostfwk/info/ScrollState$ScrollStateListener;

    .line 109
    if-nez p0, :cond_3

    .line 110
    return-void

    .line 112
    :cond_3
    sget-object v0, Lcom/mediatek/boostfwk/info/ScrollState;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 113
    :try_start_6
    sget-object v1, Lcom/mediatek/boostfwk/info/ScrollState;->mScrollStateListeners:Ljava/util/ArrayList;

    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 114
    monitor-exit v0

    .line 115
    return-void

    .line 114
    :catchall_d
    move-exception v1

    monitor-exit v0
    :try_end_f
    .catchall {:try_start_6 .. :try_end_f} :catchall_d

    throw v1
.end method

.method public static blacklist updateScrollState(IZ)I
    .registers 5
    .param p0, "mask"    # I
    .param p1, "add"    # Z

    .line 221
    sget-object v0, Lcom/mediatek/boostfwk/info/ScrollState;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 222
    if-eqz p1, :cond_b

    .line 223
    :try_start_5
    sget v1, Lcom/mediatek/boostfwk/info/ScrollState;->mScrollStatus:I

    or-int/2addr v1, p0

    sput v1, Lcom/mediatek/boostfwk/info/ScrollState;->mScrollStatus:I

    goto :goto_11

    .line 225
    :cond_b
    sget v1, Lcom/mediatek/boostfwk/info/ScrollState;->mScrollStatus:I

    not-int v2, p0

    and-int/2addr v1, v2

    sput v1, Lcom/mediatek/boostfwk/info/ScrollState;->mScrollStatus:I

    .line 227
    :goto_11
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_5 .. :try_end_12} :catchall_33

    .line 228
    sget-boolean v0, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_30

    .line 229
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updatescrollstatus to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/mediatek/boostfwk/info/ScrollState;->scrollStatus2Str()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/boostfwk/utils/LogUtil;->trace(Ljava/lang/String;)V

    .line 231
    :cond_30
    sget v0, Lcom/mediatek/boostfwk/info/ScrollState;->mScrollStatus:I

    return v0

    .line 227
    :catchall_33
    move-exception v1

    :try_start_34
    monitor-exit v0
    :try_end_35
    .catchall {:try_start_34 .. :try_end_35} :catchall_33

    throw v1
.end method
