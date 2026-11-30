.class public final Landroid/view/Choreographer;
.super Ljava/lang/Object;
.source "Choreographer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/view/Choreographer$FrameData;,
        Landroid/view/Choreographer$FrameHandler;,
        Landroid/view/Choreographer$FrameDisplayEventReceiver;,
        Landroid/view/Choreographer$CallbackQueue;,
        Landroid/view/Choreographer$FrameCallback;,
        Landroid/view/Choreographer$FrameTimeline;,
        Landroid/view/Choreographer$CallbackRecord;,
        Landroid/view/Choreographer$VsyncCallback;
    }
.end annotation


# static fields
.field public static final blacklist CALLBACK_ANIMATION:I = 0x1

.field public static final greylist-max-o CALLBACK_COMMIT:I = 0x4

.field public static final greylist-max-o CALLBACK_INPUT:I = 0x0

.field public static final blacklist CALLBACK_INSETS_ANIMATION:I = 0x2

.field private static final greylist-max-o CALLBACK_LAST:I = 0x4

.field private static final greylist-max-o CALLBACK_TRACE_TITLES:[Ljava/lang/String;

.field public static final greylist-max-o CALLBACK_TRAVERSAL:I = 0x3

.field private static final greylist-max-o DEBUG_FRAMES:Z

.field private static final greylist-max-o DEBUG_JANK:Z

.field private static final greylist-max-o DEFAULT_FRAME_DELAY:J = 0xaL

.field private static final greylist-max-o FRAME_CALLBACK_TOKEN:Ljava/lang/Object;

.field private static final greylist-max-o MSG_DO_FRAME:I = 0x0

.field private static final greylist-max-o MSG_DO_SCHEDULE_CALLBACK:I = 0x2

.field private static final greylist-max-o MSG_DO_SCHEDULE_VSYNC:I = 0x1

.field private static final greylist-max-o SKIPPED_FRAME_WARNING_LIMIT:I

.field private static final greylist-max-o TAG:Ljava/lang/String; = "Choreographer"

.field private static final greylist-max-o USE_FRAME_TIME:Z

.field private static final greylist-max-p USE_VSYNC:Z

.field private static final blacklist VSYNC_CALLBACK_TOKEN:Ljava/lang/Object;

.field private static volatile greylist-max-o mMainInstance:Landroid/view/Choreographer;

.field private static volatile greylist-max-o sFrameDelay:J

.field private static final greylist-max-o sSfThreadInstance:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Landroid/view/Choreographer;",
            ">;"
        }
    .end annotation
.end field

.field private static final greylist-max-o sThreadInstance:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Landroid/view/Choreographer;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private greylist-max-o mCallbackPool:Landroid/view/Choreographer$CallbackRecord;

.field private final greylist mCallbackQueues:[Landroid/view/Choreographer$CallbackQueue;

.field private greylist-max-o mCallbacksRunning:Z

.field private greylist-max-o mDebugPrintNextFrameTimeDelta:Z

.field private final greylist mDisplayEventReceiver:Landroid/view/Choreographer$FrameDisplayEventReceiver;

.field private greylist-max-o mFPSDivisor:I

.field private final blacklist mFrameData:Landroid/view/Choreographer$FrameData;

.field blacklist mFrameInfo:Landroid/graphics/FrameInfo;

.field private greylist-max-r mFrameIntervalNanos:J
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private blacklist mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

.field private greylist-max-o mFrameScheduled:Z

.field private final greylist-max-o mHandler:Landroid/view/Choreographer$FrameHandler;

.field private blacklist mIsEstimationFrame:Z

.field private blacklist mLastFrameIntervalNanos:J

.field private greylist mLastFrameTimeNanos:J

.field private final blacklist mLastVsyncEventData:Landroid/view/DisplayEventReceiver$VsyncEventData;

.field private final greylist-max-p mLock:Ljava/lang/Object;

.field private final greylist-max-o mLooper:Landroid/os/Looper;

.field private blacklist mMbrainDebugManager:Lcom/mediatek/view/MbrainDebugManager;

.field private blacklist mPreAnimCallback:Z

.field private blacklist mPreAnimFrameData:Landroid/view/Choreographer$FrameData;

.field private blacklist mVsyncEventData:Landroid/view/DisplayEventReceiver$VsyncEventData;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmFrameScenario(Landroid/view/Choreographer;)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;
    .registers 1

    iget-object p0, p0, Landroid/view/Choreographer;->mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmHandler(Landroid/view/Choreographer;)Landroid/view/Choreographer$FrameHandler;
    .registers 1

    iget-object p0, p0, Landroid/view/Choreographer;->mHandler:Landroid/view/Choreographer$FrameHandler;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmMbrainDebugManager(Landroid/view/Choreographer;)Lcom/mediatek/view/MbrainDebugManager;
    .registers 1

    iget-object p0, p0, Landroid/view/Choreographer;->mMbrainDebugManager:Lcom/mediatek/view/MbrainDebugManager;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmFrameScenario(Landroid/view/Choreographer;Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;)V
    .registers 2

    iput-object p1, p0, Landroid/view/Choreographer;->mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mobtainCallbackLocked(Landroid/view/Choreographer;JLjava/lang/Object;Ljava/lang/Object;)Landroid/view/Choreographer$CallbackRecord;
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Landroid/view/Choreographer;->obtainCallbackLocked(JLjava/lang/Object;Ljava/lang/Object;)Landroid/view/Choreographer$CallbackRecord;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$mrecycleCallbackLocked(Landroid/view/Choreographer;Landroid/view/Choreographer$CallbackRecord;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/view/Choreographer;->recycleCallbackLocked(Landroid/view/Choreographer$CallbackRecord;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetFRAME_CALLBACK_TOKEN()Ljava/lang/Object;
    .registers 1

    sget-object v0, Landroid/view/Choreographer;->FRAME_CALLBACK_TOKEN:Ljava/lang/Object;

    return-object v0
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetVSYNC_CALLBACK_TOKEN()Ljava/lang/Object;
    .registers 1

    sget-object v0, Landroid/view/Choreographer;->VSYNC_CALLBACK_TOKEN:Ljava/lang/Object;

    return-object v0
.end method

.method static bridge synthetic blacklist -$$Nest$sfputmMainInstance(Landroid/view/Choreographer;)V
    .registers 1

    sput-object p0, Landroid/view/Choreographer;->mMainInstance:Landroid/view/Choreographer;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$smgetRefreshRate()F
    .registers 1

    invoke-static {}, Landroid/view/Choreographer;->getRefreshRate()F

    move-result v0

    return v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 5

    .line 101
    sget-boolean v0, Lcom/mediatek/view/ViewDebugManager;->DEBUG_CHOREOGRAPHER_JANK:Z

    sput-boolean v0, Landroid/view/Choreographer;->DEBUG_JANK:Z

    .line 104
    sget-boolean v0, Lcom/mediatek/view/ViewDebugManager;->DEBUG_CHOREOGRAPHER_FRAMES:Z

    sput-boolean v0, Landroid/view/Choreographer;->DEBUG_FRAMES:Z

    .line 117
    const-wide/16 v0, 0xa

    sput-wide v0, Landroid/view/Choreographer;->sFrameDelay:J

    .line 132
    new-instance v0, Landroid/view/Choreographer$1;

    invoke-direct {v0}, Landroid/view/Choreographer$1;-><init>()V

    sput-object v0, Landroid/view/Choreographer;->sThreadInstance:Ljava/lang/ThreadLocal;

    .line 151
    new-instance v0, Landroid/view/Choreographer$2;

    invoke-direct {v0}, Landroid/view/Choreographer$2;-><init>()V

    sput-object v0, Landroid/view/Choreographer;->sSfThreadInstance:Ljava/lang/ThreadLocal;

    .line 165
    const-string v0, "debug.choreographer.vsync"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Landroid/view/Choreographer;->USE_VSYNC:Z

    .line 169
    const-string v0, "debug.choreographer.frametime"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Landroid/view/Choreographer;->USE_FRAME_TIME:Z

    .line 174
    const-string v0, "debug.choreographer.skipwarning"

    const/16 v1, 0x1e

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Landroid/view/Choreographer;->SKIPPED_FRAME_WARNING_LIMIT:I

    .line 182
    new-instance v0, Landroid/view/Choreographer$3;

    invoke-direct {v0}, Landroid/view/Choreographer$3;-><init>()V

    sput-object v0, Landroid/view/Choreographer;->FRAME_CALLBACK_TOKEN:Ljava/lang/Object;

    .line 185
    new-instance v0, Landroid/view/Choreographer$4;

    invoke-direct {v0}, Landroid/view/Choreographer$4;-><init>()V

    sput-object v0, Landroid/view/Choreographer;->VSYNC_CALLBACK_TOKEN:Ljava/lang/Object;

    .line 243
    const-string/jumbo v0, "traversal"

    const-string v1, "commit"

    const-string v2, "input"

    const-string v3, "animation"

    const-string v4, "insets_animation"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/view/Choreographer;->CALLBACK_TRACE_TITLES:[Ljava/lang/String;

    return-void
.end method

.method private constructor greylist-max-o <init>(Landroid/os/Looper;I)V
    .registers 5
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "vsyncSource"    # I

    .line 300
    const-wide/16 v0, 0x0

    invoke-direct {p0, p1, p2, v0, v1}, Landroid/view/Choreographer;-><init>(Landroid/os/Looper;IJ)V

    .line 301
    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Looper;IJ)V
    .registers 14
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "vsyncSource"    # I
    .param p3, "layerHandle"    # J

    .line 303
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 119
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/view/Choreographer;->mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    .line 124
    const/4 v1, 0x0

    iput-boolean v1, p0, Landroid/view/Choreographer;->mPreAnimCallback:Z

    .line 126
    iput-boolean v1, p0, Landroid/view/Choreographer;->mIsEstimationFrame:Z

    .line 128
    new-instance v1, Landroid/view/DisplayEventReceiver$VsyncEventData;

    invoke-direct {v1}, Landroid/view/DisplayEventReceiver$VsyncEventData;-><init>()V

    iput-object v1, p0, Landroid/view/Choreographer;->mVsyncEventData:Landroid/view/DisplayEventReceiver$VsyncEventData;

    .line 191
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Landroid/view/Choreographer;->mLock:Ljava/lang/Object;

    .line 221
    const/4 v1, 0x1

    iput v1, p0, Landroid/view/Choreographer;->mFPSDivisor:I

    .line 222
    new-instance v2, Landroid/view/DisplayEventReceiver$VsyncEventData;

    invoke-direct {v2}, Landroid/view/DisplayEventReceiver$VsyncEventData;-><init>()V

    iput-object v2, p0, Landroid/view/Choreographer;->mLastVsyncEventData:Landroid/view/DisplayEventReceiver$VsyncEventData;

    .line 224
    new-instance v2, Landroid/view/Choreographer$FrameData;

    invoke-direct {v2}, Landroid/view/Choreographer$FrameData;-><init>()V

    iput-object v2, p0, Landroid/view/Choreographer;->mFrameData:Landroid/view/Choreographer$FrameData;

    .line 237
    new-instance v2, Landroid/graphics/FrameInfo;

    invoke-direct {v2}, Landroid/graphics/FrameInfo;-><init>()V

    iput-object v2, p0, Landroid/view/Choreographer;->mFrameInfo:Landroid/graphics/FrameInfo;

    .line 297
    invoke-static {}, Lcom/mediatek/view/MbrainDebugManager;->getInstance()Lcom/mediatek/view/MbrainDebugManager;

    move-result-object v2

    iput-object v2, p0, Landroid/view/Choreographer;->mMbrainDebugManager:Lcom/mediatek/view/MbrainDebugManager;

    .line 304
    iput-object p1, p0, Landroid/view/Choreographer;->mLooper:Landroid/os/Looper;

    .line 305
    iget-object v2, p0, Landroid/view/Choreographer;->mLooper:Landroid/os/Looper;

    const-wide/16 v3, 0x8

    invoke-virtual {v2, v3, v4}, Landroid/os/Looper;->setTraceTag(J)V

    .line 306
    new-instance v2, Landroid/view/Choreographer$FrameHandler;

    invoke-direct {v2, p0, p1}, Landroid/view/Choreographer$FrameHandler;-><init>(Landroid/view/Choreographer;Landroid/os/Looper;)V

    iput-object v2, p0, Landroid/view/Choreographer;->mHandler:Landroid/view/Choreographer$FrameHandler;

    .line 307
    sget-boolean v2, Landroid/view/Choreographer;->USE_VSYNC:Z

    if-eqz v2, :cond_56

    .line 308
    new-instance v2, Landroid/view/Choreographer$FrameDisplayEventReceiver;

    move-object v3, v2

    move-object v4, p0

    move-object v5, p1

    move v6, p2

    move-wide v7, p3

    invoke-direct/range {v3 .. v8}, Landroid/view/Choreographer$FrameDisplayEventReceiver;-><init>(Landroid/view/Choreographer;Landroid/os/Looper;IJ)V

    goto :goto_57

    .line 309
    :cond_56
    move-object v2, v0

    :goto_57
    iput-object v2, p0, Landroid/view/Choreographer;->mDisplayEventReceiver:Landroid/view/Choreographer$FrameDisplayEventReceiver;

    .line 310
    const-wide/high16 v2, -0x8000000000000000L

    iput-wide v2, p0, Landroid/view/Choreographer;->mLastFrameTimeNanos:J

    .line 312
    const v2, 0x4e6e6b28    # 1.0E9f

    invoke-static {}, Landroid/view/Choreographer;->getRefreshRate()F

    move-result v3

    div-float/2addr v2, v3

    float-to-long v2, v2

    iput-wide v2, p0, Landroid/view/Choreographer;->mFrameIntervalNanos:J

    .line 314
    const/4 v2, 0x5

    new-array v2, v2, [Landroid/view/Choreographer$CallbackQueue;

    iput-object v2, p0, Landroid/view/Choreographer;->mCallbackQueues:[Landroid/view/Choreographer$CallbackQueue;

    .line 315
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_6e
    const/4 v3, 0x4

    if-gt v2, v3, :cond_7d

    .line 316
    iget-object v3, p0, Landroid/view/Choreographer;->mCallbackQueues:[Landroid/view/Choreographer$CallbackQueue;

    new-instance v4, Landroid/view/Choreographer$CallbackQueue;

    invoke-direct {v4, p0, v0}, Landroid/view/Choreographer$CallbackQueue;-><init>(Landroid/view/Choreographer;Landroid/view/Choreographer$CallbackQueue-IA;)V

    aput-object v4, v3, v2

    .line 315
    add-int/lit8 v2, v2, 0x1

    goto :goto_6e

    .line 319
    .end local v2    # "i":I
    :cond_7d
    const-string v0, "debug.hwui.fps_divisor"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/view/Choreographer;->setFPSDivisor(I)V

    .line 320
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Looper;ILandroid/view/Choreographer-IA;)V
    .registers 4

    invoke-direct {p0, p1, p2}, Landroid/view/Choreographer;-><init>(Landroid/os/Looper;I)V

    return-void
.end method

.method private greylist-max-o dispose()V
    .registers 2

    .line 385
    iget-object v0, p0, Landroid/view/Choreographer;->mDisplayEventReceiver:Landroid/view/Choreographer$FrameDisplayEventReceiver;

    invoke-virtual {v0}, Landroid/view/Choreographer$FrameDisplayEventReceiver;->dispose()V

    .line 386
    return-void
.end method

.method public static greylist getFrameDelay()J
    .registers 2

    .line 430
    sget-wide v0, Landroid/view/Choreographer;->sFrameDelay:J

    return-wide v0
.end method

.method public static whitelist getInstance()Landroid/view/Choreographer;
    .registers 1

    .line 336
    sget-object v0, Landroid/view/Choreographer;->sThreadInstance:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/Choreographer;

    return-object v0
.end method

.method static blacklist getInstanceForSurfaceControl(JLandroid/os/Looper;)Landroid/view/Choreographer;
    .registers 5
    .param p0, "layerHandle"    # J
    .param p2, "looper"    # Landroid/os/Looper;

    .line 361
    if-eqz p2, :cond_9

    .line 364
    new-instance v0, Landroid/view/Choreographer;

    const/4 v1, 0x0

    invoke-direct {v0, p2, v1, p0, p1}, Landroid/view/Choreographer;-><init>(Landroid/os/Looper;IJ)V

    return-object v0

    .line 362
    :cond_9
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "The current thread must have a looper!"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static greylist-max-o getMainThreadInstance()Landroid/view/Choreographer;
    .registers 1

    .line 372
    sget-object v0, Landroid/view/Choreographer;->mMainInstance:Landroid/view/Choreographer;

    return-object v0
.end method

.method private static greylist-max-o getRefreshRate()F
    .registers 2

    .line 323
    invoke-static {}, Landroid/hardware/display/DisplayManagerGlobal;->getInstance()Landroid/hardware/display/DisplayManagerGlobal;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/hardware/display/DisplayManagerGlobal;->getDisplayInfo(I)Landroid/view/DisplayInfo;

    move-result-object v0

    .line 325
    .local v0, "di":Landroid/view/DisplayInfo;
    invoke-virtual {v0}, Landroid/view/DisplayInfo;->getRefreshRate()F

    move-result v1

    return v1
.end method

.method public static greylist getSfInstance()Landroid/view/Choreographer;
    .registers 1

    .line 344
    sget-object v0, Landroid/view/Choreographer;->sSfThreadInstance:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/Choreographer;

    return-object v0
.end method

.method private greylist-max-o isRunningOnLooperThreadLocked()Z
    .registers 3

    .line 1214
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    iget-object v1, p0, Landroid/view/Choreographer;->mLooper:Landroid/os/Looper;

    if-ne v0, v1, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method private greylist-max-o obtainCallbackLocked(JLjava/lang/Object;Ljava/lang/Object;)Landroid/view/Choreographer$CallbackRecord;
    .registers 8
    .param p1, "dueTime"    # J
    .param p3, "action"    # Ljava/lang/Object;
    .param p4, "token"    # Ljava/lang/Object;

    .line 1218
    iget-object v0, p0, Landroid/view/Choreographer;->mCallbackPool:Landroid/view/Choreographer$CallbackRecord;

    .line 1219
    .local v0, "callback":Landroid/view/Choreographer$CallbackRecord;
    const/4 v1, 0x0

    if-nez v0, :cond_c

    .line 1220
    new-instance v2, Landroid/view/Choreographer$CallbackRecord;

    invoke-direct {v2, v1}, Landroid/view/Choreographer$CallbackRecord;-><init>(Landroid/view/Choreographer$CallbackRecord-IA;)V

    move-object v0, v2

    goto :goto_12

    .line 1222
    :cond_c
    iget-object v2, v0, Landroid/view/Choreographer$CallbackRecord;->next:Landroid/view/Choreographer$CallbackRecord;

    iput-object v2, p0, Landroid/view/Choreographer;->mCallbackPool:Landroid/view/Choreographer$CallbackRecord;

    .line 1223
    iput-object v1, v0, Landroid/view/Choreographer$CallbackRecord;->next:Landroid/view/Choreographer$CallbackRecord;

    .line 1225
    :goto_12
    iput-wide p1, v0, Landroid/view/Choreographer$CallbackRecord;->dueTime:J

    .line 1226
    iput-object p3, v0, Landroid/view/Choreographer$CallbackRecord;->action:Ljava/lang/Object;

    .line 1227
    iput-object p4, v0, Landroid/view/Choreographer$CallbackRecord;->token:Ljava/lang/Object;

    .line 1228
    return-object v0
.end method

.method private greylist-max-o postCallbackDelayedInternal(ILjava/lang/Object;Ljava/lang/Object;J)V
    .registers 13
    .param p1, "callbackType"    # I
    .param p2, "action"    # Ljava/lang/Object;
    .param p3, "token"    # Ljava/lang/Object;
    .param p4, "delayMillis"    # J

    .line 548
    sget-boolean v0, Landroid/view/Choreographer;->DEBUG_FRAMES:Z

    if-eqz v0, :cond_3f

    .line 549
    const-string v0, "Choreographer"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "PostCallback: type="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", action="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", token="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", delayMillis="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p4, p5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/Throwable;

    invoke-direct {v2}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v0, v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 554
    :cond_3f
    iget-object v0, p0, Landroid/view/Choreographer;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 555
    :try_start_42
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 556
    .local v1, "now":J
    add-long v3, v1, p4

    .line 557
    .local v3, "dueTime":J
    iget-object v5, p0, Landroid/view/Choreographer;->mCallbackQueues:[Landroid/view/Choreographer$CallbackQueue;

    aget-object v5, v5, p1

    invoke-virtual {v5, v3, v4, p2, p3}, Landroid/view/Choreographer$CallbackQueue;->addCallbackLocked(JLjava/lang/Object;Ljava/lang/Object;)V

    .line 559
    cmp-long v5, v3, v1

    if-gtz v5, :cond_57

    .line 560
    invoke-direct {p0, v1, v2}, Landroid/view/Choreographer;->scheduleFrameLocked(J)V

    goto :goto_69

    .line 562
    :cond_57
    iget-object v5, p0, Landroid/view/Choreographer;->mHandler:Landroid/view/Choreographer$FrameHandler;

    const/4 v6, 0x2

    invoke-virtual {v5, v6, p2}, Landroid/view/Choreographer$FrameHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v5

    .line 563
    .local v5, "msg":Landroid/os/Message;
    iput p1, v5, Landroid/os/Message;->arg1:I

    .line 564
    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Landroid/os/Message;->setAsynchronous(Z)V

    .line 565
    iget-object v6, p0, Landroid/view/Choreographer;->mHandler:Landroid/view/Choreographer$FrameHandler;

    invoke-virtual {v6, v5, v3, v4}, Landroid/view/Choreographer$FrameHandler;->sendMessageAtTime(Landroid/os/Message;J)Z

    .line 567
    .end local v1    # "now":J
    .end local v3    # "dueTime":J
    .end local v5    # "msg":Landroid/os/Message;
    :goto_69
    monitor-exit v0

    .line 568
    return-void

    .line 567
    :catchall_6b
    move-exception v1

    monitor-exit v0
    :try_end_6d
    .catchall {:try_start_42 .. :try_end_6d} :catchall_6b

    throw v1
.end method

.method private greylist-max-o recycleCallbackLocked(Landroid/view/Choreographer$CallbackRecord;)V
    .registers 3
    .param p1, "callback"    # Landroid/view/Choreographer$CallbackRecord;

    .line 1232
    const/4 v0, 0x0

    iput-object v0, p1, Landroid/view/Choreographer$CallbackRecord;->action:Ljava/lang/Object;

    .line 1233
    iput-object v0, p1, Landroid/view/Choreographer$CallbackRecord;->token:Ljava/lang/Object;

    .line 1234
    iget-object v0, p0, Landroid/view/Choreographer;->mCallbackPool:Landroid/view/Choreographer$CallbackRecord;

    iput-object v0, p1, Landroid/view/Choreographer$CallbackRecord;->next:Landroid/view/Choreographer$CallbackRecord;

    .line 1235
    iput-object p1, p0, Landroid/view/Choreographer;->mCallbackPool:Landroid/view/Choreographer$CallbackRecord;

    .line 1236
    return-void
.end method

.method public static greylist-max-o releaseInstance()V
    .registers 2

    .line 379
    sget-object v0, Landroid/view/Choreographer;->sThreadInstance:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/Choreographer;

    .line 380
    .local v0, "old":Landroid/view/Choreographer;
    sget-object v1, Landroid/view/Choreographer;->sThreadInstance:Ljava/lang/ThreadLocal;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->remove()V

    .line 381
    invoke-direct {v0}, Landroid/view/Choreographer;->dispose()V

    .line 382
    return-void
.end method

.method private greylist-max-o removeCallbacksInternal(ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 7
    .param p1, "callbackType"    # I
    .param p2, "action"    # Ljava/lang/Object;
    .param p3, "token"    # Ljava/lang/Object;

    .line 612
    sget-boolean v0, Landroid/view/Choreographer;->DEBUG_FRAMES:Z

    if-eqz v0, :cond_30

    .line 613
    const-string v0, "Choreographer"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "RemoveCallbacks: type="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", action="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", token="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 617
    :cond_30
    iget-object v0, p0, Landroid/view/Choreographer;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 618
    :try_start_33
    iget-object v1, p0, Landroid/view/Choreographer;->mCallbackQueues:[Landroid/view/Choreographer$CallbackQueue;

    aget-object v1, v1, p1

    invoke-virtual {v1, p2, p3}, Landroid/view/Choreographer$CallbackQueue;->removeCallbacksLocked(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 619
    if-eqz p2, :cond_44

    if-nez p3, :cond_44

    .line 620
    iget-object v1, p0, Landroid/view/Choreographer;->mHandler:Landroid/view/Choreographer$FrameHandler;

    const/4 v2, 0x2

    invoke-virtual {v1, v2, p2}, Landroid/view/Choreographer$FrameHandler;->removeMessages(ILjava/lang/Object;)V

    .line 622
    :cond_44
    monitor-exit v0

    .line 623
    return-void

    .line 622
    :catchall_46
    move-exception v1

    monitor-exit v0
    :try_end_48
    .catchall {:try_start_33 .. :try_end_48} :catchall_46

    throw v1
.end method

.method private greylist-max-o scheduleFrameLocked(J)V
    .registers 10
    .param p1, "now"    # J

    .line 807
    iget-boolean v0, p0, Landroid/view/Choreographer;->mFrameScheduled:Z

    if-nez v0, :cond_6d

    .line 808
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/view/Choreographer;->mFrameScheduled:Z

    .line 809
    sget-boolean v1, Landroid/view/Choreographer;->USE_VSYNC:Z

    const-string v2, "Choreographer"

    if-eqz v1, :cond_2f

    .line 810
    sget-boolean v1, Landroid/view/Choreographer;->DEBUG_FRAMES:Z

    if-eqz v1, :cond_16

    .line 811
    const-string v1, "Scheduling next frame on vsync."

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 817
    :cond_16
    invoke-direct {p0}, Landroid/view/Choreographer;->isRunningOnLooperThreadLocked()Z

    move-result v1

    if-eqz v1, :cond_20

    .line 818
    invoke-direct {p0}, Landroid/view/Choreographer;->scheduleVsyncLocked()V

    goto :goto_6d

    .line 820
    :cond_20
    iget-object v1, p0, Landroid/view/Choreographer;->mHandler:Landroid/view/Choreographer$FrameHandler;

    invoke-virtual {v1, v0}, Landroid/view/Choreographer$FrameHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    .line 821
    .local v1, "msg":Landroid/os/Message;
    invoke-virtual {v1, v0}, Landroid/os/Message;->setAsynchronous(Z)V

    .line 822
    iget-object v0, p0, Landroid/view/Choreographer;->mHandler:Landroid/view/Choreographer$FrameHandler;

    invoke-virtual {v0, v1}, Landroid/view/Choreographer$FrameHandler;->sendMessageAtFrontOfQueue(Landroid/os/Message;)Z

    .line 823
    .end local v1    # "msg":Landroid/os/Message;
    goto :goto_6d

    .line 825
    :cond_2f
    iget-wide v3, p0, Landroid/view/Choreographer;->mLastFrameTimeNanos:J

    const-wide/32 v5, 0xf4240

    div-long/2addr v3, v5

    sget-wide v5, Landroid/view/Choreographer;->sFrameDelay:J

    add-long/2addr v3, v5

    invoke-static {v3, v4, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    .line 827
    .local v3, "nextFrameTime":J
    sget-boolean v1, Landroid/view/Choreographer;->DEBUG_FRAMES:Z

    if-eqz v1, :cond_5e

    .line 828
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Scheduling next frame in "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sub-long v5, v3, p1

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " ms."

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 830
    :cond_5e
    iget-object v1, p0, Landroid/view/Choreographer;->mHandler:Landroid/view/Choreographer$FrameHandler;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/Choreographer$FrameHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    .line 831
    .restart local v1    # "msg":Landroid/os/Message;
    invoke-virtual {v1, v0}, Landroid/os/Message;->setAsynchronous(Z)V

    .line 832
    iget-object v0, p0, Landroid/view/Choreographer;->mHandler:Landroid/view/Choreographer$FrameHandler;

    invoke-virtual {v0, v1, v3, v4}, Landroid/view/Choreographer$FrameHandler;->sendMessageAtTime(Landroid/os/Message;J)Z

    .line 835
    .end local v1    # "msg":Landroid/os/Message;
    .end local v3    # "nextFrameTime":J
    :cond_6d
    :goto_6d
    return-void
.end method

.method private greylist-max-r scheduleVsyncLocked()V
    .registers 6

    .line 1199
    const/4 v0, 0x1

    const/4 v1, 0x2

    const-wide/16 v2, 0x8

    :try_start_4
    const-string v4, "Choreographer#scheduleVsyncLocked"

    invoke-static {v2, v3, v4}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 1200
    iget-object v4, p0, Landroid/view/Choreographer;->mDisplayEventReceiver:Landroid/view/Choreographer$FrameDisplayEventReceiver;

    invoke-virtual {v4}, Landroid/view/Choreographer$FrameDisplayEventReceiver;->scheduleVsync()V
    :try_end_e
    .catchall {:try_start_4 .. :try_end_e} :catchall_33

    .line 1202
    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V

    .line 1204
    iget-object v2, p0, Landroid/view/Choreographer;->mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    if-eqz v2, :cond_32

    iget-object v2, p0, Landroid/view/Choreographer;->mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    invoke-virtual {v2}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->isListenFrameHint()Z

    move-result v2

    if-eqz v2, :cond_32

    .line 1205
    invoke-static {}, Lcom/mediatek/boostfwk/BoostFwkFactory;->getInstance()Lcom/mediatek/boostfwk/BoostFwkFactory;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mediatek/boostfwk/BoostFwkFactory;->makeBoostFwkManager()Lcom/mediatek/boostfwk/BoostFwkManager;

    move-result-object v2

    iget-object v3, p0, Landroid/view/Choreographer;->mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    .line 1206
    invoke-virtual {v3, v1}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setAction(I)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v1

    .line 1207
    invoke-virtual {v1, v0}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setBoostStatus(I)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v0

    .line 1205
    invoke-virtual {v2, v0}, Lcom/mediatek/boostfwk/BoostFwkManager;->perfHint(Lcom/mediatek/boostfwk/scenario/BasicScenario;)V

    .line 1211
    :cond_32
    return-void

    .line 1202
    :catchall_33
    move-exception v4

    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V

    .line 1204
    iget-object v2, p0, Landroid/view/Choreographer;->mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    if-eqz v2, :cond_58

    iget-object v2, p0, Landroid/view/Choreographer;->mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    invoke-virtual {v2}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->isListenFrameHint()Z

    move-result v2

    if-eqz v2, :cond_58

    .line 1205
    invoke-static {}, Lcom/mediatek/boostfwk/BoostFwkFactory;->getInstance()Lcom/mediatek/boostfwk/BoostFwkFactory;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mediatek/boostfwk/BoostFwkFactory;->makeBoostFwkManager()Lcom/mediatek/boostfwk/BoostFwkManager;

    move-result-object v2

    iget-object v3, p0, Landroid/view/Choreographer;->mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    .line 1206
    invoke-virtual {v3, v1}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setAction(I)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v1

    .line 1207
    invoke-virtual {v1, v0}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setBoostStatus(I)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v0

    .line 1205
    invoke-virtual {v2, v0}, Lcom/mediatek/boostfwk/BoostFwkManager;->perfHint(Lcom/mediatek/boostfwk/scenario/BasicScenario;)V

    .line 1210
    :cond_58
    throw v4
.end method

.method public static blacklist setFrameDelay(J)V
    .registers 2
    .param p0, "frameDelay"    # J

    .line 450
    sput-wide p0, Landroid/view/Choreographer;->sFrameDelay:J

    .line 451
    return-void
.end method

.method public static greylist-max-o subtractFrameDelay(J)J
    .registers 6
    .param p0, "delayMillis"    # J

    .line 476
    sget-wide v0, Landroid/view/Choreographer;->sFrameDelay:J

    .line 477
    .local v0, "frameDelay":J
    cmp-long v2, p0, v0

    if-gtz v2, :cond_9

    const-wide/16 v2, 0x0

    goto :goto_b

    :cond_9
    sub-long v2, p0, v0

    :goto_b
    return-wide v2
.end method

.method private blacklist traceMessage(Ljava/lang/String;)V
    .registers 4
    .param p1, "msg"    # Ljava/lang/String;

    .line 867
    const-wide/16 v0, 0x8

    invoke-static {v0, v1, p1}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 868
    invoke-static {v0, v1}, Landroid/os/Trace;->traceEnd(J)V

    .line 869
    return-void
.end method

.method private blacklist updateTravesalCount(ILandroid/view/Choreographer$CallbackRecord;)V
    .registers 5
    .param p1, "callbackType"    # I
    .param p2, "callbacks"    # Landroid/view/Choreographer$CallbackRecord;

    .line 1766
    const/4 v0, 0x3

    if-ne p1, v0, :cond_11

    .line 1767
    const/4 v0, 0x0

    .line 1768
    .local v0, "count":I
    move-object v1, p2

    .local v1, "c":Landroid/view/Choreographer$CallbackRecord;
    :goto_5
    if-eqz v1, :cond_c

    .line 1769
    add-int/lit8 v0, v0, 0x1

    .line 1768
    iget-object v1, v1, Landroid/view/Choreographer$CallbackRecord;->next:Landroid/view/Choreographer$CallbackRecord;

    goto :goto_5

    .line 1771
    .end local v1    # "c":Landroid/view/Choreographer$CallbackRecord;
    :cond_c
    iget-object v1, p0, Landroid/view/Choreographer;->mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    invoke-virtual {v1, v0}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setTraversalCallbackCount(I)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    .line 1773
    .end local v0    # "count":I
    :cond_11
    return-void
.end method


# virtual methods
.method greylist-max-o doCallbacks(IJ)V
    .registers 26
    .param p1, "callbackType"    # I
    .param p2, "frameIntervalNanos"    # J

    .line 1082
    move-object/from16 v1, p0

    move/from16 v2, p1

    move-wide/from16 v3, p2

    iget-object v0, v1, Landroid/view/Choreographer;->mFrameData:Landroid/view/Choreographer$FrameData;

    invoke-static {v0}, Landroid/view/Choreographer$FrameData;->-$$Nest$fgetmFrameTimeNanos(Landroid/view/Choreographer$FrameData;)J

    move-result-wide v5

    .line 1084
    .local v5, "frameTimeNanos":J
    iget-boolean v0, v1, Landroid/view/Choreographer;->mPreAnimCallback:Z

    const/4 v7, 0x1

    if-eqz v0, :cond_19

    if-ne v2, v7, :cond_19

    .line 1085
    iget-object v0, v1, Landroid/view/Choreographer;->mPreAnimFrameData:Landroid/view/Choreographer$FrameData;

    invoke-static {v0}, Landroid/view/Choreographer$FrameData;->-$$Nest$fgetmFrameTimeNanos(Landroid/view/Choreographer$FrameData;)J

    move-result-wide v5

    .line 1087
    :cond_19
    iget-object v8, v1, Landroid/view/Choreographer;->mLock:Ljava/lang/Object;

    monitor-enter v8

    .line 1091
    :try_start_1c
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v9

    .line 1092
    .local v9, "now":J
    iget-object v0, v1, Landroid/view/Choreographer;->mCallbackQueues:[Landroid/view/Choreographer$CallbackQueue;

    aget-object v0, v0, v2

    const-wide/32 v11, 0xf4240

    div-long v11, v9, v11

    invoke-virtual {v0, v11, v12}, Landroid/view/Choreographer$CallbackQueue;->extractDueCallbacksLocked(J)Landroid/view/Choreographer$CallbackRecord;

    move-result-object v0
    :try_end_2d
    .catchall {:try_start_1c .. :try_end_2d} :catchall_1d8

    move-object v11, v0

    .line 1094
    .local v11, "callbacks":Landroid/view/Choreographer$CallbackRecord;
    if-nez v11, :cond_32

    .line 1095
    :try_start_30
    monitor-exit v8
    :try_end_31
    .catchall {:try_start_30 .. :try_end_31} :catchall_1dd

    return-void

    .line 1097
    :cond_32
    :try_start_32
    iput-boolean v7, v1, Landroid/view/Choreographer;->mCallbacksRunning:Z

    .line 1107
    const/4 v0, 0x4

    const-wide/16 v12, 0x8

    if-ne v2, v0, :cond_ce

    .line 1108
    sub-long v14, v9, v5

    .line 1109
    .local v14, "jitterNanos":J
    const-string v0, "jitterNanos"

    long-to-int v7, v14

    invoke-static {v12, v13, v0, v7}, Landroid/os/Trace;->traceCounter(JLjava/lang/String;I)V

    .line 1110
    const-wide/16 v16, 0x0

    cmp-long v0, v3, v16

    if-lez v0, :cond_c9

    const-wide/16 v16, 0x2

    mul-long v16, v16, v3

    cmp-long v0, v14, v16

    if-ltz v0, :cond_c9

    .line 1111
    rem-long v16, v14, v3

    add-long v12, v16, v3

    .line 1113
    .local v12, "lastFrameOffset":J
    sget-boolean v0, Landroid/view/Choreographer;->DEBUG_JANK:Z

    if-eqz v0, :cond_9d

    .line 1114
    const-string v0, "Choreographer"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_5e
    .catchall {:try_start_32 .. :try_end_5e} :catchall_1d8

    move-wide/from16 v16, v5

    .end local v5    # "frameTimeNanos":J
    .local v16, "frameTimeNanos":J
    :try_start_60
    const-string v5, "Commit callback delayed by "

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    long-to-float v6, v14

    const v7, 0x358637bd    # 1.0E-6f

    mul-float/2addr v6, v7

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " ms which is more than twice the frame interval of "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    long-to-float v6, v3

    mul-float/2addr v6, v7

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " ms!  Setting frame time to "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    long-to-float v6, v12

    mul-float/2addr v6, v7

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " ms in the past."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1119
    const/4 v5, 0x1

    iput-boolean v5, v1, Landroid/view/Choreographer;->mDebugPrintNextFrameTimeDelta:Z
    :try_end_97
    .catchall {:try_start_60 .. :try_end_97} :catchall_98

    goto :goto_9f

    .line 1131
    .end local v9    # "now":J
    .end local v11    # "callbacks":Landroid/view/Choreographer$CallbackRecord;
    .end local v12    # "lastFrameOffset":J
    .end local v14    # "jitterNanos":J
    :catchall_98
    move-exception v0

    move-wide/from16 v5, v16

    goto/16 :goto_1db

    .line 1113
    .end local v16    # "frameTimeNanos":J
    .restart local v5    # "frameTimeNanos":J
    .restart local v9    # "now":J
    .restart local v11    # "callbacks":Landroid/view/Choreographer$CallbackRecord;
    .restart local v12    # "lastFrameOffset":J
    .restart local v14    # "jitterNanos":J
    :cond_9d
    move-wide/from16 v16, v5

    .line 1121
    .end local v5    # "frameTimeNanos":J
    .restart local v16    # "frameTimeNanos":J
    :goto_9f
    sub-long v5, v9, v12

    .line 1122
    .end local v16    # "frameTimeNanos":J
    .restart local v5    # "frameTimeNanos":J
    :try_start_a1
    iput-wide v5, v1, Landroid/view/Choreographer;->mLastFrameTimeNanos:J

    .line 1124
    iget-boolean v0, v1, Landroid/view/Choreographer;->mPreAnimCallback:Z

    if-eqz v0, :cond_ba

    const/4 v7, 0x1

    if-ne v2, v7, :cond_ba

    .line 1125
    iget-object v0, v1, Landroid/view/Choreographer;->mPreAnimFrameData:Landroid/view/Choreographer$FrameData;

    iget-object v7, v1, Landroid/view/Choreographer;->mDisplayEventReceiver:Landroid/view/Choreographer$FrameDisplayEventReceiver;

    move-wide/from16 v20, v14

    .end local v14    # "jitterNanos":J
    .local v20, "jitterNanos":J
    move-object v14, v0

    move-wide v15, v5

    move-object/from16 v17, v7

    move-wide/from16 v18, v20

    invoke-virtual/range {v14 .. v19}, Landroid/view/Choreographer$FrameData;->update(JLandroid/view/DisplayEventReceiver;J)Landroid/view/Choreographer$FrameTimeline;

    goto :goto_d2

    .line 1124
    .end local v20    # "jitterNanos":J
    .restart local v14    # "jitterNanos":J
    :cond_ba
    move-wide/from16 v20, v14

    .line 1127
    .end local v14    # "jitterNanos":J
    .restart local v20    # "jitterNanos":J
    iget-object v14, v1, Landroid/view/Choreographer;->mFrameData:Landroid/view/Choreographer$FrameData;

    iget-object v0, v1, Landroid/view/Choreographer;->mDisplayEventReceiver:Landroid/view/Choreographer$FrameDisplayEventReceiver;

    move-wide v15, v5

    move-object/from16 v17, v0

    move-wide/from16 v18, v20

    invoke-virtual/range {v14 .. v19}, Landroid/view/Choreographer$FrameData;->update(JLandroid/view/DisplayEventReceiver;J)Landroid/view/Choreographer$FrameTimeline;

    goto :goto_d2

    .line 1110
    .end local v12    # "lastFrameOffset":J
    .end local v20    # "jitterNanos":J
    .restart local v14    # "jitterNanos":J
    :cond_c9
    move-wide/from16 v16, v5

    move-wide/from16 v20, v14

    .end local v5    # "frameTimeNanos":J
    .end local v14    # "jitterNanos":J
    .restart local v16    # "frameTimeNanos":J
    .restart local v20    # "jitterNanos":J
    goto :goto_d0

    .line 1107
    .end local v16    # "frameTimeNanos":J
    .end local v20    # "jitterNanos":J
    .restart local v5    # "frameTimeNanos":J
    :cond_ce
    move-wide/from16 v16, v5

    .line 1131
    .end local v5    # "frameTimeNanos":J
    .end local v9    # "now":J
    .restart local v16    # "frameTimeNanos":J
    :goto_d0
    move-wide/from16 v5, v16

    .end local v16    # "frameTimeNanos":J
    .restart local v5    # "frameTimeNanos":J
    :goto_d2
    monitor-exit v8
    :try_end_d3
    .catchall {:try_start_a1 .. :try_end_d3} :catchall_1dd

    .line 1133
    const/4 v7, 0x0

    :try_start_d4
    sget-object v0, Landroid/view/Choreographer;->CALLBACK_TRACE_TITLES:[Ljava/lang/String;

    aget-object v0, v0, v2

    const-wide/16 v8, 0x8

    invoke-static {v8, v9, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 1135
    iget-object v0, v1, Landroid/view/Choreographer;->mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->isListenFrameHint()Z

    move-result v0

    if-eqz v0, :cond_102

    .line 1136
    invoke-direct {v1, v2, v11}, Landroid/view/Choreographer;->updateTravesalCount(ILandroid/view/Choreographer$CallbackRecord;)V

    .line 1137
    invoke-static {}, Lcom/mediatek/boostfwk/BoostFwkFactory;->getInstance()Lcom/mediatek/boostfwk/BoostFwkFactory;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/BoostFwkFactory;->makeBoostFwkManager()Lcom/mediatek/boostfwk/BoostFwkManager;

    move-result-object v0

    iget-object v8, v1, Landroid/view/Choreographer;->mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    .line 1138
    const/4 v9, 0x1

    invoke-virtual {v8, v9}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setAction(I)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v8

    .line 1139
    invoke-virtual {v8, v7}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setBoostStatus(I)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v8

    .line 1140
    invoke-virtual {v8, v2}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setFrameStep(I)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v8

    .line 1137
    invoke-virtual {v0, v8}, Lcom/mediatek/boostfwk/BoostFwkManager;->perfHint(Lcom/mediatek/boostfwk/scenario/BasicScenario;)V

    .line 1143
    :cond_102
    move-object v0, v11

    .local v0, "c":Landroid/view/Choreographer$CallbackRecord;
    :goto_103
    if-eqz v0, :cond_160

    .line 1144
    sget-boolean v8, Landroid/view/Choreographer;->DEBUG_FRAMES:Z

    if-eqz v8, :cond_14a

    .line 1145
    const-string v8, "Choreographer"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "RunCallback: type="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ", action="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-object v10, v0, Landroid/view/Choreographer$CallbackRecord;->action:Ljava/lang/Object;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ", token="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-object v10, v0, Landroid/view/Choreographer$CallbackRecord;->token:Ljava/lang/Object;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ", latencyMillis="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    .line 1147
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v12

    iget-wide v14, v0, Landroid/view/Choreographer$CallbackRecord;->dueTime:J

    sub-long/2addr v12, v14

    invoke-virtual {v9, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 1145
    invoke-static {v8, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1150
    :cond_14a
    iget-boolean v8, v1, Landroid/view/Choreographer;->mPreAnimCallback:Z

    if-eqz v8, :cond_157

    const/4 v8, 0x1

    if-ne v2, v8, :cond_157

    .line 1151
    iget-object v8, v1, Landroid/view/Choreographer;->mPreAnimFrameData:Landroid/view/Choreographer$FrameData;

    invoke-virtual {v0, v8}, Landroid/view/Choreographer$CallbackRecord;->run(Landroid/view/Choreographer$FrameData;)V

    goto :goto_15c

    .line 1153
    :cond_157
    iget-object v8, v1, Landroid/view/Choreographer;->mFrameData:Landroid/view/Choreographer$FrameData;

    invoke-virtual {v0, v8}, Landroid/view/Choreographer$CallbackRecord;->run(Landroid/view/Choreographer$FrameData;)V

    .line 1143
    :goto_15c
    iget-object v8, v0, Landroid/view/Choreographer$CallbackRecord;->next:Landroid/view/Choreographer$CallbackRecord;
    :try_end_15e
    .catchall {:try_start_d4 .. :try_end_15e} :catchall_19a

    move-object v0, v8

    goto :goto_103

    .line 1157
    .end local v0    # "c":Landroid/view/Choreographer$CallbackRecord;
    :cond_160
    iget-object v8, v1, Landroid/view/Choreographer;->mLock:Ljava/lang/Object;

    monitor-enter v8

    .line 1158
    :try_start_163
    iput-boolean v7, v1, Landroid/view/Choreographer;->mCallbacksRunning:Z

    .line 1160
    :cond_165
    iget-object v0, v11, Landroid/view/Choreographer$CallbackRecord;->next:Landroid/view/Choreographer$CallbackRecord;

    .line 1161
    .local v0, "next":Landroid/view/Choreographer$CallbackRecord;
    invoke-direct {v1, v11}, Landroid/view/Choreographer;->recycleCallbackLocked(Landroid/view/Choreographer$CallbackRecord;)V

    .line 1162
    move-object v11, v0

    .line 1163
    .end local v0    # "next":Landroid/view/Choreographer$CallbackRecord;
    if-nez v11, :cond_165

    .line 1164
    monitor-exit v8
    :try_end_16e
    .catchall {:try_start_163 .. :try_end_16e} :catchall_197

    .line 1166
    iget-object v0, v1, Landroid/view/Choreographer;->mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->isListenFrameHint()Z

    move-result v0

    if-eqz v0, :cond_190

    .line 1167
    invoke-static {}, Lcom/mediatek/boostfwk/BoostFwkFactory;->getInstance()Lcom/mediatek/boostfwk/BoostFwkFactory;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/BoostFwkFactory;->makeBoostFwkManager()Lcom/mediatek/boostfwk/BoostFwkManager;

    move-result-object v0

    iget-object v7, v1, Landroid/view/Choreographer;->mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    .line 1168
    const/4 v8, 0x1

    invoke-virtual {v7, v8}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setAction(I)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v7

    .line 1169
    invoke-virtual {v7, v8}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setBoostStatus(I)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v7

    .line 1170
    invoke-virtual {v7, v2}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setFrameStep(I)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v7

    .line 1167
    invoke-virtual {v0, v7}, Lcom/mediatek/boostfwk/BoostFwkManager;->perfHint(Lcom/mediatek/boostfwk/scenario/BasicScenario;)V

    .line 1173
    :cond_190
    const-wide/16 v7, 0x8

    invoke-static {v7, v8}, Landroid/os/Trace;->traceEnd(J)V

    .line 1174
    nop

    .line 1175
    return-void

    .line 1164
    :catchall_197
    move-exception v0

    :try_start_198
    monitor-exit v8
    :try_end_199
    .catchall {:try_start_198 .. :try_end_199} :catchall_197

    throw v0

    .line 1157
    :catchall_19a
    move-exception v0

    iget-object v9, v1, Landroid/view/Choreographer;->mLock:Ljava/lang/Object;

    monitor-enter v9

    .line 1158
    :try_start_19e
    iput-boolean v7, v1, Landroid/view/Choreographer;->mCallbacksRunning:Z

    .line 1160
    :goto_1a0
    iget-object v7, v11, Landroid/view/Choreographer$CallbackRecord;->next:Landroid/view/Choreographer$CallbackRecord;

    .line 1161
    .local v7, "next":Landroid/view/Choreographer$CallbackRecord;
    invoke-direct {v1, v11}, Landroid/view/Choreographer;->recycleCallbackLocked(Landroid/view/Choreographer$CallbackRecord;)V

    .line 1162
    move-object v11, v7

    .line 1163
    .end local v7    # "next":Landroid/view/Choreographer$CallbackRecord;
    if-nez v11, :cond_1d1

    .line 1164
    monitor-exit v9
    :try_end_1a9
    .catchall {:try_start_19e .. :try_end_1a9} :catchall_1d5

    .line 1166
    iget-object v7, v1, Landroid/view/Choreographer;->mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    invoke-virtual {v7}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->isListenFrameHint()Z

    move-result v7

    if-eqz v7, :cond_1cb

    .line 1167
    invoke-static {}, Lcom/mediatek/boostfwk/BoostFwkFactory;->getInstance()Lcom/mediatek/boostfwk/BoostFwkFactory;

    move-result-object v7

    invoke-virtual {v7}, Lcom/mediatek/boostfwk/BoostFwkFactory;->makeBoostFwkManager()Lcom/mediatek/boostfwk/BoostFwkManager;

    move-result-object v7

    iget-object v8, v1, Landroid/view/Choreographer;->mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    .line 1168
    const/4 v10, 0x1

    invoke-virtual {v8, v10}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setAction(I)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v8

    .line 1169
    invoke-virtual {v8, v10}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setBoostStatus(I)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v8

    .line 1170
    invoke-virtual {v8, v2}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setFrameStep(I)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v8

    .line 1167
    invoke-virtual {v7, v8}, Lcom/mediatek/boostfwk/BoostFwkManager;->perfHint(Lcom/mediatek/boostfwk/scenario/BasicScenario;)V

    .line 1173
    :cond_1cb
    const-wide/16 v7, 0x8

    invoke-static {v7, v8}, Landroid/os/Trace;->traceEnd(J)V

    .line 1174
    throw v0

    .line 1163
    :cond_1d1
    const-wide/16 v7, 0x8

    const/4 v10, 0x1

    goto :goto_1a0

    .line 1164
    :catchall_1d5
    move-exception v0

    :try_start_1d6
    monitor-exit v9
    :try_end_1d7
    .catchall {:try_start_1d6 .. :try_end_1d7} :catchall_1d5

    throw v0

    .line 1131
    .end local v11    # "callbacks":Landroid/view/Choreographer$CallbackRecord;
    :catchall_1d8
    move-exception v0

    move-wide/from16 v16, v5

    :goto_1db
    :try_start_1db
    monitor-exit v8
    :try_end_1dc
    .catchall {:try_start_1db .. :try_end_1dc} :catchall_1dd

    throw v0

    :catchall_1dd
    move-exception v0

    goto :goto_1db
.end method

.method public blacklist doEstimationFrame(J)V
    .registers 9
    .param p1, "frameTimeNano"    # J

    .line 1671
    iget-object v0, p0, Landroid/view/Choreographer;->mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    if-nez v0, :cond_5

    return-void

    .line 1673
    :cond_5
    iget-object v0, p0, Landroid/view/Choreographer;->mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->isDebug()Z

    move-result v0

    .line 1675
    .local v0, "debug":Z
    const-wide/16 v1, 0x8

    :try_start_d
    iget-object v3, p0, Landroid/view/Choreographer;->mVsyncEventData:Landroid/view/DisplayEventReceiver$VsyncEventData;

    const/4 v4, 0x7

    iput v4, v3, Landroid/view/DisplayEventReceiver$VsyncEventData;->frameTimelinesLength:I

    .line 1677
    const/4 v3, 0x1

    iput-boolean v3, p0, Landroid/view/Choreographer;->mIsEstimationFrame:Z

    .line 1678
    if-eqz v0, :cond_1c

    .line 1679
    const-string v3, "M: doframe"

    invoke-static {v1, v2, v3}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 1681
    :cond_1c
    iget-object v3, p0, Landroid/view/Choreographer;->mVsyncEventData:Landroid/view/DisplayEventReceiver$VsyncEventData;

    const/4 v4, 0x0

    invoke-virtual {p0, p1, p2, v4, v3}, Landroid/view/Choreographer;->doFrame(JILandroid/view/DisplayEventReceiver$VsyncEventData;)V

    .line 1682
    iput-boolean v4, p0, Landroid/view/Choreographer;->mIsEstimationFrame:Z
    :try_end_24
    .catch Ljava/lang/RuntimeException; {:try_start_d .. :try_end_24} :catch_29
    .catchall {:try_start_d .. :try_end_24} :catchall_27

    .line 1686
    if-eqz v0, :cond_37

    .line 1687
    goto :goto_34

    .line 1686
    :catchall_27
    move-exception v3

    goto :goto_38

    .line 1683
    :catch_29
    move-exception v3

    .line 1684
    .local v3, "e":Ljava/lang/RuntimeException;
    :try_start_2a
    const-string v4, "Choreographer"

    const-string v5, "doEstimationFrame maybe error."

    invoke-static {v4, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_31
    .catchall {:try_start_2a .. :try_end_31} :catchall_27

    .line 1686
    nop

    .end local v3    # "e":Ljava/lang/RuntimeException;
    if-eqz v0, :cond_37

    .line 1687
    :goto_34
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 1690
    :cond_37
    return-void

    .line 1686
    :goto_38
    if-eqz v0, :cond_3d

    .line 1687
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 1689
    :cond_3d
    throw v3
.end method

.method blacklist doFrame(JILandroid/view/DisplayEventReceiver$VsyncEventData;)V
    .registers 42
    .param p1, "frameTimeNanos"    # J
    .param p3, "frame"    # I
    .param p4, "vsyncEventData"    # Landroid/view/DisplayEventReceiver$VsyncEventData;

    .line 873
    move-object/from16 v1, p0

    move-wide/from16 v5, p1

    move-object/from16 v15, p4

    sget-boolean v0, Lcom/mediatek/view/MbrainDebugManager;->DEBUG_T2:Z

    if-eqz v0, :cond_f

    .line 874
    iget-object v0, v1, Landroid/view/Choreographer;->mMbrainDebugManager:Lcom/mediatek/view/MbrainDebugManager;

    invoke-virtual {v0, v5, v6}, Lcom/mediatek/view/MbrainDebugManager;->onFrameStart(J)V

    .line 877
    :cond_f
    iget-wide v13, v15, Landroid/view/DisplayEventReceiver$VsyncEventData;->frameInterval:J

    .line 878
    .local v13, "frameIntervalNanos":J
    const/4 v2, 0x0

    .line 880
    .local v2, "resynced":Z
    const/4 v11, 0x4

    const/4 v12, 0x0

    const/4 v9, 0x1

    const-wide/16 v7, 0x8

    :try_start_17
    iget-object v0, v1, Landroid/view/Choreographer;->mFrameData:Landroid/view/Choreographer$FrameData;

    invoke-virtual {v0, v5, v6, v15}, Landroid/view/Choreographer$FrameData;->update(JLandroid/view/DisplayEventReceiver$VsyncEventData;)Landroid/view/Choreographer$FrameTimeline;

    move-result-object v0

    move-object v10, v0

    .line 881
    .local v10, "timeline":Landroid/view/Choreographer$FrameTimeline;
    invoke-static {v7, v8}, Landroid/os/Trace;->isTagEnabled(J)Z

    move-result v0
    :try_end_22
    .catchall {:try_start_17 .. :try_end_22} :catchall_6cd

    if-eqz v0, :cond_4a

    .line 882
    :try_start_24
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Choreographer#doFrame "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v10}, Landroid/view/Choreographer$FrameTimeline;->-$$Nest$fgetmVsyncId(Landroid/view/Choreographer$FrameTimeline;)J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v8, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V
    :try_end_3e
    .catchall {:try_start_24 .. :try_end_3e} :catchall_3f

    goto :goto_4a

    .line 1049
    .end local v10    # "timeline":Landroid/view/Choreographer$FrameTimeline;
    :catchall_3f
    move-exception v0

    move-wide v3, v7

    move v10, v12

    move-wide v7, v13

    move/from16 v13, p3

    move v12, v11

    move v11, v9

    move-object v9, v15

    goto/16 :goto_6d6

    .line 885
    .restart local v10    # "timeline":Landroid/view/Choreographer$FrameTimeline;
    :cond_4a
    :goto_4a
    :try_start_4a
    iget-object v3, v1, Landroid/view/Choreographer;->mLock:Ljava/lang/Object;

    monitor-enter v3
    :try_end_4d
    .catchall {:try_start_4a .. :try_end_4d} :catchall_6cd

    .line 887
    :try_start_4d
    iget-object v0, v1, Landroid/view/Choreographer;->mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->isSFPEnable()Z

    move-result v0
    :try_end_53
    .catchall {:try_start_4d .. :try_end_53} :catchall_6b8

    if-eqz v0, :cond_d6

    :try_start_55
    iget-object v0, v1, Landroid/view/Choreographer;->mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->isFling()Z

    move-result v0

    if-eqz v0, :cond_d6

    .line 888
    iget-boolean v0, v1, Landroid/view/Choreographer;->mFrameScheduled:Z

    if-nez v0, :cond_13c

    iget-boolean v0, v1, Landroid/view/Choreographer;->mIsEstimationFrame:Z

    if-nez v0, :cond_13c

    .line 889
    const-string v0, "Frame not scheduled"

    invoke-direct {v1, v0}, Landroid/view/Choreographer;->traceMessage(Ljava/lang/String;)V

    .line 890
    sget-boolean v0, Lcom/mediatek/view/MbrainDebugManager;->DEBUG_T2:Z

    if-eqz v0, :cond_73

    .line 891
    iget-object v0, v1, Landroid/view/Choreographer;->mMbrainDebugManager:Lcom/mediatek/view/MbrainDebugManager;

    invoke-virtual {v0}, Lcom/mediatek/view/MbrainDebugManager;->onFrameEnd()V

    .line 893
    :cond_73
    monitor-exit v3
    :try_end_74
    .catchall {:try_start_55 .. :try_end_74} :catchall_c7

    .line 1049
    invoke-static {}, Landroid/view/animation/AnimationUtils;->unlockAnimationClock()V

    .line 1050
    if-eqz v2, :cond_7c

    .line 1051
    invoke-static {v7, v8}, Landroid/os/Trace;->traceEnd(J)V

    .line 1053
    :cond_7c
    invoke-static {v7, v8}, Landroid/os/Trace;->traceEnd(J)V

    .line 1055
    invoke-static {}, Lcom/mediatek/boostfwk/utils/AnimationTimeUtils;->unlockAnimationClockNanos()V

    .line 1056
    invoke-static {}, Lcom/mediatek/boostfwk/BoostFwkFactory;->getInstance()Lcom/mediatek/boostfwk/BoostFwkFactory;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/BoostFwkFactory;->makeBoostFwkManager()Lcom/mediatek/boostfwk/BoostFwkManager;

    move-result-object v0

    iget-object v3, v1, Landroid/view/Choreographer;->mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    .line 1057
    invoke-virtual {v3, v12}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setAction(I)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v3

    .line 1058
    invoke-virtual {v3, v9}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setBoostStatus(I)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v3

    .line 1059
    invoke-virtual/range {p4 .. p4}, Landroid/view/DisplayEventReceiver$VsyncEventData;->preferredFrameTimeline()Landroid/view/DisplayEventReceiver$VsyncEventData$FrameTimeline;

    move-result-object v4

    iget-wide v7, v4, Landroid/view/DisplayEventReceiver$VsyncEventData$FrameTimeline;->vsyncId:J

    invoke-virtual {v3, v7, v8}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setFrameId(J)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v3

    .line 1056
    invoke-virtual {v0, v3}, Lcom/mediatek/boostfwk/BoostFwkManager;->perfHint(Lcom/mediatek/boostfwk/scenario/BasicScenario;)V

    .line 1060
    iget-object v0, v1, Landroid/view/Choreographer;->mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->isSFPEnable()Z

    move-result v0

    if-eqz v0, :cond_c6

    iget-object v0, v1, Landroid/view/Choreographer;->mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->isFling()Z

    move-result v0

    if-eqz v0, :cond_c6

    .line 1061
    invoke-static {}, Lcom/mediatek/boostfwk/BoostFwkFactory;->getInstance()Lcom/mediatek/boostfwk/BoostFwkFactory;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/BoostFwkFactory;->makeBoostFwkManager()Lcom/mediatek/boostfwk/BoostFwkManager;

    move-result-object v0

    iget-object v3, v1, Landroid/view/Choreographer;->mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    .line 1062
    invoke-virtual {v3, v11}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setAction(I)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v3

    .line 1063
    invoke-virtual {v3, v9}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setBoostStatus(I)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v3

    .line 1061
    invoke-virtual {v0, v3}, Lcom/mediatek/boostfwk/BoostFwkManager;->perfHint(Lcom/mediatek/boostfwk/scenario/BasicScenario;)V

    .line 893
    :cond_c6
    return-void

    .line 1010
    :catchall_c7
    move-exception v0

    move-object/from16 v20, v3

    move-wide v3, v7

    move-object/from16 v32, v10

    move v10, v12

    move-wide v7, v13

    move/from16 v13, p3

    move v12, v11

    move v11, v9

    move-object v9, v15

    goto/16 :goto_6c7

    .line 896
    :cond_d6
    :try_start_d6
    iget-boolean v0, v1, Landroid/view/Choreographer;->mFrameScheduled:Z
    :try_end_d8
    .catchall {:try_start_d6 .. :try_end_d8} :catchall_6b8

    if-nez v0, :cond_13c

    .line 897
    :try_start_da
    const-string v0, "Frame not scheduled"

    invoke-direct {v1, v0}, Landroid/view/Choreographer;->traceMessage(Ljava/lang/String;)V

    .line 898
    sget-boolean v0, Lcom/mediatek/view/MbrainDebugManager;->DEBUG_T2:Z

    if-eqz v0, :cond_e8

    .line 899
    iget-object v0, v1, Landroid/view/Choreographer;->mMbrainDebugManager:Lcom/mediatek/view/MbrainDebugManager;

    invoke-virtual {v0}, Lcom/mediatek/view/MbrainDebugManager;->onFrameEnd()V

    .line 901
    :cond_e8
    monitor-exit v3
    :try_end_e9
    .catchall {:try_start_da .. :try_end_e9} :catchall_c7

    .line 1049
    invoke-static {}, Landroid/view/animation/AnimationUtils;->unlockAnimationClock()V

    .line 1050
    if-eqz v2, :cond_f1

    .line 1051
    invoke-static {v7, v8}, Landroid/os/Trace;->traceEnd(J)V

    .line 1053
    :cond_f1
    invoke-static {v7, v8}, Landroid/os/Trace;->traceEnd(J)V

    .line 1055
    invoke-static {}, Lcom/mediatek/boostfwk/utils/AnimationTimeUtils;->unlockAnimationClockNanos()V

    .line 1056
    invoke-static {}, Lcom/mediatek/boostfwk/BoostFwkFactory;->getInstance()Lcom/mediatek/boostfwk/BoostFwkFactory;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/BoostFwkFactory;->makeBoostFwkManager()Lcom/mediatek/boostfwk/BoostFwkManager;

    move-result-object v0

    iget-object v3, v1, Landroid/view/Choreographer;->mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    .line 1057
    invoke-virtual {v3, v12}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setAction(I)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v3

    .line 1058
    invoke-virtual {v3, v9}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setBoostStatus(I)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v3

    .line 1059
    invoke-virtual/range {p4 .. p4}, Landroid/view/DisplayEventReceiver$VsyncEventData;->preferredFrameTimeline()Landroid/view/DisplayEventReceiver$VsyncEventData$FrameTimeline;

    move-result-object v4

    iget-wide v7, v4, Landroid/view/DisplayEventReceiver$VsyncEventData$FrameTimeline;->vsyncId:J

    invoke-virtual {v3, v7, v8}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setFrameId(J)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v3

    .line 1056
    invoke-virtual {v0, v3}, Lcom/mediatek/boostfwk/BoostFwkManager;->perfHint(Lcom/mediatek/boostfwk/scenario/BasicScenario;)V

    .line 1060
    iget-object v0, v1, Landroid/view/Choreographer;->mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->isSFPEnable()Z

    move-result v0

    if-eqz v0, :cond_13b

    iget-object v0, v1, Landroid/view/Choreographer;->mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->isFling()Z

    move-result v0

    if-eqz v0, :cond_13b

    .line 1061
    invoke-static {}, Lcom/mediatek/boostfwk/BoostFwkFactory;->getInstance()Lcom/mediatek/boostfwk/BoostFwkFactory;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/BoostFwkFactory;->makeBoostFwkManager()Lcom/mediatek/boostfwk/BoostFwkManager;

    move-result-object v0

    iget-object v3, v1, Landroid/view/Choreographer;->mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    .line 1062
    invoke-virtual {v3, v11}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setAction(I)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v3

    .line 1063
    invoke-virtual {v3, v9}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setBoostStatus(I)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v3

    .line 1061
    invoke-virtual {v0, v3}, Lcom/mediatek/boostfwk/BoostFwkManager;->perfHint(Lcom/mediatek/boostfwk/scenario/BasicScenario;)V

    .line 901
    :cond_13b
    return-void

    .line 906
    :cond_13c
    :try_start_13c
    sget-boolean v0, Landroid/view/Choreographer;->DEBUG_JANK:Z
    :try_end_13e
    .catchall {:try_start_13c .. :try_end_13e} :catchall_6b8

    const v16, 0x358637bd    # 1.0E-6f

    if-eqz v0, :cond_17f

    :try_start_143
    iget-boolean v0, v1, Landroid/view/Choreographer;->mDebugPrintNextFrameTimeDelta:Z

    if-eqz v0, :cond_17f

    .line 907
    iput-boolean v12, v1, Landroid/view/Choreographer;->mDebugPrintNextFrameTimeDelta:Z

    .line 908
    const-string v0, "Choreographer"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Frame time delta: "

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-wide v7, v1, Landroid/view/Choreographer;->mLastFrameTimeNanos:J

    sub-long v7, v5, v7

    long-to-float v7, v7

    mul-float v7, v7, v16

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, " ms"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_16e
    .catchall {:try_start_143 .. :try_end_16e} :catchall_16f

    goto :goto_17f

    .line 1010
    :catchall_16f
    move-exception v0

    move-object/from16 v20, v3

    move-object/from16 v32, v10

    move v10, v12

    move-wide v7, v13

    move-object v9, v15

    const-wide/16 v3, 0x8

    move/from16 v13, p3

    move v12, v11

    const/4 v11, 0x1

    goto/16 :goto_6c7

    .line 912
    :cond_17f
    :goto_17f
    move-object/from16 v20, v3

    move-wide/from16 v3, p1

    .line 913
    .local v3, "intendedFrameTimeNanos":J
    :try_start_183
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v7
    :try_end_187
    .catchall {:try_start_183 .. :try_end_187} :catchall_6ab

    move-wide/from16 v21, v7

    .line 914
    .local v21, "startNanos":J
    sub-long v7, v21, v5

    .line 915
    .local v7, "jitterNanos":J
    cmp-long v0, v7, v13

    const-wide/16 v29, 0x0

    if-ltz v0, :cond_2a1

    .line 916
    move-wide/from16 v5, v21

    .line 917
    .end local p1    # "frameTimeNanos":J
    .local v5, "frameTimeNanos":J
    cmp-long v0, v13, v29

    if-nez v0, :cond_1b0

    .line 918
    :try_start_197
    const-string v0, "Choreographer"

    const-string v9, "Vsync data empty due to timeout"

    invoke-static {v0, v9}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_19e
    .catchall {:try_start_197 .. :try_end_19e} :catchall_1a2

    move-object/from16 v31, v10

    goto/16 :goto_24a

    .line 1010
    .end local v3    # "intendedFrameTimeNanos":J
    .end local v7    # "jitterNanos":J
    .end local v21    # "startNanos":J
    :catchall_1a2
    move-exception v0

    move-object/from16 v32, v10

    move v10, v12

    move-wide v7, v13

    move-object v9, v15

    const-wide/16 v3, 0x8

    move/from16 v13, p3

    move v12, v11

    const/4 v11, 0x1

    goto/16 :goto_6c7

    .line 920
    .restart local v3    # "intendedFrameTimeNanos":J
    .restart local v7    # "jitterNanos":J
    .restart local v21    # "startNanos":J
    :cond_1b0
    :try_start_1b0
    rem-long v23, v7, v13
    :try_end_1b2
    .catchall {:try_start_1b0 .. :try_end_1b2} :catchall_291

    move-wide/from16 p1, v23

    .line 921
    .local p1, "lastFrameOffset":J
    move-wide/from16 v11, p1

    .end local p1    # "lastFrameOffset":J
    .local v11, "lastFrameOffset":J
    sub-long/2addr v5, v11

    .line 922
    :try_start_1b7
    div-long v23, v7, v13

    move-wide/from16 p1, v23

    .line 923
    .local p1, "skippedFrames":J
    sget v0, Landroid/view/Choreographer;->SKIPPED_FRAME_WARNING_LIMIT:I
    :try_end_1bd
    .catchall {:try_start_1b7 .. :try_end_1bd} :catchall_27f

    move-wide/from16 v23, v5

    .end local v5    # "frameTimeNanos":J
    .local v23, "frameTimeNanos":J
    int-to-long v5, v0

    move-object/from16 v31, v10

    move-wide/from16 v9, p1

    .end local v10    # "timeline":Landroid/view/Choreographer$FrameTimeline;
    .end local p1    # "skippedFrames":J
    .local v9, "skippedFrames":J
    .local v31, "timeline":Landroid/view/Choreographer$FrameTimeline;
    cmp-long v0, v9, v5

    if-ltz v0, :cond_1ff

    .line 925
    :try_start_1c8
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Skipped "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " frames!  The application may be doing too much work on its main thread."

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 928
    .local v0, "reason":Ljava/lang/String;
    const-string v5, "Choreographer"

    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 929
    const-wide/16 v5, 0x64

    cmp-long v25, v9, v5

    if-gez v25, :cond_1f7

    const-wide/16 v25, 0x3c

    cmp-long v25, v9, v25

    if-lez v25, :cond_1f7

    .line 930
    long-to-int v5, v9

    invoke-static {v0, v5}, Lcom/journey/system/SystemLagEvent;->dataSmartEvent(Ljava/lang/String;I)V

    goto :goto_1ff

    .line 931
    :cond_1f7
    cmp-long v5, v9, v5

    if-ltz v5, :cond_1ff

    .line 932
    long-to-int v5, v9

    invoke-static {v0, v5}, Lcom/journey/system/SystemLagEvent;->reportSystemPerformance(Ljava/lang/String;I)V

    .line 936
    .end local v0    # "reason":Ljava/lang/String;
    :cond_1ff
    :goto_1ff
    sget-boolean v0, Landroid/view/Choreographer;->DEBUG_JANK:Z

    if-eqz v0, :cond_248

    .line 937
    const-string v0, "Choreographer"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Missed vsync by "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    long-to-float v6, v7

    mul-float v6, v6, v16

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " ms which is more than the frame interval of "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    long-to-float v6, v13

    mul-float v6, v6, v16

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " ms!  Skipping "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " frames and setting frame time to "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    long-to-float v6, v11

    mul-float v6, v6, v16

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " ms in the past."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_248
    .catchall {:try_start_1c8 .. :try_end_248} :catchall_26f

    .line 945
    .end local v9    # "skippedFrames":J
    .end local v11    # "lastFrameOffset":J
    :cond_248
    move-wide/from16 v5, v23

    .end local v23    # "frameTimeNanos":J
    .restart local v5    # "frameTimeNanos":J
    :goto_24a
    :try_start_24a
    iget-object v0, v1, Landroid/view/Choreographer;->mFrameData:Landroid/view/Choreographer$FrameData;

    iget-object v9, v1, Landroid/view/Choreographer;->mDisplayEventReceiver:Landroid/view/Choreographer$FrameDisplayEventReceiver;

    move-object/from16 v23, v0

    move-wide/from16 v24, v5

    move-object/from16 v26, v9

    move-wide/from16 v27, v7

    invoke-virtual/range {v23 .. v28}, Landroid/view/Choreographer$FrameData;->update(JLandroid/view/DisplayEventReceiver;J)Landroid/view/Choreographer$FrameTimeline;

    move-result-object v0
    :try_end_25a
    .catchall {:try_start_24a .. :try_end_25a} :catchall_261

    move-object v10, v0

    .line 947
    .end local v31    # "timeline":Landroid/view/Choreographer$FrameTimeline;
    .restart local v10    # "timeline":Landroid/view/Choreographer$FrameTimeline;
    const/4 v2, 0x1

    move/from16 v31, v2

    move-object/from16 v32, v10

    goto :goto_2a7

    .line 1010
    .end local v3    # "intendedFrameTimeNanos":J
    .end local v7    # "jitterNanos":J
    .end local v10    # "timeline":Landroid/view/Choreographer$FrameTimeline;
    .end local v21    # "startNanos":J
    .restart local v31    # "timeline":Landroid/view/Choreographer$FrameTimeline;
    :catchall_261
    move-exception v0

    move-wide v7, v13

    move-object v9, v15

    move-object/from16 v32, v31

    const-wide/16 v3, 0x8

    const/4 v10, 0x0

    const/4 v11, 0x1

    const/4 v12, 0x4

    move/from16 v13, p3

    goto/16 :goto_6c7

    .end local v5    # "frameTimeNanos":J
    .restart local v23    # "frameTimeNanos":J
    :catchall_26f
    move-exception v0

    move-wide v7, v13

    move-object v9, v15

    move-wide/from16 v5, v23

    move-object/from16 v32, v31

    const-wide/16 v3, 0x8

    const/4 v10, 0x0

    const/4 v11, 0x1

    const/4 v12, 0x4

    move/from16 v13, p3

    goto/16 :goto_6c7

    .end local v23    # "frameTimeNanos":J
    .end local v31    # "timeline":Landroid/view/Choreographer$FrameTimeline;
    .restart local v5    # "frameTimeNanos":J
    .restart local v10    # "timeline":Landroid/view/Choreographer$FrameTimeline;
    :catchall_27f
    move-exception v0

    move-wide/from16 v23, v5

    move-object/from16 v31, v10

    move-wide v7, v13

    move-object v9, v15

    move-object/from16 v32, v31

    const-wide/16 v3, 0x8

    const/4 v10, 0x0

    const/4 v11, 0x1

    const/4 v12, 0x4

    move/from16 v13, p3

    .end local v5    # "frameTimeNanos":J
    .end local v10    # "timeline":Landroid/view/Choreographer$FrameTimeline;
    .restart local v23    # "frameTimeNanos":J
    .restart local v31    # "timeline":Landroid/view/Choreographer$FrameTimeline;
    goto/16 :goto_6c7

    .end local v23    # "frameTimeNanos":J
    .end local v31    # "timeline":Landroid/view/Choreographer$FrameTimeline;
    .restart local v5    # "frameTimeNanos":J
    .restart local v10    # "timeline":Landroid/view/Choreographer$FrameTimeline;
    :catchall_291
    move-exception v0

    move-object/from16 v31, v10

    move-wide v7, v13

    move-object v9, v15

    move-object/from16 v32, v31

    const-wide/16 v3, 0x8

    const/4 v10, 0x0

    const/4 v11, 0x1

    const/4 v12, 0x4

    move/from16 v13, p3

    .end local v10    # "timeline":Landroid/view/Choreographer$FrameTimeline;
    .restart local v31    # "timeline":Landroid/view/Choreographer$FrameTimeline;
    goto/16 :goto_6c7

    .line 915
    .end local v5    # "frameTimeNanos":J
    .end local v31    # "timeline":Landroid/view/Choreographer$FrameTimeline;
    .restart local v3    # "intendedFrameTimeNanos":J
    .restart local v7    # "jitterNanos":J
    .restart local v10    # "timeline":Landroid/view/Choreographer$FrameTimeline;
    .restart local v21    # "startNanos":J
    .local p1, "frameTimeNanos":J
    :cond_2a1
    move-object/from16 v31, v10

    .end local v10    # "timeline":Landroid/view/Choreographer$FrameTimeline;
    .restart local v31    # "timeline":Landroid/view/Choreographer$FrameTimeline;
    move-object/from16 v32, v31

    move/from16 v31, v2

    .line 951
    .end local v2    # "resynced":Z
    .end local p1    # "frameTimeNanos":J
    .restart local v5    # "frameTimeNanos":J
    .local v31, "resynced":Z
    .local v32, "timeline":Landroid/view/Choreographer$FrameTimeline;
    :goto_2a7
    :try_start_2a7
    iget-object v0, v1, Landroid/view/Choreographer;->mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->isSFPEnable()Z

    move-result v0
    :try_end_2ad
    .catchall {:try_start_2a7 .. :try_end_2ad} :catchall_69e

    if-eqz v0, :cond_326

    :try_start_2af
    iget-object v0, v1, Landroid/view/Choreographer;->mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->isFling()Z

    move-result v0

    if-eqz v0, :cond_326

    .line 952
    invoke-static {}, Lcom/mediatek/boostfwk/BoostFwkFactory;->getInstance()Lcom/mediatek/boostfwk/BoostFwkFactory;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/BoostFwkFactory;->makeBoostFwkManager()Lcom/mediatek/boostfwk/BoostFwkManager;

    move-result-object v0

    iget-object v2, v1, Landroid/view/Choreographer;->mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    .line 953
    const/4 v9, 0x4

    invoke-virtual {v2, v9}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setAction(I)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v2

    .line 954
    invoke-virtual {v2, v1}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setChoreographer(Landroid/view/Choreographer;)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v2

    iget-object v9, v1, Landroid/view/Choreographer;->mFrameData:Landroid/view/Choreographer$FrameData;

    .line 955
    invoke-virtual {v2, v9}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setFrameData(Landroid/view/Choreographer$FrameData;)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v2

    .line 956
    invoke-virtual {v2, v5, v6}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setOrigFrameTimeNano(J)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v2

    .line 957
    const/4 v9, 0x0

    invoke-virtual {v2, v9}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setBoostStatus(I)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v2

    .line 958
    invoke-virtual/range {p4 .. p4}, Landroid/view/DisplayEventReceiver$VsyncEventData;->preferredFrameTimeline()Landroid/view/DisplayEventReceiver$VsyncEventData$FrameTimeline;

    move-result-object v9

    iget-wide v9, v9, Landroid/view/DisplayEventReceiver$VsyncEventData$FrameTimeline;->vsyncId:J

    invoke-virtual {v2, v9, v10}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setFrameId(J)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v2

    .line 952
    invoke-virtual {v0, v2}, Lcom/mediatek/boostfwk/BoostFwkManager;->perfHint(Lcom/mediatek/boostfwk/scenario/BasicScenario;)V

    .line 959
    iget-object v0, v1, Landroid/view/Choreographer;->mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->getFrameTimeResult()J

    move-result-wide v9
    :try_end_2ec
    .catchall {:try_start_2af .. :try_end_2ec} :catchall_318

    .line 960
    .local v9, "updateFrameTimeNanos":J
    cmp-long v0, v9, v29

    if-lez v0, :cond_312

    .line 961
    move-wide/from16 v24, v9

    .line 962
    .end local v5    # "frameTimeNanos":J
    .local v24, "frameTimeNanos":J
    :try_start_2f2
    iget-object v0, v1, Landroid/view/Choreographer;->mFrameData:Landroid/view/Choreographer$FrameData;

    iget-object v2, v1, Landroid/view/Choreographer;->mDisplayEventReceiver:Landroid/view/Choreographer$FrameDisplayEventReceiver;

    move-object/from16 v23, v0

    move-object/from16 v26, v2

    move-wide/from16 v27, v7

    invoke-virtual/range {v23 .. v28}, Landroid/view/Choreographer$FrameData;->update(JLandroid/view/DisplayEventReceiver;J)Landroid/view/Choreographer$FrameTimeline;
    :try_end_2ff
    .catchall {:try_start_2f2 .. :try_end_2ff} :catchall_302

    move-wide/from16 v5, v24

    goto :goto_312

    .line 1010
    .end local v3    # "intendedFrameTimeNanos":J
    .end local v7    # "jitterNanos":J
    .end local v9    # "updateFrameTimeNanos":J
    .end local v21    # "startNanos":J
    :catchall_302
    move-exception v0

    move-wide v7, v13

    move-object v9, v15

    move-wide/from16 v5, v24

    move/from16 v2, v31

    const-wide/16 v3, 0x8

    const/4 v10, 0x0

    const/4 v11, 0x1

    const/4 v12, 0x4

    move/from16 v13, p3

    goto/16 :goto_6c7

    .line 964
    .end local v24    # "frameTimeNanos":J
    .restart local v3    # "intendedFrameTimeNanos":J
    .restart local v5    # "frameTimeNanos":J
    .restart local v7    # "jitterNanos":J
    .restart local v9    # "updateFrameTimeNanos":J
    .restart local v21    # "startNanos":J
    :cond_312
    :goto_312
    :try_start_312
    iget-object v0, v1, Landroid/view/Choreographer;->mFrameData:Landroid/view/Choreographer$FrameData;

    iput-object v0, v1, Landroid/view/Choreographer;->mPreAnimFrameData:Landroid/view/Choreographer$FrameData;
    :try_end_316
    .catchall {:try_start_312 .. :try_end_316} :catchall_318

    move-wide v11, v5

    goto :goto_327

    .line 1010
    .end local v3    # "intendedFrameTimeNanos":J
    .end local v7    # "jitterNanos":J
    .end local v9    # "updateFrameTimeNanos":J
    .end local v21    # "startNanos":J
    :catchall_318
    move-exception v0

    move-wide v7, v13

    move-object v9, v15

    move/from16 v2, v31

    const-wide/16 v3, 0x8

    const/4 v10, 0x0

    const/4 v11, 0x1

    const/4 v12, 0x4

    move/from16 v13, p3

    goto/16 :goto_6c7

    .line 968
    .restart local v3    # "intendedFrameTimeNanos":J
    .restart local v7    # "jitterNanos":J
    .restart local v21    # "startNanos":J
    :cond_326
    move-wide v11, v5

    .end local v5    # "frameTimeNanos":J
    .local v11, "frameTimeNanos":J
    :goto_327
    :try_start_327
    iget-wide v5, v1, Landroid/view/Choreographer;->mLastFrameTimeNanos:J
    :try_end_329
    .catchall {:try_start_327 .. :try_end_329} :catchall_690

    cmp-long v0, v11, v5

    if-gez v0, :cond_3b5

    .line 969
    :try_start_32d
    sget-boolean v0, Landroid/view/Choreographer;->DEBUG_JANK:Z

    if-eqz v0, :cond_338

    .line 970
    const-string v0, "Choreographer"

    const-string v2, "Frame time appears to be going backwards.  May be due to a previously skipped frame.  Waiting for next vsync."

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 973
    :cond_338
    const-string v0, "Frame time goes backward"

    invoke-direct {v1, v0}, Landroid/view/Choreographer;->traceMessage(Ljava/lang/String;)V

    .line 974
    invoke-direct/range {p0 .. p0}, Landroid/view/Choreographer;->scheduleVsyncLocked()V

    .line 975
    sget-boolean v0, Lcom/mediatek/view/MbrainDebugManager;->DEBUG_T2:Z

    if-eqz v0, :cond_349

    .line 976
    iget-object v0, v1, Landroid/view/Choreographer;->mMbrainDebugManager:Lcom/mediatek/view/MbrainDebugManager;

    invoke-virtual {v0}, Lcom/mediatek/view/MbrainDebugManager;->onFrameEnd()V

    .line 978
    :cond_349
    monitor-exit v20
    :try_end_34a
    .catchall {:try_start_32d .. :try_end_34a} :catchall_3a6

    .line 1049
    invoke-static {}, Landroid/view/animation/AnimationUtils;->unlockAnimationClock()V

    .line 1050
    if-eqz v31, :cond_355

    .line 1051
    const-wide/16 v5, 0x8

    invoke-static {v5, v6}, Landroid/os/Trace;->traceEnd(J)V

    goto :goto_357

    .line 1050
    :cond_355
    const-wide/16 v5, 0x8

    .line 1053
    :goto_357
    invoke-static {v5, v6}, Landroid/os/Trace;->traceEnd(J)V

    .line 1055
    invoke-static {}, Lcom/mediatek/boostfwk/utils/AnimationTimeUtils;->unlockAnimationClockNanos()V

    .line 1056
    invoke-static {}, Lcom/mediatek/boostfwk/BoostFwkFactory;->getInstance()Lcom/mediatek/boostfwk/BoostFwkFactory;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/BoostFwkFactory;->makeBoostFwkManager()Lcom/mediatek/boostfwk/BoostFwkManager;

    move-result-object v0

    iget-object v2, v1, Landroid/view/Choreographer;->mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    .line 1057
    const/4 v5, 0x0

    invoke-virtual {v2, v5}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setAction(I)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v2

    .line 1058
    const/4 v5, 0x1

    invoke-virtual {v2, v5}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setBoostStatus(I)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v2

    .line 1059
    invoke-virtual/range {p4 .. p4}, Landroid/view/DisplayEventReceiver$VsyncEventData;->preferredFrameTimeline()Landroid/view/DisplayEventReceiver$VsyncEventData$FrameTimeline;

    move-result-object v5

    iget-wide v5, v5, Landroid/view/DisplayEventReceiver$VsyncEventData$FrameTimeline;->vsyncId:J

    invoke-virtual {v2, v5, v6}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setFrameId(J)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v2

    .line 1056
    invoke-virtual {v0, v2}, Lcom/mediatek/boostfwk/BoostFwkManager;->perfHint(Lcom/mediatek/boostfwk/scenario/BasicScenario;)V

    .line 1060
    iget-object v0, v1, Landroid/view/Choreographer;->mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->isSFPEnable()Z

    move-result v0

    if-eqz v0, :cond_3a5

    iget-object v0, v1, Landroid/view/Choreographer;->mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->isFling()Z

    move-result v0

    if-eqz v0, :cond_3a5

    .line 1061
    invoke-static {}, Lcom/mediatek/boostfwk/BoostFwkFactory;->getInstance()Lcom/mediatek/boostfwk/BoostFwkFactory;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/BoostFwkFactory;->makeBoostFwkManager()Lcom/mediatek/boostfwk/BoostFwkManager;

    move-result-object v0

    iget-object v2, v1, Landroid/view/Choreographer;->mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    .line 1062
    const/4 v5, 0x4

    invoke-virtual {v2, v5}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setAction(I)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v2

    .line 1063
    const/4 v5, 0x1

    invoke-virtual {v2, v5}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setBoostStatus(I)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v2

    .line 1061
    invoke-virtual {v0, v2}, Lcom/mediatek/boostfwk/BoostFwkManager;->perfHint(Lcom/mediatek/boostfwk/scenario/BasicScenario;)V

    .line 978
    :cond_3a5
    return-void

    .line 1010
    .end local v3    # "intendedFrameTimeNanos":J
    .end local v7    # "jitterNanos":J
    .end local v21    # "startNanos":J
    :catchall_3a6
    move-exception v0

    move-wide v5, v11

    move-wide v7, v13

    move-object v9, v15

    move/from16 v2, v31

    const-wide/16 v3, 0x8

    const/4 v10, 0x0

    const/4 v11, 0x1

    const/4 v12, 0x4

    move/from16 v13, p3

    goto/16 :goto_6c7

    .line 981
    .restart local v3    # "intendedFrameTimeNanos":J
    .restart local v7    # "jitterNanos":J
    .restart local v21    # "startNanos":J
    :cond_3b5
    :try_start_3b5
    iget v0, v1, Landroid/view/Choreographer;->mFPSDivisor:I
    :try_end_3b7
    .catchall {:try_start_3b5 .. :try_end_3b7} :catchall_690

    const/4 v2, 0x1

    if-le v0, v2, :cond_45a

    .line 982
    :try_start_3ba
    iget-wide v5, v1, Landroid/view/Choreographer;->mLastFrameTimeNanos:J

    sub-long v5, v11, v5

    .line 983
    .local v5, "timeSinceVsync":J
    iget v0, v1, Landroid/view/Choreographer;->mFPSDivisor:I

    int-to-long v9, v0

    mul-long/2addr v9, v13

    cmp-long v0, v5, v9

    if-gez v0, :cond_438

    cmp-long v0, v5, v29

    if-lez v0, :cond_438

    .line 984
    const-string v0, "Frame skipped due to FPSDivisor"

    invoke-direct {v1, v0}, Landroid/view/Choreographer;->traceMessage(Ljava/lang/String;)V

    .line 985
    invoke-direct/range {p0 .. p0}, Landroid/view/Choreographer;->scheduleVsyncLocked()V

    .line 986
    sget-boolean v0, Lcom/mediatek/view/MbrainDebugManager;->DEBUG_T2:Z
    :try_end_3d4
    .catchall {:try_start_3ba .. :try_end_3d4} :catchall_441

    if-eqz v0, :cond_3db

    .line 987
    :try_start_3d6
    iget-object v0, v1, Landroid/view/Choreographer;->mMbrainDebugManager:Lcom/mediatek/view/MbrainDebugManager;

    invoke-virtual {v0}, Lcom/mediatek/view/MbrainDebugManager;->onFrameEnd()V
    :try_end_3db
    .catchall {:try_start_3d6 .. :try_end_3db} :catchall_3a6

    .line 989
    :cond_3db
    :try_start_3db
    monitor-exit v20
    :try_end_3dc
    .catchall {:try_start_3db .. :try_end_3dc} :catchall_441

    .line 1049
    invoke-static {}, Landroid/view/animation/AnimationUtils;->unlockAnimationClock()V

    .line 1050
    if-eqz v31, :cond_3e7

    .line 1051
    const-wide/16 v9, 0x8

    invoke-static {v9, v10}, Landroid/os/Trace;->traceEnd(J)V

    goto :goto_3e9

    .line 1050
    :cond_3e7
    const-wide/16 v9, 0x8

    .line 1053
    :goto_3e9
    invoke-static {v9, v10}, Landroid/os/Trace;->traceEnd(J)V

    .line 1055
    invoke-static {}, Lcom/mediatek/boostfwk/utils/AnimationTimeUtils;->unlockAnimationClockNanos()V

    .line 1056
    invoke-static {}, Lcom/mediatek/boostfwk/BoostFwkFactory;->getInstance()Lcom/mediatek/boostfwk/BoostFwkFactory;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/BoostFwkFactory;->makeBoostFwkManager()Lcom/mediatek/boostfwk/BoostFwkManager;

    move-result-object v0

    iget-object v2, v1, Landroid/view/Choreographer;->mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    .line 1057
    const/4 v9, 0x0

    invoke-virtual {v2, v9}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setAction(I)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v2

    .line 1058
    const/4 v9, 0x1

    invoke-virtual {v2, v9}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setBoostStatus(I)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v2

    .line 1059
    invoke-virtual/range {p4 .. p4}, Landroid/view/DisplayEventReceiver$VsyncEventData;->preferredFrameTimeline()Landroid/view/DisplayEventReceiver$VsyncEventData$FrameTimeline;

    move-result-object v9

    iget-wide v9, v9, Landroid/view/DisplayEventReceiver$VsyncEventData$FrameTimeline;->vsyncId:J

    invoke-virtual {v2, v9, v10}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setFrameId(J)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v2

    .line 1056
    invoke-virtual {v0, v2}, Lcom/mediatek/boostfwk/BoostFwkManager;->perfHint(Lcom/mediatek/boostfwk/scenario/BasicScenario;)V

    .line 1060
    iget-object v0, v1, Landroid/view/Choreographer;->mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->isSFPEnable()Z

    move-result v0

    if-eqz v0, :cond_437

    iget-object v0, v1, Landroid/view/Choreographer;->mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->isFling()Z

    move-result v0

    if-eqz v0, :cond_437

    .line 1061
    invoke-static {}, Lcom/mediatek/boostfwk/BoostFwkFactory;->getInstance()Lcom/mediatek/boostfwk/BoostFwkFactory;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/BoostFwkFactory;->makeBoostFwkManager()Lcom/mediatek/boostfwk/BoostFwkManager;

    move-result-object v0

    iget-object v2, v1, Landroid/view/Choreographer;->mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    .line 1062
    const/4 v9, 0x4

    invoke-virtual {v2, v9}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setAction(I)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v2

    .line 1063
    const/4 v9, 0x1

    invoke-virtual {v2, v9}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setBoostStatus(I)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v2

    .line 1061
    invoke-virtual {v0, v2}, Lcom/mediatek/boostfwk/BoostFwkManager;->perfHint(Lcom/mediatek/boostfwk/scenario/BasicScenario;)V

    .line 989
    :cond_437
    return-void

    .line 983
    :cond_438
    const-wide/16 v9, 0x8

    const/16 v17, 0x4

    const/16 v18, 0x0

    const/16 v19, 0x1

    goto :goto_462

    .line 1010
    .end local v3    # "intendedFrameTimeNanos":J
    .end local v5    # "timeSinceVsync":J
    .end local v7    # "jitterNanos":J
    .end local v21    # "startNanos":J
    :catchall_441
    move-exception v0

    const-wide/16 v9, 0x8

    const/16 v17, 0x4

    const/16 v18, 0x0

    const/16 v19, 0x1

    move-wide v3, v9

    move-wide v5, v11

    move-wide v7, v13

    move-object v9, v15

    move/from16 v12, v17

    move/from16 v10, v18

    move/from16 v11, v19

    move/from16 v2, v31

    move/from16 v13, p3

    goto/16 :goto_6c7

    .line 981
    .restart local v3    # "intendedFrameTimeNanos":J
    .restart local v7    # "jitterNanos":J
    .restart local v21    # "startNanos":J
    :cond_45a
    move/from16 v19, v2

    const-wide/16 v9, 0x8

    const/16 v17, 0x4

    const/16 v18, 0x0

    .line 993
    :goto_462
    :try_start_462
    iget-object v2, v1, Landroid/view/Choreographer;->mFrameInfo:Landroid/graphics/FrameInfo;

    .line 994
    invoke-virtual/range {p4 .. p4}, Landroid/view/DisplayEventReceiver$VsyncEventData;->preferredFrameTimeline()Landroid/view/DisplayEventReceiver$VsyncEventData$FrameTimeline;

    move-result-object v0

    iget-wide v5, v0, Landroid/view/DisplayEventReceiver$VsyncEventData$FrameTimeline;->vsyncId:J

    .line 995
    invoke-virtual/range {p4 .. p4}, Landroid/view/DisplayEventReceiver$VsyncEventData;->preferredFrameTimeline()Landroid/view/DisplayEventReceiver$VsyncEventData$FrameTimeline;

    move-result-object v0
    :try_end_46e
    .catchall {:try_start_462 .. :try_end_46e} :catchall_684

    :try_start_46e
    iget-wide v9, v0, Landroid/view/DisplayEventReceiver$VsyncEventData$FrameTimeline;->deadline:J
    :try_end_470
    .catchall {:try_start_46e .. :try_end_470} :catchall_677

    move-wide/from16 v23, v13

    .end local v13    # "frameIntervalNanos":J
    .local v23, "frameIntervalNanos":J
    :try_start_472
    iget-wide v13, v15, Landroid/view/DisplayEventReceiver$VsyncEventData;->frameInterval:J
    :try_end_474
    .catchall {:try_start_472 .. :try_end_474} :catchall_664

    .line 993
    move-wide/from16 v25, v5

    move-wide v5, v11

    move-wide/from16 v27, v7

    const-wide/16 v29, 0x8

    .end local v7    # "jitterNanos":J
    .local v27, "jitterNanos":J
    move-wide/from16 v7, v25

    move-wide/from16 v33, v11

    move/from16 v15, v18

    .end local v11    # "frameTimeNanos":J
    .local v33, "frameTimeNanos":J
    move-wide/from16 v11, v21

    move-wide/from16 v35, v23

    .end local v23    # "frameIntervalNanos":J
    .local v35, "frameIntervalNanos":J
    :try_start_485
    invoke-virtual/range {v2 .. v14}, Landroid/graphics/FrameInfo;->setVsync(JJJJJJ)V

    .line 998
    iget-object v0, v1, Landroid/view/Choreographer;->mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->isSFPEnable()Z

    move-result v0
    :try_end_48e
    .catchall {:try_start_485 .. :try_end_48e} :catchall_652

    if-eqz v0, :cond_4b1

    :try_start_490
    iget-object v0, v1, Landroid/view/Choreographer;->mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->isFling()Z

    move-result v0

    if-eqz v0, :cond_4b1

    .line 999
    iget-boolean v0, v1, Landroid/view/Choreographer;->mIsEstimationFrame:Z

    if-nez v0, :cond_4b3

    .line 1000
    iput-boolean v15, v1, Landroid/view/Choreographer;->mFrameScheduled:Z
    :try_end_49e
    .catchall {:try_start_490 .. :try_end_49e} :catchall_49f

    goto :goto_4b3

    .line 1010
    .end local v3    # "intendedFrameTimeNanos":J
    .end local v21    # "startNanos":J
    .end local v27    # "jitterNanos":J
    :catchall_49f
    move-exception v0

    move/from16 v13, p3

    move-object/from16 v9, p4

    move v10, v15

    move-wide/from16 v3, v29

    move/from16 v2, v31

    move-wide/from16 v5, v33

    move-wide/from16 v7, v35

    const/4 v11, 0x1

    const/4 v12, 0x4

    goto/16 :goto_6c7

    .line 1004
    .restart local v3    # "intendedFrameTimeNanos":J
    .restart local v21    # "startNanos":J
    .restart local v27    # "jitterNanos":J
    :cond_4b1
    :try_start_4b1
    iput-boolean v15, v1, Landroid/view/Choreographer;->mFrameScheduled:Z
    :try_end_4b3
    .catchall {:try_start_4b1 .. :try_end_4b3} :catchall_652

    .line 1007
    :cond_4b3
    :goto_4b3
    move-wide/from16 v5, v33

    .end local v33    # "frameTimeNanos":J
    .local v5, "frameTimeNanos":J
    :try_start_4b5
    iput-wide v5, v1, Landroid/view/Choreographer;->mLastFrameTimeNanos:J
    :try_end_4b7
    .catchall {:try_start_4b5 .. :try_end_4b7} :catchall_642

    .line 1008
    move-wide/from16 v7, v35

    .end local v35    # "frameIntervalNanos":J
    .local v7, "frameIntervalNanos":J
    :try_start_4b9
    iput-wide v7, v1, Landroid/view/Choreographer;->mLastFrameIntervalNanos:J

    .line 1009
    iget-object v0, v1, Landroid/view/Choreographer;->mLastVsyncEventData:Landroid/view/DisplayEventReceiver$VsyncEventData;
    :try_end_4bd
    .catchall {:try_start_4b9 .. :try_end_4bd} :catchall_634

    move-object/from16 v9, p4

    move v10, v15

    :try_start_4c0
    invoke-virtual {v0, v9}, Landroid/view/DisplayEventReceiver$VsyncEventData;->copyFrom(Landroid/view/DisplayEventReceiver$VsyncEventData;)V

    .line 1010
    .end local v3    # "intendedFrameTimeNanos":J
    .end local v27    # "jitterNanos":J
    monitor-exit v20
    :try_end_4c4
    .catchall {:try_start_4c0 .. :try_end_4c4} :catchall_630

    .line 1012
    if-eqz v31, :cond_4fe

    :try_start_4c6
    invoke-static/range {v29 .. v30}, Landroid/os/Trace;->isTagEnabled(J)Z

    move-result v0

    if-eqz v0, :cond_4fe

    .line 1013
    const-string v0, "Choreographer#doFrame - resynced to %d in %.1fms"

    invoke-static/range {v32 .. v32}, Landroid/view/Choreographer$FrameTimeline;->-$$Nest$fgetmVsyncId(Landroid/view/Choreographer$FrameTimeline;)J

    move-result-wide v2

    .line 1014
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static/range {v32 .. v32}, Landroid/view/Choreographer$FrameTimeline;->-$$Nest$fgetmDeadlineNanos(Landroid/view/Choreographer$FrameTimeline;)J

    move-result-wide v3

    sub-long v3, v3, v21

    long-to-float v3, v3

    mul-float v3, v3, v16

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    .line 1013
    invoke-static {v0, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0
    :try_end_4eb
    .catchall {:try_start_4c6 .. :try_end_4eb} :catchall_4f3

    .line 1015
    .local v0, "message":Ljava/lang/String;
    move-wide/from16 v3, v29

    :try_start_4ed
    invoke-static {v3, v4, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V
    :try_end_4f0
    .catchall {:try_start_4ed .. :try_end_4f0} :catchall_4f1

    goto :goto_500

    .line 1049
    .end local v0    # "message":Ljava/lang/String;
    .end local v21    # "startNanos":J
    .end local v32    # "timeline":Landroid/view/Choreographer$FrameTimeline;
    :catchall_4f1
    move-exception v0

    goto :goto_4f6

    :catchall_4f3
    move-exception v0

    move-wide/from16 v3, v29

    :goto_4f6
    move/from16 v13, p3

    move/from16 v2, v31

    const/4 v11, 0x1

    :goto_4fb
    const/4 v12, 0x4

    goto/16 :goto_6d6

    .line 1012
    .restart local v21    # "startNanos":J
    .restart local v32    # "timeline":Landroid/view/Choreographer$FrameTimeline;
    :cond_4fe
    move-wide/from16 v3, v29

    .line 1018
    :goto_500
    const-wide/32 v11, 0xf4240

    :try_start_503
    div-long v11, v5, v11

    invoke-static/range {v32 .. v32}, Landroid/view/Choreographer$FrameTimeline;->-$$Nest$fgetmExpectedPresentationTimeNanos(Landroid/view/Choreographer$FrameTimeline;)J

    move-result-wide v13

    invoke-static {v11, v12, v13, v14}, Landroid/view/animation/AnimationUtils;->lockAnimationClock(JJ)V

    .line 1022
    invoke-static {v5, v6}, Lcom/mediatek/boostfwk/utils/AnimationTimeUtils;->lockAnimationClockNanos(J)V

    .line 1025
    iget-object v0, v1, Landroid/view/Choreographer;->mFrameInfo:Landroid/graphics/FrameInfo;

    invoke-virtual {v0}, Landroid/graphics/FrameInfo;->markInputHandlingStart()V

    .line 1026
    invoke-virtual {v1, v10, v7, v8}, Landroid/view/Choreographer;->doCallbacks(IJ)V

    .line 1029
    iget-object v0, v1, Landroid/view/Choreographer;->mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->isSFPEnable()Z

    move-result v0
    :try_end_51d
    .catchall {:try_start_503 .. :try_end_51d} :catchall_627

    if-eqz v0, :cond_560

    :try_start_51f
    iget-object v0, v1, Landroid/view/Choreographer;->mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->isPreAnimEnable()Z

    move-result v0

    if-eqz v0, :cond_560

    iget-object v0, v1, Landroid/view/Choreographer;->mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    .line 1030
    invoke-virtual {v0}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->isFling()Z

    move-result v0

    if-eqz v0, :cond_557

    .line 1031
    invoke-static {}, Lcom/mediatek/boostfwk/BoostFwkFactory;->getInstance()Lcom/mediatek/boostfwk/BoostFwkFactory;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/BoostFwkFactory;->makeBoostFwkManager()Lcom/mediatek/boostfwk/BoostFwkManager;

    move-result-object v0

    iget-object v2, v1, Landroid/view/Choreographer;->mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    .line 1032
    const/4 v11, 0x5

    invoke-virtual {v2, v11}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setAction(I)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v2

    .line 1031
    invoke-virtual {v0, v2}, Lcom/mediatek/boostfwk/BoostFwkManager;->perfHint(Lcom/mediatek/boostfwk/scenario/BasicScenario;)V

    .line 1033
    iget-object v0, v1, Landroid/view/Choreographer;->mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->isPreAnim()Z

    move-result v0

    if-nez v0, :cond_555

    .line 1034
    iget-object v0, v1, Landroid/view/Choreographer;->mFrameInfo:Landroid/graphics/FrameInfo;

    invoke-virtual {v0}, Landroid/graphics/FrameInfo;->markAnimationsStart()V
    :try_end_54e
    .catchall {:try_start_51f .. :try_end_54e} :catchall_559

    .line 1035
    const/4 v11, 0x1

    :try_start_54f
    invoke-virtual {v1, v11, v7, v8}, Landroid/view/Choreographer;->doCallbacks(IJ)V
    :try_end_552
    .catchall {:try_start_54f .. :try_end_552} :catchall_553

    goto :goto_569

    .line 1049
    .end local v21    # "startNanos":J
    .end local v32    # "timeline":Landroid/view/Choreographer$FrameTimeline;
    :catchall_553
    move-exception v0

    goto :goto_55b

    .line 1033
    .restart local v21    # "startNanos":J
    .restart local v32    # "timeline":Landroid/view/Choreographer$FrameTimeline;
    :cond_555
    const/4 v11, 0x1

    goto :goto_569

    .line 1030
    :cond_557
    const/4 v11, 0x1

    goto :goto_561

    .line 1049
    .end local v21    # "startNanos":J
    .end local v32    # "timeline":Landroid/view/Choreographer$FrameTimeline;
    :catchall_559
    move-exception v0

    const/4 v11, 0x1

    :goto_55b
    move/from16 v13, p3

    move/from16 v2, v31

    goto :goto_4fb

    .line 1029
    .restart local v21    # "startNanos":J
    .restart local v32    # "timeline":Landroid/view/Choreographer$FrameTimeline;
    :cond_560
    const/4 v11, 0x1

    .line 1038
    :goto_561
    :try_start_561
    iget-object v0, v1, Landroid/view/Choreographer;->mFrameInfo:Landroid/graphics/FrameInfo;

    invoke-virtual {v0}, Landroid/graphics/FrameInfo;->markAnimationsStart()V

    .line 1039
    invoke-virtual {v1, v11, v7, v8}, Landroid/view/Choreographer;->doCallbacks(IJ)V

    .line 1042
    :goto_569
    const/4 v0, 0x2

    invoke-virtual {v1, v0, v7, v8}, Landroid/view/Choreographer;->doCallbacks(IJ)V

    .line 1044
    iget-object v0, v1, Landroid/view/Choreographer;->mFrameInfo:Landroid/graphics/FrameInfo;

    invoke-virtual {v0}, Landroid/graphics/FrameInfo;->markPerformTraversalsStart()V

    .line 1045
    const/4 v0, 0x3

    invoke-virtual {v1, v0, v7, v8}, Landroid/view/Choreographer;->doCallbacks(IJ)V
    :try_end_576
    .catchall {:try_start_561 .. :try_end_576} :catchall_623

    .line 1047
    const/4 v12, 0x4

    :try_start_577
    invoke-virtual {v1, v12, v7, v8}, Landroid/view/Choreographer;->doCallbacks(IJ)V
    :try_end_57a
    .catchall {:try_start_577 .. :try_end_57a} :catchall_61f

    .line 1049
    .end local v32    # "timeline":Landroid/view/Choreographer$FrameTimeline;
    invoke-static {}, Landroid/view/animation/AnimationUtils;->unlockAnimationClock()V

    .line 1050
    if-eqz v31, :cond_582

    .line 1051
    invoke-static {v3, v4}, Landroid/os/Trace;->traceEnd(J)V

    .line 1053
    :cond_582
    invoke-static {v3, v4}, Landroid/os/Trace;->traceEnd(J)V

    .line 1055
    invoke-static {}, Lcom/mediatek/boostfwk/utils/AnimationTimeUtils;->unlockAnimationClockNanos()V

    .line 1056
    invoke-static {}, Lcom/mediatek/boostfwk/BoostFwkFactory;->getInstance()Lcom/mediatek/boostfwk/BoostFwkFactory;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/BoostFwkFactory;->makeBoostFwkManager()Lcom/mediatek/boostfwk/BoostFwkManager;

    move-result-object v0

    iget-object v2, v1, Landroid/view/Choreographer;->mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    .line 1057
    invoke-virtual {v2, v10}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setAction(I)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v2

    .line 1058
    invoke-virtual {v2, v11}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setBoostStatus(I)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v2

    .line 1059
    invoke-virtual/range {p4 .. p4}, Landroid/view/DisplayEventReceiver$VsyncEventData;->preferredFrameTimeline()Landroid/view/DisplayEventReceiver$VsyncEventData$FrameTimeline;

    move-result-object v3

    iget-wide v3, v3, Landroid/view/DisplayEventReceiver$VsyncEventData$FrameTimeline;->vsyncId:J

    invoke-virtual {v2, v3, v4}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setFrameId(J)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v2

    .line 1056
    invoke-virtual {v0, v2}, Lcom/mediatek/boostfwk/BoostFwkManager;->perfHint(Lcom/mediatek/boostfwk/scenario/BasicScenario;)V

    .line 1060
    iget-object v0, v1, Landroid/view/Choreographer;->mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->isSFPEnable()Z

    move-result v0

    if-eqz v0, :cond_5cc

    iget-object v0, v1, Landroid/view/Choreographer;->mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->isFling()Z

    move-result v0

    if-eqz v0, :cond_5cc

    .line 1061
    invoke-static {}, Lcom/mediatek/boostfwk/BoostFwkFactory;->getInstance()Lcom/mediatek/boostfwk/BoostFwkFactory;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/BoostFwkFactory;->makeBoostFwkManager()Lcom/mediatek/boostfwk/BoostFwkManager;

    move-result-object v0

    iget-object v2, v1, Landroid/view/Choreographer;->mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    .line 1062
    invoke-virtual {v2, v12}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setAction(I)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v2

    .line 1063
    invoke-virtual {v2, v11}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setBoostStatus(I)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v2

    .line 1061
    invoke-virtual {v0, v2}, Lcom/mediatek/boostfwk/BoostFwkManager;->perfHint(Lcom/mediatek/boostfwk/scenario/BasicScenario;)V

    .line 1068
    :cond_5cc
    sget-boolean v0, Landroid/view/Choreographer;->DEBUG_FRAMES:Z

    if-eqz v0, :cond_613

    .line 1069
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    .line 1070
    .local v2, "endNanos":J
    const-string v0, "Choreographer"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Frame "

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    move/from16 v13, p3

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v10, ": Finished, took "

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sub-long v10, v2, v21

    long-to-float v10, v10

    mul-float v10, v10, v16

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v10, " ms, latency "

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sub-long v10, v21, v5

    long-to-float v10, v10

    mul-float v10, v10, v16

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v10, " ms."

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_615

    .line 1068
    .end local v2    # "endNanos":J
    :cond_613
    move/from16 v13, p3

    .line 1074
    :goto_615
    sget-boolean v0, Lcom/mediatek/view/MbrainDebugManager;->DEBUG_T2:Z

    if-eqz v0, :cond_61e

    .line 1075
    iget-object v0, v1, Landroid/view/Choreographer;->mMbrainDebugManager:Lcom/mediatek/view/MbrainDebugManager;

    invoke-virtual {v0}, Lcom/mediatek/view/MbrainDebugManager;->onFrameEnd()V

    .line 1078
    :cond_61e
    return-void

    .line 1049
    .end local v21    # "startNanos":J
    :catchall_61f
    move-exception v0

    move/from16 v13, p3

    goto :goto_62c

    :catchall_623
    move-exception v0

    move/from16 v13, p3

    goto :goto_62b

    :catchall_627
    move-exception v0

    move/from16 v13, p3

    const/4 v11, 0x1

    :goto_62b
    const/4 v12, 0x4

    :goto_62c
    move/from16 v2, v31

    goto/16 :goto_6d6

    .line 1010
    .restart local v32    # "timeline":Landroid/view/Choreographer$FrameTimeline;
    :catchall_630
    move-exception v0

    move/from16 v13, p3

    goto :goto_63a

    :catchall_634
    move-exception v0

    move/from16 v13, p3

    move-object/from16 v9, p4

    move v10, v15

    :goto_63a
    move-wide/from16 v3, v29

    const/4 v11, 0x1

    const/4 v12, 0x4

    move/from16 v2, v31

    goto/16 :goto_6c7

    .end local v7    # "frameIntervalNanos":J
    .restart local v35    # "frameIntervalNanos":J
    :catchall_642
    move-exception v0

    move/from16 v13, p3

    move-object/from16 v9, p4

    move v10, v15

    move-wide/from16 v3, v29

    move-wide/from16 v7, v35

    const/4 v11, 0x1

    const/4 v12, 0x4

    move/from16 v2, v31

    .end local v35    # "frameIntervalNanos":J
    .restart local v7    # "frameIntervalNanos":J
    goto/16 :goto_6c7

    .end local v5    # "frameTimeNanos":J
    .end local v7    # "frameIntervalNanos":J
    .restart local v33    # "frameTimeNanos":J
    .restart local v35    # "frameIntervalNanos":J
    :catchall_652
    move-exception v0

    move/from16 v13, p3

    move-object/from16 v9, p4

    move v10, v15

    move-wide/from16 v3, v29

    move-wide/from16 v5, v33

    move-wide/from16 v7, v35

    const/4 v11, 0x1

    const/4 v12, 0x4

    move/from16 v2, v31

    .end local v33    # "frameTimeNanos":J
    .end local v35    # "frameIntervalNanos":J
    .restart local v5    # "frameTimeNanos":J
    .restart local v7    # "frameIntervalNanos":J
    goto/16 :goto_6c7

    .end local v5    # "frameTimeNanos":J
    .end local v7    # "frameIntervalNanos":J
    .restart local v11    # "frameTimeNanos":J
    .restart local v23    # "frameIntervalNanos":J
    :catchall_664
    move-exception v0

    move/from16 v13, p3

    move-wide v5, v11

    move-object v9, v15

    move/from16 v12, v17

    move/from16 v10, v18

    move/from16 v11, v19

    move-wide/from16 v7, v23

    const-wide/16 v3, 0x8

    move/from16 v2, v31

    .end local v11    # "frameTimeNanos":J
    .end local v23    # "frameIntervalNanos":J
    .restart local v5    # "frameTimeNanos":J
    .restart local v7    # "frameIntervalNanos":J
    goto/16 :goto_6c7

    .end local v5    # "frameTimeNanos":J
    .end local v7    # "frameIntervalNanos":J
    .restart local v11    # "frameTimeNanos":J
    .restart local v13    # "frameIntervalNanos":J
    :catchall_677
    move-exception v0

    move-wide v5, v11

    move-wide v7, v13

    move-object v9, v15

    move/from16 v12, v17

    move/from16 v10, v18

    move/from16 v11, v19

    const-wide/16 v3, 0x8

    goto :goto_699

    :catchall_684
    move-exception v0

    move-wide v3, v9

    move-wide v5, v11

    move-wide v7, v13

    move-object v9, v15

    move/from16 v12, v17

    move/from16 v10, v18

    move/from16 v11, v19

    goto :goto_699

    :catchall_690
    move-exception v0

    move-wide v5, v11

    move-wide v7, v13

    move-object v9, v15

    const-wide/16 v3, 0x8

    const/4 v10, 0x0

    const/4 v11, 0x1

    const/4 v12, 0x4

    :goto_699
    move/from16 v13, p3

    move/from16 v2, v31

    .end local v11    # "frameTimeNanos":J
    .end local v13    # "frameIntervalNanos":J
    .restart local v5    # "frameTimeNanos":J
    .restart local v7    # "frameIntervalNanos":J
    goto :goto_6c7

    .end local v7    # "frameIntervalNanos":J
    .restart local v13    # "frameIntervalNanos":J
    :catchall_69e
    move-exception v0

    move-wide v7, v13

    move-object v9, v15

    const-wide/16 v3, 0x8

    const/4 v10, 0x0

    const/4 v11, 0x1

    const/4 v12, 0x4

    move/from16 v13, p3

    move/from16 v2, v31

    .end local v13    # "frameIntervalNanos":J
    .restart local v7    # "frameIntervalNanos":J
    goto :goto_6c7

    .end local v5    # "frameTimeNanos":J
    .end local v7    # "frameIntervalNanos":J
    .end local v31    # "resynced":Z
    .end local v32    # "timeline":Landroid/view/Choreographer$FrameTimeline;
    .local v2, "resynced":Z
    .restart local v10    # "timeline":Landroid/view/Choreographer$FrameTimeline;
    .restart local v13    # "frameIntervalNanos":J
    .restart local p1    # "frameTimeNanos":J
    :catchall_6ab
    move-exception v0

    move-object/from16 v31, v10

    move v10, v12

    move-wide v7, v13

    move-object v9, v15

    const-wide/16 v3, 0x8

    move/from16 v13, p3

    move v12, v11

    const/4 v11, 0x1

    goto :goto_6c5

    :catchall_6b8
    move-exception v0

    move-object/from16 v20, v3

    move-wide v3, v7

    move-object/from16 v31, v10

    move v10, v12

    move-wide v7, v13

    move/from16 v13, p3

    move v12, v11

    move v11, v9

    move-object v9, v15

    :goto_6c5
    move-object/from16 v32, v31

    .end local v10    # "timeline":Landroid/view/Choreographer$FrameTimeline;
    .end local v13    # "frameIntervalNanos":J
    .end local p1    # "frameTimeNanos":J
    .restart local v5    # "frameTimeNanos":J
    .restart local v7    # "frameIntervalNanos":J
    .restart local v32    # "timeline":Landroid/view/Choreographer$FrameTimeline;
    :goto_6c7
    :try_start_6c7
    monitor-exit v20
    :try_end_6c8
    .catchall {:try_start_6c7 .. :try_end_6c8} :catchall_6cb

    .end local v2    # "resynced":Z
    .end local v5    # "frameTimeNanos":J
    .end local v7    # "frameIntervalNanos":J
    .end local p0    # "this":Landroid/view/Choreographer;
    .end local p3    # "frame":I
    .end local p4    # "vsyncEventData":Landroid/view/DisplayEventReceiver$VsyncEventData;
    :try_start_6c8
    throw v0
    :try_end_6c9
    .catchall {:try_start_6c8 .. :try_end_6c9} :catchall_6c9

    .line 1049
    .end local v32    # "timeline":Landroid/view/Choreographer$FrameTimeline;
    .restart local v2    # "resynced":Z
    .restart local v5    # "frameTimeNanos":J
    .restart local v7    # "frameIntervalNanos":J
    .restart local p0    # "this":Landroid/view/Choreographer;
    .restart local p3    # "frame":I
    .restart local p4    # "vsyncEventData":Landroid/view/DisplayEventReceiver$VsyncEventData;
    :catchall_6c9
    move-exception v0

    goto :goto_6d6

    .line 1010
    .restart local v32    # "timeline":Landroid/view/Choreographer$FrameTimeline;
    :catchall_6cb
    move-exception v0

    goto :goto_6c7

    .line 1049
    .end local v5    # "frameTimeNanos":J
    .end local v7    # "frameIntervalNanos":J
    .end local v32    # "timeline":Landroid/view/Choreographer$FrameTimeline;
    .restart local v13    # "frameIntervalNanos":J
    .restart local p1    # "frameTimeNanos":J
    :catchall_6cd
    move-exception v0

    move-wide v3, v7

    move v10, v12

    move-wide v7, v13

    move/from16 v13, p3

    move v12, v11

    move v11, v9

    move-object v9, v15

    .end local v13    # "frameIntervalNanos":J
    .end local p1    # "frameTimeNanos":J
    .restart local v5    # "frameTimeNanos":J
    .restart local v7    # "frameIntervalNanos":J
    :goto_6d6
    invoke-static {}, Landroid/view/animation/AnimationUtils;->unlockAnimationClock()V

    .line 1050
    if-eqz v2, :cond_6de

    .line 1051
    invoke-static {v3, v4}, Landroid/os/Trace;->traceEnd(J)V

    .line 1053
    :cond_6de
    invoke-static {v3, v4}, Landroid/os/Trace;->traceEnd(J)V

    .line 1055
    invoke-static {}, Lcom/mediatek/boostfwk/utils/AnimationTimeUtils;->unlockAnimationClockNanos()V

    .line 1056
    invoke-static {}, Lcom/mediatek/boostfwk/BoostFwkFactory;->getInstance()Lcom/mediatek/boostfwk/BoostFwkFactory;

    move-result-object v3

    invoke-virtual {v3}, Lcom/mediatek/boostfwk/BoostFwkFactory;->makeBoostFwkManager()Lcom/mediatek/boostfwk/BoostFwkManager;

    move-result-object v3

    iget-object v4, v1, Landroid/view/Choreographer;->mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    .line 1057
    invoke-virtual {v4, v10}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setAction(I)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v4

    .line 1058
    invoke-virtual {v4, v11}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setBoostStatus(I)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v4

    .line 1059
    invoke-virtual/range {p4 .. p4}, Landroid/view/DisplayEventReceiver$VsyncEventData;->preferredFrameTimeline()Landroid/view/DisplayEventReceiver$VsyncEventData$FrameTimeline;

    move-result-object v10

    iget-wide v14, v10, Landroid/view/DisplayEventReceiver$VsyncEventData$FrameTimeline;->vsyncId:J

    invoke-virtual {v4, v14, v15}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setFrameId(J)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v4

    .line 1056
    invoke-virtual {v3, v4}, Lcom/mediatek/boostfwk/BoostFwkManager;->perfHint(Lcom/mediatek/boostfwk/scenario/BasicScenario;)V

    .line 1060
    iget-object v3, v1, Landroid/view/Choreographer;->mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    invoke-virtual {v3}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->isSFPEnable()Z

    move-result v3

    if-eqz v3, :cond_728

    iget-object v3, v1, Landroid/view/Choreographer;->mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    invoke-virtual {v3}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->isFling()Z

    move-result v3

    if-eqz v3, :cond_728

    .line 1061
    invoke-static {}, Lcom/mediatek/boostfwk/BoostFwkFactory;->getInstance()Lcom/mediatek/boostfwk/BoostFwkFactory;

    move-result-object v3

    invoke-virtual {v3}, Lcom/mediatek/boostfwk/BoostFwkFactory;->makeBoostFwkManager()Lcom/mediatek/boostfwk/BoostFwkManager;

    move-result-object v3

    iget-object v4, v1, Landroid/view/Choreographer;->mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    .line 1062
    invoke-virtual {v4, v12}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setAction(I)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v4

    .line 1063
    invoke-virtual {v4, v11}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->setBoostStatus(I)Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    move-result-object v4

    .line 1061
    invoke-virtual {v3, v4}, Lcom/mediatek/boostfwk/BoostFwkManager;->perfHint(Lcom/mediatek/boostfwk/scenario/BasicScenario;)V

    .line 1066
    :cond_728
    throw v0
.end method

.method public blacklist doPreAnimation(JJ)V
    .registers 18
    .param p1, "frameTimeNanos"    # J
    .param p3, "frameIntervalNanos"    # J

    .line 1697
    move-object v1, p0

    iget-object v0, v1, Landroid/view/Choreographer;->mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    if-nez v0, :cond_6

    return-void

    .line 1699
    :cond_6
    iget-object v0, v1, Landroid/view/Choreographer;->mFrameScenario:Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/scenario/frame/FrameScenario;->isDebug()Z

    move-result v2

    .line 1701
    .local v2, "debug":Z
    const-wide/16 v3, 0x8

    if-eqz v2, :cond_15

    .line 1702
    :try_start_10
    const-string v0, "M: pre-animation"

    invoke-static {v3, v4, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 1704
    :cond_15
    const-wide/32 v5, 0xf4240

    div-long v5, p1, v5

    const-wide/16 v7, -0x1

    invoke-static {v5, v6, v7, v8}, Landroid/view/animation/AnimationUtils;->lockAnimationClock(JJ)V

    .line 1705
    invoke-static {p1, p2}, Lcom/mediatek/boostfwk/utils/AnimationTimeUtils;->lockAnimationClockNanos(J)V

    .line 1706
    iget-object v7, v1, Landroid/view/Choreographer;->mPreAnimFrameData:Landroid/view/Choreographer$FrameData;

    iget-object v10, v1, Landroid/view/Choreographer;->mDisplayEventReceiver:Landroid/view/Choreographer$FrameDisplayEventReceiver;

    const-wide/16 v11, 0x0

    move-wide v8, p1

    invoke-virtual/range {v7 .. v12}, Landroid/view/Choreographer$FrameData;->update(JLandroid/view/DisplayEventReceiver;J)Landroid/view/Choreographer$FrameTimeline;

    .line 1707
    iget-object v0, v1, Landroid/view/Choreographer;->mFrameInfo:Landroid/graphics/FrameInfo;

    invoke-virtual {v0}, Landroid/graphics/FrameInfo;->markAnimationsStart()V

    .line 1708
    const/4 v0, 0x1

    iput-boolean v0, v1, Landroid/view/Choreographer;->mPreAnimCallback:Z
    :try_end_34
    .catchall {:try_start_10 .. :try_end_34} :catchall_4b

    .line 1709
    move-wide/from16 v5, p3

    :try_start_36
    invoke-virtual {p0, v0, v5, v6}, Landroid/view/Choreographer;->doCallbacks(IJ)V

    .line 1710
    const/4 v0, 0x0

    iput-boolean v0, v1, Landroid/view/Choreographer;->mPreAnimCallback:Z
    :try_end_3c
    .catchall {:try_start_36 .. :try_end_3c} :catchall_49

    .line 1712
    if-eqz v2, :cond_41

    .line 1713
    invoke-static {v3, v4}, Landroid/os/Trace;->traceEnd(J)V

    .line 1715
    :cond_41
    invoke-static {}, Landroid/view/animation/AnimationUtils;->unlockAnimationClock()V

    .line 1716
    invoke-static {}, Lcom/mediatek/boostfwk/utils/AnimationTimeUtils;->unlockAnimationClockNanos()V

    .line 1717
    nop

    .line 1718
    return-void

    .line 1712
    :catchall_49
    move-exception v0

    goto :goto_4e

    :catchall_4b
    move-exception v0

    move-wide/from16 v5, p3

    :goto_4e
    if-eqz v2, :cond_53

    .line 1713
    invoke-static {v3, v4}, Landroid/os/Trace;->traceEnd(J)V

    .line 1715
    :cond_53
    invoke-static {}, Landroid/view/animation/AnimationUtils;->unlockAnimationClock()V

    .line 1716
    invoke-static {}, Lcom/mediatek/boostfwk/utils/AnimationTimeUtils;->unlockAnimationClockNanos()V

    .line 1717
    throw v0
.end method

.method greylist-max-o doScheduleCallback(I)V
    .registers 6
    .param p1, "callbackType"    # I

    .line 1186
    iget-object v0, p0, Landroid/view/Choreographer;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1187
    :try_start_3
    iget-boolean v1, p0, Landroid/view/Choreographer;->mFrameScheduled:Z

    if-nez v1, :cond_18

    .line 1188
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 1189
    .local v1, "now":J
    iget-object v3, p0, Landroid/view/Choreographer;->mCallbackQueues:[Landroid/view/Choreographer$CallbackQueue;

    aget-object v3, v3, p1

    invoke-virtual {v3, v1, v2}, Landroid/view/Choreographer$CallbackQueue;->hasDueCallbacksLocked(J)Z

    move-result v3

    if-eqz v3, :cond_18

    .line 1190
    invoke-direct {p0, v1, v2}, Landroid/view/Choreographer;->scheduleFrameLocked(J)V

    .line 1193
    .end local v1    # "now":J
    :cond_18
    monitor-exit v0

    .line 1194
    return-void

    .line 1193
    :catchall_1a
    move-exception v1

    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_3 .. :try_end_1c} :catchall_1a

    throw v1
.end method

.method greylist-max-o doScheduleVsync()V
    .registers 3

    .line 1178
    iget-object v0, p0, Landroid/view/Choreographer;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1179
    :try_start_3
    iget-boolean v1, p0, Landroid/view/Choreographer;->mFrameScheduled:Z

    if-eqz v1, :cond_a

    .line 1180
    invoke-direct {p0}, Landroid/view/Choreographer;->scheduleVsyncLocked()V

    .line 1182
    :cond_a
    monitor-exit v0

    .line 1183
    return-void

    .line 1182
    :catchall_c
    move-exception v1

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw v1
.end method

.method greylist-max-o dump(Ljava/lang/String;Ljava/io/PrintWriter;)V
    .registers 8
    .param p1, "prefix"    # Ljava/lang/String;
    .param p2, "writer"    # Ljava/io/PrintWriter;

    .line 491
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 492
    .local v0, "innerPrefix":Ljava/lang/String;
    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v1, "Choreographer:"

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 493
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v1, "mFrameScheduled="

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 494
    iget-boolean v1, p0, Landroid/view/Choreographer;->mFrameScheduled:Z

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Z)V

    .line 495
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v1, "mLastFrameTime="

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 496
    iget-wide v1, p0, Landroid/view/Choreographer;->mLastFrameTimeNanos:J

    const-wide/32 v3, 0xf4240

    div-long/2addr v1, v3

    invoke-static {v1, v2}, Landroid/util/TimeUtils;->formatUptime(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 497
    return-void
.end method

.method public blacklist forceFrameScheduled()V
    .registers 2

    .line 1725
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/view/Choreographer;->mFrameScheduled:Z

    .line 1726
    return-void
.end method

.method public blacklist forceScheduleNexFrame()V
    .registers 3

    .line 1749
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Landroid/view/Choreographer;->scheduleFrameLocked(J)V

    .line 1750
    return-void
.end method

.method public blacklist getExpectedPresentationTimeMillis()J
    .registers 5

    .line 784
    invoke-virtual {p0}, Landroid/view/Choreographer;->getExpectedPresentationTimeNanos()J

    move-result-wide v0

    const-wide/32 v2, 0xf4240

    div-long/2addr v0, v2

    return-wide v0
.end method

.method public blacklist getExpectedPresentationTimeNanos()J
    .registers 3

    .line 771
    iget-object v0, p0, Landroid/view/Choreographer;->mFrameData:Landroid/view/Choreographer$FrameData;

    invoke-virtual {v0}, Landroid/view/Choreographer$FrameData;->getPreferredFrameTimeline()Landroid/view/Choreographer$FrameTimeline;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Choreographer$FrameTimeline;->getExpectedPresentationTimeNanos()J

    move-result-wide v0

    return-wide v0
.end method

.method public blacklist getFrameDeadline()J
    .registers 3

    .line 857
    iget-object v0, p0, Landroid/view/Choreographer;->mLastVsyncEventData:Landroid/view/DisplayEventReceiver$VsyncEventData;

    invoke-virtual {v0}, Landroid/view/DisplayEventReceiver$VsyncEventData;->preferredFrameTimeline()Landroid/view/DisplayEventReceiver$VsyncEventData$FrameTimeline;

    move-result-object v0

    iget-wide v0, v0, Landroid/view/DisplayEventReceiver$VsyncEventData$FrameTimeline;->deadline:J

    return-wide v0
.end method

.method public greylist-max-o getFrameIntervalNanos()J
    .registers 4

    .line 485
    iget-object v0, p0, Landroid/view/Choreographer;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 486
    :try_start_3
    iget-wide v1, p0, Landroid/view/Choreographer;->mLastFrameIntervalNanos:J

    monitor-exit v0

    return-wide v1

    .line 487
    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public greylist getFrameTime()J
    .registers 5

    .line 719
    invoke-virtual {p0}, Landroid/view/Choreographer;->getFrameTimeNanos()J

    move-result-wide v0

    const-wide/32 v2, 0xf4240

    div-long/2addr v0, v2

    return-wide v0
.end method

.method public greylist getFrameTimeNanos()J
    .registers 4

    .line 734
    iget-object v0, p0, Landroid/view/Choreographer;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 735
    :try_start_3
    iget-boolean v1, p0, Landroid/view/Choreographer;->mCallbacksRunning:Z

    if-eqz v1, :cond_14

    .line 739
    sget-boolean v1, Landroid/view/Choreographer;->USE_FRAME_TIME:Z

    if-eqz v1, :cond_e

    iget-wide v1, p0, Landroid/view/Choreographer;->mLastFrameTimeNanos:J

    goto :goto_12

    :cond_e
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    :goto_12
    monitor-exit v0

    return-wide v1

    .line 736
    :cond_14
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "This method must only be called as part of a callback while a frame is in progress."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/view/Choreographer;
    throw v1

    .line 740
    .restart local p0    # "this":Landroid/view/Choreographer;
    :catchall_1c
    move-exception v1

    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_3 .. :try_end_1e} :catchall_1c

    throw v1
.end method

.method public greylist-max-o getLastFrameTimeNanos()J
    .registers 4

    .line 750
    iget-object v0, p0, Landroid/view/Choreographer;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 751
    :try_start_3
    sget-boolean v1, Landroid/view/Choreographer;->USE_FRAME_TIME:Z

    if-eqz v1, :cond_a

    iget-wide v1, p0, Landroid/view/Choreographer;->mLastFrameTimeNanos:J

    goto :goto_e

    :cond_a
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    :goto_e
    monitor-exit v0

    return-wide v1

    .line 752
    :catchall_10
    move-exception v1

    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_10

    throw v1
.end method

.method public blacklist getLatestExpectedPresentTimeNanos()J
    .registers 3

    .line 798
    iget-object v0, p0, Landroid/view/Choreographer;->mDisplayEventReceiver:Landroid/view/Choreographer$FrameDisplayEventReceiver;

    if-nez v0, :cond_9

    .line 799
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    return-wide v0

    .line 802
    :cond_9
    iget-object v0, p0, Landroid/view/Choreographer;->mDisplayEventReceiver:Landroid/view/Choreographer$FrameDisplayEventReceiver;

    invoke-virtual {v0}, Landroid/view/Choreographer$FrameDisplayEventReceiver;->getLatestVsyncEventData()Landroid/view/DisplayEventReceiver$VsyncEventData;

    move-result-object v0

    .line 803
    invoke-virtual {v0}, Landroid/view/DisplayEventReceiver$VsyncEventData;->preferredFrameTimeline()Landroid/view/DisplayEventReceiver$VsyncEventData$FrameTimeline;

    move-result-object v0

    iget-wide v0, v0, Landroid/view/DisplayEventReceiver$VsyncEventData$FrameTimeline;->expectedPresentationTime:J

    .line 802
    return-wide v0
.end method

.method public blacklist getLooper()Landroid/os/Looper;
    .registers 2

    .line 409
    iget-object v0, p0, Landroid/view/Choreographer;->mLooper:Landroid/os/Looper;

    return-object v0
.end method

.method public blacklist getVsyncId()J
    .registers 3

    .line 846
    iget-object v0, p0, Landroid/view/Choreographer;->mLastVsyncEventData:Landroid/view/DisplayEventReceiver$VsyncEventData;

    invoke-virtual {v0}, Landroid/view/DisplayEventReceiver$VsyncEventData;->preferredFrameTimeline()Landroid/view/DisplayEventReceiver$VsyncEventData$FrameTimeline;

    move-result-object v0

    iget-wide v0, v0, Landroid/view/DisplayEventReceiver$VsyncEventData$FrameTimeline;->vsyncId:J

    return-wide v0
.end method

.method greylist invalidate()V
    .registers 1

    .line 394
    invoke-direct {p0}, Landroid/view/Choreographer;->dispose()V

    .line 395
    return-void
.end method

.method public blacklist isEmptyCallback()Z
    .registers 6

    .line 1733
    const/4 v0, 0x1

    .line 1734
    .local v0, "isEmpty":Z
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 1735
    .local v1, "now":J
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_6
    const/4 v4, 0x4

    if-gt v3, v4, :cond_18

    .line 1736
    iget-object v4, p0, Landroid/view/Choreographer;->mCallbackQueues:[Landroid/view/Choreographer$CallbackQueue;

    aget-object v4, v4, v3

    invoke-virtual {v4, v1, v2}, Landroid/view/Choreographer$CallbackQueue;->hasDueCallbacksLocked(J)Z

    move-result v4

    if-eqz v4, :cond_15

    .line 1737
    const/4 v0, 0x0

    .line 1738
    goto :goto_18

    .line 1735
    :cond_15
    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    .line 1741
    .end local v3    # "i":I
    :cond_18
    :goto_18
    return v0
.end method

.method blacklist isTheLooperSame(Landroid/os/Looper;)Z
    .registers 3
    .param p1, "looper"    # Landroid/os/Looper;

    .line 402
    iget-object v0, p0, Landroid/view/Choreographer;->mLooper:Landroid/os/Looper;

    if-ne v0, p1, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method public greylist postCallback(ILjava/lang/Runnable;Ljava/lang/Object;)V
    .registers 10
    .param p1, "callbackType"    # I
    .param p2, "action"    # Ljava/lang/Runnable;
    .param p3, "token"    # Ljava/lang/Object;

    .line 515
    const-wide/16 v4, 0x0

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    invoke-virtual/range {v0 .. v5}, Landroid/view/Choreographer;->postCallbackDelayed(ILjava/lang/Runnable;Ljava/lang/Object;J)V

    .line 516
    return-void
.end method

.method public greylist postCallbackDelayed(ILjava/lang/Runnable;Ljava/lang/Object;J)V
    .registers 8
    .param p1, "callbackType"    # I
    .param p2, "action"    # Ljava/lang/Runnable;
    .param p3, "token"    # Ljava/lang/Object;
    .param p4, "delayMillis"    # J

    .line 536
    if-eqz p2, :cond_13

    .line 539
    if-ltz p1, :cond_b

    const/4 v0, 0x4

    if-gt p1, v0, :cond_b

    .line 543
    invoke-direct/range {p0 .. p5}, Landroid/view/Choreographer;->postCallbackDelayedInternal(ILjava/lang/Object;Ljava/lang/Object;J)V

    .line 544
    return-void

    .line 540
    :cond_b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "callbackType is invalid"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 537
    :cond_13
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "action must not be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V
    .registers 4
    .param p1, "callback"    # Landroid/view/Choreographer$FrameCallback;

    .line 637
    const-wide/16 v0, 0x0

    invoke-virtual {p0, p1, v0, v1}, Landroid/view/Choreographer;->postFrameCallbackDelayed(Landroid/view/Choreographer$FrameCallback;J)V

    .line 638
    return-void
.end method

.method public whitelist postFrameCallbackDelayed(Landroid/view/Choreographer$FrameCallback;J)V
    .registers 10
    .param p1, "callback"    # Landroid/view/Choreographer$FrameCallback;
    .param p2, "delayMillis"    # J

    .line 653
    if-eqz p1, :cond_c

    .line 657
    const/4 v1, 0x1

    sget-object v3, Landroid/view/Choreographer;->FRAME_CALLBACK_TOKEN:Ljava/lang/Object;

    move-object v0, p0

    move-object v2, p1

    move-wide v4, p2

    invoke-direct/range {v0 .. v5}, Landroid/view/Choreographer;->postCallbackDelayedInternal(ILjava/lang/Object;Ljava/lang/Object;J)V

    .line 659
    return-void

    .line 654
    :cond_c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "callback must not be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist postVsyncCallback(Landroid/view/Choreographer$VsyncCallback;)V
    .registers 8
    .param p1, "callback"    # Landroid/view/Choreographer$VsyncCallback;

    .line 581
    if-eqz p1, :cond_d

    .line 585
    sget-object v3, Landroid/view/Choreographer;->VSYNC_CALLBACK_TOKEN:Ljava/lang/Object;

    const-wide/16 v4, 0x0

    const/4 v1, 0x1

    move-object v0, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v5}, Landroid/view/Choreographer;->postCallbackDelayedInternal(ILjava/lang/Object;Ljava/lang/Object;J)V

    .line 586
    return-void

    .line 582
    :cond_d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "callback must not be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public greylist removeCallbacks(ILjava/lang/Runnable;Ljava/lang/Object;)V
    .registers 6
    .param p1, "callbackType"    # I
    .param p2, "action"    # Ljava/lang/Runnable;
    .param p3, "token"    # Ljava/lang/Object;

    .line 604
    if-ltz p1, :cond_9

    const/4 v0, 0x4

    if-gt p1, v0, :cond_9

    .line 608
    invoke-direct {p0, p1, p2, p3}, Landroid/view/Choreographer;->removeCallbacksInternal(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 609
    return-void

    .line 605
    :cond_9
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "callbackType is invalid"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist removeFrameCallback(Landroid/view/Choreographer$FrameCallback;)V
    .registers 4
    .param p1, "callback"    # Landroid/view/Choreographer$FrameCallback;

    .line 670
    if-eqz p1, :cond_9

    .line 674
    const/4 v0, 0x1

    sget-object v1, Landroid/view/Choreographer;->FRAME_CALLBACK_TOKEN:Ljava/lang/Object;

    invoke-direct {p0, v0, p1, v1}, Landroid/view/Choreographer;->removeCallbacksInternal(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 675
    return-void

    .line 671
    :cond_9
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "callback must not be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist removeVsyncCallback(Landroid/view/Choreographer$VsyncCallback;)V
    .registers 4
    .param p1, "callback"    # Landroid/view/Choreographer$VsyncCallback;

    .line 685
    if-eqz p1, :cond_9

    .line 689
    const/4 v0, 0x1

    sget-object v1, Landroid/view/Choreographer;->VSYNC_CALLBACK_TOKEN:Ljava/lang/Object;

    invoke-direct {p0, v0, p1, v1}, Landroid/view/Choreographer;->removeCallbacksInternal(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 690
    return-void

    .line 686
    :cond_9
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "callback must not be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist resetLastFrameTimeForSFP()V
    .registers 3

    .line 1758
    invoke-static {}, Landroid/os/SystemClock;->uptimeNanos()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/view/Choreographer;->mLastFrameTimeNanos:J

    .line 1759
    return-void
.end method

.method greylist-max-o setFPSDivisor(I)V
    .registers 2
    .param p1, "divisor"    # I

    .line 861
    if-gtz p1, :cond_3

    const/4 p1, 0x1

    .line 862
    :cond_3
    iput p1, p0, Landroid/view/Choreographer;->mFPSDivisor:I

    .line 863
    invoke-static {p1}, Landroid/view/ThreadedRenderer;->setFPSDivisor(I)V

    .line 864
    return-void
.end method
