.class final Lcom/android/server/display/DisplayPowerController;
.super Ljava/lang/Object;
.source "DisplayPowerController.java"

# interfaces
.implements Lcom/android/server/display/AutomaticBrightnessController$Callbacks;
.implements Lcom/android/server/display/whitebalance/DisplayWhiteBalanceController$Callbacks;
.implements Lcom/android/server/display/DisplayPowerControllerInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;,
        Lcom/android/server/display/DisplayPowerController$Injector;,
        Lcom/android/server/display/DisplayPowerController$Clock;,
        Lcom/android/server/display/DisplayPowerController$DisplayControllerHandler;,
        Lcom/android/server/display/DisplayPowerController$SettingsObserver;,
        Lcom/android/server/display/DisplayPowerController$ScreenOnUnblocker;,
        Lcom/android/server/display/DisplayPowerController$ScreenOffUnblocker;
    }
.end annotation


# static fields
.field private static final BRIGHTNESS_CHANGE_STATSD_REPORT_INTERVAL_MS:I = 0x1f4

.field private static final BRIGHTNESS_RANGE_BOUNDARIES:[F

.field private static final BRIGHTNESS_RANGE_INDEX:[I

.field private static final COLOR_FADE_OFF_ANIMATION_DURATION_MILLIS:I = 0x64

.field private static final COLOR_FADE_ON_ANIMATION_DURATION_MILLIS:I = 0xfa

.field private static final DEBUG:Z

.field private static final MSG_BOOT_COMPLETED:I = 0xd

.field private static final MSG_BRIGHTNESS_RAMP_DONE:I = 0xa

.field private static final MSG_CONFIGURE_BRIGHTNESS:I = 0x4

.field private static final MSG_OFFLOADING_SCREEN_ON_UNBLOCKED:I = 0x12

.field private static final MSG_SCREEN_OFF_UNBLOCKED:I = 0x3

.field private static final MSG_SCREEN_ON_UNBLOCKED:I = 0x2

.field private static final MSG_SET_BRIGHTNESS_FROM_OFFLOAD:I = 0x11

.field private static final MSG_SET_DWBC_COLOR_OVERRIDE:I = 0xf

.field private static final MSG_SET_DWBC_LOGGING_ENABLED:I = 0x10

.field private static final MSG_SET_TEMPORARY_AUTO_BRIGHTNESS_ADJUSTMENT:I = 0x6

.field private static final MSG_SET_TEMPORARY_BRIGHTNESS:I = 0x5

.field private static final MSG_STATSD_HBM_BRIGHTNESS:I = 0xb

.field private static final MSG_STOP:I = 0x7

.field private static final MSG_SWITCH_AUTOBRIGHTNESS_MODE:I = 0xe

.field private static final MSG_SWITCH_USER:I = 0xc

.field private static final MSG_UPDATE_BRIGHTNESS:I = 0x8

.field private static final MSG_UPDATE_POWER_STATE:I = 0x1

.field private static final MSG_UPDATE_RBC:I = 0x9

.field private static final RAMP_STATE_SKIP_AUTOBRIGHT:I = 0x2

.field private static final RAMP_STATE_SKIP_INITIAL:I = 0x1

.field private static final RAMP_STATE_SKIP_NONE:I = 0x0

.field private static final REPORTED_TO_POLICY_SCREEN_OFF:I = 0x0

.field private static final REPORTED_TO_POLICY_SCREEN_ON:I = 0x2

.field private static final REPORTED_TO_POLICY_SCREEN_TURNING_OFF:I = 0x3

.field private static final REPORTED_TO_POLICY_SCREEN_TURNING_ON:I = 0x1

.field private static final REPORTED_TO_POLICY_UNREPORTED:I = -0x1

.field private static final RINGBUFFER_MAX:I = 0x64

.field private static final RINGBUFFER_RBC_MAX:I = 0x14

.field private static final SCREEN_ANIMATION_RATE_MINIMUM:F = 0.0f

.field private static final SCREEN_OFF_BLOCKED_TRACE_NAME:Ljava/lang/String; = "Screen off blocked"

.field private static final SCREEN_ON_BLOCKED_BY_DISPLAYOFFLOAD_TRACE_NAME:Ljava/lang/String; = "Screen on blocked by displayoffload"

.field private static final SCREEN_ON_BLOCKED_TRACE_NAME:Ljava/lang/String; = "Screen on blocked"

.field private static final TAG:Ljava/lang/String; = "DisplayPowerController2"

.field private static final USE_COLOR_FADE_ON_ANIMATION:Z = false


# instance fields
.field private final mAnimatorListener:Landroid/animation/Animator$AnimatorListener;

.field private mAppliedDimming:Z

.field private mAppliedThrottling:Z

.field private mAutomaticBrightnessController:Lcom/android/server/display/AutomaticBrightnessController;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private final mAutomaticBrightnessStrategy:Lcom/android/server/display/brightness/strategy/AutomaticBrightnessStrategy2;

.field private final mBatteryStats:Lcom/android/internal/app/IBatteryStats;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private final mBlanker:Lcom/android/server/display/DisplayBlanker;

.field private mBootCompleted:Z

.field private final mBrightnessBucketsInDozeConfig:Z

.field private final mBrightnessClamperController:Lcom/android/server/display/brightness/clamper/BrightnessClamperController;

.field private mBrightnessEventRingBuffer:Lcom/android/internal/util/RingBuffer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/internal/util/RingBuffer<",
            "Lcom/android/server/display/brightness/BrightnessEvent;",
            ">;"
        }
    .end annotation
.end field

.field private mBrightnessRampDecreaseMaxTimeIdleMillis:J

.field private mBrightnessRampDecreaseMaxTimeMillis:J

.field private mBrightnessRampIncreaseMaxTimeIdleMillis:J

.field private mBrightnessRampIncreaseMaxTimeMillis:J

.field private mBrightnessRampRateFastDecrease:F

.field private mBrightnessRampRateFastIncrease:F

.field private mBrightnessRampRateSlowDecrease:F

.field private mBrightnessRampRateSlowDecreaseIdle:F

.field private mBrightnessRampRateSlowIncrease:F

.field private mBrightnessRampRateSlowIncreaseIdle:F

.field private final mBrightnessRangeController:Lcom/android/server/display/BrightnessRangeController;

.field final mBrightnessReason:Lcom/android/server/display/brightness/BrightnessReason;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field private final mBrightnessReasonTemp:Lcom/android/server/display/brightness/BrightnessReason;

.field private final mBrightnessThrottler:Lcom/android/server/display/BrightnessThrottler;

.field private final mBrightnessTracker:Lcom/android/server/display/BrightnessTracker;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private final mCachedBrightnessInfo:Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mCachedBrightnessInfo"
        }
    .end annotation
.end field

.field private final mCdsi:Lcom/android/server/display/color/ColorDisplayService$ColorDisplayServiceInternal;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private final mCleanListener:Ljava/lang/Runnable;

.field private final mClock:Lcom/android/server/display/DisplayPowerController$Clock;

.field private final mColorFadeEnabled:Z

.field private final mColorFadeFadesConfig:Z

.field private mColorFadeOffAnimator:Landroid/animation/ObjectAnimator;

.field private mColorFadeOnAnimator:Landroid/animation/ObjectAnimator;

.field private final mContext:Landroid/content/Context;

.field private final mDisplayBlanksAfterDozeConfig:Z

.field private final mDisplayBrightnessController:Lcom/android/server/display/brightness/DisplayBrightnessController;

.field private mDisplayBrightnessFollowers:Landroid/util/SparseArray;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/android/server/display/DisplayPowerControllerInterface;",
            ">;"
        }
    .end annotation
.end field

.field private mDisplayDevice:Lcom/android/server/display/DisplayDevice;

.field private mDisplayDeviceConfig:Lcom/android/server/display/DisplayDeviceConfig;

.field private final mDisplayId:I

.field private mDisplayOffloadSession:Landroid/hardware/display/DisplayManagerInternal$DisplayOffloadSession;

.field private final mDisplayPowerProximityStateController:Lcom/android/server/display/DisplayPowerProximityStateController;

.field private mDisplayReadyLocked:Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation
.end field

.field private final mDisplayStateController:Lcom/android/server/display/state/DisplayStateController;

.field private mDisplayStatsId:I

.field private final mDisplayWhiteBalanceController:Lcom/android/server/display/whitebalance/DisplayWhiteBalanceController;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private final mDisplayWhiteBalanceSettings:Lcom/android/server/display/whitebalance/DisplayWhiteBalanceSettings;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private mDozeScaleFactor:F

.field private mDozing:Z

.field private final mFlags:Lcom/android/server/display/feature/DisplayManagerFlags;

.field private final mHandler:Lcom/android/server/display/DisplayPowerController$DisplayControllerHandler;

.field private mInitialAutoBrightness:F

.field private final mInjector:Lcom/android/server/display/DisplayPowerController$Injector;

.field private mIsDisplayInternal:Z

.field private mIsEnabled:Z

.field private mIsInTransition:Z

.field private mIsRbcActive:Z

.field private final mLastBrightnessEvent:Lcom/android/server/display/brightness/BrightnessEvent;

.field private mLastStatsBrightness:F

.field private mLeadDisplayId:I

.field private mLightSensor:Landroid/hardware/Sensor;

.field private final mLock:Ljava/lang/Object;

.field private final mLogicalDisplay:Lcom/android/server/display/LogicalDisplay;

.field private mNitsRange:[F

.field private final mOnBrightnessChangeRunnable:Ljava/lang/Runnable;

.field private mPendingRequestChangedLocked:Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation
.end field

.field private mPendingRequestLocked:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation
.end field

.field private mPendingScreenOff:Z

.field private mPendingScreenOffUnblocker:Lcom/android/server/display/DisplayPowerController$ScreenOffUnblocker;

.field private mPendingScreenOnUnblocker:Lcom/android/server/display/DisplayPowerController$ScreenOnUnblocker;

.field private mPendingScreenOnUnblockerByDisplayOffload:Ljava/lang/Runnable;

.field private mPendingUpdatePowerStateLocked:Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation
.end field

.field private mPowerRequest:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

.field private mPowerState:Lcom/android/server/display/DisplayPowerState;

.field private final mRampAnimatorListener:Lcom/android/server/display/RampAnimator$Listener;

.field private final mRbcEventRingBuffer:Lcom/android/internal/util/RingBuffer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/internal/util/RingBuffer<",
            "Lcom/android/server/display/brightness/BrightnessEvent;",
            ">;"
        }
    .end annotation
.end field

.field private mReportedScreenStateToPolicy:I

.field private final mScreenBrightnessDozeConfig:F

.field private mScreenBrightnessRampAnimator:Lcom/android/server/display/RampAnimator$DualRampAnimator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/display/RampAnimator$DualRampAnimator<",
            "Lcom/android/server/display/DisplayPowerState;",
            ">;"
        }
    .end annotation
.end field

.field private mScreenOffBlockStartRealTime:J

.field private mScreenOffBrightnessSensor:Landroid/hardware/Sensor;

.field private mScreenOffBrightnessSensorController:Lcom/android/server/display/ScreenOffBrightnessSensorController;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private mScreenOnBlockByDisplayOffloadStartRealTime:J

.field private mScreenOnBlockStartRealTime:J

.field private mScreenTurningOnWasBlockedByDisplayOffload:Z

.field private final mSensorManager:Landroid/hardware/SensorManager;

.field private final mSettingsObserver:Lcom/android/server/display/DisplayPowerController$SettingsObserver;

.field private mSkipRampState:I

.field private final mSkipScreenOnBrightnessRamp:Z

.field private mStopped:Z

.field private final mTag:Ljava/lang/String;

.field private final mTempBrightnessEvent:Lcom/android/server/display/brightness/BrightnessEvent;

.field private mThermalBrightnessThrottlingDataId:Ljava/lang/String;

.field private mUniqueDisplayId:Ljava/lang/String;

.field private mUseSoftwareAutoBrightnessConfig:Z

.field private final mWakelockController:Lcom/android/server/display/WakelockController;

.field private final mWindowManagerPolicy:Lcom/android/server/policy/WindowManagerPolicy;


# direct methods
.method public static synthetic $r8$lambda$2ejlCLgy-t1A7RAq1NMkVrRRoZU(Lcom/android/server/display/DisplayPowerController;Ljava/io/PrintWriter;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/display/DisplayPowerController;->lambda$dump$11(Ljava/io/PrintWriter;)V

    return-void
.end method

.method public static synthetic $r8$lambda$3lWZJ4BpIHcX_GeenBdRfMVq_oU(Lcom/android/server/display/DisplayPowerController;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/display/DisplayPowerController;->sendUpdatePowerState()V

    return-void
.end method

.method public static synthetic $r8$lambda$Dh0Elz9US8EJrOmSG6MrcbFcYmo(Lcom/android/server/display/DisplayPowerController;ZZLcom/android/server/display/DisplayDevice;Ljava/lang/String;Lcom/android/server/display/DisplayDeviceConfig;Ljava/lang/String;Landroid/os/IBinder;Lcom/android/server/display/DisplayDeviceInfo;Lcom/android/server/display/HighBrightnessModeMetadata;ZLjava/lang/String;)V
    .registers 12

    .line 0
    invoke-direct/range {p0 .. p11}, Lcom/android/server/display/DisplayPowerController;->lambda$onDisplayChanged$4(ZZLcom/android/server/display/DisplayDevice;Ljava/lang/String;Lcom/android/server/display/DisplayDeviceConfig;Ljava/lang/String;Landroid/os/IBinder;Lcom/android/server/display/DisplayDeviceInfo;Lcom/android/server/display/HighBrightnessModeMetadata;ZLjava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$FOj2pKYZVpspPie7Wcn44mkQIBQ(Lcom/android/server/display/DisplayPowerControllerInterface;)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/display/DisplayPowerController;->lambda$clearDisplayBrightnessFollowersLocked$10(Lcom/android/server/display/DisplayPowerControllerInterface;)V

    return-void
.end method

.method public static synthetic $r8$lambda$MH5U_sAynPCqYXALvBOeXYRJHeI(Lcom/android/server/display/DisplayPowerControllerInterface;)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/display/DisplayPowerController;->lambda$removeDisplayBrightnessFollower$9(Lcom/android/server/display/DisplayPowerControllerInterface;)V

    return-void
.end method

.method public static synthetic $r8$lambda$OQ-SqtEF8fAdOHuhvnkVlaK6Hq8(Lcom/android/server/display/DisplayPowerController;Landroid/hardware/display/DisplayManagerInternal$DisplayOffloadSession;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/display/DisplayPowerController;->lambda$blockScreenOnByDisplayOffload$8(Landroid/hardware/display/DisplayManagerInternal$DisplayOffloadSession;)V

    return-void
.end method

.method public static synthetic $r8$lambda$SuWf1yk5lu2qnPpoUMKnLNPfmmM(Lcom/android/server/display/DisplayPowerController;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/display/DisplayPowerController;->lambda$new$2()V

    return-void
.end method

.method public static synthetic $r8$lambda$VIjkYc9zZh9-mr_2GUfPtcqMuxA(Lcom/android/server/display/DisplayPowerController;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/display/DisplayPowerController;->lambda$createBrightnessThrottlerLocked$7()V

    return-void
.end method

.method public static synthetic $r8$lambda$VkeH_dpkq8ekwizFlDrhaPmB5N8(Lcom/android/server/display/DisplayPowerController;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/display/DisplayPowerController;->lambda$new$0()V

    return-void
.end method

.method public static synthetic $r8$lambda$ZFPhLbQvTzph4eOkWY2hWLOLrk8(Lcom/android/server/display/DisplayPowerController;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/display/DisplayPowerController;->lambda$new$1()V

    return-void
.end method

.method public static synthetic $r8$lambda$gOarXu2d8jDgQ1-guoA7hSPD1rA(Lcom/android/server/display/DisplayPowerController;FF)F
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/display/DisplayPowerController;->lambda$createHbmControllerLocked$6(FF)F

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$iVTSAZlXXYTnQ1GVDYvaOw8zfV4(Lcom/android/server/display/DisplayPowerController;F)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/display/DisplayPowerController;->lambda$initialize$5(F)V

    return-void
.end method

.method public static synthetic $r8$lambda$vLwWFHSf5kY-gP5kghAhFfHIoB0(Lcom/android/server/display/DisplayPowerController;II)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/display/DisplayPowerController;->lambda$overrideDozeScreenState$3(II)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmAutomaticBrightnessController(Lcom/android/server/display/DisplayPowerController;)Lcom/android/server/display/AutomaticBrightnessController;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessController:Lcom/android/server/display/AutomaticBrightnessController;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmAutomaticBrightnessStrategy(Lcom/android/server/display/DisplayPowerController;)Lcom/android/server/display/brightness/strategy/AutomaticBrightnessStrategy2;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessStrategy:Lcom/android/server/display/brightness/strategy/AutomaticBrightnessStrategy2;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmBrightnessTracker(Lcom/android/server/display/DisplayPowerController;)Lcom/android/server/display/BrightnessTracker;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/display/DisplayPowerController;->mBrightnessTracker:Lcom/android/server/display/BrightnessTracker;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmClock(Lcom/android/server/display/DisplayPowerController;)Lcom/android/server/display/DisplayPowerController$Clock;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/display/DisplayPowerController;->mClock:Lcom/android/server/display/DisplayPowerController$Clock;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmContext(Lcom/android/server/display/DisplayPowerController;)Landroid/content/Context;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/display/DisplayPowerController;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDisplayBrightnessController(Lcom/android/server/display/DisplayPowerController;)Lcom/android/server/display/brightness/DisplayBrightnessController;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayBrightnessController:Lcom/android/server/display/brightness/DisplayBrightnessController;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDisplayOffloadSession(Lcom/android/server/display/DisplayPowerController;)Landroid/hardware/display/DisplayManagerInternal$DisplayOffloadSession;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayOffloadSession:Landroid/hardware/display/DisplayManagerInternal$DisplayOffloadSession;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHandler(Lcom/android/server/display/DisplayPowerController;)Lcom/android/server/display/DisplayPowerController$DisplayControllerHandler;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/display/DisplayPowerController;->mHandler:Lcom/android/server/display/DisplayPowerController$DisplayControllerHandler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPendingScreenOffUnblocker(Lcom/android/server/display/DisplayPowerController;)Lcom/android/server/display/DisplayPowerController$ScreenOffUnblocker;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/display/DisplayPowerController;->mPendingScreenOffUnblocker:Lcom/android/server/display/DisplayPowerController$ScreenOffUnblocker;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPendingScreenOnUnblocker(Lcom/android/server/display/DisplayPowerController;)Lcom/android/server/display/DisplayPowerController$ScreenOnUnblocker;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/display/DisplayPowerController;->mPendingScreenOnUnblocker:Lcom/android/server/display/DisplayPowerController$ScreenOnUnblocker;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPowerState(Lcom/android/server/display/DisplayPowerController;)Lcom/android/server/display/DisplayPowerState;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/display/DisplayPowerController;->mPowerState:Lcom/android/server/display/DisplayPowerState;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmStopped(Lcom/android/server/display/DisplayPowerController;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/display/DisplayPowerController;->mStopped:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmTag(Lcom/android/server/display/DisplayPowerController;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/display/DisplayPowerController;->mTag:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmBootCompleted(Lcom/android/server/display/DisplayPowerController;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/display/DisplayPowerController;->mBootCompleted:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mapplyReduceBrightColorsSplineAdjustment(Lcom/android/server/display/DisplayPowerController;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/display/DisplayPowerController;->applyReduceBrightColorsSplineAdjustment()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcleanupHandlerThreadAfterStop(Lcom/android/server/display/DisplayPowerController;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/display/DisplayPowerController;->cleanupHandlerThreadAfterStop()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleBrightnessModeChange(Lcom/android/server/display/DisplayPowerController;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/display/DisplayPowerController;->handleBrightnessModeChange()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleOnSwitchUser(Lcom/android/server/display/DisplayPowerController;IIF)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/display/DisplayPowerController;->handleOnSwitchUser(IIF)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleRbcChanged(Lcom/android/server/display/DisplayPowerController;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/display/DisplayPowerController;->handleRbcChanged()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleSettingsChange(Lcom/android/server/display/DisplayPowerController;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/display/DisplayPowerController;->handleSettingsChange()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mlogHbmBrightnessStats(Lcom/android/server/display/DisplayPowerController;FI)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/display/DisplayPowerController;->logHbmBrightnessStats(FI)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mreportStats(Lcom/android/server/display/DisplayPowerController;F)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/display/DisplayPowerController;->reportStats(F)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msendUpdatePowerState(Lcom/android/server/display/DisplayPowerController;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/display/DisplayPowerController;->sendUpdatePowerState()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetAnimatorRampSpeeds(Lcom/android/server/display/DisplayPowerController;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/display/DisplayPowerController;->setAnimatorRampSpeeds(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetDwbcLoggingEnabled(Lcom/android/server/display/DisplayPowerController;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/display/DisplayPowerController;->setDwbcLoggingEnabled(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetDwbcOverride(Lcom/android/server/display/DisplayPowerController;F)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/display/DisplayPowerController;->setDwbcOverride(F)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetDwbcStrongMode(Lcom/android/server/display/DisplayPowerController;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/display/DisplayPowerController;->setDwbcStrongMode(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetUpAutoBrightness(Lcom/android/server/display/DisplayPowerController;Landroid/content/Context;Landroid/os/Handler;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/display/DisplayPowerController;->setUpAutoBrightness(Landroid/content/Context;Landroid/os/Handler;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$munblockScreenOff(Lcom/android/server/display/DisplayPowerController;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/display/DisplayPowerController;->unblockScreenOff()V

    return-void
.end method

.method static bridge synthetic -$$Nest$munblockScreenOn(Lcom/android/server/display/DisplayPowerController;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/display/DisplayPowerController;->unblockScreenOn()V

    return-void
.end method

.method static bridge synthetic -$$Nest$munblockScreenOnByDisplayOffload(Lcom/android/server/display/DisplayPowerController;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/display/DisplayPowerController;->unblockScreenOnByDisplayOffload()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdatePowerState(Lcom/android/server/display/DisplayPowerController;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/display/DisplayPowerController;->updatePowerState()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 134
    const-string v0, "DisplayPowerController2"

    invoke-static {v0}, Lcom/android/server/display/utils/DebugUtils;->isDebuggable(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lcom/android/server/display/DisplayPowerController;->DEBUG:Z

    .line 188
    const/16 v0, 0x26

    new-array v1, v0, [F

    fill-array-data v1, :array_1a

    sput-object v1, Lcom/android/server/display/DisplayPowerController;->BRIGHTNESS_RANGE_BOUNDARIES:[F

    .line 192
    new-array v0, v0, [I

    fill-array-data v0, :array_6a

    sput-object v0, Lcom/android/server/display/DisplayPowerController;->BRIGHTNESS_RANGE_INDEX:[I

    return-void

    nop

    :array_1a
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x40000000    # 2.0f
        0x40400000    # 3.0f
        0x40800000    # 4.0f
        0x40a00000    # 5.0f
        0x40c00000    # 6.0f
        0x40e00000    # 7.0f
        0x41000000    # 8.0f
        0x41100000    # 9.0f
        0x41200000    # 10.0f
        0x41a00000    # 20.0f
        0x41f00000    # 30.0f
        0x42200000    # 40.0f
        0x42480000    # 50.0f
        0x42700000    # 60.0f
        0x428c0000    # 70.0f
        0x42a00000    # 80.0f
        0x42b40000    # 90.0f
        0x42c80000    # 100.0f
        0x43480000    # 200.0f
        0x43960000    # 300.0f
        0x43c80000    # 400.0f
        0x43fa0000    # 500.0f
        0x44160000    # 600.0f
        0x442f0000    # 700.0f
        0x44480000    # 800.0f
        0x44610000    # 900.0f
        0x447a0000    # 1000.0f
        0x44960000    # 1200.0f
        0x44af0000    # 1400.0f
        0x44c80000    # 1600.0f
        0x44e10000    # 1800.0f
        0x44fa0000    # 2000.0f
        0x450ca000    # 2250.0f
        0x451c4000    # 2500.0f
        0x452be000    # 2750.0f
        0x453b8000    # 3000.0f
    .end array-data

    :array_6a
    .array-data 4
        0x0
        0x1
        0x2
        0x3
        0x4
        0x5
        0x6
        0x7
        0x8
        0x9
        0xa
        0xb
        0xc
        0xd
        0xe
        0xf
        0x10
        0x11
        0x12
        0x13
        0x14
        0x15
        0x16
        0x17
        0x18
        0x19
        0x1a
        0x1b
        0x1c
        0x1d
        0x1e
        0x1f
        0x20
        0x21
        0x22
        0x23
        0x24
        0x25
    .end array-data
.end method

.method constructor <init>(Landroid/content/Context;Lcom/android/server/display/DisplayPowerController$Injector;Landroid/hardware/display/DisplayManagerInternal$DisplayPowerCallbacks;Landroid/os/Handler;Landroid/hardware/SensorManager;Lcom/android/server/display/DisplayBlanker;Lcom/android/server/display/LogicalDisplay;Lcom/android/server/display/BrightnessTracker;Lcom/android/server/display/BrightnessSetting;Ljava/lang/Runnable;Lcom/android/server/display/HighBrightnessModeMetadata;ZLcom/android/server/display/feature/DisplayManagerFlags;)V
    .registers 36
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "injector"    # Lcom/android/server/display/DisplayPowerController$Injector;
    .param p3, "callbacks"    # Landroid/hardware/display/DisplayManagerInternal$DisplayPowerCallbacks;
    .param p4, "handler"    # Landroid/os/Handler;
    .param p5, "sensorManager"    # Landroid/hardware/SensorManager;
    .param p6, "blanker"    # Lcom/android/server/display/DisplayBlanker;
    .param p7, "logicalDisplay"    # Lcom/android/server/display/LogicalDisplay;
    .param p8, "brightnessTracker"    # Lcom/android/server/display/BrightnessTracker;
    .param p9, "brightnessSetting"    # Lcom/android/server/display/BrightnessSetting;
    .param p10, "onBrightnessChangeRunnable"    # Ljava/lang/Runnable;
    .param p11, "hbmMetadata"    # Lcom/android/server/display/HighBrightnessModeMetadata;
    .param p12, "bootCompleted"    # Z
    .param p13, "flags"    # Lcom/android/server/display/feature/DisplayManagerFlags;

    .line 505
    move-object/from16 v1, p0

    move-object/from16 v11, p1

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 235
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mLock:Ljava/lang/Object;

    .line 262
    const/4 v0, -0x1

    iput v0, v1, Lcom/android/server/display/DisplayPowerController;->mLeadDisplayId:I

    .line 283
    new-instance v2, Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;

    invoke-direct {v2}, Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;-><init>()V

    iput-object v2, v1, Lcom/android/server/display/DisplayPowerController;->mCachedBrightnessInfo:Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;

    .line 365
    iput v0, v1, Lcom/android/server/display/DisplayPowerController;->mReportedScreenStateToPolicy:I

    .line 382
    new-instance v0, Lcom/android/server/display/brightness/BrightnessReason;

    invoke-direct {v0}, Lcom/android/server/display/brightness/BrightnessReason;-><init>()V

    iput-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mBrightnessReason:Lcom/android/server/display/brightness/BrightnessReason;

    .line 384
    new-instance v0, Lcom/android/server/display/brightness/BrightnessReason;

    invoke-direct {v0}, Lcom/android/server/display/brightness/BrightnessReason;-><init>()V

    iput-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mBrightnessReasonTemp:Lcom/android/server/display/brightness/BrightnessReason;

    .line 396
    const/4 v0, 0x0

    iput v0, v1, Lcom/android/server/display/DisplayPowerController;->mLastStatsBrightness:F

    .line 429
    new-instance v0, Lcom/android/internal/util/RingBuffer;

    const-class v2, Lcom/android/server/display/brightness/BrightnessEvent;

    const/16 v3, 0x14

    invoke-direct {v0, v2, v3}, Lcom/android/internal/util/RingBuffer;-><init>(Ljava/lang/Class;I)V

    iput-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mRbcEventRingBuffer:Lcom/android/internal/util/RingBuffer;

    .line 448
    const/4 v12, 0x0

    iput v12, v1, Lcom/android/server/display/DisplayPowerController;->mSkipRampState:I

    .line 485
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mDisplayBrightnessFollowers:Landroid/util/SparseArray;

    .line 1223
    new-instance v0, Lcom/android/server/display/DisplayPowerController$2;

    invoke-direct {v0, v1}, Lcom/android/server/display/DisplayPowerController$2;-><init>(Lcom/android/server/display/DisplayPowerController;)V

    iput-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mAnimatorListener:Landroid/animation/Animator$AnimatorListener;

    .line 1242
    new-instance v0, Lcom/android/server/display/DisplayPowerController$3;

    invoke-direct {v0, v1}, Lcom/android/server/display/DisplayPowerController$3;-><init>(Lcom/android/server/display/DisplayPowerController;)V

    iput-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mRampAnimatorListener:Lcom/android/server/display/RampAnimator$Listener;

    .line 2456
    new-instance v0, Lcom/android/server/display/DisplayPowerController$$ExternalSyntheticLambda7;

    invoke-direct {v0, v1}, Lcom/android/server/display/DisplayPowerController$$ExternalSyntheticLambda7;-><init>(Lcom/android/server/display/DisplayPowerController;)V

    iput-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mCleanListener:Ljava/lang/Runnable;

    .line 506
    move-object/from16 v13, p13

    iput-object v13, v1, Lcom/android/server/display/DisplayPowerController;->mFlags:Lcom/android/server/display/feature/DisplayManagerFlags;

    .line 507
    if-eqz p2, :cond_5e

    move-object/from16 v0, p2

    goto :goto_63

    :cond_5e
    new-instance v0, Lcom/android/server/display/DisplayPowerController$Injector;

    invoke-direct {v0}, Lcom/android/server/display/DisplayPowerController$Injector;-><init>()V

    :goto_63
    iput-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mInjector:Lcom/android/server/display/DisplayPowerController$Injector;

    .line 508
    iget-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mInjector:Lcom/android/server/display/DisplayPowerController$Injector;

    invoke-virtual {v0}, Lcom/android/server/display/DisplayPowerController$Injector;->getClock()Lcom/android/server/display/DisplayPowerController$Clock;

    move-result-object v0

    iput-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mClock:Lcom/android/server/display/DisplayPowerController$Clock;

    .line 509
    move-object/from16 v14, p7

    iput-object v14, v1, Lcom/android/server/display/DisplayPowerController;->mLogicalDisplay:Lcom/android/server/display/LogicalDisplay;

    .line 510
    iget-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mLogicalDisplay:Lcom/android/server/display/LogicalDisplay;

    invoke-virtual {v0}, Lcom/android/server/display/LogicalDisplay;->getDisplayIdLocked()I

    move-result v0

    iput v0, v1, Lcom/android/server/display/DisplayPowerController;->mDisplayId:I

    .line 511
    move-object/from16 v15, p5

    iput-object v15, v1, Lcom/android/server/display/DisplayPowerController;->mSensorManager:Landroid/hardware/SensorManager;

    .line 512
    new-instance v0, Lcom/android/server/display/DisplayPowerController$DisplayControllerHandler;

    invoke-virtual/range {p4 .. p4}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/android/server/display/DisplayPowerController$DisplayControllerHandler;-><init>(Lcom/android/server/display/DisplayPowerController;Landroid/os/Looper;)V

    iput-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mHandler:Lcom/android/server/display/DisplayPowerController$DisplayControllerHandler;

    .line 513
    invoke-virtual/range {p7 .. p7}, Lcom/android/server/display/LogicalDisplay;->getPrimaryDisplayDeviceLocked()Lcom/android/server/display/DisplayDevice;

    move-result-object v0

    .line 514
    invoke-virtual {v0}, Lcom/android/server/display/DisplayDevice;->getDisplayDeviceConfig()Lcom/android/server/display/DisplayDeviceConfig;

    move-result-object v0

    iput-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mDisplayDeviceConfig:Lcom/android/server/display/DisplayDeviceConfig;

    .line 515
    invoke-virtual/range {p7 .. p7}, Lcom/android/server/display/LogicalDisplay;->isEnabledLocked()Z

    move-result v0

    iput-boolean v0, v1, Lcom/android/server/display/DisplayPowerController;->mIsEnabled:Z

    .line 516
    invoke-virtual/range {p7 .. p7}, Lcom/android/server/display/LogicalDisplay;->isInTransitionLocked()Z

    move-result v0

    iput-boolean v0, v1, Lcom/android/server/display/DisplayPowerController;->mIsInTransition:Z

    .line 517
    invoke-virtual/range {p7 .. p7}, Lcom/android/server/display/LogicalDisplay;->getPrimaryDisplayDeviceLocked()Lcom/android/server/display/DisplayDevice;

    move-result-object v0

    .line 518
    invoke-virtual {v0}, Lcom/android/server/display/DisplayDevice;->getDisplayDeviceInfoLocked()Lcom/android/server/display/DisplayDeviceInfo;

    move-result-object v0

    iget v0, v0, Lcom/android/server/display/DisplayDeviceInfo;->type:I

    const/4 v10, 0x1

    if-ne v0, v10, :cond_ad

    move v0, v10

    goto :goto_ae

    :cond_ad
    move v0, v12

    :goto_ae
    iput-boolean v0, v1, Lcom/android/server/display/DisplayPowerController;->mIsDisplayInternal:Z

    .line 519
    iget-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mInjector:Lcom/android/server/display/DisplayPowerController$Injector;

    iget v2, v1, Lcom/android/server/display/DisplayPowerController;->mDisplayId:I

    move-object/from16 v9, p3

    invoke-virtual {v0, v2, v9}, Lcom/android/server/display/DisplayPowerController$Injector;->getWakelockController(ILandroid/hardware/display/DisplayManagerInternal$DisplayPowerCallbacks;)Lcom/android/server/display/WakelockController;

    move-result-object v0

    iput-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mWakelockController:Lcom/android/server/display/WakelockController;

    .line 520
    iget-object v2, v1, Lcom/android/server/display/DisplayPowerController;->mInjector:Lcom/android/server/display/DisplayPowerController$Injector;

    iget-object v3, v1, Lcom/android/server/display/DisplayPowerController;->mWakelockController:Lcom/android/server/display/WakelockController;

    iget-object v4, v1, Lcom/android/server/display/DisplayPowerController;->mDisplayDeviceConfig:Lcom/android/server/display/DisplayDeviceConfig;

    iget-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mHandler:Lcom/android/server/display/DisplayPowerController$DisplayControllerHandler;

    .line 521
    invoke-virtual {v0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v5

    new-instance v6, Lcom/android/server/display/DisplayPowerController$$ExternalSyntheticLambda8;

    invoke-direct {v6, v1}, Lcom/android/server/display/DisplayPowerController$$ExternalSyntheticLambda8;-><init>(Lcom/android/server/display/DisplayPowerController;)V

    iget v7, v1, Lcom/android/server/display/DisplayPowerController;->mDisplayId:I

    iget-object v8, v1, Lcom/android/server/display/DisplayPowerController;->mSensorManager:Landroid/hardware/SensorManager;

    .line 520
    invoke-virtual/range {v2 .. v8}, Lcom/android/server/display/DisplayPowerController$Injector;->getDisplayPowerProximityStateController(Lcom/android/server/display/WakelockController;Lcom/android/server/display/DisplayDeviceConfig;Landroid/os/Looper;Ljava/lang/Runnable;ILandroid/hardware/SensorManager;)Lcom/android/server/display/DisplayPowerProximityStateController;

    move-result-object v0

    iput-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mDisplayPowerProximityStateController:Lcom/android/server/display/DisplayPowerProximityStateController;

    .line 523
    new-instance v0, Lcom/android/server/display/state/DisplayStateController;

    iget-object v2, v1, Lcom/android/server/display/DisplayPowerController;->mDisplayPowerProximityStateController:Lcom/android/server/display/DisplayPowerProximityStateController;

    invoke-direct {v0, v2}, Lcom/android/server/display/state/DisplayStateController;-><init>(Lcom/android/server/display/DisplayPowerProximityStateController;)V

    iput-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mDisplayStateController:Lcom/android/server/display/state/DisplayStateController;

    .line 524
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "DisplayPowerController2["

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v1, Lcom/android/server/display/DisplayPowerController;->mDisplayId:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mTag:Ljava/lang/String;

    .line 525
    nop

    .line 526
    invoke-virtual/range {p7 .. p7}, Lcom/android/server/display/LogicalDisplay;->getDisplayInfoLocked()Landroid/view/DisplayInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/view/DisplayInfo;->thermalBrightnessThrottlingDataId:Ljava/lang/String;

    iput-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mThermalBrightnessThrottlingDataId:Ljava/lang/String;

    .line 527
    iget-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mLogicalDisplay:Lcom/android/server/display/LogicalDisplay;

    invoke-virtual {v0}, Lcom/android/server/display/LogicalDisplay;->getPrimaryDisplayDeviceLocked()Lcom/android/server/display/DisplayDevice;

    move-result-object v0

    iput-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mDisplayDevice:Lcom/android/server/display/DisplayDevice;

    .line 528
    invoke-virtual/range {p7 .. p7}, Lcom/android/server/display/LogicalDisplay;->getPrimaryDisplayDeviceLocked()Lcom/android/server/display/DisplayDevice;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/display/DisplayDevice;->getUniqueId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mUniqueDisplayId:Ljava/lang/String;

    .line 529
    iget-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mUniqueDisplayId:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    iput v0, v1, Lcom/android/server/display/DisplayPowerController;->mDisplayStatsId:I

    .line 531
    new-instance v0, Lcom/android/server/display/brightness/BrightnessEvent;

    iget v2, v1, Lcom/android/server/display/DisplayPowerController;->mDisplayId:I

    invoke-direct {v0, v2}, Lcom/android/server/display/brightness/BrightnessEvent;-><init>(I)V

    iput-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mLastBrightnessEvent:Lcom/android/server/display/brightness/BrightnessEvent;

    .line 532
    new-instance v0, Lcom/android/server/display/brightness/BrightnessEvent;

    iget v2, v1, Lcom/android/server/display/DisplayPowerController;->mDisplayId:I

    invoke-direct {v0, v2}, Lcom/android/server/display/brightness/BrightnessEvent;-><init>(I)V

    iput-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mTempBrightnessEvent:Lcom/android/server/display/brightness/BrightnessEvent;

    .line 534
    iget v0, v1, Lcom/android/server/display/DisplayPowerController;->mDisplayId:I

    const/4 v8, 0x0

    if-nez v0, :cond_13b

    .line 535
    invoke-static {}, Lcom/android/server/am/BatteryStatsService;->getService()Lcom/android/internal/app/IBatteryStats;

    move-result-object v0

    iput-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mBatteryStats:Lcom/android/internal/app/IBatteryStats;

    goto :goto_13d

    .line 537
    :cond_13b
    iput-object v8, v1, Lcom/android/server/display/DisplayPowerController;->mBatteryStats:Lcom/android/internal/app/IBatteryStats;

    .line 540
    :goto_13d
    new-instance v0, Lcom/android/server/display/DisplayPowerController$SettingsObserver;

    iget-object v2, v1, Lcom/android/server/display/DisplayPowerController;->mHandler:Lcom/android/server/display/DisplayPowerController$DisplayControllerHandler;

    invoke-direct {v0, v1, v2}, Lcom/android/server/display/DisplayPowerController$SettingsObserver;-><init>(Lcom/android/server/display/DisplayPowerController;Landroid/os/Handler;)V

    iput-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mSettingsObserver:Lcom/android/server/display/DisplayPowerController$SettingsObserver;

    .line 541
    const-class v0, Lcom/android/server/policy/WindowManagerPolicy;

    invoke-static {v0}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/policy/WindowManagerPolicy;

    iput-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mWindowManagerPolicy:Lcom/android/server/policy/WindowManagerPolicy;

    .line 542
    move-object/from16 v7, p6

    iput-object v7, v1, Lcom/android/server/display/DisplayPowerController;->mBlanker:Lcom/android/server/display/DisplayBlanker;

    .line 543
    iput-object v11, v1, Lcom/android/server/display/DisplayPowerController;->mContext:Landroid/content/Context;

    .line 544
    move-object/from16 v6, p8

    iput-object v6, v1, Lcom/android/server/display/DisplayPowerController;->mBrightnessTracker:Lcom/android/server/display/BrightnessTracker;

    .line 545
    move-object/from16 v5, p10

    iput-object v5, v1, Lcom/android/server/display/DisplayPowerController;->mOnBrightnessChangeRunnable:Ljava/lang/Runnable;

    .line 547
    const-class v0, Landroid/os/PowerManager;

    invoke-virtual {v11, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Landroid/os/PowerManager;

    .line 549
    .local v4, "pm":Landroid/os/PowerManager;
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    .line 552
    .local v3, "resources":Landroid/content/res/Resources;
    nop

    .line 553
    const/4 v0, 0x4

    invoke-virtual {v4, v0}, Landroid/os/PowerManager;->getBrightnessConstraint(I)F

    move-result v0

    .line 552
    invoke-static {v0}, Lcom/android/server/display/brightness/BrightnessUtils;->clampAbsoluteBrightness(F)F

    move-result v0

    iput v0, v1, Lcom/android/server/display/DisplayPowerController;->mScreenBrightnessDozeConfig:F

    .line 554
    invoke-direct/range {p0 .. p0}, Lcom/android/server/display/DisplayPowerController;->loadBrightnessRampRates()V

    .line 555
    const v0, 0x111022c

    invoke-virtual {v3, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    iput-boolean v0, v1, Lcom/android/server/display/DisplayPowerController;->mSkipScreenOnBrightnessRamp:Z

    .line 557
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x1130007

    invoke-virtual {v0, v2, v10, v10}, Landroid/content/res/Resources;->getFraction(III)F

    move-result v0

    iput v0, v1, Lcom/android/server/display/DisplayPowerController;->mDozeScaleFactor:F

    .line 561
    new-instance v0, Lcom/android/server/display/DisplayPowerController$$ExternalSyntheticLambda9;

    invoke-direct {v0, v1}, Lcom/android/server/display/DisplayPowerController$$ExternalSyntheticLambda9;-><init>(Lcom/android/server/display/DisplayPowerController;)V

    move-object v2, v0

    .line 570
    .local v2, "modeChangeCallback":Ljava/lang/Runnable;
    move-object/from16 v12, p11

    invoke-direct {v1, v12, v2}, Lcom/android/server/display/DisplayPowerController;->createHbmControllerLocked(Lcom/android/server/display/HighBrightnessModeMetadata;Ljava/lang/Runnable;)Lcom/android/server/display/HighBrightnessModeController;

    move-result-object v16

    .line 572
    .local v16, "hbmController":Lcom/android/server/display/HighBrightnessModeController;
    invoke-direct/range {p0 .. p0}, Lcom/android/server/display/DisplayPowerController;->createBrightnessThrottlerLocked()Lcom/android/server/display/BrightnessThrottler;

    move-result-object v0

    iput-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mBrightnessThrottler:Lcom/android/server/display/BrightnessThrottler;

    .line 574
    iget-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mInjector:Lcom/android/server/display/DisplayPowerController$Injector;

    iget-object v8, v1, Lcom/android/server/display/DisplayPowerController;->mDisplayDeviceConfig:Lcom/android/server/display/DisplayDeviceConfig;

    iget-object v10, v1, Lcom/android/server/display/DisplayPowerController;->mHandler:Lcom/android/server/display/DisplayPowerController$DisplayControllerHandler;

    move-object/from16 v18, v2

    .end local v2    # "modeChangeCallback":Ljava/lang/Runnable;
    .local v18, "modeChangeCallback":Ljava/lang/Runnable;
    iget-object v2, v1, Lcom/android/server/display/DisplayPowerController;->mDisplayDevice:Lcom/android/server/display/DisplayDevice;

    .line 576
    invoke-virtual {v2}, Lcom/android/server/display/DisplayDevice;->getDisplayTokenLocked()Landroid/os/IBinder;

    move-result-object v19

    iget-object v2, v1, Lcom/android/server/display/DisplayPowerController;->mDisplayDevice:Lcom/android/server/display/DisplayDevice;

    .line 577
    invoke-virtual {v2}, Lcom/android/server/display/DisplayDevice;->getDisplayDeviceInfoLocked()Lcom/android/server/display/DisplayDeviceInfo;

    move-result-object v20

    .line 574
    move-object/from16 v21, v18

    .end local v18    # "modeChangeCallback":Ljava/lang/Runnable;
    .local v21, "modeChangeCallback":Ljava/lang/Runnable;
    move-object v2, v0

    move-object v12, v3

    .end local v3    # "resources":Landroid/content/res/Resources;
    .local v12, "resources":Landroid/content/res/Resources;
    move-object/from16 v3, v16

    move-object/from16 v18, v4

    .end local v4    # "pm":Landroid/os/PowerManager;
    .local v18, "pm":Landroid/os/PowerManager;
    move-object/from16 v4, v21

    move-object v5, v8

    move-object v6, v10

    move-object/from16 v7, p13

    const/4 v10, 0x0

    move-object/from16 v8, v19

    move-object/from16 v9, v20

    invoke-virtual/range {v2 .. v9}, Lcom/android/server/display/DisplayPowerController$Injector;->getBrightnessRangeController(Lcom/android/server/display/HighBrightnessModeController;Ljava/lang/Runnable;Lcom/android/server/display/DisplayDeviceConfig;Landroid/os/Handler;Lcom/android/server/display/feature/DisplayManagerFlags;Landroid/os/IBinder;Lcom/android/server/display/DisplayDeviceInfo;)Lcom/android/server/display/BrightnessRangeController;

    move-result-object v0

    iput-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mBrightnessRangeController:Lcom/android/server/display/BrightnessRangeController;

    .line 579
    new-instance v0, Lcom/android/server/display/brightness/DisplayBrightnessController;

    iget v5, v1, Lcom/android/server/display/DisplayPowerController;->mDisplayId:I

    iget-object v2, v1, Lcom/android/server/display/DisplayPowerController;->mLogicalDisplay:Lcom/android/server/display/LogicalDisplay;

    .line 581
    invoke-virtual {v2}, Lcom/android/server/display/LogicalDisplay;->getDisplayInfoLocked()Landroid/view/DisplayInfo;

    move-result-object v2

    iget v6, v2, Landroid/view/DisplayInfo;->brightnessDefault:F

    new-instance v8, Lcom/android/server/display/DisplayPowerController$$ExternalSyntheticLambda10;

    invoke-direct {v8, v1}, Lcom/android/server/display/DisplayPowerController$$ExternalSyntheticLambda10;-><init>(Lcom/android/server/display/DisplayPowerController;)V

    new-instance v9, Landroid/os/HandlerExecutor;

    iget-object v2, v1, Lcom/android/server/display/DisplayPowerController;->mHandler:Lcom/android/server/display/DisplayPowerController$DisplayControllerHandler;

    invoke-direct {v9, v2}, Landroid/os/HandlerExecutor;-><init>(Landroid/os/Handler;)V

    const/4 v4, 0x0

    move-object v2, v0

    move-object/from16 v3, p1

    move-object/from16 v7, p9

    move-object v13, v10

    const/16 v17, 0x1

    move-object/from16 v10, p13

    invoke-direct/range {v2 .. v10}, Lcom/android/server/display/brightness/DisplayBrightnessController;-><init>(Landroid/content/Context;Lcom/android/server/display/brightness/DisplayBrightnessController$Injector;IFLcom/android/server/display/BrightnessSetting;Ljava/lang/Runnable;Landroid/os/HandlerExecutor;Lcom/android/server/display/feature/DisplayManagerFlags;)V

    iput-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mDisplayBrightnessController:Lcom/android/server/display/brightness/DisplayBrightnessController;

    .line 585
    iget-object v2, v1, Lcom/android/server/display/DisplayPowerController;->mInjector:Lcom/android/server/display/DisplayPowerController$Injector;

    iget-object v3, v1, Lcom/android/server/display/DisplayPowerController;->mHandler:Lcom/android/server/display/DisplayPowerController$DisplayControllerHandler;

    .line 586
    invoke-static/range {v21 .. v21}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lcom/android/server/display/BrightnessRangeController$$ExternalSyntheticLambda5;

    move-object/from16 v9, v21

    .end local v21    # "modeChangeCallback":Ljava/lang/Runnable;
    .local v9, "modeChangeCallback":Ljava/lang/Runnable;
    invoke-direct {v4, v9}, Lcom/android/server/display/BrightnessRangeController$$ExternalSyntheticLambda5;-><init>(Ljava/lang/Runnable;)V

    new-instance v5, Lcom/android/server/display/brightness/clamper/BrightnessClamperController$DisplayDeviceData;

    iget-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mUniqueDisplayId:Ljava/lang/String;

    iget-object v6, v1, Lcom/android/server/display/DisplayPowerController;->mThermalBrightnessThrottlingDataId:Ljava/lang/String;

    .line 590
    invoke-virtual/range {p7 .. p7}, Lcom/android/server/display/LogicalDisplay;->getPowerThrottlingDataIdLocked()Ljava/lang/String;

    move-result-object v7

    iget-object v8, v1, Lcom/android/server/display/DisplayPowerController;->mDisplayDeviceConfig:Lcom/android/server/display/DisplayDeviceConfig;

    invoke-direct {v5, v0, v6, v7, v8}, Lcom/android/server/display/brightness/clamper/BrightnessClamperController$DisplayDeviceData;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/display/DisplayDeviceConfig;)V

    iget-object v6, v1, Lcom/android/server/display/DisplayPowerController;->mContext:Landroid/content/Context;

    iget-object v8, v1, Lcom/android/server/display/DisplayPowerController;->mSensorManager:Landroid/hardware/SensorManager;

    .line 585
    move-object/from16 v7, p13

    invoke-virtual/range {v2 .. v8}, Lcom/android/server/display/DisplayPowerController$Injector;->getBrightnessClamperController(Landroid/os/Handler;Lcom/android/server/display/brightness/clamper/BrightnessClamperController$ClamperChangeListener;Lcom/android/server/display/brightness/clamper/BrightnessClamperController$DisplayDeviceData;Landroid/content/Context;Lcom/android/server/display/feature/DisplayManagerFlags;Landroid/hardware/SensorManager;)Lcom/android/server/display/brightness/clamper/BrightnessClamperController;

    move-result-object v0

    iput-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mBrightnessClamperController:Lcom/android/server/display/brightness/clamper/BrightnessClamperController;

    .line 593
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/display/DisplayPowerController;->getScreenBrightnessSetting()F

    move-result v0

    invoke-direct {v1, v0}, Lcom/android/server/display/DisplayPowerController;->saveBrightnessInfo(F)Z

    .line 594
    iget-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mDisplayBrightnessController:Lcom/android/server/display/brightness/DisplayBrightnessController;

    .line 595
    invoke-virtual {v0}, Lcom/android/server/display/brightness/DisplayBrightnessController;->getAutomaticBrightnessStrategy()Lcom/android/server/display/brightness/strategy/AutomaticBrightnessStrategy2;

    move-result-object v0

    iput-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessStrategy:Lcom/android/server/display/brightness/strategy/AutomaticBrightnessStrategy2;

    .line 597
    const/4 v2, 0x0

    .line 598
    .local v2, "displayWhiteBalanceSettings":Lcom/android/server/display/whitebalance/DisplayWhiteBalanceSettings;
    const/4 v3, 0x0

    .line 599
    .local v3, "displayWhiteBalanceController":Lcom/android/server/display/whitebalance/DisplayWhiteBalanceController;
    iget v0, v1, Lcom/android/server/display/DisplayPowerController;->mDisplayId:I

    if-nez v0, :cond_268

    .line 601
    :try_start_235
    iget-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mInjector:Lcom/android/server/display/DisplayPowerController$Injector;

    iget-object v4, v1, Lcom/android/server/display/DisplayPowerController;->mHandler:Lcom/android/server/display/DisplayPowerController$DisplayControllerHandler;

    iget-object v5, v1, Lcom/android/server/display/DisplayPowerController;->mSensorManager:Landroid/hardware/SensorManager;

    invoke-virtual {v0, v4, v5, v12}, Lcom/android/server/display/DisplayPowerController$Injector;->getDisplayWhiteBalanceController(Landroid/os/Handler;Landroid/hardware/SensorManager;Landroid/content/res/Resources;)Lcom/android/server/display/whitebalance/DisplayWhiteBalanceController;

    move-result-object v0

    move-object v3, v0

    .line 603
    new-instance v0, Lcom/android/server/display/whitebalance/DisplayWhiteBalanceSettings;

    iget-object v4, v1, Lcom/android/server/display/DisplayPowerController;->mContext:Landroid/content/Context;

    iget-object v5, v1, Lcom/android/server/display/DisplayPowerController;->mHandler:Lcom/android/server/display/DisplayPowerController$DisplayControllerHandler;

    invoke-direct {v0, v4, v5}, Lcom/android/server/display/whitebalance/DisplayWhiteBalanceSettings;-><init>(Landroid/content/Context;Landroid/os/Handler;)V

    move-object v2, v0

    .line 604
    invoke-virtual {v2, v1}, Lcom/android/server/display/whitebalance/DisplayWhiteBalanceSettings;->setCallbacks(Lcom/android/server/display/whitebalance/DisplayWhiteBalanceController$Callbacks;)Z

    .line 605
    invoke-virtual {v3, v1}, Lcom/android/server/display/whitebalance/DisplayWhiteBalanceController;->setCallbacks(Lcom/android/server/display/whitebalance/DisplayWhiteBalanceController$Callbacks;)Z
    :try_end_250
    .catch Ljava/lang/Exception; {:try_start_235 .. :try_end_250} :catch_251

    .line 608
    goto :goto_268

    .line 606
    :catch_251
    move-exception v0

    .line 607
    .local v0, "e":Ljava/lang/Exception;
    iget-object v4, v1, Lcom/android/server/display/DisplayPowerController;->mTag:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "failed to set up display white-balance: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 610
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_268
    :goto_268
    iput-object v2, v1, Lcom/android/server/display/DisplayPowerController;->mDisplayWhiteBalanceSettings:Lcom/android/server/display/whitebalance/DisplayWhiteBalanceSettings;

    .line 611
    iput-object v3, v1, Lcom/android/server/display/DisplayPowerController;->mDisplayWhiteBalanceController:Lcom/android/server/display/whitebalance/DisplayWhiteBalanceController;

    .line 613
    invoke-direct {v1, v12}, Lcom/android/server/display/DisplayPowerController;->loadNitsRange(Landroid/content/res/Resources;)V

    .line 615
    iget v0, v1, Lcom/android/server/display/DisplayPowerController;->mDisplayId:I

    if-nez v0, :cond_292

    .line 616
    const-class v0, Lcom/android/server/display/color/ColorDisplayService$ColorDisplayServiceInternal;

    invoke-static {v0}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/display/color/ColorDisplayService$ColorDisplayServiceInternal;

    iput-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mCdsi:Lcom/android/server/display/color/ColorDisplayService$ColorDisplayServiceInternal;

    .line 617
    iget-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mCdsi:Lcom/android/server/display/color/ColorDisplayService$ColorDisplayServiceInternal;

    if-eqz v0, :cond_294

    .line 618
    iget-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mCdsi:Lcom/android/server/display/color/ColorDisplayService$ColorDisplayServiceInternal;

    new-instance v4, Lcom/android/server/display/DisplayPowerController$1;

    invoke-direct {v4, v1}, Lcom/android/server/display/DisplayPowerController$1;-><init>(Lcom/android/server/display/DisplayPowerController;)V

    invoke-virtual {v0, v4}, Lcom/android/server/display/color/ColorDisplayService$ColorDisplayServiceInternal;->setReduceBrightColorsListener(Lcom/android/server/display/color/ColorDisplayService$ReduceBrightColorsListener;)Z

    move-result v0

    .line 632
    .local v0, "active":Z
    if-eqz v0, :cond_291

    .line 633
    invoke-direct/range {p0 .. p0}, Lcom/android/server/display/DisplayPowerController;->applyReduceBrightColorsSplineAdjustment()V

    .line 635
    .end local v0    # "active":Z
    :cond_291
    goto :goto_294

    .line 637
    :cond_292
    iput-object v13, v1, Lcom/android/server/display/DisplayPowerController;->mCdsi:Lcom/android/server/display/color/ColorDisplayService$ColorDisplayServiceInternal;

    .line 640
    :cond_294
    :goto_294
    move-object/from16 v4, p4

    invoke-direct {v1, v11, v4}, Lcom/android/server/display/DisplayPowerController;->setUpAutoBrightness(Landroid/content/Context;Landroid/os/Handler;)V

    .line 642
    iget-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mInjector:Lcom/android/server/display/DisplayPowerController$Injector;

    invoke-virtual {v0}, Lcom/android/server/display/DisplayPowerController$Injector;->isColorFadeEnabled()Z

    move-result v0

    nop

    if-eqz v0, :cond_2ae

    .line 643
    const v0, 0x1110144

    invoke-virtual {v12, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-nez v0, :cond_2ae

    move/from16 v0, v17

    goto :goto_2af

    :cond_2ae
    const/4 v0, 0x0

    :goto_2af
    iput-boolean v0, v1, Lcom/android/server/display/DisplayPowerController;->mColorFadeEnabled:Z

    .line 645
    const v0, 0x1110032

    invoke-virtual {v12, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    iput-boolean v0, v1, Lcom/android/server/display/DisplayPowerController;->mColorFadeFadesConfig:Z

    .line 648
    const v0, 0x1110142

    invoke-virtual {v12, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    iput-boolean v0, v1, Lcom/android/server/display/DisplayPowerController;->mDisplayBlanksAfterDozeConfig:Z

    .line 651
    const v0, 0x1110143

    invoke-virtual {v12, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    iput-boolean v0, v1, Lcom/android/server/display/DisplayPowerController;->mBrightnessBucketsInDozeConfig:Z

    .line 654
    move/from16 v5, p12

    iput-boolean v5, v1, Lcom/android/server/display/DisplayPowerController;->mBootCompleted:Z

    .line 657
    iget-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessController:Lcom/android/server/display/AutomaticBrightnessController;

    if-eqz v0, :cond_2df

    .line 658
    iget-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessController:Lcom/android/server/display/AutomaticBrightnessController;

    iget-object v6, v1, Lcom/android/server/display/DisplayPowerController;->mLogicalDisplay:Lcom/android/server/display/LogicalDisplay;

    invoke-virtual {v6}, Lcom/android/server/display/LogicalDisplay;->getPrimaryDisplayDeviceLocked()Lcom/android/server/display/DisplayDevice;

    move-result-object v6

    invoke-virtual {v0, v6}, Lcom/android/server/display/AutomaticBrightnessController;->setPrimaryDisplayDevice(Lcom/android/server/display/DisplayDevice;)V

    .line 662
    :cond_2df
    return-void
.end method

.method private animateScreenBrightness(FFF)V
    .registers 5
    .param p1, "target"    # F
    .param p2, "sdrTarget"    # F
    .param p3, "rate"    # F

    .line 2279
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/android/server/display/DisplayPowerController;->animateScreenBrightness(FFFZ)V

    .line 2280
    return-void
.end method

.method private animateScreenBrightness(FFFZ)V
    .registers 11
    .param p1, "target"    # F
    .param p2, "sdrTarget"    # F
    .param p3, "rate"    # F
    .param p4, "ignoreAnimationLimits"    # Z

    .line 2284
    sget-boolean v0, Lcom/android/server/display/DisplayPowerController;->DEBUG:Z

    if-eqz v0, :cond_2a

    .line 2285
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Animating brightness: target="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, ", sdrTarget="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, ", rate="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2288
    :cond_2a
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mScreenBrightnessRampAnimator:Lcom/android/server/display/RampAnimator$DualRampAnimator;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/android/server/display/RampAnimator$DualRampAnimator;->animateTo(FFFZ)Z

    move-result v0

    if-eqz v0, :cond_73

    .line 2290
    const-string v0, "TargetScreenBrightness"

    float-to-int v1, p1

    const-wide/32 v2, 0x20000

    invoke-static {v2, v3, v0, v1}, Landroid/os/Trace;->traceCounter(JLjava/lang/String;I)V

    .line 2292
    const-string v0, "debug.tracing.screen_brightness"

    .line 2293
    .local v0, "propertyKey":Ljava/lang/String;
    invoke-static {p1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v1

    .line 2296
    .local v1, "propertyValue":Ljava/lang/String;
    :try_start_41
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_44
    .catch Ljava/lang/RuntimeException; {:try_start_41 .. :try_end_44} :catch_45

    .line 2300
    goto :goto_70

    .line 2297
    :catch_45
    move-exception v2

    .line 2298
    .local v2, "e":Ljava/lang/RuntimeException;
    iget-object v3, p0, Lcom/android/server/display/DisplayPowerController;->mTag:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Failed to set a system property: key="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " value="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2299
    invoke-virtual {v2}, Ljava/lang/RuntimeException;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 2298
    invoke-static {v3, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2302
    .end local v2    # "e":Ljava/lang/RuntimeException;
    :goto_70
    invoke-direct {p0, p1}, Lcom/android/server/display/DisplayPowerController;->noteScreenBrightness(F)V

    .line 2304
    .end local v0    # "propertyKey":Ljava/lang/String;
    .end local v1    # "propertyValue":Ljava/lang/String;
    :cond_73
    return-void
.end method

.method private animateScreenStateChange(IIZ)V
    .registers 10
    .param p1, "target"    # I
    .param p2, "reason"    # I
    .param p3, "performScreenOffTransition"    # Z

    .line 2309
    iget-boolean v0, p0, Lcom/android/server/display/DisplayPowerController;->mColorFadeEnabled:Z

    const/4 v1, 0x0

    const/4 v2, 0x2

    nop

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mColorFadeOnAnimator:Landroid/animation/ObjectAnimator;

    .line 2310
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->isStarted()Z

    move-result v0

    if-nez v0, :cond_17

    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mColorFadeOffAnimator:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->isStarted()Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 2311
    :cond_17
    if-eq p1, v2, :cond_1a

    .line 2312
    return-void

    .line 2315
    :cond_1a
    iput-boolean v1, p0, Lcom/android/server/display/DisplayPowerController;->mPendingScreenOff:Z

    .line 2318
    :cond_1c
    iget-boolean v0, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayBlanksAfterDozeConfig:Z

    const/4 v3, 0x1

    nop

    if-eqz v0, :cond_53

    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mPowerState:Lcom/android/server/display/DisplayPowerState;

    .line 2319
    invoke-virtual {v0}, Lcom/android/server/display/DisplayPowerState;->getScreenState()I

    move-result v0

    invoke-static {v0}, Landroid/view/Display;->isDozeState(I)Z

    move-result v0

    if-eqz v0, :cond_53

    .line 2320
    invoke-static {p1}, Landroid/view/Display;->isDozeState(I)Z

    move-result v0

    if-nez v0, :cond_53

    .line 2323
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mPowerState:Lcom/android/server/display/DisplayPowerState;

    iget-object v4, p0, Lcom/android/server/display/DisplayPowerController;->mContext:Landroid/content/Context;

    .line 2324
    iget-boolean v5, p0, Lcom/android/server/display/DisplayPowerController;->mColorFadeFadesConfig:Z

    if-eqz v5, :cond_3e

    move v5, v2

    goto :goto_3f

    :cond_3e
    move v5, v1

    .line 2323
    :goto_3f
    invoke-virtual {v0, v4, v5}, Lcom/android/server/display/DisplayPowerState;->prepareColorFade(Landroid/content/Context;I)Z

    .line 2325
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mColorFadeOffAnimator:Landroid/animation/ObjectAnimator;

    if-eqz v0, :cond_4b

    .line 2326
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mColorFadeOffAnimator:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->end()V

    .line 2333
    :cond_4b
    if-eq p1, v3, :cond_4f

    move v0, v3

    goto :goto_50

    :cond_4f
    move v0, v1

    :goto_50
    invoke-direct {p0, v3, p2, v0}, Lcom/android/server/display/DisplayPowerController;->setScreenState(IIZ)Z

    .line 2339
    :cond_53
    iget-boolean v0, p0, Lcom/android/server/display/DisplayPowerController;->mPendingScreenOff:Z

    if-eqz v0, :cond_63

    if-eq p1, v3, :cond_63

    .line 2340
    invoke-direct {p0, v3, p2}, Lcom/android/server/display/DisplayPowerController;->setScreenState(II)Z

    .line 2341
    iput-boolean v1, p0, Lcom/android/server/display/DisplayPowerController;->mPendingScreenOff:Z

    .line 2342
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mPowerState:Lcom/android/server/display/DisplayPowerState;

    invoke-virtual {v0}, Lcom/android/server/display/DisplayPowerState;->dismissColorFadeResources()V

    .line 2345
    :cond_63
    const/high16 v0, 0x3f800000    # 1.0f

    if-ne p1, v2, :cond_7a

    .line 2349
    invoke-direct {p0, v2, p2}, Lcom/android/server/display/DisplayPowerController;->setScreenState(II)Z

    move-result v1

    if-nez v1, :cond_6e

    .line 2350
    return-void

    .line 2365
    :cond_6e
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mPowerState:Lcom/android/server/display/DisplayPowerState;

    invoke-virtual {v1, v0}, Lcom/android/server/display/DisplayPowerState;->setColorFadeLevel(F)V

    .line 2366
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mPowerState:Lcom/android/server/display/DisplayPowerState;

    invoke-virtual {v0}, Lcom/android/server/display/DisplayPowerState;->dismissColorFade()V

    goto/16 :goto_150

    .line 2368
    :cond_7a
    const/4 v4, 0x3

    if-ne p1, v4, :cond_a2

    .line 2373
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mScreenBrightnessRampAnimator:Lcom/android/server/display/RampAnimator$DualRampAnimator;

    invoke-virtual {v1}, Lcom/android/server/display/RampAnimator$DualRampAnimator;->isAnimating()Z

    move-result v1

    nop

    if-eqz v1, :cond_8f

    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mPowerState:Lcom/android/server/display/DisplayPowerState;

    .line 2374
    invoke-virtual {v1}, Lcom/android/server/display/DisplayPowerState;->getScreenState()I

    move-result v1

    if-ne v1, v2, :cond_8f

    .line 2375
    return-void

    .line 2379
    :cond_8f
    invoke-direct {p0, v4, p2}, Lcom/android/server/display/DisplayPowerController;->setScreenState(II)Z

    move-result v1

    if-nez v1, :cond_96

    .line 2380
    return-void

    .line 2384
    :cond_96
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mPowerState:Lcom/android/server/display/DisplayPowerState;

    invoke-virtual {v1, v0}, Lcom/android/server/display/DisplayPowerState;->setColorFadeLevel(F)V

    .line 2385
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mPowerState:Lcom/android/server/display/DisplayPowerState;

    invoke-virtual {v0}, Lcom/android/server/display/DisplayPowerState;->dismissColorFade()V

    goto/16 :goto_150

    .line 2386
    :cond_a2
    const/4 v5, 0x4

    if-ne p1, v5, :cond_d5

    .line 2390
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mScreenBrightnessRampAnimator:Lcom/android/server/display/RampAnimator$DualRampAnimator;

    invoke-virtual {v1}, Lcom/android/server/display/RampAnimator$DualRampAnimator;->isAnimating()Z

    move-result v1

    nop

    if-eqz v1, :cond_b7

    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mPowerState:Lcom/android/server/display/DisplayPowerState;

    .line 2391
    invoke-virtual {v1}, Lcom/android/server/display/DisplayPowerState;->getScreenState()I

    move-result v1

    if-eq v1, v5, :cond_b7

    .line 2392
    return-void

    .line 2397
    :cond_b7
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mPowerState:Lcom/android/server/display/DisplayPowerState;

    invoke-virtual {v1}, Lcom/android/server/display/DisplayPowerState;->getScreenState()I

    move-result v1

    if-eq v1, v5, :cond_c9

    .line 2398
    invoke-direct {p0, v4, p2}, Lcom/android/server/display/DisplayPowerController;->setScreenState(II)Z

    move-result v1

    if-nez v1, :cond_c6

    .line 2399
    return-void

    .line 2401
    :cond_c6
    invoke-direct {p0, v5, p2}, Lcom/android/server/display/DisplayPowerController;->setScreenState(II)Z

    .line 2405
    :cond_c9
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mPowerState:Lcom/android/server/display/DisplayPowerState;

    invoke-virtual {v1, v0}, Lcom/android/server/display/DisplayPowerState;->setColorFadeLevel(F)V

    .line 2406
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mPowerState:Lcom/android/server/display/DisplayPowerState;

    invoke-virtual {v0}, Lcom/android/server/display/DisplayPowerState;->dismissColorFade()V

    goto/16 :goto_150

    .line 2407
    :cond_d5
    const/4 v4, 0x6

    if-ne p1, v4, :cond_107

    .line 2411
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mScreenBrightnessRampAnimator:Lcom/android/server/display/RampAnimator$DualRampAnimator;

    invoke-virtual {v1}, Lcom/android/server/display/RampAnimator$DualRampAnimator;->isAnimating()Z

    move-result v1

    nop

    if-eqz v1, :cond_ea

    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mPowerState:Lcom/android/server/display/DisplayPowerState;

    .line 2412
    invoke-virtual {v1}, Lcom/android/server/display/DisplayPowerState;->getScreenState()I

    move-result v1

    if-eq v1, v4, :cond_ea

    .line 2413
    return-void

    .line 2418
    :cond_ea
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mPowerState:Lcom/android/server/display/DisplayPowerState;

    invoke-virtual {v1}, Lcom/android/server/display/DisplayPowerState;->getScreenState()I

    move-result v1

    if-eq v1, v4, :cond_fc

    .line 2419
    invoke-direct {p0, v2, p2}, Lcom/android/server/display/DisplayPowerController;->setScreenState(II)Z

    move-result v1

    if-nez v1, :cond_f9

    .line 2420
    return-void

    .line 2422
    :cond_f9
    invoke-direct {p0, v4, p2}, Lcom/android/server/display/DisplayPowerController;->setScreenState(II)Z

    .line 2426
    :cond_fc
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mPowerState:Lcom/android/server/display/DisplayPowerState;

    invoke-virtual {v1, v0}, Lcom/android/server/display/DisplayPowerState;->setColorFadeLevel(F)V

    .line 2427
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mPowerState:Lcom/android/server/display/DisplayPowerState;

    invoke-virtual {v0}, Lcom/android/server/display/DisplayPowerState;->dismissColorFade()V

    goto :goto_150

    .line 2430
    :cond_107
    iput-boolean v3, p0, Lcom/android/server/display/DisplayPowerController;->mPendingScreenOff:Z

    .line 2431
    iget-boolean v0, p0, Lcom/android/server/display/DisplayPowerController;->mColorFadeEnabled:Z

    const/4 v4, 0x0

    if-nez v0, :cond_113

    .line 2432
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mPowerState:Lcom/android/server/display/DisplayPowerState;

    invoke-virtual {v0, v4}, Lcom/android/server/display/DisplayPowerState;->setColorFadeLevel(F)V

    .line 2435
    :cond_113
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mPowerState:Lcom/android/server/display/DisplayPowerState;

    invoke-virtual {v0}, Lcom/android/server/display/DisplayPowerState;->getColorFadeLevel()F

    move-result v0

    cmpl-float v0, v0, v4

    if-nez v0, :cond_128

    .line 2438
    invoke-direct {p0, v3, p2}, Lcom/android/server/display/DisplayPowerController;->setScreenState(II)Z

    .line 2439
    iput-boolean v1, p0, Lcom/android/server/display/DisplayPowerController;->mPendingScreenOff:Z

    .line 2440
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mPowerState:Lcom/android/server/display/DisplayPowerState;

    invoke-virtual {v0}, Lcom/android/server/display/DisplayPowerState;->dismissColorFadeResources()V

    goto :goto_150

    .line 2441
    :cond_128
    nop

    nop

    if-eqz p3, :cond_14b

    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mPowerState:Lcom/android/server/display/DisplayPowerState;

    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mContext:Landroid/content/Context;

    .line 2443
    iget-boolean v4, p0, Lcom/android/server/display/DisplayPowerController;->mColorFadeFadesConfig:Z

    if-eqz v4, :cond_135

    .line 2444
    goto :goto_136

    :cond_135
    move v2, v3

    .line 2442
    :goto_136
    invoke-virtual {v0, v1, v2}, Lcom/android/server/display/DisplayPowerState;->prepareColorFade(Landroid/content/Context;I)Z

    move-result v0

    nop

    if-eqz v0, :cond_14b

    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mPowerState:Lcom/android/server/display/DisplayPowerState;

    .line 2445
    invoke-virtual {v0}, Lcom/android/server/display/DisplayPowerState;->getScreenState()I

    move-result v0

    if-eq v0, v3, :cond_14b

    .line 2447
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mColorFadeOffAnimator:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    goto :goto_150

    .line 2451
    :cond_14b
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mColorFadeOffAnimator:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->end()V

    .line 2454
    :goto_150
    return-void
.end method

.method private applyReduceBrightColorsSplineAdjustment()V
    .registers 3

    .line 665
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mHandler:Lcom/android/server/display/DisplayPowerController$DisplayControllerHandler;

    const/16 v1, 0x9

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 666
    invoke-direct {p0}, Lcom/android/server/display/DisplayPowerController;->sendUpdatePowerState()V

    .line 667
    return-void
.end method

.method private blockScreenOff()V
    .registers 5

    .line 2097
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mPendingScreenOffUnblocker:Lcom/android/server/display/DisplayPowerController$ScreenOffUnblocker;

    if-nez v0, :cond_22

    .line 2098
    const-string v0, "Screen off blocked"

    const/4 v1, 0x0

    const-wide/32 v2, 0x20000

    invoke-static {v2, v3, v0, v1}, Landroid/os/Trace;->asyncTraceBegin(JLjava/lang/String;I)V

    .line 2099
    new-instance v0, Lcom/android/server/display/DisplayPowerController$ScreenOffUnblocker;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/display/DisplayPowerController$ScreenOffUnblocker;-><init>(Lcom/android/server/display/DisplayPowerController;Lcom/android/server/display/DisplayPowerController$ScreenOffUnblocker-IA;)V

    iput-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mPendingScreenOffUnblocker:Lcom/android/server/display/DisplayPowerController$ScreenOffUnblocker;

    .line 2100
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/display/DisplayPowerController;->mScreenOffBlockStartRealTime:J

    .line 2101
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mTag:Ljava/lang/String;

    const-string v1, "Blocking screen off"

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2103
    :cond_22
    return-void
.end method

.method private blockScreenOn()V
    .registers 5

    .line 2079
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mPendingScreenOnUnblocker:Lcom/android/server/display/DisplayPowerController$ScreenOnUnblocker;

    if-nez v0, :cond_22

    .line 2080
    const-string v0, "Screen on blocked"

    const/4 v1, 0x0

    const-wide/32 v2, 0x20000

    invoke-static {v2, v3, v0, v1}, Landroid/os/Trace;->asyncTraceBegin(JLjava/lang/String;I)V

    .line 2081
    new-instance v0, Lcom/android/server/display/DisplayPowerController$ScreenOnUnblocker;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/display/DisplayPowerController$ScreenOnUnblocker;-><init>(Lcom/android/server/display/DisplayPowerController;Lcom/android/server/display/DisplayPowerController$ScreenOnUnblocker-IA;)V

    iput-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mPendingScreenOnUnblocker:Lcom/android/server/display/DisplayPowerController$ScreenOnUnblocker;

    .line 2082
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/display/DisplayPowerController;->mScreenOnBlockStartRealTime:J

    .line 2083
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mTag:Ljava/lang/String;

    const-string v1, "Blocking screen on until initial contents have been drawn."

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2085
    :cond_22
    return-void
.end method

.method private blockScreenOnByDisplayOffload(Landroid/hardware/display/DisplayManagerInternal$DisplayOffloadSession;)V
    .registers 11
    .param p1, "displayOffloadSession"    # Landroid/hardware/display/DisplayManagerInternal$DisplayOffloadSession;

    .line 2115
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mPendingScreenOnUnblockerByDisplayOffload:Ljava/lang/Runnable;

    if-nez v0, :cond_6

    if-nez p1, :cond_7

    :cond_6
    goto :goto_59

    .line 2118
    :cond_7
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/server/display/DisplayPowerController;->mScreenTurningOnWasBlockedByDisplayOffload:Z

    .line 2120
    const-wide/32 v0, 0x20000

    const-string v2, "Screen on blocked by displayoffload"

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Landroid/os/Trace;->asyncTraceBegin(JLjava/lang/String;I)V

    .line 2122
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/android/server/display/DisplayPowerController;->mScreenOnBlockByDisplayOffloadStartRealTime:J

    .line 2124
    new-instance v4, Lcom/android/server/display/DisplayPowerController$$ExternalSyntheticLambda13;

    invoke-direct {v4, p0, p1}, Lcom/android/server/display/DisplayPowerController$$ExternalSyntheticLambda13;-><init>(Lcom/android/server/display/DisplayPowerController;Landroid/hardware/display/DisplayManagerInternal$DisplayOffloadSession;)V

    iput-object v4, p0, Lcom/android/server/display/DisplayPowerController;->mPendingScreenOnUnblockerByDisplayOffload:Ljava/lang/Runnable;

    .line 2126
    iget-object v4, p0, Lcom/android/server/display/DisplayPowerController;->mPendingScreenOnUnblockerByDisplayOffload:Ljava/lang/Runnable;

    invoke-interface {p1, v4}, Landroid/hardware/display/DisplayManagerInternal$DisplayOffloadSession;->blockScreenOn(Ljava/lang/Runnable;)Z

    move-result v4

    if-nez v4, :cond_51

    .line 2127
    const/4 v4, 0x0

    iput-object v4, p0, Lcom/android/server/display/DisplayPowerController;->mPendingScreenOnUnblockerByDisplayOffload:Ljava/lang/Runnable;

    .line 2129
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iget-wide v6, p0, Lcom/android/server/display/DisplayPowerController;->mScreenOnBlockByDisplayOffloadStartRealTime:J

    sub-long/2addr v4, v6

    .line 2130
    .local v4, "delay":J
    iget-object v6, p0, Lcom/android/server/display/DisplayPowerController;->mTag:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Tried blocking screen on for offloading but failed. So, end trace after "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v8, " ms."

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2132
    invoke-static {v0, v1, v2, v3}, Landroid/os/Trace;->asyncTraceEnd(JLjava/lang/String;I)V

    .line 2134
    return-void

    .line 2136
    .end local v4    # "delay":J
    :cond_51
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mTag:Ljava/lang/String;

    const-string v1, "Blocking screen on for offloading."

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2137
    return-void

    .line 2116
    :goto_59
    return-void
.end method

.method private clampScreenBrightness(F)F
    .registers 4
    .param p1, "value"    # F

    .line 2271
    invoke-static {p1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 2272
    const/4 p1, 0x0

    .line 2274
    :cond_7
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mBrightnessRangeController:Lcom/android/server/display/BrightnessRangeController;

    invoke-virtual {v0}, Lcom/android/server/display/BrightnessRangeController;->getCurrentBrightnessMin()F

    move-result v0

    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mBrightnessRangeController:Lcom/android/server/display/BrightnessRangeController;

    .line 2275
    invoke-virtual {v1}, Lcom/android/server/display/BrightnessRangeController;->getCurrentBrightnessMax()F

    move-result v1

    .line 2274
    invoke-static {p1, v0, v1}, Landroid/util/MathUtils;->constrain(FFF)F

    move-result v0

    return v0
.end method

.method private cleanupHandlerThreadAfterStop()V
    .registers 4

    .line 1253
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayPowerProximityStateController:Lcom/android/server/display/DisplayPowerProximityStateController;

    invoke-virtual {v0}, Lcom/android/server/display/DisplayPowerProximityStateController;->cleanup()V

    .line 1254
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mBrightnessRangeController:Lcom/android/server/display/BrightnessRangeController;

    invoke-virtual {v0}, Lcom/android/server/display/BrightnessRangeController;->stop()V

    .line 1255
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mBrightnessThrottler:Lcom/android/server/display/BrightnessThrottler;

    invoke-virtual {v0}, Lcom/android/server/display/BrightnessThrottler;->stop()V

    .line 1256
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mBrightnessClamperController:Lcom/android/server/display/brightness/clamper/BrightnessClamperController;

    invoke-virtual {v0}, Lcom/android/server/display/brightness/clamper/BrightnessClamperController;->stop()V

    .line 1257
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mHandler:Lcom/android/server/display/DisplayPowerController$DisplayControllerHandler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 1260
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mWakelockController:Lcom/android/server/display/WakelockController;

    invoke-virtual {v0}, Lcom/android/server/display/WakelockController;->releaseAll()V

    .line 1262
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mPowerState:Lcom/android/server/display/DisplayPowerState;

    if-eqz v0, :cond_2a

    .line 1263
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mPowerState:Lcom/android/server/display/DisplayPowerState;

    invoke-virtual {v0}, Lcom/android/server/display/DisplayPowerState;->getScreenBrightness()F

    move-result v0

    goto :goto_2b

    .line 1264
    :cond_2a
    const/4 v0, 0x0

    :goto_2b
    nop

    .line 1265
    .local v0, "brightness":F
    invoke-direct {p0, v0}, Lcom/android/server/display/DisplayPowerController;->reportStats(F)V

    .line 1267
    iget-object v2, p0, Lcom/android/server/display/DisplayPowerController;->mPowerState:Lcom/android/server/display/DisplayPowerState;

    if-eqz v2, :cond_3a

    .line 1268
    iget-object v2, p0, Lcom/android/server/display/DisplayPowerController;->mPowerState:Lcom/android/server/display/DisplayPowerState;

    invoke-virtual {v2}, Lcom/android/server/display/DisplayPowerState;->stop()V

    .line 1269
    iput-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mPowerState:Lcom/android/server/display/DisplayPowerState;

    .line 1272
    :cond_3a
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mFlags:Lcom/android/server/display/feature/DisplayManagerFlags;

    invoke-virtual {v1}, Lcom/android/server/display/feature/DisplayManagerFlags;->isRefactorDisplayPowerControllerEnabled()Z

    move-result v1

    if-nez v1, :cond_4b

    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mScreenOffBrightnessSensorController:Lcom/android/server/display/ScreenOffBrightnessSensorController;

    if-eqz v1, :cond_4b

    .line 1274
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mScreenOffBrightnessSensorController:Lcom/android/server/display/ScreenOffBrightnessSensorController;

    invoke-virtual {v1}, Lcom/android/server/display/ScreenOffBrightnessSensorController;->stop()V

    .line 1277
    :cond_4b
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayWhiteBalanceController:Lcom/android/server/display/whitebalance/DisplayWhiteBalanceController;

    if-eqz v1, :cond_55

    .line 1278
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayWhiteBalanceController:Lcom/android/server/display/whitebalance/DisplayWhiteBalanceController;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/android/server/display/whitebalance/DisplayWhiteBalanceController;->setEnabled(Z)Z

    .line 1280
    :cond_55
    return-void
.end method

.method private clearDisplayBrightnessFollowersLocked()V
    .registers 7
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .line 2610
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayBrightnessFollowers:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_24

    .line 2611
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayBrightnessFollowers:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/display/DisplayPowerControllerInterface;

    .line 2612
    .local v1, "follower":Lcom/android/server/display/DisplayPowerControllerInterface;
    iget-object v2, p0, Lcom/android/server/display/DisplayPowerController;->mHandler:Lcom/android/server/display/DisplayPowerController$DisplayControllerHandler;

    new-instance v3, Lcom/android/server/display/DisplayPowerController$$ExternalSyntheticLambda0;

    invoke-direct {v3, v1}, Lcom/android/server/display/DisplayPowerController$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/display/DisplayPowerControllerInterface;)V

    iget-object v4, p0, Lcom/android/server/display/DisplayPowerController;->mClock:Lcom/android/server/display/DisplayPowerController$Clock;

    .line 2614
    invoke-interface {v4}, Lcom/android/server/display/DisplayPowerController$Clock;->uptimeMillis()J

    move-result-wide v4

    .line 2612
    invoke-virtual {v2, v3, v4, v5}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;J)Z

    .line 2610
    .end local v1    # "follower":Lcom/android/server/display/DisplayPowerControllerInterface;
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_24
    nop

    .line 2616
    .end local v0    # "i":I
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayBrightnessFollowers:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    .line 2617
    return-void
.end method

.method private convertBrightnessReasonToStatsEnum(I)I
    .registers 3
    .param p1, "brightnessReason"    # I

    .line 2889
    const/4 v0, 0x0

    packed-switch p1, :pswitch_data_1e

    .line 2924
    return v0

    .line 2921
    :pswitch_5
    const/16 v0, 0xa

    return v0

    .line 2918
    :pswitch_8
    const/16 v0, 0x9

    return v0

    .line 2915
    :pswitch_b
    const/16 v0, 0x8

    return v0

    .line 2912
    :pswitch_e
    const/4 v0, 0x7

    return v0

    .line 2909
    :pswitch_10
    const/4 v0, 0x6

    return v0

    .line 2906
    :pswitch_12
    const/4 v0, 0x5

    return v0

    .line 2903
    :pswitch_14
    const/4 v0, 0x4

    return v0

    .line 2900
    :pswitch_16
    const/4 v0, 0x3

    return v0

    .line 2897
    :pswitch_18
    const/4 v0, 0x2

    return v0

    .line 2894
    :pswitch_1a
    const/4 v0, 0x1

    return v0

    .line 2891
    :pswitch_1c
    return v0

    nop

    :pswitch_data_1e
    .packed-switch 0x0
        :pswitch_1c
        :pswitch_1a
        :pswitch_18
        :pswitch_16
        :pswitch_14
        :pswitch_12
        :pswitch_10
        :pswitch_e
        :pswitch_b
        :pswitch_8
        :pswitch_5
    .end packed-switch
.end method

.method private createBrightnessThrottlerLocked()Lcom/android/server/display/BrightnessThrottler;
    .registers 10

    .line 2067
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mLogicalDisplay:Lcom/android/server/display/LogicalDisplay;

    invoke-virtual {v0}, Lcom/android/server/display/LogicalDisplay;->getPrimaryDisplayDeviceLocked()Lcom/android/server/display/DisplayDevice;

    move-result-object v0

    .line 2068
    .local v0, "device":Lcom/android/server/display/DisplayDevice;
    invoke-virtual {v0}, Lcom/android/server/display/DisplayDevice;->getDisplayDeviceConfig()Lcom/android/server/display/DisplayDeviceConfig;

    move-result-object v7

    .line 2069
    .local v7, "ddConfig":Lcom/android/server/display/DisplayDeviceConfig;
    new-instance v8, Lcom/android/server/display/BrightnessThrottler;

    iget-object v2, p0, Lcom/android/server/display/DisplayPowerController;->mHandler:Lcom/android/server/display/DisplayPowerController$DisplayControllerHandler;

    new-instance v3, Lcom/android/server/display/DisplayPowerController$$ExternalSyntheticLambda11;

    invoke-direct {v3, p0}, Lcom/android/server/display/DisplayPowerController$$ExternalSyntheticLambda11;-><init>(Lcom/android/server/display/DisplayPowerController;)V

    iget-object v4, p0, Lcom/android/server/display/DisplayPowerController;->mUniqueDisplayId:Ljava/lang/String;

    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mLogicalDisplay:Lcom/android/server/display/LogicalDisplay;

    .line 2074
    invoke-virtual {v1}, Lcom/android/server/display/LogicalDisplay;->getDisplayInfoLocked()Landroid/view/DisplayInfo;

    move-result-object v1

    iget-object v5, v1, Landroid/view/DisplayInfo;->thermalBrightnessThrottlingDataId:Ljava/lang/String;

    move-object v1, v8

    move-object v6, v7

    invoke-direct/range {v1 .. v6}, Lcom/android/server/display/BrightnessThrottler;-><init>(Landroid/os/Handler;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/display/DisplayDeviceConfig;)V

    .line 2069
    return-object v8
.end method

.method private createHbmControllerLocked(Lcom/android/server/display/HighBrightnessModeMetadata;Ljava/lang/Runnable;)Lcom/android/server/display/HighBrightnessModeController;
    .registers 23
    .param p1, "hbmMetadata"    # Lcom/android/server/display/HighBrightnessModeMetadata;
    .param p2, "modeChangeCallback"    # Ljava/lang/Runnable;

    .line 2041
    move-object/from16 v1, p0

    iget-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mDisplayDevice:Lcom/android/server/display/DisplayDevice;

    invoke-virtual {v0}, Lcom/android/server/display/DisplayDevice;->getDisplayDeviceConfig()Lcom/android/server/display/DisplayDeviceConfig;

    move-result-object v2

    .line 2042
    .local v2, "ddConfig":Lcom/android/server/display/DisplayDeviceConfig;
    iget-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mDisplayDevice:Lcom/android/server/display/DisplayDevice;

    invoke-virtual {v0}, Lcom/android/server/display/DisplayDevice;->getDisplayTokenLocked()Landroid/os/IBinder;

    move-result-object v16

    .line 2043
    .local v16, "displayToken":Landroid/os/IBinder;
    iget-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mDisplayDevice:Lcom/android/server/display/DisplayDevice;

    invoke-virtual {v0}, Lcom/android/server/display/DisplayDevice;->getUniqueId()Ljava/lang/String;

    move-result-object v17

    .line 2045
    .local v17, "displayUniqueId":Ljava/lang/String;
    if-eqz v2, :cond_1c

    invoke-virtual {v2}, Lcom/android/server/display/DisplayDeviceConfig;->getHighBrightnessModeData()Lcom/android/server/display/DisplayDeviceConfig$HighBrightnessModeData;

    move-result-object v0

    :goto_1a
    move-object v11, v0

    goto :goto_1e

    :cond_1c
    const/4 v0, 0x0

    goto :goto_1a

    .line 2046
    .local v11, "hbmData":Lcom/android/server/display/DisplayDeviceConfig$HighBrightnessModeData;
    :goto_1e
    iget-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mDisplayDevice:Lcom/android/server/display/DisplayDevice;

    invoke-virtual {v0}, Lcom/android/server/display/DisplayDevice;->getDisplayDeviceInfoLocked()Lcom/android/server/display/DisplayDeviceInfo;

    move-result-object v15

    .line 2049
    .local v15, "info":Lcom/android/server/display/DisplayDeviceInfo;
    const/4 v3, 0x0

    .line 2051
    .local v3, "mMinimumBacklight":F
    :try_start_25
    iget-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mContext:Landroid/content/Context;

    const-class v4, Landroid/os/PowerManager;

    invoke-virtual {v0, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 2052
    .local v0, "pm":Landroid/os/PowerManager;
    const/4 v4, 0x0

    invoke-virtual {v0, v4}, Landroid/os/PowerManager;->getBrightnessConstraint(I)F

    move-result v4
    :try_end_34
    .catch Ljava/lang/Exception; {:try_start_25 .. :try_end_34} :catch_37

    move v3, v4

    .line 2056
    .end local v0    # "pm":Landroid/os/PowerManager;
    move v0, v3

    goto :goto_40

    .line 2054
    :catch_37
    move-exception v0

    .line 2055
    .local v0, "e":Ljava/lang/Exception;
    iget-object v4, v1, Lcom/android/server/display/DisplayPowerController;->mTag:Ljava/lang/String;

    const-string v5, "createHbmControllerLocked occur exception "

    invoke-static {v4, v5, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move v0, v3

    .line 2059
    .end local v3    # "mMinimumBacklight":F
    .local v0, "mMinimumBacklight":F
    :goto_40
    iget-object v3, v1, Lcom/android/server/display/DisplayPowerController;->mInjector:Lcom/android/server/display/DisplayPowerController$Injector;

    iget-object v4, v1, Lcom/android/server/display/DisplayPowerController;->mHandler:Lcom/android/server/display/DisplayPowerController$DisplayControllerHandler;

    iget v5, v15, Lcom/android/server/display/DisplayDeviceInfo;->width:I

    iget v6, v15, Lcom/android/server/display/DisplayDeviceInfo;->height:I

    new-instance v12, Lcom/android/server/display/DisplayPowerController$$ExternalSyntheticLambda4;

    invoke-direct {v12, v1}, Lcom/android/server/display/DisplayPowerController$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/display/DisplayPowerController;)V

    iget-object v14, v1, Lcom/android/server/display/DisplayPowerController;->mContext:Landroid/content/Context;

    const/high16 v10, 0x3f800000    # 1.0f

    move-object/from16 v7, v16

    move-object/from16 v8, v17

    move v9, v0

    move-object/from16 v13, p2

    move-object/from16 v18, v14

    move-object/from16 v14, p1

    move-object/from16 v19, v15

    .end local v15    # "info":Lcom/android/server/display/DisplayDeviceInfo;
    .local v19, "info":Lcom/android/server/display/DisplayDeviceInfo;
    move-object/from16 v15, v18

    invoke-virtual/range {v3 .. v15}, Lcom/android/server/display/DisplayPowerController$Injector;->getHighBrightnessModeController(Landroid/os/Handler;IILandroid/os/IBinder;Ljava/lang/String;FFLcom/android/server/display/DisplayDeviceConfig$HighBrightnessModeData;Lcom/android/server/display/HighBrightnessModeController$HdrBrightnessDeviceConfig;Ljava/lang/Runnable;Lcom/android/server/display/HighBrightnessModeMetadata;Landroid/content/Context;)Lcom/android/server/display/HighBrightnessModeController;

    move-result-object v3

    return-object v3
.end method

.method private dumpBrightnessEvents(Ljava/io/PrintWriter;)V
    .registers 7
    .param p1, "pw"    # Ljava/io/PrintWriter;

    .line 2779
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mBrightnessEventRingBuffer:Lcom/android/internal/util/RingBuffer;

    invoke-virtual {v0}, Lcom/android/internal/util/RingBuffer;->size()I

    move-result v0

    .line 2780
    .local v0, "size":I
    const/4 v1, 0x1

    if-ge v0, v1, :cond_f

    .line 2781
    const-string v1, "No Automatic Brightness Adjustments"

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2782
    return-void

    .line 2785
    :cond_f
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Automatic Brightness Adjustments Last "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " Events: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2786
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mBrightnessEventRingBuffer:Lcom/android/internal/util/RingBuffer;

    invoke-virtual {v1}, Lcom/android/internal/util/RingBuffer;->toArray()[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/android/server/display/brightness/BrightnessEvent;

    .line 2787
    .local v1, "eventArray":[Lcom/android/server/display/brightness/BrightnessEvent;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_31
    iget-object v3, p0, Lcom/android/server/display/DisplayPowerController;->mBrightnessEventRingBuffer:Lcom/android/internal/util/RingBuffer;

    invoke-virtual {v3}, Lcom/android/internal/util/RingBuffer;->size()I

    move-result v3

    if-ge v2, v3, :cond_56

    .line 2788
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "  "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v4, v1, v2

    invoke-virtual {v4}, Lcom/android/server/display/brightness/BrightnessEvent;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2787
    add-int/lit8 v2, v2, 0x1

    goto :goto_31

    :cond_56
    nop

    .line 2790
    .end local v2    # "i":I
    return-void
.end method

.method private dumpLocal(Ljava/io/PrintWriter;)V
    .registers 5
    .param p1, "pw"    # Ljava/io/PrintWriter;

    .line 2667
    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    .line 2668
    const-string v0, "Display Power Controller Thread State:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2669
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  mPowerRequest="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mPowerRequest:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2670
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  mBrightnessReason="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mBrightnessReason:Lcom/android/server/display/brightness/BrightnessReason;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2671
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  mAppliedDimming="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/display/DisplayPowerController;->mAppliedDimming:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2672
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  mAppliedThrottling="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/display/DisplayPowerController;->mAppliedThrottling:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2673
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  mDozing="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/display/DisplayPowerController;->mDozing:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2674
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  mSkipRampState="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/display/DisplayPowerController;->mSkipRampState:I

    invoke-static {v1}, Lcom/android/server/display/DisplayPowerController;->skipRampStateToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2675
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  mScreenOnBlockStartRealTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/display/DisplayPowerController;->mScreenOnBlockStartRealTime:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2676
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  mScreenOffBlockStartRealTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/display/DisplayPowerController;->mScreenOffBlockStartRealTime:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2677
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  mPendingScreenOnUnblocker="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mPendingScreenOnUnblocker:Lcom/android/server/display/DisplayPowerController$ScreenOnUnblocker;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2678
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  mPendingScreenOffUnblocker="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mPendingScreenOffUnblocker:Lcom/android/server/display/DisplayPowerController$ScreenOffUnblocker;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2679
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  mPendingScreenOff="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/display/DisplayPowerController;->mPendingScreenOff:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2680
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  mReportedToPolicy="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/display/DisplayPowerController;->mReportedScreenStateToPolicy:I

    .line 2681
    invoke-static {v1}, Lcom/android/server/display/DisplayPowerController;->reportedToPolicyToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2680
    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2682
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  mIsRbcActive="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/display/DisplayPowerController;->mIsRbcActive:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2683
    new-instance v0, Landroid/util/IndentingPrintWriter;

    const-string v1, "    "

    invoke-direct {v0, p1, v1}, Landroid/util/IndentingPrintWriter;-><init>(Ljava/io/Writer;Ljava/lang/String;)V

    .line 2684
    .local v0, "ipw":Landroid/util/IndentingPrintWriter;
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessStrategy:Lcom/android/server/display/brightness/strategy/AutomaticBrightnessStrategy2;

    invoke-virtual {v1, v0}, Lcom/android/server/display/brightness/strategy/AutomaticBrightnessStrategy2;->dump(Ljava/io/PrintWriter;)V

    .line 2686
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mScreenBrightnessRampAnimator:Lcom/android/server/display/RampAnimator$DualRampAnimator;

    if-eqz v1, :cond_158

    .line 2687
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  mScreenBrightnessRampAnimator.isAnimating()="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/display/DisplayPowerController;->mScreenBrightnessRampAnimator:Lcom/android/server/display/RampAnimator$DualRampAnimator;

    .line 2688
    invoke-virtual {v2}, Lcom/android/server/display/RampAnimator$DualRampAnimator;->isAnimating()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2687
    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2691
    :cond_158
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mColorFadeOnAnimator:Landroid/animation/ObjectAnimator;

    if-eqz v1, :cond_176

    .line 2692
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  mColorFadeOnAnimator.isStarted()="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/display/DisplayPowerController;->mColorFadeOnAnimator:Landroid/animation/ObjectAnimator;

    .line 2693
    invoke-virtual {v2}, Landroid/animation/ObjectAnimator;->isStarted()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2692
    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2695
    :cond_176
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mColorFadeOffAnimator:Landroid/animation/ObjectAnimator;

    if-eqz v1, :cond_194

    .line 2696
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  mColorFadeOffAnimator.isStarted()="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/display/DisplayPowerController;->mColorFadeOffAnimator:Landroid/animation/ObjectAnimator;

    .line 2697
    invoke-virtual {v2}, Landroid/animation/ObjectAnimator;->isStarted()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2696
    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2700
    :cond_194
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mPowerState:Lcom/android/server/display/DisplayPowerState;

    if-eqz v1, :cond_19d

    .line 2701
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mPowerState:Lcom/android/server/display/DisplayPowerState;

    invoke-virtual {v1, p1}, Lcom/android/server/display/DisplayPowerState;->dump(Ljava/io/PrintWriter;)V

    .line 2704
    :cond_19d
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessController:Lcom/android/server/display/AutomaticBrightnessController;

    if-eqz v1, :cond_1a9

    .line 2705
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessController:Lcom/android/server/display/AutomaticBrightnessController;

    invoke-virtual {v1, p1}, Lcom/android/server/display/AutomaticBrightnessController;->dump(Ljava/io/PrintWriter;)V

    .line 2706
    invoke-direct {p0, p1}, Lcom/android/server/display/DisplayPowerController;->dumpBrightnessEvents(Ljava/io/PrintWriter;)V

    .line 2709
    :cond_1a9
    invoke-direct {p0, p1}, Lcom/android/server/display/DisplayPowerController;->dumpRbcEvents(Ljava/io/PrintWriter;)V

    .line 2711
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mScreenOffBrightnessSensorController:Lcom/android/server/display/ScreenOffBrightnessSensorController;

    if-eqz v1, :cond_1b5

    .line 2712
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mScreenOffBrightnessSensorController:Lcom/android/server/display/ScreenOffBrightnessSensorController;

    invoke-virtual {v1, p1}, Lcom/android/server/display/ScreenOffBrightnessSensorController;->dump(Ljava/io/PrintWriter;)V

    .line 2715
    :cond_1b5
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mBrightnessRangeController:Lcom/android/server/display/BrightnessRangeController;

    if-eqz v1, :cond_1be

    .line 2716
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mBrightnessRangeController:Lcom/android/server/display/BrightnessRangeController;

    invoke-virtual {v1, p1}, Lcom/android/server/display/BrightnessRangeController;->dump(Ljava/io/PrintWriter;)V

    .line 2719
    :cond_1be
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mBrightnessThrottler:Lcom/android/server/display/BrightnessThrottler;

    if-eqz v1, :cond_1c7

    .line 2720
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mBrightnessThrottler:Lcom/android/server/display/BrightnessThrottler;

    invoke-virtual {v1, p1}, Lcom/android/server/display/BrightnessThrottler;->dump(Ljava/io/PrintWriter;)V

    .line 2723
    :cond_1c7
    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    .line 2724
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayWhiteBalanceController:Lcom/android/server/display/whitebalance/DisplayWhiteBalanceController;

    if-eqz v1, :cond_1d8

    .line 2725
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayWhiteBalanceController:Lcom/android/server/display/whitebalance/DisplayWhiteBalanceController;

    invoke-virtual {v1, p1}, Lcom/android/server/display/whitebalance/DisplayWhiteBalanceController;->dump(Ljava/io/PrintWriter;)V

    .line 2726
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayWhiteBalanceSettings:Lcom/android/server/display/whitebalance/DisplayWhiteBalanceSettings;

    invoke-virtual {v1, p1}, Lcom/android/server/display/whitebalance/DisplayWhiteBalanceSettings;->dump(Ljava/io/PrintWriter;)V

    .line 2729
    :cond_1d8
    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    .line 2731
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mWakelockController:Lcom/android/server/display/WakelockController;

    if-eqz v1, :cond_1e4

    .line 2732
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mWakelockController:Lcom/android/server/display/WakelockController;

    invoke-virtual {v1, p1}, Lcom/android/server/display/WakelockController;->dumpLocal(Ljava/io/PrintWriter;)V

    .line 2735
    :cond_1e4
    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    .line 2736
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayBrightnessController:Lcom/android/server/display/brightness/DisplayBrightnessController;

    if-eqz v1, :cond_1f0

    .line 2737
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayBrightnessController:Lcom/android/server/display/brightness/DisplayBrightnessController;

    invoke-virtual {v1, p1}, Lcom/android/server/display/brightness/DisplayBrightnessController;->dump(Ljava/io/PrintWriter;)V

    .line 2740
    :cond_1f0
    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    .line 2741
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayStateController:Lcom/android/server/display/state/DisplayStateController;

    if-eqz v1, :cond_1fc

    .line 2742
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayStateController:Lcom/android/server/display/state/DisplayStateController;

    invoke-virtual {v1, p1}, Lcom/android/server/display/state/DisplayStateController;->dumpsys(Ljava/io/PrintWriter;)V

    .line 2745
    :cond_1fc
    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    .line 2746
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mBrightnessClamperController:Lcom/android/server/display/brightness/clamper/BrightnessClamperController;

    if-eqz v1, :cond_208

    .line 2747
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mBrightnessClamperController:Lcom/android/server/display/brightness/clamper/BrightnessClamperController;

    invoke-virtual {v1, v0}, Lcom/android/server/display/brightness/clamper/BrightnessClamperController;->dump(Ljava/io/PrintWriter;)V

    .line 2749
    :cond_208
    return-void
.end method

.method private dumpRbcEvents(Ljava/io/PrintWriter;)V
    .registers 7
    .param p1, "pw"    # Ljava/io/PrintWriter;

    .line 2793
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mRbcEventRingBuffer:Lcom/android/internal/util/RingBuffer;

    invoke-virtual {v0}, Lcom/android/internal/util/RingBuffer;->size()I

    move-result v0

    .line 2794
    .local v0, "size":I
    const/4 v1, 0x1

    if-ge v0, v1, :cond_f

    .line 2795
    const-string v1, "No Reduce Bright Colors Adjustments"

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2796
    return-void

    .line 2799
    :cond_f
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Reduce Bright Colors Adjustments Last "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " Events: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2800
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mRbcEventRingBuffer:Lcom/android/internal/util/RingBuffer;

    invoke-virtual {v1}, Lcom/android/internal/util/RingBuffer;->toArray()[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/android/server/display/brightness/BrightnessEvent;

    .line 2801
    .local v1, "eventArray":[Lcom/android/server/display/brightness/BrightnessEvent;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_31
    iget-object v3, p0, Lcom/android/server/display/DisplayPowerController;->mRbcEventRingBuffer:Lcom/android/internal/util/RingBuffer;

    invoke-virtual {v3}, Lcom/android/internal/util/RingBuffer;->size()I

    move-result v3

    if-ge v2, v3, :cond_52

    .line 2802
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "  "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v4, v1, v2

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2801
    add-int/lit8 v2, v2, 0x1

    goto :goto_31

    :cond_52
    nop

    .line 2804
    .end local v2    # "i":I
    return-void
.end method

.method private handleBrightnessModeChange()V
    .registers 5

    .line 2482
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mContext:Landroid/content/Context;

    .line 2483
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 2482
    const-string/jumbo v1, "screen_brightness_mode"

    const/4 v2, 0x0

    const/4 v3, -0x2

    invoke-static {v0, v1, v2, v3}, Landroid/provider/Settings$System;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    move-result v0

    .line 2486
    .local v0, "screenBrightnessModeSetting":I
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessStrategy:Lcom/android/server/display/brightness/strategy/AutomaticBrightnessStrategy2;

    const/4 v3, 0x1

    if-ne v0, v3, :cond_15

    move v2, v3

    :cond_15
    invoke-virtual {v1, v2}, Lcom/android/server/display/brightness/strategy/AutomaticBrightnessStrategy2;->setUseAutoBrightness(Z)V

    .line 2488
    return-void
.end method

.method private handleOnSwitchUser(IIF)V
    .registers 7
    .param p1, "newUserId"    # I
    .param p2, "userSerial"    # I
    .param p3, "newBrightness"    # F

    .line 713
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Switching user newUserId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " userSerial="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " newBrightness="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 715
    invoke-direct {p0}, Lcom/android/server/display/DisplayPowerController;->handleBrightnessModeChange()V

    .line 716
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mBrightnessTracker:Lcom/android/server/display/BrightnessTracker;

    if-eqz v0, :cond_32

    .line 717
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mBrightnessTracker:Lcom/android/server/display/BrightnessTracker;

    invoke-virtual {v0, p1}, Lcom/android/server/display/BrightnessTracker;->onSwitchUser(I)V

    .line 719
    :cond_32
    invoke-virtual {p0, p3, p2}, Lcom/android/server/display/DisplayPowerController;->setBrightness(FI)V

    .line 722
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayBrightnessController:Lcom/android/server/display/brightness/DisplayBrightnessController;

    invoke-virtual {v0, p3}, Lcom/android/server/display/brightness/DisplayBrightnessController;->setAndNotifyCurrentScreenBrightness(F)V

    .line 724
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessController:Lcom/android/server/display/AutomaticBrightnessController;

    if-eqz v0, :cond_43

    .line 725
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessController:Lcom/android/server/display/AutomaticBrightnessController;

    invoke-virtual {v0}, Lcom/android/server/display/AutomaticBrightnessController;->resetShortTermModel()V

    .line 727
    :cond_43
    invoke-direct {p0}, Lcom/android/server/display/DisplayPowerController;->sendUpdatePowerState()V

    .line 728
    return-void
.end method

.method private handleRbcChanged()V
    .registers 5

    .line 670
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessController:Lcom/android/server/display/AutomaticBrightnessController;

    if-nez v0, :cond_5

    .line 671
    return-void

    .line 674
    :cond_5
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mNitsRange:[F

    array-length v0, v0

    new-array v0, v0, [F

    .line 675
    .local v0, "adjustedNits":[F
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_b
    iget-object v2, p0, Lcom/android/server/display/DisplayPowerController;->mNitsRange:[F

    array-length v2, v2

    if-ge v1, v2, :cond_1f

    .line 676
    iget-object v2, p0, Lcom/android/server/display/DisplayPowerController;->mCdsi:Lcom/android/server/display/color/ColorDisplayService$ColorDisplayServiceInternal;

    iget-object v3, p0, Lcom/android/server/display/DisplayPowerController;->mNitsRange:[F

    aget v3, v3, v1

    invoke-virtual {v2, v3}, Lcom/android/server/display/color/ColorDisplayService$ColorDisplayServiceInternal;->getReduceBrightColorsAdjustedBrightnessNits(F)F

    move-result v2

    aput v2, v0, v1

    .line 675
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    :cond_1f
    nop

    .line 678
    .end local v1    # "i":I
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mCdsi:Lcom/android/server/display/color/ColorDisplayService$ColorDisplayServiceInternal;

    invoke-virtual {v1}, Lcom/android/server/display/color/ColorDisplayService$ColorDisplayServiceInternal;->isReduceBrightColorsActivated()Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/server/display/DisplayPowerController;->mIsRbcActive:Z

    .line 679
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessController:Lcom/android/server/display/AutomaticBrightnessController;

    iget-boolean v2, p0, Lcom/android/server/display/DisplayPowerController;->mIsRbcActive:Z

    invoke-virtual {v1, v2, v0}, Lcom/android/server/display/AutomaticBrightnessController;->recalculateSplines(Z[F)V

    .line 680
    return-void
.end method

.method private handleSettingsChange()V
    .registers 3

    .line 2474
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayBrightnessController:Lcom/android/server/display/brightness/DisplayBrightnessController;

    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayBrightnessController:Lcom/android/server/display/brightness/DisplayBrightnessController;

    .line 2476
    invoke-virtual {v1}, Lcom/android/server/display/brightness/DisplayBrightnessController;->getScreenBrightnessSetting()F

    move-result v1

    .line 2475
    invoke-virtual {v0, v1}, Lcom/android/server/display/brightness/DisplayBrightnessController;->setPendingScreenBrightness(F)V

    .line 2477
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessStrategy:Lcom/android/server/display/brightness/strategy/AutomaticBrightnessStrategy2;

    invoke-virtual {v0}, Lcom/android/server/display/brightness/strategy/AutomaticBrightnessStrategy2;->updatePendingAutoBrightnessAdjustments()V

    .line 2478
    invoke-direct {p0}, Lcom/android/server/display/DisplayPowerController;->sendUpdatePowerState()V

    .line 2479
    return-void
.end method

.method private initialize(I)V
    .registers 10
    .param p1, "displayState"    # I

    .line 969
    const/4 v0, 0x2

    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mInjector:Lcom/android/server/display/DisplayPowerController$Injector;

    iget-object v2, p0, Lcom/android/server/display/DisplayPowerController;->mBlanker:Lcom/android/server/display/DisplayBlanker;

    .line 970
    iget-boolean v3, p0, Lcom/android/server/display/DisplayPowerController;->mColorFadeEnabled:Z

    if-eqz v3, :cond_11

    new-instance v3, Lcom/android/server/display/ColorFade;

    iget v4, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayId:I

    invoke-direct {v3, v4}, Lcom/android/server/display/ColorFade;-><init>(I)V

    goto :goto_12

    :cond_11
    const/4 v3, 0x0

    :goto_12
    iget v4, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayId:I

    .line 969
    invoke-virtual {v1, v2, v3, v4, p1}, Lcom/android/server/display/DisplayPowerController$Injector;->getDisplayPowerState(Lcom/android/server/display/DisplayBlanker;Lcom/android/server/display/ColorFade;II)Lcom/android/server/display/DisplayPowerState;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mPowerState:Lcom/android/server/display/DisplayPowerState;

    .line 972
    iget-boolean v1, p0, Lcom/android/server/display/DisplayPowerController;->mColorFadeEnabled:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_59

    .line 973
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mPowerState:Lcom/android/server/display/DisplayPowerState;

    sget-object v3, Lcom/android/server/display/DisplayPowerState;->COLOR_FADE_LEVEL:Landroid/util/FloatProperty;

    new-array v4, v0, [F

    fill-array-data v4, :array_10c

    invoke-static {v1, v3, v4}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mColorFadeOnAnimator:Landroid/animation/ObjectAnimator;

    .line 975
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mColorFadeOnAnimator:Landroid/animation/ObjectAnimator;

    const-wide/16 v3, 0xfa

    invoke-virtual {v1, v3, v4}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 976
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mColorFadeOnAnimator:Landroid/animation/ObjectAnimator;

    iget-object v3, p0, Lcom/android/server/display/DisplayPowerController;->mAnimatorListener:Landroid/animation/Animator$AnimatorListener;

    invoke-virtual {v1, v3}, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 978
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mPowerState:Lcom/android/server/display/DisplayPowerState;

    sget-object v3, Lcom/android/server/display/DisplayPowerState;->COLOR_FADE_LEVEL:Landroid/util/FloatProperty;

    new-array v0, v0, [F

    fill-array-data v0, :array_114

    invoke-static {v1, v3, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mColorFadeOffAnimator:Landroid/animation/ObjectAnimator;

    .line 980
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mColorFadeOffAnimator:Landroid/animation/ObjectAnimator;

    const-wide/16 v3, 0x64

    invoke-virtual {v0, v3, v4}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 981
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mColorFadeOffAnimator:Landroid/animation/ObjectAnimator;

    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mAnimatorListener:Landroid/animation/Animator$AnimatorListener;

    invoke-virtual {v0, v1}, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 985
    :cond_59
    new-instance v0, Lcom/android/server/display/UnisocDisplayPowerController2;

    invoke-direct {v0}, Lcom/android/server/display/UnisocDisplayPowerController2;-><init>()V

    .line 987
    .local v0, "unisocDpc":Lcom/android/server/display/UnisocDisplayPowerController2;
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mInjector:Lcom/android/server/display/DisplayPowerController$Injector;

    iget-object v3, p0, Lcom/android/server/display/DisplayPowerController;->mPowerState:Lcom/android/server/display/DisplayPowerState;

    sget-object v4, Lcom/android/server/display/DisplayPowerState;->SCREEN_BRIGHTNESS_FLOAT:Landroid/util/FloatProperty;

    sget-object v5, Lcom/android/server/display/DisplayPowerState;->SCREEN_SDR_BRIGHTNESS_FLOAT:Landroid/util/FloatProperty;

    invoke-virtual {v1, v3, v4, v5}, Lcom/android/server/display/DisplayPowerController$Injector;->getDualRampAnimator(Lcom/android/server/display/DisplayPowerState;Landroid/util/FloatProperty;Landroid/util/FloatProperty;)Lcom/android/server/display/RampAnimator$DualRampAnimator;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mScreenBrightnessRampAnimator:Lcom/android/server/display/RampAnimator$DualRampAnimator;

    .line 990
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessController:Lcom/android/server/display/AutomaticBrightnessController;

    const/4 v3, 0x1

    const/4 v4, 0x0

    nop

    if-eqz v1, :cond_7d

    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessController:Lcom/android/server/display/AutomaticBrightnessController;

    .line 991
    invoke-virtual {v1}, Lcom/android/server/display/AutomaticBrightnessController;->isInIdleMode()Z

    move-result v1

    if-eqz v1, :cond_7d

    move v1, v3

    goto :goto_7e

    :cond_7d
    move v1, v4

    .line 990
    :goto_7e
    invoke-direct {p0, v1}, Lcom/android/server/display/DisplayPowerController;->setAnimatorRampSpeeds(Z)V

    .line 992
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mScreenBrightnessRampAnimator:Lcom/android/server/display/RampAnimator$DualRampAnimator;

    iget-object v5, p0, Lcom/android/server/display/DisplayPowerController;->mRampAnimatorListener:Lcom/android/server/display/RampAnimator$Listener;

    invoke-virtual {v1, v5}, Lcom/android/server/display/RampAnimator$DualRampAnimator;->setListener(Lcom/android/server/display/RampAnimator$Listener;)V

    .line 994
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mScreenBrightnessRampAnimator:Lcom/android/server/display/RampAnimator$DualRampAnimator;

    invoke-virtual {v1, p0}, Lcom/android/server/display/RampAnimator$DualRampAnimator;->setDisplayPowerController(Lcom/android/server/display/DisplayPowerController;)V

    .line 996
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mScreenBrightnessRampAnimator:Lcom/android/server/display/RampAnimator$DualRampAnimator;

    invoke-virtual {v1, v0}, Lcom/android/server/display/RampAnimator$DualRampAnimator;->setUnisocDisplayPowerController(Lcom/android/server/display/UnisocDisplayPowerController2;)V

    .line 998
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mPowerState:Lcom/android/server/display/DisplayPowerState;

    invoke-virtual {v1}, Lcom/android/server/display/DisplayPowerState;->getScreenState()I

    move-result v1

    invoke-direct {p0, v1, v3}, Lcom/android/server/display/DisplayPowerController;->noteScreenState(II)V

    .line 999
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mPowerState:Lcom/android/server/display/DisplayPowerState;

    invoke-virtual {v1}, Lcom/android/server/display/DisplayPowerState;->getScreenBrightness()F

    move-result v1

    invoke-direct {p0, v1}, Lcom/android/server/display/DisplayPowerController;->noteScreenBrightness(F)V

    .line 1002
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayBrightnessController:Lcom/android/server/display/brightness/DisplayBrightnessController;

    iget-object v3, p0, Lcom/android/server/display/DisplayPowerController;->mPowerState:Lcom/android/server/display/DisplayPowerState;

    .line 1003
    invoke-virtual {v3}, Lcom/android/server/display/DisplayPowerState;->getScreenBrightness()F

    move-result v3

    .line 1002
    invoke-virtual {v1, v3}, Lcom/android/server/display/brightness/DisplayBrightnessController;->convertToAdjustedNits(F)F

    move-result v1

    .line 1004
    .local v1, "brightness":F
    iget-object v3, p0, Lcom/android/server/display/DisplayPowerController;->mBrightnessTracker:Lcom/android/server/display/BrightnessTracker;

    if-eqz v3, :cond_bd

    cmpl-float v2, v1, v2

    if-ltz v2, :cond_bd

    .line 1005
    iget-object v2, p0, Lcom/android/server/display/DisplayPowerController;->mBrightnessTracker:Lcom/android/server/display/BrightnessTracker;

    invoke-virtual {v2, v1}, Lcom/android/server/display/BrightnessTracker;->start(F)V

    .line 1008
    :cond_bd
    new-instance v2, Lcom/android/server/display/DisplayPowerController$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lcom/android/server/display/DisplayPowerController$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/display/DisplayPowerController;)V

    .line 1012
    .local v2, "brightnessSettingListener":Lcom/android/server/display/BrightnessSetting$BrightnessSettingListener;
    iget-object v3, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayBrightnessController:Lcom/android/server/display/brightness/DisplayBrightnessController;

    .line 1013
    invoke-virtual {v3, v2}, Lcom/android/server/display/brightness/DisplayBrightnessController;->registerBrightnessSettingChangeListener(Lcom/android/server/display/BrightnessSetting$BrightnessSettingListener;)V

    .line 1015
    iget-object v3, p0, Lcom/android/server/display/DisplayPowerController;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    .line 1016
    const-string/jumbo v5, "screen_auto_brightness_adj"

    invoke-static {v5}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    iget-object v6, p0, Lcom/android/server/display/DisplayPowerController;->mSettingsObserver:Lcom/android/server/display/DisplayPowerController$SettingsObserver;

    .line 1015
    const/4 v7, -0x1

    invoke-virtual {v3, v5, v4, v6, v7}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;I)V

    .line 1018
    iget-object v3, p0, Lcom/android/server/display/DisplayPowerController;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    .line 1019
    const-string/jumbo v5, "screen_brightness_mode"

    invoke-static {v5}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    iget-object v6, p0, Lcom/android/server/display/DisplayPowerController;->mSettingsObserver:Lcom/android/server/display/DisplayPowerController$SettingsObserver;

    .line 1018
    invoke-virtual {v3, v5, v4, v6, v7}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;I)V

    .line 1021
    iget-object v3, p0, Lcom/android/server/display/DisplayPowerController;->mFlags:Lcom/android/server/display/feature/DisplayManagerFlags;

    invoke-virtual {v3}, Lcom/android/server/display/feature/DisplayManagerFlags;->areAutoBrightnessModesEnabled()Z

    move-result v3

    if-eqz v3, :cond_107

    .line 1022
    iget-object v3, p0, Lcom/android/server/display/DisplayPowerController;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    .line 1023
    const-string/jumbo v5, "screen_brightness_for_als"

    invoke-static {v5}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    iget-object v6, p0, Lcom/android/server/display/DisplayPowerController;->mSettingsObserver:Lcom/android/server/display/DisplayPowerController$SettingsObserver;

    .line 1022
    const/4 v7, -0x2

    invoke-virtual {v3, v5, v4, v6, v7}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;I)V

    .line 1026
    :cond_107
    invoke-direct {p0}, Lcom/android/server/display/DisplayPowerController;->handleBrightnessModeChange()V

    .line 1027
    return-void

    nop

    :array_10c
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_114
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method

.method private synthetic lambda$blockScreenOnByDisplayOffload$8(Landroid/hardware/display/DisplayManagerInternal$DisplayOffloadSession;)V
    .registers 2
    .param p1, "displayOffloadSession"    # Landroid/hardware/display/DisplayManagerInternal$DisplayOffloadSession;

    .line 2125
    invoke-direct {p0, p1}, Lcom/android/server/display/DisplayPowerController;->onDisplayOffloadUnblockScreenOn(Landroid/hardware/display/DisplayManagerInternal$DisplayOffloadSession;)V

    return-void
.end method

.method private static synthetic lambda$clearDisplayBrightnessFollowersLocked$10(Lcom/android/server/display/DisplayPowerControllerInterface;)V
    .registers 5
    .param p0, "follower"    # Lcom/android/server/display/DisplayPowerControllerInterface;

    .line 2612
    const/4 v0, 0x0

    const/4 v1, 0x0

    const/high16 v2, 0x7fc00000    # Float.NaN

    const/high16 v3, -0x40800000    # -1.0f

    invoke-interface {p0, v2, v3, v0, v1}, Lcom/android/server/display/DisplayPowerControllerInterface;->setBrightnessToFollow(FFFZ)V

    return-void
.end method

.method private synthetic lambda$createBrightnessThrottlerLocked$7()V
    .registers 1

    .line 2071
    invoke-direct {p0}, Lcom/android/server/display/DisplayPowerController;->sendUpdatePowerState()V

    .line 2072
    invoke-virtual {p0}, Lcom/android/server/display/DisplayPowerController;->postBrightnessChangeRunnable()V

    .line 2073
    return-void
.end method

.method private synthetic lambda$createHbmControllerLocked$6(FF)F
    .registers 4
    .param p1, "sdrBrightness"    # F
    .param p2, "maxDesiredHdrSdrRatio"    # F

    .line 2062
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayDeviceConfig:Lcom/android/server/display/DisplayDeviceConfig;

    invoke-virtual {v0, p1, p2}, Lcom/android/server/display/DisplayDeviceConfig;->getHdrBrightnessFromSdr(FF)F

    move-result v0

    return v0
.end method

.method private synthetic lambda$dump$11(Ljava/io/PrintWriter;)V
    .registers 2
    .param p1, "pw"    # Ljava/io/PrintWriter;

    .line 2663
    invoke-direct {p0, p1}, Lcom/android/server/display/DisplayPowerController;->dumpLocal(Ljava/io/PrintWriter;)V

    return-void
.end method

.method private synthetic lambda$initialize$5(F)V
    .registers 6
    .param p1, "brightnessValue"    # F

    .line 1009
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mHandler:Lcom/android/server/display/DisplayPowerController$DisplayControllerHandler;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const/16 v2, 0x8

    invoke-virtual {v0, v2, v1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 1010
    .local v0, "msg":Landroid/os/Message;
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mHandler:Lcom/android/server/display/DisplayPowerController$DisplayControllerHandler;

    iget-object v2, p0, Lcom/android/server/display/DisplayPowerController;->mClock:Lcom/android/server/display/DisplayPowerController$Clock;

    invoke-interface {v2}, Lcom/android/server/display/DisplayPowerController$Clock;->uptimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->sendMessageAtTime(Landroid/os/Message;J)Z

    .line 1011
    return-void
.end method

.method private synthetic lambda$new$0()V
    .registers 1

    .line 522
    invoke-direct {p0}, Lcom/android/server/display/DisplayPowerController;->updatePowerState()V

    return-void
.end method

.method private synthetic lambda$new$1()V
    .registers 2

    .line 562
    invoke-direct {p0}, Lcom/android/server/display/DisplayPowerController;->sendUpdatePowerState()V

    .line 563
    invoke-virtual {p0}, Lcom/android/server/display/DisplayPowerController;->postBrightnessChangeRunnable()V

    .line 565
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessController:Lcom/android/server/display/AutomaticBrightnessController;

    if-eqz v0, :cond_f

    .line 566
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessController:Lcom/android/server/display/AutomaticBrightnessController;

    invoke-virtual {v0}, Lcom/android/server/display/AutomaticBrightnessController;->update()V

    .line 568
    :cond_f
    return-void
.end method

.method private synthetic lambda$new$2()V
    .registers 1

    .line 582
    invoke-virtual {p0}, Lcom/android/server/display/DisplayPowerController;->postBrightnessChangeRunnable()V

    return-void
.end method

.method private synthetic lambda$onDisplayChanged$4(ZZLcom/android/server/display/DisplayDevice;Ljava/lang/String;Lcom/android/server/display/DisplayDeviceConfig;Ljava/lang/String;Landroid/os/IBinder;Lcom/android/server/display/DisplayDeviceInfo;Lcom/android/server/display/HighBrightnessModeMetadata;ZLjava/lang/String;)V
    .registers 28
    .param p1, "isEnabled"    # Z
    .param p2, "isInTransition"    # Z
    .param p3, "device"    # Lcom/android/server/display/DisplayDevice;
    .param p4, "uniqueId"    # Ljava/lang/String;
    .param p5, "config"    # Lcom/android/server/display/DisplayDeviceConfig;
    .param p6, "thermalBrightnessThrottlingDataId"    # Ljava/lang/String;
    .param p7, "token"    # Landroid/os/IBinder;
    .param p8, "info"    # Lcom/android/server/display/DisplayDeviceInfo;
    .param p9, "hbmMetadata"    # Lcom/android/server/display/HighBrightnessModeMetadata;
    .param p10, "isDisplayInternal"    # Z
    .param p11, "powerThrottlingDataId"    # Ljava/lang/String;

    .line 863
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    const/4 v7, 0x0

    .line 865
    .local v7, "changed":Z
    iget-boolean v8, v0, Lcom/android/server/display/DisplayPowerController;->mIsEnabled:Z

    if-ne v8, v1, :cond_17

    iget-boolean v8, v0, Lcom/android/server/display/DisplayPowerController;->mIsInTransition:Z

    if-eq v8, v2, :cond_1c

    .line 866
    :cond_17
    const/4 v7, 0x1

    .line 867
    iput-boolean v1, v0, Lcom/android/server/display/DisplayPowerController;->mIsEnabled:Z

    .line 868
    iput-boolean v2, v0, Lcom/android/server/display/DisplayPowerController;->mIsInTransition:Z

    .line 871
    :cond_1c
    iget-object v8, v0, Lcom/android/server/display/DisplayPowerController;->mDisplayDevice:Lcom/android/server/display/DisplayDevice;

    if-eq v8, v3, :cond_45

    .line 872
    const/4 v7, 0x1

    .line 873
    iput-object v3, v0, Lcom/android/server/display/DisplayPowerController;->mDisplayDevice:Lcom/android/server/display/DisplayDevice;

    .line 874
    iput-object v4, v0, Lcom/android/server/display/DisplayPowerController;->mUniqueDisplayId:Ljava/lang/String;

    .line 875
    iget-object v8, v0, Lcom/android/server/display/DisplayPowerController;->mUniqueDisplayId:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/Object;->hashCode()I

    move-result v8

    iput v8, v0, Lcom/android/server/display/DisplayPowerController;->mDisplayStatsId:I

    .line 876
    iput-object v5, v0, Lcom/android/server/display/DisplayPowerController;->mDisplayDeviceConfig:Lcom/android/server/display/DisplayDeviceConfig;

    .line 877
    iput-object v6, v0, Lcom/android/server/display/DisplayPowerController;->mThermalBrightnessThrottlingDataId:Ljava/lang/String;

    .line 878
    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    invoke-direct {v0, v8, v9, v10}, Lcom/android/server/display/DisplayPowerController;->loadFromDisplayDeviceConfig(Landroid/os/IBinder;Lcom/android/server/display/DisplayDeviceInfo;Lcom/android/server/display/HighBrightnessModeMetadata;)V

    .line 879
    iget-object v11, v0, Lcom/android/server/display/DisplayPowerController;->mDisplayPowerProximityStateController:Lcom/android/server/display/DisplayPowerProximityStateController;

    invoke-virtual {v11, v5}, Lcom/android/server/display/DisplayPowerProximityStateController;->notifyDisplayDeviceChanged(Lcom/android/server/display/DisplayDeviceConfig;)V

    .line 884
    iget-object v11, v0, Lcom/android/server/display/DisplayPowerController;->mPowerState:Lcom/android/server/display/DisplayPowerState;

    invoke-virtual {v11}, Lcom/android/server/display/DisplayPowerState;->resetScreenState()V

    goto :goto_67

    .line 885
    :cond_45
    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    iget-object v11, v0, Lcom/android/server/display/DisplayPowerController;->mThermalBrightnessThrottlingDataId:Ljava/lang/String;

    invoke-static {v11, v6}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_67

    .line 887
    const/4 v7, 0x1

    .line 888
    iput-object v6, v0, Lcom/android/server/display/DisplayPowerController;->mThermalBrightnessThrottlingDataId:Ljava/lang/String;

    .line 889
    iget-object v11, v0, Lcom/android/server/display/DisplayPowerController;->mBrightnessThrottler:Lcom/android/server/display/BrightnessThrottler;

    .line 890
    invoke-virtual/range {p5 .. p5}, Lcom/android/server/display/DisplayDeviceConfig;->getThermalBrightnessThrottlingDataMapByThrottlingId()Ljava/util/Map;

    move-result-object v12

    .line 891
    invoke-virtual/range {p5 .. p5}, Lcom/android/server/display/DisplayDeviceConfig;->getTempSensor()Lcom/android/server/display/config/SensorData;

    move-result-object v13

    iget-object v14, v0, Lcom/android/server/display/DisplayPowerController;->mThermalBrightnessThrottlingDataId:Ljava/lang/String;

    iget-object v15, v0, Lcom/android/server/display/DisplayPowerController;->mUniqueDisplayId:Ljava/lang/String;

    .line 889
    invoke-virtual {v11, v12, v13, v14, v15}, Lcom/android/server/display/BrightnessThrottler;->loadThermalBrightnessThrottlingDataFromDisplayDeviceConfig(Ljava/util/Map;Lcom/android/server/display/config/SensorData;Ljava/lang/String;Ljava/lang/String;)V

    .line 896
    :cond_67
    :goto_67
    move/from16 v11, p10

    iput-boolean v11, v0, Lcom/android/server/display/DisplayPowerController;->mIsDisplayInternal:Z

    .line 901
    iget-object v12, v0, Lcom/android/server/display/DisplayPowerController;->mBrightnessClamperController:Lcom/android/server/display/brightness/clamper/BrightnessClamperController;

    new-instance v13, Lcom/android/server/display/brightness/clamper/BrightnessClamperController$DisplayDeviceData;

    move-object/from16 v14, p11

    invoke-direct {v13, v4, v6, v14, v5}, Lcom/android/server/display/brightness/clamper/BrightnessClamperController$DisplayDeviceData;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/display/DisplayDeviceConfig;)V

    invoke-virtual {v12, v13}, Lcom/android/server/display/brightness/clamper/BrightnessClamperController;->onDisplayChanged(Lcom/android/server/display/brightness/clamper/BrightnessClamperController$DisplayDeviceData;)V

    .line 905
    if-eqz v7, :cond_7c

    .line 906
    invoke-direct/range {p0 .. p0}, Lcom/android/server/display/DisplayPowerController;->updatePowerState()V

    .line 908
    :cond_7c
    return-void
.end method

.method private synthetic lambda$overrideDozeScreenState$3(II)V
    .registers 4
    .param p1, "displayState"    # I
    .param p2, "reason"    # I

    .line 804
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayOffloadSession:Landroid/hardware/display/DisplayManagerInternal$DisplayOffloadSession;

    if-eqz v0, :cond_16

    .line 805
    invoke-static {p1}, Landroid/hardware/display/DisplayManagerInternal$DisplayOffloadSession;->isSupportedOffloadState(I)Z

    move-result v0

    if-nez v0, :cond_d

    if-eqz p1, :cond_d

    goto :goto_16

    .line 809
    :cond_d
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayStateController:Lcom/android/server/display/state/DisplayStateController;

    invoke-virtual {v0, p1, p2}, Lcom/android/server/display/state/DisplayStateController;->overrideDozeScreenState(II)V

    .line 810
    invoke-direct {p0}, Lcom/android/server/display/DisplayPowerController;->updatePowerState()V

    .line 811
    return-void

    .line 807
    :cond_16
    :goto_16
    return-void
.end method

.method private static synthetic lambda$removeDisplayBrightnessFollower$9(Lcom/android/server/display/DisplayPowerControllerInterface;)V
    .registers 5
    .param p0, "follower"    # Lcom/android/server/display/DisplayPowerControllerInterface;

    .line 2602
    const/4 v0, 0x0

    const/4 v1, 0x0

    const/high16 v2, 0x7fc00000    # Float.NaN

    const/high16 v3, -0x40800000    # -1.0f

    invoke-interface {p0, v2, v3, v0, v1}, Lcom/android/server/display/DisplayPowerControllerInterface;->setBrightnessToFollow(FFFZ)V

    return-void
.end method

.method private loadAmbientLightSensor()V
    .registers 4

    .line 2259
    iget v0, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayId:I

    if-nez v0, :cond_6

    .line 2260
    const/4 v0, 0x5

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    .line 2261
    .local v0, "fallbackType":I
    :goto_7
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mSensorManager:Landroid/hardware/SensorManager;

    iget-object v2, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayDeviceConfig:Lcom/android/server/display/DisplayDeviceConfig;

    .line 2262
    invoke-virtual {v2}, Lcom/android/server/display/DisplayDeviceConfig;->getAmbientLightSensor()Lcom/android/server/display/config/SensorData;

    move-result-object v2

    .line 2261
    invoke-static {v1, v2, v0}, Lcom/android/server/display/utils/SensorUtils;->findSensor(Landroid/hardware/SensorManager;Lcom/android/server/display/config/SensorData;I)Landroid/hardware/Sensor;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mLightSensor:Landroid/hardware/Sensor;

    .line 2263
    return-void
.end method

.method private loadBrightnessRampRates()V
    .registers 3

    .line 1165
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayDeviceConfig:Lcom/android/server/display/DisplayDeviceConfig;

    invoke-virtual {v0}, Lcom/android/server/display/DisplayDeviceConfig;->getBrightnessRampFastDecrease()F

    move-result v0

    iput v0, p0, Lcom/android/server/display/DisplayPowerController;->mBrightnessRampRateFastDecrease:F

    .line 1166
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayDeviceConfig:Lcom/android/server/display/DisplayDeviceConfig;

    invoke-virtual {v0}, Lcom/android/server/display/DisplayDeviceConfig;->getBrightnessRampFastIncrease()F

    move-result v0

    iput v0, p0, Lcom/android/server/display/DisplayPowerController;->mBrightnessRampRateFastIncrease:F

    .line 1167
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayDeviceConfig:Lcom/android/server/display/DisplayDeviceConfig;

    invoke-virtual {v0}, Lcom/android/server/display/DisplayDeviceConfig;->getBrightnessRampSlowDecrease()F

    move-result v0

    iput v0, p0, Lcom/android/server/display/DisplayPowerController;->mBrightnessRampRateSlowDecrease:F

    .line 1168
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayDeviceConfig:Lcom/android/server/display/DisplayDeviceConfig;

    invoke-virtual {v0}, Lcom/android/server/display/DisplayDeviceConfig;->getBrightnessRampSlowIncrease()F

    move-result v0

    iput v0, p0, Lcom/android/server/display/DisplayPowerController;->mBrightnessRampRateSlowIncrease:F

    .line 1169
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayDeviceConfig:Lcom/android/server/display/DisplayDeviceConfig;

    .line 1170
    invoke-virtual {v0}, Lcom/android/server/display/DisplayDeviceConfig;->getBrightnessRampSlowDecreaseIdle()F

    move-result v0

    iput v0, p0, Lcom/android/server/display/DisplayPowerController;->mBrightnessRampRateSlowDecreaseIdle:F

    .line 1171
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayDeviceConfig:Lcom/android/server/display/DisplayDeviceConfig;

    .line 1172
    invoke-virtual {v0}, Lcom/android/server/display/DisplayDeviceConfig;->getBrightnessRampSlowIncreaseIdle()F

    move-result v0

    iput v0, p0, Lcom/android/server/display/DisplayPowerController;->mBrightnessRampRateSlowIncreaseIdle:F

    .line 1173
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayDeviceConfig:Lcom/android/server/display/DisplayDeviceConfig;

    .line 1174
    invoke-virtual {v0}, Lcom/android/server/display/DisplayDeviceConfig;->getBrightnessRampDecreaseMaxMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/display/DisplayPowerController;->mBrightnessRampDecreaseMaxTimeMillis:J

    .line 1175
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayDeviceConfig:Lcom/android/server/display/DisplayDeviceConfig;

    .line 1176
    invoke-virtual {v0}, Lcom/android/server/display/DisplayDeviceConfig;->getBrightnessRampIncreaseMaxMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/display/DisplayPowerController;->mBrightnessRampIncreaseMaxTimeMillis:J

    .line 1177
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayDeviceConfig:Lcom/android/server/display/DisplayDeviceConfig;

    .line 1178
    invoke-virtual {v0}, Lcom/android/server/display/DisplayDeviceConfig;->getBrightnessRampDecreaseMaxIdleMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/display/DisplayPowerController;->mBrightnessRampDecreaseMaxTimeIdleMillis:J

    .line 1179
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayDeviceConfig:Lcom/android/server/display/DisplayDeviceConfig;

    .line 1180
    invoke-virtual {v0}, Lcom/android/server/display/DisplayDeviceConfig;->getBrightnessRampIncreaseMaxIdleMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/display/DisplayPowerController;->mBrightnessRampIncreaseMaxTimeIdleMillis:J

    .line 1181
    return-void
.end method

.method private loadFromDisplayDeviceConfig(Landroid/os/IBinder;Lcom/android/server/display/DisplayDeviceInfo;Lcom/android/server/display/HighBrightnessModeMetadata;)V
    .registers 9
    .param p1, "token"    # Landroid/os/IBinder;
    .param p2, "info"    # Lcom/android/server/display/DisplayDeviceInfo;
    .param p3, "hbmMetadata"    # Lcom/android/server/display/HighBrightnessModeMetadata;

    .line 940
    invoke-direct {p0}, Lcom/android/server/display/DisplayPowerController;->loadBrightnessRampRates()V

    .line 941
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/display/DisplayPowerController;->loadNitsRange(Landroid/content/res/Resources;)V

    .line 942
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mHandler:Lcom/android/server/display/DisplayPowerController$DisplayControllerHandler;

    invoke-direct {p0, v0, v1}, Lcom/android/server/display/DisplayPowerController;->setUpAutoBrightness(Landroid/content/Context;Landroid/os/Handler;)V

    .line 943
    invoke-direct {p0}, Lcom/android/server/display/DisplayPowerController;->reloadReduceBrightColours()V

    .line 944
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/server/display/DisplayPowerController;->setAnimatorRampSpeeds(Z)V

    .line 946
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mBrightnessRangeController:Lcom/android/server/display/BrightnessRangeController;

    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayDeviceConfig:Lcom/android/server/display/DisplayDeviceConfig;

    invoke-virtual {v0, p3, p1, p2, v1}, Lcom/android/server/display/BrightnessRangeController;->loadFromConfig(Lcom/android/server/display/HighBrightnessModeMetadata;Landroid/os/IBinder;Lcom/android/server/display/DisplayDeviceInfo;Lcom/android/server/display/DisplayDeviceConfig;)V

    .line 947
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mBrightnessThrottler:Lcom/android/server/display/BrightnessThrottler;

    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayDeviceConfig:Lcom/android/server/display/DisplayDeviceConfig;

    .line 948
    invoke-virtual {v1}, Lcom/android/server/display/DisplayDeviceConfig;->getThermalBrightnessThrottlingDataMapByThrottlingId()Ljava/util/Map;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayDeviceConfig:Lcom/android/server/display/DisplayDeviceConfig;

    .line 949
    invoke-virtual {v2}, Lcom/android/server/display/DisplayDeviceConfig;->getTempSensor()Lcom/android/server/display/config/SensorData;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/display/DisplayPowerController;->mThermalBrightnessThrottlingDataId:Ljava/lang/String;

    iget-object v4, p0, Lcom/android/server/display/DisplayPowerController;->mUniqueDisplayId:Ljava/lang/String;

    .line 947
    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/android/server/display/BrightnessThrottler;->loadThermalBrightnessThrottlingDataFromDisplayDeviceConfig(Ljava/util/Map;Lcom/android/server/display/config/SensorData;Ljava/lang/String;Ljava/lang/String;)V

    .line 951
    return-void
.end method

.method private loadNitsRange(Landroid/content/res/Resources;)V
    .registers 4
    .param p1, "resources"    # Landroid/content/res/Resources;

    .line 1184
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayDeviceConfig:Lcom/android/server/display/DisplayDeviceConfig;

    if-eqz v0, :cond_15

    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayDeviceConfig:Lcom/android/server/display/DisplayDeviceConfig;

    invoke-virtual {v0}, Lcom/android/server/display/DisplayDeviceConfig;->getNits()[F

    move-result-object v0

    if-eqz v0, :cond_15

    .line 1185
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayDeviceConfig:Lcom/android/server/display/DisplayDeviceConfig;

    invoke-virtual {v0}, Lcom/android/server/display/DisplayDeviceConfig;->getNits()[F

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mNitsRange:[F

    goto :goto_2a

    .line 1187
    :cond_15
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mTag:Ljava/lang/String;

    const-string v1, "Screen brightness nits configuration is unavailable; falling back"

    invoke-static {v0, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1188
    nop

    .line 1189
    const v0, 0x10700bf

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->obtainTypedArray(I)Landroid/content/res/TypedArray;

    move-result-object v0

    .line 1188
    invoke-static {v0}, Lcom/android/server/display/BrightnessMappingStrategy;->getFloatArray(Landroid/content/res/TypedArray;)[F

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mNitsRange:[F

    .line 1191
    :goto_2a
    return-void
.end method

.method private loadScreenOffBrightnessSensor()V
    .registers 4

    .line 2266
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mSensorManager:Landroid/hardware/SensorManager;

    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayDeviceConfig:Lcom/android/server/display/DisplayDeviceConfig;

    .line 2267
    invoke-virtual {v1}, Lcom/android/server/display/DisplayDeviceConfig;->getScreenOffBrightnessSensor()Lcom/android/server/display/config/SensorData;

    move-result-object v1

    .line 2266
    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/android/server/display/utils/SensorUtils;->findSensor(Landroid/hardware/SensorManager;Lcom/android/server/display/config/SensorData;I)Landroid/hardware/Sensor;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mScreenOffBrightnessSensor:Landroid/hardware/Sensor;

    .line 2268
    return-void
.end method

.method private logBrightnessEvent(Lcom/android/server/display/brightness/BrightnessEvent;F)V
    .registers 35
    .param p1, "event"    # Lcom/android/server/display/brightness/BrightnessEvent;
    .param p2, "unmodifiedBrightness"    # F

    .line 2928
    move-object/from16 v0, p0

    invoke-virtual/range {p1 .. p1}, Lcom/android/server/display/brightness/BrightnessEvent;->getReason()Lcom/android/server/display/brightness/BrightnessReason;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/display/brightness/BrightnessReason;->getModifier()I

    move-result v1

    .line 2929
    .local v1, "modifier":I
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/display/brightness/BrightnessEvent;->getFlags()I

    move-result v2

    .line 2932
    .local v2, "flags":I
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/display/brightness/BrightnessEvent;->getHbmMax()F

    move-result v3

    cmpl-float v3, p2, v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-nez v3, :cond_1b

    move/from16 v20, v5

    goto :goto_1d

    :cond_1b
    move/from16 v20, v4

    .line 2933
    .local v20, "brightnessIsMax":Z
    :goto_1d
    iget-object v3, v0, Lcom/android/server/display/DisplayPowerController;->mDisplayBrightnessController:Lcom/android/server/display/brightness/DisplayBrightnessController;

    .line 2934
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/display/brightness/BrightnessEvent;->getBrightness()F

    move-result v6

    invoke-virtual {v3, v6}, Lcom/android/server/display/brightness/DisplayBrightnessController;->convertToAdjustedNits(F)F

    move-result v3

    .line 2935
    .local v3, "brightnessInNits":F
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/display/brightness/BrightnessEvent;->isLowPowerModeSet()Z

    move-result v6

    const/high16 v7, -0x40800000    # -1.0f

    if-eqz v6, :cond_35

    invoke-virtual/range {p1 .. p1}, Lcom/android/server/display/brightness/BrightnessEvent;->getPowerFactor()F

    move-result v6

    move v12, v6

    goto :goto_36

    :cond_35
    move v12, v7

    .line 2936
    .local v12, "appliedLowPowerMode":F
    :goto_36
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/display/brightness/BrightnessEvent;->isRbcEnabled()Z

    move-result v6

    if-eqz v6, :cond_42

    invoke-virtual/range {p1 .. p1}, Lcom/android/server/display/brightness/BrightnessEvent;->getRbcStrength()I

    move-result v6

    :goto_40
    move v13, v6

    goto :goto_44

    :cond_42
    const/4 v6, -0x1

    goto :goto_40

    .line 2938
    .local v13, "appliedRbcStrength":I
    :goto_44
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/display/brightness/BrightnessEvent;->getHbmMode()I

    move-result v6

    if-nez v6, :cond_4c

    .line 2939
    move v14, v7

    goto :goto_57

    :cond_4c
    iget-object v6, v0, Lcom/android/server/display/DisplayPowerController;->mDisplayBrightnessController:Lcom/android/server/display/brightness/DisplayBrightnessController;

    invoke-virtual/range {p1 .. p1}, Lcom/android/server/display/brightness/BrightnessEvent;->getHbmMax()F

    move-result v8

    invoke-virtual {v6, v8}, Lcom/android/server/display/brightness/DisplayBrightnessController;->convertToAdjustedNits(F)F

    move-result v6

    move v14, v6

    .line 2942
    .local v14, "appliedHbmMaxNits":F
    :goto_57
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/display/brightness/BrightnessEvent;->getThermalMax()F

    move-result v6

    const/high16 v8, 0x3f800000    # 1.0f

    cmpl-float v6, v6, v8

    if-nez v6, :cond_63

    .line 2943
    move v15, v7

    goto :goto_6e

    :cond_63
    iget-object v6, v0, Lcom/android/server/display/DisplayPowerController;->mDisplayBrightnessController:Lcom/android/server/display/brightness/DisplayBrightnessController;

    invoke-virtual/range {p1 .. p1}, Lcom/android/server/display/brightness/BrightnessEvent;->getThermalMax()F

    move-result v7

    invoke-virtual {v6, v7}, Lcom/android/server/display/brightness/DisplayBrightnessController;->convertToAdjustedNits(F)F

    move-result v6

    move v15, v6

    .line 2944
    .local v15, "appliedThermalCapNits":F
    :goto_6e
    iget-boolean v6, v0, Lcom/android/server/display/DisplayPowerController;->mIsDisplayInternal:Z

    if-eqz v6, :cond_106

    .line 2945
    iget-object v6, v0, Lcom/android/server/display/DisplayPowerController;->mDisplayBrightnessController:Lcom/android/server/display/brightness/DisplayBrightnessController;

    .line 2947
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/display/brightness/BrightnessEvent;->getInitialBrightness()F

    move-result v7

    invoke-virtual {v6, v7}, Lcom/android/server/display/brightness/DisplayBrightnessController;->convertToAdjustedNits(F)F

    move-result v7

    .line 2949
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/display/brightness/BrightnessEvent;->getLux()F

    move-result v9

    .line 2950
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/display/brightness/BrightnessEvent;->getPhysicalDisplayId()Ljava/lang/String;

    move-result-object v10

    .line 2951
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/display/brightness/BrightnessEvent;->wasShortTermModelActive()Z

    move-result v11

    .line 2956
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/display/brightness/BrightnessEvent;->isAutomaticBrightnessEnabled()Z

    move-result v16

    .line 2958
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/display/brightness/BrightnessEvent;->getReason()Lcom/android/server/display/brightness/BrightnessReason;

    move-result-object v6

    invoke-virtual {v6}, Lcom/android/server/display/brightness/BrightnessReason;->getReason()I

    move-result v6

    invoke-direct {v0, v6}, Lcom/android/server/display/DisplayPowerController;->convertBrightnessReasonToStatsEnum(I)I

    move-result v18

    .line 2959
    invoke-direct {v0, v3}, Lcom/android/server/display/DisplayPowerController;->nitsToRangeIndex(F)I

    move-result v19

    .line 2961
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/display/brightness/BrightnessEvent;->getHbmMode()I

    move-result v6

    if-ne v6, v5, :cond_a5

    move/from16 v21, v5

    goto :goto_a7

    :cond_a5
    move/from16 v21, v4

    .line 2962
    :goto_a7
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/display/brightness/BrightnessEvent;->getHbmMode()I

    move-result v6

    const/4 v8, 0x2

    if-ne v6, v8, :cond_b1

    move/from16 v22, v5

    goto :goto_b3

    :cond_b1
    move/from16 v22, v4

    :goto_b3
    and-int/lit8 v6, v1, 0x2

    if-lez v6, :cond_ba

    move/from16 v23, v5

    goto :goto_bc

    :cond_ba
    move/from16 v23, v4

    :goto_bc
    iget-object v6, v0, Lcom/android/server/display/DisplayPowerController;->mBrightnessClamperController:Lcom/android/server/display/brightness/clamper/BrightnessClamperController;

    .line 2964
    invoke-virtual {v6}, Lcom/android/server/display/brightness/clamper/BrightnessClamperController;->getBrightnessMaxReason()I

    move-result v24

    and-int/lit8 v6, v1, 0x1

    if-lez v6, :cond_c9

    move/from16 v25, v5

    goto :goto_cb

    :cond_c9
    move/from16 v25, v4

    .line 2967
    :goto_cb
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/display/brightness/BrightnessEvent;->isRbcEnabled()Z

    move-result v26

    and-int/lit8 v6, v2, 0x2

    if-lez v6, :cond_d6

    move/from16 v27, v5

    goto :goto_d8

    :cond_d6
    move/from16 v27, v4

    :goto_d8
    and-int/lit8 v6, v2, 0x4

    if-lez v6, :cond_df

    move/from16 v28, v5

    goto :goto_e1

    :cond_df
    move/from16 v28, v4

    :goto_e1
    and-int/lit8 v6, v2, 0x8

    if-lez v6, :cond_e8

    move/from16 v29, v5

    goto :goto_ea

    :cond_e8
    move/from16 v29, v4

    .line 2971
    :goto_ea
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/display/brightness/BrightnessEvent;->getAutoBrightnessMode()I

    move-result v6

    if-ne v6, v5, :cond_f3

    move/from16 v30, v5

    goto :goto_f5

    :cond_f3
    move/from16 v30, v4

    :goto_f5
    and-int/lit8 v6, v2, 0x20

    if-lez v6, :cond_fc

    move/from16 v31, v5

    goto :goto_fe

    :cond_fc
    move/from16 v31, v4

    .line 2945
    :goto_fe
    const/16 v6, 0x1ee

    const/16 v17, 0x1

    move v8, v3

    invoke-static/range {v6 .. v31}, Lcom/android/internal/util/FrameworkStatsLog;->write(IFFFLjava/lang/String;ZFIFFZIIIZZZZIZZZZZZZ)V

    .line 2974
    :cond_106
    return-void
.end method

.method private logDisplayPolicyChanged(I)V
    .registers 4
    .param p1, "newPolicy"    # I

    .line 2467
    new-instance v0, Landroid/metrics/LogMaker;

    const/16 v1, 0x6a0

    invoke-direct {v0, v1}, Landroid/metrics/LogMaker;-><init>(I)V

    .line 2468
    .local v0, "log":Landroid/metrics/LogMaker;
    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Landroid/metrics/LogMaker;->setType(I)Landroid/metrics/LogMaker;

    .line 2469
    invoke-virtual {v0, p1}, Landroid/metrics/LogMaker;->setSubtype(I)Landroid/metrics/LogMaker;

    .line 2470
    invoke-static {v0}, Lcom/android/internal/logging/MetricsLogger;->action(Landroid/metrics/LogMaker;)V

    .line 2471
    return-void
.end method

.method private logHbmBrightnessStats(FI)V
    .registers 5
    .param p1, "brightness"    # F
    .param p2, "displayStatsId"    # I

    .line 2871
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mHandler:Lcom/android/server/display/DisplayPowerController$DisplayControllerHandler;

    monitor-enter v0

    .line 2872
    const/16 v1, 0x1a1

    :try_start_5
    invoke-static {v1, p2, p1}, Lcom/android/internal/util/FrameworkStatsLog;->write(IIF)V

    .line 2874
    monitor-exit v0

    .line 2875
    return-void

    .line 2874
    :catchall_a
    move-exception v1

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_5 .. :try_end_c} :catchall_a

    throw v1
.end method

.method private nitsToRangeIndex(F)I
    .registers 4
    .param p1, "nits"    # F

    .line 2880
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    sget-object v1, Lcom/android/server/display/DisplayPowerController;->BRIGHTNESS_RANGE_BOUNDARIES:[F

    array-length v1, v1

    if-ge v0, v1, :cond_16

    .line 2881
    sget-object v1, Lcom/android/server/display/DisplayPowerController;->BRIGHTNESS_RANGE_BOUNDARIES:[F

    aget v1, v1, v0

    cmpg-float v1, p1, v1

    if-gez v1, :cond_13

    .line 2882
    sget-object v1, Lcom/android/server/display/DisplayPowerController;->BRIGHTNESS_RANGE_INDEX:[I

    aget v1, v1, v0

    return v1

    .line 2880
    :cond_13
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_16
    nop

    .line 2885
    .end local v0    # "i":I
    const/16 v0, 0x26

    return v0
.end method

.method private noteScreenBrightness(F)V
    .registers 4
    .param p1, "brightness"    # F
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "AndroidFrameworkRequiresPermission"
        }
    .end annotation

    .line 2823
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mBatteryStats:Lcom/android/internal/app/IBatteryStats;

    if-eqz v0, :cond_20

    .line 2826
    :try_start_4
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mFlags:Lcom/android/server/display/feature/DisplayManagerFlags;

    invoke-virtual {v0}, Lcom/android/server/display/feature/DisplayManagerFlags;->isBrightnessIntRangeUserPerceptionEnabled()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 2827
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mContext:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/android/internal/display/BrightnessSynchronizer;->brightnessFloatToIntSetting(Landroid/content/Context;F)I

    move-result v0

    goto :goto_19

    .line 2830
    :catch_13
    move-exception v0

    goto :goto_20

    .line 2828
    :cond_15
    invoke-static {p1}, Lcom/android/internal/display/BrightnessSynchronizer;->brightnessFloatToInt(F)I

    move-result v0

    :goto_19
    nop

    .line 2829
    .local v0, "brightnessInt":I
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mBatteryStats:Lcom/android/internal/app/IBatteryStats;

    invoke-interface {v1, v0}, Lcom/android/internal/app/IBatteryStats;->noteScreenBrightness(I)V
    :try_end_1f
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_1f} :catch_13

    .line 2832
    .end local v0    # "brightnessInt":I
    nop

    .line 2834
    :cond_20
    :goto_20
    return-void
.end method

.method private noteScreenState(II)V
    .registers 5
    .param p1, "screenState"    # I
    .param p2, "reason"    # I

    .line 2809
    const/16 v0, 0x24d

    iget v1, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayStatsId:I

    invoke-static {v0, p1, v1, p2}, Lcom/android/internal/util/FrameworkStatsLog;->write(IIII)V

    .line 2811
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mBatteryStats:Lcom/android/internal/app/IBatteryStats;

    if-eqz v0, :cond_12

    .line 2814
    :try_start_b
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mBatteryStats:Lcom/android/internal/app/IBatteryStats;

    invoke-interface {v0, p1}, Lcom/android/internal/app/IBatteryStats;->noteScreenState(I)V
    :try_end_10
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_10} :catch_11

    .line 2817
    goto :goto_12

    .line 2815
    :catch_11
    move-exception v0

    .line 2819
    :cond_12
    :goto_12
    return-void
.end method

.method private notifyBrightnessTrackerChanged(FZZZZZ)V
    .registers 20
    .param p1, "brightness"    # F
    .param p2, "userInitiated"    # Z
    .param p3, "wasShortTermModelActive"    # Z
    .param p4, "autobrightnessEnabled"    # Z
    .param p5, "brightnessIsTemporary"    # Z
    .param p6, "shouldUseAutoBrightness"    # Z

    .line 2552
    move-object v0, p0

    iget-object v1, v0, Lcom/android/server/display/DisplayPowerController;->mDisplayBrightnessController:Lcom/android/server/display/brightness/DisplayBrightnessController;

    .line 2553
    move v2, p1

    invoke-virtual {v1, p1}, Lcom/android/server/display/brightness/DisplayBrightnessController;->convertToAdjustedNits(F)F

    move-result v1

    .line 2560
    .local v1, "brightnessInNits":F
    if-nez p5, :cond_67

    iget-object v3, v0, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessController:Lcom/android/server/display/AutomaticBrightnessController;

    if-eqz v3, :cond_67

    iget-object v3, v0, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessController:Lcom/android/server/display/AutomaticBrightnessController;

    .line 2562
    invoke-virtual {v3}, Lcom/android/server/display/AutomaticBrightnessController;->isInIdleMode()Z

    move-result v3

    if-nez v3, :cond_23

    if-eqz p4, :cond_23

    iget-object v3, v0, Lcom/android/server/display/DisplayPowerController;->mBrightnessTracker:Lcom/android/server/display/BrightnessTracker;

    if-eqz v3, :cond_23

    if-eqz p6, :cond_23

    const/4 v3, 0x0

    cmpg-float v3, v1, v3

    if-gez v3, :cond_24

    :cond_23
    goto :goto_67

    .line 2570
    :cond_24
    nop

    nop

    if-eqz p2, :cond_38

    iget-object v3, v0, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessController:Lcom/android/server/display/AutomaticBrightnessController;

    nop

    if-eqz v3, :cond_35

    iget-object v3, v0, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessController:Lcom/android/server/display/AutomaticBrightnessController;

    .line 2571
    invoke-virtual {v3}, Lcom/android/server/display/AutomaticBrightnessController;->hasValidAmbientLux()Z

    move-result v3

    if-nez v3, :cond_38

    .line 2574
    :cond_35
    const/4 v3, 0x0

    move v12, v3

    .end local p2    # "userInitiated":Z
    .local v3, "userInitiated":Z
    goto :goto_39

    .line 2580
    .end local v3    # "userInitiated":Z
    .restart local p2    # "userInitiated":Z
    :cond_38
    move v12, p2

    .end local p2    # "userInitiated":Z
    .local v12, "userInitiated":Z
    :goto_39
    iget-object v3, v0, Lcom/android/server/display/DisplayPowerController;->mPowerRequest:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    iget-boolean v3, v3, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;->lowPowerMode:Z

    if-eqz v3, :cond_45

    .line 2581
    iget-object v3, v0, Lcom/android/server/display/DisplayPowerController;->mPowerRequest:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    iget v3, v3, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;->screenLowPowerBrightnessFactor:F

    move v6, v3

    goto :goto_48

    .line 2582
    :cond_45
    const/high16 v3, 0x3f800000    # 1.0f

    move v6, v3

    :goto_48
    nop

    .line 2583
    .local v6, "powerFactor":F
    iget-object v3, v0, Lcom/android/server/display/DisplayPowerController;->mBrightnessTracker:Lcom/android/server/display/BrightnessTracker;

    iget-object v4, v0, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessController:Lcom/android/server/display/AutomaticBrightnessController;

    .line 2585
    invoke-virtual {v4}, Lcom/android/server/display/AutomaticBrightnessController;->isDefaultConfig()Z

    move-result v8

    iget-object v9, v0, Lcom/android/server/display/DisplayPowerController;->mUniqueDisplayId:Ljava/lang/String;

    iget-object v4, v0, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessController:Lcom/android/server/display/AutomaticBrightnessController;

    .line 2586
    invoke-virtual {v4}, Lcom/android/server/display/AutomaticBrightnessController;->getLastSensorValues()[F

    move-result-object v10

    iget-object v4, v0, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessController:Lcom/android/server/display/AutomaticBrightnessController;

    .line 2587
    invoke-virtual {v4}, Lcom/android/server/display/AutomaticBrightnessController;->getLastSensorTimestamps()[J

    move-result-object v11

    .line 2583
    move v4, v1

    move v5, v12

    move/from16 v7, p3

    invoke-virtual/range {v3 .. v11}, Lcom/android/server/display/BrightnessTracker;->notifyBrightnessChanged(FZFZZLjava/lang/String;[F[J)V

    .line 2588
    return-void

    .line 2567
    .end local v6    # "powerFactor":F
    .end local v12    # "userInitiated":Z
    .restart local p2    # "userInitiated":Z
    :cond_67
    :goto_67
    return-void
.end method

.method private onDisplayOffloadUnblockScreenOn(Landroid/hardware/display/DisplayManagerInternal$DisplayOffloadSession;)V
    .registers 4
    .param p1, "displayOffloadSession"    # Landroid/hardware/display/DisplayManagerInternal$DisplayOffloadSession;

    .line 2140
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mHandler:Lcom/android/server/display/DisplayPowerController$DisplayControllerHandler;

    const/16 v1, 0x12

    invoke-virtual {v0, v1, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 2142
    .local v0, "msg":Landroid/os/Message;
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mHandler:Lcom/android/server/display/DisplayPowerController$DisplayControllerHandler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 2143
    return-void
.end method

.method private readyToUpdateDisplayState()Z
    .registers 2

    .line 2984
    iget v0, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayId:I

    if-eqz v0, :cond_8

    iget-boolean v0, p0, Lcom/android/server/display/DisplayPowerController;->mBootCompleted:Z

    if-eqz v0, :cond_9

    :cond_8
    goto :goto_b

    :cond_9
    const/4 v0, 0x0

    goto :goto_c

    :goto_b
    const/4 v0, 0x1

    :goto_c
    return v0
.end method

.method private reloadReduceBrightColours()V
    .registers 2

    .line 1194
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mCdsi:Lcom/android/server/display/color/ColorDisplayService$ColorDisplayServiceInternal;

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mCdsi:Lcom/android/server/display/color/ColorDisplayService$ColorDisplayServiceInternal;

    invoke-virtual {v0}, Lcom/android/server/display/color/ColorDisplayService$ColorDisplayServiceInternal;->isReduceBrightColorsActivated()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 1195
    invoke-direct {p0}, Lcom/android/server/display/DisplayPowerController;->applyReduceBrightColorsSplineAdjustment()V

    .line 1197
    :cond_f
    return-void
.end method

.method private reportStats(F)V
    .registers 11
    .param p1, "brightness"    # F

    .line 2837
    iget v0, p0, Lcom/android/server/display/DisplayPowerController;->mLastStatsBrightness:F

    cmpl-float v0, v0, p1

    if-nez v0, :cond_7

    .line 2838
    return-void

    .line 2841
    :cond_7
    const/high16 v0, 0x3f800000    # 1.0f

    .line 2842
    .local v0, "hbmTransitionPoint":F
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mCachedBrightnessInfo:Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;

    monitor-enter v1

    .line 2843
    :try_start_c
    iget-object v2, p0, Lcom/android/server/display/DisplayPowerController;->mCachedBrightnessInfo:Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;

    iget-object v2, v2, Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;->hbmTransitionPoint:Landroid/util/MutableFloat;

    if-nez v2, :cond_16

    .line 2844
    monitor-exit v1

    return-void

    .line 2847
    :catchall_14
    move-exception v2

    goto :goto_64

    .line 2846
    :cond_16
    iget-object v2, p0, Lcom/android/server/display/DisplayPowerController;->mCachedBrightnessInfo:Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;

    iget-object v2, v2, Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;->hbmTransitionPoint:Landroid/util/MutableFloat;

    iget v2, v2, Landroid/util/MutableFloat;->value:F

    move v0, v2

    .line 2847
    monitor-exit v1
    :try_end_1e
    .catchall {:try_start_c .. :try_end_1e} :catchall_14

    .line 2849
    cmpl-float v1, p1, v0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-lez v1, :cond_26

    move v1, v3

    goto :goto_27

    :cond_26
    move v1, v2

    .line 2850
    .local v1, "aboveTransition":Z
    :goto_27
    iget v4, p0, Lcom/android/server/display/DisplayPowerController;->mLastStatsBrightness:F

    cmpl-float v4, v4, v0

    if-lez v4, :cond_2e

    move v2, v3

    .line 2852
    .local v2, "oldAboveTransition":Z
    :cond_2e
    if-nez v1, :cond_32

    if-eqz v2, :cond_63

    .line 2853
    :cond_32
    iput p1, p0, Lcom/android/server/display/DisplayPowerController;->mLastStatsBrightness:F

    .line 2854
    iget-object v3, p0, Lcom/android/server/display/DisplayPowerController;->mHandler:Lcom/android/server/display/DisplayPowerController$DisplayControllerHandler;

    const/16 v4, 0xb

    invoke-virtual {v3, v4}, Landroid/os/Handler;->removeMessages(I)V

    .line 2855
    if-eq v1, v2, :cond_43

    .line 2857
    iget v3, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayStatsId:I

    invoke-direct {p0, p1, v3}, Lcom/android/server/display/DisplayPowerController;->logHbmBrightnessStats(FI)V

    goto :goto_63

    .line 2860
    :cond_43
    iget-object v3, p0, Lcom/android/server/display/DisplayPowerController;->mHandler:Lcom/android/server/display/DisplayPowerController$DisplayControllerHandler;

    invoke-virtual {v3}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v3

    .line 2861
    .local v3, "msg":Landroid/os/Message;
    iput v4, v3, Landroid/os/Message;->what:I

    .line 2862
    invoke-static {p1}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v4

    iput v4, v3, Landroid/os/Message;->arg1:I

    .line 2863
    iget v4, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayStatsId:I

    iput v4, v3, Landroid/os/Message;->arg2:I

    .line 2864
    iget-object v4, p0, Lcom/android/server/display/DisplayPowerController;->mHandler:Lcom/android/server/display/DisplayPowerController$DisplayControllerHandler;

    iget-object v5, p0, Lcom/android/server/display/DisplayPowerController;->mClock:Lcom/android/server/display/DisplayPowerController$Clock;

    invoke-interface {v5}, Lcom/android/server/display/DisplayPowerController$Clock;->uptimeMillis()J

    move-result-wide v5

    const-wide/16 v7, 0x1f4

    add-long/2addr v5, v7

    invoke-virtual {v4, v3, v5, v6}, Landroid/os/Handler;->sendMessageAtTime(Landroid/os/Message;J)Z

    .line 2868
    .end local v3    # "msg":Landroid/os/Message;
    :cond_63
    :goto_63
    return-void

    .line 2847
    .end local v1    # "aboveTransition":Z
    .end local v2    # "oldAboveTransition":Z
    :goto_64
    :try_start_64
    monitor-exit v1
    :try_end_65
    .catchall {:try_start_64 .. :try_end_65} :catchall_14

    throw v2
.end method

.method private static reportedToPolicyToString(I)Ljava/lang/String;
    .registers 2
    .param p0, "state"    # I

    .line 2753
    packed-switch p0, :pswitch_data_12

    .line 2761
    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 2759
    :pswitch_8
    const-string v0, "REPORTED_TO_POLICY_SCREEN_ON"

    return-object v0

    .line 2757
    :pswitch_b
    const-string v0, "REPORTED_TO_POLICY_SCREEN_TURNING_ON"

    return-object v0

    .line 2755
    :pswitch_e
    const-string v0, "REPORTED_TO_POLICY_SCREEN_OFF"

    return-object v0

    nop

    :pswitch_data_12
    .packed-switch 0x0
        :pswitch_e
        :pswitch_b
        :pswitch_8
    .end packed-switch
.end method

.method private saveBrightnessInfo(F)Z
    .registers 3
    .param p1, "brightness"    # F

    .line 1990
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/android/server/display/DisplayPowerController;->saveBrightnessInfo(FLcom/android/server/display/DisplayBrightnessState;)Z

    move-result v0

    return v0
.end method

.method private saveBrightnessInfo(FFLcom/android/server/display/DisplayBrightnessState;)Z
    .registers 13
    .param p1, "brightness"    # F
    .param p2, "adjustedBrightness"    # F
    .param p3, "state"    # Lcom/android/server/display/DisplayBrightnessState;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 1999
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mCachedBrightnessInfo:Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;

    monitor-enter v0

    .line 2000
    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz p3, :cond_f

    :try_start_7
    invoke-virtual {p3}, Lcom/android/server/display/DisplayBrightnessState;->getMaxBrightness()F

    move-result v2

    goto :goto_10

    .line 2030
    :catchall_c
    move-exception v1

    goto/16 :goto_91

    .line 2000
    :cond_f
    move v2, v1

    .line 2001
    .local v2, "stateMax":F
    :goto_10
    if-eqz p3, :cond_16

    invoke-virtual {p3}, Lcom/android/server/display/DisplayBrightnessState;->getMinBrightness()F

    move-result v1

    :cond_16
    nop

    .line 2002
    .local v1, "stateMin":F
    iget-object v3, p0, Lcom/android/server/display/DisplayPowerController;->mBrightnessRangeController:Lcom/android/server/display/BrightnessRangeController;

    .line 2003
    invoke-virtual {v3}, Lcom/android/server/display/BrightnessRangeController;->getCurrentBrightnessMin()F

    move-result v3

    .line 2002
    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 2004
    .local v3, "minBrightness":F
    iget-object v4, p0, Lcom/android/server/display/DisplayPowerController;->mBrightnessRangeController:Lcom/android/server/display/BrightnessRangeController;

    .line 2005
    invoke-virtual {v4}, Lcom/android/server/display/BrightnessRangeController;->getCurrentBrightnessMax()F

    move-result v4

    .line 2004
    invoke-static {v4, v2}, Ljava/lang/Math;->min(FF)F

    move-result v4

    .line 2006
    .local v4, "maxBrightness":F
    const/4 v5, 0x0

    .line 2008
    .local v5, "changed":Z
    iget-object v6, p0, Lcom/android/server/display/DisplayPowerController;->mCachedBrightnessInfo:Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;

    iget-object v7, p0, Lcom/android/server/display/DisplayPowerController;->mCachedBrightnessInfo:Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;

    iget-object v7, v7, Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;->brightness:Landroid/util/MutableFloat;

    .line 2009
    invoke-virtual {v6, v7, p1}, Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;->checkAndSetFloat(Landroid/util/MutableFloat;F)Z

    move-result v6

    or-int/2addr v5, v6

    .line 2011
    iget-object v6, p0, Lcom/android/server/display/DisplayPowerController;->mCachedBrightnessInfo:Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;

    iget-object v7, p0, Lcom/android/server/display/DisplayPowerController;->mCachedBrightnessInfo:Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;

    iget-object v7, v7, Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;->adjustedBrightness:Landroid/util/MutableFloat;

    .line 2012
    invoke-virtual {v6, v7, p2}, Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;->checkAndSetFloat(Landroid/util/MutableFloat;F)Z

    move-result v6

    or-int/2addr v5, v6

    .line 2014
    iget-object v6, p0, Lcom/android/server/display/DisplayPowerController;->mCachedBrightnessInfo:Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;

    iget-object v7, p0, Lcom/android/server/display/DisplayPowerController;->mCachedBrightnessInfo:Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;

    iget-object v7, v7, Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;->brightnessMin:Landroid/util/MutableFloat;

    .line 2015
    invoke-virtual {v6, v7, v3}, Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;->checkAndSetFloat(Landroid/util/MutableFloat;F)Z

    move-result v6

    or-int/2addr v5, v6

    .line 2017
    iget-object v6, p0, Lcom/android/server/display/DisplayPowerController;->mCachedBrightnessInfo:Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;

    iget-object v7, p0, Lcom/android/server/display/DisplayPowerController;->mCachedBrightnessInfo:Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;

    iget-object v7, v7, Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;->brightnessMax:Landroid/util/MutableFloat;

    .line 2018
    invoke-virtual {v6, v7, v4}, Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;->checkAndSetFloat(Landroid/util/MutableFloat;F)Z

    move-result v6

    or-int/2addr v5, v6

    .line 2020
    iget-object v6, p0, Lcom/android/server/display/DisplayPowerController;->mCachedBrightnessInfo:Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;

    iget-object v7, p0, Lcom/android/server/display/DisplayPowerController;->mCachedBrightnessInfo:Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;

    iget-object v7, v7, Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;->hbmMode:Landroid/util/MutableInt;

    iget-object v8, p0, Lcom/android/server/display/DisplayPowerController;->mBrightnessRangeController:Lcom/android/server/display/BrightnessRangeController;

    .line 2022
    invoke-virtual {v8}, Lcom/android/server/display/BrightnessRangeController;->getHighBrightnessMode()I

    move-result v8

    .line 2021
    invoke-virtual {v6, v7, v8}, Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;->checkAndSetInt(Landroid/util/MutableInt;I)Z

    move-result v6

    or-int/2addr v5, v6

    .line 2023
    iget-object v6, p0, Lcom/android/server/display/DisplayPowerController;->mCachedBrightnessInfo:Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;

    iget-object v7, p0, Lcom/android/server/display/DisplayPowerController;->mCachedBrightnessInfo:Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;

    iget-object v7, v7, Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;->hbmTransitionPoint:Landroid/util/MutableFloat;

    iget-object v8, p0, Lcom/android/server/display/DisplayPowerController;->mBrightnessRangeController:Lcom/android/server/display/BrightnessRangeController;

    .line 2025
    invoke-virtual {v8}, Lcom/android/server/display/BrightnessRangeController;->getTransitionPoint()F

    move-result v8

    .line 2024
    invoke-virtual {v6, v7, v8}, Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;->checkAndSetFloat(Landroid/util/MutableFloat;F)Z

    move-result v6

    or-int/2addr v5, v6

    .line 2026
    iget-object v6, p0, Lcom/android/server/display/DisplayPowerController;->mCachedBrightnessInfo:Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;

    iget-object v7, p0, Lcom/android/server/display/DisplayPowerController;->mCachedBrightnessInfo:Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;

    iget-object v7, v7, Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;->brightnessMaxReason:Landroid/util/MutableInt;

    iget-object v8, p0, Lcom/android/server/display/DisplayPowerController;->mBrightnessClamperController:Lcom/android/server/display/brightness/clamper/BrightnessClamperController;

    .line 2028
    invoke-virtual {v8}, Lcom/android/server/display/brightness/clamper/BrightnessClamperController;->getBrightnessMaxReason()I

    move-result v8

    .line 2027
    invoke-virtual {v6, v7, v8}, Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;->checkAndSetInt(Landroid/util/MutableInt;I)Z

    move-result v6

    or-int/2addr v5, v6

    .line 2029
    monitor-exit v0

    return v5

    .line 2030
    .end local v1    # "stateMin":F
    .end local v2    # "stateMax":F
    .end local v3    # "minBrightness":F
    .end local v4    # "maxBrightness":F
    .end local v5    # "changed":Z
    :goto_91
    monitor-exit v0
    :try_end_92
    .catchall {:try_start_7 .. :try_end_92} :catchall_c

    throw v1
.end method

.method private saveBrightnessInfo(FLcom/android/server/display/DisplayBrightnessState;)Z
    .registers 4
    .param p1, "brightness"    # F
    .param p2, "state"    # Lcom/android/server/display/DisplayBrightnessState;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 1994
    invoke-direct {p0, p1, p1, p2}, Lcom/android/server/display/DisplayPowerController;->saveBrightnessInfo(FFLcom/android/server/display/DisplayBrightnessState;)Z

    move-result v0

    return v0
.end method

.method private sendOnStateChangedWithWakelock()V
    .registers 4

    .line 2459
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mWakelockController:Lcom/android/server/display/WakelockController;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/android/server/display/WakelockController;->acquireWakelock(I)Z

    move-result v0

    .line 2461
    .local v0, "wakeLockAcquired":Z
    if-eqz v0, :cond_14

    .line 2462
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mHandler:Lcom/android/server/display/DisplayPowerController$DisplayControllerHandler;

    iget-object v2, p0, Lcom/android/server/display/DisplayPowerController;->mWakelockController:Lcom/android/server/display/WakelockController;

    invoke-virtual {v2}, Lcom/android/server/display/WakelockController;->getOnStateChangedRunnable()Ljava/lang/Runnable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2464
    :cond_14
    return-void
.end method

.method private sendUpdatePowerState()V
    .registers 3

    .line 954
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 955
    :try_start_3
    invoke-direct {p0}, Lcom/android/server/display/DisplayPowerController;->sendUpdatePowerStateLocked()V

    .line 956
    monitor-exit v0

    .line 957
    return-void

    .line 956
    :catchall_8
    move-exception v1

    monitor-exit v0
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_8

    throw v1
.end method

.method private sendUpdatePowerStateLocked()V
    .registers 5
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .line 961
    iget-boolean v0, p0, Lcom/android/server/display/DisplayPowerController;->mStopped:Z

    if-nez v0, :cond_1c

    iget-boolean v0, p0, Lcom/android/server/display/DisplayPowerController;->mPendingUpdatePowerStateLocked:Z

    if-nez v0, :cond_1c

    .line 962
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/server/display/DisplayPowerController;->mPendingUpdatePowerStateLocked:Z

    .line 963
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mHandler:Lcom/android/server/display/DisplayPowerController$DisplayControllerHandler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 964
    .local v0, "msg":Landroid/os/Message;
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mHandler:Lcom/android/server/display/DisplayPowerController$DisplayControllerHandler;

    iget-object v2, p0, Lcom/android/server/display/DisplayPowerController;->mClock:Lcom/android/server/display/DisplayPowerController$Clock;

    invoke-interface {v2}, Lcom/android/server/display/DisplayPowerController$Clock;->uptimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->sendMessageAtTime(Landroid/os/Message;J)Z

    .line 966
    .end local v0    # "msg":Landroid/os/Message;
    :cond_1c
    return-void
.end method

.method private setAnimatorRampSpeeds(Z)V
    .registers 7
    .param p1, "isIdle"    # Z

    .line 1209
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mScreenBrightnessRampAnimator:Lcom/android/server/display/RampAnimator$DualRampAnimator;

    if-nez v0, :cond_5

    .line 1210
    return-void

    .line 1212
    :cond_5
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mFlags:Lcom/android/server/display/feature/DisplayManagerFlags;

    invoke-virtual {v0}, Lcom/android/server/display/feature/DisplayManagerFlags;->isAdaptiveTone1Enabled()Z

    move-result v0

    if-eqz v0, :cond_19

    if-eqz p1, :cond_19

    .line 1213
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mScreenBrightnessRampAnimator:Lcom/android/server/display/RampAnimator$DualRampAnimator;

    iget-wide v1, p0, Lcom/android/server/display/DisplayPowerController;->mBrightnessRampIncreaseMaxTimeIdleMillis:J

    iget-wide v3, p0, Lcom/android/server/display/DisplayPowerController;->mBrightnessRampDecreaseMaxTimeIdleMillis:J

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/android/server/display/RampAnimator$DualRampAnimator;->setAnimationTimeLimits(JJ)V

    goto :goto_22

    .line 1217
    :cond_19
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mScreenBrightnessRampAnimator:Lcom/android/server/display/RampAnimator$DualRampAnimator;

    iget-wide v1, p0, Lcom/android/server/display/DisplayPowerController;->mBrightnessRampIncreaseMaxTimeMillis:J

    iget-wide v3, p0, Lcom/android/server/display/DisplayPowerController;->mBrightnessRampDecreaseMaxTimeMillis:J

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/android/server/display/RampAnimator$DualRampAnimator;->setAnimationTimeLimits(JJ)V

    .line 1221
    :goto_22
    return-void
.end method

.method private setDwbcLoggingEnabled(I)V
    .registers 4
    .param p1, "arg"    # I

    .line 1901
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayWhiteBalanceController:Lcom/android/server/display/whitebalance/DisplayWhiteBalanceController;

    if-eqz v0, :cond_13

    .line 1902
    const/4 v0, 0x1

    if-ne p1, v0, :cond_8

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    .line 1903
    .local v0, "enabled":Z
    :goto_9
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayWhiteBalanceController:Lcom/android/server/display/whitebalance/DisplayWhiteBalanceController;

    invoke-virtual {v1, v0}, Lcom/android/server/display/whitebalance/DisplayWhiteBalanceController;->setLoggingEnabled(Z)Z

    .line 1904
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayWhiteBalanceSettings:Lcom/android/server/display/whitebalance/DisplayWhiteBalanceSettings;

    invoke-virtual {v1, v0}, Lcom/android/server/display/whitebalance/DisplayWhiteBalanceSettings;->setLoggingEnabled(Z)Z

    .line 1906
    .end local v0    # "enabled":Z
    :cond_13
    return-void
.end method

.method private setDwbcOverride(F)V
    .registers 3
    .param p1, "cct"    # F

    .line 1883
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayWhiteBalanceController:Lcom/android/server/display/whitebalance/DisplayWhiteBalanceController;

    if-eqz v0, :cond_c

    .line 1884
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayWhiteBalanceController:Lcom/android/server/display/whitebalance/DisplayWhiteBalanceController;

    invoke-virtual {v0, p1}, Lcom/android/server/display/whitebalance/DisplayWhiteBalanceController;->setAmbientColorTemperatureOverride(F)Z

    .line 1889
    invoke-direct {p0}, Lcom/android/server/display/DisplayPowerController;->updatePowerState()V

    .line 1891
    :cond_c
    return-void
.end method

.method private setDwbcStrongMode(I)V
    .registers 4
    .param p1, "arg"    # I

    .line 1894
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayWhiteBalanceController:Lcom/android/server/display/whitebalance/DisplayWhiteBalanceController;

    if-eqz v0, :cond_e

    .line 1895
    const/4 v0, 0x1

    if-ne p1, v0, :cond_8

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    .line 1896
    .local v0, "isIdle":Z
    :goto_9
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayWhiteBalanceController:Lcom/android/server/display/whitebalance/DisplayWhiteBalanceController;

    invoke-virtual {v1, v0}, Lcom/android/server/display/whitebalance/DisplayWhiteBalanceController;->setStrongModeEnabled(Z)V

    .line 1898
    .end local v0    # "isIdle":Z
    :cond_e
    return-void
.end method

.method private setReportedScreenState(I)V
    .registers 5
    .param p1, "state"    # I

    .line 2251
    const-wide/32 v0, 0x20000

    const-string v2, "ReportedScreenStateToPolicy"

    invoke-static {v0, v1, v2, p1}, Landroid/os/Trace;->traceCounter(JLjava/lang/String;I)V

    .line 2252
    iput p1, p0, Lcom/android/server/display/DisplayPowerController;->mReportedScreenStateToPolicy:I

    .line 2253
    const/4 v0, 0x2

    if-ne p1, v0, :cond_10

    .line 2254
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/server/display/DisplayPowerController;->mScreenTurningOnWasBlockedByDisplayOffload:Z

    .line 2256
    :cond_10
    return-void
.end method

.method private setScreenState(II)Z
    .registers 4
    .param p1, "state"    # I
    .param p2, "reason"    # I

    .line 2157
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/display/DisplayPowerController;->setScreenState(IIZ)Z

    move-result v0

    return v0
.end method

.method private setScreenState(IIZ)Z
    .registers 19
    .param p1, "state"    # I
    .param p2, "reason"    # I
    .param p3, "reportOnly"    # Z

    .line 2161
    move-object v1, p0

    move/from16 v2, p1

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne v2, v4, :cond_9

    move v0, v4

    goto :goto_a

    :cond_9
    move v0, v3

    :goto_a
    move v5, v0

    .line 2162
    .local v5, "isOff":Z
    const/4 v0, 0x2

    if-ne v2, v0, :cond_10

    move v6, v4

    goto :goto_11

    :cond_10
    move v6, v3

    .line 2163
    .local v6, "isOn":Z
    :goto_11
    iget-object v7, v1, Lcom/android/server/display/DisplayPowerController;->mPowerState:Lcom/android/server/display/DisplayPowerState;

    invoke-virtual {v7}, Lcom/android/server/display/DisplayPowerState;->getScreenState()I

    move-result v7

    if-eq v7, v2, :cond_1b

    move v7, v4

    goto :goto_1c

    :cond_1b
    move v7, v3

    .line 2168
    .local v7, "changed":Z
    :goto_1c
    if-eqz v6, :cond_2a

    if-eqz v7, :cond_2a

    iget-boolean v8, v1, Lcom/android/server/display/DisplayPowerController;->mScreenTurningOnWasBlockedByDisplayOffload:Z

    if-nez v8, :cond_2a

    .line 2169
    iget-object v8, v1, Lcom/android/server/display/DisplayPowerController;->mDisplayOffloadSession:Landroid/hardware/display/DisplayManagerInternal$DisplayOffloadSession;

    invoke-direct {p0, v8}, Lcom/android/server/display/DisplayPowerController;->blockScreenOnByDisplayOffload(Landroid/hardware/display/DisplayManagerInternal$DisplayOffloadSession;)V

    goto :goto_35

    .line 2170
    :cond_2a
    if-nez v6, :cond_35

    iget-boolean v8, v1, Lcom/android/server/display/DisplayPowerController;->mScreenTurningOnWasBlockedByDisplayOffload:Z

    if-eqz v8, :cond_35

    .line 2172
    invoke-direct {p0}, Lcom/android/server/display/DisplayPowerController;->unblockScreenOnByDisplayOffload()V

    .line 2173
    iput-boolean v3, v1, Lcom/android/server/display/DisplayPowerController;->mScreenTurningOnWasBlockedByDisplayOffload:Z

    .line 2176
    :cond_35
    :goto_35
    const/4 v8, 0x3

    const/4 v9, -0x1

    if-nez v7, :cond_3d

    iget v10, v1, Lcom/android/server/display/DisplayPowerController;->mReportedScreenStateToPolicy:I

    if-ne v10, v9, :cond_3e

    :cond_3d
    goto :goto_42

    :cond_3e
    move/from16 v12, p2

    goto/16 :goto_ca

    .line 2179
    :goto_42
    if-eqz v5, :cond_6c

    iget-object v10, v1, Lcom/android/server/display/DisplayPowerController;->mDisplayPowerProximityStateController:Lcom/android/server/display/DisplayPowerProximityStateController;

    invoke-virtual {v10}, Lcom/android/server/display/DisplayPowerProximityStateController;->isScreenOffBecauseOfProximity()Z

    move-result v10

    if-nez v10, :cond_6c

    .line 2180
    iget v10, v1, Lcom/android/server/display/DisplayPowerController;->mReportedScreenStateToPolicy:I

    if-eq v10, v0, :cond_54

    iget v0, v1, Lcom/android/server/display/DisplayPowerController;->mReportedScreenStateToPolicy:I

    if-ne v0, v9, :cond_55

    :cond_54
    goto :goto_5a

    .line 2186
    :cond_55
    iget-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mPendingScreenOffUnblocker:Lcom/android/server/display/DisplayPowerController$ScreenOffUnblocker;

    if-eqz v0, :cond_6c

    .line 2188
    return v3

    .line 2182
    :goto_5a
    invoke-direct {p0, v8}, Lcom/android/server/display/DisplayPowerController;->setReportedScreenState(I)V

    .line 2183
    invoke-direct {p0}, Lcom/android/server/display/DisplayPowerController;->blockScreenOff()V

    .line 2184
    iget-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mWindowManagerPolicy:Lcom/android/server/policy/WindowManagerPolicy;

    iget v10, v1, Lcom/android/server/display/DisplayPowerController;->mDisplayId:I

    iget-object v11, v1, Lcom/android/server/display/DisplayPowerController;->mPendingScreenOffUnblocker:Lcom/android/server/display/DisplayPowerController$ScreenOffUnblocker;

    invoke-interface {v0, v10, v11}, Lcom/android/server/policy/WindowManagerPolicy;->screenTurningOff(ILcom/android/server/policy/WindowManagerPolicy$ScreenOffListener;)V

    .line 2185
    invoke-direct {p0}, Lcom/android/server/display/DisplayPowerController;->unblockScreenOff()V

    .line 2192
    :cond_6c
    if-nez p3, :cond_c8

    if-eqz v7, :cond_c8

    invoke-direct {p0}, Lcom/android/server/display/DisplayPowerController;->readyToUpdateDisplayState()Z

    move-result v0

    if-eqz v0, :cond_c8

    iget-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mPendingScreenOffUnblocker:Lcom/android/server/display/DisplayPowerController$ScreenOffUnblocker;

    if-nez v0, :cond_c8

    iget-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mPendingScreenOnUnblockerByDisplayOffload:Ljava/lang/Runnable;

    if-nez v0, :cond_c8

    .line 2195
    const-wide/32 v10, 0x20000

    const-string v0, "ScreenState"

    invoke-static {v10, v11, v0, v2}, Landroid/os/Trace;->traceCounter(JLjava/lang/String;I)V

    .line 2197
    const-string v10, "debug.tracing.screen_state"

    .line 2198
    .local v10, "propertyKey":Ljava/lang/String;
    invoke-static/range {p1 .. p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v11

    .line 2201
    .local v11, "propertyValue":Ljava/lang/String;
    :try_start_8c
    invoke-static {v10, v11}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_8f
    .catch Ljava/lang/RuntimeException; {:try_start_8c .. :try_end_8f} :catch_90

    .line 2205
    goto :goto_bd

    .line 2202
    :catch_90
    move-exception v0

    move-object v12, v0

    move-object v0, v12

    .line 2203
    .local v0, "e":Ljava/lang/RuntimeException;
    iget-object v12, v1, Lcom/android/server/display/DisplayPowerController;->mTag:Ljava/lang/String;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Failed to set a system property: key="

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, " value="

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, " "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2204
    invoke-virtual {v0}, Ljava/lang/RuntimeException;->getMessage()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 2203
    invoke-static {v12, v13}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2207
    .end local v0    # "e":Ljava/lang/RuntimeException;
    :goto_bd
    iget-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mPowerState:Lcom/android/server/display/DisplayPowerState;

    move/from16 v12, p2

    invoke-virtual {v0, v2, v12}, Lcom/android/server/display/DisplayPowerState;->setScreenState(II)V

    .line 2209
    invoke-direct/range {p0 .. p2}, Lcom/android/server/display/DisplayPowerController;->noteScreenState(II)V

    goto :goto_ca

    .line 2192
    .end local v10    # "propertyKey":Ljava/lang/String;
    .end local v11    # "propertyValue":Ljava/lang/String;
    :cond_c8
    move/from16 v12, p2

    .line 2219
    :goto_ca
    if-eqz v5, :cond_e8

    iget v0, v1, Lcom/android/server/display/DisplayPowerController;->mReportedScreenStateToPolicy:I

    if-eqz v0, :cond_e8

    iget-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mDisplayPowerProximityStateController:Lcom/android/server/display/DisplayPowerProximityStateController;

    .line 2220
    invoke-virtual {v0}, Lcom/android/server/display/DisplayPowerProximityStateController;->isScreenOffBecauseOfProximity()Z

    move-result v0

    if-nez v0, :cond_e8

    .line 2221
    invoke-direct {p0, v3}, Lcom/android/server/display/DisplayPowerController;->setReportedScreenState(I)V

    .line 2222
    invoke-direct {p0}, Lcom/android/server/display/DisplayPowerController;->unblockScreenOn()V

    .line 2223
    iget-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mWindowManagerPolicy:Lcom/android/server/policy/WindowManagerPolicy;

    iget v8, v1, Lcom/android/server/display/DisplayPowerController;->mDisplayId:I

    iget-boolean v10, v1, Lcom/android/server/display/DisplayPowerController;->mIsInTransition:Z

    invoke-interface {v0, v8, v10}, Lcom/android/server/policy/WindowManagerPolicy;->screenTurnedOff(IZ)V

    goto :goto_fd

    .line 2224
    :cond_e8
    if-nez v5, :cond_fd

    iget v0, v1, Lcom/android/server/display/DisplayPowerController;->mReportedScreenStateToPolicy:I

    if-ne v0, v8, :cond_fd

    .line 2229
    invoke-direct {p0}, Lcom/android/server/display/DisplayPowerController;->unblockScreenOff()V

    .line 2230
    iget-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mWindowManagerPolicy:Lcom/android/server/policy/WindowManagerPolicy;

    iget v8, v1, Lcom/android/server/display/DisplayPowerController;->mDisplayId:I

    iget-boolean v10, v1, Lcom/android/server/display/DisplayPowerController;->mIsInTransition:Z

    invoke-interface {v0, v8, v10}, Lcom/android/server/policy/WindowManagerPolicy;->screenTurnedOff(IZ)V

    .line 2231
    invoke-direct {p0, v3}, Lcom/android/server/display/DisplayPowerController;->setReportedScreenState(I)V

    .line 2233
    :cond_fd
    :goto_fd
    if-nez v5, :cond_125

    iget v0, v1, Lcom/android/server/display/DisplayPowerController;->mReportedScreenStateToPolicy:I

    if-eqz v0, :cond_107

    iget v0, v1, Lcom/android/server/display/DisplayPowerController;->mReportedScreenStateToPolicy:I

    if-ne v0, v9, :cond_125

    .line 2236
    :cond_107
    invoke-direct {p0, v4}, Lcom/android/server/display/DisplayPowerController;->setReportedScreenState(I)V

    .line 2237
    iget-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mPowerState:Lcom/android/server/display/DisplayPowerState;

    invoke-virtual {v0}, Lcom/android/server/display/DisplayPowerState;->getColorFadeLevel()F

    move-result v0

    const/4 v8, 0x0

    cmpl-float v0, v0, v8

    if-nez v0, :cond_119

    .line 2238
    invoke-direct {p0}, Lcom/android/server/display/DisplayPowerController;->blockScreenOn()V

    goto :goto_11c

    .line 2240
    :cond_119
    invoke-direct {p0}, Lcom/android/server/display/DisplayPowerController;->unblockScreenOn()V

    .line 2242
    :goto_11c
    iget-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mWindowManagerPolicy:Lcom/android/server/policy/WindowManagerPolicy;

    iget v8, v1, Lcom/android/server/display/DisplayPowerController;->mDisplayId:I

    iget-object v9, v1, Lcom/android/server/display/DisplayPowerController;->mPendingScreenOnUnblocker:Lcom/android/server/display/DisplayPowerController$ScreenOnUnblocker;

    invoke-interface {v0, v8, v9}, Lcom/android/server/policy/WindowManagerPolicy;->screenTurningOn(ILcom/android/server/policy/WindowManagerPolicy$ScreenOnListener;)V

    .line 2246
    :cond_125
    iget-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mPendingScreenOnUnblocker:Lcom/android/server/display/DisplayPowerController$ScreenOnUnblocker;

    if-nez v0, :cond_12e

    iget-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mPendingScreenOnUnblockerByDisplayOffload:Ljava/lang/Runnable;

    if-nez v0, :cond_12e

    move v3, v4

    :cond_12e
    return v3
.end method

.method private setUpAutoBrightness(Landroid/content/Context;Landroid/os/Handler;)V
    .registers 59
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "handler"    # Landroid/os/Handler;

    .line 1030
    move-object/from16 v14, p0

    move-object/from16 v15, p1

    iget-object v0, v14, Lcom/android/server/display/DisplayPowerController;->mDisplayDeviceConfig:Lcom/android/server/display/DisplayDeviceConfig;

    invoke-virtual {v0}, Lcom/android/server/display/DisplayDeviceConfig;->isAutoBrightnessAvailable()Z

    move-result v0

    iput-boolean v0, v14, Lcom/android/server/display/DisplayPowerController;->mUseSoftwareAutoBrightnessConfig:Z

    .line 1032
    iget-boolean v0, v14, Lcom/android/server/display/DisplayPowerController;->mUseSoftwareAutoBrightnessConfig:Z

    if-nez v0, :cond_11

    .line 1033
    return-void

    .line 1036
    :cond_11
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    move-object v12, v0

    .line 1038
    .local v12, "brightnessMappers":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/display/BrightnessMappingStrategy;>;"
    iget-object v0, v14, Lcom/android/server/display/DisplayPowerController;->mInjector:Lcom/android/server/display/DisplayPowerController$Injector;

    iget-object v1, v14, Lcom/android/server/display/DisplayPowerController;->mDisplayDeviceConfig:Lcom/android/server/display/DisplayDeviceConfig;

    iget-object v2, v14, Lcom/android/server/display/DisplayPowerController;->mDisplayWhiteBalanceController:Lcom/android/server/display/whitebalance/DisplayWhiteBalanceController;

    .line 1039
    invoke-virtual {v0, v15, v1, v2}, Lcom/android/server/display/DisplayPowerController$Injector;->getDefaultModeBrightnessMapper(Landroid/content/Context;Lcom/android/server/display/DisplayDeviceConfig;Lcom/android/server/display/whitebalance/DisplayWhiteBalanceController;)Lcom/android/server/display/BrightnessMappingStrategy;

    move-result-object v13

    .line 1041
    .local v13, "defaultModeBrightnessMapper":Lcom/android/server/display/BrightnessMappingStrategy;
    const/4 v0, 0x0

    invoke-virtual {v12, v0, v13}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 1044
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x1110173

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v34

    .line 1046
    .local v34, "isIdleScreenBrightnessEnabled":Z
    if-eqz v34, :cond_40

    .line 1047
    iget-object v1, v14, Lcom/android/server/display/DisplayPowerController;->mDisplayDeviceConfig:Lcom/android/server/display/DisplayDeviceConfig;

    iget-object v2, v14, Lcom/android/server/display/DisplayPowerController;->mDisplayWhiteBalanceController:Lcom/android/server/display/whitebalance/DisplayWhiteBalanceController;

    .line 1048
    const/4 v3, 0x1

    invoke-static {v15, v1, v3, v2}, Lcom/android/server/display/BrightnessMappingStrategy;->create(Landroid/content/Context;Lcom/android/server/display/DisplayDeviceConfig;ILcom/android/server/display/whitebalance/DisplayWhiteBalanceController;)Lcom/android/server/display/BrightnessMappingStrategy;

    move-result-object v1

    .line 1051
    .local v1, "idleModeBrightnessMapper":Lcom/android/server/display/BrightnessMappingStrategy;
    if-eqz v1, :cond_40

    .line 1052
    invoke-virtual {v12, v3, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 1057
    .end local v1    # "idleModeBrightnessMapper":Lcom/android/server/display/BrightnessMappingStrategy;
    :cond_40
    iget-object v1, v14, Lcom/android/server/display/DisplayPowerController;->mDisplayDeviceConfig:Lcom/android/server/display/DisplayDeviceConfig;

    iget-object v2, v14, Lcom/android/server/display/DisplayPowerController;->mDisplayWhiteBalanceController:Lcom/android/server/display/whitebalance/DisplayWhiteBalanceController;

    .line 1058
    const/4 v3, 0x2

    invoke-static {v15, v1, v3, v2}, Lcom/android/server/display/BrightnessMappingStrategy;->create(Landroid/content/Context;Lcom/android/server/display/DisplayDeviceConfig;ILcom/android/server/display/whitebalance/DisplayWhiteBalanceController;)Lcom/android/server/display/BrightnessMappingStrategy;

    move-result-object v11

    .line 1060
    .local v11, "dozeModeBrightnessMapper":Lcom/android/server/display/BrightnessMappingStrategy;
    iget-object v1, v14, Lcom/android/server/display/DisplayPowerController;->mFlags:Lcom/android/server/display/feature/DisplayManagerFlags;

    invoke-virtual {v1}, Lcom/android/server/display/feature/DisplayManagerFlags;->areAutoBrightnessModesEnabled()Z

    move-result v1

    if-eqz v1, :cond_56

    if-eqz v11, :cond_56

    .line 1061
    invoke-virtual {v12, v3, v11}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 1064
    :cond_56
    const/high16 v1, -0x40800000    # -1.0f

    .line 1065
    .local v1, "userLux":F
    const/high16 v2, -0x40800000    # -1.0f

    .line 1066
    .local v2, "userNits":F
    iget-object v3, v14, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessController:Lcom/android/server/display/AutomaticBrightnessController;

    if-eqz v3, :cond_6f

    .line 1067
    iget-object v3, v14, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessController:Lcom/android/server/display/AutomaticBrightnessController;

    invoke-virtual {v3}, Lcom/android/server/display/AutomaticBrightnessController;->getUserLux()F

    move-result v1

    .line 1068
    iget-object v3, v14, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessController:Lcom/android/server/display/AutomaticBrightnessController;

    invoke-virtual {v3}, Lcom/android/server/display/AutomaticBrightnessController;->getUserNits()F

    move-result v2

    move/from16 v35, v1

    move/from16 v36, v2

    goto :goto_73

    .line 1066
    :cond_6f
    move/from16 v35, v1

    move/from16 v36, v2

    .line 1071
    .end local v1    # "userLux":F
    .end local v2    # "userNits":F
    .local v35, "userLux":F
    .local v36, "userNits":F
    :goto_73
    if-eqz v13, :cond_1cc

    .line 1073
    iget-object v0, v14, Lcom/android/server/display/DisplayPowerController;->mDisplayDeviceConfig:Lcom/android/server/display/DisplayDeviceConfig;

    .line 1074
    invoke-virtual {v0}, Lcom/android/server/display/DisplayDeviceConfig;->getAmbientBrightnessHysteresis()Lcom/android/server/display/config/HysteresisLevels;

    move-result-object v37

    .line 1077
    .local v37, "ambientBrightnessThresholds":Lcom/android/server/display/config/HysteresisLevels;
    iget-object v0, v14, Lcom/android/server/display/DisplayPowerController;->mDisplayDeviceConfig:Lcom/android/server/display/DisplayDeviceConfig;

    .line 1078
    invoke-virtual {v0}, Lcom/android/server/display/DisplayDeviceConfig;->getScreenBrightnessHysteresis()Lcom/android/server/display/config/HysteresisLevels;

    move-result-object v38

    .line 1081
    .local v38, "screenBrightnessThresholds":Lcom/android/server/display/config/HysteresisLevels;
    iget-object v0, v14, Lcom/android/server/display/DisplayPowerController;->mDisplayDeviceConfig:Lcom/android/server/display/DisplayDeviceConfig;

    .line 1082
    invoke-virtual {v0}, Lcom/android/server/display/DisplayDeviceConfig;->getAmbientBrightnessIdleHysteresis()Lcom/android/server/display/config/HysteresisLevels;

    move-result-object v39

    .line 1085
    .local v39, "ambientBrightnessThresholdsIdle":Lcom/android/server/display/config/HysteresisLevels;
    iget-object v0, v14, Lcom/android/server/display/DisplayPowerController;->mDisplayDeviceConfig:Lcom/android/server/display/DisplayDeviceConfig;

    .line 1086
    invoke-virtual {v0}, Lcom/android/server/display/DisplayDeviceConfig;->getScreenBrightnessIdleHysteresis()Lcom/android/server/display/config/HysteresisLevels;

    move-result-object v40

    .line 1088
    .local v40, "screenBrightnessThresholdsIdle":Lcom/android/server/display/config/HysteresisLevels;
    iget-object v0, v14, Lcom/android/server/display/DisplayPowerController;->mDisplayDeviceConfig:Lcom/android/server/display/DisplayDeviceConfig;

    .line 1089
    invoke-virtual {v0}, Lcom/android/server/display/DisplayDeviceConfig;->getAutoBrightnessBrighteningLightDebounce()J

    move-result-wide v41

    .line 1090
    .local v41, "brighteningLightDebounce":J
    iget-object v0, v14, Lcom/android/server/display/DisplayPowerController;->mDisplayDeviceConfig:Lcom/android/server/display/DisplayDeviceConfig;

    .line 1091
    invoke-virtual {v0}, Lcom/android/server/display/DisplayDeviceConfig;->getAutoBrightnessDarkeningLightDebounce()J

    move-result-wide v43

    .line 1092
    .local v43, "darkeningLightDebounce":J
    iget-object v0, v14, Lcom/android/server/display/DisplayPowerController;->mDisplayDeviceConfig:Lcom/android/server/display/DisplayDeviceConfig;

    .line 1093
    invoke-virtual {v0}, Lcom/android/server/display/DisplayDeviceConfig;->getAutoBrightnessBrighteningLightDebounceIdle()J

    move-result-wide v45

    .line 1094
    .local v45, "brighteningLightDebounceIdle":J
    iget-object v0, v14, Lcom/android/server/display/DisplayPowerController;->mDisplayDeviceConfig:Lcom/android/server/display/DisplayDeviceConfig;

    .line 1095
    invoke-virtual {v0}, Lcom/android/server/display/DisplayDeviceConfig;->getAutoBrightnessDarkeningLightDebounceIdle()J

    move-result-wide v47

    .line 1096
    .local v47, "darkeningLightDebounceIdle":J
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x111003c

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v49

    .line 1099
    .local v49, "autoBrightnessResetAmbientLuxAfterWarmUp":Z
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x10e00ab

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v50

    .line 1101
    .local v50, "lightSensorWarmUpTimeConfig":I
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x10e0020

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v10

    .line 1103
    .local v10, "lightSensorRate":I
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x10e001f

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    .line 1105
    .local v0, "initialLightSensorRate":I
    const/4 v1, -0x1

    if-ne v0, v1, :cond_d8

    .line 1106
    move v0, v10

    move/from16 v51, v0

    goto :goto_ff

    .line 1107
    :cond_d8
    if-le v0, v10, :cond_fd

    .line 1108
    iget-object v1, v14, Lcom/android/server/display/DisplayPowerController;->mTag:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Expected config_autoBrightnessInitialLightSensorRate ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ") to be less than or equal to config_autoBrightnessLightSensorRate ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ")."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1113
    :cond_fd
    move/from16 v51, v0

    .end local v0    # "initialLightSensorRate":I
    .local v51, "initialLightSensorRate":I
    :goto_ff
    invoke-direct/range {p0 .. p0}, Lcom/android/server/display/DisplayPowerController;->loadAmbientLightSensor()V

    .line 1116
    iget-object v0, v14, Lcom/android/server/display/DisplayPowerController;->mBrightnessTracker:Lcom/android/server/display/BrightnessTracker;

    if-eqz v0, :cond_111

    iget v0, v14, Lcom/android/server/display/DisplayPowerController;->mDisplayId:I

    if-nez v0, :cond_111

    .line 1117
    iget-object v0, v14, Lcom/android/server/display/DisplayPowerController;->mBrightnessTracker:Lcom/android/server/display/BrightnessTracker;

    iget-object v1, v14, Lcom/android/server/display/DisplayPowerController;->mLightSensor:Landroid/hardware/Sensor;

    invoke-virtual {v0, v1}, Lcom/android/server/display/BrightnessTracker;->setLightSensor(Landroid/hardware/Sensor;)V

    .line 1120
    :cond_111
    iget-object v0, v14, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessController:Lcom/android/server/display/AutomaticBrightnessController;

    if-eqz v0, :cond_11a

    .line 1121
    iget-object v0, v14, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessController:Lcom/android/server/display/AutomaticBrightnessController;

    invoke-virtual {v0}, Lcom/android/server/display/AutomaticBrightnessController;->stop()V

    .line 1123
    :cond_11a
    iget-object v0, v14, Lcom/android/server/display/DisplayPowerController;->mInjector:Lcom/android/server/display/DisplayPowerController$Injector;

    .line 1124
    invoke-virtual/range {p2 .. p2}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v2

    iget-object v3, v14, Lcom/android/server/display/DisplayPowerController;->mSensorManager:Landroid/hardware/SensorManager;

    iget-object v4, v14, Lcom/android/server/display/DisplayPowerController;->mLightSensor:Landroid/hardware/Sensor;

    iget v9, v14, Lcom/android/server/display/DisplayPowerController;->mDozeScaleFactor:F

    iget-object v1, v14, Lcom/android/server/display/DisplayPowerController;->mContext:Landroid/content/Context;

    move-object/from16 v25, v1

    iget-object v1, v14, Lcom/android/server/display/DisplayPowerController;->mBrightnessRangeController:Lcom/android/server/display/BrightnessRangeController;

    move-object/from16 v26, v1

    iget-object v1, v14, Lcom/android/server/display/DisplayPowerController;->mBrightnessThrottler:Lcom/android/server/display/BrightnessThrottler;

    move-object/from16 v27, v1

    iget-object v1, v14, Lcom/android/server/display/DisplayPowerController;->mDisplayDeviceConfig:Lcom/android/server/display/DisplayDeviceConfig;

    .line 1132
    invoke-virtual {v1}, Lcom/android/server/display/DisplayDeviceConfig;->getAmbientHorizonShort()I

    move-result v28

    iget-object v1, v14, Lcom/android/server/display/DisplayPowerController;->mDisplayDeviceConfig:Lcom/android/server/display/DisplayDeviceConfig;

    .line 1133
    invoke-virtual {v1}, Lcom/android/server/display/DisplayDeviceConfig;->getAmbientHorizonLong()I

    move-result v29

    iget-object v1, v14, Lcom/android/server/display/DisplayPowerController;->mBrightnessClamperController:Lcom/android/server/display/brightness/clamper/BrightnessClamperController;

    move-object/from16 v32, v1

    iget-object v1, v14, Lcom/android/server/display/DisplayPowerController;->mFlags:Lcom/android/server/display/feature/DisplayManagerFlags;

    move-object/from16 v33, v1

    .line 1123
    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    move-object/from16 v1, p0

    move-object v5, v12

    move/from16 v6, v50

    move/from16 v52, v10

    .end local v10    # "lightSensorRate":I
    .local v52, "lightSensorRate":I
    move-object/from16 v53, v11

    .end local v11    # "dozeModeBrightnessMapper":Lcom/android/server/display/BrightnessMappingStrategy;
    .local v53, "dozeModeBrightnessMapper":Lcom/android/server/display/BrightnessMappingStrategy;
    move/from16 v11, v51

    move-object/from16 v54, v12

    move-object/from16 v55, v13

    .end local v12    # "brightnessMappers":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/display/BrightnessMappingStrategy;>;"
    .end local v13    # "defaultModeBrightnessMapper":Lcom/android/server/display/BrightnessMappingStrategy;
    .local v54, "brightnessMappers":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/display/BrightnessMappingStrategy;>;"
    .local v55, "defaultModeBrightnessMapper":Lcom/android/server/display/BrightnessMappingStrategy;
    move-wide/from16 v12, v41

    move-wide/from16 v14, v43

    move-wide/from16 v16, v45

    move-wide/from16 v18, v47

    move/from16 v20, v49

    move-object/from16 v21, v37

    move-object/from16 v22, v38

    move-object/from16 v23, v39

    move-object/from16 v24, v40

    move/from16 v30, v35

    move/from16 v31, v36

    invoke-virtual/range {v0 .. v33}, Lcom/android/server/display/DisplayPowerController$Injector;->getAutomaticBrightnessController(Lcom/android/server/display/AutomaticBrightnessController$Callbacks;Landroid/os/Looper;Landroid/hardware/SensorManager;Landroid/hardware/Sensor;Landroid/util/SparseArray;IFFFIIJJJJZLcom/android/server/display/config/HysteresisLevels;Lcom/android/server/display/config/HysteresisLevels;Lcom/android/server/display/config/HysteresisLevels;Lcom/android/server/display/config/HysteresisLevels;Landroid/content/Context;Lcom/android/server/display/BrightnessRangeController;Lcom/android/server/display/BrightnessThrottler;IIFFLcom/android/server/display/brightness/clamper/BrightnessClamperController;Lcom/android/server/display/feature/DisplayManagerFlags;)Lcom/android/server/display/AutomaticBrightnessController;

    move-result-object v0

    iput-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessController:Lcom/android/server/display/AutomaticBrightnessController;

    .line 1135
    iget-object v3, v1, Lcom/android/server/display/DisplayPowerController;->mDisplayBrightnessController:Lcom/android/server/display/brightness/DisplayBrightnessController;

    iget-object v4, v1, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessController:Lcom/android/server/display/AutomaticBrightnessController;

    iget-object v5, v1, Lcom/android/server/display/DisplayPowerController;->mSensorManager:Landroid/hardware/SensorManager;

    iget-object v6, v1, Lcom/android/server/display/DisplayPowerController;->mDisplayDeviceConfig:Lcom/android/server/display/DisplayDeviceConfig;

    iget-object v7, v1, Lcom/android/server/display/DisplayPowerController;->mHandler:Lcom/android/server/display/DisplayPowerController$DisplayControllerHandler;

    iget-boolean v9, v1, Lcom/android/server/display/DisplayPowerController;->mIsEnabled:Z

    iget v10, v1, Lcom/android/server/display/DisplayPowerController;->mLeadDisplayId:I

    move-object/from16 v8, v55

    invoke-virtual/range {v3 .. v10}, Lcom/android/server/display/brightness/DisplayBrightnessController;->setUpAutoBrightness(Lcom/android/server/display/AutomaticBrightnessController;Landroid/hardware/SensorManager;Lcom/android/server/display/DisplayDeviceConfig;Landroid/os/Handler;Lcom/android/server/display/BrightnessMappingStrategy;ZI)V

    .line 1138
    new-instance v0, Lcom/android/internal/util/RingBuffer;

    const-class v2, Lcom/android/server/display/brightness/BrightnessEvent;

    const/16 v3, 0x64

    invoke-direct {v0, v2, v3}, Lcom/android/internal/util/RingBuffer;-><init>(Ljava/lang/Class;I)V

    iput-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mBrightnessEventRingBuffer:Lcom/android/internal/util/RingBuffer;

    .line 1140
    iget-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mFlags:Lcom/android/server/display/feature/DisplayManagerFlags;

    invoke-virtual {v0}, Lcom/android/server/display/feature/DisplayManagerFlags;->isRefactorDisplayPowerControllerEnabled()Z

    move-result v0

    if-nez v0, :cond_1cb

    .line 1141
    iget-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mScreenOffBrightnessSensorController:Lcom/android/server/display/ScreenOffBrightnessSensorController;

    if-eqz v0, :cond_1a6

    .line 1142
    iget-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mScreenOffBrightnessSensorController:Lcom/android/server/display/ScreenOffBrightnessSensorController;

    invoke-virtual {v0}, Lcom/android/server/display/ScreenOffBrightnessSensorController;->stop()V

    .line 1143
    const/4 v0, 0x0

    iput-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mScreenOffBrightnessSensorController:Lcom/android/server/display/ScreenOffBrightnessSensorController;

    .line 1145
    :cond_1a6
    invoke-direct/range {p0 .. p0}, Lcom/android/server/display/DisplayPowerController;->loadScreenOffBrightnessSensor()V

    .line 1146
    iget-object v0, v1, Lcom/android/server/display/DisplayPowerController;->mDisplayDeviceConfig:Lcom/android/server/display/DisplayDeviceConfig;

    .line 1147
    invoke-virtual {v0}, Lcom/android/server/display/DisplayDeviceConfig;->getScreenOffBrightnessSensorValueToLux()[I

    move-result-object v0

    .line 1148
    .local v0, "sensorValueToLux":[I
    iget-object v2, v1, Lcom/android/server/display/DisplayPowerController;->mScreenOffBrightnessSensor:Landroid/hardware/Sensor;

    if-eqz v2, :cond_1cb

    if-eqz v0, :cond_1cb

    .line 1149
    iget-object v3, v1, Lcom/android/server/display/DisplayPowerController;->mInjector:Lcom/android/server/display/DisplayPowerController$Injector;

    iget-object v4, v1, Lcom/android/server/display/DisplayPowerController;->mSensorManager:Landroid/hardware/SensorManager;

    iget-object v5, v1, Lcom/android/server/display/DisplayPowerController;->mScreenOffBrightnessSensor:Landroid/hardware/Sensor;

    iget-object v6, v1, Lcom/android/server/display/DisplayPowerController;->mHandler:Lcom/android/server/display/DisplayPowerController$DisplayControllerHandler;

    new-instance v7, Lcom/android/server/display/DisplayPowerController$$ExternalSyntheticLambda2;

    invoke-direct {v7}, Lcom/android/server/display/DisplayPowerController$$ExternalSyntheticLambda2;-><init>()V

    .line 1150
    move-object v8, v0

    move-object/from16 v9, v55

    invoke-virtual/range {v3 .. v9}, Lcom/android/server/display/DisplayPowerController$Injector;->getScreenOffBrightnessSensorController(Landroid/hardware/SensorManager;Landroid/hardware/Sensor;Landroid/os/Handler;Lcom/android/server/display/ScreenOffBrightnessSensorController$Clock;[ILcom/android/server/display/BrightnessMappingStrategy;)Lcom/android/server/display/ScreenOffBrightnessSensorController;

    move-result-object v2

    iput-object v2, v1, Lcom/android/server/display/DisplayPowerController;->mScreenOffBrightnessSensorController:Lcom/android/server/display/ScreenOffBrightnessSensorController;

    .line 1159
    .end local v0    # "sensorValueToLux":[I
    .end local v37    # "ambientBrightnessThresholds":Lcom/android/server/display/config/HysteresisLevels;
    .end local v38    # "screenBrightnessThresholds":Lcom/android/server/display/config/HysteresisLevels;
    .end local v39    # "ambientBrightnessThresholdsIdle":Lcom/android/server/display/config/HysteresisLevels;
    .end local v40    # "screenBrightnessThresholdsIdle":Lcom/android/server/display/config/HysteresisLevels;
    .end local v41    # "brighteningLightDebounce":J
    .end local v43    # "darkeningLightDebounce":J
    .end local v45    # "brighteningLightDebounceIdle":J
    .end local v47    # "darkeningLightDebounceIdle":J
    .end local v49    # "autoBrightnessResetAmbientLuxAfterWarmUp":Z
    .end local v50    # "lightSensorWarmUpTimeConfig":I
    .end local v51    # "initialLightSensorRate":I
    .end local v52    # "lightSensorRate":I
    :cond_1cb
    goto :goto_1d5

    .line 1160
    .end local v53    # "dozeModeBrightnessMapper":Lcom/android/server/display/BrightnessMappingStrategy;
    .end local v54    # "brightnessMappers":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/display/BrightnessMappingStrategy;>;"
    .end local v55    # "defaultModeBrightnessMapper":Lcom/android/server/display/BrightnessMappingStrategy;
    .restart local v11    # "dozeModeBrightnessMapper":Lcom/android/server/display/BrightnessMappingStrategy;
    .restart local v12    # "brightnessMappers":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/display/BrightnessMappingStrategy;>;"
    .restart local v13    # "defaultModeBrightnessMapper":Lcom/android/server/display/BrightnessMappingStrategy;
    :cond_1cc
    move-object/from16 v53, v11

    move-object/from16 v54, v12

    move-object/from16 v55, v13

    move-object v1, v14

    .end local v11    # "dozeModeBrightnessMapper":Lcom/android/server/display/BrightnessMappingStrategy;
    .end local v12    # "brightnessMappers":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/display/BrightnessMappingStrategy;>;"
    .end local v13    # "defaultModeBrightnessMapper":Lcom/android/server/display/BrightnessMappingStrategy;
    .restart local v53    # "dozeModeBrightnessMapper":Lcom/android/server/display/BrightnessMappingStrategy;
    .restart local v54    # "brightnessMappers":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/display/BrightnessMappingStrategy;>;"
    .restart local v55    # "defaultModeBrightnessMapper":Lcom/android/server/display/BrightnessMappingStrategy;
    iput-boolean v0, v1, Lcom/android/server/display/DisplayPowerController;->mUseSoftwareAutoBrightnessConfig:Z

    .line 1162
    :goto_1d5
    return-void
.end method

.method private static skipRampStateToString(I)Ljava/lang/String;
    .registers 2
    .param p0, "state"    # I

    .line 2766
    packed-switch p0, :pswitch_data_12

    .line 2774
    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 2772
    :pswitch_8
    const-string v0, "RAMP_STATE_SKIP_AUTOBRIGHT"

    return-object v0

    .line 2770
    :pswitch_b
    const-string v0, "RAMP_STATE_SKIP_INITIAL"

    return-object v0

    .line 2768
    :pswitch_e
    const-string v0, "RAMP_STATE_SKIP_NONE"

    return-object v0

    nop

    :pswitch_data_12
    .packed-switch 0x0
        :pswitch_e
        :pswitch_b
        :pswitch_8
    .end packed-switch
.end method

.method private unblockScreenOff()V
    .registers 7

    .line 2106
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mPendingScreenOffUnblocker:Lcom/android/server/display/DisplayPowerController$ScreenOffUnblocker;

    if-eqz v0, :cond_32

    .line 2107
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mPendingScreenOffUnblocker:Lcom/android/server/display/DisplayPowerController$ScreenOffUnblocker;

    .line 2108
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/android/server/display/DisplayPowerController;->mScreenOffBlockStartRealTime:J

    sub-long/2addr v0, v2

    .line 2109
    .local v0, "delay":J
    iget-object v2, p0, Lcom/android/server/display/DisplayPowerController;->mTag:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unblocked screen off after "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " ms"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2110
    const-string v2, "Screen off blocked"

    const/4 v3, 0x0

    const-wide/32 v4, 0x20000

    invoke-static {v4, v5, v2, v3}, Landroid/os/Trace;->asyncTraceEnd(JLjava/lang/String;I)V

    .line 2112
    .end local v0    # "delay":J
    :cond_32
    return-void
.end method

.method private unblockScreenOn()V
    .registers 7

    .line 2088
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mPendingScreenOnUnblocker:Lcom/android/server/display/DisplayPowerController$ScreenOnUnblocker;

    if-eqz v0, :cond_32

    .line 2089
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mPendingScreenOnUnblocker:Lcom/android/server/display/DisplayPowerController$ScreenOnUnblocker;

    .line 2090
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/android/server/display/DisplayPowerController;->mScreenOnBlockStartRealTime:J

    sub-long/2addr v0, v2

    .line 2091
    .local v0, "delay":J
    iget-object v2, p0, Lcom/android/server/display/DisplayPowerController;->mTag:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unblocked screen on after "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " ms"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2092
    const-string v2, "Screen on blocked"

    const/4 v3, 0x0

    const-wide/32 v4, 0x20000

    invoke-static {v4, v5, v2, v3}, Landroid/os/Trace;->asyncTraceEnd(JLjava/lang/String;I)V

    .line 2094
    .end local v0    # "delay":J
    :cond_32
    return-void
.end method

.method private unblockScreenOnByDisplayOffload()V
    .registers 7

    .line 2146
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mPendingScreenOnUnblockerByDisplayOffload:Ljava/lang/Runnable;

    if-nez v0, :cond_5

    .line 2147
    return-void

    .line 2149
    :cond_5
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mPendingScreenOnUnblockerByDisplayOffload:Ljava/lang/Runnable;

    .line 2150
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/android/server/display/DisplayPowerController;->mScreenOnBlockByDisplayOffloadStartRealTime:J

    sub-long/2addr v0, v2

    .line 2151
    .local v0, "delay":J
    iget-object v2, p0, Lcom/android/server/display/DisplayPowerController;->mTag:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unblocked screen on for offloading after "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " ms"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2152
    const-string v2, "Screen on blocked by displayoffload"

    const/4 v3, 0x0

    const-wide/32 v4, 0x20000

    invoke-static {v4, v5, v2, v3}, Landroid/os/Trace;->asyncTraceEnd(JLjava/lang/String;I)V

    .line 2154
    return-void
.end method

.method private updatePowerState()V
    .registers 4

    .line 1288
    const-string v0, "DisplayPowerController#updatePowerState"

    const-wide/32 v1, 0x20000

    invoke-static {v1, v2, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 1290
    invoke-direct {p0}, Lcom/android/server/display/DisplayPowerController;->updatePowerStateInternal()V

    .line 1291
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 1292
    return-void
.end method

.method private updatePowerStateInternal()V
    .registers 42

    .line 1296
    move-object/from16 v8, p0

    const/4 v1, 0x0

    .line 1298
    .local v1, "mustNotify":Z
    const/4 v2, 0x0

    .line 1299
    .local v2, "mustInitialize":Z
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mBrightnessReasonTemp:Lcom/android/server/display/brightness/BrightnessReason;

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Lcom/android/server/display/brightness/BrightnessReason;->set(Lcom/android/server/display/brightness/BrightnessReason;)V

    .line 1300
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mTempBrightnessEvent:Lcom/android/server/display/brightness/BrightnessEvent;

    invoke-virtual {v0}, Lcom/android/server/display/brightness/BrightnessEvent;->reset()V

    .line 1302
    iget-object v3, v8, Lcom/android/server/display/DisplayPowerController;->mLock:Ljava/lang/Object;

    monitor-enter v3

    .line 1303
    :try_start_12
    iget-boolean v0, v8, Lcom/android/server/display/DisplayPowerController;->mStopped:Z

    if-eqz v0, :cond_1b

    .line 1304
    monitor-exit v3

    return-void

    .line 1332
    :catchall_18
    move-exception v0

    goto/16 :goto_888

    .line 1306
    :cond_1b
    const/4 v0, 0x0

    iput-boolean v0, v8, Lcom/android/server/display/DisplayPowerController;->mPendingUpdatePowerStateLocked:Z

    .line 1307
    iget-object v4, v8, Lcom/android/server/display/DisplayPowerController;->mPendingRequestLocked:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    if-nez v4, :cond_24

    .line 1308
    monitor-exit v3

    return-void

    .line 1311
    :cond_24
    iget-object v4, v8, Lcom/android/server/display/DisplayPowerController;->mPowerRequest:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    if-nez v4, :cond_3d

    .line 1312
    new-instance v4, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    iget-object v5, v8, Lcom/android/server/display/DisplayPowerController;->mPendingRequestLocked:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    invoke-direct {v4, v5}, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;-><init>(Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;)V

    iput-object v4, v8, Lcom/android/server/display/DisplayPowerController;->mPowerRequest:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    .line 1313
    iget-object v4, v8, Lcom/android/server/display/DisplayPowerController;->mDisplayPowerProximityStateController:Lcom/android/server/display/DisplayPowerProximityStateController;

    invoke-virtual {v4}, Lcom/android/server/display/DisplayPowerProximityStateController;->updatePendingProximityRequestsLocked()V

    .line 1314
    iput-boolean v0, v8, Lcom/android/server/display/DisplayPowerController;->mPendingRequestChangedLocked:Z

    .line 1315
    const/4 v2, 0x1

    .line 1318
    const/4 v4, 0x3

    move v9, v2

    move v10, v4

    .local v4, "previousPolicy":I
    goto :goto_5e

    .line 1319
    .end local v4    # "previousPolicy":I
    :cond_3d
    iget-boolean v4, v8, Lcom/android/server/display/DisplayPowerController;->mPendingRequestChangedLocked:Z

    if-eqz v4, :cond_58

    .line 1320
    iget-object v4, v8, Lcom/android/server/display/DisplayPowerController;->mPowerRequest:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    iget v4, v4, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;->policy:I

    .line 1321
    .restart local v4    # "previousPolicy":I
    iget-object v5, v8, Lcom/android/server/display/DisplayPowerController;->mPowerRequest:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    iget-object v6, v8, Lcom/android/server/display/DisplayPowerController;->mPendingRequestLocked:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    invoke-virtual {v5, v6}, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;->copyFrom(Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;)V

    .line 1322
    iget-object v5, v8, Lcom/android/server/display/DisplayPowerController;->mDisplayPowerProximityStateController:Lcom/android/server/display/DisplayPowerProximityStateController;

    invoke-virtual {v5}, Lcom/android/server/display/DisplayPowerProximityStateController;->updatePendingProximityRequestsLocked()V

    .line 1323
    iput-boolean v0, v8, Lcom/android/server/display/DisplayPowerController;->mPendingRequestChangedLocked:Z

    .line 1324
    iput-boolean v0, v8, Lcom/android/server/display/DisplayPowerController;->mDisplayReadyLocked:Z

    move v9, v2

    move v10, v4

    goto :goto_5e

    .line 1326
    .end local v4    # "previousPolicy":I
    :cond_58
    iget-object v4, v8, Lcom/android/server/display/DisplayPowerController;->mPowerRequest:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    iget v4, v4, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;->policy:I
    :try_end_5c
    .catchall {:try_start_12 .. :try_end_5c} :catchall_18

    move v9, v2

    move v10, v4

    .line 1329
    .end local v2    # "mustInitialize":Z
    .local v9, "mustInitialize":Z
    .local v10, "previousPolicy":I
    :goto_5e
    :try_start_5e
    iget-boolean v2, v8, Lcom/android/server/display/DisplayPowerController;->mDisplayReadyLocked:Z

    const/4 v11, 0x1

    if-nez v2, :cond_65

    move v2, v11

    goto :goto_66

    :cond_65
    move v2, v0

    :goto_66
    move v1, v2

    .line 1331
    iget-object v2, v8, Lcom/android/server/display/DisplayPowerController;->mDisplayBrightnessFollowers:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->clone()Landroid/util/SparseArray;

    move-result-object v2

    move-object v12, v2

    .line 1332
    .local v12, "displayBrightnessFollowers":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/display/DisplayPowerControllerInterface;>;"
    monitor-exit v3
    :try_end_6f
    .catchall {:try_start_5e .. :try_end_6f} :catchall_883

    .line 1334
    iget-object v2, v8, Lcom/android/server/display/DisplayPowerController;->mDisplayStateController:Lcom/android/server/display/state/DisplayStateController;

    iget-object v3, v8, Lcom/android/server/display/DisplayPowerController;->mPowerRequest:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    iget-boolean v4, v8, Lcom/android/server/display/DisplayPowerController;->mIsEnabled:Z

    iget-boolean v5, v8, Lcom/android/server/display/DisplayPowerController;->mIsInTransition:Z

    .line 1336
    invoke-virtual {v2, v3, v4, v5}, Lcom/android/server/display/state/DisplayStateController;->updateDisplayState(Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;ZZ)Landroid/util/Pair;

    move-result-object v13

    .line 1337
    .local v13, "stateAndReason":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Integer;>;"
    iget-object v2, v13, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 1340
    .local v2, "state":I
    if-eqz v9, :cond_91

    .line 1341
    invoke-direct/range {p0 .. p0}, Lcom/android/server/display/DisplayPowerController;->readyToUpdateDisplayState()Z

    move-result v3

    if-eqz v3, :cond_8d

    move v3, v2

    goto :goto_8e

    :cond_8d
    move v3, v0

    :goto_8e
    invoke-direct {v8, v3}, Lcom/android/server/display/DisplayPowerController;->initialize(I)V

    .line 1344
    :cond_91
    iget-object v3, v8, Lcom/android/server/display/DisplayPowerController;->mFlags:Lcom/android/server/display/feature/DisplayManagerFlags;

    invoke-virtual {v3}, Lcom/android/server/display/feature/DisplayManagerFlags;->isOffloadDozeOverrideHoldsWakelockEnabled()Z

    move-result v3

    const/4 v14, 0x5

    if-eqz v3, :cond_b2

    .line 1349
    iget-object v3, v8, Lcom/android/server/display/DisplayPowerController;->mPowerState:Lcom/android/server/display/DisplayPowerState;

    invoke-virtual {v3}, Lcom/android/server/display/DisplayPowerState;->getScreenState()I

    move-result v3

    if-eq v3, v2, :cond_b2

    .line 1351
    iget-object v3, v8, Lcom/android/server/display/DisplayPowerController;->mLock:Ljava/lang/Object;

    monitor-enter v3

    .line 1352
    :try_start_a5
    iget-boolean v4, v8, Lcom/android/server/display/DisplayPowerController;->mDisplayReadyLocked:Z

    .line 1353
    .local v4, "wasReady":Z
    iput-boolean v0, v8, Lcom/android/server/display/DisplayPowerController;->mDisplayReadyLocked:Z

    .line 1354
    const/4 v1, 0x1

    .line 1355
    monitor-exit v3
    :try_end_ab
    .catchall {:try_start_a5 .. :try_end_ab} :catchall_b4

    .line 1357
    if-eqz v4, :cond_b2

    .line 1362
    iget-object v3, v8, Lcom/android/server/display/DisplayPowerController;->mWakelockController:Lcom/android/server/display/WakelockController;

    invoke-virtual {v3, v14}, Lcom/android/server/display/WakelockController;->acquireWakelock(I)Z

    .line 1371
    .end local v4    # "wasReady":Z
    :cond_b2
    move v15, v1

    goto :goto_b7

    .line 1355
    :catchall_b4
    move-exception v0

    :try_start_b5
    monitor-exit v3
    :try_end_b6
    .catchall {:try_start_b5 .. :try_end_b6} :catchall_b4

    throw v0

    .line 1371
    .end local v1    # "mustNotify":Z
    .local v15, "mustNotify":Z
    :goto_b7
    iget-object v1, v13, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    .line 1372
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget-object v3, v8, Lcom/android/server/display/DisplayPowerController;->mDisplayStateController:Lcom/android/server/display/state/DisplayStateController;

    .line 1373
    invoke-virtual {v3}, Lcom/android/server/display/state/DisplayStateController;->shouldPerformScreenOffTransition()Z

    move-result v3

    .line 1371
    invoke-direct {v8, v2, v1, v3}, Lcom/android/server/display/DisplayPowerController;->animateScreenStateChange(IIZ)V

    .line 1374
    iget-object v1, v8, Lcom/android/server/display/DisplayPowerController;->mPowerState:Lcom/android/server/display/DisplayPowerState;

    invoke-virtual {v1}, Lcom/android/server/display/DisplayPowerState;->getScreenState()I

    move-result v7

    .line 1376
    .end local v2    # "state":I
    .local v7, "state":I
    iget-object v1, v8, Lcom/android/server/display/DisplayPowerController;->mDisplayBrightnessController:Lcom/android/server/display/brightness/DisplayBrightnessController;

    iget-object v2, v8, Lcom/android/server/display/DisplayPowerController;->mPowerRequest:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    iget-object v3, v8, Lcom/android/server/display/DisplayPowerController;->mDisplayOffloadSession:Landroid/hardware/display/DisplayManagerInternal$DisplayOffloadSession;

    .line 1377
    invoke-virtual {v1, v2, v7, v3}, Lcom/android/server/display/brightness/DisplayBrightnessController;->updateBrightness(Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;ILandroid/hardware/display/DisplayManagerInternal$DisplayOffloadSession;)Lcom/android/server/display/DisplayBrightnessState;

    move-result-object v23

    .line 1378
    .local v23, "displayBrightnessState":Lcom/android/server/display/DisplayBrightnessState;
    invoke-virtual/range {v23 .. v23}, Lcom/android/server/display/DisplayBrightnessState;->getBrightness()F

    move-result v1

    .line 1379
    .local v1, "brightnessState":F
    invoke-virtual/range {v23 .. v23}, Lcom/android/server/display/DisplayBrightnessState;->getBrightness()F

    move-result v2

    .line 1380
    .local v2, "rawBrightnessState":F
    iget-object v3, v8, Lcom/android/server/display/DisplayPowerController;->mBrightnessReasonTemp:Lcom/android/server/display/brightness/BrightnessReason;

    invoke-virtual/range {v23 .. v23}, Lcom/android/server/display/DisplayBrightnessState;->getBrightnessReason()Lcom/android/server/display/brightness/BrightnessReason;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/android/server/display/brightness/BrightnessReason;->set(Lcom/android/server/display/brightness/BrightnessReason;)V

    .line 1381
    invoke-virtual/range {v23 .. v23}, Lcom/android/server/display/DisplayBrightnessState;->isSlowChange()Z

    move-result v3

    .line 1383
    .local v3, "slowChange":Z
    invoke-virtual/range {v23 .. v23}, Lcom/android/server/display/DisplayBrightnessState;->getCustomAnimationRate()F

    move-result v4

    .line 1384
    .local v4, "customAnimationRate":F
    invoke-virtual/range {v23 .. v23}, Lcom/android/server/display/DisplayBrightnessState;->getBrightnessAdjustmentFlag()I

    move-result v5

    .line 1385
    .local v5, "brightnessAdjustmentFlags":I
    iget-object v6, v8, Lcom/android/server/display/DisplayPowerController;->mDisplayBrightnessController:Lcom/android/server/display/brightness/DisplayBrightnessController;

    .line 1386
    invoke-virtual {v6}, Lcom/android/server/display/brightness/DisplayBrightnessController;->getIsUserSetScreenBrightnessUpdated()Z

    move-result v24

    .line 1387
    .local v24, "userSetBrightnessChanged":Z
    invoke-virtual/range {v23 .. v23}, Lcom/android/server/display/DisplayBrightnessState;->getBrightnessEvent()Lcom/android/server/display/brightness/BrightnessEvent;

    move-result-object v6

    if-eqz v6, :cond_10a

    .line 1388
    iget-object v6, v8, Lcom/android/server/display/DisplayPowerController;->mTempBrightnessEvent:Lcom/android/server/display/brightness/BrightnessEvent;

    invoke-virtual/range {v23 .. v23}, Lcom/android/server/display/DisplayBrightnessState;->getBrightnessEvent()Lcom/android/server/display/brightness/BrightnessEvent;

    move-result-object v14

    invoke-virtual {v6, v14}, Lcom/android/server/display/brightness/BrightnessEvent;->copyFrom(Lcom/android/server/display/brightness/BrightnessEvent;)V

    .line 1391
    :cond_10a
    iget-object v6, v8, Lcom/android/server/display/DisplayPowerController;->mDisplayBrightnessController:Lcom/android/server/display/brightness/DisplayBrightnessController;

    .line 1392
    invoke-virtual {v6}, Lcom/android/server/display/brightness/DisplayBrightnessController;->isAllowAutoBrightnessWhileDozing()Z

    move-result v14

    .line 1394
    .local v14, "allowAutoBrightnessWhileDozing":Z
    iget-object v6, v8, Lcom/android/server/display/DisplayPowerController;->mFlags:Lcom/android/server/display/feature/DisplayManagerFlags;

    invoke-virtual {v6}, Lcom/android/server/display/feature/DisplayManagerFlags;->isRefactorDisplayPowerControllerEnabled()Z

    move-result v6

    if-nez v6, :cond_141

    .line 1397
    iget-object v6, v8, Lcom/android/server/display/DisplayPowerController;->mScreenOffBrightnessSensorController:Lcom/android/server/display/ScreenOffBrightnessSensorController;

    if-eqz v6, :cond_13f

    .line 1398
    iget-object v6, v8, Lcom/android/server/display/DisplayPowerController;->mScreenOffBrightnessSensorController:Lcom/android/server/display/ScreenOffBrightnessSensorController;

    .line 1399
    invoke-virtual/range {v23 .. v23}, Lcom/android/server/display/DisplayBrightnessState;->getShouldUseAutoBrightness()Z

    move-result v16

    if-eqz v16, :cond_139

    iget-boolean v0, v8, Lcom/android/server/display/DisplayPowerController;->mIsEnabled:Z

    if-eqz v0, :cond_139

    if-eq v7, v11, :cond_12f

    const/4 v0, 0x3

    if-ne v7, v0, :cond_130

    if-nez v14, :cond_130

    :cond_12f
    goto :goto_132

    :cond_130
    const/4 v11, -0x1

    goto :goto_13a

    :goto_132
    iget v0, v8, Lcom/android/server/display/DisplayPowerController;->mLeadDisplayId:I

    const/4 v11, -0x1

    if-ne v0, v11, :cond_13a

    const/4 v0, 0x1

    goto :goto_13b

    :cond_139
    const/4 v11, -0x1

    :cond_13a
    :goto_13a
    const/4 v0, 0x0

    :goto_13b
    invoke-virtual {v6, v0}, Lcom/android/server/display/ScreenOffBrightnessSensorController;->setLightSensorEnabled(Z)V

    goto :goto_142

    .line 1397
    :cond_13f
    const/4 v11, -0x1

    goto :goto_142

    .line 1394
    :cond_141
    const/4 v11, -0x1

    .line 1408
    :goto_142
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessStrategy:Lcom/android/server/display/brightness/strategy/AutomaticBrightnessStrategy2;

    .line 1409
    invoke-virtual {v0}, Lcom/android/server/display/brightness/strategy/AutomaticBrightnessStrategy2;->isShortTermModelActive()Z

    move-result v6

    .line 1410
    .local v6, "wasShortTermModelActive":Z
    invoke-virtual/range {v23 .. v23}, Lcom/android/server/display/DisplayBrightnessState;->isUserInitiatedChange()Z

    move-result v0

    .line 1412
    .local v0, "userInitiatedChange":Z
    iget-object v11, v8, Lcom/android/server/display/DisplayPowerController;->mFlags:Lcom/android/server/display/feature/DisplayManagerFlags;

    invoke-virtual {v11}, Lcom/android/server/display/feature/DisplayManagerFlags;->isRefactorDisplayPowerControllerEnabled()Z

    move-result v11

    move/from16 v27, v0

    .end local v0    # "userInitiatedChange":Z
    .local v27, "userInitiatedChange":Z
    if-nez v11, :cond_1b7

    .line 1414
    iget-object v11, v8, Lcom/android/server/display/DisplayPowerController;->mFlags:Lcom/android/server/display/feature/DisplayManagerFlags;

    invoke-virtual {v11}, Lcom/android/server/display/feature/DisplayManagerFlags;->areAutoBrightnessModesEnabled()Z

    move-result v11

    if-eqz v11, :cond_17f

    iget-object v11, v8, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessController:Lcom/android/server/display/AutomaticBrightnessController;

    if-eqz v11, :cond_17f

    iget-object v11, v8, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessController:Lcom/android/server/display/AutomaticBrightnessController;

    .line 1415
    invoke-virtual {v11}, Lcom/android/server/display/AutomaticBrightnessController;->isInIdleMode()Z

    move-result v11

    if-nez v11, :cond_17c

    .line 1418
    iget-object v11, v8, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessController:Lcom/android/server/display/AutomaticBrightnessController;

    invoke-static {v7}, Landroid/view/Display;->isDozeState(I)Z

    move-result v16

    if-eqz v16, :cond_174

    .line 1419
    const/4 v0, 0x2

    goto :goto_175

    :cond_174
    const/4 v0, 0x0

    .line 1418
    :goto_175
    move/from16 v28, v2

    const/4 v2, 0x0

    .end local v2    # "rawBrightnessState":F
    .local v28, "rawBrightnessState":F
    invoke-virtual {v11, v0, v2}, Lcom/android/server/display/AutomaticBrightnessController;->switchMode(IZ)V

    goto :goto_181

    .line 1415
    .end local v28    # "rawBrightnessState":F
    .restart local v2    # "rawBrightnessState":F
    :cond_17c
    move/from16 v28, v2

    .end local v2    # "rawBrightnessState":F
    .restart local v28    # "rawBrightnessState":F
    goto :goto_181

    .line 1414
    .end local v28    # "rawBrightnessState":F
    .restart local v2    # "rawBrightnessState":F
    :cond_17f
    move/from16 v28, v2

    .line 1423
    .end local v2    # "rawBrightnessState":F
    .restart local v28    # "rawBrightnessState":F
    :goto_181
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessStrategy:Lcom/android/server/display/brightness/strategy/AutomaticBrightnessStrategy2;

    iget-object v2, v8, Lcom/android/server/display/DisplayPowerController;->mBrightnessReasonTemp:Lcom/android/server/display/brightness/BrightnessReason;

    .line 1424
    invoke-virtual {v2}, Lcom/android/server/display/brightness/BrightnessReason;->getReason()I

    move-result v19

    iget-object v2, v8, Lcom/android/server/display/DisplayPowerController;->mPowerRequest:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    iget v2, v2, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;->policy:I

    iget-object v11, v8, Lcom/android/server/display/DisplayPowerController;->mDisplayBrightnessController:Lcom/android/server/display/brightness/DisplayBrightnessController;

    .line 1426
    invoke-virtual {v11}, Lcom/android/server/display/brightness/DisplayBrightnessController;->getLastUserSetScreenBrightness()F

    move-result v21

    .line 1423
    move-object/from16 v16, v0

    move/from16 v17, v7

    move/from16 v18, v14

    move/from16 v20, v2

    move/from16 v22, v24

    invoke-virtual/range {v16 .. v22}, Lcom/android/server/display/brightness/strategy/AutomaticBrightnessStrategy2;->setAutoBrightnessState(IZIIFZ)V

    .line 1431
    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    nop

    if-eqz v0, :cond_1b3

    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessStrategy:Lcom/android/server/display/brightness/strategy/AutomaticBrightnessStrategy2;

    .line 1432
    invoke-virtual {v0}, Lcom/android/server/display/brightness/strategy/AutomaticBrightnessStrategy2;->getAutoBrightnessAdjustmentChanged()Z

    move-result v0

    if-nez v0, :cond_1b1

    if-eqz v24, :cond_1b3

    :cond_1b1
    const/4 v0, 0x1

    goto :goto_1b4

    :cond_1b3
    const/4 v0, 0x0

    :goto_1b4
    move/from16 v27, v0

    .end local v27    # "userInitiatedChange":Z
    .restart local v0    # "userInitiatedChange":Z
    goto :goto_1b9

    .line 1412
    .end local v0    # "userInitiatedChange":Z
    .end local v28    # "rawBrightnessState":F
    .restart local v2    # "rawBrightnessState":F
    .restart local v27    # "userInitiatedChange":Z
    :cond_1b7
    move/from16 v28, v2

    .line 1437
    .end local v2    # "rawBrightnessState":F
    .restart local v28    # "rawBrightnessState":F
    :goto_1b9
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessStrategy:Lcom/android/server/display/brightness/strategy/AutomaticBrightnessStrategy2;

    invoke-virtual {v0}, Lcom/android/server/display/brightness/strategy/AutomaticBrightnessStrategy2;->isAutoBrightnessEnabled()Z

    move-result v0

    if-eqz v0, :cond_1c3

    .line 1438
    const/4 v0, 0x1

    goto :goto_1ce

    .line 1439
    :cond_1c3
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessStrategy:Lcom/android/server/display/brightness/strategy/AutomaticBrightnessStrategy2;

    invoke-virtual {v0}, Lcom/android/server/display/brightness/strategy/AutomaticBrightnessStrategy2;->isAutoBrightnessDisabledDueToDisplayOff()Z

    move-result v0

    if-eqz v0, :cond_1cd

    .line 1440
    const/4 v0, 0x3

    goto :goto_1ce

    .line 1441
    :cond_1cd
    const/4 v0, 0x2

    :goto_1ce
    move v11, v0

    .line 1443
    .local v11, "autoBrightnessState":I
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mBrightnessRangeController:Lcom/android/server/display/BrightnessRangeController;

    invoke-virtual {v0, v11}, Lcom/android/server/display/BrightnessRangeController;->setAutoBrightnessEnabled(I)V

    .line 1445
    nop

    .line 1446
    invoke-virtual/range {v23 .. v23}, Lcom/android/server/display/DisplayBrightnessState;->shouldUpdateScreenBrightnessSetting()Z

    move-result v0

    .line 1447
    .local v0, "updateScreenBrightnessSetting":Z
    iget-object v2, v8, Lcom/android/server/display/DisplayPowerController;->mDisplayBrightnessController:Lcom/android/server/display/brightness/DisplayBrightnessController;

    invoke-virtual {v2}, Lcom/android/server/display/brightness/DisplayBrightnessController;->getCurrentBrightness()F

    move-result v16

    .line 1449
    .local v16, "currentBrightnessSetting":F
    iget-object v2, v8, Lcom/android/server/display/DisplayPowerController;->mFlags:Lcom/android/server/display/feature/DisplayManagerFlags;

    invoke-virtual {v2}, Lcom/android/server/display/feature/DisplayManagerFlags;->isRefactorDisplayPowerControllerEnabled()Z

    move-result v2

    move/from16 v17, v0

    .end local v0    # "updateScreenBrightnessSetting":Z
    .local v17, "updateScreenBrightnessSetting":Z
    if-nez v2, :cond_27b

    .line 1451
    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v2

    nop

    if-nez v2, :cond_203

    iget-object v2, v8, Lcom/android/server/display/DisplayPowerController;->mBrightnessReasonTemp:Lcom/android/server/display/brightness/BrightnessReason;

    .line 1452
    invoke-virtual {v2}, Lcom/android/server/display/brightness/BrightnessReason;->getReason()I

    move-result v2

    const/16 v0, 0xb

    if-ne v2, v0, :cond_1fb

    goto :goto_203

    .line 1483
    :cond_1fb
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessStrategy:Lcom/android/server/display/brightness/strategy/AutomaticBrightnessStrategy2;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/android/server/display/brightness/strategy/AutomaticBrightnessStrategy2;->setAutoBrightnessApplied(Z)V

    goto/16 :goto_27b

    .line 1453
    :cond_203
    :goto_203
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessStrategy:Lcom/android/server/display/brightness/strategy/AutomaticBrightnessStrategy2;

    invoke-virtual {v0}, Lcom/android/server/display/brightness/strategy/AutomaticBrightnessStrategy2;->isAutoBrightnessEnabled()Z

    move-result v0

    if-eqz v0, :cond_27b

    .line 1454
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessStrategy:Lcom/android/server/display/brightness/strategy/AutomaticBrightnessStrategy2;

    iget-object v2, v8, Lcom/android/server/display/DisplayPowerController;->mTempBrightnessEvent:Lcom/android/server/display/brightness/BrightnessEvent;

    invoke-virtual {v0, v2}, Lcom/android/server/display/brightness/strategy/AutomaticBrightnessStrategy2;->getAutomaticScreenBrightness(Lcom/android/server/display/brightness/BrightnessEvent;)F

    move-result v1

    .line 1456
    invoke-static {v1}, Lcom/android/server/display/brightness/BrightnessUtils;->isValidBrightnessValue(F)Z

    move-result v0

    if-nez v0, :cond_21f

    const/high16 v0, -0x40800000    # -1.0f

    cmpl-float v0, v1, v0

    if-nez v0, :cond_220

    :cond_21f
    goto :goto_22f

    .line 1477
    :cond_220
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessStrategy:Lcom/android/server/display/brightness/strategy/AutomaticBrightnessStrategy2;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/android/server/display/brightness/strategy/AutomaticBrightnessStrategy2;->setAutoBrightnessApplied(Z)V

    .line 1479
    invoke-virtual/range {v23 .. v23}, Lcom/android/server/display/DisplayBrightnessState;->getBrightness()F

    move-result v1

    move/from16 v0, v17

    move/from16 v2, v28

    goto :goto_27f

    .line 1458
    :goto_22f
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessController:Lcom/android/server/display/AutomaticBrightnessController;

    .line 1459
    invoke-virtual {v0}, Lcom/android/server/display/AutomaticBrightnessController;->getRawAutomaticScreenBrightness()F

    move-result v2

    .line 1463
    .end local v28    # "rawBrightnessState":F
    .restart local v2    # "rawBrightnessState":F
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessStrategy:Lcom/android/server/display/brightness/strategy/AutomaticBrightnessStrategy2;

    invoke-virtual {v0}, Lcom/android/server/display/brightness/strategy/AutomaticBrightnessStrategy2;->hasAppliedAutoBrightness()Z

    move-result v0

    nop

    if-eqz v0, :cond_248

    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessStrategy:Lcom/android/server/display/brightness/strategy/AutomaticBrightnessStrategy2;

    .line 1465
    invoke-virtual {v0}, Lcom/android/server/display/brightness/strategy/AutomaticBrightnessStrategy2;->getAutoBrightnessAdjustmentChanged()Z

    move-result v0

    if-nez v0, :cond_248

    const/4 v0, 0x1

    goto :goto_249

    :cond_248
    const/4 v0, 0x0

    :goto_249
    move v3, v0

    .line 1466
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessStrategy:Lcom/android/server/display/brightness/strategy/AutomaticBrightnessStrategy2;

    .line 1468
    invoke-virtual {v0}, Lcom/android/server/display/brightness/strategy/AutomaticBrightnessStrategy2;->getAutoBrightnessAdjustmentReasonsFlags()I

    move-result v5

    .line 1469
    cmpl-float v0, v16, v1

    if-eqz v0, :cond_256

    const/4 v0, 0x1

    goto :goto_257

    :cond_256
    const/4 v0, 0x0

    .line 1470
    .end local v17    # "updateScreenBrightnessSetting":Z
    .restart local v0    # "updateScreenBrightnessSetting":Z
    :goto_257
    move/from16 v17, v0

    .end local v0    # "updateScreenBrightnessSetting":Z
    .restart local v17    # "updateScreenBrightnessSetting":Z
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessStrategy:Lcom/android/server/display/brightness/strategy/AutomaticBrightnessStrategy2;

    move/from16 v19, v1

    const/4 v1, 0x1

    .end local v1    # "brightnessState":F
    .local v19, "brightnessState":F
    invoke-virtual {v0, v1}, Lcom/android/server/display/brightness/strategy/AutomaticBrightnessStrategy2;->setAutoBrightnessApplied(Z)V

    .line 1471
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mBrightnessReasonTemp:Lcom/android/server/display/brightness/BrightnessReason;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/android/server/display/brightness/BrightnessReason;->setReason(I)V

    .line 1472
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mScreenOffBrightnessSensorController:Lcom/android/server/display/ScreenOffBrightnessSensorController;

    if-eqz v0, :cond_271

    .line 1473
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mScreenOffBrightnessSensorController:Lcom/android/server/display/ScreenOffBrightnessSensorController;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/server/display/ScreenOffBrightnessSensorController;->setLightSensorEnabled(Z)V

    .line 1475
    :cond_271
    const/high16 v0, 0x7fc00000    # Float.NaN

    invoke-virtual {v8, v0}, Lcom/android/server/display/DisplayPowerController;->setBrightnessFromOffload(F)V

    move/from16 v0, v17

    move/from16 v1, v19

    goto :goto_27f

    .line 1487
    .end local v2    # "rawBrightnessState":F
    .end local v19    # "brightnessState":F
    .restart local v1    # "brightnessState":F
    .restart local v28    # "rawBrightnessState":F
    :cond_27b
    :goto_27b
    move/from16 v0, v17

    move/from16 v2, v28

    .end local v17    # "updateScreenBrightnessSetting":Z
    .end local v28    # "rawBrightnessState":F
    .restart local v0    # "updateScreenBrightnessSetting":Z
    .restart local v2    # "rawBrightnessState":F
    :goto_27f
    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v17

    if-nez v17, :cond_289

    .line 1488
    invoke-direct {v8, v1}, Lcom/android/server/display/DisplayPowerController;->clampScreenBrightness(F)F

    move-result v1

    .line 1491
    :cond_289
    invoke-static {v7}, Landroid/view/Display;->isDozeState(I)Z

    move-result v17

    if-eqz v17, :cond_30d

    .line 1496
    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v17

    if-nez v17, :cond_2a6

    .line 1497
    move/from16 v17, v0

    .end local v0    # "updateScreenBrightnessSetting":Z
    .restart local v17    # "updateScreenBrightnessSetting":Z
    invoke-virtual/range {v23 .. v23}, Lcom/android/server/display/DisplayBrightnessState;->getDisplayBrightnessStrategyName()Ljava/lang/String;

    move-result-object v0

    move/from16 v19, v1

    .end local v1    # "brightnessState":F
    .restart local v19    # "brightnessState":F
    const-string v1, "FallbackBrightnessStrategy"

    .line 1498
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2e6

    goto :goto_2aa

    .line 1496
    .end local v17    # "updateScreenBrightnessSetting":Z
    .end local v19    # "brightnessState":F
    .restart local v0    # "updateScreenBrightnessSetting":Z
    .restart local v1    # "brightnessState":F
    :cond_2a6
    move/from16 v17, v0

    move/from16 v19, v1

    .line 1498
    .end local v0    # "updateScreenBrightnessSetting":Z
    .end local v1    # "brightnessState":F
    .restart local v17    # "updateScreenBrightnessSetting":Z
    .restart local v19    # "brightnessState":F
    :goto_2aa
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mFlags:Lcom/android/server/display/feature/DisplayManagerFlags;

    .line 1499
    invoke-virtual {v0}, Lcom/android/server/display/feature/DisplayManagerFlags;->isDisplayOffloadEnabled()Z

    move-result v0

    if-eqz v0, :cond_2e6

    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mDisplayOffloadSession:Landroid/hardware/display/DisplayManagerInternal$DisplayOffloadSession;

    if-eqz v0, :cond_2e6

    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessController:Lcom/android/server/display/AutomaticBrightnessController;

    nop

    if-eqz v0, :cond_2c3

    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessStrategy:Lcom/android/server/display/brightness/strategy/AutomaticBrightnessStrategy2;

    .line 1502
    invoke-virtual {v0}, Lcom/android/server/display/brightness/strategy/AutomaticBrightnessStrategy2;->shouldUseAutoBrightness()Z

    move-result v0

    if-nez v0, :cond_2e6

    .line 1503
    :cond_2c3
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/display/DisplayPowerController;->getDozeBrightnessForOffload()F

    move-result v2

    .line 1504
    invoke-direct {v8, v2}, Lcom/android/server/display/DisplayPowerController;->clampScreenBrightness(F)F

    move-result v1

    .line 1505
    .end local v19    # "brightnessState":F
    .restart local v1    # "brightnessState":F
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mBrightnessReasonTemp:Lcom/android/server/display/brightness/BrightnessReason;

    move/from16 v19, v1

    .end local v1    # "brightnessState":F
    .restart local v19    # "brightnessState":F
    const/16 v1, 0xc

    invoke-virtual {v0, v1}, Lcom/android/server/display/brightness/BrightnessReason;->setReason(I)V

    .line 1506
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mTempBrightnessEvent:Lcom/android/server/display/brightness/BrightnessEvent;

    iget-object v1, v8, Lcom/android/server/display/DisplayPowerController;->mTempBrightnessEvent:Lcom/android/server/display/brightness/BrightnessEvent;

    .line 1507
    invoke-virtual {v1}, Lcom/android/server/display/brightness/BrightnessEvent;->getFlags()I

    move-result v1

    const/16 v18, 0x4

    or-int/lit8 v1, v1, 0x4

    .line 1506
    invoke-virtual {v0, v1}, Lcom/android/server/display/brightness/BrightnessEvent;->setFlags(I)V

    move/from16 v1, v19

    goto :goto_2e8

    .line 1511
    :cond_2e6
    move/from16 v1, v19

    .end local v19    # "brightnessState":F
    .restart local v1    # "brightnessState":F
    :goto_2e8
    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_311

    invoke-static {v7}, Landroid/view/Display;->isDozeState(I)Z

    move-result v0

    if-eqz v0, :cond_311

    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mDisplayBrightnessController:Lcom/android/server/display/brightness/DisplayBrightnessController;

    .line 1512
    invoke-virtual {v0}, Lcom/android/server/display/brightness/DisplayBrightnessController;->isAllowAutoBrightnessWhileDozingConfig()Z

    move-result v0

    if-nez v0, :cond_311

    .line 1513
    iget v2, v8, Lcom/android/server/display/DisplayPowerController;->mScreenBrightnessDozeConfig:F

    .line 1514
    invoke-direct {v8, v2}, Lcom/android/server/display/DisplayPowerController;->clampScreenBrightness(F)F

    move-result v1

    .line 1515
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mBrightnessReasonTemp:Lcom/android/server/display/brightness/BrightnessReason;

    move/from16 v19, v1

    const/4 v1, 0x3

    .end local v1    # "brightnessState":F
    .restart local v19    # "brightnessState":F
    invoke-virtual {v0, v1}, Lcom/android/server/display/brightness/BrightnessReason;->setReason(I)V

    move/from16 v1, v19

    goto :goto_311

    .line 1491
    .end local v17    # "updateScreenBrightnessSetting":Z
    .end local v19    # "brightnessState":F
    .restart local v0    # "updateScreenBrightnessSetting":Z
    .restart local v1    # "brightnessState":F
    :cond_30d
    move/from16 v17, v0

    move/from16 v19, v1

    .line 1519
    .end local v0    # "updateScreenBrightnessSetting":Z
    .restart local v17    # "updateScreenBrightnessSetting":Z
    :cond_311
    :goto_311
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mFlags:Lcom/android/server/display/feature/DisplayManagerFlags;

    invoke-virtual {v0}, Lcom/android/server/display/feature/DisplayManagerFlags;->isRefactorDisplayPowerControllerEnabled()Z

    move-result v0

    if-nez v0, :cond_35d

    .line 1522
    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    nop

    if-eqz v0, :cond_35d

    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessStrategy:Lcom/android/server/display/brightness/strategy/AutomaticBrightnessStrategy2;

    .line 1523
    invoke-virtual {v0}, Lcom/android/server/display/brightness/strategy/AutomaticBrightnessStrategy2;->isAutoBrightnessEnabled()Z

    move-result v0

    if-eqz v0, :cond_35d

    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mScreenOffBrightnessSensorController:Lcom/android/server/display/ScreenOffBrightnessSensorController;

    if-eqz v0, :cond_35d

    .line 1525
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mScreenOffBrightnessSensorController:Lcom/android/server/display/ScreenOffBrightnessSensorController;

    .line 1526
    invoke-virtual {v0}, Lcom/android/server/display/ScreenOffBrightnessSensorController;->getAutomaticScreenBrightness()F

    move-result v2

    .line 1527
    move v1, v2

    .line 1528
    invoke-static {v1}, Lcom/android/server/display/brightness/BrightnessUtils;->isValidBrightnessValue(F)Z

    move-result v0

    if-eqz v0, :cond_35a

    .line 1529
    invoke-direct {v8, v1}, Lcom/android/server/display/DisplayPowerController;->clampScreenBrightness(F)F

    move-result v1

    .line 1530
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mDisplayBrightnessController:Lcom/android/server/display/brightness/DisplayBrightnessController;

    .line 1531
    invoke-virtual {v0}, Lcom/android/server/display/brightness/DisplayBrightnessController;->getCurrentBrightness()F

    move-result v0

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_349

    const/4 v0, 0x1

    goto :goto_34a

    :cond_349
    const/4 v0, 0x0

    .line 1533
    .end local v17    # "updateScreenBrightnessSetting":Z
    .restart local v0    # "updateScreenBrightnessSetting":Z
    :goto_34a
    move/from16 v17, v0

    .end local v0    # "updateScreenBrightnessSetting":Z
    .restart local v17    # "updateScreenBrightnessSetting":Z
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mBrightnessReasonTemp:Lcom/android/server/display/brightness/BrightnessReason;

    move/from16 v19, v1

    .end local v1    # "brightnessState":F
    .restart local v19    # "brightnessState":F
    const/16 v1, 0x9

    invoke-virtual {v0, v1}, Lcom/android/server/display/brightness/BrightnessReason;->setReason(I)V

    move/from16 v0, v17

    move/from16 v1, v19

    goto :goto_35f

    .line 1528
    .end local v19    # "brightnessState":F
    .restart local v1    # "brightnessState":F
    :cond_35a
    move/from16 v0, v17

    goto :goto_35f

    .line 1540
    :cond_35d
    move/from16 v0, v17

    .end local v17    # "updateScreenBrightnessSetting":Z
    .restart local v0    # "updateScreenBrightnessSetting":Z
    :goto_35f
    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v17

    if-eqz v17, :cond_38a

    move/from16 v17, v0

    .end local v0    # "updateScreenBrightnessSetting":Z
    .restart local v17    # "updateScreenBrightnessSetting":Z
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mFlags:Lcom/android/server/display/feature/DisplayManagerFlags;

    invoke-virtual {v0}, Lcom/android/server/display/feature/DisplayManagerFlags;->isRefactorDisplayPowerControllerEnabled()Z

    move-result v0

    if-nez v0, :cond_38c

    .line 1541
    move/from16 v2, v16

    .line 1542
    invoke-direct {v8, v2}, Lcom/android/server/display/DisplayPowerController;->clampScreenBrightness(F)F

    move-result v1

    .line 1543
    cmpl-float v0, v1, v16

    if-eqz v0, :cond_37b

    .line 1547
    const/4 v0, 0x1

    .end local v17    # "updateScreenBrightnessSetting":Z
    .restart local v0    # "updateScreenBrightnessSetting":Z
    goto :goto_37d

    .line 1543
    .end local v0    # "updateScreenBrightnessSetting":Z
    .restart local v17    # "updateScreenBrightnessSetting":Z
    :cond_37b
    move/from16 v0, v17

    .line 1549
    .end local v17    # "updateScreenBrightnessSetting":Z
    .restart local v0    # "updateScreenBrightnessSetting":Z
    :goto_37d
    move/from16 v17, v0

    .end local v0    # "updateScreenBrightnessSetting":Z
    .restart local v17    # "updateScreenBrightnessSetting":Z
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mBrightnessReasonTemp:Lcom/android/server/display/brightness/BrightnessReason;

    move/from16 v19, v1

    const/4 v1, 0x1

    .end local v1    # "brightnessState":F
    .restart local v19    # "brightnessState":F
    invoke-virtual {v0, v1}, Lcom/android/server/display/brightness/BrightnessReason;->setReason(I)V

    move/from16 v1, v19

    goto :goto_38c

    .line 1540
    .end local v17    # "updateScreenBrightnessSetting":Z
    .end local v19    # "brightnessState":F
    .restart local v0    # "updateScreenBrightnessSetting":Z
    .restart local v1    # "brightnessState":F
    :cond_38a
    move/from16 v17, v0

    .line 1552
    .end local v0    # "updateScreenBrightnessSetting":Z
    .restart local v17    # "updateScreenBrightnessSetting":Z
    :cond_38c
    :goto_38c
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessController:Lcom/android/server/display/AutomaticBrightnessController;

    move/from16 v19, v5

    .end local v5    # "brightnessAdjustmentFlags":I
    .local v19, "brightnessAdjustmentFlags":I
    if-nez v0, :cond_394

    const/4 v0, 0x0

    goto :goto_39a

    .line 1553
    :cond_394
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessController:Lcom/android/server/display/AutomaticBrightnessController;

    invoke-virtual {v0}, Lcom/android/server/display/AutomaticBrightnessController;->getAmbientLux()F

    move-result v0

    :goto_39a
    move/from16 v20, v0

    .line 1554
    .local v20, "ambientLux":F
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_39d
    invoke-virtual {v12}, Landroid/util/SparseArray;->size()I

    move-result v5

    if-ge v0, v5, :cond_3bf

    .line 1555
    invoke-virtual {v12, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/display/DisplayPowerControllerInterface;

    .line 1556
    .local v5, "follower":Lcom/android/server/display/DisplayPowerControllerInterface;
    move/from16 v22, v9

    .end local v9    # "mustInitialize":Z
    .local v22, "mustInitialize":Z
    iget-object v9, v8, Lcom/android/server/display/DisplayPowerController;->mDisplayBrightnessController:Lcom/android/server/display/brightness/DisplayBrightnessController;

    .line 1557
    invoke-virtual {v9, v2}, Lcom/android/server/display/brightness/DisplayBrightnessController;->convertToNits(F)F

    move-result v9

    .line 1556
    move/from16 v25, v11

    move/from16 v11, v20

    .end local v20    # "ambientLux":F
    .local v11, "ambientLux":F
    .local v25, "autoBrightnessState":I
    invoke-interface {v5, v2, v9, v11, v3}, Lcom/android/server/display/DisplayPowerControllerInterface;->setBrightnessToFollow(FFFZ)V

    .line 1554
    .end local v5    # "follower":Lcom/android/server/display/DisplayPowerControllerInterface;
    add-int/lit8 v0, v0, 0x1

    move/from16 v9, v22

    move/from16 v11, v25

    goto :goto_39d

    .end local v22    # "mustInitialize":Z
    .end local v25    # "autoBrightnessState":I
    .restart local v9    # "mustInitialize":Z
    .local v11, "autoBrightnessState":I
    .restart local v20    # "ambientLux":F
    :cond_3bf
    move/from16 v22, v9

    move/from16 v25, v11

    move/from16 v11, v20

    .line 1568
    .end local v0    # "i":I
    .end local v9    # "mustInitialize":Z
    .end local v20    # "ambientLux":F
    .local v11, "ambientLux":F
    .restart local v22    # "mustInitialize":Z
    .restart local v25    # "autoBrightnessState":I
    move v9, v1

    .line 1569
    .local v9, "unthrottledBrightnessState":F
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mBrightnessClamperController:Lcom/android/server/display/brightness/clamper/BrightnessClamperController;

    iget-object v5, v8, Lcom/android/server/display/DisplayPowerController;->mPowerRequest:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    invoke-virtual {v0, v5, v1, v3, v7}, Lcom/android/server/display/brightness/clamper/BrightnessClamperController;->clamp(Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;FZI)Lcom/android/server/display/DisplayBrightnessState;

    move-result-object v5

    .line 1572
    .local v5, "clampedState":Lcom/android/server/display/DisplayBrightnessState;
    invoke-virtual {v5}, Lcom/android/server/display/DisplayBrightnessState;->getBrightness()F

    move-result v1

    .line 1573
    invoke-virtual {v5}, Lcom/android/server/display/DisplayBrightnessState;->isSlowChange()Z

    move-result v0

    .line 1576
    .end local v3    # "slowChange":Z
    .local v0, "slowChange":Z
    invoke-virtual {v5}, Lcom/android/server/display/DisplayBrightnessState;->getCustomAnimationRate()F

    move-result v3

    invoke-static {v4, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 1577
    .end local v4    # "customAnimationRate":F
    .local v3, "customAnimationRate":F
    iget-object v4, v8, Lcom/android/server/display/DisplayPowerController;->mBrightnessReasonTemp:Lcom/android/server/display/brightness/BrightnessReason;

    invoke-virtual {v5}, Lcom/android/server/display/DisplayBrightnessState;->getBrightnessReason()Lcom/android/server/display/brightness/BrightnessReason;

    move-result-object v20

    move/from16 v28, v0

    .end local v0    # "slowChange":Z
    .local v28, "slowChange":Z
    invoke-virtual/range {v20 .. v20}, Lcom/android/server/display/brightness/BrightnessReason;->getModifier()I

    move-result v0

    invoke-virtual {v4, v0}, Lcom/android/server/display/brightness/BrightnessReason;->addModifier(I)V

    .line 1579
    if-eqz v17, :cond_413

    .line 1585
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mDisplayBrightnessController:Lcom/android/server/display/brightness/DisplayBrightnessController;

    .line 1587
    invoke-virtual {v5}, Lcom/android/server/display/DisplayBrightnessState;->getMinBrightness()F

    move-result v4

    move/from16 v20, v2

    .end local v2    # "rawBrightnessState":F
    .local v20, "rawBrightnessState":F
    invoke-virtual {v5}, Lcom/android/server/display/DisplayBrightnessState;->getMaxBrightness()F

    move-result v2

    .line 1586
    invoke-static {v9, v4, v2}, Landroid/util/MathUtils;->constrain(FFF)F

    move-result v2

    iget-object v4, v8, Lcom/android/server/display/DisplayPowerController;->mBrightnessRangeController:Lcom/android/server/display/BrightnessRangeController;

    .line 1588
    invoke-virtual {v4}, Lcom/android/server/display/BrightnessRangeController;->getCurrentBrightnessMax()F

    move-result v4

    .line 1589
    move/from16 v29, v11

    .end local v11    # "ambientLux":F
    .local v29, "ambientLux":F
    invoke-virtual {v5}, Lcom/android/server/display/DisplayBrightnessState;->getMaxBrightness()F

    move-result v11

    .line 1588
    invoke-static {v4, v11}, Ljava/lang/Math;->min(FF)F

    move-result v4

    .line 1585
    invoke-virtual {v0, v2, v4}, Lcom/android/server/display/brightness/DisplayBrightnessController;->updateScreenBrightnessSetting(FF)V

    goto :goto_417

    .line 1579
    .end local v20    # "rawBrightnessState":F
    .end local v29    # "ambientLux":F
    .restart local v2    # "rawBrightnessState":F
    .restart local v11    # "ambientLux":F
    :cond_413
    move/from16 v20, v2

    move/from16 v29, v11

    .line 1593
    .end local v2    # "rawBrightnessState":F
    .end local v11    # "ambientLux":F
    .restart local v20    # "rawBrightnessState":F
    .restart local v29    # "ambientLux":F
    :goto_417
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mPowerRequest:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    iget v0, v0, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;->policy:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_422

    .line 1594
    const/4 v0, 0x1

    iput-boolean v0, v8, Lcom/android/server/display/DisplayPowerController;->mAppliedDimming:Z

    goto :goto_429

    .line 1595
    :cond_422
    iget-boolean v0, v8, Lcom/android/server/display/DisplayPowerController;->mAppliedDimming:Z

    if-eqz v0, :cond_429

    .line 1596
    const/4 v0, 0x0

    iput-boolean v0, v8, Lcom/android/server/display/DisplayPowerController;->mAppliedDimming:Z

    .line 1599
    :cond_429
    :goto_429
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessController:Lcom/android/server/display/AutomaticBrightnessController;

    if-eqz v0, :cond_434

    .line 1600
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessController:Lcom/android/server/display/AutomaticBrightnessController;

    iget-boolean v2, v8, Lcom/android/server/display/DisplayPowerController;->mAppliedDimming:Z

    invoke-virtual {v0, v2, v7}, Lcom/android/server/display/AutomaticBrightnessController;->updateDimStatus(ZI)V

    .line 1609
    :cond_434
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mBrightnessRangeController:Lcom/android/server/display/BrightnessRangeController;

    iget-object v2, v8, Lcom/android/server/display/DisplayPowerController;->mBrightnessClamperController:Lcom/android/server/display/brightness/clamper/BrightnessClamperController;

    .line 1610
    invoke-virtual {v2}, Lcom/android/server/display/brightness/clamper/BrightnessClamperController;->getBrightnessMaxReason()I

    move-result v2

    .line 1609
    invoke-virtual {v0, v1, v9, v2}, Lcom/android/server/display/BrightnessRangeController;->onBrightnessChanged(FFI)V

    .line 1614
    const/4 v0, 0x0

    .line 1615
    .local v0, "brightnessAdjusted":Z
    iget-object v2, v8, Lcom/android/server/display/DisplayPowerController;->mBrightnessReasonTemp:Lcom/android/server/display/brightness/BrightnessReason;

    .line 1616
    invoke-virtual {v2}, Lcom/android/server/display/brightness/BrightnessReason;->getReason()I

    move-result v2

    const/4 v11, 0x7

    nop

    if-eq v2, v11, :cond_455

    iget-object v2, v8, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessStrategy:Lcom/android/server/display/brightness/strategy/AutomaticBrightnessStrategy2;

    .line 1618
    invoke-virtual {v2}, Lcom/android/server/display/brightness/strategy/AutomaticBrightnessStrategy2;->isTemporaryAutoBrightnessAdjustmentApplied()Z

    move-result v2

    if-eqz v2, :cond_453

    goto :goto_455

    :cond_453
    const/4 v2, 0x0

    goto :goto_456

    :cond_455
    :goto_455
    const/4 v2, 0x1

    :goto_456
    move/from16 v30, v2

    .line 1619
    .local v30, "brightnessIsTemporary":Z
    iget-boolean v2, v8, Lcom/android/server/display/DisplayPowerController;->mPendingScreenOff:Z

    if-nez v2, :cond_60d

    .line 1620
    iget-boolean v2, v8, Lcom/android/server/display/DisplayPowerController;->mSkipScreenOnBrightnessRamp:Z

    if-eqz v2, :cond_496

    .line 1621
    const/4 v2, 0x2

    if-ne v7, v2, :cond_493

    .line 1622
    iget v2, v8, Lcom/android/server/display/DisplayPowerController;->mSkipRampState:I

    if-nez v2, :cond_471

    iget-boolean v2, v8, Lcom/android/server/display/DisplayPowerController;->mDozing:Z

    if-eqz v2, :cond_471

    .line 1623
    iput v1, v8, Lcom/android/server/display/DisplayPowerController;->mInitialAutoBrightness:F

    .line 1624
    const/4 v2, 0x1

    iput v2, v8, Lcom/android/server/display/DisplayPowerController;->mSkipRampState:I

    goto :goto_496

    .line 1622
    :cond_471
    const/4 v2, 0x1

    .line 1625
    iget v4, v8, Lcom/android/server/display/DisplayPowerController;->mSkipRampState:I

    if-ne v4, v2, :cond_488

    iget-boolean v2, v8, Lcom/android/server/display/DisplayPowerController;->mUseSoftwareAutoBrightnessConfig:Z

    if-eqz v2, :cond_488

    iget v2, v8, Lcom/android/server/display/DisplayPowerController;->mInitialAutoBrightness:F

    .line 1627
    invoke-static {v1, v2}, Lcom/android/internal/display/BrightnessSynchronizer;->floatEquals(FF)Z

    move-result v2

    if-nez v2, :cond_486

    .line 1629
    const/4 v2, 0x2

    iput v2, v8, Lcom/android/server/display/DisplayPowerController;->mSkipRampState:I

    goto :goto_496

    .line 1627
    :cond_486
    const/4 v2, 0x2

    goto :goto_489

    .line 1625
    :cond_488
    const/4 v2, 0x2

    .line 1630
    :goto_489
    iget v4, v8, Lcom/android/server/display/DisplayPowerController;->mSkipRampState:I

    if-ne v4, v2, :cond_491

    .line 1631
    const/4 v2, 0x0

    iput v2, v8, Lcom/android/server/display/DisplayPowerController;->mSkipRampState:I

    goto :goto_496

    .line 1630
    :cond_491
    const/4 v2, 0x0

    goto :goto_496

    .line 1634
    :cond_493
    const/4 v2, 0x0

    iput v2, v8, Lcom/android/server/display/DisplayPowerController;->mSkipRampState:I

    .line 1638
    :cond_496
    :goto_496
    const/4 v2, 0x2

    if-ne v7, v2, :cond_49d

    iget v2, v8, Lcom/android/server/display/DisplayPowerController;->mSkipRampState:I

    if-nez v2, :cond_4a5

    :cond_49d
    iget-object v2, v8, Lcom/android/server/display/DisplayPowerController;->mDisplayPowerProximityStateController:Lcom/android/server/display/DisplayPowerProximityStateController;

    .line 1640
    invoke-virtual {v2}, Lcom/android/server/display/DisplayPowerProximityStateController;->shouldSkipRampBecauseOfProximityChangeToNegative()Z

    move-result v2

    if-eqz v2, :cond_4a7

    :cond_4a5
    const/4 v2, 0x1

    goto :goto_4a8

    :cond_4a7
    const/4 v2, 0x0

    :goto_4a8
    move/from16 v31, v2

    .line 1644
    .local v31, "initialRampSkip":Z
    nop

    .line 1645
    invoke-static {v7}, Landroid/view/Display;->isDozeState(I)Z

    move-result v2

    if-eqz v2, :cond_4b7

    iget-boolean v2, v8, Lcom/android/server/display/DisplayPowerController;->mBrightnessBucketsInDozeConfig:Z

    if-eqz v2, :cond_4b7

    const/4 v2, 0x1

    goto :goto_4b8

    :cond_4b7
    const/4 v2, 0x0

    :goto_4b8
    move/from16 v32, v2

    .line 1648
    .local v32, "hasBrightnessBuckets":Z
    iget-boolean v2, v8, Lcom/android/server/display/DisplayPowerController;->mColorFadeEnabled:Z

    nop

    if-eqz v2, :cond_4cd

    iget-object v2, v8, Lcom/android/server/display/DisplayPowerController;->mPowerState:Lcom/android/server/display/DisplayPowerState;

    .line 1649
    invoke-virtual {v2}, Lcom/android/server/display/DisplayPowerState;->getColorFadeLevel()F

    move-result v2

    const/high16 v4, 0x3f800000    # 1.0f

    cmpl-float v2, v2, v4

    if-nez v2, :cond_4cd

    const/4 v2, 0x1

    goto :goto_4ce

    :cond_4cd
    const/4 v2, 0x0

    :goto_4ce
    move/from16 v33, v2

    .line 1658
    .local v33, "isDisplayContentVisible":Z
    invoke-direct {v8, v1}, Lcom/android/server/display/DisplayPowerController;->clampScreenBrightness(F)F

    move-result v2

    .line 1663
    .local v2, "animateValue":F
    move v4, v2

    .line 1666
    .local v4, "sdrAnimateValue":F
    iget-object v11, v8, Lcom/android/server/display/DisplayPowerController;->mBrightnessRangeController:Lcom/android/server/display/BrightnessRangeController;

    invoke-virtual {v11}, Lcom/android/server/display/BrightnessRangeController;->getHighBrightnessMode()I

    move-result v11

    move/from16 v34, v0

    const/4 v0, 0x2

    .end local v0    # "brightnessAdjusted":Z
    .local v34, "brightnessAdjusted":Z
    nop

    if-ne v11, v0, :cond_50f

    iget-object v11, v8, Lcom/android/server/display/DisplayPowerController;->mBrightnessReasonTemp:Lcom/android/server/display/brightness/BrightnessReason;

    .line 1668
    invoke-virtual {v11}, Lcom/android/server/display/brightness/BrightnessReason;->getModifier()I

    move-result v11

    const/16 v26, 0x1

    and-int/lit8 v11, v11, 0x1

    nop

    if-nez v11, :cond_50f

    iget-object v11, v8, Lcom/android/server/display/DisplayPowerController;->mBrightnessReasonTemp:Lcom/android/server/display/brightness/BrightnessReason;

    .line 1669
    invoke-virtual {v11}, Lcom/android/server/display/brightness/BrightnessReason;->getModifier()I

    move-result v11

    and-int/2addr v11, v0

    if-nez v11, :cond_50f

    .line 1673
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mBrightnessRangeController:Lcom/android/server/display/BrightnessRangeController;

    invoke-virtual {v0}, Lcom/android/server/display/BrightnessRangeController;->getHdrBrightnessValue()F

    move-result v2

    .line 1674
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mBrightnessRangeController:Lcom/android/server/display/BrightnessRangeController;

    .line 1675
    invoke-virtual {v0}, Lcom/android/server/display/BrightnessRangeController;->getHdrTransitionRate()F

    move-result v0

    .line 1674
    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 1676
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mBrightnessReasonTemp:Lcom/android/server/display/brightness/BrightnessReason;

    const/4 v11, 0x4

    invoke-virtual {v0, v11}, Lcom/android/server/display/brightness/BrightnessReason;->addModifier(I)V

    move v0, v2

    goto :goto_510

    .line 1681
    :cond_50f
    move v0, v2

    .end local v2    # "animateValue":F
    .local v0, "animateValue":F
    :goto_510
    iget-object v2, v8, Lcom/android/server/display/DisplayPowerController;->mPowerRequest:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    iget v2, v2, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;->policy:I

    const/4 v11, 0x1

    if-ne v2, v11, :cond_532

    iget-object v2, v8, Lcom/android/server/display/DisplayPowerController;->mPowerRequest:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    iget v2, v2, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;->dozeScreenState:I

    if-eqz v2, :cond_52b

    iget-object v2, v8, Lcom/android/server/display/DisplayPowerController;->mPowerRequest:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    iget v2, v2, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;->dozeScreenState:I

    const/4 v11, 0x4

    if-eq v2, v11, :cond_52b

    iget-object v2, v8, Lcom/android/server/display/DisplayPowerController;->mPowerRequest:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    iget v2, v2, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;->dozeScreenState:I

    const/4 v11, 0x6

    if-ne v2, v11, :cond_532

    .line 1685
    :cond_52b
    const/high16 v2, -0x40800000    # -1.0f

    .line 1686
    .end local v3    # "customAnimationRate":F
    .local v2, "customAnimationRate":F
    const/4 v3, 0x0

    move v11, v2

    move/from16 v28, v3

    .end local v28    # "slowChange":Z
    .local v3, "slowChange":Z
    goto :goto_533

    .line 1689
    .end local v2    # "customAnimationRate":F
    .local v3, "customAnimationRate":F
    .restart local v28    # "slowChange":Z
    :cond_532
    move v11, v3

    .end local v3    # "customAnimationRate":F
    .local v11, "customAnimationRate":F
    :goto_533
    iget-object v2, v8, Lcom/android/server/display/DisplayPowerController;->mPowerState:Lcom/android/server/display/DisplayPowerState;

    invoke-virtual {v2}, Lcom/android/server/display/DisplayPowerState;->getScreenBrightness()F

    move-result v18

    .line 1690
    .local v18, "currentBrightness":F
    iget-object v2, v8, Lcom/android/server/display/DisplayPowerController;->mPowerState:Lcom/android/server/display/DisplayPowerState;

    invoke-virtual {v2}, Lcom/android/server/display/DisplayPowerState;->getSdrScreenBrightness()F

    move-result v3

    .line 1692
    .local v3, "currentSdrBrightness":F
    invoke-static {v0}, Lcom/android/server/display/brightness/BrightnessUtils;->isValidBrightnessValue(F)Z

    move-result v2

    if-eqz v2, :cond_5d0

    cmpl-float v2, v0, v18

    if-nez v2, :cond_54d

    cmpl-float v2, v4, v3

    if-eqz v2, :cond_54e

    :cond_54d
    goto :goto_554

    :cond_54e
    move/from16 v36, v1

    move/from16 v37, v3

    goto/16 :goto_5d4

    .line 1695
    :goto_554
    if-nez v31, :cond_55c

    if-nez v32, :cond_55c

    if-eqz v33, :cond_55c

    if-eqz v30, :cond_55d

    :cond_55c
    goto :goto_55f

    :cond_55d
    const/4 v2, 0x0

    goto :goto_560

    :goto_55f
    const/4 v2, 0x1

    .line 1697
    .local v2, "skipAnimation":Z
    :goto_560
    invoke-static {v4, v3}, Lcom/android/internal/display/BrightnessSynchronizer;->floatEquals(FF)Z

    move-result v35

    .line 1699
    .local v35, "isHdrOnlyChange":Z
    move/from16 v36, v1

    .end local v1    # "brightnessState":F
    .local v36, "brightnessState":F
    iget-object v1, v8, Lcom/android/server/display/DisplayPowerController;->mFlags:Lcom/android/server/display/feature/DisplayManagerFlags;

    invoke-virtual {v1}, Lcom/android/server/display/feature/DisplayManagerFlags;->isFastHdrTransitionsEnabled()Z

    move-result v1

    if-eqz v1, :cond_574

    if-nez v2, :cond_574

    if-eqz v35, :cond_574

    .line 1706
    const/16 v28, 0x0

    .line 1708
    :cond_574
    if-eqz v2, :cond_57d

    .line 1709
    const/4 v1, 0x0

    invoke-direct {v8, v0, v4, v1}, Lcom/android/server/display/DisplayPowerController;->animateScreenBrightness(FFF)V

    move/from16 v37, v3

    goto :goto_5d4

    .line 1711
    :cond_57d
    const/4 v1, 0x0

    cmpl-float v1, v11, v1

    if-lez v1, :cond_589

    .line 1712
    const/4 v1, 0x1

    invoke-direct {v8, v0, v4, v11, v1}, Lcom/android/server/display/DisplayPowerController;->animateScreenBrightness(FFFZ)V

    move/from16 v37, v3

    goto :goto_5d4

    .line 1715
    :cond_589
    cmpl-float v1, v0, v18

    if-lez v1, :cond_58f

    const/4 v1, 0x1

    goto :goto_590

    :cond_58f
    const/4 v1, 0x0

    .line 1717
    .local v1, "isIncreasing":Z
    :goto_590
    move/from16 v21, v2

    .end local v2    # "skipAnimation":Z
    .local v21, "skipAnimation":Z
    iget-object v2, v8, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessController:Lcom/android/server/display/AutomaticBrightnessController;

    nop

    if-eqz v2, :cond_5a1

    iget-object v2, v8, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessController:Lcom/android/server/display/AutomaticBrightnessController;

    .line 1718
    invoke-virtual {v2}, Lcom/android/server/display/AutomaticBrightnessController;->isInIdleMode()Z

    move-result v2

    if-eqz v2, :cond_5a1

    const/4 v2, 0x1

    goto :goto_5a2

    :cond_5a1
    const/4 v2, 0x0

    :goto_5a2
    nop

    .line 1719
    .local v2, "idle":Z
    if-eqz v1, :cond_5b4

    if-eqz v28, :cond_5b4

    .line 1720
    if-eqz v2, :cond_5ae

    move/from16 v37, v3

    .end local v3    # "currentSdrBrightness":F
    .local v37, "currentSdrBrightness":F
    iget v3, v8, Lcom/android/server/display/DisplayPowerController;->mBrightnessRampRateSlowIncreaseIdle:F

    goto :goto_5b2

    .line 1721
    .end local v37    # "currentSdrBrightness":F
    .restart local v3    # "currentSdrBrightness":F
    :cond_5ae
    move/from16 v37, v3

    .end local v3    # "currentSdrBrightness":F
    .restart local v37    # "currentSdrBrightness":F
    iget v3, v8, Lcom/android/server/display/DisplayPowerController;->mBrightnessRampRateSlowIncrease:F

    :goto_5b2
    nop

    .local v3, "rampSpeed":F
    goto :goto_5cc

    .line 1719
    .end local v37    # "currentSdrBrightness":F
    .local v3, "currentSdrBrightness":F
    :cond_5b4
    move/from16 v37, v3

    .line 1722
    .end local v3    # "currentSdrBrightness":F
    .restart local v37    # "currentSdrBrightness":F
    if-eqz v1, :cond_5bd

    if-nez v28, :cond_5bd

    .line 1723
    iget v3, v8, Lcom/android/server/display/DisplayPowerController;->mBrightnessRampRateFastIncrease:F

    .local v3, "rampSpeed":F
    goto :goto_5cc

    .line 1724
    .end local v3    # "rampSpeed":F
    :cond_5bd
    if-nez v1, :cond_5ca

    if-eqz v28, :cond_5ca

    .line 1725
    if-eqz v2, :cond_5c6

    iget v3, v8, Lcom/android/server/display/DisplayPowerController;->mBrightnessRampRateSlowDecreaseIdle:F

    goto :goto_5c8

    .line 1726
    :cond_5c6
    iget v3, v8, Lcom/android/server/display/DisplayPowerController;->mBrightnessRampRateSlowDecrease:F

    :goto_5c8
    nop

    .restart local v3    # "rampSpeed":F
    goto :goto_5cc

    .line 1728
    .end local v3    # "rampSpeed":F
    :cond_5ca
    iget v3, v8, Lcom/android/server/display/DisplayPowerController;->mBrightnessRampRateFastDecrease:F

    .line 1730
    .restart local v3    # "rampSpeed":F
    :goto_5cc
    invoke-direct {v8, v0, v4, v3}, Lcom/android/server/display/DisplayPowerController;->animateScreenBrightness(FFF)V

    goto :goto_5d4

    .line 1692
    .end local v2    # "idle":Z
    .end local v21    # "skipAnimation":Z
    .end local v35    # "isHdrOnlyChange":Z
    .end local v36    # "brightnessState":F
    .end local v37    # "currentSdrBrightness":F
    .local v1, "brightnessState":F
    .local v3, "currentSdrBrightness":F
    :cond_5d0
    move/from16 v36, v1

    move/from16 v37, v3

    .line 1734
    .end local v1    # "brightnessState":F
    .end local v3    # "currentSdrBrightness":F
    .restart local v36    # "brightnessState":F
    .restart local v37    # "currentSdrBrightness":F
    :goto_5d4
    iget-object v1, v8, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessStrategy:Lcom/android/server/display/brightness/strategy/AutomaticBrightnessStrategy2;

    .line 1735
    invoke-virtual {v1}, Lcom/android/server/display/brightness/strategy/AutomaticBrightnessStrategy2;->isAutoBrightnessEnabled()Z

    move-result v21

    .line 1736
    invoke-virtual/range {v23 .. v23}, Lcom/android/server/display/DisplayBrightnessState;->getShouldUseAutoBrightness()Z

    move-result v35

    .line 1734
    move/from16 v3, v36

    .end local v36    # "brightnessState":F
    .local v3, "brightnessState":F
    move-object/from16 v1, p0

    move v2, v3

    move/from16 v36, v11

    move v11, v3

    .end local v3    # "brightnessState":F
    .local v11, "brightnessState":F
    .local v36, "customAnimationRate":F
    move/from16 v3, v27

    move/from16 v38, v4

    .end local v4    # "sdrAnimateValue":F
    .local v38, "sdrAnimateValue":F
    move v4, v6

    move-object/from16 v39, v12

    move/from16 v12, v19

    move-object/from16 v19, v13

    move-object v13, v5

    .end local v5    # "clampedState":Lcom/android/server/display/DisplayBrightnessState;
    .local v12, "brightnessAdjustmentFlags":I
    .local v13, "clampedState":Lcom/android/server/display/DisplayBrightnessState;
    .local v19, "stateAndReason":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Integer;>;"
    .local v39, "displayBrightnessFollowers":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/display/DisplayPowerControllerInterface;>;"
    move/from16 v5, v21

    move/from16 v21, v14

    move v14, v6

    .end local v6    # "wasShortTermModelActive":Z
    .local v14, "wasShortTermModelActive":Z
    .local v21, "allowAutoBrightnessWhileDozing":Z
    move/from16 v6, v30

    move/from16 v40, v10

    move v10, v7

    .end local v7    # "state":I
    .local v10, "state":I
    .local v40, "previousPolicy":I
    move/from16 v7, v35

    invoke-direct/range {v1 .. v7}, Lcom/android/server/display/DisplayPowerController;->notifyBrightnessTrackerChanged(FZZZZZ)V

    .line 1740
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/display/DisplayPowerController;->getScreenBrightnessSetting()F

    move-result v1

    invoke-direct {v8, v1, v0, v13}, Lcom/android/server/display/DisplayPowerController;->saveBrightnessInfo(FFLcom/android/server/display/DisplayBrightnessState;)Z

    move-result v0

    .line 1742
    .end local v18    # "currentBrightness":F
    .end local v31    # "initialRampSkip":Z
    .end local v32    # "hasBrightnessBuckets":Z
    .end local v33    # "isDisplayContentVisible":Z
    .end local v34    # "brightnessAdjusted":Z
    .end local v37    # "currentSdrBrightness":F
    .end local v38    # "sdrAnimateValue":F
    .local v0, "brightnessAdjusted":Z
    move v1, v0

    move/from16 v3, v36

    goto :goto_626

    .line 1743
    .end local v11    # "brightnessState":F
    .end local v21    # "allowAutoBrightnessWhileDozing":Z
    .end local v36    # "customAnimationRate":F
    .end local v39    # "displayBrightnessFollowers":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/display/DisplayPowerControllerInterface;>;"
    .end local v40    # "previousPolicy":I
    .restart local v1    # "brightnessState":F
    .local v3, "customAnimationRate":F
    .restart local v5    # "clampedState":Lcom/android/server/display/DisplayBrightnessState;
    .restart local v6    # "wasShortTermModelActive":Z
    .restart local v7    # "state":I
    .local v10, "previousPolicy":I
    .local v12, "displayBrightnessFollowers":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/display/DisplayPowerControllerInterface;>;"
    .local v13, "stateAndReason":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Integer;>;"
    .local v14, "allowAutoBrightnessWhileDozing":Z
    .local v19, "brightnessAdjustmentFlags":I
    :cond_60d
    move/from16 v34, v0

    move v11, v1

    move/from16 v40, v10

    move-object/from16 v39, v12

    move/from16 v21, v14

    move/from16 v12, v19

    move v14, v6

    move v10, v7

    move-object/from16 v19, v13

    move-object v13, v5

    .end local v0    # "brightnessAdjusted":Z
    .end local v1    # "brightnessState":F
    .end local v5    # "clampedState":Lcom/android/server/display/DisplayBrightnessState;
    .end local v6    # "wasShortTermModelActive":Z
    .end local v7    # "state":I
    .local v10, "state":I
    .restart local v11    # "brightnessState":F
    .local v12, "brightnessAdjustmentFlags":I
    .local v13, "clampedState":Lcom/android/server/display/DisplayBrightnessState;
    .local v14, "wasShortTermModelActive":Z
    .local v19, "stateAndReason":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Integer;>;"
    .restart local v21    # "allowAutoBrightnessWhileDozing":Z
    .restart local v34    # "brightnessAdjusted":Z
    .restart local v39    # "displayBrightnessFollowers":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/display/DisplayPowerControllerInterface;>;"
    .restart local v40    # "previousPolicy":I
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/display/DisplayPowerController;->getScreenBrightnessSetting()F

    move-result v0

    invoke-direct {v8, v0, v13}, Lcom/android/server/display/DisplayPowerController;->saveBrightnessInfo(FLcom/android/server/display/DisplayBrightnessState;)Z

    move-result v0

    move v1, v0

    .line 1747
    .end local v34    # "brightnessAdjusted":Z
    .local v1, "brightnessAdjusted":Z
    :goto_626
    if-eqz v1, :cond_62d

    if-nez v30, :cond_62d

    .line 1748
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/display/DisplayPowerController;->postBrightnessChangeRunnable()V

    .line 1752
    :cond_62d
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mBrightnessReasonTemp:Lcom/android/server/display/brightness/BrightnessReason;

    iget-object v2, v8, Lcom/android/server/display/DisplayPowerController;->mBrightnessReason:Lcom/android/server/display/brightness/BrightnessReason;

    invoke-virtual {v0, v2}, Lcom/android/server/display/brightness/BrightnessReason;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_639

    if-eqz v12, :cond_63a

    :cond_639
    goto :goto_661

    .line 1757
    :cond_63a
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mBrightnessReasonTemp:Lcom/android/server/display/brightness/BrightnessReason;

    invoke-virtual {v0}, Lcom/android/server/display/brightness/BrightnessReason;->getReason()I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_69b

    if-eqz v24, :cond_69b

    .line 1759
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mTag:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Brightness ["

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v4, "] manual adjustment."

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_69b

    .line 1753
    :goto_661
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mTag:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Brightness ["

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v4, "] reason changing to: \'"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v8, Lcom/android/server/display/DisplayPowerController;->mBrightnessReasonTemp:Lcom/android/server/display/brightness/BrightnessReason;

    .line 1754
    invoke-virtual {v4, v12}, Lcom/android/server/display/brightness/BrightnessReason;->toString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\', previous reason: \'"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v8, Lcom/android/server/display/DisplayPowerController;->mBrightnessReason:Lcom/android/server/display/brightness/BrightnessReason;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, "\'."

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1753
    invoke-static {v0, v2}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1756
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mBrightnessReason:Lcom/android/server/display/brightness/BrightnessReason;

    iget-object v2, v8, Lcom/android/server/display/DisplayPowerController;->mBrightnessReasonTemp:Lcom/android/server/display/brightness/BrightnessReason;

    invoke-virtual {v0, v2}, Lcom/android/server/display/brightness/BrightnessReason;->set(Lcom/android/server/display/brightness/BrightnessReason;)V

    .line 1766
    :cond_69b
    :goto_69b
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mTempBrightnessEvent:Lcom/android/server/display/brightness/BrightnessEvent;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v0, v4, v5}, Lcom/android/server/display/brightness/BrightnessEvent;->setTime(J)V

    .line 1767
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mTempBrightnessEvent:Lcom/android/server/display/brightness/BrightnessEvent;

    invoke-virtual {v0, v11}, Lcom/android/server/display/brightness/BrightnessEvent;->setBrightness(F)V

    .line 1768
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mTempBrightnessEvent:Lcom/android/server/display/brightness/BrightnessEvent;

    iget-object v2, v8, Lcom/android/server/display/DisplayPowerController;->mUniqueDisplayId:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lcom/android/server/display/brightness/BrightnessEvent;->setPhysicalDisplayId(Ljava/lang/String;)V

    .line 1769
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mTempBrightnessEvent:Lcom/android/server/display/brightness/BrightnessEvent;

    invoke-virtual {v0, v10}, Lcom/android/server/display/brightness/BrightnessEvent;->setDisplayState(I)V

    .line 1770
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mTempBrightnessEvent:Lcom/android/server/display/brightness/BrightnessEvent;

    iget-object v2, v8, Lcom/android/server/display/DisplayPowerController;->mPowerRequest:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    iget v2, v2, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;->policy:I

    invoke-virtual {v0, v2}, Lcom/android/server/display/brightness/BrightnessEvent;->setDisplayPolicy(I)V

    .line 1771
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mTempBrightnessEvent:Lcom/android/server/display/brightness/BrightnessEvent;

    iget-object v2, v8, Lcom/android/server/display/DisplayPowerController;->mBrightnessReason:Lcom/android/server/display/brightness/BrightnessReason;

    invoke-virtual {v0, v2}, Lcom/android/server/display/brightness/BrightnessEvent;->setReason(Lcom/android/server/display/brightness/BrightnessReason;)V

    .line 1772
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mTempBrightnessEvent:Lcom/android/server/display/brightness/BrightnessEvent;

    iget-object v2, v8, Lcom/android/server/display/DisplayPowerController;->mBrightnessRangeController:Lcom/android/server/display/BrightnessRangeController;

    invoke-virtual {v2}, Lcom/android/server/display/BrightnessRangeController;->getCurrentBrightnessMax()F

    move-result v2

    invoke-virtual {v0, v2}, Lcom/android/server/display/brightness/BrightnessEvent;->setHbmMax(F)V

    .line 1773
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mTempBrightnessEvent:Lcom/android/server/display/brightness/BrightnessEvent;

    iget-object v2, v8, Lcom/android/server/display/DisplayPowerController;->mBrightnessRangeController:Lcom/android/server/display/BrightnessRangeController;

    invoke-virtual {v2}, Lcom/android/server/display/BrightnessRangeController;->getHighBrightnessMode()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/android/server/display/brightness/BrightnessEvent;->setHbmMode(I)V

    .line 1774
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mTempBrightnessEvent:Lcom/android/server/display/brightness/BrightnessEvent;

    iget-object v2, v8, Lcom/android/server/display/DisplayPowerController;->mTempBrightnessEvent:Lcom/android/server/display/brightness/BrightnessEvent;

    invoke-virtual {v2}, Lcom/android/server/display/brightness/BrightnessEvent;->getFlags()I

    move-result v2

    .line 1775
    iget-boolean v4, v8, Lcom/android/server/display/DisplayPowerController;->mIsRbcActive:Z

    or-int/2addr v2, v4

    .line 1776
    iget-object v4, v8, Lcom/android/server/display/DisplayPowerController;->mPowerRequest:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    iget-boolean v4, v4, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;->lowPowerMode:Z

    if-eqz v4, :cond_6ef

    const/16 v4, 0x20

    goto :goto_6f0

    :cond_6ef
    const/4 v4, 0x0

    :goto_6f0
    or-int/2addr v2, v4

    .line 1774
    invoke-virtual {v0, v2}, Lcom/android/server/display/brightness/BrightnessEvent;->setFlags(I)V

    .line 1777
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mTempBrightnessEvent:Lcom/android/server/display/brightness/BrightnessEvent;

    iget-object v2, v8, Lcom/android/server/display/DisplayPowerController;->mCdsi:Lcom/android/server/display/color/ColorDisplayService$ColorDisplayServiceInternal;

    if-eqz v2, :cond_701

    .line 1778
    iget-object v2, v8, Lcom/android/server/display/DisplayPowerController;->mCdsi:Lcom/android/server/display/color/ColorDisplayService$ColorDisplayServiceInternal;

    invoke-virtual {v2}, Lcom/android/server/display/color/ColorDisplayService$ColorDisplayServiceInternal;->getReduceBrightColorsStrength()I

    move-result v2

    goto :goto_702

    :cond_701
    const/4 v2, -0x1

    .line 1777
    :goto_702
    invoke-virtual {v0, v2}, Lcom/android/server/display/brightness/BrightnessEvent;->setRbcStrength(I)V

    .line 1779
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mTempBrightnessEvent:Lcom/android/server/display/brightness/BrightnessEvent;

    iget-object v2, v8, Lcom/android/server/display/DisplayPowerController;->mPowerRequest:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    iget v2, v2, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;->screenLowPowerBrightnessFactor:F

    invoke-virtual {v0, v2}, Lcom/android/server/display/brightness/BrightnessEvent;->setPowerFactor(F)V

    .line 1780
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mTempBrightnessEvent:Lcom/android/server/display/brightness/BrightnessEvent;

    invoke-virtual {v0, v14}, Lcom/android/server/display/brightness/BrightnessEvent;->setWasShortTermModelActive(Z)Z

    .line 1781
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mTempBrightnessEvent:Lcom/android/server/display/brightness/BrightnessEvent;

    .line 1782
    invoke-virtual/range {v23 .. v23}, Lcom/android/server/display/DisplayBrightnessState;->getDisplayBrightnessStrategyName()Ljava/lang/String;

    move-result-object v2

    .line 1781
    invoke-virtual {v0, v2}, Lcom/android/server/display/brightness/BrightnessEvent;->setDisplayBrightnessStrategyName(Ljava/lang/String;)V

    .line 1783
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mTempBrightnessEvent:Lcom/android/server/display/brightness/BrightnessEvent;

    .line 1784
    invoke-virtual/range {v23 .. v23}, Lcom/android/server/display/DisplayBrightnessState;->getShouldUseAutoBrightness()Z

    move-result v2

    .line 1783
    invoke-virtual {v0, v2}, Lcom/android/server/display/brightness/BrightnessEvent;->setAutomaticBrightnessEnabled(Z)V

    .line 1787
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mTempBrightnessEvent:Lcom/android/server/display/brightness/BrightnessEvent;

    .line 1788
    invoke-virtual {v0}, Lcom/android/server/display/brightness/BrightnessEvent;->getReason()Lcom/android/server/display/brightness/BrightnessReason;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/display/brightness/BrightnessReason;->getReason()I

    move-result v0

    const/4 v2, 0x7

    nop

    if-ne v0, v2, :cond_741

    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mLastBrightnessEvent:Lcom/android/server/display/brightness/BrightnessEvent;

    .line 1789
    invoke-virtual {v0}, Lcom/android/server/display/brightness/BrightnessEvent;->getReason()Lcom/android/server/display/brightness/BrightnessReason;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/display/brightness/BrightnessReason;->getReason()I

    move-result v0

    if-ne v0, v2, :cond_741

    const/4 v0, 0x1

    goto :goto_742

    :cond_741
    const/4 v0, 0x0

    :goto_742
    move v2, v0

    .line 1792
    .local v2, "tempToTempTransition":Z
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mLastBrightnessEvent:Lcom/android/server/display/brightness/BrightnessEvent;

    .line 1793
    invoke-virtual {v0}, Lcom/android/server/display/brightness/BrightnessEvent;->isRbcEnabled()Z

    move-result v0

    iget-object v4, v8, Lcom/android/server/display/DisplayPowerController;->mTempBrightnessEvent:Lcom/android/server/display/brightness/BrightnessEvent;

    invoke-virtual {v4}, Lcom/android/server/display/brightness/BrightnessEvent;->isRbcEnabled()Z

    move-result v4

    if-eq v0, v4, :cond_753

    const/4 v0, 0x1

    goto :goto_754

    :cond_753
    const/4 v0, 0x0

    :goto_754
    move v4, v0

    .line 1795
    .local v4, "isRbcEvent":Z
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mTempBrightnessEvent:Lcom/android/server/display/brightness/BrightnessEvent;

    iget-object v5, v8, Lcom/android/server/display/DisplayPowerController;->mLastBrightnessEvent:Lcom/android/server/display/brightness/BrightnessEvent;

    invoke-virtual {v0, v5}, Lcom/android/server/display/brightness/BrightnessEvent;->equalsMainData(Lcom/android/server/display/brightness/BrightnessEvent;)Z

    move-result v0

    if-nez v0, :cond_761

    if-eqz v2, :cond_763

    :cond_761
    if-eqz v12, :cond_7b7

    .line 1797
    :cond_763
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mTempBrightnessEvent:Lcom/android/server/display/brightness/BrightnessEvent;

    iget-object v5, v8, Lcom/android/server/display/DisplayPowerController;->mLastBrightnessEvent:Lcom/android/server/display/brightness/BrightnessEvent;

    invoke-virtual {v5}, Lcom/android/server/display/brightness/BrightnessEvent;->getBrightness()F

    move-result v5

    invoke-virtual {v0, v5}, Lcom/android/server/display/brightness/BrightnessEvent;->setInitialBrightness(F)V

    .line 1798
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mLastBrightnessEvent:Lcom/android/server/display/brightness/BrightnessEvent;

    iget-object v5, v8, Lcom/android/server/display/DisplayPowerController;->mTempBrightnessEvent:Lcom/android/server/display/brightness/BrightnessEvent;

    invoke-virtual {v0, v5}, Lcom/android/server/display/brightness/BrightnessEvent;->copyFrom(Lcom/android/server/display/brightness/BrightnessEvent;)V

    .line 1799
    new-instance v0, Lcom/android/server/display/brightness/BrightnessEvent;

    iget-object v5, v8, Lcom/android/server/display/DisplayPowerController;->mTempBrightnessEvent:Lcom/android/server/display/brightness/BrightnessEvent;

    invoke-direct {v0, v5}, Lcom/android/server/display/brightness/BrightnessEvent;-><init>(Lcom/android/server/display/brightness/BrightnessEvent;)V

    .line 1802
    .local v0, "newEvent":Lcom/android/server/display/brightness/BrightnessEvent;
    invoke-virtual {v0, v12}, Lcom/android/server/display/brightness/BrightnessEvent;->setAdjustmentFlags(I)V

    .line 1803
    invoke-virtual {v0}, Lcom/android/server/display/brightness/BrightnessEvent;->getFlags()I

    move-result v5

    if-eqz v24, :cond_788

    .line 1804
    const/16 v6, 0x8

    goto :goto_789

    :cond_788
    const/4 v6, 0x0

    :goto_789
    or-int/2addr v5, v6

    .line 1803
    invoke-virtual {v0, v5}, Lcom/android/server/display/brightness/BrightnessEvent;->setFlags(I)V

    .line 1805
    iget-object v5, v8, Lcom/android/server/display/DisplayPowerController;->mTag:Ljava/lang/String;

    const/4 v6, 0x0

    invoke-virtual {v0, v6}, Lcom/android/server/display/brightness/BrightnessEvent;->toString(Z)Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v7}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1807
    if-nez v24, :cond_7a4

    .line 1808
    invoke-virtual {v0}, Lcom/android/server/display/brightness/BrightnessEvent;->getReason()Lcom/android/server/display/brightness/BrightnessReason;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/server/display/brightness/BrightnessReason;->getReason()I

    move-result v5

    const/4 v6, 0x7

    if-eq v5, v6, :cond_7a7

    .line 1809
    :cond_7a4
    invoke-direct {v8, v0, v9}, Lcom/android/server/display/DisplayPowerController;->logBrightnessEvent(Lcom/android/server/display/brightness/BrightnessEvent;F)V

    .line 1811
    :cond_7a7
    iget-object v5, v8, Lcom/android/server/display/DisplayPowerController;->mBrightnessEventRingBuffer:Lcom/android/internal/util/RingBuffer;

    if-eqz v5, :cond_7b0

    .line 1812
    iget-object v5, v8, Lcom/android/server/display/DisplayPowerController;->mBrightnessEventRingBuffer:Lcom/android/internal/util/RingBuffer;

    invoke-virtual {v5, v0}, Lcom/android/internal/util/RingBuffer;->append(Ljava/lang/Object;)V

    .line 1814
    :cond_7b0
    if-eqz v4, :cond_7b7

    .line 1815
    iget-object v5, v8, Lcom/android/server/display/DisplayPowerController;->mRbcEventRingBuffer:Lcom/android/internal/util/RingBuffer;

    invoke-virtual {v5, v0}, Lcom/android/internal/util/RingBuffer;->append(Ljava/lang/Object;)V

    .line 1821
    .end local v0    # "newEvent":Lcom/android/server/display/brightness/BrightnessEvent;
    :cond_7b7
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mDisplayWhiteBalanceController:Lcom/android/server/display/whitebalance/DisplayWhiteBalanceController;

    if-eqz v0, :cond_7da

    .line 1822
    const/4 v0, 0x2

    if-ne v10, v0, :cond_7d3

    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mDisplayWhiteBalanceSettings:Lcom/android/server/display/whitebalance/DisplayWhiteBalanceSettings;

    invoke-virtual {v0}, Lcom/android/server/display/whitebalance/DisplayWhiteBalanceSettings;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_7d3

    .line 1823
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mDisplayWhiteBalanceController:Lcom/android/server/display/whitebalance/DisplayWhiteBalanceController;

    const/4 v5, 0x1

    invoke-virtual {v0, v5}, Lcom/android/server/display/whitebalance/DisplayWhiteBalanceController;->setEnabled(Z)Z

    .line 1824
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mDisplayWhiteBalanceController:Lcom/android/server/display/whitebalance/DisplayWhiteBalanceController;

    invoke-virtual {v0}, Lcom/android/server/display/whitebalance/DisplayWhiteBalanceController;->updateDisplayColorTemperature()V

    const/4 v5, 0x0

    goto :goto_7db

    .line 1826
    :cond_7d3
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mDisplayWhiteBalanceController:Lcom/android/server/display/whitebalance/DisplayWhiteBalanceController;

    const/4 v5, 0x0

    invoke-virtual {v0, v5}, Lcom/android/server/display/whitebalance/DisplayWhiteBalanceController;->setEnabled(Z)Z

    goto :goto_7db

    .line 1821
    :cond_7da
    const/4 v5, 0x0

    .line 1834
    :goto_7db
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mPendingScreenOnUnblocker:Lcom/android/server/display/DisplayPowerController$ScreenOnUnblocker;

    if-nez v0, :cond_805

    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mPendingScreenOnUnblockerByDisplayOffload:Ljava/lang/Runnable;

    if-nez v0, :cond_805

    iget-boolean v0, v8, Lcom/android/server/display/DisplayPowerController;->mColorFadeEnabled:Z

    nop

    if-eqz v0, :cond_7f9

    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mColorFadeOnAnimator:Landroid/animation/ObjectAnimator;

    .line 1836
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->isStarted()Z

    move-result v0

    nop

    if-nez v0, :cond_805

    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mColorFadeOffAnimator:Landroid/animation/ObjectAnimator;

    .line 1837
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->isStarted()Z

    move-result v0

    if-nez v0, :cond_805

    :cond_7f9
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mPowerState:Lcom/android/server/display/DisplayPowerState;

    iget-object v6, v8, Lcom/android/server/display/DisplayPowerController;->mCleanListener:Ljava/lang/Runnable;

    .line 1838
    invoke-virtual {v0, v6}, Lcom/android/server/display/DisplayPowerState;->waitUntilClean(Ljava/lang/Runnable;)Z

    move-result v0

    if-eqz v0, :cond_805

    const/4 v0, 0x1

    goto :goto_806

    :cond_805
    move v0, v5

    :goto_806
    move v6, v0

    .line 1839
    .local v6, "ready":Z
    nop

    nop

    if-eqz v6, :cond_815

    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mScreenBrightnessRampAnimator:Lcom/android/server/display/RampAnimator$DualRampAnimator;

    .line 1840
    invoke-virtual {v0}, Lcom/android/server/display/RampAnimator$DualRampAnimator;->isAnimating()Z

    move-result v0

    if-nez v0, :cond_815

    const/4 v0, 0x1

    goto :goto_816

    :cond_815
    move v0, v5

    :goto_816
    move v7, v0

    .line 1843
    .local v7, "finished":Z
    if-eqz v6, :cond_82b

    const/4 v0, 0x1

    if-eq v10, v0, :cond_82b

    iget v5, v8, Lcom/android/server/display/DisplayPowerController;->mReportedScreenStateToPolicy:I

    if-ne v5, v0, :cond_82b

    .line 1845
    const/4 v0, 0x2

    invoke-direct {v8, v0}, Lcom/android/server/display/DisplayPowerController;->setReportedScreenState(I)V

    .line 1846
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mWindowManagerPolicy:Lcom/android/server/policy/WindowManagerPolicy;

    iget v5, v8, Lcom/android/server/display/DisplayPowerController;->mDisplayId:I

    invoke-interface {v0, v5}, Lcom/android/server/policy/WindowManagerPolicy;->screenTurnedOn(I)V

    .line 1850
    :cond_82b
    if-nez v7, :cond_833

    .line 1851
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mWakelockController:Lcom/android/server/display/WakelockController;

    const/4 v5, 0x5

    invoke-virtual {v0, v5}, Lcom/android/server/display/WakelockController;->acquireWakelock(I)Z

    .line 1855
    :cond_833
    if-eqz v6, :cond_861

    if-eqz v15, :cond_861

    .line 1857
    iget-object v5, v8, Lcom/android/server/display/DisplayPowerController;->mLock:Ljava/lang/Object;

    monitor-enter v5

    .line 1858
    :try_start_83a
    iget-boolean v0, v8, Lcom/android/server/display/DisplayPowerController;->mPendingRequestChangedLocked:Z

    if-nez v0, :cond_858

    .line 1859
    const/4 v0, 0x1

    iput-boolean v0, v8, Lcom/android/server/display/DisplayPowerController;->mDisplayReadyLocked:Z

    .line 1861
    sget-boolean v18, Lcom/android/server/display/DisplayPowerController;->DEBUG:Z

    if-eqz v18, :cond_855

    .line 1862
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mTag:Ljava/lang/String;
    :try_end_847
    .catchall {:try_start_83a .. :try_end_847} :catchall_851

    move/from16 v18, v1

    .end local v1    # "brightnessAdjusted":Z
    .local v18, "brightnessAdjusted":Z
    :try_start_849
    const-string v1, "Display ready!"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_85a

    .line 1865
    :catchall_84f
    move-exception v0

    goto :goto_85f

    .end local v18    # "brightnessAdjusted":Z
    .restart local v1    # "brightnessAdjusted":Z
    :catchall_851
    move-exception v0

    move/from16 v18, v1

    .end local v1    # "brightnessAdjusted":Z
    .restart local v18    # "brightnessAdjusted":Z
    goto :goto_85f

    .line 1861
    .end local v18    # "brightnessAdjusted":Z
    .restart local v1    # "brightnessAdjusted":Z
    :cond_855
    move/from16 v18, v1

    .end local v1    # "brightnessAdjusted":Z
    .restart local v18    # "brightnessAdjusted":Z
    goto :goto_85a

    .line 1858
    .end local v18    # "brightnessAdjusted":Z
    .restart local v1    # "brightnessAdjusted":Z
    :cond_858
    move/from16 v18, v1

    .line 1865
    .end local v1    # "brightnessAdjusted":Z
    .restart local v18    # "brightnessAdjusted":Z
    :goto_85a
    monitor-exit v5
    :try_end_85b
    .catchall {:try_start_849 .. :try_end_85b} :catchall_84f

    .line 1866
    invoke-direct/range {p0 .. p0}, Lcom/android/server/display/DisplayPowerController;->sendOnStateChangedWithWakelock()V

    goto :goto_863

    .line 1865
    :goto_85f
    :try_start_85f
    monitor-exit v5
    :try_end_860
    .catchall {:try_start_85f .. :try_end_860} :catchall_84f

    throw v0

    .line 1855
    .end local v18    # "brightnessAdjusted":Z
    .restart local v1    # "brightnessAdjusted":Z
    :cond_861
    move/from16 v18, v1

    .line 1870
    .end local v1    # "brightnessAdjusted":Z
    .restart local v18    # "brightnessAdjusted":Z
    :goto_863
    if-eqz v7, :cond_86b

    .line 1871
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mWakelockController:Lcom/android/server/display/WakelockController;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Lcom/android/server/display/WakelockController;->releaseWakelock(I)Z

    .line 1875
    :cond_86b
    const/4 v0, 0x2

    if-eq v10, v0, :cond_870

    const/4 v0, 0x1

    goto :goto_871

    :cond_870
    const/4 v0, 0x0

    :goto_871
    iput-boolean v0, v8, Lcom/android/server/display/DisplayPowerController;->mDozing:Z

    .line 1877
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mPowerRequest:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    iget v0, v0, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;->policy:I

    move/from16 v1, v40

    .end local v40    # "previousPolicy":I
    .local v1, "previousPolicy":I
    if-eq v1, v0, :cond_882

    .line 1878
    iget-object v0, v8, Lcom/android/server/display/DisplayPowerController;->mPowerRequest:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    iget v0, v0, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;->policy:I

    invoke-direct {v8, v0}, Lcom/android/server/display/DisplayPowerController;->logDisplayPolicyChanged(I)V

    .line 1880
    :cond_882
    return-void

    .line 1332
    .end local v2    # "tempToTempTransition":Z
    .end local v3    # "customAnimationRate":F
    .end local v4    # "isRbcEvent":Z
    .end local v6    # "ready":Z
    .end local v7    # "finished":Z
    .end local v10    # "state":I
    .end local v11    # "brightnessState":F
    .end local v12    # "brightnessAdjustmentFlags":I
    .end local v13    # "clampedState":Lcom/android/server/display/DisplayBrightnessState;
    .end local v14    # "wasShortTermModelActive":Z
    .end local v15    # "mustNotify":Z
    .end local v16    # "currentBrightnessSetting":F
    .end local v17    # "updateScreenBrightnessSetting":Z
    .end local v18    # "brightnessAdjusted":Z
    .end local v19    # "stateAndReason":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Integer;>;"
    .end local v20    # "rawBrightnessState":F
    .end local v21    # "allowAutoBrightnessWhileDozing":Z
    .end local v22    # "mustInitialize":Z
    .end local v23    # "displayBrightnessState":Lcom/android/server/display/DisplayBrightnessState;
    .end local v24    # "userSetBrightnessChanged":Z
    .end local v25    # "autoBrightnessState":I
    .end local v27    # "userInitiatedChange":Z
    .end local v28    # "slowChange":Z
    .end local v29    # "ambientLux":F
    .end local v30    # "brightnessIsTemporary":Z
    .end local v39    # "displayBrightnessFollowers":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/display/DisplayPowerControllerInterface;>;"
    .local v1, "mustNotify":Z
    .local v9, "mustInitialize":Z
    :catchall_883
    move-exception v0

    move/from16 v22, v9

    move/from16 v2, v22

    .end local v9    # "mustInitialize":Z
    .local v2, "mustInitialize":Z
    :goto_888
    :try_start_888
    monitor-exit v3
    :try_end_889
    .catchall {:try_start_888 .. :try_end_889} :catchall_18

    throw v0
.end method


# virtual methods
.method public addDisplayBrightnessFollower(Lcom/android/server/display/DisplayPowerControllerInterface;)V
    .registers 5
    .param p1, "follower"    # Lcom/android/server/display/DisplayPowerControllerInterface;

    .line 2592
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2593
    :try_start_3
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayBrightnessFollowers:Landroid/util/SparseArray;

    invoke-interface {p1}, Lcom/android/server/display/DisplayPowerControllerInterface;->getDisplayId()I

    move-result v2

    invoke-virtual {v1, v2, p1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 2594
    invoke-direct {p0}, Lcom/android/server/display/DisplayPowerController;->sendUpdatePowerStateLocked()V

    .line 2595
    monitor-exit v0

    .line 2596
    return-void

    .line 2595
    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method

.method public dump(Ljava/io/PrintWriter;)V
    .registers 6
    .param p1, "pw"    # Ljava/io/PrintWriter;

    .line 2621
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2622
    :try_start_3
    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    .line 2623
    const-string v1, "Display Power Controller:"

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2624
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  mDisplayId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2625
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  mLeadDisplayId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/display/DisplayPowerController;->mLeadDisplayId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2626
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  mLightSensor="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/display/DisplayPowerController;->mLightSensor:Landroid/hardware/Sensor;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2627
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  mDisplayBrightnessFollowers="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayBrightnessFollowers:Landroid/util/SparseArray;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2629
    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    .line 2630
    const-string v1, "Display Power Controller Locked State:"

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2631
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  mDisplayReadyLocked="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayReadyLocked:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2632
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  mPendingRequestLocked="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/display/DisplayPowerController;->mPendingRequestLocked:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2633
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  mPendingRequestChangedLocked="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/server/display/DisplayPowerController;->mPendingRequestChangedLocked:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2634
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  mPendingUpdatePowerStateLocked="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/server/display/DisplayPowerController;->mPendingUpdatePowerStateLocked:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2635
    monitor-exit v0
    :try_end_c4
    .catchall {:try_start_3 .. :try_end_c4} :catchall_25c

    .line 2637
    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    .line 2638
    const-string v0, "Display Power Controller Configuration:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2639
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  mScreenBrightnessDozeConfig="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/display/DisplayPowerController;->mScreenBrightnessDozeConfig:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2640
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  mUseSoftwareAutoBrightnessConfig="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/display/DisplayPowerController;->mUseSoftwareAutoBrightnessConfig:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2641
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  mSkipScreenOnBrightnessRamp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/display/DisplayPowerController;->mSkipScreenOnBrightnessRamp:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2642
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  mColorFadeFadesConfig="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/display/DisplayPowerController;->mColorFadeFadesConfig:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2643
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  mColorFadeEnabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/display/DisplayPowerController;->mColorFadeEnabled:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2644
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  mIsDisplayInternal="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/display/DisplayPowerController;->mIsDisplayInternal:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2645
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mCachedBrightnessInfo:Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;

    monitor-enter v1

    .line 2646
    :try_start_153
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  mCachedBrightnessInfo.brightness="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/display/DisplayPowerController;->mCachedBrightnessInfo:Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;

    iget-object v2, v2, Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;->brightness:Landroid/util/MutableFloat;

    iget v2, v2, Landroid/util/MutableFloat;->value:F

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2648
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  mCachedBrightnessInfo.adjustedBrightness="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/display/DisplayPowerController;->mCachedBrightnessInfo:Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;

    iget-object v2, v2, Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;->adjustedBrightness:Landroid/util/MutableFloat;

    iget v2, v2, Landroid/util/MutableFloat;->value:F

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2650
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  mCachedBrightnessInfo.brightnessMin="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/display/DisplayPowerController;->mCachedBrightnessInfo:Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;

    iget-object v2, v2, Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;->brightnessMin:Landroid/util/MutableFloat;

    iget v2, v2, Landroid/util/MutableFloat;->value:F

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2652
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  mCachedBrightnessInfo.brightnessMax="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/display/DisplayPowerController;->mCachedBrightnessInfo:Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;

    iget-object v2, v2, Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;->brightnessMax:Landroid/util/MutableFloat;

    iget v2, v2, Landroid/util/MutableFloat;->value:F

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2654
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  mCachedBrightnessInfo.hbmMode="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/display/DisplayPowerController;->mCachedBrightnessInfo:Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;

    iget-object v2, v2, Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;->hbmMode:Landroid/util/MutableInt;

    iget v2, v2, Landroid/util/MutableInt;->value:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2655
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  mCachedBrightnessInfo.hbmTransitionPoint="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/display/DisplayPowerController;->mCachedBrightnessInfo:Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;

    iget-object v2, v2, Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;->hbmTransitionPoint:Landroid/util/MutableFloat;

    iget v2, v2, Landroid/util/MutableFloat;->value:F

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2657
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  mCachedBrightnessInfo.brightnessMaxReason ="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/display/DisplayPowerController;->mCachedBrightnessInfo:Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;

    iget-object v2, v2, Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;->brightnessMaxReason:Landroid/util/MutableInt;

    iget v2, v2, Landroid/util/MutableInt;->value:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2659
    monitor-exit v1
    :try_end_20a
    .catchall {:try_start_153 .. :try_end_20a} :catchall_259

    .line 2660
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  mDisplayBlanksAfterDozeConfig="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayBlanksAfterDozeConfig:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2661
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  mBrightnessBucketsInDozeConfig="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/display/DisplayPowerController;->mBrightnessBucketsInDozeConfig:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2662
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  mDozeScaleFactor="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/display/DisplayPowerController;->mDozeScaleFactor:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2663
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mHandler:Lcom/android/server/display/DisplayPowerController$DisplayControllerHandler;

    new-instance v1, Lcom/android/server/display/DisplayPowerController$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1}, Lcom/android/server/display/DisplayPowerController$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/display/DisplayPowerController;Ljava/io/PrintWriter;)V

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->runWithScissors(Ljava/lang/Runnable;J)Z

    .line 2664
    return-void

    .line 2659
    :catchall_259
    move-exception v0

    :try_start_25a
    monitor-exit v1
    :try_end_25b
    .catchall {:try_start_25a .. :try_end_25b} :catchall_259

    throw v0

    .line 2635
    :catchall_25c
    move-exception v1

    :try_start_25d
    monitor-exit v0
    :try_end_25e
    .catchall {:try_start_25d .. :try_end_25e} :catchall_25c

    throw v1
.end method

.method public getAmbientBrightnessStats(I)Landroid/content/pm/ParceledListSlice;
    .registers 3
    .param p1, "userId"    # I
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Landroid/content/pm/ParceledListSlice<",
            "Landroid/hardware/display/AmbientBrightnessDayStats;",
            ">;"
        }
    .end annotation

    .line 734
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mBrightnessTracker:Lcom/android/server/display/BrightnessTracker;

    if-nez v0, :cond_6

    .line 735
    const/4 v0, 0x0

    return-object v0

    .line 737
    :cond_6
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mBrightnessTracker:Lcom/android/server/display/BrightnessTracker;

    invoke-virtual {v0, p1}, Lcom/android/server/display/BrightnessTracker;->getAmbientBrightnessStats(I)Landroid/content/pm/ParceledListSlice;

    move-result-object v0

    return-object v0
.end method

.method public getAutoBrightnessLevels(I)[F
    .registers 6
    .param p1, "mode"    # I

    .line 1954
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v1, 0x2

    const/4 v2, -0x2

    const-string/jumbo v3, "screen_brightness_for_als"

    invoke-static {v0, v3, v1, v2}, Landroid/provider/Settings$System;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    move-result v0

    .line 1957
    .local v0, "preset":I
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayDeviceConfig:Lcom/android/server/display/DisplayDeviceConfig;

    invoke-virtual {v1, p1, v0}, Lcom/android/server/display/DisplayDeviceConfig;->getAutoBrightnessBrighteningLevels(II)[F

    move-result-object v1

    return-object v1
.end method

.method public getAutoBrightnessLuxLevels(I)[F
    .registers 6
    .param p1, "mode"    # I

    .line 1963
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v1, 0x2

    const/4 v2, -0x2

    const-string/jumbo v3, "screen_brightness_for_als"

    invoke-static {v0, v3, v1, v2}, Landroid/provider/Settings$System;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    move-result v0

    .line 1966
    .local v0, "preset":I
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayDeviceConfig:Lcom/android/server/display/DisplayDeviceConfig;

    invoke-virtual {v1, p1, v0}, Lcom/android/server/display/DisplayDeviceConfig;->getAutoBrightnessBrighteningLevelsLux(II)[F

    move-result-object v1

    return-object v1
.end method

.method public getBrightnessEvents(IZ)Landroid/content/pm/ParceledListSlice;
    .registers 4
    .param p1, "userId"    # I
    .param p2, "includePackage"    # Z
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IZ)",
            "Landroid/content/pm/ParceledListSlice<",
            "Landroid/hardware/display/BrightnessChangeEvent;",
            ">;"
        }
    .end annotation

    .line 700
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mBrightnessTracker:Lcom/android/server/display/BrightnessTracker;

    if-nez v0, :cond_6

    .line 701
    const/4 v0, 0x0

    return-object v0

    .line 703
    :cond_6
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mBrightnessTracker:Lcom/android/server/display/BrightnessTracker;

    invoke-virtual {v0, p1, p2}, Lcom/android/server/display/BrightnessTracker;->getEvents(IZ)Landroid/content/pm/ParceledListSlice;

    move-result-object v0

    return-object v0
.end method

.method public getBrightnessInfo()Landroid/hardware/display/BrightnessInfo;
    .registers 11

    .line 1971
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mCachedBrightnessInfo:Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;

    monitor-enter v0

    .line 1972
    :try_start_3
    new-instance v9, Landroid/hardware/display/BrightnessInfo;

    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mCachedBrightnessInfo:Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;

    iget-object v1, v1, Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;->brightness:Landroid/util/MutableFloat;

    iget v2, v1, Landroid/util/MutableFloat;->value:F

    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mCachedBrightnessInfo:Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;

    iget-object v1, v1, Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;->adjustedBrightness:Landroid/util/MutableFloat;

    iget v3, v1, Landroid/util/MutableFloat;->value:F

    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mCachedBrightnessInfo:Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;

    iget-object v1, v1, Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;->brightnessMin:Landroid/util/MutableFloat;

    iget v4, v1, Landroid/util/MutableFloat;->value:F

    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mCachedBrightnessInfo:Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;

    iget-object v1, v1, Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;->brightnessMax:Landroid/util/MutableFloat;

    iget v5, v1, Landroid/util/MutableFloat;->value:F

    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mCachedBrightnessInfo:Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;

    iget-object v1, v1, Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;->hbmMode:Landroid/util/MutableInt;

    iget v6, v1, Landroid/util/MutableInt;->value:I

    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mCachedBrightnessInfo:Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;

    iget-object v1, v1, Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;->hbmTransitionPoint:Landroid/util/MutableFloat;

    iget v7, v1, Landroid/util/MutableFloat;->value:F

    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mCachedBrightnessInfo:Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;

    iget-object v1, v1, Lcom/android/server/display/DisplayPowerController$CachedBrightnessInfo;->brightnessMaxReason:Landroid/util/MutableInt;

    iget v8, v1, Landroid/util/MutableInt;->value:I

    move-object v1, v9

    invoke-direct/range {v1 .. v8}, Landroid/hardware/display/BrightnessInfo;-><init>(FFFFIFI)V

    monitor-exit v0

    return-object v9

    .line 1980
    :catchall_35
    move-exception v1

    monitor-exit v0
    :try_end_37
    .catchall {:try_start_3 .. :try_end_37} :catchall_35

    throw v1
.end method

.method public getDefaultBrightnessConfiguration()Landroid/hardware/display/BrightnessConfiguration;
    .registers 2

    .line 825
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessController:Lcom/android/server/display/AutomaticBrightnessController;

    if-nez v0, :cond_6

    .line 826
    const/4 v0, 0x0

    return-object v0

    .line 828
    :cond_6
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessController:Lcom/android/server/display/AutomaticBrightnessController;

    invoke-virtual {v0}, Lcom/android/server/display/AutomaticBrightnessController;->getDefaultConfig()Landroid/hardware/display/BrightnessConfiguration;

    move-result-object v0

    return-object v0
.end method

.method public getDisplayId()I
    .registers 2

    .line 2521
    iget v0, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayId:I

    return v0
.end method

.method public getDozeBrightnessForOffload()F
    .registers 3

    .line 2498
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayBrightnessController:Lcom/android/server/display/brightness/DisplayBrightnessController;

    invoke-virtual {v0}, Lcom/android/server/display/brightness/DisplayBrightnessController;->getCurrentBrightness()F

    move-result v0

    iget v1, p0, Lcom/android/server/display/DisplayPowerController;->mDozeScaleFactor:F

    mul-float/2addr v0, v1

    return v0
.end method

.method public getLeadDisplayId()I
    .registers 2

    .line 2526
    iget v0, p0, Lcom/android/server/display/DisplayPowerController;->mLeadDisplayId:I

    return v0
.end method

.method public getScreenBrightnessSetting()F
    .registers 2

    .line 2493
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayBrightnessController:Lcom/android/server/display/brightness/DisplayBrightnessController;

    invoke-virtual {v0}, Lcom/android/server/display/brightness/DisplayBrightnessController;->getScreenBrightnessSetting()F

    move-result v0

    return v0
.end method

.method public ignoreProximitySensorUntilChanged()V
    .registers 2

    .line 1919
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayPowerProximityStateController:Lcom/android/server/display/DisplayPowerProximityStateController;

    invoke-virtual {v0}, Lcom/android/server/display/DisplayPowerProximityStateController;->ignoreProximitySensorUntilChanged()V

    .line 1920
    return-void
.end method

.method isAppliedDimming()Z
    .registers 2

    .line 1283
    iget-boolean v0, p0, Lcom/android/server/display/DisplayPowerController;->mAppliedDimming:Z

    return v0
.end method

.method public isProximitySensorAvailable()Z
    .registers 2

    .line 687
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayPowerProximityStateController:Lcom/android/server/display/DisplayPowerProximityStateController;

    invoke-virtual {v0}, Lcom/android/server/display/DisplayPowerProximityStateController;->isProximitySensorAvailable()Z

    move-result v0

    return v0
.end method

.method public onBootCompleted()V
    .registers 5

    .line 1985
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mHandler:Lcom/android/server/display/DisplayPowerController$DisplayControllerHandler;

    const/16 v1, 0xd

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 1986
    .local v0, "msg":Landroid/os/Message;
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mHandler:Lcom/android/server/display/DisplayPowerController$DisplayControllerHandler;

    iget-object v2, p0, Lcom/android/server/display/DisplayPowerController;->mClock:Lcom/android/server/display/DisplayPowerController$Clock;

    invoke-interface {v2}, Lcom/android/server/display/DisplayPowerController$Clock;->uptimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->sendMessageAtTime(Landroid/os/Message;J)Z

    .line 1987
    return-void
.end method

.method public onDisplayChanged(Lcom/android/server/display/HighBrightnessModeMetadata;I)V
    .registers 28
    .param p1, "hbmMetadata"    # Lcom/android/server/display/HighBrightnessModeMetadata;
    .param p2, "leadDisplayId"    # I

    .line 840
    move-object/from16 v13, p0

    move/from16 v14, p2

    iput v14, v13, Lcom/android/server/display/DisplayPowerController;->mLeadDisplayId:I

    .line 841
    iget-object v0, v13, Lcom/android/server/display/DisplayPowerController;->mLogicalDisplay:Lcom/android/server/display/LogicalDisplay;

    invoke-virtual {v0}, Lcom/android/server/display/LogicalDisplay;->getPrimaryDisplayDeviceLocked()Lcom/android/server/display/DisplayDevice;

    move-result-object v15

    .line 842
    .local v15, "device":Lcom/android/server/display/DisplayDevice;
    if-nez v15, :cond_2b

    .line 843
    iget-object v0, v13, Lcom/android/server/display/DisplayPowerController;->mTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Display Device is null in DisplayPowerController2 for display: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v13, Lcom/android/server/display/DisplayPowerController;->mLogicalDisplay:Lcom/android/server/display/LogicalDisplay;

    .line 844
    invoke-virtual {v2}, Lcom/android/server/display/LogicalDisplay;->getDisplayIdLocked()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 843
    invoke-static {v0, v1}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 845
    return-void

    .line 848
    :cond_2b
    invoke-virtual {v15}, Lcom/android/server/display/DisplayDevice;->getUniqueId()Ljava/lang/String;

    move-result-object v16

    .line 849
    .local v16, "uniqueId":Ljava/lang/String;
    invoke-virtual {v15}, Lcom/android/server/display/DisplayDevice;->getDisplayDeviceConfig()Lcom/android/server/display/DisplayDeviceConfig;

    move-result-object v17

    .line 850
    .local v17, "config":Lcom/android/server/display/DisplayDeviceConfig;
    invoke-virtual {v15}, Lcom/android/server/display/DisplayDevice;->getDisplayTokenLocked()Landroid/os/IBinder;

    move-result-object v18

    .line 851
    .local v18, "token":Landroid/os/IBinder;
    invoke-virtual {v15}, Lcom/android/server/display/DisplayDevice;->getDisplayDeviceInfoLocked()Lcom/android/server/display/DisplayDeviceInfo;

    move-result-object v19

    .line 852
    .local v19, "info":Lcom/android/server/display/DisplayDeviceInfo;
    iget-object v0, v13, Lcom/android/server/display/DisplayPowerController;->mLogicalDisplay:Lcom/android/server/display/LogicalDisplay;

    invoke-virtual {v0}, Lcom/android/server/display/LogicalDisplay;->isEnabledLocked()Z

    move-result v20

    .line 853
    .local v20, "isEnabled":Z
    iget-object v0, v13, Lcom/android/server/display/DisplayPowerController;->mLogicalDisplay:Lcom/android/server/display/LogicalDisplay;

    invoke-virtual {v0}, Lcom/android/server/display/LogicalDisplay;->isInTransitionLocked()Z

    move-result v21

    .line 854
    .local v21, "isInTransition":Z
    iget-object v0, v13, Lcom/android/server/display/DisplayPowerController;->mLogicalDisplay:Lcom/android/server/display/LogicalDisplay;

    invoke-virtual {v0}, Lcom/android/server/display/LogicalDisplay;->getPrimaryDisplayDeviceLocked()Lcom/android/server/display/DisplayDevice;

    move-result-object v0

    nop

    if-eqz v0, :cond_61

    iget-object v0, v13, Lcom/android/server/display/DisplayPowerController;->mLogicalDisplay:Lcom/android/server/display/LogicalDisplay;

    .line 855
    invoke-virtual {v0}, Lcom/android/server/display/LogicalDisplay;->getPrimaryDisplayDeviceLocked()Lcom/android/server/display/DisplayDevice;

    move-result-object v0

    .line 856
    invoke-virtual {v0}, Lcom/android/server/display/DisplayDevice;->getDisplayDeviceInfoLocked()Lcom/android/server/display/DisplayDeviceInfo;

    move-result-object v0

    iget v0, v0, Lcom/android/server/display/DisplayDeviceInfo;->type:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_61

    move v11, v1

    goto :goto_63

    :cond_61
    const/4 v0, 0x0

    move v11, v0

    :goto_63
    nop

    .line 857
    .local v11, "isDisplayInternal":Z
    iget-object v0, v13, Lcom/android/server/display/DisplayPowerController;->mLogicalDisplay:Lcom/android/server/display/LogicalDisplay;

    .line 858
    invoke-virtual {v0}, Lcom/android/server/display/LogicalDisplay;->getDisplayInfoLocked()Landroid/view/DisplayInfo;

    move-result-object v0

    iget-object v12, v0, Landroid/view/DisplayInfo;->thermalBrightnessThrottlingDataId:Ljava/lang/String;

    .line 859
    .local v12, "thermalBrightnessThrottlingDataId":Ljava/lang/String;
    iget-object v0, v13, Lcom/android/server/display/DisplayPowerController;->mLogicalDisplay:Lcom/android/server/display/LogicalDisplay;

    .line 860
    invoke-virtual {v0}, Lcom/android/server/display/LogicalDisplay;->getPowerThrottlingDataIdLocked()Ljava/lang/String;

    move-result-object v22

    .line 862
    .local v22, "powerThrottlingDataId":Ljava/lang/String;
    iget-object v10, v13, Lcom/android/server/display/DisplayPowerController;->mHandler:Lcom/android/server/display/DisplayPowerController$DisplayControllerHandler;

    new-instance v9, Lcom/android/server/display/DisplayPowerController$$ExternalSyntheticLambda3;

    move-object v0, v9

    move-object/from16 v1, p0

    move/from16 v2, v20

    move/from16 v3, v21

    move-object v4, v15

    move-object/from16 v5, v16

    move-object/from16 v6, v17

    move-object v7, v12

    move-object/from16 v8, v18

    move-object v14, v9

    move-object/from16 v9, v19

    move-object/from16 v23, v15

    move-object v15, v10

    .end local v15    # "device":Lcom/android/server/display/DisplayDevice;
    .local v23, "device":Lcom/android/server/display/DisplayDevice;
    move-object/from16 v10, p1

    move-object/from16 v24, v12

    .end local v12    # "thermalBrightnessThrottlingDataId":Ljava/lang/String;
    .local v24, "thermalBrightnessThrottlingDataId":Ljava/lang/String;
    move-object/from16 v12, v22

    invoke-direct/range {v0 .. v12}, Lcom/android/server/display/DisplayPowerController$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/display/DisplayPowerController;ZZLcom/android/server/display/DisplayDevice;Ljava/lang/String;Lcom/android/server/display/DisplayDeviceConfig;Ljava/lang/String;Landroid/os/IBinder;Lcom/android/server/display/DisplayDeviceInfo;Lcom/android/server/display/HighBrightnessModeMetadata;ZLjava/lang/String;)V

    iget-object v0, v13, Lcom/android/server/display/DisplayPowerController;->mClock:Lcom/android/server/display/DisplayPowerController$Clock;

    .line 908
    invoke-interface {v0}, Lcom/android/server/display/DisplayPowerController$Clock;->uptimeMillis()J

    move-result-wide v0

    .line 862
    invoke-virtual {v15, v14, v0, v1}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;J)Z

    .line 909
    return-void
.end method

.method public onSwitchUser(IIF)V
    .registers 8
    .param p1, "newUserId"    # I
    .param p2, "userSerial"    # I
    .param p3, "newBrightness"    # F

    .line 708
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mHandler:Lcom/android/server/display/DisplayPowerController$DisplayControllerHandler;

    invoke-static {p3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const/16 v2, 0xc

    invoke-virtual {v0, v2, p1, p2, v1}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 709
    .local v0, "msg":Landroid/os/Message;
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mHandler:Lcom/android/server/display/DisplayPowerController$DisplayControllerHandler;

    iget-object v2, p0, Lcom/android/server/display/DisplayPowerController;->mClock:Lcom/android/server/display/DisplayPowerController$Clock;

    invoke-interface {v2}, Lcom/android/server/display/DisplayPowerController$Clock;->uptimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->sendMessageAtTime(Landroid/os/Message;J)Z

    .line 710
    return-void
.end method

.method public overrideDozeScreenState(II)V
    .registers 7
    .param p1, "displayState"    # I
    .param p2, "reason"    # I

    .line 802
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "New offload doze override: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Landroid/view/Display;->stateToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DisplayPowerController2"

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 803
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mHandler:Lcom/android/server/display/DisplayPowerController$DisplayControllerHandler;

    new-instance v1, Lcom/android/server/display/DisplayPowerController$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/display/DisplayPowerController$$ExternalSyntheticLambda12;-><init>(Lcom/android/server/display/DisplayPowerController;II)V

    iget-object v2, p0, Lcom/android/server/display/DisplayPowerController;->mClock:Lcom/android/server/display/DisplayPowerController$Clock;

    .line 811
    invoke-interface {v2}, Lcom/android/server/display/DisplayPowerController$Clock;->uptimeMillis()J

    move-result-wide v2

    .line 803
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;J)Z

    .line 812
    return-void
.end method

.method public persistBrightnessTrackerState()V
    .registers 2

    .line 745
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mBrightnessTracker:Lcom/android/server/display/BrightnessTracker;

    if-eqz v0, :cond_9

    .line 746
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mBrightnessTracker:Lcom/android/server/display/BrightnessTracker;

    invoke-virtual {v0}, Lcom/android/server/display/BrightnessTracker;->persistBrightnessTrackerState()V

    .line 748
    :cond_9
    return-void
.end method

.method postBrightnessChangeRunnable()V
    .registers 3

    .line 2034
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mHandler:Lcom/android/server/display/DisplayPowerController$DisplayControllerHandler;

    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mOnBrightnessChangeRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasCallbacks(Ljava/lang/Runnable;)Z

    move-result v0

    if-nez v0, :cond_11

    .line 2035
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mHandler:Lcom/android/server/display/DisplayPowerController$DisplayControllerHandler;

    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mOnBrightnessChangeRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2037
    :cond_11
    return-void
.end method

.method public removeDisplayBrightnessFollower(Lcom/android/server/display/DisplayPowerControllerInterface;)V
    .registers 7
    .param p1, "follower"    # Lcom/android/server/display/DisplayPowerControllerInterface;

    .line 2600
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2601
    :try_start_3
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayBrightnessFollowers:Landroid/util/SparseArray;

    invoke-interface {p1}, Lcom/android/server/display/DisplayPowerControllerInterface;->getDisplayId()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->remove(I)V

    .line 2602
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mHandler:Lcom/android/server/display/DisplayPowerController$DisplayControllerHandler;

    new-instance v2, Lcom/android/server/display/DisplayPowerController$$ExternalSyntheticLambda6;

    invoke-direct {v2, p1}, Lcom/android/server/display/DisplayPowerController$$ExternalSyntheticLambda6;-><init>(Lcom/android/server/display/DisplayPowerControllerInterface;)V

    iget-object v3, p0, Lcom/android/server/display/DisplayPowerController;->mClock:Lcom/android/server/display/DisplayPowerController$Clock;

    .line 2604
    invoke-interface {v3}, Lcom/android/server/display/DisplayPowerController$Clock;->uptimeMillis()J

    move-result-wide v3

    .line 2602
    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;J)Z

    .line 2605
    monitor-exit v0

    .line 2606
    return-void

    .line 2605
    :catchall_1e
    move-exception v1

    monitor-exit v0
    :try_end_20
    .catchall {:try_start_3 .. :try_end_20} :catchall_1e

    throw v1
.end method

.method public requestPowerState(Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;Z)Z
    .registers 7
    .param p1, "request"    # Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;
    .param p2, "waitForNegativeProximity"    # Z

    .line 767
    sget-boolean v0, Lcom/android/server/display/DisplayPowerController;->DEBUG:Z

    if-eqz v0, :cond_23

    .line 768
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "requestPowerState: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", waitForNegativeProximity="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 772
    :cond_23
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 773
    :try_start_26
    iget-boolean v1, p0, Lcom/android/server/display/DisplayPowerController;->mStopped:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_2f

    .line 774
    monitor-exit v0

    return v2

    .line 797
    :catchall_2d
    move-exception v1

    goto :goto_62

    .line 777
    :cond_2f
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayPowerProximityStateController:Lcom/android/server/display/DisplayPowerProximityStateController;

    .line 778
    invoke-virtual {v1, p2}, Lcom/android/server/display/DisplayPowerProximityStateController;->setPendingWaitForNegativeProximityLocked(Z)Z

    move-result v1

    .line 780
    .local v1, "changed":Z
    iget-object v3, p0, Lcom/android/server/display/DisplayPowerController;->mPendingRequestLocked:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    if-nez v3, :cond_42

    .line 781
    new-instance v3, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    invoke-direct {v3, p1}, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;-><init>(Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;)V

    iput-object v3, p0, Lcom/android/server/display/DisplayPowerController;->mPendingRequestLocked:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    .line 782
    const/4 v1, 0x1

    goto :goto_50

    .line 783
    :cond_42
    iget-object v3, p0, Lcom/android/server/display/DisplayPowerController;->mPendingRequestLocked:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    invoke-virtual {v3, p1}, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;->equals(Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;)Z

    move-result v3

    if-nez v3, :cond_50

    .line 784
    iget-object v3, p0, Lcom/android/server/display/DisplayPowerController;->mPendingRequestLocked:Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;

    invoke-virtual {v3, p1}, Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;->copyFrom(Landroid/hardware/display/DisplayManagerInternal$DisplayPowerRequest;)V

    .line 785
    const/4 v1, 0x1

    .line 788
    :cond_50
    :goto_50
    if-eqz v1, :cond_5e

    .line 789
    const/4 v3, 0x0

    iput-boolean v3, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayReadyLocked:Z

    .line 790
    iget-boolean v3, p0, Lcom/android/server/display/DisplayPowerController;->mPendingRequestChangedLocked:Z

    if-nez v3, :cond_5e

    .line 791
    iput-boolean v2, p0, Lcom/android/server/display/DisplayPowerController;->mPendingRequestChangedLocked:Z

    .line 792
    invoke-direct {p0}, Lcom/android/server/display/DisplayPowerController;->sendUpdatePowerStateLocked()V

    .line 796
    :cond_5e
    iget-boolean v2, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayReadyLocked:Z

    monitor-exit v0

    return v2

    .line 797
    .end local v1    # "changed":Z
    :goto_62
    monitor-exit v0
    :try_end_63
    .catchall {:try_start_26 .. :try_end_63} :catchall_2d

    throw v1
.end method

.method public setAmbientColorTemperatureOverride(F)V
    .registers 4
    .param p1, "cct"    # F

    .line 3174
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mHandler:Lcom/android/server/display/DisplayPowerController$DisplayControllerHandler;

    invoke-virtual {v0}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v0

    .line 3175
    .local v0, "msg":Landroid/os/Message;
    const/16 v1, 0xf

    iput v1, v0, Landroid/os/Message;->what:I

    .line 3176
    invoke-static {p1}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v1

    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 3177
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 3178
    return-void
.end method

.method public setAutoBrightnessLoggingEnabled(Z)V
    .registers 3
    .param p1, "enabled"    # Z

    .line 3154
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessController:Lcom/android/server/display/AutomaticBrightnessController;

    if-eqz v0, :cond_9

    .line 3155
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessController:Lcom/android/server/display/AutomaticBrightnessController;

    invoke-virtual {v0, p1}, Lcom/android/server/display/AutomaticBrightnessController;->setLoggingEnabled(Z)Z

    .line 3157
    :cond_9
    return-void
.end method

.method public setAutomaticScreenBrightnessMode(I)V
    .registers 6
    .param p1, "mode"    # I

    .line 1202
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mHandler:Lcom/android/server/display/DisplayPowerController$DisplayControllerHandler;

    invoke-virtual {v0}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v0

    .line 1203
    .local v0, "msg":Landroid/os/Message;
    const/16 v1, 0xe

    iput v1, v0, Landroid/os/Message;->what:I

    .line 1204
    iput p1, v0, Landroid/os/Message;->arg1:I

    .line 1205
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mHandler:Lcom/android/server/display/DisplayPowerController$DisplayControllerHandler;

    iget-object v2, p0, Lcom/android/server/display/DisplayPowerController;->mClock:Lcom/android/server/display/DisplayPowerController$Clock;

    invoke-interface {v2}, Lcom/android/server/display/DisplayPowerController$Clock;->uptimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->sendMessageAtTime(Landroid/os/Message;J)Z

    .line 1206
    return-void
.end method

.method public setBrightness(F)V
    .registers 5
    .param p1, "brightness"    # F

    .line 2506
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayBrightnessController:Lcom/android/server/display/brightness/DisplayBrightnessController;

    invoke-direct {p0, p1}, Lcom/android/server/display/DisplayPowerController;->clampScreenBrightness(F)F

    move-result v1

    iget-object v2, p0, Lcom/android/server/display/DisplayPowerController;->mBrightnessRangeController:Lcom/android/server/display/BrightnessRangeController;

    .line 2507
    invoke-virtual {v2}, Lcom/android/server/display/BrightnessRangeController;->getCurrentBrightnessMax()F

    move-result v2

    .line 2506
    invoke-virtual {v0, v1, v2}, Lcom/android/server/display/brightness/DisplayBrightnessController;->setBrightness(FF)V

    .line 2508
    return-void
.end method

.method public setBrightness(FI)V
    .registers 6
    .param p1, "brightness"    # F
    .param p2, "userSerial"    # I

    .line 2515
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayBrightnessController:Lcom/android/server/display/brightness/DisplayBrightnessController;

    invoke-direct {p0, p1}, Lcom/android/server/display/DisplayPowerController;->clampScreenBrightness(F)F

    move-result v1

    iget-object v2, p0, Lcom/android/server/display/DisplayPowerController;->mBrightnessRangeController:Lcom/android/server/display/BrightnessRangeController;

    .line 2516
    invoke-virtual {v2}, Lcom/android/server/display/BrightnessRangeController;->getCurrentBrightnessMax()F

    move-result v2

    .line 2515
    invoke-virtual {v0, v1, p2, v2}, Lcom/android/server/display/brightness/DisplayBrightnessController;->setBrightness(FIF)V

    .line 2517
    return-void
.end method

.method public setBrightnessConfiguration(Landroid/hardware/display/BrightnessConfiguration;Z)V
    .registers 6
    .param p1, "c"    # Landroid/hardware/display/BrightnessConfiguration;
    .param p2, "shouldResetShortTermModel"    # Z

    .line 1925
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mHandler:Lcom/android/server/display/DisplayPowerController$DisplayControllerHandler;

    .line 1926
    nop

    .line 1925
    const/4 v1, 0x4

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p2, v2, p1}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 1927
    .local v0, "msg":Landroid/os/Message;
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 1928
    return-void
.end method

.method public setBrightnessFromOffload(F)V
    .registers 6
    .param p1, "brightness"    # F

    .line 1946
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mHandler:Lcom/android/server/display/DisplayPowerController$DisplayControllerHandler;

    .line 1947
    invoke-static {p1}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v1

    .line 1946
    const/16 v2, 0x11

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v1, v3}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v0

    .line 1948
    .local v0, "msg":Landroid/os/Message;
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mHandler:Lcom/android/server/display/DisplayPowerController$DisplayControllerHandler;

    iget-object v2, p0, Lcom/android/server/display/DisplayPowerController;->mClock:Lcom/android/server/display/DisplayPowerController$Clock;

    invoke-interface {v2}, Lcom/android/server/display/DisplayPowerController$Clock;->uptimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->sendMessageAtTime(Landroid/os/Message;J)Z

    .line 1949
    return-void
.end method

.method public setBrightnessToFollow(FFFZ)V
    .registers 7
    .param p1, "leadDisplayBrightness"    # F
    .param p2, "nits"    # F
    .param p3, "ambientLux"    # F
    .param p4, "slowChange"    # Z

    .line 2532
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mBrightnessRangeController:Lcom/android/server/display/BrightnessRangeController;

    invoke-virtual {v0, p3}, Lcom/android/server/display/BrightnessRangeController;->onAmbientLuxChange(F)V

    .line 2533
    const/high16 v0, -0x40800000    # -1.0f

    cmpl-float v0, p2, v0

    if-nez v0, :cond_11

    .line 2534
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayBrightnessController:Lcom/android/server/display/brightness/DisplayBrightnessController;

    invoke-virtual {v0, p1, p4}, Lcom/android/server/display/brightness/DisplayBrightnessController;->setBrightnessToFollow(FZ)V

    goto :goto_28

    .line 2536
    :cond_11
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayBrightnessController:Lcom/android/server/display/brightness/DisplayBrightnessController;

    invoke-virtual {v0, p2}, Lcom/android/server/display/brightness/DisplayBrightnessController;->getBrightnessFromNits(F)F

    move-result v0

    .line 2537
    .local v0, "brightness":F
    invoke-static {v0}, Lcom/android/server/display/brightness/BrightnessUtils;->isValidBrightnessValue(F)Z

    move-result v1

    if-eqz v1, :cond_23

    .line 2538
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayBrightnessController:Lcom/android/server/display/brightness/DisplayBrightnessController;

    invoke-virtual {v1, v0, p4}, Lcom/android/server/display/brightness/DisplayBrightnessController;->setBrightnessToFollow(FZ)V

    goto :goto_28

    .line 2541
    :cond_23
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayBrightnessController:Lcom/android/server/display/brightness/DisplayBrightnessController;

    invoke-virtual {v1, p1, p4}, Lcom/android/server/display/brightness/DisplayBrightnessController;->setBrightnessToFollow(FZ)V

    .line 2545
    .end local v0    # "brightness":F
    :goto_28
    invoke-direct {p0}, Lcom/android/server/display/DisplayPowerController;->sendUpdatePowerState()V

    .line 2546
    return-void
.end method

.method public setDisplayOffloadSession(Landroid/hardware/display/DisplayManagerInternal$DisplayOffloadSession;)V
    .registers 3
    .param p1, "session"    # Landroid/hardware/display/DisplayManagerInternal$DisplayOffloadSession;

    .line 816
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayOffloadSession:Landroid/hardware/display/DisplayManagerInternal$DisplayOffloadSession;

    if-ne p1, v0, :cond_5

    .line 817
    return-void

    .line 819
    :cond_5
    invoke-direct {p0}, Lcom/android/server/display/DisplayPowerController;->unblockScreenOnByDisplayOffload()V

    .line 820
    iput-object p1, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayOffloadSession:Landroid/hardware/display/DisplayManagerInternal$DisplayOffloadSession;

    .line 821
    return-void
.end method

.method public setDisplayWhiteBalanceLoggingEnabled(Z)V
    .registers 4
    .param p1, "enabled"    # Z

    .line 3166
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mHandler:Lcom/android/server/display/DisplayPowerController$DisplayControllerHandler;

    invoke-virtual {v0}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v0

    .line 3167
    .local v0, "msg":Landroid/os/Message;
    const/16 v1, 0x10

    iput v1, v0, Landroid/os/Message;->what:I

    .line 3168
    iput p1, v0, Landroid/os/Message;->arg1:I

    .line 3169
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 3170
    return-void
.end method

.method public setTemporaryAutoBrightnessAdjustment(F)V
    .registers 6
    .param p1, "adjustment"    # F

    .line 1939
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mHandler:Lcom/android/server/display/DisplayPowerController$DisplayControllerHandler;

    .line 1940
    invoke-static {p1}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v1

    .line 1939
    const/4 v2, 0x6

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v1, v3}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v0

    .line 1941
    .local v0, "msg":Landroid/os/Message;
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 1942
    return-void
.end method

.method public setTemporaryBrightness(F)V
    .registers 6
    .param p1, "brightness"    # F

    .line 1932
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mHandler:Lcom/android/server/display/DisplayPowerController$DisplayControllerHandler;

    .line 1933
    invoke-static {p1}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v1

    .line 1932
    const/4 v2, 0x5

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v1, v3}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v0

    .line 1934
    .local v0, "msg":Landroid/os/Message;
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 1935
    return-void
.end method

.method public stop()V
    .registers 6

    .line 919
    iget-object v0, p0, Lcom/android/server/display/DisplayPowerController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 920
    :try_start_3
    invoke-direct {p0}, Lcom/android/server/display/DisplayPowerController;->clearDisplayBrightnessFollowersLocked()V

    .line 922
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/android/server/display/DisplayPowerController;->mStopped:Z

    .line 923
    iget-object v1, p0, Lcom/android/server/display/DisplayPowerController;->mHandler:Lcom/android/server/display/DisplayPowerController$DisplayControllerHandler;

    const/4 v2, 0x7

    invoke-virtual {v1, v2}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    .line 924
    .local v1, "msg":Landroid/os/Message;
    iget-object v2, p0, Lcom/android/server/display/DisplayPowerController;->mHandler:Lcom/android/server/display/DisplayPowerController$DisplayControllerHandler;

    iget-object v3, p0, Lcom/android/server/display/DisplayPowerController;->mClock:Lcom/android/server/display/DisplayPowerController$Clock;

    invoke-interface {v3}, Lcom/android/server/display/DisplayPowerController$Clock;->uptimeMillis()J

    move-result-wide v3

    invoke-virtual {v2, v1, v3, v4}, Landroid/os/Handler;->sendMessageAtTime(Landroid/os/Message;J)Z

    .line 926
    iget-object v2, p0, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessController:Lcom/android/server/display/AutomaticBrightnessController;

    if-eqz v2, :cond_27

    .line 927
    iget-object v2, p0, Lcom/android/server/display/DisplayPowerController;->mAutomaticBrightnessController:Lcom/android/server/display/AutomaticBrightnessController;

    invoke-virtual {v2}, Lcom/android/server/display/AutomaticBrightnessController;->stop()V

    goto :goto_27

    .line 933
    .end local v1    # "msg":Landroid/os/Message;
    :catchall_25
    move-exception v1

    goto :goto_39

    .line 930
    .restart local v1    # "msg":Landroid/os/Message;
    :cond_27
    :goto_27
    iget-object v2, p0, Lcom/android/server/display/DisplayPowerController;->mDisplayBrightnessController:Lcom/android/server/display/brightness/DisplayBrightnessController;

    invoke-virtual {v2}, Lcom/android/server/display/brightness/DisplayBrightnessController;->stop()V

    .line 932
    iget-object v2, p0, Lcom/android/server/display/DisplayPowerController;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/display/DisplayPowerController;->mSettingsObserver:Lcom/android/server/display/DisplayPowerController$SettingsObserver;

    invoke-virtual {v2, v3}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 933
    .end local v1    # "msg":Landroid/os/Message;
    monitor-exit v0

    .line 934
    return-void

    .line 933
    :goto_39
    monitor-exit v0
    :try_end_3a
    .catchall {:try_start_3 .. :try_end_3a} :catchall_25

    throw v1
.end method

.method public updateBrightness()V
    .registers 1

    .line 1910
    invoke-direct {p0}, Lcom/android/server/display/DisplayPowerController;->sendUpdatePowerState()V

    .line 1911
    return-void
.end method

.method public updateWhiteBalance()V
    .registers 1

    .line 3161
    invoke-direct {p0}, Lcom/android/server/display/DisplayPowerController;->sendUpdatePowerState()V

    .line 3162
    return-void
.end method
