.class public Lcom/android/server/vibrator/VibratorManagerService;
.super Landroid/os/IVibratorManagerService$Stub;
.source "VibratorManagerService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/vibrator/VibratorManagerService$VibrationThreadCallbacks;,
        Lcom/android/server/vibrator/VibratorManagerService$Injector;,
        Lcom/android/server/vibrator/VibratorManagerService$VibrationCompleteListener;,
        Lcom/android/server/vibrator/VibratorManagerService$NativeWrapper;,
        Lcom/android/server/vibrator/VibratorManagerService$OnSyncedVibrationCompleteListener;,
        Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerRecords;,
        Lcom/android/server/vibrator/VibratorManagerService$ExternalVibratorService;,
        Lcom/android/server/vibrator/VibratorManagerService$AlwaysOnVibration;,
        Lcom/android/server/vibrator/VibratorManagerService$ExternalVibrationHolder;,
        Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand;,
        Lcom/android/server/vibrator/VibratorManagerService$VibrationRecord;,
        Lcom/android/server/vibrator/VibratorManagerService$VibrationRecords;,
        Lcom/android/server/vibrator/VibratorManagerService$Lifecycle;
    }
.end annotation


# static fields
.field private static final ATTRIBUTES_ALL_BYPASS_FLAGS:I = 0x13

.field private static final BATTERY_STATS_REPEATING_VIBRATION_DURATION:J = 0x1388L

.field private static final DEBUG:Z = false

.field private static final DEFAULT_ATTRIBUTES:Landroid/os/VibrationAttributes;

.field private static final EXTERNAL_VIBRATOR_SERVICE:Ljava/lang/String; = "external_vibrator_service"

.field public static final FACE_URI:Ljava/lang/String; = "content://com.ape.faceunlock.Face/face"

.field public static final METHOD_HAS_FEATURE:Ljava/lang/String; = "hasFeature"

.field private static final TAG:Ljava/lang/String; = "VibratorManagerService"

.field private static final VIBRATION_CANCEL_WAIT_MILLIS:J = 0x1388L

.field private static final VIBRATOR_CONTROL_SERVICE:Ljava/lang/String; = "android.frameworks.vibrator.IVibratorControlService/default"


# instance fields
.field private final IS_FACTORY_MODE:Z

.field private final mAlwaysOnEffects:Landroid/util/SparseArray;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/android/server/vibrator/VibratorManagerService$AlwaysOnVibration;",
            ">;"
        }
    .end annotation
.end field

.field private final mAppOps:Landroid/app/AppOpsManager;

.field private final mBatteryStatsService:Lcom/android/internal/app/IBatteryStats;

.field private final mCameraAvailabilityCallback:Landroid/hardware/camera2/CameraManager$AvailabilityCallback;

.field private mCameraIsAvailable:Z

.field private final mCapabilities:J

.field private mCombinedVibratorInfo:Landroid/os/VibratorInfo;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation
.end field

.field private final mContext:Landroid/content/Context;

.field private mCurrentExternalVibration:Lcom/android/server/vibrator/VibratorManagerService$ExternalVibrationHolder;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation
.end field

.field private mCurrentVibration:Lcom/android/server/vibrator/VibrationStepConductor;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation
.end field

.field private final mDeviceAdapter:Lcom/android/server/vibrator/DeviceAdapter;

.field private final mFrameworkStatsLogger:Lcom/android/server/vibrator/VibratorFrameworkStatsLogger;

.field private final mHandler:Landroid/os/Handler;

.field private mHapticFeedbackVibrationProvider:Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation
.end field

.field private final mInjector:Lcom/android/server/vibrator/VibratorManagerService$Injector;

.field private final mInputDeviceDelegate:Lcom/android/server/vibrator/InputDeviceDelegate;

.field private mIntentReceiver:Landroid/content/BroadcastReceiver;

.field private final mLock:Ljava/lang/Object;

.field private final mNativeWrapper:Lcom/android/server/vibrator/VibratorManagerService$NativeWrapper;

.field private mNextVibration:Lcom/android/server/vibrator/VibrationStepConductor;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation
.end field

.field private mServiceReady:Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation
.end field

.field private final mVibrationScaler:Lcom/android/server/vibrator/VibrationScaler;

.field private final mVibrationSettings:Lcom/android/server/vibrator/VibrationSettings;

.field private final mVibrationThread:Lcom/android/server/vibrator/VibrationThread;

.field private final mVibrationThreadCallbacks:Lcom/android/server/vibrator/VibratorManagerService$VibrationThreadCallbacks;

.field private final mVibratorControlService:Lcom/android/server/vibrator/VibratorControlService;

.field private final mVibratorIds:[I

.field private final mVibratorManagerRecords:Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerRecords;

.field private final mVibrators:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/android/server/vibrator/VibratorController;",
            ">;"
        }
    .end annotation
.end field

.field private final mWakeLock:Landroid/os/PowerManager$WakeLock;


# direct methods
.method public static synthetic $r8$lambda$9C5qR-p6NGG3nM1ySJAO3subppM(ILcom/android/server/vibrator/VibratorController;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/vibrator/VibratorManagerService;->lambda$setAlwaysOnEffect$0(ILcom/android/server/vibrator/VibratorController;)V

    return-void
.end method

.method public static synthetic $r8$lambda$IbEZwdPjrIHalsi8sZD0iZ5ufUM(Landroid/os/VibrationEffect;Lcom/android/server/vibrator/VibratorController;)Landroid/os/VibrationEffect;
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/vibrator/VibratorManagerService;->lambda$fixupAlwaysOnEffectsLocked$3(Landroid/os/VibrationEffect;Lcom/android/server/vibrator/VibratorController;)Landroid/os/VibrationEffect;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$N8KybbFJeZgdBRU_ISolId0Nsn8(Landroid/os/vibrator/VibrationEffectSegment;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/vibrator/VibratorManagerService;->lambda$cancelVibrate$2(Landroid/os/vibrator/VibrationEffectSegment;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$ns_VLV73djLjVvqNqhta3Qlq_ak(Landroid/os/vibrator/VibrationEffectSegment;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/vibrator/VibratorManagerService;->lambda$vibrateWithPermissionCheck$1(Landroid/os/vibrator/VibrationEffectSegment;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmBatteryStatsService(Lcom/android/server/vibrator/VibratorManagerService;)Lcom/android/internal/app/IBatteryStats;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mBatteryStatsService:Lcom/android/internal/app/IBatteryStats;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCapabilities(Lcom/android/server/vibrator/VibratorManagerService;)J
    .registers 3

    .line 0
    iget-wide v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mCapabilities:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetmCurrentExternalVibration(Lcom/android/server/vibrator/VibratorManagerService;)Lcom/android/server/vibrator/VibratorManagerService$ExternalVibrationHolder;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mCurrentExternalVibration:Lcom/android/server/vibrator/VibratorManagerService$ExternalVibrationHolder;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCurrentVibration(Lcom/android/server/vibrator/VibratorManagerService;)Lcom/android/server/vibrator/VibrationStepConductor;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mCurrentVibration:Lcom/android/server/vibrator/VibrationStepConductor;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmFrameworkStatsLogger(Lcom/android/server/vibrator/VibratorManagerService;)Lcom/android/server/vibrator/VibratorFrameworkStatsLogger;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mFrameworkStatsLogger:Lcom/android/server/vibrator/VibratorFrameworkStatsLogger;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLock(Lcom/android/server/vibrator/VibratorManagerService;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmNativeWrapper(Lcom/android/server/vibrator/VibratorManagerService;)Lcom/android/server/vibrator/VibratorManagerService$NativeWrapper;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mNativeWrapper:Lcom/android/server/vibrator/VibratorManagerService$NativeWrapper;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmNextVibration(Lcom/android/server/vibrator/VibratorManagerService;)Lcom/android/server/vibrator/VibrationStepConductor;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mNextVibration:Lcom/android/server/vibrator/VibrationStepConductor;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmVibrationScaler(Lcom/android/server/vibrator/VibratorManagerService;)Lcom/android/server/vibrator/VibrationScaler;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrationScaler:Lcom/android/server/vibrator/VibrationScaler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmVibrationSettings(Lcom/android/server/vibrator/VibratorManagerService;)Lcom/android/server/vibrator/VibrationSettings;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrationSettings:Lcom/android/server/vibrator/VibrationSettings;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmVibrationThread(Lcom/android/server/vibrator/VibratorManagerService;)Lcom/android/server/vibrator/VibrationThread;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrationThread:Lcom/android/server/vibrator/VibrationThread;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmVibratorIds(Lcom/android/server/vibrator/VibratorManagerService;)[I
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibratorIds:[I

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmVibrators(Lcom/android/server/vibrator/VibratorManagerService;)Landroid/util/SparseArray;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrators:Landroid/util/SparseArray;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmCameraIsAvailable(Lcom/android/server/vibrator/VibratorManagerService;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/vibrator/VibratorManagerService;->mCameraIsAvailable:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmCurrentExternalVibration(Lcom/android/server/vibrator/VibratorManagerService;Lcom/android/server/vibrator/VibratorManagerService$ExternalVibrationHolder;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/vibrator/VibratorManagerService;->mCurrentExternalVibration:Lcom/android/server/vibrator/VibratorManagerService$ExternalVibrationHolder;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmCurrentVibration(Lcom/android/server/vibrator/VibratorManagerService;Lcom/android/server/vibrator/VibrationStepConductor;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/vibrator/VibratorManagerService;->mCurrentVibration:Lcom/android/server/vibrator/VibrationStepConductor;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmNextVibration(Lcom/android/server/vibrator/VibratorManagerService;Lcom/android/server/vibrator/VibrationStepConductor;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/vibrator/VibratorManagerService;->mNextVibration:Lcom/android/server/vibrator/VibrationStepConductor;

    return-void
.end method

.method static bridge synthetic -$$Nest$mclearNextVibrationLocked(Lcom/android/server/vibrator/VibratorManagerService;Lcom/android/server/vibrator/Vibration$EndInfo;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/vibrator/VibratorManagerService;->clearNextVibrationLocked(Lcom/android/server/vibrator/Vibration$EndInfo;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mendExternalVibrateLocked(Lcom/android/server/vibrator/VibratorManagerService;Lcom/android/server/vibrator/Vibration$EndInfo;Z)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/vibrator/VibratorManagerService;->endExternalVibrateLocked(Lcom/android/server/vibrator/Vibration$EndInfo;Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mendVibrationAndWriteStatsLocked(Lcom/android/server/vibrator/VibratorManagerService;Lcom/android/server/vibrator/VibratorManagerService$ExternalVibrationHolder;Lcom/android/server/vibrator/Vibration$EndInfo;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/vibrator/VibratorManagerService;->endVibrationAndWriteStatsLocked(Lcom/android/server/vibrator/VibratorManagerService$ExternalVibrationHolder;Lcom/android/server/vibrator/Vibration$EndInfo;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mendVibrationLocked(Lcom/android/server/vibrator/VibratorManagerService;Lcom/android/server/vibrator/HalVibration;Lcom/android/server/vibrator/Vibration$EndInfo;Z)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/vibrator/VibratorManagerService;->endVibrationLocked(Lcom/android/server/vibrator/HalVibration;Lcom/android/server/vibrator/Vibration$EndInfo;Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mfixupVibrationAttributes(Lcom/android/server/vibrator/VibratorManagerService;Landroid/os/VibrationAttributes;Landroid/os/CombinedVibration;)Landroid/os/VibrationAttributes;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/vibrator/VibratorManagerService;->fixupVibrationAttributes(Landroid/os/VibrationAttributes;Landroid/os/CombinedVibration;)Landroid/os/VibrationAttributes;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetCombinedVibratorInfo(Lcom/android/server/vibrator/VibratorManagerService;)Landroid/os/VibratorInfo;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/vibrator/VibratorManagerService;->getCombinedVibratorInfo()Landroid/os/VibratorInfo;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$monSyncedVibrationComplete(Lcom/android/server/vibrator/VibratorManagerService;J)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/vibrator/VibratorManagerService;->onSyncedVibrationComplete(J)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monVibrationComplete(Lcom/android/server/vibrator/VibratorManagerService;IJ)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/vibrator/VibratorManagerService;->onVibrationComplete(IJ)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mreportFinishedVibrationLocked(Lcom/android/server/vibrator/VibratorManagerService;Lcom/android/server/vibrator/Vibration$EndInfo;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/vibrator/VibratorManagerService;->reportFinishedVibrationLocked(Lcom/android/server/vibrator/Vibration$EndInfo;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetExternalControl(Lcom/android/server/vibrator/VibratorManagerService;ZLcom/android/server/vibrator/VibrationStats;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/vibrator/VibratorManagerService;->setExternalControl(ZLcom/android/server/vibrator/VibrationStats;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshouldCancelOnScreenOffLocked(Lcom/android/server/vibrator/VibratorManagerService;Lcom/android/server/vibrator/VibrationStepConductor;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/vibrator/VibratorManagerService;->shouldCancelOnScreenOffLocked(Lcom/android/server/vibrator/VibrationStepConductor;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mshouldIgnoreVibrationForOngoingLocked(Lcom/android/server/vibrator/VibratorManagerService;Lcom/android/server/vibrator/Vibration;)Lcom/android/server/vibrator/Vibration$EndInfo;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/vibrator/VibratorManagerService;->shouldIgnoreVibrationForOngoingLocked(Lcom/android/server/vibrator/Vibration;)Lcom/android/server/vibrator/Vibration$EndInfo;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mshouldIgnoreVibrationLocked(Lcom/android/server/vibrator/VibratorManagerService;Lcom/android/server/vibrator/Vibration$CallerInfo;)Lcom/android/server/vibrator/Vibration$EndInfo;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/vibrator/VibratorManagerService;->shouldIgnoreVibrationLocked(Lcom/android/server/vibrator/Vibration$CallerInfo;)Lcom/android/server/vibrator/Vibration$EndInfo;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mstartVibrationOnThreadLocked(Lcom/android/server/vibrator/VibratorManagerService;Lcom/android/server/vibrator/VibrationStepConductor;)Lcom/android/server/vibrator/Vibration$EndInfo;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/vibrator/VibratorManagerService;->startVibrationOnThreadLocked(Lcom/android/server/vibrator/VibrationStepConductor;)Lcom/android/server/vibrator/Vibration$EndInfo;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 105
    new-instance v0, Landroid/os/VibrationAttributes$Builder;

    invoke-direct {v0}, Landroid/os/VibrationAttributes$Builder;-><init>()V

    .line 106
    invoke-virtual {v0}, Landroid/os/VibrationAttributes$Builder;->build()Landroid/os/VibrationAttributes;

    move-result-object v0

    sput-object v0, Lcom/android/server/vibrator/VibratorManagerService;->DEFAULT_ATTRIBUTES:Landroid/os/VibrationAttributes;

    .line 105
    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/android/server/vibrator/VibratorManagerService$Injector;)V
    .registers 14
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "injector"    # Lcom/android/server/vibrator/VibratorManagerService$Injector;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 219
    invoke-direct {p0}, Landroid/os/IVibratorManagerService$Stub;-><init>()V

    .line 143
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mLock:Ljava/lang/Object;

    .line 157
    new-instance v0, Lcom/android/server/vibrator/VibratorManagerService$VibrationThreadCallbacks;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/vibrator/VibratorManagerService$VibrationThreadCallbacks;-><init>(Lcom/android/server/vibrator/VibratorManagerService;Lcom/android/server/vibrator/VibratorManagerService$VibrationThreadCallbacks-IA;)V

    iput-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrationThreadCallbacks:Lcom/android/server/vibrator/VibratorManagerService$VibrationThreadCallbacks;

    .line 159
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mAlwaysOnEffects:Landroid/util/SparseArray;

    .line 162
    const-string v0, "ro.odm.factory_mode"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->IS_FACTORY_MODE:Z

    .line 183
    new-instance v0, Lcom/android/server/vibrator/VibratorManagerService$1;

    invoke-direct {v0, p0}, Lcom/android/server/vibrator/VibratorManagerService$1;-><init>(Lcom/android/server/vibrator/VibratorManagerService;)V

    iput-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    .line 308
    new-instance v0, Lcom/android/server/vibrator/VibratorManagerService$2;

    invoke-direct {v0, p0}, Lcom/android/server/vibrator/VibratorManagerService$2;-><init>(Lcom/android/server/vibrator/VibratorManagerService;)V

    iput-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mCameraAvailabilityCallback:Landroid/hardware/camera2/CameraManager$AvailabilityCallback;

    .line 220
    iput-object p1, p0, Lcom/android/server/vibrator/VibratorManagerService;->mContext:Landroid/content/Context;

    .line 221
    iput-object p2, p0, Lcom/android/server/vibrator/VibratorManagerService;->mInjector:Lcom/android/server/vibrator/VibratorManagerService$Injector;

    .line 222
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/android/server/vibrator/VibratorManagerService$Injector;->createHandler(Landroid/os/Looper;)Landroid/os/Handler;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mHandler:Landroid/os/Handler;

    .line 223
    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mHandler:Landroid/os/Handler;

    invoke-virtual {p2, v0}, Lcom/android/server/vibrator/VibratorManagerService$Injector;->getFrameworkStatsLogger(Landroid/os/Handler;)Lcom/android/server/vibrator/VibratorFrameworkStatsLogger;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mFrameworkStatsLogger:Lcom/android/server/vibrator/VibratorFrameworkStatsLogger;

    .line 226
    iget-boolean v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->IS_FACTORY_MODE:Z

    if-nez v0, :cond_4d

    .line 227
    invoke-direct {p0}, Lcom/android/server/vibrator/VibratorManagerService;->initCameraListener()V

    .line 231
    :cond_4d
    new-instance v0, Lcom/android/server/vibrator/VibrationSettings;

    iget-object v2, p0, Lcom/android/server/vibrator/VibratorManagerService;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/android/server/vibrator/VibratorManagerService;->mHandler:Landroid/os/Handler;

    invoke-direct {v0, v2, v3}, Lcom/android/server/vibrator/VibrationSettings;-><init>(Landroid/content/Context;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrationSettings:Lcom/android/server/vibrator/VibrationSettings;

    .line 232
    new-instance v0, Lcom/android/server/vibrator/VibrationScaler;

    iget-object v2, p0, Lcom/android/server/vibrator/VibratorManagerService;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrationSettings:Lcom/android/server/vibrator/VibrationSettings;

    invoke-direct {v0, v2, v3}, Lcom/android/server/vibrator/VibrationScaler;-><init>(Landroid/content/Context;Lcom/android/server/vibrator/VibrationSettings;)V

    iput-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrationScaler:Lcom/android/server/vibrator/VibrationScaler;

    .line 233
    new-instance v0, Lcom/android/server/vibrator/VibratorControlService;

    iget-object v5, p0, Lcom/android/server/vibrator/VibratorManagerService;->mContext:Landroid/content/Context;

    .line 234
    invoke-virtual {p2}, Lcom/android/server/vibrator/VibratorManagerService$Injector;->createVibratorControllerHolder()Lcom/android/server/vibrator/VibratorControllerHolder;

    move-result-object v6

    iget-object v7, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrationScaler:Lcom/android/server/vibrator/VibrationScaler;

    iget-object v8, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrationSettings:Lcom/android/server/vibrator/VibrationSettings;

    iget-object v9, p0, Lcom/android/server/vibrator/VibratorManagerService;->mFrameworkStatsLogger:Lcom/android/server/vibrator/VibratorFrameworkStatsLogger;

    iget-object v10, p0, Lcom/android/server/vibrator/VibratorManagerService;->mLock:Ljava/lang/Object;

    move-object v4, v0

    invoke-direct/range {v4 .. v10}, Lcom/android/server/vibrator/VibratorControlService;-><init>(Landroid/content/Context;Lcom/android/server/vibrator/VibratorControllerHolder;Lcom/android/server/vibrator/VibrationScaler;Lcom/android/server/vibrator/VibrationSettings;Lcom/android/server/vibrator/VibratorFrameworkStatsLogger;Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibratorControlService:Lcom/android/server/vibrator/VibratorControlService;

    .line 236
    new-instance v0, Lcom/android/server/vibrator/InputDeviceDelegate;

    iget-object v2, p0, Lcom/android/server/vibrator/VibratorManagerService;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/android/server/vibrator/VibratorManagerService;->mHandler:Landroid/os/Handler;

    invoke-direct {v0, v2, v3}, Lcom/android/server/vibrator/InputDeviceDelegate;-><init>(Landroid/content/Context;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mInputDeviceDelegate:Lcom/android/server/vibrator/InputDeviceDelegate;

    .line 238
    new-instance v0, Lcom/android/server/vibrator/VibratorManagerService$VibrationCompleteListener;

    invoke-direct {v0, p0}, Lcom/android/server/vibrator/VibratorManagerService$VibrationCompleteListener;-><init>(Lcom/android/server/vibrator/VibratorManagerService;)V

    .line 239
    .local v0, "listener":Lcom/android/server/vibrator/VibratorManagerService$VibrationCompleteListener;
    invoke-virtual {p2}, Lcom/android/server/vibrator/VibratorManagerService$Injector;->getNativeWrapper()Lcom/android/server/vibrator/VibratorManagerService$NativeWrapper;

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/vibrator/VibratorManagerService;->mNativeWrapper:Lcom/android/server/vibrator/VibratorManagerService$NativeWrapper;

    .line 240
    iget-object v2, p0, Lcom/android/server/vibrator/VibratorManagerService;->mNativeWrapper:Lcom/android/server/vibrator/VibratorManagerService$NativeWrapper;

    invoke-virtual {v2, v0}, Lcom/android/server/vibrator/VibratorManagerService$NativeWrapper;->init(Lcom/android/server/vibrator/VibratorManagerService$OnSyncedVibrationCompleteListener;)V

    .line 242
    iget-object v2, p0, Lcom/android/server/vibrator/VibratorManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x10e00f8

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    .line 244
    .local v2, "recentDumpSizeLimit":I
    iget-object v3, p0, Lcom/android/server/vibrator/VibratorManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x10e00f5

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v3

    .line 246
    .local v3, "dumpSizeLimit":I
    iget-object v4, p0, Lcom/android/server/vibrator/VibratorManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x10e00f4

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v4

    .line 249
    .local v4, "dumpAggregationTimeLimit":I
    new-instance v5, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerRecords;

    invoke-direct {v5, v2, v3, v4}, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerRecords;-><init>(III)V

    iput-object v5, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibratorManagerRecords:Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerRecords;

    .line 252
    invoke-virtual {p2}, Lcom/android/server/vibrator/VibratorManagerService$Injector;->getBatteryStatsService()Lcom/android/internal/app/IBatteryStats;

    move-result-object v5

    iput-object v5, p0, Lcom/android/server/vibrator/VibratorManagerService;->mBatteryStatsService:Lcom/android/internal/app/IBatteryStats;

    .line 254
    iget-object v5, p0, Lcom/android/server/vibrator/VibratorManagerService;->mContext:Landroid/content/Context;

    const-class v6, Landroid/app/AppOpsManager;

    invoke-virtual {v5, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/app/AppOpsManager;

    iput-object v5, p0, Lcom/android/server/vibrator/VibratorManagerService;->mAppOps:Landroid/app/AppOpsManager;

    .line 256
    const-class v5, Landroid/os/PowerManager;

    invoke-virtual {p1, v5}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/os/PowerManager;

    .line 257
    .local v5, "pm":Landroid/os/PowerManager;
    const-string v6, "*vibrator*"

    const/4 v7, 0x1

    invoke-virtual {v5, v7, v6}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v6

    iput-object v6, p0, Lcom/android/server/vibrator/VibratorManagerService;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    .line 258
    iget-object v6, p0, Lcom/android/server/vibrator/VibratorManagerService;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v6, v7}, Landroid/os/PowerManager$WakeLock;->setReferenceCounted(Z)V

    .line 259
    new-instance v6, Lcom/android/server/vibrator/VibrationThread;

    iget-object v7, p0, Lcom/android/server/vibrator/VibratorManagerService;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    iget-object v8, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrationThreadCallbacks:Lcom/android/server/vibrator/VibratorManagerService$VibrationThreadCallbacks;

    invoke-direct {v6, v7, v8}, Lcom/android/server/vibrator/VibrationThread;-><init>(Landroid/os/PowerManager$WakeLock;Lcom/android/server/vibrator/VibrationThread$VibratorManagerHooks;)V

    iput-object v6, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrationThread:Lcom/android/server/vibrator/VibrationThread;

    .line 260
    iget-object v6, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrationThread:Lcom/android/server/vibrator/VibrationThread;

    invoke-virtual {v6}, Ljava/lang/Thread;->start()V

    .line 265
    iget-object v6, p0, Lcom/android/server/vibrator/VibratorManagerService;->mNativeWrapper:Lcom/android/server/vibrator/VibratorManagerService$NativeWrapper;

    invoke-virtual {v6}, Lcom/android/server/vibrator/VibratorManagerService$NativeWrapper;->getCapabilities()J

    move-result-wide v6

    iput-wide v6, p0, Lcom/android/server/vibrator/VibratorManagerService;->mCapabilities:J

    .line 266
    iget-object v6, p0, Lcom/android/server/vibrator/VibratorManagerService;->mNativeWrapper:Lcom/android/server/vibrator/VibratorManagerService$NativeWrapper;

    invoke-virtual {v6}, Lcom/android/server/vibrator/VibratorManagerService$NativeWrapper;->getVibratorIds()[I

    move-result-object v6

    .line 267
    .local v6, "vibratorIds":[I
    if-nez v6, :cond_116

    .line 268
    new-array v7, v1, [I

    iput-object v7, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibratorIds:[I

    .line 269
    new-instance v7, Landroid/util/SparseArray;

    invoke-direct {v7, v1}, Landroid/util/SparseArray;-><init>(I)V

    iput-object v7, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrators:Landroid/util/SparseArray;

    goto :goto_134

    .line 272
    :cond_116
    iput-object v6, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibratorIds:[I

    .line 273
    new-instance v7, Landroid/util/SparseArray;

    iget-object v8, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibratorIds:[I

    array-length v8, v8

    invoke-direct {v7, v8}, Landroid/util/SparseArray;-><init>(I)V

    iput-object v7, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrators:Landroid/util/SparseArray;

    .line 274
    array-length v7, v6

    :goto_123
    nop

    if-ge v1, v7, :cond_134

    aget v8, v6, v1

    .line 275
    .local v8, "vibratorId":I
    iget-object v9, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrators:Landroid/util/SparseArray;

    invoke-virtual {p2, v8, v0}, Lcom/android/server/vibrator/VibratorManagerService$Injector;->createVibratorController(ILcom/android/server/vibrator/VibratorController$OnVibrationCompleteListener;)Lcom/android/server/vibrator/VibratorController;

    move-result-object v10

    invoke-virtual {v9, v8, v10}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 274
    .end local v8    # "vibratorId":I
    add-int/lit8 v1, v1, 0x1

    goto :goto_123

    .line 280
    :cond_134
    :goto_134
    new-instance v1, Lcom/android/server/vibrator/DeviceAdapter;

    iget-object v7, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrationSettings:Lcom/android/server/vibrator/VibrationSettings;

    iget-object v8, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrators:Landroid/util/SparseArray;

    invoke-direct {v1, v7, v8}, Lcom/android/server/vibrator/DeviceAdapter;-><init>(Lcom/android/server/vibrator/VibrationSettings;Landroid/util/SparseArray;)V

    iput-object v1, p0, Lcom/android/server/vibrator/VibratorManagerService;->mDeviceAdapter:Lcom/android/server/vibrator/DeviceAdapter;

    .line 284
    iget-object v1, p0, Lcom/android/server/vibrator/VibratorManagerService;->mNativeWrapper:Lcom/android/server/vibrator/VibratorManagerService$NativeWrapper;

    invoke-virtual {v1}, Lcom/android/server/vibrator/VibratorManagerService$NativeWrapper;->cancelSynced()V

    .line 285
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_145
    iget-object v7, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrators:Landroid/util/SparseArray;

    invoke-virtual {v7}, Landroid/util/SparseArray;->size()I

    move-result v7

    if-ge v1, v7, :cond_15b

    .line 286
    iget-object v7, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrators:Landroid/util/SparseArray;

    invoke-virtual {v7, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/server/vibrator/VibratorController;

    invoke-virtual {v7}, Lcom/android/server/vibrator/VibratorController;->reset()V

    .line 285
    add-int/lit8 v1, v1, 0x1

    goto :goto_145

    :cond_15b
    nop

    .line 289
    .end local v1    # "i":I
    new-instance v1, Landroid/content/IntentFilter;

    invoke-direct {v1}, Landroid/content/IntentFilter;-><init>()V

    .line 290
    .local v1, "filter":Landroid/content/IntentFilter;
    const-string v7, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v1, v7}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 291
    iget-object v7, p0, Lcom/android/server/vibrator/VibratorManagerService;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    const/4 v8, 0x4

    invoke-virtual {p1, v7, v1, v8}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 293
    new-instance v7, Lcom/android/server/vibrator/VibratorManagerService$ExternalVibratorService;

    invoke-direct {v7, p0}, Lcom/android/server/vibrator/VibratorManagerService$ExternalVibratorService;-><init>(Lcom/android/server/vibrator/VibratorManagerService;)V

    const-string v8, "external_vibrator_service"

    invoke-virtual {p2, v8, v7}, Lcom/android/server/vibrator/VibratorManagerService$Injector;->addService(Ljava/lang/String;Landroid/os/IBinder;)V

    .line 294
    const-string v7, "android.frameworks.vibrator.IVibratorControlService/default"

    invoke-virtual {p2, v7}, Lcom/android/server/vibrator/VibratorManagerService$Injector;->isServiceDeclared(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_183

    .line 295
    iget-object v8, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibratorControlService:Lcom/android/server/vibrator/VibratorControlService;

    invoke-virtual {p2, v7, v8}, Lcom/android/server/vibrator/VibratorManagerService$Injector;->addService(Ljava/lang/String;Landroid/os/IBinder;)V

    .line 298
    :cond_183
    return-void
.end method

.method private checkAppOpModeLocked(Lcom/android/server/vibrator/Vibration$CallerInfo;)I
    .registers 7
    .param p1, "callerInfo"    # Lcom/android/server/vibrator/Vibration$CallerInfo;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .line 1312
    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mAppOps:Landroid/app/AppOpsManager;

    iget-object v1, p1, Lcom/android/server/vibrator/Vibration$CallerInfo;->attrs:Landroid/os/VibrationAttributes;

    .line 1313
    invoke-virtual {v1}, Landroid/os/VibrationAttributes;->getAudioUsage()I

    move-result v1

    iget v2, p1, Lcom/android/server/vibrator/Vibration$CallerInfo;->uid:I

    iget-object v3, p1, Lcom/android/server/vibrator/Vibration$CallerInfo;->opPkg:Ljava/lang/String;

    .line 1312
    const/4 v4, 0x3

    invoke-virtual {v0, v4, v1, v2, v3}, Landroid/app/AppOpsManager;->checkAudioOpNoThrow(IIILjava/lang/String;)I

    move-result v0

    .line 1314
    .local v0, "mode":I
    iget-object v1, p1, Lcom/android/server/vibrator/Vibration$CallerInfo;->attrs:Landroid/os/VibrationAttributes;

    invoke-direct {p0, v0, v1}, Lcom/android/server/vibrator/VibratorManagerService;->fixupAppOpModeLocked(ILandroid/os/VibrationAttributes;)I

    move-result v1

    .line 1315
    .local v1, "fixedMode":I
    if-eq v0, v1, :cond_33

    if-nez v1, :cond_33

    .line 1319
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Bypassing DND for vibrate from uid "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p1, Lcom/android/server/vibrator/Vibration$CallerInfo;->uid:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "VibratorManagerService"

    invoke-static {v3, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1321
    :cond_33
    return v1
.end method

.method private clearNextVibrationLocked(Lcom/android/server/vibrator/Vibration$EndInfo;)V
    .registers 4
    .param p1, "vibrationEndInfo"    # Lcom/android/server/vibrator/Vibration$EndInfo;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .line 2009
    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mNextVibration:Lcom/android/server/vibrator/VibrationStepConductor;

    if-eqz v0, :cond_11

    .line 2015
    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mNextVibration:Lcom/android/server/vibrator/VibrationStepConductor;

    invoke-virtual {v0}, Lcom/android/server/vibrator/VibrationStepConductor;->getVibration()Lcom/android/server/vibrator/HalVibration;

    move-result-object v0

    const/4 v1, 0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/android/server/vibrator/VibratorManagerService;->endVibrationLocked(Lcom/android/server/vibrator/HalVibration;Lcom/android/server/vibrator/Vibration$EndInfo;Z)V

    .line 2017
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mNextVibration:Lcom/android/server/vibrator/VibrationStepConductor;

    .line 2019
    :cond_11
    return-void
.end method

.method private createVibrationStepConductor(Lcom/android/server/vibrator/HalVibration;)Lcom/android/server/vibrator/VibrationStepConductor;
    .registers 12
    .param p1, "vib"    # Lcom/android/server/vibrator/HalVibration;

    .line 1015
    const/4 v0, 0x0

    .line 1017
    .local v0, "requestVibrationParamsFuture":Ljava/util/concurrent/CompletableFuture;, "Ljava/util/concurrent/CompletableFuture<Ljava/lang/Void;>;"
    invoke-static {}, Landroid/os/vibrator/Flags;->adaptiveHapticsEnabled()Z

    move-result v1

    if-eqz v1, :cond_3b

    iget-object v1, p1, Lcom/android/server/vibrator/Vibration;->callerInfo:Lcom/android/server/vibrator/Vibration$CallerInfo;

    iget-object v1, v1, Lcom/android/server/vibrator/Vibration$CallerInfo;->attrs:Landroid/os/VibrationAttributes;

    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/os/VibrationAttributes;->isFlagSet(I)Z

    move-result v1

    if-nez v1, :cond_3b

    iget-object v1, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibratorControlService:Lcom/android/server/vibrator/VibratorControlService;

    iget-object v2, p1, Lcom/android/server/vibrator/Vibration;->callerInfo:Lcom/android/server/vibrator/Vibration$CallerInfo;

    iget-object v2, v2, Lcom/android/server/vibrator/Vibration$CallerInfo;->attrs:Landroid/os/VibrationAttributes;

    .line 1020
    invoke-virtual {v2}, Landroid/os/VibrationAttributes;->getUsage()I

    move-result v2

    .line 1019
    invoke-virtual {v1, v2}, Lcom/android/server/vibrator/VibratorControlService;->shouldRequestVibrationParams(I)Z

    move-result v1

    if-eqz v1, :cond_3b

    .line 1021
    iget-object v1, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibratorControlService:Lcom/android/server/vibrator/VibratorControlService;

    iget-object v2, p1, Lcom/android/server/vibrator/Vibration;->callerInfo:Lcom/android/server/vibrator/Vibration$CallerInfo;

    iget v2, v2, Lcom/android/server/vibrator/Vibration$CallerInfo;->uid:I

    iget-object v3, p1, Lcom/android/server/vibrator/Vibration;->callerInfo:Lcom/android/server/vibrator/Vibration$CallerInfo;

    iget-object v3, v3, Lcom/android/server/vibrator/Vibration$CallerInfo;->attrs:Landroid/os/VibrationAttributes;

    .line 1023
    invoke-virtual {v3}, Landroid/os/VibrationAttributes;->getUsage()I

    move-result v3

    iget-object v4, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrationSettings:Lcom/android/server/vibrator/VibrationSettings;

    .line 1024
    invoke-virtual {v4}, Lcom/android/server/vibrator/VibrationSettings;->getRequestVibrationParamsTimeoutMs()I

    move-result v4

    .line 1022
    invoke-virtual {v1, v2, v3, v4}, Lcom/android/server/vibrator/VibratorControlService;->triggerVibrationParamsRequest(III)Ljava/util/concurrent/CompletableFuture;

    move-result-object v0

    .line 1027
    :cond_3b
    new-instance v9, Lcom/android/server/vibrator/VibrationStepConductor;

    iget-object v3, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrationSettings:Lcom/android/server/vibrator/VibrationSettings;

    iget-object v4, p0, Lcom/android/server/vibrator/VibratorManagerService;->mDeviceAdapter:Lcom/android/server/vibrator/DeviceAdapter;

    iget-object v5, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrationScaler:Lcom/android/server/vibrator/VibrationScaler;

    iget-object v6, p0, Lcom/android/server/vibrator/VibratorManagerService;->mFrameworkStatsLogger:Lcom/android/server/vibrator/VibratorFrameworkStatsLogger;

    iget-object v8, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrationThreadCallbacks:Lcom/android/server/vibrator/VibratorManagerService$VibrationThreadCallbacks;

    move-object v1, v9

    move-object v2, p1

    move-object v7, v0

    invoke-direct/range {v1 .. v8}, Lcom/android/server/vibrator/VibrationStepConductor;-><init>(Lcom/android/server/vibrator/HalVibration;Lcom/android/server/vibrator/VibrationSettings;Lcom/android/server/vibrator/DeviceAdapter;Lcom/android/server/vibrator/VibrationScaler;Lcom/android/server/vibrator/VibratorFrameworkStatsLogger;Ljava/util/concurrent/CompletableFuture;Lcom/android/server/vibrator/VibrationThread$VibratorManagerHooks;)V

    return-object v9
.end method

.method private dumpProto(Ljava/io/FileDescriptor;)V
    .registers 10
    .param p1, "fd"    # Ljava/io/FileDescriptor;

    .line 839
    new-instance v0, Landroid/util/proto/ProtoOutputStream;

    invoke-direct {v0, p1}, Landroid/util/proto/ProtoOutputStream;-><init>(Ljava/io/FileDescriptor;)V

    .line 843
    .local v0, "proto":Landroid/util/proto/ProtoOutputStream;
    iget-object v1, p0, Lcom/android/server/vibrator/VibratorManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 844
    :try_start_8
    iget-object v2, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrationSettings:Lcom/android/server/vibrator/VibrationSettings;

    invoke-virtual {v2, v0}, Lcom/android/server/vibrator/VibrationSettings;->dump(Landroid/util/proto/ProtoOutputStream;)V

    .line 845
    iget-object v2, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrationScaler:Lcom/android/server/vibrator/VibrationScaler;

    invoke-virtual {v2, v0}, Lcom/android/server/vibrator/VibrationScaler;->dump(Landroid/util/proto/ProtoOutputStream;)V

    .line 846
    iget-object v2, p0, Lcom/android/server/vibrator/VibratorManagerService;->mCurrentVibration:Lcom/android/server/vibrator/VibrationStepConductor;

    if-eqz v2, :cond_2b

    .line 847
    iget-object v2, p0, Lcom/android/server/vibrator/VibratorManagerService;->mCurrentVibration:Lcom/android/server/vibrator/VibrationStepConductor;

    invoke-virtual {v2}, Lcom/android/server/vibrator/VibrationStepConductor;->getVibration()Lcom/android/server/vibrator/HalVibration;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/server/vibrator/HalVibration;->getDebugInfo()Lcom/android/server/vibrator/Vibration$DebugInfo;

    move-result-object v2

    const-wide v3, 0x10b00000002L

    invoke-virtual {v2, v0, v3, v4}, Lcom/android/server/vibrator/Vibration$DebugInfo;->dump(Landroid/util/proto/ProtoOutputStream;J)V

    goto :goto_2b

    .line 865
    :catchall_29
    move-exception v2

    goto :goto_93

    .line 850
    :cond_2b
    :goto_2b
    iget-object v2, p0, Lcom/android/server/vibrator/VibratorManagerService;->mCurrentExternalVibration:Lcom/android/server/vibrator/VibratorManagerService$ExternalVibrationHolder;

    if-eqz v2, :cond_3d

    .line 851
    iget-object v2, p0, Lcom/android/server/vibrator/VibratorManagerService;->mCurrentExternalVibration:Lcom/android/server/vibrator/VibratorManagerService$ExternalVibrationHolder;

    invoke-virtual {v2}, Lcom/android/server/vibrator/VibratorManagerService$ExternalVibrationHolder;->getDebugInfo()Lcom/android/server/vibrator/Vibration$DebugInfo;

    move-result-object v2

    const-wide v3, 0x10b00000004L

    invoke-virtual {v2, v0, v3, v4}, Lcom/android/server/vibrator/Vibration$DebugInfo;->dump(Landroid/util/proto/ProtoOutputStream;J)V

    .line 855
    :cond_3d
    const/4 v2, 0x0

    .line 856
    .local v2, "isVibrating":Z
    const/4 v3, 0x0

    .line 857
    .local v3, "isUnderExternalControl":Z
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_40
    iget-object v5, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrators:Landroid/util/SparseArray;

    invoke-virtual {v5}, Landroid/util/SparseArray;->size()I

    move-result v5

    if-ge v4, v5, :cond_73

    .line 858
    iget-object v5, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrators:Landroid/util/SparseArray;

    invoke-virtual {v5, v4}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v5

    const-wide v6, 0x20500000001L

    invoke-virtual {v0, v6, v7, v5}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 859
    iget-object v5, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrators:Landroid/util/SparseArray;

    invoke-virtual {v5, v4}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/vibrator/VibratorController;

    invoke-virtual {v5}, Lcom/android/server/vibrator/VibratorController;->isVibrating()Z

    move-result v5

    or-int/2addr v2, v5

    .line 860
    iget-object v5, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrators:Landroid/util/SparseArray;

    invoke-virtual {v5, v4}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/vibrator/VibratorController;

    invoke-virtual {v5}, Lcom/android/server/vibrator/VibratorController;->isUnderExternalControl()Z

    move-result v5

    or-int/2addr v3, v5

    .line 857
    add-int/lit8 v4, v4, 0x1

    goto :goto_40

    :cond_73
    nop

    .line 862
    .end local v4    # "i":I
    const-wide v4, 0x10800000003L

    invoke-virtual {v0, v4, v5, v2}, Landroid/util/proto/ProtoOutputStream;->write(JZ)V

    .line 863
    const-wide v4, 0x10800000005L

    invoke-virtual {v0, v4, v5, v3}, Landroid/util/proto/ProtoOutputStream;->write(JZ)V

    .line 865
    .end local v2    # "isVibrating":Z
    .end local v3    # "isUnderExternalControl":Z
    monitor-exit v1
    :try_end_85
    .catchall {:try_start_8 .. :try_end_85} :catchall_29

    .line 866
    iget-object v1, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibratorManagerRecords:Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerRecords;

    invoke-virtual {v1, v0}, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerRecords;->dump(Landroid/util/proto/ProtoOutputStream;)V

    .line 867
    iget-object v1, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibratorControlService:Lcom/android/server/vibrator/VibratorControlService;

    invoke-virtual {v1, v0}, Lcom/android/server/vibrator/VibratorControlService;->dump(Landroid/util/proto/ProtoOutputStream;)V

    .line 868
    invoke-virtual {v0}, Landroid/util/proto/ProtoOutputStream;->flush()V

    .line 869
    return-void

    .line 865
    :goto_93
    :try_start_93
    monitor-exit v1
    :try_end_94
    .catchall {:try_start_93 .. :try_end_94} :catchall_29

    throw v2
.end method

.method private dumpText(Ljava/io/PrintWriter;)V
    .registers 6
    .param p1, "w"    # Ljava/io/PrintWriter;

    .line 780
    new-instance v0, Landroid/util/IndentingPrintWriter;

    const-string v1, "  "

    invoke-direct {v0, p1, v1}, Landroid/util/IndentingPrintWriter;-><init>(Ljava/io/Writer;Ljava/lang/String;)V

    .line 781
    .local v0, "pw":Landroid/util/IndentingPrintWriter;
    iget-object v1, p0, Lcom/android/server/vibrator/VibratorManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 782
    :try_start_a
    const-string v2, "VibratorManagerService:"

    invoke-virtual {v0, v2}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 783
    invoke-virtual {v0}, Landroid/util/IndentingPrintWriter;->increaseIndent()Landroid/util/IndentingPrintWriter;

    .line 785
    iget-object v2, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrationSettings:Lcom/android/server/vibrator/VibrationSettings;

    invoke-virtual {v2, v0}, Lcom/android/server/vibrator/VibrationSettings;->dump(Landroid/util/IndentingPrintWriter;)V

    .line 786
    invoke-virtual {v0}, Landroid/util/IndentingPrintWriter;->println()V

    .line 788
    iget-object v2, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrationScaler:Lcom/android/server/vibrator/VibrationScaler;

    invoke-virtual {v2, v0}, Lcom/android/server/vibrator/VibrationScaler;->dump(Landroid/util/IndentingPrintWriter;)V

    .line 789
    invoke-virtual {v0}, Landroid/util/IndentingPrintWriter;->println()V

    .line 791
    const-string v2, "Vibrators:"

    invoke-virtual {v0, v2}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 792
    invoke-virtual {v0}, Landroid/util/IndentingPrintWriter;->increaseIndent()Landroid/util/IndentingPrintWriter;

    .line 793
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_2b
    iget-object v3, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrators:Landroid/util/SparseArray;

    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-ge v2, v3, :cond_44

    .line 794
    iget-object v3, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrators:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/vibrator/VibratorController;

    invoke-virtual {v3, v0}, Lcom/android/server/vibrator/VibratorController;->dump(Landroid/util/IndentingPrintWriter;)V

    .line 793
    add-int/lit8 v2, v2, 0x1

    goto :goto_2b

    .line 827
    .end local v2    # "i":I
    :catchall_41
    move-exception v2

    goto/16 :goto_cb

    .line 793
    .restart local v2    # "i":I
    :cond_44
    nop

    .line 796
    .end local v2    # "i":I
    invoke-virtual {v0}, Landroid/util/IndentingPrintWriter;->decreaseIndent()Landroid/util/IndentingPrintWriter;

    .line 797
    invoke-virtual {v0}, Landroid/util/IndentingPrintWriter;->println()V

    .line 799
    const-string v2, "CurrentVibration:"

    invoke-virtual {v0, v2}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 800
    invoke-virtual {v0}, Landroid/util/IndentingPrintWriter;->increaseIndent()Landroid/util/IndentingPrintWriter;

    .line 801
    iget-object v2, p0, Lcom/android/server/vibrator/VibratorManagerService;->mCurrentVibration:Lcom/android/server/vibrator/VibrationStepConductor;

    if-eqz v2, :cond_65

    .line 802
    iget-object v2, p0, Lcom/android/server/vibrator/VibratorManagerService;->mCurrentVibration:Lcom/android/server/vibrator/VibrationStepConductor;

    invoke-virtual {v2}, Lcom/android/server/vibrator/VibrationStepConductor;->getVibration()Lcom/android/server/vibrator/HalVibration;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/server/vibrator/HalVibration;->getDebugInfo()Lcom/android/server/vibrator/Vibration$DebugInfo;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/android/server/vibrator/Vibration$DebugInfo;->dump(Landroid/util/IndentingPrintWriter;)V

    goto :goto_6a

    .line 804
    :cond_65
    const-string v2, "null"

    invoke-virtual {v0, v2}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 806
    :goto_6a
    invoke-virtual {v0}, Landroid/util/IndentingPrintWriter;->decreaseIndent()Landroid/util/IndentingPrintWriter;

    .line 807
    invoke-virtual {v0}, Landroid/util/IndentingPrintWriter;->println()V

    .line 809
    const-string v2, "NextVibration:"

    invoke-virtual {v0, v2}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 810
    invoke-virtual {v0}, Landroid/util/IndentingPrintWriter;->increaseIndent()Landroid/util/IndentingPrintWriter;

    .line 811
    iget-object v2, p0, Lcom/android/server/vibrator/VibratorManagerService;->mNextVibration:Lcom/android/server/vibrator/VibrationStepConductor;

    if-eqz v2, :cond_8a

    .line 812
    iget-object v2, p0, Lcom/android/server/vibrator/VibratorManagerService;->mNextVibration:Lcom/android/server/vibrator/VibrationStepConductor;

    invoke-virtual {v2}, Lcom/android/server/vibrator/VibrationStepConductor;->getVibration()Lcom/android/server/vibrator/HalVibration;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/server/vibrator/HalVibration;->getDebugInfo()Lcom/android/server/vibrator/Vibration$DebugInfo;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/android/server/vibrator/Vibration$DebugInfo;->dump(Landroid/util/IndentingPrintWriter;)V

    goto :goto_8f

    .line 814
    :cond_8a
    const-string v2, "null"

    invoke-virtual {v0, v2}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 816
    :goto_8f
    invoke-virtual {v0}, Landroid/util/IndentingPrintWriter;->decreaseIndent()Landroid/util/IndentingPrintWriter;

    .line 817
    invoke-virtual {v0}, Landroid/util/IndentingPrintWriter;->println()V

    .line 819
    const-string v2, "CurrentExternalVibration:"

    invoke-virtual {v0, v2}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 820
    invoke-virtual {v0}, Landroid/util/IndentingPrintWriter;->increaseIndent()Landroid/util/IndentingPrintWriter;

    .line 821
    iget-object v2, p0, Lcom/android/server/vibrator/VibratorManagerService;->mCurrentExternalVibration:Lcom/android/server/vibrator/VibratorManagerService$ExternalVibrationHolder;

    if-eqz v2, :cond_ab

    .line 822
    iget-object v2, p0, Lcom/android/server/vibrator/VibratorManagerService;->mCurrentExternalVibration:Lcom/android/server/vibrator/VibratorManagerService$ExternalVibrationHolder;

    invoke-virtual {v2}, Lcom/android/server/vibrator/VibratorManagerService$ExternalVibrationHolder;->getDebugInfo()Lcom/android/server/vibrator/Vibration$DebugInfo;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/android/server/vibrator/Vibration$DebugInfo;->dump(Landroid/util/IndentingPrintWriter;)V

    goto :goto_b0

    .line 824
    :cond_ab
    const-string v2, "null"

    invoke-virtual {v0, v2}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 826
    :goto_b0
    invoke-virtual {v0}, Landroid/util/IndentingPrintWriter;->decreaseIndent()Landroid/util/IndentingPrintWriter;

    .line 827
    monitor-exit v1
    :try_end_b4
    .catchall {:try_start_a .. :try_end_b4} :catchall_41

    .line 829
    invoke-virtual {v0}, Landroid/util/IndentingPrintWriter;->println()V

    .line 830
    invoke-virtual {v0}, Landroid/util/IndentingPrintWriter;->println()V

    .line 831
    iget-object v1, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibratorManagerRecords:Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerRecords;

    invoke-virtual {v1, v0}, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerRecords;->dump(Landroid/util/IndentingPrintWriter;)V

    .line 833
    invoke-virtual {v0}, Landroid/util/IndentingPrintWriter;->println()V

    .line 834
    invoke-virtual {v0}, Landroid/util/IndentingPrintWriter;->println()V

    .line 835
    iget-object v1, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibratorControlService:Lcom/android/server/vibrator/VibratorControlService;

    invoke-virtual {v1, v0}, Lcom/android/server/vibrator/VibratorControlService;->dump(Landroid/util/IndentingPrintWriter;)V

    .line 836
    return-void

    .line 827
    :goto_cb
    :try_start_cb
    monitor-exit v1
    :try_end_cc
    .catchall {:try_start_cb .. :try_end_cc} :catchall_41

    throw v2
.end method

.method private endExternalVibrateLocked(Lcom/android/server/vibrator/Vibration$EndInfo;Z)V
    .registers 7
    .param p1, "vibrationEndInfo"    # Lcom/android/server/vibrator/Vibration$EndInfo;
    .param p2, "continueExternalControl"    # Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .line 2031
    const-string v0, "endExternalVibrateLocked"

    const-wide/32 v1, 0x800000

    invoke-static {v1, v2, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 2033
    :try_start_8
    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mCurrentExternalVibration:Lcom/android/server/vibrator/VibratorManagerService$ExternalVibrationHolder;
    :try_end_a
    .catchall {:try_start_8 .. :try_end_a} :catchall_20

    if-nez v0, :cond_10

    .line 2044
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 2034
    return-void

    .line 2036
    :cond_10
    :try_start_10
    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mCurrentExternalVibration:Lcom/android/server/vibrator/VibratorManagerService$ExternalVibrationHolder;

    invoke-virtual {v0}, Lcom/android/server/vibrator/VibratorManagerService$ExternalVibrationHolder;->unlinkToDeath()V

    .line 2037
    if-nez p2, :cond_22

    .line 2038
    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mCurrentExternalVibration:Lcom/android/server/vibrator/VibratorManagerService$ExternalVibrationHolder;

    iget-object v0, v0, Lcom/android/server/vibrator/Vibration;->stats:Lcom/android/server/vibrator/VibrationStats;

    const/4 v3, 0x0

    invoke-direct {p0, v3, v0}, Lcom/android/server/vibrator/VibratorManagerService;->setExternalControl(ZLcom/android/server/vibrator/VibrationStats;)V

    goto :goto_22

    .line 2044
    :catchall_20
    move-exception v0

    goto :goto_2f

    .line 2041
    :cond_22
    :goto_22
    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mCurrentExternalVibration:Lcom/android/server/vibrator/VibratorManagerService$ExternalVibrationHolder;

    invoke-direct {p0, v0, p1}, Lcom/android/server/vibrator/VibratorManagerService;->endVibrationAndWriteStatsLocked(Lcom/android/server/vibrator/VibratorManagerService$ExternalVibrationHolder;Lcom/android/server/vibrator/Vibration$EndInfo;)V

    .line 2042
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mCurrentExternalVibration:Lcom/android/server/vibrator/VibratorManagerService$ExternalVibrationHolder;
    :try_end_2a
    .catchall {:try_start_10 .. :try_end_2a} :catchall_20

    .line 2044
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 2045
    nop

    .line 2046
    return-void

    .line 2044
    :goto_2f
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 2045
    throw v0
.end method

.method private endVibrationAndWriteStatsLocked(Lcom/android/server/vibrator/VibratorManagerService$ExternalVibrationHolder;Lcom/android/server/vibrator/Vibration$EndInfo;)V
    .registers 6
    .param p1, "vib"    # Lcom/android/server/vibrator/VibratorManagerService$ExternalVibrationHolder;
    .param p2, "vibrationEndInfo"    # Lcom/android/server/vibrator/Vibration$EndInfo;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .line 1008
    invoke-virtual {p1, p2}, Lcom/android/server/vibrator/VibratorManagerService$ExternalVibrationHolder;->end(Lcom/android/server/vibrator/Vibration$EndInfo;)V

    .line 1009
    invoke-virtual {p1}, Lcom/android/server/vibrator/VibratorManagerService$ExternalVibrationHolder;->getDebugInfo()Lcom/android/server/vibrator/Vibration$DebugInfo;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/vibrator/VibratorManagerService;->logAndRecordVibration(Lcom/android/server/vibrator/Vibration$DebugInfo;)V

    .line 1010
    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mFrameworkStatsLogger:Lcom/android/server/vibrator/VibratorFrameworkStatsLogger;

    .line 1011
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    invoke-virtual {p1, v1, v2}, Lcom/android/server/vibrator/VibratorManagerService$ExternalVibrationHolder;->getStatsInfo(J)Lcom/android/server/vibrator/VibrationStats$StatsInfo;

    move-result-object v1

    .line 1010
    invoke-virtual {v0, v1}, Lcom/android/server/vibrator/VibratorFrameworkStatsLogger;->writeVibrationReportedAsync(Lcom/android/server/vibrator/VibrationStats$StatsInfo;)V

    .line 1012
    return-void
.end method

.method private endVibrationLocked(Lcom/android/server/vibrator/HalVibration;Lcom/android/server/vibrator/Vibration$EndInfo;Z)V
    .registers 7
    .param p1, "vib"    # Lcom/android/server/vibrator/HalVibration;
    .param p2, "vibrationEndInfo"    # Lcom/android/server/vibrator/Vibration$EndInfo;
    .param p3, "shouldWriteStats"    # Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .line 997
    invoke-virtual {p1, p2}, Lcom/android/server/vibrator/HalVibration;->end(Lcom/android/server/vibrator/Vibration$EndInfo;)V

    .line 998
    invoke-virtual {p1}, Lcom/android/server/vibrator/HalVibration;->getDebugInfo()Lcom/android/server/vibrator/Vibration$DebugInfo;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/vibrator/VibratorManagerService;->logAndRecordVibration(Lcom/android/server/vibrator/Vibration$DebugInfo;)V

    .line 999
    if-eqz p3, :cond_19

    .line 1000
    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mFrameworkStatsLogger:Lcom/android/server/vibrator/VibratorFrameworkStatsLogger;

    .line 1001
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    invoke-virtual {p1, v1, v2}, Lcom/android/server/vibrator/HalVibration;->getStatsInfo(J)Lcom/android/server/vibrator/VibrationStats$StatsInfo;

    move-result-object v1

    .line 1000
    invoke-virtual {v0, v1}, Lcom/android/server/vibrator/VibratorFrameworkStatsLogger;->writeVibrationReportedAsync(Lcom/android/server/vibrator/VibrationStats$StatsInfo;)V

    .line 1003
    :cond_19
    return-void
.end method

.method private enforceUpdateAppOpsStatsPermission(I)V
    .registers 7
    .param p1, "uid"    # I

    .line 1346
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    if-ne p1, v0, :cond_7

    .line 1347
    return-void

    .line 1349
    :cond_7
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v0

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v1

    if-ne v0, v1, :cond_12

    .line 1350
    return-void

    .line 1352
    :cond_12
    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mContext:Landroid/content/Context;

    .line 1353
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v1

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v2

    .line 1352
    const-string v3, "android.permission.UPDATE_APP_OPS_STATS"

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v1, v2, v4}, Landroid/content/Context;->enforcePermission(Ljava/lang/String;IILjava/lang/String;)V

    .line 1354
    return-void
.end method

.method private static extractPrebakedSegment(Landroid/os/VibrationEffect;)Landroid/os/vibrator/PrebakedSegment;
    .registers 4
    .param p0, "effect"    # Landroid/os/VibrationEffect;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 1489
    instance-of v0, p0, Landroid/os/VibrationEffect$Composed;

    if-eqz v0, :cond_25

    .line 1490
    move-object v0, p0

    check-cast v0, Landroid/os/VibrationEffect$Composed;

    .line 1491
    .local v0, "composed":Landroid/os/VibrationEffect$Composed;
    invoke-virtual {v0}, Landroid/os/VibrationEffect$Composed;->getSegments()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_25

    .line 1492
    invoke-virtual {v0}, Landroid/os/VibrationEffect$Composed;->getSegments()Ljava/util/List;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/vibrator/VibrationEffectSegment;

    .line 1493
    .local v1, "segment":Landroid/os/vibrator/VibrationEffectSegment;
    instance-of v2, v1, Landroid/os/vibrator/PrebakedSegment;

    if-eqz v2, :cond_25

    .line 1494
    move-object v2, v1

    check-cast v2, Landroid/os/vibrator/PrebakedSegment;

    return-object v2

    .line 1498
    .end local v0    # "composed":Landroid/os/VibrationEffect$Composed;
    .end local v1    # "segment":Landroid/os/vibrator/VibrationEffectSegment;
    :cond_25
    const/4 v0, 0x0

    return-object v0
.end method

.method private fillVibrationFallbacks(Lcom/android/server/vibrator/HalVibration;Landroid/os/CombinedVibration;)V
    .registers 6
    .param p1, "vib"    # Lcom/android/server/vibrator/HalVibration;
    .param p2, "effect"    # Landroid/os/CombinedVibration;

    .line 1383
    instance-of v0, p2, Landroid/os/CombinedVibration$Mono;

    if-eqz v0, :cond_f

    .line 1384
    move-object v0, p2

    check-cast v0, Landroid/os/CombinedVibration$Mono;

    invoke-virtual {v0}, Landroid/os/CombinedVibration$Mono;->getEffect()Landroid/os/VibrationEffect;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/android/server/vibrator/VibratorManagerService;->fillVibrationFallbacks(Lcom/android/server/vibrator/HalVibration;Landroid/os/VibrationEffect;)V

    goto :goto_4d

    .line 1385
    :cond_f
    instance-of v0, p2, Landroid/os/CombinedVibration$Stereo;

    if-eqz v0, :cond_2f

    .line 1386
    move-object v0, p2

    check-cast v0, Landroid/os/CombinedVibration$Stereo;

    .line 1387
    invoke-virtual {v0}, Landroid/os/CombinedVibration$Stereo;->getEffects()Landroid/util/SparseArray;

    move-result-object v0

    .line 1388
    .local v0, "effects":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/os/VibrationEffect;>;"
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1b
    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_2d

    .line 1389
    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/VibrationEffect;

    invoke-direct {p0, p1, v2}, Lcom/android/server/vibrator/VibratorManagerService;->fillVibrationFallbacks(Lcom/android/server/vibrator/HalVibration;Landroid/os/VibrationEffect;)V

    .line 1388
    add-int/lit8 v1, v1, 0x1

    goto :goto_1b

    :cond_2d
    nop

    .line 1391
    .end local v0    # "effects":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/os/VibrationEffect;>;"
    .end local v1    # "i":I
    :cond_2e
    goto :goto_4d

    :cond_2f
    instance-of v0, p2, Landroid/os/CombinedVibration$Sequential;

    if-eqz v0, :cond_2e

    .line 1392
    move-object v0, p2

    check-cast v0, Landroid/os/CombinedVibration$Sequential;

    .line 1393
    invoke-virtual {v0}, Landroid/os/CombinedVibration$Sequential;->getEffects()Ljava/util/List;

    move-result-object v0

    .line 1394
    .local v0, "effects":Ljava/util/List;, "Ljava/util/List<Landroid/os/CombinedVibration;>;"
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_3b
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_4d

    .line 1395
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/CombinedVibration;

    invoke-direct {p0, p1, v2}, Lcom/android/server/vibrator/VibratorManagerService;->fillVibrationFallbacks(Lcom/android/server/vibrator/HalVibration;Landroid/os/CombinedVibration;)V

    .line 1394
    add-int/lit8 v1, v1, 0x1

    goto :goto_3b

    .line 1398
    .end local v0    # "effects":Ljava/util/List;, "Ljava/util/List<Landroid/os/CombinedVibration;>;"
    .end local v1    # "i":I
    :cond_4d
    :goto_4d
    return-void
.end method

.method private fillVibrationFallbacks(Lcom/android/server/vibrator/HalVibration;Landroid/os/VibrationEffect;)V
    .registers 10
    .param p1, "vib"    # Lcom/android/server/vibrator/HalVibration;
    .param p2, "effect"    # Landroid/os/VibrationEffect;

    .line 1401
    move-object v0, p2

    check-cast v0, Landroid/os/VibrationEffect$Composed;

    .line 1402
    .local v0, "composed":Landroid/os/VibrationEffect$Composed;
    invoke-virtual {v0}, Landroid/os/VibrationEffect$Composed;->getSegments()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    .line 1403
    .local v1, "segmentCount":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_c
    if-ge v2, v1, :cond_3b

    .line 1404
    invoke-virtual {v0}, Landroid/os/VibrationEffect$Composed;->getSegments()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/vibrator/VibrationEffectSegment;

    .line 1405
    .local v3, "segment":Landroid/os/vibrator/VibrationEffectSegment;
    instance-of v4, v3, Landroid/os/vibrator/PrebakedSegment;

    if-eqz v4, :cond_38

    .line 1406
    move-object v4, v3

    check-cast v4, Landroid/os/vibrator/PrebakedSegment;

    .line 1407
    .local v4, "prebaked":Landroid/os/vibrator/PrebakedSegment;
    iget-object v5, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrationSettings:Lcom/android/server/vibrator/VibrationSettings;

    .line 1408
    invoke-virtual {v4}, Landroid/os/vibrator/PrebakedSegment;->getEffectId()I

    move-result v6

    .line 1407
    invoke-virtual {v5, v6}, Lcom/android/server/vibrator/VibrationSettings;->getFallbackEffect(I)Landroid/os/VibrationEffect;

    move-result-object v5

    .line 1409
    .local v5, "fallback":Landroid/os/VibrationEffect;
    invoke-virtual {v4}, Landroid/os/vibrator/PrebakedSegment;->shouldFallback()Z

    move-result v6

    if-eqz v6, :cond_38

    if-eqz v5, :cond_38

    .line 1410
    invoke-virtual {v4}, Landroid/os/vibrator/PrebakedSegment;->getEffectId()I

    move-result v6

    invoke-virtual {p1, v6, v5}, Lcom/android/server/vibrator/HalVibration;->addFallback(ILandroid/os/VibrationEffect;)V

    .line 1403
    .end local v3    # "segment":Landroid/os/vibrator/VibrationEffectSegment;
    .end local v4    # "prebaked":Landroid/os/vibrator/PrebakedSegment;
    .end local v5    # "fallback":Landroid/os/VibrationEffect;
    :cond_38
    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    :cond_3b
    nop

    .line 1414
    .end local v2    # "i":I
    return-void
.end method

.method private finishAppOpModeLocked(Lcom/android/server/vibrator/Vibration$CallerInfo;)V
    .registers 6
    .param p1, "callerInfo"    # Lcom/android/server/vibrator/Vibration$CallerInfo;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .line 1338
    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mAppOps:Landroid/app/AppOpsManager;

    iget v1, p1, Lcom/android/server/vibrator/Vibration$CallerInfo;->uid:I

    iget-object v2, p1, Lcom/android/server/vibrator/Vibration$CallerInfo;->opPkg:Ljava/lang/String;

    const/4 v3, 0x3

    invoke-virtual {v0, v3, v1, v2}, Landroid/app/AppOpsManager;->finishOp(IILjava/lang/String;)V

    .line 1339
    return-void
.end method

.method private fixupAlwaysOnEffectsLocked(Landroid/os/CombinedVibration;)Landroid/util/SparseArray;
    .registers 13
    .param p1, "effect"    # Landroid/os/CombinedVibration;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/CombinedVibration;",
            ")",
            "Landroid/util/SparseArray<",
            "Landroid/os/vibrator/PrebakedSegment;",
            ">;"
        }
    .end annotation

    .line 1453
    const-string v0, "fixupAlwaysOnEffectsLocked"

    const-wide/32 v1, 0x800000

    invoke-static {v1, v2, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 1456
    :try_start_8
    instance-of v0, p1, Landroid/os/CombinedVibration$Mono;

    const/4 v3, 0x0

    if-eqz v0, :cond_21

    .line 1457
    move-object v0, p1

    check-cast v0, Landroid/os/CombinedVibration$Mono;

    invoke-virtual {v0}, Landroid/os/CombinedVibration$Mono;->getEffect()Landroid/os/VibrationEffect;

    move-result-object v0

    .line 1458
    .local v0, "syncedEffect":Landroid/os/VibrationEffect;
    new-instance v4, Lcom/android/server/vibrator/VibratorManagerService$$ExternalSyntheticLambda1;

    invoke-direct {v4, v0}, Lcom/android/server/vibrator/VibratorManagerService$$ExternalSyntheticLambda1;-><init>(Landroid/os/VibrationEffect;)V

    invoke-direct {p0, v4}, Lcom/android/server/vibrator/VibratorManagerService;->transformAllVibratorsLocked(Ljava/util/function/Function;)Landroid/util/SparseArray;

    move-result-object v4

    move-object v0, v4

    .line 1459
    .local v0, "effects":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/os/VibrationEffect;>;"
    goto :goto_2c

    .line 1483
    .end local v0    # "effects":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/os/VibrationEffect;>;"
    :catchall_1f
    move-exception v0

    goto :goto_82

    .line 1459
    :cond_21
    instance-of v0, p1, Landroid/os/CombinedVibration$Stereo;

    if-eqz v0, :cond_7d

    .line 1460
    move-object v0, p1

    check-cast v0, Landroid/os/CombinedVibration$Stereo;

    invoke-virtual {v0}, Landroid/os/CombinedVibration$Stereo;->getEffects()Landroid/util/SparseArray;

    move-result-object v0

    .line 1465
    .restart local v0    # "effects":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/os/VibrationEffect;>;"
    :goto_2c
    new-instance v4, Landroid/util/SparseArray;

    invoke-direct {v4}, Landroid/util/SparseArray;-><init>()V

    .line 1466
    .local v4, "result":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/os/vibrator/PrebakedSegment;>;"
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_32
    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v6

    if-ge v5, v6, :cond_6c

    .line 1467
    invoke-virtual {v0, v5}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/os/VibrationEffect;

    invoke-static {v6}, Lcom/android/server/vibrator/VibratorManagerService;->extractPrebakedSegment(Landroid/os/VibrationEffect;)Landroid/os/vibrator/PrebakedSegment;

    move-result-object v6

    .line 1468
    .local v6, "prebaked":Landroid/os/vibrator/PrebakedSegment;
    if-nez v6, :cond_50

    .line 1469
    const-string v7, "VibratorManagerService"

    const-string v8, "Only prebaked effects supported for always-on."

    invoke-static {v7, v8}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4b
    .catchall {:try_start_8 .. :try_end_4b} :catchall_1f

    .line 1470
    nop

    .line 1483
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 1470
    return-object v3

    .line 1472
    :cond_50
    :try_start_50
    invoke-virtual {v0, v5}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v7

    .line 1473
    .local v7, "vibratorId":I
    iget-object v8, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrators:Landroid/util/SparseArray;

    invoke-virtual {v8, v7}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/server/vibrator/VibratorController;

    .line 1474
    .local v8, "vibrator":Lcom/android/server/vibrator/VibratorController;
    if-eqz v8, :cond_69

    const-wide/16 v9, 0x40

    invoke-virtual {v8, v9, v10}, Lcom/android/server/vibrator/VibratorController;->hasCapability(J)Z

    move-result v9

    if-eqz v9, :cond_69

    .line 1475
    invoke-virtual {v4, v7, v6}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 1466
    .end local v6    # "prebaked":Landroid/os/vibrator/PrebakedSegment;
    .end local v7    # "vibratorId":I
    .end local v8    # "vibrator":Lcom/android/server/vibrator/VibratorController;
    :cond_69
    add-int/lit8 v5, v5, 0x1

    goto :goto_32

    :cond_6c
    nop

    .line 1478
    .end local v5    # "i":I
    invoke-virtual {v4}, Landroid/util/SparseArray;->size()I

    move-result v5
    :try_end_71
    .catchall {:try_start_50 .. :try_end_71} :catchall_1f

    if-nez v5, :cond_78

    .line 1479
    nop

    .line 1483
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 1479
    return-object v3

    .line 1481
    :cond_78
    nop

    .line 1483
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 1481
    return-object v4

    .line 1463
    .end local v0    # "effects":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/os/VibrationEffect;>;"
    .end local v4    # "result":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/os/vibrator/PrebakedSegment;>;"
    :cond_7d
    nop

    .line 1483
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 1463
    return-object v3

    .line 1483
    :goto_82
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 1484
    throw v0
.end method

.method private fixupAppOpModeLocked(ILandroid/os/VibrationAttributes;)I
    .registers 4
    .param p1, "mode"    # I
    .param p2, "attrs"    # Landroid/os/VibrationAttributes;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .line 1507
    const/4 v0, 0x1

    nop

    if-ne p1, v0, :cond_c

    .line 1508
    invoke-virtual {p2, v0}, Landroid/os/VibrationAttributes;->isFlagSet(I)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 1509
    const/4 v0, 0x0

    return v0

    .line 1511
    :cond_c
    return p1
.end method

.method private fixupVibrationAttributes(Landroid/os/VibrationAttributes;Landroid/os/CombinedVibration;)Landroid/os/VibrationAttributes;
    .registers 7
    .param p1, "attrs"    # Landroid/os/VibrationAttributes;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "effect"    # Landroid/os/CombinedVibration;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 1423
    if-nez p1, :cond_4

    .line 1424
    sget-object p1, Lcom/android/server/vibrator/VibratorManagerService;->DEFAULT_ATTRIBUTES:Landroid/os/VibrationAttributes;

    .line 1426
    :cond_4
    invoke-virtual {p1}, Landroid/os/VibrationAttributes;->getUsage()I

    move-result v0

    .line 1427
    .local v0, "usage":I
    if-nez v0, :cond_14

    if-eqz p2, :cond_14

    .line 1428
    invoke-virtual {p2}, Landroid/os/CombinedVibration;->isHapticFeedbackCandidate()Z

    move-result v1

    if-eqz v1, :cond_14

    .line 1429
    const/16 v0, 0x12

    .line 1431
    :cond_14
    invoke-virtual {p1}, Landroid/os/VibrationAttributes;->getFlags()I

    move-result v1

    .line 1432
    .local v1, "flags":I
    and-int/lit8 v2, v1, 0x13

    if-eqz v2, :cond_38

    .line 1433
    const-string v2, "android.permission.WRITE_SECURE_SETTINGS"

    invoke-direct {p0, v2}, Lcom/android/server/vibrator/VibratorManagerService;->hasPermission(Ljava/lang/String;)Z

    move-result v2

    nop

    if-nez v2, :cond_38

    .line 1434
    const-string v2, "android.permission.MODIFY_PHONE_STATE"

    invoke-direct {p0, v2}, Lcom/android/server/vibrator/VibratorManagerService;->hasPermission(Ljava/lang/String;)Z

    move-result v2

    nop

    if-nez v2, :cond_38

    .line 1435
    const-string v2, "android.permission.MODIFY_AUDIO_ROUTING"

    invoke-direct {p0, v2}, Lcom/android/server/vibrator/VibratorManagerService;->hasPermission(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_38

    .line 1437
    and-int/lit8 v1, v1, -0x14

    .line 1440
    :cond_38
    invoke-virtual {p1}, Landroid/os/VibrationAttributes;->getUsage()I

    move-result v2

    if-ne v0, v2, :cond_45

    invoke-virtual {p1}, Landroid/os/VibrationAttributes;->getFlags()I

    move-result v2

    if-ne v1, v2, :cond_45

    .line 1441
    return-object p1

    .line 1443
    :cond_45
    new-instance v2, Landroid/os/VibrationAttributes$Builder;

    invoke-direct {v2, p1}, Landroid/os/VibrationAttributes$Builder;-><init>(Landroid/os/VibrationAttributes;)V

    .line 1444
    invoke-virtual {v2, v0}, Landroid/os/VibrationAttributes$Builder;->setUsage(I)Landroid/os/VibrationAttributes$Builder;

    move-result-object v2

    .line 1445
    invoke-virtual {p1}, Landroid/os/VibrationAttributes;->getFlags()I

    move-result v3

    invoke-virtual {v2, v1, v3}, Landroid/os/VibrationAttributes$Builder;->setFlags(II)Landroid/os/VibrationAttributes$Builder;

    move-result-object v2

    .line 1446
    invoke-virtual {v2}, Landroid/os/VibrationAttributes$Builder;->build()Landroid/os/VibrationAttributes;

    move-result-object v2

    .line 1443
    return-object v2
.end method

.method private getCombinedVibratorInfo()Landroid/os/VibratorInfo;
    .registers 5

    .line 2065
    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2067
    :try_start_3
    iget-object v1, p0, Lcom/android/server/vibrator/VibratorManagerService;->mCombinedVibratorInfo:Landroid/os/VibratorInfo;

    if-eqz v1, :cond_d

    .line 2068
    iget-object v1, p0, Lcom/android/server/vibrator/VibratorManagerService;->mCombinedVibratorInfo:Landroid/os/VibratorInfo;

    monitor-exit v0

    return-object v1

    .line 2091
    :catchall_b
    move-exception v1

    goto :goto_3f

    .line 2072
    :cond_d
    iget-object v1, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibratorIds:[I

    array-length v1, v1

    if-nez v1, :cond_18

    .line 2073
    sget-object v1, Landroid/os/VibratorInfo;->EMPTY_VIBRATOR_INFO:Landroid/os/VibratorInfo;

    iput-object v1, p0, Lcom/android/server/vibrator/VibratorManagerService;->mCombinedVibratorInfo:Landroid/os/VibratorInfo;

    monitor-exit v0

    return-object v1

    .line 2078
    :cond_18
    iget-object v1, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibratorIds:[I

    array-length v1, v1

    new-array v1, v1, [Landroid/os/VibratorInfo;

    .line 2079
    .local v1, "infos":[Landroid/os/VibratorInfo;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_1e
    iget-object v3, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibratorIds:[I

    array-length v3, v3

    if-ge v2, v3, :cond_35

    .line 2080
    iget-object v3, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibratorIds:[I

    aget v3, v3, v2

    invoke-virtual {p0, v3}, Lcom/android/server/vibrator/VibratorManagerService;->getVibratorInfo(I)Landroid/os/VibratorInfo;

    move-result-object v3

    .line 2084
    .local v3, "info":Landroid/os/VibratorInfo;
    if-nez v3, :cond_30

    .line 2085
    monitor-exit v0

    const/4 v0, 0x0

    return-object v0

    .line 2087
    :cond_30
    aput-object v3, v1, v2

    .line 2079
    .end local v3    # "info":Landroid/os/VibratorInfo;
    add-int/lit8 v2, v2, 0x1

    goto :goto_1e

    :cond_35
    nop

    .line 2090
    .end local v2    # "i":I
    const/4 v2, -0x1

    invoke-static {v2, v1}, Landroid/os/vibrator/VibratorInfoFactory;->create(I[Landroid/os/VibratorInfo;)Landroid/os/VibratorInfo;

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/vibrator/VibratorManagerService;->mCombinedVibratorInfo:Landroid/os/VibratorInfo;

    monitor-exit v0

    return-object v2

    .line 2091
    .end local v1    # "infos":[Landroid/os/VibratorInfo;
    :goto_3f
    monitor-exit v0
    :try_end_40
    .catchall {:try_start_3 .. :try_end_40} :catchall_b

    throw v1
.end method

.method private static getFaceBundle(Landroid/content/Context;Ljava/lang/String;)Landroid/os/Bundle;
    .registers 5
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "method"    # Ljava/lang/String;

    .line 516
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "content://com.ape.faceunlock.Face/face"

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v1, v2, p1, v0, v0}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v0
    :try_end_f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_f} :catch_10

    return-object v0

    .line 517
    :catch_10
    move-exception v1

    .line 518
    .local v1, "e":Ljava/lang/IllegalArgumentException;
    invoke-virtual {v1}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    .line 520
    .end local v1    # "e":Ljava/lang/IllegalArgumentException;
    return-object v0
.end method

.method private getHapticVibrationProvider()Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;
    .registers 5

    .line 2049
    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2051
    :try_start_3
    iget-object v1, p0, Lcom/android/server/vibrator/VibratorManagerService;->mHapticFeedbackVibrationProvider:Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;

    if-eqz v1, :cond_d

    .line 2052
    iget-object v1, p0, Lcom/android/server/vibrator/VibratorManagerService;->mHapticFeedbackVibrationProvider:Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;

    monitor-exit v0

    return-object v1

    .line 2061
    :catchall_b
    move-exception v1

    goto :goto_26

    .line 2054
    :cond_d
    invoke-direct {p0}, Lcom/android/server/vibrator/VibratorManagerService;->getCombinedVibratorInfo()Landroid/os/VibratorInfo;

    move-result-object v1

    .line 2055
    .local v1, "combinedVibratorInfo":Landroid/os/VibratorInfo;
    if-nez v1, :cond_16

    .line 2056
    monitor-exit v0

    const/4 v0, 0x0

    return-object v0

    .line 2058
    :cond_16
    iget-object v2, p0, Lcom/android/server/vibrator/VibratorManagerService;->mInjector:Lcom/android/server/vibrator/VibratorManagerService$Injector;

    iget-object v3, p0, Lcom/android/server/vibrator/VibratorManagerService;->mContext:Landroid/content/Context;

    .line 2060
    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    .line 2059
    invoke-virtual {v2, v3, v1}, Lcom/android/server/vibrator/VibratorManagerService$Injector;->createHapticFeedbackVibrationProvider(Landroid/content/res/Resources;Landroid/os/VibratorInfo;)Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/vibrator/VibratorManagerService;->mHapticFeedbackVibrationProvider:Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;

    monitor-exit v0

    .line 2058
    return-object v2

    .line 2061
    .end local v1    # "combinedVibratorInfo":Landroid/os/VibratorInfo;
    :goto_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_3 .. :try_end_27} :catchall_b

    throw v1
.end method

.method private static getVibrationImportance(Lcom/android/server/vibrator/Vibration;)I
    .registers 3
    .param p0, "vibration"    # Lcom/android/server/vibrator/Vibration;

    .line 1219
    iget-object v0, p0, Lcom/android/server/vibrator/Vibration;->callerInfo:Lcom/android/server/vibrator/Vibration$CallerInfo;

    iget-object v0, v0, Lcom/android/server/vibrator/Vibration$CallerInfo;->attrs:Landroid/os/VibrationAttributes;

    invoke-virtual {v0}, Landroid/os/VibrationAttributes;->getUsage()I

    move-result v0

    .line 1220
    .local v0, "usage":I
    if-nez v0, :cond_15

    .line 1221
    invoke-virtual {p0}, Lcom/android/server/vibrator/Vibration;->isRepeating()Z

    move-result v1

    if-eqz v1, :cond_13

    .line 1222
    const/16 v0, 0x21

    goto :goto_15

    .line 1224
    :cond_13
    const/16 v0, 0x12

    .line 1228
    :cond_15
    :goto_15
    sparse-switch v0, :sswitch_data_24

    .line 1244
    const/4 v1, 0x0

    return v1

    .line 1237
    :sswitch_1a
    const/4 v1, 0x2

    return v1

    .line 1234
    :sswitch_1c
    const/4 v1, 0x3

    return v1

    .line 1240
    :sswitch_1e
    const/4 v1, 0x1

    return v1

    .line 1230
    :sswitch_20
    const/4 v1, 0x5

    return v1

    .line 1232
    :sswitch_22
    const/4 v1, 0x4

    return v1

    :sswitch_data_24
    .sparse-switch
        0x11 -> :sswitch_22
        0x21 -> :sswitch_20
        0x22 -> :sswitch_1e
        0x31 -> :sswitch_1c
        0x32 -> :sswitch_1e
        0x41 -> :sswitch_1a
        0x42 -> :sswitch_1a
    .end sparse-switch
.end method

.method public static hasApeFace(Landroid/content/Context;)Z
    .registers 5
    .param p0, "context"    # Landroid/content/Context;

    .line 502
    const-string v0, "hasFeature"

    const/4 v1, 0x0

    .line 504
    .local v1, "hasFace":Z
    :try_start_3
    invoke-static {p0, v0}, Lcom/android/server/vibrator/VibratorManagerService;->getFaceBundle(Landroid/content/Context;Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v2

    .line 505
    .local v2, "bundle":Landroid/os/Bundle;
    if-eqz v2, :cond_11

    .line 506
    invoke-virtual {v2, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_d} :catch_f

    move v1, v0

    goto :goto_11

    .line 508
    .end local v2    # "bundle":Landroid/os/Bundle;
    :catch_f
    move-exception v0

    goto :goto_12

    .line 510
    :cond_11
    :goto_11
    goto :goto_1a

    .line 508
    :goto_12
    nop

    .line 509
    .local v0, "e":Ljava/lang/Exception;
    const-string v2, "VibratorManagerService"

    const-string v3, "hasApeFace Exception"

    invoke-static {v2, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 511
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_1a
    return v1
.end method

.method private hasPermission(Ljava/lang/String;)Z
    .registers 3
    .param p1, "permission"    # Ljava/lang/String;

    .line 1515
    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method private initCameraListener()V
    .registers 4

    .line 304
    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mContext:Landroid/content/Context;

    const-string v1, "camera"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/camera2/CameraManager;

    .line 305
    .local v0, "cameraManager":Landroid/hardware/camera2/CameraManager;
    iget-object v1, p0, Lcom/android/server/vibrator/VibratorManagerService;->mCameraAvailabilityCallback:Landroid/hardware/camera2/CameraManager$AvailabilityCallback;

    iget-object v2, p0, Lcom/android/server/vibrator/VibratorManagerService;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1, v2}, Landroid/hardware/camera2/CameraManager;->registerAvailabilityCallback(Landroid/hardware/camera2/CameraManager$AvailabilityCallback;Landroid/os/Handler;)V

    .line 306
    return-void
.end method

.method private static isEffectValid(Landroid/os/CombinedVibration;)Z
    .registers 5
    .param p0, "effect"    # Landroid/os/CombinedVibration;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 1365
    const/4 v0, 0x0

    const-string v1, "VibratorManagerService"

    if-nez p0, :cond_b

    .line 1366
    const-string v2, "effect must not be null"

    invoke-static {v1, v2}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 1367
    return v0

    .line 1370
    :cond_b
    :try_start_b
    invoke-virtual {p0}, Landroid/os/CombinedVibration;->validate()V
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_e} :catch_11

    .line 1374
    nop

    .line 1375
    const/4 v0, 0x1

    return v0

    .line 1371
    :catch_11
    move-exception v2

    .line 1372
    .local v2, "e":Ljava/lang/Exception;
    const-string v3, "Encountered issue when verifying CombinedVibrationEffect."

    invoke-static {v1, v3, v2}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1373
    return v0
.end method

.method public static isLocked(Landroid/content/Context;)Z
    .registers 3
    .param p0, "context"    # Landroid/content/Context;

    .line 524
    const-string v0, "keyguard"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/KeyguardManager;

    .line 526
    .local v0, "keyguardManager":Landroid/app/KeyguardManager;
    if-nez v0, :cond_c

    .line 527
    const/4 v1, 0x0

    return v1

    .line 530
    :cond_c
    invoke-virtual {v0}, Landroid/app/KeyguardManager;->inKeyguardRestrictedInputMode()Z

    move-result v1

    return v1
.end method

.method private static synthetic lambda$cancelVibrate$2(Landroid/os/vibrator/VibrationEffectSegment;)Z
    .registers 5
    .param p0, "vf"    # Landroid/os/vibrator/VibrationEffectSegment;

    .line 705
    invoke-virtual {p0}, Landroid/os/vibrator/VibrationEffectSegment;->getDuration()J

    move-result-wide v0

    const-wide/16 v2, 0xb4

    cmp-long v0, v0, v2

    if-lez v0, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method private static synthetic lambda$fixupAlwaysOnEffectsLocked$3(Landroid/os/VibrationEffect;Lcom/android/server/vibrator/VibratorController;)Landroid/os/VibrationEffect;
    .registers 2
    .param p0, "syncedEffect"    # Landroid/os/VibrationEffect;
    .param p1, "unused"    # Lcom/android/server/vibrator/VibratorController;

    .line 1458
    return-object p0
.end method

.method private static synthetic lambda$setAlwaysOnEffect$0(ILcom/android/server/vibrator/VibratorController;)V
    .registers 4
    .param p0, "alwaysOnId"    # I
    .param p1, "v"    # Lcom/android/server/vibrator/VibratorController;

    .line 416
    const-wide/16 v0, 0x40

    invoke-virtual {p1, v0, v1}, Lcom/android/server/vibrator/VibratorController;->hasCapability(J)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 417
    const/4 v0, 0x0

    invoke-virtual {p1, p0, v0}, Lcom/android/server/vibrator/VibratorController;->updateAlwaysOn(ILandroid/os/vibrator/PrebakedSegment;)V

    .line 419
    :cond_c
    return-void
.end method

.method private static synthetic lambda$vibrateWithPermissionCheck$1(Landroid/os/vibrator/VibrationEffectSegment;)Z
    .registers 5
    .param p0, "vf"    # Landroid/os/vibrator/VibrationEffectSegment;

    .line 560
    invoke-virtual {p0}, Landroid/os/vibrator/VibrationEffectSegment;->getDuration()J

    move-result-wide v0

    const-wide/16 v2, 0xb4

    cmp-long v0, v0, v2

    if-lez v0, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method private logAndRecordVibration(Lcom/android/server/vibrator/Vibration$DebugInfo;)V
    .registers 5
    .param p1, "info"    # Lcom/android/server/vibrator/Vibration$DebugInfo;

    .line 1045
    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mFrameworkStatsLogger:Lcom/android/server/vibrator/VibratorFrameworkStatsLogger;

    invoke-virtual {p1, v0}, Lcom/android/server/vibrator/Vibration$DebugInfo;->logMetrics(Lcom/android/server/vibrator/VibratorFrameworkStatsLogger;)V

    .line 1046
    iget-object v0, p1, Lcom/android/server/vibrator/Vibration$DebugInfo;->mCallerInfo:Lcom/android/server/vibrator/Vibration$CallerInfo;

    iget v0, v0, Lcom/android/server/vibrator/Vibration$CallerInfo;->uid:I

    iget-object v1, p1, Lcom/android/server/vibrator/Vibration$DebugInfo;->mCallerInfo:Lcom/android/server/vibrator/Vibration$CallerInfo;

    iget-object v1, v1, Lcom/android/server/vibrator/Vibration$CallerInfo;->attrs:Landroid/os/VibrationAttributes;

    iget-object v2, p1, Lcom/android/server/vibrator/Vibration$DebugInfo;->mStatus:Lcom/android/server/vibrator/Vibration$Status;

    invoke-direct {p0, v0, v1, v2}, Lcom/android/server/vibrator/VibratorManagerService;->logVibrationStatus(ILandroid/os/VibrationAttributes;Lcom/android/server/vibrator/Vibration$Status;)V

    .line 1047
    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibratorManagerRecords:Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerRecords;

    invoke-virtual {v0, p1}, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerRecords;->record(Lcom/android/server/vibrator/Vibration$DebugInfo;)V

    .line 1048
    return-void
.end method

.method private logVibrationStatus(ILandroid/os/VibrationAttributes;Lcom/android/server/vibrator/Vibration$Status;)V
    .registers 7
    .param p1, "uid"    # I
    .param p2, "attrs"    # Landroid/os/VibrationAttributes;
    .param p3, "status"    # Lcom/android/server/vibrator/Vibration$Status;

    .line 1052
    sget-object v0, Lcom/android/server/vibrator/VibratorManagerService$3;->$SwitchMap$com$android$server$vibrator$Vibration$Status:[I

    invoke-virtual {p3}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const-string v1, "VibratorManagerService"

    packed-switch v0, :pswitch_data_46

    goto :goto_45

    .line 1087
    :pswitch_e
    goto :goto_45

    .line 1081
    :pswitch_f
    goto :goto_45

    .line 1075
    :pswitch_10
    goto :goto_45

    .line 1070
    :pswitch_11
    goto :goto_45

    .line 1064
    :pswitch_12
    goto :goto_45

    .line 1058
    :pswitch_13
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Would be an error: vibrate from uid "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1059
    goto :goto_45

    .line 1054
    :pswitch_28
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Ignoring incoming vibration as process with uid= "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " is background, attrs= "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1056
    nop

    .line 1094
    :goto_45
    return-void

    :pswitch_data_46
    .packed-switch 0x1
        :pswitch_28
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
    .end packed-switch
.end method

.method static native nativeCancelSynced(J)V
.end method

.method static native nativeGetCapabilities(J)J
.end method

.method static native nativeGetFinalizer()J
.end method

.method static native nativeGetVibratorIds(J)[I
.end method

.method static native nativeInit(Lcom/android/server/vibrator/VibratorManagerService$OnSyncedVibrationCompleteListener;)J
.end method

.method static native nativePrepareSynced(J[I)Z
.end method

.method static native nativeTriggerSynced(JJ)Z
.end method

.method private onAllVibratorsLocked(Ljava/util/function/Consumer;)V
    .registers 4
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Lcom/android/server/vibrator/VibratorController;",
            ">;)V"
        }
    .end annotation

    .line 1531
    .local p1, "consumer":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Lcom/android/server/vibrator/VibratorController;>;"
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    iget-object v1, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrators:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_17

    .line 1532
    iget-object v1, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrators:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/vibrator/VibratorController;

    invoke-interface {p1, v1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 1531
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_17
    nop

    .line 1534
    .end local v0    # "i":I
    return-void
.end method

.method private onSyncedVibrationComplete(J)V
    .registers 6
    .param p1, "vibrationId"    # J

    .line 1116
    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1117
    :try_start_3
    iget-object v1, p0, Lcom/android/server/vibrator/VibratorManagerService;->mCurrentVibration:Lcom/android/server/vibrator/VibrationStepConductor;

    if-eqz v1, :cond_1b

    iget-object v1, p0, Lcom/android/server/vibrator/VibratorManagerService;->mCurrentVibration:Lcom/android/server/vibrator/VibrationStepConductor;

    .line 1118
    invoke-virtual {v1}, Lcom/android/server/vibrator/VibrationStepConductor;->getVibration()Lcom/android/server/vibrator/HalVibration;

    move-result-object v1

    iget-wide v1, v1, Lcom/android/server/vibrator/Vibration;->id:J

    cmp-long v1, v1, p1

    if-nez v1, :cond_1b

    .line 1122
    iget-object v1, p0, Lcom/android/server/vibrator/VibratorManagerService;->mCurrentVibration:Lcom/android/server/vibrator/VibrationStepConductor;

    invoke-virtual {v1}, Lcom/android/server/vibrator/VibrationStepConductor;->notifySyncedVibrationComplete()V

    goto :goto_1b

    .line 1124
    :catchall_19
    move-exception v1

    goto :goto_1d

    :cond_1b
    :goto_1b
    monitor-exit v0

    .line 1125
    return-void

    .line 1124
    :goto_1d
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_3 .. :try_end_1e} :catchall_19

    throw v1
.end method

.method private onVibrationComplete(IJ)V
    .registers 7
    .param p1, "vibratorId"    # I
    .param p2, "vibrationId"    # J

    .line 1128
    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1129
    :try_start_3
    iget-object v1, p0, Lcom/android/server/vibrator/VibratorManagerService;->mCurrentVibration:Lcom/android/server/vibrator/VibrationStepConductor;

    if-eqz v1, :cond_1b

    iget-object v1, p0, Lcom/android/server/vibrator/VibratorManagerService;->mCurrentVibration:Lcom/android/server/vibrator/VibrationStepConductor;

    .line 1130
    invoke-virtual {v1}, Lcom/android/server/vibrator/VibrationStepConductor;->getVibration()Lcom/android/server/vibrator/HalVibration;

    move-result-object v1

    iget-wide v1, v1, Lcom/android/server/vibrator/Vibration;->id:J

    cmp-long v1, v1, p2

    if-nez v1, :cond_1b

    .line 1135
    iget-object v1, p0, Lcom/android/server/vibrator/VibratorManagerService;->mCurrentVibration:Lcom/android/server/vibrator/VibrationStepConductor;

    invoke-virtual {v1, p1}, Lcom/android/server/vibrator/VibrationStepConductor;->notifyVibratorComplete(I)V

    goto :goto_1b

    .line 1137
    :catchall_19
    move-exception v1

    goto :goto_1d

    :cond_1b
    :goto_1b
    monitor-exit v0

    .line 1138
    return-void

    .line 1137
    :goto_1d
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_3 .. :try_end_1e} :catchall_19

    throw v1
.end method

.method private reportFinishedVibrationLocked(Lcom/android/server/vibrator/Vibration$EndInfo;)V
    .registers 6
    .param p1, "vibrationEndInfo"    # Lcom/android/server/vibrator/Vibration$EndInfo;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .line 1098
    const-string v0, "reportFinishVibrationLocked"

    const-wide/32 v1, 0x800000

    invoke-static {v1, v2, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 1099
    const-string v0, "vibration"

    const/4 v3, 0x0

    invoke-static {v1, v2, v0, v3}, Landroid/os/Trace;->asyncTraceEnd(JLjava/lang/String;I)V

    .line 1101
    :try_start_e
    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mCurrentVibration:Lcom/android/server/vibrator/VibrationStepConductor;

    invoke-virtual {v0}, Lcom/android/server/vibrator/VibrationStepConductor;->getVibration()Lcom/android/server/vibrator/HalVibration;

    move-result-object v0

    .line 1108
    .local v0, "vib":Lcom/android/server/vibrator/HalVibration;
    invoke-direct {p0, v0, p1, v3}, Lcom/android/server/vibrator/VibratorManagerService;->endVibrationLocked(Lcom/android/server/vibrator/HalVibration;Lcom/android/server/vibrator/Vibration$EndInfo;Z)V

    .line 1109
    iget-object v3, v0, Lcom/android/server/vibrator/Vibration;->callerInfo:Lcom/android/server/vibrator/Vibration$CallerInfo;

    invoke-direct {p0, v3}, Lcom/android/server/vibrator/VibratorManagerService;->finishAppOpModeLocked(Lcom/android/server/vibrator/Vibration$CallerInfo;)V
    :try_end_1c
    .catchall {:try_start_e .. :try_end_1c} :catchall_21

    .line 1111
    .end local v0    # "vib":Lcom/android/server/vibrator/HalVibration;
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 1112
    nop

    .line 1113
    return-void

    .line 1111
    :catchall_21
    move-exception v0

    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 1112
    throw v0
.end method

.method private setExternalControl(ZLcom/android/server/vibrator/VibrationStats;)V
    .registers 5
    .param p1, "externalControl"    # Z
    .param p2, "vibrationStats"    # Lcom/android/server/vibrator/VibrationStats;

    .line 912
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    iget-object v1, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrators:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_1a

    .line 913
    iget-object v1, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrators:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/vibrator/VibratorController;

    invoke-virtual {v1, p1}, Lcom/android/server/vibrator/VibratorController;->setExternalControl(Z)V

    .line 914
    invoke-virtual {p2}, Lcom/android/server/vibrator/VibrationStats;->reportSetExternalControl()V

    .line 912
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1a
    nop

    .line 916
    .end local v0    # "i":I
    return-void
.end method

.method private shouldCancelOnScreenOffLocked(Lcom/android/server/vibrator/VibrationStepConductor;)Z
    .registers 7
    .param p1, "conductor"    # Lcom/android/server/vibrator/VibrationStepConductor;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .line 1521
    if-nez p1, :cond_4

    .line 1522
    const/4 v0, 0x0

    return v0

    .line 1524
    :cond_4
    invoke-virtual {p1}, Lcom/android/server/vibrator/VibrationStepConductor;->getVibration()Lcom/android/server/vibrator/HalVibration;

    move-result-object v0

    .line 1525
    .local v0, "vib":Lcom/android/server/vibrator/HalVibration;
    iget-object v1, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrationSettings:Lcom/android/server/vibrator/VibrationSettings;

    iget-object v2, v0, Lcom/android/server/vibrator/Vibration;->callerInfo:Lcom/android/server/vibrator/Vibration$CallerInfo;

    iget-object v3, v0, Lcom/android/server/vibrator/Vibration;->stats:Lcom/android/server/vibrator/VibrationStats;

    .line 1526
    invoke-virtual {v3}, Lcom/android/server/vibrator/VibrationStats;->getCreateUptimeMillis()J

    move-result-wide v3

    .line 1525
    invoke-virtual {v1, v2, v3, v4}, Lcom/android/server/vibrator/VibrationSettings;->shouldCancelVibrationOnScreenOff(Lcom/android/server/vibrator/Vibration$CallerInfo;J)Z

    move-result v1

    return v1
.end method

.method private shouldCancelVibration(Landroid/os/VibrationAttributes;I)Z
    .registers 7
    .param p1, "attrs"    # Landroid/os/VibrationAttributes;
    .param p2, "usageFilter"    # I

    .line 1297
    invoke-virtual {p1}, Landroid/os/VibrationAttributes;->getUsage()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_10

    .line 1300
    if-eqz p2, :cond_d

    const/4 v0, -0x1

    if-ne p2, v0, :cond_e

    :cond_d
    goto :goto_f

    :cond_e
    move v1, v2

    :goto_f
    return v1

    .line 1303
    :cond_10
    invoke-virtual {p1}, Landroid/os/VibrationAttributes;->getUsage()I

    move-result v0

    and-int/2addr v0, p2

    invoke-virtual {p1}, Landroid/os/VibrationAttributes;->getUsage()I

    move-result v3

    if-ne v0, v3, :cond_1c

    goto :goto_1d

    :cond_1c
    move v1, v2

    :goto_1d
    return v1
.end method

.method private shouldCancelVibration(Lcom/android/server/vibrator/HalVibration;ILandroid/os/IBinder;)Z
    .registers 5
    .param p1, "vib"    # Lcom/android/server/vibrator/HalVibration;
    .param p2, "usageFilter"    # I
    .param p3, "token"    # Landroid/os/IBinder;

    .line 1285
    iget-object v0, p1, Lcom/android/server/vibrator/Vibration;->callerToken:Landroid/os/IBinder;

    if-ne v0, p3, :cond_10

    iget-object v0, p1, Lcom/android/server/vibrator/Vibration;->callerInfo:Lcom/android/server/vibrator/Vibration$CallerInfo;

    iget-object v0, v0, Lcom/android/server/vibrator/Vibration$CallerInfo;->attrs:Landroid/os/VibrationAttributes;

    invoke-direct {p0, v0, p2}, Lcom/android/server/vibrator/VibratorManagerService;->shouldCancelVibration(Landroid/os/VibrationAttributes;I)Z

    move-result v0

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    return v0
.end method

.method private static shouldIgnoreVibrationForOngoing(Lcom/android/server/vibrator/Vibration;Lcom/android/server/vibrator/Vibration;)Lcom/android/server/vibrator/Vibration$EndInfo;
    .registers 7
    .param p0, "newVibration"    # Lcom/android/server/vibrator/Vibration;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1, "ongoingVibration"    # Lcom/android/server/vibrator/Vibration;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 1186
    invoke-static {p0}, Lcom/android/server/vibrator/VibratorManagerService;->getVibrationImportance(Lcom/android/server/vibrator/Vibration;)I

    move-result v0

    .line 1187
    .local v0, "newVibrationImportance":I
    invoke-static {p1}, Lcom/android/server/vibrator/VibratorManagerService;->getVibrationImportance(Lcom/android/server/vibrator/Vibration;)I

    move-result v1

    .line 1189
    .local v1, "ongoingVibrationImportance":I
    const/4 v2, 0x0

    if-le v0, v1, :cond_c

    .line 1191
    return-object v2

    .line 1194
    :cond_c
    if-le v1, v0, :cond_18

    .line 1196
    new-instance v2, Lcom/android/server/vibrator/Vibration$EndInfo;

    sget-object v3, Lcom/android/server/vibrator/Vibration$Status;->IGNORED_FOR_HIGHER_IMPORTANCE:Lcom/android/server/vibrator/Vibration$Status;

    iget-object v4, p1, Lcom/android/server/vibrator/Vibration;->callerInfo:Lcom/android/server/vibrator/Vibration$CallerInfo;

    invoke-direct {v2, v3, v4}, Lcom/android/server/vibrator/Vibration$EndInfo;-><init>(Lcom/android/server/vibrator/Vibration$Status;Lcom/android/server/vibrator/Vibration$CallerInfo;)V

    return-object v2

    .line 1201
    :cond_18
    invoke-virtual {p1}, Lcom/android/server/vibrator/Vibration;->isRepeating()Z

    move-result v3

    if-eqz v3, :cond_2e

    invoke-virtual {p0}, Lcom/android/server/vibrator/Vibration;->isRepeating()Z

    move-result v3

    if-nez v3, :cond_2e

    .line 1203
    new-instance v2, Lcom/android/server/vibrator/Vibration$EndInfo;

    sget-object v3, Lcom/android/server/vibrator/Vibration$Status;->IGNORED_FOR_ONGOING:Lcom/android/server/vibrator/Vibration$Status;

    iget-object v4, p1, Lcom/android/server/vibrator/Vibration;->callerInfo:Lcom/android/server/vibrator/Vibration$CallerInfo;

    invoke-direct {v2, v3, v4}, Lcom/android/server/vibrator/Vibration$EndInfo;-><init>(Lcom/android/server/vibrator/Vibration$Status;Lcom/android/server/vibrator/Vibration$CallerInfo;)V

    return-object v2

    .line 1208
    :cond_2e
    return-object v2
.end method

.method private shouldIgnoreVibrationForOngoingLocked(Lcom/android/server/vibrator/Vibration;)Lcom/android/server/vibrator/Vibration$EndInfo;
    .registers 5
    .param p1, "vib"    # Lcom/android/server/vibrator/Vibration;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .line 1148
    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mCurrentExternalVibration:Lcom/android/server/vibrator/VibratorManagerService$ExternalVibrationHolder;

    if-eqz v0, :cond_b

    .line 1149
    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mCurrentExternalVibration:Lcom/android/server/vibrator/VibratorManagerService$ExternalVibrationHolder;

    invoke-static {p1, v0}, Lcom/android/server/vibrator/VibratorManagerService;->shouldIgnoreVibrationForOngoing(Lcom/android/server/vibrator/Vibration;Lcom/android/server/vibrator/Vibration;)Lcom/android/server/vibrator/Vibration$EndInfo;

    move-result-object v0

    return-object v0

    .line 1152
    :cond_b
    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mNextVibration:Lcom/android/server/vibrator/VibrationStepConductor;

    if-eqz v0, :cond_1c

    .line 1153
    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mNextVibration:Lcom/android/server/vibrator/VibrationStepConductor;

    .line 1154
    invoke-virtual {v0}, Lcom/android/server/vibrator/VibrationStepConductor;->getVibration()Lcom/android/server/vibrator/HalVibration;

    move-result-object v0

    .line 1153
    invoke-static {p1, v0}, Lcom/android/server/vibrator/VibratorManagerService;->shouldIgnoreVibrationForOngoing(Lcom/android/server/vibrator/Vibration;Lcom/android/server/vibrator/Vibration;)Lcom/android/server/vibrator/Vibration$EndInfo;

    move-result-object v0

    .line 1155
    .local v0, "vibrationEndInfo":Lcom/android/server/vibrator/Vibration$EndInfo;
    if-eqz v0, :cond_1c

    .line 1158
    return-object v0

    .line 1162
    .end local v0    # "vibrationEndInfo":Lcom/android/server/vibrator/Vibration$EndInfo;
    :cond_1c
    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mCurrentVibration:Lcom/android/server/vibrator/VibrationStepConductor;

    const/4 v1, 0x0

    if-eqz v0, :cond_3c

    .line 1163
    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mCurrentVibration:Lcom/android/server/vibrator/VibrationStepConductor;

    invoke-virtual {v0}, Lcom/android/server/vibrator/VibrationStepConductor;->getVibration()Lcom/android/server/vibrator/HalVibration;

    move-result-object v0

    .line 1164
    .local v0, "currentVibration":Lcom/android/server/vibrator/HalVibration;
    invoke-virtual {v0}, Lcom/android/server/vibrator/HalVibration;->hasEnded()Z

    move-result v2

    if-nez v2, :cond_35

    iget-object v2, p0, Lcom/android/server/vibrator/VibratorManagerService;->mCurrentVibration:Lcom/android/server/vibrator/VibrationStepConductor;

    invoke-virtual {v2}, Lcom/android/server/vibrator/VibrationStepConductor;->wasNotifiedToCancel()Z

    move-result v2

    if-eqz v2, :cond_36

    :cond_35
    goto :goto_3b

    .line 1170
    :cond_36
    invoke-static {p1, v0}, Lcom/android/server/vibrator/VibratorManagerService;->shouldIgnoreVibrationForOngoing(Lcom/android/server/vibrator/Vibration;Lcom/android/server/vibrator/Vibration;)Lcom/android/server/vibrator/Vibration$EndInfo;

    move-result-object v1

    return-object v1

    .line 1167
    :goto_3b
    return-object v1

    .line 1173
    .end local v0    # "currentVibration":Lcom/android/server/vibrator/HalVibration;
    :cond_3c
    return-object v1
.end method

.method private shouldIgnoreVibrationLocked(Lcom/android/server/vibrator/Vibration$CallerInfo;)Lcom/android/server/vibrator/Vibration$EndInfo;
    .registers 6
    .param p1, "callerInfo"    # Lcom/android/server/vibrator/Vibration$CallerInfo;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .line 1256
    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrationSettings:Lcom/android/server/vibrator/VibrationSettings;

    invoke-virtual {v0, p1}, Lcom/android/server/vibrator/VibrationSettings;->shouldIgnoreVibration(Lcom/android/server/vibrator/Vibration$CallerInfo;)Lcom/android/server/vibrator/Vibration$Status;

    move-result-object v0

    .line 1257
    .local v0, "statusFromSettings":Lcom/android/server/vibrator/Vibration$Status;
    if-eqz v0, :cond_e

    .line 1258
    new-instance v1, Lcom/android/server/vibrator/Vibration$EndInfo;

    invoke-direct {v1, v0}, Lcom/android/server/vibrator/Vibration$EndInfo;-><init>(Lcom/android/server/vibrator/Vibration$Status;)V

    return-object v1

    .line 1261
    :cond_e
    invoke-direct {p0, p1}, Lcom/android/server/vibrator/VibratorManagerService;->checkAppOpModeLocked(Lcom/android/server/vibrator/Vibration$CallerInfo;)I

    move-result v1

    .line 1262
    .local v1, "mode":I
    if-eqz v1, :cond_27

    .line 1263
    const/4 v2, 0x2

    if-ne v1, v2, :cond_1f

    .line 1266
    new-instance v2, Lcom/android/server/vibrator/Vibration$EndInfo;

    sget-object v3, Lcom/android/server/vibrator/Vibration$Status;->IGNORED_ERROR_APP_OPS:Lcom/android/server/vibrator/Vibration$Status;

    invoke-direct {v2, v3}, Lcom/android/server/vibrator/Vibration$EndInfo;-><init>(Lcom/android/server/vibrator/Vibration$Status;)V

    return-object v2

    .line 1268
    :cond_1f
    new-instance v2, Lcom/android/server/vibrator/Vibration$EndInfo;

    sget-object v3, Lcom/android/server/vibrator/Vibration$Status;->IGNORED_APP_OPS:Lcom/android/server/vibrator/Vibration$Status;

    invoke-direct {v2, v3}, Lcom/android/server/vibrator/Vibration$EndInfo;-><init>(Lcom/android/server/vibrator/Vibration$Status;)V

    return-object v2

    .line 1272
    :cond_27
    const/4 v2, 0x0

    return-object v2
.end method

.method private startAppOpModeLocked(Lcom/android/server/vibrator/Vibration$CallerInfo;)I
    .registers 6
    .param p1, "callerInfo"    # Lcom/android/server/vibrator/Vibration$CallerInfo;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .line 1327
    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mAppOps:Landroid/app/AppOpsManager;

    iget v1, p1, Lcom/android/server/vibrator/Vibration$CallerInfo;->uid:I

    iget-object v2, p1, Lcom/android/server/vibrator/Vibration$CallerInfo;->opPkg:Ljava/lang/String;

    .line 1328
    const/4 v3, 0x3

    invoke-virtual {v0, v3, v1, v2}, Landroid/app/AppOpsManager;->startOpNoThrow(IILjava/lang/String;)I

    move-result v0

    iget-object v1, p1, Lcom/android/server/vibrator/Vibration$CallerInfo;->attrs:Landroid/os/VibrationAttributes;

    .line 1327
    invoke-direct {p0, v0, v1}, Lcom/android/server/vibrator/VibratorManagerService;->fixupAppOpModeLocked(ILandroid/os/VibrationAttributes;)I

    move-result v0

    return v0
.end method

.method private startVibrationLocked(Lcom/android/server/vibrator/HalVibration;)Lcom/android/server/vibrator/Vibration$EndInfo;
    .registers 8
    .param p1, "vib"    # Lcom/android/server/vibrator/HalVibration;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .line 940
    const-string v0, "startVibrationLocked"

    const-wide/32 v1, 0x800000

    invoke-static {v1, v2, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 942
    :try_start_8
    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mInputDeviceDelegate:Lcom/android/server/vibrator/InputDeviceDelegate;

    invoke-virtual {v0}, Lcom/android/server/vibrator/InputDeviceDelegate;->isAvailable()Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 943
    invoke-direct {p0, p1}, Lcom/android/server/vibrator/VibratorManagerService;->startVibrationOnInputDevicesLocked(Lcom/android/server/vibrator/HalVibration;)Lcom/android/server/vibrator/Vibration$EndInfo;

    move-result-object v0
    :try_end_14
    .catchall {:try_start_8 .. :try_end_14} :catchall_18

    .line 960
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 943
    return-object v0

    .line 960
    :catchall_18
    move-exception v0

    goto :goto_3e

    .line 946
    :cond_1a
    :try_start_1a
    invoke-direct {p0, p1}, Lcom/android/server/vibrator/VibratorManagerService;->createVibrationStepConductor(Lcom/android/server/vibrator/HalVibration;)Lcom/android/server/vibrator/VibrationStepConductor;

    move-result-object v0

    .line 948
    .local v0, "conductor":Lcom/android/server/vibrator/VibrationStepConductor;
    iget-object v3, p0, Lcom/android/server/vibrator/VibratorManagerService;->mCurrentVibration:Lcom/android/server/vibrator/VibrationStepConductor;

    if-nez v3, :cond_2a

    .line 949
    invoke-direct {p0, v0}, Lcom/android/server/vibrator/VibratorManagerService;->startVibrationOnThreadLocked(Lcom/android/server/vibrator/VibrationStepConductor;)Lcom/android/server/vibrator/Vibration$EndInfo;

    move-result-object v3
    :try_end_26
    .catchall {:try_start_1a .. :try_end_26} :catchall_18

    .line 960
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 949
    return-object v3

    .line 955
    :cond_2a
    :try_start_2a
    new-instance v3, Lcom/android/server/vibrator/Vibration$EndInfo;

    sget-object v4, Lcom/android/server/vibrator/Vibration$Status;->IGNORED_SUPERSEDED:Lcom/android/server/vibrator/Vibration$Status;

    iget-object v5, p1, Lcom/android/server/vibrator/Vibration;->callerInfo:Lcom/android/server/vibrator/Vibration$CallerInfo;

    invoke-direct {v3, v4, v5}, Lcom/android/server/vibrator/Vibration$EndInfo;-><init>(Lcom/android/server/vibrator/Vibration$Status;Lcom/android/server/vibrator/Vibration$CallerInfo;)V

    invoke-direct {p0, v3}, Lcom/android/server/vibrator/VibratorManagerService;->clearNextVibrationLocked(Lcom/android/server/vibrator/Vibration$EndInfo;)V

    .line 957
    iput-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mNextVibration:Lcom/android/server/vibrator/VibrationStepConductor;
    :try_end_38
    .catchall {:try_start_2a .. :try_end_38} :catchall_18

    .line 958
    nop

    .line 960
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 958
    const/4 v1, 0x0

    return-object v1

    .line 960
    .end local v0    # "conductor":Lcom/android/server/vibrator/VibrationStepConductor;
    :goto_3e
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 961
    throw v0
.end method

.method private startVibrationOnInputDevicesLocked(Lcom/android/server/vibrator/HalVibration;)Lcom/android/server/vibrator/Vibration$EndInfo;
    .registers 5
    .param p1, "vib"    # Lcom/android/server/vibrator/HalVibration;

    .line 1032
    iget-object v0, p1, Lcom/android/server/vibrator/Vibration;->callerInfo:Lcom/android/server/vibrator/Vibration$CallerInfo;

    iget-object v0, v0, Lcom/android/server/vibrator/Vibration$CallerInfo;->attrs:Landroid/os/VibrationAttributes;

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/os/VibrationAttributes;->isFlagSet(I)Z

    move-result v0

    if-nez v0, :cond_12

    .line 1035
    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrationScaler:Lcom/android/server/vibrator/VibrationScaler;

    invoke-virtual {p1, v0}, Lcom/android/server/vibrator/HalVibration;->scaleEffects(Lcom/android/server/vibrator/VibrationScaler;)V

    goto :goto_1b

    .line 1037
    :cond_12
    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrationScaler:Lcom/android/server/vibrator/VibrationScaler;

    invoke-virtual {v0}, Lcom/android/server/vibrator/VibrationScaler;->getDefaultVibrationAmplitude()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/android/server/vibrator/HalVibration;->resolveEffects(I)V

    .line 1039
    :goto_1b
    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mInputDeviceDelegate:Lcom/android/server/vibrator/InputDeviceDelegate;

    iget-object v1, p1, Lcom/android/server/vibrator/Vibration;->callerInfo:Lcom/android/server/vibrator/Vibration$CallerInfo;

    invoke-virtual {p1}, Lcom/android/server/vibrator/HalVibration;->getEffectToPlay()Landroid/os/CombinedVibration;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/android/server/vibrator/InputDeviceDelegate;->vibrateIfAvailable(Lcom/android/server/vibrator/Vibration$CallerInfo;Landroid/os/CombinedVibration;)Z

    .line 1041
    new-instance v0, Lcom/android/server/vibrator/Vibration$EndInfo;

    sget-object v1, Lcom/android/server/vibrator/Vibration$Status;->FORWARDED_TO_INPUT_DEVICES:Lcom/android/server/vibrator/Vibration$Status;

    invoke-direct {v0, v1}, Lcom/android/server/vibrator/Vibration$EndInfo;-><init>(Lcom/android/server/vibrator/Vibration$Status;)V

    return-object v0
.end method

.method private startVibrationOnThreadLocked(Lcom/android/server/vibrator/VibrationStepConductor;)Lcom/android/server/vibrator/Vibration$EndInfo;
    .registers 9
    .param p1, "conductor"    # Lcom/android/server/vibrator/VibrationStepConductor;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .line 967
    const-string v0, "startVibrationThreadLocked"

    const-wide/32 v1, 0x800000

    invoke-static {v1, v2, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 969
    :try_start_8
    invoke-virtual {p1}, Lcom/android/server/vibrator/VibrationStepConductor;->getVibration()Lcom/android/server/vibrator/HalVibration;

    move-result-object v0

    .line 970
    .local v0, "vib":Lcom/android/server/vibrator/HalVibration;
    iget-object v3, v0, Lcom/android/server/vibrator/Vibration;->callerInfo:Lcom/android/server/vibrator/Vibration$CallerInfo;

    invoke-direct {p0, v3}, Lcom/android/server/vibrator/VibratorManagerService;->startAppOpModeLocked(Lcom/android/server/vibrator/Vibration$CallerInfo;)I

    move-result v3

    .line 971
    .local v3, "mode":I
    packed-switch v3, :pswitch_data_70

    .line 987
    :pswitch_15
    new-instance v4, Lcom/android/server/vibrator/Vibration$EndInfo;

    sget-object v5, Lcom/android/server/vibrator/Vibration$Status;->IGNORED_APP_OPS:Lcom/android/server/vibrator/Vibration$Status;

    invoke-direct {v4, v5}, Lcom/android/server/vibrator/Vibration$EndInfo;-><init>(Lcom/android/server/vibrator/Vibration$Status;)V
    :try_end_1c
    .catchall {:try_start_8 .. :try_end_1c} :catchall_20

    .line 990
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 987
    return-object v4

    .line 990
    .end local v0    # "vib":Lcom/android/server/vibrator/HalVibration;
    .end local v3    # "mode":I
    :catchall_20
    move-exception v0

    goto :goto_6c

    .line 983
    .restart local v0    # "vib":Lcom/android/server/vibrator/HalVibration;
    .restart local v3    # "mode":I
    :pswitch_22
    :try_start_22
    const-string v4, "VibratorManagerService"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Start AppOpsManager operation errored for uid "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v0, Lcom/android/server/vibrator/Vibration;->callerInfo:Lcom/android/server/vibrator/Vibration$CallerInfo;

    iget v6, v6, Lcom/android/server/vibrator/Vibration$CallerInfo;->uid:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 985
    new-instance v4, Lcom/android/server/vibrator/Vibration$EndInfo;

    sget-object v5, Lcom/android/server/vibrator/Vibration$Status;->IGNORED_ERROR_APP_OPS:Lcom/android/server/vibrator/Vibration$Status;

    invoke-direct {v4, v5}, Lcom/android/server/vibrator/Vibration$EndInfo;-><init>(Lcom/android/server/vibrator/Vibration$Status;)V
    :try_end_43
    .catchall {:try_start_22 .. :try_end_43} :catchall_20

    .line 990
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 985
    return-object v4

    .line 973
    :pswitch_47
    :try_start_47
    const-string v4, "vibration"

    const/4 v5, 0x0

    invoke-static {v1, v2, v4, v5}, Landroid/os/Trace;->asyncTraceBegin(JLjava/lang/String;I)V

    .line 975
    iput-object p1, p0, Lcom/android/server/vibrator/VibratorManagerService;->mCurrentVibration:Lcom/android/server/vibrator/VibrationStepConductor;

    .line 976
    iget-object v4, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrationThread:Lcom/android/server/vibrator/VibrationThread;

    iget-object v5, p0, Lcom/android/server/vibrator/VibratorManagerService;->mCurrentVibration:Lcom/android/server/vibrator/VibrationStepConductor;

    invoke-virtual {v4, v5}, Lcom/android/server/vibrator/VibrationThread;->runVibrationOnVibrationThread(Lcom/android/server/vibrator/VibrationStepConductor;)Z

    move-result v4

    const/4 v5, 0x0

    if-nez v4, :cond_67

    .line 978
    iput-object v5, p0, Lcom/android/server/vibrator/VibratorManagerService;->mCurrentVibration:Lcom/android/server/vibrator/VibrationStepConductor;

    .line 979
    new-instance v4, Lcom/android/server/vibrator/Vibration$EndInfo;

    sget-object v5, Lcom/android/server/vibrator/Vibration$Status;->IGNORED_ERROR_SCHEDULING:Lcom/android/server/vibrator/Vibration$Status;

    invoke-direct {v4, v5}, Lcom/android/server/vibrator/Vibration$EndInfo;-><init>(Lcom/android/server/vibrator/Vibration$Status;)V
    :try_end_63
    .catchall {:try_start_47 .. :try_end_63} :catchall_20

    .line 990
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 979
    return-object v4

    .line 981
    :cond_67
    nop

    .line 990
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 981
    return-object v5

    .line 990
    .end local v0    # "vib":Lcom/android/server/vibrator/HalVibration;
    .end local v3    # "mode":I
    :goto_6c
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 991
    throw v0

    :pswitch_data_70
    .packed-switch 0x0
        :pswitch_47
        :pswitch_15
        :pswitch_22
    .end packed-switch
.end method

.method private transformAllVibratorsLocked(Ljava/util/function/Function;)Landroid/util/SparseArray;
    .registers 6
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/function/Function<",
            "Lcom/android/server/vibrator/VibratorController;",
            "TT;>;)",
            "Landroid/util/SparseArray<",
            "TT;>;"
        }
    .end annotation

    .line 1538
    .local p1, "fn":Ljava/util/function/Function;, "Ljava/util/function/Function<Lcom/android/server/vibrator/VibratorController;TT;>;"
    new-instance v0, Landroid/util/SparseArray;

    iget-object v1, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrators:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    invoke-direct {v0, v1}, Landroid/util/SparseArray;-><init>(I)V

    .line 1539
    .local v0, "ret":Landroid/util/SparseArray;, "Landroid/util/SparseArray<TT;>;"
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_c
    iget-object v2, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrators:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_2c

    .line 1540
    iget-object v2, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrators:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    iget-object v3, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrators:Landroid/util/SparseArray;

    invoke-virtual {v3, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/vibrator/VibratorController;

    invoke-interface {p1, v3}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 1539
    add-int/lit8 v1, v1, 0x1

    goto :goto_c

    :cond_2c
    nop

    .line 1542
    .end local v1    # "i":I
    return-object v0
.end method

.method private updateAlwaysOnLocked(Lcom/android/server/vibrator/VibratorManagerService$AlwaysOnVibration;)V
    .registers 8
    .param p1, "vib"    # Lcom/android/server/vibrator/VibratorManagerService$AlwaysOnVibration;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .line 920
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    iget-object v1, p1, Lcom/android/server/vibrator/VibratorManagerService$AlwaysOnVibration;->effects:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_42

    .line 921
    iget-object v1, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrators:Landroid/util/SparseArray;

    iget-object v2, p1, Lcom/android/server/vibrator/VibratorManagerService$AlwaysOnVibration;->effects:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/vibrator/VibratorController;

    .line 922
    .local v1, "vibrator":Lcom/android/server/vibrator/VibratorController;
    iget-object v2, p1, Lcom/android/server/vibrator/VibratorManagerService$AlwaysOnVibration;->effects:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/vibrator/PrebakedSegment;

    .line 923
    .local v2, "effect":Landroid/os/vibrator/PrebakedSegment;
    if-nez v1, :cond_22

    .line 924
    goto :goto_3f

    .line 926
    :cond_22
    iget-object v3, p1, Lcom/android/server/vibrator/VibratorManagerService$AlwaysOnVibration;->callerInfo:Lcom/android/server/vibrator/Vibration$CallerInfo;

    invoke-direct {p0, v3}, Lcom/android/server/vibrator/VibratorManagerService;->shouldIgnoreVibrationLocked(Lcom/android/server/vibrator/Vibration$CallerInfo;)Lcom/android/server/vibrator/Vibration$EndInfo;

    move-result-object v3

    .line 927
    .local v3, "vibrationEndInfo":Lcom/android/server/vibrator/Vibration$EndInfo;
    if-nez v3, :cond_39

    .line 928
    iget-object v4, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrationScaler:Lcom/android/server/vibrator/VibrationScaler;

    iget-object v5, p1, Lcom/android/server/vibrator/VibratorManagerService$AlwaysOnVibration;->callerInfo:Lcom/android/server/vibrator/Vibration$CallerInfo;

    iget-object v5, v5, Lcom/android/server/vibrator/Vibration$CallerInfo;->attrs:Landroid/os/VibrationAttributes;

    invoke-virtual {v5}, Landroid/os/VibrationAttributes;->getUsage()I

    move-result v5

    invoke-virtual {v4, v2, v5}, Lcom/android/server/vibrator/VibrationScaler;->scale(Landroid/os/vibrator/PrebakedSegment;I)Landroid/os/vibrator/PrebakedSegment;

    move-result-object v2

    goto :goto_3a

    .line 931
    :cond_39
    const/4 v2, 0x0

    .line 933
    :goto_3a
    iget v4, p1, Lcom/android/server/vibrator/VibratorManagerService$AlwaysOnVibration;->alwaysOnId:I

    invoke-virtual {v1, v4, v2}, Lcom/android/server/vibrator/VibratorController;->updateAlwaysOn(ILandroid/os/vibrator/PrebakedSegment;)V

    .line 920
    .end local v1    # "vibrator":Lcom/android/server/vibrator/VibratorController;
    .end local v2    # "effect":Landroid/os/vibrator/PrebakedSegment;
    .end local v3    # "vibrationEndInfo":Lcom/android/server/vibrator/Vibration$EndInfo;
    :goto_3f
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_42
    nop

    .line 935
    .end local v0    # "i":I
    return-void
.end method

.method private vibrateInternal(IILjava/lang/String;Landroid/os/CombinedVibration;Landroid/os/VibrationAttributes;Ljava/lang/String;Landroid/os/IBinder;)Lcom/android/server/vibrator/HalVibration;
    .registers 22
    .param p1, "uid"    # I
    .param p2, "deviceId"    # I
    .param p3, "opPkg"    # Ljava/lang/String;
    .param p4, "effect"    # Landroid/os/CombinedVibration;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p5, "attrs"    # Landroid/os/VibrationAttributes;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p6, "reason"    # Ljava/lang/String;
    .param p7, "token"    # Landroid/os/IBinder;

    .line 599
    move-object v1, p0

    move-object/from16 v2, p4

    move-object/from16 v3, p7

    const/4 v0, 0x0

    if-nez v3, :cond_10

    .line 600
    const-string v4, "VibratorManagerService"

    const-string v5, "token must not be null"

    invoke-static {v4, v5}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 601
    return-object v0

    .line 603
    :cond_10
    invoke-direct {p0, p1}, Lcom/android/server/vibrator/VibratorManagerService;->enforceUpdateAppOpsStatsPermission(I)V

    .line 604
    invoke-static/range {p4 .. p4}, Lcom/android/server/vibrator/VibratorManagerService;->isEffectValid(Landroid/os/CombinedVibration;)Z

    move-result v4

    if-nez v4, :cond_1a

    .line 605
    return-object v0

    .line 608
    :cond_1a
    new-instance v0, Lcom/android/server/vibrator/HalVibration;

    new-instance v10, Lcom/android/server/vibrator/Vibration$CallerInfo;

    move-object v4, v10

    move-object/from16 v5, p5

    move v6, p1

    move/from16 v7, p2

    move-object/from16 v8, p3

    move-object/from16 v9, p6

    invoke-direct/range {v4 .. v9}, Lcom/android/server/vibrator/Vibration$CallerInfo;-><init>(Landroid/os/VibrationAttributes;IILjava/lang/String;Ljava/lang/String;)V

    invoke-direct {v0, v3, v2, v10}, Lcom/android/server/vibrator/HalVibration;-><init>(Landroid/os/IBinder;Landroid/os/CombinedVibration;Lcom/android/server/vibrator/Vibration$CallerInfo;)V

    move-object v4, v0

    .line 610
    .local v4, "vib":Lcom/android/server/vibrator/HalVibration;
    invoke-direct {p0, v4, v2}, Lcom/android/server/vibrator/VibratorManagerService;->fillVibrationFallbacks(Lcom/android/server/vibrator/HalVibration;Landroid/os/CombinedVibration;)V

    .line 612
    const/4 v0, 0x4

    invoke-virtual {v5, v0}, Landroid/os/VibrationAttributes;->isFlagSet(I)Z

    move-result v0

    if-eqz v0, :cond_3e

    .line 615
    iget-object v0, v1, Lcom/android/server/vibrator/VibratorManagerService;->mVibrationSettings:Lcom/android/server/vibrator/VibrationSettings;

    invoke-virtual {v0}, Lcom/android/server/vibrator/VibrationSettings;->update()V

    .line 618
    :cond_3e
    iget-object v6, v1, Lcom/android/server/vibrator/VibratorManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v6

    .line 624
    :try_start_41
    iget-object v0, v4, Lcom/android/server/vibrator/Vibration;->callerInfo:Lcom/android/server/vibrator/Vibration$CallerInfo;

    invoke-direct {p0, v0}, Lcom/android/server/vibrator/VibratorManagerService;->shouldIgnoreVibrationLocked(Lcom/android/server/vibrator/Vibration$CallerInfo;)Lcom/android/server/vibrator/Vibration$EndInfo;

    move-result-object v0

    .line 627
    .local v0, "vibrationEndInfo":Lcom/android/server/vibrator/Vibration$EndInfo;
    if-nez v0, :cond_51

    .line 628
    invoke-direct {p0, v4}, Lcom/android/server/vibrator/VibratorManagerService;->shouldIgnoreVibrationForOngoingLocked(Lcom/android/server/vibrator/Vibration;)Lcom/android/server/vibrator/Vibration$EndInfo;

    move-result-object v7

    move-object v0, v7

    goto :goto_52

    .line 672
    .end local v0    # "vibrationEndInfo":Lcom/android/server/vibrator/Vibration$EndInfo;
    :catchall_4f
    move-exception v0

    goto :goto_bc

    .line 627
    .restart local v0    # "vibrationEndInfo":Lcom/android/server/vibrator/Vibration$EndInfo;
    :cond_51
    move-object v7, v0

    .line 632
    .end local v0    # "vibrationEndInfo":Lcom/android/server/vibrator/Vibration$EndInfo;
    .local v7, "vibrationEndInfo":Lcom/android/server/vibrator/Vibration$EndInfo;
    :goto_52
    if-nez v7, :cond_b4

    .line 633
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v8
    :try_end_58
    .catchall {:try_start_41 .. :try_end_58} :catchall_4f

    .line 635
    .local v8, "ident":J
    :try_start_58
    iget-object v0, v1, Lcom/android/server/vibrator/VibratorManagerService;->mCurrentExternalVibration:Lcom/android/server/vibrator/VibratorManagerService$ExternalVibrationHolder;

    const/4 v10, 0x0

    if-eqz v0, :cond_7a

    .line 636
    iget-object v0, v1, Lcom/android/server/vibrator/VibratorManagerService;->mCurrentExternalVibration:Lcom/android/server/vibrator/VibratorManagerService$ExternalVibrationHolder;

    invoke-virtual {v0}, Lcom/android/server/vibrator/VibratorManagerService$ExternalVibrationHolder;->mute()V

    .line 637
    iget-object v0, v4, Lcom/android/server/vibrator/Vibration;->stats:Lcom/android/server/vibrator/VibrationStats;

    iget-object v11, v1, Lcom/android/server/vibrator/VibratorManagerService;->mCurrentExternalVibration:Lcom/android/server/vibrator/VibratorManagerService$ExternalVibrationHolder;

    iget-object v11, v11, Lcom/android/server/vibrator/Vibration;->callerInfo:Lcom/android/server/vibrator/Vibration$CallerInfo;

    invoke-virtual {v0, v11}, Lcom/android/server/vibrator/VibrationStats;->reportInterruptedAnotherVibration(Lcom/android/server/vibrator/Vibration$CallerInfo;)V

    .line 639
    new-instance v0, Lcom/android/server/vibrator/Vibration$EndInfo;

    sget-object v11, Lcom/android/server/vibrator/Vibration$Status;->CANCELLED_SUPERSEDED:Lcom/android/server/vibrator/Vibration$Status;

    iget-object v12, v4, Lcom/android/server/vibrator/Vibration;->callerInfo:Lcom/android/server/vibrator/Vibration$CallerInfo;

    invoke-direct {v0, v11, v12}, Lcom/android/server/vibrator/Vibration$EndInfo;-><init>(Lcom/android/server/vibrator/Vibration$Status;Lcom/android/server/vibrator/Vibration$CallerInfo;)V

    invoke-direct {p0, v0, v10}, Lcom/android/server/vibrator/VibratorManagerService;->endExternalVibrateLocked(Lcom/android/server/vibrator/Vibration$EndInfo;Z)V

    goto :goto_a6

    .line 663
    :catchall_78
    move-exception v0

    goto :goto_af

    .line 643
    :cond_7a
    iget-object v0, v1, Lcom/android/server/vibrator/VibratorManagerService;->mCurrentVibration:Lcom/android/server/vibrator/VibrationStepConductor;

    if-eqz v0, :cond_a6

    .line 644
    iget-object v0, v1, Lcom/android/server/vibrator/VibratorManagerService;->mCurrentVibration:Lcom/android/server/vibrator/VibrationStepConductor;

    invoke-virtual {v0}, Lcom/android/server/vibrator/VibrationStepConductor;->getVibration()Lcom/android/server/vibrator/HalVibration;

    move-result-object v0

    invoke-virtual {v0, v4}, Lcom/android/server/vibrator/HalVibration;->canPipelineWith(Lcom/android/server/vibrator/HalVibration;)Z

    move-result v0

    if-eqz v0, :cond_8b

    goto :goto_a6

    .line 653
    :cond_8b
    iget-object v0, v4, Lcom/android/server/vibrator/Vibration;->stats:Lcom/android/server/vibrator/VibrationStats;

    iget-object v11, v1, Lcom/android/server/vibrator/VibratorManagerService;->mCurrentVibration:Lcom/android/server/vibrator/VibrationStepConductor;

    .line 654
    invoke-virtual {v11}, Lcom/android/server/vibrator/VibrationStepConductor;->getVibration()Lcom/android/server/vibrator/HalVibration;

    move-result-object v11

    iget-object v11, v11, Lcom/android/server/vibrator/Vibration;->callerInfo:Lcom/android/server/vibrator/Vibration$CallerInfo;

    .line 653
    invoke-virtual {v0, v11}, Lcom/android/server/vibrator/VibrationStats;->reportInterruptedAnotherVibration(Lcom/android/server/vibrator/Vibration$CallerInfo;)V

    .line 655
    iget-object v0, v1, Lcom/android/server/vibrator/VibratorManagerService;->mCurrentVibration:Lcom/android/server/vibrator/VibrationStepConductor;

    new-instance v11, Lcom/android/server/vibrator/Vibration$EndInfo;

    sget-object v12, Lcom/android/server/vibrator/Vibration$Status;->CANCELLED_SUPERSEDED:Lcom/android/server/vibrator/Vibration$Status;

    iget-object v13, v4, Lcom/android/server/vibrator/Vibration;->callerInfo:Lcom/android/server/vibrator/Vibration$CallerInfo;

    invoke-direct {v11, v12, v13}, Lcom/android/server/vibrator/Vibration$EndInfo;-><init>(Lcom/android/server/vibrator/Vibration$Status;Lcom/android/server/vibrator/Vibration$CallerInfo;)V

    invoke-virtual {v0, v11, v10}, Lcom/android/server/vibrator/VibrationStepConductor;->notifyCancelled(Lcom/android/server/vibrator/Vibration$EndInfo;Z)V

    .line 661
    :cond_a6
    :goto_a6
    invoke-direct {p0, v4}, Lcom/android/server/vibrator/VibratorManagerService;->startVibrationLocked(Lcom/android/server/vibrator/HalVibration;)Lcom/android/server/vibrator/Vibration$EndInfo;

    move-result-object v0
    :try_end_aa
    .catchall {:try_start_58 .. :try_end_aa} :catchall_78

    move-object v7, v0

    .line 663
    :try_start_ab
    invoke-static {v8, v9}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 664
    goto :goto_b4

    .line 663
    :goto_af
    invoke-static {v8, v9}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 664
    nop

    .end local v4    # "vib":Lcom/android/server/vibrator/HalVibration;
    .end local p0    # "this":Lcom/android/server/vibrator/VibratorManagerService;
    .end local p1    # "uid":I
    .end local p2    # "deviceId":I
    .end local p3    # "opPkg":Ljava/lang/String;
    .end local p4    # "effect":Landroid/os/CombinedVibration;
    .end local p5    # "attrs":Landroid/os/VibrationAttributes;
    .end local p6    # "reason":Ljava/lang/String;
    .end local p7    # "token":Landroid/os/IBinder;
    throw v0

    .line 668
    .end local v8    # "ident":J
    .restart local v4    # "vib":Lcom/android/server/vibrator/HalVibration;
    .restart local p0    # "this":Lcom/android/server/vibrator/VibratorManagerService;
    .restart local p1    # "uid":I
    .restart local p2    # "deviceId":I
    .restart local p3    # "opPkg":Ljava/lang/String;
    .restart local p4    # "effect":Landroid/os/CombinedVibration;
    .restart local p5    # "attrs":Landroid/os/VibrationAttributes;
    .restart local p6    # "reason":Ljava/lang/String;
    .restart local p7    # "token":Landroid/os/IBinder;
    :cond_b4
    :goto_b4
    if-eqz v7, :cond_ba

    .line 669
    const/4 v0, 0x1

    invoke-direct {p0, v4, v7, v0}, Lcom/android/server/vibrator/VibratorManagerService;->endVibrationLocked(Lcom/android/server/vibrator/HalVibration;Lcom/android/server/vibrator/Vibration$EndInfo;Z)V

    .line 671
    :cond_ba
    monitor-exit v6

    return-object v4

    .line 672
    .end local v7    # "vibrationEndInfo":Lcom/android/server/vibrator/Vibration$EndInfo;
    :goto_bc
    monitor-exit v6
    :try_end_bd
    .catchall {:try_start_ab .. :try_end_bd} :catchall_4f

    throw v0
.end method


# virtual methods
.method public cancelVibrate(ILandroid/os/IBinder;)V
    .registers 15
    .param p1, "usageFilter"    # I
    .param p2, "token"    # Landroid/os/IBinder;

    .line 677
    const-string v0, "cancelVibrate"

    const-wide/32 v1, 0x800000

    invoke-static {v1, v2, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 679
    :try_start_8
    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mContext:Landroid/content/Context;

    const-string v3, "android.permission.VIBRATE"

    const-string v4, "cancelVibrate"

    invoke-virtual {v0, v3, v4}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 683
    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0
    :try_end_14
    .catchall {:try_start_8 .. :try_end_14} :catchall_d3

    .line 687
    :try_start_14
    new-instance v3, Lcom/android/server/vibrator/Vibration$EndInfo;

    sget-object v4, Lcom/android/server/vibrator/Vibration$Status;->CANCELLED_BY_USER:Lcom/android/server/vibrator/Vibration$Status;

    invoke-direct {v3, v4}, Lcom/android/server/vibrator/Vibration$EndInfo;-><init>(Lcom/android/server/vibrator/Vibration$Status;)V

    .line 689
    .local v3, "cancelledByUserInfo":Lcom/android/server/vibrator/Vibration$EndInfo;
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v4

    .line 692
    .local v4, "ident":J
    const/4 v6, 0x0

    .line 693
    .local v6, "isLongVibrator":Z
    iget-boolean v7, p0, Lcom/android/server/vibrator/VibratorManagerService;->IS_FACTORY_MODE:Z

    if-nez v7, :cond_62

    .line 694
    iget-object v7, p0, Lcom/android/server/vibrator/VibratorManagerService;->mCurrentVibration:Lcom/android/server/vibrator/VibrationStepConductor;

    if-eqz v7, :cond_62

    .line 695
    iget-object v7, p0, Lcom/android/server/vibrator/VibratorManagerService;->mCurrentVibration:Lcom/android/server/vibrator/VibrationStepConductor;

    invoke-virtual {v7}, Lcom/android/server/vibrator/VibrationStepConductor;->getVibration()Lcom/android/server/vibrator/HalVibration;

    move-result-object v7

    .line 696
    .local v7, "vib":Lcom/android/server/vibrator/HalVibration;
    invoke-virtual {v7}, Lcom/android/server/vibrator/HalVibration;->getEffectToPlay()Landroid/os/CombinedVibration;

    move-result-object v8

    .line 698
    .local v8, "combEffect":Landroid/os/CombinedVibration;
    instance-of v9, v8, Landroid/os/CombinedVibration$Mono;

    if-eqz v9, :cond_62

    .line 699
    move-object v9, v8

    check-cast v9, Landroid/os/CombinedVibration$Mono;

    invoke-virtual {v9}, Landroid/os/CombinedVibration$Mono;->getEffect()Landroid/os/VibrationEffect;

    move-result-object v9

    .line 701
    .local v9, "effect":Landroid/os/VibrationEffect;
    instance-of v10, v9, Landroid/os/VibrationEffect$Composed;

    if-eqz v10, :cond_62

    .line 702
    move-object v10, v9

    check-cast v10, Landroid/os/VibrationEffect$Composed;

    .line 703
    invoke-virtual {v10}, Landroid/os/VibrationEffect$Composed;->getSegments()Ljava/util/List;

    move-result-object v10

    .line 704
    invoke-interface {v10}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v10

    new-instance v11, Lcom/android/server/vibrator/VibratorManagerService$$ExternalSyntheticLambda0;

    invoke-direct {v11}, Lcom/android/server/vibrator/VibratorManagerService$$ExternalSyntheticLambda0;-><init>()V

    .line 705
    invoke-interface {v10, v11}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v10

    .line 706
    invoke-interface {v10}, Ljava/util/stream/Stream;->findAny()Ljava/util/Optional;

    move-result-object v10

    .line 708
    .local v10, "anyEffect":Ljava/util/Optional;, "Ljava/util/Optional<Landroid/os/vibrator/VibrationEffectSegment;>;"
    invoke-virtual {v10}, Ljava/util/Optional;->isPresent()Z

    move-result v11
    :try_end_5d
    .catchall {:try_start_14 .. :try_end_5d} :catchall_5f

    move v6, v11

    goto :goto_62

    .line 747
    .end local v3    # "cancelledByUserInfo":Lcom/android/server/vibrator/Vibration$EndInfo;
    .end local v4    # "ident":J
    .end local v6    # "isLongVibrator":Z
    .end local v7    # "vib":Lcom/android/server/vibrator/HalVibration;
    .end local v8    # "combEffect":Landroid/os/CombinedVibration;
    .end local v9    # "effect":Landroid/os/VibrationEffect;
    .end local v10    # "anyEffect":Ljava/util/Optional;, "Ljava/util/Optional<Landroid/os/vibrator/VibrationEffectSegment;>;"
    :catchall_5f
    move-exception v3

    goto/16 :goto_d1

    .line 721
    .restart local v3    # "cancelledByUserInfo":Lcom/android/server/vibrator/Vibration$EndInfo;
    .restart local v4    # "ident":J
    .restart local v6    # "isLongVibrator":Z
    :cond_62
    :goto_62
    :try_start_62
    iget-object v7, p0, Lcom/android/server/vibrator/VibratorManagerService;->mNextVibration:Lcom/android/server/vibrator/VibrationStepConductor;

    if-eqz v7, :cond_78

    iget-object v7, p0, Lcom/android/server/vibrator/VibratorManagerService;->mNextVibration:Lcom/android/server/vibrator/VibrationStepConductor;

    .line 722
    invoke-virtual {v7}, Lcom/android/server/vibrator/VibrationStepConductor;->getVibration()Lcom/android/server/vibrator/HalVibration;

    move-result-object v7

    invoke-direct {p0, v7, p1, p2}, Lcom/android/server/vibrator/VibratorManagerService;->shouldCancelVibration(Lcom/android/server/vibrator/HalVibration;ILandroid/os/IBinder;)Z

    move-result v7

    if-eqz v7, :cond_78

    .line 724
    invoke-direct {p0, v3}, Lcom/android/server/vibrator/VibratorManagerService;->clearNextVibrationLocked(Lcom/android/server/vibrator/Vibration$EndInfo;)V

    goto :goto_78

    .line 745
    :catchall_76
    move-exception v7

    goto :goto_cc

    .line 727
    :cond_78
    :goto_78
    iget-object v7, p0, Lcom/android/server/vibrator/VibratorManagerService;->mCurrentVibration:Lcom/android/server/vibrator/VibrationStepConductor;

    const/4 v8, 0x0

    if-eqz v7, :cond_a8

    iget-object v7, p0, Lcom/android/server/vibrator/VibratorManagerService;->mCurrentVibration:Lcom/android/server/vibrator/VibrationStepConductor;

    .line 728
    invoke-virtual {v7}, Lcom/android/server/vibrator/VibrationStepConductor;->getVibration()Lcom/android/server/vibrator/HalVibration;

    move-result-object v7

    invoke-direct {p0, v7, p1, p2}, Lcom/android/server/vibrator/VibratorManagerService;->shouldCancelVibration(Lcom/android/server/vibrator/HalVibration;ILandroid/os/IBinder;)Z

    move-result v7

    if-nez v7, :cond_a3

    iget-boolean v7, p0, Lcom/android/server/vibrator/VibratorManagerService;->IS_FACTORY_MODE:Z

    if-nez v7, :cond_a8

    iget-object v7, p0, Lcom/android/server/vibrator/VibratorManagerService;->mContext:Landroid/content/Context;

    .line 730
    invoke-static {v7}, Lcom/android/server/vibrator/VibratorManagerService;->isLocked(Landroid/content/Context;)Z

    move-result v7

    if-eqz v7, :cond_9d

    iget-object v7, p0, Lcom/android/server/vibrator/VibratorManagerService;->mContext:Landroid/content/Context;

    invoke-static {v7}, Lcom/android/server/vibrator/VibratorManagerService;->hasApeFace(Landroid/content/Context;)Z

    move-result v7

    if-nez v7, :cond_a8

    :cond_9d
    iget-boolean v7, p0, Lcom/android/server/vibrator/VibratorManagerService;->mCameraIsAvailable:Z

    if-nez v7, :cond_a8

    if-eqz v6, :cond_a8

    .line 732
    :cond_a3
    iget-object v7, p0, Lcom/android/server/vibrator/VibratorManagerService;->mCurrentVibration:Lcom/android/server/vibrator/VibrationStepConductor;

    invoke-virtual {v7, v3, v8}, Lcom/android/server/vibrator/VibrationStepConductor;->notifyCancelled(Lcom/android/server/vibrator/Vibration$EndInfo;Z)V

    .line 736
    :cond_a8
    iget-object v7, p0, Lcom/android/server/vibrator/VibratorManagerService;->mCurrentExternalVibration:Lcom/android/server/vibrator/VibratorManagerService$ExternalVibrationHolder;

    if-eqz v7, :cond_c2

    iget-object v7, p0, Lcom/android/server/vibrator/VibratorManagerService;->mCurrentExternalVibration:Lcom/android/server/vibrator/VibratorManagerService$ExternalVibrationHolder;

    iget-object v7, v7, Lcom/android/server/vibrator/VibratorManagerService$ExternalVibrationHolder;->externalVibration:Landroid/os/ExternalVibration;

    .line 738
    invoke-virtual {v7}, Landroid/os/ExternalVibration;->getVibrationAttributes()Landroid/os/VibrationAttributes;

    move-result-object v7

    .line 737
    invoke-direct {p0, v7, p1}, Lcom/android/server/vibrator/VibratorManagerService;->shouldCancelVibration(Landroid/os/VibrationAttributes;I)Z

    move-result v7

    if-eqz v7, :cond_c2

    .line 740
    iget-object v7, p0, Lcom/android/server/vibrator/VibratorManagerService;->mCurrentExternalVibration:Lcom/android/server/vibrator/VibratorManagerService$ExternalVibrationHolder;

    invoke-virtual {v7}, Lcom/android/server/vibrator/VibratorManagerService$ExternalVibrationHolder;->mute()V

    .line 741
    invoke-direct {p0, v3, v8}, Lcom/android/server/vibrator/VibratorManagerService;->endExternalVibrateLocked(Lcom/android/server/vibrator/Vibration$EndInfo;Z)V
    :try_end_c2
    .catchall {:try_start_62 .. :try_end_c2} :catchall_76

    .line 745
    :cond_c2
    :try_start_c2
    invoke-static {v4, v5}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 746
    nop

    .line 747
    .end local v3    # "cancelledByUserInfo":Lcom/android/server/vibrator/Vibration$EndInfo;
    .end local v4    # "ident":J
    .end local v6    # "isLongVibrator":Z
    monitor-exit v0
    :try_end_c7
    .catchall {:try_start_c2 .. :try_end_c7} :catchall_5f

    .line 749
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 750
    nop

    .line 751
    return-void

    .line 745
    .restart local v3    # "cancelledByUserInfo":Lcom/android/server/vibrator/Vibration$EndInfo;
    .restart local v4    # "ident":J
    .restart local v6    # "isLongVibrator":Z
    :goto_cc
    :try_start_cc
    invoke-static {v4, v5}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 746
    nop

    .end local p0    # "this":Lcom/android/server/vibrator/VibratorManagerService;
    .end local p1    # "usageFilter":I
    .end local p2    # "token":Landroid/os/IBinder;
    throw v7

    .line 747
    .end local v3    # "cancelledByUserInfo":Lcom/android/server/vibrator/Vibration$EndInfo;
    .end local v4    # "ident":J
    .end local v6    # "isLongVibrator":Z
    .restart local p0    # "this":Lcom/android/server/vibrator/VibratorManagerService;
    .restart local p1    # "usageFilter":I
    .restart local p2    # "token":Landroid/os/IBinder;
    :goto_d1
    monitor-exit v0
    :try_end_d2
    .catchall {:try_start_cc .. :try_end_d2} :catchall_5f

    .end local p0    # "this":Lcom/android/server/vibrator/VibratorManagerService;
    .end local p1    # "usageFilter":I
    .end local p2    # "token":Landroid/os/IBinder;
    :try_start_d2
    throw v3
    :try_end_d3
    .catchall {:try_start_d2 .. :try_end_d3} :catchall_d3

    .line 749
    .restart local p0    # "this":Lcom/android/server/vibrator/VibratorManagerService;
    .restart local p1    # "usageFilter":I
    .restart local p2    # "token":Landroid/os/IBinder;
    :catchall_d3
    move-exception v0

    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 750
    throw v0
.end method

.method protected dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 11
    .param p1, "fd"    # Ljava/io/FileDescriptor;
    .param p2, "pw"    # Ljava/io/PrintWriter;
    .param p3, "args"    # [Ljava/lang/String;

    .line 755
    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mContext:Landroid/content/Context;

    const-string v1, "VibratorManagerService"

    invoke-static {v0, v1, p2}, Lcom/android/internal/util/DumpUtils;->checkDumpPermission(Landroid/content/Context;Ljava/lang/String;Ljava/io/PrintWriter;)Z

    move-result v0

    if-nez v0, :cond_b

    return-void

    .line 757
    :cond_b
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 759
    .local v0, "ident":J
    const/4 v2, 0x0

    .line 760
    .local v2, "isDumpProto":Z
    array-length v3, p3

    const/4 v4, 0x0

    :goto_12
    if-ge v4, v3, :cond_22

    aget-object v5, p3, v4

    .line 761
    .local v5, "arg":Ljava/lang/String;
    const-string v6, "--proto"

    invoke-virtual {v5, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1f

    .line 762
    const/4 v2, 0x1

    .line 760
    .end local v5    # "arg":Ljava/lang/String;
    :cond_1f
    add-int/lit8 v4, v4, 0x1

    goto :goto_12

    .line 766
    :cond_22
    if-eqz v2, :cond_2a

    .line 767
    :try_start_24
    invoke-direct {p0, p1}, Lcom/android/server/vibrator/VibratorManagerService;->dumpProto(Ljava/io/FileDescriptor;)V

    goto :goto_2d

    .line 772
    :catchall_28
    move-exception v3

    goto :goto_32

    .line 769
    :cond_2a
    invoke-direct {p0, p2}, Lcom/android/server/vibrator/VibratorManagerService;->dumpText(Ljava/io/PrintWriter;)V
    :try_end_2d
    .catchall {:try_start_24 .. :try_end_2d} :catchall_28

    .line 772
    :goto_2d
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 773
    nop

    .line 774
    return-void

    .line 772
    :goto_32
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 773
    throw v3
.end method

.method public getVibratorIds()[I
    .registers 3

    .line 351
    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibratorIds:[I

    iget-object v1, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibratorIds:[I

    array-length v1, v1

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v0

    return-object v0
.end method

.method public getVibratorInfo(I)Landroid/os/VibratorInfo;
    .registers 7
    .param p1, "vibratorId"    # I
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 357
    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrators:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/vibrator/VibratorController;

    .line 358
    .local v0, "controller":Lcom/android/server/vibrator/VibratorController;
    const/4 v1, 0x0

    if-nez v0, :cond_c

    .line 359
    return-object v1

    .line 361
    :cond_c
    invoke-virtual {v0}, Lcom/android/server/vibrator/VibratorController;->getVibratorInfo()Landroid/os/VibratorInfo;

    move-result-object v2

    .line 362
    .local v2, "info":Landroid/os/VibratorInfo;
    iget-object v3, p0, Lcom/android/server/vibrator/VibratorManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v3

    .line 363
    :try_start_13
    iget-boolean v4, p0, Lcom/android/server/vibrator/VibratorManagerService;->mServiceReady:Z

    if-eqz v4, :cond_1b

    .line 364
    monitor-exit v3

    return-object v2

    .line 366
    :catchall_19
    move-exception v1

    goto :goto_24

    :cond_1b
    monitor-exit v3
    :try_end_1c
    .catchall {:try_start_13 .. :try_end_1c} :catchall_19

    .line 369
    invoke-virtual {v0}, Lcom/android/server/vibrator/VibratorController;->isVibratorInfoLoadSuccessful()Z

    move-result v3

    if-eqz v3, :cond_23

    move-object v1, v2

    :cond_23
    return-object v1

    .line 366
    :goto_24
    :try_start_24
    monitor-exit v3
    :try_end_25
    .catchall {:try_start_24 .. :try_end_25} :catchall_19

    throw v1
.end method

.method public isVibrating(I)Z
    .registers 4
    .param p1, "vibratorId"    # I
    .annotation build Landroid/annotation/EnforcePermission;
        value = "android.permission.ACCESS_VIBRATOR_STATE"
    .end annotation

    .line 375
    invoke-virtual {p0}, Landroid/os/IVibratorManagerService$Stub;->isVibrating_enforcePermission()V

    .line 376
    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrators:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/vibrator/VibratorController;

    .line 377
    .local v0, "controller":Lcom/android/server/vibrator/VibratorController;
    if-eqz v0, :cond_15

    invoke-virtual {v0}, Lcom/android/server/vibrator/VibratorController;->isVibrating()Z

    move-result v1

    if-eqz v1, :cond_15

    const/4 v1, 0x1

    goto :goto_16

    :cond_15
    const/4 v1, 0x0

    :goto_16
    return v1
.end method

.method public onShellCommand(Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;[Ljava/lang/String;Landroid/os/ShellCallback;Landroid/os/ResultReceiver;)V
    .registers 15
    .param p1, "in"    # Ljava/io/FileDescriptor;
    .param p2, "out"    # Ljava/io/FileDescriptor;
    .param p3, "err"    # Ljava/io/FileDescriptor;
    .param p4, "args"    # [Ljava/lang/String;
    .param p5, "cb"    # Landroid/os/ShellCallback;
    .param p6, "resultReceiver"    # Landroid/os/ResultReceiver;

    .line 874
    new-instance v0, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand;

    invoke-virtual {p5}, Landroid/os/ShellCallback;->getShellCallbackBinder()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand;-><init>(Lcom/android/server/vibrator/VibratorManagerService;Landroid/os/IBinder;Lcom/android/server/vibrator/VibratorManagerService$VibratorManagerShellCommand-IA;)V

    .line 875
    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    move-object v7, p6

    invoke-virtual/range {v0 .. v7}, Landroid/os/ShellCommand;->exec(Landroid/os/Binder;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;[Ljava/lang/String;Landroid/os/ShellCallback;Landroid/os/ResultReceiver;)I

    .line 876
    return-void
.end method

.method public performHapticFeedback(IILjava/lang/String;IZLjava/lang/String;Z)V
    .registers 17
    .param p1, "uid"    # I
    .param p2, "deviceId"    # I
    .param p3, "opPkg"    # Ljava/lang/String;
    .param p4, "constant"    # I
    .param p5, "always"    # Z
    .param p6, "reason"    # Ljava/lang/String;
    .param p7, "fromIme"    # Z

    .line 459
    move-object v0, p0

    move v1, p1

    move v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    move-object v6, p6

    move-object v7, p0

    move/from16 v8, p7

    invoke-virtual/range {v0 .. v8}, Lcom/android/server/vibrator/VibratorManagerService;->performHapticFeedbackInternal(IILjava/lang/String;IZLjava/lang/String;Landroid/os/IBinder;Z)Lcom/android/server/vibrator/HalVibration;

    .line 461
    return-void
.end method

.method performHapticFeedbackInternal(IILjava/lang/String;IZLjava/lang/String;Landroid/os/IBinder;Z)Lcom/android/server/vibrator/HalVibration;
    .registers 26
    .param p1, "uid"    # I
    .param p2, "deviceId"    # I
    .param p3, "opPkg"    # Ljava/lang/String;
    .param p4, "constant"    # I
    .param p5, "always"    # Z
    .param p6, "reason"    # Ljava/lang/String;
    .param p7, "token"    # Landroid/os/IBinder;
    .param p8, "fromIme"    # Z
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 473
    move/from16 v0, p4

    invoke-direct/range {p0 .. p0}, Lcom/android/server/vibrator/VibratorManagerService;->getHapticVibrationProvider()Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;

    move-result-object v1

    .line 474
    .local v1, "hapticVibrationProvider":Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;
    const/4 v2, 0x0

    const-string v3, "VibratorManagerService"

    if-nez v1, :cond_11

    .line 475
    const-string v4, "performHapticFeedback; haptic vibration provider not ready."

    invoke-static {v3, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 476
    return-object v2

    .line 478
    :cond_11
    invoke-virtual {v1, v0}, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->isRestrictedHapticFeedback(I)Z

    move-result v4

    if-eqz v4, :cond_36

    .line 479
    const-string v4, "android.permission.VIBRATE_SYSTEM_CONSTANTS"

    move-object/from16 v13, p0

    invoke-direct {v13, v4}, Lcom/android/server/vibrator/VibratorManagerService;->hasPermission(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_38

    .line 480
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "performHapticFeedback; no permission for system constant "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 481
    return-object v2

    .line 478
    :cond_36
    move-object/from16 v13, p0

    .line 483
    :cond_38
    invoke-virtual {v1, v0}, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->getVibrationForHapticFeedback(I)Landroid/os/VibrationEffect;

    move-result-object v4

    .line 484
    .local v4, "effect":Landroid/os/VibrationEffect;
    if-nez v4, :cond_53

    .line 485
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "performHapticFeedback; vibration absent for constant "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 486
    return-object v2

    .line 488
    :cond_53
    invoke-static {v4}, Landroid/os/CombinedVibration;->createParallel(Landroid/os/VibrationEffect;)Landroid/os/CombinedVibration;

    move-result-object v2

    .line 489
    .local v2, "vib":Landroid/os/CombinedVibration;
    nop

    .line 490
    move/from16 v3, p5

    move/from16 v14, p8

    invoke-virtual {v1, v0, v3, v14}, Lcom/android/server/vibrator/HapticFeedbackVibrationProvider;->getVibrationAttributesForHapticFeedback(IZZ)Landroid/os/VibrationAttributes;

    move-result-object v15

    .line 492
    .local v15, "attrs":Landroid/os/VibrationAttributes;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "performHapticFeedback(constant="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "): "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v6, p6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v16

    .line 493
    .end local p6    # "reason":Ljava/lang/String;
    .local v16, "reason":Ljava/lang/String;
    move/from16 v12, p1

    invoke-static {v12, v0}, Lcom/android/server/vibrator/VibratorFrameworkStatsLogger;->logPerformHapticsFeedbackIfKeyboard(II)V

    .line 494
    move-object/from16 v5, p0

    move/from16 v6, p1

    move/from16 v7, p2

    move-object/from16 v8, p3

    move-object v9, v2

    move-object v10, v15

    move-object/from16 v11, v16

    move-object/from16 v12, p7

    invoke-virtual/range {v5 .. v12}, Lcom/android/server/vibrator/VibratorManagerService;->vibrateWithoutPermissionCheck(IILjava/lang/String;Landroid/os/CombinedVibration;Landroid/os/VibrationAttributes;Ljava/lang/String;Landroid/os/IBinder;)Lcom/android/server/vibrator/HalVibration;

    move-result-object v5

    return-object v5
.end method

.method public registerVibratorStateListener(ILandroid/os/IVibratorStateListener;)Z
    .registers 5
    .param p1, "vibratorId"    # I
    .param p2, "listener"    # Landroid/os/IVibratorStateListener;
    .annotation build Landroid/annotation/EnforcePermission;
        value = "android.permission.ACCESS_VIBRATOR_STATE"
    .end annotation

    .line 383
    invoke-virtual {p0}, Landroid/os/IVibratorManagerService$Stub;->registerVibratorStateListener_enforcePermission()V

    .line 384
    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrators:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/vibrator/VibratorController;

    .line 385
    .local v0, "controller":Lcom/android/server/vibrator/VibratorController;
    if-nez v0, :cond_f

    .line 386
    const/4 v1, 0x0

    return v1

    .line 388
    :cond_f
    invoke-virtual {v0, p2}, Lcom/android/server/vibrator/VibratorController;->registerVibratorStateListener(Landroid/os/IVibratorStateListener;)Z

    move-result v1

    return v1
.end method

.method public setAlwaysOnEffect(ILjava/lang/String;ILandroid/os/CombinedVibration;Landroid/os/VibrationAttributes;)Z
    .registers 22
    .param p1, "uid"    # I
    .param p2, "opPkg"    # Ljava/lang/String;
    .param p3, "alwaysOnId"    # I
    .param p4, "effect"    # Landroid/os/CombinedVibration;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p5, "attrs"    # Landroid/os/VibrationAttributes;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 406
    move-object/from16 v1, p0

    move/from16 v2, p3

    move-object/from16 v3, p4

    const-string v0, "setAlwaysOnEffect"

    const-wide/32 v4, 0x800000

    invoke-static {v4, v5, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 408
    :try_start_e
    iget-object v0, v1, Lcom/android/server/vibrator/VibratorManagerService;->mContext:Landroid/content/Context;

    const-string v6, "android.permission.VIBRATE_ALWAYS_ON"

    const-string v7, "setAlwaysOnEffect"

    invoke-virtual {v0, v6, v7}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 412
    const/4 v0, 0x1

    if-nez v3, :cond_37

    .line 413
    iget-object v6, v1, Lcom/android/server/vibrator/VibratorManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v6
    :try_end_1d
    .catchall {:try_start_e .. :try_end_1d} :catchall_33

    .line 414
    :try_start_1d
    iget-object v7, v1, Lcom/android/server/vibrator/VibratorManagerService;->mAlwaysOnEffects:Landroid/util/SparseArray;

    invoke-virtual {v7, v2}, Landroid/util/SparseArray;->delete(I)V

    .line 415
    new-instance v7, Lcom/android/server/vibrator/VibratorManagerService$$ExternalSyntheticLambda3;

    invoke-direct {v7, v2}, Lcom/android/server/vibrator/VibratorManagerService$$ExternalSyntheticLambda3;-><init>(I)V

    invoke-direct {v1, v7}, Lcom/android/server/vibrator/VibratorManagerService;->onAllVibratorsLocked(Ljava/util/function/Consumer;)V

    .line 420
    monitor-exit v6
    :try_end_2b
    .catchall {:try_start_1d .. :try_end_2b} :catchall_30

    .line 421
    nop

    .line 442
    invoke-static {v4, v5}, Landroid/os/Trace;->traceEnd(J)V

    .line 421
    return v0

    .line 420
    :catchall_30
    move-exception v0

    :try_start_31
    monitor-exit v6
    :try_end_32
    .catchall {:try_start_31 .. :try_end_32} :catchall_30

    .end local p0    # "this":Lcom/android/server/vibrator/VibratorManagerService;
    .end local p1    # "uid":I
    .end local p2    # "opPkg":Ljava/lang/String;
    .end local p3    # "alwaysOnId":I
    .end local p4    # "effect":Landroid/os/CombinedVibration;
    .end local p5    # "attrs":Landroid/os/VibrationAttributes;
    :try_start_32
    throw v0

    .line 442
    .restart local p0    # "this":Lcom/android/server/vibrator/VibratorManagerService;
    .restart local p1    # "uid":I
    .restart local p2    # "opPkg":Ljava/lang/String;
    .restart local p3    # "alwaysOnId":I
    .restart local p4    # "effect":Landroid/os/CombinedVibration;
    .restart local p5    # "attrs":Landroid/os/VibrationAttributes;
    :catchall_33
    move-exception v0

    move-object/from16 v6, p5

    goto :goto_7f

    .line 423
    :cond_37
    invoke-static/range {p4 .. p4}, Lcom/android/server/vibrator/VibratorManagerService;->isEffectValid(Landroid/os/CombinedVibration;)Z

    move-result v6
    :try_end_3b
    .catchall {:try_start_32 .. :try_end_3b} :catchall_33

    const/4 v7, 0x0

    if-nez v6, :cond_43

    .line 424
    nop

    .line 442
    invoke-static {v4, v5}, Landroid/os/Trace;->traceEnd(J)V

    .line 424
    return v7

    .line 426
    :cond_43
    move-object/from16 v6, p5

    :try_start_45
    invoke-direct {v1, v6, v3}, Lcom/android/server/vibrator/VibratorManagerService;->fixupVibrationAttributes(Landroid/os/VibrationAttributes;Landroid/os/CombinedVibration;)Landroid/os/VibrationAttributes;

    move-result-object v9
    :try_end_49
    .catchall {:try_start_45 .. :try_end_49} :catchall_7e

    .line 427
    .end local p5    # "attrs":Landroid/os/VibrationAttributes;
    .local v9, "attrs":Landroid/os/VibrationAttributes;
    :try_start_49
    iget-object v6, v1, Lcom/android/server/vibrator/VibratorManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v6
    :try_end_4c
    .catchall {:try_start_49 .. :try_end_4c} :catchall_7b

    .line 428
    :try_start_4c
    invoke-direct {v1, v3}, Lcom/android/server/vibrator/VibratorManagerService;->fixupAlwaysOnEffectsLocked(Landroid/os/CombinedVibration;)Landroid/util/SparseArray;

    move-result-object v8

    move-object v14, v8

    .line 429
    .local v14, "effects":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/os/vibrator/PrebakedSegment;>;"
    if-nez v14, :cond_5a

    .line 432
    monitor-exit v6
    :try_end_54
    .catchall {:try_start_4c .. :try_end_54} :catchall_58

    .line 442
    invoke-static {v4, v5}, Landroid/os/Trace;->traceEnd(J)V

    .line 432
    return v7

    .line 439
    .end local v14    # "effects":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/os/vibrator/PrebakedSegment;>;"
    :catchall_58
    move-exception v0

    goto :goto_79

    .line 434
    .restart local v14    # "effects":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/os/vibrator/PrebakedSegment;>;"
    :cond_5a
    :try_start_5a
    new-instance v7, Lcom/android/server/vibrator/VibratorManagerService$AlwaysOnVibration;

    new-instance v15, Lcom/android/server/vibrator/Vibration$CallerInfo;

    const/4 v11, 0x0

    const/4 v13, 0x0

    move-object v8, v15

    move/from16 v10, p1

    move-object/from16 v12, p2

    invoke-direct/range {v8 .. v13}, Lcom/android/server/vibrator/Vibration$CallerInfo;-><init>(Landroid/os/VibrationAttributes;IILjava/lang/String;Ljava/lang/String;)V

    invoke-direct {v7, v2, v15, v14}, Lcom/android/server/vibrator/VibratorManagerService$AlwaysOnVibration;-><init>(ILcom/android/server/vibrator/Vibration$CallerInfo;Landroid/util/SparseArray;)V

    .line 437
    .local v7, "alwaysOnVibration":Lcom/android/server/vibrator/VibratorManagerService$AlwaysOnVibration;
    iget-object v8, v1, Lcom/android/server/vibrator/VibratorManagerService;->mAlwaysOnEffects:Landroid/util/SparseArray;

    invoke-virtual {v8, v2, v7}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 438
    invoke-direct {v1, v7}, Lcom/android/server/vibrator/VibratorManagerService;->updateAlwaysOnLocked(Lcom/android/server/vibrator/VibratorManagerService$AlwaysOnVibration;)V

    .line 439
    .end local v7    # "alwaysOnVibration":Lcom/android/server/vibrator/VibratorManagerService$AlwaysOnVibration;
    .end local v14    # "effects":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/os/vibrator/PrebakedSegment;>;"
    monitor-exit v6
    :try_end_74
    .catchall {:try_start_5a .. :try_end_74} :catchall_58

    .line 440
    nop

    .line 442
    invoke-static {v4, v5}, Landroid/os/Trace;->traceEnd(J)V

    .line 440
    return v0

    .line 439
    :goto_79
    :try_start_79
    monitor-exit v6
    :try_end_7a
    .catchall {:try_start_79 .. :try_end_7a} :catchall_58

    .end local v9    # "attrs":Landroid/os/VibrationAttributes;
    .end local p0    # "this":Lcom/android/server/vibrator/VibratorManagerService;
    .end local p1    # "uid":I
    .end local p2    # "opPkg":Ljava/lang/String;
    .end local p3    # "alwaysOnId":I
    .end local p4    # "effect":Landroid/os/CombinedVibration;
    :try_start_7a
    throw v0
    :try_end_7b
    .catchall {:try_start_7a .. :try_end_7b} :catchall_7b

    .line 442
    .restart local v9    # "attrs":Landroid/os/VibrationAttributes;
    .restart local p0    # "this":Lcom/android/server/vibrator/VibratorManagerService;
    .restart local p1    # "uid":I
    .restart local p2    # "opPkg":Ljava/lang/String;
    .restart local p3    # "alwaysOnId":I
    .restart local p4    # "effect":Landroid/os/CombinedVibration;
    :catchall_7b
    move-exception v0

    move-object v6, v9

    goto :goto_7f

    .end local v9    # "attrs":Landroid/os/VibrationAttributes;
    .restart local p5    # "attrs":Landroid/os/VibrationAttributes;
    :catchall_7e
    move-exception v0

    .end local p5    # "attrs":Landroid/os/VibrationAttributes;
    .local v6, "attrs":Landroid/os/VibrationAttributes;
    :goto_7f
    invoke-static {v4, v5}, Landroid/os/Trace;->traceEnd(J)V

    .line 443
    throw v0
.end method

.method systemReady()V
    .registers 6
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 325
    const-string v0, "VibratorManagerService"

    const-string v1, "Initializing VibratorManager service..."

    invoke-static {v0, v1}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 326
    const-string v0, "systemReady"

    const-wide/32 v1, 0x800000

    invoke-static {v1, v2, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 329
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_10
    const/4 v3, 0x1

    :try_start_11
    iget-object v4, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrators:Landroid/util/SparseArray;

    invoke-virtual {v4}, Landroid/util/SparseArray;->size()I

    move-result v4

    if-ge v0, v4, :cond_29

    .line 330
    iget-object v4, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrators:Landroid/util/SparseArray;

    invoke-virtual {v4, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/vibrator/VibratorController;

    invoke-virtual {v4}, Lcom/android/server/vibrator/VibratorController;->reloadVibratorInfoIfNeeded()V

    .line 329
    add-int/lit8 v0, v0, 0x1

    goto :goto_10

    .line 341
    .end local v0    # "i":I
    :catchall_27
    move-exception v0

    goto :goto_56

    .line 329
    .restart local v0    # "i":I
    :cond_29
    nop

    .line 333
    .end local v0    # "i":I
    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrationSettings:Lcom/android/server/vibrator/VibrationSettings;

    invoke-virtual {v0}, Lcom/android/server/vibrator/VibrationSettings;->onSystemReady()V

    .line 334
    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mInputDeviceDelegate:Lcom/android/server/vibrator/InputDeviceDelegate;

    invoke-virtual {v0}, Lcom/android/server/vibrator/InputDeviceDelegate;->onSystemReady()V

    .line 336
    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrationSettings:Lcom/android/server/vibrator/VibrationSettings;

    new-instance v4, Lcom/android/server/vibrator/VibratorManagerService$$ExternalSyntheticLambda4;

    invoke-direct {v4, p0}, Lcom/android/server/vibrator/VibratorManagerService$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/vibrator/VibratorManagerService;)V

    invoke-virtual {v0, v4}, Lcom/android/server/vibrator/VibrationSettings;->addListener(Lcom/android/server/vibrator/VibrationSettings$OnVibratorSettingsChanged;)V

    .line 339
    invoke-virtual {p0}, Lcom/android/server/vibrator/VibratorManagerService;->updateServiceState()V
    :try_end_41
    .catchall {:try_start_11 .. :try_end_41} :catchall_27

    .line 341
    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 342
    :try_start_44
    iput-boolean v3, p0, Lcom/android/server/vibrator/VibratorManagerService;->mServiceReady:Z

    .line 343
    monitor-exit v0
    :try_end_47
    .catchall {:try_start_44 .. :try_end_47} :catchall_53

    .line 344
    const-string v0, "VibratorManagerService"

    const-string v3, "VibratorManager service initialized"

    invoke-static {v0, v3}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 345
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 346
    nop

    .line 347
    return-void

    .line 343
    :catchall_53
    move-exception v1

    :try_start_54
    monitor-exit v0
    :try_end_55
    .catchall {:try_start_54 .. :try_end_55} :catchall_53

    throw v1

    .line 341
    :goto_56
    iget-object v4, p0, Lcom/android/server/vibrator/VibratorManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v4

    .line 342
    :try_start_59
    iput-boolean v3, p0, Lcom/android/server/vibrator/VibratorManagerService;->mServiceReady:Z

    .line 343
    monitor-exit v4
    :try_end_5c
    .catchall {:try_start_59 .. :try_end_5c} :catchall_67

    .line 344
    const-string v3, "VibratorManagerService"

    const-string v4, "VibratorManager service initialized"

    invoke-static {v3, v4}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 345
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 346
    throw v0

    .line 343
    :catchall_67
    move-exception v0

    :try_start_68
    monitor-exit v4
    :try_end_69
    .catchall {:try_start_68 .. :try_end_69} :catchall_67

    throw v0
.end method

.method public unregisterVibratorStateListener(ILandroid/os/IVibratorStateListener;)Z
    .registers 5
    .param p1, "vibratorId"    # I
    .param p2, "listener"    # Landroid/os/IVibratorStateListener;
    .annotation build Landroid/annotation/EnforcePermission;
        value = "android.permission.ACCESS_VIBRATOR_STATE"
    .end annotation

    .line 395
    invoke-virtual {p0}, Landroid/os/IVibratorManagerService$Stub;->unregisterVibratorStateListener_enforcePermission()V

    .line 396
    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrators:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/vibrator/VibratorController;

    .line 397
    .local v0, "controller":Lcom/android/server/vibrator/VibratorController;
    if-nez v0, :cond_f

    .line 398
    const/4 v1, 0x0

    return v1

    .line 400
    :cond_f
    invoke-virtual {v0, p2}, Lcom/android/server/vibrator/VibratorController;->unregisterVibratorStateListener(Landroid/os/IVibratorStateListener;)Z

    move-result v1

    return v1
.end method

.method updateServiceState()V
    .registers 8
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 880
    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 884
    :try_start_3
    iget-object v1, p0, Lcom/android/server/vibrator/VibratorManagerService;->mInputDeviceDelegate:Lcom/android/server/vibrator/InputDeviceDelegate;

    iget-object v2, p0, Lcom/android/server/vibrator/VibratorManagerService;->mVibrationSettings:Lcom/android/server/vibrator/VibrationSettings;

    .line 885
    invoke-virtual {v2}, Lcom/android/server/vibrator/VibrationSettings;->shouldVibrateInputDevices()Z

    move-result v2

    .line 884
    invoke-virtual {v1, v2}, Lcom/android/server/vibrator/InputDeviceDelegate;->updateInputDeviceVibrators(Z)Z

    move-result v1

    .line 887
    .local v1, "inputDevicesChanged":Z
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_10
    iget-object v3, p0, Lcom/android/server/vibrator/VibratorManagerService;->mAlwaysOnEffects:Landroid/util/SparseArray;

    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-ge v2, v3, :cond_28

    .line 888
    iget-object v3, p0, Lcom/android/server/vibrator/VibratorManagerService;->mAlwaysOnEffects:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/vibrator/VibratorManagerService$AlwaysOnVibration;

    invoke-direct {p0, v3}, Lcom/android/server/vibrator/VibratorManagerService;->updateAlwaysOnLocked(Lcom/android/server/vibrator/VibratorManagerService$AlwaysOnVibration;)V

    .line 887
    add-int/lit8 v2, v2, 0x1

    goto :goto_10

    .line 908
    .end local v1    # "inputDevicesChanged":Z
    .end local v2    # "i":I
    :catchall_26
    move-exception v1

    goto :goto_4e

    .line 887
    .restart local v1    # "inputDevicesChanged":Z
    .restart local v2    # "i":I
    :cond_28
    nop

    .line 891
    .end local v2    # "i":I
    iget-object v2, p0, Lcom/android/server/vibrator/VibratorManagerService;->mCurrentVibration:Lcom/android/server/vibrator/VibrationStepConductor;

    if-nez v2, :cond_2f

    .line 892
    monitor-exit v0

    return-void

    .line 895
    :cond_2f
    iget-object v2, p0, Lcom/android/server/vibrator/VibratorManagerService;->mCurrentVibration:Lcom/android/server/vibrator/VibrationStepConductor;

    invoke-virtual {v2}, Lcom/android/server/vibrator/VibrationStepConductor;->getVibration()Lcom/android/server/vibrator/HalVibration;

    move-result-object v2

    .line 896
    .local v2, "vib":Lcom/android/server/vibrator/HalVibration;
    iget-object v3, v2, Lcom/android/server/vibrator/Vibration;->callerInfo:Lcom/android/server/vibrator/Vibration$CallerInfo;

    invoke-direct {p0, v3}, Lcom/android/server/vibrator/VibratorManagerService;->shouldIgnoreVibrationLocked(Lcom/android/server/vibrator/Vibration$CallerInfo;)Lcom/android/server/vibrator/Vibration$EndInfo;

    move-result-object v3

    .line 898
    .local v3, "vibrationEndInfo":Lcom/android/server/vibrator/Vibration$EndInfo;
    if-nez v1, :cond_3f

    if-eqz v3, :cond_4c

    .line 904
    :cond_3f
    iget-object v4, p0, Lcom/android/server/vibrator/VibratorManagerService;->mCurrentVibration:Lcom/android/server/vibrator/VibrationStepConductor;

    new-instance v5, Lcom/android/server/vibrator/Vibration$EndInfo;

    sget-object v6, Lcom/android/server/vibrator/Vibration$Status;->CANCELLED_BY_SETTINGS_UPDATE:Lcom/android/server/vibrator/Vibration$Status;

    invoke-direct {v5, v6}, Lcom/android/server/vibrator/Vibration$EndInfo;-><init>(Lcom/android/server/vibrator/Vibration$Status;)V

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v6}, Lcom/android/server/vibrator/VibrationStepConductor;->notifyCancelled(Lcom/android/server/vibrator/Vibration$EndInfo;Z)V

    .line 908
    .end local v1    # "inputDevicesChanged":Z
    .end local v2    # "vib":Lcom/android/server/vibrator/HalVibration;
    .end local v3    # "vibrationEndInfo":Lcom/android/server/vibrator/Vibration$EndInfo;
    :cond_4c
    monitor-exit v0

    .line 909
    return-void

    .line 908
    :goto_4e
    monitor-exit v0
    :try_end_4f
    .catchall {:try_start_3 .. :try_end_4f} :catchall_26

    throw v1
.end method

.method public vibrate(IILjava/lang/String;Landroid/os/CombinedVibration;Landroid/os/VibrationAttributes;Ljava/lang/String;Landroid/os/IBinder;)V
    .registers 8
    .param p1, "uid"    # I
    .param p2, "deviceId"    # I
    .param p3, "opPkg"    # Ljava/lang/String;
    .param p4, "effect"    # Landroid/os/CombinedVibration;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p5, "attrs"    # Landroid/os/VibrationAttributes;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p6, "reason"    # Ljava/lang/String;
    .param p7, "token"    # Landroid/os/IBinder;

    .line 449
    invoke-virtual/range {p0 .. p7}, Lcom/android/server/vibrator/VibratorManagerService;->vibrateWithPermissionCheck(IILjava/lang/String;Landroid/os/CombinedVibration;Landroid/os/VibrationAttributes;Ljava/lang/String;Landroid/os/IBinder;)Lcom/android/server/vibrator/HalVibration;

    .line 450
    return-void
.end method

.method vibrateWithPermissionCheck(IILjava/lang/String;Landroid/os/CombinedVibration;Landroid/os/VibrationAttributes;Ljava/lang/String;Landroid/os/IBinder;)Lcom/android/server/vibrator/HalVibration;
    .registers 24
    .param p1, "uid"    # I
    .param p2, "deviceId"    # I
    .param p3, "opPkg"    # Ljava/lang/String;
    .param p4, "effect"    # Landroid/os/CombinedVibration;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p5, "attrs"    # Landroid/os/VibrationAttributes;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p6, "reason"    # Ljava/lang/String;
    .param p7, "token"    # Landroid/os/IBinder;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 544
    move-object/from16 v9, p0

    move-object/from16 v10, p4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "vibrate, reason = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v11, p6

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-wide/32 v12, 0x800000

    invoke-static {v12, v13, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 545
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "vibrate from [uid : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v14, p1

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", opPkg : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v15, p3

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "VibratorManagerService"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 547
    move-object/from16 v1, p5

    :try_start_46
    invoke-direct {v9, v1, v10}, Lcom/android/server/vibrator/VibratorManagerService;->fixupVibrationAttributes(Landroid/os/VibrationAttributes;Landroid/os/CombinedVibration;)Landroid/os/VibrationAttributes;

    move-result-object v6
    :try_end_4a
    .catchall {:try_start_46 .. :try_end_4a} :catchall_b9

    .line 548
    .end local p5    # "attrs":Landroid/os/VibrationAttributes;
    .local v6, "attrs":Landroid/os/VibrationAttributes;
    :try_start_4a
    iget-object v0, v9, Lcom/android/server/vibrator/VibratorManagerService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.VIBRATE"

    const-string v2, "vibrate"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 552
    iget-boolean v0, v9, Lcom/android/server/vibrator/VibratorManagerService;->IS_FACTORY_MODE:Z

    if-nez v0, :cond_a3

    .line 553
    const/4 v0, 0x0

    .line 554
    .local v0, "isLongVibrator":Z
    instance-of v1, v10, Landroid/os/CombinedVibration$Mono;

    if-eqz v1, :cond_87

    .line 555
    move-object v1, v10

    check-cast v1, Landroid/os/CombinedVibration$Mono;

    invoke-virtual {v1}, Landroid/os/CombinedVibration$Mono;->getEffect()Landroid/os/VibrationEffect;

    move-result-object v1

    .line 557
    .local v1, "viEeffect":Landroid/os/VibrationEffect;
    instance-of v2, v1, Landroid/os/VibrationEffect$Composed;

    if-eqz v2, :cond_87

    .line 558
    move-object v2, v1

    check-cast v2, Landroid/os/VibrationEffect$Composed;

    invoke-virtual {v2}, Landroid/os/VibrationEffect$Composed;->getSegments()Ljava/util/List;

    move-result-object v2

    .line 559
    invoke-interface {v2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v2

    new-instance v3, Lcom/android/server/vibrator/VibratorManagerService$$ExternalSyntheticLambda2;

    invoke-direct {v3}, Lcom/android/server/vibrator/VibratorManagerService$$ExternalSyntheticLambda2;-><init>()V

    .line 560
    invoke-interface {v2, v3}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v2

    .line 561
    invoke-interface {v2}, Ljava/util/stream/Stream;->findAny()Ljava/util/Optional;

    move-result-object v2

    .line 563
    .local v2, "anyEffect":Ljava/util/Optional;, "Ljava/util/Optional<Landroid/os/vibrator/VibrationEffectSegment;>;"
    invoke-virtual {v2}, Ljava/util/Optional;->isPresent()Z

    move-result v3

    move v0, v3

    goto :goto_87

    .line 581
    .end local v0    # "isLongVibrator":Z
    .end local v1    # "viEeffect":Landroid/os/VibrationEffect;
    .end local v2    # "anyEffect":Ljava/util/Optional;, "Ljava/util/Optional<Landroid/os/vibrator/VibrationEffectSegment;>;"
    :catchall_85
    move-exception v0

    goto :goto_bb

    .line 572
    .restart local v0    # "isLongVibrator":Z
    :cond_87
    :goto_87
    iget-object v1, v9, Lcom/android/server/vibrator/VibratorManagerService;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/android/server/vibrator/VibratorManagerService;->isLocked(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_97

    iget-object v1, v9, Lcom/android/server/vibrator/VibratorManagerService;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/android/server/vibrator/VibratorManagerService;->hasApeFace(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_a3

    :cond_97
    iget-boolean v1, v9, Lcom/android/server/vibrator/VibratorManagerService;->mCameraIsAvailable:Z
    :try_end_99
    .catchall {:try_start_4a .. :try_end_99} :catchall_85

    if-nez v1, :cond_a3

    if-eqz v0, :cond_a3

    .line 574
    nop

    .line 581
    invoke-static {v12, v13}, Landroid/os/Trace;->traceEnd(J)V

    .line 574
    const/4 v1, 0x0

    return-object v1

    .line 579
    .end local v0    # "isLongVibrator":Z
    :cond_a3
    move-object/from16 v1, p0

    move/from16 v2, p1

    move/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    :try_start_b1
    invoke-direct/range {v1 .. v8}, Lcom/android/server/vibrator/VibratorManagerService;->vibrateInternal(IILjava/lang/String;Landroid/os/CombinedVibration;Landroid/os/VibrationAttributes;Ljava/lang/String;Landroid/os/IBinder;)Lcom/android/server/vibrator/HalVibration;

    move-result-object v0
    :try_end_b5
    .catchall {:try_start_b1 .. :try_end_b5} :catchall_85

    .line 581
    invoke-static {v12, v13}, Landroid/os/Trace;->traceEnd(J)V

    .line 579
    return-object v0

    .line 581
    .end local v6    # "attrs":Landroid/os/VibrationAttributes;
    .restart local p5    # "attrs":Landroid/os/VibrationAttributes;
    :catchall_b9
    move-exception v0

    move-object v6, v1

    .end local p5    # "attrs":Landroid/os/VibrationAttributes;
    .restart local v6    # "attrs":Landroid/os/VibrationAttributes;
    :goto_bb
    invoke-static {v12, v13}, Landroid/os/Trace;->traceEnd(J)V

    .line 582
    throw v0
.end method

.method vibrateWithoutPermissionCheck(IILjava/lang/String;Landroid/os/CombinedVibration;Landroid/os/VibrationAttributes;Ljava/lang/String;Landroid/os/IBinder;)Lcom/android/server/vibrator/HalVibration;
    .registers 11
    .param p1, "uid"    # I
    .param p2, "deviceId"    # I
    .param p3, "opPkg"    # Ljava/lang/String;
    .param p4, "effect"    # Landroid/os/CombinedVibration;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p5, "attrs"    # Landroid/os/VibrationAttributes;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p6, "reason"    # Ljava/lang/String;
    .param p7, "token"    # Landroid/os/IBinder;

    .line 588
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "vibrate no perm check, reason = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-wide/32 v1, 0x800000

    invoke-static {v1, v2, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 590
    :try_start_17
    invoke-direct/range {p0 .. p7}, Lcom/android/server/vibrator/VibratorManagerService;->vibrateInternal(IILjava/lang/String;Landroid/os/CombinedVibration;Landroid/os/VibrationAttributes;Ljava/lang/String;Landroid/os/IBinder;)Lcom/android/server/vibrator/HalVibration;

    move-result-object v0
    :try_end_1b
    .catchall {:try_start_17 .. :try_end_1b} :catchall_1f

    .line 592
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 590
    return-object v0

    .line 592
    :catchall_1f
    move-exception v0

    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 593
    throw v0
.end method
