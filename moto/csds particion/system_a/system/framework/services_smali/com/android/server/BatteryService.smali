.class public final Lcom/android/server/BatteryService;
.super Lcom/android/server/SystemService;
.source "BatteryService.java"

# interfaces
.implements Lcom/android/server/power/ITnBatteryManagerInner;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;,
        Lcom/android/server/BatteryService$Led;,
        Lcom/android/server/BatteryService$BinderService;,
        Lcom/android/server/BatteryService$BatteryPropertiesRegistrar;,
        Lcom/android/server/BatteryService$LocalService;,
        Lcom/android/server/BatteryService$Shell;,
        Lcom/android/server/BatteryService$BATTERY_INFO_ITEM;
    }
.end annotation


# static fields
.field private static final BATTERY_CHARGE_TYPE_NONE:I = 0x0

.field private static final BATTERY_HIGH_TEMPERATURE_RECORED_TIME:J = 0x1b7740L

.field private static final BATTERY_LEVEL_CHANGE_THROTTLE_MS:J = 0xea60L

.field private static final BATTERY_LOW_TEMPERATURE_RECORED_TIME:J = 0x1b7740L

.field private static final BATTERY_MESSAGE_CAMERA_APP_LIMITED:I = 0x6

.field private static final BATTERY_MESSAGE_COOL_DOWN:I = 0x7

.field private static final BATTERY_MESSAGE_CURRENT_LIMITED:I = 0x5

.field private static final BATTERY_MESSAGE_EMMC_LIMITED:I = 0xc

.field private static final BATTERY_MESSAGE_LONG_TIME_CHARGE_WARNING:I = 0x8

.field private static final BATTERY_MESSAGE_NOT_PROCESS:I = -0x1

.field private static final BATTERY_MESSAGE_SHOW_AUTO_CLOSE_WARN:I = 0x9

.field private static final BATTERY_MESSAGE_SHOW_COUNT_DOWN_WARN:I = 0x2

.field private static final BATTERY_MESSAGE_SHOW_WARN:I = 0x1

.field private static final BATTERY_MESSAGE_SHUT_DOWN:I = 0x4

.field private static final BATTERY_MESSAGE_UPDATE_COUNT_DOWN:I = 0x3

.field private static final BATTERY_PLUGGED_NONE:I = 0x0

.field private static final BATTERY_SCALE:I = 0x64

.field private static final BATTERY_TEMP_COOLDOWN_DELAY:J = 0x2710L

.field private static final BATTERY_TEMP_HIGH_THRESHOLD_CURRENT_LIMITED:I = 0x1c2

.field private static final BATTERY_TEMP_HIGH_THRESHOLD_SHUTDOWN:I = 0x2bc

.field private static final BATTERY_TEMP_HIGH_THRESHOLD_SHUTDOWN_WARN:I = 0x28a

.field private static final BATTERY_TEMP_HIGH_THRESHOLD_STOPCHARGE_WARN:I = 0x226

.field private static final BATTERY_TEMP_LOW_THRESHOLD_SHUTDOWN:I = -0xc8

.field private static final BATTERY_TEMP_LOW_THRESHOLD_SHUTDOWN_WARN:I = -0xc8

.field private static final BATTERY_TEMP_LOW_THRESHOLD_STOPCHARGE_WARN:I = -0xaa

.field private static final BATTERY_TEMP_QUERY_ERROR_RANGE:J = 0x1388L

.field private static final BATTERY_TEMP_QUERY_INTERVAL:J = 0xea60L

.field private static final BATTERY_TEMP_SHUTDOWN_DELAY:J = 0x3a98L

.field private static final BATTERY_TEMP_SHUTDOWN_DELAY_JP:J = 0x7530L

.field private static final BATTERY_TEMP_SHUTDOWN_INTERVAL:J = 0x3e8L

.field private static final BATTERY_TEMP_SHUTDOWN_QUERY_INTERVAL:J = 0x2bf20L

.field private static final BATTERY_TMEP_WARN_DEBUG:Z

.field private static final BATTERY_TMEP_WARN_TAG:Ljava/lang/String; = "BatteryTempWarn"

.field public static final CHARGE_CURRENT_LIMITE_WARN_ENABLE:Z = false

.field private static final DEBUG:Z

.field private static final DUMPSYS_ARGS:[Ljava/lang/String;

.field private static final DUMPSYS_DATA_PATH:Ljava/lang/String; = "/data/system/"

.field public static final ENABLE_BATTERY_COOLER:Z = false

.field public static final FEATURE_BATTERYINFO_CYCLE_SUPPORT:Z = true

.field public static final FEATURE_BATTERYINFO_HEALTH_SUPPORT:Z = true

.field public static final FEATURE_BATTERYINFO_PROTECTION_SUPPORT:Z = true

.field public static final FEATURE_EMMC_TEM_CHECK_SUPPORT:Z = true

.field public static final FEATURE_LOTX_TIME_SUPPORT:Z = true

.field public static final FEATURE_TURBO_POWER_MODE_SUPPORT:Z = true

.field private static HEALTHINFO_RECORDS_DELETE_ROWS:I = 0x0

.field private static HEALTHINFO_RECORDS_MAX_NUM:I = 0x0

.field private static final HEALTH_HAL_WAIT_MS:J = 0x3e8L

.field private static final HIGH_BATTERY_CURRENT_RECORED_TIME:J = 0xea60L

.field private static final HIGH_BATTERY_CURRENT_VALUE:I = 0x3e8

.field public static final HIGH_BATTERY_WARNING:Z = true

.field public static final IS_NO_WARNING_VERSION:Z = false

.field public static final LONG_TIME_CHARGING_WARNING:Z = false

.field private static final LOTX_CHECK_TIME:J = 0x48190800L

.field private static final MAX_BATTERY_LEVELS_QUEUE_SIZE:I = 0x64

.field public static final MONITOR_REPORT:Z = false

.field public static final MOTO_FACTORY_SUPPORT:Z

.field private static final ONE_HOUR_TIME:J = 0x36ee80L

.field static final OPTION_FORCE_UPDATE:I = 0x1

.field public static final SAVE_DETAILED_BATTERY_HEALTH_INFO:Z = false

.field public static final SMART_LAB_SUPPORT:Z

.field private static final TAG:Ljava/lang/String;

.field public static final USB_CHARGE_WARNING:Z = false

.field private static final USB_MESSAGE_CURRENT_LIMITED:I = 0xa

.field private static final USB_MESSAGE_STOP_CHAREG:I = 0xb

.field private static final USB_TEMP_HIGH_THRESHOLD_CURRENT_LIMITED:J = 0xbb80L

.field private static final USB_TEMP_HIGH_THRESHOLD_STOP_CHARGE:J = 0xfde8L

.field private static final USB_TMEP_WARN_TAG:Ljava/lang/String; = "USBTempWarn"

.field private static sSystemUiPackage:Ljava/lang/String;


# instance fields
.field private final CAMERA_PKG_NAME:Ljava/lang/String;

.field CountDown:I

.field private isBatteryTempDialogShowing:Z

.field private isBatteryTempZoneChange:Z

.field private isCurrentLimiteShowed:Z

.field private isCurrentLimiteShowing:Z

.field private isLongChargeDialogShowing:Z

.field private isPlugStatusReset:Z

.field private isUSBCurrentLimiteShowed:Z

.field private isUSBCurrentLimiteShowing:Z

.field private isUSBStopChargeShowed:Z

.field private isUSBStopChargeShowing:Z

.field private mActivityManagerInternal:Landroid/app/ActivityManagerInternal;

.field private mAutoCloseDialogTask:Ljava/util/TimerTask;

.field private mBatteryChangedOptions:Landroid/os/Bundle;

.field private mBatteryHandler:Landroid/os/Handler;

.field private mBatteryInputSuspended:Z

.field private mBatteryLevelCritical:Z

.field private mBatteryLevelLow:Z

.field private mBatteryLevelTime:[J

.field private mBatteryLevelsEventQueue:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Landroid/os/Bundle;",
            ">;"
        }
    .end annotation
.end field

.field private mBatteryNearlyFullLevel:I

.field private mBatteryOptions:Landroid/os/Bundle;

.field private mBatteryPropertiesRegistrar:Lcom/android/server/BatteryService$BatteryPropertiesRegistrar;

.field private final mBatteryStats:Lcom/android/internal/app/IBatteryStats;

.field private mBatteryTempDialog:Landroid/app/AlertDialog;

.field private mBatteryTempDialogMessage:I

.field private mBatteryTempDialogTitle:I

.field private mBatteryTemperAbove42Time:J

.field private mBatteryTemperBelowZeroTime:J

.field private mBatteryTimer:Ljava/util/Timer;

.field mBinderService:Lcom/android/server/BatteryService$BinderService;

.field private mChargeStartLevel:I

.field private mChargeStartTime:J

.field private final mChargingPolicyChangeListeners:Ljava/util/concurrent/CopyOnWriteArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArraySet<",
            "Landroid/os/BatteryManagerInternal$ChargingPolicyChangeListener;",
            ">;"
        }
    .end annotation
.end field

.field private final mContext:Landroid/content/Context;

.field private mCoolDownEnabled:Z

.field private mCoolDownTask:Ljava/util/TimerTask;

.field private mCoolDownTemp:J

.field private mCountDownTask:Ljava/util/TimerTask;

.field private mCriticalBatteryLevel:I

.field private mCurrentBatteryTempZone:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

.field private mCurrentChargeType:I

.field private mCurrentInteractiveState:Z

.field private mCurrentTemperature:I

.field private mDialogContentView:Landroid/widget/TextView;

.field private mDischargeStartLevel:I

.field private mDischargeStartTime:J

.field private mEmmcModelName:Ljava/lang/String;

.field private mEmmcTemChecked:Z

.field private final mHandler:Landroid/os/Handler;

.field private mHealthInfo:Landroid/hardware/health/HealthInfo;

.field private mHealthServiceWrapper:Lcom/android/server/health/HealthServiceWrapper;

.field private mHighBatteryCurrentTime:J

.field private mHighTemperatureBatteryLevel:I

.field private mInvalidCharger:I

.field private mLastBatteryCurrent:I

.field private mLastBatteryCycleCount:I

.field private mLastBatteryHealth:I

.field private mLastBatteryLevel:I

.field private mLastBatteryLevelChangedSentMs:J

.field private mLastBatteryLevelCritical:Z

.field private mLastBatteryPresent:Z

.field private mLastBatteryStatus:I

.field private mLastBatteryTempZone:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

.field private mLastBatteryTemperature:I

.field private mLastBatteryVoltage:I

.field private mLastChargeCounter:I

.field private mLastChargeType:I

.field private mLastChargingPolicy:I

.field private mLastCharingState:I

.field private final mLastHealthInfo:Landroid/hardware/health/HealthInfo;

.field private mLastInvalidCharger:I

.field private mLastLongChargeState:I

.field private mLastLowBatteryWarningLevel:I

.field private mLastMaxChargingCurrent:I

.field private mLastMaxChargingVoltage:I

.field private mLastOverChargeSetting:I

.field private mLastPlugType:I

.field private mLastScreenOffRealtime:J

.field private mLastStopChargeZone:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

.field private mLastTurboPowerMode:I

.field private mLed:Lcom/android/server/BatteryService$Led;

.field private final mLock:Ljava/lang/Object;

.field private mLongChargeDialog:Landroid/app/AlertDialog;

.field private mLongChargeNotified:Z

.field private mLotxTimeSetted:Z

.field private mLowBatteryCloseWarningLevel:I

.field private mLowBatteryWarningLevel:I

.field private mLowTemperatureBatteryLevel:I

.field private mLsetBatteryTempWarnTime:J

.field private mMetricsLogger:Lcom/android/internal/logging/MetricsLogger;

.field private mPlugType:I

.field private mPowerOptions:Landroid/os/Bundle;

.field private final mReceiver:Landroid/content/BroadcastReceiver;

.field private mRecoverTemp:J

.field private mSentLowBatteryBroadcast:Z

.field private mSequence:I

.field private mShutdownBatteryTemperature:I

.field private mShutdownIfNoPower:Z

.field private final mTnBatteryServiceEx:Lcom/android/server/power/ITnBatteryServiceEx;

.field private mTorchEnabled:Z

.field private mTorchOn:Z

.field private mTurboPowerMode:I

.field private mUpdatesStopped:Z

.field private torchCallback:Landroid/hardware/camera2/CameraManager$TorchCallback;


# direct methods
.method public static synthetic $r8$lambda$Bgrndz2WuV4gNiJtyfnd7MiGI8c(Lcom/android/server/BatteryService;Landroid/content/Intent;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/BatteryService;->lambda$shutdownIfNoPowerLocked$0(Landroid/content/Intent;)V

    return-void
.end method

.method public static synthetic $r8$lambda$FTMGU9zfcbKSRB-E_baBBuk1bsk(Lcom/android/server/BatteryService;ZLjava/io/PrintWriter;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/BatteryService;->lambda$unplugBattery$5(ZLjava/io/PrintWriter;)V

    return-void
.end method

.method public static synthetic $r8$lambda$PGQmMxEC6wpRSXkQ8eVHQpu1KzA(Lcom/android/server/BatteryService;ZLjava/io/PrintWriter;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/BatteryService;->lambda$resetBattery$6(ZLjava/io/PrintWriter;)V

    return-void
.end method

.method public static synthetic $r8$lambda$QITgs02JU2zUgONUrF7rVY3JmZw(Lcom/android/server/BatteryService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/BatteryService;->sendEnqueuedBatteryLevelChangedEvents()V

    return-void
.end method

.method public static synthetic $r8$lambda$WejYo_lNgOSGWVYPchJNVOs5Sfo(Lcom/android/server/BatteryService;Landroid/content/Intent;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/BatteryService;->lambda$sendBatteryChangedIntentLocked$2(Landroid/content/Intent;)V

    return-void
.end method

.method public static synthetic $r8$lambda$kI548aEkD-5ubzJcKyoIH4vQF6M(Lcom/android/server/BatteryService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/BatteryService;->notifyChargingPolicyChanged()V

    return-void
.end method

.method public static synthetic $r8$lambda$rpwqZVDE4vm803PIdo4dJE92WYc(Lcom/android/server/BatteryService;Landroid/hardware/health/HealthInfo;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/BatteryService;->update(Landroid/hardware/health/HealthInfo;)V

    return-void
.end method

.method public static synthetic $r8$lambda$s03QG-Fcy-kuPAC0lROI-xsC0Fg(Lcom/android/server/BatteryService;Landroid/content/Intent;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/BatteryService;->lambda$shutdownIfOverTempLocked$1(Landroid/content/Intent;)V

    return-void
.end method

.method public static synthetic $r8$lambda$uJGuV19mbplzJHje_bz0qpKKvU0(Lcom/android/server/BatteryService;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/BatteryService;->lambda$setChargerAcOnline$3(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$xigVMi7T5FNp6AdWWcqiOj-iCUQ(Lcom/android/server/BatteryService;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/BatteryService;->lambda$setBatteryLevel$4(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmActivityManagerInternal(Lcom/android/server/BatteryService;)Landroid/app/ActivityManagerInternal;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/BatteryService;->mActivityManagerInternal:Landroid/app/ActivityManagerInternal;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmBatteryHandler(Lcom/android/server/BatteryService;)Landroid/os/Handler;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/BatteryService;->mBatteryHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmBatteryLevelLow(Lcom/android/server/BatteryService;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/BatteryService;->mBatteryLevelLow:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmBatteryNearlyFullLevel(Lcom/android/server/BatteryService;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/BatteryService;->mBatteryNearlyFullLevel:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmBatteryOptions(Lcom/android/server/BatteryService;)Landroid/os/Bundle;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/BatteryService;->mBatteryOptions:Landroid/os/Bundle;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmBatteryTempDialogTitle(Lcom/android/server/BatteryService;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/BatteryService;->mBatteryTempDialogTitle:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmChargingPolicyChangeListeners(Lcom/android/server/BatteryService;)Ljava/util/concurrent/CopyOnWriteArraySet;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/BatteryService;->mChargingPolicyChangeListeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmContext(Lcom/android/server/BatteryService;)Landroid/content/Context;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/BatteryService;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCurrentBatteryTempZone(Lcom/android/server/BatteryService;)Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/BatteryService;->mCurrentBatteryTempZone:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHealthInfo(Lcom/android/server/BatteryService;)Landroid/hardware/health/HealthInfo;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHealthServiceWrapper(Lcom/android/server/BatteryService;)Lcom/android/server/health/HealthServiceWrapper;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/BatteryService;->mHealthServiceWrapper:Lcom/android/server/health/HealthServiceWrapper;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmInvalidCharger(Lcom/android/server/BatteryService;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/BatteryService;->mInvalidCharger:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmLastChargingPolicy(Lcom/android/server/BatteryService;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/BatteryService;->mLastChargingPolicy:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmLock(Lcom/android/server/BatteryService;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/BatteryService;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLongChargeDialog(Lcom/android/server/BatteryService;)Landroid/app/AlertDialog;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/BatteryService;->mLongChargeDialog:Landroid/app/AlertDialog;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLowBatteryWarningLevel(Lcom/android/server/BatteryService;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/BatteryService;->mLowBatteryWarningLevel:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmPlugType(Lcom/android/server/BatteryService;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/BatteryService;->mPlugType:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmPowerOptions(Lcom/android/server/BatteryService;)Landroid/os/Bundle;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/BatteryService;->mPowerOptions:Landroid/os/Bundle;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmTorchEnabled(Lcom/android/server/BatteryService;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/BatteryService;->mTorchEnabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fputisLongChargeDialogShowing(Lcom/android/server/BatteryService;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/BatteryService;->isLongChargeDialogShowing:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmBatteryNearlyFullLevel(Lcom/android/server/BatteryService;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/BatteryService;->mBatteryNearlyFullLevel:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmInvalidCharger(Lcom/android/server/BatteryService;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/BatteryService;->mInvalidCharger:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmLongChargeDialog(Lcom/android/server/BatteryService;Landroid/app/AlertDialog;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/BatteryService;->mLongChargeDialog:Landroid/app/AlertDialog;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmLsetBatteryTempWarnTime(Lcom/android/server/BatteryService;J)V
    .registers 3

    .line 0
    iput-wide p1, p0, Lcom/android/server/BatteryService;->mLsetBatteryTempWarnTime:J

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmTorchEnabled(Lcom/android/server/BatteryService;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/BatteryService;->mTorchEnabled:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmTorchOn(Lcom/android/server/BatteryService;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/BatteryService;->mTorchOn:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mcancelBatteryTempWarn(Lcom/android/server/BatteryService;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/BatteryService;->cancelBatteryTempWarn(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcancelCurrentLimiteWarn(Lcom/android/server/BatteryService;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/BatteryService;->cancelCurrentLimiteWarn(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcancelShutDownDialogTask(Lcom/android/server/BatteryService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/BatteryService;->cancelShutDownDialogTask()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcancelUSBCurrentLimiteWarn(Lcom/android/server/BatteryService;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/BatteryService;->cancelUSBCurrentLimiteWarn(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcancelUSBStopChargeWarn(Lcom/android/server/BatteryService;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/BatteryService;->cancelUSBStopChargeWarn(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcoolDownIfNeeded(Lcom/android/server/BatteryService;J)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/BatteryService;->coolDownIfNeeded(J)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdumpInternal(Lcom/android/server/BatteryService;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/BatteryService;->dumpInternal(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdumpProto(Lcom/android/server/BatteryService;Ljava/io/FileDescriptor;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/BatteryService;->dumpProto(Ljava/io/FileDescriptor;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$misPoweredLocked(Lcom/android/server/BatteryService;I)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/BatteryService;->isPoweredLocked(I)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$monInteractiveStateChanged(Lcom/android/server/BatteryService;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/BatteryService;->onInteractiveStateChanged(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mresetBattery(Lcom/android/server/BatteryService;ZLjava/io/PrintWriter;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/BatteryService;->resetBattery(ZLjava/io/PrintWriter;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msendBatteryChangedIntentLocked(Lcom/android/server/BatteryService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/BatteryService;->sendBatteryChangedIntentLocked()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetBatteryLevel(Lcom/android/server/BatteryService;IZ)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/BatteryService;->setBatteryLevel(IZ)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetChargerAcOnline(Lcom/android/server/BatteryService;ZZ)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/BatteryService;->setChargerAcOnline(ZZ)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowBatteryCoolDownWarn(Lcom/android/server/BatteryService;III)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/BatteryService;->showBatteryCoolDownWarn(III)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowBatteryTempWarn(Lcom/android/server/BatteryService;III)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/BatteryService;->showBatteryTempWarn(III)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowCurrentLimiteWarn(Lcom/android/server/BatteryService;III)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/BatteryService;->showCurrentLimiteWarn(III)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowLongChargeDialog(Lcom/android/server/BatteryService;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/BatteryService;->showLongChargeDialog(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowUSBCurrentLimiteWarn(Lcom/android/server/BatteryService;III)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/BatteryService;->showUSBCurrentLimiteWarn(III)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowUSBStopChargeWarn(Lcom/android/server/BatteryService;III)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/BatteryService;->showUSBStopChargeWarn(III)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshutdownIfOverOrLowerTempLocked(Lcom/android/server/BatteryService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/BatteryService;->shutdownIfOverOrLowerTempLocked()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msuspendBatteryInput(Lcom/android/server/BatteryService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/BatteryService;->suspendBatteryInput()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mturnOffTorch(Lcom/android/server/BatteryService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/BatteryService;->turnOffTorch()V

    return-void
.end method

.method static bridge synthetic -$$Nest$munplugBattery(Lcom/android/server/BatteryService;ZLjava/io/PrintWriter;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/BatteryService;->unplugBattery(ZLjava/io/PrintWriter;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateBatteryWarningLevelLocked(Lcom/android/server/BatteryService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/BatteryService;->updateBatteryWarningLevelLocked()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateCountDownView(Lcom/android/server/BatteryService;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/BatteryService;->updateCountDownView(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 4

    .line 175
    const-class v0, Lcom/android/server/BatteryService;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    .line 179
    const-string/jumbo v0, "persist.jdf.battery.batterservice"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    or-int/2addr v2, v1

    sput-boolean v2, Lcom/android/server/BatteryService;->DEBUG:Z

    .line 180
    const-string/jumbo v2, "ro.odm.factory_mode"

    invoke-static {v2, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    sput-boolean v2, Lcom/android/server/BatteryService;->MOTO_FACTORY_SUPPORT:Z

    .line 189
    invoke-static {}, Lcom/ape/smartlab/tracker/SmartLabEvent;->isSupport()Z

    move-result v2

    sput-boolean v2, Lcom/android/server/BatteryService;->SMART_LAB_SUPPORT:Z

    .line 209
    const-string v2, "--checkin"

    const-string v3, "--unplugged"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/android/server/BatteryService;->DUMPSYS_ARGS:[Ljava/lang/String;

    .line 2099
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    or-int/2addr v0, v1

    sput-boolean v0, Lcom/android/server/BatteryService;->BATTERY_TMEP_WARN_DEBUG:Z

    .line 2844
    const/16 v0, 0x4e20

    sput v0, Lcom/android/server/BatteryService;->HEALTHINFO_RECORDS_MAX_NUM:I

    .line 2845
    const/16 v0, 0xfa0

    sput v0, Lcom/android/server/BatteryService;->HEALTHINFO_RECORDS_DELETE_ROWS:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 9
    .param p1, "context"    # Landroid/content/Context;

    .line 341
    invoke-direct {p0, p1}, Lcom/android/server/SystemService;-><init>(Landroid/content/Context;)V

    .line 221
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/BatteryService;->mLock:Ljava/lang/Object;

    .line 224
    new-instance v0, Landroid/hardware/health/HealthInfo;

    invoke-direct {v0}, Landroid/hardware/health/HealthInfo;-><init>()V

    iput-object v0, p0, Lcom/android/server/BatteryService;->mLastHealthInfo:Landroid/hardware/health/HealthInfo;

    .line 245
    const/4 v0, 0x1

    iput v0, p0, Lcom/android/server/BatteryService;->mSequence:I

    .line 260
    const/4 v1, -0x1

    iput v1, p0, Lcom/android/server/BatteryService;->mLastPlugType:I

    .line 275
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/android/server/BatteryService;->mSentLowBatteryBroadcast:Z

    .line 284
    new-instance v3, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v3}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v3, p0, Lcom/android/server/BatteryService;->mChargingPolicyChangeListeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    .line 287
    invoke-static {}, Landroid/app/BroadcastOptions;->makeBasic()Landroid/app/BroadcastOptions;

    move-result-object v3

    .line 288
    invoke-virtual {v3, v0}, Landroid/app/BroadcastOptions;->setDeliveryGroupPolicy(I)Landroid/app/BroadcastOptions;

    move-result-object v3

    .line 289
    const/4 v4, 0x2

    invoke-virtual {v3, v4}, Landroid/app/BroadcastOptions;->setDeferralPolicy(I)Landroid/app/BroadcastOptions;

    move-result-object v3

    .line 290
    invoke-virtual {v3}, Landroid/app/BroadcastOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v3

    iput-object v3, p0, Lcom/android/server/BatteryService;->mBatteryChangedOptions:Landroid/os/Bundle;

    .line 292
    invoke-static {}, Landroid/app/BroadcastOptions;->makeBasic()Landroid/app/BroadcastOptions;

    move-result-object v3

    .line 293
    invoke-virtual {v3, v0}, Landroid/app/BroadcastOptions;->setDeliveryGroupPolicy(I)Landroid/app/BroadcastOptions;

    move-result-object v3

    .line 294
    const-string v5, "android"

    const-string v6, "android.intent.action.ACTION_POWER_CONNECTED"

    invoke-virtual {v3, v5, v6}, Landroid/app/BroadcastOptions;->setDeliveryGroupMatchingKey(Ljava/lang/String;Ljava/lang/String;)Landroid/app/BroadcastOptions;

    move-result-object v3

    .line 295
    invoke-virtual {v3, v4}, Landroid/app/BroadcastOptions;->setDeferralPolicy(I)Landroid/app/BroadcastOptions;

    move-result-object v3

    .line 296
    invoke-virtual {v3}, Landroid/app/BroadcastOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v3

    iput-object v3, p0, Lcom/android/server/BatteryService;->mPowerOptions:Landroid/os/Bundle;

    .line 298
    invoke-static {}, Landroid/app/BroadcastOptions;->makeBasic()Landroid/app/BroadcastOptions;

    move-result-object v3

    .line 299
    invoke-virtual {v3, v0}, Landroid/app/BroadcastOptions;->setDeliveryGroupPolicy(I)Landroid/app/BroadcastOptions;

    move-result-object v3

    .line 300
    const-string v6, "android.intent.action.BATTERY_OKAY"

    invoke-virtual {v3, v5, v6}, Landroid/app/BroadcastOptions;->setDeliveryGroupMatchingKey(Ljava/lang/String;Ljava/lang/String;)Landroid/app/BroadcastOptions;

    move-result-object v3

    .line 301
    invoke-virtual {v3, v4}, Landroid/app/BroadcastOptions;->setDeferralPolicy(I)Landroid/app/BroadcastOptions;

    move-result-object v3

    .line 302
    invoke-virtual {v3}, Landroid/app/BroadcastOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v3

    iput-object v3, p0, Lcom/android/server/BatteryService;->mBatteryOptions:Landroid/os/Bundle;

    .line 308
    iput-boolean v2, p0, Lcom/android/server/BatteryService;->mLotxTimeSetted:Z

    .line 313
    const/16 v3, 0x65

    new-array v3, v3, [J

    iput-object v3, p0, Lcom/android/server/BatteryService;->mBatteryLevelTime:[J

    .line 320
    iput v1, p0, Lcom/android/server/BatteryService;->mLastLongChargeState:I

    .line 321
    iput v1, p0, Lcom/android/server/BatteryService;->mLastOverChargeSetting:I

    .line 322
    iput v1, p0, Lcom/android/server/BatteryService;->mTurboPowerMode:I

    .line 323
    iput v1, p0, Lcom/android/server/BatteryService;->mLastTurboPowerMode:I

    .line 324
    iput-boolean v2, p0, Lcom/android/server/BatteryService;->mEmmcTemChecked:Z

    .line 325
    const/4 v3, 0x0

    iput-object v3, p0, Lcom/android/server/BatteryService;->mEmmcModelName:Ljava/lang/String;

    .line 1882
    iput-boolean v2, p0, Lcom/android/server/BatteryService;->mLongChargeNotified:Z

    .line 1922
    iput-boolean v2, p0, Lcom/android/server/BatteryService;->mCoolDownEnabled:Z

    .line 1923
    iput-boolean v2, p0, Lcom/android/server/BatteryService;->mTorchEnabled:Z

    .line 1924
    const-wide/32 v4, 0xdac0

    iput-wide v4, p0, Lcom/android/server/BatteryService;->mCoolDownTemp:J

    .line 1925
    const-wide/32 v4, 0xcb20

    iput-wide v4, p0, Lcom/android/server/BatteryService;->mRecoverTemp:J

    .line 1927
    const-string v4, "com.myos.camera"

    iput-object v4, p0, Lcom/android/server/BatteryService;->CAMERA_PKG_NAME:Ljava/lang/String;

    .line 1928
    iput-boolean v2, p0, Lcom/android/server/BatteryService;->mTorchOn:Z

    .line 2076
    new-instance v4, Lcom/android/server/BatteryService$12;

    invoke-direct {v4, p0}, Lcom/android/server/BatteryService$12;-><init>(Lcom/android/server/BatteryService;)V

    iput-object v4, p0, Lcom/android/server/BatteryService;->torchCallback:Landroid/hardware/camera2/CameraManager$TorchCallback;

    .line 2126
    sget-object v4, Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;->NORMAL_CHARGE:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    iput-object v4, p0, Lcom/android/server/BatteryService;->mLastBatteryTempZone:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    .line 2127
    sget-object v4, Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;->NORMAL_CHARGE:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    iput-object v4, p0, Lcom/android/server/BatteryService;->mCurrentBatteryTempZone:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    .line 2128
    iput-boolean v2, p0, Lcom/android/server/BatteryService;->isBatteryTempZoneChange:Z

    .line 2129
    const/16 v4, 0xbe

    iput v4, p0, Lcom/android/server/BatteryService;->mCurrentTemperature:I

    .line 2133
    iput v1, p0, Lcom/android/server/BatteryService;->mCurrentChargeType:I

    .line 2134
    iput v1, p0, Lcom/android/server/BatteryService;->mLastChargeType:I

    .line 2135
    iput-boolean v0, p0, Lcom/android/server/BatteryService;->isPlugStatusReset:Z

    .line 2150
    iput-object v3, p0, Lcom/android/server/BatteryService;->mLastStopChargeZone:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    .line 2151
    iput-object v3, p0, Lcom/android/server/BatteryService;->mBatteryTempDialog:Landroid/app/AlertDialog;

    .line 2152
    iput-object v3, p0, Lcom/android/server/BatteryService;->mLongChargeDialog:Landroid/app/AlertDialog;

    .line 2154
    iput-boolean v2, p0, Lcom/android/server/BatteryService;->isBatteryTempDialogShowing:Z

    .line 2155
    iput-boolean v2, p0, Lcom/android/server/BatteryService;->isLongChargeDialogShowing:Z

    .line 2156
    iput-boolean v2, p0, Lcom/android/server/BatteryService;->isCurrentLimiteShowing:Z

    .line 2157
    iput-boolean v2, p0, Lcom/android/server/BatteryService;->isCurrentLimiteShowed:Z

    .line 2158
    const v3, 0x10406c8

    iput v3, p0, Lcom/android/server/BatteryService;->mBatteryTempDialogTitle:I

    .line 2159
    const v3, 0x10406c7

    iput v3, p0, Lcom/android/server/BatteryService;->mBatteryTempDialogMessage:I

    .line 2160
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iput-wide v3, p0, Lcom/android/server/BatteryService;->mLsetBatteryTempWarnTime:J

    .line 2177
    new-instance v3, Lcom/android/server/BatteryService$13;

    invoke-direct {v3, p0}, Lcom/android/server/BatteryService$13;-><init>(Lcom/android/server/BatteryService;)V

    iput-object v3, p0, Lcom/android/server/BatteryService;->mBatteryHandler:Landroid/os/Handler;

    .line 2525
    iput-boolean v2, p0, Lcom/android/server/BatteryService;->isUSBCurrentLimiteShowing:Z

    .line 2526
    iput-boolean v2, p0, Lcom/android/server/BatteryService;->isUSBCurrentLimiteShowed:Z

    .line 2527
    iput-boolean v2, p0, Lcom/android/server/BatteryService;->isUSBStopChargeShowing:Z

    .line 2528
    iput-boolean v2, p0, Lcom/android/server/BatteryService;->isUSBStopChargeShowed:Z

    .line 2762
    iput v1, p0, Lcom/android/server/BatteryService;->CountDown:I

    .line 3332
    new-instance v1, Lcom/android/server/BatteryService$27;

    invoke-direct {v1, p0}, Lcom/android/server/BatteryService$27;-><init>(Lcom/android/server/BatteryService;)V

    iput-object v1, p0, Lcom/android/server/BatteryService;->mReceiver:Landroid/content/BroadcastReceiver;

    .line 343
    iput-object p1, p0, Lcom/android/server/BatteryService;->mContext:Landroid/content/Context;

    .line 344
    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Z)V

    iput-object v1, p0, Lcom/android/server/BatteryService;->mHandler:Landroid/os/Handler;

    .line 345
    new-instance v0, Lcom/android/server/BatteryService$Led;

    const-class v1, Lcom/android/server/lights/LightsManager;

    invoke-virtual {p0, v1}, Lcom/android/server/SystemService;->getLocalService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/lights/LightsManager;

    invoke-direct {v0, p0, p1, v1}, Lcom/android/server/BatteryService$Led;-><init>(Lcom/android/server/BatteryService;Landroid/content/Context;Lcom/android/server/lights/LightsManager;)V

    iput-object v0, p0, Lcom/android/server/BatteryService;->mLed:Lcom/android/server/BatteryService$Led;

    .line 346
    invoke-static {}, Lcom/android/server/am/BatteryStatsService;->getService()Lcom/android/internal/app/IBatteryStats;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/BatteryService;->mBatteryStats:Lcom/android/internal/app/IBatteryStats;

    .line 347
    const-class v0, Landroid/app/ActivityManagerInternal;

    invoke-static {v0}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManagerInternal;

    iput-object v0, p0, Lcom/android/server/BatteryService;->mActivityManagerInternal:Landroid/app/ActivityManagerInternal;

    .line 349
    iget-object v0, p0, Lcom/android/server/BatteryService;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x10e0042

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    iput v0, p0, Lcom/android/server/BatteryService;->mCriticalBatteryLevel:I

    .line 351
    iget-object v0, p0, Lcom/android/server/BatteryService;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x10e00b4

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    iput v0, p0, Lcom/android/server/BatteryService;->mLowBatteryWarningLevel:I

    .line 353
    iget v0, p0, Lcom/android/server/BatteryService;->mLowBatteryWarningLevel:I

    iget-object v1, p0, Lcom/android/server/BatteryService;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x10e00b3

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/android/server/BatteryService;->mLowBatteryCloseWarningLevel:I

    .line 355
    iget-object v0, p0, Lcom/android/server/BatteryService;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x10e011e

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    iput v0, p0, Lcom/android/server/BatteryService;->mShutdownBatteryTemperature:I

    .line 357
    iget-object v0, p0, Lcom/android/server/BatteryService;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x1110226

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/BatteryService;->mShutdownIfNoPower:Z

    .line 359
    iget-object v0, p0, Lcom/android/server/BatteryService;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x104003a

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/BatteryService;->sSystemUiPackage:Ljava/lang/String;

    .line 362
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lcom/android/server/BatteryService;->mBatteryLevelsEventQueue:Ljava/util/ArrayDeque;

    .line 363
    new-instance v0, Lcom/android/internal/logging/MetricsLogger;

    invoke-direct {v0}, Lcom/android/internal/logging/MetricsLogger;-><init>()V

    iput-object v0, p0, Lcom/android/server/BatteryService;->mMetricsLogger:Lcom/android/internal/logging/MetricsLogger;

    .line 366
    new-instance v0, Ljava/io/File;

    const-string v1, "/sys/devices/virtual/switch/invalid_charger/state"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_18c

    .line 367
    new-instance v0, Lcom/android/server/BatteryService$1;

    invoke-direct {v0, p0}, Lcom/android/server/BatteryService$1;-><init>(Lcom/android/server/BatteryService;)V

    .line 378
    .local v0, "invalidChargerObserver":Landroid/os/UEventObserver;
    const-string v1, "DEVPATH=/devices/virtual/switch/invalid_charger"

    invoke-virtual {v0, v1}, Landroid/os/UEventObserver;->startObserving(Ljava/lang/String;)V

    .line 382
    .end local v0    # "invalidChargerObserver":Landroid/os/UEventObserver;
    :cond_18c
    invoke-static {}, Landroid/sysprop/PowerProperties;->battery_input_suspended()Ljava/util/Optional;

    move-result-object v0

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/BatteryService;->mBatteryInputSuspended:Z

    .line 386
    invoke-virtual {p0}, Lcom/android/server/BatteryService;->observeTurboPowerUevent()V

    .line 392
    invoke-virtual {p0}, Lcom/android/server/BatteryService;->updateBatteryInfoHealth()V

    .line 398
    invoke-static {p0}, Lcom/android/server/TnServiceExFactory;->getTnBatteryServiceEx(Lcom/android/server/power/ITnBatteryManagerInner;)Lcom/android/server/power/ITnBatteryServiceEx;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/BatteryService;->mTnBatteryServiceEx:Lcom/android/server/power/ITnBatteryServiceEx;

    .line 399
    iget-object v0, p0, Lcom/android/server/BatteryService;->mTnBatteryServiceEx:Lcom/android/server/power/ITnBatteryServiceEx;

    if-eqz v0, :cond_1b9

    .line 400
    iget-object v0, p0, Lcom/android/server/BatteryService;->mTnBatteryServiceEx:Lcom/android/server/power/ITnBatteryServiceEx;

    iget-object v1, p0, Lcom/android/server/BatteryService;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/android/server/BatteryService;->mHandler:Landroid/os/Handler;

    invoke-interface {v0, v1, v2}, Lcom/android/server/power/ITnBatteryServiceEx;->init(Landroid/content/Context;Landroid/os/Handler;)V

    .line 404
    :cond_1b9
    return-void
.end method

.method private batteryCurrentReport()V
    .registers 9

    .line 3399
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 3401
    .local v0, "currentTime":J
    iget-object v2, p0, Lcom/android/server/BatteryService;->mActivityManagerInternal:Landroid/app/ActivityManagerInternal;

    invoke-virtual {v2}, Landroid/app/ActivityManagerInternal;->isSystemReady()Z

    move-result v2

    if-nez v2, :cond_18

    .line 3402
    sget-boolean v2, Lcom/android/server/BatteryService;->DEBUG:Z

    if-eqz v2, :cond_17

    .line 3403
    sget-object v2, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    const-string v3, "batteryCurrentReport:system is not ready"

    invoke-static {v2, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3405
    :cond_17
    return-void

    .line 3410
    :cond_18
    iget-object v2, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v2, v2, Landroid/hardware/health/HealthInfo;->batteryCurrentMicroamps:I

    const/16 v3, 0x3e8

    if-le v2, v3, :cond_45

    iget v2, p0, Lcom/android/server/BatteryService;->mLastBatteryCurrent:I

    if-gt v2, v3, :cond_45

    .line 3411
    iput-wide v0, p0, Lcom/android/server/BatteryService;->mHighBatteryCurrentTime:J

    .line 3412
    sget-boolean v2, Lcom/android/server/BatteryService;->DEBUG:Z

    if-eqz v2, :cond_96

    .line 3413
    sget-object v2, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "batteryCurrentReport:high current start, current = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v4, v4, Landroid/hardware/health/HealthInfo;->batteryCurrentMicroamps:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_96

    .line 3415
    :cond_45
    iget-object v2, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v2, v2, Landroid/hardware/health/HealthInfo;->batteryCurrentMicroamps:I

    if-gt v2, v3, :cond_96

    iget v2, p0, Lcom/android/server/BatteryService;->mLastBatteryCurrent:I

    if-le v2, v3, :cond_96

    .line 3416
    iget-wide v2, p0, Lcom/android/server/BatteryService;->mHighBatteryCurrentTime:J

    sub-long v2, v0, v2

    .line 3417
    .local v2, "highCurrentDuration":J
    sget-boolean v4, Lcom/android/server/BatteryService;->DEBUG:Z

    if-eqz v4, :cond_6d

    .line 3418
    sget-object v4, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "batteryCurrentReport:high current end, highCurrentDuration = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3420
    :cond_6d
    const-wide/32 v4, 0xea60

    cmp-long v4, v2, v4

    if-ltz v4, :cond_96

    .line 3421
    invoke-direct {p0}, Lcom/android/server/BatteryService;->getTopPackage()Ljava/lang/String;

    move-result-object v4

    .line 3422
    .local v4, "topPackage":Ljava/lang/String;
    sget-boolean v5, Lcom/android/server/BatteryService;->SMART_LAB_SUPPORT:Z

    if-eqz v5, :cond_96

    .line 3423
    new-instance v5, Lcom/ape/smartlab/tracker/SmartLabEvent;

    const v6, 0x2fdccec3

    invoke-direct {v5, v6}, Lcom/ape/smartlab/tracker/SmartLabEvent;-><init>(I)V

    .line 3424
    .local v5, "event":Lcom/ape/smartlab/tracker/SmartLabEvent;
    const-string v6, "BatteryCurrentValue"

    iget v7, p0, Lcom/android/server/BatteryService;->mLastBatteryCurrent:I

    invoke-virtual {v5, v6, v7}, Lcom/ape/smartlab/tracker/SmartLabEvent;->put(Ljava/lang/String;I)Lcom/ape/smartlab/tracker/SmartLabEvent;

    .line 3425
    const-string/jumbo v6, "topPackage"

    invoke-virtual {v5, v6, v4}, Lcom/ape/smartlab/tracker/SmartLabEvent;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/ape/smartlab/tracker/SmartLabEvent;

    .line 3426
    iget-object v6, p0, Lcom/android/server/BatteryService;->mContext:Landroid/content/Context;

    invoke-virtual {v5, v6}, Lcom/ape/smartlab/tracker/SmartLabEvent;->apply(Landroid/content/Context;)Z

    .line 3430
    .end local v2    # "highCurrentDuration":J
    .end local v4    # "topPackage":Ljava/lang/String;
    .end local v5    # "event":Lcom/ape/smartlab/tracker/SmartLabEvent;
    :cond_96
    :goto_96
    iget-object v2, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v2, v2, Landroid/hardware/health/HealthInfo;->batteryCurrentMicroamps:I

    iput v2, p0, Lcom/android/server/BatteryService;->mLastBatteryCurrent:I

    .line 3431
    return-void
.end method

.method private batteryUsageReport()V
    .registers 18

    .line 3434
    move-object/from16 v0, p0

    const/4 v1, 0x0

    .line 3435
    .local v1, "topPackage":Ljava/lang/String;
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 3437
    .local v2, "currentTime":J
    iget-object v4, v0, Lcom/android/server/BatteryService;->mActivityManagerInternal:Landroid/app/ActivityManagerInternal;

    invoke-virtual {v4}, Landroid/app/ActivityManagerInternal;->isSystemReady()Z

    move-result v4

    if-nez v4, :cond_10

    .line 3438
    return-void

    .line 3442
    :cond_10
    iget-object v4, v0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v4, v4, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    iget v5, v0, Lcom/android/server/BatteryService;->mLastBatteryLevel:I

    if-eq v4, v5, :cond_79

    iget-object v4, v0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v4, v4, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    if-ltz v4, :cond_79

    iget-object v4, v0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v4, v4, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    iget-object v5, v0, Lcom/android/server/BatteryService;->mBatteryLevelTime:[J

    array-length v5, v5

    if-ge v4, v5, :cond_79

    .line 3443
    sget-boolean v4, Lcom/android/server/BatteryService;->DEBUG:Z

    if-eqz v4, :cond_45

    .line 3444
    sget-object v4, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "batteryUsageReport, mHealthInfo.batteryLevel = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v6, v6, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3446
    :cond_45
    iget-object v4, v0, Lcom/android/server/BatteryService;->mBatteryLevelTime:[J

    iget-object v5, v0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v5, v5, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    aput-wide v2, v4, v5

    .line 3449
    iget-object v4, v0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v4, v4, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    iget v5, v0, Lcom/android/server/BatteryService;->mLastBatteryLevel:I

    sub-int/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v4

    const/4 v5, 0x1

    if-le v4, v5, :cond_79

    .line 3450
    iget-object v4, v0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v4, v4, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    iget v6, v0, Lcom/android/server/BatteryService;->mLastBatteryLevel:I

    invoke-static {v4, v6}, Ljava/lang/Math;->min(II)I

    move-result v4

    add-int/2addr v4, v5

    .local v4, "i":I
    :goto_66
    iget-object v5, v0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v5, v5, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    iget v6, v0, Lcom/android/server/BatteryService;->mLastBatteryLevel:I

    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v5

    if-ge v4, v5, :cond_79

    .line 3451
    iget-object v5, v0, Lcom/android/server/BatteryService;->mBatteryLevelTime:[J

    aput-wide v2, v5, v4

    .line 3450
    add-int/lit8 v4, v4, 0x1

    goto :goto_66

    .line 3458
    .end local v4    # "i":I
    :cond_79
    iget v4, v0, Lcom/android/server/BatteryService;->mLastBatteryTemperature:I

    const-string v5, "BatteryCurrentValue"

    const/16 v6, 0x1f4

    const-string/jumbo v7, "topPackage"

    if-lt v4, v6, :cond_b4

    iget-object v4, v0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v4, v4, Landroid/hardware/health/HealthInfo;->batteryTemperatureTenthsCelsius:I

    if-ge v4, v6, :cond_b4

    .line 3459
    sget-boolean v4, Lcom/android/server/BatteryService;->DEBUG:Z

    if-eqz v4, :cond_95

    .line 3460
    sget-object v4, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    const-string v6, "batteryUsageReport,end of temperature higher than 50C"

    invoke-static {v4, v6}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3462
    :cond_95
    if-nez v1, :cond_9b

    .line 3463
    invoke-direct/range {p0 .. p0}, Lcom/android/server/BatteryService;->getTopPackage()Ljava/lang/String;

    move-result-object v1

    .line 3466
    :cond_9b
    sget-boolean v4, Lcom/android/server/BatteryService;->SMART_LAB_SUPPORT:Z

    if-eqz v4, :cond_b4

    .line 3467
    new-instance v4, Lcom/ape/smartlab/tracker/SmartLabEvent;

    const v6, 0x2fdccec4

    invoke-direct {v4, v6}, Lcom/ape/smartlab/tracker/SmartLabEvent;-><init>(I)V

    .line 3468
    .local v4, "event":Lcom/ape/smartlab/tracker/SmartLabEvent;
    iget v6, v0, Lcom/android/server/BatteryService;->mLastBatteryCurrent:I

    invoke-virtual {v4, v5, v6}, Lcom/ape/smartlab/tracker/SmartLabEvent;->put(Ljava/lang/String;I)Lcom/ape/smartlab/tracker/SmartLabEvent;

    .line 3469
    invoke-virtual {v4, v7, v1}, Lcom/ape/smartlab/tracker/SmartLabEvent;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/ape/smartlab/tracker/SmartLabEvent;

    .line 3470
    iget-object v6, v0, Lcom/android/server/BatteryService;->mContext:Landroid/content/Context;

    invoke-virtual {v4, v6}, Lcom/ape/smartlab/tracker/SmartLabEvent;->apply(Landroid/content/Context;)Z

    .line 3476
    .end local v4    # "event":Lcom/ape/smartlab/tracker/SmartLabEvent;
    :cond_b4
    iget-object v4, v0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v4, v4, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    iget v6, v0, Lcom/android/server/BatteryService;->mLastBatteryLevel:I

    const-string v8, "DischargeRate"

    if-ge v4, v6, :cond_10c

    iget-object v4, v0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v4, v4, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    const/16 v6, 0x5b

    if-ge v4, v6, :cond_10c

    iget-object v4, v0, Lcom/android/server/BatteryService;->mBatteryLevelTime:[J

    iget-object v6, v0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v6, v6, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    add-int/lit8 v6, v6, 0xa

    aget-wide v9, v4, v6

    const-wide/16 v11, 0x0

    cmp-long v4, v9, v11

    if-eqz v4, :cond_10c

    .line 3477
    iget-object v4, v0, Lcom/android/server/BatteryService;->mBatteryLevelTime:[J

    iget-object v6, v0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v6, v6, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    add-int/lit8 v6, v6, 0xa

    aget-wide v9, v4, v6

    sub-long v9, v2, v9

    long-to-float v4, v9

    .line 3478
    .local v4, "dischargeTime":F
    const v6, 0x4a5bba00    # 3600000.0f

    cmpg-float v6, v4, v6

    if-gez v6, :cond_10c

    .line 3479
    const v6, 0x4c095440    # 3.6E7f

    div-float/2addr v6, v4

    .line 3480
    .local v6, "dischargeRate":F
    if-nez v1, :cond_f4

    .line 3481
    invoke-direct/range {p0 .. p0}, Lcom/android/server/BatteryService;->getTopPackage()Ljava/lang/String;

    move-result-object v1

    .line 3484
    :cond_f4
    sget-boolean v9, Lcom/android/server/BatteryService;->SMART_LAB_SUPPORT:Z

    if-eqz v9, :cond_10c

    .line 3485
    new-instance v9, Lcom/ape/smartlab/tracker/SmartLabEvent;

    const v10, 0x2fdccec5

    invoke-direct {v9, v10}, Lcom/ape/smartlab/tracker/SmartLabEvent;-><init>(I)V

    .line 3486
    .local v9, "event":Lcom/ape/smartlab/tracker/SmartLabEvent;
    float-to-double v10, v6

    invoke-virtual {v9, v8, v10, v11}, Lcom/ape/smartlab/tracker/SmartLabEvent;->put(Ljava/lang/String;D)Lcom/ape/smartlab/tracker/SmartLabEvent;

    .line 3487
    invoke-virtual {v9, v7, v1}, Lcom/ape/smartlab/tracker/SmartLabEvent;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/ape/smartlab/tracker/SmartLabEvent;

    .line 3488
    iget-object v10, v0, Lcom/android/server/BatteryService;->mContext:Landroid/content/Context;

    invoke-virtual {v9, v10}, Lcom/ape/smartlab/tracker/SmartLabEvent;->apply(Landroid/content/Context;)Z

    .line 3495
    .end local v4    # "dischargeTime":F
    .end local v6    # "dischargeRate":F
    .end local v9    # "event":Lcom/ape/smartlab/tracker/SmartLabEvent;
    :cond_10c
    iget-object v4, v0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v4, v4, Landroid/hardware/health/HealthInfo;->batteryTemperatureTenthsCelsius:I

    const-wide/32 v11, 0x1b7740

    const/16 v6, 0x1a4

    if-le v4, v6, :cond_142

    iget v4, v0, Lcom/android/server/BatteryService;->mLastBatteryTemperature:I

    if-gt v4, v6, :cond_142

    .line 3496
    iput-wide v2, v0, Lcom/android/server/BatteryService;->mBatteryTemperAbove42Time:J

    .line 3497
    iget-object v4, v0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v4, v4, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    iput v4, v0, Lcom/android/server/BatteryService;->mHighTemperatureBatteryLevel:I

    .line 3498
    sget-boolean v4, Lcom/android/server/BatteryService;->DEBUG:Z

    if-eqz v4, :cond_1a1

    .line 3499
    sget-object v4, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "batteryUsageReport, temperature high start, mHealthInfo.batteryLevel = "

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v13, v0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v13, v13, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1a1

    .line 3501
    :cond_142
    iget-object v4, v0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v4, v4, Landroid/hardware/health/HealthInfo;->batteryTemperatureTenthsCelsius:I

    if-gt v4, v6, :cond_1a1

    iget v4, v0, Lcom/android/server/BatteryService;->mLastBatteryTemperature:I

    if-le v4, v6, :cond_1a1

    .line 3502
    iget-wide v13, v0, Lcom/android/server/BatteryService;->mBatteryTemperAbove42Time:J

    sub-long v13, v2, v13

    .line 3503
    .local v13, "elapsedTime":J
    iget v4, v0, Lcom/android/server/BatteryService;->mHighTemperatureBatteryLevel:I

    iget-object v6, v0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v6, v6, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    sub-int/2addr v4, v6

    .line 3504
    .local v4, "discharegeBatteryLevel":I
    sget-boolean v6, Lcom/android/server/BatteryService;->DEBUG:Z

    if-eqz v6, :cond_175

    .line 3505
    sget-object v6, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "batteryUsageReport, temperature high end. mHealthInfo.batteryLevel = "

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v9, v9, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v6, v9}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3507
    :cond_175
    cmp-long v6, v13, v11

    if-lez v6, :cond_1a1

    if-lez v4, :cond_1a1

    .line 3508
    int-to-long v9, v4

    const-wide/32 v15, 0x36ee80

    mul-long/2addr v9, v15

    long-to-float v6, v9

    long-to-float v9, v13

    div-float/2addr v6, v9

    .line 3509
    .restart local v6    # "dischargeRate":F
    if-nez v1, :cond_189

    .line 3510
    invoke-direct/range {p0 .. p0}, Lcom/android/server/BatteryService;->getTopPackage()Ljava/lang/String;

    move-result-object v1

    .line 3513
    :cond_189
    sget-boolean v9, Lcom/android/server/BatteryService;->SMART_LAB_SUPPORT:Z

    if-eqz v9, :cond_1a1

    .line 3514
    new-instance v9, Lcom/ape/smartlab/tracker/SmartLabEvent;

    const v10, 0x2fdccec6

    invoke-direct {v9, v10}, Lcom/ape/smartlab/tracker/SmartLabEvent;-><init>(I)V

    .line 3515
    .restart local v9    # "event":Lcom/ape/smartlab/tracker/SmartLabEvent;
    float-to-double v11, v6

    invoke-virtual {v9, v8, v11, v12}, Lcom/ape/smartlab/tracker/SmartLabEvent;->put(Ljava/lang/String;D)Lcom/ape/smartlab/tracker/SmartLabEvent;

    .line 3516
    invoke-virtual {v9, v7, v1}, Lcom/ape/smartlab/tracker/SmartLabEvent;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/ape/smartlab/tracker/SmartLabEvent;

    .line 3517
    iget-object v10, v0, Lcom/android/server/BatteryService;->mContext:Landroid/content/Context;

    invoke-virtual {v9, v10}, Lcom/ape/smartlab/tracker/SmartLabEvent;->apply(Landroid/content/Context;)Z

    .line 3525
    .end local v4    # "discharegeBatteryLevel":I
    .end local v6    # "dischargeRate":F
    .end local v9    # "event":Lcom/ape/smartlab/tracker/SmartLabEvent;
    .end local v13    # "elapsedTime":J
    :cond_1a1
    :goto_1a1
    iget-boolean v4, v0, Lcom/android/server/BatteryService;->mCurrentInteractiveState:Z

    if-nez v4, :cond_1f5

    iget-object v4, v0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v4, v4, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    iget v6, v0, Lcom/android/server/BatteryService;->mLastBatteryLevel:I

    if-ge v4, v6, :cond_1f5

    .line 3526
    iget-object v4, v0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v4, v4, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    add-int/lit8 v4, v4, 0x2

    iget-object v6, v0, Lcom/android/server/BatteryService;->mBatteryLevelTime:[J

    array-length v6, v6

    if-ge v4, v6, :cond_1f5

    iget-object v4, v0, Lcom/android/server/BatteryService;->mBatteryLevelTime:[J

    iget-object v6, v0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v6, v6, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    add-int/lit8 v6, v6, 0x2

    aget-wide v9, v4, v6

    iget-wide v11, v0, Lcom/android/server/BatteryService;->mLastScreenOffRealtime:J

    cmp-long v4, v9, v11

    if-ltz v4, :cond_1f5

    .line 3527
    iget-object v4, v0, Lcom/android/server/BatteryService;->mBatteryLevelTime:[J

    iget-object v6, v0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v6, v6, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    add-int/lit8 v6, v6, 0x2

    aget-wide v9, v4, v6

    sub-long v9, v2, v9

    long-to-float v4, v9

    .line 3528
    .local v4, "dischargeTime":F
    const v6, 0x4b5bba00    # 1.44E7f

    cmpg-float v6, v4, v6

    if-gez v6, :cond_1f5

    .line 3529
    const v6, 0x4adbba00    # 7200000.0f

    div-float/2addr v6, v4

    .line 3531
    .restart local v6    # "dischargeRate":F
    sget-boolean v9, Lcom/android/server/BatteryService;->SMART_LAB_SUPPORT:Z

    if-eqz v9, :cond_1f5

    .line 3532
    new-instance v9, Lcom/ape/smartlab/tracker/SmartLabEvent;

    const v10, 0x2fdccec7

    invoke-direct {v9, v10}, Lcom/ape/smartlab/tracker/SmartLabEvent;-><init>(I)V

    .line 3533
    .restart local v9    # "event":Lcom/ape/smartlab/tracker/SmartLabEvent;
    float-to-double v10, v6

    invoke-virtual {v9, v8, v10, v11}, Lcom/ape/smartlab/tracker/SmartLabEvent;->put(Ljava/lang/String;D)Lcom/ape/smartlab/tracker/SmartLabEvent;

    .line 3534
    iget-object v10, v0, Lcom/android/server/BatteryService;->mContext:Landroid/content/Context;

    invoke-virtual {v9, v10}, Lcom/ape/smartlab/tracker/SmartLabEvent;->apply(Landroid/content/Context;)Z

    .line 3542
    .end local v4    # "dischargeTime":F
    .end local v6    # "dischargeRate":F
    .end local v9    # "event":Lcom/ape/smartlab/tracker/SmartLabEvent;
    :cond_1f5
    iget-object v4, v0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v4, v4, Landroid/hardware/health/HealthInfo;->batteryTemperatureTenthsCelsius:I

    if-gez v4, :cond_226

    iget v4, v0, Lcom/android/server/BatteryService;->mLastBatteryTemperature:I

    if-ltz v4, :cond_226

    .line 3543
    iput-wide v2, v0, Lcom/android/server/BatteryService;->mBatteryTemperBelowZeroTime:J

    .line 3544
    iget-object v4, v0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v4, v4, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    iput v4, v0, Lcom/android/server/BatteryService;->mLowTemperatureBatteryLevel:I

    .line 3545
    sget-boolean v4, Lcom/android/server/BatteryService;->DEBUG:Z

    if-eqz v4, :cond_288

    .line 3546
    sget-object v4, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "batteryUsageReport, temperature low start. mHealthInfo.batteryLevel = "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v8, v8, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_288

    .line 3548
    :cond_226
    iget-object v4, v0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v4, v4, Landroid/hardware/health/HealthInfo;->batteryTemperatureTenthsCelsius:I

    if-lez v4, :cond_288

    iget v4, v0, Lcom/android/server/BatteryService;->mLastBatteryTemperature:I

    if-gtz v4, :cond_288

    .line 3549
    iget-wide v9, v0, Lcom/android/server/BatteryService;->mBatteryTemperBelowZeroTime:J

    sub-long v9, v2, v9

    .line 3550
    .local v9, "elapsedTime":J
    iget v4, v0, Lcom/android/server/BatteryService;->mLowTemperatureBatteryLevel:I

    iget-object v6, v0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v6, v6, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    sub-int/2addr v4, v6

    .line 3551
    .local v4, "discharegeBatteryLevel":I
    sget-boolean v6, Lcom/android/server/BatteryService;->DEBUG:Z

    if-eqz v6, :cond_259

    .line 3552
    sget-object v6, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "batteryUsageReport, temperature low end. mHealthInfo.batteryLevel = "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v12, v0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v12, v12, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v6, v11}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3554
    :cond_259
    const-wide/32 v11, 0x1b7740

    cmp-long v6, v9, v11

    if-lez v6, :cond_288

    if-lez v4, :cond_288

    .line 3555
    int-to-long v11, v4

    const-wide/32 v13, 0x36ee80

    mul-long/2addr v11, v13

    long-to-float v6, v11

    long-to-float v11, v9

    div-float/2addr v6, v11

    .line 3556
    .restart local v6    # "dischargeRate":F
    if-nez v1, :cond_270

    .line 3557
    invoke-direct/range {p0 .. p0}, Lcom/android/server/BatteryService;->getTopPackage()Ljava/lang/String;

    move-result-object v1

    .line 3560
    :cond_270
    sget-boolean v11, Lcom/android/server/BatteryService;->SMART_LAB_SUPPORT:Z

    if-eqz v11, :cond_288

    .line 3561
    new-instance v11, Lcom/ape/smartlab/tracker/SmartLabEvent;

    const v12, 0x2fdccec8

    invoke-direct {v11, v12}, Lcom/ape/smartlab/tracker/SmartLabEvent;-><init>(I)V

    .line 3562
    .local v11, "event":Lcom/ape/smartlab/tracker/SmartLabEvent;
    float-to-double v12, v6

    invoke-virtual {v11, v8, v12, v13}, Lcom/ape/smartlab/tracker/SmartLabEvent;->put(Ljava/lang/String;D)Lcom/ape/smartlab/tracker/SmartLabEvent;

    .line 3563
    invoke-virtual {v11, v7, v1}, Lcom/ape/smartlab/tracker/SmartLabEvent;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/ape/smartlab/tracker/SmartLabEvent;

    .line 3564
    iget-object v8, v0, Lcom/android/server/BatteryService;->mContext:Landroid/content/Context;

    invoke-virtual {v11, v8}, Lcom/ape/smartlab/tracker/SmartLabEvent;->apply(Landroid/content/Context;)Z

    .line 3571
    .end local v4    # "discharegeBatteryLevel":I
    .end local v6    # "dischargeRate":F
    .end local v9    # "elapsedTime":J
    .end local v11    # "event":Lcom/ape/smartlab/tracker/SmartLabEvent;
    :cond_288
    :goto_288
    iget v4, v0, Lcom/android/server/BatteryService;->mLastBatteryTemperature:I

    const/16 v6, -0x64

    if-gt v4, v6, :cond_2be

    iget-object v4, v0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v4, v4, Landroid/hardware/health/HealthInfo;->batteryTemperatureTenthsCelsius:I

    if-le v4, v6, :cond_2be

    .line 3572
    sget-boolean v4, Lcom/android/server/BatteryService;->DEBUG:Z

    if-eqz v4, :cond_29f

    .line 3573
    sget-object v4, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    const-string v6, "batteryUsageReport,end of temperature lower than -10"

    invoke-static {v4, v6}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3575
    :cond_29f
    if-nez v1, :cond_2a5

    .line 3576
    invoke-direct/range {p0 .. p0}, Lcom/android/server/BatteryService;->getTopPackage()Ljava/lang/String;

    move-result-object v1

    .line 3579
    :cond_2a5
    sget-boolean v4, Lcom/android/server/BatteryService;->SMART_LAB_SUPPORT:Z

    if-eqz v4, :cond_2be

    .line 3580
    new-instance v4, Lcom/ape/smartlab/tracker/SmartLabEvent;

    const v6, 0x2fdccec9

    invoke-direct {v4, v6}, Lcom/ape/smartlab/tracker/SmartLabEvent;-><init>(I)V

    .line 3581
    .local v4, "event":Lcom/ape/smartlab/tracker/SmartLabEvent;
    iget v6, v0, Lcom/android/server/BatteryService;->mLastBatteryCurrent:I

    invoke-virtual {v4, v5, v6}, Lcom/ape/smartlab/tracker/SmartLabEvent;->put(Ljava/lang/String;I)Lcom/ape/smartlab/tracker/SmartLabEvent;

    .line 3582
    invoke-virtual {v4, v7, v1}, Lcom/ape/smartlab/tracker/SmartLabEvent;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/ape/smartlab/tracker/SmartLabEvent;

    .line 3583
    iget-object v5, v0, Lcom/android/server/BatteryService;->mContext:Landroid/content/Context;

    invoke-virtual {v4, v5}, Lcom/ape/smartlab/tracker/SmartLabEvent;->apply(Landroid/content/Context;)Z

    .line 3586
    .end local v4    # "event":Lcom/ape/smartlab/tracker/SmartLabEvent;
    :cond_2be
    return-void
.end method

.method private static broadcastBatteryChangedIntent(Landroid/content/Context;Landroid/content/Intent;Landroid/os/Bundle;)V
    .registers 7
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "intent"    # Landroid/content/Intent;
    .param p2, "options"    # Landroid/os/Bundle;

    .line 1099
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p1}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    .line 1100
    .local v0, "fgIntent":Landroid/content/Intent;
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1101
    sget-object v1, Lcom/android/server/BatteryService;->sSystemUiPackage:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 1102
    invoke-static {}, Lcom/android/server/flags/Flags;->pkgTargetedBatteryChangedNotSticky()Z

    move-result v1

    const/4 v2, -0x1

    if-eqz v1, :cond_1d

    .line 1103
    sget-object v1, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    const/4 v3, 0x0

    invoke-virtual {p0, v0, v1, v3, p2}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;Ljava/lang/String;Landroid/os/Bundle;)V

    goto :goto_20

    .line 1105
    :cond_1d
    invoke-static {v0, v2, p2, v2}, Landroid/app/ActivityManager;->broadcastStickyIntent(Landroid/content/Intent;ILandroid/os/Bundle;I)V

    .line 1109
    :goto_20
    sget-object v1, Lcom/android/server/BatteryService;->sSystemUiPackage:Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1, v2, p2, v2}, Landroid/app/ActivityManager;->broadcastStickyIntent(Landroid/content/Intent;[Ljava/lang/String;ILandroid/os/Bundle;I)V

    .line 1111
    return-void
.end method

.method private cancelBatteryTempWarn(Z)V
    .registers 5
    .param p1, "isPressOk"    # Z

    .line 2463
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/BatteryService;->mLsetBatteryTempWarnTime:J

    .line 2464
    iget-boolean v0, p0, Lcom/android/server/BatteryService;->isBatteryTempDialogShowing:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_40

    iget-object v0, p0, Lcom/android/server/BatteryService;->mBatteryTempDialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_40

    iget-object v0, p0, Lcom/android/server/BatteryService;->mBatteryTempDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_40

    .line 2465
    iget-object v0, p0, Lcom/android/server/BatteryService;->mBatteryTempDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 2466
    iput-object v1, p0, Lcom/android/server/BatteryService;->mBatteryTempDialog:Landroid/app/AlertDialog;

    .line 2467
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/server/BatteryService;->isBatteryTempDialogShowing:Z

    .line 2468
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Cancel last warn:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_31

    const-string/jumbo v2, "user press ok"

    goto :goto_34

    :cond_31
    const-string/jumbo v2, "zone change or charger remove"

    :goto_34
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "BatteryTempWarn"

    invoke-static {v2, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2470
    :cond_40
    iget-object v0, p0, Lcom/android/server/BatteryService;->mDialogContentView:Landroid/widget/TextView;

    if-eqz v0, :cond_46

    .line 2471
    iput-object v1, p0, Lcom/android/server/BatteryService;->mDialogContentView:Landroid/widget/TextView;

    .line 2473
    :cond_46
    return-void
.end method

.method private cancelCurrentLimiteWarn(Z)V
    .registers 4
    .param p1, "isPressOk"    # Z

    .line 2512
    iget-boolean v0, p0, Lcom/android/server/BatteryService;->isCurrentLimiteShowing:Z

    if-eqz v0, :cond_3a

    iget-object v0, p0, Lcom/android/server/BatteryService;->mBatteryTempDialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_3a

    iget-object v0, p0, Lcom/android/server/BatteryService;->mBatteryTempDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_3a

    .line 2513
    iget-object v0, p0, Lcom/android/server/BatteryService;->mBatteryTempDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 2514
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/server/BatteryService;->mBatteryTempDialog:Landroid/app/AlertDialog;

    .line 2515
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/server/BatteryService;->isCurrentLimiteShowing:Z

    .line 2516
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Cancel last warn:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_2b

    const-string/jumbo v1, "user press ok"

    goto :goto_2e

    :cond_2b
    const-string/jumbo v1, "zone change or charger remove"

    :goto_2e
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BatteryTempWarn"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2518
    :cond_3a
    return-void
.end method

.method private cancelShutDownCountDownTask()V
    .registers 3

    .line 2788
    iget-object v0, p0, Lcom/android/server/BatteryService;->mBatteryTimer:Ljava/util/Timer;

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    .line 2789
    iget-object v0, p0, Lcom/android/server/BatteryService;->mBatteryTimer:Ljava/util/Timer;

    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    .line 2790
    iput-object v1, p0, Lcom/android/server/BatteryService;->mBatteryTimer:Ljava/util/Timer;

    .line 2792
    :cond_c
    iget-object v0, p0, Lcom/android/server/BatteryService;->mCountDownTask:Ljava/util/TimerTask;

    if-eqz v0, :cond_1c

    .line 2793
    iget-object v0, p0, Lcom/android/server/BatteryService;->mCountDownTask:Ljava/util/TimerTask;

    invoke-virtual {v0}, Ljava/util/TimerTask;->cancel()Z

    .line 2794
    iput-object v1, p0, Lcom/android/server/BatteryService;->mCountDownTask:Ljava/util/TimerTask;

    .line 2795
    const-string v0, "Battery temp query task end"

    invoke-static {v0}, Lcom/android/server/BatteryService;->printLog(Ljava/lang/String;)V

    .line 2797
    :cond_1c
    return-void
.end method

.method private cancelShutDownDialogTask()V
    .registers 3

    .line 2819
    iget-object v0, p0, Lcom/android/server/BatteryService;->mBatteryTimer:Ljava/util/Timer;

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    .line 2820
    iget-object v0, p0, Lcom/android/server/BatteryService;->mBatteryTimer:Ljava/util/Timer;

    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    .line 2821
    iput-object v1, p0, Lcom/android/server/BatteryService;->mBatteryTimer:Ljava/util/Timer;

    .line 2823
    :cond_c
    iget-object v0, p0, Lcom/android/server/BatteryService;->mAutoCloseDialogTask:Ljava/util/TimerTask;

    if-eqz v0, :cond_1c

    .line 2824
    iget-object v0, p0, Lcom/android/server/BatteryService;->mAutoCloseDialogTask:Ljava/util/TimerTask;

    invoke-virtual {v0}, Ljava/util/TimerTask;->cancel()Z

    .line 2825
    iput-object v1, p0, Lcom/android/server/BatteryService;->mAutoCloseDialogTask:Ljava/util/TimerTask;

    .line 2826
    const-string v0, "Battery dialog temp query task end"

    invoke-static {v0}, Lcom/android/server/BatteryService;->printLog(Ljava/lang/String;)V

    .line 2828
    :cond_1c
    return-void
.end method

.method private cancelUSBCurrentLimiteWarn(Z)V
    .registers 4
    .param p1, "isPressOk"    # Z

    .line 2693
    iget-boolean v0, p0, Lcom/android/server/BatteryService;->isUSBCurrentLimiteShowing:Z

    if-eqz v0, :cond_3a

    iget-object v0, p0, Lcom/android/server/BatteryService;->mBatteryTempDialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_3a

    iget-object v0, p0, Lcom/android/server/BatteryService;->mBatteryTempDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_3a

    .line 2694
    iget-object v0, p0, Lcom/android/server/BatteryService;->mBatteryTempDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 2695
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/server/BatteryService;->mBatteryTempDialog:Landroid/app/AlertDialog;

    .line 2696
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/server/BatteryService;->isUSBCurrentLimiteShowing:Z

    .line 2697
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Cancel last warn:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_2b

    const-string/jumbo v1, "user press ok"

    goto :goto_2e

    :cond_2b
    const-string/jumbo v1, "zone change or charger remove"

    :goto_2e
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "USBTempWarn"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2699
    :cond_3a
    return-void
.end method

.method private cancelUSBStopChargeWarn(Z)V
    .registers 4
    .param p1, "isPressOk"    # Z

    .line 2727
    iget-boolean v0, p0, Lcom/android/server/BatteryService;->isUSBStopChargeShowing:Z

    if-eqz v0, :cond_3a

    iget-object v0, p0, Lcom/android/server/BatteryService;->mBatteryTempDialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_3a

    iget-object v0, p0, Lcom/android/server/BatteryService;->mBatteryTempDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_3a

    .line 2728
    iget-object v0, p0, Lcom/android/server/BatteryService;->mBatteryTempDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 2729
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/server/BatteryService;->mBatteryTempDialog:Landroid/app/AlertDialog;

    .line 2730
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/server/BatteryService;->isUSBStopChargeShowing:Z

    .line 2731
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Cancel last warn:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_2b

    const-string/jumbo v1, "user press ok"

    goto :goto_2e

    :cond_2b
    const-string/jumbo v1, "zone change or charger remove"

    :goto_2e
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "USBTempWarn"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2733
    :cond_3a
    return-void
.end method

.method private checkEmmcTemp()V
    .registers 4

    .line 3234
    iget-object v0, p0, Lcom/android/server/BatteryService;->mEmmcModelName:Ljava/lang/String;

    if-eqz v0, :cond_8

    sget-boolean v0, Lcom/android/server/BatteryService;->DEBUG:Z

    if-eqz v0, :cond_e

    .line 3235
    :cond_8
    invoke-virtual {p0}, Lcom/android/server/BatteryService;->getEmmcModelName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/BatteryService;->mEmmcModelName:Ljava/lang/String;

    .line 3238
    :cond_e
    iget-object v0, p0, Lcom/android/server/BatteryService;->mEmmcModelName:Ljava/lang/String;

    if-eqz v0, :cond_38

    sget-boolean v0, Lcom/android/server/BatteryService;->DEBUG:Z

    if-eqz v0, :cond_38

    .line 3239
    sget-object v0, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "checkEmmcTemp() emmc:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/BatteryService;->mEmmcModelName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ",mEmmcTemChecked:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/server/BatteryService;->mEmmcTemChecked:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3242
    :cond_38
    iget-object v0, p0, Lcom/android/server/BatteryService;->mEmmcModelName:Ljava/lang/String;

    if-eqz v0, :cond_5d

    iget-object v0, p0, Lcom/android/server/BatteryService;->mEmmcModelName:Ljava/lang/String;

    const-string v1, "C9C762"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5d

    .line 3243
    iget-object v0, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v0, v0, Landroid/hardware/health/HealthInfo;->batteryTemperatureTenthsCelsius:I

    .line 3251
    .local v0, "temp":I
    const/16 v1, -0xc8

    if-gt v0, v1, :cond_58

    iget-boolean v2, p0, Lcom/android/server/BatteryService;->mEmmcTemChecked:Z

    if-nez v2, :cond_58

    .line 3252
    const/4 v2, 0x1

    invoke-direct {p0, v2}, Lcom/android/server/BatteryService;->showEmmcTempWarn(I)V

    .line 3253
    iput-boolean v2, p0, Lcom/android/server/BatteryService;->mEmmcTemChecked:Z

    .line 3261
    :cond_58
    if-le v0, v1, :cond_5d

    .line 3262
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/android/server/BatteryService;->mEmmcTemChecked:Z

    .line 3265
    .end local v0    # "temp":I
    :cond_5d
    return-void
.end method

.method private checkEmmcTempCmd(I)V
    .registers 3
    .param p1, "temp"    # I

    .line 3223
    const/16 v0, 0x2bc

    if-le p1, v0, :cond_8

    .line 3224
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/server/BatteryService;->showEmmcTempWarn(I)V

    .line 3227
    :cond_8
    const/16 v0, -0xc8

    if-ge p1, v0, :cond_10

    .line 3228
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/android/server/BatteryService;->showEmmcTempWarn(I)V

    .line 3230
    :cond_10
    return-void
.end method

.method private cleanHealthInfoHistory()V
    .registers 4

    .line 2847
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/system/battery-history/healthinfo.csv"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 2848
    .local v0, "file":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_17

    .line 2849
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 2850
    sget-object v1, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    const-string v2, " healthif.csv file deleted"

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2852
    :cond_17
    return-void
.end method

.method private coolDownIfNeeded(J)V
    .registers 5
    .param p1, "temp"    # J

    .line 1995
    iget-wide v0, p0, Lcom/android/server/BatteryService;->mCoolDownTemp:J

    cmp-long v0, p1, v0

    if-lez v0, :cond_11

    iget-boolean v0, p0, Lcom/android/server/BatteryService;->mTorchOn:Z

    if-eqz v0, :cond_11

    .line 1996
    invoke-direct {p0}, Lcom/android/server/BatteryService;->showCoolDownDialog()V

    .line 1997
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/server/BatteryService;->mCoolDownEnabled:Z

    goto :goto_22

    .line 1998
    :cond_11
    iget-boolean v0, p0, Lcom/android/server/BatteryService;->mCoolDownEnabled:Z

    if-eqz v0, :cond_1f

    iget-wide v0, p0, Lcom/android/server/BatteryService;->mRecoverTemp:J

    cmp-long v0, p1, v0

    if-lez v0, :cond_1f

    .line 1999
    invoke-direct {p0}, Lcom/android/server/BatteryService;->showCoolDownDialog()V

    goto :goto_22

    .line 2001
    :cond_1f
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/server/BatteryService;->mCoolDownEnabled:Z

    .line 2003
    :goto_22
    return-void
.end method

.method private createCountDownView(I)Landroid/widget/TextView;
    .registers 9
    .param p1, "messageId"    # I

    .line 2738
    iget-object v0, p0, Lcom/android/server/BatteryService;->mDialogContentView:Landroid/widget/TextView;

    if-nez v0, :cond_d

    .line 2739
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/android/server/BatteryService;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/server/BatteryService;->mDialogContentView:Landroid/widget/TextView;

    .line 2743
    :cond_d
    iget-object v0, p0, Lcom/android/server/BatteryService;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 2744
    .local v0, "metric":Landroid/util/DisplayMetrics;
    iget v1, v0, Landroid/util/DisplayMetrics;->density:F

    float-to-int v1, v1

    .line 2745
    .local v1, "multiple":I
    iget-object v2, p0, Lcom/android/server/BatteryService;->mDialogContentView:Landroid/widget/TextView;

    const v3, 0x103003e

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextAppearance(I)V

    .line 2748
    iget-object v2, p0, Lcom/android/server/BatteryService;->mDialogContentView:Landroid/widget/TextView;

    mul-int/lit8 v3, v1, 0x16

    mul-int/lit8 v4, v1, 0x1e

    mul-int/lit8 v5, v1, 0x6

    mul-int/lit8 v6, v1, 0x1e

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2749
    iget-object v2, p0, Lcom/android/server/BatteryService;->mDialogContentView:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/android/server/BatteryService;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2750
    iget-object v2, p0, Lcom/android/server/BatteryService;->mDialogContentView:Landroid/widget/TextView;

    return-object v2
.end method

.method private deleteSomeLine(Ljava/io/File;)V
    .registers 9
    .param p1, "file"    # Ljava/io/File;

    .line 2908
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/system/battery-history/healthinfo.csv"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 2910
    .local v0, "fileTemp":Ljava/io/File;
    :try_start_7
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/FileReader;

    invoke-direct {v2, p1}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 2911
    .local v1, "reader":Ljava/io/BufferedReader;
    new-instance v2, Ljava/io/PrintWriter;

    invoke-direct {v2, v0}, Ljava/io/PrintWriter;-><init>(Ljava/io/File;)V

    .line 2912
    .local v2, "writer":Ljava/io/PrintWriter;
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    .line 2913
    .local v3, "line":Ljava/lang/String;
    invoke-virtual {v2, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2914
    invoke-virtual {v2}, Ljava/io/PrintWriter;->flush()V

    .line 2915
    :goto_20
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v4

    move-object v3, v4

    if-eqz v4, :cond_38

    .line 2917
    const/4 v4, 0x0

    .line 2918
    .local v4, "i":I
    add-int/lit8 v5, v4, 0x1

    .end local v4    # "i":I
    .local v5, "i":I
    sget v6, Lcom/android/server/BatteryService;->HEALTHINFO_RECORDS_DELETE_ROWS:I

    if-ge v4, v6, :cond_2f

    .line 2919
    goto :goto_20

    .line 2921
    :cond_2f
    invoke-virtual {v2, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2922
    invoke-virtual {v2}, Ljava/io/PrintWriter;->flush()V

    .line 2923
    .end local v5    # "i":I
    goto :goto_20

    .line 2930
    .end local v1    # "reader":Ljava/io/BufferedReader;
    .end local v2    # "writer":Ljava/io/PrintWriter;
    .end local v3    # "line":Ljava/lang/String;
    :catch_36
    move-exception v1

    goto :goto_4d

    .line 2924
    .restart local v1    # "reader":Ljava/io/BufferedReader;
    .restart local v2    # "writer":Ljava/io/PrintWriter;
    .restart local v3    # "line":Ljava/lang/String;
    :cond_38
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    .line 2925
    invoke-virtual {v2}, Ljava/io/PrintWriter;->close()V

    .line 2927
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 2928
    invoke-virtual {v0, p1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 2929
    sget-object v4, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    const-string v5, " delete some lines in healthinfo csv file success!"

    invoke-static {v4, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4b
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_4b} :catch_36

    .line 2933
    nop

    .end local v1    # "reader":Ljava/io/BufferedReader;
    .end local v2    # "writer":Ljava/io/PrintWriter;
    .end local v3    # "line":Ljava/lang/String;
    goto :goto_67

    .line 2930
    :goto_4d
    nop

    .line 2931
    .local v1, "e":Ljava/io/IOException;
    sget-object v2, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " deleteSomeLine error"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2932
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    .line 2934
    .end local v1    # "e":Ljava/io/IOException;
    :goto_67
    return-void
.end method

.method static dumpHelp(Ljava/io/PrintWriter;)V
    .registers 4
    .param p0, "pw"    # Ljava/io/PrintWriter;

    .line 1270
    const-string v0, "Battery service (battery) commands:"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1271
    const-string v0, "  help"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1272
    const-string v0, "    Print this help text."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1273
    const-string v0, "ac|usb|wireless|dock|status|level|temp|present|counter|invalid"

    .line 1274
    .local v0, "getSetOptions":Ljava/lang/String;
    invoke-static {}, Lcom/android/internal/hidden_from_bootclasspath/android/os/Flags;->batteryServiceSupportCurrentAdbCommand()Z

    move-result v1

    if-eqz v1, :cond_29

    .line 1275
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v2, "|current_now|current_average"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1277
    :cond_29
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  get [-f] ["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1278
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  set [-f] ["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "] <value>"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1279
    const-string v1, "    Force a battery property value, freezing battery state."

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1280
    const-string v1, "    -f: force a battery change broadcast be sent, prints new sequence."

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1281
    const-string v2, "  unplug [-f]"

    invoke-virtual {p0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1282
    const-string v2, "    Force battery unplugged, freezing battery state."

    invoke-virtual {p0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1283
    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1284
    const-string v2, "  reset [-f]"

    invoke-virtual {p0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1285
    const-string v2, "    Unfreeze battery state, returning to current hardware values."

    invoke-virtual {p0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1286
    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1287
    sget-boolean v1, Landroid/os/Build;->IS_DEBUGGABLE:Z

    if-eqz v1, :cond_8d

    .line 1288
    const-string v1, "  suspend_input"

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1289
    const-string v1, "    Suspend charging even if plugged in. "

    invoke-virtual {p0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1291
    :cond_8d
    return-void
.end method

.method private dumpInternal(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 14
    .param p1, "fd"    # Ljava/io/FileDescriptor;
    .param p2, "pw"    # Ljava/io/PrintWriter;
    .param p3, "args"    # [Ljava/lang/String;

    .line 1580
    iget-object v0, p0, Lcom/android/server/BatteryService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1581
    if-eqz p3, :cond_13

    :try_start_5
    array-length v1, p3

    if-eqz v1, :cond_13

    const-string v1, "-a"

    const/4 v2, 0x0

    aget-object v2, p3, v2

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    :cond_13
    goto :goto_2e

    .line 1604
    :cond_14
    new-instance v2, Lcom/android/server/BatteryService$Shell;

    invoke-direct {v2, p0}, Lcom/android/server/BatteryService$Shell;-><init>(Lcom/android/server/BatteryService;)V

    .line 1605
    .local v2, "shell":Lcom/android/server/BatteryService$Shell;
    iget-object v3, p0, Lcom/android/server/BatteryService;->mBinderService:Lcom/android/server/BatteryService$BinderService;

    new-instance v9, Landroid/os/ResultReceiver;

    const/4 v1, 0x0

    invoke-direct {v9, v1}, Landroid/os/ResultReceiver;-><init>(Landroid/os/Handler;)V

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v8, 0x0

    move-object v5, p1

    move-object v7, p3

    invoke-virtual/range {v2 .. v9}, Landroid/os/ShellCommand;->exec(Landroid/os/Binder;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;[Ljava/lang/String;Landroid/os/ShellCallback;Landroid/os/ResultReceiver;)I

    goto/16 :goto_1c1

    .line 1607
    .end local v2    # "shell":Lcom/android/server/BatteryService$Shell;
    :catchall_2b
    move-exception v1

    goto/16 :goto_1c3

    .line 1582
    :goto_2e
    const-string v1, "Current Battery Service state:"

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1583
    iget-boolean v1, p0, Lcom/android/server/BatteryService;->mUpdatesStopped:Z

    if-eqz v1, :cond_3c

    .line 1584
    const-string v1, "  (UPDATES STOPPED -- use \'reset\' to restart)"

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1586
    :cond_3c
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  AC powered: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget-boolean v2, v2, Landroid/hardware/health/HealthInfo;->chargerAcOnline:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1587
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  USB powered: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget-boolean v2, v2, Landroid/hardware/health/HealthInfo;->chargerUsbOnline:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1588
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  Wireless powered: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget-boolean v2, v2, Landroid/hardware/health/HealthInfo;->chargerWirelessOnline:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1589
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  Dock powered: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget-boolean v2, v2, Landroid/hardware/health/HealthInfo;->chargerDockOnline:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1590
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  Max charging current: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v2, v2, Landroid/hardware/health/HealthInfo;->maxChargingCurrentMicroamps:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1591
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  Max charging voltage: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v2, v2, Landroid/hardware/health/HealthInfo;->maxChargingVoltageMicrovolts:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1592
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  Charge counter: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v2, v2, Landroid/hardware/health/HealthInfo;->batteryChargeCounterUah:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1593
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  status: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v2, v2, Landroid/hardware/health/HealthInfo;->batteryStatus:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1594
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  health: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v2, v2, Landroid/hardware/health/HealthInfo;->batteryHealth:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1595
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  present: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget-boolean v2, v2, Landroid/hardware/health/HealthInfo;->batteryPresent:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1596
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  level: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v2, v2, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1597
    const-string v1, "  scale: 100"

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1598
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  voltage: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v2, v2, Landroid/hardware/health/HealthInfo;->batteryVoltageMillivolts:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1599
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  temperature: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v2, v2, Landroid/hardware/health/HealthInfo;->batteryTemperatureTenthsCelsius:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1600
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  technology: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget-object v2, v2, Landroid/hardware/health/HealthInfo;->batteryTechnology:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1601
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  Charging state: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v2, v2, Landroid/hardware/health/HealthInfo;->chargingState:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1602
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  Charging policy: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v2, v2, Landroid/hardware/health/HealthInfo;->chargingPolicy:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1607
    :goto_1c1
    monitor-exit v0

    .line 1608
    return-void

    .line 1607
    :goto_1c3
    monitor-exit v0
    :try_end_1c4
    .catchall {:try_start_5 .. :try_end_1c4} :catchall_2b

    throw v1
.end method

.method private dumpProto(Ljava/io/FileDescriptor;)V
    .registers 8
    .param p1, "fd"    # Ljava/io/FileDescriptor;

    .line 1611
    new-instance v0, Landroid/util/proto/ProtoOutputStream;

    invoke-direct {v0, p1}, Landroid/util/proto/ProtoOutputStream;-><init>(Ljava/io/FileDescriptor;)V

    .line 1613
    .local v0, "proto":Landroid/util/proto/ProtoOutputStream;
    iget-object v1, p0, Lcom/android/server/BatteryService;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1614
    :try_start_8
    iget-boolean v2, p0, Lcom/android/server/BatteryService;->mUpdatesStopped:Z

    const-wide v3, 0x10800000001L

    invoke-virtual {v0, v3, v4, v2}, Landroid/util/proto/ProtoOutputStream;->write(JZ)V

    .line 1615
    const/4 v2, 0x0

    .line 1616
    .local v2, "batteryPluggedValue":I
    iget-object v3, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget-boolean v3, v3, Landroid/hardware/health/HealthInfo;->chargerAcOnline:Z

    if-eqz v3, :cond_1b

    .line 1617
    const/4 v2, 0x1

    goto :goto_33

    .line 1618
    :cond_1b
    iget-object v3, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget-boolean v3, v3, Landroid/hardware/health/HealthInfo;->chargerUsbOnline:Z

    if-eqz v3, :cond_23

    .line 1619
    const/4 v2, 0x2

    goto :goto_33

    .line 1620
    :cond_23
    iget-object v3, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget-boolean v3, v3, Landroid/hardware/health/HealthInfo;->chargerWirelessOnline:Z

    if-eqz v3, :cond_2b

    .line 1621
    const/4 v2, 0x4

    goto :goto_33

    .line 1622
    :cond_2b
    iget-object v3, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget-boolean v3, v3, Landroid/hardware/health/HealthInfo;->chargerDockOnline:Z

    if-eqz v3, :cond_33

    .line 1623
    const/16 v2, 0x8

    .line 1625
    :cond_33
    :goto_33
    const-wide v3, 0x10e00000002L

    invoke-virtual {v0, v3, v4, v2}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 1626
    iget-object v3, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v3, v3, Landroid/hardware/health/HealthInfo;->maxChargingCurrentMicroamps:I

    const-wide v4, 0x10500000003L

    invoke-virtual {v0, v4, v5, v3}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 1629
    iget-object v3, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v3, v3, Landroid/hardware/health/HealthInfo;->maxChargingVoltageMicrovolts:I

    const-wide v4, 0x10500000004L

    invoke-virtual {v0, v4, v5, v3}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 1632
    iget-object v3, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v3, v3, Landroid/hardware/health/HealthInfo;->batteryChargeCounterUah:I

    const-wide v4, 0x10500000005L

    invoke-virtual {v0, v4, v5, v3}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 1634
    iget-object v3, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v3, v3, Landroid/hardware/health/HealthInfo;->batteryStatus:I

    const-wide v4, 0x10e00000006L

    invoke-virtual {v0, v4, v5, v3}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 1635
    iget-object v3, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v3, v3, Landroid/hardware/health/HealthInfo;->batteryHealth:I

    const-wide v4, 0x10e00000007L

    invoke-virtual {v0, v4, v5, v3}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 1636
    iget-object v3, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget-boolean v3, v3, Landroid/hardware/health/HealthInfo;->batteryPresent:Z

    const-wide v4, 0x10800000008L

    invoke-virtual {v0, v4, v5, v3}, Landroid/util/proto/ProtoOutputStream;->write(JZ)V

    .line 1637
    iget-object v3, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v3, v3, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    const-wide v4, 0x10500000009L

    invoke-virtual {v0, v4, v5, v3}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 1638
    const-wide v3, 0x1050000000aL

    const/16 v5, 0x64

    invoke-virtual {v0, v3, v4, v5}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 1639
    iget-object v3, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v3, v3, Landroid/hardware/health/HealthInfo;->batteryVoltageMillivolts:I

    const-wide v4, 0x1050000000bL

    invoke-virtual {v0, v4, v5, v3}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 1640
    iget-object v3, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v3, v3, Landroid/hardware/health/HealthInfo;->batteryTemperatureTenthsCelsius:I

    const-wide v4, 0x1050000000cL

    invoke-virtual {v0, v4, v5, v3}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 1643
    iget-object v3, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget-object v3, v3, Landroid/hardware/health/HealthInfo;->batteryTechnology:Ljava/lang/String;

    const-wide v4, 0x1090000000dL

    invoke-virtual {v0, v4, v5, v3}, Landroid/util/proto/ProtoOutputStream;->write(JLjava/lang/String;)V

    .line 1644
    .end local v2    # "batteryPluggedValue":I
    monitor-exit v1
    :try_end_be
    .catchall {:try_start_8 .. :try_end_be} :catchall_c2

    .line 1645
    invoke-virtual {v0}, Landroid/util/proto/ProtoOutputStream;->flush()V

    .line 1646
    return-void

    .line 1644
    :catchall_c2
    move-exception v2

    :try_start_c3
    monitor-exit v1
    :try_end_c4
    .catchall {:try_start_c3 .. :try_end_c4} :catchall_c2

    throw v2
.end method

.method private exportCsv(Ljava/io/File;Ljava/util/List;)Z
    .registers 11
    .param p1, "file"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 2943
    .local p2, "dataList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/4 v0, 0x0

    .line 2944
    .local v0, "isSucess":Z
    const/4 v1, 0x0

    .line 2945
    .local v1, "out":Ljava/io/FileOutputStream;
    const/4 v2, 0x0

    .line 2946
    .local v2, "osw":Ljava/io/OutputStreamWriter;
    const/4 v3, 0x0

    .line 2948
    .local v3, "bw":Ljava/io/BufferedWriter;
    :try_start_4
    new-instance v4, Ljava/io/FileOutputStream;

    const/4 v5, 0x1

    invoke-direct {v4, p1, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    move-object v1, v4

    .line 2949
    new-instance v4, Ljava/io/OutputStreamWriter;

    invoke-direct {v4, v1}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;)V

    move-object v2, v4

    .line 2950
    new-instance v4, Ljava/io/BufferedWriter;

    invoke-direct {v4, v2}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    move-object v3, v4

    .line 2951
    if-eqz p2, :cond_3e

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_3e

    .line 2952
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_23
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3e

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 2953
    .local v5, "data":Ljava/lang/String;
    invoke-virtual {v3, v5}, Ljava/io/BufferedWriter;->append(Ljava/lang/CharSequence;)Ljava/io/Writer;

    move-result-object v6

    const-string v7, "\r\n"

    invoke-virtual {v6, v7}, Ljava/io/Writer;->append(Ljava/lang/CharSequence;)Ljava/io/Writer;
    :try_end_38
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_38} :catch_3c
    .catchall {:try_start_4 .. :try_end_38} :catchall_3a

    .line 2954
    nop

    .end local v5    # "data":Ljava/lang/String;
    goto :goto_23

    .line 2961
    :catchall_3a
    move-exception v4

    goto :goto_93

    .line 2957
    :catch_3c
    move-exception v4

    goto :goto_5e

    .line 2956
    :cond_3e
    const/4 v0, 0x1

    .line 2961
    nop

    .line 2963
    :try_start_40
    invoke-virtual {v3}, Ljava/io/BufferedWriter;->close()V
    :try_end_43
    .catch Ljava/io/IOException; {:try_start_40 .. :try_end_43} :catch_45

    .line 2964
    const/4 v3, 0x0

    .line 2967
    goto :goto_49

    .line 2965
    :catch_45
    move-exception v4

    .line 2966
    .local v4, "e":Ljava/io/IOException;
    invoke-virtual {v4}, Ljava/io/IOException;->printStackTrace()V

    .line 2969
    .end local v4    # "e":Ljava/io/IOException;
    :goto_49
    nop

    .line 2971
    :try_start_4a
    invoke-virtual {v2}, Ljava/io/OutputStreamWriter;->close()V
    :try_end_4d
    .catch Ljava/io/IOException; {:try_start_4a .. :try_end_4d} :catch_4f

    .line 2972
    const/4 v2, 0x0

    .line 2975
    goto :goto_53

    .line 2973
    :catch_4f
    move-exception v4

    .line 2974
    .restart local v4    # "e":Ljava/io/IOException;
    invoke-virtual {v4}, Ljava/io/IOException;->printStackTrace()V

    .line 2977
    .end local v4    # "e":Ljava/io/IOException;
    :goto_53
    nop

    .line 2979
    :try_start_54
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_57
    .catch Ljava/io/IOException; {:try_start_54 .. :try_end_57} :catch_59

    .line 2980
    :goto_57
    const/4 v1, 0x0

    .line 2983
    :goto_58
    goto :goto_92

    .line 2981
    :catch_59
    move-exception v4

    .line 2982
    .restart local v4    # "e":Ljava/io/IOException;
    invoke-virtual {v4}, Ljava/io/IOException;->printStackTrace()V

    .end local v4    # "e":Ljava/io/IOException;
    goto :goto_58

    .line 2957
    :goto_5e
    nop

    .line 2958
    .local v4, "e":Ljava/lang/Exception;
    :try_start_5f
    sget-object v5, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, " exportCsv"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_75
    .catchall {:try_start_5f .. :try_end_75} :catchall_3a

    .line 2959
    const/4 v0, 0x0

    .line 2961
    .end local v4    # "e":Ljava/lang/Exception;
    if-eqz v3, :cond_81

    .line 2963
    :try_start_78
    invoke-virtual {v3}, Ljava/io/BufferedWriter;->close()V
    :try_end_7b
    .catch Ljava/io/IOException; {:try_start_78 .. :try_end_7b} :catch_7d

    .line 2964
    const/4 v3, 0x0

    .line 2967
    goto :goto_81

    .line 2965
    :catch_7d
    move-exception v4

    .line 2966
    .local v4, "e":Ljava/io/IOException;
    invoke-virtual {v4}, Ljava/io/IOException;->printStackTrace()V

    .line 2969
    .end local v4    # "e":Ljava/io/IOException;
    :cond_81
    :goto_81
    if-eqz v2, :cond_8c

    .line 2971
    :try_start_83
    invoke-virtual {v2}, Ljava/io/OutputStreamWriter;->close()V
    :try_end_86
    .catch Ljava/io/IOException; {:try_start_83 .. :try_end_86} :catch_88

    .line 2972
    const/4 v2, 0x0

    .line 2975
    goto :goto_8c

    .line 2973
    :catch_88
    move-exception v4

    .line 2974
    .restart local v4    # "e":Ljava/io/IOException;
    invoke-virtual {v4}, Ljava/io/IOException;->printStackTrace()V

    .line 2977
    .end local v4    # "e":Ljava/io/IOException;
    :cond_8c
    :goto_8c
    if-eqz v1, :cond_92

    .line 2979
    :try_start_8e
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_91
    .catch Ljava/io/IOException; {:try_start_8e .. :try_end_91} :catch_59

    goto :goto_57

    .line 2986
    :cond_92
    :goto_92
    return v0

    .line 2961
    :goto_93
    if-eqz v3, :cond_9e

    .line 2963
    :try_start_95
    invoke-virtual {v3}, Ljava/io/BufferedWriter;->close()V
    :try_end_98
    .catch Ljava/io/IOException; {:try_start_95 .. :try_end_98} :catch_9a

    .line 2964
    const/4 v3, 0x0

    .line 2967
    goto :goto_9e

    .line 2965
    :catch_9a
    move-exception v5

    .line 2966
    .local v5, "e":Ljava/io/IOException;
    invoke-virtual {v5}, Ljava/io/IOException;->printStackTrace()V

    .line 2969
    .end local v5    # "e":Ljava/io/IOException;
    :cond_9e
    :goto_9e
    if-eqz v2, :cond_a9

    .line 2971
    :try_start_a0
    invoke-virtual {v2}, Ljava/io/OutputStreamWriter;->close()V
    :try_end_a3
    .catch Ljava/io/IOException; {:try_start_a0 .. :try_end_a3} :catch_a5

    .line 2972
    const/4 v2, 0x0

    .line 2975
    goto :goto_a9

    .line 2973
    :catch_a5
    move-exception v5

    .line 2974
    .restart local v5    # "e":Ljava/io/IOException;
    invoke-virtual {v5}, Ljava/io/IOException;->printStackTrace()V

    .line 2977
    .end local v5    # "e":Ljava/io/IOException;
    :cond_a9
    :goto_a9
    if-eqz v1, :cond_b4

    .line 2979
    :try_start_ab
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_ae
    .catch Ljava/io/IOException; {:try_start_ab .. :try_end_ae} :catch_b0

    .line 2980
    const/4 v1, 0x0

    .line 2983
    goto :goto_b4

    .line 2981
    :catch_b0
    move-exception v5

    .line 2982
    .restart local v5    # "e":Ljava/io/IOException;
    invoke-virtual {v5}, Ljava/io/IOException;->printStackTrace()V

    .line 2985
    .end local v5    # "e":Ljava/io/IOException;
    :cond_b4
    :goto_b4
    throw v4
.end method

.method private getBatteryTempZone(I)Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;
    .registers 4
    .param p1, "temperature"    # I

    .line 2389
    sget-object v0, Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;->NORMAL_CHARGE:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    .line 2390
    .local v0, "mBatteryTempZone":Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;
    const/16 v1, -0xc8

    if-gt p1, v1, :cond_9

    .line 2391
    sget-object v0, Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;->LOW_SHUTDOWN:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    goto :goto_31

    .line 2392
    :cond_9
    if-gt p1, v1, :cond_e

    .line 2393
    sget-object v0, Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;->LOW_SHUTDOWN_WARN:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    goto :goto_31

    .line 2394
    :cond_e
    const/16 v1, -0xaa

    if-gt p1, v1, :cond_15

    .line 2395
    sget-object v0, Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;->LOW_STOPCHARGE_WARN:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    goto :goto_31

    .line 2396
    :cond_15
    const/16 v1, 0x226

    if-ge p1, v1, :cond_1c

    .line 2397
    sget-object v0, Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;->NORMAL_CHARGE:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    goto :goto_31

    .line 2398
    :cond_1c
    const/16 v1, 0x28a

    if-ge p1, v1, :cond_23

    .line 2399
    sget-object v0, Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;->HIGH_STOPCHARGE_WARN:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    goto :goto_31

    .line 2400
    :cond_23
    const/16 v1, 0x2bc

    if-ge p1, v1, :cond_2a

    .line 2401
    sget-object v0, Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;->HIGH_SHUTDOWN_WARN:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    goto :goto_31

    .line 2402
    :cond_2a
    if-lt p1, v1, :cond_2f

    .line 2403
    sget-object v0, Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;->HIGH_SHUTDOWN:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    goto :goto_31

    .line 2405
    :cond_2f
    sget-object v0, Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;->NORMAL_CHARGE:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    .line 2407
    :goto_31
    return-object v0
.end method

.method private getIconLocked(I)I
    .registers 6
    .param p1, "level"    # I

    .line 1239
    iget-object v0, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v0, v0, Landroid/hardware/health/HealthInfo;->batteryStatus:I

    const/4 v1, 0x2

    const v2, 0x1080950

    if-ne v0, v1, :cond_b

    .line 1240
    return v2

    .line 1241
    :cond_b
    iget-object v0, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v0, v0, Landroid/hardware/health/HealthInfo;->batteryStatus:I

    const/4 v1, 0x3

    const v3, 0x1080942

    if-ne v0, v1, :cond_16

    .line 1242
    return v3

    .line 1243
    :cond_16
    iget-object v0, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v0, v0, Landroid/hardware/health/HealthInfo;->batteryStatus:I

    const/4 v1, 0x4

    if-eq v0, v1, :cond_24

    iget-object v0, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v0, v0, Landroid/hardware/health/HealthInfo;->batteryStatus:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_25

    :cond_24
    goto :goto_29

    .line 1252
    :cond_25
    const v0, 0x108095e

    return v0

    .line 1245
    :goto_29
    const/16 v0, 0xf

    invoke-direct {p0, v0}, Lcom/android/server/BatteryService;->isPoweredLocked(I)Z

    move-result v0

    if-eqz v0, :cond_3a

    iget-object v0, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v0, v0, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    const/16 v1, 0x64

    if-lt v0, v1, :cond_3a

    .line 1247
    return v2

    .line 1249
    :cond_3a
    return v3
.end method

.method private getLineNumber(Ljava/io/File;)J
    .registers 6
    .param p1, "file"    # Ljava/io/File;

    .line 2891
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 2893
    :try_start_6
    new-instance v0, Ljava/io/FileReader;

    invoke-direct {v0, p1}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    .line 2894
    .local v0, "fileReader":Ljava/io/FileReader;
    new-instance v1, Ljava/io/LineNumberReader;

    invoke-direct {v1, v0}, Ljava/io/LineNumberReader;-><init>(Ljava/io/Reader;)V

    .line 2895
    .local v1, "lineNumberReader":Ljava/io/LineNumberReader;
    const-wide v2, 0x7fffffffffffffffL

    invoke-virtual {v1, v2, v3}, Ljava/io/LineNumberReader;->skip(J)J

    .line 2896
    invoke-virtual {v1}, Ljava/io/LineNumberReader;->getLineNumber()I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    int-to-long v2, v2

    .line 2897
    .local v2, "lines":J
    invoke-virtual {v0}, Ljava/io/FileReader;->close()V

    .line 2898
    invoke-virtual {v1}, Ljava/io/LineNumberReader;->close()V
    :try_end_25
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_25} :catch_26

    .line 2899
    return-wide v2

    .line 2900
    .end local v0    # "fileReader":Ljava/io/FileReader;
    .end local v1    # "lineNumberReader":Ljava/io/LineNumberReader;
    .end local v2    # "lines":J
    :catch_26
    move-exception v0

    .line 2901
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 2904
    .end local v0    # "e":Ljava/io/IOException;
    :cond_2a
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method private getSensorTemp(Ljava/lang/String;)J
    .registers 15
    .param p1, "thermalType"    # Ljava/lang/String;

    .line 2531
    const-string v0, "/sys/class/thermal/thermal_zone"

    const/4 v1, 0x0

    .line 2532
    .local v1, "result":Ljava/lang/String;
    const/4 v2, 0x0

    .line 2533
    .local v2, "brType":Ljava/io/BufferedReader;
    const/4 v3, 0x0

    .line 2536
    .local v3, "brTemp":Ljava/io/BufferedReader;
    :try_start_5
    new-instance v4, Ljava/io/File;

    const-string v5, "/sys/class/thermal/"

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 2538
    .local v4, "dir":Ljava/io/File;
    new-instance v5, Lcom/android/server/BatteryService$18;

    invoke-direct {v5, p0}, Lcom/android/server/BatteryService$18;-><init>(Lcom/android/server/BatteryService;)V

    invoke-virtual {v4, v5}, Ljava/io/File;->listFiles(Ljava/io/FileFilter;)[Ljava/io/File;

    move-result-object v5

    .line 2548
    .local v5, "files":[Ljava/io/File;
    const/4 v6, -0x1

    .line 2549
    .local v6, "SIZE":I
    if-eqz v5, :cond_d2

    array-length v7, v5

    if-lez v7, :cond_d2

    .line 2550
    array-length v7, v5

    move v6, v7

    .line 2554
    const/4 v7, 0x0

    .line 2555
    .local v7, "line":Ljava/lang/String;
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_1f
    if-ge v8, v6, :cond_bc

    .line 2556
    new-instance v9, Ljava/io/BufferedReader;

    new-instance v10, Ljava/io/FileReader;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, "/type"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-direct {v10, v11}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v9, v10}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    move-object v2, v9

    .line 2557
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v9

    move-object v7, v9

    .line 2558
    if-eqz v7, :cond_b5

    invoke-virtual {v7, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_b5

    .line 2559
    new-instance v9, Ljava/io/BufferedReader;

    new-instance v10, Ljava/io/FileReader;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, "/temp"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-direct {v10, v11}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v9, v10}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    move-object v3, v9

    .line 2560
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v9

    move-object v7, v9

    .line 2561
    if-eqz v7, :cond_b5

    .line 2562
    sget-boolean v0, Lcom/android/server/BatteryService;->DEBUG:Z

    if-eqz v0, :cond_9e

    .line 2563
    sget-object v0, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v10, "get "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, " Tempretrue success: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v0, v9}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_9e

    .line 2575
    .end local v4    # "dir":Ljava/io/File;
    .end local v5    # "files":[Ljava/io/File;
    .end local v6    # "SIZE":I
    .end local v7    # "line":Ljava/lang/String;
    .end local v8    # "i":I
    :catchall_97
    move-exception v0

    goto/16 :goto_115

    .line 2572
    :catch_9a
    move-exception v0

    goto :goto_ea

    .line 2570
    :catch_9c
    move-exception v0

    goto :goto_fe

    .line 2565
    .restart local v4    # "dir":Ljava/io/File;
    .restart local v5    # "files":[Ljava/io/File;
    .restart local v6    # "SIZE":I
    .restart local v7    # "line":Ljava/lang/String;
    .restart local v8    # "i":I
    :cond_9e
    :goto_9e
    invoke-static {v7}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v9
    :try_end_a2
    .catch Ljava/io/FileNotFoundException; {:try_start_5 .. :try_end_a2} :catch_9c
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_a2} :catch_9a
    .catchall {:try_start_5 .. :try_end_a2} :catchall_97

    .line 2575
    nop

    .line 2577
    :try_start_a3
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_a6
    .catch Ljava/io/IOException; {:try_start_a3 .. :try_end_a6} :catch_a7

    .line 2580
    goto :goto_ab

    .line 2578
    :catch_a7
    move-exception v0

    .line 2579
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 2582
    .end local v0    # "e":Ljava/io/IOException;
    :goto_ab
    nop

    .line 2584
    :try_start_ac
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_af
    .catch Ljava/io/IOException; {:try_start_ac .. :try_end_af} :catch_b0

    .line 2587
    goto :goto_b4

    .line 2585
    :catch_b0
    move-exception v0

    .line 2586
    .restart local v0    # "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 2565
    .end local v0    # "e":Ljava/io/IOException;
    :goto_b4
    return-wide v9

    .line 2568
    :cond_b5
    :try_start_b5
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_b8
    .catch Ljava/io/FileNotFoundException; {:try_start_b5 .. :try_end_b8} :catch_9c
    .catch Ljava/lang/Exception; {:try_start_b5 .. :try_end_b8} :catch_9a
    .catchall {:try_start_b5 .. :try_end_b8} :catchall_97

    .line 2555
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_1f

    :cond_bc
    nop

    .line 2575
    .end local v4    # "dir":Ljava/io/File;
    .end local v5    # "files":[Ljava/io/File;
    .end local v6    # "SIZE":I
    .end local v7    # "line":Ljava/lang/String;
    .end local v8    # "i":I
    if-eqz v3, :cond_c7

    .line 2577
    :try_start_bf
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_c2
    .catch Ljava/io/IOException; {:try_start_bf .. :try_end_c2} :catch_c3

    .line 2580
    goto :goto_c7

    .line 2578
    :catch_c3
    move-exception v0

    .line 2579
    .restart local v0    # "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 2582
    .end local v0    # "e":Ljava/io/IOException;
    :cond_c7
    :goto_c7
    if-eqz v2, :cond_112

    .line 2584
    :try_start_c9
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_cc
    .catch Ljava/io/IOException; {:try_start_c9 .. :try_end_cc} :catch_cd

    .line 2587
    :goto_cc
    goto :goto_112

    .line 2585
    :catch_cd
    move-exception v0

    .line 2586
    .restart local v0    # "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .end local v0    # "e":Ljava/io/IOException;
    goto :goto_cc

    .line 2552
    .restart local v4    # "dir":Ljava/io/File;
    .restart local v5    # "files":[Ljava/io/File;
    .restart local v6    # "SIZE":I
    :cond_d2
    nop

    .line 2575
    if-eqz v3, :cond_dd

    .line 2577
    :try_start_d5
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_d8
    .catch Ljava/io/IOException; {:try_start_d5 .. :try_end_d8} :catch_d9

    .line 2580
    goto :goto_dd

    .line 2578
    :catch_d9
    move-exception v0

    .line 2579
    .restart local v0    # "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 2582
    .end local v0    # "e":Ljava/io/IOException;
    :cond_dd
    :goto_dd
    if-eqz v2, :cond_e7

    .line 2584
    :try_start_df
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_e2
    .catch Ljava/io/IOException; {:try_start_df .. :try_end_e2} :catch_e3

    .line 2587
    goto :goto_e7

    .line 2585
    :catch_e3
    move-exception v0

    .line 2586
    .restart local v0    # "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 2552
    .end local v0    # "e":Ljava/io/IOException;
    :cond_e7
    :goto_e7
    const-wide/16 v7, -0x1

    return-wide v7

    .line 2572
    .end local v4    # "dir":Ljava/io/File;
    .end local v5    # "files":[Ljava/io/File;
    .end local v6    # "SIZE":I
    :goto_ea
    nop

    .line 2573
    .local v0, "e":Ljava/lang/Exception;
    :try_start_eb
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_ee
    .catchall {:try_start_eb .. :try_end_ee} :catchall_97

    .line 2575
    .end local v0    # "e":Ljava/lang/Exception;
    if-eqz v3, :cond_f8

    .line 2577
    :try_start_f0
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_f3
    .catch Ljava/io/IOException; {:try_start_f0 .. :try_end_f3} :catch_f4

    .line 2580
    goto :goto_f8

    .line 2578
    :catch_f4
    move-exception v0

    .line 2579
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 2582
    .end local v0    # "e":Ljava/io/IOException;
    :cond_f8
    :goto_f8
    if-eqz v2, :cond_112

    .line 2584
    :try_start_fa
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_fd
    .catch Ljava/io/IOException; {:try_start_fa .. :try_end_fd} :catch_cd

    goto :goto_cc

    .line 2570
    :goto_fe
    nop

    .line 2571
    .local v0, "e":Ljava/io/FileNotFoundException;
    :try_start_ff
    invoke-virtual {v0}, Ljava/io/FileNotFoundException;->printStackTrace()V
    :try_end_102
    .catchall {:try_start_ff .. :try_end_102} :catchall_97

    .line 2575
    .end local v0    # "e":Ljava/io/FileNotFoundException;
    if-eqz v3, :cond_10c

    .line 2577
    :try_start_104
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_107
    .catch Ljava/io/IOException; {:try_start_104 .. :try_end_107} :catch_108

    .line 2580
    goto :goto_10c

    .line 2578
    :catch_108
    move-exception v0

    .line 2579
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 2582
    .end local v0    # "e":Ljava/io/IOException;
    :cond_10c
    :goto_10c
    if-eqz v2, :cond_112

    .line 2584
    :try_start_10e
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_111
    .catch Ljava/io/IOException; {:try_start_10e .. :try_end_111} :catch_cd

    goto :goto_cc

    .line 2591
    :cond_112
    :goto_112
    const-wide/16 v4, 0x0

    return-wide v4

    .line 2575
    :goto_115
    if-eqz v3, :cond_11f

    .line 2577
    :try_start_117
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_11a
    .catch Ljava/io/IOException; {:try_start_117 .. :try_end_11a} :catch_11b

    .line 2580
    goto :goto_11f

    .line 2578
    :catch_11b
    move-exception v4

    .line 2579
    .local v4, "e":Ljava/io/IOException;
    invoke-virtual {v4}, Ljava/io/IOException;->printStackTrace()V

    .line 2582
    .end local v4    # "e":Ljava/io/IOException;
    :cond_11f
    :goto_11f
    if-eqz v2, :cond_129

    .line 2584
    :try_start_121
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_124
    .catch Ljava/io/IOException; {:try_start_121 .. :try_end_124} :catch_125

    .line 2587
    goto :goto_129

    .line 2585
    :catch_125
    move-exception v4

    .line 2586
    .restart local v4    # "e":Ljava/io/IOException;
    invoke-virtual {v4}, Ljava/io/IOException;->printStackTrace()V

    .line 2589
    .end local v4    # "e":Ljava/io/IOException;
    :cond_129
    :goto_129
    throw v0
.end method

.method public static getThermalInfo()J
    .registers 13

    .line 1931
    const-string v0, "/sys/class/thermal/thermal_zone"

    const/4 v1, 0x0

    .line 1932
    .local v1, "result":Ljava/lang/String;
    const/4 v2, 0x0

    .line 1933
    .local v2, "brType":Ljava/io/BufferedReader;
    const/4 v3, 0x0

    .line 1936
    .local v3, "brTemp":Ljava/io/BufferedReader;
    :try_start_5
    new-instance v4, Ljava/io/File;

    const-string v5, "/sys/class/thermal/"

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1938
    .local v4, "dir":Ljava/io/File;
    new-instance v5, Lcom/android/server/BatteryService$9;

    invoke-direct {v5}, Lcom/android/server/BatteryService$9;-><init>()V

    invoke-virtual {v4, v5}, Ljava/io/File;->listFiles(Ljava/io/FileFilter;)[Ljava/io/File;

    move-result-object v5

    .line 1948
    .local v5, "files":[Ljava/io/File;
    const/4 v6, -0x1

    .line 1949
    .local v6, "SIZE":I
    if-eqz v5, :cond_cc

    array-length v7, v5

    if-lez v7, :cond_cc

    .line 1950
    array-length v7, v5

    move v6, v7

    .line 1954
    const/4 v7, 0x0

    .line 1955
    .local v7, "line":Ljava/lang/String;
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_1f
    if-ge v8, v6, :cond_b6

    .line 1956
    new-instance v9, Ljava/io/BufferedReader;

    new-instance v10, Ljava/io/FileReader;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, "/type"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-direct {v10, v11}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v9, v10}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    move-object v2, v9

    .line 1957
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v9

    move-object v7, v9

    .line 1958
    if-eqz v7, :cond_af

    const-string v9, "camera-therm-usr"

    invoke-virtual {v7, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_af

    .line 1959
    new-instance v9, Ljava/io/BufferedReader;

    new-instance v10, Ljava/io/FileReader;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, "/temp"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-direct {v10, v11}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v9, v10}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    move-object v3, v9

    .line 1960
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v9

    move-object v7, v9

    .line 1961
    if-eqz v7, :cond_af

    .line 1962
    sget-boolean v0, Lcom/android/server/BatteryService;->DEBUG:Z

    if-eqz v0, :cond_98

    .line 1963
    sget-object v0, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v10, "get quiet-therm-usr Tempretrue success:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v0, v9}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_98

    .line 1975
    .end local v4    # "dir":Ljava/io/File;
    .end local v5    # "files":[Ljava/io/File;
    .end local v6    # "SIZE":I
    .end local v7    # "line":Ljava/lang/String;
    .end local v8    # "i":I
    :catchall_91
    move-exception v0

    goto/16 :goto_10f

    .line 1972
    :catch_94
    move-exception v0

    goto :goto_e4

    .line 1970
    :catch_96
    move-exception v0

    goto :goto_f8

    .line 1965
    .restart local v4    # "dir":Ljava/io/File;
    .restart local v5    # "files":[Ljava/io/File;
    .restart local v6    # "SIZE":I
    .restart local v7    # "line":Ljava/lang/String;
    .restart local v8    # "i":I
    :cond_98
    :goto_98
    invoke-static {v7}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v9
    :try_end_9c
    .catch Ljava/io/FileNotFoundException; {:try_start_5 .. :try_end_9c} :catch_96
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_9c} :catch_94
    .catchall {:try_start_5 .. :try_end_9c} :catchall_91

    .line 1975
    nop

    .line 1977
    :try_start_9d
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_a0
    .catch Ljava/io/IOException; {:try_start_9d .. :try_end_a0} :catch_a1

    .line 1980
    goto :goto_a5

    .line 1978
    :catch_a1
    move-exception v0

    .line 1979
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 1982
    .end local v0    # "e":Ljava/io/IOException;
    :goto_a5
    nop

    .line 1984
    :try_start_a6
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_a9
    .catch Ljava/io/IOException; {:try_start_a6 .. :try_end_a9} :catch_aa

    .line 1987
    goto :goto_ae

    .line 1985
    :catch_aa
    move-exception v0

    .line 1986
    .restart local v0    # "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 1965
    .end local v0    # "e":Ljava/io/IOException;
    :goto_ae
    return-wide v9

    .line 1968
    :cond_af
    :try_start_af
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_b2
    .catch Ljava/io/FileNotFoundException; {:try_start_af .. :try_end_b2} :catch_96
    .catch Ljava/lang/Exception; {:try_start_af .. :try_end_b2} :catch_94
    .catchall {:try_start_af .. :try_end_b2} :catchall_91

    .line 1955
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_1f

    :cond_b6
    nop

    .line 1975
    .end local v4    # "dir":Ljava/io/File;
    .end local v5    # "files":[Ljava/io/File;
    .end local v6    # "SIZE":I
    .end local v7    # "line":Ljava/lang/String;
    .end local v8    # "i":I
    if-eqz v3, :cond_c1

    .line 1977
    :try_start_b9
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_bc
    .catch Ljava/io/IOException; {:try_start_b9 .. :try_end_bc} :catch_bd

    .line 1980
    goto :goto_c1

    .line 1978
    :catch_bd
    move-exception v0

    .line 1979
    .restart local v0    # "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 1982
    .end local v0    # "e":Ljava/io/IOException;
    :cond_c1
    :goto_c1
    if-eqz v2, :cond_10c

    .line 1984
    :try_start_c3
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_c6
    .catch Ljava/io/IOException; {:try_start_c3 .. :try_end_c6} :catch_c7

    .line 1987
    :goto_c6
    goto :goto_10c

    .line 1985
    :catch_c7
    move-exception v0

    .line 1986
    .restart local v0    # "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .end local v0    # "e":Ljava/io/IOException;
    goto :goto_c6

    .line 1952
    .restart local v4    # "dir":Ljava/io/File;
    .restart local v5    # "files":[Ljava/io/File;
    .restart local v6    # "SIZE":I
    :cond_cc
    nop

    .line 1975
    if-eqz v3, :cond_d7

    .line 1977
    :try_start_cf
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_d2
    .catch Ljava/io/IOException; {:try_start_cf .. :try_end_d2} :catch_d3

    .line 1980
    goto :goto_d7

    .line 1978
    :catch_d3
    move-exception v0

    .line 1979
    .restart local v0    # "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 1982
    .end local v0    # "e":Ljava/io/IOException;
    :cond_d7
    :goto_d7
    if-eqz v2, :cond_e1

    .line 1984
    :try_start_d9
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_dc
    .catch Ljava/io/IOException; {:try_start_d9 .. :try_end_dc} :catch_dd

    .line 1987
    goto :goto_e1

    .line 1985
    :catch_dd
    move-exception v0

    .line 1986
    .restart local v0    # "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 1952
    .end local v0    # "e":Ljava/io/IOException;
    :cond_e1
    :goto_e1
    const-wide/16 v7, -0x1

    return-wide v7

    .line 1972
    .end local v4    # "dir":Ljava/io/File;
    .end local v5    # "files":[Ljava/io/File;
    .end local v6    # "SIZE":I
    :goto_e4
    nop

    .line 1973
    .local v0, "e":Ljava/lang/Exception;
    :try_start_e5
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_e8
    .catchall {:try_start_e5 .. :try_end_e8} :catchall_91

    .line 1975
    .end local v0    # "e":Ljava/lang/Exception;
    if-eqz v3, :cond_f2

    .line 1977
    :try_start_ea
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_ed
    .catch Ljava/io/IOException; {:try_start_ea .. :try_end_ed} :catch_ee

    .line 1980
    goto :goto_f2

    .line 1978
    :catch_ee
    move-exception v0

    .line 1979
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 1982
    .end local v0    # "e":Ljava/io/IOException;
    :cond_f2
    :goto_f2
    if-eqz v2, :cond_10c

    .line 1984
    :try_start_f4
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_f7
    .catch Ljava/io/IOException; {:try_start_f4 .. :try_end_f7} :catch_c7

    goto :goto_c6

    .line 1970
    :goto_f8
    nop

    .line 1971
    .local v0, "e":Ljava/io/FileNotFoundException;
    :try_start_f9
    invoke-virtual {v0}, Ljava/io/FileNotFoundException;->printStackTrace()V
    :try_end_fc
    .catchall {:try_start_f9 .. :try_end_fc} :catchall_91

    .line 1975
    .end local v0    # "e":Ljava/io/FileNotFoundException;
    if-eqz v3, :cond_106

    .line 1977
    :try_start_fe
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_101
    .catch Ljava/io/IOException; {:try_start_fe .. :try_end_101} :catch_102

    .line 1980
    goto :goto_106

    .line 1978
    :catch_102
    move-exception v0

    .line 1979
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 1982
    .end local v0    # "e":Ljava/io/IOException;
    :cond_106
    :goto_106
    if-eqz v2, :cond_10c

    .line 1984
    :try_start_108
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_10b
    .catch Ljava/io/IOException; {:try_start_108 .. :try_end_10b} :catch_c7

    goto :goto_c6

    .line 1991
    :cond_10c
    :goto_10c
    const-wide/16 v4, 0x0

    return-wide v4

    .line 1975
    :goto_10f
    if-eqz v3, :cond_119

    .line 1977
    :try_start_111
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_114
    .catch Ljava/io/IOException; {:try_start_111 .. :try_end_114} :catch_115

    .line 1980
    goto :goto_119

    .line 1978
    :catch_115
    move-exception v4

    .line 1979
    .local v4, "e":Ljava/io/IOException;
    invoke-virtual {v4}, Ljava/io/IOException;->printStackTrace()V

    .line 1982
    .end local v4    # "e":Ljava/io/IOException;
    :cond_119
    :goto_119
    if-eqz v2, :cond_123

    .line 1984
    :try_start_11b
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_11e
    .catch Ljava/io/IOException; {:try_start_11b .. :try_end_11e} :catch_11f

    .line 1987
    goto :goto_123

    .line 1985
    :catch_11f
    move-exception v4

    .line 1986
    .restart local v4    # "e":Ljava/io/IOException;
    invoke-virtual {v4}, Ljava/io/IOException;->printStackTrace()V

    .line 1989
    .end local v4    # "e":Ljava/io/IOException;
    :cond_123
    :goto_123
    throw v0
.end method

.method private getTopPackage()Ljava/lang/String;
    .registers 2

    .line 3364
    invoke-direct {p0}, Lcom/android/server/BatteryService;->getTopPackageEx()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getTopPackageEx()Ljava/lang/String;
    .registers 4

    .line 3369
    const/4 v0, 0x0

    .line 3371
    .local v0, "pkgName":Ljava/lang/String;
    iget-boolean v1, p0, Lcom/android/server/BatteryService;->mCurrentInteractiveState:Z

    if-eqz v1, :cond_f

    .line 3372
    const-string/jumbo v1, "sys.topAppComponent"

    const-string v2, ""

    invoke-static {v1, v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_11

    .line 3374
    :cond_f
    const-string v0, "ScreeenOff"

    .line 3376
    :goto_11
    return-object v0
.end method

.method private importCsv(Ljava/io/File;)Ljava/util/List;
    .registers 6
    .param p1, "file"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 2995
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2996
    .local v0, "dataList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/4 v1, 0x0

    .line 2998
    .local v1, "br":Ljava/io/BufferedReader;
    :try_start_6
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/FileReader;

    invoke-direct {v3, p1}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    move-object v1, v2

    .line 2999
    const-string v2, ""

    .line 3000
    .local v2, "line":Ljava/lang/String;
    :goto_13
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    move-object v2, v3

    if-eqz v3, :cond_22

    .line 3001
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_1d} :catch_20
    .catchall {:try_start_6 .. :try_end_1d} :catchall_1e

    goto :goto_13

    .line 3006
    .end local v2    # "line":Ljava/lang/String;
    :catchall_1e
    move-exception v2

    goto :goto_2e

    .line 3003
    :catch_20
    move-exception v2

    goto :goto_3a

    .line 3000
    .restart local v2    # "line":Ljava/lang/String;
    :cond_22
    nop

    .line 3006
    .end local v2    # "line":Ljava/lang/String;
    nop

    .line 3008
    :try_start_24
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_27
    .catch Ljava/io/IOException; {:try_start_24 .. :try_end_27} :catch_29

    .line 3009
    :goto_27
    const/4 v1, 0x0

    .line 3012
    :goto_28
    goto :goto_41

    .line 3010
    :catch_29
    move-exception v2

    .line 3011
    .local v2, "e":Ljava/io/IOException;
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    .end local v2    # "e":Ljava/io/IOException;
    goto :goto_28

    .line 3006
    :goto_2e
    if-eqz v1, :cond_39

    .line 3008
    :try_start_30
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_33
    .catch Ljava/io/IOException; {:try_start_30 .. :try_end_33} :catch_35

    .line 3009
    const/4 v1, 0x0

    .line 3012
    goto :goto_39

    .line 3010
    :catch_35
    move-exception v3

    .line 3011
    .local v3, "e":Ljava/io/IOException;
    invoke-virtual {v3}, Ljava/io/IOException;->printStackTrace()V

    .line 3014
    .end local v3    # "e":Ljava/io/IOException;
    :cond_39
    :goto_39
    throw v2

    .line 3003
    :goto_3a
    nop

    .line 3006
    if-eqz v1, :cond_41

    .line 3008
    :try_start_3d
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_40
    .catch Ljava/io/IOException; {:try_start_3d .. :try_end_40} :catch_29

    goto :goto_27

    .line 3015
    :cond_41
    :goto_41
    return-object v0
.end method

.method private isMonkeyRunning()Z
    .registers 2

    .line 3311
    const/4 v0, 0x0

    return v0
.end method

.method private isPoweredLocked(I)Z
    .registers 4
    .param p1, "plugTypeSet"    # I

    .line 526
    iget-object v0, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v0, v0, Landroid/hardware/health/HealthInfo;->batteryStatus:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_8

    .line 527
    return v1

    .line 529
    :cond_8
    and-int/lit8 v0, p1, 0x1

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget-boolean v0, v0, Landroid/hardware/health/HealthInfo;->chargerAcOnline:Z

    if-eqz v0, :cond_13

    .line 531
    return v1

    .line 533
    :cond_13
    and-int/lit8 v0, p1, 0x2

    if-eqz v0, :cond_1e

    iget-object v0, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget-boolean v0, v0, Landroid/hardware/health/HealthInfo;->chargerUsbOnline:Z

    if-eqz v0, :cond_1e

    .line 535
    return v1

    .line 537
    :cond_1e
    and-int/lit8 v0, p1, 0x4

    if-eqz v0, :cond_29

    iget-object v0, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget-boolean v0, v0, Landroid/hardware/health/HealthInfo;->chargerWirelessOnline:Z

    if-eqz v0, :cond_29

    .line 539
    return v1

    .line 541
    :cond_29
    and-int/lit8 v0, p1, 0x8

    if-eqz v0, :cond_34

    iget-object v0, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget-boolean v0, v0, Landroid/hardware/health/HealthInfo;->chargerDockOnline:Z

    if-eqz v0, :cond_34

    .line 543
    return v1

    .line 545
    :cond_34
    const/4 v0, 0x0

    return v0
.end method

.method private synthetic lambda$resetBattery$6(ZLjava/io/PrintWriter;)V
    .registers 3
    .param p1, "forceUpdate"    # Z
    .param p2, "pw"    # Ljava/io/PrintWriter;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1555
    invoke-direct {p0, p1, p2}, Lcom/android/server/BatteryService;->processValuesLocked(ZLjava/io/PrintWriter;)V

    return-void
.end method

.method private synthetic lambda$sendBatteryChangedIntentLocked$2(Landroid/content/Intent;)V
    .registers 4
    .param p1, "intent"    # Landroid/content/Intent;

    .line 1090
    iget-object v0, p0, Lcom/android/server/BatteryService;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/android/server/BatteryService;->mBatteryChangedOptions:Landroid/os/Bundle;

    invoke-static {v0, p1, v1}, Lcom/android/server/BatteryService;->broadcastBatteryChangedIntent(Landroid/content/Context;Landroid/content/Intent;Landroid/os/Bundle;)V

    return-void
.end method

.method private synthetic lambda$setBatteryLevel$4(Z)V
    .registers 2
    .param p1, "forceUpdate"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1536
    invoke-direct {p0, p1}, Lcom/android/server/BatteryService;->processValuesLocked(Z)V

    return-void
.end method

.method private synthetic lambda$setChargerAcOnline$3(Z)V
    .registers 2
    .param p1, "forceUpdate"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1527
    invoke-direct {p0, p1}, Lcom/android/server/BatteryService;->processValuesLocked(Z)V

    return-void
.end method

.method private synthetic lambda$shutdownIfNoPowerLocked$0(Landroid/content/Intent;)V
    .registers 2
    .param p1, "intent"    # Landroid/content/Intent;

    .line 597
    invoke-direct {p0, p1}, Lcom/android/server/BatteryService;->startShutdownActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private synthetic lambda$shutdownIfOverTempLocked$1(Landroid/content/Intent;)V
    .registers 2
    .param p1, "intent"    # Landroid/content/Intent;

    .line 616
    invoke-direct {p0, p1}, Lcom/android/server/BatteryService;->startShutdownActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private synthetic lambda$unplugBattery$5(ZLjava/io/PrintWriter;)V
    .registers 3
    .param p1, "forceUpdate"    # Z
    .param p2, "pw"    # Ljava/io/PrintWriter;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1548
    invoke-direct {p0, p1, p2}, Lcom/android/server/BatteryService;->processValuesLocked(ZLjava/io/PrintWriter;)V

    return-void
.end method

.method private logBatteryStatsLocked()V
    .registers 10

    .line 1174
    const-string v0, "failed to delete temporary dumpsys file: "

    const-string v1, "failed to close dumpsys output stream"

    const-string v2, "batterystats"

    invoke-static {v2}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v2

    .line 1175
    .local v2, "batteryInfoService":Landroid/os/IBinder;
    if-nez v2, :cond_d

    return-void

    .line 1177
    :cond_d
    iget-object v3, p0, Lcom/android/server/BatteryService;->mContext:Landroid/content/Context;

    const-string v4, "dropbox"

    invoke-virtual {v3, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/DropBoxManager;

    .line 1178
    .local v3, "db":Landroid/os/DropBoxManager;
    if-eqz v3, :cond_21

    const-string v4, "BATTERY_DISCHARGE_INFO"

    invoke-virtual {v3, v4}, Landroid/os/DropBoxManager;->isTagEnabled(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_23

    :cond_21
    goto/16 :goto_eb

    .line 1180
    :cond_23
    const/4 v5, 0x0

    .line 1181
    .local v5, "dumpFile":Ljava/io/File;
    const/4 v6, 0x0

    .line 1184
    .local v6, "dumpStream":Ljava/io/FileOutputStream;
    :try_start_25
    new-instance v7, Ljava/io/File;

    const-string v8, "/data/system/batterystats.dump"

    invoke-direct {v7, v8}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object v5, v7

    .line 1185
    new-instance v7, Ljava/io/FileOutputStream;

    invoke-direct {v7, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    move-object v6, v7

    .line 1186
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v7

    sget-object v8, Lcom/android/server/BatteryService;->DUMPSYS_ARGS:[Ljava/lang/String;

    invoke-interface {v2, v7, v8}, Landroid/os/IBinder;->dump(Ljava/io/FileDescriptor;[Ljava/lang/String;)V

    .line 1187
    invoke-static {v6}, Landroid/os/FileUtils;->sync(Ljava/io/FileOutputStream;)Z

    .line 1190
    const/4 v7, 0x2

    invoke-virtual {v3, v4, v5, v7}, Landroid/os/DropBoxManager;->addFile(Ljava/lang/String;Ljava/io/File;I)V
    :try_end_43
    .catch Landroid/os/RemoteException; {:try_start_25 .. :try_end_43} :catch_71
    .catch Ljava/io/IOException; {:try_start_25 .. :try_end_43} :catch_6f
    .catchall {:try_start_25 .. :try_end_43} :catchall_6d

    .line 1197
    nop

    .line 1199
    :try_start_44
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V
    :try_end_47
    .catch Ljava/io/IOException; {:try_start_44 .. :try_end_47} :catch_48

    .line 1202
    goto :goto_4e

    .line 1200
    :catch_48
    move-exception v4

    .line 1201
    .local v4, "e":Ljava/io/IOException;
    sget-object v7, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    invoke-static {v7, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1204
    .end local v4    # "e":Ljava/io/IOException;
    :goto_4e
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    move-result v1

    if-nez v1, :cond_bd

    .line 1205
    sget-object v1, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    :goto_5b
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1206
    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1205
    invoke-static {v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_bd

    .line 1197
    :catchall_6d
    move-exception v4

    goto :goto_be

    .line 1193
    :catch_6f
    move-exception v4

    goto :goto_73

    .line 1191
    :catch_71
    move-exception v4

    goto :goto_98

    .line 1193
    :goto_73
    nop

    .line 1194
    .restart local v4    # "e":Ljava/io/IOException;
    :try_start_74
    sget-object v7, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    const-string v8, "failed to write dumpsys file"

    invoke-static {v7, v8, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_7b
    .catchall {:try_start_74 .. :try_end_7b} :catchall_6d

    .line 1197
    nop

    .end local v4    # "e":Ljava/io/IOException;
    if-eqz v6, :cond_88

    .line 1199
    :try_start_7e
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V
    :try_end_81
    .catch Ljava/io/IOException; {:try_start_7e .. :try_end_81} :catch_82

    .line 1202
    goto :goto_88

    .line 1200
    :catch_82
    move-exception v4

    .line 1201
    .restart local v4    # "e":Ljava/io/IOException;
    sget-object v7, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    invoke-static {v7, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1204
    .end local v4    # "e":Ljava/io/IOException;
    :cond_88
    :goto_88
    if-eqz v5, :cond_bd

    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    move-result v1

    if-nez v1, :cond_bd

    .line 1205
    sget-object v1, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    goto :goto_5b

    .line 1191
    :goto_98
    nop

    .line 1192
    .local v4, "e":Landroid/os/RemoteException;
    :try_start_99
    sget-object v7, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    const-string v8, "failed to dump battery service"

    invoke-static {v7, v8, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_a0
    .catchall {:try_start_99 .. :try_end_a0} :catchall_6d

    .line 1197
    nop

    .end local v4    # "e":Landroid/os/RemoteException;
    if-eqz v6, :cond_ad

    .line 1199
    :try_start_a3
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V
    :try_end_a6
    .catch Ljava/io/IOException; {:try_start_a3 .. :try_end_a6} :catch_a7

    .line 1202
    goto :goto_ad

    .line 1200
    :catch_a7
    move-exception v4

    .line 1201
    .local v4, "e":Ljava/io/IOException;
    sget-object v7, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    invoke-static {v7, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1204
    .end local v4    # "e":Ljava/io/IOException;
    :cond_ad
    :goto_ad
    if-eqz v5, :cond_bd

    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    move-result v1

    if-nez v1, :cond_bd

    .line 1205
    sget-object v1, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    goto :goto_5b

    .line 1209
    :cond_bd
    :goto_bd
    return-void

    .line 1197
    :goto_be
    if-eqz v6, :cond_ca

    .line 1199
    :try_start_c0
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V
    :try_end_c3
    .catch Ljava/io/IOException; {:try_start_c0 .. :try_end_c3} :catch_c4

    .line 1202
    goto :goto_ca

    .line 1200
    :catch_c4
    move-exception v7

    .line 1201
    .local v7, "e":Ljava/io/IOException;
    sget-object v8, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    invoke-static {v8, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1204
    .end local v7    # "e":Ljava/io/IOException;
    :cond_ca
    :goto_ca
    if-eqz v5, :cond_ea

    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    move-result v1

    if-nez v1, :cond_ea

    .line 1205
    sget-object v1, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1206
    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1205
    invoke-static {v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1208
    :cond_ea
    throw v4

    .line 1178
    .end local v5    # "dumpFile":Ljava/io/File;
    .end local v6    # "dumpStream":Ljava/io/FileOutputStream;
    :goto_eb
    return-void
.end method

.method private logOutlierLocked(J)V
    .registers 13
    .param p1, "duration"    # J

    .line 1212
    iget-object v0, p0, Lcom/android/server/BatteryService;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 1213
    .local v0, "cr":Landroid/content/ContentResolver;
    const-string v1, "battery_discharge_threshold"

    invoke-static {v0, v1}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1215
    .local v1, "dischargeThresholdString":Ljava/lang/String;
    const-string v2, "battery_discharge_duration_threshold"

    invoke-static {v0, v2}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1218
    .local v2, "durationThresholdString":Ljava/lang/String;
    if-eqz v1, :cond_9c

    if-eqz v2, :cond_9c

    .line 1220
    :try_start_16
    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v3

    .line 1221
    .local v3, "durationThreshold":J
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    .line 1222
    .local v5, "dischargeThreshold":I
    cmp-long v6, p1, v3

    if-gtz v6, :cond_31

    iget v6, p0, Lcom/android/server/BatteryService;->mDischargeStartLevel:I

    iget-object v7, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v7, v7, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    sub-int/2addr v6, v7

    if-lt v6, v5, :cond_31

    .line 1225
    invoke-direct {p0}, Lcom/android/server/BatteryService;->logBatteryStatsLocked()V

    goto :goto_31

    .line 1231
    .end local v3    # "durationThreshold":J
    .end local v5    # "dischargeThreshold":I
    :catch_2f
    move-exception v3

    goto :goto_7d

    .line 1227
    .restart local v3    # "durationThreshold":J
    .restart local v5    # "dischargeThreshold":I
    :cond_31
    :goto_31
    sget-boolean v6, Lcom/android/server/BatteryService;->DEBUG:Z

    if-eqz v6, :cond_53

    sget-object v6, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "duration threshold: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v8, " discharge threshold: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1229
    :cond_53
    sget-boolean v6, Lcom/android/server/BatteryService;->DEBUG:Z

    if-eqz v6, :cond_7c

    sget-object v6, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "duration: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v8, " discharge: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v8, p0, Lcom/android/server/BatteryService;->mDischargeStartLevel:I

    iget-object v9, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v9, v9, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    sub-int/2addr v8, v9

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_7c
    .catch Ljava/lang/NumberFormatException; {:try_start_16 .. :try_end_7c} :catch_2f

    .line 1234
    .end local v3    # "durationThreshold":J
    .end local v5    # "dischargeThreshold":I
    :cond_7c
    goto :goto_9c

    .line 1231
    :goto_7d
    nop

    .line 1232
    .local v3, "e":Ljava/lang/NumberFormatException;
    sget-object v4, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Invalid DischargeThresholds GService string: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " or "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1236
    .end local v3    # "e":Ljava/lang/NumberFormatException;
    :cond_9c
    :goto_9c
    return-void
.end method

.method private notifyChargingPolicyChanged()V
    .registers 4

    .line 1163
    iget-object v0, p0, Lcom/android/server/BatteryService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1164
    :try_start_3
    iget v1, p0, Lcom/android/server/BatteryService;->mLastChargingPolicy:I

    .line 1165
    .local v1, "newPolicy":I
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_1d

    .line 1167
    iget-object v0, p0, Lcom/android/server/BatteryService;->mChargingPolicyChangeListeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/BatteryManagerInternal$ChargingPolicyChangeListener;

    .line 1168
    .local v2, "listener":Landroid/os/BatteryManagerInternal$ChargingPolicyChangeListener;
    invoke-interface {v2, v1}, Landroid/os/BatteryManagerInternal$ChargingPolicyChangeListener;->onChargingPolicyChanged(I)V

    .line 1169
    .end local v2    # "listener":Landroid/os/BatteryManagerInternal$ChargingPolicyChangeListener;
    goto :goto_c

    .line 1170
    :cond_1c
    return-void

    .line 1165
    .end local v1    # "newPolicy":I
    :catchall_1d
    move-exception v1

    :try_start_1e
    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_1e .. :try_end_1f} :catchall_1d

    throw v1
.end method

.method private onInteractiveStateChanged(Z)V
    .registers 5
    .param p1, "interactive"    # Z

    .line 3319
    iget-boolean v0, p0, Lcom/android/server/BatteryService;->mCurrentInteractiveState:Z

    if-ne v0, p1, :cond_5

    .line 3320
    return-void

    .line 3322
    :cond_5
    sget-boolean v0, Lcom/android/server/BatteryService;->DEBUG:Z

    if-eqz v0, :cond_20

    .line 3323
    sget-object v0, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onInteractiveStateChanged. interactive = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3326
    :cond_20
    iput-boolean p1, p0, Lcom/android/server/BatteryService;->mCurrentInteractiveState:Z

    .line 3327
    if-nez p1, :cond_2a

    .line 3328
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/BatteryService;->mLastScreenOffRealtime:J

    .line 3330
    :cond_2a
    return-void
.end method

.method private static plugType(Landroid/hardware/health/HealthInfo;)I
    .registers 2
    .param p0, "healthInfo"    # Landroid/hardware/health/HealthInfo;

    .line 677
    iget-boolean v0, p0, Landroid/hardware/health/HealthInfo;->chargerAcOnline:Z

    if-eqz v0, :cond_6

    .line 678
    const/4 v0, 0x1

    return v0

    .line 679
    :cond_6
    iget-boolean v0, p0, Landroid/hardware/health/HealthInfo;->chargerUsbOnline:Z

    if-eqz v0, :cond_c

    .line 680
    const/4 v0, 0x2

    return v0

    .line 681
    :cond_c
    iget-boolean v0, p0, Landroid/hardware/health/HealthInfo;->chargerWirelessOnline:Z

    if-eqz v0, :cond_12

    .line 682
    const/4 v0, 0x4

    return v0

    .line 683
    :cond_12
    iget-boolean v0, p0, Landroid/hardware/health/HealthInfo;->chargerDockOnline:Z

    if-eqz v0, :cond_19

    .line 684
    const/16 v0, 0x8

    return v0

    .line 686
    :cond_19
    const/4 v0, 0x0

    return v0
.end method

.method private static printLog(Ljava/lang/String;)V
    .registers 2
    .param p0, "info"    # Ljava/lang/String;

    .line 2102
    sget-boolean v0, Lcom/android/server/BatteryService;->BATTERY_TMEP_WARN_DEBUG:Z

    if-eqz v0, :cond_9

    .line 2103
    const-string v0, "BatteryTempWarn"

    invoke-static {v0, p0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2105
    :cond_9
    return-void
.end method

.method private processValuesLocked(Z)V
    .registers 20
    .param p1, "force"    # Z

    .line 697
    move-object/from16 v1, p0

    const/4 v2, 0x0

    .line 698
    .local v2, "logOutlier":Z
    const-wide/16 v3, 0x0

    .line 700
    .local v3, "dischargeDuration":J
    iget-object v0, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v0, v0, Landroid/hardware/health/HealthInfo;->batteryStatus:I

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eq v0, v6, :cond_17

    iget-object v0, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v0, v0, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    iget v7, v1, Lcom/android/server/BatteryService;->mCriticalBatteryLevel:I

    if-gt v0, v7, :cond_17

    move v0, v6

    goto :goto_18

    :cond_17
    move v0, v5

    :goto_18
    iput-boolean v0, v1, Lcom/android/server/BatteryService;->mBatteryLevelCritical:Z

    .line 703
    iget-object v0, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    invoke-static {v0}, Lcom/android/server/BatteryService;->plugType(Landroid/hardware/health/HealthInfo;)I

    move-result v0

    iput v0, v1, Lcom/android/server/BatteryService;->mPlugType:I

    .line 706
    iget v0, v1, Lcom/android/server/BatteryService;->mPlugType:I

    if-nez v0, :cond_28

    .line 707
    iput-boolean v5, v1, Lcom/android/server/BatteryService;->mLongChargeNotified:Z

    .line 711
    :cond_28
    sget-boolean v0, Lcom/android/server/BatteryService;->DEBUG:Z

    if-eqz v0, :cond_58

    .line 712
    sget-object v0, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Processing new values: info="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, ", mBatteryLevelCritical="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v8, v1, Lcom/android/server/BatteryService;->mBatteryLevelCritical:Z

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v8, ", mPlugType="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v8, v1, Lcom/android/server/BatteryService;->mPlugType:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 719
    :cond_58
    sget-boolean v0, Lcom/android/server/BatteryService;->SMART_LAB_SUPPORT:Z

    if-eqz v0, :cond_65

    invoke-direct/range {p0 .. p0}, Lcom/android/server/BatteryService;->isMonkeyRunning()Z

    move-result v0

    if-nez v0, :cond_65

    .line 720
    invoke-direct/range {p0 .. p0}, Lcom/android/server/BatteryService;->batteryCurrentReport()V

    .line 726
    :cond_65
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/BatteryService;->updateTurboPowerMode()V

    .line 731
    nop

    .line 743
    :try_start_69
    iget-object v7, v1, Lcom/android/server/BatteryService;->mBatteryStats:Lcom/android/internal/app/IBatteryStats;

    iget-object v0, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v8, v0, Landroid/hardware/health/HealthInfo;->batteryStatus:I

    iget-object v0, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v9, v0, Landroid/hardware/health/HealthInfo;->batteryHealth:I

    iget v10, v1, Lcom/android/server/BatteryService;->mPlugType:I

    iget-object v0, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v11, v0, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    iget-object v0, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v12, v0, Landroid/hardware/health/HealthInfo;->batteryTemperatureTenthsCelsius:I

    iget-object v0, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v13, v0, Landroid/hardware/health/HealthInfo;->batteryVoltageMillivolts:I

    iget-object v0, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v14, v0, Landroid/hardware/health/HealthInfo;->batteryChargeCounterUah:I

    iget-object v0, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v15, v0, Landroid/hardware/health/HealthInfo;->batteryFullChargeUah:I

    iget-object v0, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget-wide v5, v0, Landroid/hardware/health/HealthInfo;->batteryChargeTimeToFullNowSeconds:J

    move-wide/from16 v16, v5

    invoke-interface/range {v7 .. v17}, Lcom/android/internal/app/IBatteryStats;->setBatteryState(IIIIIIIIJ)V
    :try_end_92
    .catch Landroid/os/RemoteException; {:try_start_69 .. :try_end_92} :catch_93

    .line 755
    goto :goto_94

    .line 753
    :catch_93
    move-exception v0

    .line 757
    :goto_94
    invoke-direct/range {p0 .. p0}, Lcom/android/server/BatteryService;->shutdownIfNoPowerLocked()V

    .line 758
    invoke-direct/range {p0 .. p0}, Lcom/android/server/BatteryService;->shutdownIfOverTempLocked()V

    .line 763
    iget-object v0, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v0, v0, Landroid/hardware/health/HealthInfo;->batteryTemperatureTenthsCelsius:I

    iget v5, v1, Lcom/android/server/BatteryService;->mPlugType:I

    invoke-direct {v1, v0, v5}, Lcom/android/server/BatteryService;->showBatteryOverOrLowerTempWarn(II)V

    .line 782
    if-nez p1, :cond_ad

    iget-object v0, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v0, v0, Landroid/hardware/health/HealthInfo;->chargingPolicy:I

    iget v5, v1, Lcom/android/server/BatteryService;->mLastChargingPolicy:I

    if-eq v0, v5, :cond_bd

    .line 783
    :cond_ad
    iget-object v0, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v0, v0, Landroid/hardware/health/HealthInfo;->chargingPolicy:I

    iput v0, v1, Lcom/android/server/BatteryService;->mLastChargingPolicy:I

    .line 784
    iget-object v0, v1, Lcom/android/server/BatteryService;->mHandler:Landroid/os/Handler;

    new-instance v5, Lcom/android/server/BatteryService$$ExternalSyntheticLambda5;

    invoke-direct {v5, v1}, Lcom/android/server/BatteryService$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/BatteryService;)V

    invoke-virtual {v0, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 787
    :cond_bd
    if-nez p1, :cond_129

    iget-object v0, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v0, v0, Landroid/hardware/health/HealthInfo;->batteryStatus:I

    iget v5, v1, Lcom/android/server/BatteryService;->mLastBatteryStatus:I

    if-ne v0, v5, :cond_129

    iget-object v0, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v0, v0, Landroid/hardware/health/HealthInfo;->batteryHealth:I

    iget v5, v1, Lcom/android/server/BatteryService;->mLastBatteryHealth:I

    if-ne v0, v5, :cond_129

    iget-object v0, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget-boolean v0, v0, Landroid/hardware/health/HealthInfo;->batteryPresent:Z

    iget-boolean v5, v1, Lcom/android/server/BatteryService;->mLastBatteryPresent:Z

    if-ne v0, v5, :cond_129

    iget-object v0, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v0, v0, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    iget v5, v1, Lcom/android/server/BatteryService;->mLastBatteryLevel:I

    if-ne v0, v5, :cond_129

    iget v0, v1, Lcom/android/server/BatteryService;->mPlugType:I

    iget v5, v1, Lcom/android/server/BatteryService;->mLastPlugType:I

    if-ne v0, v5, :cond_129

    iget-object v0, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v0, v0, Landroid/hardware/health/HealthInfo;->batteryVoltageMillivolts:I

    iget v5, v1, Lcom/android/server/BatteryService;->mLastBatteryVoltage:I

    if-ne v0, v5, :cond_129

    iget-object v0, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v0, v0, Landroid/hardware/health/HealthInfo;->batteryTemperatureTenthsCelsius:I

    iget v5, v1, Lcom/android/server/BatteryService;->mLastBatteryTemperature:I

    if-ne v0, v5, :cond_129

    iget-object v0, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v0, v0, Landroid/hardware/health/HealthInfo;->maxChargingCurrentMicroamps:I

    iget v5, v1, Lcom/android/server/BatteryService;->mLastMaxChargingCurrent:I

    if-ne v0, v5, :cond_129

    iget-object v0, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v0, v0, Landroid/hardware/health/HealthInfo;->maxChargingVoltageMicrovolts:I

    iget v5, v1, Lcom/android/server/BatteryService;->mLastMaxChargingVoltage:I

    if-ne v0, v5, :cond_129

    iget-object v0, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v0, v0, Landroid/hardware/health/HealthInfo;->batteryChargeCounterUah:I

    iget v5, v1, Lcom/android/server/BatteryService;->mLastChargeCounter:I

    if-ne v0, v5, :cond_129

    iget v0, v1, Lcom/android/server/BatteryService;->mInvalidCharger:I

    iget v5, v1, Lcom/android/server/BatteryService;->mLastInvalidCharger:I

    if-ne v0, v5, :cond_129

    iget-object v0, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v0, v0, Landroid/hardware/health/HealthInfo;->batteryCycleCount:I

    iget v5, v1, Lcom/android/server/BatteryService;->mLastBatteryCycleCount:I

    if-ne v0, v5, :cond_129

    iget v0, v1, Lcom/android/server/BatteryService;->mTurboPowerMode:I

    iget v5, v1, Lcom/android/server/BatteryService;->mLastTurboPowerMode:I

    if-ne v0, v5, :cond_129

    iget-object v0, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v0, v0, Landroid/hardware/health/HealthInfo;->chargingState:I

    iget v5, v1, Lcom/android/server/BatteryService;->mLastCharingState:I

    if-eq v0, v5, :cond_4c5

    .line 810
    :cond_129
    iget-object v0, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v0, v0, Landroid/hardware/health/HealthInfo;->batteryCycleCount:I

    iget v5, v1, Lcom/android/server/BatteryService;->mLastBatteryCycleCount:I

    if-eq v0, v5, :cond_134

    .line 811
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/BatteryService;->updateBatteryInfoCycle()V

    .line 817
    :cond_134
    sget-boolean v0, Lcom/android/server/BatteryService;->DEBUG:Z

    if-eqz v0, :cond_150

    .line 818
    sget-object v0, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Processing new values: mLotxTimeSetted:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v6, v1, Lcom/android/server/BatteryService;->mLotxTimeSetted:Z

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 820
    :cond_150
    invoke-static {}, Lcom/moto/feature/Carrier;->isEMEA()Z

    move-result v0

    if-eqz v0, :cond_183

    sget-boolean v0, Lcom/android/server/BatteryService;->MOTO_FACTORY_SUPPORT:Z

    if-nez v0, :cond_183

    iget-boolean v0, v1, Lcom/android/server/BatteryService;->mLotxTimeSetted:Z

    if-nez v0, :cond_183

    iget-object v0, v1, Lcom/android/server/BatteryService;->mTnBatteryServiceEx:Lcom/android/server/power/ITnBatteryServiceEx;

    if-eqz v0, :cond_183

    .line 821
    iget-object v0, v1, Lcom/android/server/BatteryService;->mTnBatteryServiceEx:Lcom/android/server/power/ITnBatteryServiceEx;

    invoke-interface {v0}, Lcom/android/server/power/ITnBatteryServiceEx;->isLotxTimeSet()Z

    move-result v0

    if-nez v0, :cond_183

    iget-object v0, v1, Lcom/android/server/BatteryService;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Lcom/android/server/BatteryService;->isNetworkAvailable(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_178

    invoke-virtual/range {p0 .. p0}, Lcom/android/server/BatteryService;->shouldManualWriteLotxTime()Z

    move-result v0

    if-eqz v0, :cond_183

    .line 822
    :cond_178
    iget-object v0, v1, Lcom/android/server/BatteryService;->mTnBatteryServiceEx:Lcom/android/server/power/ITnBatteryServiceEx;

    invoke-interface {v0}, Lcom/android/server/power/ITnBatteryServiceEx;->writeLotxTime()Z

    move-result v0

    if-eqz v0, :cond_183

    .line 823
    const/4 v5, 0x1

    iput-boolean v5, v1, Lcom/android/server/BatteryService;->mLotxTimeSetted:Z

    .line 830
    :cond_183
    invoke-direct/range {p0 .. p0}, Lcom/android/server/BatteryService;->checkEmmcTemp()V

    .line 834
    iget v0, v1, Lcom/android/server/BatteryService;->mPlugType:I

    iget v5, v1, Lcom/android/server/BatteryService;->mLastPlugType:I

    const-wide/16 v6, 0x0

    if-eq v0, v5, :cond_289

    .line 835
    iget v0, v1, Lcom/android/server/BatteryService;->mLastPlugType:I

    const/16 v5, 0x58a

    const/16 v8, 0x58d

    const/16 v9, 0x589

    if-nez v0, :cond_22f

    .line 837
    iget-object v0, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v0, v0, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    iput v0, v1, Lcom/android/server/BatteryService;->mChargeStartLevel:I

    .line 838
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v10

    iput-wide v10, v1, Lcom/android/server/BatteryService;->mChargeStartTime:J

    .line 840
    new-instance v0, Landroid/metrics/LogMaker;

    invoke-direct {v0, v9}, Landroid/metrics/LogMaker;-><init>(I)V

    .line 841
    .local v0, "builder":Landroid/metrics/LogMaker;
    const/4 v9, 0x4

    invoke-virtual {v0, v9}, Landroid/metrics/LogMaker;->setType(I)Landroid/metrics/LogMaker;

    .line 842
    iget v9, v1, Lcom/android/server/BatteryService;->mPlugType:I

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v0, v8, v9}, Landroid/metrics/LogMaker;->addTaggedData(ILjava/lang/Object;)Landroid/metrics/LogMaker;

    .line 843
    iget-object v8, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v8, v8, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    .line 844
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    .line 843
    invoke-virtual {v0, v5, v8}, Landroid/metrics/LogMaker;->addTaggedData(ILjava/lang/Object;)Landroid/metrics/LogMaker;

    .line 845
    iget-object v5, v1, Lcom/android/server/BatteryService;->mMetricsLogger:Lcom/android/internal/logging/MetricsLogger;

    invoke-virtual {v5, v0}, Lcom/android/internal/logging/MetricsLogger;->write(Landroid/metrics/LogMaker;)V

    .line 849
    iget-wide v8, v1, Lcom/android/server/BatteryService;->mDischargeStartTime:J

    cmp-long v5, v8, v6

    if-eqz v5, :cond_22e

    iget v5, v1, Lcom/android/server/BatteryService;->mDischargeStartLevel:I

    iget-object v8, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v8, v8, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    if-eq v5, v8, :cond_22e

    .line 850
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v8

    iget-wide v10, v1, Lcom/android/server/BatteryService;->mDischargeStartTime:J

    sub-long v3, v8, v10

    .line 854
    sget-boolean v5, Lcom/android/server/BatteryService;->SMART_LAB_SUPPORT:Z

    if-eqz v5, :cond_210

    invoke-direct/range {p0 .. p0}, Lcom/android/server/BatteryService;->isMonkeyRunning()Z

    move-result v5

    if-nez v5, :cond_210

    const-wide/32 v8, 0x36ee80

    cmp-long v5, v3, v8

    if-lez v5, :cond_210

    .line 855
    iget v5, v1, Lcom/android/server/BatteryService;->mDischargeStartLevel:I

    iget-object v8, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v8, v8, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    sub-int/2addr v5, v8

    mul-int/lit16 v5, v5, 0x3e8

    mul-int/lit8 v5, v5, 0x3c

    mul-int/lit8 v5, v5, 0x3c

    int-to-float v5, v5

    long-to-float v8, v3

    div-float/2addr v5, v8

    .line 856
    .local v5, "dischargeRate":F
    new-instance v8, Lcom/ape/smartlab/tracker/SmartLabEvent;

    const v9, 0x2fdccec2

    invoke-direct {v8, v9}, Lcom/ape/smartlab/tracker/SmartLabEvent;-><init>(I)V

    .line 857
    .local v8, "event":Lcom/ape/smartlab/tracker/SmartLabEvent;
    const-string v9, "batteryUse"

    float-to-double v10, v5

    invoke-virtual {v8, v9, v10, v11}, Lcom/ape/smartlab/tracker/SmartLabEvent;->put(Ljava/lang/String;D)Lcom/ape/smartlab/tracker/SmartLabEvent;

    .line 858
    iget-object v9, v1, Lcom/android/server/BatteryService;->mContext:Landroid/content/Context;

    invoke-virtual {v8, v9}, Lcom/ape/smartlab/tracker/SmartLabEvent;->apply(Landroid/content/Context;)Z

    .line 862
    .end local v5    # "dischargeRate":F
    .end local v8    # "event":Lcom/ape/smartlab/tracker/SmartLabEvent;
    :cond_210
    const/4 v2, 0x1

    .line 863
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    iget v8, v1, Lcom/android/server/BatteryService;->mDischargeStartLevel:I

    .line 864
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    iget-object v9, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v9, v9, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    filled-new-array {v5, v8, v9}, [Ljava/lang/Object;

    move-result-object v5

    .line 863
    const/16 v8, 0xaaa

    invoke-static {v8, v5}, Landroid/util/EventLog;->writeEvent(I[Ljava/lang/Object;)I

    .line 866
    iput-wide v6, v1, Lcom/android/server/BatteryService;->mDischargeStartTime:J

    .line 868
    .end local v0    # "builder":Landroid/metrics/LogMaker;
    :cond_22e
    goto :goto_289

    :cond_22f
    iget v0, v1, Lcom/android/server/BatteryService;->mPlugType:I

    if-nez v0, :cond_22e

    .line 870
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v10

    iput-wide v10, v1, Lcom/android/server/BatteryService;->mDischargeStartTime:J

    .line 871
    iget-object v0, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v0, v0, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    iput v0, v1, Lcom/android/server/BatteryService;->mDischargeStartLevel:I

    .line 873
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v10

    iget-wide v12, v1, Lcom/android/server/BatteryService;->mChargeStartTime:J

    sub-long/2addr v10, v12

    .line 874
    .local v10, "chargeDuration":J
    iget-wide v12, v1, Lcom/android/server/BatteryService;->mChargeStartTime:J

    cmp-long v0, v12, v6

    if-eqz v0, :cond_287

    cmp-long v0, v10, v6

    if-eqz v0, :cond_287

    .line 875
    new-instance v0, Landroid/metrics/LogMaker;

    invoke-direct {v0, v9}, Landroid/metrics/LogMaker;-><init>(I)V

    .line 876
    .restart local v0    # "builder":Landroid/metrics/LogMaker;
    const/4 v9, 0x5

    invoke-virtual {v0, v9}, Landroid/metrics/LogMaker;->setType(I)Landroid/metrics/LogMaker;

    .line 877
    iget v9, v1, Lcom/android/server/BatteryService;->mLastPlugType:I

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v0, v8, v9}, Landroid/metrics/LogMaker;->addTaggedData(ILjava/lang/Object;)Landroid/metrics/LogMaker;

    .line 878
    nop

    .line 879
    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    .line 878
    const/16 v9, 0x58c

    invoke-virtual {v0, v9, v8}, Landroid/metrics/LogMaker;->addTaggedData(ILjava/lang/Object;)Landroid/metrics/LogMaker;

    .line 880
    iget v8, v1, Lcom/android/server/BatteryService;->mChargeStartLevel:I

    .line 881
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    .line 880
    invoke-virtual {v0, v5, v8}, Landroid/metrics/LogMaker;->addTaggedData(ILjava/lang/Object;)Landroid/metrics/LogMaker;

    .line 882
    iget-object v5, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v5, v5, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    .line 883
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 882
    const/16 v8, 0x58b

    invoke-virtual {v0, v8, v5}, Landroid/metrics/LogMaker;->addTaggedData(ILjava/lang/Object;)Landroid/metrics/LogMaker;

    .line 884
    iget-object v5, v1, Lcom/android/server/BatteryService;->mMetricsLogger:Lcom/android/internal/logging/MetricsLogger;

    invoke-virtual {v5, v0}, Lcom/android/internal/logging/MetricsLogger;->write(Landroid/metrics/LogMaker;)V

    .line 886
    .end local v0    # "builder":Landroid/metrics/LogMaker;
    :cond_287
    iput-wide v6, v1, Lcom/android/server/BatteryService;->mChargeStartTime:J

    .line 889
    .end local v10    # "chargeDuration":J
    :cond_289
    :goto_289
    iget-object v0, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v0, v0, Landroid/hardware/health/HealthInfo;->batteryStatus:I

    iget v5, v1, Lcom/android/server/BatteryService;->mLastBatteryStatus:I

    if-ne v0, v5, :cond_2a7

    iget-object v0, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v0, v0, Landroid/hardware/health/HealthInfo;->batteryHealth:I

    iget v5, v1, Lcom/android/server/BatteryService;->mLastBatteryHealth:I

    if-ne v0, v5, :cond_2a7

    iget-object v0, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget-boolean v0, v0, Landroid/hardware/health/HealthInfo;->batteryPresent:Z

    iget-boolean v5, v1, Lcom/android/server/BatteryService;->mLastBatteryPresent:Z

    if-ne v0, v5, :cond_2a7

    iget v0, v1, Lcom/android/server/BatteryService;->mPlugType:I

    iget v5, v1, Lcom/android/server/BatteryService;->mLastPlugType:I

    if-eq v0, v5, :cond_2ea

    .line 893
    :cond_2a7
    iget-object v0, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v0, v0, Landroid/hardware/health/HealthInfo;->batteryStatus:I

    .line 894
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v5, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v5, v5, Landroid/hardware/health/HealthInfo;->batteryHealth:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget-object v8, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget-boolean v8, v8, Landroid/hardware/health/HealthInfo;->batteryPresent:Z

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    iget v9, v1, Lcom/android/server/BatteryService;->mPlugType:I

    .line 895
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    iget-object v10, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget-object v10, v10, Landroid/hardware/health/HealthInfo;->batteryTechnology:Ljava/lang/String;

    filled-new-array {v0, v5, v8, v9, v10}, [Ljava/lang/Object;

    move-result-object v0

    .line 893
    const/16 v5, 0xaa3

    invoke-static {v5, v0}, Landroid/util/EventLog;->writeEvent(I[Ljava/lang/Object;)I

    .line 896
    iget-object v0, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v0, v0, Landroid/hardware/health/HealthInfo;->batteryStatus:I

    .line 898
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 896
    const-string v5, "debug.tracing.battery_status"

    invoke-static {v5, v0}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 899
    iget v0, v1, Lcom/android/server/BatteryService;->mPlugType:I

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    const-string v5, "debug.tracing.plug_type"

    invoke-static {v5, v0}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 901
    :cond_2ea
    iget-object v0, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v0, v0, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    iget v5, v1, Lcom/android/server/BatteryService;->mLastBatteryLevel:I

    if-eq v0, v5, :cond_325

    .line 904
    iget-object v0, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v0, v0, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    .line 906
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v5, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v5, v5, Landroid/hardware/health/HealthInfo;->batteryVoltageMillivolts:I

    .line 907
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget-object v8, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v8, v8, Landroid/hardware/health/HealthInfo;->batteryTemperatureTenthsCelsius:I

    .line 908
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    filled-new-array {v0, v5, v8}, [Ljava/lang/Object;

    move-result-object v0

    .line 904
    const/16 v5, 0xaa2

    invoke-static {v5, v0}, Landroid/util/EventLog;->writeEvent(I[Ljava/lang/Object;)I

    .line 912
    sget-boolean v0, Lcom/android/server/BatteryService;->SMART_LAB_SUPPORT:Z

    if-eqz v0, :cond_325

    iget-object v0, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v0, v0, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    iget v5, v1, Lcom/android/server/BatteryService;->mLastBatteryLevel:I

    sub-int/2addr v0, v5

    const/4 v5, 0x1

    if-gt v0, v5, :cond_325

    iget-object v0, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v0, v0, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    .line 926
    :cond_325
    sget-boolean v0, Lcom/android/server/BatteryService;->SMART_LAB_SUPPORT:Z

    if-eqz v0, :cond_36c

    invoke-direct/range {p0 .. p0}, Lcom/android/server/BatteryService;->isMonkeyRunning()Z

    move-result v0

    if-nez v0, :cond_36c

    .line 927
    sget-boolean v0, Lcom/android/server/BatteryService;->DEBUG:Z

    if-eqz v0, :cond_369

    .line 928
    sget-object v0, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "processValuesLocked() top:"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct/range {p0 .. p0}, Lcom/android/server/BatteryService;->getTopPackage()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 929
    sget-object v0, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "processValuesLocked() topEx:"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct/range {p0 .. p0}, Lcom/android/server/BatteryService;->getTopPackageEx()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 931
    :cond_369
    invoke-direct/range {p0 .. p0}, Lcom/android/server/BatteryService;->batteryUsageReport()V

    .line 935
    :cond_36c
    iget-boolean v0, v1, Lcom/android/server/BatteryService;->mBatteryLevelCritical:Z

    if-eqz v0, :cond_382

    iget-boolean v0, v1, Lcom/android/server/BatteryService;->mLastBatteryLevelCritical:Z

    if-nez v0, :cond_382

    iget v0, v1, Lcom/android/server/BatteryService;->mPlugType:I

    if-nez v0, :cond_382

    .line 939
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v8

    iget-wide v10, v1, Lcom/android/server/BatteryService;->mDischargeStartTime:J

    sub-long/2addr v8, v10

    .line 940
    .end local v3    # "dischargeDuration":J
    .local v8, "dischargeDuration":J
    const/4 v0, 0x1

    move v2, v0

    move-wide v3, v8

    .line 943
    .end local v8    # "dischargeDuration":J
    .restart local v3    # "dischargeDuration":J
    :cond_382
    iget-boolean v0, v1, Lcom/android/server/BatteryService;->mBatteryLevelLow:Z

    if-nez v0, :cond_39c

    .line 945
    iget v0, v1, Lcom/android/server/BatteryService;->mPlugType:I

    if-nez v0, :cond_3bc

    iget-object v0, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v0, v0, Landroid/hardware/health/HealthInfo;->batteryStatus:I

    const/4 v5, 0x1

    if-eq v0, v5, :cond_3bc

    iget-object v0, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v0, v0, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    iget v8, v1, Lcom/android/server/BatteryService;->mLowBatteryWarningLevel:I

    if-gt v0, v8, :cond_3bc

    .line 949
    iput-boolean v5, v1, Lcom/android/server/BatteryService;->mBatteryLevelLow:Z

    goto :goto_3bc

    .line 953
    :cond_39c
    iget v0, v1, Lcom/android/server/BatteryService;->mPlugType:I

    if-eqz v0, :cond_3a4

    .line 954
    const/4 v5, 0x0

    iput-boolean v5, v1, Lcom/android/server/BatteryService;->mBatteryLevelLow:Z

    goto :goto_3bc

    .line 955
    :cond_3a4
    const/4 v5, 0x0

    iget-object v0, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v0, v0, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    iget v8, v1, Lcom/android/server/BatteryService;->mLowBatteryCloseWarningLevel:I

    if-lt v0, v8, :cond_3b0

    .line 956
    iput-boolean v5, v1, Lcom/android/server/BatteryService;->mBatteryLevelLow:Z

    goto :goto_3bc

    .line 957
    :cond_3b0
    if-eqz p1, :cond_3bc

    iget-object v0, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v0, v0, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    iget v8, v1, Lcom/android/server/BatteryService;->mLowBatteryWarningLevel:I

    if-lt v0, v8, :cond_3bc

    .line 960
    iput-boolean v5, v1, Lcom/android/server/BatteryService;->mBatteryLevelLow:Z

    .line 964
    :cond_3bc
    :goto_3bc
    iget v0, v1, Lcom/android/server/BatteryService;->mSequence:I

    const/4 v5, 0x1

    add-int/2addr v0, v5

    iput v0, v1, Lcom/android/server/BatteryService;->mSequence:I

    .line 969
    iget v0, v1, Lcom/android/server/BatteryService;->mPlugType:I

    const-string/jumbo v5, "seq"

    const/high16 v8, 0x4000000

    if-eqz v0, :cond_3e9

    iget v0, v1, Lcom/android/server/BatteryService;->mLastPlugType:I

    if-nez v0, :cond_3e9

    .line 970
    new-instance v0, Landroid/content/Intent;

    const-string v9, "android.intent.action.ACTION_POWER_CONNECTED"

    invoke-direct {v0, v9}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 971
    .local v0, "statusIntent":Landroid/content/Intent;
    invoke-virtual {v0, v8}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 972
    iget v9, v1, Lcom/android/server/BatteryService;->mSequence:I

    invoke-virtual {v0, v5, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 973
    iget-object v9, v1, Lcom/android/server/BatteryService;->mHandler:Landroid/os/Handler;

    new-instance v10, Lcom/android/server/BatteryService$3;

    invoke-direct {v10, v1, v0}, Lcom/android/server/BatteryService$3;-><init>(Lcom/android/server/BatteryService;Landroid/content/Intent;)V

    invoke-virtual {v9, v10}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 980
    .end local v0    # "statusIntent":Landroid/content/Intent;
    goto :goto_40a

    .line 981
    :cond_3e9
    iget v0, v1, Lcom/android/server/BatteryService;->mPlugType:I

    if-nez v0, :cond_40a

    iget v0, v1, Lcom/android/server/BatteryService;->mLastPlugType:I

    if-eqz v0, :cond_40a

    .line 982
    new-instance v0, Landroid/content/Intent;

    const-string v9, "android.intent.action.ACTION_POWER_DISCONNECTED"

    invoke-direct {v0, v9}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 983
    .restart local v0    # "statusIntent":Landroid/content/Intent;
    invoke-virtual {v0, v8}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 984
    iget v9, v1, Lcom/android/server/BatteryService;->mSequence:I

    invoke-virtual {v0, v5, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 985
    iget-object v9, v1, Lcom/android/server/BatteryService;->mHandler:Landroid/os/Handler;

    new-instance v10, Lcom/android/server/BatteryService$4;

    invoke-direct {v10, v1, v0}, Lcom/android/server/BatteryService$4;-><init>(Lcom/android/server/BatteryService;Landroid/content/Intent;)V

    invoke-virtual {v9, v10}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 994
    .end local v0    # "statusIntent":Landroid/content/Intent;
    :cond_40a
    :goto_40a
    invoke-direct/range {p0 .. p0}, Lcom/android/server/BatteryService;->shouldSendBatteryLowLocked()Z

    move-result v0

    if-eqz v0, :cond_42d

    .line 995
    const/4 v9, 0x1

    iput-boolean v9, v1, Lcom/android/server/BatteryService;->mSentLowBatteryBroadcast:Z

    .line 996
    new-instance v0, Landroid/content/Intent;

    const-string v9, "android.intent.action.BATTERY_LOW"

    invoke-direct {v0, v9}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 997
    .restart local v0    # "statusIntent":Landroid/content/Intent;
    invoke-virtual {v0, v8}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 998
    iget v8, v1, Lcom/android/server/BatteryService;->mSequence:I

    invoke-virtual {v0, v5, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 999
    iget-object v5, v1, Lcom/android/server/BatteryService;->mHandler:Landroid/os/Handler;

    new-instance v8, Lcom/android/server/BatteryService$5;

    invoke-direct {v8, v1, v0}, Lcom/android/server/BatteryService$5;-><init>(Lcom/android/server/BatteryService;Landroid/content/Intent;)V

    invoke-virtual {v5, v8}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1006
    .end local v0    # "statusIntent":Landroid/content/Intent;
    :cond_42c
    goto :goto_455

    :cond_42d
    iget-boolean v0, v1, Lcom/android/server/BatteryService;->mSentLowBatteryBroadcast:Z

    if-eqz v0, :cond_42c

    iget-object v0, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v0, v0, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    iget v9, v1, Lcom/android/server/BatteryService;->mLowBatteryCloseWarningLevel:I

    if-lt v0, v9, :cond_42c

    .line 1008
    const/4 v9, 0x0

    iput-boolean v9, v1, Lcom/android/server/BatteryService;->mSentLowBatteryBroadcast:Z

    .line 1009
    new-instance v0, Landroid/content/Intent;

    const-string v9, "android.intent.action.BATTERY_OKAY"

    invoke-direct {v0, v9}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1010
    .restart local v0    # "statusIntent":Landroid/content/Intent;
    invoke-virtual {v0, v8}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 1011
    iget v8, v1, Lcom/android/server/BatteryService;->mSequence:I

    invoke-virtual {v0, v5, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1012
    iget-object v5, v1, Lcom/android/server/BatteryService;->mHandler:Landroid/os/Handler;

    new-instance v8, Lcom/android/server/BatteryService$6;

    invoke-direct {v8, v1, v0}, Lcom/android/server/BatteryService$6;-><init>(Lcom/android/server/BatteryService;Landroid/content/Intent;)V

    invoke-virtual {v5, v8}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1024
    .end local v0    # "statusIntent":Landroid/content/Intent;
    :goto_455
    invoke-direct/range {p0 .. p0}, Lcom/android/server/BatteryService;->sendBatteryChangedIntentLocked()V

    .line 1025
    iget v0, v1, Lcom/android/server/BatteryService;->mLastBatteryLevel:I

    iget-object v5, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v5, v5, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    if-ne v0, v5, :cond_466

    iget v0, v1, Lcom/android/server/BatteryService;->mLastPlugType:I

    iget v5, v1, Lcom/android/server/BatteryService;->mPlugType:I

    if-eq v0, v5, :cond_469

    .line 1026
    :cond_466
    invoke-direct/range {p0 .. p0}, Lcom/android/server/BatteryService;->sendBatteryLevelChangedIntentLocked()V

    .line 1031
    :cond_469
    iget-object v0, v1, Lcom/android/server/BatteryService;->mLed:Lcom/android/server/BatteryService$Led;

    invoke-virtual {v0}, Lcom/android/server/BatteryService$Led;->updateLightsLocked()V

    .line 1034
    if-eqz v2, :cond_477

    cmp-long v0, v3, v6

    if-eqz v0, :cond_477

    .line 1035
    invoke-direct {v1, v3, v4}, Lcom/android/server/BatteryService;->logOutlierLocked(J)V

    .line 1038
    :cond_477
    iget-object v0, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v0, v0, Landroid/hardware/health/HealthInfo;->batteryStatus:I

    iput v0, v1, Lcom/android/server/BatteryService;->mLastBatteryStatus:I

    .line 1039
    iget-object v0, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v0, v0, Landroid/hardware/health/HealthInfo;->batteryHealth:I

    iput v0, v1, Lcom/android/server/BatteryService;->mLastBatteryHealth:I

    .line 1040
    iget-object v0, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget-boolean v0, v0, Landroid/hardware/health/HealthInfo;->batteryPresent:Z

    iput-boolean v0, v1, Lcom/android/server/BatteryService;->mLastBatteryPresent:Z

    .line 1041
    iget-object v0, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v0, v0, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    iput v0, v1, Lcom/android/server/BatteryService;->mLastBatteryLevel:I

    .line 1042
    iget v0, v1, Lcom/android/server/BatteryService;->mPlugType:I

    iput v0, v1, Lcom/android/server/BatteryService;->mLastPlugType:I

    .line 1043
    iget-object v0, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v0, v0, Landroid/hardware/health/HealthInfo;->batteryVoltageMillivolts:I

    iput v0, v1, Lcom/android/server/BatteryService;->mLastBatteryVoltage:I

    .line 1044
    iget-object v0, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v0, v0, Landroid/hardware/health/HealthInfo;->batteryTemperatureTenthsCelsius:I

    iput v0, v1, Lcom/android/server/BatteryService;->mLastBatteryTemperature:I

    .line 1045
    iget-object v0, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v0, v0, Landroid/hardware/health/HealthInfo;->maxChargingCurrentMicroamps:I

    iput v0, v1, Lcom/android/server/BatteryService;->mLastMaxChargingCurrent:I

    .line 1046
    iget-object v0, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v0, v0, Landroid/hardware/health/HealthInfo;->maxChargingVoltageMicrovolts:I

    iput v0, v1, Lcom/android/server/BatteryService;->mLastMaxChargingVoltage:I

    .line 1047
    iget-object v0, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v0, v0, Landroid/hardware/health/HealthInfo;->batteryChargeCounterUah:I

    iput v0, v1, Lcom/android/server/BatteryService;->mLastChargeCounter:I

    .line 1048
    iget-boolean v0, v1, Lcom/android/server/BatteryService;->mBatteryLevelCritical:Z

    iput-boolean v0, v1, Lcom/android/server/BatteryService;->mLastBatteryLevelCritical:Z

    .line 1049
    iget v0, v1, Lcom/android/server/BatteryService;->mInvalidCharger:I

    iput v0, v1, Lcom/android/server/BatteryService;->mLastInvalidCharger:I

    .line 1050
    iget-object v0, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v0, v0, Landroid/hardware/health/HealthInfo;->batteryCycleCount:I

    iput v0, v1, Lcom/android/server/BatteryService;->mLastBatteryCycleCount:I

    .line 1051
    iget-object v0, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v0, v0, Landroid/hardware/health/HealthInfo;->chargingState:I

    iput v0, v1, Lcom/android/server/BatteryService;->mLastCharingState:I

    .line 1053
    :cond_4c5
    return-void
.end method

.method private processValuesLocked(ZLjava/io/PrintWriter;)V
    .registers 4
    .param p1, "forceUpdate"    # Z
    .param p2, "pw"    # Ljava/io/PrintWriter;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 1573
    invoke-direct {p0, p1}, Lcom/android/server/BatteryService;->processValuesLocked(Z)V

    .line 1574
    if-eqz p2, :cond_c

    if-eqz p1, :cond_c

    .line 1575
    iget v0, p0, Lcom/android/server/BatteryService;->mSequence:I

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(I)V

    .line 1577
    :cond_c
    return-void
.end method

.method private recordHealthInfoTocvs()V
    .registers 13

    .line 2855
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/system/battery-history/healthinfo.csv"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 2856
    .local v0, "file":Ljava/io/File;
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2858
    .local v1, "dataList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :try_start_c
    iget-object v2, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v2

    .line 2859
    .local v2, "fields":[Ljava/lang/reflect/Field;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v3
    :try_end_1a
    .catch Ljava/lang/SecurityException; {:try_start_c .. :try_end_1a} :catch_2d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_c .. :try_end_1a} :catch_2d
    .catch Ljava/lang/IllegalAccessException; {:try_start_c .. :try_end_1a} :catch_2d
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_1a} :catch_2d

    const/4 v4, 0x0

    const-string v5, ","

    if-nez v3, :cond_6a

    .line 2860
    :try_start_1f
    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z

    move-result v3

    .line 2861
    .local v3, "hasFile":Z
    if-eqz v3, :cond_30

    .line 2862
    sget-object v6, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    const-string v7, " csv file not exists, create a new file"

    invoke-static {v6, v7}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_30

    .line 2883
    .end local v2    # "fields":[Ljava/lang/reflect/Field;
    .end local v3    # "hasFile":Z
    :catch_2d
    move-exception v2

    goto/16 :goto_da

    .line 2864
    .restart local v2    # "fields":[Ljava/lang/reflect/Field;
    .restart local v3    # "hasFile":Z
    :cond_30
    :goto_30
    new-instance v6, Ljava/lang/StringBuffer;

    const-string/jumbo v7, "timeStamp,"

    invoke-direct {v6, v7}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    .line 2865
    .local v6, "titleBuffer":Ljava/lang/StringBuffer;
    array-length v7, v2

    move v8, v4

    :goto_3a
    if-ge v8, v7, :cond_58

    aget-object v9, v2, v8

    .line 2866
    .local v9, "field":Ljava/lang/reflect/Field;
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 2865
    nop

    .end local v9    # "field":Ljava/lang/reflect/Field;
    add-int/lit8 v8, v8, 0x1

    goto :goto_3a

    .line 2868
    :cond_58
    invoke-virtual {v6}, Ljava/lang/StringBuffer;->length()I

    move-result v7

    add-int/lit8 v7, v7, -0x1

    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->deleteCharAt(I)Ljava/lang/StringBuffer;

    move-result-object v7

    move-object v6, v7

    .line 2869
    invoke-virtual {v6}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2871
    .end local v3    # "hasFile":Z
    .end local v6    # "titleBuffer":Ljava/lang/StringBuffer;
    :cond_6a
    invoke-direct {p0, v0}, Lcom/android/server/BatteryService;->getLineNumber(Ljava/io/File;)J

    move-result-wide v6

    sget v3, Lcom/android/server/BatteryService;->HEALTHINFO_RECORDS_MAX_NUM:I

    int-to-long v8, v3

    cmp-long v3, v6, v8

    if-lez v3, :cond_78

    .line 2872
    invoke-direct {p0, v0}, Lcom/android/server/BatteryService;->deleteSomeLine(Ljava/io/File;)V

    .line 2874
    :cond_78
    new-instance v3, Ljava/lang/StringBuffer;

    const-string v6, ""

    invoke-direct {v3, v6}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    .line 2875
    .local v3, "itemBuffer":Ljava/lang/StringBuffer;
    new-instance v6, Ljava/text/SimpleDateFormat;

    const-string/jumbo v7, "yyyy-MM-dd HH:mm:ss"

    invoke-direct {v6, v7}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 2876
    .local v6, "dateformat":Ljava/text/SimpleDateFormat;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 2877
    .local v7, "dateStr":Ljava/lang/String;
    invoke-virtual {v3, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 2878
    array-length v8, v2

    :goto_a6
    if-ge v4, v8, :cond_c6

    aget-object v9, v2, v4

    .line 2879
    .restart local v9    # "field":Ljava/lang/reflect/Field;
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v11, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    invoke-virtual {v9, v11}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v3, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 2878
    nop

    .end local v9    # "field":Ljava/lang/reflect/Field;
    add-int/lit8 v4, v4, 0x1

    goto :goto_a6

    .line 2881
    :cond_c6
    invoke-virtual {v3}, Ljava/lang/StringBuffer;->length()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->deleteCharAt(I)Ljava/lang/StringBuffer;

    move-result-object v4

    move-object v3, v4

    .line 2882
    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_d8
    .catch Ljava/lang/SecurityException; {:try_start_1f .. :try_end_d8} :catch_2d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1f .. :try_end_d8} :catch_2d
    .catch Ljava/lang/IllegalAccessException; {:try_start_1f .. :try_end_d8} :catch_2d
    .catch Ljava/io/IOException; {:try_start_1f .. :try_end_d8} :catch_2d

    .line 2886
    nop

    .end local v2    # "fields":[Ljava/lang/reflect/Field;
    .end local v3    # "itemBuffer":Ljava/lang/StringBuffer;
    .end local v6    # "dateformat":Ljava/text/SimpleDateFormat;
    .end local v7    # "dateStr":Ljava/lang/String;
    goto :goto_f4

    .line 2883
    :goto_da
    nop

    .line 2884
    .local v2, "e":Ljava/lang/Exception;
    sget-object v3, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, " recordHealthInfoTocvs"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2885
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    .line 2887
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_f4
    invoke-direct {p0, v0, v1}, Lcom/android/server/BatteryService;->exportCsv(Ljava/io/File;Ljava/util/List;)Z

    .line 2888
    return-void
.end method

.method private registerHealthCallback()V
    .registers 9

    .line 468
    const-string v0, "HealthInitWrapper"

    invoke-static {v0}, Lcom/android/server/BatteryService;->traceBegin(Ljava/lang/String;)V

    .line 471
    :try_start_5
    new-instance v0, Lcom/android/server/BatteryService$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0}, Lcom/android/server/BatteryService$$ExternalSyntheticLambda8;-><init>(Lcom/android/server/BatteryService;)V

    invoke-static {v0}, Lcom/android/server/health/HealthServiceWrapper;->create(Lcom/android/server/health/HealthInfoCallback;)Lcom/android/server/health/HealthServiceWrapper;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/BatteryService;->mHealthServiceWrapper:Lcom/android/server/health/HealthServiceWrapper;
    :try_end_10
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_10} :catch_91
    .catch Ljava/util/NoSuchElementException; {:try_start_5 .. :try_end_10} :catch_8f
    .catchall {:try_start_5 .. :try_end_10} :catchall_8d

    .line 479
    invoke-static {}, Lcom/android/server/BatteryService;->traceEnd()V

    .line 480
    nop

    .line 482
    const-string v0, "HealthInitWaitUpdate"

    invoke-static {v0}, Lcom/android/server/BatteryService;->traceBegin(Ljava/lang/String;)V

    .line 486
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 487
    .local v0, "beforeWait":J
    iget-object v2, p0, Lcom/android/server/BatteryService;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 488
    :goto_20
    :try_start_20
    iget-object v3, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    if-nez v3, :cond_64

    .line 489
    sget-object v3, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "health: Waited "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    sub-long/2addr v5, v0

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string/jumbo v5, "ms for callbacks. Waiting another "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide/16 v5, 0x3e8

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v7, " ms..."

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_50
    .catchall {:try_start_20 .. :try_end_50} :catchall_56

    .line 492
    :try_start_50
    iget-object v3, p0, Lcom/android/server/BatteryService;->mLock:Ljava/lang/Object;

    invoke-virtual {v3, v5, v6}, Ljava/lang/Object;->wait(J)V
    :try_end_55
    .catch Ljava/lang/InterruptedException; {:try_start_50 .. :try_end_55} :catch_58
    .catchall {:try_start_50 .. :try_end_55} :catchall_56

    .line 496
    goto :goto_20

    .line 498
    :catchall_56
    move-exception v3

    goto :goto_8b

    .line 493
    :catch_58
    move-exception v3

    nop

    .line 494
    .local v3, "ex":Ljava/lang/InterruptedException;
    :try_start_5a
    sget-object v4, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    const-string/jumbo v5, "health: InterruptedException when waiting for update.  Continuing..."

    invoke-static {v4, v5}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 496
    nop

    .end local v3    # "ex":Ljava/lang/InterruptedException;
    goto :goto_20

    .line 498
    :cond_64
    monitor-exit v2
    :try_end_65
    .catchall {:try_start_5a .. :try_end_65} :catchall_56

    .line 500
    sget-object v2, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "health: Waited "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v0

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string/jumbo v4, "ms and received the update."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 502
    invoke-static {}, Lcom/android/server/BatteryService;->traceEnd()V

    .line 503
    return-void

    .line 498
    :goto_8b
    :try_start_8b
    monitor-exit v2
    :try_end_8c
    .catchall {:try_start_8b .. :try_end_8c} :catchall_56

    throw v3

    .line 479
    .end local v0    # "beforeWait":J
    :catchall_8d
    move-exception v0

    goto :goto_ac

    .line 475
    :catch_8f
    move-exception v0

    goto :goto_93

    .line 472
    :catch_91
    move-exception v0

    goto :goto_9e

    .line 475
    :goto_93
    nop

    .line 476
    .local v0, "ex":Ljava/util/NoSuchElementException;
    :try_start_94
    sget-object v1, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    const-string/jumbo v2, "health: cannot register callback. (no supported health HAL service)"

    invoke-static {v1, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 477
    nop

    .end local p0    # "this":Lcom/android/server/BatteryService;
    throw v0

    .line 472
    .end local v0    # "ex":Ljava/util/NoSuchElementException;
    .restart local p0    # "this":Lcom/android/server/BatteryService;
    :goto_9e
    nop

    .line 473
    .local v0, "ex":Landroid/os/RemoteException;
    sget-object v1, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    const-string/jumbo v2, "health: cannot register callback. (RemoteException)"

    invoke-static {v1, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 474
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    .end local p0    # "this":Lcom/android/server/BatteryService;
    throw v1
    :try_end_ac
    .catchall {:try_start_94 .. :try_end_ac} :catchall_8d

    .line 479
    .end local v0    # "ex":Landroid/os/RemoteException;
    .restart local p0    # "this":Lcom/android/server/BatteryService;
    :goto_ac
    invoke-static {}, Lcom/android/server/BatteryService;->traceEnd()V

    .line 480
    throw v0
.end method

.method private resetBattery(ZLjava/io/PrintWriter;)V
    .registers 6
    .param p1, "forceUpdate"    # Z
    .param p2, "pw"    # Ljava/io/PrintWriter;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 1552
    iget-boolean v0, p0, Lcom/android/server/BatteryService;->mUpdatesStopped:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_16

    .line 1553
    iput-boolean v1, p0, Lcom/android/server/BatteryService;->mUpdatesStopped:Z

    .line 1554
    iget-object v0, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget-object v2, p0, Lcom/android/server/BatteryService;->mLastHealthInfo:Landroid/hardware/health/HealthInfo;

    invoke-static {v0, v2}, Lcom/android/server/health/Utils;->copyV1Battery(Landroid/hardware/health/HealthInfo;Landroid/hardware/health/HealthInfo;)V

    .line 1555
    new-instance v0, Lcom/android/server/BatteryService$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/server/BatteryService$$ExternalSyntheticLambda7;-><init>(Lcom/android/server/BatteryService;ZLjava/io/PrintWriter;)V

    invoke-static {v0}, Landroid/os/Binder;->withCleanCallingIdentity(Lcom/android/internal/util/FunctionalUtils$ThrowingRunnable;)V

    .line 1557
    :cond_16
    iget-boolean v0, p0, Lcom/android/server/BatteryService;->mBatteryInputSuspended:Z

    if-eqz v0, :cond_23

    .line 1558
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Landroid/sysprop/PowerProperties;->battery_input_suspended(Ljava/lang/Boolean;)V

    .line 1559
    iput-boolean v1, p0, Lcom/android/server/BatteryService;->mBatteryInputSuspended:Z

    .line 1561
    :cond_23
    return-void
.end method

.method private scheduleCoolDownCountDownTask(I)V
    .registers 6
    .param p1, "messageId"    # I

    .line 2047
    new-instance v0, Landroid/os/Message;

    invoke-direct {v0}, Landroid/os/Message;-><init>()V

    .line 2048
    .local v0, "msg":Landroid/os/Message;
    const/4 v1, 0x7

    iput v1, v0, Landroid/os/Message;->what:I

    .line 2049
    iget-object v1, p0, Lcom/android/server/BatteryService;->mBatteryHandler:Landroid/os/Handler;

    const-wide/16 v2, 0x2710

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 2050
    return-void
.end method

.method private scheduleShutDownCountDownTask(I)V
    .registers 9
    .param p1, "messageId"    # I

    .line 2764
    iget-object v0, p0, Lcom/android/server/BatteryService;->mCountDownTask:Ljava/util/TimerTask;

    if-nez v0, :cond_f

    .line 2765
    const/16 v0, 0xf

    iput v0, p0, Lcom/android/server/BatteryService;->CountDown:I

    .line 2766
    new-instance v0, Lcom/android/server/BatteryService$24;

    invoke-direct {v0, p0, p1}, Lcom/android/server/BatteryService$24;-><init>(Lcom/android/server/BatteryService;I)V

    iput-object v0, p0, Lcom/android/server/BatteryService;->mCountDownTask:Ljava/util/TimerTask;

    .line 2783
    :cond_f
    iget-object v2, p0, Lcom/android/server/BatteryService;->mCountDownTask:Ljava/util/TimerTask;

    const-wide/16 v3, 0x3e8

    const-wide/16 v5, 0x3e8

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/android/server/BatteryService;->scheduleTimerTask(Ljava/util/TimerTask;JJ)V

    .line 2784
    return-void
.end method

.method private scheduleShutDownDialogTask(I)V
    .registers 9
    .param p1, "messageId"    # I

    .line 2800
    iget-object v0, p0, Lcom/android/server/BatteryService;->mAutoCloseDialogTask:Ljava/util/TimerTask;

    if-nez v0, :cond_f

    .line 2801
    const/16 v0, 0x1e

    iput v0, p0, Lcom/android/server/BatteryService;->CountDown:I

    .line 2802
    new-instance v0, Lcom/android/server/BatteryService$25;

    invoke-direct {v0, p0}, Lcom/android/server/BatteryService$25;-><init>(Lcom/android/server/BatteryService;)V

    iput-object v0, p0, Lcom/android/server/BatteryService;->mAutoCloseDialogTask:Ljava/util/TimerTask;

    .line 2814
    :cond_f
    iget-object v2, p0, Lcom/android/server/BatteryService;->mAutoCloseDialogTask:Ljava/util/TimerTask;

    const-wide/16 v3, 0x3e8

    const-wide/16 v5, 0x3e8

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/android/server/BatteryService;->scheduleTimerTask(Ljava/util/TimerTask;JJ)V

    .line 2815
    return-void
.end method

.method private scheduleTimerTask(Ljava/util/TimerTask;JJ)V
    .registers 14
    .param p1, "task"    # Ljava/util/TimerTask;
    .param p2, "starttime"    # J
    .param p4, "intervel"    # J

    .line 2832
    if-nez p1, :cond_3

    .line 2833
    return-void

    .line 2835
    :cond_3
    iget-object v0, p0, Lcom/android/server/BatteryService;->mBatteryTimer:Ljava/util/Timer;

    if-nez v0, :cond_f

    .line 2836
    new-instance v0, Ljava/util/Timer;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/Timer;-><init>(Z)V

    iput-object v0, p0, Lcom/android/server/BatteryService;->mBatteryTimer:Ljava/util/Timer;

    .line 2838
    :cond_f
    iget-object v2, p0, Lcom/android/server/BatteryService;->mBatteryTimer:Ljava/util/Timer;

    move-object v3, p1

    move-wide v4, p2

    move-wide v6, p4

    invoke-virtual/range {v2 .. v7}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;JJ)V

    .line 2839
    return-void
.end method

.method private sendBatteryChangedIntentLocked()V
    .registers 6

    .line 1057
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1058
    .local v0, "intent":Landroid/content/Intent;
    const/high16 v1, 0x60000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1061
    iget-object v1, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v1, v1, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    invoke-direct {p0, v1}, Lcom/android/server/BatteryService;->getIconLocked(I)I

    move-result v1

    .line 1063
    .local v1, "icon":I
    const-string/jumbo v2, "seq"

    iget v3, p0, Lcom/android/server/BatteryService;->mSequence:I

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1064
    iget-object v2, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v2, v2, Landroid/hardware/health/HealthInfo;->batteryStatus:I

    const-string/jumbo v3, "status"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1065
    iget-object v2, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v2, v2, Landroid/hardware/health/HealthInfo;->batteryHealth:I

    const-string/jumbo v3, "health"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1066
    iget-object v2, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget-boolean v2, v2, Landroid/hardware/health/HealthInfo;->batteryPresent:Z

    const-string/jumbo v3, "present"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 1067
    iget-object v2, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v2, v2, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    const-string/jumbo v3, "level"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1068
    const-string v2, "battery_low"

    iget-boolean v3, p0, Lcom/android/server/BatteryService;->mSentLowBatteryBroadcast:Z

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 1069
    const-string/jumbo v2, "scale"

    const/16 v3, 0x64

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1070
    const-string/jumbo v2, "icon-small"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1071
    const-string/jumbo v2, "plugged"

    iget v3, p0, Lcom/android/server/BatteryService;->mPlugType:I

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1072
    iget-object v2, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v2, v2, Landroid/hardware/health/HealthInfo;->batteryVoltageMillivolts:I

    const-string/jumbo v3, "voltage"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1073
    iget-object v2, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v2, v2, Landroid/hardware/health/HealthInfo;->batteryTemperatureTenthsCelsius:I

    const-string/jumbo v3, "temperature"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1075
    iget-object v2, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget-object v2, v2, Landroid/hardware/health/HealthInfo;->batteryTechnology:Ljava/lang/String;

    const-string/jumbo v3, "technology"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1076
    const-string/jumbo v2, "invalid_charger"

    iget v3, p0, Lcom/android/server/BatteryService;->mInvalidCharger:I

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1077
    iget-object v2, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v2, v2, Landroid/hardware/health/HealthInfo;->maxChargingCurrentMicroamps:I

    const-string/jumbo v3, "max_charging_current"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1079
    iget-object v2, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v2, v2, Landroid/hardware/health/HealthInfo;->maxChargingVoltageMicrovolts:I

    const-string/jumbo v3, "max_charging_voltage"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1082
    iget-object v2, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v2, v2, Landroid/hardware/health/HealthInfo;->batteryChargeCounterUah:I

    const-string v3, "charge_counter"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1083
    iget-object v2, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v2, v2, Landroid/hardware/health/HealthInfo;->batteryCycleCount:I

    const-string v3, "android.os.extra.CYCLE_COUNT"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1084
    iget-object v2, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v2, v2, Landroid/hardware/health/HealthInfo;->chargingState:I

    const-string v3, "android.os.extra.CHARGING_STATUS"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1085
    sget-boolean v2, Lcom/android/server/BatteryService;->DEBUG:Z

    if-eqz v2, :cond_d6

    .line 1086
    sget-object v2, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Sending ACTION_BATTERY_CHANGED. scale:100, info:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    .line 1087
    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1086
    invoke-static {v2, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1090
    :cond_d6
    iget-object v2, p0, Lcom/android/server/BatteryService;->mHandler:Landroid/os/Handler;

    new-instance v3, Lcom/android/server/BatteryService$$ExternalSyntheticLambda9;

    invoke-direct {v3, p0, v0}, Lcom/android/server/BatteryService$$ExternalSyntheticLambda9;-><init>(Lcom/android/server/BatteryService;Landroid/content/Intent;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1092
    return-void
.end method

.method private sendBatteryLevelChangedIntentLocked()V
    .registers 9

    .line 1114
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 1115
    .local v0, "event":Landroid/os/Bundle;
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    .line 1116
    .local v1, "now":J
    const-string/jumbo v3, "seq"

    iget v4, p0, Lcom/android/server/BatteryService;->mSequence:I

    invoke-virtual {v0, v3, v4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1117
    iget-object v3, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v3, v3, Landroid/hardware/health/HealthInfo;->batteryStatus:I

    const-string/jumbo v4, "status"

    invoke-virtual {v0, v4, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1118
    iget-object v3, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v3, v3, Landroid/hardware/health/HealthInfo;->batteryHealth:I

    const-string/jumbo v4, "health"

    invoke-virtual {v0, v4, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1119
    iget-object v3, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget-boolean v3, v3, Landroid/hardware/health/HealthInfo;->batteryPresent:Z

    const-string/jumbo v4, "present"

    invoke-virtual {v0, v4, v3}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1120
    iget-object v3, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v3, v3, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    const-string/jumbo v4, "level"

    invoke-virtual {v0, v4, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1121
    const-string v3, "battery_low"

    iget-boolean v4, p0, Lcom/android/server/BatteryService;->mSentLowBatteryBroadcast:Z

    invoke-virtual {v0, v3, v4}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1122
    const-string/jumbo v3, "scale"

    const/16 v4, 0x64

    invoke-virtual {v0, v3, v4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1123
    const-string/jumbo v3, "plugged"

    iget v5, p0, Lcom/android/server/BatteryService;->mPlugType:I

    invoke-virtual {v0, v3, v5}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1124
    iget-object v3, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v3, v3, Landroid/hardware/health/HealthInfo;->batteryVoltageMillivolts:I

    const-string/jumbo v5, "voltage"

    invoke-virtual {v0, v5, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1125
    iget-object v3, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v3, v3, Landroid/hardware/health/HealthInfo;->batteryTemperatureTenthsCelsius:I

    const-string/jumbo v5, "temperature"

    invoke-virtual {v0, v5, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1126
    iget-object v3, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v3, v3, Landroid/hardware/health/HealthInfo;->batteryChargeCounterUah:I

    const-string v5, "charge_counter"

    invoke-virtual {v0, v5, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1127
    const-string v3, "android.os.extra.EVENT_TIMESTAMP"

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 1128
    iget-object v3, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v3, v3, Landroid/hardware/health/HealthInfo;->batteryCycleCount:I

    const-string v5, "android.os.extra.CYCLE_COUNT"

    invoke-virtual {v0, v5, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1129
    iget-object v3, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v3, v3, Landroid/hardware/health/HealthInfo;->chargingState:I

    const-string v5, "android.os.extra.CHARGING_STATUS"

    invoke-virtual {v0, v5, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1131
    iget-object v3, p0, Lcom/android/server/BatteryService;->mBatteryLevelsEventQueue:Ljava/util/ArrayDeque;

    invoke-virtual {v3}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v3

    .line 1132
    .local v3, "queueWasEmpty":Z
    iget-object v5, p0, Lcom/android/server/BatteryService;->mBatteryLevelsEventQueue:Ljava/util/ArrayDeque;

    invoke-virtual {v5, v0}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 1134
    iget-object v5, p0, Lcom/android/server/BatteryService;->mBatteryLevelsEventQueue:Ljava/util/ArrayDeque;

    invoke-virtual {v5}, Ljava/util/ArrayDeque;->size()I

    move-result v5

    if-le v5, v4, :cond_9c

    .line 1135
    iget-object v4, p0, Lcom/android/server/BatteryService;->mBatteryLevelsEventQueue:Ljava/util/ArrayDeque;

    invoke-virtual {v4}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    .line 1138
    :cond_9c
    if-eqz v3, :cond_ba

    .line 1140
    iget-wide v4, p0, Lcom/android/server/BatteryService;->mLastBatteryLevelChangedSentMs:J

    sub-long v4, v1, v4

    const-wide/32 v6, 0xea60

    cmp-long v4, v4, v6

    if-lez v4, :cond_ac

    .line 1141
    const-wide/16 v4, 0x0

    goto :goto_b0

    :cond_ac
    iget-wide v4, p0, Lcom/android/server/BatteryService;->mLastBatteryLevelChangedSentMs:J

    add-long/2addr v4, v6

    sub-long/2addr v4, v1

    .line 1142
    .local v4, "delay":J
    :goto_b0
    iget-object v6, p0, Lcom/android/server/BatteryService;->mHandler:Landroid/os/Handler;

    new-instance v7, Lcom/android/server/BatteryService$$ExternalSyntheticLambda0;

    invoke-direct {v7, p0}, Lcom/android/server/BatteryService$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/BatteryService;)V

    invoke-virtual {v6, v7, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1144
    .end local v4    # "delay":J
    :cond_ba
    return-void
.end method

.method private sendEnqueuedBatteryLevelChangedEvents()V
    .registers 6

    .line 1148
    iget-object v0, p0, Lcom/android/server/BatteryService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1149
    :try_start_3
    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/android/server/BatteryService;->mBatteryLevelsEventQueue:Ljava/util/ArrayDeque;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1150
    .local v1, "events":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/os/Bundle;>;"
    iget-object v2, p0, Lcom/android/server/BatteryService;->mBatteryLevelsEventQueue:Ljava/util/ArrayDeque;

    invoke-virtual {v2}, Ljava/util/ArrayDeque;->clear()V

    .line 1151
    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_31

    .line 1152
    new-instance v0, Landroid/content/Intent;

    const-string v2, "android.intent.action.BATTERY_LEVEL_CHANGED"

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1153
    .local v0, "intent":Landroid/content/Intent;
    const/high16 v2, 0x1000000

    invoke-virtual {v0, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1154
    const-string v2, "android.os.extra.EVENTS"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putParcelableArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 1156
    iget-object v2, p0, Lcom/android/server/BatteryService;->mContext:Landroid/content/Context;

    sget-object v3, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    const-string v4, "android.permission.BATTERY_STATS"

    invoke-virtual {v2, v0, v3, v4}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;Ljava/lang/String;)V

    .line 1158
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/android/server/BatteryService;->mLastBatteryLevelChangedSentMs:J

    .line 1159
    return-void

    .line 1151
    .end local v0    # "intent":Landroid/content/Intent;
    .end local v1    # "events":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/os/Bundle;>;"
    :catchall_31
    move-exception v1

    :try_start_32
    monitor-exit v0
    :try_end_33
    .catchall {:try_start_32 .. :try_end_33} :catchall_31

    throw v1
.end method

.method private sendEventToIMonitor(ILandroid/content/Context;Ljava/lang/String;ILjava/lang/String;I)V
    .registers 8
    .param p1, "eventId"    # I
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "key1"    # Ljava/lang/String;
    .param p4, "value1"    # I
    .param p5, "key2"    # Ljava/lang/String;
    .param p6, "value2"    # I

    .line 3390
    sget-boolean v0, Lcom/android/server/BatteryService;->SMART_LAB_SUPPORT:Z

    if-eqz v0, :cond_12

    .line 3391
    new-instance v0, Lcom/ape/smartlab/tracker/SmartLabEvent;

    invoke-direct {v0, p1}, Lcom/ape/smartlab/tracker/SmartLabEvent;-><init>(I)V

    .line 3392
    .local v0, "event":Lcom/ape/smartlab/tracker/SmartLabEvent;
    invoke-virtual {v0, p3, p4}, Lcom/ape/smartlab/tracker/SmartLabEvent;->put(Ljava/lang/String;I)Lcom/ape/smartlab/tracker/SmartLabEvent;

    .line 3393
    invoke-virtual {v0, p5, p6}, Lcom/ape/smartlab/tracker/SmartLabEvent;->put(Ljava/lang/String;I)Lcom/ape/smartlab/tracker/SmartLabEvent;

    .line 3394
    invoke-virtual {v0, p2}, Lcom/ape/smartlab/tracker/SmartLabEvent;->apply(Landroid/content/Context;)Z

    .line 3396
    .end local v0    # "event":Lcom/ape/smartlab/tracker/SmartLabEvent;
    :cond_12
    return-void
.end method

.method private sendEventToIMonitor(ILandroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 8
    .param p1, "eventId"    # I
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "key1"    # Ljava/lang/String;
    .param p4, "value1"    # Ljava/lang/String;
    .param p5, "key2"    # Ljava/lang/String;
    .param p6, "value2"    # Ljava/lang/String;

    .line 3381
    sget-boolean v0, Lcom/android/server/BatteryService;->SMART_LAB_SUPPORT:Z

    if-eqz v0, :cond_12

    .line 3382
    new-instance v0, Lcom/ape/smartlab/tracker/SmartLabEvent;

    invoke-direct {v0, p1}, Lcom/ape/smartlab/tracker/SmartLabEvent;-><init>(I)V

    .line 3383
    .local v0, "event":Lcom/ape/smartlab/tracker/SmartLabEvent;
    invoke-virtual {v0, p3, p4}, Lcom/ape/smartlab/tracker/SmartLabEvent;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/ape/smartlab/tracker/SmartLabEvent;

    .line 3384
    invoke-virtual {v0, p5, p6}, Lcom/ape/smartlab/tracker/SmartLabEvent;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/ape/smartlab/tracker/SmartLabEvent;

    .line 3385
    invoke-virtual {v0, p2}, Lcom/ape/smartlab/tracker/SmartLabEvent;->apply(Landroid/content/Context;)Z

    .line 3387
    .end local v0    # "event":Lcom/ape/smartlab/tracker/SmartLabEvent;
    :cond_12
    return-void
.end method

.method private sendOverChargeProtectionIntent(Z)V
    .registers 5
    .param p1, "value"    # Z

    .line 3074
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.tn.overcharge.action.triggered"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 3075
    .local v0, "intent":Landroid/content/Intent;
    const-string/jumbo v1, "value"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 3076
    const-string v1, "com.android.systemui"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 3077
    iget-object v1, p0, Lcom/android/server/BatteryService;->mContext:Landroid/content/Context;

    sget-object v2, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-virtual {v1, v0, v2}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 3078
    return-void
.end method

.method private setBatteryLevel(IZ)V
    .registers 5
    .param p1, "level"    # I
    .param p2, "forceUpdate"    # Z

    .line 1531
    iget-boolean v0, p0, Lcom/android/server/BatteryService;->mUpdatesStopped:Z

    if-nez v0, :cond_b

    .line 1532
    iget-object v0, p0, Lcom/android/server/BatteryService;->mLastHealthInfo:Landroid/hardware/health/HealthInfo;

    iget-object v1, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    invoke-static {v0, v1}, Lcom/android/server/health/Utils;->copyV1Battery(Landroid/hardware/health/HealthInfo;Landroid/hardware/health/HealthInfo;)V

    .line 1534
    :cond_b
    iget-object v0, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iput p1, v0, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    .line 1535
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/server/BatteryService;->mUpdatesStopped:Z

    .line 1536
    new-instance v0, Lcom/android/server/BatteryService$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0, p2}, Lcom/android/server/BatteryService$$ExternalSyntheticLambda6;-><init>(Lcom/android/server/BatteryService;Z)V

    invoke-static {v0}, Landroid/os/Binder;->withCleanCallingIdentity(Lcom/android/internal/util/FunctionalUtils$ThrowingRunnable;)V

    .line 1537
    return-void
.end method

.method private setChargerAcOnline(ZZ)V
    .registers 5
    .param p1, "online"    # Z
    .param p2, "forceUpdate"    # Z

    .line 1522
    iget-boolean v0, p0, Lcom/android/server/BatteryService;->mUpdatesStopped:Z

    if-nez v0, :cond_b

    .line 1523
    iget-object v0, p0, Lcom/android/server/BatteryService;->mLastHealthInfo:Landroid/hardware/health/HealthInfo;

    iget-object v1, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    invoke-static {v0, v1}, Lcom/android/server/health/Utils;->copyV1Battery(Landroid/hardware/health/HealthInfo;Landroid/hardware/health/HealthInfo;)V

    .line 1525
    :cond_b
    iget-object v0, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iput-boolean p1, v0, Landroid/hardware/health/HealthInfo;->chargerAcOnline:Z

    .line 1526
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/server/BatteryService;->mUpdatesStopped:Z

    .line 1527
    new-instance v0, Lcom/android/server/BatteryService$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p2}, Lcom/android/server/BatteryService$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/BatteryService;Z)V

    invoke-static {v0}, Landroid/os/Binder;->withCleanCallingIdentity(Lcom/android/internal/util/FunctionalUtils$ThrowingRunnable;)V

    .line 1528
    return-void
.end method

.method private shouldSendBatteryLowLocked()Z
    .registers 7

    .line 549
    iget v0, p0, Lcom/android/server/BatteryService;->mPlugType:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_8

    move v0, v2

    goto :goto_9

    :cond_8
    move v0, v1

    .line 550
    .local v0, "plugged":Z
    :goto_9
    iget v3, p0, Lcom/android/server/BatteryService;->mLastPlugType:I

    if-eqz v3, :cond_f

    move v3, v2

    goto :goto_10

    :cond_f
    move v3, v1

    .line 558
    .local v3, "oldPlugged":Z
    :goto_10
    if-nez v0, :cond_31

    iget-object v4, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v4, v4, Landroid/hardware/health/HealthInfo;->batteryStatus:I

    if-eq v4, v2, :cond_31

    iget-object v4, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v4, v4, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    iget v5, p0, Lcom/android/server/BatteryService;->mLowBatteryWarningLevel:I

    if-gt v4, v5, :cond_31

    if-nez v3, :cond_30

    iget v4, p0, Lcom/android/server/BatteryService;->mLastBatteryLevel:I

    iget v5, p0, Lcom/android/server/BatteryService;->mLowBatteryWarningLevel:I

    if-gt v4, v5, :cond_30

    iget-object v4, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v4, v4, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    iget v5, p0, Lcom/android/server/BatteryService;->mLastLowBatteryWarningLevel:I

    if-le v4, v5, :cond_31

    :cond_30
    move v1, v2

    :cond_31
    return v1
.end method

.method private shouldShutdownLocked()Z
    .registers 5

    .line 566
    iget-object v0, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v0, v0, Landroid/hardware/health/HealthInfo;->batteryCapacityLevel:I

    const/4 v1, -0x1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eq v0, v1, :cond_12

    .line 567
    iget-object v0, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v0, v0, Landroid/hardware/health/HealthInfo;->batteryCapacityLevel:I

    if-ne v0, v2, :cond_10

    goto :goto_11

    :cond_10
    move v2, v3

    :goto_11
    return v2

    .line 569
    :cond_12
    iget-boolean v0, p0, Lcom/android/server/BatteryService;->mShutdownIfNoPower:Z

    if-nez v0, :cond_17

    .line 570
    return v3

    .line 572
    :cond_17
    iget-object v0, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v0, v0, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    if-lez v0, :cond_1e

    .line 573
    return v3

    .line 577
    :cond_1e
    iget-object v0, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget-boolean v0, v0, Landroid/hardware/health/HealthInfo;->batteryPresent:Z

    if-nez v0, :cond_25

    .line 578
    return v3

    .line 585
    :cond_25
    iget-object v0, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v0, v0, Landroid/hardware/health/HealthInfo;->batteryStatus:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2d

    goto :goto_2e

    :cond_2d
    move v2, v3

    :goto_2e
    return v2
.end method

.method private showBatteryCoolDownWarn(III)V
    .registers 8
    .param p1, "warnType"    # I
    .param p2, "titleId"    # I
    .param p3, "messageId"    # I

    .line 2022
    iget-boolean v0, p0, Lcom/android/server/BatteryService;->isBatteryTempDialogShowing:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    .line 2023
    invoke-direct {p0, v1}, Lcom/android/server/BatteryService;->cancelBatteryTempWarn(Z)V

    .line 2025
    :cond_8
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/android/server/BatteryService;->mContext:Landroid/content/Context;

    invoke-direct {v0, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2026
    .local v0, "mTempDialog":Landroid/app/AlertDialog$Builder;
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 2027
    invoke-virtual {v0, p3}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    .line 2028
    new-instance v2, Lcom/android/server/BatteryService$11;

    invoke-direct {v2, p0}, Lcom/android/server/BatteryService$11;-><init>(Lcom/android/server/BatteryService;)V

    const v3, 0x104000a

    invoke-virtual {v0, v3, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 2034
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/BatteryService;->mBatteryTempDialog:Landroid/app/AlertDialog;

    .line 2035
    iget-object v2, p0, Lcom/android/server/BatteryService;->mBatteryTempDialog:Landroid/app/AlertDialog;

    invoke-virtual {v2}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    const/16 v3, 0x7d3

    invoke-virtual {v2, v3}, Landroid/view/Window;->setType(I)V

    .line 2036
    iget-object v2, p0, Lcom/android/server/BatteryService;->mBatteryTempDialog:Landroid/app/AlertDialog;

    invoke-virtual {v2}, Landroid/app/AlertDialog;->show()V

    .line 2037
    iget-object v2, p0, Lcom/android/server/BatteryService;->mBatteryTempDialog:Landroid/app/AlertDialog;

    invoke-virtual {v2, v1}, Landroid/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    .line 2038
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/android/server/BatteryService;->isBatteryTempDialogShowing:Z

    .line 2039
    invoke-direct {p0, p3}, Lcom/android/server/BatteryService;->scheduleCoolDownCountDownTask(I)V

    .line 2041
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Creat new warn:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/BatteryService;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, p3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BatteryTempWarn"

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2042
    return-void
.end method

.method private showBatteryOverOrLowerTempWarn(II)V
    .registers 11
    .param p1, "temperature"    # I
    .param p2, "chargeType"    # I

    .line 2235
    iget-object v0, p0, Lcom/android/server/BatteryService;->mCurrentBatteryTempZone:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    iput-object v0, p0, Lcom/android/server/BatteryService;->mLastBatteryTempZone:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    .line 2236
    iget v0, p0, Lcom/android/server/BatteryService;->mCurrentChargeType:I

    iput v0, p0, Lcom/android/server/BatteryService;->mLastChargeType:I

    .line 2239
    iget-object v0, p0, Lcom/android/server/BatteryService;->mActivityManagerInternal:Landroid/app/ActivityManagerInternal;

    invoke-virtual {v0}, Landroid/app/ActivityManagerInternal;->isSystemReady()Z

    move-result v0

    if-nez v0, :cond_16

    .line 2240
    const-string v0, "System is not ready,do not process"

    invoke-static {v0}, Lcom/android/server/BatteryService;->printLog(Ljava/lang/String;)V

    .line 2241
    return-void

    .line 2245
    :cond_16
    iget-object v0, p0, Lcom/android/server/BatteryService;->mLastBatteryTempZone:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    sget-object v1, Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;->LOW_SHUTDOWN:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    if-eq v0, v1, :cond_22

    iget-object v0, p0, Lcom/android/server/BatteryService;->mLastBatteryTempZone:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    sget-object v1, Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;->HIGH_SHUTDOWN:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    if-ne v0, v1, :cond_24

    :cond_22
    goto/16 :goto_19e

    .line 2252
    :cond_24
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\nLast:Temp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/BatteryService;->mCurrentTemperature:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",Plug= "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/BatteryService;->mLastChargeType:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ",Zone="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/server/BatteryService;->mLastBatteryTempZone:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/BatteryService;->printLog(Ljava/lang/String;)V

    .line 2254
    iput p1, p0, Lcom/android/server/BatteryService;->mCurrentTemperature:I

    .line 2255
    iput p2, p0, Lcom/android/server/BatteryService;->mCurrentChargeType:I

    .line 2256
    iget v0, p0, Lcom/android/server/BatteryService;->mCurrentChargeType:I

    const/4 v3, 0x1

    if-lez v0, :cond_5d

    iget v0, p0, Lcom/android/server/BatteryService;->mLastChargeType:I

    if-gtz v0, :cond_5d

    .line 2257
    iput-boolean v3, p0, Lcom/android/server/BatteryService;->isPlugStatusReset:Z

    .line 2259
    :cond_5d
    invoke-direct {p0, p1}, Lcom/android/server/BatteryService;->getBatteryTempZone(I)Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/BatteryService;->mCurrentBatteryTempZone:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    .line 2261
    iget-object v0, p0, Lcom/android/server/BatteryService;->mCurrentBatteryTempZone:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    iget-object v4, p0, Lcom/android/server/BatteryService;->mLastBatteryTempZone:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    const/4 v5, 0x0

    if-eq v0, v4, :cond_6c

    move v0, v3

    goto :goto_6d

    :cond_6c
    move v0, v5

    :goto_6d
    iput-boolean v0, p0, Lcom/android/server/BatteryService;->isBatteryTempZoneChange:Z

    .line 2263
    iget-object v0, p0, Lcom/android/server/BatteryService;->mCurrentBatteryTempZone:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    sget-object v4, Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;->HIGH_STOPCHARGE_WARN:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    if-eq v0, v4, :cond_7b

    iget-object v0, p0, Lcom/android/server/BatteryService;->mCurrentBatteryTempZone:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    sget-object v4, Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;->LOW_STOPCHARGE_WARN:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    if-ne v0, v4, :cond_87

    .line 2268
    :cond_7b
    iget-object v0, p0, Lcom/android/server/BatteryService;->mCurrentBatteryTempZone:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    iget-object v4, p0, Lcom/android/server/BatteryService;->mLastStopChargeZone:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    if-eq v0, v4, :cond_83

    .line 2270
    iput-boolean v3, p0, Lcom/android/server/BatteryService;->isPlugStatusReset:Z

    .line 2272
    :cond_83
    iget-object v0, p0, Lcom/android/server/BatteryService;->mCurrentBatteryTempZone:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    iput-object v0, p0, Lcom/android/server/BatteryService;->mLastStopChargeZone:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    .line 2274
    :cond_87
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Curr:Temp="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/android/server/BatteryService;->mCurrentTemperature:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/BatteryService;->mCurrentChargeType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/BatteryService;->mCurrentBatteryTempZone:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/BatteryService;->printLog(Ljava/lang/String;)V

    .line 2276
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Plug Reset= "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/BatteryService;->isPlugStatusReset:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ",Zone Change="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/BatteryService;->isBatteryTempZoneChange:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ",Last Warn="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/BatteryService;->isBatteryTempDialogShowing:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/BatteryService;->printLog(Ljava/lang/String;)V

    .line 2280
    iget v0, p0, Lcom/android/server/BatteryService;->mCurrentChargeType:I

    if-gtz v0, :cond_ef

    .line 2281
    iget-object v0, p0, Lcom/android/server/BatteryService;->mCurrentBatteryTempZone:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    sget-object v1, Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;->LOW_STOPCHARGE_WARN:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    if-eq v0, v1, :cond_e7

    iget-object v0, p0, Lcom/android/server/BatteryService;->mCurrentBatteryTempZone:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    sget-object v1, Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;->HIGH_STOPCHARGE_WARN:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    if-ne v0, v1, :cond_ef

    .line 2283
    :cond_e7
    iget-boolean v0, p0, Lcom/android/server/BatteryService;->isBatteryTempDialogShowing:Z

    if-eqz v0, :cond_ee

    .line 2284
    invoke-direct {p0, v5}, Lcom/android/server/BatteryService;->cancelBatteryTempWarn(Z)V

    .line 2286
    :cond_ee
    return-void

    .line 2290
    :cond_ef
    iget-boolean v0, p0, Lcom/android/server/BatteryService;->isBatteryTempZoneChange:Z

    if-eqz v0, :cond_fa

    .line 2291
    iget-boolean v0, p0, Lcom/android/server/BatteryService;->isBatteryTempDialogShowing:Z

    if-eqz v0, :cond_fa

    .line 2292
    invoke-direct {p0, v5}, Lcom/android/server/BatteryService;->cancelBatteryTempWarn(Z)V

    .line 2296
    :cond_fa
    iget-boolean v0, p0, Lcom/android/server/BatteryService;->isBatteryTempZoneChange:Z

    if-nez v0, :cond_12d

    .line 2297
    iget-boolean v0, p0, Lcom/android/server/BatteryService;->isBatteryTempDialogShowing:Z

    if-eqz v0, :cond_103

    .line 2298
    return-void

    .line 2301
    :cond_103
    iget-object v0, p0, Lcom/android/server/BatteryService;->mCurrentBatteryTempZone:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    sget-object v1, Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;->LOW_SHUTDOWN_WARN:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    if-ne v0, v1, :cond_11c

    .line 2302
    iget-wide v0, p0, Lcom/android/server/BatteryService;->mLsetBatteryTempWarnTime:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sub-long/2addr v0, v6

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(J)J

    move-result-wide v0

    const-wide/32 v6, 0xd6d8

    cmp-long v0, v0, v6

    if-gez v0, :cond_12d

    .line 2304
    return-void

    .line 2306
    :cond_11c
    iget-object v0, p0, Lcom/android/server/BatteryService;->mCurrentBatteryTempZone:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    sget-object v1, Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;->LOW_STOPCHARGE_WARN:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    if-eq v0, v1, :cond_128

    iget-object v0, p0, Lcom/android/server/BatteryService;->mCurrentBatteryTempZone:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    sget-object v1, Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;->HIGH_STOPCHARGE_WARN:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    if-ne v0, v1, :cond_12d

    .line 2308
    :cond_128
    iget-boolean v0, p0, Lcom/android/server/BatteryService;->isPlugStatusReset:Z

    if-nez v0, :cond_12d

    .line 2309
    return-void

    .line 2324
    :cond_12d
    new-instance v0, Landroid/os/Message;

    invoke-direct {v0}, Landroid/os/Message;-><init>()V

    .line 2325
    .local v0, "msg":Landroid/os/Message;
    const/4 v1, -0x1

    iput v1, v0, Landroid/os/Message;->what:I

    .line 2326
    iget-object v2, p0, Lcom/android/server/BatteryService;->mCurrentBatteryTempZone:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    const v4, 0x104059d

    const v6, 0x10406c8

    packed-switch v2, :pswitch_data_1a4

    goto :goto_190

    .line 2374
    :pswitch_145
    const/4 v1, 0x2

    iput v1, v0, Landroid/os/Message;->what:I

    .line 2375
    iput v6, p0, Lcom/android/server/BatteryService;->mBatteryTempDialogTitle:I

    .line 2377
    const v1, 0x10406c4

    iput v1, p0, Lcom/android/server/BatteryService;->mBatteryTempDialogMessage:I

    .line 2378
    goto :goto_190

    .line 2368
    :pswitch_150
    iput v3, v0, Landroid/os/Message;->what:I

    .line 2369
    iput v6, p0, Lcom/android/server/BatteryService;->mBatteryTempDialogTitle:I

    .line 2371
    const v1, 0x10406c6

    iput v1, p0, Lcom/android/server/BatteryService;->mBatteryTempDialogMessage:I

    .line 2372
    goto :goto_190

    .line 2358
    :pswitch_15a
    iget-boolean v1, p0, Lcom/android/server/BatteryService;->isPlugStatusReset:Z

    if-eqz v1, :cond_190

    iget v1, p0, Lcom/android/server/BatteryService;->mCurrentChargeType:I

    if-eqz v1, :cond_190

    .line 2359
    iput-boolean v5, p0, Lcom/android/server/BatteryService;->isPlugStatusReset:Z

    .line 2360
    iput v3, v0, Landroid/os/Message;->what:I

    .line 2361
    iput v6, p0, Lcom/android/server/BatteryService;->mBatteryTempDialogTitle:I

    .line 2362
    const v1, 0x10406c7

    iput v1, p0, Lcom/android/server/BatteryService;->mBatteryTempDialogMessage:I

    goto :goto_190

    .line 2356
    :pswitch_16e
    goto :goto_190

    .line 2338
    :pswitch_16f
    iget-boolean v1, p0, Lcom/android/server/BatteryService;->isPlugStatusReset:Z

    if-eqz v1, :cond_190

    iget v1, p0, Lcom/android/server/BatteryService;->mCurrentChargeType:I

    if-eqz v1, :cond_190

    .line 2339
    iput-boolean v5, p0, Lcom/android/server/BatteryService;->isPlugStatusReset:Z

    .line 2340
    iput v3, v0, Landroid/os/Message;->what:I

    .line 2341
    iput v4, p0, Lcom/android/server/BatteryService;->mBatteryTempDialogTitle:I

    .line 2342
    const v1, 0x104059c

    iput v1, p0, Lcom/android/server/BatteryService;->mBatteryTempDialogMessage:I

    goto :goto_190

    .line 2333
    :pswitch_183
    iput v1, v0, Landroid/os/Message;->what:I

    .line 2334
    iput v4, p0, Lcom/android/server/BatteryService;->mBatteryTempDialogTitle:I

    .line 2335
    const v1, 0x104059b

    iput v1, p0, Lcom/android/server/BatteryService;->mBatteryTempDialogMessage:I

    .line 2336
    goto :goto_190

    .line 2329
    :pswitch_18d
    iput v1, v0, Landroid/os/Message;->what:I

    .line 2330
    nop

    .line 2382
    :cond_190
    :goto_190
    iget v1, p0, Lcom/android/server/BatteryService;->mBatteryTempDialogTitle:I

    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 2383
    iget v1, p0, Lcom/android/server/BatteryService;->mBatteryTempDialogMessage:I

    iput v1, v0, Landroid/os/Message;->arg2:I

    .line 2384
    iget-object v1, p0, Lcom/android/server/BatteryService;->mBatteryHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 2385
    return-void

    .line 2247
    .end local v0    # "msg":Landroid/os/Message;
    :goto_19e
    const-string v0, "System shut down has be called,do not process any more"

    invoke-static {v0}, Lcom/android/server/BatteryService;->printLog(Ljava/lang/String;)V

    .line 2248
    return-void

    :pswitch_data_1a4
    .packed-switch 0x0
        :pswitch_18d
        :pswitch_183
        :pswitch_16f
        :pswitch_16e
        :pswitch_15a
        :pswitch_150
        :pswitch_145
    .end packed-switch
.end method

.method private showBatteryTempWarn(III)V
    .registers 9
    .param p1, "warnType"    # I
    .param p2, "titleId"    # I
    .param p3, "messageId"    # I

    .line 2430
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/android/server/BatteryService;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2431
    .local v0, "mTempDialog":Landroid/app/AlertDialog$Builder;
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 2432
    const/4 v2, 0x2

    if-ne p1, v2, :cond_16

    .line 2433
    invoke-direct {p0, p3}, Lcom/android/server/BatteryService;->createCountDownView(I)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    goto :goto_24

    .line 2435
    :cond_16
    invoke-virtual {v0, p3}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    .line 2436
    new-instance v3, Lcom/android/server/BatteryService$15;

    invoke-direct {v3, p0, p1}, Lcom/android/server/BatteryService$15;-><init>(Lcom/android/server/BatteryService;I)V

    const v4, 0x104000a

    invoke-virtual {v0, v4, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 2446
    :goto_24
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v3

    iput-object v3, p0, Lcom/android/server/BatteryService;->mBatteryTempDialog:Landroid/app/AlertDialog;

    .line 2447
    iget-object v3, p0, Lcom/android/server/BatteryService;->mBatteryTempDialog:Landroid/app/AlertDialog;

    invoke-virtual {v3}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    const/16 v4, 0x7d3

    invoke-virtual {v3, v4}, Landroid/view/Window;->setType(I)V

    .line 2448
    iget-object v3, p0, Lcom/android/server/BatteryService;->mBatteryTempDialog:Landroid/app/AlertDialog;

    invoke-virtual {v3}, Landroid/app/AlertDialog;->show()V

    .line 2449
    iget-object v3, p0, Lcom/android/server/BatteryService;->mBatteryTempDialog:Landroid/app/AlertDialog;

    invoke-virtual {v3, v1}, Landroid/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    .line 2450
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/android/server/BatteryService;->isBatteryTempDialogShowing:Z

    .line 2451
    if-ne p1, v2, :cond_47

    .line 2452
    invoke-direct {p0, p3}, Lcom/android/server/BatteryService;->scheduleShutDownCountDownTask(I)V

    .line 2454
    :cond_47
    const/16 v1, 0x9

    if-ne p1, v1, :cond_4e

    .line 2455
    invoke-direct {p0, p3}, Lcom/android/server/BatteryService;->scheduleShutDownDialogTask(I)V

    .line 2457
    :cond_4e
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Battery Tempretrue="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/BatteryService;->mCurrentTemperature:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ",ZONE="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/BatteryService;->mCurrentBatteryTempZone:Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BatteryTempWarn"

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2458
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Creat new warn:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/server/BatteryService;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, p3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2459
    return-void
.end method

.method private showCoolDownDialog()V
    .registers 3

    .line 2006
    iget-object v0, p0, Lcom/android/server/BatteryService;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/BatteryService$10;

    invoke-direct {v1, p0}, Lcom/android/server/BatteryService$10;-><init>(Lcom/android/server/BatteryService;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2019
    return-void
.end method

.method private showCurrentLimiteWarn(III)V
    .registers 9
    .param p1, "warnType"    # I
    .param p2, "titleId"    # I
    .param p3, "messageId"    # I

    .line 2478
    iget v0, p0, Lcom/android/server/BatteryService;->mPlugType:I

    if-nez v0, :cond_5

    .line 2479
    return-void

    .line 2481
    :cond_5
    iget-boolean v0, p0, Lcom/android/server/BatteryService;->isCurrentLimiteShowed:Z

    if-nez v0, :cond_d

    iget-boolean v0, p0, Lcom/android/server/BatteryService;->isCurrentLimiteShowing:Z

    if-eqz v0, :cond_e

    :cond_d
    goto :goto_54

    .line 2483
    :cond_e
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/android/server/BatteryService;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2484
    .local v0, "mTempDialog":Landroid/app/AlertDialog$Builder;
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 2486
    invoke-virtual {v0, p3}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    .line 2487
    new-instance v2, Lcom/android/server/BatteryService$16;

    invoke-direct {v2, p0}, Lcom/android/server/BatteryService$16;-><init>(Lcom/android/server/BatteryService;)V

    const v3, 0x1040478

    invoke-virtual {v0, v3, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 2494
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/BatteryService;->mBatteryTempDialog:Landroid/app/AlertDialog;

    .line 2495
    iget-object v2, p0, Lcom/android/server/BatteryService;->mBatteryTempDialog:Landroid/app/AlertDialog;

    invoke-virtual {v2}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    const/16 v3, 0x7d3

    invoke-virtual {v2, v3}, Landroid/view/Window;->setType(I)V

    .line 2496
    iget-object v2, p0, Lcom/android/server/BatteryService;->mBatteryTempDialog:Landroid/app/AlertDialog;

    invoke-virtual {v2}, Landroid/app/AlertDialog;->show()V

    .line 2497
    iget-object v2, p0, Lcom/android/server/BatteryService;->mBatteryTempDialog:Landroid/app/AlertDialog;

    invoke-virtual {v2, v1}, Landroid/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    .line 2499
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/android/server/BatteryService;->isCurrentLimiteShowing:Z

    .line 2500
    iput-boolean v1, p0, Lcom/android/server/BatteryService;->isCurrentLimiteShowed:Z

    .line 2502
    iget-object v1, p0, Lcom/android/server/BatteryService;->mHandler:Landroid/os/Handler;

    new-instance v2, Lcom/android/server/BatteryService$17;

    invoke-direct {v2, p0}, Lcom/android/server/BatteryService$17;-><init>(Lcom/android/server/BatteryService;)V

    const-wide/16 v3, 0x7530

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 2508
    return-void

    .line 2482
    .end local v0    # "mTempDialog":Landroid/app/AlertDialog$Builder;
    :goto_54
    return-void
.end method

.method private showEmmcTempWarn(I)V
    .registers 6
    .param p1, "type"    # I

    .line 3269
    new-instance v0, Landroid/os/Message;

    invoke-direct {v0}, Landroid/os/Message;-><init>()V

    .line 3270
    .local v0, "msg":Landroid/os/Message;
    const/16 v1, 0xc

    iput v1, v0, Landroid/os/Message;->what:I

    .line 3271
    if-nez p1, :cond_16

    .line 3272
    const v1, 0x104037b

    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 3273
    const v1, 0x104037a

    iput v1, v0, Landroid/os/Message;->arg2:I

    goto :goto_20

    .line 3275
    :cond_16
    const v1, 0x104037d

    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 3276
    const v1, 0x104037c

    iput v1, v0, Landroid/os/Message;->arg2:I

    .line 3278
    :goto_20
    sget-object v1, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "showEmmcTempWarn: type:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3279
    iget-object v1, p0, Lcom/android/server/BatteryService;->mBatteryHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 3281
    return-void
.end method

.method private showLongChargeDialog()V
    .registers 3

    .line 1884
    iget-object v0, p0, Lcom/android/server/BatteryService;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/BatteryService$7;

    invoke-direct {v1, p0}, Lcom/android/server/BatteryService$7;-><init>(Lcom/android/server/BatteryService;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1893
    return-void
.end method

.method private showLongChargeDialog(I)V
    .registers 6
    .param p1, "messageId"    # I

    .line 1896
    iget-boolean v0, p0, Lcom/android/server/BatteryService;->isLongChargeDialogShowing:Z

    if-eqz v0, :cond_5

    .line 1897
    return-void

    .line 1899
    :cond_5
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/android/server/BatteryService;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1900
    .local v0, "mTempDialog":Landroid/app/AlertDialog$Builder;
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 1901
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    .line 1902
    new-instance v2, Lcom/android/server/BatteryService$8;

    invoke-direct {v2, p0}, Lcom/android/server/BatteryService$8;-><init>(Lcom/android/server/BatteryService;)V

    const v3, 0x104000a

    invoke-virtual {v0, v3, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 1910
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/BatteryService;->mLongChargeDialog:Landroid/app/AlertDialog;

    .line 1911
    iget-object v2, p0, Lcom/android/server/BatteryService;->mLongChargeDialog:Landroid/app/AlertDialog;

    invoke-virtual {v2}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    const/16 v3, 0x7d3

    invoke-virtual {v2, v3}, Landroid/view/Window;->setType(I)V

    .line 1912
    iget-object v2, p0, Lcom/android/server/BatteryService;->mLongChargeDialog:Landroid/app/AlertDialog;

    invoke-virtual {v2}, Landroid/app/AlertDialog;->show()V

    .line 1913
    iget-object v2, p0, Lcom/android/server/BatteryService;->mLongChargeDialog:Landroid/app/AlertDialog;

    invoke-virtual {v2, v1}, Landroid/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    .line 1914
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/android/server/BatteryService;->isLongChargeDialogShowing:Z

    .line 1915
    iput-boolean v1, p0, Lcom/android/server/BatteryService;->mLongChargeNotified:Z

    .line 1917
    sget-object v1, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Creat new warn:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/server/BatteryService;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1918
    return-void
.end method

.method private showUSBChargingOverTempWarn()V
    .registers 10

    .line 2595
    iget v0, p0, Lcom/android/server/BatteryService;->mPlugType:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_b

    iget v0, p0, Lcom/android/server/BatteryService;->mPlugType:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_b

    .line 2596
    return-void

    .line 2598
    :cond_b
    const-string v0, "chg-skin-therm-usr"

    invoke-direct {p0, v0}, Lcom/android/server/BatteryService;->getSensorTemp(Ljava/lang/String;)J

    move-result-wide v0

    .line 2599
    .local v0, "mUSBLimiteTemp":J
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "USB Limite Tempretrue = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, ", Plug = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/android/server/BatteryService;->mPlugType:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "USBTempWarn"

    invoke-static {v4, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2602
    const-wide/32 v5, 0xbb80

    cmp-long v2, v0, v5

    if-ltz v2, :cond_6c

    .line 2603
    new-instance v2, Landroid/os/Message;

    invoke-direct {v2}, Landroid/os/Message;-><init>()V

    .line 2604
    .local v2, "msg":Landroid/os/Message;
    const/16 v5, 0xa

    iput v5, v2, Landroid/os/Message;->what:I

    .line 2605
    const v5, 0x1040479

    iput v5, v2, Landroid/os/Message;->arg1:I

    .line 2606
    const v5, 0x104047a

    iput v5, v2, Landroid/os/Message;->arg2:I

    .line 2607
    iget-object v5, p0, Lcom/android/server/BatteryService;->mBatteryHandler:Landroid/os/Handler;

    invoke-virtual {v5, v2}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 2608
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Send USB Limite Message, Tempretrue = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, p0, Lcom/android/server/BatteryService;->mPlugType:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2611
    .end local v2    # "msg":Landroid/os/Message;
    :cond_6c
    const-string v2, "conn-therm-usr"

    invoke-direct {p0, v2}, Lcom/android/server/BatteryService;->getSensorTemp(Ljava/lang/String;)J

    move-result-wide v5

    .line 2612
    .local v5, "mUSBStopChargeTemp":J
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "USB StopCharge Tempretrue = "

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, p0, Lcom/android/server/BatteryService;->mPlugType:I

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2614
    const-wide/32 v7, 0xfde8

    cmp-long v2, v5, v7

    if-ltz v2, :cond_c9

    .line 2615
    new-instance v2, Landroid/os/Message;

    invoke-direct {v2}, Landroid/os/Message;-><init>()V

    .line 2616
    .restart local v2    # "msg":Landroid/os/Message;
    const/16 v7, 0xb

    iput v7, v2, Landroid/os/Message;->what:I

    .line 2617
    const v7, 0x10406c8

    iput v7, v2, Landroid/os/Message;->arg1:I

    .line 2618
    const v7, 0x10406c7

    iput v7, v2, Landroid/os/Message;->arg2:I

    .line 2619
    iget-object v7, p0, Lcom/android/server/BatteryService;->mBatteryHandler:Landroid/os/Handler;

    invoke-virtual {v7, v2}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 2620
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Send USB Stop Charge Message, Tempretrue = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/android/server/BatteryService;->mPlugType:I

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2622
    .end local v2    # "msg":Landroid/os/Message;
    :cond_c9
    return-void
.end method

.method private showUSBCurrentLimiteWarn(III)V
    .registers 11
    .param p1, "warnType"    # I
    .param p2, "titleId"    # I
    .param p3, "messageId"    # I

    .line 2625
    iget v0, p0, Lcom/android/server/BatteryService;->mPlugType:I

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/16 v3, 0xc

    if-eq v0, v1, :cond_f

    iget v0, p0, Lcom/android/server/BatteryService;->mPlugType:I

    if-eq v0, v2, :cond_f

    .line 2626
    if-eq p1, v3, :cond_f

    .line 2627
    return-void

    .line 2630
    :cond_f
    iget-boolean v0, p0, Lcom/android/server/BatteryService;->isUSBCurrentLimiteShowed:Z

    if-nez v0, :cond_17

    iget-boolean v0, p0, Lcom/android/server/BatteryService;->isUSBCurrentLimiteShowing:Z

    if-eqz v0, :cond_19

    :cond_17
    goto/16 :goto_af

    .line 2632
    :cond_19
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/android/server/BatteryService;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2633
    .local v0, "mTempDialog":Landroid/app/AlertDialog$Builder;
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 2635
    invoke-virtual {v0, p3}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    .line 2636
    if-ne p1, v3, :cond_3e

    .line 2637
    const v4, 0x10803d7

    invoke-virtual {v0, v4}, Landroid/app/AlertDialog$Builder;->setIcon(I)Landroid/app/AlertDialog$Builder;

    .line 2638
    invoke-virtual {v0, p2}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 2639
    new-instance v4, Lcom/android/server/BatteryService$19;

    invoke-direct {v4, p0}, Lcom/android/server/BatteryService$19;-><init>(Lcom/android/server/BatteryService;)V

    const v5, 0x1040452

    invoke-virtual {v0, v5, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    goto :goto_49

    .line 2647
    :cond_3e
    new-instance v4, Lcom/android/server/BatteryService$20;

    invoke-direct {v4, p0}, Lcom/android/server/BatteryService$20;-><init>(Lcom/android/server/BatteryService;)V

    const v5, 0x1040478

    invoke-virtual {v0, v5, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 2654
    :goto_49
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v4

    iput-object v4, p0, Lcom/android/server/BatteryService;->mBatteryTempDialog:Landroid/app/AlertDialog;

    .line 2655
    iget-object v4, p0, Lcom/android/server/BatteryService;->mBatteryTempDialog:Landroid/app/AlertDialog;

    invoke-virtual {v4}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v4

    const/16 v5, 0x7d3

    invoke-virtual {v4, v5}, Landroid/view/Window;->setType(I)V

    .line 2656
    iget-object v4, p0, Lcom/android/server/BatteryService;->mBatteryTempDialog:Landroid/app/AlertDialog;

    invoke-virtual {v4}, Landroid/app/AlertDialog;->show()V

    .line 2657
    iget-object v4, p0, Lcom/android/server/BatteryService;->mBatteryTempDialog:Landroid/app/AlertDialog;

    invoke-virtual {v4, v1}, Landroid/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    .line 2658
    if-ne p1, v3, :cond_8f

    .line 2660
    iget-object v4, p0, Lcom/android/server/BatteryService;->mBatteryTempDialog:Landroid/app/AlertDialog;

    const/4 v5, -0x2

    invoke-virtual {v4, v5}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v4

    .line 2661
    .local v4, "btn":Landroid/widget/Button;
    invoke-virtual {v4}, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    check-cast v5, Landroid/widget/LinearLayout$LayoutParams;

    .line 2662
    .local v5, "params":Landroid/widget/LinearLayout$LayoutParams;
    const/16 v6, 0x11

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 2663
    const/16 v6, 0xa

    invoke-virtual {v5, v6, v6, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 2664
    iput v1, v5, Landroid/widget/LinearLayout$LayoutParams;->width:I

    .line 2665
    const/high16 v1, 0x43fa0000    # 500.0f

    iput v1, v5, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 2666
    invoke-virtual {v4, v5}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2668
    const/4 v1, -0x1

    invoke-virtual {v4, v1}, Landroid/widget/Button;->setTextColor(I)V

    .line 2669
    const v1, 0x108038d

    invoke-virtual {v4, v1}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 2672
    .end local v4    # "btn":Landroid/widget/Button;
    .end local v5    # "params":Landroid/widget/LinearLayout$LayoutParams;
    :cond_8f
    iput-boolean v2, p0, Lcom/android/server/BatteryService;->isUSBCurrentLimiteShowing:Z

    .line 2674
    iput-boolean v2, p0, Lcom/android/server/BatteryService;->isUSBCurrentLimiteShowed:Z

    .line 2676
    if-ne p1, v3, :cond_a2

    .line 2677
    iget-object v1, p0, Lcom/android/server/BatteryService;->mHandler:Landroid/os/Handler;

    new-instance v2, Lcom/android/server/BatteryService$21;

    invoke-direct {v2, p0}, Lcom/android/server/BatteryService$21;-><init>(Lcom/android/server/BatteryService;)V

    const-wide/16 v3, 0x2710

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_ae

    .line 2684
    :cond_a2
    iget-object v1, p0, Lcom/android/server/BatteryService;->mHandler:Landroid/os/Handler;

    new-instance v2, Lcom/android/server/BatteryService$22;

    invoke-direct {v2, p0}, Lcom/android/server/BatteryService$22;-><init>(Lcom/android/server/BatteryService;)V

    const-wide/16 v3, 0x7530

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 2690
    :goto_ae
    return-void

    .line 2630
    .end local v0    # "mTempDialog":Landroid/app/AlertDialog$Builder;
    :goto_af
    return-void
.end method

.method private showUSBStopChargeWarn(III)V
    .registers 9
    .param p1, "warnType"    # I
    .param p2, "titleId"    # I
    .param p3, "messageId"    # I

    .line 2702
    iget v0, p0, Lcom/android/server/BatteryService;->mPlugType:I

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eq v0, v1, :cond_b

    iget v0, p0, Lcom/android/server/BatteryService;->mPlugType:I

    if-eq v0, v2, :cond_b

    .line 2703
    return-void

    .line 2705
    :cond_b
    iget-boolean v0, p0, Lcom/android/server/BatteryService;->isUSBStopChargeShowed:Z

    if-nez v0, :cond_13

    iget-boolean v0, p0, Lcom/android/server/BatteryService;->isUSBStopChargeShowing:Z

    if-eqz v0, :cond_14

    :cond_13
    goto :goto_4d

    .line 2707
    :cond_14
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/android/server/BatteryService;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2708
    .local v0, "mTempDialog":Landroid/app/AlertDialog$Builder;
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 2710
    invoke-virtual {v0, p3}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    .line 2711
    new-instance v3, Lcom/android/server/BatteryService$23;

    invoke-direct {v3, p0}, Lcom/android/server/BatteryService$23;-><init>(Lcom/android/server/BatteryService;)V

    const v4, 0x104000a

    invoke-virtual {v0, v4, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 2717
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v3

    iput-object v3, p0, Lcom/android/server/BatteryService;->mBatteryTempDialog:Landroid/app/AlertDialog;

    .line 2718
    iget-object v3, p0, Lcom/android/server/BatteryService;->mBatteryTempDialog:Landroid/app/AlertDialog;

    invoke-virtual {v3}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    const/16 v4, 0x7d3

    invoke-virtual {v3, v4}, Landroid/view/Window;->setType(I)V

    .line 2719
    iget-object v3, p0, Lcom/android/server/BatteryService;->mBatteryTempDialog:Landroid/app/AlertDialog;

    invoke-virtual {v3}, Landroid/app/AlertDialog;->show()V

    .line 2720
    iget-object v3, p0, Lcom/android/server/BatteryService;->mBatteryTempDialog:Landroid/app/AlertDialog;

    invoke-virtual {v3, v1}, Landroid/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    .line 2722
    iput-boolean v2, p0, Lcom/android/server/BatteryService;->isUSBStopChargeShowing:Z

    .line 2723
    iput-boolean v2, p0, Lcom/android/server/BatteryService;->isUSBStopChargeShowed:Z

    .line 2724
    return-void

    .line 2705
    .end local v0    # "mTempDialog":Landroid/app/AlertDialog$Builder;
    :goto_4d
    return-void
.end method

.method private shutdownIfNoPowerLocked()V
    .registers 4

    .line 591
    invoke-direct {p0}, Lcom/android/server/BatteryService;->shouldShutdownLocked()Z

    move-result v0

    if-eqz v0, :cond_29

    .line 592
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.android.internal.intent.action.REQUEST_SHUTDOWN"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 593
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "android.intent.extra.KEY_CONFIRM"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 594
    const-string v1, "android.intent.extra.REASON"

    const-string v2, "battery"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 596
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 597
    iget-object v1, p0, Lcom/android/server/BatteryService;->mHandler:Landroid/os/Handler;

    new-instance v2, Lcom/android/server/BatteryService$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, v0}, Lcom/android/server/BatteryService$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/BatteryService;Landroid/content/Intent;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 599
    .end local v0    # "intent":Landroid/content/Intent;
    :cond_29
    return-void
.end method

.method private shutdownIfOverOrLowerTempLocked()V
    .registers 3

    .line 2413
    const-string v0, "BatteryTempWarn"

    const-string/jumbo v1, "shutdownIfOverOrLowerTempLocked"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2414
    iget-object v0, p0, Lcom/android/server/BatteryService;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/BatteryService$14;

    invoke-direct {v1, p0}, Lcom/android/server/BatteryService$14;-><init>(Lcom/android/server/BatteryService;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2426
    return-void
.end method

.method private shutdownIfOverTempLocked()V
    .registers 4

    .line 608
    sget-boolean v0, Lcom/android/server/BatteryService;->MOTO_FACTORY_SUPPORT:Z

    if-nez v0, :cond_38

    iget-object v0, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v0, v0, Landroid/hardware/health/HealthInfo;->batteryTemperatureTenthsCelsius:I

    iget v1, p0, Lcom/android/server/BatteryService;->mShutdownBatteryTemperature:I

    if-le v0, v1, :cond_38

    .line 609
    const-string v0, "BatteryTempWarn"

    const-string/jumbo v1, "shutdownIfOverOrLowerTempLocked"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 611
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.android.internal.intent.action.REQUEST_SHUTDOWN"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 612
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "android.intent.extra.KEY_CONFIRM"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 613
    const-string v1, "android.intent.extra.REASON"

    const-string/jumbo v2, "thermal,battery"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 615
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 616
    iget-object v1, p0, Lcom/android/server/BatteryService;->mHandler:Landroid/os/Handler;

    new-instance v2, Lcom/android/server/BatteryService$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, v0}, Lcom/android/server/BatteryService$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/BatteryService;Landroid/content/Intent;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 618
    .end local v0    # "intent":Landroid/content/Intent;
    :cond_38
    return-void
.end method

.method private startShutdownActivity(Landroid/content/Intent;)V
    .registers 10
    .param p1, "intent"    # Landroid/content/Intent;

    .line 621
    iget-object v0, p0, Lcom/android/server/BatteryService;->mActivityManagerInternal:Landroid/app/ActivityManagerInternal;

    invoke-virtual {v0}, Landroid/app/ActivityManagerInternal;->isSystemReady()Z

    move-result v0

    if-nez v0, :cond_9

    .line 622
    return-void

    .line 625
    :cond_9
    const-class v0, Landroid/content/pm/PackageManagerInternal;

    invoke-static {v0}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/PackageManagerInternal;

    .line 626
    .local v0, "pmi":Landroid/content/pm/PackageManagerInternal;
    if-nez v0, :cond_14

    .line 627
    return-void

    .line 631
    :cond_14
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v6

    iget-object v1, p0, Lcom/android/server/BatteryService;->mActivityManagerInternal:Landroid/app/ActivityManagerInternal;

    .line 632
    invoke-virtual {v1}, Landroid/app/ActivityManagerInternal;->getCurrentUserId()I

    move-result v7

    .line 631
    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    move-object v1, v0

    move-object v2, p1

    invoke-virtual/range {v1 .. v7}, Landroid/content/pm/PackageManagerInternal;->queryIntentActivities(Landroid/content/Intent;Ljava/lang/String;JII)Ljava/util/List;

    move-result-object v1

    .line 633
    .local v1, "resolveInfos":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    if-eqz v1, :cond_85

    .line 634
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_2a
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_85

    .line 635
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/ResolveInfo;

    .line 636
    .local v3, "ri":Landroid/content/pm/ResolveInfo;
    iget-object v4, v3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    nop

    if-eqz v4, :cond_82

    iget-object v4, v3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v4, v4, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-nez v4, :cond_42

    .line 637
    goto :goto_82

    .line 640
    :cond_42
    iget-object v4, p0, Lcom/android/server/BatteryService;->mContext:Landroid/content/Context;

    iget-object v5, v3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v5, v5, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v5, v5, Landroid/content/pm/ApplicationInfo;->uid:I

    const-string v6, "android.permission.SHUTDOWN"

    const/4 v7, 0x0

    invoke-virtual {v4, v6, v7, v5}, Landroid/content/Context;->checkPermission(Ljava/lang/String;II)I

    move-result v4

    if-eqz v4, :cond_78

    .line 642
    sget-object v4, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Shutdown activity "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    invoke-virtual {v7}, Landroid/content/pm/ActivityInfo;->getComponentName()Landroid/content/ComponentName;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v7, " does not have permission "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 644
    goto :goto_82

    .line 647
    :cond_78
    iget-object v4, v3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    invoke-virtual {v4}, Landroid/content/pm/ActivityInfo;->getComponentName()Landroid/content/ComponentName;

    move-result-object v4

    invoke-virtual {p1, v4}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 648
    goto :goto_85

    .line 634
    .end local v3    # "ri":Landroid/content/pm/ResolveInfo;
    :cond_82
    :goto_82
    add-int/lit8 v2, v2, 0x1

    goto :goto_2a

    .line 651
    .end local v2    # "i":I
    :cond_85
    :goto_85
    iget-object v2, p0, Lcom/android/server/BatteryService;->mContext:Landroid/content/Context;

    sget-object v3, Landroid/os/UserHandle;->CURRENT:Landroid/os/UserHandle;

    invoke-virtual {v2, p1, v3}, Landroid/content/Context;->startActivityAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 652
    return-void
.end method

.method private suspendBatteryInput()V
    .registers 3

    .line 1564
    sget-boolean v0, Landroid/os/Build;->IS_DEBUGGABLE:Z

    if-eqz v0, :cond_f

    .line 1568
    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v1}, Landroid/sysprop/PowerProperties;->battery_input_suspended(Ljava/lang/Boolean;)V

    .line 1569
    iput-boolean v0, p0, Lcom/android/server/BatteryService;->mBatteryInputSuspended:Z

    .line 1570
    return-void

    .line 1565
    :cond_f
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "battery suspend_input is only supported on debuggable builds"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static traceBegin(Ljava/lang/String;)V
    .registers 3
    .param p0, "name"    # Ljava/lang/String;

    .line 1649
    const-wide/32 v0, 0x80000

    invoke-static {v0, v1, p0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 1650
    return-void
.end method

.method private static traceEnd()V
    .registers 2

    .line 1653
    const-wide/32 v0, 0x80000

    invoke-static {v0, v1}, Landroid/os/Trace;->traceEnd(J)V

    .line 1654
    return-void
.end method

.method private turnOffTorch()V
    .registers 9

    .line 2061
    iget-object v0, p0, Lcom/android/server/BatteryService;->mContext:Landroid/content/Context;

    const-string v1, "camera"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/camera2/CameraManager;

    .line 2063
    .local v0, "cameraManager":Landroid/hardware/camera2/CameraManager;
    :try_start_a
    invoke-virtual {v0}, Landroid/hardware/camera2/CameraManager;->getCameraIdList()[Ljava/lang/String;

    move-result-object v1

    .line 2064
    .local v1, "cameraIds":[Ljava/lang/String;
    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_11
    if-ge v4, v2, :cond_34

    aget-object v5, v1, v4

    .line 2065
    .local v5, "id":Ljava/lang/String;
    invoke-virtual {v0, v5}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object v6

    sget-object v7, Landroid/hardware/camera2/CameraCharacteristics;->FLASH_INFO_AVAILABLE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v6, v7}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Boolean;

    .line 2066
    .local v6, "flashAvailable":Ljava/lang/Boolean;
    if-eqz v6, :cond_31

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    if-eqz v7, :cond_31

    .line 2067
    invoke-virtual {v0, v5, v3}, Landroid/hardware/camera2/CameraManager;->setTorchMode(Ljava/lang/String;Z)V

    .line 2068
    iput-boolean v3, p0, Lcom/android/server/BatteryService;->mTorchOn:Z
    :try_end_2e
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_2e} :catch_2f

    goto :goto_31

    .line 2071
    .end local v1    # "cameraIds":[Ljava/lang/String;
    .end local v5    # "id":Ljava/lang/String;
    .end local v6    # "flashAvailable":Ljava/lang/Boolean;
    :catch_2f
    move-exception v1

    goto :goto_36

    .line 2064
    .restart local v1    # "cameraIds":[Ljava/lang/String;
    :cond_31
    :goto_31
    add-int/lit8 v4, v4, 0x1

    goto :goto_11

    :cond_34
    nop

    .line 2073
    .end local v1    # "cameraIds":[Ljava/lang/String;
    goto :goto_4d

    .line 2071
    :goto_36
    nop

    .line 2072
    .local v1, "e":Ljava/lang/Exception;
    sget-object v2, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Torch off Exception: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2074
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_4d
    return-void
.end method

.method private unplugBattery(ZLjava/io/PrintWriter;)V
    .registers 5
    .param p1, "forceUpdate"    # Z
    .param p2, "pw"    # Ljava/io/PrintWriter;

    .line 1540
    iget-boolean v0, p0, Lcom/android/server/BatteryService;->mUpdatesStopped:Z

    if-nez v0, :cond_b

    .line 1541
    iget-object v0, p0, Lcom/android/server/BatteryService;->mLastHealthInfo:Landroid/hardware/health/HealthInfo;

    iget-object v1, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    invoke-static {v0, v1}, Lcom/android/server/health/Utils;->copyV1Battery(Landroid/hardware/health/HealthInfo;Landroid/hardware/health/HealthInfo;)V

    .line 1543
    :cond_b
    iget-object v0, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    const/4 v1, 0x0

    iput-boolean v1, v0, Landroid/hardware/health/HealthInfo;->chargerAcOnline:Z

    .line 1544
    iget-object v0, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iput-boolean v1, v0, Landroid/hardware/health/HealthInfo;->chargerUsbOnline:Z

    .line 1545
    iget-object v0, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iput-boolean v1, v0, Landroid/hardware/health/HealthInfo;->chargerWirelessOnline:Z

    .line 1546
    iget-object v0, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iput-boolean v1, v0, Landroid/hardware/health/HealthInfo;->chargerDockOnline:Z

    .line 1547
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/server/BatteryService;->mUpdatesStopped:Z

    .line 1548
    new-instance v0, Lcom/android/server/BatteryService$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/server/BatteryService$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/BatteryService;ZLjava/io/PrintWriter;)V

    invoke-static {v0}, Landroid/os/Binder;->withCleanCallingIdentity(Lcom/android/internal/util/FunctionalUtils$ThrowingRunnable;)V

    .line 1549
    return-void
.end method

.method private update(Landroid/hardware/health/HealthInfo;)V
    .registers 6
    .param p1, "info"    # Landroid/hardware/health/HealthInfo;

    .line 655
    const-string v0, "HealthInfoUpdate"

    invoke-static {v0}, Lcom/android/server/BatteryService;->traceBegin(Ljava/lang/String;)V

    .line 657
    const-string v0, "BatteryChargeCounter"

    iget v1, p1, Landroid/hardware/health/HealthInfo;->batteryChargeCounterUah:I

    const-wide/32 v2, 0x20000

    invoke-static {v2, v3, v0, v1}, Landroid/os/Trace;->traceCounter(JLjava/lang/String;I)V

    .line 659
    const-string v0, "BatteryCurrent"

    iget v1, p1, Landroid/hardware/health/HealthInfo;->batteryCurrentMicroamps:I

    invoke-static {v2, v3, v0, v1}, Landroid/os/Trace;->traceCounter(JLjava/lang/String;I)V

    .line 660
    const-string v0, "PlugType"

    invoke-static {p1}, Lcom/android/server/BatteryService;->plugType(Landroid/hardware/health/HealthInfo;)I

    move-result v1

    invoke-static {v2, v3, v0, v1}, Landroid/os/Trace;->traceCounter(JLjava/lang/String;I)V

    .line 661
    const-string v0, "BatteryStatus"

    iget v1, p1, Landroid/hardware/health/HealthInfo;->batteryStatus:I

    invoke-static {v2, v3, v0, v1}, Landroid/os/Trace;->traceCounter(JLjava/lang/String;I)V

    .line 663
    iget-object v0, p0, Lcom/android/server/BatteryService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 664
    :try_start_29
    iget-boolean v1, p0, Lcom/android/server/BatteryService;->mUpdatesStopped:Z

    if-nez v1, :cond_3b

    .line 665
    iput-object p1, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    .line 667
    const/4 v1, 0x0

    invoke-direct {p0, v1}, Lcom/android/server/BatteryService;->processValuesLocked(Z)V

    .line 668
    iget-object v1, p0, Lcom/android/server/BatteryService;->mLock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    goto :goto_40

    .line 672
    :catchall_39
    move-exception v1

    goto :goto_45

    .line 670
    :cond_3b
    iget-object v1, p0, Lcom/android/server/BatteryService;->mLastHealthInfo:Landroid/hardware/health/HealthInfo;

    invoke-static {v1, p1}, Lcom/android/server/health/Utils;->copyV1Battery(Landroid/hardware/health/HealthInfo;Landroid/hardware/health/HealthInfo;)V

    .line 672
    :goto_40
    monitor-exit v0
    :try_end_41
    .catchall {:try_start_29 .. :try_end_41} :catchall_39

    .line 673
    invoke-static {}, Lcom/android/server/BatteryService;->traceEnd()V

    .line 674
    return-void

    .line 672
    :goto_45
    :try_start_45
    monitor-exit v0
    :try_end_46
    .catchall {:try_start_45 .. :try_end_46} :catchall_39

    throw v1
.end method

.method private updateBatteryWarningLevelLocked()V
    .registers 6

    .line 506
    iget-object v0, p0, Lcom/android/server/BatteryService;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 507
    .local v0, "resolver":Landroid/content/ContentResolver;
    iget-object v1, p0, Lcom/android/server/BatteryService;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x10e00b4

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    .line 509
    .local v1, "defWarnLevel":I
    iget v2, p0, Lcom/android/server/BatteryService;->mLowBatteryWarningLevel:I

    iput v2, p0, Lcom/android/server/BatteryService;->mLastLowBatteryWarningLevel:I

    .line 510
    const-string/jumbo v2, "low_power_trigger_level"

    invoke-static {v0, v2, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/android/server/BatteryService;->mLowBatteryWarningLevel:I

    .line 512
    iget v2, p0, Lcom/android/server/BatteryService;->mLowBatteryWarningLevel:I

    if-nez v2, :cond_26

    .line 513
    iput v1, p0, Lcom/android/server/BatteryService;->mLowBatteryWarningLevel:I

    .line 515
    :cond_26
    iget v2, p0, Lcom/android/server/BatteryService;->mLowBatteryWarningLevel:I

    iget v3, p0, Lcom/android/server/BatteryService;->mCriticalBatteryLevel:I

    if-ge v2, v3, :cond_30

    .line 516
    iget v2, p0, Lcom/android/server/BatteryService;->mCriticalBatteryLevel:I

    iput v2, p0, Lcom/android/server/BatteryService;->mLowBatteryWarningLevel:I

    .line 518
    :cond_30
    iget v2, p0, Lcom/android/server/BatteryService;->mLowBatteryWarningLevel:I

    iget-object v3, p0, Lcom/android/server/BatteryService;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x10e00b3

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v3

    add-int/2addr v2, v3

    iput v2, p0, Lcom/android/server/BatteryService;->mLowBatteryCloseWarningLevel:I

    .line 520
    const/4 v2, 0x1

    invoke-direct {p0, v2}, Lcom/android/server/BatteryService;->processValuesLocked(Z)V

    .line 521
    return-void
.end method

.method private updateCountDownView(Ljava/lang/String;)V
    .registers 3
    .param p1, "message"    # Ljava/lang/String;

    .line 2755
    iget-object v0, p0, Lcom/android/server/BatteryService;->mDialogContentView:Landroid/widget/TextView;

    if-nez v0, :cond_5

    .line 2756
    return-void

    .line 2758
    :cond_5
    iget-object v0, p0, Lcom/android/server/BatteryService;->mDialogContentView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2759
    return-void
.end method

.method private updateHealthInfo()V
    .registers 4

    .line 1515
    :try_start_0
    iget-object v0, p0, Lcom/android/server/BatteryService;->mHealthServiceWrapper:Lcom/android/server/health/HealthServiceWrapper;

    invoke-virtual {v0}, Lcom/android/server/health/HealthServiceWrapper;->scheduleUpdate()V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_6

    .line 1518
    goto :goto_e

    .line 1516
    :catch_6
    move-exception v0

    .line 1517
    .local v0, "e":Landroid/os/RemoteException;
    sget-object v1, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    const-string v2, "Unable to update health service data."

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1519
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_e
    return-void
.end method


# virtual methods
.method public checkOverChargeProtectionValue(I)V
    .registers 3
    .param p1, "value"    # I

    .line 3049
    iget v0, p0, Lcom/android/server/BatteryService;->mLastOverChargeSetting:I

    if-eq v0, p1, :cond_d

    .line 3050
    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/server/BatteryService;->updateBatteryInfoProtection(Ljava/lang/String;)V

    .line 3051
    iput p1, p0, Lcom/android/server/BatteryService;->mLastOverChargeSetting:I

    .line 3053
    :cond_d
    return-void
.end method

.method public getEmmcModelName()Ljava/lang/String;
    .registers 7

    .line 3173
    const-string v0, "/sys/block/mmcblk0/device/name"

    .line 3175
    .local v0, "namePath":Ljava/lang/String;
    const-string/jumbo v1, "null"

    .line 3178
    .local v1, "name":Ljava/lang/String;
    :try_start_5
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/FileReader;

    invoke-direct {v3, v0}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    const/16 v4, 0x100

    invoke-direct {v2, v3, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    .line 3179
    .local v2, "reader":Ljava/io/BufferedReader;
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    .line 3180
    .local v3, "info":Ljava/lang/String;
    if-eqz v3, :cond_25

    const-string v4, ""

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_25

    .line 3181
    move-object v1, v3

    goto :goto_25

    .line 3186
    .end local v2    # "reader":Ljava/io/BufferedReader;
    .end local v3    # "info":Ljava/lang/String;
    :catch_21
    move-exception v2

    goto :goto_29

    .line 3184
    :catch_23
    move-exception v2

    goto :goto_33

    .line 3183
    .restart local v2    # "reader":Ljava/io/BufferedReader;
    .restart local v3    # "info":Ljava/lang/String;
    :cond_25
    :goto_25
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_28
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_28} :catch_23
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_28} :catch_21

    .line 3188
    .end local v2    # "reader":Ljava/io/BufferedReader;
    .end local v3    # "info":Ljava/lang/String;
    :goto_28
    goto :goto_55

    .line 3186
    :goto_29
    nop

    .line 3187
    .local v2, "e":Ljava/lang/Exception;
    sget-object v3, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    const-string/jumbo v4, "getEmmcModelName()>>exception:"

    invoke-static {v3, v4, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_55

    .line 3184
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_33
    nop

    .line 3185
    .local v2, "ioe":Ljava/io/IOException;
    sget-object v3, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "read "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " failed,"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2}, Ljava/io/IOException;->fillInStackTrace()Ljava/lang/Throwable;

    move-result-object v5

    invoke-static {v3, v4, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .end local v2    # "ioe":Ljava/io/IOException;
    goto :goto_28

    .line 3190
    :goto_55
    sget-object v2, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "getEmmcModelName() name:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3191
    return-object v1
.end method

.method public getEmmcTemperature()I
    .registers 7

    .line 3195
    const-string v0, "/sys/Hcgc_node/Hcgc_Drive/current_temperature"

    .line 3196
    .local v0, "temperaturePath":Ljava/lang/String;
    const-string v1, "300"

    .line 3199
    .local v1, "temperature":Ljava/lang/String;
    :try_start_4
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/FileReader;

    invoke-direct {v3, v0}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    const/16 v4, 0x100

    invoke-direct {v2, v3, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    .line 3200
    .local v2, "reader":Ljava/io/BufferedReader;
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    .line 3201
    .local v3, "info":Ljava/lang/String;
    if-eqz v3, :cond_24

    const-string v4, ""

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_24

    .line 3202
    move-object v1, v3

    goto :goto_24

    .line 3207
    .end local v2    # "reader":Ljava/io/BufferedReader;
    .end local v3    # "info":Ljava/lang/String;
    :catch_20
    move-exception v2

    goto :goto_28

    .line 3205
    :catch_22
    move-exception v2

    goto :goto_32

    .line 3204
    .restart local v2    # "reader":Ljava/io/BufferedReader;
    .restart local v3    # "info":Ljava/lang/String;
    :cond_24
    :goto_24
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_27
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_27} :catch_22
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_27} :catch_20

    .line 3209
    .end local v2    # "reader":Ljava/io/BufferedReader;
    .end local v3    # "info":Ljava/lang/String;
    :goto_27
    goto :goto_54

    .line 3207
    :goto_28
    nop

    .line 3208
    .local v2, "e":Ljava/lang/Exception;
    sget-object v3, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    const-string/jumbo v4, "getEmmcTemperature()>>exception:"

    invoke-static {v3, v4, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_54

    .line 3205
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_32
    nop

    .line 3206
    .local v2, "ioe":Ljava/io/IOException;
    sget-object v3, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "read "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " failed,"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2}, Ljava/io/IOException;->fillInStackTrace()Ljava/lang/Throwable;

    move-result-object v5

    invoke-static {v3, v4, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .end local v2    # "ioe":Ljava/io/IOException;
    goto :goto_27

    .line 3211
    :goto_54
    sget-boolean v2, Lcom/android/server/BatteryService;->DEBUG:Z

    if-eqz v2, :cond_77

    .line 3212
    sget-object v2, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "getEmmcTem() temperature:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ",last:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3217
    :cond_77
    sget-object v2, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "getEmmcTemperature() temperature:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3218
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    return v2
.end method

.method public getTnServiceEx()Lcom/android/server/power/ITnBatteryServiceEx;
    .registers 2

    .line 336
    iget-object v0, p0, Lcom/android/server/BatteryService;->mTnBatteryServiceEx:Lcom/android/server/power/ITnBatteryServiceEx;

    return-object v0
.end method

.method public getWorkHandler()Landroid/os/Handler;
    .registers 2

    .line 692
    iget-object v0, p0, Lcom/android/server/BatteryService;->mHandler:Landroid/os/Handler;

    return-object v0
.end method

.method public isNetworkAvailable(Landroid/content/Context;)Z
    .registers 6
    .param p1, "context"    # Landroid/content/Context;

    .line 3285
    const-string v0, "connectivity"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 3286
    .local v0, "cm":Landroid/net/ConnectivityManager;
    const/4 v1, 0x0

    if-nez v0, :cond_c

    .line 3287
    return v1

    .line 3289
    :cond_c
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v2

    .line 3290
    .local v2, "ai":Landroid/net/NetworkInfo;
    if-eqz v2, :cond_19

    invoke-virtual {v2}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v3

    if-eqz v3, :cond_19

    const/4 v1, 0x1

    :cond_19
    return v1
.end method

.method public observeTurboPowerUevent()V
    .registers 3

    .line 3131
    new-instance v0, Lcom/android/server/BatteryService$26;

    invoke-direct {v0, p0}, Lcom/android/server/BatteryService$26;-><init>(Lcom/android/server/BatteryService;)V

    .line 3139
    .local v0, "turboPowerObserver":Landroid/os/UEventObserver;
    const-string v1, "DEVPATH=/devices/platform/charger/turbo_power_mode"

    invoke-virtual {v0, v1}, Landroid/os/UEventObserver;->startObserving(Ljava/lang/String;)V

    .line 3141
    const-string v1, "DEVPATH=/sys/devices/platform/charger/turbo_power_mode"

    invoke-virtual {v0, v1}, Landroid/os/UEventObserver;->startObserving(Ljava/lang/String;)V

    .line 3143
    return-void
.end method

.method public onBootPhase(I)V
    .registers 8
    .param p1, "phase"    # I

    .line 424
    const/16 v0, 0x226

    if-ne p1, v0, :cond_4f

    .line 426
    iget-object v0, p0, Lcom/android/server/BatteryService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 427
    :try_start_7
    new-instance v1, Lcom/android/server/BatteryService$2;

    iget-object v2, p0, Lcom/android/server/BatteryService;->mHandler:Landroid/os/Handler;

    invoke-direct {v1, p0, v2}, Lcom/android/server/BatteryService$2;-><init>(Lcom/android/server/BatteryService;Landroid/os/Handler;)V

    .line 442
    .local v1, "obs":Landroid/database/ContentObserver;
    iget-object v2, p0, Lcom/android/server/BatteryService;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    .line 443
    .local v2, "resolver":Landroid/content/ContentResolver;
    const-string/jumbo v3, "low_power_trigger_level"

    invoke-static {v3}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    const/4 v4, -0x1

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v5, v1, v4}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;I)V

    .line 448
    const-string v3, "battery_overcharge_start_protection"

    invoke-static {v3}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {v2, v3, v5, v1, v4}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;I)V

    .line 453
    invoke-direct {p0}, Lcom/android/server/BatteryService;->updateBatteryWarningLevelLocked()V

    .line 454
    .end local v1    # "obs":Landroid/database/ContentObserver;
    .end local v2    # "resolver":Landroid/content/ContentResolver;
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_7 .. :try_end_2d} :catchall_4c

    .line 457
    sget-boolean v0, Lcom/android/server/BatteryService;->SMART_LAB_SUPPORT:Z

    if-nez v0, :cond_35

    sget-boolean v0, Lcom/android/server/BatteryService;->DEBUG:Z

    if-eqz v0, :cond_4f

    .line 458
    :cond_35
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 459
    .local v0, "filter":Landroid/content/IntentFilter;
    const-string v1, "android.intent.action.SCREEN_ON"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 460
    const-string v1, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 461
    iget-object v1, p0, Lcom/android/server/BatteryService;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/android/server/BatteryService;->mReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    goto :goto_4f

    .line 454
    .end local v0    # "filter":Landroid/content/IntentFilter;
    :catchall_4c
    move-exception v1

    :try_start_4d
    monitor-exit v0
    :try_end_4e
    .catchall {:try_start_4d .. :try_end_4e} :catchall_4c

    throw v1

    .line 465
    :cond_4f
    :goto_4f
    return-void
.end method

.method onShellCommand(Lcom/android/server/BatteryService$Shell;Ljava/lang/String;)I
    .registers 23
    .param p1, "shell"    # Lcom/android/server/BatteryService$Shell;
    .param p2, "cmd"    # Ljava/lang/String;

    .line 1307
    move-object/from16 v1, p0

    move-object/from16 v2, p2

    if-nez v2, :cond_b

    .line 1308
    invoke-virtual/range {p1 .. p2}, Landroid/os/ShellCommand;->handleDefaultCommands(Ljava/lang/String;)I

    move-result v0

    return v0

    .line 1310
    :cond_b
    invoke-virtual/range {p1 .. p1}, Landroid/os/ShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v3

    .line 1311
    .local v3, "pw":Ljava/io/PrintWriter;
    invoke-virtual/range {p2 .. p2}, Ljava/lang/Object;->hashCode()I

    move-result v0

    const/4 v9, -0x1

    const/4 v11, 0x1

    sparse-switch v0, :sswitch_data_3d6

    :cond_18
    goto :goto_64

    :sswitch_19
    const-string/jumbo v0, "reset"

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    const/4 v0, 0x3

    goto :goto_65

    :sswitch_24
    const-string v0, "emmc"

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    const/4 v0, 0x5

    goto :goto_65

    :sswitch_2e
    const-string/jumbo v0, "set"

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    const/4 v0, 0x2

    goto :goto_65

    :sswitch_39
    const-string/jumbo v0, "get"

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    move v0, v11

    goto :goto_65

    :sswitch_44
    const-string v0, "csv"

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    const/4 v0, 0x4

    goto :goto_65

    :sswitch_4e
    const-string/jumbo v0, "suspend_input"

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    const/4 v0, 0x6

    goto :goto_65

    :sswitch_59
    const-string/jumbo v0, "unplug"

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    const/4 v0, 0x0

    goto :goto_65

    :goto_64
    move v0, v9

    :goto_65
    const-string/jumbo v12, "usb"

    const-string v13, "dock"

    const-string/jumbo v15, "temp"

    const-string/jumbo v4, "level"

    const/16 v16, 0x8

    const-string v5, "current_now"

    const/16 v17, 0x7

    const-string v6, "counter"

    const/16 v18, 0xb

    const-string/jumbo v7, "invalid"

    const-string v8, "No property specified"

    const/4 v14, 0x0

    const-string v10, "android.permission.DEVICE_POWER"

    packed-switch v0, :pswitch_data_3f4

    .line 1508
    invoke-virtual/range {p1 .. p2}, Landroid/os/ShellCommand;->handleDefaultCommands(Ljava/lang/String;)I

    move-result v0

    return v0

    .line 1503
    :pswitch_8a
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, v10, v14}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 1505
    invoke-direct/range {p0 .. p0}, Lcom/android/server/BatteryService;->suspendBatteryInput()V

    .line 1506
    goto/16 :goto_3d3

    .line 1490
    :pswitch_96
    invoke-virtual/range {p0 .. p1}, Lcom/android/server/BatteryService;->parseOptions(Lcom/android/server/BatteryService$Shell;)I

    move-result v0

    .line 1491
    .local v0, "opts":I
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4, v10, v14}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 1493
    invoke-virtual/range {p1 .. p1}, Landroid/os/ShellCommand;->getNextArg()Ljava/lang/String;

    move-result-object v4

    .line 1494
    .local v4, "key":Ljava/lang/String;
    if-nez v4, :cond_ab

    .line 1495
    invoke-virtual {v3, v8}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1496
    return v9

    .line 1499
    :cond_ab
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    invoke-direct {v1, v5}, Lcom/android/server/BatteryService;->checkEmmcTempCmd(I)V

    .line 1500
    .end local v0    # "opts":I
    .end local v4    # "key":Ljava/lang/String;
    goto/16 :goto_3d3

    .line 1469
    :pswitch_b4
    const/4 v4, 0x0

    .line 1470
    .local v4, "opts":I
    :cond_b5
    invoke-virtual/range {p1 .. p1}, Landroid/os/ShellCommand;->getNextOption()Ljava/lang/String;

    move-result-object v0

    move-object v5, v0

    .local v5, "opt":Ljava/lang/String;
    if-eqz v0, :cond_c8

    .line 1471
    const-string v0, "-c"

    invoke-virtual {v0, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b5

    .line 1472
    invoke-direct/range {p0 .. p0}, Lcom/android/server/BatteryService;->cleanHealthInfoHistory()V

    .line 1473
    nop

    .line 1477
    :cond_c8
    :try_start_c8
    new-instance v0, Ljava/io/File;

    const-string v6, "/data/system/battery-history/healthinfo.csv"

    invoke-direct {v0, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v0}, Lcom/android/server/BatteryService;->importCsv(Ljava/io/File;)Ljava/util/List;

    move-result-object v0

    .line 1478
    .local v0, "historyDataList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-eqz v0, :cond_f0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_f0

    .line 1479
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_dc
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v7

    if-ge v6, v7, :cond_f0

    .line 1480
    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v3, v7}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_eb
    .catch Ljava/lang/SecurityException; {:try_start_c8 .. :try_end_eb} :catch_ee
    .catch Ljava/lang/IllegalArgumentException; {:try_start_c8 .. :try_end_eb} :catch_ee

    .line 1479
    add-int/lit8 v6, v6, 0x1

    goto :goto_dc

    .line 1484
    .end local v0    # "historyDataList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v6    # "i":I
    :catch_ee
    move-exception v0

    goto :goto_f1

    .line 1486
    :cond_f0
    goto :goto_f5

    .line 1484
    :goto_f1
    nop

    .line 1485
    .local v0, "e":Ljava/lang/RuntimeException;
    invoke-virtual {v0}, Ljava/lang/RuntimeException;->printStackTrace()V

    .line 1487
    .end local v0    # "e":Ljava/lang/RuntimeException;
    .end local v4    # "opts":I
    .end local v5    # "opt":Ljava/lang/String;
    :goto_f5
    goto/16 :goto_3d3

    .line 1461
    :pswitch_f7
    invoke-virtual/range {p0 .. p1}, Lcom/android/server/BatteryService;->parseOptions(Lcom/android/server/BatteryService$Shell;)I

    move-result v0

    .line 1462
    .local v0, "opts":I
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4, v10, v14}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 1464
    and-int/lit8 v4, v0, 0x1

    if-eqz v4, :cond_107

    goto :goto_108

    :cond_107
    const/4 v11, 0x0

    :goto_108
    invoke-direct {v1, v11, v3}, Lcom/android/server/BatteryService;->resetBattery(ZLjava/io/PrintWriter;)V

    .line 1465
    .end local v0    # "opts":I
    goto/16 :goto_3d3

    .line 1379
    :pswitch_10d
    invoke-virtual/range {p0 .. p1}, Lcom/android/server/BatteryService;->parseOptions(Lcom/android/server/BatteryService$Shell;)I

    move-result v19

    .line 1380
    .local v19, "opts":I
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, v10, v14}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 1382
    invoke-virtual/range {p1 .. p1}, Landroid/os/ShellCommand;->getNextArg()Ljava/lang/String;

    move-result-object v10

    .line 1383
    .local v10, "key":Ljava/lang/String;
    if-nez v10, :cond_122

    .line 1384
    invoke-virtual {v3, v8}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1385
    return v9

    .line 1388
    :cond_122
    invoke-virtual/range {p1 .. p1}, Landroid/os/ShellCommand;->getNextArg()Ljava/lang/String;

    move-result-object v8

    .line 1389
    .local v8, "value":Ljava/lang/String;
    if-nez v8, :cond_12e

    .line 1390
    const-string v0, "No value specified"

    invoke-virtual {v3, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1391
    return v9

    .line 1395
    :cond_12e
    :try_start_12e
    iget-boolean v0, v1, Lcom/android/server/BatteryService;->mUpdatesStopped:Z

    if-nez v0, :cond_13d

    .line 1396
    iget-object v0, v1, Lcom/android/server/BatteryService;->mLastHealthInfo:Landroid/hardware/health/HealthInfo;

    iget-object v14, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    invoke-static {v0, v14}, Lcom/android/server/health/Utils;->copyV1Battery(Landroid/hardware/health/HealthInfo;Landroid/hardware/health/HealthInfo;)V

    goto :goto_13d

    .line 1455
    :catch_13a
    move-exception v0

    goto/16 :goto_288

    .line 1398
    :cond_13d
    :goto_13d
    const/4 v0, 0x1

    .line 1399
    .local v0, "update":Z
    invoke-virtual {v10}, Ljava/lang/Object;->hashCode()I

    move-result v14

    sparse-switch v14, :sswitch_data_406

    :cond_145
    goto/16 :goto_1bb

    :sswitch_147
    invoke-virtual {v10, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_145

    move/from16 v4, v18

    goto/16 :goto_1bc

    :sswitch_151
    invoke-virtual {v10, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_145

    move/from16 v4, v17

    goto/16 :goto_1bc

    :sswitch_15b
    invoke-virtual {v10, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_145

    move/from16 v4, v16

    goto :goto_1bc

    :sswitch_164
    invoke-virtual {v10, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_145

    const/4 v4, 0x6

    goto :goto_1bc

    :sswitch_16c
    invoke-virtual {v10, v15}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_145

    const/16 v4, 0xa

    goto :goto_1bc

    :sswitch_175
    invoke-virtual {v10, v13}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_145

    const/4 v4, 0x4

    goto :goto_1bc

    :sswitch_17d
    invoke-virtual {v10, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_145

    const/4 v4, 0x2

    goto :goto_1bc

    :sswitch_185
    const-string v4, "ac"

    invoke-virtual {v10, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_145

    move v4, v11

    goto :goto_1bc

    :sswitch_18f
    const-string/jumbo v4, "present"

    invoke-virtual {v10, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_145

    const/4 v4, 0x0

    goto :goto_1bc

    :sswitch_19a
    const-string v4, "current_average"

    invoke-virtual {v10, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_145

    const/16 v4, 0x9

    goto :goto_1bc

    :sswitch_1a5
    const-string/jumbo v4, "status"

    invoke-virtual {v10, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_145

    const/4 v4, 0x5

    goto :goto_1bc

    :sswitch_1b0
    const-string/jumbo v4, "wireless"

    invoke-virtual {v10, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_145

    const/4 v4, 0x3

    goto :goto_1bc

    :goto_1bb
    move v4, v9

    :goto_1bc
    packed-switch v4, :pswitch_data_438

    .line 1441
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Unknown set option: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1442
    const/4 v0, 0x0

    move v4, v0

    goto/16 :goto_26a

    .line 1438
    :pswitch_1d7
    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    iput v4, v1, Lcom/android/server/BatteryService;->mInvalidCharger:I

    .line 1439
    goto/16 :goto_269

    .line 1430
    :pswitch_1df
    invoke-static {}, Lcom/android/internal/hidden_from_bootclasspath/android/os/Flags;->batteryServiceSupportCurrentAdbCommand()Z

    move-result v4

    if-eqz v4, :cond_1ed

    .line 1431
    iget-object v4, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    .line 1432
    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    iput v5, v4, Landroid/hardware/health/HealthInfo;->batteryCurrentAverageMicroamps:I

    .line 1435
    :cond_1ed
    :pswitch_1ed
    iget-object v4, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    iput v5, v4, Landroid/hardware/health/HealthInfo;->batteryTemperatureTenthsCelsius:I

    .line 1436
    goto/16 :goto_269

    .line 1425
    :pswitch_1f7
    invoke-static {}, Lcom/android/internal/hidden_from_bootclasspath/android/os/Flags;->batteryServiceSupportCurrentAdbCommand()Z

    move-result v4

    if-eqz v4, :cond_269

    .line 1426
    iget-object v4, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    iput v5, v4, Landroid/hardware/health/HealthInfo;->batteryCurrentMicroamps:I

    goto/16 :goto_269

    .line 1422
    :pswitch_207
    iget-object v4, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    iput v5, v4, Landroid/hardware/health/HealthInfo;->batteryChargeCounterUah:I

    .line 1423
    goto/16 :goto_269

    .line 1419
    :pswitch_211
    iget-object v4, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    iput v5, v4, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    .line 1420
    goto :goto_269

    .line 1416
    :pswitch_21a
    iget-object v4, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    iput v5, v4, Landroid/hardware/health/HealthInfo;->batteryStatus:I

    .line 1417
    goto :goto_269

    .line 1413
    :pswitch_223
    iget-object v4, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    if-eqz v5, :cond_22d

    move v5, v11

    goto :goto_22e

    :cond_22d
    const/4 v5, 0x0

    :goto_22e
    iput-boolean v5, v4, Landroid/hardware/health/HealthInfo;->chargerDockOnline:Z

    .line 1414
    goto :goto_269

    .line 1410
    :pswitch_231
    iget-object v4, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    if-eqz v5, :cond_23b

    move v5, v11

    goto :goto_23c

    :cond_23b
    const/4 v5, 0x0

    :goto_23c
    iput-boolean v5, v4, Landroid/hardware/health/HealthInfo;->chargerWirelessOnline:Z

    .line 1411
    goto :goto_269

    .line 1407
    :pswitch_23f
    iget-object v4, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    if-eqz v5, :cond_249

    move v5, v11

    goto :goto_24a

    :cond_249
    const/4 v5, 0x0

    :goto_24a
    iput-boolean v5, v4, Landroid/hardware/health/HealthInfo;->chargerUsbOnline:Z

    .line 1408
    goto :goto_269

    .line 1404
    :pswitch_24d
    iget-object v4, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    if-eqz v5, :cond_257

    move v5, v11

    goto :goto_258

    :cond_257
    const/4 v5, 0x0

    :goto_258
    iput-boolean v5, v4, Landroid/hardware/health/HealthInfo;->chargerAcOnline:Z

    .line 1405
    goto :goto_269

    .line 1401
    :pswitch_25b
    iget-object v4, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    if-eqz v5, :cond_265

    move v5, v11

    goto :goto_266

    :cond_265
    const/4 v5, 0x0

    :goto_266
    iput-boolean v5, v4, Landroid/hardware/health/HealthInfo;->batteryPresent:Z

    .line 1402
    nop

    .line 1445
    :cond_269
    :goto_269
    move v4, v0

    .end local v0    # "update":Z
    .local v4, "update":Z
    :goto_26a
    if-eqz v4, :cond_285

    .line 1446
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v5
    :try_end_270
    .catch Ljava/lang/NumberFormatException; {:try_start_12e .. :try_end_270} :catch_13a

    .line 1448
    .local v5, "ident":J
    :try_start_270
    iput-boolean v11, v1, Lcom/android/server/BatteryService;->mUpdatesStopped:Z

    .line 1449
    and-int/lit8 v0, v19, 0x1

    if-eqz v0, :cond_277

    goto :goto_278

    :cond_277
    const/4 v11, 0x0

    :goto_278
    invoke-direct {v1, v11, v3}, Lcom/android/server/BatteryService;->processValuesLocked(ZLjava/io/PrintWriter;)V
    :try_end_27b
    .catchall {:try_start_270 .. :try_end_27b} :catchall_27f

    .line 1452
    :try_start_27b
    invoke-static {v5, v6}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1453
    goto :goto_285

    .line 1452
    :catchall_27f
    move-exception v0

    invoke-static {v5, v6}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1453
    nop

    .end local v3    # "pw":Ljava/io/PrintWriter;
    .end local v8    # "value":Ljava/lang/String;
    .end local v10    # "key":Ljava/lang/String;
    .end local v19    # "opts":I
    .end local p0    # "this":Lcom/android/server/BatteryService;
    .end local p1    # "shell":Lcom/android/server/BatteryService$Shell;
    .end local p2    # "cmd":Ljava/lang/String;
    throw v0
    :try_end_285
    .catch Ljava/lang/NumberFormatException; {:try_start_27b .. :try_end_285} :catch_13a

    .line 1458
    .end local v4    # "update":Z
    .end local v5    # "ident":J
    .restart local v3    # "pw":Ljava/io/PrintWriter;
    .restart local v8    # "value":Ljava/lang/String;
    .restart local v10    # "key":Ljava/lang/String;
    .restart local v19    # "opts":I
    .restart local p0    # "this":Lcom/android/server/BatteryService;
    .restart local p1    # "shell":Lcom/android/server/BatteryService$Shell;
    .restart local p2    # "cmd":Ljava/lang/String;
    :cond_285
    :goto_285
    nop

    .line 1459
    .end local v8    # "value":Ljava/lang/String;
    .end local v10    # "key":Ljava/lang/String;
    .end local v19    # "opts":I
    goto/16 :goto_3d3

    .line 1455
    .restart local v8    # "value":Ljava/lang/String;
    .restart local v10    # "key":Ljava/lang/String;
    .restart local v19    # "opts":I
    :goto_288
    nop

    .line 1456
    .local v0, "ex":Ljava/lang/NumberFormatException;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Bad value: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1457
    return v9

    .line 1319
    .end local v0    # "ex":Ljava/lang/NumberFormatException;
    .end local v8    # "value":Ljava/lang/String;
    .end local v10    # "key":Ljava/lang/String;
    .end local v19    # "opts":I
    :pswitch_29e
    invoke-virtual/range {p0 .. p1}, Lcom/android/server/BatteryService;->parseOptions(Lcom/android/server/BatteryService$Shell;)I

    move-result v0

    .line 1320
    .local v0, "opts":I
    invoke-virtual/range {p1 .. p1}, Landroid/os/ShellCommand;->getNextArg()Ljava/lang/String;

    move-result-object v10

    .line 1321
    .restart local v10    # "key":Ljava/lang/String;
    if-nez v10, :cond_2ac

    .line 1322
    invoke-virtual {v3, v8}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1323
    return v9

    .line 1326
    :cond_2ac
    invoke-virtual {v10}, Ljava/lang/Object;->hashCode()I

    move-result v8

    sparse-switch v8, :sswitch_data_454

    :cond_2b3
    goto/16 :goto_329

    :sswitch_2b5
    invoke-virtual {v10, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2b3

    move/from16 v4, v18

    goto/16 :goto_32a

    :sswitch_2bf
    invoke-virtual {v10, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2b3

    move/from16 v4, v17

    goto/16 :goto_32a

    :sswitch_2c9
    invoke-virtual {v10, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2b3

    move/from16 v4, v16

    goto :goto_32a

    :sswitch_2d2
    invoke-virtual {v10, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2b3

    const/4 v4, 0x6

    goto :goto_32a

    :sswitch_2da
    invoke-virtual {v10, v15}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2b3

    const/16 v4, 0xa

    goto :goto_32a

    :sswitch_2e3
    invoke-virtual {v10, v13}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2b3

    const/4 v4, 0x4

    goto :goto_32a

    :sswitch_2eb
    invoke-virtual {v10, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2b3

    const/4 v4, 0x2

    goto :goto_32a

    :sswitch_2f3
    const-string v4, "ac"

    invoke-virtual {v10, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2b3

    move v4, v11

    goto :goto_32a

    :sswitch_2fd
    const-string/jumbo v4, "present"

    invoke-virtual {v10, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2b3

    const/4 v4, 0x0

    goto :goto_32a

    :sswitch_308
    const-string v4, "current_average"

    invoke-virtual {v10, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2b3

    const/16 v4, 0x9

    goto :goto_32a

    :sswitch_313
    const-string/jumbo v4, "status"

    invoke-virtual {v10, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2b3

    const/4 v4, 0x5

    goto :goto_32a

    :sswitch_31e
    const-string/jumbo v4, "wireless"

    invoke-virtual {v10, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2b3

    const/4 v4, 0x3

    goto :goto_32a

    :goto_329
    move v4, v9

    :goto_32a
    packed-switch v4, :pswitch_data_486

    .line 1374
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Unknown get option: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto/16 :goto_3bd

    .line 1371
    :pswitch_343
    iget v4, v1, Lcom/android/server/BatteryService;->mInvalidCharger:I

    invoke-virtual {v3, v4}, Ljava/io/PrintWriter;->println(I)V

    .line 1372
    goto/16 :goto_3bd

    .line 1368
    :pswitch_34a
    iget-object v4, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v4, v4, Landroid/hardware/health/HealthInfo;->batteryTemperatureTenthsCelsius:I

    invoke-virtual {v3, v4}, Ljava/io/PrintWriter;->println(I)V

    .line 1369
    goto/16 :goto_3bd

    .line 1360
    :pswitch_353
    invoke-static {}, Lcom/android/internal/hidden_from_bootclasspath/android/os/Flags;->batteryServiceSupportCurrentAdbCommand()Z

    move-result v4

    if-eqz v4, :cond_3bd

    .line 1361
    and-int/lit8 v4, v0, 0x1

    if-eqz v4, :cond_360

    .line 1362
    invoke-direct/range {p0 .. p0}, Lcom/android/server/BatteryService;->updateHealthInfo()V

    .line 1364
    :cond_360
    iget-object v4, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v4, v4, Landroid/hardware/health/HealthInfo;->batteryCurrentAverageMicroamps:I

    invoke-virtual {v3, v4}, Ljava/io/PrintWriter;->println(I)V

    goto :goto_3bd

    .line 1352
    :pswitch_368
    invoke-static {}, Lcom/android/internal/hidden_from_bootclasspath/android/os/Flags;->batteryServiceSupportCurrentAdbCommand()Z

    move-result v4

    if-eqz v4, :cond_3bd

    .line 1353
    and-int/lit8 v4, v0, 0x1

    if-eqz v4, :cond_375

    .line 1354
    invoke-direct/range {p0 .. p0}, Lcom/android/server/BatteryService;->updateHealthInfo()V

    .line 1356
    :cond_375
    iget-object v4, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v4, v4, Landroid/hardware/health/HealthInfo;->batteryCurrentMicroamps:I

    invoke-virtual {v3, v4}, Ljava/io/PrintWriter;->println(I)V

    goto :goto_3bd

    .line 1349
    :pswitch_37d
    iget-object v4, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v4, v4, Landroid/hardware/health/HealthInfo;->batteryChargeCounterUah:I

    invoke-virtual {v3, v4}, Ljava/io/PrintWriter;->println(I)V

    .line 1350
    goto :goto_3bd

    .line 1346
    :pswitch_385
    iget-object v4, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v4, v4, Landroid/hardware/health/HealthInfo;->batteryLevel:I

    invoke-virtual {v3, v4}, Ljava/io/PrintWriter;->println(I)V

    .line 1347
    goto :goto_3bd

    .line 1343
    :pswitch_38d
    iget-object v4, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v4, v4, Landroid/hardware/health/HealthInfo;->batteryStatus:I

    invoke-virtual {v3, v4}, Ljava/io/PrintWriter;->println(I)V

    .line 1344
    goto :goto_3bd

    .line 1340
    :pswitch_395
    iget-object v4, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget-boolean v4, v4, Landroid/hardware/health/HealthInfo;->chargerDockOnline:Z

    invoke-virtual {v3, v4}, Ljava/io/PrintWriter;->println(Z)V

    .line 1341
    goto :goto_3bd

    .line 1337
    :pswitch_39d
    iget-object v4, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget-boolean v4, v4, Landroid/hardware/health/HealthInfo;->chargerWirelessOnline:Z

    invoke-virtual {v3, v4}, Ljava/io/PrintWriter;->println(Z)V

    .line 1338
    goto :goto_3bd

    .line 1334
    :pswitch_3a5
    iget-object v4, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget-boolean v4, v4, Landroid/hardware/health/HealthInfo;->chargerUsbOnline:Z

    invoke-virtual {v3, v4}, Ljava/io/PrintWriter;->println(Z)V

    .line 1335
    goto :goto_3bd

    .line 1331
    :pswitch_3ad
    iget-object v4, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget-boolean v4, v4, Landroid/hardware/health/HealthInfo;->chargerAcOnline:Z

    invoke-virtual {v3, v4}, Ljava/io/PrintWriter;->println(Z)V

    .line 1332
    goto :goto_3bd

    .line 1328
    :pswitch_3b5
    iget-object v4, v1, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget-boolean v4, v4, Landroid/hardware/health/HealthInfo;->batteryPresent:Z

    invoke-virtual {v3, v4}, Ljava/io/PrintWriter;->println(Z)V

    .line 1329
    nop

    .line 1377
    .end local v0    # "opts":I
    .end local v10    # "key":Ljava/lang/String;
    :cond_3bd
    :goto_3bd
    goto :goto_3d3

    .line 1313
    :pswitch_3be
    invoke-virtual/range {p0 .. p1}, Lcom/android/server/BatteryService;->parseOptions(Lcom/android/server/BatteryService$Shell;)I

    move-result v0

    .line 1314
    .restart local v0    # "opts":I
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4, v10, v14}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 1316
    and-int/lit8 v4, v0, 0x1

    if-eqz v4, :cond_3ce

    goto :goto_3cf

    :cond_3ce
    const/4 v11, 0x0

    :goto_3cf
    invoke-direct {v1, v11, v3}, Lcom/android/server/BatteryService;->unplugBattery(ZLjava/io/PrintWriter;)V

    .line 1317
    .end local v0    # "opts":I
    nop

    .line 1510
    :goto_3d3
    const/4 v4, 0x0

    return v4

    nop

    :sswitch_data_3d6
    .sparse-switch
        -0x32165859 -> :sswitch_59
        -0x204dc1f9 -> :sswitch_4e
        0x18206 -> :sswitch_44
        0x18f56 -> :sswitch_39
        0x1bc62 -> :sswitch_2e
        0x2f903e -> :sswitch_24
        0x6761d4f -> :sswitch_19
    .end sparse-switch

    :pswitch_data_3f4
    .packed-switch 0x0
        :pswitch_3be
        :pswitch_29e
        :pswitch_10d
        :pswitch_f7
        :pswitch_b4
        :pswitch_96
        :pswitch_8a
    .end packed-switch

    :sswitch_data_406
    .sparse-switch
        -0x3b9b7862 -> :sswitch_1b0
        -0x3532300e -> :sswitch_1a5
        -0x169c46a9 -> :sswitch_19a
        -0x12f88745 -> :sswitch_18f
        0xc22 -> :sswitch_185
        0x1c584 -> :sswitch_17d
        0x2f2233 -> :sswitch_175
        0x3643d4 -> :sswitch_16c
        0x6219b84 -> :sswitch_164
        0x23db3310 -> :sswitch_15b
        0x391755fc -> :sswitch_151
        0x74cff1f7 -> :sswitch_147
    .end sparse-switch

    :pswitch_data_438
    .packed-switch 0x0
        :pswitch_25b
        :pswitch_24d
        :pswitch_23f
        :pswitch_231
        :pswitch_223
        :pswitch_21a
        :pswitch_211
        :pswitch_207
        :pswitch_1f7
        :pswitch_1df
        :pswitch_1ed
        :pswitch_1d7
    .end packed-switch

    :sswitch_data_454
    .sparse-switch
        -0x3b9b7862 -> :sswitch_31e
        -0x3532300e -> :sswitch_313
        -0x169c46a9 -> :sswitch_308
        -0x12f88745 -> :sswitch_2fd
        0xc22 -> :sswitch_2f3
        0x1c584 -> :sswitch_2eb
        0x2f2233 -> :sswitch_2e3
        0x3643d4 -> :sswitch_2da
        0x6219b84 -> :sswitch_2d2
        0x23db3310 -> :sswitch_2c9
        0x391755fc -> :sswitch_2bf
        0x74cff1f7 -> :sswitch_2b5
    .end sparse-switch

    :pswitch_data_486
    .packed-switch 0x0
        :pswitch_3b5
        :pswitch_3ad
        :pswitch_3a5
        :pswitch_39d
        :pswitch_395
        :pswitch_38d
        :pswitch_385
        :pswitch_37d
        :pswitch_368
        :pswitch_353
        :pswitch_34a
        :pswitch_343
    .end packed-switch
.end method

.method public onStart()V
    .registers 4

    .line 408
    invoke-direct {p0}, Lcom/android/server/BatteryService;->registerHealthCallback()V

    .line 415
    new-instance v0, Lcom/android/server/BatteryService$BinderService;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/BatteryService$BinderService;-><init>(Lcom/android/server/BatteryService;Lcom/android/server/BatteryService$BinderService-IA;)V

    iput-object v0, p0, Lcom/android/server/BatteryService;->mBinderService:Lcom/android/server/BatteryService$BinderService;

    .line 416
    const-string v0, "battery"

    iget-object v2, p0, Lcom/android/server/BatteryService;->mBinderService:Lcom/android/server/BatteryService$BinderService;

    invoke-virtual {p0, v0, v2}, Lcom/android/server/SystemService;->publishBinderService(Ljava/lang/String;Landroid/os/IBinder;)V

    .line 417
    new-instance v0, Lcom/android/server/BatteryService$BatteryPropertiesRegistrar;

    invoke-direct {v0, p0, v1}, Lcom/android/server/BatteryService$BatteryPropertiesRegistrar;-><init>(Lcom/android/server/BatteryService;Lcom/android/server/BatteryService$BatteryPropertiesRegistrar-IA;)V

    iput-object v0, p0, Lcom/android/server/BatteryService;->mBatteryPropertiesRegistrar:Lcom/android/server/BatteryService$BatteryPropertiesRegistrar;

    .line 418
    const-string v0, "batteryproperties"

    iget-object v2, p0, Lcom/android/server/BatteryService;->mBatteryPropertiesRegistrar:Lcom/android/server/BatteryService$BatteryPropertiesRegistrar;

    invoke-virtual {p0, v0, v2}, Lcom/android/server/SystemService;->publishBinderService(Ljava/lang/String;Landroid/os/IBinder;)V

    .line 419
    const-class v0, Landroid/os/BatteryManagerInternal;

    new-instance v2, Lcom/android/server/BatteryService$LocalService;

    invoke-direct {v2, p0, v1}, Lcom/android/server/BatteryService$LocalService;-><init>(Lcom/android/server/BatteryService;Lcom/android/server/BatteryService$LocalService-IA;)V

    invoke-virtual {p0, v0, v2}, Lcom/android/server/SystemService;->publishLocalService(Ljava/lang/Class;Ljava/lang/Object;)V

    .line 420
    return-void
.end method

.method parseOptions(Lcom/android/server/BatteryService$Shell;)I
    .registers 5
    .param p1, "shell"    # Lcom/android/server/BatteryService$Shell;

    .line 1297
    const/4 v0, 0x0

    .line 1298
    .local v0, "opts":I
    :cond_1
    :goto_1
    invoke-virtual {p1}, Landroid/os/ShellCommand;->getNextOption()Ljava/lang/String;

    move-result-object v1

    move-object v2, v1

    .local v2, "opt":Ljava/lang/String;
    if-eqz v1, :cond_13

    .line 1299
    const-string v1, "-f"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1300
    or-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 1303
    :cond_13
    return v0
.end method

.method public shouldManualWriteLotxTime()Z
    .registers 6

    .line 3295
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 3296
    .local v0, "real":J
    sget-boolean v2, Lcom/android/server/BatteryService;->DEBUG:Z

    if-eqz v2, :cond_27

    .line 3297
    sget-object v2, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "shouldManualWriteLotxTime: real:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3298
    sget-object v2, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    const-string/jumbo v3, "shouldManualWriteLotxTime: LOTX_CHECK_TIME:1209600000"

    invoke-static {v2, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3300
    :cond_27
    const-wide/32 v2, 0x48190800

    cmp-long v2, v0, v2

    if-lez v2, :cond_30

    const/4 v2, 0x1

    goto :goto_31

    :cond_30
    const/4 v2, 0x0

    :goto_31
    return v2
.end method

.method public updateBatteryInfo(Lcom/android/server/BatteryService$BATTERY_INFO_ITEM;Ljava/lang/String;Ljava/lang/String;)V
    .registers 8
    .param p1, "item"    # Lcom/android/server/BatteryService$BATTERY_INFO_ITEM;
    .param p2, "path"    # Ljava/lang/String;
    .param p3, "value"    # Ljava/lang/String;

    .line 3024
    :try_start_0
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/FileReader;

    invoke-direct {v1, p2}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    const/16 v2, 0x100

    invoke-direct {v0, v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    .line 3025
    .local v0, "reader":Ljava/io/BufferedReader;
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    .line 3026
    .local v1, "info":Ljava/lang/String;
    if-eqz v1, :cond_1e

    const-string v2, ""

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1e

    .line 3027
    move-object p3, v1

    goto :goto_1e

    .line 3030
    .end local v0    # "reader":Ljava/io/BufferedReader;
    .end local v1    # "info":Ljava/lang/String;
    :catch_1c
    move-exception v0

    goto :goto_22

    .line 3029
    .restart local v0    # "reader":Ljava/io/BufferedReader;
    .restart local v1    # "info":Ljava/lang/String;
    :cond_1e
    :goto_1e
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_21
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_21} :catch_1c

    .line 3032
    .end local v0    # "reader":Ljava/io/BufferedReader;
    .end local v1    # "info":Ljava/lang/String;
    goto :goto_43

    .line 3030
    :goto_22
    nop

    .line 3031
    .local v0, "ioe":Ljava/io/IOException;
    sget-object v1, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "read "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " failed, set 0 as default"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Ljava/io/IOException;->fillInStackTrace()Ljava/lang/Throwable;

    move-result-object v3

    invoke-static {v1, v2, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3033
    .end local v0    # "ioe":Ljava/io/IOException;
    :goto_43
    sget-object v0, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "updateBatteryInfo() path:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ",value:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3035
    sget-object v0, Lcom/android/server/BatteryService$BATTERY_INFO_ITEM;->BATTERY_INFO_CYCLE:Lcom/android/server/BatteryService$BATTERY_INFO_ITEM;

    if-ne p1, v0, :cond_6d

    .line 3036
    const-string/jumbo v0, "persist.sys.battery.cycle"

    invoke-static {v0, p3}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_87

    .line 3037
    :cond_6d
    sget-object v0, Lcom/android/server/BatteryService$BATTERY_INFO_ITEM;->BATTERY_INFO_HEALTH:Lcom/android/server/BatteryService$BATTERY_INFO_ITEM;

    if-ne p1, v0, :cond_78

    .line 3038
    const-string/jumbo v0, "persist.sys.battery.health"

    invoke-static {v0, p3}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_87

    .line 3039
    :cond_78
    sget-object v0, Lcom/android/server/BatteryService$BATTERY_INFO_ITEM;->BATTERY_INFO_PROTECION:Lcom/android/server/BatteryService$BATTERY_INFO_ITEM;

    if-ne p1, v0, :cond_7d

    goto :goto_87

    .line 3041
    :cond_7d
    sget-object v0, Lcom/android/server/BatteryService$BATTERY_INFO_ITEM;->BATTERY_INFO_TURBO:Lcom/android/server/BatteryService$BATTERY_INFO_ITEM;

    if-ne p1, v0, :cond_87

    .line 3042
    const-string/jumbo v0, "persist.sys.battery.turboPowerMode"

    invoke-static {v0, p3}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 3044
    :cond_87
    :goto_87
    return-void
.end method

.method public updateBatteryInfoCycle()V
    .registers 5

    .line 3118
    iget-object v0, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    const-string/jumbo v1, "persist.sys.battery.cycle"

    if-eqz v0, :cond_2e

    .line 3119
    sget-object v0, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "updateBatteryInfoCycle() cycleCount:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v3, v3, Landroid/hardware/health/HealthInfo;->batteryCycleCount:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3120
    iget-object v0, p0, Lcom/android/server/BatteryService;->mHealthInfo:Landroid/hardware/health/HealthInfo;

    iget v0, v0, Landroid/hardware/health/HealthInfo;->batteryCycleCount:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3b

    .line 3122
    :cond_2e
    sget-object v0, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    const-string/jumbo v2, "updateBatteryInfoCycle() mHealthInfo:null"

    invoke-static {v0, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3123
    const-string v0, "0"

    invoke-static {v1, v0}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 3125
    :goto_3b
    return-void
.end method

.method public updateBatteryInfoHealth()V
    .registers 7

    .line 3083
    const-string v0, "/sys/class/power_supply/mtk-gauge/bat_health"

    .line 3084
    .local v0, "healthPath":Ljava/lang/String;
    const-string v1, "100"

    .line 3087
    .local v1, "health":Ljava/lang/String;
    :try_start_4
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/FileReader;

    invoke-direct {v3, v0}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    const/16 v4, 0x100

    invoke-direct {v2, v3, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    .line 3088
    .local v2, "reader":Ljava/io/BufferedReader;
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    .line 3089
    .local v3, "info":Ljava/lang/String;
    if-eqz v3, :cond_22

    const-string v4, ""

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_22

    .line 3090
    move-object v1, v3

    goto :goto_22

    .line 3093
    .end local v2    # "reader":Ljava/io/BufferedReader;
    .end local v3    # "info":Ljava/lang/String;
    :catch_20
    move-exception v2

    goto :goto_26

    .line 3092
    .restart local v2    # "reader":Ljava/io/BufferedReader;
    .restart local v3    # "info":Ljava/lang/String;
    :cond_22
    :goto_22
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_25
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_25} :catch_20

    .line 3095
    .end local v2    # "reader":Ljava/io/BufferedReader;
    .end local v3    # "info":Ljava/lang/String;
    goto :goto_47

    .line 3093
    :goto_26
    nop

    .line 3094
    .local v2, "ioe":Ljava/io/IOException;
    sget-object v3, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "read "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " failed, set 100 as default"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2}, Ljava/io/IOException;->fillInStackTrace()Ljava/lang/Throwable;

    move-result-object v5

    invoke-static {v3, v4, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3096
    .end local v2    # "ioe":Ljava/io/IOException;
    :goto_47
    sget-object v2, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "updateBatteryInfoHealth() health:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3097
    const-string/jumbo v2, "persist.sys.battery.health"

    invoke-static {v2, v1}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 3098
    return-void
.end method

.method public updateBatteryInfoProtection(Ljava/lang/String;)V
    .registers 7
    .param p1, "value"    # Ljava/lang/String;

    .line 3056
    sget-object v0, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "updateBatteryInfoProtection :"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3058
    if-eqz p1, :cond_2a

    const-string v0, ""

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2a

    const-string/jumbo v0, "null"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2b

    :cond_2a
    goto :goto_56

    .line 3062
    :cond_2b
    const-string v0, "/sys/devices/platform/charger/battery_protection_mode"

    .line 3064
    .local v0, "path":Ljava/lang/String;
    :try_start_2d
    new-instance v1, Ljava/io/BufferedWriter;

    new-instance v2, Ljava/io/FileWriter;

    invoke-direct {v2, v0}, Ljava/io/FileWriter;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    .line 3065
    .local v1, "bufWriter":Ljava/io/BufferedWriter;
    invoke-virtual {v1, p1}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 3067
    invoke-virtual {v1}, Ljava/io/BufferedWriter;->close()V
    :try_end_3d
    .catch Ljava/io/IOException; {:try_start_2d .. :try_end_3d} :catch_3e

    .line 3070
    .end local v1    # "bufWriter":Ljava/io/BufferedWriter;
    goto :goto_55

    .line 3068
    :catch_3e
    move-exception v1

    .line 3069
    .local v1, "ioe":Ljava/io/IOException;
    sget-object v2, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " updateBatteryInfoProtection ioe"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3071
    .end local v1    # "ioe":Ljava/io/IOException;
    :goto_55
    return-void

    .line 3059
    .end local v0    # "path":Ljava/lang/String;
    :goto_56
    return-void
.end method

.method public updateTurboPowerMode()V
    .registers 7

    .line 3146
    const-string v0, "/sys/devices/platform/charger/turbo_power_mode"

    .line 3147
    .local v0, "turboPowerPath":Ljava/lang/String;
    const-string v1, "0"

    .line 3150
    .local v1, "turboPowerMode":Ljava/lang/String;
    :try_start_4
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/FileReader;

    invoke-direct {v3, v0}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    const/16 v4, 0x100

    invoke-direct {v2, v3, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    .line 3151
    .local v2, "reader":Ljava/io/BufferedReader;
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    .line 3152
    .local v3, "info":Ljava/lang/String;
    if-eqz v3, :cond_22

    const-string v4, ""

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_22

    .line 3153
    move-object v1, v3

    goto :goto_22

    .line 3156
    .end local v2    # "reader":Ljava/io/BufferedReader;
    .end local v3    # "info":Ljava/lang/String;
    :catch_20
    move-exception v2

    goto :goto_26

    .line 3155
    .restart local v2    # "reader":Ljava/io/BufferedReader;
    .restart local v3    # "info":Ljava/lang/String;
    :cond_22
    :goto_22
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_25
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_25} :catch_20

    .line 3158
    .end local v2    # "reader":Ljava/io/BufferedReader;
    .end local v3    # "info":Ljava/lang/String;
    goto :goto_47

    .line 3156
    :goto_26
    nop

    .line 3157
    .local v2, "ioe":Ljava/io/IOException;
    sget-object v3, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "read "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " failed,"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2}, Ljava/io/IOException;->fillInStackTrace()Ljava/lang/Throwable;

    move-result-object v5

    invoke-static {v3, v4, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3160
    .end local v2    # "ioe":Ljava/io/IOException;
    :goto_47
    iget v2, p0, Lcom/android/server/BatteryService;->mTurboPowerMode:I

    iput v2, p0, Lcom/android/server/BatteryService;->mLastTurboPowerMode:I

    .line 3161
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lcom/android/server/BatteryService;->mTurboPowerMode:I

    .line 3162
    sget-boolean v2, Lcom/android/server/BatteryService;->DEBUG:Z

    if-eqz v2, :cond_78

    .line 3163
    sget-object v2, Lcom/android/server/BatteryService;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "updateTurboPowerMode() mode:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/android/server/BatteryService;->mTurboPowerMode:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ",last:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/android/server/BatteryService;->mLastTurboPowerMode:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3165
    :cond_78
    iget v2, p0, Lcom/android/server/BatteryService;->mTurboPowerMode:I

    iget v3, p0, Lcom/android/server/BatteryService;->mLastTurboPowerMode:I

    if-eq v2, v3, :cond_84

    .line 3166
    const-string/jumbo v2, "persist.sys.battery.turboPowerMode"

    invoke-static {v2, v1}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 3168
    :cond_84
    return-void
.end method
