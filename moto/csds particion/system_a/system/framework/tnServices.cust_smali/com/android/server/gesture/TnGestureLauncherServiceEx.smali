.class public final Lcom/android/server/gesture/TnGestureLauncherServiceEx;
.super Ljava/lang/Object;
.source "TnGestureLauncherServiceEx.java"

# interfaces
.implements Lcom/android/server/gesture/ITnGestureLauncherServiceEx;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/gesture/TnGestureLauncherServiceEx$ChopChopEventListener;,
        Lcom/android/server/gesture/TnGestureLauncherServiceEx$AlbumOrientationEventListener;,
        Lcom/android/server/gesture/TnGestureLauncherServiceEx$CameraTwistEventListener;
    }
.end annotation


# static fields
.field public static final CLOSE_TORCH_ACTION:Ljava/lang/String; = "CLOSE_TORCH_ACTION"

.field public static final DBG:Z = true

.field private static final DBG_CAMERA_LIFT:Z = true

.field public static final NOTIFICATION_CHANNEL_ID:Ljava/lang/String; = "100008"

.field public static final NOTIFICATION_CHANNEL_NAME:Ljava/lang/String; = "CHOP_NOTIFICATION_CHANNEL"

.field public static final TAG:Ljava/lang/String; = "TnGestureLauncherServiceEx"

.field public static final TORCH_ACTION:Ljava/lang/String; = "TORCH_ACTION"

.field public static final TORCH_TIMEOUT_MILLS:J = 0x493e0L

.field public static final WECHAT_SHAKE_COMPONENT:Landroid/content/ComponentName;

.field public static final cameraNonUse:I = 0x0

.field public static final cameraUse:I = 0x1


# instance fields
.field private alarmManager:Landroid/app/AlarmManager;

.field public cameraStatusMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private closePendingIntent:Landroid/app/PendingIntent;

.field closeReceiver:Landroid/content/BroadcastReceiver;

.field public isRegisterCallback:Z

.field public isRegisterNoticeReceiver:Z

.field private mAlbumOrientationEventListener:Lcom/android/server/gesture/TnGestureLauncherServiceEx$AlbumOrientationEventListener;

.field private mAvailabilityCallback:Landroid/hardware/camera2/CameraManager$AvailabilityCallback;

.field private mCameraGestureLastEventTime:J

.field private mCameraGestureOnTimeMs:J

.field private mCameraOn:Z

.field private mCameraTwistEventListener:Lcom/android/server/gesture/TnGestureLauncherServiceEx$CameraTwistEventListener;

.field private mCameraTwistEventSensor:Landroid/hardware/Sensor;

.field private mCameraTwistLastLaunchSource:I

.field private mCameraTwistRegistered:Z

.field private mChopChopEventListener:Lcom/android/server/gesture/TnGestureLauncherServiceEx$ChopChopEventListener;

.field private mChopChopEventSensor:Landroid/hardware/Sensor;

.field private mChopChopRegistered:Z

.field private mContext:Landroid/content/Context;

.field private final mFlashlightOffVibratorParas:[J

.field private final mFlashlightOnVibratorParas:[J

.field private mLastToggleTimeMs:J

.field private final mMetricsLogger:Lcom/android/internal/logging/MetricsLogger;

.field private mNotificationManager:Landroid/app/NotificationManager;

.field private mOrientation:I

.field private mOrientationEarlier:I

.field private mOrientationEarliest:I

.field private mPowerManager:Landroid/os/PowerManager;

.field private mSensorManager:Landroid/hardware/SensorManager;

.field private final mTnPolicy:Lcom/android/server/policy/ITnWindowManagerPolicyEx;

.field private mTorchOn:Z

.field private mUserId:I

.field private mUserManager:Landroid/os/UserManager;

.field mUserSwitchReceiver:Landroid/content/BroadcastReceiver;

.field private mWakeLock:Landroid/os/PowerManager$WakeLock;

.field private pendingIntent:Landroid/app/PendingIntent;

.field receiver:Landroid/content/BroadcastReceiver;

.field private torchCallback:Landroid/hardware/camera2/CameraManager$TorchCallback;


# direct methods
.method static bridge synthetic -$$Nest$fgetmCameraOn(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mCameraOn:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmCameraTwistEventListener(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Lcom/android/server/gesture/TnGestureLauncherServiceEx$CameraTwistEventListener;
    .registers 1

    iget-object p0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mCameraTwistEventListener:Lcom/android/server/gesture/TnGestureLauncherServiceEx$CameraTwistEventListener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCameraTwistEventSensor(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Landroid/hardware/Sensor;
    .registers 1

    iget-object p0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mCameraTwistEventSensor:Landroid/hardware/Sensor;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCameraTwistRegistered(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mCameraTwistRegistered:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmChopChopEventListener(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Lcom/android/server/gesture/TnGestureLauncherServiceEx$ChopChopEventListener;
    .registers 1

    iget-object p0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mChopChopEventListener:Lcom/android/server/gesture/TnGestureLauncherServiceEx$ChopChopEventListener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmChopChopEventSensor(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Landroid/hardware/Sensor;
    .registers 1

    iget-object p0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mChopChopEventSensor:Landroid/hardware/Sensor;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmChopChopRegistered(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mChopChopRegistered:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmContext(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmMetricsLogger(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Lcom/android/internal/logging/MetricsLogger;
    .registers 1

    iget-object p0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mMetricsLogger:Lcom/android/internal/logging/MetricsLogger;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmNotificationManager(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Landroid/app/NotificationManager;
    .registers 1

    iget-object p0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mNotificationManager:Landroid/app/NotificationManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmOrientation(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)I
    .registers 1

    iget p0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mOrientation:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmOrientationEarlier(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)I
    .registers 1

    iget p0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mOrientationEarlier:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmOrientationEarliest(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)I
    .registers 1

    iget p0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mOrientationEarliest:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmPowerManager(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Landroid/os/PowerManager;
    .registers 1

    iget-object p0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mPowerManager:Landroid/os/PowerManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmTnPolicy(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Lcom/android/server/policy/ITnWindowManagerPolicyEx;
    .registers 1

    iget-object p0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mTnPolicy:Lcom/android/server/policy/ITnWindowManagerPolicyEx;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmTorchOn(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mTorchOn:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmUserId(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)I
    .registers 1

    iget p0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mUserId:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmUserManager(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Landroid/os/UserManager;
    .registers 1

    iget-object p0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mUserManager:Landroid/os/UserManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmCameraOn(Lcom/android/server/gesture/TnGestureLauncherServiceEx;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mCameraOn:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmCameraTwistRegistered(Lcom/android/server/gesture/TnGestureLauncherServiceEx;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mCameraTwistRegistered:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmChopChopRegistered(Lcom/android/server/gesture/TnGestureLauncherServiceEx;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mChopChopRegistered:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmOrientation(Lcom/android/server/gesture/TnGestureLauncherServiceEx;I)V
    .registers 2

    iput p1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mOrientation:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmOrientationEarlier(Lcom/android/server/gesture/TnGestureLauncherServiceEx;I)V
    .registers 2

    iput p1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mOrientationEarlier:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmOrientationEarliest(Lcom/android/server/gesture/TnGestureLauncherServiceEx;I)V
    .registers 2

    iput p1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mOrientationEarliest:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmTorchOn(Lcom/android/server/gesture/TnGestureLauncherServiceEx;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mTorchOn:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmUserId(Lcom/android/server/gesture/TnGestureLauncherServiceEx;I)V
    .registers 2

    iput p1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mUserId:I

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetTopTask(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Landroid/app/ActivityManager$RunningTaskInfo;
    .registers 1

    invoke-direct {p0}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->getTopTask()Landroid/app/ActivityManager$RunningTaskInfo;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$misCameraRuningTop(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Z
    .registers 1

    invoke-direct {p0}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->isCameraRuningTop()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mrequestTriggerSensor(Lcom/android/server/gesture/TnGestureLauncherServiceEx;Landroid/hardware/TriggerEventListener;Landroid/hardware/Sensor;)Z
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->requestTriggerSensor(Landroid/hardware/TriggerEventListener;Landroid/hardware/Sensor;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 86
    new-instance v0, Landroid/content/ComponentName;

    const-string v1, "com.tencent.mm"

    const-string v2, "com.tencent.mm.plugin.shake.ui.ShakeReportUI"

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->WECHAT_SHAKE_COMPONENT:Landroid/content/ComponentName;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 6
    .param p1, "context"    # Landroid/content/Context;

    .line 124
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mTorchOn:Z

    .line 64
    iput-boolean v0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mCameraOn:Z

    .line 68
    iput v0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mOrientation:I

    .line 69
    iput v0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mOrientationEarlier:I

    .line 70
    iput v0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mOrientationEarliest:I

    .line 74
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mCameraGestureOnTimeMs:J

    .line 77
    iput-wide v1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mCameraGestureLastEventTime:J

    .line 89
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    iput-object v3, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->cameraStatusMap:Ljava/util/HashMap;

    .line 105
    iput-boolean v0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->isRegisterCallback:Z

    .line 107
    iput-boolean v0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->isRegisterNoticeReceiver:Z

    .line 109
    iput-wide v1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mLastToggleTimeMs:J

    .line 112
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mSensorManager:Landroid/hardware/SensorManager;

    .line 422
    const/4 v1, 0x4

    new-array v1, v1, [J

    fill-array-data v1, :array_ba

    iput-object v1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mFlashlightOnVibratorParas:[J

    .line 423
    const/4 v1, 0x2

    new-array v1, v1, [J

    fill-array-data v1, :array_ce

    iput-object v1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mFlashlightOffVibratorParas:[J

    .line 500
    new-instance v1, Lcom/android/server/gesture/TnGestureLauncherServiceEx$1;

    invoke-direct {v1, p0}, Lcom/android/server/gesture/TnGestureLauncherServiceEx$1;-><init>(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)V

    iput-object v1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->receiver:Landroid/content/BroadcastReceiver;

    .line 516
    new-instance v1, Lcom/android/server/gesture/TnGestureLauncherServiceEx$2;

    invoke-direct {v1, p0}, Lcom/android/server/gesture/TnGestureLauncherServiceEx$2;-><init>(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)V

    iput-object v1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->closeReceiver:Landroid/content/BroadcastReceiver;

    .line 531
    new-instance v1, Lcom/android/server/gesture/TnGestureLauncherServiceEx$3;

    invoke-direct {v1, p0}, Lcom/android/server/gesture/TnGestureLauncherServiceEx$3;-><init>(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)V

    iput-object v1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mUserSwitchReceiver:Landroid/content/BroadcastReceiver;

    .line 735
    new-instance v1, Lcom/android/server/gesture/TnGestureLauncherServiceEx$4;

    invoke-direct {v1, p0}, Lcom/android/server/gesture/TnGestureLauncherServiceEx$4;-><init>(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)V

    iput-object v1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->torchCallback:Landroid/hardware/camera2/CameraManager$TorchCallback;

    .line 754
    new-instance v1, Lcom/android/server/gesture/TnGestureLauncherServiceEx$5;

    invoke-direct {v1, p0}, Lcom/android/server/gesture/TnGestureLauncherServiceEx$5;-><init>(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)V

    iput-object v1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mAvailabilityCallback:Landroid/hardware/camera2/CameraManager$AvailabilityCallback;

    .line 125
    iput-object p1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mContext:Landroid/content/Context;

    .line 126
    const-string v1, "power"

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/PowerManager;

    iput-object v1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mPowerManager:Landroid/os/PowerManager;

    .line 127
    iget-object v1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mPowerManager:Landroid/os/PowerManager;

    const/4 v2, 0x1

    const-string v3, "GestureLauncherService"

    invoke-virtual {v1, v2, v3}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    .line 129
    new-instance v1, Lcom/android/server/gesture/TnGestureLauncherServiceEx$ChopChopEventListener;

    invoke-direct {v1, p0, v0}, Lcom/android/server/gesture/TnGestureLauncherServiceEx$ChopChopEventListener;-><init>(Lcom/android/server/gesture/TnGestureLauncherServiceEx;Lcom/android/server/gesture/TnGestureLauncherServiceEx$ChopChopEventListener-IA;)V

    iput-object v1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mChopChopEventListener:Lcom/android/server/gesture/TnGestureLauncherServiceEx$ChopChopEventListener;

    .line 130
    invoke-static {}, Landroid/app/ActivityManager;->getCurrentUser()I

    move-result v1

    iput v1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mUserId:I

    .line 131
    new-instance v1, Lcom/android/internal/logging/MetricsLogger;

    invoke-direct {v1}, Lcom/android/internal/logging/MetricsLogger;-><init>()V

    iput-object v1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mMetricsLogger:Lcom/android/internal/logging/MetricsLogger;

    .line 132
    iget-object v1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mContext:Landroid/content/Context;

    invoke-static {v1}, Landroid/os/UserManager;->get(Landroid/content/Context;)Landroid/os/UserManager;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mUserManager:Landroid/os/UserManager;

    .line 133
    new-instance v1, Lcom/android/server/gesture/TnGestureLauncherServiceEx$AlbumOrientationEventListener;

    iget-object v2, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mContext:Landroid/content/Context;

    const/4 v3, 0x3

    invoke-direct {v1, p0, v2, v3}, Lcom/android/server/gesture/TnGestureLauncherServiceEx$AlbumOrientationEventListener;-><init>(Lcom/android/server/gesture/TnGestureLauncherServiceEx;Landroid/content/Context;I)V

    iput-object v1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mAlbumOrientationEventListener:Lcom/android/server/gesture/TnGestureLauncherServiceEx$AlbumOrientationEventListener;

    .line 134
    new-instance v1, Lcom/android/server/gesture/TnGestureLauncherServiceEx$CameraTwistEventListener;

    invoke-direct {v1, p0, v0}, Lcom/android/server/gesture/TnGestureLauncherServiceEx$CameraTwistEventListener;-><init>(Lcom/android/server/gesture/TnGestureLauncherServiceEx;Lcom/android/server/gesture/TnGestureLauncherServiceEx$CameraTwistEventListener-IA;)V

    iput-object v1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mCameraTwistEventListener:Lcom/android/server/gesture/TnGestureLauncherServiceEx$CameraTwistEventListener;

    .line 135
    iget-object v1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mContext:Landroid/content/Context;

    .line 136
    const-string v2, "notification"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    iput-object v1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mNotificationManager:Landroid/app/NotificationManager;

    .line 138
    const-class v1, Lcom/android/server/policy/WindowManagerPolicy;

    invoke-static {v1}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/policy/WindowManagerPolicy;

    .line 139
    .local v1, "policy":Lcom/android/server/policy/WindowManagerPolicy;
    if-nez v1, :cond_b2

    goto :goto_b6

    :cond_b2
    invoke-interface {v1}, Lcom/android/server/policy/WindowManagerPolicy;->getTnServiceEx()Lcom/android/server/policy/ITnWindowManagerPolicyEx;

    move-result-object v0

    :goto_b6
    iput-object v0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mTnPolicy:Lcom/android/server/policy/ITnWindowManagerPolicyEx;

    .line 141
    return-void

    nop

    :array_ba
    .array-data 8
        0x0
        0xc8
        0x64
        0x190
    .end array-data

    :array_ce
    .array-data 8
        0x0
        0x12c
    .end array-data
.end method

.method private feedbackPlaybackRequired()Z
    .registers 5

    .line 402
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mLastToggleTimeMs:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x5dc

    cmp-long v0, v0, v2

    if-gtz v0, :cond_f

    .line 403
    const/4 v0, 0x1

    .local v0, "isRequired":Z
    goto :goto_10

    .line 405
    .end local v0    # "isRequired":Z
    :cond_f
    const/4 v0, 0x0

    .line 407
    .restart local v0    # "isRequired":Z
    :goto_10
    return v0
.end method

.method private getSensorManager()Landroid/hardware/SensorManager;
    .registers 3

    .line 773
    iget-object v0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mSensorManager:Landroid/hardware/SensorManager;

    if-nez v0, :cond_10

    .line 774
    iget-object v0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mContext:Landroid/content/Context;

    const-string v1, "sensor"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/SensorManager;

    iput-object v0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mSensorManager:Landroid/hardware/SensorManager;

    .line 777
    :cond_10
    iget-object v0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mSensorManager:Landroid/hardware/SensorManager;

    return-object v0
.end method

.method private getTopTask()Landroid/app/ActivityManager$RunningTaskInfo;
    .registers 4

    .line 541
    iget-object v0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mContext:Landroid/content/Context;

    const-string v1, "activity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 542
    .local v0, "activityManager":Landroid/app/ActivityManager;
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/ActivityManager;->getRunningTasks(I)Ljava/util/List;

    move-result-object v1

    .line 543
    .local v1, "tasks":Ljava/util/List;, "Ljava/util/List<Landroid/app/ActivityManager$RunningTaskInfo;>;"
    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/ActivityManager$RunningTaskInfo;

    return-object v2
.end method

.method private isCameraRuningTop()Z
    .registers 8

    .line 608
    const-string v0, "com.android.camera2"

    .line 609
    .local v0, "cameraPkg":Ljava/lang/String;
    iget-object v1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mContext:Landroid/content/Context;

    const-class v2, Landroid/app/ActivityManager;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/ActivityManager;

    .line 610
    .local v1, "am":Landroid/app/ActivityManager;
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/app/ActivityManager;->getRunningTasks(I)Ljava/util/List;

    move-result-object v3

    .line 611
    .local v3, "tasks":Ljava/util/List;, "Ljava/util/List<Landroid/app/ActivityManager$RunningTaskInfo;>;"
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v4

    const/4 v5, 0x0

    if-nez v4, :cond_2d

    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/ActivityManager$RunningTaskInfo;

    iget-object v4, v4, Landroid/app/ActivityManager$RunningTaskInfo;->topActivity:Landroid/content/ComponentName;

    invoke-virtual {v4}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v4

    const-string v6, "com.android.camera2"

    invoke-virtual {v6, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2d

    goto :goto_2e

    :cond_2d
    move v2, v5

    :goto_2e
    return v2
.end method

.method public static isChopChopEnabled(Landroid/content/res/Resources;)Z
    .registers 4
    .param p0, "resources"    # Landroid/content/res/Resources;

    .line 144
    const v0, 0x10e000b

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    .line 146
    .local v0, "configSet":Z
    :goto_d
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isChopChopEnabled:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "TnGestureLauncherServiceEx"

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 147
    return v0
.end method

.method private isFlashlightOnChopChopVibrationEnabled(I)Z
    .registers 6
    .param p1, "userId"    # I

    .line 161
    iget-object v0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mContext:Landroid/content/Context;

    invoke-virtual {p0, v0, p1}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->isChopChopSettingEnabled(Landroid/content/Context;I)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return v1

    .line 162
    :cond_a
    iget-object v0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v2, "flashlight_on_chop_chop_vibration_enabled"

    const/4 v3, 0x1

    invoke-static {v0, v2, v3, p1}, Landroid/provider/Settings$Secure;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    move-result v0

    .line 164
    .local v0, "enabled":I
    if-eqz v0, :cond_1a

    move v1, v3

    :cond_1a
    return v1
.end method

.method private isUserSetupComplete()Z
    .registers 5

    .line 615
    iget-object v0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v1, -0x2

    const-string v2, "user_setup_complete"

    const/4 v3, 0x0

    invoke-static {v0, v2, v3, v1}, Landroid/provider/Settings$Secure;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    move-result v0

    if-eqz v0, :cond_11

    const/4 v3, 0x1

    :cond_11
    return v3
.end method

.method private requestTriggerSensor(Landroid/hardware/TriggerEventListener;Landroid/hardware/Sensor;)Z
    .registers 6
    .param p1, "listener"    # Landroid/hardware/TriggerEventListener;
    .param p2, "sensor"    # Landroid/hardware/Sensor;

    .line 781
    invoke-direct {p0}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->getSensorManager()Landroid/hardware/SensorManager;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Landroid/hardware/SensorManager;->requestTriggerSensor(Landroid/hardware/TriggerEventListener;Landroid/hardware/Sensor;)Z

    move-result v0

    .line 783
    .local v0, "isRegistered":Z
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "requestTriggerSensor, sensor = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", isRegistered = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "TnGestureLauncherServiceEx"

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 785
    return v0
.end method

.method private turnTorch(Z)V
    .registers 16
    .param p1, "enable"    # Z

    .line 426
    const-string v0, "TnGestureLauncherServiceEx"

    iget-object v1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mContext:Landroid/content/Context;

    const-string v2, "camera"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/camera2/CameraManager;

    .line 428
    .local v1, "cameraManager":Landroid/hardware/camera2/CameraManager;
    :try_start_c
    invoke-virtual {v1}, Landroid/hardware/camera2/CameraManager;->getCameraIdList()[Ljava/lang/String;

    move-result-object v2

    .line 429
    .local v2, "cameraIds":[Ljava/lang/String;
    array-length v3, v2

    const/4 v4, 0x0

    move v5, v4

    :goto_13
    if-ge v5, v3, :cond_9c

    aget-object v6, v2, v5

    .line 430
    .local v6, "id":Ljava/lang/String;
    invoke-virtual {v1, v6}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object v7

    sget-object v8, Landroid/hardware/camera2/CameraCharacteristics;->FLASH_INFO_AVAILABLE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v7, v8}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Boolean;

    .line 431
    .local v7, "flashAvailable":Ljava/lang/Boolean;
    if-eqz v7, :cond_98

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    if-eqz v8, :cond_98

    .line 432
    invoke-virtual {v1, v6, p1}, Landroid/hardware/camera2/CameraManager;->setTorchMode(Ljava/lang/String;Z)V

    .line 433
    iget-object v8, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mContext:Landroid/content/Context;

    const-string v9, "alarm"

    invoke-virtual {v8, v9}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/app/AlarmManager;

    iput-object v8, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->alarmManager:Landroid/app/AlarmManager;

    .line 434
    new-instance v8, Landroid/content/Intent;

    invoke-direct {v8}, Landroid/content/Intent;-><init>()V

    .line 435
    .local v8, "intent":Landroid/content/Intent;
    const-string v9, "TORCH_ACTION"

    invoke-virtual {v8, v9}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 436
    iget-object v9, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mContext:Landroid/content/Context;

    const/high16 v10, 0x4000000

    invoke-static {v9, v4, v8, v10}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v9

    iput-object v9, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->pendingIntent:Landroid/app/PendingIntent;

    .line 437
    if-eqz p1, :cond_6d

    .line 439
    const-string v9, "enable Torch, scheduleTimeout"

    invoke-static {v0, v9}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 441
    iget-object v9, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->alarmManager:Landroid/app/AlarmManager;

    iget-object v10, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->pendingIntent:Landroid/app/PendingIntent;

    invoke-virtual {v9, v10}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    .line 442
    iget-object v9, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->alarmManager:Landroid/app/AlarmManager;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v10

    const-wide/32 v12, 0x493e0

    add-long/2addr v10, v12

    iget-object v12, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->pendingIntent:Landroid/app/PendingIntent;

    const/4 v13, 0x2

    invoke-virtual {v9, v13, v10, v11, v12}, Landroid/app/AlarmManager;->setExactAndAllowWhileIdle(IJLandroid/app/PendingIntent;)V

    goto :goto_74

    .line 444
    :cond_6d
    iget-object v9, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->alarmManager:Landroid/app/AlarmManager;

    iget-object v10, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->pendingIntent:Landroid/app/PendingIntent;

    invoke-virtual {v9, v10}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    .line 457
    :goto_74
    iput-boolean p1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mTorchOn:Z

    .line 458
    if-eqz p1, :cond_7c

    .line 459
    invoke-virtual {p0}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->sendTorchNotification()Z

    goto :goto_8b

    .line 461
    :cond_7c
    iget-object v9, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mNotificationManager:Landroid/app/NotificationManager;

    const-string v10, "CHOP_NOTIFICATION_CHANNEL"

    const-string v11, "100008"

    invoke-static {v11}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v11

    sget-object v12, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-virtual {v9, v10, v11, v12}, Landroid/app/NotificationManager;->cancelAsUser(Ljava/lang/String;ILandroid/os/UserHandle;)V

    .line 463
    :goto_8b
    if-eqz p1, :cond_93

    .line 464
    iget-object v9, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mFlashlightOnVibratorParas:[J

    invoke-direct {p0, v9}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->vibratePhone([J)V

    goto :goto_98

    .line 466
    :cond_93
    iget-object v9, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mFlashlightOffVibratorParas:[J

    invoke-direct {p0, v9}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->vibratePhone([J)V
    :try_end_98
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_98} :catch_9d

    .line 429
    .end local v6    # "id":Ljava/lang/String;
    .end local v7    # "flashAvailable":Ljava/lang/Boolean;
    .end local v8    # "intent":Landroid/content/Intent;
    :cond_98
    :goto_98
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_13

    .line 472
    .end local v2    # "cameraIds":[Ljava/lang/String;
    :cond_9c
    goto :goto_b4

    .line 470
    :catch_9d
    move-exception v2

    .line 471
    .local v2, "e":Ljava/lang/Exception;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Torch off Exception: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 473
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_b4
    return-void
.end method

.method private vibratePhone([J)V
    .registers 4
    .param p1, "paramArrayOfLong"    # [J

    .line 411
    invoke-static {}, Landroid/app/ActivityManager;->getCurrentUser()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->isFlashlightOnChopChopVibrationEnabled(I)Z

    move-result v0

    const-string v1, "TnGestureLauncherServiceEx"

    if-eqz v0, :cond_2c

    invoke-direct {p0}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->feedbackPlaybackRequired()Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 412
    const-string v0, "feedbackPlaybackRequired...YES..."

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 413
    iget-object v0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mContext:Landroid/content/Context;

    const-string v1, "vibrator"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Vibrator;

    .line 414
    .local v0, "vibrator":Landroid/os/Vibrator;
    if-eqz v0, :cond_2b

    .line 415
    const/4 v1, -0x1

    invoke-static {p1, v1}, Landroid/os/VibrationEffect;->createWaveform([JI)Landroid/os/VibrationEffect;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Vibrator;->vibrate(Landroid/os/VibrationEffect;)V

    .line 417
    .end local v0    # "vibrator":Landroid/os/Vibrator;
    :cond_2b
    goto :goto_31

    .line 418
    :cond_2c
    const-string v0, "feedbackPlayback is not Required."

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 420
    :goto_31
    return-void
.end method


# virtual methods
.method public handleAlbumOrientationEvent()V
    .registers 3

    .line 188
    iget-object v0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mAlbumOrientationEventListener:Lcom/android/server/gesture/TnGestureLauncherServiceEx$AlbumOrientationEventListener;

    if-eqz v0, :cond_24

    iget-object v0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mContext:Landroid/content/Context;

    iget v1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mUserId:I

    invoke-virtual {p0, v0, v1}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->isCameraDoubleTwistAutoEnabled(Landroid/content/Context;I)Z

    move-result v0

    if-eqz v0, :cond_24

    .line 189
    iget-object v0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mAlbumOrientationEventListener:Lcom/android/server/gesture/TnGestureLauncherServiceEx$AlbumOrientationEventListener;

    invoke-virtual {v0}, Lcom/android/server/gesture/TnGestureLauncherServiceEx$AlbumOrientationEventListener;->canDetectOrientation()Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 190
    iget-object v0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mAlbumOrientationEventListener:Lcom/android/server/gesture/TnGestureLauncherServiceEx$AlbumOrientationEventListener;

    invoke-virtual {v0}, Lcom/android/server/gesture/TnGestureLauncherServiceEx$AlbumOrientationEventListener;->enable()V

    goto :goto_29

    .line 192
    :cond_1c
    const-string v0, "TnGestureLauncherServiceEx"

    const-string v1, "Can\'t Detect Orientation"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_29

    .line 195
    :cond_24
    iget-object v0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mAlbumOrientationEventListener:Lcom/android/server/gesture/TnGestureLauncherServiceEx$AlbumOrientationEventListener;

    invoke-virtual {v0}, Lcom/android/server/gesture/TnGestureLauncherServiceEx$AlbumOrientationEventListener;->disable()V

    .line 197
    :goto_29
    return-void
.end method

.method handleCameraGesture(ZI)Z
    .registers 9
    .param p1, "useWakelock"    # Z
    .param p2, "source"    # I

    .line 369
    const-string v0, "GestureLauncher:handleCameraGesture"

    const-wide/16 v1, 0x40

    invoke-static {v1, v2, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 371
    :try_start_7
    invoke-direct {p0}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->isUserSetupComplete()Z

    move-result v0
    :try_end_b
    .catchall {:try_start_7 .. :try_end_b} :catchall_51

    .line 372
    .local v0, "userSetupComplete":Z
    const-string v3, "TnGestureLauncherServiceEx"

    if-nez v0, :cond_26

    .line 374
    :try_start_f
    const-string v4, "userSetupComplete = %s, ignoring camera gesture."

    .line 376
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    .line 374
    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_20
    .catchall {:try_start_f .. :try_end_20} :catchall_51

    .line 378
    nop

    .line 395
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 378
    const/4 v1, 0x0

    return v1

    .line 381
    :cond_26
    :try_start_26
    const-string v4, "userSetupComplete = %s, performing camera gesture."

    .line 383
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    .line 381
    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 386
    if-eqz p1, :cond_40

    .line 388
    iget-object v3, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    const-wide/16 v4, 0x1f4

    invoke-virtual {v3, v4, v5}, Landroid/os/PowerManager$WakeLock;->acquire(J)V

    .line 390
    :cond_40
    const-class v3, Lcom/android/server/statusbar/StatusBarManagerInternal;

    invoke-static {v3}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/statusbar/StatusBarManagerInternal;

    .line 392
    .local v3, "service":Lcom/android/server/statusbar/StatusBarManagerInternal;
    invoke-interface {v3, p2}, Lcom/android/server/statusbar/StatusBarManagerInternal;->onCameraLaunchGestureDetected(I)V
    :try_end_4b
    .catchall {:try_start_26 .. :try_end_4b} :catchall_51

    .line 393
    nop

    .line 395
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 393
    const/4 v1, 0x1

    return v1

    .line 395
    .end local v0    # "userSetupComplete":Z
    .end local v3    # "service":Lcom/android/server/statusbar/StatusBarManagerInternal;
    :catchall_51
    move-exception v0

    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 396
    throw v0
.end method

.method public handleTorchGesture(Z)Z
    .registers 10
    .param p1, "useWakelock"    # Z

    .line 337
    const-string v0, "GestureLauncher:handleTorchGesture"

    const-wide/16 v1, 0x40

    invoke-static {v1, v2, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 339
    :try_start_7
    iget-object v0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v3, "user_setup_complete"

    const/4 v4, -0x2

    const/4 v5, 0x0

    invoke-static {v0, v3, v5, v4}, Landroid/provider/Settings$Secure;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    move-result v0
    :try_end_15
    .catchall {:try_start_7 .. :try_end_15} :catchall_62

    const/4 v3, 0x1

    if-eqz v0, :cond_1a

    move v0, v3

    goto :goto_1b

    :cond_1a
    move v0, v5

    .line 341
    .local v0, "userSetupComplete":Z
    :goto_1b
    const-string v4, "TnGestureLauncherServiceEx"

    if-nez v0, :cond_35

    .line 343
    :try_start_1f
    const-string v3, "userSetupComplete = %s, ignoring chopchop gesture."

    .line 345
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    .line 343
    invoke-static {v3, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_30
    .catchall {:try_start_1f .. :try_end_30} :catchall_62

    .line 347
    nop

    .line 363
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 347
    return v5

    .line 350
    :cond_35
    :try_start_35
    const-string v6, "userSetupComplete = %s, performing chopchop gesture."

    .line 352
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    .line 350
    invoke-static {v6, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 355
    if-eqz p1, :cond_4f

    .line 357
    iget-object v4, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    const-wide/16 v6, 0x1f4

    invoke-virtual {v4, v6, v7}, Landroid/os/PowerManager$WakeLock;->acquire(J)V

    .line 359
    :cond_4f
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    iput-wide v6, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mLastToggleTimeMs:J

    .line 360
    iget-boolean v4, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mTorchOn:Z

    if-nez v4, :cond_5a

    move v5, v3

    :cond_5a
    invoke-direct {p0, v5}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->turnTorch(Z)V
    :try_end_5d
    .catchall {:try_start_35 .. :try_end_5d} :catchall_62

    .line 361
    nop

    .line 363
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 361
    return v3

    .line 363
    .end local v0    # "userSetupComplete":Z
    :catchall_62
    move-exception v0

    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 364
    throw v0
.end method

.method public isCameraDoubleTwistAutoEnabled(Landroid/content/Context;I)Z
    .registers 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "userId"    # I

    .line 182
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "camera_double_twist_open_enabled"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, p2}, Landroid/provider/Settings$Secure;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_f

    goto :goto_10

    :cond_f
    const/4 v2, 0x0

    :goto_10
    return v2
.end method

.method public isCameraDoubleTwistEnabled(Landroid/content/res/Resources;)Z
    .registers 5
    .param p1, "resources"    # Landroid/content/res/Resources;

    .line 169
    const v0, 0x10e003a

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    .line 171
    .local v0, "configSet":Z
    :goto_d
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isCameraDoubleTwistEnabled:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "TnGestureLauncherServiceEx"

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 172
    return v0
.end method

.method public isCameraDoubleTwistSettingEnabled(Landroid/content/Context;I)Z
    .registers 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "userId"    # I

    .line 176
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->isCameraDoubleTwistEnabled(Landroid/content/res/Resources;)Z

    move-result v0

    if-eqz v0, :cond_18

    .line 177
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "camera_double_twist_open_enabled"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, p2}, Landroid/provider/Settings$Secure;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    move-result v0

    if-eqz v0, :cond_18

    goto :goto_19

    :cond_18
    const/4 v2, 0x0

    .line 176
    :goto_19
    return v2
.end method

.method public isChopChopSettingEnabled(Landroid/content/Context;I)Z
    .registers 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "userId"    # I

    .line 151
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->isChopChopEnabled(Landroid/content/res/Resources;)Z

    move-result v0

    if-eqz v0, :cond_18

    .line 152
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "flashlight_on_chop_chop_gesture_enabled"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, p2}, Landroid/provider/Settings$Secure;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    move-result v0

    if-eqz v0, :cond_18

    goto :goto_19

    :cond_18
    const/4 v2, 0x0

    .line 151
    :goto_19
    return v2
.end method

.method public registerCameraCallback()V
    .registers 5

    .line 319
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "isRegisterCallback_before:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->isRegisterCallback:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TnGestureLauncherServiceEx"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 320
    iget-boolean v0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->isRegisterCallback:Z

    if-nez v0, :cond_3b

    .line 321
    const-string v0, "isRegisterCallback_now"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 322
    iget-object v0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mContext:Landroid/content/Context;

    const-string v2, "camera"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/camera2/CameraManager;

    .line 323
    .local v0, "cameraManager":Landroid/hardware/camera2/CameraManager;
    iget-object v2, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->torchCallback:Landroid/hardware/camera2/CameraManager$TorchCallback;

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/hardware/camera2/CameraManager;->registerTorchCallback(Landroid/hardware/camera2/CameraManager$TorchCallback;Landroid/os/Handler;)V

    .line 324
    iget-object v2, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mAvailabilityCallback:Landroid/hardware/camera2/CameraManager$AvailabilityCallback;

    invoke-virtual {v0, v2, v3}, Landroid/hardware/camera2/CameraManager;->registerAvailabilityCallback(Landroid/hardware/camera2/CameraManager$AvailabilityCallback;Landroid/os/Handler;)V

    .line 325
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->isRegisterCallback:Z

    .line 327
    .end local v0    # "cameraManager":Landroid/hardware/camera2/CameraManager;
    :cond_3b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isRegisterCallback_after:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v2, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->isRegisterCallback:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 328
    return-void
.end method

.method public registerCameraTwistTrigger(Landroid/content/res/Resources;)V
    .registers 7
    .param p1, "resources"    # Landroid/content/res/Resources;

    .line 260
    const-string v0, "registerCameraTwistTrigger."

    const-string v1, "TnGestureLauncherServiceEx"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 261
    iget-boolean v0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mCameraTwistRegistered:Z

    if-eqz v0, :cond_c

    .line 262
    return-void

    .line 264
    :cond_c
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mCameraGestureOnTimeMs:J

    .line 265
    iget-wide v2, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mCameraGestureOnTimeMs:J

    iput-wide v2, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mCameraGestureLastEventTime:J

    .line 266
    const v0, 0x10e003a

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    .line 268
    .local v0, "cameraTwistTriggerId":I
    const/4 v2, -0x1

    if-eq v0, v2, :cond_64

    .line 269
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mCameraTwistRegistered:Z

    .line 270
    const v2, 0x10401fe

    invoke-virtual {p1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 272
    .local v2, "sensorName":Ljava/lang/String;
    invoke-direct {p0}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->getSensorManager()Landroid/hardware/SensorManager;

    move-result-object v3

    const/4 v4, 0x1

    invoke-virtual {v3, v0, v4}, Landroid/hardware/SensorManager;->getDefaultSensor(IZ)Landroid/hardware/Sensor;

    move-result-object v3

    iput-object v3, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mCameraTwistEventSensor:Landroid/hardware/Sensor;

    .line 279
    iget-object v3, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mCameraTwistEventSensor:Landroid/hardware/Sensor;

    if-eqz v3, :cond_63

    .line 280
    iget-object v3, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mCameraTwistEventSensor:Landroid/hardware/Sensor;

    invoke-virtual {v3}, Landroid/hardware/Sensor;->getStringType()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_50

    .line 281
    iget-object v1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mCameraTwistEventListener:Lcom/android/server/gesture/TnGestureLauncherServiceEx$CameraTwistEventListener;

    iget-object v3, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mCameraTwistEventSensor:Landroid/hardware/Sensor;

    invoke-direct {p0, v1, v3}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->requestTriggerSensor(Landroid/hardware/TriggerEventListener;Landroid/hardware/Sensor;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mCameraTwistRegistered:Z

    goto :goto_63

    .line 284
    :cond_50
    iget-object v3, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mCameraTwistEventSensor:Landroid/hardware/Sensor;

    .line 286
    invoke-virtual {v3}, Landroid/hardware/Sensor;->getStringType()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v3

    .line 284
    const-string v4, "Wrong configuration. Sensor type and sensor string type don\'t match: %s in resources, %s in the sensor."

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 288
    .local v3, "message":Ljava/lang/String;
    invoke-static {v1, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 291
    .end local v2    # "sensorName":Ljava/lang/String;
    .end local v3    # "message":Ljava/lang/String;
    :cond_63
    :goto_63
    goto :goto_69

    .line 292
    :cond_64
    const-string v2, "Camera Twist sensor is not specified."

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 294
    :goto_69
    return-void
.end method

.method public registerChopChopTrigger(Landroid/content/res/Resources;)V
    .registers 11
    .param p1, "resources"    # Landroid/content/res/Resources;

    .line 201
    const-string v0, "registerChopChopTrigger."

    const-string v1, "TnGestureLauncherServiceEx"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 202
    iget-boolean v0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mChopChopRegistered:Z

    if-eqz v0, :cond_11

    .line 203
    const-string v0, "ChopChop sensor already Registered"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 204
    return-void

    .line 206
    :cond_11
    const v0, 0x10e000b

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    .line 208
    .local v0, "chopChopTriggerId":I
    const/4 v2, -0x1

    if-eq v0, v2, :cond_115

    .line 209
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mChopChopRegistered:Z

    .line 210
    const v2, 0x10401ea

    invoke-virtual {p1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 212
    .local v2, "sensorName":Ljava/lang/String;
    invoke-direct {p0}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->getSensorManager()Landroid/hardware/SensorManager;

    move-result-object v3

    const/4 v4, 0x1

    invoke-virtual {v3, v0, v4}, Landroid/hardware/SensorManager;->getDefaultSensor(IZ)Landroid/hardware/Sensor;

    move-result-object v3

    iput-object v3, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mChopChopEventSensor:Landroid/hardware/Sensor;

    .line 216
    iget-object v3, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mChopChopEventSensor:Landroid/hardware/Sensor;

    const-string v5, "mChopChopEventSensor:"

    if-eqz v3, :cond_76

    .line 217
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v6, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mChopChopEventSensor:Landroid/hardware/Sensor;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 218
    iget-object v3, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mChopChopEventSensor:Landroid/hardware/Sensor;

    invoke-virtual {v3}, Landroid/hardware/Sensor;->getStringType()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_63

    .line 219
    iget-object v3, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mChopChopEventListener:Lcom/android/server/gesture/TnGestureLauncherServiceEx$ChopChopEventListener;

    iget-object v6, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mChopChopEventSensor:Landroid/hardware/Sensor;

    invoke-direct {p0, v3, v6}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->requestTriggerSensor(Landroid/hardware/TriggerEventListener;Landroid/hardware/Sensor;)Z

    move-result v3

    iput-boolean v3, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mChopChopRegistered:Z

    goto :goto_76

    .line 222
    :cond_63
    iget-object v3, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mChopChopEventSensor:Landroid/hardware/Sensor;

    .line 224
    invoke-virtual {v3}, Landroid/hardware/Sensor;->getStringType()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v3

    .line 222
    const-string v6, "Wrong configuration. Sensor type and sensor string type don\'t match: %s in resources, %s in the sensor."

    invoke-static {v6, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 226
    .local v3, "message":Ljava/lang/String;
    invoke-static {v1, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 230
    .end local v3    # "message":Ljava/lang/String;
    :cond_76
    :goto_76
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v5, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mChopChopEventSensor:Landroid/hardware/Sensor;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 231
    new-instance v3, Landroid/content/IntentFilter;

    invoke-direct {v3}, Landroid/content/IntentFilter;-><init>()V

    .line 232
    .local v3, "intentFilter":Landroid/content/IntentFilter;
    const-string v5, "TORCH_ACTION"

    invoke-virtual {v3, v5}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 233
    iget-object v5, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mContext:Landroid/content/Context;

    iget-object v6, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->receiver:Landroid/content/BroadcastReceiver;

    const/4 v7, 0x4

    invoke-virtual {v5, v6, v3, v7}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 236
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "isRegisterNoticeReceiver_before: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-boolean v6, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->isRegisterNoticeReceiver:Z

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 237
    iget-boolean v5, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->isRegisterNoticeReceiver:Z

    if-nez v5, :cond_d2

    .line 238
    const-string v5, "isRegisterNoticeReceiver_now"

    invoke-static {v1, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 239
    new-instance v5, Landroid/content/IntentFilter;

    invoke-direct {v5}, Landroid/content/IntentFilter;-><init>()V

    .line 240
    .local v5, "closeIntentFilter":Landroid/content/IntentFilter;
    const-string v6, "CLOSE_TORCH_ACTION"

    invoke-virtual {v5, v6}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 241
    iget-object v6, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mContext:Landroid/content/Context;

    iget-object v8, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->closeReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v6, v8, v5, v7}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 242
    iput-boolean v4, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->isRegisterNoticeReceiver:Z

    .line 244
    .end local v5    # "closeIntentFilter":Landroid/content/IntentFilter;
    :cond_d2
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "isRegisterNoticeReceiver_after: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-boolean v5, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->isRegisterNoticeReceiver:Z

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 247
    new-instance v4, Landroid/content/IntentFilter;

    invoke-direct {v4}, Landroid/content/IntentFilter;-><init>()V

    .line 248
    .local v4, "userSwitchFilter":Landroid/content/IntentFilter;
    const-string v5, "android.intent.action.USER_SWITCHED"

    invoke-virtual {v4, v5}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 249
    iget-object v5, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mContext:Landroid/content/Context;

    iget-object v6, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mUserSwitchReceiver:Landroid/content/BroadcastReceiver;

    const/4 v7, 0x2

    invoke-virtual {v5, v6, v4, v7}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 252
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Chop-Chop sensor registered: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-boolean v6, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mChopChopRegistered:Z

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 253
    .end local v2    # "sensorName":Ljava/lang/String;
    .end local v3    # "intentFilter":Landroid/content/IntentFilter;
    .end local v4    # "userSwitchFilter":Landroid/content/IntentFilter;
    goto :goto_11a

    .line 254
    :cond_115
    const-string v2, "Chop-Chop sensor is not specified."

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 256
    :goto_11a
    return-void
.end method

.method public sendTorchNotification()Z
    .registers 12

    .line 476
    iget-object v0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mNotificationManager:Landroid/app/NotificationManager;

    const/4 v1, 0x0

    if-eqz v0, :cond_82

    .line 477
    new-instance v0, Landroid/content/Intent;

    const-string v2, "CLOSE_TORCH_ACTION"

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 478
    .local v0, "closeIntent":Landroid/content/Intent;
    iget-object v2, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mContext:Landroid/content/Context;

    const/high16 v3, 0x4000000

    invoke-static {v2, v1, v0, v3}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->closePendingIntent:Landroid/app/PendingIntent;

    .line 479
    const/4 v1, 0x0

    .line 480
    .local v1, "builder":Landroid/app/Notification$Builder;
    new-instance v2, Landroid/app/NotificationChannel;

    const/4 v3, 0x2

    const-string v4, "100008"

    const-string v5, "CHOP_NOTIFICATION_CHANNEL"

    invoke-direct {v2, v4, v5, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 482
    .local v2, "channel":Landroid/app/NotificationChannel;
    iget-object v3, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mNotificationManager:Landroid/app/NotificationManager;

    invoke-virtual {v3, v2}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 483
    iget-object v3, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v6, 0x10401d6

    invoke-virtual {v3, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 484
    .local v3, "notificationTitle":Ljava/lang/String;
    iget-object v6, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mContext:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v7, 0x10401d5

    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 485
    .local v6, "notificationText":Ljava/lang/String;
    new-instance v7, Landroid/app/Notification$Builder;

    iget-object v8, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mContext:Landroid/content/Context;

    invoke-direct {v7, v8, v4}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 486
    const v8, 0x1080580

    invoke-virtual {v7, v8}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v7

    .line 487
    const/4 v8, 0x1

    invoke-virtual {v7, v8}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    move-result-object v7

    iget-object v9, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mContext:Landroid/content/Context;

    .line 488
    const v10, 0x106001c

    invoke-virtual {v9, v10}, Landroid/content/Context;->getColor(I)I

    move-result v9

    invoke-virtual {v7, v9}, Landroid/app/Notification$Builder;->setColor(I)Landroid/app/Notification$Builder;

    move-result-object v7

    .line 489
    invoke-virtual {v7, v3}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v7

    .line 490
    invoke-virtual {v7, v6}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v7

    iget-object v9, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->closePendingIntent:Landroid/app/PendingIntent;

    .line 491
    invoke-virtual {v7, v9}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v7

    .line 492
    invoke-virtual {v7, v8}, Landroid/app/Notification$Builder;->setVisibility(I)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 493
    invoke-virtual {v1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v7

    .line 494
    .local v7, "notification":Landroid/app/Notification;
    iget-object v9, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mNotificationManager:Landroid/app/NotificationManager;

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    sget-object v10, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-virtual {v9, v5, v4, v7, v10}, Landroid/app/NotificationManager;->notifyAsUser(Ljava/lang/String;ILandroid/app/Notification;Landroid/os/UserHandle;)V

    .line 495
    return v8

    .line 497
    .end local v0    # "closeIntent":Landroid/content/Intent;
    .end local v1    # "builder":Landroid/app/Notification$Builder;
    .end local v2    # "channel":Landroid/app/NotificationChannel;
    .end local v3    # "notificationTitle":Ljava/lang/String;
    .end local v6    # "notificationText":Ljava/lang/String;
    .end local v7    # "notification":Landroid/app/Notification;
    :cond_82
    return v1
.end method

.method public unregisterCameraCallback()V
    .registers 3

    .line 331
    iget-object v0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mContext:Landroid/content/Context;

    const-string v1, "camera"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/camera2/CameraManager;

    .line 332
    .local v0, "cameraManager":Landroid/hardware/camera2/CameraManager;
    iget-object v1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->torchCallback:Landroid/hardware/camera2/CameraManager$TorchCallback;

    invoke-virtual {v0, v1}, Landroid/hardware/camera2/CameraManager;->unregisterTorchCallback(Landroid/hardware/camera2/CameraManager$TorchCallback;)V

    .line 333
    iget-object v1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mAvailabilityCallback:Landroid/hardware/camera2/CameraManager$AvailabilityCallback;

    invoke-virtual {v0, v1}, Landroid/hardware/camera2/CameraManager;->unregisterAvailabilityCallback(Landroid/hardware/camera2/CameraManager$AvailabilityCallback;)V

    .line 334
    return-void
.end method

.method public unregisterCameraTwistTrigger()V
    .registers 4

    .line 311
    iget-boolean v0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mCameraTwistRegistered:Z

    if-eqz v0, :cond_12

    .line 312
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mCameraTwistRegistered:Z

    .line 313
    invoke-direct {p0}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->getSensorManager()Landroid/hardware/SensorManager;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mCameraTwistEventListener:Lcom/android/server/gesture/TnGestureLauncherServiceEx$CameraTwistEventListener;

    iget-object v2, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mCameraTwistEventSensor:Landroid/hardware/Sensor;

    invoke-virtual {v0, v1, v2}, Landroid/hardware/SensorManager;->cancelTriggerSensor(Landroid/hardware/TriggerEventListener;Landroid/hardware/Sensor;)Z

    .line 315
    :cond_12
    return-void
.end method

.method public unregisterChopChopTrigger()V
    .registers 4

    .line 298
    iget-boolean v0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mChopChopRegistered:Z

    if-eqz v0, :cond_20

    .line 299
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mChopChopRegistered:Z

    .line 301
    invoke-direct {p0}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->getSensorManager()Landroid/hardware/SensorManager;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mChopChopEventListener:Lcom/android/server/gesture/TnGestureLauncherServiceEx$ChopChopEventListener;

    iget-object v2, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mChopChopEventSensor:Landroid/hardware/Sensor;

    invoke-virtual {v0, v1, v2}, Landroid/hardware/SensorManager;->cancelTriggerSensor(Landroid/hardware/TriggerEventListener;Landroid/hardware/Sensor;)Z

    .line 302
    iget-object v0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->receiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 304
    iget-object v0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->mUserSwitchReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 307
    :cond_20
    return-void
.end method
