.class Lcom/android/internal/jank/InteractionMonitorDebugOverlay;
.super Ljava/lang/Object;
.source "InteractionMonitorDebugOverlay.java"

# interfaces
.implements Landroid/view/WindowCallbacks;


# static fields
.field private static final blacklist REASON_STILL_RUNNING:I = -0x3e8

.field private static final blacklist TAG:Ljava/lang/String; = "InteractionMonitorDebug"

.field private static final blacklist TRACK_NAME:Ljava/lang/String; = "InteractionJankMonitor"


# instance fields
.field private final blacklist mBgColor:I

.field private final blacklist mDebugFontMetrics:Landroid/graphics/Paint$FontMetrics;

.field private final blacklist mDebugPaint:Landroid/graphics/Paint;

.field private blacklist mHandler:Landroid/os/Handler;

.field private final blacklist mLock:Ljava/lang/Object;

.field private final blacklist mPackageName:Ljava/lang/String;

.field private final blacklist mRunningCujs:Landroid/util/SparseIntArray;

.field private blacklist mViewRoot:Lcom/android/internal/jank/FrameTracker$ViewRootWrapper;

.field private final blacklist mYOffset:D


# direct methods
.method public static synthetic blacklist $r8$lambda$B_z1-Ij7mBvEMPj_kFkYy0Xgvyk(Lcom/android/internal/jank/InteractionMonitorDebugOverlay;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->lambda$dispose$0()V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$d8gXR42MY5Dce79P26xijBsbFaY(Lcom/android/internal/jank/InteractionMonitorDebugOverlay;Lcom/android/internal/jank/FrameTracker$ViewRootWrapper;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->lambda$attachViewRootIfNeeded$1(Lcom/android/internal/jank/FrameTracker$ViewRootWrapper;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$dkSQX-aJODGWRrTiB5PsrkCThzI(Lcom/android/internal/jank/InteractionMonitorDebugOverlay;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->lambda$forceRedraw$2()V

    return-void
.end method

.method constructor blacklist <init>(Ljava/lang/Object;ID)V
    .registers 7
    .param p1, "lock"    # Ljava/lang/Object;
    .param p2, "bgColor"    # I
    .param p3, "yOffset"    # D

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v0, p0, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mRunningCujs:Landroid/util/SparseIntArray;

    .line 63
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mHandler:Landroid/os/Handler;

    .line 64
    iput-object v0, p0, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mViewRoot:Lcom/android/internal/jank/FrameTracker$ViewRootWrapper;

    .line 75
    iput-object p1, p0, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mLock:Ljava/lang/Object;

    .line 76
    iput p2, p0, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mBgColor:I

    .line 77
    iput-wide p3, p0, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mYOffset:D

    .line 78
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mDebugPaint:Landroid/graphics/Paint;

    .line 79
    iget-object v0, p0, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mDebugPaint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 80
    new-instance v0, Landroid/graphics/Paint$FontMetrics;

    invoke-direct {v0}, Landroid/graphics/Paint$FontMetrics;-><init>()V

    iput-object v0, p0, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mDebugFontMetrics:Landroid/graphics/Paint$FontMetrics;

    .line 81
    invoke-static {}, Landroid/app/ActivityThread;->currentApplication()Landroid/app/Application;

    move-result-object v0

    .line 82
    .local v0, "context":Landroid/content/Context;
    if-nez v0, :cond_32

    const-string v1, "null"

    goto :goto_36

    :cond_32
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    :goto_36
    iput-object v1, p0, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mPackageName:Ljava/lang/String;

    .line 83
    return-void
.end method

.method private blacklist attachViewRootIfNeeded(Lcom/android/internal/jank/InteractionJankMonitor$RunningTracker;)Z
    .registers 8
    .param p1, "tracker"    # Lcom/android/internal/jank/InteractionJankMonitor$RunningTracker;

    .line 99
    iget-object v0, p1, Lcom/android/internal/jank/InteractionJankMonitor$RunningTracker;->mTracker:Lcom/android/internal/jank/FrameTracker;

    invoke-virtual {v0}, Lcom/android/internal/jank/FrameTracker;->getViewRoot()Lcom/android/internal/jank/FrameTracker$ViewRootWrapper;

    move-result-object v0

    .line 100
    .local v0, "viewRoot":Lcom/android/internal/jank/FrameTracker$ViewRootWrapper;
    iget-object v1, p0, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mViewRoot:Lcom/android/internal/jank/FrameTracker$ViewRootWrapper;

    const/4 v2, 0x0

    if-nez v1, :cond_31

    if-eqz v0, :cond_31

    .line 104
    const-string v1, "InteractionJankMonitor"

    const-string v3, "DEBUG_OVERLAY_DRAW"

    const-wide/16 v4, 0x1000

    invoke-static {v4, v5, v1, v3, v2}, Landroid/os/Trace;->asyncTraceForTrackBegin(JLjava/lang/String;Ljava/lang/String;I)V

    .line 105
    iget-object v1, p1, Lcom/android/internal/jank/InteractionJankMonitor$RunningTracker;->mConfig:Lcom/android/internal/jank/InteractionJankMonitor$Configuration;

    invoke-virtual {v1}, Lcom/android/internal/jank/InteractionJankMonitor$Configuration;->getHandler()Landroid/os/Handler;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mHandler:Landroid/os/Handler;

    .line 106
    iput-object v0, p0, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mViewRoot:Lcom/android/internal/jank/FrameTracker$ViewRootWrapper;

    .line 107
    iget-object v1, p0, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mHandler:Landroid/os/Handler;

    new-instance v2, Lcom/android/internal/jank/InteractionMonitorDebugOverlay$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, v0}, Lcom/android/internal/jank/InteractionMonitorDebugOverlay$$ExternalSyntheticLambda2;-><init>(Lcom/android/internal/jank/InteractionMonitorDebugOverlay;Lcom/android/internal/jank/FrameTracker$ViewRootWrapper;)V

    const-wide/16 v3, 0x1f4

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->runWithScissors(Ljava/lang/Runnable;J)Z

    .line 109
    invoke-direct {p0}, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->forceRedraw()V

    .line 110
    const/4 v1, 0x1

    return v1

    .line 112
    :cond_31
    return v2
.end method

.method private blacklist dipToPx(I)I
    .registers 3
    .param p1, "dip"    # I

    .line 136
    iget-object v0, p0, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mViewRoot:Lcom/android/internal/jank/FrameTracker$ViewRootWrapper;

    if-eqz v0, :cond_b

    .line 137
    iget-object v0, p0, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mViewRoot:Lcom/android/internal/jank/FrameTracker$ViewRootWrapper;

    invoke-virtual {v0, p1}, Lcom/android/internal/jank/FrameTracker$ViewRootWrapper;->dipToPx(I)I

    move-result v0

    return v0

    .line 139
    :cond_b
    return p1
.end method

.method private blacklist forceRedraw()V
    .registers 5

    .line 145
    iget-object v0, p0, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mViewRoot:Lcom/android/internal/jank/FrameTracker$ViewRootWrapper;

    if-eqz v0, :cond_14

    iget-object v0, p0, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mHandler:Landroid/os/Handler;

    if-eqz v0, :cond_14

    .line 146
    iget-object v0, p0, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/internal/jank/InteractionMonitorDebugOverlay$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/internal/jank/InteractionMonitorDebugOverlay$$ExternalSyntheticLambda0;-><init>(Lcom/android/internal/jank/InteractionMonitorDebugOverlay;)V

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->runWithScissors(Ljava/lang/Runnable;J)Z

    .line 151
    :cond_14
    return-void
.end method

.method private blacklist getTextHeight(I)F
    .registers 4
    .param p1, "textSize"    # I

    .line 130
    iget-object v0, p0, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mDebugPaint:Landroid/graphics/Paint;

    int-to-float v1, p1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 131
    iget-object v0, p0, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mDebugPaint:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mDebugFontMetrics:Landroid/graphics/Paint$FontMetrics;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->getFontMetrics(Landroid/graphics/Paint$FontMetrics;)F

    .line 132
    iget-object v0, p0, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mDebugFontMetrics:Landroid/graphics/Paint$FontMetrics;

    iget v0, v0, Landroid/graphics/Paint$FontMetrics;->descent:F

    iget-object v1, p0, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mDebugFontMetrics:Landroid/graphics/Paint$FontMetrics;

    iget v1, v1, Landroid/graphics/Paint$FontMetrics;->ascent:F

    sub-float/2addr v0, v1

    return v0
.end method

.method private blacklist getWidthOfLongestCujName(I)F
    .registers 7
    .param p1, "cujFontSize"    # I

    .line 117
    iget-object v0, p0, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mDebugPaint:Landroid/graphics/Paint;

    int-to-float v1, p1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 118
    const/4 v0, 0x0

    .line 119
    .local v0, "maxLength":F
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_8
    iget-object v2, p0, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mRunningCujs:Landroid/util/SparseIntArray;

    invoke-virtual {v2}, Landroid/util/SparseIntArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_28

    .line 120
    iget-object v2, p0, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mRunningCujs:Landroid/util/SparseIntArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v2

    invoke-static {v2}, Lcom/android/internal/jank/Cuj;->getNameOfCuj(I)Ljava/lang/String;

    move-result-object v2

    .line 121
    .local v2, "cujName":Ljava/lang/String;
    iget-object v3, p0, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mDebugPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v3

    .line 122
    .local v3, "textLength":F
    cmpl-float v4, v3, v0

    if-lez v4, :cond_25

    .line 123
    move v0, v3

    .line 119
    .end local v2    # "cujName":Ljava/lang/String;
    .end local v3    # "textLength":F
    :cond_25
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    .line 126
    .end local v1    # "i":I
    :cond_28
    return v0
.end method

.method private synthetic blacklist lambda$attachViewRootIfNeeded$1(Lcom/android/internal/jank/FrameTracker$ViewRootWrapper;)V
    .registers 2
    .param p1, "viewRoot"    # Lcom/android/internal/jank/FrameTracker$ViewRootWrapper;

    .line 107
    invoke-virtual {p1, p0}, Lcom/android/internal/jank/FrameTracker$ViewRootWrapper;->addWindowCallbacks(Landroid/view/WindowCallbacks;)V

    return-void
.end method

.method private synthetic blacklist lambda$dispose$0()V
    .registers 2

    .line 88
    iget-object v0, p0, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mViewRoot:Lcom/android/internal/jank/FrameTracker$ViewRootWrapper;

    invoke-virtual {v0, p0}, Lcom/android/internal/jank/FrameTracker$ViewRootWrapper;->removeWindowCallbacks(Landroid/view/WindowCallbacks;)V

    return-void
.end method

.method private synthetic blacklist lambda$forceRedraw$2()V
    .registers 2

    .line 147
    iget-object v0, p0, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mViewRoot:Lcom/android/internal/jank/FrameTracker$ViewRootWrapper;

    invoke-virtual {v0}, Lcom/android/internal/jank/FrameTracker$ViewRootWrapper;->requestInvalidateRootRenderNode()V

    .line 148
    iget-object v0, p0, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mViewRoot:Lcom/android/internal/jank/FrameTracker$ViewRootWrapper;

    invoke-virtual {v0}, Lcom/android/internal/jank/FrameTracker$ViewRootWrapper;->getView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    .line 149
    return-void
.end method


# virtual methods
.method blacklist dispose()V
    .registers 5

    .line 87
    iget-object v0, p0, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mViewRoot:Lcom/android/internal/jank/FrameTracker$ViewRootWrapper;

    if-eqz v0, :cond_17

    iget-object v0, p0, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mHandler:Landroid/os/Handler;

    if-eqz v0, :cond_17

    .line 88
    iget-object v0, p0, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/internal/jank/InteractionMonitorDebugOverlay$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/android/internal/jank/InteractionMonitorDebugOverlay$$ExternalSyntheticLambda1;-><init>(Lcom/android/internal/jank/InteractionMonitorDebugOverlay;)V

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->runWithScissors(Ljava/lang/Runnable;J)Z

    .line 90
    invoke-direct {p0}, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->forceRedraw()V

    .line 92
    :cond_17
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mHandler:Landroid/os/Handler;

    .line 93
    iput-object v0, p0, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mViewRoot:Lcom/android/internal/jank/FrameTracker$ViewRootWrapper;

    .line 94
    const-string v0, "InteractionJankMonitor"

    const/4 v1, 0x0

    const-wide/16 v2, 0x1000

    invoke-static {v2, v3, v0, v1}, Landroid/os/Trace;->asyncTraceForTrackEnd(JLjava/lang/String;I)V

    .line 95
    return-void
.end method

.method public blacklist onContentDrawn(IIII)Z
    .registers 6
    .param p1, "offsetX"    # I
    .param p2, "offsetY"    # I
    .param p3, "sizeX"    # I
    .param p4, "sizeY"    # I

    .line 226
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist onPostDraw(Landroid/graphics/RecordingCanvas;)V
    .registers 23
    .param p1, "canvas"    # Landroid/graphics/RecordingCanvas;

    .line 235
    move-object/from16 v1, p0

    move-object/from16 v8, p1

    const/4 v0, 0x5

    invoke-direct {v1, v0}, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->dipToPx(I)I

    move-result v9

    .line 236
    .local v9, "padding":I
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/RecordingCanvas;->getHeight()I

    move-result v10

    .line 237
    .local v10, "h":I
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/RecordingCanvas;->getWidth()I

    move-result v11

    .line 240
    .local v11, "w":I
    int-to-double v2, v10

    iget-wide v4, v1, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mYOffset:D

    mul-double/2addr v2, v4

    double-to-int v12, v2

    .line 241
    .local v12, "dy":I
    const/16 v0, 0xc

    invoke-direct {v1, v0}, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->dipToPx(I)I

    move-result v13

    .line 242
    .local v13, "packageNameFontSize":I
    const/16 v0, 0x12

    invoke-direct {v1, v0}, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->dipToPx(I)I

    move-result v14

    .line 243
    .local v14, "cujFontSize":I
    invoke-direct {v1, v14}, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->getTextHeight(I)F

    move-result v15

    .line 244
    .local v15, "cujNameTextHeight":F
    invoke-direct {v1, v13}, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->getTextHeight(I)F

    move-result v7

    .line 246
    .local v7, "packageNameTextHeight":F
    iget-object v6, v1, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mLock:Ljava/lang/Object;

    monitor-enter v6

    .line 247
    :try_start_2d
    invoke-direct {v1, v14}, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->getWidthOfLongestCujName(I)F

    move-result v0

    .line 249
    .local v0, "maxLength":F
    int-to-float v2, v11

    sub-float/2addr v2, v0

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    float-to-int v5, v2

    .line 250
    .local v5, "dx":I
    int-to-float v2, v5

    int-to-float v3, v12

    invoke-virtual {v8, v2, v3}, Landroid/graphics/RecordingCanvas;->translate(FF)V

    .line 252
    iget-object v2, v1, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mDebugPaint:Landroid/graphics/Paint;

    iget v3, v1, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mBgColor:I

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 253
    neg-int v2, v9

    mul-int/lit8 v2, v2, 0x2

    int-to-float v3, v2

    neg-int v2, v9

    int-to-float v4, v2

    mul-int/lit8 v2, v9, 0x2

    int-to-float v2, v2

    add-float v16, v2, v0

    mul-int/lit8 v2, v9, 0x2

    int-to-float v2, v2

    add-float/2addr v2, v7

    move/from16 v17, v0

    .end local v0    # "maxLength":F
    .local v17, "maxLength":F
    iget-object v0, v1, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mRunningCujs:Landroid/util/SparseIntArray;

    .line 257
    invoke-virtual {v0}, Landroid/util/SparseIntArray;->size()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, v15

    add-float/2addr v0, v2

    iget-object v2, v1, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mDebugPaint:Landroid/graphics/Paint;
    :try_end_5f
    .catchall {:try_start_2d .. :try_end_5f} :catchall_fc

    .line 253
    move-object/from16 v18, v2

    move-object/from16 v2, p1

    move/from16 v19, v5

    .end local v5    # "dx":I
    .local v19, "dx":I
    move/from16 v5, v16

    move-object/from16 v16, v6

    move v6, v0

    move/from16 v20, v9

    move v9, v7

    .end local v7    # "packageNameTextHeight":F
    .local v9, "packageNameTextHeight":F
    .local v20, "padding":I
    move-object/from16 v7, v18

    :try_start_6f
    invoke-virtual/range {v2 .. v7}, Landroid/graphics/RecordingCanvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 259
    iget-object v0, v1, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mDebugPaint:Landroid/graphics/Paint;

    int-to-float v2, v13

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 260
    iget-object v0, v1, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mDebugPaint:Landroid/graphics/Paint;

    const/high16 v2, -0x1000000

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 261
    iget-object v0, v1, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mDebugPaint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStrikeThruText(Z)V

    .line 262
    const/4 v0, 0x0

    invoke-virtual {v8, v0, v9}, Landroid/graphics/RecordingCanvas;->translate(FF)V

    .line 263
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "package:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v1, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mPackageName:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object v5, v1, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mDebugPaint:Landroid/graphics/Paint;

    invoke-virtual {v8, v4, v0, v0, v5}, Landroid/graphics/RecordingCanvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 264
    iget-object v4, v1, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mDebugPaint:Landroid/graphics/Paint;

    int-to-float v5, v14

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 266
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_ab
    iget-object v5, v1, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mRunningCujs:Landroid/util/SparseIntArray;

    invoke-virtual {v5}, Landroid/util/SparseIntArray;->size()I

    move-result v5

    if-ge v4, v5, :cond_fa

    .line 267
    iget-object v5, v1, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mRunningCujs:Landroid/util/SparseIntArray;

    invoke-virtual {v5, v4}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v5

    .line 268
    .local v5, "status":I
    const/16 v6, -0x3e8

    if-ne v5, v6, :cond_c8

    .line 269
    iget-object v6, v1, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mDebugPaint:Landroid/graphics/Paint;

    invoke-virtual {v6, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 270
    iget-object v6, v1, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mDebugPaint:Landroid/graphics/Paint;

    invoke-virtual {v6, v3}, Landroid/graphics/Paint;->setStrikeThruText(Z)V

    goto :goto_e5

    .line 271
    :cond_c8
    if-nez v5, :cond_d8

    .line 272
    iget-object v6, v1, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mDebugPaint:Landroid/graphics/Paint;

    const v7, -0x777778

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 273
    iget-object v6, v1, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mDebugPaint:Landroid/graphics/Paint;

    invoke-virtual {v6, v3}, Landroid/graphics/Paint;->setStrikeThruText(Z)V

    goto :goto_e5

    .line 276
    :cond_d8
    iget-object v6, v1, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mDebugPaint:Landroid/graphics/Paint;

    const/high16 v7, -0x10000

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 277
    iget-object v6, v1, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mDebugPaint:Landroid/graphics/Paint;

    const/4 v7, 0x1

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setStrikeThruText(Z)V

    .line 279
    :goto_e5
    iget-object v6, v1, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mRunningCujs:Landroid/util/SparseIntArray;

    invoke-virtual {v6, v4}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v6

    invoke-static {v6}, Lcom/android/internal/jank/Cuj;->getNameOfCuj(I)Ljava/lang/String;

    move-result-object v6

    .line 280
    .local v6, "cujName":Ljava/lang/String;
    invoke-virtual {v8, v0, v15}, Landroid/graphics/RecordingCanvas;->translate(FF)V

    .line 281
    iget-object v7, v1, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mDebugPaint:Landroid/graphics/Paint;

    invoke-virtual {v8, v6, v0, v0, v7}, Landroid/graphics/RecordingCanvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 266
    .end local v5    # "status":I
    .end local v6    # "cujName":Ljava/lang/String;
    add-int/lit8 v4, v4, 0x1

    goto :goto_ab

    .line 283
    .end local v4    # "i":I
    .end local v17    # "maxLength":F
    .end local v19    # "dx":I
    :cond_fa
    monitor-exit v16

    .line 284
    return-void

    .line 283
    .end local v20    # "padding":I
    .restart local v7    # "packageNameTextHeight":F
    .local v9, "padding":I
    :catchall_fc
    move-exception v0

    move-object/from16 v16, v6

    move/from16 v20, v9

    move v9, v7

    .end local v7    # "packageNameTextHeight":F
    .local v9, "packageNameTextHeight":F
    .restart local v20    # "padding":I
    :goto_102
    monitor-exit v16
    :try_end_103
    .catchall {:try_start_6f .. :try_end_103} :catchall_104

    throw v0

    :catchall_104
    move-exception v0

    goto :goto_102
.end method

.method public blacklist onRequestDraw(Z)V
    .registers 2
    .param p1, "reportNextDraw"    # Z

    .line 231
    return-void
.end method

.method blacklist onTrackerAdded(ILcom/android/internal/jank/InteractionJankMonitor$RunningTracker;)V
    .registers 7
    .param p1, "addedCuj"    # I
    .param p2, "tracker"    # Lcom/android/internal/jank/InteractionJankMonitor$RunningTracker;

    .line 197
    const-string v0, "InteractionMonitorDebug"

    const/4 v1, 0x3

    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_25

    .line 198
    invoke-static {p1}, Lcom/android/internal/jank/Cuj;->getNameOfCuj(I)Ljava/lang/String;

    move-result-object v0

    .line 199
    .local v0, "cujName":Ljava/lang/String;
    const-string v1, "InteractionMonitorDebug"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " started"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 201
    .end local v0    # "cujName":Ljava/lang/String;
    :cond_25
    iget-object v0, p0, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 204
    :try_start_28
    iget-object v1, p0, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mRunningCujs:Landroid/util/SparseIntArray;

    const/16 v2, -0x3e8

    invoke-virtual {v1, p1, v2}, Landroid/util/SparseIntArray;->put(II)V

    .line 205
    invoke-direct {p0, p2}, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->attachViewRootIfNeeded(Lcom/android/internal/jank/InteractionJankMonitor$RunningTracker;)Z

    .line 206
    invoke-direct {p0}, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->forceRedraw()V

    .line 207
    monitor-exit v0

    .line 208
    return-void

    .line 207
    :catchall_37
    move-exception v1

    monitor-exit v0
    :try_end_39
    .catchall {:try_start_28 .. :try_end_39} :catchall_37

    throw v1
.end method

.method blacklist onTrackerRemoved(IILandroid/util/SparseArray;)V
    .registers 10
    .param p1, "removedCuj"    # I
    .param p2, "reason"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Landroid/util/SparseArray<",
            "Lcom/android/internal/jank/InteractionJankMonitor$RunningTracker;",
            ">;)V"
        }
    .end annotation

    .line 156
    .local p3, "runningTrackers":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/jank/InteractionJankMonitor$RunningTracker;>;"
    iget-object v0, p0, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 157
    :try_start_3
    iget-object v1, p0, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mRunningCujs:Landroid/util/SparseIntArray;

    invoke-virtual {v1, p1, p2}, Landroid/util/SparseIntArray;->put(II)V

    .line 158
    const-string v1, "InteractionMonitorDebug"

    const/4 v2, 0x3

    invoke-static {v1, v2}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v1

    .line 159
    .local v1, "isLoggable":Z
    if-eqz v1, :cond_32

    .line 160
    invoke-static {p1}, Lcom/android/internal/jank/Cuj;->getNameOfCuj(I)Ljava/lang/String;

    move-result-object v2

    .line 161
    .local v2, "cujName":Ljava/lang/String;
    const-string v3, "InteractionMonitorDebug"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    if-nez p2, :cond_25

    const-string v5, " ended"

    goto :goto_27

    :cond_25
    const-string v5, " cancelled"

    :goto_27
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 164
    .end local v2    # "cujName":Ljava/lang/String;
    :cond_32
    iget-object v2, p0, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mRunningCujs:Landroid/util/SparseIntArray;

    const/16 v3, -0x3e8

    invoke-virtual {v2, v3}, Landroid/util/SparseIntArray;->indexOfValue(I)I

    move-result v2

    if-gez v2, :cond_4e

    .line 165
    if-eqz v1, :cond_45

    const-string v2, "InteractionMonitorDebug"

    const-string v3, "All CUJs ended"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 166
    :cond_45
    iget-object v2, p0, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mRunningCujs:Landroid/util/SparseIntArray;

    invoke-virtual {v2}, Landroid/util/SparseIntArray;->clear()V

    .line 167
    invoke-virtual {p0}, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->dispose()V

    goto :goto_93

    .line 169
    :cond_4e
    const/4 v2, 0x1

    .line 170
    .local v2, "needsNewViewRoot":Z
    iget-object v3, p0, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mViewRoot:Lcom/android/internal/jank/FrameTracker$ViewRootWrapper;

    if-eqz v3, :cond_73

    .line 173
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_54
    invoke-virtual {p3}, Landroid/util/SparseArray;->size()I

    move-result v4

    if-ge v3, v4, :cond_73

    .line 174
    iget-object v4, p0, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->mViewRoot:Lcom/android/internal/jank/FrameTracker$ViewRootWrapper;

    .line 175
    invoke-virtual {p3, v3}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/internal/jank/InteractionJankMonitor$RunningTracker;

    iget-object v5, v5, Lcom/android/internal/jank/InteractionJankMonitor$RunningTracker;->mTracker:Lcom/android/internal/jank/FrameTracker;

    invoke-virtual {v5}, Lcom/android/internal/jank/FrameTracker;->getViewRoot()Lcom/android/internal/jank/FrameTracker$ViewRootWrapper;

    move-result-object v5

    .line 174
    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_70

    .line 176
    const/4 v2, 0x0

    .line 177
    goto :goto_73

    .line 173
    :cond_70
    add-int/lit8 v3, v3, 0x1

    goto :goto_54

    .line 181
    .end local v3    # "i":I
    :cond_73
    :goto_73
    if-eqz v2, :cond_90

    .line 182
    invoke-virtual {p0}, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->dispose()V

    .line 183
    const/4 v3, 0x0

    .restart local v3    # "i":I
    :goto_79
    invoke-virtual {p3}, Landroid/util/SparseArray;->size()I

    move-result v4

    if-ge v3, v4, :cond_8f

    .line 184
    invoke-virtual {p3, v3}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/internal/jank/InteractionJankMonitor$RunningTracker;

    invoke-direct {p0, v4}, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->attachViewRootIfNeeded(Lcom/android/internal/jank/InteractionJankMonitor$RunningTracker;)Z

    move-result v4

    if-eqz v4, :cond_8c

    .line 185
    goto :goto_8f

    .line 183
    :cond_8c
    add-int/lit8 v3, v3, 0x1

    goto :goto_79

    .end local v3    # "i":I
    :cond_8f
    :goto_8f
    goto :goto_93

    .line 189
    :cond_90
    invoke-direct {p0}, Lcom/android/internal/jank/InteractionMonitorDebugOverlay;->forceRedraw()V

    .line 192
    .end local v1    # "isLoggable":Z
    .end local v2    # "needsNewViewRoot":Z
    :goto_93
    monitor-exit v0

    .line 193
    return-void

    .line 192
    :catchall_95
    move-exception v1

    monitor-exit v0
    :try_end_97
    .catchall {:try_start_3 .. :try_end_97} :catchall_95

    throw v1
.end method

.method public blacklist onWindowDragResizeEnd()V
    .registers 1

    .line 222
    return-void
.end method

.method public blacklist onWindowDragResizeStart(Landroid/graphics/Rect;ZLandroid/graphics/Rect;Landroid/graphics/Rect;)V
    .registers 5
    .param p1, "initialBounds"    # Landroid/graphics/Rect;
    .param p2, "fullscreen"    # Z
    .param p3, "systemInsets"    # Landroid/graphics/Rect;
    .param p4, "stableInsets"    # Landroid/graphics/Rect;

    .line 218
    return-void
.end method

.method public blacklist onWindowSizeIsChanging(Landroid/graphics/Rect;ZLandroid/graphics/Rect;Landroid/graphics/Rect;)V
    .registers 5
    .param p1, "newBounds"    # Landroid/graphics/Rect;
    .param p2, "fullscreen"    # Z
    .param p3, "systemInsets"    # Landroid/graphics/Rect;
    .param p4, "stableInsets"    # Landroid/graphics/Rect;

    .line 213
    return-void
.end method
