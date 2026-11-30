.class public Lcom/mediatek/view/impl/ViewDebugManagerImpl;
.super Lcom/mediatek/view/ViewDebugManager;
.source "ViewDebugManagerImpl.java"


# static fields
.field private static final blacklist DATE_FORMAT_STRING:Ljava/lang/String; = "yyyyMMdd_hhmmss"

.field private static final blacklist DBG_APP_DRAWING_MODE:I

.field private static final blacklist DBG_APP_DRAWING_MODE_FORCE_HWLAYER:I = 0x4

.field private static final blacklist DBG_APP_DRAWING_MODE_FORCE_HWUI:I = 0x1

.field private static final blacklist DBG_APP_DRAWING_MODE_FORCE_SW:I = 0x2

.field private static final blacklist DBG_APP_DRAWING_MODE_FORCE_SWLAYER:I = 0x8

.field private static final blacklist DBG_APP_DRAWING_MODE_NOT_SET:I = 0x0

.field static final blacklist DBG_APP_FAST_LAUNCH_ENHANCE:Z

.field static final blacklist DBG_APP_LAUNCH_ENHANCE:Z = true

.field private static final blacklist DBG_TRANSP:Z

.field private static final blacklist DEBUG_CHOREOGRAPHER_FRAMES_FLAG:I = 0x20000000

.field private static final blacklist DEBUG_CHOREOGRAPHER_JANK_FLAG:I = 0x10000000

.field private static final blacklist DEBUG_CONFIGURATION_FLAG:I = 0x100

.field private static final blacklist DEBUG_DEFAULT_FLAG:I = 0x200

.field private static final blacklist DEBUG_DIALOG_FLAG:I = 0x8

.field private static final blacklist DEBUG_DRAW_FLAG:I = 0x2

.field private static final blacklist DEBUG_ENABLE_ALL_FLAG:I = 0x1

.field private static final blacklist DEBUG_FOCUS_FLAG:I = 0x1000000

.field private static final blacklist DEBUG_FPS_FLAG:I = 0x400

.field private static final blacklist DEBUG_HWUI_FLAG:I = 0x800

.field private static final blacklist DEBUG_IME_ANR_FLAG:I = 0x8000

.field private static final blacklist DEBUG_IMF_FLAG:I = 0x80

.field private static final blacklist DEBUG_INPUT_FLAG:I = 0x1000

.field private static final blacklist DEBUG_INPUT_RESIZE_FLAG:I = 0x10

.field private static final blacklist DEBUG_INPUT_STAGES_FLAG:I = 0x400000

.field private static final blacklist DEBUG_INVALIDATE_FLAG:I = 0x40000

.field private static final blacklist DEBUG_KEEP_SCREEN_ON_FLAG:I = 0x800000

.field private static final blacklist DEBUG_KEY_FLAG:I = 0x2000

.field private static final blacklist DEBUG_LAYOUT_FLAG:I = 0x4

.field private static final blacklist DEBUG_LIFECYCLE_FLAG:I = 0x10000

.field private static final blacklist DEBUG_MET_TRACE_FLAG:I = 0x40000000

.field private static final blacklist DEBUG_MOTION_FLAG:I = 0x4000

.field private static final blacklist DEBUG_ORIENTATION_FLAG:I = 0x20

.field private static final blacklist DEBUG_REQUESTLAYOUT_FLAG:I = 0x20000

.field private static final blacklist DEBUG_SCHEDULETRAVERSALS_FLAG:I = 0x80000

.field private static final blacklist DEBUG_SYSTRACE_DRAW_FLAG:I = 0x2000000

.field private static final blacklist DEBUG_SYSTRACE_LAYOUT_FLAG:I = 0x8000000

.field private static final blacklist DEBUG_SYSTRACE_MEASURE_FLAG:I = 0x4000000

.field private static final blacklist DEBUG_TOUCHMODE_FLAG:I = 0x100000

.field private static final blacklist DEBUG_TOUCH_FLAG:I = 0x200000

.field private static final blacklist DEBUG_TRACKBALL_FLAG:I = 0x40

.field private static final blacklist DUMP_IMAGE_FORMAT:Ljava/lang/String; = ".png"

.field private static final blacklist DUMP_IMAGE_PTAH:Ljava/lang/String; = "/data/dump/"

.field public static final blacklist INPUT_TIMEOUT:I = 0x1770

.field private static final blacklist LOG_DISABLED:I = 0x0

.field private static final blacklist LOG_ENABLED:I = 0x1

.field private static final blacklist LOG_PROPERTY_NAME:Ljava/lang/String; = "mtk_d.viewroot.enable"

.field private static final blacklist USE_RENDER_THREAD:Z = false

.field private static final blacklist VIEWROOT_LOG_TAG:Ljava/lang/String; = "ViewRoot"

.field private static final blacklist VIEW_LOG_TAG:Ljava/lang/String; = "View"

.field private static blacklist sIdent:J


# instance fields
.field private blacklist mCurrentKeyEvent:Landroid/view/KeyEvent;

.field private blacklist mCurrentMotion:Landroid/view/MotionEvent;

.field private blacklist mIdent:J

.field private blacklist mInputStageRecored:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Object;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mKeyEventStartTime:J

.field private blacklist mKeyEventStatus:Ljava/lang/String;

.field private blacklist mMotionEventStartTime:J

.field private blacklist mMotionEventStatus:Ljava/lang/String;

.field private blacklist mPreviousKeyEvent:Landroid/view/KeyEvent;

.field private blacklist mPreviousKeyEventFinishTime:J

.field private blacklist mPreviousMotion:Landroid/view/MotionEvent;

.field private blacklist mPreviousMotionEventFinishTime:J


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 3

    .line 92
    nop

    .line 93
    const-string v0, "mtk_ro.mtk_dbg_app_drawing_mode"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->DBG_APP_DRAWING_MODE:I

    .line 102
    const-string v0, "mtk_d.view.transparentRegion"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->DBG_TRANSP:Z

    .line 109
    const-string v0, "mtk_ro.mtk_perf_fast_start_win"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v2, 0x1

    if-ne v2, v0, :cond_1c

    move v1, v2

    :cond_1c
    sput-boolean v1, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->DBG_APP_FAST_LAUNCH_ENHANCE:Z

    .line 115
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->sIdent:J

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 2

    .line 54
    invoke-direct {p0}, Lcom/mediatek/view/ViewDebugManager;-><init>()V

    .line 123
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->mInputStageRecored:Ljava/util/concurrent/ConcurrentHashMap;

    .line 606
    const-string v0, "0: Finish handle input event"

    iput-object v0, p0, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->mKeyEventStatus:Ljava/lang/String;

    .line 607
    iput-object v0, p0, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->mMotionEventStatus:Ljava/lang/String;

    return-void
.end method

.method private static blacklist checkAppLaunchTimeProperty()Z
    .registers 3

    .line 449
    const-string v0, "persist.applaunchtime.enable"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v2, 0x1

    if-ne v2, v0, :cond_b

    move v1, v2

    :cond_b
    return v1
.end method

.method static blacklist checkViewRootImplLogProperty()V
    .registers 8

    .line 370
    const-string v0, "ViewRoot"

    const-string v1, "mtk_d.viewroot.enable"

    invoke-static {v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 371
    .local v1, "propString":Ljava/lang/String;
    const/4 v2, 0x1

    sput-boolean v2, Lcom/mediatek/view/ViewDebugManager;->DEBUG_USER:Z

    .line 372
    sget-boolean v3, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->DBG_TRANSP:Z

    sput-boolean v3, Lcom/mediatek/view/ViewDebugManager;->DBG_TRANSP:Z

    .line 373
    if-eqz v1, :cond_1da

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_1da

    .line 374
    const/4 v3, 0x0

    .line 376
    .local v3, "logFilter":I
    const/16 v4, 0x10

    :try_start_1a
    invoke-static {v1, v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v5
    :try_end_1e
    .catch Ljava/lang/NumberFormatException; {:try_start_1a .. :try_end_1e} :catch_20

    move v3, v5

    .line 379
    goto :goto_37

    .line 377
    :catch_20
    move-exception v5

    .line 378
    .local v5, "e":Ljava/lang/NumberFormatException;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Invalid format of propery string: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 381
    .end local v5    # "e":Ljava/lang/NumberFormatException;
    :goto_37
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "checkViewRootImplLogProperty: propString = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ",logFilter = #"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 382
    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 381
    invoke-static {v0, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 383
    and-int/lit8 v0, v3, 0x1

    const/4 v5, 0x0

    if-ne v0, v2, :cond_62

    move v0, v2

    goto :goto_63

    :cond_62
    move v0, v5

    :goto_63
    sput-boolean v0, Lcom/mediatek/view/ViewDebugManager;->LOCAL_LOGV:Z

    sput-boolean v0, Landroid/view/ViewRootImpl;->LOCAL_LOGV:Z

    .line 385
    and-int/lit8 v0, v3, 0x2

    const/4 v6, 0x2

    if-ne v0, v6, :cond_6e

    move v0, v2

    goto :goto_6f

    :cond_6e
    move v0, v5

    :goto_6f
    sput-boolean v0, Lcom/mediatek/view/ViewDebugManager;->DEBUG_DRAW:Z

    sput-boolean v0, Landroid/view/ViewRootImpl;->DEBUG_DRAW:Z

    .line 387
    and-int/lit8 v0, v3, 0x4

    const/4 v6, 0x4

    if-ne v0, v6, :cond_7a

    move v0, v2

    goto :goto_7b

    :cond_7a
    move v0, v5

    :goto_7b
    sput-boolean v0, Lcom/mediatek/view/ViewDebugManager;->DEBUG_LAYOUT:Z

    sput-boolean v0, Landroid/view/ViewRootImpl;->DEBUG_LAYOUT:Z

    .line 389
    and-int/lit8 v0, v3, 0x8

    const/16 v6, 0x8

    if-ne v0, v6, :cond_87

    move v0, v2

    goto :goto_88

    :cond_87
    move v0, v5

    :goto_88
    sput-boolean v0, Lcom/mediatek/view/ViewDebugManager;->DEBUG_DIALOG:Z

    sput-boolean v0, Landroid/view/ViewRootImpl;->DEBUG_DIALOG:Z

    .line 391
    and-int/lit8 v0, v3, 0x10

    if-ne v0, v4, :cond_92

    move v0, v2

    goto :goto_93

    :cond_92
    move v0, v5

    :goto_93
    sput-boolean v0, Lcom/mediatek/view/ViewDebugManager;->DEBUG_INPUT_RESIZE:Z

    sput-boolean v0, Landroid/view/ViewRootImpl;->DEBUG_INPUT_RESIZE:Z

    .line 393
    and-int/lit8 v0, v3, 0x20

    const/16 v4, 0x20

    if-ne v0, v4, :cond_9f

    move v0, v2

    goto :goto_a0

    :cond_9f
    move v0, v5

    :goto_a0
    sput-boolean v0, Lcom/mediatek/view/ViewDebugManager;->DEBUG_ORIENTATION:Z

    sput-boolean v0, Landroid/view/ViewRootImpl;->DEBUG_ORIENTATION:Z

    .line 395
    and-int/lit8 v0, v3, 0x40

    const/16 v4, 0x40

    if-ne v0, v4, :cond_ac

    move v0, v2

    goto :goto_ad

    :cond_ac
    move v0, v5

    :goto_ad
    sput-boolean v0, Lcom/mediatek/view/ViewDebugManager;->DEBUG_TRACKBALL:Z

    sput-boolean v0, Landroid/view/ViewRootImpl;->DEBUG_TRACKBALL:Z

    .line 397
    and-int/lit16 v0, v3, 0x80

    const/16 v4, 0x80

    if-ne v0, v4, :cond_b9

    move v0, v2

    goto :goto_ba

    :cond_b9
    move v0, v5

    :goto_ba
    sput-boolean v0, Lcom/mediatek/view/ViewDebugManager;->DEBUG_IMF:Z

    sput-boolean v0, Landroid/view/ViewRootImpl;->DEBUG_IMF:Z

    .line 399
    and-int/lit16 v0, v3, 0x100

    const/16 v4, 0x100

    if-ne v0, v4, :cond_c6

    move v0, v2

    goto :goto_c7

    :cond_c6
    move v0, v5

    :goto_c7
    sput-boolean v0, Lcom/mediatek/view/ViewDebugManager;->DEBUG_CONFIGURATION:Z

    sput-boolean v0, Landroid/view/ViewRootImpl;->DEBUG_CONFIGURATION:Z

    .line 401
    and-int/lit16 v0, v3, 0x200

    const/16 v4, 0x200

    if-ne v0, v4, :cond_d3

    move v0, v2

    goto :goto_d4

    :cond_d3
    move v0, v5

    :goto_d4
    sput-boolean v0, Lcom/mediatek/view/ViewDebugManager;->DBG:Z

    sput-boolean v0, Landroid/view/ViewRootImpl;->DBG:Z

    .line 403
    and-int/lit16 v0, v3, 0x400

    const/16 v4, 0x400

    if-ne v0, v4, :cond_e0

    move v0, v2

    goto :goto_e1

    :cond_e0
    move v0, v5

    :goto_e1
    sput-boolean v0, Lcom/mediatek/view/ViewDebugManager;->DEBUG_FPS:Z

    sput-boolean v0, Landroid/view/ViewRootImpl;->DEBUG_FPS:Z

    .line 405
    const/high16 v0, 0x400000

    and-int v4, v3, v0

    if-ne v4, v0, :cond_ed

    move v0, v2

    goto :goto_ee

    :cond_ed
    move v0, v5

    :goto_ee
    sput-boolean v0, Lcom/mediatek/view/ViewDebugManager;->DEBUG_INPUT_STAGES:Z

    sput-boolean v0, Landroid/view/ViewRootImpl;->DEBUG_INPUT_STAGES:Z

    .line 407
    const/high16 v0, 0x800000

    and-int v4, v3, v0

    if-ne v4, v0, :cond_fa

    move v0, v2

    goto :goto_fb

    :cond_fa
    move v0, v5

    :goto_fb
    sput-boolean v0, Lcom/mediatek/view/ViewDebugManager;->DEBUG_KEEP_SCREEN_ON:Z

    sput-boolean v0, Landroid/view/ViewRootImpl;->DEBUG_KEEP_SCREEN_ON:Z

    .line 409
    and-int/lit16 v0, v3, 0x800

    const/16 v4, 0x800

    if-ne v0, v4, :cond_107

    move v0, v2

    goto :goto_108

    :cond_107
    move v0, v5

    :goto_108
    sput-boolean v0, Lcom/mediatek/view/ViewDebugManager;->DEBUG_HWUI:Z

    .line 410
    and-int/lit16 v0, v3, 0x1000

    const/16 v4, 0x1000

    if-ne v0, v4, :cond_112

    move v0, v2

    goto :goto_113

    :cond_112
    move v0, v5

    :goto_113
    sput-boolean v0, Lcom/mediatek/view/ViewDebugManager;->DEBUG_INPUT:Z

    .line 411
    sget-boolean v0, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->DEBUG_INPUT:Z

    if-nez v0, :cond_122

    and-int/lit16 v0, v3, 0x2000

    const/16 v4, 0x2000

    if-ne v0, v4, :cond_120

    goto :goto_122

    :cond_120
    move v0, v5

    goto :goto_123

    :cond_122
    :goto_122
    move v0, v2

    :goto_123
    sput-boolean v0, Lcom/mediatek/view/ViewDebugManager;->DEBUG_KEY:Z

    .line 413
    sget-boolean v0, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->DEBUG_INPUT:Z

    if-nez v0, :cond_132

    and-int/lit16 v0, v3, 0x4000

    const/16 v4, 0x4000

    if-ne v0, v4, :cond_130

    goto :goto_132

    :cond_130
    move v0, v5

    goto :goto_133

    :cond_132
    :goto_132
    move v0, v2

    :goto_133
    sput-boolean v0, Lcom/mediatek/view/ViewDebugManager;->DEBUG_MOTION:Z

    .line 415
    const v0, 0x8000

    and-int v4, v3, v0

    if-ne v4, v0, :cond_13e

    move v0, v2

    goto :goto_13f

    :cond_13e
    move v0, v5

    :goto_13f
    sput-boolean v0, Lcom/mediatek/view/ViewDebugManager;->DEBUG_IME_ANR:Z

    .line 417
    const/high16 v0, 0x10000

    and-int v4, v3, v0

    if-ne v4, v0, :cond_149

    move v0, v2

    goto :goto_14a

    :cond_149
    move v0, v5

    :goto_14a
    sput-boolean v0, Lcom/mediatek/view/ViewDebugManager;->DEBUG_LIFECYCLE:Z

    .line 419
    const/high16 v0, 0x20000

    and-int v4, v3, v0

    if-ne v4, v0, :cond_154

    move v0, v2

    goto :goto_155

    :cond_154
    move v0, v5

    :goto_155
    sput-boolean v0, Lcom/mediatek/view/ViewDebugManager;->DEBUG_REQUESTLAYOUT:Z

    .line 421
    const/high16 v0, 0x40000

    and-int/2addr v0, v3

    const/high16 v4, 0x40000

    if-ne v0, v4, :cond_160

    move v0, v2

    goto :goto_161

    :cond_160
    move v0, v5

    :goto_161
    sput-boolean v0, Lcom/mediatek/view/ViewDebugManager;->DEBUG_INVALIDATE:Z

    .line 423
    const/high16 v0, 0x80000

    and-int/2addr v0, v3

    const/high16 v4, 0x80000

    if-ne v0, v4, :cond_16c

    move v0, v2

    goto :goto_16d

    :cond_16c
    move v0, v5

    :goto_16d
    sput-boolean v0, Lcom/mediatek/view/ViewDebugManager;->DEBUG_SCHEDULETRAVERSALS:Z

    .line 425
    const/high16 v0, 0x100000

    and-int/2addr v0, v3

    const/high16 v4, 0x100000

    if-ne v0, v4, :cond_178

    move v0, v2

    goto :goto_179

    :cond_178
    move v0, v5

    :goto_179
    sput-boolean v0, Lcom/mediatek/view/ViewDebugManager;->DEBUG_TOUCHMODE:Z

    .line 427
    const/high16 v0, 0x200000

    and-int/2addr v0, v3

    const/high16 v4, 0x200000

    if-ne v0, v4, :cond_184

    move v0, v2

    goto :goto_185

    :cond_184
    move v0, v5

    :goto_185
    sput-boolean v0, Lcom/mediatek/view/ViewDebugManager;->DEBUG_TOUCH:Z

    .line 428
    const/high16 v0, 0x1000000

    and-int/2addr v0, v3

    const/high16 v4, 0x1000000

    if-ne v0, v4, :cond_190

    move v0, v2

    goto :goto_191

    :cond_190
    move v0, v5

    :goto_191
    sput-boolean v0, Lcom/mediatek/view/ViewDebugManager;->DEBUG_FOCUS:Z

    .line 429
    const/high16 v0, 0x4000000

    and-int/2addr v0, v3

    const/high16 v4, 0x4000000

    if-ne v0, v4, :cond_19c

    move v0, v2

    goto :goto_19d

    :cond_19c
    move v0, v5

    :goto_19d
    sput-boolean v0, Lcom/mediatek/view/ViewDebugManager;->DEBUG_SYSTRACE_MEASURE:Z

    .line 431
    const/high16 v0, 0x8000000

    and-int/2addr v0, v3

    const/high16 v4, 0x8000000

    if-ne v0, v4, :cond_1a8

    move v0, v2

    goto :goto_1a9

    :cond_1a8
    move v0, v5

    :goto_1a9
    sput-boolean v0, Lcom/mediatek/view/ViewDebugManager;->DEBUG_SYSTRACE_LAYOUT:Z

    .line 433
    const/high16 v0, 0x2000000

    and-int/2addr v0, v3

    const/high16 v4, 0x2000000

    if-ne v0, v4, :cond_1b4

    move v0, v2

    goto :goto_1b5

    :cond_1b4
    move v0, v5

    :goto_1b5
    sput-boolean v0, Lcom/mediatek/view/ViewDebugManager;->DEBUG_SYSTRACE_DRAW:Z

    .line 435
    const/high16 v0, 0x10000000

    and-int/2addr v0, v3

    const/high16 v4, 0x10000000

    if-ne v0, v4, :cond_1c0

    move v0, v2

    goto :goto_1c1

    :cond_1c0
    move v0, v5

    :goto_1c1
    sput-boolean v0, Lcom/mediatek/view/ViewDebugManager;->DEBUG_CHOREOGRAPHER_JANK:Z

    .line 437
    const/high16 v0, 0x20000000

    and-int/2addr v0, v3

    const/high16 v4, 0x20000000

    if-ne v0, v4, :cond_1cc

    move v0, v2

    goto :goto_1cd

    :cond_1cc
    move v0, v5

    :goto_1cd
    sput-boolean v0, Lcom/mediatek/view/ViewDebugManager;->DEBUG_CHOREOGRAPHER_FRAMES:Z

    .line 439
    const/high16 v0, 0x40000000    # 2.0f

    and-int/2addr v0, v3

    const/high16 v4, 0x40000000    # 2.0f

    if-ne v0, v4, :cond_1d7

    goto :goto_1d8

    :cond_1d7
    move v2, v5

    :goto_1d8
    sput-boolean v2, Lcom/mediatek/view/ViewDebugManager;->DEBUG_MET_TRACE:Z

    .line 442
    .end local v3    # "logFilter":I
    :cond_1da
    return-void
.end method

.method private blacklist getCurrentLevel(Landroid/view/View;)I
    .registers 5
    .param p1, "view"    # Landroid/view/View;

    .line 251
    const/4 v0, 0x0

    .line 252
    .local v0, "level":I
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    .line 253
    .local v1, "parent":Landroid/view/ViewParent;
    :goto_5
    if-eqz v1, :cond_15

    instance-of v2, v1, Landroid/view/View;

    if-eqz v2, :cond_15

    .line 254
    add-int/lit8 v0, v0, 0x1

    .line 255
    move-object v2, v1

    check-cast v2, Landroid/view/View;

    .line 256
    .local v2, "v":Landroid/view/View;
    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    .line 257
    .end local v2    # "v":Landroid/view/View;
    goto :goto_5

    .line 258
    :cond_15
    return v0
.end method

.method private blacklist getViewLayoutProperties(Landroid/view/View;)Ljava/lang/String;
    .registers 6
    .param p1, "v"    # Landroid/view/View;

    .line 237
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x80

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 238
    .local v0, "out":Ljava/lang/StringBuilder;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ", Padding = {"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Landroid/view/View;->getPaddingLeft()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Landroid/view/View;->getPaddingTop()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 239
    invoke-virtual {p1}, Landroid/view/View;->getPaddingRight()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Landroid/view/View;->getPaddingBottom()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "}"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 238
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 241
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    if-nez v1, :cond_59

    .line 242
    const-string v1, ", BAD! no layout params"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_77

    .line 244
    :cond_59
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    const-string v3, ""

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup$LayoutParams;->debug(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 247
    :goto_77
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private blacklist sizeToString(I)Ljava/lang/String;
    .registers 3
    .param p1, "size"    # I

    .line 262
    const/4 v0, -0x2

    if-ne p1, v0, :cond_6

    .line 263
    const-string v0, "wrap-content"

    return-object v0

    .line 265
    :cond_6
    const/4 v0, -0x1

    if-ne p1, v0, :cond_c

    .line 266
    const-string v0, "match-parent"

    return-object v0

    .line 268
    :cond_c
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method blacklist clearInputStageInfo()V
    .registers 2

    .line 498
    iget-object v0, p0, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->mInputStageRecored:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 499
    return-void
.end method

.method public blacklist debug(Ljava/lang/String;Landroid/view/ViewGroup$MarginLayoutParams;)Ljava/lang/String;
    .registers 5
    .param p1, "output"    # Ljava/lang/String;
    .param p2, "params"    # Landroid/view/ViewGroup$MarginLayoutParams;

    .line 272
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "ViewGroup.MarginLayoutParams={ width="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p2, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    invoke-direct {p0, v1}, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->sizeToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", height="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p2, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    .line 273
    invoke-direct {p0, v1}, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->sizeToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", leftMargin="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p2, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", rightMargin="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p2, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", topMargin="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p2, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", bottomMargin="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p2, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " }"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 272
    return-object v0
.end method

.method public blacklist debugEventHandled(Landroid/view/View;Landroid/view/InputEvent;Ljava/lang/String;)V
    .registers 6
    .param p1, "v"    # Landroid/view/View;
    .param p2, "event"    # Landroid/view/InputEvent;
    .param p3, "handler"    # Ljava/lang/String;

    .line 159
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Event handle in "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", event = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", handler = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "View"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 161
    return-void
.end method

.method public blacklist debugForceHWDraw(Z)Z
    .registers 4
    .param p1, "hwDraw"    # Z

    .line 126
    sget v0, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->DBG_APP_DRAWING_MODE:I

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_7

    .line 128
    return v1

    .line 129
    :cond_7
    sget v0, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->DBG_APP_DRAWING_MODE:I

    const/4 v1, 0x2

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_f

    .line 131
    const/4 v0, 0x0

    return v0

    .line 133
    :cond_f
    return p1
.end method

.method public blacklist debugForceHWLayer(I)I
    .registers 4
    .param p1, "hwLayer"    # I

    .line 138
    sget v0, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->DBG_APP_DRAWING_MODE:I

    const/4 v1, 0x4

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_8

    .line 140
    const/4 v0, 0x2

    return v0

    .line 141
    :cond_8
    sget v0, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->DBG_APP_DRAWING_MODE:I

    const/16 v1, 0x8

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_11

    .line 143
    const/4 v0, 0x1

    return v0

    .line 145
    :cond_11
    return p1
.end method

.method public blacklist debugInputDispatchState(Landroid/view/InputEvent;Ljava/lang/String;)V
    .registers 4
    .param p1, "event"    # Landroid/view/InputEvent;
    .param p2, "state"    # Ljava/lang/String;

    .line 577
    instance-of v0, p1, Landroid/view/KeyEvent;

    if-eqz v0, :cond_8

    .line 578
    invoke-virtual {p0, p2}, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->setKeyDispatchState(Ljava/lang/String;)V

    goto :goto_b

    .line 580
    :cond_8
    invoke-virtual {p0, p2}, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->setMotionDispatchState(Ljava/lang/String;)V

    .line 582
    :goto_b
    return-void
.end method

.method public blacklist debugInputEventFinished(Ljava/lang/String;ZLandroid/view/InputEvent;Landroid/view/ViewRootImpl;)V
    .registers 14
    .param p1, "logTag"    # Ljava/lang/String;
    .param p2, "handled"    # Z
    .param p3, "event"    # Landroid/view/InputEvent;
    .param p4, "root"    # Landroid/view/ViewRootImpl;

    .line 537
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 538
    .local v0, "currentTime":J
    instance-of v2, p3, Landroid/view/KeyEvent;

    const-string v3, "0: Finish handle input event"

    const/4 v4, 0x0

    if-eqz v2, :cond_20

    .line 539
    iget-object v2, p0, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->mCurrentKeyEvent:Landroid/view/KeyEvent;

    iput-object v2, p0, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->mPreviousKeyEvent:Landroid/view/KeyEvent;

    .line 540
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    iput-wide v5, p0, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->mPreviousKeyEventFinishTime:J

    .line 541
    iput-object v4, p0, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->mCurrentKeyEvent:Landroid/view/KeyEvent;

    .line 542
    iget-object v2, p0, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->mKeyEventStatus:Ljava/lang/String;

    .line 543
    .local v2, "stage":Ljava/lang/String;
    iput-object v3, p0, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->mKeyEventStatus:Ljava/lang/String;

    .line 544
    iget-wide v3, p0, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->mKeyEventStartTime:J

    sub-long v3, v0, v3

    .local v3, "inputElapseTime":J
    goto :goto_34

    .line 546
    .end local v2    # "stage":Ljava/lang/String;
    .end local v3    # "inputElapseTime":J
    :cond_20
    iget-object v2, p0, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->mCurrentMotion:Landroid/view/MotionEvent;

    iput-object v2, p0, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->mPreviousMotion:Landroid/view/MotionEvent;

    .line 547
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    iput-wide v5, p0, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->mPreviousMotionEventFinishTime:J

    .line 548
    iput-object v4, p0, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->mCurrentMotion:Landroid/view/MotionEvent;

    .line 549
    iget-object v2, p0, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->mMotionEventStatus:Ljava/lang/String;

    .line 550
    .restart local v2    # "stage":Ljava/lang/String;
    iput-object v3, p0, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->mMotionEventStatus:Ljava/lang/String;

    .line 551
    iget-wide v3, p0, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->mMotionEventStartTime:J

    sub-long v3, v0, v3

    .line 553
    .restart local v3    # "inputElapseTime":J
    :goto_34
    const-wide/16 v5, 0x1770

    cmp-long v5, v3, v5

    if-ltz v5, :cond_6f

    .line 554
    new-instance v5, Landroid/icu/text/SimpleDateFormat;

    const-string v6, "yyyy-MM-dd HH:mm:ss.SSS"

    invoke-direct {v5, v6}, Landroid/icu/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 555
    .local v5, "simpleDateFormat":Landroid/icu/text/SimpleDateFormat;
    new-instance v6, Ljava/util/Date;

    sub-long v7, v0, v3

    invoke-direct {v6, v7, v8}, Ljava/util/Date;-><init>(J)V

    .line 556
    .local v6, "enqueueTime":Ljava/util/Date;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "[ANR Warning]Input routeing takes more than 6000ms since "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 557
    invoke-virtual {v5, v6}, Landroid/icu/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ", this = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 556
    invoke-static {p1, v7}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 558
    invoke-virtual {p0, p1, v5}, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->dumpInputStageInfo(Ljava/lang/String;Landroid/icu/text/SimpleDateFormat;)V

    .line 560
    .end local v5    # "simpleDateFormat":Landroid/icu/text/SimpleDateFormat;
    .end local v6    # "enqueueTime":Ljava/util/Date;
    :cond_6f
    invoke-virtual {p0}, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->clearInputStageInfo()V

    .line 563
    sget-boolean v5, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->DEBUG_ENG:Z

    if-nez v5, :cond_82

    sget-boolean v5, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->DEBUG_INPUT:Z

    if-nez v5, :cond_82

    sget-boolean v5, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->DEBUG_KEY:Z

    if-nez v5, :cond_82

    sget-boolean v5, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->DEBUG_MOTION:Z

    if-eqz v5, :cond_104

    .line 564
    :cond_82
    instance-of v5, p3, Landroid/view/MotionEvent;

    const-string v6, ", stage = "

    const-string v7, "finishInputEvent: handled = "

    if-eqz v5, :cond_de

    .line 565
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, ",event action = "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    move-object v7, p3

    check-cast v7, Landroid/view/MotionEvent;

    .line 566
    invoke-virtual {v7}, Landroid/view/MotionEvent;->getAction()I

    move-result v7

    invoke-static {v7}, Landroid/view/MotionEvent;->actionToString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, ",x = "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    move-object v7, p3

    check-cast v7, Landroid/view/MotionEvent;

    .line 567
    invoke-virtual {v7}, Landroid/view/MotionEvent;->getX()F

    move-result v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, ",y = "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    move-object v7, p3

    check-cast v7, Landroid/view/MotionEvent;

    invoke-virtual {v7}, Landroid/view/MotionEvent;->getY()F

    move-result v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 565
    invoke-static {p1, v5}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_104

    .line 570
    :cond_de
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, ",event = "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {p1, v5}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 574
    :cond_104
    :goto_104
    return-void
.end method

.method public blacklist debugInputEventStart(Landroid/view/InputEvent;)V
    .registers 6
    .param p1, "event"    # Landroid/view/InputEvent;

    .line 519
    instance-of v0, p1, Landroid/view/KeyEvent;

    const-string v1, "1: Start event from input"

    if-eqz v0, :cond_14

    .line 520
    move-object v0, p1

    check-cast v0, Landroid/view/KeyEvent;

    iput-object v0, p0, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->mCurrentKeyEvent:Landroid/view/KeyEvent;

    .line 521
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->mKeyEventStartTime:J

    .line 522
    iput-object v1, p0, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->mKeyEventStatus:Ljava/lang/String;

    goto :goto_21

    .line 524
    :cond_14
    move-object v0, p1

    check-cast v0, Landroid/view/MotionEvent;

    iput-object v0, p0, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->mCurrentMotion:Landroid/view/MotionEvent;

    .line 525
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->mMotionEventStartTime:J

    .line 526
    iput-object v1, p0, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->mMotionEventStatus:Ljava/lang/String;

    .line 529
    :goto_21
    return-void
.end method

.method public blacklist debugInputStageDeliverd(Ljava/lang/Object;J)V
    .registers 6
    .param p1, "stage"    # Ljava/lang/Object;
    .param p2, "time"    # J

    .line 494
    iget-object v0, p0, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->mInputStageRecored:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 495
    return-void
.end method

.method public blacklist debugKeyDispatch(Landroid/view/View;Landroid/view/KeyEvent;)V
    .registers 7
    .param p1, "v"    # Landroid/view/View;
    .param p2, "event"    # Landroid/view/KeyEvent;

    .line 151
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    const-string v1, ", event = "

    const-string v2, "View"

    if-nez v0, :cond_29

    .line 152
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Key down dispatch to "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4e

    .line 153
    :cond_29
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    const/4 v3, 0x1

    if-ne v0, v3, :cond_4e

    .line 154
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Key up dispatch to "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 156
    :cond_4e
    :goto_4e
    return-void
.end method

.method public blacklist debugOnDrawDone(Landroid/view/View;J)V
    .registers 12
    .param p1, "v"    # Landroid/view/View;
    .param p2, "start"    # J

    .line 186
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 187
    .local v0, "nowTime":J
    sub-long v2, v0, p2

    sget v4, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->DBG_TIMEOUT_VALUE:I

    int-to-long v4, v4

    cmp-long v2, v2, v4

    const-string v3, " ms"

    const-string v4, "time ="

    const-string v5, "View"

    if-lez v2, :cond_37

    .line 188
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "[ANR Warning]onDraw time too long, this ="

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sub-long v6, v0, p2

    invoke-virtual {v2, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 191
    :cond_37
    sget-boolean v2, Lcom/mediatek/view/ViewDebugManager;->DEBUG_DRAW:Z

    if-eqz v2, :cond_5f

    .line 192
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "onDraw done, this ="

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sub-long v6, v0, p2

    invoke-virtual {v2, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 195
    :cond_5f
    return-void
.end method

.method public blacklist debugOnLayoutEnd(Landroid/view/View;J)V
    .registers 11
    .param p1, "v"    # Landroid/view/View;
    .param p2, "logTime"    # J

    .line 225
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 226
    .local v0, "nowTime":J
    sub-long v2, v0, p2

    sget v4, Lcom/mediatek/view/ViewDebugManager;->DBG_TIMEOUT_VALUE:I

    int-to-long v4, v4

    cmp-long v2, v2, v4

    const-string v3, " ms"

    const-string v4, "View"

    if-lez v2, :cond_37

    .line 227
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[ANR Warning]onLayout time too long, this ="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, "time ="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sub-long v5, v0, p2

    invoke-virtual {v2, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 230
    :cond_37
    sget-boolean v2, Lcom/mediatek/view/ViewDebugManager;->DEBUG_LAYOUT:Z

    if-eqz v2, :cond_61

    .line 231
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "view layout end, this ="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, ", time ="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sub-long v5, v0, p2

    invoke-virtual {v2, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 234
    :cond_61
    return-void
.end method

.method public blacklist debugOnMeasureEnd(Landroid/view/View;J)V
    .registers 11
    .param p1, "v"    # Landroid/view/View;
    .param p2, "logTime"    # J

    .line 212
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 213
    .local v0, "nowTime":J
    sub-long v2, v0, p2

    sget v4, Lcom/mediatek/view/ViewDebugManager;->DBG_TIMEOUT_VALUE:I

    int-to-long v4, v4

    cmp-long v2, v2, v4

    const-string v3, " ms"

    const-string v4, "View"

    if-lez v2, :cond_37

    .line 214
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[ANR Warning]onMeasure time too long, this ="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, "time ="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sub-long v5, v0, p2

    invoke-virtual {v2, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 217
    :cond_37
    sget-boolean v2, Lcom/mediatek/view/ViewDebugManager;->DEBUG_LAYOUT:Z

    if-eqz v2, :cond_7d

    .line 218
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "view onMeasure end (measure cache), this ="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, ", mMeasuredWidth = "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 219
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, ", mMeasuredHeight = "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 220
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, ", time ="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sub-long v5, v0, p2

    invoke-virtual {v2, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 218
    invoke-static {v4, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 222
    :cond_7d
    return-void
.end method

.method public blacklist debugOnMeasureStart(Landroid/view/View;IIII)J
    .registers 8
    .param p1, "v"    # Landroid/view/View;
    .param p2, "widthMeasureSpec"    # I
    .param p3, "heightMeasureSpec"    # I
    .param p4, "oldWidthMeasureSpec"    # I
    .param p5, "oldHeightMeasureSpec"    # I

    .line 200
    sget-boolean v0, Lcom/mediatek/view/ViewDebugManager;->DEBUG_LAYOUT:Z

    if-eqz v0, :cond_5c

    .line 201
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "view measure start, this = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", widthMeasureSpec = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 202
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", heightMeasureSpec = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 203
    invoke-static {p3}, Landroid/view/View$MeasureSpec;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mOldWidthMeasureSpec = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 204
    invoke-static {p4}, Landroid/view/View$MeasureSpec;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mOldHeightMeasureSpec = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 205
    invoke-static {p5}, Landroid/view/View$MeasureSpec;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-direct {p0, p1}, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->getViewLayoutProperties(Landroid/view/View;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 201
    const-string v1, "View"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 207
    :cond_5c
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 208
    .local v0, "logTime":J
    return-wide v0
.end method

.method public blacklist debugTouchDispatched(Landroid/view/View;Landroid/view/MotionEvent;)V
    .registers 8
    .param p1, "v"    # Landroid/view/View;
    .param p2, "event"    # Landroid/view/MotionEvent;

    .line 164
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const-string v1, ", event x = "

    const-string v2, ",y = "

    const-string v3, "View"

    if-nez v0, :cond_3b

    .line 165
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Touch down dispatch to "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 166
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 165
    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_b3

    .line 167
    :cond_3b
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v4, 0x1

    if-ne v0, v4, :cond_71

    .line 168
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Touch up dispatch to "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 169
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 168
    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_b3

    .line 171
    :cond_71
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "(View)dispatchTouchEvent: event action = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 172
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    invoke-static {v1}, Landroid/view/MotionEvent;->actionToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",x = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 173
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",this = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 171
    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 175
    :goto_b3
    return-void
.end method

.method public blacklist debugTraveralDone(Ljava/lang/Object;Ljava/lang/Object;ZLandroid/view/ViewRootImpl;ZZLjava/lang/String;)V
    .registers 13
    .param p1, "attachInfo"    # Ljava/lang/Object;
    .param p2, "threadRender"    # Ljava/lang/Object;
    .param p3, "hwuiEnabled"    # Z
    .param p4, "root"    # Landroid/view/ViewRootImpl;
    .param p5, "visable"    # Z
    .param p6, "cancelDraw"    # Z
    .param p7, "logTag"    # Ljava/lang/String;

    .line 594
    const-wide/16 v0, -0x3e7

    .line 595
    .local v0, "frameCount":J
    const-string v2, "0x0"

    .line 596
    .local v2, "rendererAddr":Ljava/lang/String;
    if-eqz p1, :cond_d

    if-eqz p2, :cond_d

    if-eqz p3, :cond_d

    .line 598
    iget v3, p4, Landroid/view/ViewRootImpl;->mFrame:I

    int-to-long v0, v3

    .line 600
    :cond_d
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ViewRoot performTraversals and draw- : frame#"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", isViewVisible = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " (cancelDraw = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p7, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 603
    iget v3, p4, Landroid/view/ViewRootImpl;->mFrame:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p4, Landroid/view/ViewRootImpl;->mFrame:I

    .line 604
    return-void
.end method

.method public blacklist debugViewGroupChildMeasure(Landroid/view/View;Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;II)V
    .registers 10
    .param p1, "child"    # Landroid/view/View;
    .param p2, "parent"    # Landroid/view/View;
    .param p3, "lp"    # Landroid/view/ViewGroup$LayoutParams;
    .param p4, "widthUsed"    # I
    .param p5, "heightUsed"    # I

    .line 304
    invoke-direct {p0, p2}, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->getCurrentLevel(Landroid/view/View;)I

    move-result v0

    .line 305
    .local v0, "level":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[ViewGroup][measureChildWithMargins] +"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " , child = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", child params (width, height) = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p3, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v3, p3, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ", widthUsed = "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ", heightUsed = "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ", parent padding (L,R,T,B) = "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 309
    invoke-virtual {p2}, Landroid/view/View;->getPaddingLeft()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p2}, Landroid/view/View;->getPaddingRight()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 310
    invoke-virtual {p2}, Landroid/view/View;->getPaddingTop()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p2}, Landroid/view/View;->getPaddingBottom()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", this = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 305
    const-string v2, "View"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 312
    return-void
.end method

.method public blacklist debugViewGroupChildMeasure(Landroid/view/View;Landroid/view/View;Landroid/view/ViewGroup$MarginLayoutParams;II)V
    .registers 10
    .param p1, "child"    # Landroid/view/View;
    .param p2, "parent"    # Landroid/view/View;
    .param p3, "lp"    # Landroid/view/ViewGroup$MarginLayoutParams;
    .param p4, "widthUsed"    # I
    .param p5, "heightUsed"    # I

    .line 292
    invoke-direct {p0, p2}, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->getCurrentLevel(Landroid/view/View;)I

    move-result v0

    .line 293
    .local v0, "level":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[ViewGroup][measureChildWithMargins] +"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " , child = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", child margin (L,R,T,B) = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p3, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v3, p3, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v3, p3, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v3, p3, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ", widthUsed = "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ", heightUsed = "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ", parent padding (L,R,T,B) = "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 297
    invoke-virtual {p2}, Landroid/view/View;->getPaddingLeft()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p2}, Landroid/view/View;->getPaddingRight()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 298
    invoke-virtual {p2}, Landroid/view/View;->getPaddingTop()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p2}, Landroid/view/View;->getPaddingBottom()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", this = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 293
    const-string v2, "View"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 300
    return-void
.end method

.method public blacklist debugViewRemoved(Landroid/view/View;Landroid/view/ViewGroup;Ljava/lang/Thread;)V
    .registers 8
    .param p1, "child"    # Landroid/view/View;
    .param p2, "parent"    # Landroid/view/ViewGroup;
    .param p3, "rootThread"    # Ljava/lang/Thread;

    .line 279
    invoke-virtual {p2}, Landroid/view/ViewGroup;->getViewRootImpl()Landroid/view/ViewRootImpl;

    move-result-object v0

    const-string v1, " view == "

    const-string v2, "View"

    if-eqz v0, :cond_2e

    .line 280
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    if-eq p3, v0, :cond_2e

    .line 281
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[Warning] remove view from parent not in UIThread: parent = "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 284
    :cond_2e
    sget-boolean v0, Lcom/mediatek/view/ViewDebugManager;->DEBUG_LIFECYCLE:Z

    if-eqz v0, :cond_55

    .line 285
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "will remove view from parent "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/Throwable;

    invoke-direct {v1}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v2, v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 288
    :cond_55
    return-void
.end method

.method public blacklist debugViewRootConstruct(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Landroid/view/ViewRootImpl;)V
    .registers 11
    .param p1, "logTag"    # Ljava/lang/String;
    .param p2, "context"    # Ljava/lang/Object;
    .param p3, "thread"    # Ljava/lang/Object;
    .param p4, "chorgrapher"    # Ljava/lang/Object;
    .param p5, "traversal"    # Ljava/lang/Object;
    .param p6, "root"    # Landroid/view/ViewRootImpl;

    .line 320
    sget-wide v0, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->sIdent:J

    const-wide/16 v2, 0x1

    add-long/2addr v2, v0

    sput-wide v2, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->sIdent:J

    iput-wide v0, p6, Landroid/view/ViewRootImpl;->mIdent:J

    .line 321
    invoke-static {}, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->checkViewRootImplLogProperty()V

    .line 322
    sget-boolean v0, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->LOCAL_LOGV:Z

    if-eqz v0, :cond_14

    .line 323
    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->enableLog(Ljava/lang/String;Z)V

    .line 326
    :cond_14
    sget-boolean v0, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->DEBUG_LIFECYCLE:Z

    if-eqz v0, :cond_56

    .line 327
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ViewRootImpl construct: context = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mThread = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mChoreographer = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mTraversalRunnable = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", this = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 332
    :cond_56
    return-void
.end method

.method public blacklist dumpInputDispatchingStatus(Ljava/lang/String;)V
    .registers 16
    .param p1, "logTag"    # Ljava/lang/String;

    .line 460
    new-instance v0, Landroid/icu/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd HH:mm:ss.SSS"

    invoke-direct {v0, v1}, Landroid/icu/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 461
    .local v0, "simpleDateFormat":Landroid/icu/text/SimpleDateFormat;
    new-instance v1, Ljava/util/Date;

    iget-wide v2, p0, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->mKeyEventStartTime:J

    invoke-direct {v1, v2, v3}, Ljava/util/Date;-><init>(J)V

    .line 462
    .local v1, "date":Ljava/util/Date;
    new-instance v2, Ljava/util/Date;

    iget-wide v3, p0, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->mPreviousKeyEventFinishTime:J

    invoke-direct {v2, v3, v4}, Ljava/util/Date;-><init>(J)V

    .line 463
    .local v2, "date2":Ljava/util/Date;
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iget-wide v5, p0, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->mKeyEventStartTime:J

    sub-long/2addr v3, v5

    .line 464
    .local v3, "dispatchTime":J
    iget-object v5, p0, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->mCurrentKeyEvent:Landroid/view/KeyEvent;

    const-string v6, ",finish at "

    const-string v7, "ms."

    const-string v8, ", spent "

    const-string v9, ",start at "

    const-string v10, " status is "

    const-string v11, "Dispatch "

    if-nez v5, :cond_56

    .line 465
    const-string v5, "ANR Key Analyze: No Key event currently."

    invoke-static {p1, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 466
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "ANR Key Analyze: Previeous Event "

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v12, p0, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->mPreviousKeyEvent:Landroid/view/KeyEvent;

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 467
    invoke-virtual {v0, v2}, Landroid/icu/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 466
    invoke-static {p1, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_8e

    .line 469
    :cond_56
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v12, p0, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->mCurrentKeyEvent:Landroid/view/KeyEvent;

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v12, p0, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->mKeyEventStatus:Ljava/lang/String;

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 470
    invoke-virtual {v0, v1}, Landroid/icu/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 469
    invoke-static {p1, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 474
    :goto_8e
    iget-object v5, p0, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->mCurrentMotion:Landroid/view/MotionEvent;

    if-nez v5, :cond_c1

    .line 475
    iget-wide v7, p0, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->mPreviousMotionEventFinishTime:J

    invoke-virtual {v2, v7, v8}, Ljava/util/Date;->setTime(J)V

    .line 476
    const-string v5, "ANR Motion Analyze: No motion event currently."

    invoke-static {p1, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 477
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "ANR Motion Analyze: Previeous Event "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v7, p0, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->mPreviousMotion:Landroid/view/MotionEvent;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 478
    invoke-virtual {v0, v2}, Landroid/icu/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 477
    invoke-static {p1, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_106

    .line 480
    :cond_c1
    iget-wide v5, p0, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->mMotionEventStartTime:J

    invoke-virtual {v1, v5, v6}, Ljava/util/Date;->setTime(J)V

    .line 481
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    iget-wide v12, p0, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->mMotionEventStartTime:J

    sub-long v3, v5, v12

    .line 482
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p0, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->mCurrentMotion:Landroid/view/MotionEvent;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p0, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->mMotionEventStatus:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 483
    invoke-virtual {v0, v1}, Landroid/icu/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 482
    invoke-static {p1, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 487
    :goto_106
    invoke-virtual {p0, p1, v0}, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->dumpInputStageInfo(Ljava/lang/String;Landroid/icu/text/SimpleDateFormat;)V

    .line 488
    invoke-virtual {p0}, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->clearInputStageInfo()V

    .line 490
    return-void
.end method

.method blacklist dumpInputStageInfo(Ljava/lang/String;Landroid/icu/text/SimpleDateFormat;)V
    .registers 11
    .param p1, "logTag"    # Ljava/lang/String;
    .param p2, "sdf"    # Landroid/icu/text/SimpleDateFormat;

    .line 502
    iget-object v0, p0, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->mInputStageRecored:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_57

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 503
    .local v1, "obj":Ljava/lang/Object;
    iget-object v2, p0, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->mInputStageRecored:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    .line 504
    .local v2, "dt":Ljava/lang/Long;
    if-nez v2, :cond_1f

    .line 505
    goto :goto_a

    .line 507
    :cond_1f
    new-instance v3, Ljava/util/Date;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    invoke-direct {v3, v4, v5}, Ljava/util/Date;-><init>(J)V

    .line 508
    .local v3, "deliveredTime":Ljava/util/Date;
    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-eqz v4, :cond_56

    .line 509
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Input event delivered to "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " at "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 510
    invoke-virtual {p2, v3}, Landroid/icu/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 509
    invoke-static {p1, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 512
    .end local v1    # "obj":Ljava/lang/Object;
    .end local v2    # "dt":Ljava/lang/Long;
    .end local v3    # "deliveredTime":Ljava/util/Date;
    :cond_56
    goto :goto_a

    .line 513
    :cond_57
    return-void
.end method

.method blacklist enableLog(Ljava/lang/String;Z)V
    .registers 5
    .param p1, "logTag"    # Ljava/lang/String;
    .param p2, "enable"    # Z

    .line 342
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "enableLog: enable = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 343
    sput-boolean p2, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->LOCAL_LOGV:Z

    .line 344
    sput-boolean p2, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->DEBUG_DRAW:Z

    .line 345
    sput-boolean p2, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->DEBUG_LAYOUT:Z

    .line 346
    sput-boolean p2, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->DEBUG_DIALOG:Z

    .line 347
    sput-boolean p2, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->DEBUG_INPUT_RESIZE:Z

    .line 348
    sput-boolean p2, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->DEBUG_ORIENTATION:Z

    .line 349
    sput-boolean p2, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->DEBUG_TRACKBALL:Z

    .line 350
    sput-boolean p2, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->DEBUG_IMF:Z

    .line 351
    sput-boolean p2, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->DEBUG_CONFIGURATION:Z

    .line 352
    sput-boolean p2, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->DEBUG_FPS:Z

    .line 353
    sput-boolean p2, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->DEBUG_INPUT:Z

    .line 354
    sput-boolean p2, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->DEBUG_IME_ANR:Z

    .line 355
    sput-boolean p2, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->DEBUG_LIFECYCLE:Z

    .line 356
    sput-boolean p2, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->DEBUG_REQUESTLAYOUT:Z

    .line 357
    sput-boolean p2, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->DEBUG_INVALIDATE:Z

    .line 358
    sput-boolean p2, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->DEBUG_SCHEDULETRAVERSALS:Z

    .line 359
    return-void
.end method

.method blacklist setKeyDispatchState(Ljava/lang/String;)V
    .registers 2
    .param p1, "state"    # Ljava/lang/String;

    .line 585
    iput-object p1, p0, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->mKeyEventStatus:Ljava/lang/String;

    .line 586
    return-void
.end method

.method blacklist setMotionDispatchState(Ljava/lang/String;)V
    .registers 2
    .param p1, "state"    # Ljava/lang/String;

    .line 589
    iput-object p1, p0, Lcom/mediatek/view/impl/ViewDebugManagerImpl;->mMotionEventStatus:Ljava/lang/String;

    .line 590
    return-void
.end method

.method public blacklist warningParentToNull(Landroid/view/View;)V
    .registers 5
    .param p1, "v"    # Landroid/view/View;

    .line 178
    sget-boolean v0, Lcom/mediatek/view/ViewDebugManager;->DEBUG_MOTION:Z

    const-string v1, "View"

    if-eqz v0, :cond_27

    .line 179
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "assignParent to null: this = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", callstack = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/Throwable;

    invoke-direct {v2}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v1, v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 182
    :cond_27
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[Warning] assignParent to null: this = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 183
    return-void
.end method
