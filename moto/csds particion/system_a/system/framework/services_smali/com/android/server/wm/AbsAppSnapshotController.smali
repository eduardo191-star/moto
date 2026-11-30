.class abstract Lcom/android/server/wm/AbsAppSnapshotController;
.super Ljava/lang/Object;
.source "AbsAppSnapshotController.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<TYPE:",
        "Lcom/android/server/wm/WindowContainer;",
        "CACHE:",
        "Lcom/android/server/wm/SnapshotCache<",
        "TTYPE;>;>",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field static final SNAPSHOT_MODE_APP_THEME:I = 0x1
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field static final SNAPSHOT_MODE_NONE:I = 0x2
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field static final SNAPSHOT_MODE_REAL:I = 0x0
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field static final TAG:Ljava/lang/String; = "WindowManager"


# instance fields
.field protected mCache:Lcom/android/server/wm/SnapshotCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TCACHE;"
        }
    .end annotation
.end field

.field protected mCurrentChangeInfo:Lcom/android/server/wm/Transition$ChangeInfo;

.field protected final mHighResSnapshotScale:F

.field protected final mIsRunningOnIoT:Z

.field protected final mIsRunningOnTv:Z

.field protected final mService:Lcom/android/server/wm/WindowManagerService;

.field private mSnapshotEnabled:Z


# direct methods
.method constructor <init>(Lcom/android/server/wm/WindowManagerService;)V
    .registers 4
    .param p1, "service"    # Lcom/android/server/wm/WindowManagerService;

    .line 109
    .local p0, "this":Lcom/android/server/wm/AbsAppSnapshotController;, "Lcom/android/server/wm/AbsAppSnapshotController<TTYPE;TCACHE;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 110
    iput-object p1, p0, Lcom/android/server/wm/AbsAppSnapshotController;->mService:Lcom/android/server/wm/WindowManagerService;

    .line 111
    iget-object v0, p0, Lcom/android/server/wm/AbsAppSnapshotController;->mService:Lcom/android/server/wm/WindowManagerService;

    iget-object v0, v0, Lcom/android/server/wm/WindowManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "android.software.leanback"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/wm/AbsAppSnapshotController;->mIsRunningOnTv:Z

    .line 113
    iget-object v0, p0, Lcom/android/server/wm/AbsAppSnapshotController;->mService:Lcom/android/server/wm/WindowManagerService;

    iget-object v0, v0, Lcom/android/server/wm/WindowManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "android.hardware.type.embedded"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/wm/AbsAppSnapshotController;->mIsRunningOnIoT:Z

    .line 115
    invoke-virtual {p0}, Lcom/android/server/wm/AbsAppSnapshotController;->initSnapshotScale()F

    move-result v0

    iput v0, p0, Lcom/android/server/wm/AbsAppSnapshotController;->mHighResSnapshotScale:F

    .line 116
    return-void
.end method

.method private drawAppThemeSnapshot(Lcom/android/server/wm/WindowContainer;)Landroid/window/TaskSnapshot;
    .registers 41
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TTYPE;)",
            "Landroid/window/TaskSnapshot;"
        }
    .end annotation

    .line 411
    .local p0, "this":Lcom/android/server/wm/AbsAppSnapshotController;, "Lcom/android/server/wm/AbsAppSnapshotController<TTYPE;TCACHE;>;"
    .local p1, "source":Lcom/android/server/wm/WindowContainer;, "TTYPE;"
    move-object/from16 v0, p0

    invoke-virtual/range {p0 .. p1}, Lcom/android/server/wm/AbsAppSnapshotController;->getTopActivity(Lcom/android/server/wm/WindowContainer;)Lcom/android/server/wm/ActivityRecord;

    move-result-object v1

    .line 412
    .local v1, "topActivity":Lcom/android/server/wm/ActivityRecord;
    const/4 v2, 0x0

    if-nez v1, :cond_a

    .line 413
    return-object v2

    .line 415
    :cond_a
    invoke-virtual {v1}, Lcom/android/server/wm/ActivityRecord;->findMainWindow()Lcom/android/server/wm/WindowState;

    move-result-object v3

    .line 416
    .local v3, "mainWindow":Lcom/android/server/wm/WindowState;
    if-nez v3, :cond_11

    .line 417
    return-object v2

    .line 419
    :cond_11
    invoke-virtual/range {p0 .. p1}, Lcom/android/server/wm/AbsAppSnapshotController;->getTaskDescription(Lcom/android/server/wm/WindowContainer;)Landroid/app/ActivityManager$TaskDescription;

    move-result-object v11

    .line 420
    .local v11, "taskDescription":Landroid/app/ActivityManager$TaskDescription;
    nop

    .line 421
    invoke-virtual {v11}, Landroid/app/ActivityManager$TaskDescription;->getBackgroundColor()I

    move-result v4

    .line 420
    const/16 v5, 0xff

    invoke-static {v4, v5}, Lcom/android/internal/graphics/ColorUtils;->setAlphaComponent(II)I

    move-result v12

    .line 422
    .local v12, "color":I
    invoke-virtual {v3}, Lcom/android/server/wm/WindowState;->getAttrs()Landroid/view/WindowManager$LayoutParams;

    move-result-object v13

    .line 423
    .local v13, "attrs":Landroid/view/WindowManager$LayoutParams;
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/wm/ConfigurationContainer;->getBounds()Landroid/graphics/Rect;

    move-result-object v14

    .line 424
    .local v14, "taskBounds":Landroid/graphics/Rect;
    invoke-virtual {v3}, Lcom/android/server/wm/WindowState;->getInsetsStateWithVisibilityOverride()Landroid/view/InsetsState;

    move-result-object v15

    .line 425
    .local v15, "insetsState":Landroid/view/InsetsState;
    invoke-virtual {v3}, Lcom/android/server/wm/WindowState;->getFrame()Landroid/graphics/Rect;

    move-result-object v4

    invoke-static {v4, v15}, Lcom/android/server/wm/AbsAppSnapshotController;->getSystemBarInsets(Landroid/graphics/Rect;Landroid/view/InsetsState;)Landroid/graphics/Rect;

    move-result-object v10

    .line 427
    .local v10, "systemBarInsets":Landroid/graphics/Rect;
    new-instance v16, Landroid/window/SnapshotDrawerUtils$SystemBarBackgroundPainter;

    iget v5, v13, Landroid/view/WindowManager$LayoutParams;->flags:I

    iget v6, v13, Landroid/view/WindowManager$LayoutParams;->privateFlags:I

    iget-object v4, v13, Landroid/view/WindowManager$LayoutParams;->insetsFlags:Landroid/view/InsetsFlags;

    iget v7, v4, Landroid/view/InsetsFlags;->appearance:I

    iget v9, v0, Lcom/android/server/wm/AbsAppSnapshotController;->mHighResSnapshotScale:F

    .line 429
    invoke-virtual {v3}, Lcom/android/server/wm/WindowState;->getRequestedVisibleTypes()I

    move-result v17

    move-object/from16 v4, v16

    move-object v8, v11

    move-object/from16 v18, v10

    .end local v10    # "systemBarInsets":Landroid/graphics/Rect;
    .local v18, "systemBarInsets":Landroid/graphics/Rect;
    move/from16 v10, v17

    invoke-direct/range {v4 .. v10}, Landroid/window/SnapshotDrawerUtils$SystemBarBackgroundPainter;-><init>(IIILandroid/app/ActivityManager$TaskDescription;FI)V

    .line 430
    .local v4, "decorPainter":Landroid/window/SnapshotDrawerUtils$SystemBarBackgroundPainter;
    invoke-virtual {v14}, Landroid/graphics/Rect;->width()I

    move-result v5

    .line 431
    .local v5, "taskWidth":I
    invoke-virtual {v14}, Landroid/graphics/Rect;->height()I

    move-result v6

    .line 432
    .local v6, "taskHeight":I
    int-to-float v7, v5

    iget v8, v0, Lcom/android/server/wm/AbsAppSnapshotController;->mHighResSnapshotScale:F

    mul-float/2addr v7, v8

    float-to-int v7, v7

    .line 433
    .local v7, "width":I
    int-to-float v8, v6

    iget v9, v0, Lcom/android/server/wm/AbsAppSnapshotController;->mHighResSnapshotScale:F

    mul-float/2addr v8, v9

    float-to-int v8, v8

    .line 434
    .local v8, "height":I
    const-string v9, "SnapshotController"

    invoke-static {v9, v2}, Landroid/graphics/RenderNode;->create(Ljava/lang/String;Landroid/graphics/RenderNode$AnimationHost;)Landroid/graphics/RenderNode;

    move-result-object v9

    .line 435
    .local v9, "node":Landroid/graphics/RenderNode;
    const/4 v10, 0x0

    invoke-virtual {v9, v10, v10, v7, v8}, Landroid/graphics/RenderNode;->setLeftTopRightBottom(IIII)Z

    .line 436
    invoke-virtual {v9, v10}, Landroid/graphics/RenderNode;->setClipToBounds(Z)Z

    .line 437
    invoke-virtual {v9, v7, v8}, Landroid/graphics/RenderNode;->start(II)Landroid/graphics/RecordingCanvas;

    move-result-object v10

    .line 438
    .local v10, "c":Landroid/graphics/RecordingCanvas;
    invoke-virtual {v10, v12}, Landroid/graphics/RecordingCanvas;->drawColor(I)V

    .line 439
    move-object/from16 v2, v18

    .end local v18    # "systemBarInsets":Landroid/graphics/Rect;
    .local v2, "systemBarInsets":Landroid/graphics/Rect;
    invoke-virtual {v4, v2}, Landroid/window/SnapshotDrawerUtils$SystemBarBackgroundPainter;->setInsets(Landroid/graphics/Rect;)V

    .line 440
    move-object/from16 v17, v11

    const/4 v11, 0x0

    .end local v11    # "taskDescription":Landroid/app/ActivityManager$TaskDescription;
    .local v17, "taskDescription":Landroid/app/ActivityManager$TaskDescription;
    invoke-virtual {v4, v10, v11}, Landroid/window/SnapshotDrawerUtils$SystemBarBackgroundPainter;->drawDecors(Landroid/graphics/Canvas;Landroid/graphics/Rect;)V

    .line 441
    invoke-virtual {v9, v10}, Landroid/graphics/RenderNode;->end(Landroid/graphics/RecordingCanvas;)V

    .line 442
    invoke-static {v9, v7, v8}, Landroid/view/ThreadedRenderer;->createHardwareBitmap(Landroid/graphics/RenderNode;II)Landroid/graphics/Bitmap;

    move-result-object v16

    .line 443
    .local v16, "hwBitmap":Landroid/graphics/Bitmap;
    if-nez v16, :cond_89

    .line 444
    return-object v11

    .line 446
    :cond_89
    new-instance v11, Landroid/graphics/Rect;

    invoke-direct {v11, v2}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    .local v11, "contentInsets":Landroid/graphics/Rect;
    move-object/from16 v29, v11

    .line 447
    move-object/from16 v37, v2

    .end local v2    # "systemBarInsets":Landroid/graphics/Rect;
    .local v37, "systemBarInsets":Landroid/graphics/Rect;
    invoke-virtual {v0, v1}, Lcom/android/server/wm/AbsAppSnapshotController;->getLetterboxInsets(Lcom/android/server/wm/ActivityRecord;)Landroid/graphics/Rect;

    move-result-object v2

    .local v2, "letterboxInsets":Landroid/graphics/Rect;
    move-object/from16 v30, v2

    .line 448
    invoke-static {v11, v2}, Lcom/android/server/wm/utils/InsetUtils;->addInsets(Landroid/graphics/Rect;Landroid/graphics/Rect;)V

    .line 451
    new-instance v38, Landroid/window/TaskSnapshot;

    move-object/from16 v18, v38

    .line 452
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v19

    .line 453
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v21

    iget-object v0, v1, Lcom/android/server/wm/ActivityRecord;->mActivityComponent:Landroid/content/ComponentName;

    move-object/from16 v23, v0

    .line 454
    invoke-virtual/range {v16 .. v16}, Landroid/graphics/Bitmap;->getHardwareBuffer()Landroid/hardware/HardwareBuffer;

    move-result-object v24

    .line 455
    invoke-virtual/range {v16 .. v16}, Landroid/graphics/Bitmap;->getColorSpace()Landroid/graphics/ColorSpace;

    move-result-object v25

    invoke-virtual {v3}, Lcom/android/server/wm/WindowState;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    move/from16 v26, v0

    .line 456
    invoke-virtual {v3}, Lcom/android/server/wm/ConfigurationContainer;->getWindowConfiguration()Landroid/app/WindowConfiguration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/WindowConfiguration;->getRotation()I

    move-result v27

    new-instance v0, Landroid/graphics/Point;

    move-object/from16 v28, v0

    invoke-direct {v0, v5, v6}, Landroid/graphics/Point;-><init>(II)V

    .line 458
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/wm/ConfigurationContainer;->getWindowingMode()I

    move-result v33

    .line 459
    invoke-direct/range {p0 .. p1}, Lcom/android/server/wm/AbsAppSnapshotController;->getAppearance(Lcom/android/server/wm/WindowContainer;)I

    move-result v34

    const/16 v35, 0x0

    const/16 v36, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    invoke-direct/range {v18 .. v36}, Landroid/window/TaskSnapshot;-><init>(JJLandroid/content/ComponentName;Landroid/hardware/HardwareBuffer;Landroid/graphics/ColorSpace;IILandroid/graphics/Point;Landroid/graphics/Rect;Landroid/graphics/Rect;ZZIIZZ)V

    move-object/from16 v0, v38

    .line 460
    .local v0, "taskSnapshot":Landroid/window/TaskSnapshot;
    invoke-static {v0}, Lcom/android/server/wm/AbsAppSnapshotController;->validateSnapshot(Landroid/window/TaskSnapshot;)Landroid/window/TaskSnapshot;

    move-result-object v18

    return-object v18
.end method

.method private getAppearance(Lcom/android/server/wm/WindowContainer;)I
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TTYPE;)I"
        }
    .end annotation

    .line 474
    .local p0, "this":Lcom/android/server/wm/AbsAppSnapshotController;, "Lcom/android/server/wm/AbsAppSnapshotController<TTYPE;TCACHE;>;"
    .local p1, "source":Lcom/android/server/wm/WindowContainer;, "TTYPE;"
    invoke-virtual {p0, p1}, Lcom/android/server/wm/AbsAppSnapshotController;->getTopFullscreenWindow(Lcom/android/server/wm/WindowContainer;)Lcom/android/server/wm/WindowState;

    move-result-object v0

    .line 475
    .local v0, "topFullscreenWindow":Lcom/android/server/wm/WindowState;
    if-eqz v0, :cond_d

    .line 476
    iget-object v1, v0, Lcom/android/server/wm/WindowState;->mAttrs:Landroid/view/WindowManager$LayoutParams;

    iget-object v1, v1, Landroid/view/WindowManager$LayoutParams;->insetsFlags:Landroid/view/InsetsFlags;

    iget v1, v1, Landroid/view/InsetsFlags;->appearance:I

    return v1

    .line 478
    :cond_d
    const/4 v1, 0x0

    return v1
.end method

.method static getSystemBarInsets(Landroid/graphics/Rect;Landroid/view/InsetsState;)Landroid/graphics/Rect;
    .registers 4
    .param p0, "frame"    # Landroid/graphics/Rect;
    .param p1, "state"    # Landroid/view/InsetsState;

    .line 464
    nop

    .line 465
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v0

    .line 464
    const/4 v1, 0x0

    invoke-virtual {p1, p0, v0, v1}, Landroid/view/InsetsState;->calculateInsets(Landroid/graphics/Rect;IZ)Landroid/graphics/Insets;

    move-result-object v0

    .line 465
    invoke-virtual {v0}, Landroid/graphics/Insets;->toRect()Landroid/graphics/Rect;

    move-result-object v0

    .line 464
    return-object v0
.end method

.method static isInvalidHardwareBuffer(Landroid/hardware/HardwareBuffer;)Z
    .registers 3
    .param p0, "buffer"    # Landroid/hardware/HardwareBuffer;

    .line 289
    const/4 v0, 0x1

    if-eqz p0, :cond_18

    invoke-virtual {p0}, Landroid/hardware/HardwareBuffer;->isClosed()Z

    move-result v1

    if-nez v1, :cond_18

    .line 290
    invoke-virtual {p0}, Landroid/hardware/HardwareBuffer;->getWidth()I

    move-result v1

    if-le v1, v0, :cond_15

    invoke-virtual {p0}, Landroid/hardware/HardwareBuffer;->getHeight()I

    move-result v1

    if-gt v1, v0, :cond_16

    :cond_15
    goto :goto_18

    :cond_16
    const/4 v0, 0x0

    goto :goto_19

    :cond_18
    :goto_18
    nop

    .line 289
    :goto_19
    return v0
.end method

.method private static validateSnapshot(Landroid/window/TaskSnapshot;)Landroid/window/TaskSnapshot;
    .registers 4
    .param p0, "snapshot"    # Landroid/window/TaskSnapshot;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 234
    invoke-virtual {p0}, Landroid/window/TaskSnapshot;->getHardwareBuffer()Landroid/hardware/HardwareBuffer;

    move-result-object v0

    .line 235
    .local v0, "buffer":Landroid/hardware/HardwareBuffer;
    invoke-virtual {v0}, Landroid/hardware/HardwareBuffer;->getWidth()I

    move-result v1

    if-eqz v1, :cond_10

    invoke-virtual {v0}, Landroid/hardware/HardwareBuffer;->getHeight()I

    move-result v1

    if-nez v1, :cond_11

    :cond_10
    goto :goto_12

    .line 241
    :cond_11
    return-object p0

    .line 236
    :goto_12
    invoke-virtual {v0}, Landroid/hardware/HardwareBuffer;->close()V

    .line 237
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid snapshot dimensions "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/hardware/HardwareBuffer;->getWidth()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 238
    invoke-virtual {v0}, Landroid/hardware/HardwareBuffer;->getHeight()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 237
    const-string v2, "WindowManager"

    invoke-static {v2, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 239
    const/4 v1, 0x0

    return-object v1
.end method


# virtual methods
.method captureSnapshot(Lcom/android/server/wm/WindowContainer;)Landroid/window/TaskSnapshot;
    .registers 3
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TTYPE;)",
            "Landroid/window/TaskSnapshot;"
        }
    .end annotation

    .line 161
    .local p0, "this":Lcom/android/server/wm/AbsAppSnapshotController;, "Lcom/android/server/wm/AbsAppSnapshotController<TTYPE;TCACHE;>;"
    .local p1, "source":Lcom/android/server/wm/WindowContainer;, "TTYPE;"
    invoke-virtual {p0, p1}, Lcom/android/server/wm/AbsAppSnapshotController;->getSnapshotMode(Lcom/android/server/wm/WindowContainer;)I

    move-result v0

    packed-switch v0, :pswitch_data_16

    .line 171
    const/4 v0, 0x0

    .local v0, "snapshot":Landroid/window/TaskSnapshot;
    goto :goto_15

    .line 163
    .end local v0    # "snapshot":Landroid/window/TaskSnapshot;
    :pswitch_9
    const/4 v0, 0x0

    return-object v0

    .line 165
    :pswitch_b
    invoke-direct {p0, p1}, Lcom/android/server/wm/AbsAppSnapshotController;->drawAppThemeSnapshot(Lcom/android/server/wm/WindowContainer;)Landroid/window/TaskSnapshot;

    move-result-object v0

    .line 166
    .restart local v0    # "snapshot":Landroid/window/TaskSnapshot;
    goto :goto_15

    .line 168
    .end local v0    # "snapshot":Landroid/window/TaskSnapshot;
    :pswitch_10
    invoke-virtual {p0, p1}, Lcom/android/server/wm/AbsAppSnapshotController;->snapshot(Lcom/android/server/wm/WindowContainer;)Landroid/window/TaskSnapshot;

    move-result-object v0

    .line 169
    .restart local v0    # "snapshot":Landroid/window/TaskSnapshot;
    nop

    .line 174
    :goto_15
    return-object v0

    :pswitch_data_16
    .packed-switch 0x0
        :pswitch_10
        :pswitch_b
        :pswitch_9
    .end packed-switch
.end method

.method checkIfReadyToSnapshot(Lcom/android/server/wm/WindowContainer;)Landroid/util/Pair;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TTYPE;)",
            "Landroid/util/Pair<",
            "Lcom/android/server/wm/ActivityRecord;",
            "Lcom/android/server/wm/WindowState;",
            ">;"
        }
    .end annotation

    .line 372
    .local p0, "this":Lcom/android/server/wm/AbsAppSnapshotController;, "Lcom/android/server/wm/AbsAppSnapshotController<TTYPE;TCACHE;>;"
    .local p1, "source":Lcom/android/server/wm/WindowContainer;, "TTYPE;"
    iget-object v0, p0, Lcom/android/server/wm/AbsAppSnapshotController;->mService:Lcom/android/server/wm/WindowManagerService;

    iget-object v0, v0, Lcom/android/server/wm/WindowManagerService;->mPolicy:Lcom/android/server/policy/WindowManagerPolicy;

    invoke-interface {v0}, Lcom/android/server/policy/WindowManagerPolicy;->isScreenOn()Z

    move-result v0

    const/4 v1, 0x0

    const-string v2, "WindowManager"

    if-nez v0, :cond_17

    .line 373
    sget-boolean v0, Lcom/android/server/wm/WindowManagerDebugConfig;->DEBUG_SCREENSHOT:Z

    if-eqz v0, :cond_16

    .line 374
    const-string v0, "Attempted to take screenshot while display was off."

    invoke-static {v2, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 376
    :cond_16
    return-object v1

    .line 378
    :cond_17
    invoke-virtual {p0, p1}, Lcom/android/server/wm/AbsAppSnapshotController;->findAppTokenForSnapshot(Lcom/android/server/wm/WindowContainer;)Lcom/android/server/wm/ActivityRecord;

    move-result-object v0

    .line 379
    .local v0, "activity":Lcom/android/server/wm/ActivityRecord;
    if-nez v0, :cond_36

    .line 380
    sget-boolean v3, Lcom/android/server/wm/WindowManagerDebugConfig;->DEBUG_SCREENSHOT:Z

    if-eqz v3, :cond_35

    .line 381
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Failed to take screenshot. No visible windows for "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 383
    :cond_35
    return-object v1

    .line 385
    :cond_36
    invoke-virtual {v0}, Lcom/android/server/wm/WindowContainer;->hasCommittedReparentToAnimationLeash()Z

    move-result v3

    if-eqz v3, :cond_55

    .line 386
    sget-boolean v3, Lcom/android/server/wm/WindowManagerDebugConfig;->DEBUG_SCREENSHOT:Z

    if-eqz v3, :cond_54

    .line 387
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Failed to take screenshot. App is animating "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 389
    :cond_54
    return-object v1

    .line 391
    :cond_55
    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->findMainWindow()Lcom/android/server/wm/WindowState;

    move-result-object v3

    .line 392
    .local v3, "mainWindow":Lcom/android/server/wm/WindowState;
    if-nez v3, :cond_70

    .line 393
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Failed to take screenshot. No main window for "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 394
    return-object v1

    .line 396
    :cond_70
    invoke-virtual {v0}, Lcom/android/server/wm/WindowToken;->hasFixedRotationTransform()Z

    move-result v4

    if-eqz v4, :cond_8f

    .line 397
    sget-boolean v4, Lcom/android/server/wm/WindowManagerDebugConfig;->DEBUG_SCREENSHOT:Z

    if-eqz v4, :cond_8e

    .line 398
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Skip taking screenshot. App has fixed rotation "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 401
    :cond_8e
    return-object v1

    .line 403
    :cond_8f
    new-instance v1, Landroid/util/Pair;

    invoke-direct {v1, v0, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v1
.end method

.method createSnapshot(Lcom/android/server/wm/WindowContainer;FLandroid/graphics/Rect;Landroid/window/TaskSnapshot$Builder;)Landroid/window/ScreenCapture$ScreenshotHardwareBuffer;
    .registers 14
    .param p1    # Lcom/android/server/wm/WindowContainer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "scaleFraction"    # F
    .param p3, "crop"    # Landroid/graphics/Rect;
    .param p4, "builder"    # Landroid/window/TaskSnapshot$Builder;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TTYPE;F",
            "Landroid/graphics/Rect;",
            "Landroid/window/TaskSnapshot$Builder;",
            ")",
            "Landroid/window/ScreenCapture$ScreenshotHardwareBuffer;"
        }
    .end annotation

    .line 247
    .local p0, "this":Lcom/android/server/wm/AbsAppSnapshotController;, "Lcom/android/server/wm/AbsAppSnapshotController<TTYPE;TCACHE;>;"
    .local p1, "source":Lcom/android/server/wm/WindowContainer;, "TTYPE;"
    invoke-virtual {p1}, Lcom/android/server/wm/WindowContainer;->getSurfaceControl()Landroid/view/SurfaceControl;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_22

    .line 248
    sget-boolean v0, Lcom/android/server/wm/WindowManagerDebugConfig;->DEBUG_SCREENSHOT:Z

    if-eqz v0, :cond_21

    .line 249
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Failed to take screenshot. No surface control for "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "WindowManager"

    invoke-static {v2, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 251
    :cond_21
    return-object v1

    .line 254
    :cond_22
    invoke-virtual {p1}, Lcom/android/server/wm/WindowContainer;->getDisplayContent()Lcom/android/server/wm/DisplayContent;

    move-result-object v0

    iget-object v0, v0, Lcom/android/server/wm/DisplayContent;->mInputMethodWindow:Lcom/android/server/wm/WindowState;

    .line 256
    .local v0, "imeWindow":Lcom/android/server/wm/WindowState;
    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_3e

    invoke-virtual {v0}, Lcom/android/server/wm/WindowState;->getSurfaceControl()Landroid/view/SurfaceControl;

    move-result-object v4

    if-eqz v4, :cond_3e

    .line 257
    invoke-virtual {p1}, Lcom/android/server/wm/WindowContainer;->getDisplayContent()Lcom/android/server/wm/DisplayContent;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/server/wm/DisplayContent;->shouldImeAttachedToApp()Z

    move-result v4

    if-nez v4, :cond_3e

    move v4, v2

    goto :goto_3f

    :cond_3e
    move v4, v3

    :goto_3f
    nop

    .line 258
    .local v4, "excludeIme":Z
    nop

    .line 259
    invoke-virtual {p1}, Lcom/android/server/wm/WindowContainer;->getDisplayContent()Lcom/android/server/wm/DisplayContent;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/server/wm/DisplayContent;->getDisplayPolicy()Lcom/android/server/wm/DisplayPolicy;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/server/wm/DisplayPolicy;->getNavigationBar()Lcom/android/server/wm/WindowState;

    move-result-object v5

    .line 263
    .local v5, "navWindow":Lcom/android/server/wm/WindowState;
    if-eqz v5, :cond_51

    move v6, v2

    goto :goto_52

    :cond_51
    move v6, v3

    .line 264
    .local v6, "excludeNavBar":Z
    :goto_52
    if-eqz v4, :cond_66

    if-eqz v6, :cond_66

    .line 265
    const/4 v7, 0x2

    new-array v7, v7, [Landroid/view/SurfaceControl;

    .line 266
    .local v7, "excludeLayers":[Landroid/view/SurfaceControl;
    invoke-virtual {v0}, Lcom/android/server/wm/WindowState;->getSurfaceControl()Landroid/view/SurfaceControl;

    move-result-object v8

    aput-object v8, v7, v3

    .line 267
    invoke-virtual {v5}, Lcom/android/server/wm/WindowState;->getSurfaceControl()Landroid/view/SurfaceControl;

    move-result-object v8

    aput-object v8, v7, v2

    goto :goto_7e

    .line 268
    .end local v7    # "excludeLayers":[Landroid/view/SurfaceControl;
    :cond_66
    if-nez v4, :cond_6a

    if-eqz v6, :cond_6b

    :cond_6a
    goto :goto_6e

    .line 273
    :cond_6b
    new-array v7, v3, [Landroid/view/SurfaceControl;

    .restart local v7    # "excludeLayers":[Landroid/view/SurfaceControl;
    goto :goto_7e

    .line 269
    .end local v7    # "excludeLayers":[Landroid/view/SurfaceControl;
    :goto_6e
    new-array v7, v2, [Landroid/view/SurfaceControl;

    .line 270
    .restart local v7    # "excludeLayers":[Landroid/view/SurfaceControl;
    nop

    .line 271
    if-eqz v4, :cond_78

    invoke-virtual {v0}, Lcom/android/server/wm/WindowState;->getSurfaceControl()Landroid/view/SurfaceControl;

    move-result-object v8

    goto :goto_7c

    :cond_78
    invoke-virtual {v5}, Lcom/android/server/wm/WindowState;->getSurfaceControl()Landroid/view/SurfaceControl;

    move-result-object v8

    :goto_7c
    aput-object v8, v7, v3

    .line 275
    :goto_7e
    if-nez v4, :cond_89

    if-eqz v0, :cond_89

    invoke-virtual {v0}, Lcom/android/server/wm/WindowState;->isVisible()Z

    move-result v8

    if-eqz v8, :cond_89

    goto :goto_8a

    :cond_89
    move v2, v3

    :goto_8a
    invoke-virtual {p4, v2}, Landroid/window/TaskSnapshot$Builder;->setHasImeSurface(Z)Landroid/window/TaskSnapshot$Builder;

    .line 276
    nop

    .line 278
    invoke-virtual {p1}, Lcom/android/server/wm/WindowContainer;->getSurfaceControl()Landroid/view/SurfaceControl;

    move-result-object v2

    .line 279
    invoke-virtual {p4}, Landroid/window/TaskSnapshot$Builder;->getPixelFormat()I

    move-result v3

    .line 277
    invoke-static {v2, p3, p2, v3, v7}, Landroid/window/ScreenCapture;->captureLayersExcluding(Landroid/view/SurfaceControl;Landroid/graphics/Rect;FI[Landroid/view/SurfaceControl;)Landroid/window/ScreenCapture$ScreenshotHardwareBuffer;

    move-result-object v2

    .line 280
    .local v2, "screenshotBuffer":Landroid/window/ScreenCapture$ScreenshotHardwareBuffer;
    if-nez v2, :cond_9e

    move-object v3, v1

    goto :goto_a2

    .line 281
    :cond_9e
    invoke-virtual {v2}, Landroid/window/ScreenCapture$ScreenshotHardwareBuffer;->getHardwareBuffer()Landroid/hardware/HardwareBuffer;

    move-result-object v3

    :goto_a2
    nop

    .line 282
    .local v3, "buffer":Landroid/hardware/HardwareBuffer;
    invoke-static {v3}, Lcom/android/server/wm/AbsAppSnapshotController;->isInvalidHardwareBuffer(Landroid/hardware/HardwareBuffer;)Z

    move-result v8

    if-eqz v8, :cond_aa

    .line 283
    return-object v1

    .line 285
    :cond_aa
    return-object v2
.end method

.method dump(Ljava/io/PrintWriter;Ljava/lang/String;)V
    .registers 5
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .param p2, "prefix"    # Ljava/lang/String;

    .line 500
    .local p0, "this":Lcom/android/server/wm/AbsAppSnapshotController;, "Lcom/android/server/wm/AbsAppSnapshotController<TTYPE;TCACHE;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "mHighResSnapshotScale="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wm/AbsAppSnapshotController;->mHighResSnapshotScale:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 501
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "mSnapshotEnabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/wm/AbsAppSnapshotController;->mSnapshotEnabled:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 502
    iget-object v0, p0, Lcom/android/server/wm/AbsAppSnapshotController;->mCache:Lcom/android/server/wm/SnapshotCache;

    invoke-virtual {v0, p1, p2}, Lcom/android/server/wm/SnapshotCache;->dump(Ljava/io/PrintWriter;Ljava/lang/String;)V

    .line 503
    return-void
.end method

.method protected abstract findAppTokenForSnapshot(Lcom/android/server/wm/WindowContainer;)Lcom/android/server/wm/ActivityRecord;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TTYPE;)",
            "Lcom/android/server/wm/ActivityRecord;"
        }
    .end annotation
.end method

.method protected abstract getLetterboxInsets(Lcom/android/server/wm/ActivityRecord;)Landroid/graphics/Rect;
.end method

.method getSnapshotMode(Lcom/android/server/wm/WindowContainer;)I
    .registers 6
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TTYPE;)I"
        }
    .end annotation

    .line 191
    .local p0, "this":Lcom/android/server/wm/AbsAppSnapshotController;, "Lcom/android/server/wm/AbsAppSnapshotController<TTYPE;TCACHE;>;"
    .local p1, "source":Lcom/android/server/wm/WindowContainer;, "TTYPE;"
    invoke-virtual {p1}, Lcom/android/server/wm/ConfigurationContainer;->getActivityType()I

    move-result v0

    .line 192
    .local v0, "type":I
    const/4 v1, 0x3

    const/4 v2, 0x2

    if-eq v0, v1, :cond_b

    const/4 v1, 0x5

    if-ne v0, v1, :cond_c

    :cond_b
    goto :goto_1f

    .line 195
    :cond_c
    const/4 v1, 0x0

    if-ne v0, v2, :cond_10

    .line 196
    return v1

    .line 198
    :cond_10
    invoke-virtual {p0, p1}, Lcom/android/server/wm/AbsAppSnapshotController;->getTopActivity(Lcom/android/server/wm/WindowContainer;)Lcom/android/server/wm/ActivityRecord;

    move-result-object v2

    .line 199
    .local v2, "topChild":Lcom/android/server/wm/ActivityRecord;
    if-eqz v2, :cond_1e

    invoke-virtual {v2}, Lcom/android/server/wm/ActivityRecord;->shouldUseAppThemeSnapshot()Z

    move-result v3

    if-eqz v3, :cond_1e

    .line 200
    const/4 v1, 0x1

    return v1

    .line 202
    :cond_1e
    return v1

    .line 193
    .end local v2    # "topChild":Lcom/android/server/wm/ActivityRecord;
    :goto_1f
    return v2
.end method

.method abstract getTaskDescription(Lcom/android/server/wm/WindowContainer;)Landroid/app/ActivityManager$TaskDescription;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TTYPE;)",
            "Landroid/app/ActivityManager$TaskDescription;"
        }
    .end annotation
.end method

.method abstract getTopActivity(Lcom/android/server/wm/WindowContainer;)Lcom/android/server/wm/ActivityRecord;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TTYPE;)",
            "Lcom/android/server/wm/ActivityRecord;"
        }
    .end annotation
.end method

.method abstract getTopFullscreenWindow(Lcom/android/server/wm/WindowContainer;)Lcom/android/server/wm/WindowState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TTYPE;)",
            "Lcom/android/server/wm/WindowState;"
        }
    .end annotation
.end method

.method protected initSnapshotScale()F
    .registers 4

    .line 119
    .local p0, "this":Lcom/android/server/wm/AbsAppSnapshotController;, "Lcom/android/server/wm/AbsAppSnapshotController<TTYPE;TCACHE;>;"
    iget-object v0, p0, Lcom/android/server/wm/AbsAppSnapshotController;->mService:Lcom/android/server/wm/WindowManagerService;

    iget-object v0, v0, Lcom/android/server/wm/WindowManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x10500d5

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getFloat(I)F

    move-result v0

    .line 121
    .local v0, "config":F
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const v2, 0x3dcccccd    # 0.1f

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    return v1
.end method

.method protected initialize(Lcom/android/server/wm/SnapshotCache;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TCACHE;)V"
        }
    .end annotation

    .line 128
    .local p0, "this":Lcom/android/server/wm/AbsAppSnapshotController;, "Lcom/android/server/wm/AbsAppSnapshotController<TTYPE;TCACHE;>;"
    .local p1, "cache":Lcom/android/server/wm/SnapshotCache;, "TCACHE;"
    iput-object p1, p0, Lcom/android/server/wm/AbsAppSnapshotController;->mCache:Lcom/android/server/wm/SnapshotCache;

    .line 129
    return-void
.end method

.method isAnimatingByRecents(Lcom/android/server/wm/Task;)Z
    .registers 3
    .param p1, "task"    # Lcom/android/server/wm/Task;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 496
    .local p0, "this":Lcom/android/server/wm/AbsAppSnapshotController;, "Lcom/android/server/wm/AbsAppSnapshotController<TTYPE;TCACHE;>;"
    invoke-virtual {p1}, Lcom/android/server/wm/Task;->isAnimatingByRecents()Z

    move-result v0

    return v0
.end method

.method onAppDied(Lcom/android/server/wm/ActivityRecord;)V
    .registers 3
    .param p1, "activity"    # Lcom/android/server/wm/ActivityRecord;

    .line 492
    .local p0, "this":Lcom/android/server/wm/AbsAppSnapshotController;, "Lcom/android/server/wm/AbsAppSnapshotController<TTYPE;TCACHE;>;"
    iget-object v0, p0, Lcom/android/server/wm/AbsAppSnapshotController;->mCache:Lcom/android/server/wm/SnapshotCache;

    invoke-virtual {v0, p1}, Lcom/android/server/wm/SnapshotCache;->onAppDied(Lcom/android/server/wm/ActivityRecord;)V

    .line 493
    return-void
.end method

.method onAppRemoved(Lcom/android/server/wm/ActivityRecord;)V
    .registers 3
    .param p1, "activity"    # Lcom/android/server/wm/ActivityRecord;

    .line 485
    .local p0, "this":Lcom/android/server/wm/AbsAppSnapshotController;, "Lcom/android/server/wm/AbsAppSnapshotController<TTYPE;TCACHE;>;"
    iget-object v0, p0, Lcom/android/server/wm/AbsAppSnapshotController;->mCache:Lcom/android/server/wm/SnapshotCache;

    invoke-virtual {v0, p1}, Lcom/android/server/wm/SnapshotCache;->onAppRemoved(Lcom/android/server/wm/ActivityRecord;)V

    .line 486
    return-void
.end method

.method prepareTaskSnapshot(Lcom/android/server/wm/WindowContainer;Landroid/window/TaskSnapshot$Builder;)Landroid/graphics/Rect;
    .registers 22
    .param p2, "builder"    # Landroid/window/TaskSnapshot$Builder;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TTYPE;",
            "Landroid/window/TaskSnapshot$Builder;",
            ")",
            "Landroid/graphics/Rect;"
        }
    .end annotation

    .line 305
    .local p0, "this":Lcom/android/server/wm/AbsAppSnapshotController;, "Lcom/android/server/wm/AbsAppSnapshotController<TTYPE;TCACHE;>;"
    .local p1, "source":Lcom/android/server/wm/WindowContainer;, "TTYPE;"
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    invoke-virtual/range {p0 .. p1}, Lcom/android/server/wm/AbsAppSnapshotController;->checkIfReadyToSnapshot(Lcom/android/server/wm/WindowContainer;)Landroid/util/Pair;

    move-result-object v2

    .line 306
    .local v2, "result":Landroid/util/Pair;, "Landroid/util/Pair<Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/WindowState;>;"
    if-nez v2, :cond_c

    .line 307
    const/4 v3, 0x0

    return-object v3

    .line 309
    :cond_c
    iget-object v3, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Lcom/android/server/wm/ActivityRecord;

    .line 310
    .local v3, "activity":Lcom/android/server/wm/ActivityRecord;
    iget-object v4, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v4, Lcom/android/server/wm/WindowState;

    .line 311
    .local v4, "mainWindow":Lcom/android/server/wm/WindowState;
    invoke-virtual {v4}, Lcom/android/server/wm/WindowState;->getFrame()Landroid/graphics/Rect;

    move-result-object v5

    .line 312
    invoke-virtual {v4}, Lcom/android/server/wm/WindowState;->getInsetsStateWithVisibilityOverride()Landroid/view/InsetsState;

    move-result-object v6

    .line 311
    invoke-static {v5, v6}, Lcom/android/server/wm/AbsAppSnapshotController;->getSystemBarInsets(Landroid/graphics/Rect;Landroid/view/InsetsState;)Landroid/graphics/Rect;

    move-result-object v5

    .line 313
    .local v5, "contentInsets":Landroid/graphics/Rect;
    invoke-virtual {v0, v3}, Lcom/android/server/wm/AbsAppSnapshotController;->getLetterboxInsets(Lcom/android/server/wm/ActivityRecord;)Landroid/graphics/Rect;

    move-result-object v6

    .line 314
    .local v6, "letterboxInsets":Landroid/graphics/Rect;
    invoke-static {v5, v6}, Lcom/android/server/wm/utils/InsetUtils;->addInsets(Landroid/graphics/Rect;Landroid/graphics/Rect;)V

    .line 315
    const/4 v7, 0x1

    invoke-virtual {v1, v7}, Landroid/window/TaskSnapshot$Builder;->setIsRealSnapshot(Z)Landroid/window/TaskSnapshot$Builder;

    .line 316
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    invoke-virtual {v1, v8, v9}, Landroid/window/TaskSnapshot$Builder;->setId(J)Landroid/window/TaskSnapshot$Builder;

    .line 317
    invoke-virtual {v1, v5}, Landroid/window/TaskSnapshot$Builder;->setContentInsets(Landroid/graphics/Rect;)Landroid/window/TaskSnapshot$Builder;

    .line 318
    invoke-virtual {v1, v6}, Landroid/window/TaskSnapshot$Builder;->setLetterboxInsets(Landroid/graphics/Rect;)Landroid/window/TaskSnapshot$Builder;

    .line 319
    invoke-virtual {v4}, Lcom/android/server/wm/WindowState;->getAttrs()Landroid/view/WindowManager$LayoutParams;

    move-result-object v8

    iget v8, v8, Landroid/view/WindowManager$LayoutParams;->format:I

    const/4 v9, -0x1

    if-eq v8, v9, :cond_43

    move v8, v7

    goto :goto_44

    :cond_43
    const/4 v8, 0x0

    .line 320
    .local v8, "isWindowTranslucent":Z
    :goto_44
    invoke-virtual {v4}, Lcom/android/server/wm/WindowState;->hasWallpaper()Z

    move-result v9

    .line 321
    .local v9, "isShowWallpaper":Z
    invoke-virtual/range {p2 .. p2}, Landroid/window/TaskSnapshot$Builder;->getPixelFormat()I

    move-result v11

    .line 322
    .local v11, "pixelFormat":I
    if-nez v11, :cond_63

    .line 324
    nop

    .line 323
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/wm/AbsAppSnapshotController;->use16BitFormat()Z

    move-result v12

    if-eqz v12, :cond_61

    invoke-virtual {v3}, Lcom/android/server/wm/ActivityRecord;->fillsParent()Z

    move-result v12

    if-eqz v12, :cond_61

    if-eqz v8, :cond_5f

    if-nez v9, :cond_61

    .line 325
    :cond_5f
    const/4 v12, 0x4

    goto :goto_62

    .line 326
    :cond_61
    move v12, v7

    :goto_62
    move v11, v12

    .line 328
    :cond_63
    invoke-static {v11}, Landroid/graphics/PixelFormat;->formatHasAlpha(I)Z

    move-result v12

    if-eqz v12, :cond_73

    .line 329
    invoke-virtual {v3}, Lcom/android/server/wm/ActivityRecord;->fillsParent()Z

    move-result v12

    if-eqz v12, :cond_71

    if-eqz v8, :cond_73

    :cond_71
    move v12, v7

    goto :goto_74

    :cond_73
    const/4 v12, 0x0

    :goto_74
    nop

    .line 330
    .local v12, "isTranslucent":Z
    iget-object v13, v3, Lcom/android/server/wm/ActivityRecord;->mActivityComponent:Landroid/content/ComponentName;

    invoke-virtual {v1, v13}, Landroid/window/TaskSnapshot$Builder;->setTopActivityComponent(Landroid/content/ComponentName;)Landroid/window/TaskSnapshot$Builder;

    .line 331
    invoke-virtual {v1, v11}, Landroid/window/TaskSnapshot$Builder;->setPixelFormat(I)Landroid/window/TaskSnapshot$Builder;

    .line 332
    invoke-virtual {v1, v12}, Landroid/window/TaskSnapshot$Builder;->setIsTranslucent(Z)Landroid/window/TaskSnapshot$Builder;

    .line 333
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/wm/ConfigurationContainer;->getWindowingMode()I

    move-result v13

    invoke-virtual {v1, v13}, Landroid/window/TaskSnapshot$Builder;->setWindowingMode(I)Landroid/window/TaskSnapshot$Builder;

    .line 334
    invoke-direct/range {p0 .. p1}, Lcom/android/server/wm/AbsAppSnapshotController;->getAppearance(Lcom/android/server/wm/WindowContainer;)I

    move-result v13

    invoke-virtual {v1, v13}, Landroid/window/TaskSnapshot$Builder;->setAppearance(I)Landroid/window/TaskSnapshot$Builder;

    .line 336
    invoke-virtual {v3}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v13

    invoke-virtual {v13}, Lcom/android/server/wm/ConfigurationContainer;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v13

    .line 337
    .local v13, "taskConfig":Landroid/content/res/Configuration;
    iget-object v14, v13, Landroid/content/res/Configuration;->windowConfiguration:Landroid/app/WindowConfiguration;

    invoke-virtual {v14}, Landroid/app/WindowConfiguration;->getDisplayRotation()I

    move-result v14

    .line 338
    .local v14, "displayRotation":I
    new-instance v15, Landroid/graphics/Rect;

    invoke-direct {v15}, Landroid/graphics/Rect;-><init>()V

    .line 339
    .local v15, "outCrop":Landroid/graphics/Rect;
    new-instance v16, Landroid/graphics/Point;

    invoke-direct/range {v16 .. v16}, Landroid/graphics/Point;-><init>()V

    move-object/from16 v17, v16

    .line 340
    .local v17, "taskSize":Landroid/graphics/Point;
    iget-object v7, v0, Lcom/android/server/wm/AbsAppSnapshotController;->mCurrentChangeInfo:Lcom/android/server/wm/Transition$ChangeInfo;

    .line 341
    .local v7, "changeInfo":Lcom/android/server/wm/Transition$ChangeInfo;
    if-eqz v7, :cond_e3

    iget v10, v7, Lcom/android/server/wm/Transition$ChangeInfo;->mRotation:I

    if-eq v10, v14, :cond_e3

    .line 344
    iget-object v10, v7, Lcom/android/server/wm/Transition$ChangeInfo;->mAbsoluteBounds:Landroid/graphics/Rect;

    invoke-virtual {v15, v10}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 345
    iget-object v10, v7, Lcom/android/server/wm/Transition$ChangeInfo;->mAbsoluteBounds:Landroid/graphics/Rect;

    iget v10, v10, Landroid/graphics/Rect;->right:I

    iget-object v0, v7, Lcom/android/server/wm/Transition$ChangeInfo;->mAbsoluteBounds:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    move-object/from16 v18, v2

    move-object/from16 v2, v17

    .end local v17    # "taskSize":Landroid/graphics/Point;
    .local v2, "taskSize":Landroid/graphics/Point;
    .local v18, "result":Landroid/util/Pair;, "Landroid/util/Pair<Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/WindowState;>;"
    invoke-virtual {v2, v10, v0}, Landroid/graphics/Point;->set(II)V

    .line 346
    iget v0, v7, Lcom/android/server/wm/Transition$ChangeInfo;->mRotation:I

    invoke-virtual {v1, v0}, Landroid/window/TaskSnapshot$Builder;->setRotation(I)Landroid/window/TaskSnapshot$Builder;

    .line 347
    nop

    .line 348
    iget-object v0, v7, Lcom/android/server/wm/Transition$ChangeInfo;->mAbsoluteBounds:Landroid/graphics/Rect;

    .line 347
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    iget-object v10, v7, Lcom/android/server/wm/Transition$ChangeInfo;->mAbsoluteBounds:Landroid/graphics/Rect;

    .line 348
    invoke-virtual {v10}, Landroid/graphics/Rect;->width()I

    move-result v10

    if-lt v0, v10, :cond_da

    .line 349
    const/4 v0, 0x1

    goto :goto_db

    :cond_da
    const/4 v0, 0x2

    .line 347
    :goto_db
    invoke-virtual {v1, v0}, Landroid/window/TaskSnapshot$Builder;->setOrientation(I)Landroid/window/TaskSnapshot$Builder;

    move-object/from16 v16, v3

    move-object/from16 v17, v4

    goto :goto_111

    .line 341
    .end local v18    # "result":Landroid/util/Pair;, "Landroid/util/Pair<Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/WindowState;>;"
    .local v2, "result":Landroid/util/Pair;, "Landroid/util/Pair<Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/WindowState;>;"
    .restart local v17    # "taskSize":Landroid/graphics/Point;
    :cond_e3
    move-object/from16 v18, v2

    move-object/from16 v2, v17

    .line 351
    .end local v17    # "taskSize":Landroid/graphics/Point;
    .local v2, "taskSize":Landroid/graphics/Point;
    .restart local v18    # "result":Landroid/util/Pair;, "Landroid/util/Pair<Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/WindowState;>;"
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/wm/ConfigurationContainer;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    .line 352
    .local v0, "srcConfig":Landroid/content/res/Configuration;
    iget-object v10, v0, Landroid/content/res/Configuration;->windowConfiguration:Landroid/app/WindowConfiguration;

    invoke-virtual {v10}, Landroid/app/WindowConfiguration;->getBounds()Landroid/graphics/Rect;

    move-result-object v10

    invoke-virtual {v15, v10}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 353
    iget-object v10, v13, Landroid/content/res/Configuration;->windowConfiguration:Landroid/app/WindowConfiguration;

    invoke-virtual {v10}, Landroid/app/WindowConfiguration;->getBounds()Landroid/graphics/Rect;

    move-result-object v10

    .line 354
    .local v10, "taskBounds":Landroid/graphics/Rect;
    move-object/from16 v16, v3

    .end local v3    # "activity":Lcom/android/server/wm/ActivityRecord;
    .local v16, "activity":Lcom/android/server/wm/ActivityRecord;
    invoke-virtual {v10}, Landroid/graphics/Rect;->width()I

    move-result v3

    move-object/from16 v17, v4

    .end local v4    # "mainWindow":Lcom/android/server/wm/WindowState;
    .local v17, "mainWindow":Lcom/android/server/wm/WindowState;
    invoke-virtual {v10}, Landroid/graphics/Rect;->height()I

    move-result v4

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Point;->set(II)V

    .line 355
    invoke-virtual {v1, v14}, Landroid/window/TaskSnapshot$Builder;->setRotation(I)Landroid/window/TaskSnapshot$Builder;

    .line 356
    iget v3, v0, Landroid/content/res/Configuration;->orientation:I

    invoke-virtual {v1, v3}, Landroid/window/TaskSnapshot$Builder;->setOrientation(I)Landroid/window/TaskSnapshot$Builder;

    .line 358
    .end local v0    # "srcConfig":Landroid/content/res/Configuration;
    .end local v10    # "taskBounds":Landroid/graphics/Rect;
    :goto_111
    const/4 v0, 0x0

    invoke-virtual {v15, v0, v0}, Landroid/graphics/Rect;->offsetTo(II)V

    .line 359
    invoke-virtual {v1, v2}, Landroid/window/TaskSnapshot$Builder;->setTaskSize(Landroid/graphics/Point;)Landroid/window/TaskSnapshot$Builder;

    .line 360
    return-object v15
.end method

.method final recordSnapshotInner(Lcom/android/server/wm/WindowContainer;)Landroid/window/TaskSnapshot;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TTYPE;)",
            "Landroid/window/TaskSnapshot;"
        }
    .end annotation

    .line 178
    .local p0, "this":Lcom/android/server/wm/AbsAppSnapshotController;, "Lcom/android/server/wm/AbsAppSnapshotController<TTYPE;TCACHE;>;"
    .local p1, "source":Lcom/android/server/wm/WindowContainer;, "TTYPE;"
    invoke-virtual {p0}, Lcom/android/server/wm/AbsAppSnapshotController;->shouldDisableSnapshots()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    .line 179
    return-object v1

    .line 181
    :cond_8
    invoke-virtual {p0, p1}, Lcom/android/server/wm/AbsAppSnapshotController;->captureSnapshot(Lcom/android/server/wm/WindowContainer;)Landroid/window/TaskSnapshot;

    move-result-object v0

    .line 182
    .local v0, "snapshot":Landroid/window/TaskSnapshot;
    if-nez v0, :cond_f

    .line 183
    return-object v1

    .line 185
    :cond_f
    iget-object v1, p0, Lcom/android/server/wm/AbsAppSnapshotController;->mCache:Lcom/android/server/wm/SnapshotCache;

    invoke-virtual {v1, p1, v0}, Lcom/android/server/wm/SnapshotCache;->putSnapshot(Lcom/android/server/wm/WindowContainer;Landroid/window/TaskSnapshot;)V

    .line 186
    return-object v0
.end method

.method setSnapshotEnabled(Z)V
    .registers 2
    .param p1, "enabled"    # Z

    .line 132
    .local p0, "this":Lcom/android/server/wm/AbsAppSnapshotController;, "Lcom/android/server/wm/AbsAppSnapshotController<TTYPE;TCACHE;>;"
    iput-boolean p1, p0, Lcom/android/server/wm/AbsAppSnapshotController;->mSnapshotEnabled:Z

    .line 133
    return-void
.end method

.method shouldDisableSnapshots()Z
    .registers 2

    .line 136
    .local p0, "this":Lcom/android/server/wm/AbsAppSnapshotController;, "Lcom/android/server/wm/AbsAppSnapshotController<TTYPE;TCACHE;>;"
    iget-boolean v0, p0, Lcom/android/server/wm/AbsAppSnapshotController;->mIsRunningOnTv:Z

    if-nez v0, :cond_c

    iget-boolean v0, p0, Lcom/android/server/wm/AbsAppSnapshotController;->mIsRunningOnIoT:Z

    if-nez v0, :cond_c

    iget-boolean v0, p0, Lcom/android/server/wm/AbsAppSnapshotController;->mSnapshotEnabled:Z

    if-nez v0, :cond_d

    :cond_c
    goto :goto_f

    :cond_d
    const/4 v0, 0x0

    goto :goto_10

    :goto_f
    const/4 v0, 0x1

    :goto_10
    return v0
.end method

.method snapshot(Lcom/android/server/wm/WindowContainer;)Landroid/window/TaskSnapshot;
    .registers 3
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TTYPE;)",
            "Landroid/window/TaskSnapshot;"
        }
    .end annotation

    .line 207
    .local p0, "this":Lcom/android/server/wm/AbsAppSnapshotController;, "Lcom/android/server/wm/AbsAppSnapshotController<TTYPE;TCACHE;>;"
    .local p1, "source":Lcom/android/server/wm/WindowContainer;, "TTYPE;"
    iget v0, p0, Lcom/android/server/wm/AbsAppSnapshotController;->mHighResSnapshotScale:F

    invoke-virtual {p0, p1, v0}, Lcom/android/server/wm/AbsAppSnapshotController;->snapshot(Lcom/android/server/wm/WindowContainer;F)Landroid/window/TaskSnapshot;

    move-result-object v0

    return-object v0
.end method

.method snapshot(Lcom/android/server/wm/WindowContainer;F)Landroid/window/TaskSnapshot;
    .registers 9
    .param p2, "scale"    # F
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TTYPE;F)",
            "Landroid/window/TaskSnapshot;"
        }
    .end annotation

    .line 212
    .local p0, "this":Lcom/android/server/wm/AbsAppSnapshotController;, "Lcom/android/server/wm/AbsAppSnapshotController<TTYPE;TCACHE;>;"
    .local p1, "source":Lcom/android/server/wm/WindowContainer;, "TTYPE;"
    new-instance v0, Landroid/window/TaskSnapshot$Builder;

    invoke-direct {v0}, Landroid/window/TaskSnapshot$Builder;-><init>()V

    .line 213
    .local v0, "builder":Landroid/window/TaskSnapshot$Builder;
    invoke-virtual {p0, p1, v0}, Lcom/android/server/wm/AbsAppSnapshotController;->prepareTaskSnapshot(Lcom/android/server/wm/WindowContainer;Landroid/window/TaskSnapshot$Builder;)Landroid/graphics/Rect;

    move-result-object v1

    .line 214
    .local v1, "crop":Landroid/graphics/Rect;
    const/4 v2, 0x0

    if-nez v1, :cond_d

    .line 216
    return-object v2

    .line 218
    :cond_d
    const-string v3, "createSnapshot"

    const-wide/16 v4, 0x20

    invoke-static {v4, v5, v3}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 219
    invoke-virtual {p0, p1, p2, v1, v0}, Lcom/android/server/wm/AbsAppSnapshotController;->createSnapshot(Lcom/android/server/wm/WindowContainer;FLandroid/graphics/Rect;Landroid/window/TaskSnapshot$Builder;)Landroid/window/ScreenCapture$ScreenshotHardwareBuffer;

    move-result-object v3

    .line 221
    .local v3, "screenshotBuffer":Landroid/window/ScreenCapture$ScreenshotHardwareBuffer;
    invoke-static {v4, v5}, Landroid/os/Trace;->traceEnd(J)V

    .line 222
    if-nez v3, :cond_1e

    .line 224
    return-object v2

    .line 226
    :cond_1e
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v4

    invoke-virtual {v0, v4, v5}, Landroid/window/TaskSnapshot$Builder;->setCaptureTime(J)Landroid/window/TaskSnapshot$Builder;

    .line 227
    invoke-virtual {v3}, Landroid/window/ScreenCapture$ScreenshotHardwareBuffer;->getHardwareBuffer()Landroid/hardware/HardwareBuffer;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/window/TaskSnapshot$Builder;->setSnapshot(Landroid/hardware/HardwareBuffer;)Landroid/window/TaskSnapshot$Builder;

    .line 228
    invoke-virtual {v3}, Landroid/window/ScreenCapture$ScreenshotHardwareBuffer;->getColorSpace()Landroid/graphics/ColorSpace;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/window/TaskSnapshot$Builder;->setColorSpace(Landroid/graphics/ColorSpace;)Landroid/window/TaskSnapshot$Builder;

    .line 229
    invoke-virtual {v0}, Landroid/window/TaskSnapshot$Builder;->build()Landroid/window/TaskSnapshot;

    move-result-object v2

    .line 230
    .local v2, "snapshot":Landroid/window/TaskSnapshot;
    invoke-static {v2}, Lcom/android/server/wm/AbsAppSnapshotController;->validateSnapshot(Landroid/window/TaskSnapshot;)Landroid/window/TaskSnapshot;

    move-result-object v4

    return-object v4
.end method

.method protected abstract use16BitFormat()Z
.end method
