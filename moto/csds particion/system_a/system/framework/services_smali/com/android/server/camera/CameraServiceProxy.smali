.class public Lcom/android/server/camera/CameraServiceProxy;
.super Lcom/android/server/SystemService;
.source "CameraServiceProxy.java"

# interfaces
.implements Landroid/os/Handler$Callback;
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/camera/CameraServiceProxy$TaskInfo;,
        Lcom/android/server/camera/CameraServiceProxy$DisplayWindowListener;,
        Lcom/android/server/camera/CameraServiceProxy$EventWriterTask;,
        Lcom/android/server/camera/CameraServiceProxy$CameraUsageEvent;,
        Lcom/android/server/camera/CameraServiceProxy$CameraFeatureCombinationQueryEvent;,
        Lcom/android/server/camera/CameraServiceProxy$CameraEvent;,
        Lcom/android/server/camera/CameraServiceProxy$DeviceStateFlags;
    }
.end annotation


# static fields
.field private static final CAMERA_SERVICE_BINDER_NAME:Ljava/lang/String; = "media.camera"

.field public static final CAMERA_SERVICE_PROXY_BINDER_NAME:Ljava/lang/String; = "media.camera.proxy"

.field private static final DEBUG:Z = false

.field private static final MAX_PREVIEW_FPS:F = 60.0f

.field private static final MAX_STREAM_STATISTICS:I = 0x5

.field private static final MAX_USAGE_HISTORY:I = 0x14

.field private static final MIN_PREVIEW_FPS:F = 30.0f

.field private static final MSG_NOTIFY_DEVICE_STATE:I = 0x2

.field private static final MSG_SWITCH_USER:I = 0x1

.field private static final NFC_NOTIFICATION_PROP:Ljava/lang/String; = "ro.camera.notify_nfc"

.field public static final OVERRIDE_CAMERA_RESIZABLE_AND_SDK_CHECK:J = 0xb6a427eL

.field public static final OVERRIDE_CAMERA_ROTATE_AND_CROP_DEFAULTS:J = 0xb476b84L

.field private static final RETRY_DELAY_TIME:I = 0x14

.field private static final RETRY_TIMES:I = 0x3c

.field private static final TAG:Ljava/lang/String; = "CameraService_proxy"

.field private static final nfcInterfaceToken:Landroid/os/IBinder;


# instance fields
.field private final mActiveCameraUsage:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Lcom/android/server/camera/CameraServiceProxy$CameraUsageEvent;",
            ">;"
        }
    .end annotation
.end field

.field private final mCameraEventHistory:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/server/camera/CameraServiceProxy$CameraEvent;",
            ">;"
        }
    .end annotation
.end field

.field private final mCameraServiceProxy:Landroid/hardware/ICameraServiceProxy$Stub;

.field private mCameraServiceRaw:Landroid/hardware/ICameraService;

.field private final mContext:Landroid/content/Context;

.field private mDeviceState:I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation
.end field

.field private final mDisplayWindowListener:Lcom/android/server/camera/CameraServiceProxy$DisplayWindowListener;

.field private mEnabledCameraUsers:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final mFoldStateListener:Landroid/hardware/devicestate/DeviceStateManager$FoldStateListener;

.field private final mHandler:Landroid/os/Handler;

.field private final mHandlerThread:Lcom/android/server/ServiceThread;

.field private final mIntentReceiver:Landroid/content/BroadcastReceiver;

.field private mLastReportedDeviceState:I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation
.end field

.field private mLastUser:I

.field private final mLock:Ljava/lang/Object;

.field private mLogWriterService:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

.field private final mNotifyNfc:Z

.field public mTnPerfService:Lcom/android/server/perf/ITnPerformanceService;

.field private mUserManager:Landroid/os/UserManager;


# direct methods
.method public static synthetic $r8$lambda$5G_IkwUKgH-F5subAPhsf_avzH0(Lcom/android/server/camera/CameraServiceProxy;Ljava/lang/Boolean;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/camera/CameraServiceProxy;->lambda$new$0(Ljava/lang/Boolean;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmContext(Lcom/android/server/camera/CameraServiceProxy;)Landroid/content/Context;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/camera/CameraServiceProxy;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmEnabledCameraUsers(Lcom/android/server/camera/CameraServiceProxy;)Ljava/util/Set;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/camera/CameraServiceProxy;->mEnabledCameraUsers:Ljava/util/Set;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLastUser(Lcom/android/server/camera/CameraServiceProxy;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/camera/CameraServiceProxy;->mLastUser:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmLock(Lcom/android/server/camera/CameraServiceProxy;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/camera/CameraServiceProxy;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetCameraServiceRawLocked(Lcom/android/server/camera/CameraServiceProxy;)Landroid/hardware/ICameraService;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/camera/CameraServiceProxy;->getCameraServiceRawLocked()Landroid/hardware/ICameraService;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mnotifyDeviceStateWithRetries(Lcom/android/server/camera/CameraServiceProxy;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/camera/CameraServiceProxy;->notifyDeviceStateWithRetries(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mnotifySwitchWithRetries(Lcom/android/server/camera/CameraServiceProxy;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/camera/CameraServiceProxy;->notifySwitchWithRetries(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mnotifyUsbDeviceHotplugLocked(Lcom/android/server/camera/CameraServiceProxy;Landroid/hardware/usb/UsbDevice;Z)Z
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/camera/CameraServiceProxy;->notifyUsbDeviceHotplugLocked(Landroid/hardware/usb/UsbDevice;Z)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mswitchUserLocked(Lcom/android/server/camera/CameraServiceProxy;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/camera/CameraServiceProxy;->switchUserLocked(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateActivityCount(Lcom/android/server/camera/CameraServiceProxy;Landroid/hardware/CameraSessionStats;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/camera/CameraServiceProxy;->updateActivityCount(Landroid/hardware/CameraSessionStats;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateFeatureCombinationQuery(Lcom/android/server/camera/CameraServiceProxy;Landroid/hardware/CameraFeatureCombinationStats;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/camera/CameraServiceProxy;->updateFeatureCombinationQuery(Landroid/hardware/CameraFeatureCombinationStats;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smcameraFacingToString(I)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/camera/CameraServiceProxy;->cameraFacingToString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smcameraStateToString(I)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/camera/CameraServiceProxy;->cameraStateToString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 236
    new-instance v0, Landroid/os/Binder;

    invoke-direct {v0}, Landroid/os/Binder;-><init>()V

    sput-object v0, Lcom/android/server/camera/CameraServiceProxy;->nfcInterfaceToken:Landroid/os/IBinder;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 7
    .param p1, "context"    # Landroid/content/Context;

    .line 968
    invoke-direct {p0, p1}, Lcom/android/server/SystemService;-><init>(Landroid/content/Context;)V

    .line 214
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/camera/CameraServiceProxy;->mLock:Ljava/lang/Object;

    .line 232
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/camera/CameraServiceProxy;->mActiveCameraUsage:Landroid/util/ArrayMap;

    .line 233
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/camera/CameraServiceProxy;->mCameraEventHistory:Ljava/util/List;

    .line 240
    new-instance v0, Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;-><init>(I)V

    iput-object v0, p0, Lcom/android/server/camera/CameraServiceProxy;->mLogWriterService:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    .line 577
    new-instance v0, Lcom/android/server/camera/CameraServiceProxy$DisplayWindowListener;

    const/4 v2, 0x0

    invoke-direct {v0, p0, v2}, Lcom/android/server/camera/CameraServiceProxy$DisplayWindowListener;-><init>(Lcom/android/server/camera/CameraServiceProxy;Lcom/android/server/camera/CameraServiceProxy$DisplayWindowListener-IA;)V

    iput-object v0, p0, Lcom/android/server/camera/CameraServiceProxy;->mDisplayWindowListener:Lcom/android/server/camera/CameraServiceProxy$DisplayWindowListener;

    .line 588
    new-instance v0, Lcom/android/server/camera/CameraServiceProxy$1;

    invoke-direct {v0, p0}, Lcom/android/server/camera/CameraServiceProxy$1;-><init>(Lcom/android/server/camera/CameraServiceProxy;)V

    iput-object v0, p0, Lcom/android/server/camera/CameraServiceProxy;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    .line 728
    new-instance v0, Lcom/android/server/camera/CameraServiceProxy$2;

    invoke-direct {v0, p0}, Lcom/android/server/camera/CameraServiceProxy$2;-><init>(Lcom/android/server/camera/CameraServiceProxy;)V

    iput-object v0, p0, Lcom/android/server/camera/CameraServiceProxy;->mCameraServiceProxy:Landroid/hardware/ICameraServiceProxy$Stub;

    .line 969
    iput-object p1, p0, Lcom/android/server/camera/CameraServiceProxy;->mContext:Landroid/content/Context;

    .line 970
    new-instance v0, Lcom/android/server/ServiceThread;

    const-string v2, "CameraService_proxy"

    const/4 v3, -0x4

    const/4 v4, 0x0

    invoke-direct {v0, v2, v3, v4}, Lcom/android/server/ServiceThread;-><init>(Ljava/lang/String;IZ)V

    iput-object v0, p0, Lcom/android/server/camera/CameraServiceProxy;->mHandlerThread:Lcom/android/server/ServiceThread;

    .line 971
    iget-object v0, p0, Lcom/android/server/camera/CameraServiceProxy;->mHandlerThread:Lcom/android/server/ServiceThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 972
    new-instance v0, Landroid/os/Handler;

    iget-object v2, p0, Lcom/android/server/camera/CameraServiceProxy;->mHandlerThread:Lcom/android/server/ServiceThread;

    invoke-virtual {v2}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v0, v2, p0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    iput-object v0, p0, Lcom/android/server/camera/CameraServiceProxy;->mHandler:Landroid/os/Handler;

    .line 974
    const-string/jumbo v0, "ro.camera.notify_nfc"

    invoke-static {v0, v4}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-lez v0, :cond_5f

    move v4, v1

    :cond_5f
    iput-boolean v4, p0, Lcom/android/server/camera/CameraServiceProxy;->mNotifyNfc:Z

    .line 977
    iget-object v0, p0, Lcom/android/server/camera/CameraServiceProxy;->mLogWriterService:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    const-wide/16 v2, 0x1

    sget-object v4, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v2, v3, v4}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->setKeepAliveTime(JLjava/util/concurrent/TimeUnit;)V

    .line 978
    iget-object v0, p0, Lcom/android/server/camera/CameraServiceProxy;->mLogWriterService:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    .line 980
    new-instance v0, Landroid/hardware/devicestate/DeviceStateManager$FoldStateListener;

    iget-object v1, p0, Lcom/android/server/camera/CameraServiceProxy;->mContext:Landroid/content/Context;

    new-instance v2, Lcom/android/server/camera/CameraServiceProxy$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lcom/android/server/camera/CameraServiceProxy$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/camera/CameraServiceProxy;)V

    invoke-direct {v0, v1, v2}, Landroid/hardware/devicestate/DeviceStateManager$FoldStateListener;-><init>(Landroid/content/Context;Ljava/util/function/Consumer;)V

    iput-object v0, p0, Lcom/android/server/camera/CameraServiceProxy;->mFoldStateListener:Landroid/hardware/devicestate/DeviceStateManager$FoldStateListener;

    .line 988
    invoke-static {p1}, Lcom/android/server/TnServiceExFactory;->getTnPerformanceService(Landroid/content/Context;)Lcom/android/server/perf/ITnPerformanceService;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/camera/CameraServiceProxy;->mTnPerfService:Lcom/android/server/perf/ITnPerformanceService;

    .line 989
    return-void
.end method

.method private static cameraFacingToString(I)Ljava/lang/String;
    .registers 2
    .param p0, "cameraFacing"    # I

    .line 1533
    packed-switch p0, :pswitch_data_10

    .line 1539
    const-string v0, "CAMERA_FACING_UNKNOWN"

    return-object v0

    .line 1536
    :pswitch_6
    const-string v0, "CAMERA_FACING_EXTERNAL"

    return-object v0

    .line 1535
    :pswitch_9
    const-string v0, "CAMERA_FACING_FRONT"

    return-object v0

    .line 1534
    :pswitch_c
    const-string v0, "CAMERA_FACING_BACK"

    return-object v0

    nop

    :pswitch_data_10
    .packed-switch 0x0
        :pswitch_c
        :pswitch_9
        :pswitch_6
    .end packed-switch
.end method

.method private static cameraFeatureCombinationToString(J)Ljava/lang/String;
    .registers 7
    .param p0, "featureCombination"    # J

    .line 1565
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "{"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1566
    .local v0, "combinationStr":Ljava/lang/StringBuilder;
    const-wide/16 v1, 0x1

    and-long/2addr v1, p0

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-eqz v1, :cond_16

    .line 1567
    const-string v1, "60fps "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1569
    :cond_16
    const-wide/16 v1, 0x2

    and-long/2addr v1, p0

    cmp-long v1, v1, v3

    if-eqz v1, :cond_23

    .line 1571
    const-string/jumbo v1, "stabilization "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1573
    :cond_23
    const-wide/16 v1, 0x4

    and-long/2addr v1, p0

    cmp-long v1, v1, v3

    if-eqz v1, :cond_30

    .line 1574
    const-string/jumbo v1, "hlg10 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1576
    :cond_30
    const-wide/16 v1, 0x8

    and-long/2addr v1, p0

    cmp-long v1, v1, v3

    if-eqz v1, :cond_3d

    .line 1577
    const-string/jumbo v1, "jpeg "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1579
    :cond_3d
    const-wide/16 v1, 0x10

    and-long/2addr v1, p0

    cmp-long v1, v1, v3

    if-eqz v1, :cond_4a

    .line 1580
    const-string/jumbo v1, "jpeg_r "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1582
    :cond_4a
    const-wide/16 v1, 0x20

    and-long/2addr v1, p0

    cmp-long v1, v1, v3

    if-eqz v1, :cond_56

    .line 1583
    const-string v1, "4k "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1585
    :cond_56
    const-string/jumbo v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1587
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private static cameraFeatureCombinationTypeToString(I)Ljava/lang/String;
    .registers 2
    .param p0, "featureCombinationType"    # I

    .line 1553
    packed-switch p0, :pswitch_data_c

    .line 1561
    const-string v0, "FEATURE_COMBINATION_TYPE_UNKNOWN"

    return-object v0

    .line 1557
    :pswitch_6
    const-string v0, "QUERY_SESSION_CHARACTERISTICS"

    return-object v0

    .line 1555
    :pswitch_9
    const-string v0, "QUERY_FEATURE_COMBINATION"

    return-object v0

    :pswitch_data_c
    .packed-switch 0x0
        :pswitch_9
        :pswitch_6
    .end packed-switch
.end method

.method private static cameraHistogramTypeToString(I)Ljava/lang/String;
    .registers 2
    .param p0, "cameraHistogramType"    # I

    .line 1543
    packed-switch p0, :pswitch_data_a

    .line 1549
    const-string v0, "HISTOGRAM_TYPE_UNKNOWN"

    return-object v0

    .line 1545
    :pswitch_6
    const-string v0, "HISTOGRAM_TYPE_CAPTURE_LATENCY"

    return-object v0

    nop

    :pswitch_data_a
    .packed-switch 0x1
        :pswitch_6
    .end packed-switch
.end method

.method private static cameraStateToString(I)Ljava/lang/String;
    .registers 2
    .param p0, "newCameraState"    # I

    .line 1522
    packed-switch p0, :pswitch_data_12

    .line 1529
    const-string v0, "CAMERA_STATE_UNKNOWN"

    return-object v0

    .line 1526
    :pswitch_6
    const-string v0, "CAMERA_STATE_CLOSED"

    return-object v0

    .line 1525
    :pswitch_9
    const-string v0, "CAMERA_STATE_IDLE"

    return-object v0

    .line 1524
    :pswitch_c
    const-string v0, "CAMERA_STATE_ACTIVE"

    return-object v0

    .line 1523
    :pswitch_f
    const-string v0, "CAMERA_STATE_OPEN"

    return-object v0

    :pswitch_data_12
    .packed-switch 0x0
        :pswitch_f
        :pswitch_c
        :pswitch_9
        :pswitch_6
    .end packed-switch
.end method

.method private clearDeviceStateFlags(I)V
    .registers 5
    .param p1, "deviceStateFlags"    # I

    .line 1022
    iget-object v0, p0, Lcom/android/server/camera/CameraServiceProxy;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1023
    :try_start_3
    iget-object v1, p0, Lcom/android/server/camera/CameraServiceProxy;->mHandler:Landroid/os/Handler;

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeMessages(I)V

    .line 1024
    iget v1, p0, Lcom/android/server/camera/CameraServiceProxy;->mDeviceState:I

    not-int v2, p1

    and-int/2addr v1, v2

    iput v1, p0, Lcom/android/server/camera/CameraServiceProxy;->mDeviceState:I

    .line 1025
    iget v1, p0, Lcom/android/server/camera/CameraServiceProxy;->mDeviceState:I

    iget v2, p0, Lcom/android/server/camera/CameraServiceProxy;->mLastReportedDeviceState:I

    if-eq v1, v2, :cond_1d

    .line 1026
    const/16 v1, 0x3c

    invoke-direct {p0, v1}, Lcom/android/server/camera/CameraServiceProxy;->notifyDeviceStateWithRetriesLocked(I)V

    goto :goto_1d

    .line 1028
    :catchall_1b
    move-exception v1

    goto :goto_1f

    :cond_1d
    :goto_1d
    monitor-exit v0

    .line 1029
    return-void

    .line 1028
    :goto_1f
    monitor-exit v0
    :try_end_20
    .catchall {:try_start_3 .. :try_end_20} :catchall_1b

    throw v1
.end method

.method private getCameraServiceRawLocked()Landroid/hardware/ICameraService;
    .registers 6
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 1181
    iget-object v0, p0, Lcom/android/server/camera/CameraServiceProxy;->mCameraServiceRaw:Landroid/hardware/ICameraService;

    if-nez v0, :cond_24

    .line 1182
    const-string/jumbo v0, "media.camera"

    invoke-virtual {p0, v0}, Lcom/android/server/SystemService;->getBinderService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 1183
    .local v0, "cameraServiceBinder":Landroid/os/IBinder;
    const/4 v1, 0x0

    if-nez v0, :cond_f

    .line 1184
    return-object v1

    .line 1187
    :cond_f
    const/4 v2, 0x0

    :try_start_10
    invoke-interface {v0, p0, v2}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_13} :catch_1b

    .line 1191
    nop

    .line 1193
    invoke-static {v0}, Landroid/hardware/ICameraService$Stub;->asInterface(Landroid/os/IBinder;)Landroid/hardware/ICameraService;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/camera/CameraServiceProxy;->mCameraServiceRaw:Landroid/hardware/ICameraService;

    goto :goto_24

    .line 1188
    :catch_1b
    move-exception v2

    .line 1189
    .local v2, "e":Landroid/os/RemoteException;
    const-string v3, "CameraService_proxy"

    const-string v4, "Could not link to death of native camera service"

    invoke-static {v3, v4}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1190
    return-object v1

    .line 1195
    .end local v0    # "cameraServiceBinder":Landroid/os/IBinder;
    .end local v2    # "e":Landroid/os/RemoteException;
    :cond_24
    :goto_24
    iget-object v0, p0, Lcom/android/server/camera/CameraServiceProxy;->mCameraServiceRaw:Landroid/hardware/ICameraService;

    return-object v0
.end method

.method public static getCropRotateScale(Landroid/content/Context;Ljava/lang/String;Lcom/android/server/camera/CameraServiceProxy$TaskInfo;IIZ)I
    .registers 12
    .param p0, "ctx"    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "taskInfo"    # Lcom/android/server/camera/CameraServiceProxy$TaskInfo;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3, "displayRotation"    # I
    .param p4, "lensFacing"    # I
    .param p5, "ignoreResizableAndSdkCheck"    # Z

    .line 639
    const/4 v0, 0x0

    if-nez p2, :cond_4

    .line 640
    return v0

    .line 646
    :cond_4
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x11101ba

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v1

    const-string v2, "CameraService_proxy"

    if-eqz v1, :cond_19

    .line 648
    const-string v1, "Disable Rotate and Crop to avoid conflicts with WM force rotation treatment."

    invoke-static {v2, v1}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 650
    return v0

    .line 654
    :cond_19
    const/4 v1, 0x1

    if-eqz p4, :cond_39

    if-eq p4, v1, :cond_39

    .line 656
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "lensFacing="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ". Crop-rotate-scale is disabled."

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 657
    return v0

    .line 663
    :cond_39
    if-nez p5, :cond_4b

    invoke-static {p0, p1}, Lcom/android/server/camera/CameraServiceProxy;->isMOrBelow(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_4b

    iget-boolean v3, p2, Lcom/android/server/camera/CameraServiceProxy$TaskInfo;->isResizeable:Z

    if-eqz v3, :cond_4b

    .line 665
    const-string v1, "The activity is N or above and claims to support resizeable-activity. Crop-rotate-scale is disabled."

    invoke-static {v2, v1}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 668
    return v0

    .line 671
    :cond_4b
    iget-boolean v3, p2, Lcom/android/server/camera/CameraServiceProxy$TaskInfo;->isFixedOrientationPortrait:Z

    if-nez v3, :cond_59

    iget-boolean v3, p2, Lcom/android/server/camera/CameraServiceProxy$TaskInfo;->isFixedOrientationLandscape:Z

    if-nez v3, :cond_59

    .line 672
    const-string v1, "Non-fixed orientation activity. Crop-rotate-scale is disabled."

    invoke-static {v2, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 673
    return v0

    .line 677
    :cond_59
    packed-switch p3, :pswitch_data_b4

    .line 691
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unsupported display rotation: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 692
    return v0

    .line 688
    :pswitch_71
    const/16 v3, 0x10e

    .line 689
    .local v3, "rotationDegree":I
    goto :goto_7c

    .line 685
    .end local v3    # "rotationDegree":I
    :pswitch_74
    const/16 v3, 0xb4

    .line 686
    .restart local v3    # "rotationDegree":I
    goto :goto_7c

    .line 682
    .end local v3    # "rotationDegree":I
    :pswitch_77
    const/16 v3, 0x5a

    .line 683
    .restart local v3    # "rotationDegree":I
    goto :goto_7c

    .line 679
    .end local v3    # "rotationDegree":I
    :pswitch_7a
    const/4 v3, 0x0

    .line 680
    .restart local v3    # "rotationDegree":I
    nop

    .line 695
    :goto_7c
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Display.getRotation()="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " isFixedOrientationPortrait="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v5, p2, Lcom/android/server/camera/CameraServiceProxy$TaskInfo;->isFixedOrientationPortrait:Z

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, " isFixedOrientationLandscape="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v5, p2, Lcom/android/server/camera/CameraServiceProxy$TaskInfo;->isFixedOrientationLandscape:Z

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 707
    if-nez v3, :cond_a7

    .line 708
    return v0

    .line 710
    :cond_a7
    if-nez p4, :cond_ab

    .line 712
    rsub-int v3, v3, 0x168

    .line 715
    :cond_ab
    sparse-switch v3, :sswitch_data_c0

    .line 724
    return v0

    .line 719
    :sswitch_af
    const/4 v0, 0x3

    return v0

    .line 721
    :sswitch_b1
    const/4 v0, 0x2

    return v0

    .line 717
    :sswitch_b3
    return v1

    :pswitch_data_b4
    .packed-switch 0x0
        :pswitch_7a
        :pswitch_77
        :pswitch_74
        :pswitch_71
    .end packed-switch

    :sswitch_data_c0
    .sparse-switch
        0x5a -> :sswitch_b3
        0xb4 -> :sswitch_b1
        0x10e -> :sswitch_af
    .end sparse-switch
.end method

.method private getEnabledUserHandles(I)Ljava/util/Set;
    .registers 9
    .param p1, "currentUserHandle"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 1213
    iget-object v0, p0, Lcom/android/server/camera/CameraServiceProxy;->mUserManager:Landroid/os/UserManager;

    invoke-virtual {v0, p1}, Landroid/os/UserManager;->getEnabledProfileIds(I)[I

    move-result-object v0

    .line 1214
    .local v0, "userProfiles":[I
    new-instance v1, Landroid/util/ArraySet;

    array-length v2, v0

    invoke-direct {v1, v2}, Landroid/util/ArraySet;-><init>(I)V

    .line 1216
    .local v1, "handles":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    array-length v2, v0

    const/4 v3, 0x0

    move v4, v3

    :goto_f
    if-ge v4, v2, :cond_1d

    aget v5, v0, v4

    .line 1217
    .local v5, "id":I
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v1, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1216
    .end local v5    # "id":I
    add-int/lit8 v4, v4, 0x1

    goto :goto_f

    .line 1220
    :cond_1d
    invoke-static {}, Lcom/android/internal/camera/flags/Flags;->cameraHsumPermission()Z

    move-result v2

    if-eqz v2, :cond_36

    .line 1223
    invoke-static {}, Landroid/os/UserManager;->isHeadlessSystemUserMode()Z

    move-result v2

    if-eqz v2, :cond_36

    invoke-direct {p0}, Lcom/android/server/camera/CameraServiceProxy;->isAutomotive()Z

    move-result v2

    if-eqz v2, :cond_36

    .line 1224
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1229
    :cond_36
    iget-object v2, p0, Lcom/android/server/camera/CameraServiceProxy;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/motorola/internal/security/MotoSecurityUtils;->getVaultProfileUserId(Landroid/content/Context;)I

    move-result v2

    .line 1230
    .local v2, "vaultProfileUserId":I
    if-ltz v2, :cond_45

    .line 1231
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1235
    :cond_45
    return-object v1
.end method

.method private getMinFps(Landroid/hardware/CameraSessionStats;)F
    .registers 5
    .param p1, "cameraState"    # Landroid/hardware/CameraSessionStats;

    .line 1342
    invoke-virtual {p1}, Landroid/hardware/CameraSessionStats;->getMaxPreviewFps()F

    move-result v0

    .line 1343
    .local v0, "maxFps":F
    const/high16 v1, 0x42700000    # 60.0f

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/high16 v2, 0x41f00000    # 30.0f

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    return v1
.end method

.method private isAutomotive()Z
    .registers 3

    .line 1209
    iget-object v0, p0, Lcom/android/server/camera/CameraServiceProxy;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "android.hardware.type.automotive"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method private static isMOrBelow(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 6
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "packageName"    # Ljava/lang/String;

    .line 625
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1, p1, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v1, v1, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I
    :try_end_d
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_d} :catch_13

    const/16 v2, 0x17

    if-gt v1, v2, :cond_12

    const/4 v0, 0x1

    :cond_12
    return v0

    .line 627
    :catch_13
    move-exception v1

    .line 628
    .local v1, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    const-string v2, "CameraService_proxy"

    const-string v3, "Package name not found!"

    invoke-static {v2, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 630
    .end local v1    # "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    return v0
.end method

.method private synthetic lambda$new$0(Ljava/lang/Boolean;)V
    .registers 4
    .param p1, "folded"    # Ljava/lang/Boolean;

    .line 981
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    const/4 v1, 0x4

    if-eqz v0, :cond_b

    .line 982
    invoke-direct {p0, v1}, Lcom/android/server/camera/CameraServiceProxy;->setDeviceStateFlags(I)V

    goto :goto_e

    .line 984
    :cond_b
    invoke-direct {p0, v1}, Lcom/android/server/camera/CameraServiceProxy;->clearDeviceStateFlags(I)V

    .line 986
    :goto_e
    return-void
.end method

.method private notifyCameraserverLocked(ILjava/util/Set;)Z
    .registers 9
    .param p1, "eventType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;)Z"
        }
    .end annotation

    .line 1262
    .local p2, "updatedUserHandles":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    invoke-direct {p0}, Lcom/android/server/camera/CameraServiceProxy;->getCameraServiceRawLocked()Landroid/hardware/ICameraService;

    move-result-object v0

    .line 1263
    .local v0, "cameraService":Landroid/hardware/ICameraService;
    const/4 v1, 0x0

    const-string v2, "CameraService_proxy"

    if-nez v0, :cond_f

    .line 1264
    const-string v3, "Could not notify cameraserver, camera service not available."

    invoke-static {v2, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1265
    return v1

    .line 1269
    :cond_f
    :try_start_f
    iget-object v3, p0, Lcom/android/server/camera/CameraServiceProxy;->mCameraServiceRaw:Landroid/hardware/ICameraService;

    invoke-static {p2}, Lcom/android/server/camera/CameraServiceProxy;->toArray(Ljava/util/Collection;)[I

    move-result-object v4

    invoke-interface {v3, p1, v4}, Landroid/hardware/ICameraService;->notifySystemEvent(I[I)V
    :try_end_18
    .catch Landroid/os/RemoteException; {:try_start_f .. :try_end_18} :catch_1b

    .line 1274
    nop

    .line 1275
    const/4 v1, 0x1

    return v1

    .line 1270
    :catch_1b
    move-exception v3

    .line 1271
    .local v3, "e":Landroid/os/RemoteException;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Could not notify cameraserver, remote exception: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1273
    return v1
.end method

.method private notifyDeviceStateChangeLocked(I)Z
    .registers 8
    .param p1, "deviceState"    # I

    .line 1298
    invoke-direct {p0}, Lcom/android/server/camera/CameraServiceProxy;->getCameraServiceRawLocked()Landroid/hardware/ICameraService;

    move-result-object v0

    .line 1299
    .local v0, "cameraService":Landroid/hardware/ICameraService;
    const/4 v1, 0x0

    const-string v2, "CameraService_proxy"

    if-nez v0, :cond_f

    .line 1300
    const-string v3, "Could not notify cameraserver, camera service not available."

    invoke-static {v2, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1301
    return v1

    .line 1305
    :cond_f
    :try_start_f
    iget-object v3, p0, Lcom/android/server/camera/CameraServiceProxy;->mCameraServiceRaw:Landroid/hardware/ICameraService;

    int-to-long v4, p1

    invoke-interface {v3, v4, v5}, Landroid/hardware/ICameraService;->notifyDeviceStateChange(J)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_f .. :try_end_15} :catch_1a

    .line 1310
    nop

    .line 1311
    iput p1, p0, Lcom/android/server/camera/CameraServiceProxy;->mLastReportedDeviceState:I

    .line 1312
    const/4 v1, 0x1

    return v1

    .line 1306
    :catch_1a
    move-exception v3

    .line 1307
    .local v3, "e":Landroid/os/RemoteException;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Could not notify cameraserver, remote exception: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1309
    return v1
.end method

.method private notifyDeviceStateWithRetries(I)V
    .registers 4
    .param p1, "retries"    # I

    .line 1279
    iget-object v0, p0, Lcom/android/server/camera/CameraServiceProxy;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1280
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/camera/CameraServiceProxy;->notifyDeviceStateWithRetriesLocked(I)V

    .line 1281
    monitor-exit v0

    .line 1282
    return-void

    .line 1281
    :catchall_8
    move-exception v1

    monitor-exit v0
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_8

    throw v1
.end method

.method private notifyDeviceStateWithRetriesLocked(I)V
    .registers 8
    .param p1, "retries"    # I

    .line 1285
    iget v0, p0, Lcom/android/server/camera/CameraServiceProxy;->mDeviceState:I

    invoke-direct {p0, v0}, Lcom/android/server/camera/CameraServiceProxy;->notifyDeviceStateChangeLocked(I)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 1286
    return-void

    .line 1288
    :cond_9
    if-gtz p1, :cond_c

    .line 1289
    return-void

    .line 1291
    :cond_c
    const-string v0, "CameraService_proxy"

    const-string v1, "Could not notify camera service of device state change, retrying..."

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1292
    iget-object v0, p0, Lcom/android/server/camera/CameraServiceProxy;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/server/camera/CameraServiceProxy;->mHandler:Landroid/os/Handler;

    add-int/lit8 v2, p1, -0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x2

    invoke-virtual {v1, v5, v2, v3, v4}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    const-wide/16 v2, 0x14

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 1294
    return-void
.end method

.method private notifyNfcService(Z)V
    .registers 6
    .param p1, "enablePolling"    # Z

    .line 1497
    iget-object v0, p0, Lcom/android/server/camera/CameraServiceProxy;->mContext:Landroid/content/Context;

    const-class v1, Landroid/nfc/NfcManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/nfc/NfcManager;

    .line 1498
    .local v0, "nfcManager":Landroid/nfc/NfcManager;
    const-string v1, "Could not connect to NFC service to notify it of camera state"

    const-string v2, "CameraService_proxy"

    if-nez v0, :cond_14

    .line 1499
    invoke-static {v2, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1500
    return-void

    .line 1502
    :cond_14
    invoke-virtual {v0}, Landroid/nfc/NfcManager;->getDefaultAdapter()Landroid/nfc/NfcAdapter;

    move-result-object v3

    .line 1503
    .local v3, "nfcAdapter":Landroid/nfc/NfcAdapter;
    if-nez v3, :cond_1e

    .line 1504
    invoke-static {v2, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1505
    return-void

    .line 1508
    :cond_1e
    invoke-virtual {v3, p1}, Landroid/nfc/NfcAdapter;->setReaderModePollingEnabled(Z)V

    .line 1509
    return-void
.end method

.method private notifySwitchWithRetries(I)V
    .registers 4
    .param p1, "retries"    # I

    .line 1239
    iget-object v0, p0, Lcom/android/server/camera/CameraServiceProxy;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1240
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/camera/CameraServiceProxy;->notifySwitchWithRetriesLocked(I)V

    .line 1241
    monitor-exit v0

    .line 1242
    return-void

    .line 1241
    :catchall_8
    move-exception v1

    monitor-exit v0
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_8

    throw v1
.end method

.method private notifySwitchWithRetriesLocked(I)V
    .registers 8
    .param p1, "retries"    # I

    .line 1245
    iget-object v0, p0, Lcom/android/server/camera/CameraServiceProxy;->mEnabledCameraUsers:Ljava/util/Set;

    if-nez v0, :cond_5

    .line 1246
    return-void

    .line 1248
    :cond_5
    iget-object v0, p0, Lcom/android/server/camera/CameraServiceProxy;->mEnabledCameraUsers:Ljava/util/Set;

    const/4 v1, 0x1

    invoke-direct {p0, v1, v0}, Lcom/android/server/camera/CameraServiceProxy;->notifyCameraserverLocked(ILjava/util/Set;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 1249
    const/4 p1, 0x0

    .line 1251
    :cond_f
    if-gtz p1, :cond_12

    .line 1252
    return-void

    .line 1254
    :cond_12
    const-string v0, "CameraService_proxy"

    const-string v2, "Could not notify camera service of user switch, retrying..."

    invoke-static {v0, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1255
    iget-object v0, p0, Lcom/android/server/camera/CameraServiceProxy;->mHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/android/server/camera/CameraServiceProxy;->mHandler:Landroid/os/Handler;

    add-int/lit8 v3, p1, -0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual {v2, v1, v3, v4, v5}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    const-wide/16 v2, 0x14

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 1257
    return-void
.end method

.method private notifyUsbDeviceHotplugLocked(Landroid/hardware/usb/UsbDevice;Z)Z
    .registers 9
    .param p1, "device"    # Landroid/hardware/usb/UsbDevice;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "attached"    # Z

    .line 1317
    invoke-virtual {p1}, Landroid/hardware/usb/UsbDevice;->getHasVideoCapture()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_41

    .line 1321
    invoke-direct {p0}, Lcom/android/server/camera/CameraServiceProxy;->getCameraServiceRawLocked()Landroid/hardware/ICameraService;

    move-result-object v0

    .line 1322
    .local v0, "cameraService":Landroid/hardware/ICameraService;
    const-string v2, "CameraService_proxy"

    if-nez v0, :cond_15

    .line 1323
    const-string v3, "Could not notify cameraserver, camera service not available."

    invoke-static {v2, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1324
    return v1

    .line 1328
    :cond_15
    if-eqz p2, :cond_19

    const/4 v3, 0x2

    goto :goto_1a

    .line 1329
    :cond_19
    const/4 v3, 0x3

    :goto_1a
    nop

    .line 1330
    .local v3, "eventType":I
    :try_start_1b
    iget-object v4, p0, Lcom/android/server/camera/CameraServiceProxy;->mCameraServiceRaw:Landroid/hardware/ICameraService;

    invoke-virtual {p1}, Landroid/hardware/usb/UsbDevice;->getDeviceId()I

    move-result v5

    filled-new-array {v5}, [I

    move-result-object v5

    invoke-interface {v4, v3, v5}, Landroid/hardware/ICameraService;->notifySystemEvent(I[I)V
    :try_end_28
    .catch Landroid/os/RemoteException; {:try_start_1b .. :try_end_28} :catch_2b

    .line 1335
    .end local v3    # "eventType":I
    nop

    .line 1336
    const/4 v1, 0x1

    return v1

    .line 1331
    :catch_2b
    move-exception v3

    .line 1332
    .local v3, "e":Landroid/os/RemoteException;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Could not notify cameraserver, remote exception: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1334
    return v1

    .line 1338
    .end local v0    # "cameraService":Landroid/hardware/ICameraService;
    .end local v3    # "e":Landroid/os/RemoteException;
    :cond_41
    return v1
.end method

.method private setDeviceStateFlags(I)V
    .registers 5
    .param p1, "deviceStateFlags"    # I

    .line 1002
    iget-object v0, p0, Lcom/android/server/camera/CameraServiceProxy;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1003
    :try_start_3
    iget-object v1, p0, Lcom/android/server/camera/CameraServiceProxy;->mHandler:Landroid/os/Handler;

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeMessages(I)V

    .line 1004
    iget v1, p0, Lcom/android/server/camera/CameraServiceProxy;->mDeviceState:I

    or-int/2addr v1, p1

    iput v1, p0, Lcom/android/server/camera/CameraServiceProxy;->mDeviceState:I

    .line 1005
    iget v1, p0, Lcom/android/server/camera/CameraServiceProxy;->mDeviceState:I

    iget v2, p0, Lcom/android/server/camera/CameraServiceProxy;->mLastReportedDeviceState:I

    if-eq v1, v2, :cond_1c

    .line 1006
    const/16 v1, 0x3c

    invoke-direct {p0, v1}, Lcom/android/server/camera/CameraServiceProxy;->notifyDeviceStateWithRetriesLocked(I)V

    goto :goto_1c

    .line 1008
    :catchall_1a
    move-exception v1

    goto :goto_1e

    :cond_1c
    :goto_1c
    monitor-exit v0

    .line 1009
    return-void

    .line 1008
    :goto_1e
    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_3 .. :try_end_1f} :catchall_1a

    throw v1
.end method

.method private switchUserLocked(I)V
    .registers 4
    .param p1, "userHandle"    # I

    .line 1199
    invoke-direct {p0, p1}, Lcom/android/server/camera/CameraServiceProxy;->getEnabledUserHandles(I)Ljava/util/Set;

    move-result-object v0

    .line 1200
    .local v0, "currentUserHandles":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    iput p1, p0, Lcom/android/server/camera/CameraServiceProxy;->mLastUser:I

    .line 1201
    iget-object v1, p0, Lcom/android/server/camera/CameraServiceProxy;->mEnabledCameraUsers:Ljava/util/Set;

    if-eqz v1, :cond_12

    iget-object v1, p0, Lcom/android/server/camera/CameraServiceProxy;->mEnabledCameraUsers:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_19

    .line 1203
    :cond_12
    iput-object v0, p0, Lcom/android/server/camera/CameraServiceProxy;->mEnabledCameraUsers:Ljava/util/Set;

    .line 1204
    const/16 v1, 0x3c

    invoke-direct {p0, v1}, Lcom/android/server/camera/CameraServiceProxy;->notifySwitchWithRetriesLocked(I)V

    .line 1206
    :cond_19
    return-void
.end method

.method private static toArray(Ljava/util/Collection;)[I
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Ljava/lang/Integer;",
            ">;)[I"
        }
    .end annotation

    .line 1512
    .local p0, "c":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/Integer;>;"
    invoke-interface {p0}, Ljava/util/Collection;->size()I

    move-result v0

    .line 1513
    .local v0, "len":I
    new-array v1, v0, [I

    .line 1514
    .local v1, "ret":[I
    const/4 v2, 0x0

    .line 1515
    .local v2, "idx":I
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_b
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_21

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    .line 1516
    .local v4, "i":Ljava/lang/Integer;
    add-int/lit8 v5, v2, 0x1

    .end local v2    # "idx":I
    .local v5, "idx":I
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v6

    aput v6, v1, v2

    .line 1517
    .end local v4    # "i":Ljava/lang/Integer;
    move v2, v5

    goto :goto_b

    .line 1518
    .end local v5    # "idx":I
    .restart local v2    # "idx":I
    :cond_21
    return-object v1
.end method

.method private updateActivityCount(Landroid/hardware/CameraSessionStats;)V
    .registers 66
    .param p1, "cameraState"    # Landroid/hardware/CameraSessionStats;

    .line 1347
    move-object/from16 v1, p0

    invoke-virtual/range {p1 .. p1}, Landroid/hardware/CameraSessionStats;->getCameraId()Ljava/lang/String;

    move-result-object v15

    .line 1348
    .local v15, "cameraId":Ljava/lang/String;
    invoke-virtual/range {p1 .. p1}, Landroid/hardware/CameraSessionStats;->getNewCameraState()I

    move-result v14

    .line 1349
    .local v14, "newCameraState":I
    invoke-virtual/range {p1 .. p1}, Landroid/hardware/CameraSessionStats;->getFacing()I

    move-result v16

    .line 1350
    .local v16, "facing":I
    invoke-virtual/range {p1 .. p1}, Landroid/hardware/CameraSessionStats;->getClientName()Ljava/lang/String;

    move-result-object v12

    .line 1351
    .local v12, "clientName":Ljava/lang/String;
    invoke-virtual/range {p1 .. p1}, Landroid/hardware/CameraSessionStats;->getApiLevel()I

    move-result v17

    .line 1352
    .local v17, "apiLevel":I
    invoke-virtual/range {p1 .. p1}, Landroid/hardware/CameraSessionStats;->isNdk()Z

    move-result v18

    .line 1353
    .local v18, "isNdk":Z
    invoke-virtual/range {p1 .. p1}, Landroid/hardware/CameraSessionStats;->getSessionType()I

    move-result v19

    .line 1354
    .local v19, "sessionType":I
    invoke-virtual/range {p1 .. p1}, Landroid/hardware/CameraSessionStats;->getInternalReconfigureCount()I

    move-result v34

    .line 1355
    .local v34, "internalReconfigureCount":I
    invoke-virtual/range {p1 .. p1}, Landroid/hardware/CameraSessionStats;->getLatencyMs()I

    move-result v35

    .line 1356
    .local v35, "latencyMs":I
    invoke-virtual/range {p1 .. p1}, Landroid/hardware/CameraSessionStats;->getRequestCount()J

    move-result-wide v36

    .line 1357
    .local v36, "requestCount":J
    invoke-virtual/range {p1 .. p1}, Landroid/hardware/CameraSessionStats;->getResultErrorCount()J

    move-result-wide v38

    .line 1358
    .local v38, "resultErrorCount":J
    invoke-virtual/range {p1 .. p1}, Landroid/hardware/CameraSessionStats;->getDeviceErrorFlag()Z

    move-result v40

    .line 1359
    .local v40, "deviceError":Z
    invoke-virtual/range {p1 .. p1}, Landroid/hardware/CameraSessionStats;->getStreamStats()Ljava/util/List;

    move-result-object v55

    .line 1360
    .local v55, "streamStats":Ljava/util/List;, "Ljava/util/List<Landroid/hardware/CameraStreamStats;>;"
    invoke-virtual/range {p1 .. p1}, Landroid/hardware/CameraSessionStats;->getUserTag()Ljava/lang/String;

    move-result-object v56

    .line 1361
    .local v56, "userTag":Ljava/lang/String;
    invoke-virtual/range {p1 .. p1}, Landroid/hardware/CameraSessionStats;->getVideoStabilizationMode()I

    move-result v57

    .line 1362
    .local v57, "videoStabilizationMode":I
    invoke-static {}, Lcom/android/internal/camera/flags/Flags;->logUltrawideUsage()Z

    move-result v0

    const/4 v2, 0x0

    .line 1370
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    .line 1362
    if-eqz v0, :cond_50

    invoke-virtual/range {p1 .. p1}, Landroid/hardware/CameraSessionStats;->getUsedUltraWide()Z

    move-result v0

    move/from16 v30, v0

    goto :goto_52

    :cond_50
    move/from16 v30, v2

    .line 1364
    .local v30, "usedUltraWide":Z
    :goto_52
    invoke-static {}, Lcom/android/internal/camera/flags/Flags;->logZoomOverrideUsage()Z

    move-result v0

    if-eqz v0, :cond_5f

    invoke-virtual/range {p1 .. p1}, Landroid/hardware/CameraSessionStats;->getUsedZoomOverride()Z

    move-result v0

    move/from16 v31, v0

    goto :goto_61

    :cond_5f
    move/from16 v31, v2

    .line 1365
    .local v31, "usedZoomOverride":Z
    :goto_61
    invoke-virtual/range {p1 .. p1}, Landroid/hardware/CameraSessionStats;->getLogId()J

    move-result-wide v58

    .line 1366
    .local v58, "logId":J
    invoke-virtual/range {p1 .. p1}, Landroid/hardware/CameraSessionStats;->getSessionIndex()I

    move-result v60

    .line 1367
    .local v60, "sessionIdx":I
    invoke-virtual/range {p1 .. p1}, Landroid/hardware/CameraSessionStats;->getExtensionSessionStats()Landroid/hardware/CameraExtensionSessionStats;

    move-result-object v61

    .line 1368
    .local v61, "extSessionStats":Landroid/hardware/CameraExtensionSessionStats;
    invoke-static {}, Lcom/android/internal/camera/flags/Flags;->analytics24q3()Z

    move-result v0

    if-eqz v0, :cond_7a

    .line 1369
    invoke-virtual/range {p1 .. p1}, Landroid/hardware/CameraSessionStats;->getMostRequestedFpsRange()Landroid/util/Range;

    move-result-object v0

    move-object/from16 v32, v0

    goto :goto_81

    .line 1370
    :cond_7a
    new-instance v0, Landroid/util/Range;

    invoke-direct {v0, v13, v13}, Landroid/util/Range;-><init>(Ljava/lang/Comparable;Ljava/lang/Comparable;)V

    move-object/from16 v32, v0

    :goto_81
    nop

    .line 1372
    .local v32, "mostRequestedFpsRange":Landroid/util/Range;, "Landroid/util/Range<Ljava/lang/Integer;>;"
    iget-object v11, v1, Lcom/android/server/camera/CameraServiceProxy;->mLock:Ljava/lang/Object;

    monitor-enter v11

    .line 1374
    :try_start_85
    iget-object v0, v1, Lcom/android/server/camera/CameraServiceProxy;->mActiveCameraUsage:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->isEmpty()Z

    move-result v0
    :try_end_8b
    .catchall {:try_start_85 .. :try_end_8b} :catchall_27c

    .line 1375
    .local v0, "wasEmpty":Z
    packed-switch v14, :pswitch_data_286

    move-object/from16 v21, v11

    move-object/from16 v24, v12

    move/from16 v23, v14

    goto/16 :goto_26b

    .line 1434
    :pswitch_96
    :try_start_96
    iget-object v2, v1, Lcom/android/server/camera/CameraServiceProxy;->mActiveCameraUsage:Landroid/util/ArrayMap;

    invoke-virtual {v2, v15}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/camera/CameraServiceProxy$CameraUsageEvent;
    :try_end_9e
    .catchall {:try_start_96 .. :try_end_9e} :catchall_124

    move-object v13, v2

    .line 1435
    .local v13, "doneEvent":Lcom/android/server/camera/CameraServiceProxy$CameraUsageEvent;
    if-eqz v13, :cond_f2

    .line 1437
    move-object/from16 v20, v13

    move/from16 v21, v34

    move-wide/from16 v22, v36

    move-wide/from16 v24, v38

    move/from16 v26, v40

    move-object/from16 v27, v55

    move-object/from16 v28, v56

    move/from16 v29, v57

    move-object/from16 v33, v61

    :try_start_b3
    invoke-virtual/range {v20 .. v33}, Lcom/android/server/camera/CameraServiceProxy$CameraUsageEvent;->markCompleted(IJJZLjava/util/List;Ljava/lang/String;IZZLandroid/util/Range;Landroid/hardware/CameraExtensionSessionStats;)V

    .line 1441
    iget-object v2, v1, Lcom/android/server/camera/CameraServiceProxy;->mCameraEventHistory:Ljava/util/List;

    invoke-interface {v2, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1443
    const/16 v40, 0x0

    .line 1447
    const/4 v2, 0x0

    .line 1448
    .local v2, "stillActivePackage":Z
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_bf
    iget-object v4, v1, Lcom/android/server/camera/CameraServiceProxy;->mActiveCameraUsage:Landroid/util/ArrayMap;

    invoke-virtual {v4}, Landroid/util/ArrayMap;->size()I

    move-result v4

    if-ge v3, v4, :cond_e5

    .line 1449
    iget-object v4, v1, Lcom/android/server/camera/CameraServiceProxy;->mActiveCameraUsage:Landroid/util/ArrayMap;

    invoke-virtual {v4, v3}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/camera/CameraServiceProxy$CameraUsageEvent;

    iget-object v4, v4, Lcom/android/server/camera/CameraServiceProxy$CameraUsageEvent;->mClientName:Ljava/lang/String;

    invoke-virtual {v4, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_d9

    .line 1450
    const/4 v2, 0x1

    .line 1451
    goto :goto_e5

    .line 1448
    :cond_d9
    add-int/lit8 v3, v3, 0x1

    goto :goto_bf

    .line 1481
    .end local v0    # "wasEmpty":Z
    .end local v2    # "stillActivePackage":Z
    .end local v3    # "i":I
    .end local v13    # "doneEvent":Lcom/android/server/camera/CameraServiceProxy$CameraUsageEvent;
    :catchall_dc
    move-exception v0

    move-object/from16 v21, v11

    move-object/from16 v24, v12

    move/from16 v23, v14

    goto/16 :goto_283

    .line 1456
    .restart local v0    # "wasEmpty":Z
    .restart local v2    # "stillActivePackage":Z
    .restart local v13    # "doneEvent":Lcom/android/server/camera/CameraServiceProxy$CameraUsageEvent;
    :cond_e5
    :goto_e5
    if-nez v2, :cond_f2

    .line 1457
    const-class v3, Lcom/android/server/wm/WindowManagerInternal;

    .line 1458
    invoke-static {v3}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wm/WindowManagerInternal;

    .line 1459
    .local v3, "wmi":Lcom/android/server/wm/WindowManagerInternal;
    invoke-virtual {v3, v12}, Lcom/android/server/wm/WindowManagerInternal;->removeRefreshRateRangeForPackage(Ljava/lang/String;)V
    :try_end_f2
    .catchall {:try_start_b3 .. :try_end_f2} :catchall_dc

    .line 1463
    .end local v2    # "stillActivePackage":Z
    .end local v3    # "wmi":Lcom/android/server/wm/WindowManagerInternal;
    :cond_f2
    const/4 v2, 0x3

    if-ne v14, v2, :cond_12f

    .line 1464
    :try_start_f5
    new-instance v20, Lcom/android/server/camera/CameraServiceProxy$CameraUsageEvent;
    :try_end_f7
    .catchall {:try_start_f5 .. :try_end_f7} :catchall_124

    const/4 v8, 0x2

    move-object/from16 v2, v20

    move-object v3, v15

    move/from16 v4, v16

    move-object v5, v12

    move/from16 v6, v17

    move/from16 v7, v18

    move/from16 v9, v35

    move/from16 v10, v19

    move-object/from16 v21, v11

    move/from16 v11, v40

    move-object/from16 v62, v12

    move-object/from16 v22, v13

    .end local v12    # "clientName":Ljava/lang/String;
    .end local v13    # "doneEvent":Lcom/android/server/camera/CameraServiceProxy$CameraUsageEvent;
    .local v22, "doneEvent":Lcom/android/server/camera/CameraServiceProxy$CameraUsageEvent;
    .local v62, "clientName":Ljava/lang/String;
    move-wide/from16 v12, v58

    move/from16 v23, v14

    .end local v14    # "newCameraState":I
    .local v23, "newCameraState":I
    move/from16 v14, v60

    :try_start_114
    invoke-direct/range {v2 .. v14}, Lcom/android/server/camera/CameraServiceProxy$CameraUsageEvent;-><init>(Ljava/lang/String;ILjava/lang/String;IZIIIZJI)V

    move-object/from16 v2, v20

    .line 1468
    .local v2, "closeEvent":Lcom/android/server/camera/CameraServiceProxy$CameraUsageEvent;
    iget-object v3, v1, Lcom/android/server/camera/CameraServiceProxy;->mCameraEventHistory:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_137

    .line 1481
    .end local v0    # "wasEmpty":Z
    .end local v2    # "closeEvent":Lcom/android/server/camera/CameraServiceProxy$CameraUsageEvent;
    .end local v22    # "doneEvent":Lcom/android/server/camera/CameraServiceProxy$CameraUsageEvent;
    :catchall_11f
    move-exception v0

    move-object/from16 v24, v62

    goto/16 :goto_283

    .end local v23    # "newCameraState":I
    .end local v62    # "clientName":Ljava/lang/String;
    .restart local v12    # "clientName":Ljava/lang/String;
    .restart local v14    # "newCameraState":I
    :catchall_124
    move-exception v0

    move-object/from16 v21, v11

    move-object/from16 v62, v12

    move/from16 v23, v14

    move-object/from16 v24, v62

    .end local v12    # "clientName":Ljava/lang/String;
    .end local v14    # "newCameraState":I
    .restart local v23    # "newCameraState":I
    .restart local v62    # "clientName":Ljava/lang/String;
    goto/16 :goto_283

    .line 1463
    .end local v23    # "newCameraState":I
    .end local v62    # "clientName":Ljava/lang/String;
    .restart local v0    # "wasEmpty":Z
    .restart local v12    # "clientName":Ljava/lang/String;
    .restart local v13    # "doneEvent":Lcom/android/server/camera/CameraServiceProxy$CameraUsageEvent;
    .restart local v14    # "newCameraState":I
    :cond_12f
    move-object/from16 v21, v11

    move-object/from16 v62, v12

    move-object/from16 v22, v13

    move/from16 v23, v14

    .line 1471
    .end local v12    # "clientName":Ljava/lang/String;
    .end local v13    # "doneEvent":Lcom/android/server/camera/CameraServiceProxy$CameraUsageEvent;
    .end local v14    # "newCameraState":I
    .restart local v22    # "doneEvent":Lcom/android/server/camera/CameraServiceProxy$CameraUsageEvent;
    .restart local v23    # "newCameraState":I
    .restart local v62    # "clientName":Ljava/lang/String;
    :goto_137
    iget-object v2, v1, Lcom/android/server/camera/CameraServiceProxy;->mCameraEventHistory:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/16 v3, 0x14

    if-le v2, v3, :cond_144

    .line 1472
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/camera/CameraServiceProxy;->dumpCameraEvents()V
    :try_end_144
    .catchall {:try_start_114 .. :try_end_144} :catchall_11f

    .line 1477
    .end local v22    # "doneEvent":Lcom/android/server/camera/CameraServiceProxy$CameraUsageEvent;
    :cond_144
    move-object/from16 v24, v62

    goto/16 :goto_26b

    .line 1399
    .end local v23    # "newCameraState":I
    .end local v62    # "clientName":Ljava/lang/String;
    .restart local v12    # "clientName":Ljava/lang/String;
    .restart local v14    # "newCameraState":I
    :pswitch_148
    move-object/from16 v21, v11

    move-object/from16 v62, v12

    move/from16 v23, v14

    .end local v12    # "clientName":Ljava/lang/String;
    .end local v14    # "newCameraState":I
    .restart local v23    # "newCameraState":I
    .restart local v62    # "clientName":Ljava/lang/String;
    const/4 v2, 0x0

    .line 1400
    .local v2, "alreadyActivePackage":Z
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_150
    :try_start_150
    iget-object v4, v1, Lcom/android/server/camera/CameraServiceProxy;->mActiveCameraUsage:Landroid/util/ArrayMap;

    invoke-virtual {v4}, Landroid/util/ArrayMap;->size()I

    move-result v4
    :try_end_156
    .catchall {:try_start_150 .. :try_end_156} :catchall_20f

    if-ge v3, v4, :cond_17f

    .line 1401
    :try_start_158
    iget-object v4, v1, Lcom/android/server/camera/CameraServiceProxy;->mActiveCameraUsage:Landroid/util/ArrayMap;

    invoke-virtual {v4, v3}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/camera/CameraServiceProxy$CameraUsageEvent;

    iget-object v4, v4, Lcom/android/server/camera/CameraServiceProxy$CameraUsageEvent;->mClientName:Ljava/lang/String;
    :try_end_162
    .catchall {:try_start_158 .. :try_end_162} :catchall_178

    move-object/from16 v14, v62

    .end local v62    # "clientName":Ljava/lang/String;
    .local v14, "clientName":Ljava/lang/String;
    :try_start_164
    invoke-virtual {v4, v14}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_16e

    .line 1402
    const/4 v2, 0x1

    .line 1403
    move/from16 v20, v2

    goto :goto_183

    .line 1400
    :cond_16e
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v62, v14

    goto :goto_150

    .line 1481
    .end local v0    # "wasEmpty":Z
    .end local v2    # "alreadyActivePackage":Z
    .end local v3    # "i":I
    :catchall_173
    move-exception v0

    move-object/from16 v24, v14

    goto/16 :goto_283

    .end local v14    # "clientName":Ljava/lang/String;
    .restart local v62    # "clientName":Ljava/lang/String;
    :catchall_178
    move-exception v0

    move-object/from16 v14, v62

    move-object/from16 v24, v14

    .end local v62    # "clientName":Ljava/lang/String;
    .restart local v14    # "clientName":Ljava/lang/String;
    goto/16 :goto_283

    .line 1400
    .end local v14    # "clientName":Ljava/lang/String;
    .restart local v0    # "wasEmpty":Z
    .restart local v2    # "alreadyActivePackage":Z
    .restart local v3    # "i":I
    .restart local v62    # "clientName":Ljava/lang/String;
    :cond_17f
    move-object/from16 v14, v62

    .end local v62    # "clientName":Ljava/lang/String;
    .restart local v14    # "clientName":Ljava/lang/String;
    move/from16 v20, v2

    .line 1408
    .end local v2    # "alreadyActivePackage":Z
    .end local v3    # "i":I
    .local v20, "alreadyActivePackage":Z
    :goto_183
    if-nez v20, :cond_196

    .line 1409
    const-class v2, Lcom/android/server/wm/WindowManagerInternal;

    .line 1410
    invoke-static {v2}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wm/WindowManagerInternal;

    .line 1411
    .local v2, "wmi":Lcom/android/server/wm/WindowManagerInternal;
    invoke-direct/range {p0 .. p1}, Lcom/android/server/camera/CameraServiceProxy;->getMinFps(Landroid/hardware/CameraSessionStats;)F

    move-result v3

    .line 1412
    .local v3, "minFps":F
    const/high16 v4, 0x42700000    # 60.0f

    invoke-virtual {v2, v14, v3, v4}, Lcom/android/server/wm/WindowManagerInternal;->addRefreshRateRangeForPackage(Ljava/lang/String;FF)V
    :try_end_196
    .catchall {:try_start_164 .. :try_end_196} :catchall_173

    .line 1417
    .end local v2    # "wmi":Lcom/android/server/wm/WindowManagerInternal;
    .end local v3    # "minFps":F
    :cond_196
    :try_start_196
    new-instance v22, Lcom/android/server/camera/CameraServiceProxy$CameraUsageEvent;
    :try_end_198
    .catchall {:try_start_196 .. :try_end_198} :catchall_20a

    const/4 v8, 0x3

    move-object/from16 v2, v22

    move-object v3, v15

    move/from16 v4, v16

    move-object v5, v14

    move/from16 v6, v17

    move/from16 v7, v18

    move/from16 v9, v35

    move/from16 v10, v19

    move/from16 v11, v40

    move-object/from16 v63, v13

    move-wide/from16 v12, v58

    move-object/from16 v24, v14

    .end local v14    # "clientName":Ljava/lang/String;
    .local v24, "clientName":Ljava/lang/String;
    move/from16 v14, v60

    :try_start_1b1
    invoke-direct/range {v2 .. v14}, Lcom/android/server/camera/CameraServiceProxy$CameraUsageEvent;-><init>(Ljava/lang/String;ILjava/lang/String;IZIIIZJI)V

    move-object/from16 v2, v22

    .line 1421
    .local v2, "newEvent":Lcom/android/server/camera/CameraServiceProxy$CameraUsageEvent;
    iget-object v3, v1, Lcom/android/server/camera/CameraServiceProxy;->mActiveCameraUsage:Landroid/util/ArrayMap;

    invoke-virtual {v3, v15, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/camera/CameraServiceProxy$CameraUsageEvent;

    .line 1422
    .local v3, "oldEvent":Lcom/android/server/camera/CameraServiceProxy$CameraUsageEvent;
    if-eqz v3, :cond_26b

    .line 1423
    const-string v4, "CameraService_proxy"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Camera "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " was already marked as active"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1424
    const-string v49, ""

    new-instance v4, Landroid/util/Range;

    .line 1427
    move-object/from16 v5, v63

    invoke-direct {v4, v5, v5}, Landroid/util/Range;-><init>(Ljava/lang/Comparable;Ljava/lang/Comparable;)V

    new-instance v54, Landroid/hardware/CameraExtensionSessionStats;

    invoke-direct/range {v54 .. v54}, Landroid/hardware/CameraExtensionSessionStats;-><init>()V

    .line 1424
    const/16 v42, 0x0

    const-wide/16 v43, 0x0

    const-wide/16 v45, 0x0

    const/16 v47, 0x0

    const/16 v50, -0x1

    const/16 v51, 0x0

    const/16 v52, 0x0

    move-object/from16 v41, v3

    move-object/from16 v48, v55

    move-object/from16 v53, v4

    invoke-virtual/range {v41 .. v54}, Lcom/android/server/camera/CameraServiceProxy$CameraUsageEvent;->markCompleted(IJJZLjava/util/List;Ljava/lang/String;IZZLandroid/util/Range;Landroid/hardware/CameraExtensionSessionStats;)V

    .line 1429
    iget-object v4, v1, Lcom/android/server/camera/CameraServiceProxy;->mCameraEventHistory:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_26b

    .line 1481
    .end local v0    # "wasEmpty":Z
    .end local v2    # "newEvent":Lcom/android/server/camera/CameraServiceProxy$CameraUsageEvent;
    .end local v3    # "oldEvent":Lcom/android/server/camera/CameraServiceProxy$CameraUsageEvent;
    .end local v20    # "alreadyActivePackage":Z
    :catchall_207
    move-exception v0

    goto/16 :goto_283

    .end local v24    # "clientName":Ljava/lang/String;
    .restart local v14    # "clientName":Ljava/lang/String;
    :catchall_20a
    move-exception v0

    move-object/from16 v24, v14

    .end local v14    # "clientName":Ljava/lang/String;
    .restart local v24    # "clientName":Ljava/lang/String;
    goto/16 :goto_283

    .end local v24    # "clientName":Ljava/lang/String;
    .restart local v62    # "clientName":Ljava/lang/String;
    :catchall_20f
    move-exception v0

    move-object/from16 v24, v62

    .end local v62    # "clientName":Ljava/lang/String;
    .restart local v24    # "clientName":Ljava/lang/String;
    goto/16 :goto_283

    .line 1382
    .end local v23    # "newCameraState":I
    .end local v24    # "clientName":Ljava/lang/String;
    .restart local v0    # "wasEmpty":Z
    .restart local v12    # "clientName":Ljava/lang/String;
    .local v14, "newCameraState":I
    :pswitch_214
    move-object/from16 v21, v11

    move-object/from16 v24, v12

    move/from16 v23, v14

    .end local v12    # "clientName":Ljava/lang/String;
    .end local v14    # "newCameraState":I
    .restart local v23    # "newCameraState":I
    .restart local v24    # "clientName":Ljava/lang/String;
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v2

    const-class v3, Landroid/media/AudioManager;

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/media/AudioManager;

    move-object v14, v2

    .line 1383
    .local v14, "audioManager":Landroid/media/AudioManager;
    if-eqz v14, :cond_246

    .line 1385
    if-nez v16, :cond_22e

    .line 1386
    const-string v2, "back"

    goto :goto_231

    :cond_22e
    const-string/jumbo v2, "front"

    :goto_231
    nop

    .line 1387
    .local v2, "facingStr":Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "cameraFacing="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1388
    .local v3, "facingParameter":Ljava/lang/String;
    invoke-virtual {v14, v3}, Landroid/media/AudioManager;->setParameters(Ljava/lang/String;)V

    .line 1390
    .end local v2    # "facingStr":Ljava/lang/String;
    .end local v3    # "facingParameter":Ljava/lang/String;
    :cond_246
    new-instance v20, Lcom/android/server/camera/CameraServiceProxy$CameraUsageEvent;

    const/4 v8, 0x1

    move-object/from16 v2, v20

    move-object v3, v15

    move/from16 v4, v16

    move-object/from16 v5, v24

    move/from16 v6, v17

    move/from16 v7, v18

    move/from16 v9, v35

    move/from16 v10, v19

    move/from16 v11, v40

    move-wide/from16 v12, v58

    move-object/from16 v22, v14

    .end local v14    # "audioManager":Landroid/media/AudioManager;
    .local v22, "audioManager":Landroid/media/AudioManager;
    move/from16 v14, v60

    invoke-direct/range {v2 .. v14}, Lcom/android/server/camera/CameraServiceProxy$CameraUsageEvent;-><init>(Ljava/lang/String;ILjava/lang/String;IZIIIZJI)V

    move-object/from16 v2, v20

    .line 1394
    .local v2, "openEvent":Lcom/android/server/camera/CameraServiceProxy$CameraUsageEvent;
    iget-object v3, v1, Lcom/android/server/camera/CameraServiceProxy;->mCameraEventHistory:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1395
    nop

    .line 1477
    .end local v2    # "openEvent":Lcom/android/server/camera/CameraServiceProxy$CameraUsageEvent;
    .end local v22    # "audioManager":Landroid/media/AudioManager;
    :cond_26b
    :goto_26b
    iget-object v2, v1, Lcom/android/server/camera/CameraServiceProxy;->mActiveCameraUsage:Landroid/util/ArrayMap;

    invoke-virtual {v2}, Landroid/util/ArrayMap;->isEmpty()Z

    move-result v2

    .line 1478
    .local v2, "isEmpty":Z
    iget-boolean v3, v1, Lcom/android/server/camera/CameraServiceProxy;->mNotifyNfc:Z

    if-eqz v3, :cond_27a

    if-eq v0, v2, :cond_27a

    .line 1479
    invoke-direct {v1, v2}, Lcom/android/server/camera/CameraServiceProxy;->notifyNfcService(Z)V

    .line 1481
    .end local v0    # "wasEmpty":Z
    .end local v2    # "isEmpty":Z
    :cond_27a
    monitor-exit v21

    .line 1482
    return-void

    .line 1481
    .end local v23    # "newCameraState":I
    .end local v24    # "clientName":Ljava/lang/String;
    .restart local v12    # "clientName":Ljava/lang/String;
    .local v14, "newCameraState":I
    :catchall_27c
    move-exception v0

    move-object/from16 v21, v11

    move-object/from16 v24, v12

    move/from16 v23, v14

    .end local v12    # "clientName":Ljava/lang/String;
    .end local v14    # "newCameraState":I
    .restart local v23    # "newCameraState":I
    .restart local v24    # "clientName":Ljava/lang/String;
    :goto_283
    monitor-exit v21
    :try_end_284
    .catchall {:try_start_1b1 .. :try_end_284} :catchall_207

    throw v0

    nop

    :pswitch_data_286
    .packed-switch 0x0
        :pswitch_214
        :pswitch_148
        :pswitch_96
        :pswitch_96
    .end packed-switch
.end method

.method private updateFeatureCombinationQuery(Landroid/hardware/CameraFeatureCombinationStats;)V
    .registers 6
    .param p1, "featureCombStats"    # Landroid/hardware/CameraFeatureCombinationStats;

    .line 1485
    iget-object v0, p0, Lcom/android/server/camera/CameraServiceProxy;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1486
    :try_start_3
    new-instance v1, Lcom/android/server/camera/CameraServiceProxy$CameraFeatureCombinationQueryEvent;

    invoke-direct {v1, p1}, Lcom/android/server/camera/CameraServiceProxy$CameraFeatureCombinationQueryEvent;-><init>(Landroid/hardware/CameraFeatureCombinationStats;)V

    .line 1488
    .local v1, "e":Lcom/android/server/camera/CameraServiceProxy$CameraFeatureCombinationQueryEvent;
    iget-object v2, p0, Lcom/android/server/camera/CameraServiceProxy;->mCameraEventHistory:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1490
    iget-object v2, p0, Lcom/android/server/camera/CameraServiceProxy;->mCameraEventHistory:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/16 v3, 0x14

    if-le v2, v3, :cond_1d

    .line 1491
    invoke-virtual {p0}, Lcom/android/server/camera/CameraServiceProxy;->dumpCameraEvents()V

    goto :goto_1d

    .line 1493
    .end local v1    # "e":Lcom/android/server/camera/CameraServiceProxy$CameraFeatureCombinationQueryEvent;
    :catchall_1b
    move-exception v1

    goto :goto_1f

    :cond_1d
    :goto_1d
    monitor-exit v0

    .line 1494
    return-void

    .line 1493
    :goto_1f
    monitor-exit v0
    :try_end_20
    .catchall {:try_start_3 .. :try_end_20} :catchall_1b

    throw v1
.end method


# virtual methods
.method public binderDied()V
    .registers 4

    .line 1114
    iget-object v0, p0, Lcom/android/server/camera/CameraServiceProxy;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1115
    const/4 v1, 0x0

    :try_start_4
    iput-object v1, p0, Lcom/android/server/camera/CameraServiceProxy;->mCameraServiceRaw:Landroid/hardware/ICameraService;

    .line 1118
    iget-object v1, p0, Lcom/android/server/camera/CameraServiceProxy;->mActiveCameraUsage:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->isEmpty()Z

    move-result v1

    .line 1119
    .local v1, "wasEmpty":Z
    iget-object v2, p0, Lcom/android/server/camera/CameraServiceProxy;->mActiveCameraUsage:Landroid/util/ArrayMap;

    invoke-virtual {v2}, Landroid/util/ArrayMap;->clear()V

    .line 1121
    iget-boolean v2, p0, Lcom/android/server/camera/CameraServiceProxy;->mNotifyNfc:Z

    if-eqz v2, :cond_1e

    if-nez v1, :cond_1e

    .line 1122
    const/4 v2, 0x1

    invoke-direct {p0, v2}, Lcom/android/server/camera/CameraServiceProxy;->notifyNfcService(Z)V

    goto :goto_1e

    .line 1124
    .end local v1    # "wasEmpty":Z
    :catchall_1c
    move-exception v1

    goto :goto_20

    :cond_1e
    :goto_1e
    monitor-exit v0

    .line 1125
    return-void

    .line 1124
    :goto_20
    monitor-exit v0
    :try_end_21
    .catchall {:try_start_4 .. :try_end_21} :catchall_1c

    throw v1
.end method

.method dumpCameraEvents()V
    .registers 6

    .line 1163
    iget-object v0, p0, Lcom/android/server/camera/CameraServiceProxy;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1165
    :try_start_3
    iget-object v1, p0, Lcom/android/server/camera/CameraServiceProxy;->mCameraEventHistory:Ljava/util/List;

    invoke-static {v1}, Ljava/util/Collections;->shuffle(Ljava/util/List;)V

    .line 1166
    iget-object v1, p0, Lcom/android/server/camera/CameraServiceProxy;->mLogWriterService:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    new-instance v2, Lcom/android/server/camera/CameraServiceProxy$EventWriterTask;

    new-instance v3, Ljava/util/ArrayList;

    iget-object v4, p0, Lcom/android/server/camera/CameraServiceProxy;->mCameraEventHistory:Ljava/util/List;

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-direct {v2, p0, v3}, Lcom/android/server/camera/CameraServiceProxy$EventWriterTask;-><init>(Lcom/android/server/camera/CameraServiceProxy;Ljava/util/List;)V

    invoke-virtual {v1, v2}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V

    .line 1169
    iget-object v1, p0, Lcom/android/server/camera/CameraServiceProxy;->mCameraEventHistory:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 1170
    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_3 .. :try_end_1f} :catchall_32

    .line 1171
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 1173
    .local v0, "ident":J
    :try_start_23
    iget-object v2, p0, Lcom/android/server/camera/CameraServiceProxy;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/android/server/camera/CameraStatsJobService;->schedule(Landroid/content/Context;)V
    :try_end_28
    .catchall {:try_start_23 .. :try_end_28} :catchall_2d

    .line 1175
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1176
    nop

    .line 1177
    return-void

    .line 1175
    :catchall_2d
    move-exception v2

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1176
    throw v2

    .line 1170
    .end local v0    # "ident":J
    :catchall_32
    move-exception v1

    :try_start_33
    monitor-exit v0
    :try_end_34
    .catchall {:try_start_33 .. :try_end_34} :catchall_32

    throw v1
.end method

.method getUsageEventCount()I
    .registers 3

    .line 1153
    iget-object v0, p0, Lcom/android/server/camera/CameraServiceProxy;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1154
    :try_start_3
    iget-object v1, p0, Lcom/android/server/camera/CameraServiceProxy;->mCameraEventHistory:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    monitor-exit v0

    return v1

    .line 1155
    :catchall_b
    move-exception v1

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw v1
.end method

.method public handleMessage(Landroid/os/Message;)Z
    .registers 4
    .param p1, "msg"    # Landroid/os/Message;

    .line 1033
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_2c

    .line 1041
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CameraServiceProxy error, invalid message: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CameraService_proxy"

    invoke-static {v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2a

    .line 1038
    :pswitch_1e
    iget v0, p1, Landroid/os/Message;->arg1:I

    invoke-direct {p0, v0}, Lcom/android/server/camera/CameraServiceProxy;->notifyDeviceStateWithRetries(I)V

    .line 1039
    goto :goto_2a

    .line 1035
    :pswitch_24
    iget v0, p1, Landroid/os/Message;->arg1:I

    invoke-direct {p0, v0}, Lcom/android/server/camera/CameraServiceProxy;->notifySwitchWithRetries(I)V

    .line 1036
    nop

    .line 1044
    :goto_2a
    const/4 v0, 0x1

    return v0

    :pswitch_data_2c
    .packed-switch 0x1
        :pswitch_24
        :pswitch_1e
    .end packed-switch
.end method

.method public onBootPhase(I)V
    .registers 6
    .param p1, "phase"    # I

    .line 1072
    const/16 v0, 0x3e8

    if-ne p1, v0, :cond_43

    .line 1073
    iget-object v0, p0, Lcom/android/server/camera/CameraServiceProxy;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/server/camera/CameraStatsJobService;->schedule(Landroid/content/Context;)V

    .line 1076
    :try_start_9
    invoke-static {}, Landroid/view/WindowManagerGlobal;->getWindowManagerService()Landroid/view/IWindowManager;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/camera/CameraServiceProxy;->mDisplayWindowListener:Lcom/android/server/camera/CameraServiceProxy$DisplayWindowListener;

    .line 1077
    invoke-interface {v0, v1}, Landroid/view/IWindowManager;->registerDisplayWindowListener(Landroid/view/IDisplayWindowListener;)[I

    move-result-object v0

    .line 1078
    .local v0, "displayIds":[I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_14
    array-length v2, v0

    if-ge v1, v2, :cond_23

    .line 1079
    iget-object v2, p0, Lcom/android/server/camera/CameraServiceProxy;->mDisplayWindowListener:Lcom/android/server/camera/CameraServiceProxy$DisplayWindowListener;

    aget v3, v0, v1

    invoke-virtual {v2, v3}, Lcom/android/server/camera/CameraServiceProxy$DisplayWindowListener;->onDisplayAdded(I)V
    :try_end_1e
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_1e} :catch_21

    .line 1078
    add-int/lit8 v1, v1, 0x1

    goto :goto_14

    .line 1081
    .end local v0    # "displayIds":[I
    .end local v1    # "i":I
    :catch_21
    move-exception v0

    goto :goto_25

    .line 1078
    .restart local v0    # "displayIds":[I
    .restart local v1    # "i":I
    :cond_23
    nop

    .line 1083
    .end local v0    # "displayIds":[I
    .end local v1    # "i":I
    goto :goto_2d

    .line 1081
    :goto_25
    nop

    .line 1082
    .local v0, "e":Landroid/os/RemoteException;
    const-string v1, "CameraService_proxy"

    const-string v2, "Failed to register display window listener!"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1085
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_2d
    iget-object v0, p0, Lcom/android/server/camera/CameraServiceProxy;->mContext:Landroid/content/Context;

    const-class v1, Landroid/hardware/devicestate/DeviceStateManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/devicestate/DeviceStateManager;

    new-instance v1, Landroid/os/HandlerExecutor;

    iget-object v2, p0, Lcom/android/server/camera/CameraServiceProxy;->mHandler:Landroid/os/Handler;

    invoke-direct {v1, v2}, Landroid/os/HandlerExecutor;-><init>(Landroid/os/Handler;)V

    iget-object v2, p0, Lcom/android/server/camera/CameraServiceProxy;->mFoldStateListener:Landroid/hardware/devicestate/DeviceStateManager$FoldStateListener;

    .line 1086
    invoke-virtual {v0, v1, v2}, Landroid/hardware/devicestate/DeviceStateManager;->registerCallback(Ljava/util/concurrent/Executor;Landroid/hardware/devicestate/DeviceStateManager$DeviceStateCallback;)V

    .line 1088
    :cond_43
    return-void
.end method

.method public onStart()V
    .registers 4

    .line 1049
    iget-object v0, p0, Lcom/android/server/camera/CameraServiceProxy;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/os/UserManager;->get(Landroid/content/Context;)Landroid/os/UserManager;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/camera/CameraServiceProxy;->mUserManager:Landroid/os/UserManager;

    .line 1050
    iget-object v0, p0, Lcom/android/server/camera/CameraServiceProxy;->mUserManager:Landroid/os/UserManager;

    if-eqz v0, :cond_49

    .line 1056
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 1057
    .local v0, "filter":Landroid/content/IntentFilter;
    const-string v1, "android.intent.action.USER_ADDED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1058
    const-string v1, "android.intent.action.USER_REMOVED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1059
    const-string v1, "android.intent.action.USER_INFO_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1060
    const-string v1, "android.intent.action.MANAGED_PROFILE_ADDED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1061
    const-string v1, "android.intent.action.MANAGED_PROFILE_REMOVED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1062
    const-string v1, "android.hardware.usb.action.USB_DEVICE_ATTACHED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1063
    const-string v1, "android.hardware.usb.action.USB_DEVICE_DETACHED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1064
    iget-object v1, p0, Lcom/android/server/camera/CameraServiceProxy;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/android/server/camera/CameraServiceProxy;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 1066
    const-string/jumbo v1, "media.camera.proxy"

    iget-object v2, p0, Lcom/android/server/camera/CameraServiceProxy;->mCameraServiceProxy:Landroid/hardware/ICameraServiceProxy$Stub;

    invoke-virtual {p0, v1, v2}, Lcom/android/server/SystemService;->publishBinderService(Ljava/lang/String;Landroid/os/IBinder;)V

    .line 1067
    const-class v1, Lcom/android/server/camera/CameraServiceProxy;

    invoke-virtual {p0, v1, p0}, Lcom/android/server/SystemService;->publishLocalService(Ljava/lang/Class;Ljava/lang/Object;)V

    .line 1068
    return-void

    .line 1052
    .end local v0    # "filter":Landroid/content/IntentFilter;
    :cond_49
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "UserManagerService must start before CameraServiceProxy!"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public onUserStarting(Lcom/android/server/SystemService$TargetUser;)V
    .registers 4
    .param p1, "user"    # Lcom/android/server/SystemService$TargetUser;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1092
    iget-object v0, p0, Lcom/android/server/camera/CameraServiceProxy;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1093
    :try_start_3
    iget-object v1, p0, Lcom/android/server/camera/CameraServiceProxy;->mEnabledCameraUsers:Ljava/util/Set;

    if-nez v1, :cond_11

    .line 1096
    invoke-virtual {p1}, Lcom/android/server/SystemService$TargetUser;->getUserIdentifier()I

    move-result v1

    invoke-direct {p0, v1}, Lcom/android/server/camera/CameraServiceProxy;->switchUserLocked(I)V

    goto :goto_11

    .line 1098
    :catchall_f
    move-exception v1

    goto :goto_13

    :cond_11
    :goto_11
    monitor-exit v0

    .line 1099
    return-void

    .line 1098
    :goto_13
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_f

    throw v1
.end method

.method public onUserSwitching(Lcom/android/server/SystemService$TargetUser;Lcom/android/server/SystemService$TargetUser;)V
    .registers 5
    .param p1, "from"    # Lcom/android/server/SystemService$TargetUser;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "to"    # Lcom/android/server/SystemService$TargetUser;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1103
    iget-object v0, p0, Lcom/android/server/camera/CameraServiceProxy;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1104
    :try_start_3
    invoke-virtual {p2}, Lcom/android/server/SystemService$TargetUser;->getUserIdentifier()I

    move-result v1

    invoke-direct {p0, v1}, Lcom/android/server/camera/CameraServiceProxy;->switchUserLocked(I)V

    .line 1105
    monitor-exit v0

    .line 1106
    return-void

    .line 1105
    :catchall_c
    move-exception v1

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw v1
.end method
