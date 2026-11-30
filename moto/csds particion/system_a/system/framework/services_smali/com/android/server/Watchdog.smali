.class public Lcom/android/server/Watchdog;
.super Ljava/lang/Object;
.source "Watchdog.java"

# interfaces
.implements Landroid/util/Dumpable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/Watchdog$HandlerChecker;,
        Lcom/android/server/Watchdog$HandlerCheckerAndTimeout;,
        Lcom/android/server/Watchdog$BinderThreadMonitor;,
        Lcom/android/server/Watchdog$Monitor;,
        Lcom/android/server/Watchdog$RebootRequestReceiver;,
        Lcom/android/server/Watchdog$SettingsObserver;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field public static final AIDL_INTERFACE_PREFIXES_OF_INTEREST:[Ljava/lang/String;

.field static final COMPLETED:I = 0x0

.field private static final DB:Z = false

.field public static final DEBUG:Z = false

.field private static final DEFAULT_TIMEOUT:J = 0xea60L

.field public static final HAL_INTERFACES_OF_INTEREST:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final NATIVE_STACKS_OF_INTEREST:[Ljava/lang/String;

.field static final OVERDUE:I = 0x3

.field private static final PRE_WATCHDOG_TIMEOUT_RATIO:I = 0x4

.field private static final PROP_FATAL_LOOP_COUNT:Ljava/lang/String; = "framework_watchdog.fatal_count"

.field private static final PROP_FATAL_LOOP_WINDOWS_SECS:Ljava/lang/String; = "framework_watchdog.fatal_window.second"

.field static final TAG:Ljava/lang/String; = "Watchdog"

.field private static final TIMEOUT_HISTORY_FILE:Ljava/lang/String; = "/data/system/watchdog-timeout-history.txt"

.field static final WAITED_UNTIL_PRE_WATCHDOG:I = 0x2

.field static final WAITING:I = 0x1

.field private static sWatchdog:Lcom/android/server/Watchdog;


# instance fields
.field private final TIME_SF_WAIT:I

.field exceptionHang:Lcom/mediatek/aee/ExceptionLog;

.field private mActivity:Lcom/android/server/am/ActivityManagerService;

.field private mAllowRestart:Z

.field private mContext:Landroid/content/Context;

.field private mController:Landroid/app/IActivityController;

.field private final mHandlerCheckers:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/server/Watchdog$HandlerCheckerAndTimeout;",
            ">;"
        }
    .end annotation
.end field

.field private final mInterestingJavaPids:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final mLock:Ljava/lang/Object;

.field private final mMonitorChecker:Lcom/android/server/Watchdog$HandlerChecker;

.field private mSfHang:Z

.field private final mThread:Ljava/lang/Thread;

.field private final mTraceErrorLogger:Lcom/android/server/am/TraceErrorLogger;

.field private volatile mWatchdogTimeoutMillis:J


# direct methods
.method public static synthetic $r8$lambda$IHmOjeSmDoiNkZR0B-wv71mYNoM(Lcom/android/server/Watchdog;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/Watchdog;->run()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmActivity(Lcom/android/server/Watchdog;)Lcom/android/server/am/ActivityManagerService;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/Watchdog;->mActivity:Lcom/android/server/am/ActivityManagerService;

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 27

    .line 89
    const-class v0, Lcom/android/server/Watchdog;

    .line 125
    const-string v18, "/apex/com.android.art/bin/artd"

    const-string v19, "/apex/com.android.os.statsd/bin/statsd"

    const-string v1, "/system/bin/audioserver"

    const-string v2, "/system/bin/cameraserver"

    const-string v3, "/system/bin/drmserver"

    const-string v4, "/system/bin/keystore2"

    const-string v5, "/system/bin/mediadrmserver"

    const-string v6, "/system/bin/mediaserver"

    const-string v7, "/system/bin/netd"

    const-string v8, "/system/bin/sdcard"

    const-string v9, "/system/bin/servicemanager"

    const-string v10, "/system/bin/surfaceflinger"

    const-string v11, "/system/bin/vold"

    const-string/jumbo v12, "media.extractor"

    const-string/jumbo v13, "media.metrics"

    const-string/jumbo v14, "media.codec"

    const-string/jumbo v15, "media.swcodec"

    const-string/jumbo v16, "media.transcoding"

    const-string v17, "com.android.bluetooth"

    filled-new-array/range {v1 .. v19}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/Watchdog;->NATIVE_STACKS_OF_INTEREST:[Ljava/lang/String;

    .line 147
    const-string v25, "android.hardware.vr@1.0::IVr"

    const-string v26, "android.system.suspend@1.0::ISystemSuspend"

    const-string v1, "android.hardware.audio@4.0::IDevicesFactory"

    const-string v2, "android.hardware.audio@5.0::IDevicesFactory"

    const-string v3, "android.hardware.audio@6.0::IDevicesFactory"

    const-string v4, "android.hardware.audio@7.0::IDevicesFactory"

    const-string v5, "android.hardware.biometrics.face@1.0::IBiometricsFace"

    const-string v6, "android.hardware.biometrics.fingerprint@2.1::IBiometricsFingerprint"

    const-string v7, "android.hardware.bluetooth@1.0::IBluetoothHci"

    const-string v8, "android.hardware.camera.provider@2.4::ICameraProvider"

    const-string v9, "android.hardware.gnss@1.0::IGnss"

    const-string v10, "android.hardware.graphics.allocator@2.0::IAllocator"

    const-string v11, "android.hardware.graphics.allocator@4.0::IAllocator"

    const-string v12, "android.hardware.graphics.composer@2.1::IComposer"

    const-string v13, "android.hardware.health@2.0::IHealth"

    const-string v14, "android.hardware.light@2.0::ILight"

    const-string v15, "android.hardware.media.c2@1.0::IComponentStore"

    const-string v16, "android.hardware.media.omx@1.0::IOmx"

    const-string v17, "android.hardware.media.omx@1.0::IOmxStore"

    const-string v18, "android.hardware.neuralnetworks@1.0::IDevice"

    const-string v19, "android.hardware.power@1.0::IPower"

    const-string v20, "android.hardware.power.stats@1.0::IPowerStats"

    const-string v21, "android.hardware.sensors@1.0::ISensors"

    const-string v22, "android.hardware.sensors@2.0::ISensors"

    const-string v23, "android.hardware.sensors@2.1::ISensors"

    const-string v24, "android.hardware.vibrator@1.0::IVibrator"

    filled-new-array/range {v1 .. v26}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/android/server/Watchdog;->HAL_INTERFACES_OF_INTEREST:Ljava/util/List;

    .line 176
    const-string v20, "android.hardware.vibrator.IVibratorManager/"

    const-string v21, "android.system.suspend.ISystemSuspend/"

    const-string v1, "android.hardware.audio.core.IModule/"

    const-string v2, "android.hardware.audio.core.IConfig/"

    const-string v3, "android.hardware.audio.effect.IFactory/"

    const-string v4, "android.hardware.biometrics.face.IFace/"

    const-string v5, "android.hardware.biometrics.fingerprint.IFingerprint/"

    const-string v6, "android.hardware.bluetooth.IBluetoothHci/"

    const-string v7, "android.hardware.camera.provider.ICameraProvider/"

    const-string v8, "android.hardware.drm.IDrmFactory/"

    const-string v9, "android.hardware.gnss.IGnss/"

    const-string v10, "android.hardware.graphics.allocator.IAllocator/"

    const-string v11, "android.hardware.graphics.composer3.IComposer/"

    const-string v12, "android.hardware.health.IHealth/"

    const-string v13, "android.hardware.input.processor.IInputProcessor/"

    const-string v14, "android.hardware.light.ILights/"

    const-string v15, "android.hardware.neuralnetworks.IDevice/"

    const-string v16, "android.hardware.power.IPower/"

    const-string v17, "android.hardware.power.stats.IPowerStats/"

    const-string v18, "android.hardware.sensors.ISensors/"

    const-string v19, "android.hardware.vibrator.IVibrator/"

    filled-new-array/range {v1 .. v21}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/Watchdog;->AIDL_INTERFACE_PREFIXES_OF_INTEREST:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 7

    .line 491
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 116
    const/16 v0, 0x4e20

    iput v0, p0, Lcom/android/server/Watchdog;->TIME_SF_WAIT:I

    .line 206
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/Watchdog;->mLock:Ljava/lang/Object;

    .line 209
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/Watchdog;->mHandlerCheckers:Ljava/util/ArrayList;

    .line 213
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/server/Watchdog;->mAllowRestart:Z

    .line 214
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/android/server/Watchdog;->mSfHang:Z

    .line 217
    const-wide/32 v2, 0xea60

    iput-wide v2, p0, Lcom/android/server/Watchdog;->mWatchdogTimeoutMillis:J

    .line 218
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/android/server/Watchdog;->mInterestingJavaPids:Ljava/util/List;

    .line 492
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/android/server/Watchdog$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0}, Lcom/android/server/Watchdog$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/Watchdog;)V

    const-string/jumbo v4, "watchdog"

    invoke-direct {v2, v3, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object v2, p0, Lcom/android/server/Watchdog;->mThread:Ljava/lang/Thread;

    .line 501
    new-instance v2, Lcom/android/server/ServiceThread;

    const-string/jumbo v3, "watchdog.monitor"

    invoke-direct {v2, v3, v1, v0}, Lcom/android/server/ServiceThread;-><init>(Ljava/lang/String;IZ)V

    move-object v0, v2

    .line 503
    .local v0, "t":Lcom/android/server/ServiceThread;
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 504
    new-instance v1, Lcom/android/server/Watchdog$HandlerChecker;

    new-instance v2, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    const-string/jumbo v3, "monitor thread"

    iget-object v4, p0, Lcom/android/server/Watchdog;->mLock:Ljava/lang/Object;

    invoke-direct {v1, v2, v3, v4}, Lcom/android/server/Watchdog$HandlerChecker;-><init>(Landroid/os/Handler;Ljava/lang/String;Ljava/lang/Object;)V

    iput-object v1, p0, Lcom/android/server/Watchdog;->mMonitorChecker:Lcom/android/server/Watchdog$HandlerChecker;

    .line 505
    iget-object v1, p0, Lcom/android/server/Watchdog;->mHandlerCheckers:Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/android/server/Watchdog;->mMonitorChecker:Lcom/android/server/Watchdog$HandlerChecker;

    invoke-static {v2}, Lcom/android/server/Watchdog$HandlerCheckerAndTimeout;->withDefaultTimeout(Lcom/android/server/Watchdog$HandlerChecker;)Lcom/android/server/Watchdog$HandlerCheckerAndTimeout;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 507
    iget-object v1, p0, Lcom/android/server/Watchdog;->mHandlerCheckers:Ljava/util/ArrayList;

    new-instance v2, Lcom/android/server/Watchdog$HandlerChecker;

    .line 509
    invoke-static {}, Lcom/android/server/FgThread;->getHandler()Landroid/os/Handler;

    move-result-object v3

    const-string/jumbo v4, "foreground thread"

    iget-object v5, p0, Lcom/android/server/Watchdog;->mLock:Ljava/lang/Object;

    invoke-direct {v2, v3, v4, v5}, Lcom/android/server/Watchdog$HandlerChecker;-><init>(Landroid/os/Handler;Ljava/lang/String;Ljava/lang/Object;)V

    .line 508
    invoke-static {v2}, Lcom/android/server/Watchdog$HandlerCheckerAndTimeout;->withDefaultTimeout(Lcom/android/server/Watchdog$HandlerChecker;)Lcom/android/server/Watchdog$HandlerCheckerAndTimeout;

    move-result-object v2

    .line 507
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 512
    iget-object v1, p0, Lcom/android/server/Watchdog;->mHandlerCheckers:Ljava/util/ArrayList;

    new-instance v2, Lcom/android/server/Watchdog$HandlerChecker;

    new-instance v3, Landroid/os/Handler;

    .line 515
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    const-string/jumbo v4, "main thread"

    iget-object v5, p0, Lcom/android/server/Watchdog;->mLock:Ljava/lang/Object;

    invoke-direct {v2, v3, v4, v5}, Lcom/android/server/Watchdog$HandlerChecker;-><init>(Landroid/os/Handler;Ljava/lang/String;Ljava/lang/Object;)V

    .line 513
    invoke-static {v2}, Lcom/android/server/Watchdog$HandlerCheckerAndTimeout;->withDefaultTimeout(Lcom/android/server/Watchdog$HandlerChecker;)Lcom/android/server/Watchdog$HandlerCheckerAndTimeout;

    move-result-object v2

    .line 512
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 517
    iget-object v1, p0, Lcom/android/server/Watchdog;->mHandlerCheckers:Ljava/util/ArrayList;

    new-instance v2, Lcom/android/server/Watchdog$HandlerChecker;

    .line 518
    invoke-static {}, Lcom/android/server/UiThread;->getHandler()Landroid/os/Handler;

    move-result-object v3

    const-string/jumbo v4, "ui thread"

    iget-object v5, p0, Lcom/android/server/Watchdog;->mLock:Ljava/lang/Object;

    invoke-direct {v2, v3, v4, v5}, Lcom/android/server/Watchdog$HandlerChecker;-><init>(Landroid/os/Handler;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v2}, Lcom/android/server/Watchdog$HandlerCheckerAndTimeout;->withDefaultTimeout(Lcom/android/server/Watchdog$HandlerChecker;)Lcom/android/server/Watchdog$HandlerCheckerAndTimeout;

    move-result-object v2

    .line 517
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 520
    iget-object v1, p0, Lcom/android/server/Watchdog;->mHandlerCheckers:Ljava/util/ArrayList;

    new-instance v2, Lcom/android/server/Watchdog$HandlerChecker;

    .line 521
    invoke-static {}, Lcom/android/server/IoThread;->getHandler()Landroid/os/Handler;

    move-result-object v3

    const-string/jumbo v4, "i/o thread"

    iget-object v5, p0, Lcom/android/server/Watchdog;->mLock:Ljava/lang/Object;

    invoke-direct {v2, v3, v4, v5}, Lcom/android/server/Watchdog$HandlerChecker;-><init>(Landroid/os/Handler;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v2}, Lcom/android/server/Watchdog$HandlerCheckerAndTimeout;->withDefaultTimeout(Lcom/android/server/Watchdog$HandlerChecker;)Lcom/android/server/Watchdog$HandlerCheckerAndTimeout;

    move-result-object v2

    .line 520
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 523
    iget-object v1, p0, Lcom/android/server/Watchdog;->mHandlerCheckers:Ljava/util/ArrayList;

    new-instance v2, Lcom/android/server/Watchdog$HandlerChecker;

    .line 525
    invoke-static {}, Lcom/android/server/DisplayThread;->getHandler()Landroid/os/Handler;

    move-result-object v3

    const-string v4, "display thread"

    iget-object v5, p0, Lcom/android/server/Watchdog;->mLock:Ljava/lang/Object;

    invoke-direct {v2, v3, v4, v5}, Lcom/android/server/Watchdog$HandlerChecker;-><init>(Landroid/os/Handler;Ljava/lang/String;Ljava/lang/Object;)V

    .line 524
    invoke-static {v2}, Lcom/android/server/Watchdog$HandlerCheckerAndTimeout;->withDefaultTimeout(Lcom/android/server/Watchdog$HandlerChecker;)Lcom/android/server/Watchdog$HandlerCheckerAndTimeout;

    move-result-object v2

    .line 523
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 527
    iget-object v1, p0, Lcom/android/server/Watchdog;->mHandlerCheckers:Ljava/util/ArrayList;

    new-instance v2, Lcom/android/server/Watchdog$HandlerChecker;

    .line 530
    invoke-static {}, Lcom/android/server/AnimationThread;->getHandler()Landroid/os/Handler;

    move-result-object v3

    const-string v4, "animation thread"

    iget-object v5, p0, Lcom/android/server/Watchdog;->mLock:Ljava/lang/Object;

    invoke-direct {v2, v3, v4, v5}, Lcom/android/server/Watchdog$HandlerChecker;-><init>(Landroid/os/Handler;Ljava/lang/String;Ljava/lang/Object;)V

    .line 528
    invoke-static {v2}, Lcom/android/server/Watchdog$HandlerCheckerAndTimeout;->withDefaultTimeout(Lcom/android/server/Watchdog$HandlerChecker;)Lcom/android/server/Watchdog$HandlerCheckerAndTimeout;

    move-result-object v2

    .line 527
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 532
    iget-object v1, p0, Lcom/android/server/Watchdog;->mHandlerCheckers:Ljava/util/ArrayList;

    new-instance v2, Lcom/android/server/Watchdog$HandlerChecker;

    .line 535
    invoke-static {}, Lcom/android/server/wm/SurfaceAnimationThread;->getHandler()Landroid/os/Handler;

    move-result-object v3

    const-string/jumbo v4, "surface animation thread"

    iget-object v5, p0, Lcom/android/server/Watchdog;->mLock:Ljava/lang/Object;

    invoke-direct {v2, v3, v4, v5}, Lcom/android/server/Watchdog$HandlerChecker;-><init>(Landroid/os/Handler;Ljava/lang/String;Ljava/lang/Object;)V

    .line 533
    invoke-static {v2}, Lcom/android/server/Watchdog$HandlerCheckerAndTimeout;->withDefaultTimeout(Lcom/android/server/Watchdog$HandlerChecker;)Lcom/android/server/Watchdog$HandlerCheckerAndTimeout;

    move-result-object v2

    .line 532
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 539
    new-instance v1, Lcom/android/server/Watchdog$BinderThreadMonitor;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/android/server/Watchdog$BinderThreadMonitor;-><init>(Lcom/android/server/Watchdog$BinderThreadMonitor-IA;)V

    invoke-virtual {p0, v1}, Lcom/android/server/Watchdog;->addMonitor(Lcom/android/server/Watchdog$Monitor;)V

    .line 541
    iget-object v1, p0, Lcom/android/server/Watchdog;->mInterestingJavaPids:Ljava/util/List;

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 544
    nop

    .line 548
    invoke-static {}, Lcom/mediatek/aee/ExceptionLog;->getInstance()Lcom/mediatek/aee/ExceptionLog;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/Watchdog;->exceptionHang:Lcom/mediatek/aee/ExceptionLog;

    .line 550
    new-instance v1, Lcom/android/server/am/TraceErrorLogger;

    invoke-direct {v1}, Lcom/android/server/am/TraceErrorLogger;-><init>()V

    iput-object v1, p0, Lcom/android/server/Watchdog;->mTraceErrorLogger:Lcom/android/server/am/TraceErrorLogger;

    .line 551
    return-void
.end method

.method private static addInterestingAidlPids(Ljava/util/HashSet;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashSet<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 839
    .local p0, "pids":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/Integer;>;"
    invoke-static {}, Landroid/os/ServiceManager;->getServiceDebugInfo()[Landroid/os/ServiceDebugInfo;

    move-result-object v0

    .line 840
    .local v0, "infos":[Landroid/os/ServiceDebugInfo;
    if-nez v0, :cond_7

    return-void

    .line 842
    :cond_7
    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_a
    if-ge v3, v1, :cond_2e

    aget-object v4, v0, v3

    .line 843
    .local v4, "info":Landroid/os/ServiceDebugInfo;
    sget-object v5, Lcom/android/server/Watchdog;->AIDL_INTERFACE_PREFIXES_OF_INTEREST:[Ljava/lang/String;

    array-length v6, v5

    move v7, v2

    :goto_12
    nop

    if-ge v7, v6, :cond_2b

    aget-object v8, v5, v7

    .line 844
    .local v8, "prefix":Ljava/lang/String;
    iget-object v9, v4, Landroid/os/ServiceDebugInfo;->name:Ljava/lang/String;

    invoke-virtual {v9, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_28

    .line 845
    iget v9, v4, Landroid/os/ServiceDebugInfo;->debugPid:I

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {p0, v9}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 843
    .end local v8    # "prefix":Ljava/lang/String;
    :cond_28
    add-int/lit8 v7, v7, 0x1

    goto :goto_12

    .line 842
    .end local v4    # "info":Landroid/os/ServiceDebugInfo;
    :cond_2b
    add-int/lit8 v3, v3, 0x1

    goto :goto_a

    .line 849
    :cond_2e
    return-void
.end method

.method private static addInterestingHidlPids(Ljava/util/HashSet;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashSet<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 819
    .local p0, "pids":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/Integer;>;"
    :try_start_0
    invoke-static {}, Landroid/hidl/manager/V1_0/IServiceManager;->getService()Landroid/hidl/manager/V1_0/IServiceManager;

    move-result-object v0

    .line 820
    .local v0, "serviceManager":Landroid/hidl/manager/V1_0/IServiceManager;
    nop

    .line 821
    invoke-interface {v0}, Landroid/hidl/manager/V1_0/IServiceManager;->debugDump()Ljava/util/ArrayList;

    move-result-object v1

    .line 822
    .local v1, "dump":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/hidl/manager/V1_0/IServiceManager$InstanceDebugInfo;>;"
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_37

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/hidl/manager/V1_0/IServiceManager$InstanceDebugInfo;

    .line 823
    .local v3, "info":Landroid/hidl/manager/V1_0/IServiceManager$InstanceDebugInfo;
    iget v4, v3, Landroid/hidl/manager/V1_0/IServiceManager$InstanceDebugInfo;->pid:I

    const/4 v5, -0x1

    if-ne v4, v5, :cond_1f

    .line 824
    goto :goto_d

    .line 827
    :cond_1f
    sget-object v4, Lcom/android/server/Watchdog;->HAL_INTERFACES_OF_INTEREST:Ljava/util/List;

    iget-object v5, v3, Landroid/hidl/manager/V1_0/IServiceManager$InstanceDebugInfo;->interfaceName:Ljava/lang/String;

    invoke-interface {v4, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2a

    .line 828
    goto :goto_d

    .line 831
    :cond_2a
    iget v4, v3, Landroid/hidl/manager/V1_0/IServiceManager$InstanceDebugInfo;->pid:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {p0, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    :try_end_33
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_33} :catch_35

    .line 832
    nop

    .end local v3    # "info":Landroid/hidl/manager/V1_0/IServiceManager$InstanceDebugInfo;
    goto :goto_d

    .line 833
    .end local v0    # "serviceManager":Landroid/hidl/manager/V1_0/IServiceManager;
    .end local v1    # "dump":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/hidl/manager/V1_0/IServiceManager$InstanceDebugInfo;>;"
    :catch_35
    move-exception v0

    goto :goto_39

    .line 822
    .restart local v0    # "serviceManager":Landroid/hidl/manager/V1_0/IServiceManager;
    .restart local v1    # "dump":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/hidl/manager/V1_0/IServiceManager$InstanceDebugInfo;>;"
    :cond_37
    nop

    .line 835
    .end local v0    # "serviceManager":Landroid/hidl/manager/V1_0/IServiceManager;
    .end local v1    # "dump":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/hidl/manager/V1_0/IServiceManager$InstanceDebugInfo;>;"
    goto :goto_3f

    .line 833
    :goto_39
    nop

    .line 834
    .local v0, "e":Landroid/os/RemoteException;
    const-string v1, "Watchdog"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 836
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_3f
    return-void
.end method

.method private breakCrashLoop()V
    .registers 4

    .line 1293
    :try_start_0
    new-instance v0, Ljava/io/FileWriter;

    const-string v1, "/dev/kmsg_debug"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Ljava/io/FileWriter;-><init>(Ljava/lang/String;Z)V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_8} :catch_11

    .line 1294
    .local v0, "kmsg":Ljava/io/FileWriter;
    :try_start_8
    const-string v1, "Fatal reset to escape the system_server crashing loop\n"

    invoke-virtual {v0, v1}, Ljava/io/FileWriter;->append(Ljava/lang/CharSequence;)Ljava/io/Writer;
    :try_end_d
    .catchall {:try_start_8 .. :try_end_d} :catchall_13

    .line 1295
    :try_start_d
    invoke-virtual {v0}, Ljava/io/FileWriter;->close()V
    :try_end_10
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_10} :catch_11

    .line 1297
    .end local v0    # "kmsg":Ljava/io/FileWriter;
    goto :goto_25

    .line 1295
    :catch_11
    move-exception v0

    goto :goto_1d

    .line 1293
    .restart local v0    # "kmsg":Ljava/io/FileWriter;
    :catchall_13
    move-exception v1

    :try_start_14
    invoke-virtual {v0}, Ljava/io/FileWriter;->close()V
    :try_end_17
    .catchall {:try_start_14 .. :try_end_17} :catchall_18

    goto :goto_1c

    :catchall_18
    move-exception v2

    :try_start_19
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local p0    # "this":Lcom/android/server/Watchdog;
    :goto_1c
    throw v1
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_19 .. :try_end_1d} :catch_11

    .line 1295
    .end local v0    # "kmsg":Ljava/io/FileWriter;
    .restart local p0    # "this":Lcom/android/server/Watchdog;
    :goto_1d
    nop

    .line 1296
    .local v0, "e":Ljava/io/IOException;
    const-string v1, "Watchdog"

    const-string v2, "Failed to append to kmsg"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1298
    .end local v0    # "e":Ljava/io/IOException;
    :goto_25
    const/16 v0, 0x63

    invoke-direct {p0, v0}, Lcom/android/server/Watchdog;->doSysRq(C)V

    .line 1299
    return-void
.end method

.method private describeCheckersLocked(Ljava/util/List;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/server/Watchdog$HandlerChecker;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 807
    .local p1, "checkers":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/Watchdog$HandlerChecker;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x80

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 808
    .local v0, "builder":Ljava/lang/StringBuilder;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_8
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_29

    .line 809
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_19

    .line 810
    const-string v2, ", "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 812
    :cond_19
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/Watchdog$HandlerChecker;

    invoke-virtual {v2}, Lcom/android/server/Watchdog$HandlerChecker;->describeBlockedStateLocked()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 808
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_29
    nop

    .line 814
    .end local v1    # "i":I
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private doSysRq(C)V
    .registers 5
    .param p1, "c"    # C

    .line 1190
    :try_start_0
    new-instance v0, Ljava/io/FileWriter;

    const-string v1, "/proc/sysrq-trigger"

    invoke-direct {v0, v1}, Ljava/io/FileWriter;-><init>(Ljava/lang/String;)V

    .line 1191
    .local v0, "sysrq_trigger":Ljava/io/FileWriter;
    invoke-virtual {v0, p1}, Ljava/io/FileWriter;->write(I)V

    .line 1192
    invoke-virtual {v0}, Ljava/io/FileWriter;->close()V
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_d} :catch_e

    .line 1195
    .end local v0    # "sysrq_trigger":Ljava/io/FileWriter;
    goto :goto_16

    .line 1193
    :catch_e
    move-exception v0

    .line 1194
    .local v0, "e":Ljava/io/IOException;
    const-string v1, "Watchdog"

    const-string v2, "Failed to write to /proc/sysrq-trigger"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1196
    .end local v0    # "e":Ljava/io/IOException;
    :goto_16
    return-void
.end method

.method private evaluateCheckerCompletionLocked()I
    .registers 5

    .line 787
    const/4 v0, 0x0

    .line 788
    .local v0, "state":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_2
    iget-object v2, p0, Lcom/android/server/Watchdog;->mHandlerCheckers:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_21

    .line 789
    iget-object v2, p0, Lcom/android/server/Watchdog;->mHandlerCheckers:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/Watchdog$HandlerCheckerAndTimeout;

    invoke-virtual {v2}, Lcom/android/server/Watchdog$HandlerCheckerAndTimeout;->checker()Lcom/android/server/Watchdog$HandlerChecker;

    move-result-object v2

    .line 790
    .local v2, "hc":Lcom/android/server/Watchdog$HandlerChecker;
    invoke-virtual {v2}, Lcom/android/server/Watchdog$HandlerChecker;->getCompletionStateLocked()I

    move-result v3

    invoke-static {v0, v3}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 788
    .end local v2    # "hc":Lcom/android/server/Watchdog$HandlerChecker;
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_21
    nop

    .line 792
    .end local v1    # "i":I
    return v0
.end method

.method private getCheckersWithStateLocked(I)Ljava/util/ArrayList;
    .registers 6
    .param p1, "completionState"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/ArrayList<",
            "Lcom/android/server/Watchdog$HandlerChecker;",
            ">;"
        }
    .end annotation

    .line 796
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 797
    .local v0, "checkers":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/Watchdog$HandlerChecker;>;"
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_6
    iget-object v2, p0, Lcom/android/server/Watchdog;->mHandlerCheckers:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_26

    .line 798
    iget-object v2, p0, Lcom/android/server/Watchdog;->mHandlerCheckers:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/Watchdog$HandlerCheckerAndTimeout;

    invoke-virtual {v2}, Lcom/android/server/Watchdog$HandlerCheckerAndTimeout;->checker()Lcom/android/server/Watchdog$HandlerChecker;

    move-result-object v2

    .line 799
    .local v2, "hc":Lcom/android/server/Watchdog$HandlerChecker;
    invoke-virtual {v2}, Lcom/android/server/Watchdog$HandlerChecker;->getCompletionStateLocked()I

    move-result v3

    if-ne v3, p1, :cond_23

    .line 800
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 797
    .end local v2    # "hc":Lcom/android/server/Watchdog$HandlerChecker;
    :cond_23
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_26
    nop

    .line 803
    .end local v1    # "i":I
    return-object v0
.end method

.method public static getInstance()Lcom/android/server/Watchdog;
    .registers 1

    .line 484
    sget-object v0, Lcom/android/server/Watchdog;->sWatchdog:Lcom/android/server/Watchdog;

    if-nez v0, :cond_b

    .line 485
    new-instance v0, Lcom/android/server/Watchdog;

    invoke-direct {v0}, Lcom/android/server/Watchdog;-><init>()V

    sput-object v0, Lcom/android/server/Watchdog;->sWatchdog:Lcom/android/server/Watchdog;

    .line 488
    :cond_b
    sget-object v0, Lcom/android/server/Watchdog;->sWatchdog:Lcom/android/server/Watchdog;

    return-object v0
.end method

.method static getInterestingNativePids()Ljava/util/ArrayList;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 852
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 853
    .local v0, "pids":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/Integer;>;"
    invoke-static {v0}, Lcom/android/server/Watchdog;->addInterestingAidlPids(Ljava/util/HashSet;)V

    .line 854
    const-string/jumbo v1, "hwservicemanager.disabled"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_15

    .line 855
    invoke-static {v0}, Lcom/android/server/Watchdog;->addInterestingHidlPids(Ljava/util/HashSet;)V

    .line 858
    :cond_15
    sget-object v1, Lcom/android/server/Watchdog;->NATIVE_STACKS_OF_INTEREST:[Ljava/lang/String;

    invoke-static {v1}, Landroid/os/Process;->getPidsForCommands([Ljava/lang/String;)[I

    move-result-object v1

    .line 859
    .local v1, "nativePids":[I
    if-eqz v1, :cond_2d

    .line 860
    array-length v3, v1

    :goto_1e
    nop

    if-ge v2, v3, :cond_2d

    aget v4, v1, v2

    .line 861
    .local v4, "i":I
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 860
    .end local v4    # "i":I
    add-int/lit8 v2, v2, 0x1

    goto :goto_1e

    .line 865
    :cond_2d
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v2
.end method

.method private getPSI(Ljava/lang/String;)I
    .registers 7
    .param p1, "type"    # Ljava/lang/String;

    .line 871
    const-string v0, " "

    :try_start_2
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "/proc/pressure/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/16 v2, 0x80

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Landroid/os/FileUtils;->readTextFile(Ljava/io/File;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 872
    .local v1, "psi":Ljava/lang/String;
    invoke-virtual {v1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    aget-object v2, v2, v3

    const/4 v3, 0x6

    invoke-virtual {v2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2

    .line 873
    .local v2, "psi10":F
    invoke-virtual {v1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v4, 0x2

    aget-object v0, v0, v4

    invoke-virtual {v0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0
    :try_end_42
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_42} :catch_44

    .line 877
    .local v0, "psi60":F
    float-to-int v3, v2

    return v3

    .line 878
    .end local v0    # "psi60":F
    .end local v1    # "psi":Ljava/lang/String;
    .end local v2    # "psi10":F
    :catch_44
    move-exception v0

    .line 879
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "getPSI type:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Watchdog"

    invoke-static {v2, v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 881
    .end local v0    # "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    return v0
.end method

.method private static getSfReboot()I
    .registers 2

    .line 229
    const-string/jumbo v0, "service.sf.reboot"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method private getSfStatus()J
    .registers 4

    .line 221
    iget-object v0, p0, Lcom/android/server/Watchdog;->exceptionHang:Lcom/mediatek/aee/ExceptionLog;

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_d

    .line 222
    iget-object v0, p0, Lcom/android/server/Watchdog;->exceptionHang:Lcom/mediatek/aee/ExceptionLog;

    invoke-virtual {v0, v1, v2, v1, v2}, Lcom/mediatek/aee/ExceptionLog;->SFMatterJava(JJ)J

    move-result-wide v0

    return-wide v0

    .line 224
    :cond_d
    return-wide v1
.end method

.method private hasActiveUsbConnection()Z
    .registers 4

    .line 1241
    :try_start_0
    new-instance v0, Ljava/io/File;

    const-string v1, "/sys/class/android_usb/android0/state"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/16 v1, 0x80

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/os/FileUtils;->readTextFile(Ljava/io/File;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1243
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 1244
    .local v0, "state":Ljava/lang/String;
    const-string v1, "CONFIGURED"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_18
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_18} :catch_1e

    if-eqz v1, :cond_1c

    .line 1245
    const/4 v1, 0x1

    return v1

    .line 1244
    :cond_1c
    nop

    .line 1249
    .end local v0    # "state":Ljava/lang/String;
    goto :goto_26

    .line 1247
    :catch_1e
    move-exception v0

    .line 1248
    .local v0, "e":Ljava/io/IOException;
    const-string v1, "Watchdog"

    const-string v2, "Failed to determine if device was on USB"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1250
    .end local v0    # "e":Ljava/io/IOException;
    :goto_26
    const/4 v0, 0x0

    return v0
.end method

.method private isCrashLoopFound()Z
    .registers 16

    .line 1254
    invoke-static {}, Landroid/sysprop/WatchdogProperties;->fatal_count()Ljava/util/Optional;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 1255
    .local v0, "fatalCount":I
    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 1256
    invoke-static {}, Landroid/sysprop/WatchdogProperties;->fatal_window_seconds()Ljava/util/Optional;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    int-to-long v4, v2

    .line 1255
    invoke-virtual {v3, v4, v5}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v2

    .line 1257
    .local v2, "fatalWindowMs":J
    const-string v4, "Watchdog"

    if-eqz v0, :cond_32

    const-wide/16 v5, 0x0

    cmp-long v5, v2, v5

    if-nez v5, :cond_33

    :cond_32
    goto :goto_9c

    .line 1266
    :cond_33
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    .line 1267
    .local v5, "nowMs":J
    invoke-direct {p0}, Lcom/android/server/Watchdog;->readTimeoutHistory()[Ljava/lang/String;

    move-result-object v7

    .line 1268
    .local v7, "rawCrashHistory":[Ljava/lang/String;
    new-instance v8, Ljava/util/ArrayList;

    array-length v9, v7

    sub-int/2addr v9, v0

    const/4 v10, 0x1

    sub-int/2addr v9, v10

    .line 1270
    invoke-static {v1, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    array-length v11, v7

    .line 1268
    invoke-static {v7, v9, v11}, Ljava/util/Arrays;->copyOfRange([Ljava/lang/Object;II)[Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [Ljava/lang/String;

    invoke-static {v9}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v9

    invoke-direct {v8, v9}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1273
    .local v8, "crashHistory":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1274
    invoke-direct {p0, v8}, Lcom/android/server/Watchdog;->writeTimeoutHistory(Ljava/lang/Iterable;)V

    .line 1277
    invoke-direct {p0}, Lcom/android/server/Watchdog;->hasActiveUsbConnection()Z

    move-result v9

    if-eqz v9, :cond_64

    .line 1278
    return v1

    .line 1283
    :cond_64
    :try_start_64
    invoke-virtual {v8, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-static {v9}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v11
    :try_end_6e
    .catch Ljava/lang/NumberFormatException; {:try_start_64 .. :try_end_6e} :catch_7d

    .line 1288
    .local v11, "firstCrashMs":J
    nop

    .line 1289
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-lt v4, v0, :cond_7c

    sub-long v13, v5, v11

    cmp-long v4, v13, v2

    if-gez v4, :cond_7c

    move v1, v10

    :cond_7c
    return v1

    .line 1284
    .end local v11    # "firstCrashMs":J
    :catch_7d
    move-exception v9

    .line 1285
    .local v9, "t":Ljava/lang/NumberFormatException;
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Failed to parseLong "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v4, v10, v9}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1286
    invoke-direct {p0}, Lcom/android/server/Watchdog;->resetTimeoutHistory()V

    .line 1287
    return v1

    .line 1258
    .end local v5    # "nowMs":J
    .end local v7    # "rawCrashHistory":[Ljava/lang/String;
    .end local v8    # "crashHistory":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v9    # "t":Ljava/lang/NumberFormatException;
    :goto_9c
    int-to-long v5, v0

    cmp-long v5, v5, v2

    if-eqz v5, :cond_b5

    .line 1259
    const-string/jumbo v5, "framework_watchdog.fatal_count"

    const-string/jumbo v6, "framework_watchdog.fatal_window.second"

    filled-new-array {v5, v6}, [Ljava/lang/Object;

    move-result-object v5

    const-string/jumbo v6, "sysprops \'%s\' and \'%s\' should be set or unset together"

    invoke-static {v6, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1262
    :cond_b5
    return v1
.end method

.method private static isInterestingJavaProcess(Ljava/lang/String;)Z
    .registers 2
    .param p0, "processName"    # Ljava/lang/String;

    .line 636
    sget-object v0, Lcom/android/server/StorageManagerService;->sMediaStoreAuthorityProcessName:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    nop

    if-nez v0, :cond_14

    .line 637
    const-string v0, "com.android.phone"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    goto :goto_14

    :cond_12
    const/4 v0, 0x0

    goto :goto_15

    :cond_14
    :goto_14
    const/4 v0, 0x1

    .line 636
    :goto_15
    return v0
.end method

.method private logWatchog(ZLjava/lang/String;Ljava/util/ArrayList;)V
    .registers 24
    .param p1, "preWatchdog"    # Z
    .param p2, "subject"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 1100
    .local p3, "pids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    move-object/from16 v8, p0

    move-object/from16 v7, p2

    invoke-static {}, Lcom/android/server/criticalevents/CriticalEventLog;->getInstance()Lcom/android/server/criticalevents/CriticalEventLog;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/criticalevents/CriticalEventLog;->logLinesForSystemServerTraceFile()Ljava/lang/String;

    move-result-object v18

    .line 1101
    .local v18, "criticalEvents":Ljava/lang/String;
    iget-object v0, v8, Lcom/android/server/Watchdog;->mTraceErrorLogger:Lcom/android/server/am/TraceErrorLogger;

    invoke-virtual {v0}, Lcom/android/server/am/TraceErrorLogger;->generateErrorId()Ljava/util/UUID;

    move-result-object v6

    .line 1102
    .local v6, "errorId":Ljava/util/UUID;
    iget-object v0, v8, Lcom/android/server/Watchdog;->mTraceErrorLogger:Lcom/android/server/am/TraceErrorLogger;

    invoke-virtual {v0}, Lcom/android/server/am/TraceErrorLogger;->isAddErrorIdEnabled()Z

    move-result v0

    const-string/jumbo v1, "system_server"

    if-eqz v0, :cond_2b

    .line 1103
    iget-object v0, v8, Lcom/android/server/Watchdog;->mTraceErrorLogger:Lcom/android/server/am/TraceErrorLogger;

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v2

    invoke-virtual {v0, v1, v2, v6}, Lcom/android/server/am/TraceErrorLogger;->addProcessInfoAndErrorIdToTrace(Ljava/lang/String;ILjava/util/UUID;)V

    .line 1105
    iget-object v0, v8, Lcom/android/server/Watchdog;->mTraceErrorLogger:Lcom/android/server/am/TraceErrorLogger;

    invoke-virtual {v0, v7, v6}, Lcom/android/server/am/TraceErrorLogger;->addSubjectToTrace(Ljava/lang/String;Ljava/util/UUID;)V

    .line 1109
    :cond_2b
    if-eqz p1, :cond_51

    .line 1110
    iget-object v0, v8, Lcom/android/server/Watchdog;->exceptionHang:Lcom/mediatek/aee/ExceptionLog;

    if-eqz v0, :cond_3e

    .line 1111
    iget-object v0, v8, Lcom/android/server/Watchdog;->exceptionHang:Lcom/mediatek/aee/ExceptionLog;

    const-wide/16 v1, 0x168

    invoke-virtual {v0, v1, v2}, Lcom/mediatek/aee/ExceptionLog;->WDTMatterJava(J)V

    .line 1112
    iget-object v0, v8, Lcom/android/server/Watchdog;->exceptionHang:Lcom/mediatek/aee/ExceptionLog;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/mediatek/aee/ExceptionLog;->switchFtrace(I)V

    .line 1114
    :cond_3e
    const-string/jumbo v0, "pre_watchdog"

    .line 1115
    .local v0, "dropboxTag":Ljava/lang/String;
    invoke-static {}, Lcom/android/server/criticalevents/CriticalEventLog;->getInstance()Lcom/android/server/criticalevents/CriticalEventLog;

    move-result-object v1

    invoke-virtual {v1, v7}, Lcom/android/server/criticalevents/CriticalEventLog;->logHalfWatchdog(Ljava/lang/String;)V

    .line 1116
    const/16 v1, 0x1cc

    invoke-static {v1}, Lcom/android/internal/util/FrameworkStatsLog;->write(I)V

    move-object/from16 v19, v0

    goto/16 :goto_d1

    .line 1118
    .end local v0    # "dropboxTag":Ljava/lang/String;
    :cond_51
    const-string/jumbo v0, "watchdog"

    .line 1119
    .restart local v0    # "dropboxTag":Ljava/lang/String;
    invoke-static {}, Lcom/android/server/criticalevents/CriticalEventLog;->getInstance()Lcom/android/server/criticalevents/CriticalEventLog;

    move-result-object v2

    invoke-virtual {v2, v7, v6}, Lcom/android/server/criticalevents/CriticalEventLog;->logWatchdog(Ljava/lang/String;Ljava/util/UUID;)V

    .line 1121
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "**SWT happen **"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "Watchdog"

    invoke-static {v3, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1122
    iget-object v2, v8, Lcom/android/server/Watchdog;->exceptionHang:Lcom/mediatek/aee/ExceptionLog;

    if-eqz v2, :cond_7b

    .line 1123
    iget-object v2, v8, Lcom/android/server/Watchdog;->exceptionHang:Lcom/mediatek/aee/ExceptionLog;

    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Lcom/mediatek/aee/ExceptionLog;->switchFtrace(I)V

    .line 1125
    :cond_7b
    iget-boolean v2, v8, Lcom/android/server/Watchdog;->mSfHang:Z

    if-eqz v2, :cond_89

    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_89

    const-string/jumbo v2, "surfaceflinger hang."

    goto :goto_8b

    :cond_89
    const-string v2, ""

    .line 1126
    .local v2, "sfLog":Ljava/lang/String;
    :goto_8b
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_93

    move-object v3, v7

    goto :goto_94

    :cond_93
    move-object v3, v2

    :goto_94
    const/16 v4, 0xaf2

    invoke-static {v4, v3}, Landroid/util/EventLog;->writeEvent(ILjava/lang/String;)I

    .line 1127
    iget-object v3, v8, Lcom/android/server/Watchdog;->exceptionHang:Lcom/mediatek/aee/ExceptionLog;

    if-eqz v3, :cond_a4

    .line 1128
    iget-object v3, v8, Lcom/android/server/Watchdog;->exceptionHang:Lcom/mediatek/aee/ExceptionLog;

    const-wide/16 v4, 0x1a4

    invoke-virtual {v3, v4, v5}, Lcom/mediatek/aee/ExceptionLog;->WDTMatterJava(J)V

    .line 1133
    :cond_a4
    const/16 v3, 0xb9

    invoke-static {v3, v7}, Lcom/android/internal/util/FrameworkStatsLog;->write(ILjava/lang/String;)V

    .line 1135
    invoke-static {}, Lcom/ape/smartlab/tracker/SmartLabEvent;->isSupport()Z

    move-result v3

    if-eqz v3, :cond_cf

    iget-object v3, v8, Lcom/android/server/Watchdog;->mContext:Landroid/content/Context;

    if-eqz v3, :cond_cf

    .line 1136
    new-instance v3, Lcom/ape/smartlab/tracker/SmartLabEvent;

    const v4, 0x2fbe4a45

    invoke-direct {v3, v4}, Lcom/ape/smartlab/tracker/SmartLabEvent;-><init>(I)V

    .line 1137
    .local v3, "event":Lcom/ape/smartlab/tracker/SmartLabEvent;
    const-string v4, "am_time"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    invoke-virtual {v3, v4, v9, v10}, Lcom/ape/smartlab/tracker/SmartLabEvent;->put(Ljava/lang/String;J)Lcom/ape/smartlab/tracker/SmartLabEvent;

    .line 1138
    const-string/jumbo v4, "type"

    invoke-virtual {v3, v4, v1}, Lcom/ape/smartlab/tracker/SmartLabEvent;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/ape/smartlab/tracker/SmartLabEvent;

    .line 1139
    iget-object v1, v8, Lcom/android/server/Watchdog;->mContext:Landroid/content/Context;

    invoke-virtual {v3, v1}, Lcom/ape/smartlab/tracker/SmartLabEvent;->apply(Landroid/content/Context;)Z

    .line 1144
    .end local v2    # "sfLog":Ljava/lang/String;
    .end local v3    # "event":Lcom/ape/smartlab/tracker/SmartLabEvent;
    :cond_cf
    move-object/from16 v19, v0

    .end local v0    # "dropboxTag":Ljava/lang/String;
    .local v19, "dropboxTag":Ljava/lang/String;
    :goto_d1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    .line 1145
    .local v4, "anrTime":J
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-object v3, v0

    .line 1146
    .local v3, "report":Ljava/lang/StringBuilder;
    invoke-static {}, Lcom/android/server/ResourcePressureUtil;->currentPsiState()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1147
    new-instance v0, Lcom/android/internal/os/ProcessCpuTracker;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/internal/os/ProcessCpuTracker;-><init>(Z)V

    move-object v2, v0

    .line 1148
    .local v2, "processCpuTracker":Lcom/android/internal/os/ProcessCpuTracker;
    new-instance v13, Ljava/io/StringWriter;

    invoke-direct {v13}, Ljava/io/StringWriter;-><init>()V

    .line 1149
    .local v13, "tracesFileException":Ljava/io/StringWriter;
    new-instance v11, Landroid/util/SparseBooleanArray;

    invoke-direct {v11}, Landroid/util/SparseBooleanArray;-><init>()V

    .line 1151
    invoke-static {}, Lcom/android/server/Watchdog;->getInterestingNativePids()Ljava/util/ArrayList;

    move-result-object v0

    invoke-static {v0}, Ljava/util/concurrent/CompletableFuture;->completedFuture(Ljava/lang/Object;)Ljava/util/concurrent/CompletableFuture;

    move-result-object v12

    new-instance v16, Lcom/android/server/SystemServerInitThreadPool$$ExternalSyntheticLambda0;

    invoke-direct/range {v16 .. v16}, Lcom/android/server/SystemServerInitThreadPool$$ExternalSyntheticLambda0;-><init>()V

    .line 1149
    const/16 v17, 0x0

    move-object/from16 v9, p3

    move-object v10, v2

    move-object/from16 v14, p2

    move-object/from16 v15, v18

    invoke-static/range {v9 .. v17}, Lcom/android/server/am/StackTracesDumpHelper;->dumpStackTraces(Ljava/util/ArrayList;Lcom/android/internal/os/ProcessCpuTracker;Landroid/util/SparseBooleanArray;Ljava/util/concurrent/Future;Ljava/io/StringWriter;Ljava/lang/String;Ljava/lang/String;Ljava/util/concurrent/Executor;Lcom/android/internal/os/anr/AnrLatencyTracker;)Ljava/io/File;

    move-result-object v9

    .line 1155
    .local v9, "stack":Ljava/io/File;
    const-wide/16 v0, 0x1388

    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    .line 1156
    invoke-virtual {v2}, Lcom/android/internal/os/ProcessCpuTracker;->update()V

    .line 1157
    const/16 v0, 0xa

    invoke-virtual {v2, v4, v5, v0}, Lcom/android/internal/os/ProcessCpuTracker;->printCurrentState(JI)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1158
    invoke-virtual {v13}, Ljava/io/StringWriter;->getBuffer()Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/StringBuffer;)Ljava/lang/StringBuilder;

    .line 1160
    if-nez p1, :cond_131

    .line 1163
    const/16 v0, 0x77

    invoke-direct {v8, v0}, Lcom/android/server/Watchdog;->doSysRq(C)V

    .line 1164
    const/16 v0, 0x6c

    invoke-direct {v8, v0}, Lcom/android/server/Watchdog;->doSysRq(C)V

    .line 1170
    :cond_131
    new-instance v0, Lcom/android/server/Watchdog$1;

    const-string/jumbo v10, "watchdogWriteToDropbox"

    move-object v1, v0

    move-object v11, v2

    .end local v2    # "processCpuTracker":Lcom/android/internal/os/ProcessCpuTracker;
    .local v11, "processCpuTracker":Lcom/android/internal/os/ProcessCpuTracker;
    move-object/from16 v2, p0

    move-object v12, v3

    .end local v3    # "report":Ljava/lang/StringBuilder;
    .local v12, "report":Ljava/lang/StringBuilder;
    move-object v3, v10

    move-wide v14, v4

    .end local v4    # "anrTime":J
    .local v14, "anrTime":J
    move-object/from16 v4, v19

    move-object v5, v12

    move-object v10, v6

    .end local v6    # "errorId":Ljava/util/UUID;
    .local v10, "errorId":Ljava/util/UUID;
    move-object v6, v9

    move-object v7, v10

    invoke-direct/range {v1 .. v7}, Lcom/android/server/Watchdog$1;-><init>(Lcom/android/server/Watchdog;Ljava/lang/String;Ljava/lang/String;Ljava/lang/StringBuilder;Ljava/io/File;Ljava/util/UUID;)V

    .line 1182
    .local v1, "dropboxThread":Ljava/lang/Thread;
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 1184
    const-wide/16 v2, 0xfa0

    :try_start_14b
    invoke-virtual {v1, v2, v3}, Ljava/lang/Thread;->join(J)V
    :try_end_14e
    .catch Ljava/lang/InterruptedException; {:try_start_14b .. :try_end_14e} :catch_14f

    .line 1185
    :goto_14e
    goto :goto_151

    :catch_14f
    move-exception v0

    goto :goto_14e

    .line 1186
    :goto_151
    return-void
.end method

.method private readTimeoutHistory()[Ljava/lang/String;
    .registers 10

    .line 1215
    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/String;

    .line 1217
    .local v1, "emptyStringArray":[Ljava/lang/String;
    :try_start_3
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/FileReader;

    const-string v4, "/data/system/watchdog-timeout-history.txt"

    invoke-direct {v3, v4}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_f
    .catch Ljava/io/FileNotFoundException; {:try_start_3 .. :try_end_f} :catch_1c
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_f} :catch_1a

    .line 1218
    .local v2, "reader":Ljava/io/BufferedReader;
    :try_start_f
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3
    :try_end_13
    .catchall {:try_start_f .. :try_end_13} :catchall_31

    .line 1219
    .local v3, "line":Ljava/lang/String;
    if-nez v3, :cond_1e

    .line 1220
    nop

    .line 1231
    :try_start_16
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_19
    .catch Ljava/io/FileNotFoundException; {:try_start_16 .. :try_end_19} :catch_1c
    .catch Ljava/io/IOException; {:try_start_16 .. :try_end_19} :catch_1a

    .line 1220
    return-object v1

    .line 1233
    .end local v2    # "reader":Ljava/io/BufferedReader;
    .end local v3    # "line":Ljava/lang/String;
    :catch_1a
    move-exception v0

    goto :goto_66

    .line 1231
    :catch_1c
    move-exception v0

    goto :goto_6f

    .line 1223
    .restart local v2    # "reader":Ljava/io/BufferedReader;
    .restart local v3    # "line":Ljava/lang/String;
    :cond_1e
    :try_start_1e
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    const-string v5, ":"

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 1224
    .local v4, "data":[Ljava/lang/String;
    array-length v5, v4
    :try_end_29
    .catchall {:try_start_1e .. :try_end_29} :catchall_31

    const-string v6, ""

    const/4 v7, 0x1

    if-lt v5, v7, :cond_33

    :try_start_2e
    aget-object v0, v4, v0

    goto :goto_34

    .line 1217
    .end local v3    # "line":Ljava/lang/String;
    .end local v4    # "data":[Ljava/lang/String;
    :catchall_31
    move-exception v0

    goto :goto_5d

    .line 1224
    .restart local v3    # "line":Ljava/lang/String;
    .restart local v4    # "data":[Ljava/lang/String;
    :cond_33
    move-object v0, v6

    .line 1225
    .local v0, "boottime":Ljava/lang/String;
    :goto_34
    array-length v5, v4

    const/4 v8, 0x2

    if-lt v5, v8, :cond_3a

    aget-object v6, v4, v7

    :cond_3a
    move-object v5, v6

    .line 1226
    .local v5, "history":Ljava/lang/String;
    const-string/jumbo v6, "ro.boottime.zygote"

    invoke-static {v6}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_58

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_58

    .line 1227
    const-string v6, ","

    invoke-virtual {v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6
    :try_end_54
    .catchall {:try_start_2e .. :try_end_54} :catchall_31

    .line 1231
    :try_start_54
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    .line 1227
    return-object v6

    .line 1229
    :cond_58
    nop

    .line 1231
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_5c
    .catch Ljava/io/FileNotFoundException; {:try_start_54 .. :try_end_5c} :catch_1c
    .catch Ljava/io/IOException; {:try_start_54 .. :try_end_5c} :catch_1a

    .line 1229
    return-object v1

    .line 1217
    .end local v0    # "boottime":Ljava/lang/String;
    .end local v3    # "line":Ljava/lang/String;
    .end local v4    # "data":[Ljava/lang/String;
    .end local v5    # "history":Ljava/lang/String;
    :goto_5d
    :try_start_5d
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_60
    .catchall {:try_start_5d .. :try_end_60} :catchall_61

    goto :goto_65

    :catchall_61
    move-exception v3

    :try_start_62
    invoke-virtual {v0, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v1    # "emptyStringArray":[Ljava/lang/String;
    .end local p0    # "this":Lcom/android/server/Watchdog;
    :goto_65
    throw v0
    :try_end_66
    .catch Ljava/io/FileNotFoundException; {:try_start_62 .. :try_end_66} :catch_1c
    .catch Ljava/io/IOException; {:try_start_62 .. :try_end_66} :catch_1a

    .line 1233
    .end local v2    # "reader":Ljava/io/BufferedReader;
    .restart local v1    # "emptyStringArray":[Ljava/lang/String;
    .restart local p0    # "this":Lcom/android/server/Watchdog;
    :goto_66
    nop

    .line 1234
    .local v0, "e":Ljava/io/IOException;
    const-string v2, "Watchdog"

    const-string v3, "Failed to read file /data/system/watchdog-timeout-history.txt"

    invoke-static {v2, v3, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1235
    return-object v1

    .line 1231
    .end local v0    # "e":Ljava/io/IOException;
    :goto_6f
    nop

    .line 1232
    .local v0, "e":Ljava/io/FileNotFoundException;
    return-object v1
.end method

.method private resetTimeoutHistory()V
    .registers 2

    .line 1199
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {p0, v0}, Lcom/android/server/Watchdog;->writeTimeoutHistory(Ljava/lang/Iterable;)V

    .line 1200
    return-void
.end method

.method private run()V
    .registers 33

    .line 886
    move-object/from16 v1, p0

    const/4 v0, 0x0

    move v2, v0

    .line 889
    .local v2, "waitedHalf":Z
    :goto_4
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v3

    .line 890
    .local v3, "blockedCheckers":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/Watchdog$HandlerChecker;>;"
    const-string v4, ""

    .line 891
    .local v4, "subject":Ljava/lang/String;
    const/4 v5, 0x1

    .line 892
    .local v5, "allowRestart":Z
    const/4 v6, 0x0

    .line 893
    .local v6, "debuggerWasConnected":I
    const/4 v7, 0x0

    .line 896
    .local v7, "doWaitedPreDump":Z
    const-string v0, "cpu"

    invoke-direct {v1, v0}, Lcom/android/server/Watchdog;->getPSI(Ljava/lang/String;)I

    move-result v8

    .line 897
    .local v8, "PSI_cpu":I
    const-string/jumbo v0, "io"

    invoke-direct {v1, v0}, Lcom/android/server/Watchdog;->getPSI(Ljava/lang/String;)I

    move-result v9

    .line 898
    .local v9, "PSI_io":I
    const-string/jumbo v0, "memory"

    invoke-direct {v1, v0}, Lcom/android/server/Watchdog;->getPSI(Ljava/lang/String;)I

    move-result v10

    .line 899
    .local v10, "PSI_memory":I
    const-string v0, "Watchdog"

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v12, "run psi cpu:"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, " io:"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, " memory:"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v0, v11}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 904
    iget-wide v11, v1, Lcom/android/server/Watchdog;->mWatchdogTimeoutMillis:J

    .line 905
    .local v11, "watchdogTimeoutMillis":J
    const-wide/16 v13, 0x4

    div-long v13, v11, v13

    .line 908
    .local v13, "checkIntervalMillis":J
    const/4 v15, 0x0

    iput-boolean v15, v1, Lcom/android/server/Watchdog;->mSfHang:Z

    .line 909
    iget-object v0, v1, Lcom/android/server/Watchdog;->exceptionHang:Lcom/mediatek/aee/ExceptionLog;

    if-eqz v0, :cond_61

    .line 910
    iget-object v0, v1, Lcom/android/server/Watchdog;->exceptionHang:Lcom/mediatek/aee/ExceptionLog;

    move-object/from16 v16, v3

    move-object/from16 v17, v4

    .end local v3    # "blockedCheckers":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/Watchdog$HandlerChecker;>;"
    .end local v4    # "subject":Ljava/lang/String;
    .local v16, "blockedCheckers":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/Watchdog$HandlerChecker;>;"
    .local v17, "subject":Ljava/lang/String;
    const-wide/16 v3, 0x12c

    invoke-virtual {v0, v3, v4}, Lcom/mediatek/aee/ExceptionLog;->WDTMatterJava(J)V

    goto :goto_65

    .line 909
    .end local v16    # "blockedCheckers":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/Watchdog$HandlerChecker;>;"
    .end local v17    # "subject":Ljava/lang/String;
    .restart local v3    # "blockedCheckers":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/Watchdog$HandlerChecker;>;"
    .restart local v4    # "subject":Ljava/lang/String;
    :cond_61
    move-object/from16 v16, v3

    move-object/from16 v17, v4

    .line 912
    .end local v3    # "blockedCheckers":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/Watchdog$HandlerChecker;>;"
    .end local v4    # "subject":Ljava/lang/String;
    .restart local v16    # "blockedCheckers":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/Watchdog$HandlerChecker;>;"
    .restart local v17    # "subject":Ljava/lang/String;
    :goto_65
    iget-object v3, v1, Lcom/android/server/Watchdog;->mLock:Ljava/lang/Object;

    monitor-enter v3

    .line 914
    move-wide/from16 v18, v13

    .line 917
    .local v18, "timeout":J
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_6b
    :try_start_6b
    iget-object v4, v1, Lcom/android/server/Watchdog;->mHandlerCheckers:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v0, v4, :cond_cf

    .line 918
    iget-object v4, v1, Lcom/android/server/Watchdog;->mHandlerCheckers:Ljava/util/ArrayList;

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/Watchdog$HandlerCheckerAndTimeout;

    .line 921
    .local v4, "hc":Lcom/android/server/Watchdog$HandlerCheckerAndTimeout;
    invoke-virtual {v4}, Lcom/android/server/Watchdog$HandlerCheckerAndTimeout;->checker()Lcom/android/server/Watchdog$HandlerChecker;

    move-result-object v15
    :try_end_7f
    .catchall {:try_start_6b .. :try_end_7f} :catchall_c2

    move/from16 v20, v5

    .end local v5    # "allowRestart":Z
    .local v20, "allowRestart":Z
    :try_start_81
    invoke-virtual {v4}, Lcom/android/server/Watchdog$HandlerCheckerAndTimeout;->customTimeoutMillis()Ljava/util/Optional;

    move-result-object v5

    move-object/from16 v21, v4

    .end local v4    # "hc":Lcom/android/server/Watchdog$HandlerCheckerAndTimeout;
    .local v21, "hc":Lcom/android/server/Watchdog$HandlerCheckerAndTimeout;
    sget v4, Landroid/os/Build;->HW_TIMEOUT_MULTIPLIER:I
    :try_end_89
    .catchall {:try_start_81 .. :try_end_89} :catchall_b5

    move/from16 v22, v2

    move-object/from16 v23, v3

    .end local v2    # "waitedHalf":Z
    .local v22, "waitedHalf":Z
    int-to-long v2, v4

    mul-long/2addr v2, v11

    .line 922
    :try_start_8f
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    .line 921
    invoke-virtual {v15, v2, v3}, Lcom/android/server/Watchdog$HandlerChecker;->scheduleCheckLocked(J)V

    .line 917
    .end local v21    # "hc":Lcom/android/server/Watchdog$HandlerCheckerAndTimeout;
    add-int/lit8 v0, v0, 0x1

    move/from16 v5, v20

    move/from16 v2, v22

    move-object/from16 v3, v23

    const/4 v15, 0x0

    goto :goto_6b

    .line 1016
    .end local v0    # "i":I
    .end local v18    # "timeout":J
    :catchall_aa
    move-exception v0

    move-object/from16 v3, v16

    move-object/from16 v4, v17

    move/from16 v5, v20

    move/from16 v2, v22

    goto/16 :goto_393

    .end local v22    # "waitedHalf":Z
    .restart local v2    # "waitedHalf":Z
    :catchall_b5
    move-exception v0

    move/from16 v22, v2

    move-object/from16 v23, v3

    move-object/from16 v3, v16

    move-object/from16 v4, v17

    move/from16 v5, v20

    .end local v2    # "waitedHalf":Z
    .restart local v22    # "waitedHalf":Z
    goto/16 :goto_393

    .end local v20    # "allowRestart":Z
    .end local v22    # "waitedHalf":Z
    .restart local v2    # "waitedHalf":Z
    .restart local v5    # "allowRestart":Z
    :catchall_c2
    move-exception v0

    move/from16 v22, v2

    move-object/from16 v23, v3

    move/from16 v20, v5

    move-object/from16 v3, v16

    move-object/from16 v4, v17

    .end local v2    # "waitedHalf":Z
    .end local v5    # "allowRestart":Z
    .restart local v20    # "allowRestart":Z
    .restart local v22    # "waitedHalf":Z
    goto/16 :goto_393

    .line 917
    .end local v20    # "allowRestart":Z
    .end local v22    # "waitedHalf":Z
    .restart local v0    # "i":I
    .restart local v2    # "waitedHalf":Z
    .restart local v5    # "allowRestart":Z
    .restart local v18    # "timeout":J
    :cond_cf
    move/from16 v22, v2

    move-object/from16 v23, v3

    move/from16 v20, v5

    .line 925
    .end local v0    # "i":I
    .end local v2    # "waitedHalf":Z
    .end local v5    # "allowRestart":Z
    .restart local v20    # "allowRestart":Z
    .restart local v22    # "waitedHalf":Z
    if-lez v6, :cond_d9

    .line 926
    add-int/lit8 v6, v6, -0x1

    .line 933
    :cond_d9
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    move-wide/from16 v4, v18

    .line 934
    .end local v18    # "timeout":J
    .local v2, "start":J
    .local v4, "timeout":J
    :goto_df
    const-wide/16 v18, 0x0

    cmp-long v0, v4, v18

    if-lez v0, :cond_10b

    .line 935
    invoke-static {}, Landroid/os/Debug;->isDebuggerConnected()Z

    move-result v0
    :try_end_e9
    .catchall {:try_start_8f .. :try_end_e9} :catchall_aa

    if-eqz v0, :cond_ed

    .line 936
    const/4 v0, 0x2

    move v6, v0

    .line 939
    :cond_ed
    :try_start_ed
    iget-object v0, v1, Lcom/android/server/Watchdog;->mLock:Ljava/lang/Object;

    invoke-virtual {v0, v4, v5}, Ljava/lang/Object;->wait(J)V
    :try_end_f2
    .catch Ljava/lang/InterruptedException; {:try_start_ed .. :try_end_f2} :catch_f3
    .catchall {:try_start_ed .. :try_end_f2} :catchall_aa

    .line 943
    goto :goto_fa

    .line 941
    :catch_f3
    move-exception v0

    nop

    .line 942
    .local v0, "e":Ljava/lang/InterruptedException;
    :try_start_f5
    const-string v15, "Watchdog"

    invoke-static {v15, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 944
    .end local v0    # "e":Ljava/lang/InterruptedException;
    :goto_fa
    invoke-static {}, Landroid/os/Debug;->isDebuggerConnected()Z

    move-result v0

    if-eqz v0, :cond_102

    .line 945
    const/4 v0, 0x2

    move v6, v0

    .line 947
    :cond_102
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v18

    sub-long v18, v18, v2

    sub-long v4, v13, v18

    goto :goto_df

    .line 951
    :cond_10b
    invoke-direct/range {p0 .. p0}, Lcom/android/server/Watchdog;->getSfStatus()J

    move-result-wide v18

    move-wide/from16 v24, v18

    .line 954
    .local v24, "sfHangTime":J
    const-wide/32 v18, 0x9c40

    move-wide/from16 v26, v2

    move-wide/from16 v2, v24

    .end local v24    # "sfHangTime":J
    .local v2, "sfHangTime":J
    .local v26, "start":J
    cmp-long v0, v2, v18

    if-lez v0, :cond_1a0

    .line 955
    const-string v0, "Watchdog"

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move-wide/from16 v28, v4

    .end local v4    # "timeout":J
    .local v28, "timeout":J
    const-string v4, "**SF hang Time **"

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 956
    const/4 v0, 0x1

    iput-boolean v0, v1, Lcom/android/server/Watchdog;->mSfHang:Z

    .line 957
    const/4 v4, 0x2

    invoke-direct {v1, v4}, Lcom/android/server/Watchdog;->getCheckersWithStateLocked(I)Ljava/util/ArrayList;

    move-result-object v0
    :try_end_13c
    .catchall {:try_start_f5 .. :try_end_13c} :catchall_aa

    move-object v4, v0

    .line 958
    .end local v16    # "blockedCheckers":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/Watchdog$HandlerChecker;>;"
    .local v4, "blockedCheckers":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/Watchdog$HandlerChecker;>;"
    :try_start_13d
    new-instance v0, Ljava/util/ArrayList;

    iget-object v5, v1, Lcom/android/server/Watchdog;->mInterestingJavaPids:Ljava/util/List;

    invoke-direct {v0, v5}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 959
    .local v0, "pids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const-string v5, ""
    :try_end_146
    .catchall {:try_start_13d .. :try_end_146} :catchall_196

    .line 961
    .end local v17    # "subject":Ljava/lang/String;
    .local v5, "subject":Ljava/lang/String;
    :try_start_146
    invoke-static {}, Lcom/ape/smartlab/tracker/SmartLabEvent;->isSupport()Z

    move-result v15

    if-eqz v15, :cond_18a

    iget-object v15, v1, Lcom/android/server/Watchdog;->mContext:Landroid/content/Context;

    if-eqz v15, :cond_18a

    .line 962
    new-instance v15, Lcom/ape/smartlab/tracker/SmartLabEvent;

    move-object/from16 v16, v0

    const v0, 0x2fcd8c8f

    .end local v0    # "pids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .local v16, "pids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    invoke-direct {v15, v0}, Lcom/ape/smartlab/tracker/SmartLabEvent;-><init>(I)V

    move-object v0, v15

    .line 963
    .local v0, "event":Lcom/ape/smartlab/tracker/SmartLabEvent;
    const-string v15, "PSI_cpu"

    invoke-virtual {v0, v15, v8}, Lcom/ape/smartlab/tracker/SmartLabEvent;->put(Ljava/lang/String;I)Lcom/ape/smartlab/tracker/SmartLabEvent;

    .line 964
    const-string v15, "PSI_io"

    invoke-virtual {v0, v15, v9}, Lcom/ape/smartlab/tracker/SmartLabEvent;->put(Ljava/lang/String;I)Lcom/ape/smartlab/tracker/SmartLabEvent;

    .line 965
    const-string v15, "PSI_memory"

    invoke-virtual {v0, v15, v10}, Lcom/ape/smartlab/tracker/SmartLabEvent;->put(Ljava/lang/String;I)Lcom/ape/smartlab/tracker/SmartLabEvent;

    .line 966
    const-string/jumbo v15, "waitState"

    move-wide/from16 v30, v2

    .end local v2    # "sfHangTime":J
    .local v30, "sfHangTime":J
    const/4 v2, -0x1

    invoke-virtual {v0, v15, v2}, Lcom/ape/smartlab/tracker/SmartLabEvent;->put(Ljava/lang/String;I)Lcom/ape/smartlab/tracker/SmartLabEvent;

    .line 967
    iget-object v2, v1, Lcom/android/server/Watchdog;->mContext:Landroid/content/Context;

    invoke-virtual {v0, v2}, Lcom/ape/smartlab/tracker/SmartLabEvent;->apply(Landroid/content/Context;)Z

    .line 968
    const-string v2, "Watchdog"

    const-string v3, "**Get wait Time **-1"

    invoke-static {v2, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_17f
    .catchall {:try_start_146 .. :try_end_17f} :catchall_181

    .line 969
    nop

    .end local v0    # "event":Lcom/ape/smartlab/tracker/SmartLabEvent;
    goto :goto_18e

    .line 1016
    .end local v16    # "pids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .end local v26    # "start":J
    .end local v28    # "timeout":J
    .end local v30    # "sfHangTime":J
    :catchall_181
    move-exception v0

    move-object v3, v4

    move-object v4, v5

    move/from16 v5, v20

    move/from16 v2, v22

    goto/16 :goto_393

    .line 961
    .local v0, "pids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .restart local v2    # "sfHangTime":J
    .restart local v26    # "start":J
    .restart local v28    # "timeout":J
    :cond_18a
    move-object/from16 v16, v0

    move-wide/from16 v30, v2

    .line 1016
    .end local v0    # "pids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .end local v2    # "sfHangTime":J
    .end local v26    # "start":J
    .end local v28    # "timeout":J
    .restart local v16    # "pids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    :goto_18e
    move-object v3, v4

    move-object v4, v5

    move-object/from16 v5, v16

    move/from16 v2, v22

    goto/16 :goto_255

    .end local v5    # "subject":Ljava/lang/String;
    .end local v16    # "pids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .restart local v17    # "subject":Ljava/lang/String;
    :catchall_196
    move-exception v0

    move-object v3, v4

    move-object/from16 v4, v17

    move/from16 v5, v20

    move/from16 v2, v22

    goto/16 :goto_393

    .line 972
    .restart local v2    # "sfHangTime":J
    .local v4, "timeout":J
    .local v16, "blockedCheckers":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/Watchdog$HandlerChecker;>;"
    .restart local v26    # "start":J
    :cond_1a0
    move-wide/from16 v30, v2

    move-wide/from16 v28, v4

    .end local v2    # "sfHangTime":J
    .end local v4    # "timeout":J
    .restart local v28    # "timeout":J
    .restart local v30    # "sfHangTime":J
    :try_start_1a4
    invoke-direct/range {p0 .. p0}, Lcom/android/server/Watchdog;->evaluateCheckerCompletionLocked()I

    move-result v0

    .line 974
    .local v0, "waitState":I
    invoke-static {}, Lcom/ape/smartlab/tracker/SmartLabEvent;->isSupport()Z

    move-result v2

    if-eqz v2, :cond_1ea

    iget-object v2, v1, Lcom/android/server/Watchdog;->mContext:Landroid/content/Context;

    if-eqz v2, :cond_1ea

    .line 975
    new-instance v2, Lcom/ape/smartlab/tracker/SmartLabEvent;

    const v3, 0x2fcd8c8f

    invoke-direct {v2, v3}, Lcom/ape/smartlab/tracker/SmartLabEvent;-><init>(I)V

    .line 976
    .local v2, "event":Lcom/ape/smartlab/tracker/SmartLabEvent;
    const-string v3, "PSI_cpu"

    invoke-virtual {v2, v3, v8}, Lcom/ape/smartlab/tracker/SmartLabEvent;->put(Ljava/lang/String;I)Lcom/ape/smartlab/tracker/SmartLabEvent;

    .line 977
    const-string v3, "PSI_io"

    invoke-virtual {v2, v3, v9}, Lcom/ape/smartlab/tracker/SmartLabEvent;->put(Ljava/lang/String;I)Lcom/ape/smartlab/tracker/SmartLabEvent;

    .line 978
    const-string v3, "PSI_memory"

    invoke-virtual {v2, v3, v10}, Lcom/ape/smartlab/tracker/SmartLabEvent;->put(Ljava/lang/String;I)Lcom/ape/smartlab/tracker/SmartLabEvent;

    .line 979
    const-string/jumbo v3, "waitState"

    invoke-virtual {v2, v3, v0}, Lcom/ape/smartlab/tracker/SmartLabEvent;->put(Ljava/lang/String;I)Lcom/ape/smartlab/tracker/SmartLabEvent;

    .line 980
    iget-object v3, v1, Lcom/android/server/Watchdog;->mContext:Landroid/content/Context;

    invoke-virtual {v2, v3}, Lcom/ape/smartlab/tracker/SmartLabEvent;->apply(Landroid/content/Context;)Z

    .line 981
    const-string v3, "Watchdog"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "**Get wait Time **"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 984
    .end local v2    # "event":Lcom/ape/smartlab/tracker/SmartLabEvent;
    :cond_1ea
    if-nez v0, :cond_205

    .line 986
    iget-object v2, v1, Lcom/android/server/Watchdog;->exceptionHang:Lcom/mediatek/aee/ExceptionLog;

    if-eqz v2, :cond_1f8

    if-eqz v22, :cond_1f8

    .line 987
    iget-object v2, v1, Lcom/android/server/Watchdog;->exceptionHang:Lcom/mediatek/aee/ExceptionLog;

    const/4 v3, 0x4

    invoke-virtual {v2, v3}, Lcom/mediatek/aee/ExceptionLog;->switchFtrace(I)V
    :try_end_1f8
    .catchall {:try_start_1a4 .. :try_end_1f8} :catchall_aa

    .line 990
    :cond_1f8
    const/4 v2, 0x0

    .line 991
    .end local v22    # "waitedHalf":Z
    .local v2, "waitedHalf":Z
    :try_start_1f9
    monitor-exit v23
    :try_end_1fa
    .catchall {:try_start_1f9 .. :try_end_1fa} :catchall_1fc

    goto/16 :goto_4

    .line 1016
    .end local v0    # "waitState":I
    .end local v26    # "start":J
    .end local v28    # "timeout":J
    .end local v30    # "sfHangTime":J
    :catchall_1fc
    move-exception v0

    move-object/from16 v3, v16

    move-object/from16 v4, v17

    move/from16 v5, v20

    goto/16 :goto_393

    .line 992
    .end local v2    # "waitedHalf":Z
    .restart local v0    # "waitState":I
    .restart local v22    # "waitedHalf":Z
    .restart local v26    # "start":J
    .restart local v28    # "timeout":J
    .restart local v30    # "sfHangTime":J
    :cond_205
    const/4 v2, 0x1

    if-ne v0, v2, :cond_20a

    .line 994
    :try_start_208
    monitor-exit v23

    goto :goto_237

    .line 995
    :cond_20a
    const/4 v2, 0x2

    if-ne v0, v2, :cond_23b

    .line 996
    if-nez v22, :cond_236

    .line 997
    const-string v2, "Watchdog"

    const-string v3, "WAITED_UNTIL_PRE_WATCHDOG"

    invoke-static {v2, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_216
    .catchall {:try_start_208 .. :try_end_216} :catchall_aa

    .line 998
    const/4 v2, 0x1

    .line 1001
    .end local v22    # "waitedHalf":Z
    .restart local v2    # "waitedHalf":Z
    const/4 v3, 0x2

    :try_start_218
    invoke-direct {v1, v3}, Lcom/android/server/Watchdog;->getCheckersWithStateLocked(I)Ljava/util/ArrayList;

    move-result-object v4
    :try_end_21c
    .catchall {:try_start_218 .. :try_end_21c} :catchall_1fc

    move-object v3, v4

    .line 1002
    .end local v16    # "blockedCheckers":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/Watchdog$HandlerChecker;>;"
    .restart local v3    # "blockedCheckers":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/Watchdog$HandlerChecker;>;"
    :try_start_21d
    invoke-direct {v1, v3}, Lcom/android/server/Watchdog;->describeCheckersLocked(Ljava/util/List;)Ljava/lang/String;

    move-result-object v4
    :try_end_221
    .catchall {:try_start_21d .. :try_end_221} :catchall_22f

    .line 1003
    .end local v17    # "subject":Ljava/lang/String;
    .local v4, "subject":Ljava/lang/String;
    :try_start_221
    new-instance v5, Ljava/util/ArrayList;

    iget-object v15, v1, Lcom/android/server/Watchdog;->mInterestingJavaPids:Ljava/util/List;

    invoke-direct {v5, v15}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    :try_end_228
    .catchall {:try_start_221 .. :try_end_228} :catchall_22a

    .line 1004
    .local v5, "pids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/4 v7, 0x1

    goto :goto_255

    .line 1016
    .end local v0    # "waitState":I
    .end local v5    # "pids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .end local v26    # "start":J
    .end local v28    # "timeout":J
    .end local v30    # "sfHangTime":J
    :catchall_22a
    move-exception v0

    move/from16 v5, v20

    goto/16 :goto_393

    .end local v4    # "subject":Ljava/lang/String;
    .restart local v17    # "subject":Ljava/lang/String;
    :catchall_22f
    move-exception v0

    move-object/from16 v4, v17

    move/from16 v5, v20

    goto/16 :goto_393

    .line 1006
    .end local v2    # "waitedHalf":Z
    .end local v3    # "blockedCheckers":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/Watchdog$HandlerChecker;>;"
    .restart local v0    # "waitState":I
    .restart local v16    # "blockedCheckers":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/Watchdog$HandlerChecker;>;"
    .restart local v22    # "waitedHalf":Z
    .restart local v26    # "start":J
    .restart local v28    # "timeout":J
    .restart local v30    # "sfHangTime":J
    :cond_236
    :try_start_236
    monitor-exit v23

    .line 889
    .end local v0    # "waitState":I
    .end local v6    # "debuggerWasConnected":I
    .end local v7    # "doWaitedPreDump":Z
    .end local v8    # "PSI_cpu":I
    .end local v9    # "PSI_io":I
    .end local v10    # "PSI_memory":I
    .end local v11    # "watchdogTimeoutMillis":J
    .end local v13    # "checkIntervalMillis":J
    .end local v16    # "blockedCheckers":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/Watchdog$HandlerChecker;>;"
    .end local v17    # "subject":Ljava/lang/String;
    .end local v20    # "allowRestart":Z
    .end local v26    # "start":J
    .end local v28    # "timeout":J
    .end local v30    # "sfHangTime":J
    :goto_237
    move/from16 v2, v22

    goto/16 :goto_4

    .line 1010
    .restart local v0    # "waitState":I
    .restart local v6    # "debuggerWasConnected":I
    .restart local v7    # "doWaitedPreDump":Z
    .restart local v8    # "PSI_cpu":I
    .restart local v9    # "PSI_io":I
    .restart local v10    # "PSI_memory":I
    .restart local v11    # "watchdogTimeoutMillis":J
    .restart local v13    # "checkIntervalMillis":J
    .restart local v16    # "blockedCheckers":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/Watchdog$HandlerChecker;>;"
    .restart local v17    # "subject":Ljava/lang/String;
    .restart local v20    # "allowRestart":Z
    .restart local v26    # "start":J
    .restart local v28    # "timeout":J
    .restart local v30    # "sfHangTime":J
    :cond_23b
    const/4 v2, 0x3

    invoke-direct {v1, v2}, Lcom/android/server/Watchdog;->getCheckersWithStateLocked(I)Ljava/util/ArrayList;

    move-result-object v3
    :try_end_240
    .catchall {:try_start_236 .. :try_end_240} :catchall_aa

    .line 1011
    .end local v16    # "blockedCheckers":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/Watchdog$HandlerChecker;>;"
    .restart local v3    # "blockedCheckers":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/Watchdog$HandlerChecker;>;"
    :try_start_240
    invoke-direct {v1, v3}, Lcom/android/server/Watchdog;->describeCheckersLocked(Ljava/util/List;)Ljava/lang/String;

    move-result-object v2
    :try_end_244
    .catchall {:try_start_240 .. :try_end_244} :catchall_38c

    move-object v4, v2

    .line 1012
    .end local v17    # "subject":Ljava/lang/String;
    .restart local v4    # "subject":Ljava/lang/String;
    :try_start_245
    iget-boolean v2, v1, Lcom/android/server/Watchdog;->mAllowRestart:Z
    :try_end_247
    .catchall {:try_start_245 .. :try_end_247} :catchall_386

    move v5, v2

    .line 1013
    .end local v20    # "allowRestart":Z
    .local v5, "allowRestart":Z
    :try_start_248
    new-instance v2, Ljava/util/ArrayList;

    iget-object v15, v1, Lcom/android/server/Watchdog;->mInterestingJavaPids:Ljava/util/List;

    invoke-direct {v2, v15}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    :try_end_24f
    .catchall {:try_start_248 .. :try_end_24f} :catchall_382

    move-object v0, v2

    move/from16 v20, v5

    move/from16 v2, v22

    move-object v5, v0

    .line 1016
    .end local v0    # "waitState":I
    .end local v22    # "waitedHalf":Z
    .end local v26    # "start":J
    .end local v28    # "timeout":J
    .end local v30    # "sfHangTime":J
    .restart local v2    # "waitedHalf":Z
    .local v5, "pids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .restart local v20    # "allowRestart":Z
    :goto_255
    :try_start_255
    monitor-exit v23
    :try_end_256
    .catchall {:try_start_255 .. :try_end_256} :catchall_37b

    .line 1024
    invoke-direct {v1, v7, v4, v5}, Lcom/android/server/Watchdog;->logWatchog(ZLjava/lang/String;Ljava/util/ArrayList;)V

    .line 1026
    if-eqz v7, :cond_25d

    .line 1029
    goto/16 :goto_4

    .line 1033
    :cond_25d
    iget-object v15, v1, Lcom/android/server/Watchdog;->mLock:Ljava/lang/Object;

    monitor-enter v15

    .line 1034
    :try_start_260
    iget-object v0, v1, Lcom/android/server/Watchdog;->mController:Landroid/app/IActivityController;

    move-object/from16 v16, v0

    .line 1035
    .local v16, "controller":Landroid/app/IActivityController;
    monitor-exit v15
    :try_end_265
    .catchall {:try_start_260 .. :try_end_265} :catchall_371

    .line 1036
    iget-boolean v0, v1, Lcom/android/server/Watchdog;->mSfHang:Z

    if-nez v0, :cond_295

    move-object/from16 v15, v16

    .end local v16    # "controller":Landroid/app/IActivityController;
    .local v15, "controller":Landroid/app/IActivityController;
    if-eqz v15, :cond_292

    .line 1037
    const-string v0, "Watchdog"

    move/from16 v16, v2

    .end local v2    # "waitedHalf":Z
    .local v16, "waitedHalf":Z
    const-string v2, "Reporting stuck state to activity controller"

    invoke-static {v0, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1039
    :try_start_276
    const-string v0, "Service dumps disabled due to hung system process."

    invoke-static {v0}, Landroid/os/Binder;->setDumpDisabled(Ljava/lang/String;)V

    .line 1041
    invoke-interface {v15, v4}, Landroid/app/IActivityController;->systemNotResponding(Ljava/lang/String;)I

    move-result v0

    .line 1042
    .local v0, "res":I
    if-ltz v0, :cond_28f

    .line 1043
    const-string v2, "Watchdog"

    move/from16 v17, v0

    .end local v0    # "res":I
    .local v17, "res":I
    const-string v0, "Activity controller requested to coninue to wait"

    invoke-static {v2, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_28a
    .catch Landroid/os/RemoteException; {:try_start_276 .. :try_end_28a} :catch_28d

    .line 1044
    const/4 v2, 0x0

    .line 1045
    .end local v16    # "waitedHalf":Z
    .restart local v2    # "waitedHalf":Z
    goto/16 :goto_4

    .line 1047
    .end local v2    # "waitedHalf":Z
    .end local v17    # "res":I
    .restart local v16    # "waitedHalf":Z
    :catch_28d
    move-exception v0

    goto :goto_299

    .line 1042
    .restart local v0    # "res":I
    :cond_28f
    move/from16 v17, v0

    .line 1048
    .end local v0    # "res":I
    goto :goto_299

    .line 1036
    .end local v16    # "waitedHalf":Z
    .restart local v2    # "waitedHalf":Z
    :cond_292
    move/from16 v16, v2

    .end local v2    # "waitedHalf":Z
    .restart local v16    # "waitedHalf":Z
    goto :goto_299

    .end local v15    # "controller":Landroid/app/IActivityController;
    .restart local v2    # "waitedHalf":Z
    .local v16, "controller":Landroid/app/IActivityController;
    :cond_295
    move-object/from16 v15, v16

    move/from16 v16, v2

    .line 1052
    .end local v2    # "waitedHalf":Z
    .restart local v15    # "controller":Landroid/app/IActivityController;
    .local v16, "waitedHalf":Z
    :goto_299
    invoke-static {}, Landroid/os/Debug;->isDebuggerConnected()Z

    move-result v0

    if-eqz v0, :cond_2a0

    .line 1053
    const/4 v6, 0x2

    .line 1055
    :cond_2a0
    const/4 v2, 0x2

    if-lt v6, v2, :cond_2af

    .line 1056
    const-string v0, "Watchdog"

    const-string v2, "Debugger connected: Watchdog is *not* killing the system process"

    invoke-static {v0, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    move-object/from16 v17, v5

    move-object v5, v3

    goto/16 :goto_36e

    .line 1057
    :cond_2af
    if-lez v6, :cond_2bd

    .line 1058
    const-string v0, "Watchdog"

    const-string v2, "Debugger was connected: Watchdog is *not* killing the system process"

    invoke-static {v0, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    move-object/from16 v17, v5

    move-object v5, v3

    goto/16 :goto_36e

    .line 1059
    :cond_2bd
    if-nez v20, :cond_2cb

    .line 1060
    const-string v0, "Watchdog"

    const-string v2, "Restart not allowed: Watchdog is *not* killing the system process"

    invoke-static {v0, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    move-object/from16 v17, v5

    move-object v5, v3

    goto/16 :goto_36e

    .line 1062
    :cond_2cb
    const-string v0, "Watchdog"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v17, v5

    .end local v5    # "pids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .local v17, "pids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const-string v5, "*** WATCHDOG KILLING SYSTEM PROCESS: "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1063
    invoke-static {v3}, Lcom/android/server/WatchdogDiagnostics;->diagnoseCheckers(Ljava/util/List;)V

    .line 1064
    const-string v0, "Watchdog"

    const-string v2, "*** GOODBYE!"

    invoke-static {v0, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1065
    sget-boolean v0, Landroid/os/Build;->IS_USER:Z

    if-nez v0, :cond_30f

    invoke-direct/range {p0 .. p0}, Lcom/android/server/Watchdog;->isCrashLoopFound()Z

    move-result v0

    if-eqz v0, :cond_30f

    .line 1066
    invoke-static {}, Landroid/sysprop/WatchdogProperties;->should_ignore_fatal_count()Ljava/util/Optional;

    move-result-object v0

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_30f

    .line 1067
    invoke-direct/range {p0 .. p0}, Lcom/android/server/Watchdog;->breakCrashLoop()V

    .line 1069
    :cond_30f
    iget-object v0, v1, Lcom/android/server/Watchdog;->exceptionHang:Lcom/mediatek/aee/ExceptionLog;

    move-object v5, v3

    .end local v3    # "blockedCheckers":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/Watchdog$HandlerChecker;>;"
    .local v5, "blockedCheckers":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/Watchdog$HandlerChecker;>;"
    const-wide/16 v2, 0x14a

    invoke-virtual {v0, v2, v3}, Lcom/mediatek/aee/ExceptionLog;->WDTMatterJava(J)V

    .line 1070
    iget-boolean v0, v1, Lcom/android/server/Watchdog;->mSfHang:Z

    if-eqz v0, :cond_362

    .line 1071
    const-string v0, "Watchdog"

    const-string v2, "SF hang!"

    invoke-static {v0, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1072
    invoke-static {}, Lcom/android/server/Watchdog;->getSfReboot()I

    move-result v0

    const/4 v2, 0x3

    if-le v0, v2, :cond_336

    .line 1073
    const-string v0, "Watchdog"

    const-string v2, "SF hang reboot time larger than 3 time, reboot device!"

    invoke-static {v0, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1074
    const-string v0, "Maybe SF driver hang, reboot device."

    invoke-virtual {v1, v0}, Lcom/android/server/Watchdog;->rebootSystem(Ljava/lang/String;)V

    goto :goto_339

    .line 1076
    :cond_336
    invoke-static {}, Lcom/android/server/Watchdog;->setSfReboot()V

    .line 1078
    :goto_339
    const-string v0, "Watchdog"

    const-string/jumbo v2, "killing surfaceflinger for surfaceflinger hang"

    invoke-static {v0, v2}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1079
    const-string v0, "/system/bin/surfaceflinger"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    .line 1080
    .local v0, "sf":[Ljava/lang/String;
    invoke-static {v0}, Landroid/os/Process;->getPidsForCommands([Ljava/lang/String;)[I

    move-result-object v2

    .line 1081
    .local v2, "pid_sf":[I
    if-eqz v2, :cond_357

    const/4 v3, 0x0

    aget v18, v2, v3

    if-lez v18, :cond_357

    .line 1082
    aget v3, v2, v3

    invoke-static {v3}, Landroid/os/Process;->killProcess(I)V

    .line 1084
    :cond_357
    const-string v3, "Watchdog"

    move-object/from16 v18, v0

    .end local v0    # "sf":[Ljava/lang/String;
    .local v18, "sf":[Ljava/lang/String;
    const-string/jumbo v0, "kill surfaceflinger end"

    invoke-static {v3, v0}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1085
    .end local v2    # "pid_sf":[I
    .end local v18    # "sf":[Ljava/lang/String;
    goto :goto_369

    .line 1086
    :cond_362
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    .line 1088
    :goto_369
    const/16 v0, 0xa

    invoke-static {v0}, Ljava/lang/System;->exit(I)V

    .line 1091
    :goto_36e
    const/4 v2, 0x0

    .line 1092
    .end local v4    # "subject":Ljava/lang/String;
    .end local v5    # "blockedCheckers":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/Watchdog$HandlerChecker;>;"
    .end local v6    # "debuggerWasConnected":I
    .end local v7    # "doWaitedPreDump":Z
    .end local v8    # "PSI_cpu":I
    .end local v9    # "PSI_io":I
    .end local v10    # "PSI_memory":I
    .end local v11    # "watchdogTimeoutMillis":J
    .end local v13    # "checkIntervalMillis":J
    .end local v15    # "controller":Landroid/app/IActivityController;
    .end local v16    # "waitedHalf":Z
    .end local v17    # "pids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .end local v20    # "allowRestart":Z
    .local v2, "waitedHalf":Z
    goto/16 :goto_4

    .line 1035
    .restart local v3    # "blockedCheckers":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/Watchdog$HandlerChecker;>;"
    .restart local v4    # "subject":Ljava/lang/String;
    .local v5, "pids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .restart local v6    # "debuggerWasConnected":I
    .restart local v7    # "doWaitedPreDump":Z
    .restart local v8    # "PSI_cpu":I
    .restart local v9    # "PSI_io":I
    .restart local v10    # "PSI_memory":I
    .restart local v11    # "watchdogTimeoutMillis":J
    .restart local v13    # "checkIntervalMillis":J
    .restart local v20    # "allowRestart":Z
    :catchall_371
    move-exception v0

    move/from16 v16, v2

    move-object/from16 v17, v5

    move-object v5, v3

    .end local v2    # "waitedHalf":Z
    .end local v3    # "blockedCheckers":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/Watchdog$HandlerChecker;>;"
    .local v5, "blockedCheckers":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/Watchdog$HandlerChecker;>;"
    .restart local v16    # "waitedHalf":Z
    .restart local v17    # "pids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    :goto_377
    :try_start_377
    monitor-exit v15
    :try_end_378
    .catchall {:try_start_377 .. :try_end_378} :catchall_379

    throw v0

    :catchall_379
    move-exception v0

    goto :goto_377

    .line 1016
    .end local v5    # "blockedCheckers":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/Watchdog$HandlerChecker;>;"
    .end local v16    # "waitedHalf":Z
    .end local v17    # "pids":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .restart local v2    # "waitedHalf":Z
    .restart local v3    # "blockedCheckers":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/Watchdog$HandlerChecker;>;"
    :catchall_37b
    move-exception v0

    move/from16 v16, v2

    move-object v5, v3

    move/from16 v5, v20

    .end local v2    # "waitedHalf":Z
    .end local v3    # "blockedCheckers":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/Watchdog$HandlerChecker;>;"
    .restart local v5    # "blockedCheckers":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/Watchdog$HandlerChecker;>;"
    .restart local v16    # "waitedHalf":Z
    goto :goto_393

    .end local v16    # "waitedHalf":Z
    .end local v20    # "allowRestart":Z
    .restart local v3    # "blockedCheckers":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/Watchdog$HandlerChecker;>;"
    .local v5, "allowRestart":Z
    .restart local v22    # "waitedHalf":Z
    :catchall_382
    move-exception v0

    move/from16 v2, v22

    goto :goto_393

    .end local v5    # "allowRestart":Z
    .restart local v20    # "allowRestart":Z
    :catchall_386
    move-exception v0

    move/from16 v5, v20

    move/from16 v2, v22

    goto :goto_393

    .end local v4    # "subject":Ljava/lang/String;
    .local v17, "subject":Ljava/lang/String;
    :catchall_38c
    move-exception v0

    move-object/from16 v4, v17

    move/from16 v5, v20

    move/from16 v2, v22

    .end local v17    # "subject":Ljava/lang/String;
    .end local v20    # "allowRestart":Z
    .end local v22    # "waitedHalf":Z
    .restart local v2    # "waitedHalf":Z
    .restart local v4    # "subject":Ljava/lang/String;
    .restart local v5    # "allowRestart":Z
    :goto_393
    :try_start_393
    monitor-exit v23
    :try_end_394
    .catchall {:try_start_393 .. :try_end_394} :catchall_395

    throw v0

    :catchall_395
    move-exception v0

    goto :goto_393
.end method

.method private static setSfReboot()V
    .registers 3

    .line 233
    const/4 v0, 0x0

    const-string/jumbo v1, "service.sf.reboot"

    invoke-static {v1, v0}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 234
    .local v0, "oldTime":I
    add-int/lit8 v0, v0, 0x1

    .line 235
    const/16 v2, 0x9

    if-le v0, v2, :cond_10

    const/16 v0, 0x9

    .line 236
    :cond_10
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 237
    return-void
.end method

.method private writeTimeoutHistory(Ljava/lang/Iterable;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1203
    .local p1, "crashHistory":Ljava/lang/Iterable;, "Ljava/lang/Iterable<Ljava/lang/String;>;"
    const-string v0, ","

    invoke-static {v0, p1}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v0

    .line 1205
    .local v0, "data":Ljava/lang/String;
    :try_start_6
    new-instance v1, Ljava/io/FileWriter;

    const-string v2, "/data/system/watchdog-timeout-history.txt"

    invoke-direct {v1, v2}, Ljava/io/FileWriter;-><init>(Ljava/lang/String;)V
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_d} :catch_23

    .line 1206
    .local v1, "writer":Ljava/io/FileWriter;
    :try_start_d
    const-string/jumbo v2, "ro.boottime.zygote"

    invoke-static {v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V

    .line 1207
    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V

    .line 1208
    invoke-virtual {v1, v0}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V
    :try_end_1f
    .catchall {:try_start_d .. :try_end_1f} :catchall_25

    .line 1209
    :try_start_1f
    invoke-virtual {v1}, Ljava/io/FileWriter;->close()V
    :try_end_22
    .catch Ljava/io/IOException; {:try_start_1f .. :try_end_22} :catch_23

    .line 1211
    .end local v1    # "writer":Ljava/io/FileWriter;
    goto :goto_37

    .line 1209
    :catch_23
    move-exception v1

    goto :goto_2f

    .line 1205
    .restart local v1    # "writer":Ljava/io/FileWriter;
    :catchall_25
    move-exception v2

    :try_start_26
    invoke-virtual {v1}, Ljava/io/FileWriter;->close()V
    :try_end_29
    .catchall {:try_start_26 .. :try_end_29} :catchall_2a

    goto :goto_2e

    :catchall_2a
    move-exception v3

    :try_start_2b
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "data":Ljava/lang/String;
    .end local p0    # "this":Lcom/android/server/Watchdog;
    .end local p1    # "crashHistory":Ljava/lang/Iterable;, "Ljava/lang/Iterable<Ljava/lang/String;>;"
    :goto_2e
    throw v2
    :try_end_2f
    .catch Ljava/io/IOException; {:try_start_2b .. :try_end_2f} :catch_23

    .line 1209
    .end local v1    # "writer":Ljava/io/FileWriter;
    .restart local v0    # "data":Ljava/lang/String;
    .restart local p0    # "this":Lcom/android/server/Watchdog;
    .restart local p1    # "crashHistory":Ljava/lang/Iterable;, "Ljava/lang/Iterable<Ljava/lang/String;>;"
    :goto_2f
    nop

    .line 1210
    .local v1, "e":Ljava/io/IOException;
    const-string v2, "Watchdog"

    const-string v3, "Failed to write file /data/system/watchdog-timeout-history.txt"

    invoke-static {v2, v3, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1212
    .end local v1    # "e":Ljava/io/IOException;
    :goto_37
    return-void
.end method


# virtual methods
.method public addMonitor(Lcom/android/server/Watchdog$Monitor;)V
    .registers 4
    .param p1, "monitor"    # Lcom/android/server/Watchdog$Monitor;

    .line 678
    iget-object v0, p0, Lcom/android/server/Watchdog;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 679
    :try_start_3
    iget-object v1, p0, Lcom/android/server/Watchdog;->mMonitorChecker:Lcom/android/server/Watchdog$HandlerChecker;

    invoke-virtual {v1, p1}, Lcom/android/server/Watchdog$HandlerChecker;->addMonitorLocked(Lcom/android/server/Watchdog$Monitor;)V

    .line 680
    monitor-exit v0

    .line 681
    return-void

    .line 680
    :catchall_a
    move-exception v1

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw v1
.end method

.method public addThread(Landroid/os/Handler;)V
    .registers 7
    .param p1, "thread"    # Landroid/os/Handler;

    .line 684
    iget-object v0, p0, Lcom/android/server/Watchdog;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 685
    :try_start_3
    invoke-virtual {p1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v1

    .line 686
    .local v1, "name":Ljava/lang/String;
    iget-object v2, p0, Lcom/android/server/Watchdog;->mHandlerCheckers:Ljava/util/ArrayList;

    new-instance v3, Lcom/android/server/Watchdog$HandlerChecker;

    iget-object v4, p0, Lcom/android/server/Watchdog;->mLock:Ljava/lang/Object;

    invoke-direct {v3, p1, v1, v4}, Lcom/android/server/Watchdog$HandlerChecker;-><init>(Landroid/os/Handler;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v3}, Lcom/android/server/Watchdog$HandlerCheckerAndTimeout;->withDefaultTimeout(Lcom/android/server/Watchdog$HandlerChecker;)Lcom/android/server/Watchdog$HandlerCheckerAndTimeout;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 687
    nop

    .end local v1    # "name":Ljava/lang/String;
    monitor-exit v0

    .line 688
    return-void

    .line 687
    :catchall_22
    move-exception v1

    monitor-exit v0
    :try_end_24
    .catchall {:try_start_3 .. :try_end_24} :catchall_22

    throw v1
.end method

.method public addThread(Landroid/os/Handler;J)V
    .registers 9
    .param p1, "thread"    # Landroid/os/Handler;
    .param p2, "timeoutMillis"    # J

    .line 691
    iget-object v0, p0, Lcom/android/server/Watchdog;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 692
    :try_start_3
    invoke-virtual {p1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v1

    .line 693
    .local v1, "name":Ljava/lang/String;
    iget-object v2, p0, Lcom/android/server/Watchdog;->mHandlerCheckers:Ljava/util/ArrayList;

    new-instance v3, Lcom/android/server/Watchdog$HandlerChecker;

    iget-object v4, p0, Lcom/android/server/Watchdog;->mLock:Ljava/lang/Object;

    invoke-direct {v3, p1, v1, v4}, Lcom/android/server/Watchdog$HandlerChecker;-><init>(Landroid/os/Handler;Ljava/lang/String;Ljava/lang/Object;)V

    .line 694
    invoke-static {v3, p2, p3}, Lcom/android/server/Watchdog$HandlerCheckerAndTimeout;->withCustomTimeout(Lcom/android/server/Watchdog$HandlerChecker;J)Lcom/android/server/Watchdog$HandlerCheckerAndTimeout;

    move-result-object v3

    .line 693
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 695
    nop

    .end local v1    # "name":Ljava/lang/String;
    monitor-exit v0

    .line 696
    return-void

    .line 695
    :catchall_22
    move-exception v1

    monitor-exit v0
    :try_end_24
    .catchall {:try_start_3 .. :try_end_24} :catchall_22

    throw v1
.end method

.method public dump(Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 5
    .param p1, "pw"    # Ljava/io/PrintWriter;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "args"    # [Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 1303
    const-string v0, "WatchdogTimeoutMillis="

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 1304
    iget-wide v0, p0, Lcom/android/server/Watchdog;->mWatchdogTimeoutMillis:J

    invoke-virtual {p1, v0, v1}, Ljava/io/PrintWriter;->println(J)V

    .line 1305
    return-void
.end method

.method public init(Landroid/content/Context;Lcom/android/server/am/ActivityManagerService;)V
    .registers 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "activity"    # Lcom/android/server/am/ActivityManagerService;

    .line 566
    iput-object p2, p0, Lcom/android/server/Watchdog;->mActivity:Lcom/android/server/am/ActivityManagerService;

    .line 567
    new-instance v0, Lcom/android/server/Watchdog$RebootRequestReceiver;

    invoke-direct {v0, p0}, Lcom/android/server/Watchdog$RebootRequestReceiver;-><init>(Lcom/android/server/Watchdog;)V

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.REBOOT"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const-string v2, "android.permission.REBOOT"

    const/4 v3, 0x0

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 570
    iget-object v0, p0, Lcom/android/server/Watchdog;->exceptionHang:Lcom/mediatek/aee/ExceptionLog;

    if-eqz v0, :cond_1f

    .line 571
    iget-object v0, p0, Lcom/android/server/Watchdog;->exceptionHang:Lcom/mediatek/aee/ExceptionLog;

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/mediatek/aee/ExceptionLog;->WDTMatterJava(J)V

    .line 574
    :cond_1f
    iput-object p1, p0, Lcom/android/server/Watchdog;->mContext:Landroid/content/Context;

    .line 576
    return-void
.end method

.method public pauseWatchingCurrentThread(Ljava/lang/String;)V
    .registers 8
    .param p1, "reason"    # Ljava/lang/String;

    .line 741
    iget-object v0, p0, Lcom/android/server/Watchdog;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 742
    :try_start_3
    iget-object v1, p0, Lcom/android/server/Watchdog;->mHandlerCheckers:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/Watchdog$HandlerCheckerAndTimeout;

    .line 743
    .local v2, "hc":Lcom/android/server/Watchdog$HandlerCheckerAndTimeout;
    invoke-virtual {v2}, Lcom/android/server/Watchdog$HandlerCheckerAndTimeout;->checker()Lcom/android/server/Watchdog$HandlerChecker;

    move-result-object v3

    .line 744
    .local v3, "checker":Lcom/android/server/Watchdog$HandlerChecker;
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v4

    invoke-virtual {v3}, Lcom/android/server/Watchdog$HandlerChecker;->getThread()Ljava/lang/Thread;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2d

    .line 745
    invoke-virtual {v3, p1}, Lcom/android/server/Watchdog$HandlerChecker;->pauseLocked(Ljava/lang/String;)V

    goto :goto_2d

    .line 748
    .end local v2    # "hc":Lcom/android/server/Watchdog$HandlerCheckerAndTimeout;
    .end local v3    # "checker":Lcom/android/server/Watchdog$HandlerChecker;
    :catchall_2b
    move-exception v1

    goto :goto_30

    .line 747
    :cond_2d
    :goto_2d
    goto :goto_9

    .line 748
    :cond_2e
    monitor-exit v0

    .line 749
    return-void

    .line 748
    :goto_30
    monitor-exit v0
    :try_end_31
    .catchall {:try_start_3 .. :try_end_31} :catchall_2b

    throw v1
.end method

.method public pauseWatchingCurrentThreadFor(ILjava/lang/String;)V
    .registers 9
    .param p1, "pauseMillis"    # I
    .param p2, "reason"    # Ljava/lang/String;

    .line 706
    iget-object v0, p0, Lcom/android/server/Watchdog;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 707
    :try_start_3
    iget-object v1, p0, Lcom/android/server/Watchdog;->mHandlerCheckers:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/Watchdog$HandlerCheckerAndTimeout;

    .line 708
    .local v2, "hc":Lcom/android/server/Watchdog$HandlerCheckerAndTimeout;
    invoke-virtual {v2}, Lcom/android/server/Watchdog$HandlerCheckerAndTimeout;->checker()Lcom/android/server/Watchdog$HandlerChecker;

    move-result-object v3

    .line 709
    .local v3, "checker":Lcom/android/server/Watchdog$HandlerChecker;
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v4

    invoke-virtual {v3}, Lcom/android/server/Watchdog$HandlerChecker;->getThread()Ljava/lang/Thread;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2d

    .line 710
    invoke-virtual {v3, p1, p2}, Lcom/android/server/Watchdog$HandlerChecker;->pauseForLocked(ILjava/lang/String;)V

    goto :goto_2d

    .line 713
    .end local v2    # "hc":Lcom/android/server/Watchdog$HandlerCheckerAndTimeout;
    .end local v3    # "checker":Lcom/android/server/Watchdog$HandlerChecker;
    :catchall_2b
    move-exception v1

    goto :goto_30

    .line 712
    :cond_2d
    :goto_2d
    goto :goto_9

    .line 713
    :cond_2e
    monitor-exit v0

    .line 714
    return-void

    .line 713
    :goto_30
    monitor-exit v0
    :try_end_31
    .catchall {:try_start_3 .. :try_end_31} :catchall_2b

    throw v1
.end method

.method public pauseWatchingMonitorsFor(ILjava/lang/String;)V
    .registers 4
    .param p1, "pauseMillis"    # I
    .param p2, "reason"    # Ljava/lang/String;

    .line 724
    iget-object v0, p0, Lcom/android/server/Watchdog;->mMonitorChecker:Lcom/android/server/Watchdog$HandlerChecker;

    invoke-virtual {v0, p1, p2}, Lcom/android/server/Watchdog$HandlerChecker;->pauseForLocked(ILjava/lang/String;)V

    .line 725
    return-void
.end method

.method public processDied(Ljava/lang/String;I)V
    .registers 6
    .param p1, "processName"    # Ljava/lang/String;
    .param p2, "pid"    # I

    .line 657
    invoke-static {p1}, Lcom/android/server/Watchdog;->isInterestingJavaProcess(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_35

    .line 658
    const-string v0, "Watchdog"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Interesting Java process "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " died. Pid "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 659
    iget-object v0, p0, Lcom/android/server/Watchdog;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 660
    :try_start_27
    iget-object v1, p0, Lcom/android/server/Watchdog;->mInterestingJavaPids:Ljava/util/List;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 661
    monitor-exit v0

    goto :goto_35

    :catchall_32
    move-exception v1

    monitor-exit v0
    :try_end_34
    .catchall {:try_start_27 .. :try_end_34} :catchall_32

    throw v1

    .line 663
    :cond_35
    :goto_35
    return-void
.end method

.method public processStarted(Ljava/lang/String;I)V
    .registers 6
    .param p1, "processName"    # Ljava/lang/String;
    .param p2, "pid"    # I

    .line 645
    invoke-static {p1}, Lcom/android/server/Watchdog;->isInterestingJavaProcess(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_35

    .line 646
    const-string v0, "Watchdog"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Interesting Java process "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " started. Pid "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 647
    iget-object v0, p0, Lcom/android/server/Watchdog;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 648
    :try_start_27
    iget-object v1, p0, Lcom/android/server/Watchdog;->mInterestingJavaPids:Ljava/util/List;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 649
    monitor-exit v0

    goto :goto_35

    :catchall_32
    move-exception v1

    monitor-exit v0
    :try_end_34
    .catchall {:try_start_27 .. :try_end_34} :catchall_32

    throw v1

    .line 651
    :cond_35
    :goto_35
    return-void
.end method

.method rebootSystem(Ljava/lang/String;)V
    .registers 4
    .param p1, "reason"    # Ljava/lang/String;

    .line 778
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Rebooting system because: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Watchdog"

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 779
    const-string/jumbo v0, "power"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    check-cast v0, Landroid/os/IPowerManager;

    .line 781
    .local v0, "pms":Landroid/os/IPowerManager;
    const/4 v1, 0x0

    :try_start_20
    invoke-interface {v0, v1, p1, v1}, Landroid/os/IPowerManager;->reboot(ZLjava/lang/String;Z)V
    :try_end_23
    .catch Landroid/os/RemoteException; {:try_start_20 .. :try_end_23} :catch_24

    .line 783
    goto :goto_25

    .line 782
    :catch_24
    move-exception v1

    .line 784
    :goto_25
    return-void
.end method

.method public registerSettingsObserver(Landroid/content/Context;)V
    .registers 6
    .param p1, "context"    # Landroid/content/Context;

    .line 615
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 616
    const-string/jumbo v1, "system_server_watchdog_timeout_ms"

    invoke-static {v1}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    new-instance v2, Lcom/android/server/Watchdog$SettingsObserver;

    invoke-direct {v2, p1, p0}, Lcom/android/server/Watchdog$SettingsObserver;-><init>(Landroid/content/Context;Lcom/android/server/Watchdog;)V

    .line 615
    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;I)V

    .line 620
    return-void
.end method

.method public resumeWatchingCurrentThread(Ljava/lang/String;)V
    .registers 8
    .param p1, "reason"    # Ljava/lang/String;

    .line 764
    iget-object v0, p0, Lcom/android/server/Watchdog;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 765
    :try_start_3
    iget-object v1, p0, Lcom/android/server/Watchdog;->mHandlerCheckers:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/Watchdog$HandlerCheckerAndTimeout;

    .line 766
    .local v2, "hc":Lcom/android/server/Watchdog$HandlerCheckerAndTimeout;
    invoke-virtual {v2}, Lcom/android/server/Watchdog$HandlerCheckerAndTimeout;->checker()Lcom/android/server/Watchdog$HandlerChecker;

    move-result-object v3

    .line 767
    .local v3, "checker":Lcom/android/server/Watchdog$HandlerChecker;
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v4

    invoke-virtual {v3}, Lcom/android/server/Watchdog$HandlerChecker;->getThread()Ljava/lang/Thread;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2d

    .line 768
    invoke-virtual {v3, p1}, Lcom/android/server/Watchdog$HandlerChecker;->resumeLocked(Ljava/lang/String;)V

    goto :goto_2d

    .line 771
    .end local v2    # "hc":Lcom/android/server/Watchdog$HandlerCheckerAndTimeout;
    .end local v3    # "checker":Lcom/android/server/Watchdog$HandlerChecker;
    :catchall_2b
    move-exception v1

    goto :goto_30

    .line 770
    :cond_2d
    :goto_2d
    goto :goto_9

    .line 771
    :cond_2e
    monitor-exit v0

    .line 772
    return-void

    .line 771
    :goto_30
    monitor-exit v0
    :try_end_31
    .catchall {:try_start_3 .. :try_end_31} :catchall_2b

    throw v1
.end method

.method public setActivityController(Landroid/app/IActivityController;)V
    .registers 4
    .param p1, "controller"    # Landroid/app/IActivityController;

    .line 666
    iget-object v0, p0, Lcom/android/server/Watchdog;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 667
    :try_start_3
    iput-object p1, p0, Lcom/android/server/Watchdog;->mController:Landroid/app/IActivityController;

    .line 668
    monitor-exit v0

    .line 669
    return-void

    .line 668
    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public setAllowRestart(Z)V
    .registers 4
    .param p1, "allowRestart"    # Z

    .line 672
    iget-object v0, p0, Lcom/android/server/Watchdog;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 673
    :try_start_3
    iput-boolean p1, p0, Lcom/android/server/Watchdog;->mAllowRestart:Z

    .line 674
    monitor-exit v0

    .line 675
    return-void

    .line 674
    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public start()V
    .registers 2

    .line 557
    iget-object v0, p0, Lcom/android/server/Watchdog;->mThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 558
    return-void
.end method

.method updateWatchdogTimeout(J)V
    .registers 6
    .param p1, "timeoutMillis"    # J

    .line 627
    sget-boolean v0, Landroid/os/Build;->IS_USERDEBUG:Z

    if-nez v0, :cond_c

    const-wide/16 v0, 0x4e20

    cmp-long v0, p1, v0

    if-gtz v0, :cond_c

    .line 629
    const-wide/16 p1, 0x4e21

    .line 631
    :cond_c
    iput-wide p1, p0, Lcom/android/server/Watchdog;->mWatchdogTimeoutMillis:J

    .line 632
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Watchdog timeout updated to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/Watchdog;->mWatchdogTimeoutMillis:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " millis"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Watchdog"

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 633
    return-void
.end method
