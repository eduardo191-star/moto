.class public Lcom/android/internal/jank/FrameTracker;
.super Landroid/view/SurfaceControl$OnJankDataListener;
.source "FrameTracker.java"

# interfaces
.implements Landroid/graphics/HardwareRendererObserver$OnFrameMetricsAvailableListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/internal/jank/FrameTracker$ChoreographerWrapper;,
        Lcom/android/internal/jank/FrameTracker$SurfaceControlWrapper;,
        Lcom/android/internal/jank/FrameTracker$StatsLogWrapper;,
        Lcom/android/internal/jank/FrameTracker$ThreadedRendererWrapper;,
        Lcom/android/internal/jank/FrameTracker$FrameMetricsWrapper;,
        Lcom/android/internal/jank/FrameTracker$ViewRootWrapper;,
        Lcom/android/internal/jank/FrameTracker$FrameTrackerListener;,
        Lcom/android/internal/jank/FrameTracker$JankInfo;,
        Lcom/android/internal/jank/FrameTracker$Reasons;
    }
.end annotation


# static fields
.field private static final blacklist FLUSH_DELAY_MILLISECOND:I = 0x3c

.field private static final blacklist INVALID_ID:J = -0x1L

.field private static final blacklist MAX_FLUSH_ATTEMPTS:I = 0x3

.field private static final blacklist MAX_LENGTH_EVENT_DESC:I = 0x7f

.field public static final blacklist NANOS_IN_MILLISECOND:I = 0xf4240

.field static final blacklist REASON_CANCEL_NORMAL:I = 0x10

.field static final blacklist REASON_CANCEL_NOT_BEGUN:I = 0x11

.field static final blacklist REASON_CANCEL_SAME_VSYNC:I = 0x12

.field static final blacklist REASON_CANCEL_TIMEOUT:I = 0x13

.field static final blacklist REASON_END_NORMAL:I = 0x0

.field static final blacklist REASON_END_SURFACE_DESTROYED:I = 0x1

.field static final blacklist REASON_END_UNKNOWN:I = -0x1

.field private static final blacklist TAG:Ljava/lang/String; = "FrameTracker"


# instance fields
.field private blacklist mBeginVsyncId:J

.field private blacklist mCancelled:Z

.field private final blacklist mChoreographer:Lcom/android/internal/jank/FrameTracker$ChoreographerWrapper;

.field private final blacklist mConfig:Lcom/android/internal/jank/InteractionJankMonitor$Configuration;

.field private final blacklist mDeferMonitoring:Z

.field private final blacklist mDisplayId:I

.field private blacklist mEndVsyncId:J

.field private final blacklist mHandler:Landroid/os/Handler;

.field private final blacklist mJankInfos:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/android/internal/jank/FrameTracker$JankInfo;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mListener:Lcom/android/internal/jank/FrameTracker$FrameTrackerListener;

.field private blacklist mMetricsFinalized:Z

.field private final blacklist mMetricsWrapper:Lcom/android/internal/jank/FrameTracker$FrameMetricsWrapper;

.field private final blacklist mObserver:Landroid/graphics/HardwareRendererObserver;

.field private final blacklist mRendererWrapper:Lcom/android/internal/jank/FrameTracker$ThreadedRendererWrapper;

.field private final blacklist mStatsLog:Lcom/android/internal/jank/FrameTracker$StatsLogWrapper;

.field private final blacklist mSurfaceChangedCallback:Landroid/view/ViewRootImpl$SurfaceChangedCallback;

.field private blacklist mSurfaceControl:Landroid/view/SurfaceControl;

.field private final blacklist mSurfaceControlWrapper:Lcom/android/internal/jank/FrameTracker$SurfaceControlWrapper;

.field public final blacklist mSurfaceOnly:Z

.field private final blacklist mTraceThresholdFrameTimeMillis:I

.field private final blacklist mTraceThresholdMissedFrames:I

.field private blacklist mTracingStarted:Z

.field private final blacklist mViewRoot:Lcom/android/internal/jank/FrameTracker$ViewRootWrapper;

.field private blacklist mWaitForFinishTimedOut:Ljava/lang/Runnable;


# direct methods
.method public static synthetic blacklist $r8$lambda$OVeLaqcN9IKIE5Wad60L5pZL8A0(Lcom/android/internal/jank/FrameTracker;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/internal/jank/FrameTracker;->lambda$onFrameMetricsAvailable$1()V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$dDKr_V-_msVAT9vJjSH5THIWrwU(Lcom/android/internal/jank/FrameTracker;[Landroid/view/SurfaceControl$JankData;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/internal/jank/FrameTracker;->lambda$onJankDataAvailable$0([Landroid/view/SurfaceControl$JankData;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$nODy56noZxnLNFzf_DRK46KMZpI(Lcom/android/internal/jank/FrameTracker;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/internal/jank/FrameTracker;->beginInternal()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmBeginVsyncId(Lcom/android/internal/jank/FrameTracker;)J
    .registers 3

    iget-wide v0, p0, Lcom/android/internal/jank/FrameTracker;->mBeginVsyncId:J

    return-wide v0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmHandler(Lcom/android/internal/jank/FrameTracker;)Landroid/os/Handler;
    .registers 1

    iget-object p0, p0, Lcom/android/internal/jank/FrameTracker;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmMetricsFinalized(Lcom/android/internal/jank/FrameTracker;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/android/internal/jank/FrameTracker;->mMetricsFinalized:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSurfaceControl(Lcom/android/internal/jank/FrameTracker;)Landroid/view/SurfaceControl;
    .registers 1

    iget-object p0, p0, Lcom/android/internal/jank/FrameTracker;->mSurfaceControl:Landroid/view/SurfaceControl;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSurfaceControlWrapper(Lcom/android/internal/jank/FrameTracker;)Lcom/android/internal/jank/FrameTracker$SurfaceControlWrapper;
    .registers 1

    iget-object p0, p0, Lcom/android/internal/jank/FrameTracker;->mSurfaceControlWrapper:Lcom/android/internal/jank/FrameTracker$SurfaceControlWrapper;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmViewRoot(Lcom/android/internal/jank/FrameTracker;)Lcom/android/internal/jank/FrameTracker$ViewRootWrapper;
    .registers 1

    iget-object p0, p0, Lcom/android/internal/jank/FrameTracker;->mViewRoot:Lcom/android/internal/jank/FrameTracker$ViewRootWrapper;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmWaitForFinishTimedOut(Lcom/android/internal/jank/FrameTracker;)Ljava/lang/Runnable;
    .registers 1

    iget-object p0, p0, Lcom/android/internal/jank/FrameTracker;->mWaitForFinishTimedOut:Ljava/lang/Runnable;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmSurfaceControl(Lcom/android/internal/jank/FrameTracker;Landroid/view/SurfaceControl;)V
    .registers 2

    iput-object p1, p0, Lcom/android/internal/jank/FrameTracker;->mSurfaceControl:Landroid/view/SurfaceControl;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmWaitForFinishTimedOut(Lcom/android/internal/jank/FrameTracker;Ljava/lang/Runnable;)V
    .registers 2

    iput-object p1, p0, Lcom/android/internal/jank/FrameTracker;->mWaitForFinishTimedOut:Ljava/lang/Runnable;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mfinish(Lcom/android/internal/jank/FrameTracker;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/internal/jank/FrameTracker;->finish()V

    return-void
.end method

.method public constructor blacklist <init>(Lcom/android/internal/jank/InteractionJankMonitor$Configuration;Lcom/android/internal/jank/FrameTracker$ThreadedRendererWrapper;Lcom/android/internal/jank/FrameTracker$ViewRootWrapper;Lcom/android/internal/jank/FrameTracker$SurfaceControlWrapper;Lcom/android/internal/jank/FrameTracker$ChoreographerWrapper;Lcom/android/internal/jank/FrameTracker$FrameMetricsWrapper;Lcom/android/internal/jank/FrameTracker$StatsLogWrapper;IILcom/android/internal/jank/FrameTracker$FrameTrackerListener;)V
    .registers 16
    .param p1, "config"    # Lcom/android/internal/jank/InteractionJankMonitor$Configuration;
    .param p2, "renderer"    # Lcom/android/internal/jank/FrameTracker$ThreadedRendererWrapper;
    .param p3, "viewRootWrapper"    # Lcom/android/internal/jank/FrameTracker$ViewRootWrapper;
    .param p4, "surfaceControlWrapper"    # Lcom/android/internal/jank/FrameTracker$SurfaceControlWrapper;
    .param p5, "choreographer"    # Lcom/android/internal/jank/FrameTracker$ChoreographerWrapper;
    .param p6, "metrics"    # Lcom/android/internal/jank/FrameTracker$FrameMetricsWrapper;
    .param p7, "statsLog"    # Lcom/android/internal/jank/FrameTracker$StatsLogWrapper;
    .param p8, "traceThresholdMissedFrames"    # I
    .param p9, "traceThresholdFrameTimeMillis"    # I
    .param p10, "listener"    # Lcom/android/internal/jank/FrameTracker$FrameTrackerListener;

    .line 205
    invoke-direct {p0}, Landroid/view/SurfaceControl$OnJankDataListener;-><init>()V

    .line 105
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/internal/jank/FrameTracker;->mJankInfos:Landroid/util/SparseArray;

    .line 121
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/android/internal/jank/FrameTracker;->mBeginVsyncId:J

    .line 122
    iput-wide v0, p0, Lcom/android/internal/jank/FrameTracker;->mEndVsyncId:J

    .line 124
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/internal/jank/FrameTracker;->mCancelled:Z

    .line 125
    iput-boolean v0, p0, Lcom/android/internal/jank/FrameTracker;->mTracingStarted:Z

    .line 206
    invoke-virtual {p1}, Lcom/android/internal/jank/InteractionJankMonitor$Configuration;->isSurfaceOnly()Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/internal/jank/FrameTracker;->mSurfaceOnly:Z

    .line 207
    iput-object p1, p0, Lcom/android/internal/jank/FrameTracker;->mConfig:Lcom/android/internal/jank/InteractionJankMonitor$Configuration;

    .line 208
    invoke-virtual {p1}, Lcom/android/internal/jank/InteractionJankMonitor$Configuration;->getHandler()Landroid/os/Handler;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/jank/FrameTracker;->mHandler:Landroid/os/Handler;

    .line 209
    iput-object p5, p0, Lcom/android/internal/jank/FrameTracker;->mChoreographer:Lcom/android/internal/jank/FrameTracker$ChoreographerWrapper;

    .line 210
    iput-object p4, p0, Lcom/android/internal/jank/FrameTracker;->mSurfaceControlWrapper:Lcom/android/internal/jank/FrameTracker$SurfaceControlWrapper;

    .line 211
    iput-object p7, p0, Lcom/android/internal/jank/FrameTracker;->mStatsLog:Lcom/android/internal/jank/FrameTracker$StatsLogWrapper;

    .line 212
    invoke-virtual {p1}, Lcom/android/internal/jank/InteractionJankMonitor$Configuration;->shouldDeferMonitor()Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/internal/jank/FrameTracker;->mDeferMonitoring:Z

    .line 215
    iget-boolean v1, p0, Lcom/android/internal/jank/FrameTracker;->mSurfaceOnly:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_36

    move-object v1, v2

    goto :goto_37

    :cond_36
    move-object v1, p2

    :goto_37
    iput-object v1, p0, Lcom/android/internal/jank/FrameTracker;->mRendererWrapper:Lcom/android/internal/jank/FrameTracker$ThreadedRendererWrapper;

    .line 216
    iget-boolean v1, p0, Lcom/android/internal/jank/FrameTracker;->mSurfaceOnly:Z

    if-eqz v1, :cond_3f

    move-object v1, v2

    goto :goto_40

    :cond_3f
    move-object v1, p6

    :goto_40
    iput-object v1, p0, Lcom/android/internal/jank/FrameTracker;->mMetricsWrapper:Lcom/android/internal/jank/FrameTracker$FrameMetricsWrapper;

    .line 217
    iget-boolean v1, p0, Lcom/android/internal/jank/FrameTracker;->mSurfaceOnly:Z

    if-eqz v1, :cond_48

    move-object v1, v2

    goto :goto_49

    :cond_48
    move-object v1, p3

    :goto_49
    iput-object v1, p0, Lcom/android/internal/jank/FrameTracker;->mViewRoot:Lcom/android/internal/jank/FrameTracker$ViewRootWrapper;

    .line 218
    iget-boolean v1, p0, Lcom/android/internal/jank/FrameTracker;->mSurfaceOnly:Z

    if-eqz v1, :cond_51

    .line 219
    move-object v1, v2

    goto :goto_5e

    .line 220
    :cond_51
    new-instance v1, Landroid/graphics/HardwareRendererObserver;

    iget-object v3, p0, Lcom/android/internal/jank/FrameTracker;->mMetricsWrapper:Lcom/android/internal/jank/FrameTracker$FrameMetricsWrapper;

    invoke-virtual {v3}, Lcom/android/internal/jank/FrameTracker$FrameMetricsWrapper;->getTiming()[J

    move-result-object v3

    iget-object v4, p0, Lcom/android/internal/jank/FrameTracker;->mHandler:Landroid/os/Handler;

    invoke-direct {v1, p0, v3, v4, v0}, Landroid/graphics/HardwareRendererObserver;-><init>(Landroid/graphics/HardwareRendererObserver$OnFrameMetricsAvailableListener;[JLandroid/os/Handler;Z)V

    :goto_5e
    iput-object v1, p0, Lcom/android/internal/jank/FrameTracker;->mObserver:Landroid/graphics/HardwareRendererObserver;

    .line 223
    iput p8, p0, Lcom/android/internal/jank/FrameTracker;->mTraceThresholdMissedFrames:I

    .line 224
    iput p9, p0, Lcom/android/internal/jank/FrameTracker;->mTraceThresholdFrameTimeMillis:I

    .line 225
    iput-object p10, p0, Lcom/android/internal/jank/FrameTracker;->mListener:Lcom/android/internal/jank/FrameTracker$FrameTrackerListener;

    .line 226
    invoke-virtual {p1}, Lcom/android/internal/jank/InteractionJankMonitor$Configuration;->getDisplayId()I

    move-result v0

    iput v0, p0, Lcom/android/internal/jank/FrameTracker;->mDisplayId:I

    .line 228
    iget-boolean v0, p0, Lcom/android/internal/jank/FrameTracker;->mSurfaceOnly:Z

    if-eqz v0, :cond_79

    .line 229
    invoke-virtual {p1}, Lcom/android/internal/jank/InteractionJankMonitor$Configuration;->getSurfaceControl()Landroid/view/SurfaceControl;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/jank/FrameTracker;->mSurfaceControl:Landroid/view/SurfaceControl;

    .line 230
    iput-object v2, p0, Lcom/android/internal/jank/FrameTracker;->mSurfaceChangedCallback:Landroid/view/ViewRootImpl$SurfaceChangedCallback;

    goto :goto_9b

    .line 234
    :cond_79
    iget-object v0, p0, Lcom/android/internal/jank/FrameTracker;->mViewRoot:Lcom/android/internal/jank/FrameTracker$ViewRootWrapper;

    invoke-virtual {v0}, Lcom/android/internal/jank/FrameTracker$ViewRootWrapper;->getSurfaceControl()Landroid/view/SurfaceControl;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/SurfaceControl;->isValid()Z

    move-result v0

    if-eqz v0, :cond_8d

    .line 235
    iget-object v0, p0, Lcom/android/internal/jank/FrameTracker;->mViewRoot:Lcom/android/internal/jank/FrameTracker$ViewRootWrapper;

    invoke-virtual {v0}, Lcom/android/internal/jank/FrameTracker$ViewRootWrapper;->getSurfaceControl()Landroid/view/SurfaceControl;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/jank/FrameTracker;->mSurfaceControl:Landroid/view/SurfaceControl;

    .line 238
    :cond_8d
    new-instance v0, Lcom/android/internal/jank/FrameTracker$1;

    invoke-direct {v0, p0}, Lcom/android/internal/jank/FrameTracker$1;-><init>(Lcom/android/internal/jank/FrameTracker;)V

    iput-object v0, p0, Lcom/android/internal/jank/FrameTracker;->mSurfaceChangedCallback:Landroid/view/ViewRootImpl$SurfaceChangedCallback;

    .line 275
    iget-object v0, p0, Lcom/android/internal/jank/FrameTracker;->mViewRoot:Lcom/android/internal/jank/FrameTracker$ViewRootWrapper;

    iget-object v1, p0, Lcom/android/internal/jank/FrameTracker;->mSurfaceChangedCallback:Landroid/view/ViewRootImpl$SurfaceChangedCallback;

    invoke-virtual {v0, v1}, Lcom/android/internal/jank/FrameTracker$ViewRootWrapper;->addSurfaceChangedCallback(Landroid/view/ViewRootImpl$SurfaceChangedCallback;)V

    .line 277
    :goto_9b
    return-void
.end method

.method private blacklist beginInternal()V
    .registers 5

    .line 315
    iget-boolean v0, p0, Lcom/android/internal/jank/FrameTracker;->mCancelled:Z

    if-nez v0, :cond_44

    iget-wide v0, p0, Lcom/android/internal/jank/FrameTracker;->mEndVsyncId:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-eqz v0, :cond_d

    goto :goto_44

    .line 318
    :cond_d
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/internal/jank/FrameTracker;->mTracingStarted:Z

    .line 319
    iget-object v0, p0, Lcom/android/internal/jank/FrameTracker;->mConfig:Lcom/android/internal/jank/InteractionJankMonitor$Configuration;

    invoke-virtual {v0}, Lcom/android/internal/jank/InteractionJankMonitor$Configuration;->getSessionName()Ljava/lang/String;

    move-result-object v0

    .line 320
    .local v0, "name":Ljava/lang/String;
    iget-wide v1, p0, Lcom/android/internal/jank/FrameTracker;->mBeginVsyncId:J

    long-to-int v1, v1

    const-wide/16 v2, 0x1000

    invoke-static {v2, v3, v0, v0, v1}, Landroid/os/Trace;->asyncTraceForTrackBegin(JLjava/lang/String;Ljava/lang/String;I)V

    .line 321
    const-string v1, "FT#beginVsync"

    iget-wide v2, p0, Lcom/android/internal/jank/FrameTracker;->mBeginVsyncId:J

    invoke-direct {p0, v1, v2, v3}, Lcom/android/internal/jank/FrameTracker;->markEvent(Ljava/lang/String;J)V

    .line 322
    iget-object v1, p0, Lcom/android/internal/jank/FrameTracker;->mSurfaceControl:Landroid/view/SurfaceControl;

    invoke-virtual {v1}, Landroid/view/SurfaceControl;->getLayerId()I

    move-result v1

    int-to-long v1, v1

    const-string v3, "FT#layerId"

    invoke-direct {p0, v3, v1, v2}, Lcom/android/internal/jank/FrameTracker;->markEvent(Ljava/lang/String;J)V

    .line 323
    iget-object v1, p0, Lcom/android/internal/jank/FrameTracker;->mSurfaceControlWrapper:Lcom/android/internal/jank/FrameTracker$SurfaceControlWrapper;

    iget-object v2, p0, Lcom/android/internal/jank/FrameTracker;->mSurfaceControl:Landroid/view/SurfaceControl;

    invoke-virtual {v1, p0, v2}, Lcom/android/internal/jank/FrameTracker$SurfaceControlWrapper;->addJankStatsListener(Landroid/view/SurfaceControl$OnJankDataListener;Landroid/view/SurfaceControl;)V

    .line 324
    iget-boolean v1, p0, Lcom/android/internal/jank/FrameTracker;->mSurfaceOnly:Z

    if-nez v1, :cond_43

    .line 325
    iget-object v1, p0, Lcom/android/internal/jank/FrameTracker;->mRendererWrapper:Lcom/android/internal/jank/FrameTracker$ThreadedRendererWrapper;

    iget-object v2, p0, Lcom/android/internal/jank/FrameTracker;->mObserver:Landroid/graphics/HardwareRendererObserver;

    invoke-virtual {v1, v2}, Lcom/android/internal/jank/FrameTracker$ThreadedRendererWrapper;->addObserver(Landroid/graphics/HardwareRendererObserver;)V

    .line 327
    :cond_43
    return-void

    .line 316
    .end local v0    # "name":Ljava/lang/String;
    :cond_44
    :goto_44
    return-void
.end method

.method private blacklist callbacksReceived(Lcom/android/internal/jank/FrameTracker$JankInfo;)Z
    .registers 3
    .param p1, "info"    # Lcom/android/internal/jank/FrameTracker$JankInfo;

    .line 549
    iget-boolean v0, p0, Lcom/android/internal/jank/FrameTracker;->mSurfaceOnly:Z

    if-eqz v0, :cond_7

    .line 550
    iget-boolean v0, p1, Lcom/android/internal/jank/FrameTracker$JankInfo;->surfaceControlCallbackFired:Z

    goto :goto_12

    .line 551
    :cond_7
    iget-boolean v0, p1, Lcom/android/internal/jank/FrameTracker$JankInfo;->hwuiCallbackFired:Z

    if-eqz v0, :cond_11

    iget-boolean v0, p1, Lcom/android/internal/jank/FrameTracker$JankInfo;->surfaceControlCallbackFired:Z

    if-eqz v0, :cond_11

    const/4 v0, 0x1

    goto :goto_12

    :cond_11
    const/4 v0, 0x0

    .line 549
    :goto_12
    return v0
.end method

.method private blacklist findJankInfo(J)Lcom/android/internal/jank/FrameTracker$JankInfo;
    .registers 5
    .param p1, "frameVsyncId"    # J

    .line 473
    iget-object v0, p0, Lcom/android/internal/jank/FrameTracker;->mJankInfos:Landroid/util/SparseArray;

    long-to-int v1, p1

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/jank/FrameTracker$JankInfo;

    return-object v0
.end method

.method private blacklist finish()V
    .registers 29

    .line 556
    move-object/from16 v0, p0

    iget-boolean v1, v0, Lcom/android/internal/jank/FrameTracker;->mMetricsFinalized:Z

    if-nez v1, :cond_29b

    iget-boolean v1, v0, Lcom/android/internal/jank/FrameTracker;->mCancelled:Z

    if-eqz v1, :cond_c

    goto/16 :goto_29b

    .line 557
    :cond_c
    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/android/internal/jank/FrameTracker;->mMetricsFinalized:Z

    .line 559
    iget-object v2, v0, Lcom/android/internal/jank/FrameTracker;->mHandler:Landroid/os/Handler;

    iget-object v3, v0, Lcom/android/internal/jank/FrameTracker;->mWaitForFinishTimedOut:Ljava/lang/Runnable;

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 560
    const/4 v2, 0x0

    iput-object v2, v0, Lcom/android/internal/jank/FrameTracker;->mWaitForFinishTimedOut:Ljava/lang/Runnable;

    .line 561
    iget-object v2, v0, Lcom/android/internal/jank/FrameTracker;->mJankInfos:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    int-to-long v2, v2

    const-string v4, "FT#finish"

    invoke-direct {v0, v4, v2, v3}, Lcom/android/internal/jank/FrameTracker;->markEvent(Ljava/lang/String;J)V

    .line 564
    invoke-virtual/range {p0 .. p0}, Lcom/android/internal/jank/FrameTracker;->removeObservers()V

    .line 566
    iget-object v2, v0, Lcom/android/internal/jank/FrameTracker;->mConfig:Lcom/android/internal/jank/InteractionJankMonitor$Configuration;

    invoke-virtual {v2}, Lcom/android/internal/jank/InteractionJankMonitor$Configuration;->getSessionName()Ljava/lang/String;

    move-result-object v2

    .line 568
    .local v2, "name":Ljava/lang/String;
    const/4 v3, 0x0

    .line 569
    .local v3, "totalFramesCount":I
    const-wide/16 v4, 0x0

    .line 570
    .local v4, "maxFrameTimeNanos":J
    const/4 v6, 0x0

    .line 571
    .local v6, "missedFramesCount":I
    const/4 v7, 0x0

    .line 572
    .local v7, "missedAppFramesCount":I
    const/4 v8, 0x0

    .line 573
    .local v8, "missedSfFramesCount":I
    const/4 v9, 0x0

    .line 574
    .local v9, "maxSuccessiveMissedFramesCount":I
    const/4 v10, 0x0

    .line 575
    .local v10, "successiveMissedFramesCount":I
    const/4 v11, 0x0

    .line 577
    .local v11, "refreshRate":I
    const/4 v12, 0x0

    move-wide v13, v4

    move v5, v7

    move v15, v8

    move v4, v12

    move v7, v6

    move v12, v11

    move v11, v10

    .end local v6    # "missedFramesCount":I
    .end local v8    # "missedSfFramesCount":I
    .end local v10    # "successiveMissedFramesCount":I
    .local v4, "i":I
    .local v5, "missedAppFramesCount":I
    .local v7, "missedFramesCount":I
    .local v11, "successiveMissedFramesCount":I
    .local v12, "refreshRate":I
    .local v13, "maxFrameTimeNanos":J
    .local v15, "missedSfFramesCount":I
    :goto_3f
    iget-object v6, v0, Lcom/android/internal/jank/FrameTracker;->mJankInfos:Landroid/util/SparseArray;

    invoke-virtual {v6}, Landroid/util/SparseArray;->size()I

    move-result v6

    if-ge v4, v6, :cond_1b1

    .line 578
    iget-object v6, v0, Lcom/android/internal/jank/FrameTracker;->mJankInfos:Landroid/util/SparseArray;

    invoke-virtual {v6, v4}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/internal/jank/FrameTracker$JankInfo;

    .line 579
    .local v6, "info":Lcom/android/internal/jank/FrameTracker$JankInfo;
    iget-boolean v8, v0, Lcom/android/internal/jank/FrameTracker;->mSurfaceOnly:Z

    if-nez v8, :cond_59

    iget-boolean v8, v6, Lcom/android/internal/jank/FrameTracker$JankInfo;->isFirstFrame:Z

    if-eqz v8, :cond_59

    move v8, v1

    goto :goto_5a

    :cond_59
    const/4 v8, 0x0

    .line 580
    .local v8, "isFirstDrawn":Z
    :goto_5a
    if-eqz v8, :cond_62

    .line 581
    move/from16 v17, v1

    move v1, v11

    move-object v11, v2

    goto/16 :goto_1a9

    .line 583
    :cond_62
    move-object/from16 v21, v2

    .end local v2    # "name":Ljava/lang/String;
    .local v21, "name":Ljava/lang/String;
    iget-wide v1, v6, Lcom/android/internal/jank/FrameTracker$JankInfo;->frameVsyncId:J

    move/from16 v16, v11

    .end local v11    # "successiveMissedFramesCount":I
    .local v16, "successiveMissedFramesCount":I
    iget-wide v10, v0, Lcom/android/internal/jank/FrameTracker;->mEndVsyncId:J

    cmp-long v1, v1, v10

    if-lez v1, :cond_74

    .line 584
    move/from16 v1, v16

    move-object/from16 v11, v21

    goto/16 :goto_1b3

    .line 586
    :cond_74
    iget-boolean v1, v6, Lcom/android/internal/jank/FrameTracker$JankInfo;->surfaceControlCallbackFired:Z

    const-string v2, ", CUJ="

    const-string v10, "FrameTracker"

    if-eqz v1, :cond_158

    .line 587
    add-int/lit8 v3, v3, 0x1

    .line 588
    const/4 v1, 0x0

    .line 589
    .local v1, "missedFrame":Z
    iget v11, v6, Lcom/android/internal/jank/FrameTracker$JankInfo;->jankType:I

    and-int/lit8 v11, v11, 0x8

    if-eqz v11, :cond_ab

    .line 590
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v18, v1

    .end local v1    # "missedFrame":Z
    .local v18, "missedFrame":Z
    const-string v1, "Missed App frame:"

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v11, v21

    .end local v21    # "name":Ljava/lang/String;
    .local v11, "name":Ljava/lang/String;
    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v10, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 591
    add-int/lit8 v5, v5, 0x1

    .line 592
    const/4 v1, 0x1

    .end local v18    # "missedFrame":Z
    .restart local v1    # "missedFrame":Z
    goto :goto_af

    .line 589
    .end local v11    # "name":Ljava/lang/String;
    .restart local v21    # "name":Ljava/lang/String;
    :cond_ab
    move/from16 v18, v1

    move-object/from16 v11, v21

    .line 594
    .end local v21    # "name":Ljava/lang/String;
    .restart local v11    # "name":Ljava/lang/String;
    :goto_af
    move/from16 v18, v1

    .end local v1    # "missedFrame":Z
    .restart local v18    # "missedFrame":Z
    iget v1, v6, Lcom/android/internal/jank/FrameTracker$JankInfo;->jankType:I

    const/16 v17, 0x1

    and-int/lit8 v1, v1, 0x1

    if-nez v1, :cond_d7

    iget v1, v6, Lcom/android/internal/jank/FrameTracker$JankInfo;->jankType:I

    and-int/lit8 v1, v1, 0x2

    if-nez v1, :cond_d7

    iget v1, v6, Lcom/android/internal/jank/FrameTracker$JankInfo;->jankType:I

    and-int/lit8 v1, v1, 0x4

    if-nez v1, :cond_d7

    iget v1, v6, Lcom/android/internal/jank/FrameTracker$JankInfo;->jankType:I

    and-int/lit8 v1, v1, 0x20

    if-nez v1, :cond_d7

    iget v1, v6, Lcom/android/internal/jank/FrameTracker$JankInfo;->jankType:I

    and-int/lit8 v1, v1, 0x10

    if-eqz v1, :cond_d2

    goto :goto_d7

    :cond_d2
    move/from16 v19, v3

    move/from16 v1, v18

    goto :goto_fa

    .line 599
    :cond_d7
    :goto_d7
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v19, v3

    .end local v3    # "totalFramesCount":I
    .local v19, "totalFramesCount":I
    const-string v3, "Missed SF frame:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v10, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 600
    add-int/lit8 v15, v15, 0x1

    .line 601
    const/4 v1, 0x1

    .line 603
    .end local v18    # "missedFrame":Z
    .restart local v1    # "missedFrame":Z
    :goto_fa
    if-eqz v1, :cond_101

    .line 604
    add-int/lit8 v7, v7, 0x1

    .line 605
    add-int/lit8 v3, v16, 0x1

    .end local v16    # "successiveMissedFramesCount":I
    .local v3, "successiveMissedFramesCount":I
    goto :goto_108

    .line 607
    .end local v3    # "successiveMissedFramesCount":I
    .restart local v16    # "successiveMissedFramesCount":I
    :cond_101
    move/from16 v3, v16

    .end local v16    # "successiveMissedFramesCount":I
    .restart local v3    # "successiveMissedFramesCount":I
    invoke-static {v9, v3}, Ljava/lang/Math;->max(II)I

    move-result v9

    .line 609
    const/4 v3, 0x0

    .line 611
    :goto_108
    move/from16 v16, v1

    .end local v1    # "missedFrame":Z
    .local v16, "missedFrame":Z
    iget v1, v6, Lcom/android/internal/jank/FrameTracker$JankInfo;->refreshRate:I

    if-eqz v1, :cond_11a

    iget v1, v6, Lcom/android/internal/jank/FrameTracker$JankInfo;->refreshRate:I

    if-eq v1, v12, :cond_11a

    .line 612
    if-nez v12, :cond_117

    .line 613
    iget v1, v6, Lcom/android/internal/jank/FrameTracker$JankInfo;->refreshRate:I

    goto :goto_119

    :cond_117
    move/from16 v1, v17

    :goto_119
    move v12, v1

    .line 617
    :cond_11a
    iget-boolean v1, v0, Lcom/android/internal/jank/FrameTracker;->mSurfaceOnly:Z

    if-nez v1, :cond_14e

    iget-boolean v1, v6, Lcom/android/internal/jank/FrameTracker$JankInfo;->hwuiCallbackFired:Z

    if-nez v1, :cond_14e

    .line 618
    const-string v1, "FT#MissedHWUICallback"

    move/from16 v20, v7

    move/from16 v18, v8

    .end local v7    # "missedFramesCount":I
    .end local v8    # "isFirstDrawn":Z
    .local v18, "isFirstDrawn":Z
    .local v20, "missedFramesCount":I
    iget-wide v7, v6, Lcom/android/internal/jank/FrameTracker$JankInfo;->frameVsyncId:J

    invoke-direct {v0, v1, v7, v8}, Lcom/android/internal/jank/FrameTracker;->markEvent(Ljava/lang/String;J)V

    .line 619
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Missing HWUI jank callback for vsyncId: "

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v7, v6, Lcom/android/internal/jank/FrameTracker$JankInfo;->frameVsyncId:J

    invoke-virtual {v1, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v10, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_152

    .line 617
    .end local v18    # "isFirstDrawn":Z
    .end local v20    # "missedFramesCount":I
    .restart local v7    # "missedFramesCount":I
    .restart local v8    # "isFirstDrawn":Z
    :cond_14e
    move/from16 v20, v7

    move/from16 v18, v8

    .line 623
    .end local v7    # "missedFramesCount":I
    .end local v8    # "isFirstDrawn":Z
    .end local v16    # "missedFrame":Z
    .restart local v18    # "isFirstDrawn":Z
    .restart local v20    # "missedFramesCount":I
    :goto_152
    move v1, v3

    move/from16 v3, v19

    move/from16 v7, v20

    goto :goto_160

    .line 586
    .end local v11    # "name":Ljava/lang/String;
    .end local v18    # "isFirstDrawn":Z
    .end local v19    # "totalFramesCount":I
    .end local v20    # "missedFramesCount":I
    .local v3, "totalFramesCount":I
    .restart local v7    # "missedFramesCount":I
    .restart local v8    # "isFirstDrawn":Z
    .local v16, "successiveMissedFramesCount":I
    .restart local v21    # "name":Ljava/lang/String;
    :cond_158
    move/from16 v18, v8

    move/from16 v1, v16

    move-object/from16 v11, v21

    const/16 v17, 0x1

    .line 623
    .end local v8    # "isFirstDrawn":Z
    .end local v16    # "successiveMissedFramesCount":I
    .end local v21    # "name":Ljava/lang/String;
    .local v1, "successiveMissedFramesCount":I
    .restart local v11    # "name":Ljava/lang/String;
    .restart local v18    # "isFirstDrawn":Z
    :goto_160
    iget-boolean v8, v0, Lcom/android/internal/jank/FrameTracker;->mSurfaceOnly:Z

    if-nez v8, :cond_1a5

    iget-boolean v8, v6, Lcom/android/internal/jank/FrameTracker$JankInfo;->hwuiCallbackFired:Z

    if-eqz v8, :cond_1a5

    .line 624
    move/from16 v16, v7

    .end local v7    # "missedFramesCount":I
    .local v16, "missedFramesCount":I
    iget-wide v7, v6, Lcom/android/internal/jank/FrameTracker$JankInfo;->totalDurationNanos:J

    invoke-static {v7, v8, v13, v14}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v7

    .line 625
    .end local v13    # "maxFrameTimeNanos":J
    .local v7, "maxFrameTimeNanos":J
    iget-boolean v13, v6, Lcom/android/internal/jank/FrameTracker$JankInfo;->surfaceControlCallbackFired:Z

    if-nez v13, :cond_19e

    .line 626
    const-string v13, "FT#MissedSFCallback"

    move-wide/from16 v19, v7

    .end local v7    # "maxFrameTimeNanos":J
    .local v19, "maxFrameTimeNanos":J
    iget-wide v7, v6, Lcom/android/internal/jank/FrameTracker$JankInfo;->frameVsyncId:J

    invoke-direct {v0, v13, v7, v8}, Lcom/android/internal/jank/FrameTracker;->markEvent(Ljava/lang/String;J)V

    .line 627
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Missing SF jank callback for vsyncId: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-wide v13, v6, Lcom/android/internal/jank/FrameTracker$JankInfo;->frameVsyncId:J

    invoke-virtual {v7, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v10, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1a0

    .line 625
    .end local v19    # "maxFrameTimeNanos":J
    .restart local v7    # "maxFrameTimeNanos":J
    :cond_19e
    move-wide/from16 v19, v7

    .line 577
    .end local v6    # "info":Lcom/android/internal/jank/FrameTracker$JankInfo;
    .end local v7    # "maxFrameTimeNanos":J
    .end local v18    # "isFirstDrawn":Z
    .restart local v19    # "maxFrameTimeNanos":J
    :goto_1a0
    move/from16 v7, v16

    move-wide/from16 v13, v19

    goto :goto_1a9

    .line 623
    .end local v16    # "missedFramesCount":I
    .end local v19    # "maxFrameTimeNanos":J
    .restart local v6    # "info":Lcom/android/internal/jank/FrameTracker$JankInfo;
    .local v7, "missedFramesCount":I
    .restart local v13    # "maxFrameTimeNanos":J
    .restart local v18    # "isFirstDrawn":Z
    :cond_1a5
    move/from16 v16, v7

    .line 577
    .end local v6    # "info":Lcom/android/internal/jank/FrameTracker$JankInfo;
    .end local v7    # "missedFramesCount":I
    .end local v18    # "isFirstDrawn":Z
    .restart local v16    # "missedFramesCount":I
    move/from16 v7, v16

    .end local v16    # "missedFramesCount":I
    .restart local v7    # "missedFramesCount":I
    :goto_1a9
    add-int/lit8 v4, v4, 0x1

    move-object v2, v11

    move v11, v1

    move/from16 v1, v17

    goto/16 :goto_3f

    .end local v1    # "successiveMissedFramesCount":I
    .restart local v2    # "name":Ljava/lang/String;
    .local v11, "successiveMissedFramesCount":I
    :cond_1b1
    move v1, v11

    move-object v11, v2

    .line 632
    .end local v2    # "name":Ljava/lang/String;
    .end local v4    # "i":I
    .restart local v1    # "successiveMissedFramesCount":I
    .local v11, "name":Ljava/lang/String;
    :goto_1b3
    invoke-static {v9, v1}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 636
    .end local v9    # "maxSuccessiveMissedFramesCount":I
    .local v2, "maxSuccessiveMissedFramesCount":I
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "#missedFrames"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-wide/16 v8, 0x1000

    invoke-static {v8, v9, v4, v7}, Landroid/os/Trace;->traceCounter(JLjava/lang/String;I)V

    .line 637
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "#missedAppFrames"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v8, v9, v4, v5}, Landroid/os/Trace;->traceCounter(JLjava/lang/String;I)V

    .line 638
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "#missedSfFrames"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v8, v9, v4, v15}, Landroid/os/Trace;->traceCounter(JLjava/lang/String;I)V

    .line 639
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "#totalFrames"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v8, v9, v4, v3}, Landroid/os/Trace;->traceCounter(JLjava/lang/String;I)V

    .line 640
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "#maxFrameTimeMillis"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-wide/32 v16, 0xf4240

    move/from16 v21, v5

    .end local v5    # "missedAppFramesCount":I
    .local v21, "missedAppFramesCount":I
    div-long v5, v13, v16

    long-to-int v5, v5

    invoke-static {v8, v9, v4, v5}, Landroid/os/Trace;->traceCounter(JLjava/lang/String;I)V

    .line 642
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "#maxSuccessiveMissedFrames"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v8, v9, v4, v2}, Landroid/os/Trace;->traceCounter(JLjava/lang/String;I)V

    .line 646
    iget-object v4, v0, Lcom/android/internal/jank/FrameTracker;->mListener:Lcom/android/internal/jank/FrameTracker$FrameTrackerListener;

    if-eqz v4, :cond_257

    long-to-int v4, v13

    .line 647
    invoke-direct {v0, v7, v4}, Lcom/android/internal/jank/FrameTracker;->shouldTriggerPerfetto(II)Z

    move-result v4

    if-eqz v4, :cond_257

    .line 648
    iget-object v4, v0, Lcom/android/internal/jank/FrameTracker;->mListener:Lcom/android/internal/jank/FrameTracker$FrameTrackerListener;

    iget-object v5, v0, Lcom/android/internal/jank/FrameTracker;->mConfig:Lcom/android/internal/jank/InteractionJankMonitor$Configuration;

    invoke-interface {v4, v5}, Lcom/android/internal/jank/FrameTracker$FrameTrackerListener;->triggerPerfetto(Lcom/android/internal/jank/InteractionJankMonitor$Configuration;)V

    .line 650
    :cond_257
    iget-object v4, v0, Lcom/android/internal/jank/FrameTracker;->mConfig:Lcom/android/internal/jank/InteractionJankMonitor$Configuration;

    invoke-virtual {v4}, Lcom/android/internal/jank/InteractionJankMonitor$Configuration;->logToStatsd()Z

    move-result v4

    if-eqz v4, :cond_28d

    .line 651
    iget-object v4, v0, Lcom/android/internal/jank/FrameTracker;->mStatsLog:Lcom/android/internal/jank/FrameTracker$StatsLogWrapper;

    iget v6, v0, Lcom/android/internal/jank/FrameTracker;->mDisplayId:I

    iget-object v5, v0, Lcom/android/internal/jank/FrameTracker;->mConfig:Lcom/android/internal/jank/InteractionJankMonitor$Configuration;

    .line 655
    invoke-virtual {v5}, Lcom/android/internal/jank/InteractionJankMonitor$Configuration;->getStatsdInteractionType()I

    move-result v8

    int-to-long v9, v3

    move/from16 v16, v1

    .end local v1    # "successiveMissedFramesCount":I
    .local v16, "successiveMissedFramesCount":I
    int-to-long v0, v7

    move-object/from16 v22, v11

    move/from16 v24, v12

    move/from16 v23, v16

    .end local v11    # "name":Ljava/lang/String;
    .end local v12    # "refreshRate":I
    .end local v16    # "successiveMissedFramesCount":I
    .local v22, "name":Ljava/lang/String;
    .local v23, "successiveMissedFramesCount":I
    .local v24, "refreshRate":I
    move-wide v11, v0

    int-to-long v0, v15

    move/from16 v25, v15

    .end local v15    # "missedSfFramesCount":I
    .local v25, "missedSfFramesCount":I
    move-wide v15, v0

    move/from16 v5, v21

    .end local v21    # "missedAppFramesCount":I
    .restart local v5    # "missedAppFramesCount":I
    int-to-long v0, v5

    move-wide/from16 v17, v0

    int-to-long v0, v2

    move-wide/from16 v19, v0

    .line 651
    const/16 v0, 0x131

    move v1, v5

    .end local v5    # "missedAppFramesCount":I
    .local v1, "missedAppFramesCount":I
    move v5, v0

    move v0, v7

    .end local v7    # "missedFramesCount":I
    .local v0, "missedFramesCount":I
    move/from16 v7, v24

    move-wide/from16 v26, v13

    .end local v13    # "maxFrameTimeNanos":J
    .local v26, "maxFrameTimeNanos":J
    invoke-virtual/range {v4 .. v20}, Lcom/android/internal/jank/FrameTracker$StatsLogWrapper;->write(IIIIJJJJJJ)V

    goto :goto_29a

    .line 650
    .end local v0    # "missedFramesCount":I
    .end local v22    # "name":Ljava/lang/String;
    .end local v23    # "successiveMissedFramesCount":I
    .end local v24    # "refreshRate":I
    .end local v25    # "missedSfFramesCount":I
    .end local v26    # "maxFrameTimeNanos":J
    .local v1, "successiveMissedFramesCount":I
    .restart local v7    # "missedFramesCount":I
    .restart local v11    # "name":Ljava/lang/String;
    .restart local v12    # "refreshRate":I
    .restart local v13    # "maxFrameTimeNanos":J
    .restart local v15    # "missedSfFramesCount":I
    .restart local v21    # "missedAppFramesCount":I
    :cond_28d
    move/from16 v23, v1

    move v0, v7

    move-object/from16 v22, v11

    move/from16 v24, v12

    move-wide/from16 v26, v13

    move/from16 v25, v15

    move/from16 v1, v21

    .line 663
    .end local v7    # "missedFramesCount":I
    .end local v11    # "name":Ljava/lang/String;
    .end local v12    # "refreshRate":I
    .end local v13    # "maxFrameTimeNanos":J
    .end local v15    # "missedSfFramesCount":I
    .end local v21    # "missedAppFramesCount":I
    .restart local v0    # "missedFramesCount":I
    .local v1, "missedAppFramesCount":I
    .restart local v22    # "name":Ljava/lang/String;
    .restart local v23    # "successiveMissedFramesCount":I
    .restart local v24    # "refreshRate":I
    .restart local v25    # "missedSfFramesCount":I
    .restart local v26    # "maxFrameTimeNanos":J
    :goto_29a
    return-void

    .line 556
    .end local v0    # "missedFramesCount":I
    .end local v1    # "missedAppFramesCount":I
    .end local v2    # "maxSuccessiveMissedFramesCount":I
    .end local v3    # "totalFramesCount":I
    .end local v22    # "name":Ljava/lang/String;
    .end local v23    # "successiveMissedFramesCount":I
    .end local v24    # "refreshRate":I
    .end local v25    # "missedSfFramesCount":I
    .end local v26    # "maxFrameTimeNanos":J
    :cond_29b
    :goto_29b
    return-void
.end method

.method private blacklist hasReceivedCallbacksAfterEnd()Z
    .registers 10

    .line 516
    iget-wide v0, p0, Lcom/android/internal/jank/FrameTracker;->mEndVsyncId:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    const/4 v1, 0x0

    if-nez v0, :cond_a

    .line 517
    return v1

    .line 519
    :cond_a
    iget-object v0, p0, Lcom/android/internal/jank/FrameTracker;->mJankInfos:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    const/4 v2, 0x1

    if-nez v0, :cond_15

    const/4 v0, 0x0

    goto :goto_24

    :cond_15
    iget-object v0, p0, Lcom/android/internal/jank/FrameTracker;->mJankInfos:Landroid/util/SparseArray;

    iget-object v3, p0, Lcom/android/internal/jank/FrameTracker;->mJankInfos:Landroid/util/SparseArray;

    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    move-result v3

    sub-int/2addr v3, v2

    invoke-virtual {v0, v3}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/jank/FrameTracker$JankInfo;

    .line 520
    .local v0, "last":Lcom/android/internal/jank/FrameTracker$JankInfo;
    :goto_24
    if-nez v0, :cond_27

    .line 521
    return v1

    .line 523
    :cond_27
    iget-wide v3, v0, Lcom/android/internal/jank/FrameTracker$JankInfo;->frameVsyncId:J

    iget-wide v5, p0, Lcom/android/internal/jank/FrameTracker;->mEndVsyncId:J

    cmp-long v3, v3, v5

    if-gez v3, :cond_30

    .line 524
    return v1

    .line 526
    :cond_30
    iget-object v3, p0, Lcom/android/internal/jank/FrameTracker;->mJankInfos:Landroid/util/SparseArray;

    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    move-result v3

    sub-int/2addr v3, v2

    .local v3, "i":I
    :goto_37
    if-ltz v3, :cond_53

    .line 527
    iget-object v4, p0, Lcom/android/internal/jank/FrameTracker;->mJankInfos:Landroid/util/SparseArray;

    invoke-virtual {v4, v3}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/internal/jank/FrameTracker$JankInfo;

    .line 528
    .local v4, "info":Lcom/android/internal/jank/FrameTracker$JankInfo;
    iget-wide v5, v4, Lcom/android/internal/jank/FrameTracker$JankInfo;->frameVsyncId:J

    iget-wide v7, p0, Lcom/android/internal/jank/FrameTracker;->mEndVsyncId:J

    cmp-long v5, v5, v7

    if-ltz v5, :cond_50

    .line 529
    invoke-direct {p0, v4}, Lcom/android/internal/jank/FrameTracker;->callbacksReceived(Lcom/android/internal/jank/FrameTracker$JankInfo;)Z

    move-result v5

    if-eqz v5, :cond_50

    .line 530
    return v2

    .line 526
    .end local v4    # "info":Lcom/android/internal/jank/FrameTracker$JankInfo;
    :cond_50
    add-int/lit8 v3, v3, -0x1

    goto :goto_37

    .line 534
    .end local v3    # "i":I
    :cond_53
    return v1
.end method

.method private blacklist isInRange(J)Z
    .registers 5
    .param p1, "vsyncId"    # J

    .line 480
    iget-wide v0, p0, Lcom/android/internal/jank/FrameTracker;->mBeginVsyncId:J

    cmp-long v0, p1, v0

    if-ltz v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method private synthetic blacklist lambda$onFrameMetricsAvailable$1()V
    .registers 10

    .line 486
    iget-boolean v0, p0, Lcom/android/internal/jank/FrameTracker;->mCancelled:Z

    if-nez v0, :cond_4d

    iget-boolean v0, p0, Lcom/android/internal/jank/FrameTracker;->mMetricsFinalized:Z

    if-eqz v0, :cond_9

    goto :goto_4d

    .line 493
    :cond_9
    iget-object v0, p0, Lcom/android/internal/jank/FrameTracker;->mMetricsWrapper:Lcom/android/internal/jank/FrameTracker$FrameMetricsWrapper;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/android/internal/jank/FrameTracker$FrameMetricsWrapper;->getMetric(I)J

    move-result-wide v0

    .line 494
    .local v0, "totalDurationNanos":J
    iget-object v2, p0, Lcom/android/internal/jank/FrameTracker;->mMetricsWrapper:Lcom/android/internal/jank/FrameTracker$FrameMetricsWrapper;

    const/16 v3, 0x9

    invoke-virtual {v2, v3}, Lcom/android/internal/jank/FrameTracker$FrameMetricsWrapper;->getMetric(I)J

    move-result-wide v2

    const-wide/16 v4, 0x1

    cmp-long v2, v2, v4

    const/4 v3, 0x1

    if-nez v2, :cond_22

    move v2, v3

    goto :goto_23

    :cond_22
    const/4 v2, 0x0

    .line 495
    .local v2, "isFirstFrame":Z
    :goto_23
    iget-object v4, p0, Lcom/android/internal/jank/FrameTracker;->mMetricsWrapper:Lcom/android/internal/jank/FrameTracker$FrameMetricsWrapper;

    .line 496
    invoke-virtual {v4}, Lcom/android/internal/jank/FrameTracker$FrameMetricsWrapper;->getTiming()[J

    move-result-object v4

    aget-wide v4, v4, v3

    .line 498
    .local v4, "frameVsyncId":J
    invoke-direct {p0, v4, v5}, Lcom/android/internal/jank/FrameTracker;->isInRange(J)Z

    move-result v6

    if-nez v6, :cond_32

    .line 499
    return-void

    .line 501
    :cond_32
    invoke-direct {p0, v4, v5}, Lcom/android/internal/jank/FrameTracker;->findJankInfo(J)Lcom/android/internal/jank/FrameTracker$JankInfo;

    move-result-object v6

    .line 502
    .local v6, "info":Lcom/android/internal/jank/FrameTracker$JankInfo;
    if-eqz v6, :cond_3f

    .line 503
    iput-boolean v3, v6, Lcom/android/internal/jank/FrameTracker$JankInfo;->hwuiCallbackFired:Z

    .line 504
    iput-wide v0, v6, Lcom/android/internal/jank/FrameTracker$JankInfo;->totalDurationNanos:J

    .line 505
    iput-boolean v2, v6, Lcom/android/internal/jank/FrameTracker$JankInfo;->isFirstFrame:Z

    goto :goto_49

    .line 507
    :cond_3f
    iget-object v3, p0, Lcom/android/internal/jank/FrameTracker;->mJankInfos:Landroid/util/SparseArray;

    long-to-int v7, v4

    invoke-static {v4, v5, v0, v1, v2}, Lcom/android/internal/jank/FrameTracker$JankInfo;->createFromHwuiCallback(JJZ)Lcom/android/internal/jank/FrameTracker$JankInfo;

    move-result-object v8

    invoke-virtual {v3, v7, v8}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 510
    :goto_49
    invoke-direct {p0}, Lcom/android/internal/jank/FrameTracker;->processJankInfos()V

    .line 511
    return-void

    .line 487
    .end local v0    # "totalDurationNanos":J
    .end local v2    # "isFirstFrame":Z
    .end local v4    # "frameVsyncId":J
    .end local v6    # "info":Lcom/android/internal/jank/FrameTracker$JankInfo;
    :cond_4d
    :goto_4d
    return-void
.end method

.method private synthetic blacklist lambda$onJankDataAvailable$0([Landroid/view/SurfaceControl$JankData;)V
    .registers 12
    .param p1, "jankData"    # [Landroid/view/SurfaceControl$JankData;

    .line 439
    iget-boolean v0, p0, Lcom/android/internal/jank/FrameTracker;->mCancelled:Z

    if-nez v0, :cond_47

    iget-boolean v0, p0, Lcom/android/internal/jank/FrameTracker;->mMetricsFinalized:Z

    if-eqz v0, :cond_9

    goto :goto_47

    .line 443
    :cond_9
    array-length v0, p1

    const/4 v1, 0x0

    :goto_b
    if-ge v1, v0, :cond_43

    aget-object v2, p1, v1

    .line 444
    .local v2, "jankStat":Landroid/view/SurfaceControl$JankData;
    iget-wide v3, v2, Landroid/view/SurfaceControl$JankData;->frameVsyncId:J

    invoke-direct {p0, v3, v4}, Lcom/android/internal/jank/FrameTracker;->isInRange(J)Z

    move-result v3

    if-nez v3, :cond_18

    .line 445
    goto :goto_40

    .line 447
    :cond_18
    iget-wide v3, v2, Landroid/view/SurfaceControl$JankData;->frameIntervalNs:J

    invoke-static {v3, v4}, Lcom/android/internal/jank/DisplayRefreshRate;->getRefreshRate(J)I

    move-result v3

    .line 448
    .local v3, "refreshRate":I
    iget-wide v4, v2, Landroid/view/SurfaceControl$JankData;->frameVsyncId:J

    invoke-direct {p0, v4, v5}, Lcom/android/internal/jank/FrameTracker;->findJankInfo(J)Lcom/android/internal/jank/FrameTracker$JankInfo;

    move-result-object v4

    .line 449
    .local v4, "info":Lcom/android/internal/jank/FrameTracker$JankInfo;
    if-eqz v4, :cond_30

    .line 450
    const/4 v5, 0x1

    iput-boolean v5, v4, Lcom/android/internal/jank/FrameTracker$JankInfo;->surfaceControlCallbackFired:Z

    .line 451
    iget v5, v2, Landroid/view/SurfaceControl$JankData;->jankType:I

    iput v5, v4, Lcom/android/internal/jank/FrameTracker$JankInfo;->jankType:I

    .line 452
    iput v3, v4, Lcom/android/internal/jank/FrameTracker$JankInfo;->refreshRate:I

    goto :goto_40

    .line 454
    :cond_30
    iget-object v5, p0, Lcom/android/internal/jank/FrameTracker;->mJankInfos:Landroid/util/SparseArray;

    iget-wide v6, v2, Landroid/view/SurfaceControl$JankData;->frameVsyncId:J

    long-to-int v6, v6

    iget-wide v7, v2, Landroid/view/SurfaceControl$JankData;->frameVsyncId:J

    iget v9, v2, Landroid/view/SurfaceControl$JankData;->jankType:I

    .line 455
    invoke-static {v7, v8, v9, v3}, Lcom/android/internal/jank/FrameTracker$JankInfo;->createFromSurfaceControlCallback(JII)Lcom/android/internal/jank/FrameTracker$JankInfo;

    move-result-object v7

    .line 454
    invoke-virtual {v5, v6, v7}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 443
    .end local v2    # "jankStat":Landroid/view/SurfaceControl$JankData;
    .end local v3    # "refreshRate":I
    .end local v4    # "info":Lcom/android/internal/jank/FrameTracker$JankInfo;
    :goto_40
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    .line 459
    :cond_43
    invoke-direct {p0}, Lcom/android/internal/jank/FrameTracker;->processJankInfos()V

    .line 460
    return-void

    .line 440
    :cond_47
    :goto_47
    return-void
.end method

.method private blacklist markEvent(Ljava/lang/String;J)V
    .registers 9
    .param p1, "eventName"    # Ljava/lang/String;
    .param p2, "eventValue"    # J

    .line 420
    const-wide/16 v0, 0x1000

    invoke-static {v0, v1}, Landroid/os/Trace;->isTagEnabled(J)Z

    move-result v2

    if-eqz v2, :cond_3c

    .line 421
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    filled-new-array {p1, v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "%s#%s"

    invoke-static {v3, v2}, Landroid/text/TextUtils;->formatSimple(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 422
    .local v2, "event":Ljava/lang/String;
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v4, 0x7f

    if-gt v3, v4, :cond_28

    .line 427
    iget-object v3, p0, Lcom/android/internal/jank/FrameTracker;->mConfig:Lcom/android/internal/jank/InteractionJankMonitor$Configuration;

    invoke-virtual {v3}, Lcom/android/internal/jank/InteractionJankMonitor$Configuration;->getSessionName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v1, v3, v2}, Landroid/os/Trace;->instantForTrack(JLjava/lang/String;Ljava/lang/String;)V

    goto :goto_3c

    .line 423
    :cond_28
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 425
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v2, v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 423
    const-string v3, "The length of the trace event description <%s> exceeds %d"

    invoke-static {v3, v1}, Landroid/text/TextUtils;->formatSimple(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 429
    .end local v2    # "event":Ljava/lang/String;
    :cond_3c
    :goto_3c
    return-void
.end method

.method private blacklist notifyCujEvent(Ljava/lang/String;I)V
    .registers 4
    .param p1, "action"    # Ljava/lang/String;
    .param p2, "reason"    # I

    .line 432
    iget-object v0, p0, Lcom/android/internal/jank/FrameTracker;->mListener:Lcom/android/internal/jank/FrameTracker$FrameTrackerListener;

    if-nez v0, :cond_5

    return-void

    .line 433
    :cond_5
    iget-object v0, p0, Lcom/android/internal/jank/FrameTracker;->mListener:Lcom/android/internal/jank/FrameTracker$FrameTrackerListener;

    invoke-interface {v0, p0, p1, p2}, Lcom/android/internal/jank/FrameTracker$FrameTrackerListener;->onCujEvents(Lcom/android/internal/jank/FrameTracker;Ljava/lang/String;I)V

    .line 434
    return-void
.end method

.method private blacklist processJankInfos()V
    .registers 2

    .line 539
    iget-boolean v0, p0, Lcom/android/internal/jank/FrameTracker;->mMetricsFinalized:Z

    if-eqz v0, :cond_5

    .line 540
    return-void

    .line 542
    :cond_5
    invoke-direct {p0}, Lcom/android/internal/jank/FrameTracker;->hasReceivedCallbacksAfterEnd()Z

    move-result v0

    if-nez v0, :cond_c

    .line 543
    return-void

    .line 545
    :cond_c
    invoke-direct {p0}, Lcom/android/internal/jank/FrameTracker;->finish()V

    .line 546
    return-void
.end method

.method private blacklist shouldTriggerPerfetto(II)Z
    .registers 8
    .param p1, "missedFramesCount"    # I
    .param p2, "maxFrameTimeNanos"    # I

    .line 674
    iget v0, p0, Lcom/android/internal/jank/FrameTracker;->mTraceThresholdMissedFrames:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, -0x1

    if-eq v0, v3, :cond_d

    iget v0, p0, Lcom/android/internal/jank/FrameTracker;->mTraceThresholdMissedFrames:I

    if-lt p1, v0, :cond_d

    move v0, v1

    goto :goto_e

    :cond_d
    move v0, v2

    .line 676
    .local v0, "overMissedFramesThreshold":Z
    :goto_e
    iget-boolean v4, p0, Lcom/android/internal/jank/FrameTracker;->mSurfaceOnly:Z

    if-nez v4, :cond_20

    iget v4, p0, Lcom/android/internal/jank/FrameTracker;->mTraceThresholdFrameTimeMillis:I

    if-eq v4, v3, :cond_20

    iget v3, p0, Lcom/android/internal/jank/FrameTracker;->mTraceThresholdFrameTimeMillis:I

    const v4, 0xf4240

    mul-int/2addr v3, v4

    if-lt p2, v3, :cond_20

    move v3, v1

    goto :goto_21

    :cond_20
    move v3, v2

    .line 678
    .local v3, "overFrameTimeThreshold":Z
    :goto_21
    if-nez v0, :cond_27

    if-eqz v3, :cond_26

    goto :goto_27

    :cond_26
    move v1, v2

    :cond_27
    :goto_27
    return v1
.end method


# virtual methods
.method public blacklist begin()V
    .registers 7

    .line 284
    iget-object v0, p0, Lcom/android/internal/jank/FrameTracker;->mChoreographer:Lcom/android/internal/jank/FrameTracker$ChoreographerWrapper;

    invoke-virtual {v0}, Lcom/android/internal/jank/FrameTracker$ChoreographerWrapper;->getVsyncId()J

    move-result-wide v0

    .line 288
    .local v0, "currentVsync":J
    iget-wide v2, p0, Lcom/android/internal/jank/FrameTracker;->mBeginVsyncId:J

    const-wide/16 v4, -0x1

    cmp-long v2, v2, v4

    if-nez v2, :cond_19

    .line 289
    iget-boolean v2, p0, Lcom/android/internal/jank/FrameTracker;->mDeferMonitoring:Z

    if-eqz v2, :cond_16

    const-wide/16 v2, 0x1

    add-long/2addr v2, v0

    goto :goto_17

    :cond_16
    move-wide v2, v0

    :goto_17
    iput-wide v2, p0, Lcom/android/internal/jank/FrameTracker;->mBeginVsyncId:J

    .line 291
    :cond_19
    iget-object v2, p0, Lcom/android/internal/jank/FrameTracker;->mSurfaceControl:Landroid/view/SurfaceControl;

    if-eqz v2, :cond_3a

    .line 292
    iget-boolean v2, p0, Lcom/android/internal/jank/FrameTracker;->mDeferMonitoring:Z

    if-eqz v2, :cond_37

    iget-wide v2, p0, Lcom/android/internal/jank/FrameTracker;->mBeginVsyncId:J

    cmp-long v2, v0, v2

    if-gez v2, :cond_37

    .line 293
    const-string v2, "FT#deferMonitoring"

    const-wide/16 v3, 0x0

    invoke-direct {p0, v2, v3, v4}, Lcom/android/internal/jank/FrameTracker;->markEvent(Ljava/lang/String;J)V

    .line 296
    new-instance v2, Lcom/android/internal/jank/FrameTracker$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0}, Lcom/android/internal/jank/FrameTracker$$ExternalSyntheticLambda2;-><init>(Lcom/android/internal/jank/FrameTracker;)V

    invoke-virtual {p0, v2}, Lcom/android/internal/jank/FrameTracker;->postTraceStartMarker(Ljava/lang/Runnable;)V

    goto :goto_3a

    .line 300
    :cond_37
    invoke-direct {p0}, Lcom/android/internal/jank/FrameTracker;->beginInternal()V

    .line 303
    :cond_3a
    :goto_3a
    return-void
.end method

.method public blacklist cancel(I)Z
    .registers 9
    .param p1, "reason"    # I

    .line 392
    const/16 v0, 0x11

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq p1, v0, :cond_d

    const/16 v0, 0x12

    if-ne p1, v0, :cond_b

    goto :goto_d

    :cond_b
    move v0, v1

    goto :goto_e

    :cond_d
    :goto_d
    move v0, v2

    .line 394
    .local v0, "cancelFromEnd":Z
    :goto_e
    iget-boolean v3, p0, Lcom/android/internal/jank/FrameTracker;->mCancelled:Z

    if-nez v3, :cond_40

    iget-wide v3, p0, Lcom/android/internal/jank/FrameTracker;->mEndVsyncId:J

    const-wide/16 v5, -0x1

    cmp-long v3, v3, v5

    if-eqz v3, :cond_1d

    if-nez v0, :cond_1d

    goto :goto_40

    .line 395
    :cond_1d
    iput-boolean v2, p0, Lcom/android/internal/jank/FrameTracker;->mCancelled:Z

    .line 396
    const-string v1, "FT#cancel"

    int-to-long v3, p1

    invoke-direct {p0, v1, v3, v4}, Lcom/android/internal/jank/FrameTracker;->markEvent(Ljava/lang/String;J)V

    .line 398
    iget-boolean v1, p0, Lcom/android/internal/jank/FrameTracker;->mTracingStarted:Z

    if-eqz v1, :cond_37

    .line 399
    iget-object v1, p0, Lcom/android/internal/jank/FrameTracker;->mConfig:Lcom/android/internal/jank/InteractionJankMonitor$Configuration;

    .line 400
    invoke-virtual {v1}, Lcom/android/internal/jank/InteractionJankMonitor$Configuration;->getSessionName()Ljava/lang/String;

    move-result-object v1

    iget-wide v3, p0, Lcom/android/internal/jank/FrameTracker;->mBeginVsyncId:J

    long-to-int v3, v3

    .line 399
    const-wide/16 v4, 0x1000

    invoke-static {v4, v5, v1, v3}, Landroid/os/Trace;->asyncTraceForTrackEnd(JLjava/lang/String;I)V

    .line 404
    :cond_37
    invoke-virtual {p0}, Lcom/android/internal/jank/FrameTracker;->removeObservers()V

    .line 408
    sget-object v1, Lcom/android/internal/jank/InteractionJankMonitor;->ACTION_SESSION_CANCEL:Ljava/lang/String;

    invoke-direct {p0, v1, p1}, Lcom/android/internal/jank/FrameTracker;->notifyCujEvent(Ljava/lang/String;I)V

    .line 409
    return v2

    .line 394
    :cond_40
    :goto_40
    return v1
.end method

.method public blacklist end(I)Z
    .registers 7
    .param p1, "reason"    # I

    .line 334
    iget-boolean v0, p0, Lcom/android/internal/jank/FrameTracker;->mCancelled:Z

    if-nez v0, :cond_63

    iget-wide v0, p0, Lcom/android/internal/jank/FrameTracker;->mEndVsyncId:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-eqz v0, :cond_d

    goto :goto_63

    .line 335
    :cond_d
    iget-object v0, p0, Lcom/android/internal/jank/FrameTracker;->mChoreographer:Lcom/android/internal/jank/FrameTracker$ChoreographerWrapper;

    invoke-virtual {v0}, Lcom/android/internal/jank/FrameTracker$ChoreographerWrapper;->getVsyncId()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/internal/jank/FrameTracker;->mEndVsyncId:J

    .line 339
    iget-wide v0, p0, Lcom/android/internal/jank/FrameTracker;->mBeginVsyncId:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_22

    .line 340
    const/16 v0, 0x11

    invoke-virtual {p0, v0}, Lcom/android/internal/jank/FrameTracker;->cancel(I)Z

    move-result v0

    return v0

    .line 341
    :cond_22
    iget-wide v0, p0, Lcom/android/internal/jank/FrameTracker;->mEndVsyncId:J

    iget-wide v2, p0, Lcom/android/internal/jank/FrameTracker;->mBeginVsyncId:J

    cmp-long v0, v0, v2

    if-gtz v0, :cond_31

    .line 342
    const/16 v0, 0x12

    invoke-virtual {p0, v0}, Lcom/android/internal/jank/FrameTracker;->cancel(I)Z

    move-result v0

    return v0

    .line 344
    :cond_31
    iget-object v0, p0, Lcom/android/internal/jank/FrameTracker;->mConfig:Lcom/android/internal/jank/InteractionJankMonitor$Configuration;

    invoke-virtual {v0}, Lcom/android/internal/jank/InteractionJankMonitor$Configuration;->getSessionName()Ljava/lang/String;

    move-result-object v0

    .line 345
    .local v0, "name":Ljava/lang/String;
    const-string v1, "FT#end"

    int-to-long v2, p1

    invoke-direct {p0, v1, v2, v3}, Lcom/android/internal/jank/FrameTracker;->markEvent(Ljava/lang/String;J)V

    .line 346
    const-string v1, "FT#endVsync"

    iget-wide v2, p0, Lcom/android/internal/jank/FrameTracker;->mEndVsyncId:J

    invoke-direct {p0, v1, v2, v3}, Lcom/android/internal/jank/FrameTracker;->markEvent(Ljava/lang/String;J)V

    .line 347
    iget-wide v1, p0, Lcom/android/internal/jank/FrameTracker;->mBeginVsyncId:J

    long-to-int v1, v1

    const-wide/16 v2, 0x1000

    invoke-static {v2, v3, v0, v1}, Landroid/os/Trace;->asyncTraceForTrackEnd(JLjava/lang/String;I)V

    .line 353
    new-instance v1, Lcom/android/internal/jank/FrameTracker$2;

    invoke-direct {v1, p0, v0}, Lcom/android/internal/jank/FrameTracker$2;-><init>(Lcom/android/internal/jank/FrameTracker;Ljava/lang/String;)V

    iput-object v1, p0, Lcom/android/internal/jank/FrameTracker;->mWaitForFinishTimedOut:Ljava/lang/Runnable;

    .line 381
    iget-object v1, p0, Lcom/android/internal/jank/FrameTracker;->mHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/android/internal/jank/FrameTracker;->mWaitForFinishTimedOut:Ljava/lang/Runnable;

    const-wide/16 v3, 0x3c

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 382
    sget-object v1, Lcom/android/internal/jank/InteractionJankMonitor;->ACTION_SESSION_END:Ljava/lang/String;

    invoke-direct {p0, v1, p1}, Lcom/android/internal/jank/FrameTracker;->notifyCujEvent(Ljava/lang/String;I)V

    .line 383
    const/4 v1, 0x1

    return v1

    .line 334
    .end local v0    # "name":Ljava/lang/String;
    :cond_63
    :goto_63
    const/4 v0, 0x0

    return v0
.end method

.method blacklist getThreadedRenderer()Lcom/android/internal/jank/FrameTracker$ThreadedRendererWrapper;
    .registers 2

    .line 666
    iget-object v0, p0, Lcom/android/internal/jank/FrameTracker;->mRendererWrapper:Lcom/android/internal/jank/FrameTracker$ThreadedRendererWrapper;

    return-object v0
.end method

.method blacklist getViewRoot()Lcom/android/internal/jank/FrameTracker$ViewRootWrapper;
    .registers 2

    .line 670
    iget-object v0, p0, Lcom/android/internal/jank/FrameTracker;->mViewRoot:Lcom/android/internal/jank/FrameTracker$ViewRootWrapper;

    return-object v0
.end method

.method public blacklist onFrameMetricsAvailable(I)V
    .registers 3
    .param p1, "dropCountSinceLastInvocation"    # I

    .line 485
    new-instance v0, Lcom/android/internal/jank/FrameTracker$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/internal/jank/FrameTracker$$ExternalSyntheticLambda0;-><init>(Lcom/android/internal/jank/FrameTracker;)V

    invoke-virtual {p0, v0}, Lcom/android/internal/jank/FrameTracker;->postCallback(Ljava/lang/Runnable;)V

    .line 512
    return-void
.end method

.method public blacklist onJankDataAvailable([Landroid/view/SurfaceControl$JankData;)V
    .registers 3
    .param p1, "jankData"    # [Landroid/view/SurfaceControl$JankData;

    .line 438
    new-instance v0, Lcom/android/internal/jank/FrameTracker$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1}, Lcom/android/internal/jank/FrameTracker$$ExternalSyntheticLambda1;-><init>(Lcom/android/internal/jank/FrameTracker;[Landroid/view/SurfaceControl$JankData;)V

    invoke-virtual {p0, v0}, Lcom/android/internal/jank/FrameTracker;->postCallback(Ljava/lang/Runnable;)V

    .line 461
    return-void
.end method

.method public blacklist postCallback(Ljava/lang/Runnable;)V
    .registers 3
    .param p1, "callback"    # Ljava/lang/Runnable;

    .line 468
    iget-object v0, p0, Lcom/android/internal/jank/FrameTracker;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 469
    return-void
.end method

.method public blacklist postTraceStartMarker(Ljava/lang/Runnable;)V
    .registers 5
    .param p1, "action"    # Ljava/lang/Runnable;

    .line 310
    iget-object v0, p0, Lcom/android/internal/jank/FrameTracker;->mChoreographer:Lcom/android/internal/jank/FrameTracker$ChoreographerWrapper;

    invoke-static {v0}, Lcom/android/internal/jank/FrameTracker$ChoreographerWrapper;->-$$Nest$fgetmChoreographer(Lcom/android/internal/jank/FrameTracker$ChoreographerWrapper;)Landroid/view/Choreographer;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Landroid/view/Choreographer;->postCallback(ILjava/lang/Runnable;Ljava/lang/Object;)V

    .line 311
    return-void
.end method

.method public blacklist removeObservers()V
    .registers 3

    .line 687
    iget-object v0, p0, Lcom/android/internal/jank/FrameTracker;->mSurfaceControlWrapper:Lcom/android/internal/jank/FrameTracker$SurfaceControlWrapper;

    invoke-virtual {v0, p0}, Lcom/android/internal/jank/FrameTracker$SurfaceControlWrapper;->removeJankStatsListener(Landroid/view/SurfaceControl$OnJankDataListener;)V

    .line 688
    iget-boolean v0, p0, Lcom/android/internal/jank/FrameTracker;->mSurfaceOnly:Z

    if-nez v0, :cond_1b

    .line 690
    iget-object v0, p0, Lcom/android/internal/jank/FrameTracker;->mRendererWrapper:Lcom/android/internal/jank/FrameTracker$ThreadedRendererWrapper;

    iget-object v1, p0, Lcom/android/internal/jank/FrameTracker;->mObserver:Landroid/graphics/HardwareRendererObserver;

    invoke-virtual {v0, v1}, Lcom/android/internal/jank/FrameTracker$ThreadedRendererWrapper;->removeObserver(Landroid/graphics/HardwareRendererObserver;)V

    .line 691
    iget-object v0, p0, Lcom/android/internal/jank/FrameTracker;->mSurfaceChangedCallback:Landroid/view/ViewRootImpl$SurfaceChangedCallback;

    if-eqz v0, :cond_1b

    .line 692
    iget-object v0, p0, Lcom/android/internal/jank/FrameTracker;->mViewRoot:Lcom/android/internal/jank/FrameTracker$ViewRootWrapper;

    iget-object v1, p0, Lcom/android/internal/jank/FrameTracker;->mSurfaceChangedCallback:Landroid/view/ViewRootImpl$SurfaceChangedCallback;

    invoke-virtual {v0, v1}, Lcom/android/internal/jank/FrameTracker$ViewRootWrapper;->removeSurfaceChangedCallback(Landroid/view/ViewRootImpl$SurfaceChangedCallback;)V

    .line 695
    :cond_1b
    return-void
.end method
