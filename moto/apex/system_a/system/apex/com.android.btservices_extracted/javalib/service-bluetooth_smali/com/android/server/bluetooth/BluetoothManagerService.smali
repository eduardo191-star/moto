.class Lcom/android/server/bluetooth/BluetoothManagerService;
.super Ljava/lang/Object;
.source "BluetoothManagerService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;,
        Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothServiceConnection;,
        Lcom/android/server/bluetooth/BluetoothManagerService$ClientDeathRecipient;,
        Lcom/android/server/bluetooth/BluetoothManagerService$ActiveLog;
    }
.end annotation


# static fields
.field private static final ACTIVE_LOG_MAX_SIZE:I = 0x14

.field private static final ADD_PROXY_DELAY_MS:I

.field static final BLUETOOTH_OFF:I = 0x0
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field static final BLUETOOTH_ON_AIRPLANE:I = 0x2
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field static final BLUETOOTH_ON_BLUETOOTH:I = 0x1
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field private static final COMMAND_BT_OFF:Ljava/lang/String; = "4w2T8M65K5?2af+a OFF"

.field private static final COMMAND_BT_ON:Ljava/lang/String; = "4w2T8M65K5?2af+a ON"

.field private static final COMMAND_READ_PIN:Ljava/lang/String; = "0x12 0x00 0x00"

.field private static final CRASH_LOG_MAX_SIZE:I = 0x64

.field private static final DBG:Z = true

.field private static final DEFAULT_APM_ENHANCEMENT_STATE:I = 0x1

.field private static final DRIVER_NODE:Ljava/lang/String; = "/proc/driver/bt_dbg"

.field private static final ENABLE_DISABLE_DELAY_MS:I

.field private static final ERROR_RESTART_TIME_MS:I

.field private static final MAX_ERROR_RESTART_RETRIES:I = 0x6

.field private static final MAX_SAVE_RETRIES:I = 0x3

.field private static final MAX_USER_SWITCHED_RETRY:I

.field private static final MAX_WAIT_FOR_ENABLE_DISABLE_RETRIES:I = 0xa

.field static final MESSAGE_BLUETOOTH_SERVICE_CONNECTED:I = 0x28
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field static final MESSAGE_BLUETOOTH_SERVICE_DISCONNECTED:I = 0x29
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field static final MESSAGE_BLUETOOTH_STATE_CHANGE:I = 0x3c
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field static final MESSAGE_DISABLE:I = 0x2
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field static final MESSAGE_ENABLE:I = 0x1
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field static final MESSAGE_GET_NAME_AND_ADDRESS:I = 0xc8
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field static final MESSAGE_HANDLE_DISABLE_DELAYED:I = 0x4
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field static final MESSAGE_HANDLE_ENABLE_DELAYED:I = 0x3
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field static final MESSAGE_RESTART_BLUETOOTH_SERVICE:I = 0x2a
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field static final MESSAGE_RESTORE_USER_SETTING:I = 0x1f4
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field static final MESSAGE_SAVE_NAME_AND_ADDRESS:I = 0xc9
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field static final MESSAGE_TIMEOUT_BIND:I = 0x64
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field static final MESSAGE_TIMEOUT_UNBIND:I = 0x65
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field static final MESSAGE_USER_SWITCHED:I = 0x12c
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field static final MESSAGE_USER_UNLOCKED:I = 0x12d
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field private static final ON_AIRPLANE_MODE_CHANGED_TOKEN:Ljava/lang/Object;

.field private static final ON_SATELLITE_MODE_CHANGED_TOKEN:Ljava/lang/Object;

.field private static final ON_SWITCH_USER_TOKEN:Ljava/lang/Object;

.field private static final RESTORE_SETTING_TO_OFF:I = 0x0

.field private static final RESTORE_SETTING_TO_ON:I = 0x1

.field private static final SERVICE_RESTART_TIME_MS:I

.field private static final SYNC_CALLS_TIMEOUT:Ljava/time/Duration;

.field private static final TAG:Ljava/lang/String; = "BluetoothManagerService"

.field private static final TIMEOUT_BIND_MS:I

.field static final TIMEOUT_SAVE_MS:I = 0x1f4
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field private static final USER_SWITCHED_TIME_MS:I

.field private static final VDBG:Z


# instance fields
.field private final mActiveLogs:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lcom/android/server/bluetooth/BluetoothManagerService$ActiveLog;",
            ">;"
        }
    .end annotation
.end field

.field private mAdapter:Lcom/android/server/bluetooth/AdapterBinder;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mAdapterLock"
        }
    .end annotation
.end field

.field private final mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

.field private mAddress:Ljava/lang/String;

.field private final mBinder:Lcom/android/server/bluetooth/BluetoothServiceBinder;

.field private mBleApps:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/os/IBinder;",
            "Lcom/android/server/bluetooth/BluetoothManagerService$ClientDeathRecipient;",
            ">;"
        }
    .end annotation
.end field

.field private final mBluetoothAirplaneModeListener:Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;

.field private final mBluetoothCallback:Landroid/bluetooth/IBluetoothCallback;

.field private mBluetoothNotificationManager:Lcom/android/server/bluetooth/BluetoothNotificationManager;

.field private mBluetoothSatelliteModeListener:Lcom/android/server/bluetooth/BluetoothSatelliteModeListener;

.field private final mCallbacks:Landroid/os/RemoteCallbackList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/RemoteCallbackList<",
            "Landroid/bluetooth/IBluetoothManagerCallback;",
            ">;"
        }
    .end annotation
.end field

.field private mConnection:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothServiceConnection;

.field private final mContentResolver:Landroid/content/ContentResolver;

.field private final mContext:Landroid/content/Context;

.field private final mCrashTimestamps:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private mCrashes:I

.field private mCurrentUserContext:Landroid/content/Context;

.field private final mDeviceConfigAllowAutoOn:Z

.field private mEnable:Z

.field private mEnableExternal:Z

.field private mErrorRecoveryRetryCounter:I

.field private final mFeatureFlags:Lcom/android/bluetooth/flags/FeatureFlags;

.field private final mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

.field private final mIsHearingAidProfileSupported:Z

.field private mIsUserSwitch:Z

.field private mLastEnabledTime:J

.field private final mLooper:Landroid/os/Looper;

.field private mName:Ljava/lang/String;

.field private mQuietEnable:Z

.field private mQuietEnableExternal:Z

.field private final mReceiver:Landroid/content/BroadcastReceiver;

.field private mShutdownInProgress:Z

.field private final mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

.field private mSupportedProfileList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final mUseNewAirplaneMode:Z

.field private final mUseNewSatelliteMode:Z

.field private final mUserManager:Landroid/os/UserManager;


# direct methods
.method public static synthetic $r8$lambda$BFe-WJ9P4t5idXSeenuV0yMhYHE(Lcom/android/server/bluetooth/BluetoothManagerService;Landroid/os/UserHandle;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->lambda$handleOnBootPhase$7(Landroid/os/UserHandle;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Bld-ZJIH7MQ2JKwMR0s2vszjZ_o(Lcom/android/server/bluetooth/BluetoothManagerService;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->lambda$isAutoOnSupported$8()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$ENqEAnIJJ7-6EQg8yR4w9Z9ExMM(Lcom/android/server/bluetooth/BluetoothManagerService;Landroid/os/UserHandle;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->lambda$onSwitchUser$5(Landroid/os/UserHandle;)V

    return-void
.end method

.method public static synthetic $r8$lambda$NNpQpBBPc5a58agZV-pP2llUJKM(Lcom/android/server/bluetooth/BluetoothManagerService;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->lambda$setAutoOnEnabled$10(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$aCvn61a2imzQlCLVoxOtZL59tTI(Lcom/android/server/bluetooth/BluetoothManagerService;Ljava/lang/Object;Ljava/lang/Runnable;Ljava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/bluetooth/BluetoothManagerService;->lambda$delayModeChangedIfNeeded$0(Ljava/lang/Object;Ljava/lang/Runnable;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$gd6_T79INb5YmljhwnmYSJN-dBs(Lcom/android/server/bluetooth/BluetoothManagerService;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->lambda$onAirplaneModeChanged$1(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$iQThw9icKssF6e4Oe2t3xJRPVcU(Lcom/android/server/bluetooth/BluetoothManagerService;)Lkotlin/Unit;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->enableFromAutoOn()Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$lbvLqiTBdMwk3JGz7Vku7_i5S6A(Lcom/android/server/bluetooth/BluetoothManagerService;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->lambda$onSatelliteModeChanged$3(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$mEg2cXMVKTedhGh5rTzO8_lylpM(Lcom/android/server/bluetooth/BluetoothManagerService;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->lambda$onAirplaneModeChanged$2(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$s045JfTAjWmg7oCkEv9RqUcW-nE(Lcom/android/server/bluetooth/BluetoothManagerService;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->lambda$onSatelliteModeChanged$4(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$sQv2ro6jis_0iUgHEq_TwZDZCtE(Lcom/android/server/bluetooth/BluetoothManagerService;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->lambda$isAutoOnEnabled$9()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$zRba4QEEZ9xRmp-GYtWXbYT9B0k(Lcom/android/server/bluetooth/BluetoothManagerService;Landroid/os/UserHandle;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->lambda$onSwitchUser$6(Landroid/os/UserHandle;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmAdapter(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/AdapterBinder;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmAdapterLock(Lcom/android/server/bluetooth/BluetoothManagerService;)Ljava/util/concurrent/locks/ReentrantReadWriteLock;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmBleApps(Lcom/android/server/bluetooth/BluetoothManagerService;)Ljava/util/Map;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBleApps:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmBluetoothCallback(Lcom/android/server/bluetooth/BluetoothManagerService;)Landroid/bluetooth/IBluetoothCallback;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBluetoothCallback:Landroid/bluetooth/IBluetoothCallback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmBluetoothNotificationManager(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothNotificationManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBluetoothNotificationManager:Lcom/android/server/bluetooth/BluetoothNotificationManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmConnection(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothServiceConnection;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mConnection:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothServiceConnection;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmContext(Lcom/android/server/bluetooth/BluetoothManagerService;)Landroid/content/Context;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmEnable(Lcom/android/server/bluetooth/BluetoothManagerService;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnable:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmErrorRecoveryRetryCounter(Lcom/android/server/bluetooth/BluetoothManagerService;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mErrorRecoveryRetryCounter:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmFeatureFlags(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/bluetooth/flags/FeatureFlags;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mFeatureFlags:Lcom/android/bluetooth/flags/FeatureFlags;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHandler(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsUserSwitch(Lcom/android/server/bluetooth/BluetoothManagerService;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mIsUserSwitch:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmQuietEnable(Lcom/android/server/bluetooth/BluetoothManagerService;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mQuietEnable:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmShutdownInProgress(Lcom/android/server/bluetooth/BluetoothManagerService;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mShutdownInProgress:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmState(Lcom/android/server/bluetooth/BluetoothManagerService;)Lcom/android/server/bluetooth/BluetoothAdapterState;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSupportedProfileList(Lcom/android/server/bluetooth/BluetoothManagerService;)Ljava/util/List;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mSupportedProfileList:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUseNewAirplaneMode(Lcom/android/server/bluetooth/BluetoothManagerService;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mUseNewAirplaneMode:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmAdapter(Lcom/android/server/bluetooth/BluetoothManagerService;Lcom/android/server/bluetooth/AdapterBinder;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmCurrentUserContext(Lcom/android/server/bluetooth/BluetoothManagerService;Landroid/content/Context;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCurrentUserContext:Landroid/content/Context;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmEnable(Lcom/android/server/bluetooth/BluetoothManagerService;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnable:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmEnableExternal(Lcom/android/server/bluetooth/BluetoothManagerService;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnableExternal:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmErrorRecoveryRetryCounter(Lcom/android/server/bluetooth/BluetoothManagerService;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mErrorRecoveryRetryCounter:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIsUserSwitch(Lcom/android/server/bluetooth/BluetoothManagerService;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mIsUserSwitch:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmQuietEnable(Lcom/android/server/bluetooth/BluetoothManagerService;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mQuietEnable:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmQuietEnableExternal(Lcom/android/server/bluetooth/BluetoothManagerService;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mQuietEnableExternal:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmShutdownInProgress(Lcom/android/server/bluetooth/BluetoothManagerService;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mShutdownInProgress:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmSupportedProfileList(Lcom/android/server/bluetooth/BluetoothManagerService;Ljava/util/List;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mSupportedProfileList:Ljava/util/List;

    return-void
.end method

.method static bridge synthetic -$$Nest$maddActiveLog(Lcom/android/server/bluetooth/BluetoothManagerService;ILjava/lang/String;Z)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/bluetooth/BluetoothManagerService;->addActiveLog(ILjava/lang/String;Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$maddCrashLog(Lcom/android/server/bluetooth/BluetoothManagerService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->addCrashLog()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mautoOnHiddenListener(Lcom/android/server/bluetooth/BluetoothManagerService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->autoOnHiddenListener()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mautoOnSetupTimer(Lcom/android/server/bluetooth/BluetoothManagerService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->autoOnSetupTimer()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mbluetoothStateChangeHandler(Lcom/android/server/bluetooth/BluetoothManagerService;II)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/bluetooth/BluetoothManagerService;->bluetoothStateChangeHandler(II)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mclearBleApps(Lcom/android/server/bluetooth/BluetoothManagerService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->clearBleApps()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdisableBleScanMode(Lcom/android/server/bluetooth/BluetoothManagerService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->disableBleScanMode()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetServiceRestartMs(Lcom/android/server/bluetooth/BluetoothManagerService;)I
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->getServiceRestartMs()I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mhandleDisable(Lcom/android/server/bluetooth/BluetoothManagerService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->handleDisable()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleEnable(Lcom/android/server/bluetooth/BluetoothManagerService;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->handleEnable(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$misBinding(Lcom/android/server/bluetooth/BluetoothManagerService;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isBinding()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$misNameAndAddressSet(Lcom/android/server/bluetooth/BluetoothManagerService;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isNameAndAddressSet()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mpersistBluetoothSetting(Lcom/android/server/bluetooth/BluetoothManagerService;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->persistBluetoothSetting(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mpropagateForegroundUserId(Lcom/android/server/bluetooth/BluetoothManagerService;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->propagateForegroundUserId(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrecoverBluetoothServiceFromError(Lcom/android/server/bluetooth/BluetoothManagerService;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->recoverBluetoothServiceFromError(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msendBluetoothServiceDownCallback(Lcom/android/server/bluetooth/BluetoothManagerService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendBluetoothServiceDownCallback()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msendBluetoothServiceUpCallback(Lcom/android/server/bluetooth/BluetoothManagerService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendBluetoothServiceUpCallback()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msendDisableMsg(Lcom/android/server/bluetooth/BluetoothManagerService;ILjava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendDisableMsg(ILjava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msendEnableMsg(Lcom/android/server/bluetooth/BluetoothManagerService;ZILjava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendEnableMsg(ZILjava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstoreNameAndAddress(Lcom/android/server/bluetooth/BluetoothManagerService;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/bluetooth/BluetoothManagerService;->storeNameAndAddress(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateBleAppCount(Lcom/android/server/bluetooth/BluetoothManagerService;Landroid/os/IBinder;ZLjava/lang/String;)I
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/bluetooth/BluetoothManagerService;->updateBleAppCount(Landroid/os/IBinder;ZLjava/lang/String;)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mwaitForState(Lcom/android/server/bluetooth/BluetoothManagerService;[I)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->waitForState([I)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$sfgetENABLE_DISABLE_DELAY_MS()I
    .registers 1

    .line 0
    sget v0, Lcom/android/server/bluetooth/BluetoothManagerService;->ENABLE_DISABLE_DELAY_MS:I

    return v0
.end method

.method static bridge synthetic -$$Nest$sfgetMAX_USER_SWITCHED_RETRY()I
    .registers 1

    .line 0
    sget v0, Lcom/android/server/bluetooth/BluetoothManagerService;->MAX_USER_SWITCHED_RETRY:I

    return v0
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetTIMEOUT_BIND_MS()I
    .registers 1

    .line 0
    sget v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TIMEOUT_BIND_MS:I

    return v0
.end method

.method static bridge synthetic -$$Nest$sfgetUSER_SWITCHED_TIME_MS()I
    .registers 1

    .line 0
    sget v0, Lcom/android/server/bluetooth/BluetoothManagerService;->USER_SWITCHED_TIME_MS:I

    return v0
.end method

.method static bridge synthetic -$$Nest$sfgetVDBG()Z
    .registers 1

    .line 0
    sget-boolean v0, Lcom/android/server/bluetooth/BluetoothManagerService;->VDBG:Z

    return v0
.end method

.method static bridge synthetic -$$Nest$smgetEnableDisableReasonString(I)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->getEnableDisableReasonString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 4

    .line 123
    const-string v0, "ro.build.type"

    const-string v1, ""

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "user"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    sput-boolean v0, Lcom/android/server/bluetooth/BluetoothManagerService;->VDBG:Z

    .line 130
    const-string v0, "ro.hw_timeout_multiplier"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v2

    mul-int/lit16 v2, v2, 0xbb8

    sput v2, Lcom/android/server/bluetooth/BluetoothManagerService;->TIMEOUT_BIND_MS:I

    .line 134
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v2

    mul-int/lit8 v2, v2, 0x3

    int-to-long v2, v2

    invoke-static {v2, v3}, Ljava/time/Duration;->ofSeconds(J)Ljava/time/Duration;

    move-result-object v2

    sput-object v2, Lcom/android/server/bluetooth/BluetoothManagerService;->SYNC_CALLS_TIMEOUT:Ljava/time/Duration;

    .line 145
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v2

    mul-int/lit16 v2, v2, 0x190

    sput v2, Lcom/android/server/bluetooth/BluetoothManagerService;->SERVICE_RESTART_TIME_MS:I

    .line 148
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v2

    mul-int/lit16 v2, v2, 0xbb8

    sput v2, Lcom/android/server/bluetooth/BluetoothManagerService;->ERROR_RESTART_TIME_MS:I

    .line 151
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v2

    mul-int/lit16 v2, v2, 0xc8

    sput v2, Lcom/android/server/bluetooth/BluetoothManagerService;->USER_SWITCHED_TIME_MS:I

    .line 154
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v2

    mul-int/lit8 v2, v2, 0xa

    sput v2, Lcom/android/server/bluetooth/BluetoothManagerService;->MAX_USER_SWITCHED_RETRY:I

    .line 157
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v2

    mul-int/lit8 v2, v2, 0x64

    sput v2, Lcom/android/server/bluetooth/BluetoothManagerService;->ADD_PROXY_DELAY_MS:I

    .line 160
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    mul-int/lit16 v0, v0, 0x12c

    sput v0, Lcom/android/server/bluetooth/BluetoothManagerService;->ENABLE_DISABLE_DELAY_MS:I

    .line 532
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->ON_AIRPLANE_MODE_CHANGED_TOKEN:Ljava/lang/Object;

    .line 533
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->ON_SATELLITE_MODE_CHANGED_TOKEN:Ljava/lang/Object;

    .line 534
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->ON_SWITCH_USER_TOKEN:Ljava/lang/Object;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Landroid/os/Looper;Lcom/android/bluetooth/flags/FeatureFlags;)V
    .registers 15
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/os/Looper;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Lcom/android/bluetooth/flags/FeatureFlags;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 752
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 208
    iput-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAddress:Ljava/lang/String;

    .line 209
    iput-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mName:Ljava/lang/String;

    .line 211
    new-instance v1, Landroid/os/RemoteCallbackList;

    invoke-direct {v1}, Landroid/os/RemoteCallbackList;-><init>()V

    iput-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCallbacks:Landroid/os/RemoteCallbackList;

    .line 215
    new-instance v1, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-direct {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;-><init>()V

    iput-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 219
    iput-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    .line 222
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mSupportedProfileList:Ljava/util/List;

    const/4 v1, 0x0

    .line 237
    iput-boolean v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mQuietEnable:Z

    .line 238
    iput-boolean v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnable:Z

    .line 239
    iput-boolean v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mShutdownInProgress:Z

    .line 241
    iput-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCurrentUserContext:Landroid/content/Context;

    .line 369
    new-instance v2, Ljava/util/LinkedList;

    invoke-direct {v2}, Ljava/util/LinkedList;-><init>()V

    iput-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mActiveLogs:Ljava/util/LinkedList;

    .line 370
    new-instance v2, Ljava/util/LinkedList;

    invoke-direct {v2}, Ljava/util/LinkedList;-><init>()V

    iput-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCrashTimestamps:Ljava/util/LinkedList;

    .line 371
    iput v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCrashes:I

    .line 376
    iput-boolean v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mQuietEnableExternal:Z

    .line 377
    iput-boolean v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnableExternal:Z

    .line 380
    new-instance v2, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v2}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBleApps:Ljava/util/Map;

    .line 383
    new-instance v2, Lcom/android/server/bluetooth/BluetoothAdapterState;

    invoke-direct {v2}, Lcom/android/server/bluetooth/BluetoothAdapterState;-><init>()V

    iput-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    .line 386
    iput v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mErrorRecoveryRetryCounter:I

    .line 388
    iput-boolean v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mIsUserSwitch:Z

    .line 392
    new-instance v2, Lcom/android/server/bluetooth/BluetoothManagerService$1;

    invoke-direct {v2, p0}, Lcom/android/server/bluetooth/BluetoothManagerService$1;-><init>(Lcom/android/server/bluetooth/BluetoothManagerService;)V

    iput-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBluetoothCallback:Landroid/bluetooth/IBluetoothCallback;

    .line 681
    new-instance v2, Lcom/android/server/bluetooth/BluetoothManagerService$2;

    invoke-direct {v2, p0}, Lcom/android/server/bluetooth/BluetoothManagerService$2;-><init>(Lcom/android/server/bluetooth/BluetoothManagerService;)V

    iput-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mReceiver:Landroid/content/BroadcastReceiver;

    .line 1658
    new-instance v3, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothServiceConnection;

    invoke-direct {v3, p0}, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothServiceConnection;-><init>(Lcom/android/server/bluetooth/BluetoothManagerService;)V

    iput-object v3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mConnection:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothServiceConnection;

    .line 753
    const-string v3, "Context cannot be null"

    invoke-static {p1, v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-object v3, p1

    check-cast v3, Landroid/content/Context;

    iput-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    .line 754
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const-string v4, "Resolver cannot be null"

    invoke-static {v3, v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-object v4, v3

    check-cast v4, Landroid/content/ContentResolver;

    iput-object v3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContentResolver:Landroid/content/ContentResolver;

    .line 755
    const-string v3, "Looper cannot be null"

    invoke-static {p2, v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-object v3, p2

    check-cast v3, Landroid/os/Looper;

    iput-object p2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mLooper:Landroid/os/Looper;

    .line 756
    const-string v3, "Feature Flags cannot be null"

    invoke-static {p3, v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast p3, Lcom/android/bluetooth/flags/FeatureFlags;

    iput-object p3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mFeatureFlags:Lcom/android/bluetooth/flags/FeatureFlags;

    .line 758
    const-class v3, Landroid/os/UserManager;

    .line 760
    invoke-virtual {p1, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/UserManager;

    const-string v4, "UserManager system service cannot be null"

    .line 759
    invoke-static {v3, v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-object v4, v3

    check-cast v4, Landroid/os/UserManager;

    iput-object v3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mUserManager:Landroid/os/UserManager;

    .line 763
    new-instance v4, Lcom/android/server/bluetooth/BluetoothServiceBinder;

    invoke-direct {v4, p0, p2, p1, v3}, Lcom/android/server/bluetooth/BluetoothServiceBinder;-><init>(Lcom/android/server/bluetooth/BluetoothManagerService;Landroid/os/Looper;Landroid/content/Context;Landroid/os/UserManager;)V

    iput-object v4, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBinder:Lcom/android/server/bluetooth/BluetoothServiceBinder;

    .line 764
    new-instance v3, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    invoke-direct {v3, p0, p2}, Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;-><init>(Lcom/android/server/bluetooth/BluetoothManagerService;Landroid/os/Looper;)V

    iput-object v3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    .line 767
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->registerForBleScanModeChange()V

    .line 769
    invoke-interface {p3}, Lcom/android/bluetooth/flags/FeatureFlags;->airplaneRessourcesInApp()Z

    invoke-interface {p3}, Lcom/android/bluetooth/flags/FeatureFlags;->useNewAirplaneMode()Z

    .line 770
    new-instance v3, Lcom/android/server/bluetooth/BluetoothNotificationManager;

    invoke-direct {v3, p1}, Lcom/android/server/bluetooth/BluetoothNotificationManager;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBluetoothNotificationManager:Lcom/android/server/bluetooth/BluetoothNotificationManager;

    .line 774
    invoke-static {p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->isBleSupported(Landroid/content/Context;)Z

    move-result v3

    const/4 v10, 0x1

    if-nez v3, :cond_c8

    .line 775
    iput-boolean v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mIsHearingAidProfileSupported:Z

    goto :goto_f1

    .line 782
    :cond_c8
    invoke-static {p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->isAutomotive(Landroid/content/Context;)Z

    move-result v3

    if-nez v3, :cond_dc

    invoke-static {p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->isWatch(Landroid/content/Context;)Z

    move-result v3

    if-nez v3, :cond_dc

    invoke-static {p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->isTv(Landroid/content/Context;)Z

    move-result v3

    if-nez v3, :cond_dc

    move v3, v10

    goto :goto_dd

    :cond_dc
    move v3, v1

    .line 784
    :goto_dd
    invoke-static {}, Lcom/android/bluetooth/x/android/sysprop/BluetoothProperties;->isProfileAshaCentralEnabled()Ljava/util/Optional;

    move-result-object v4

    .line 785
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    iput-boolean v3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mIsHearingAidProfileSupported:Z

    .line 788
    :goto_f1
    new-instance v3, Landroid/content/IntentFilter;

    invoke-direct {v3}, Landroid/content/IntentFilter;-><init>()V

    .line 789
    const-string v4, "android.bluetooth.adapter.action.LOCAL_NAME_CHANGED"

    invoke-virtual {v3, v4}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 790
    const-string v4, "android.bluetooth.adapter.action.BLUETOOTH_ADDRESS_CHANGED"

    invoke-virtual {v3, v4}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 791
    const-string v4, "android.os.action.SETTING_RESTORED"

    invoke-virtual {v3, v4}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 792
    const-string v4, "android.intent.action.ACTION_SHUTDOWN"

    invoke-virtual {v3, v4}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const/16 v4, 0x3e8

    .line 793
    invoke-virtual {v3, v4}, Landroid/content/IntentFilter;->setPriority(I)V

    .line 794
    invoke-virtual {p1, v2, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 796
    new-instance v2, Landroid/content/IntentFilter;

    invoke-direct {v2}, Landroid/content/IntentFilter;-><init>()V

    .line 797
    const-string v3, "android.os.action.USER_RESTRICTIONS_CHANGED"

    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 798
    const-string v3, "android.intent.action.USER_SWITCHED"

    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 799
    invoke-virtual {v2, v4}, Landroid/content/IntentFilter;->setPriority(I)V

    .line 800
    new-instance v3, Lcom/android/server/bluetooth/BluetoothManagerService$3;

    invoke-direct {v3, p0}, Lcom/android/server/bluetooth/BluetoothManagerService$3;-><init>(Lcom/android/server/bluetooth/BluetoothManagerService;)V

    invoke-virtual {p1, v3, v2, v0, v0}, Landroid/content/Context;->registerReceiverForAllUsers(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 825
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->loadStoredNameAndAddress()V

    .line 826
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isBluetoothPersistedStateOn()Z

    move-result v0

    if-eqz v0, :cond_13e

    .line 827
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v2, "Startup: Bluetooth persisted state is ON."

    invoke-static {v0, v2}, Lcom/android/server/bluetooth/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 828
    iput-boolean v10, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnableExternal:Z

    .line 832
    :cond_13e
    invoke-interface {p3}, Lcom/android/bluetooth/flags/FeatureFlags;->useNewAirplaneMode()Z

    iput-boolean v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mUseNewAirplaneMode:Z

    .line 836
    new-instance v0, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;

    iget-object v8, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBluetoothNotificationManager:Lcom/android/server/bluetooth/BluetoothNotificationManager;

    move-object v4, v0

    move-object v5, p0

    move-object v6, p2

    move-object v7, p1

    move-object v9, p3

    invoke-direct/range {v4 .. v9}, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;-><init>(Lcom/android/server/bluetooth/BluetoothManagerService;Landroid/os/Looper;Landroid/content/Context;Lcom/android/server/bluetooth/BluetoothNotificationManager;Lcom/android/bluetooth/flags/FeatureFlags;)V

    iput-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBluetoothAirplaneModeListener:Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;

    .line 842
    invoke-interface {p3}, Lcom/android/bluetooth/flags/FeatureFlags;->useNewSatelliteMode()Z

    iput-boolean v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mUseNewSatelliteMode:Z

    .line 846
    new-instance p3, Lcom/android/server/bluetooth/BluetoothSatelliteModeListener;

    invoke-direct {p3, p0, p2, p1}, Lcom/android/server/bluetooth/BluetoothSatelliteModeListener;-><init>(Lcom/android/server/bluetooth/BluetoothManagerService;Landroid/os/Looper;Landroid/content/Context;)V

    iput-object p3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBluetoothSatelliteModeListener:Lcom/android/server/bluetooth/BluetoothSatelliteModeListener;

    .line 851
    invoke-static {}, Lcom/android/bluetooth/flags/Flags;->autoOnFeature()Z

    .line 852
    const-string p1, "bluetooth.server.automatic_turn_on"

    .line 853
    invoke-static {p1, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    .line 854
    sget-object p2, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "AutoOnFeature status: flag="

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", property="

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 856
    iput-boolean p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mDeviceConfigAllowAutoOn:Z

    if-eqz p1, :cond_18d

    .line 858
    const-string p0, "bluetooth.value_auto_on_supported"

    invoke-static {p0}, Lcom/android/bluetooth/x/com/android/modules/expresslog/Counter;->logIncrement(Ljava/lang/String;)V

    :cond_18d
    return-void
.end method

.method private addActiveLog(ILjava/lang/String;Z)V
    .registers 16

    .line 2474
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mActiveLogs:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->peekLast()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/bluetooth/BluetoothManagerService$ActiveLog;

    .line 2475
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mActiveLogs:Ljava/util/LinkedList;

    monitor-enter v1

    .line 2476
    :try_start_b
    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mActiveLogs:Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->size()I

    move-result v2

    const/16 v3, 0x14

    if-le v2, v3, :cond_1d

    .line 2477
    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mActiveLogs:Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->remove()Ljava/lang/Object;

    goto :goto_1d

    :catchall_1b
    move-exception p0

    goto :goto_5d

    .line 2479
    :cond_1d
    :goto_1d
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mActiveLogs:Ljava/util/LinkedList;

    new-instance v8, Lcom/android/server/bluetooth/BluetoothManagerService$ActiveLog;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    move-object v2, v8

    move v3, p1

    move-object v4, p2

    move v5, p3

    invoke-direct/range {v2 .. v7}, Lcom/android/server/bluetooth/BluetoothManagerService$ActiveLog;-><init>(ILjava/lang/String;ZJ)V

    invoke-virtual {p0, v8}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    const/4 p0, 0x2

    const/4 v2, 0x1

    if-eqz p3, :cond_35

    move v6, v2

    goto :goto_36

    :cond_35
    move v6, p0

    :goto_36
    if-nez v0, :cond_3e

    const/4 p0, 0x0

    const-wide/16 v2, 0x0

    :goto_3b
    move v9, p0

    move-wide v10, v2

    goto :goto_4f

    .line 2493
    :cond_3e
    invoke-virtual {v0}, Lcom/android/server/bluetooth/BluetoothManagerService$ActiveLog;->getEnable()Z

    move-result p3

    if-eqz p3, :cond_45

    move p0, v2

    .line 2497
    :cond_45
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v0}, Lcom/android/server/bluetooth/BluetoothManagerService$ActiveLog;->getTimestamp()J

    move-result-wide v4

    sub-long/2addr v2, v4

    goto :goto_3b

    .line 2502
    :goto_4f
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v4

    const/4 v5, 0x0

    const/16 v3, 0x43

    move v7, p1

    move-object v8, p2

    .line 2500
    invoke-static/range {v3 .. v11}, Lcom/android/bluetooth/BluetoothStatsLog;->write_non_chained(IILjava/lang/String;IILjava/lang/String;IJ)V

    .line 2509
    monitor-exit v1

    return-void

    :goto_5d
    monitor-exit v1
    :try_end_5e
    .catchall {:try_start_b .. :try_end_5e} :catchall_1b

    throw p0
.end method

.method private addCrashLog()V
    .registers 5

    .line 2513
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCrashTimestamps:Ljava/util/LinkedList;

    monitor-enter v0

    .line 2514
    :try_start_3
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCrashTimestamps:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->size()I

    move-result v1

    const/16 v2, 0x64

    if-ne v1, v2, :cond_15

    .line 2515
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCrashTimestamps:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    goto :goto_15

    :catchall_13
    move-exception p0

    goto :goto_2a

    .line 2517
    :cond_15
    :goto_15
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCrashTimestamps:Ljava/util/LinkedList;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 2518
    iget v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCrashes:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCrashes:I

    .line 2519
    monitor-exit v0

    return-void

    :goto_2a
    monitor-exit v0
    :try_end_2b
    .catchall {:try_start_3 .. :try_end_2b} :catchall_13

    throw p0
.end method

.method private autoOnHiddenListener()V
    .registers 5

    .line 2945
    iget-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mDeviceConfigAllowAutoOn:Z

    if-nez v0, :cond_c

    .line 2946
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v0, "No support for AutoOn feature: Not listening on hidden api"

    invoke-static {p0, v0}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 2949
    :cond_c
    invoke-static {}, Lcom/android/bluetooth/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 2950
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v0, "AutoOn feature: prevent listening on hidden api. Use proper API in V+"

    invoke-static {p0, v0}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 2953
    :cond_1a
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mLooper:Landroid/os/Looper;

    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCurrentUserContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    new-instance v3, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda6;

    invoke-direct {v3, p0}, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda6;-><init>(Lcom/android/server/bluetooth/BluetoothManagerService;)V

    invoke-static {v0, v1, v2, v3}, Lcom/android/server/bluetooth/AutoOnFeature;->registerHiddenApiListener(Landroid/os/Looper;Landroid/content/Context;Lcom/android/server/bluetooth/BluetoothAdapterState;Lkotlin/jvm/functions/Function0;)V

    return-void
.end method

.method private autoOnSetupTimer()V
    .registers 5

    .line 2936
    iget-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mDeviceConfigAllowAutoOn:Z

    if-nez v0, :cond_c

    .line 2937
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v0, "No support for AutoOn feature: Not creating a timer"

    invoke-static {p0, v0}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 2940
    :cond_c
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mLooper:Landroid/os/Looper;

    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCurrentUserContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    new-instance v3, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda6;

    invoke-direct {v3, p0}, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda6;-><init>(Lcom/android/server/bluetooth/BluetoothManagerService;)V

    invoke-static {v0, v1, v2, v3}, Lcom/android/server/bluetooth/AutoOnFeature;->resetAutoOnTimerForUser(Landroid/os/Looper;Landroid/content/Context;Lcom/android/server/bluetooth/BluetoothAdapterState;Lkotlin/jvm/functions/Function0;)V

    return-void
.end method

.method private bluetoothStateChangeHandler(II)V
    .registers 6
    .annotation build Landroid/annotation/RequiresPermission;
        allOf = {
            "android.permission.BLUETOOTH_CONNECT",
            "android.permission.BLUETOOTH_PRIVILEGED"
        }
    .end annotation

    if-ne p1, p2, :cond_3

    return-void

    :cond_3
    const/16 v0, 0xc

    if-ne p1, v0, :cond_a

    .line 2407
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->autoOnSetupTimer()V

    :cond_a
    const/16 v1, 0xa

    if-ne p2, v0, :cond_4d

    .line 2412
    iget-boolean v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mDeviceConfigAllowAutoOn:Z

    if-eqz v2, :cond_17

    .line 2413
    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCurrentUserContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/android/server/bluetooth/AutoOnFeature;->notifyBluetoothOn(Landroid/content/Context;)V

    .line 2415
    :cond_17
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendBluetoothOnCallback()V

    .line 2418
    :try_start_1a
    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->lock()V

    .line 2419
    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    if-eqz v2, :cond_39

    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    filled-new-array {v0}, [I

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/android/server/bluetooth/BluetoothAdapterState;->oneOf([I)Z

    move-result v0

    if-eqz v0, :cond_39

    const/4 v0, 0x1

    .line 2420
    iput-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnable:Z
    :try_end_36
    .catchall {:try_start_1a .. :try_end_36} :catchall_37

    goto :goto_39

    :catchall_37
    move-exception p1

    goto :goto_43

    .line 2423
    :cond_39
    :goto_39
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    goto :goto_68

    :goto_43
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    .line 2424
    throw p1

    :cond_4d
    if-ne p2, v1, :cond_5d

    .line 2427
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v2, "bluetoothStateChangeHandler: Bluetooth is OFF send Service Down"

    invoke-static {v0, v2}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2428
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendBluetoothServiceDownCallback()V

    .line 2429
    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->unbindAndFinish()V

    goto :goto_68

    :cond_5d
    const/16 v0, 0xf

    if-ne p2, v0, :cond_68

    const/16 v0, 0xe

    if-ne p1, v0, :cond_68

    .line 2431
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->continueFromBleOnState()V

    .line 2434
    :cond_68
    :goto_68
    const-string v0, "android.bluetooth.adapter.action.BLE_STATE_CHANGED"

    invoke-direct {p0, v0, p1, p2}, Lcom/android/server/bluetooth/BluetoothManagerService;->broadcastIntentStateChange(Ljava/lang/String;II)V

    .line 2437
    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->isBleState(I)Z

    move-result v0

    if-eqz v0, :cond_74

    move p1, v1

    .line 2438
    :cond_74
    invoke-direct {p0, p2}, Lcom/android/server/bluetooth/BluetoothManagerService;->isBleState(I)Z

    move-result v0

    if-eqz v0, :cond_7b

    move p2, v1

    :cond_7b
    if-eq p1, p2, :cond_8a

    if-ne p2, v1, :cond_85

    .line 2442
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendBluetoothOffCallback()V

    .line 2443
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendBrEdrDownCallback()V

    .line 2445
    :cond_85
    const-string v0, "android.bluetooth.adapter.action.STATE_CHANGED"

    invoke-direct {p0, v0, p1, p2}, Lcom/android/server/bluetooth/BluetoothManagerService;->broadcastIntentStateChange(Ljava/lang/String;II)V

    :cond_8a
    return-void
.end method

.method private broadcastIntentStateChange(Ljava/lang/String;II)V
    .registers 7

    .line 2371
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "broadcastIntentStateChange:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " action="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0x2e

    .line 2374
    invoke-virtual {p1, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " prevState="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2375
    invoke-static {p2}, Landroid/bluetooth/BluetoothAdapter;->nameForState(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " newState="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2376
    invoke-static {p3}, Landroid/bluetooth/BluetoothAdapter;->nameForState(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2371
    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2378
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 2379
    const-string p1, "android.bluetooth.adapter.extra.PREVIOUS_STATE"

    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 2380
    const-string p1, "android.bluetooth.adapter.extra.STATE"

    invoke-virtual {v0, p1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const/high16 p1, 0x4000000

    .line 2381
    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 2382
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    sget-object p1, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    const/4 p2, 0x0

    .line 2383
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->getTempAllowlistBroadcastOptions()Landroid/os/Bundle;

    move-result-object p3

    .line 2382
    invoke-virtual {p0, v0, p1, p2, p3}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;Ljava/lang/String;Landroid/os/Bundle;)V

    return-void
.end method

.method private clearBleApps()V
    .registers 1

    .line 1234
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBleApps:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method private continueFromBleOnState()V
    .registers 4
    .annotation build Landroid/annotation/RequiresPermission;
        value = "android.permission.BLUETOOTH_PRIVILEGED"
    .end annotation

    .line 1248
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->lock()V

    .line 1250
    :try_start_9
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    if-nez v0, :cond_23

    .line 1251
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v1, "continueFromBleOnState: Adapter is null"

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_14} :catch_21
    .catchall {:try_start_9 .. :try_end_14} :catchall_1e

    .line 1277
    :goto_14
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    return-void

    :catchall_1e
    move-exception v0

    goto/16 :goto_97

    :catch_21
    move-exception v0

    goto :goto_8e

    .line 1255
    :cond_23
    :try_start_23
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAddress:Ljava/lang/String;

    if-nez v1, :cond_35

    .line 1256
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/bluetooth/AdapterBinder;->getAddress(Landroid/content/AttributionSource;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p0, v1, v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->storeNameAndAddress(Ljava/lang/String;Ljava/lang/String;)V

    .line 1258
    :cond_35
    iget-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnableExternal:Z

    if-nez v0, :cond_55

    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isBleAppPresent()Z

    move-result v0

    if-nez v0, :cond_55

    .line 1261
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v1, "continueFromBleOnState: Disabled while enabling BLE, disable BLE now"

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 1262
    iput-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnable:Z

    .line 1263
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/bluetooth/AdapterBinder;->stopBle(Landroid/content/AttributionSource;)V

    goto :goto_14

    .line 1266
    :cond_55
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isBluetoothPersistedStateOnBluetooth()Z

    move-result v0

    if-nez v0, :cond_6e

    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isBleAppPresent()Z

    move-result v0

    if-eqz v0, :cond_6e

    iget-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnableExternal:Z

    if-eqz v0, :cond_66

    goto :goto_6e

    .line 1272
    :cond_66
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v1, "continueFromBleOnState: Staying in BLE_ON"

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_84

    .line 1267
    :cond_6e
    :goto_6e
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v1, "continueFromBleOnState: Starting br edr"

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1269
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/bluetooth/AdapterBinder;->startBrEdr(Landroid/content/AttributionSource;)V

    const/4 v0, 0x1

    .line 1270
    invoke-direct {p0, v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->persistBluetoothSetting(I)V
    :try_end_84
    .catch Landroid/os/RemoteException; {:try_start_23 .. :try_end_84} :catch_21
    .catchall {:try_start_23 .. :try_end_84} :catchall_1e

    .line 1277
    :goto_84
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    goto :goto_96

    .line 1275
    :goto_8e
    :try_start_8e
    sget-object v1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v2, "Unable to call onServiceUp"

    invoke-static {v1, v2, v0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_95
    .catchall {:try_start_8e .. :try_end_95} :catchall_1e

    goto :goto_84

    :goto_96
    return-void

    .line 1277
    :goto_97
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    .line 1278
    throw v0
.end method

.method private delayModeChangedIfNeeded(Ljava/lang/Object;Ljava/lang/Runnable;Ljava/lang/String;)V
    .registers 9

    .line 501
    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->getState()I

    move-result v0

    .line 502
    invoke-direct {p0, v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->estimateBusyTime(I)I

    move-result v1

    .line 503
    sget-object v2, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "delayModeChangedIfNeeded("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "):"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " state="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 506
    invoke-static {v0}, Landroid/bluetooth/BluetoothAdapter;->nameForState(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " isAirplaneModeOn()="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 507
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isAirplaneModeOn()Z

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " isSatelliteModeOn()="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 508
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isSatelliteModeOn()Z

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " delayed="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "ms"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 503
    invoke-static {v2, v0}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 511
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    if-lez v1, :cond_67

    .line 514
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    new-instance v2, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda11;

    invoke-direct {v2, p0, p1, p2, p3}, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda11;-><init>(Lcom/android/server/bluetooth/BluetoothManagerService;Ljava/lang/Object;Ljava/lang/Runnable;Ljava/lang/String;)V

    int-to-long p2, v1

    invoke-virtual {v0, v2, p1, p2, p3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;Ljava/lang/Object;J)Z

    goto :goto_6a

    .line 517
    :cond_67
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    :goto_6a
    return-void
.end method

.method private disableBleScanMode()V
    .registers 3

    .line 1122
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->lock()V

    .line 1124
    :try_start_9
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    if-eqz v0, :cond_28

    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    const/16 v1, 0xc

    filled-new-array {v1}, [I

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/bluetooth/BluetoothAdapterState;->oneOf([I)Z

    move-result v0

    if-eqz v0, :cond_28

    .line 1125
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v1, "disableBleScanMode: Resetting the mEnable flag for clean disable"

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 1126
    iput-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnable:Z
    :try_end_25
    .catchall {:try_start_9 .. :try_end_25} :catchall_26

    goto :goto_28

    :catchall_26
    move-exception v0

    goto :goto_32

    .line 1129
    :cond_28
    :goto_28
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    return-void

    :goto_32
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    .line 1130
    throw v0
.end method

.method private dumpBluetoothFlags(Ljava/io/PrintWriter;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalAccessException;,
            Ljava/lang/reflect/InvocationTargetException;
        }
    .end annotation

    .line 2771
    const-string p0, "\ud83d\udea9Flag dump:"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2775
    const-class p0, Lcom/android/bluetooth/flags/Flags;

    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda8;

    invoke-direct {v1}, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda8;-><init>()V

    .line 2776
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda9;

    invoke-direct {v1}, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda9;-><init>()V

    .line 2777
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda10;

    invoke-direct {v1}, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda10;-><init>()V

    .line 2778
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->max(Ljava/util/Comparator;)Ljava/util/Optional;

    move-result-object v0

    .line 2779
    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 2781
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\t%s: %-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "s %s"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2783
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    :goto_50
    if-ge v2, v1, :cond_86

    aget-object v3, p0, v2

    const/4 v4, 0x0

    .line 2784
    invoke-virtual {v3, v4, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eqz v4, :cond_64

    const-string v4, "[\u25a0]"

    goto :goto_66

    :cond_64
    const-string v4, "[ ]"

    .line 2785
    :goto_66
    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v3

    .line 2786
    const-string v5, "([a-z])([A-Z]+)"

    const-string v6, "$1_$2"

    .line 2787
    invoke-virtual {v3, v5, v6}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    .line 2788
    filled-new-array {v4, v3, v5}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v0, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_50

    .line 2790
    :cond_86
    const-string p0, ""

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method private dumpProto(Ljava/io/FileDescriptor;)V
    .registers 8

    .line 2794
    new-instance v0, Landroid/util/proto/ProtoOutputStream;

    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/FileDescriptor;)V

    invoke-direct {v0, v1}, Landroid/util/proto/ProtoOutputStream;-><init>(Ljava/io/OutputStream;)V

    const-wide v1, 0x10800000001L

    .line 2795
    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isEnabled()Z

    move-result p1

    invoke-virtual {v0, v1, v2, p1}, Landroid/util/proto/ProtoOutputStream;->write(JZ)V

    .line 2796
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    invoke-virtual {p1}, Lcom/android/server/bluetooth/BluetoothAdapterState;->get()I

    move-result p1

    const-wide v1, 0x10500000002L

    invoke-virtual {v0, v1, v2, p1}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 2797
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    .line 2799
    invoke-virtual {p1}, Lcom/android/server/bluetooth/BluetoothAdapterState;->get()I

    move-result p1

    invoke-static {p1}, Landroid/bluetooth/BluetoothAdapter;->nameForState(I)Ljava/lang/String;

    move-result-object p1

    const-wide v1, 0x10900000003L

    .line 2797
    invoke-virtual {v0, v1, v2, p1}, Landroid/util/proto/ProtoOutputStream;->write(JLjava/lang/String;)V

    const-wide v1, 0x10900000004L

    .line 2800
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAddress:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, p1}, Landroid/util/proto/ProtoOutputStream;->write(JLjava/lang/String;)V

    const-wide v1, 0x10900000005L

    .line 2801
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mName:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, p1}, Landroid/util/proto/ProtoOutputStream;->write(JLjava/lang/String;)V

    .line 2802
    iget-boolean p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnable:Z

    if-eqz p1, :cond_58

    const-wide v1, 0x10300000006L

    .line 2803
    iget-wide v3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mLastEnabledTime:J

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/util/proto/ProtoOutputStream;->write(JJ)V

    :cond_58
    const-wide v1, 0x10300000007L

    .line 2806
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    .line 2805
    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/util/proto/ProtoOutputStream;->write(JJ)V

    .line 2807
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mActiveLogs:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_6a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_86

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/bluetooth/BluetoothManagerService$ActiveLog;

    const-wide v2, 0x20b00000008L

    .line 2808
    invoke-virtual {v0, v2, v3}, Landroid/util/proto/ProtoOutputStream;->start(J)J

    move-result-wide v2

    .line 2809
    invoke-virtual {v1, v0}, Lcom/android/server/bluetooth/BluetoothManagerService$ActiveLog;->dump(Landroid/util/proto/ProtoOutputStream;)V

    .line 2810
    invoke-virtual {v0, v2, v3}, Landroid/util/proto/ProtoOutputStream;->end(J)V

    goto :goto_6a

    :cond_86
    const-wide v1, 0x10500000009L

    .line 2812
    iget p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCrashes:I

    invoke-virtual {v0, v1, v2, p1}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 2813
    iget p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCrashes:I

    const/16 v1, 0x64

    if-ne p1, v1, :cond_98

    const/4 p1, 0x1

    goto :goto_99

    :cond_98
    const/4 p1, 0x0

    :goto_99
    const-wide v1, 0x1080000000aL

    invoke-virtual {v0, v1, v2, p1}, Landroid/util/proto/ProtoOutputStream;->write(JZ)V

    .line 2815
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCrashTimestamps:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_a7
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_c0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    const-wide v2, 0x2030000000bL

    .line 2816
    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    invoke-virtual {v0, v2, v3, v4, v5}, Landroid/util/proto/ProtoOutputStream;->write(JJ)V

    goto :goto_a7

    .line 2818
    :cond_c0
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBleApps:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result p1

    const-wide v1, 0x1050000000cL

    invoke-virtual {v0, v1, v2, p1}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 2819
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBleApps:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_d8
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_f1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/bluetooth/BluetoothManagerService$ClientDeathRecipient;

    const-wide v1, 0x2090000000dL

    .line 2821
    invoke-virtual {p1}, Lcom/android/server/bluetooth/BluetoothManagerService$ClientDeathRecipient;->getPackageName()Ljava/lang/String;

    move-result-object p1

    .line 2820
    invoke-virtual {v0, v1, v2, p1}, Landroid/util/proto/ProtoOutputStream;->write(JLjava/lang/String;)V

    goto :goto_d8

    .line 2823
    :cond_f1
    invoke-virtual {v0}, Landroid/util/proto/ProtoOutputStream;->flush()V

    return-void
.end method

.method private enableFromAutoOn()Lkotlin/Unit;
    .registers 2

    .line 1314
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isBluetoothDisallowed()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 1315
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v0, "Bluetooth is not allowed, preventing AutoOn"

    invoke-static {p0, v0}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1316
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 1318
    :cond_10
    const-string v0, "bluetooth.value_auto_on_triggered"

    invoke-static {v0}, Lcom/android/bluetooth/x/com/android/modules/expresslog/Counter;->logIncrement(Ljava/lang/String;)V

    .line 1319
    const-string v0, "auto_on_bt_enabled_notification"

    invoke-virtual {p0, v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendToggleNotification(Ljava/lang/String;)Lkotlin/Unit;

    .line 1320
    const-string v0, "BluetoothSystemServer/AutoOn"

    invoke-virtual {p0, v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->enable(Ljava/lang/String;)Z

    .line 1321
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private estimateBusyTime(I)I
    .registers 10

    const/16 v0, 0xf

    if-ne p1, v0, :cond_d

    .line 467
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isBluetoothPersistedStateOn()Z

    move-result v1

    if-eqz v1, :cond_d

    .line 469
    sget p0, Lcom/android/server/bluetooth/BluetoothManagerService;->SERVICE_RESTART_TIME_MS:I

    return p0

    :cond_d
    const/16 v1, 0xc

    if-eq p1, v1, :cond_1a

    const/16 v1, 0xa

    if-eq p1, v1, :cond_1a

    if-eq p1, v0, :cond_1a

    .line 472
    sget p0, Lcom/android/server/bluetooth/BluetoothManagerService;->ADD_PROXY_DELAY_MS:I

    return p0

    .line 473
    :cond_1a
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/os/Handler;->hasMessages(I)Z

    move-result p1

    const/16 v1, 0x64

    const/16 v2, 0x2a

    const/4 v3, 0x4

    const/4 v4, 0x3

    const/4 v5, 0x2

    if-nez p1, :cond_55

    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    .line 474
    invoke-virtual {p1, v5}, Landroid/os/Handler;->hasMessages(I)Z

    move-result p1

    if-nez p1, :cond_55

    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    .line 475
    invoke-virtual {p1, v4}, Landroid/os/Handler;->hasMessages(I)Z

    move-result p1

    if-nez p1, :cond_55

    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    .line 476
    invoke-virtual {p1, v3}, Landroid/os/Handler;->hasMessages(I)Z

    move-result p1

    if-nez p1, :cond_55

    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    .line 477
    invoke-virtual {p1, v2}, Landroid/os/Handler;->hasMessages(I)Z

    move-result p1

    if-nez p1, :cond_55

    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    .line 478
    invoke-virtual {p1, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result p1

    if-eqz p1, :cond_53

    goto :goto_55

    :cond_53
    const/4 p0, 0x0

    return p0

    .line 479
    :cond_55
    :goto_55
    sget-object p1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Busy reason: ENABLE="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    .line 483
    invoke-virtual {v7, v0}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " DISABLE="

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    .line 485
    invoke-virtual {v0, v5}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " HANDLE_ENABLE_DELAYED="

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    .line 487
    invoke-virtual {v0, v4}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " HANDLE_DISABLE_DELAYED="

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    .line 489
    invoke-virtual {v0, v3}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " RESTART_BLUETOOTH_SERVICE="

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    .line 491
    invoke-virtual {v0, v2}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " TIMEOUT_BIND="

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    .line 493
    invoke-virtual {p0, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result p0

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 479
    invoke-static {p1, p0}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 495
    sget p0, Lcom/android/server/bluetooth/BluetoothManagerService;->SERVICE_RESTART_TIME_MS:I

    return p0
.end method

.method private static getEnableDisableReasonString(I)Ljava/lang/String;
    .registers 3

    packed-switch p0, :pswitch_data_3c

    .line 2852
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "UNKNOWN["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "]"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 2849
    :pswitch_1a
    const-string p0, "INIT_FLAGS_CHANGED"

    return-object p0

    .line 2847
    :pswitch_1d
    const-string p0, "FACTORY_RESET"

    return-object p0

    .line 2845
    :pswitch_20
    const-string p0, "RESTORE_USER_SETTING"

    return-object p0

    .line 2843
    :pswitch_23
    const-string p0, "USER_SWITCH"

    return-object p0

    .line 2841
    :pswitch_26
    const-string p0, "CRASH"

    return-object p0

    .line 2839
    :pswitch_29
    const-string p0, "SYSTEM_BOOT"

    return-object p0

    .line 2837
    :pswitch_2c
    const-string p0, "START_ERROR"

    return-object p0

    .line 2835
    :pswitch_2f
    const-string p0, "RESTARTED"

    return-object p0

    .line 2833
    :pswitch_32
    const-string p0, "DISALLOWED"

    return-object p0

    .line 2831
    :pswitch_35
    const-string p0, "AIRPLANE_MODE"

    return-object p0

    .line 2829
    :pswitch_38
    const-string p0, "APPLICATION_REQUEST"

    return-object p0

    nop

    :pswitch_data_3c
    .packed-switch 0x1
        :pswitch_38
        :pswitch_35
        :pswitch_32
        :pswitch_2f
        :pswitch_2c
        :pswitch_29
        :pswitch_26
        :pswitch_23
        :pswitch_20
        :pswitch_1d
        :pswitch_1a
    .end packed-switch
.end method

.method private getServiceRestartMs()I
    .registers 2

    .line 2680
    iget p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mErrorRecoveryRetryCounter:I

    add-int/lit8 p0, p0, 0x1

    sget v0, Lcom/android/server/bluetooth/BluetoothManagerService;->SERVICE_RESTART_TIME_MS:I

    mul-int/2addr p0, v0

    return p0
.end method

.method private static getSyncTimeout()Ljava/time/Duration;
    .registers 1

    .line 140
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->SYNC_CALLS_TIMEOUT:Ljava/time/Duration;

    return-object v0
.end method

.method static getTempAllowlistBroadcastOptions()Landroid/os/Bundle;
    .registers 7
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 2858
    invoke-static {}, Landroid/app/BroadcastOptions;->makeBasic()Landroid/app/BroadcastOptions;

    move-result-object v6

    const/16 v4, 0xcb

    .line 2859
    const-string v5, ""

    const-wide/16 v1, 0x2710

    const/4 v3, 0x0

    move-object v0, v6

    invoke-virtual/range {v0 .. v5}, Landroid/app/BroadcastOptions;->setTemporaryAppAllowlist(JIILjava/lang/String;)V

    .line 2864
    invoke-virtual {v6}, Landroid/app/BroadcastOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v0

    return-object v0
.end method

.method private handleAirplaneModeChanged(Z)V
    .registers 7
    .annotation build Landroid/annotation/RequiresPermission;
        value = "android.permission.BLUETOOTH_PRIVILEGED"
    .end annotation

    .line 577
    monitor-enter p0

    .line 578
    :try_start_1
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isBluetoothPersistedStateOn()Z

    move-result v0

    const/4 v1, 0x2

    if-eqz v0, :cond_15

    if-eqz p1, :cond_11

    .line 580
    invoke-direct {p0, v1}, Lcom/android/server/bluetooth/BluetoothManagerService;->persistBluetoothSetting(I)V

    goto :goto_15

    :catchall_e
    move-exception p1

    goto/16 :goto_d4

    :cond_11
    const/4 v0, 0x1

    .line 582
    invoke-direct {p0, v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->persistBluetoothSetting(I)V

    .line 586
    :cond_15
    :goto_15
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    invoke-virtual {v0}, Lcom/android/server/bluetooth/BluetoothAdapterState;->get()I

    move-result v0

    .line 588
    sget-object v2, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "handleAirplaneModeChanged(isAirplaneModeOn="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, ") | current state="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 593
    invoke-static {v0}, Landroid/bluetooth/BluetoothAdapter;->nameForState(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 588
    invoke-static {v2, v3}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v2, 0xc

    if-eqz p1, :cond_b5

    .line 597
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->clearBleApps()V

    .line 599
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCurrentUserContext:Landroid/content/Context;

    invoke-static {p1}, Lcom/android/server/bluetooth/airplane/AirplaneModeListener;->hasUserToggledApm(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_4f

    .line 600
    invoke-static {}, Lcom/android/server/bluetooth/AutoOnFeature;->pause()V

    :cond_4f
    const/16 p1, 0xf

    if-eq v0, p1, :cond_68

    const/16 p1, 0xe

    if-ne v0, p1, :cond_58

    goto :goto_68

    :cond_58
    if-eq v0, v2, :cond_5e

    const/16 p1, 0xb

    if-ne v0, p1, :cond_d2

    .line 626
    :cond_5e
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    .line 628
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    .line 626
    invoke-direct {p0, v1, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendDisableMsg(ILjava/lang/String;)V

    goto :goto_d2

    .line 607
    :cond_68
    :goto_68
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->lock()V
    :try_end_71
    .catchall {:try_start_1 .. :try_end_71} :catchall_e

    .line 609
    :try_start_71
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    if-eqz p1, :cond_93

    .line 610
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    .line 612
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    .line 610
    invoke-direct {p0, v1, p1, v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->addActiveLog(ILjava/lang/String;Z)V

    .line 614
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/android/server/bluetooth/AdapterBinder;->stopBle(Landroid/content/AttributionSource;)V

    .line 615
    iput-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnable:Z

    .line 616
    iput-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnableExternal:Z
    :try_end_8e
    .catch Landroid/os/RemoteException; {:try_start_71 .. :try_end_8e} :catch_91
    .catchall {:try_start_71 .. :try_end_8e} :catchall_8f

    goto :goto_93

    :catchall_8f
    move-exception p1

    goto :goto_ab

    :catch_91
    move-exception p1

    goto :goto_9d

    .line 621
    :cond_93
    :goto_93
    :try_start_93
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object p1

    :goto_99
    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V
    :try_end_9c
    .catchall {:try_start_93 .. :try_end_9c} :catchall_e

    goto :goto_d2

    .line 619
    :goto_9d
    :try_start_9d
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v1, "Unable to call stopBle"

    invoke-static {v0, v1, p1}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_a4
    .catchall {:try_start_9d .. :try_end_a4} :catchall_8f

    .line 621
    :try_start_a4
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object p1

    goto :goto_99

    :goto_ab
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    .line 622
    throw p1

    .line 630
    :cond_b5
    iget-boolean p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnableExternal:Z

    if-eqz p1, :cond_cd

    if-eq v0, v2, :cond_d2

    .line 631
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isBluetoothPersistedStateOn()Z

    move-result p1

    if-eqz p1, :cond_d2

    .line 632
    iget-boolean p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mQuietEnableExternal:Z

    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    .line 635
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 632
    invoke-direct {p0, p1, v1, v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendEnableMsg(ZILjava/lang/String;)V

    goto :goto_d2

    :cond_cd
    if-eq v0, v2, :cond_d2

    .line 638
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->autoOnSetupTimer()V

    .line 640
    :cond_d2
    :goto_d2
    monitor-exit p0

    return-void

    :goto_d4
    monitor-exit p0
    :try_end_d5
    .catchall {:try_start_a4 .. :try_end_d5} :catchall_e

    throw p1
.end method

.method private handleDisable()V
    .registers 4
    .annotation build Landroid/annotation/RequiresPermission;
        value = "android.permission.BLUETOOTH_CONNECT"
    .end annotation

    .line 2357
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->lock()V

    .line 2359
    :try_start_9
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    if-eqz v0, :cond_24

    .line 2360
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v1, "handleDisable: Sending off request."

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2361
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/bluetooth/AdapterBinder;->disable(Landroid/content/AttributionSource;)V
    :try_end_1f
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_1f} :catch_22
    .catchall {:try_start_9 .. :try_end_1f} :catchall_20

    goto :goto_24

    :catchall_20
    move-exception v0

    goto :goto_37

    :catch_22
    move-exception v0

    goto :goto_2e

    .line 2366
    :cond_24
    :goto_24
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    goto :goto_36

    .line 2364
    :goto_2e
    :try_start_2e
    sget-object v1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v2, "Unable to call disable()"

    invoke-static {v1, v2, v0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_35
    .catchall {:try_start_2e .. :try_end_35} :catchall_20

    goto :goto_24

    :goto_36
    return-void

    .line 2366
    :goto_37
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    .line 2367
    throw v0
.end method

.method private handleEnable(Z)V
    .registers 7
    .annotation build Landroid/annotation/RequiresPermission;
        value = "android.permission.BLUETOOTH_CONNECT"
    .end annotation

    .line 2314
    iput-boolean p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mQuietEnable:Z

    .line 2316
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->lock()V

    .line 2318
    :try_start_b
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    const/4 v0, 0x0

    if-nez p1, :cond_48

    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isBinding()Z

    move-result p1

    if-nez p1, :cond_48

    .line 2319
    sget-object p1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v1, "binding Bluetooth service"

    invoke-static {p1, v1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2321
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    sget v1, Lcom/android/server/bluetooth/BluetoothManagerService;->TIMEOUT_BIND_MS:I

    int-to-long v1, v1

    const/16 v3, 0x64

    invoke-virtual {p1, v3, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 2322
    new-instance p1, Landroid/content/Intent;

    const-class v1, Landroid/bluetooth/IBluetooth;

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 2323
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mConnection:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothServiceConnection;

    sget-object v2, Landroid/os/UserHandle;->CURRENT:Landroid/os/UserHandle;

    const/16 v4, 0x41

    invoke-virtual {p0, p1, v1, v4, v2}, Lcom/android/server/bluetooth/BluetoothManagerService;->doBind(Landroid/content/Intent;Landroid/content/ServiceConnection;ILandroid/os/UserHandle;)Z

    move-result p1

    if-nez p1, :cond_62

    .line 2328
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    invoke-virtual {p1, v3}, Landroid/os/Handler;->removeMessages(I)V

    .line 2329
    iput-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mIsUserSwitch:Z

    goto :goto_62

    :catchall_46
    move-exception p1

    goto :goto_6c

    .line 2331
    :cond_48
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    if-eqz p1, :cond_62

    .line 2332
    iput-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mIsUserSwitch:Z
    :try_end_4e
    .catchall {:try_start_b .. :try_end_4e} :catchall_46

    .line 2335
    :try_start_4e
    iget-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mQuietEnable:Z

    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/android/server/bluetooth/AdapterBinder;->enable(ZLandroid/content/AttributionSource;)V
    :try_end_59
    .catch Landroid/os/RemoteException; {:try_start_4e .. :try_end_59} :catch_5a
    .catchall {:try_start_4e .. :try_end_59} :catchall_46

    goto :goto_62

    :catch_5a
    move-exception p1

    .line 2337
    :try_start_5b
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v1, "Unable to call enable()"

    invoke-static {v0, v1, p1}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_62
    .catchall {:try_start_5b .. :try_end_62} :catchall_46

    .line 2341
    :cond_62
    :goto_62
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    return-void

    :goto_6c
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    .line 2342
    throw p1
.end method

.method private handleSatelliteModeChanged(Z)V
    .registers 5

    .line 644
    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->shouldBluetoothBeOn(Z)Z

    move-result v0

    const/16 v1, 0xc

    if-eqz v0, :cond_1a

    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->getState()I

    move-result v0

    if-eq v0, v1, :cond_1a

    .line 645
    iget-boolean p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mQuietEnableExternal:Z

    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    .line 648
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 645
    invoke-direct {p0, p1, v1, v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendEnableMsg(ZILjava/lang/String;)V

    goto :goto_46

    .line 649
    :cond_1a
    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->shouldBluetoothBeOn(Z)Z

    move-result v0

    if-nez v0, :cond_35

    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->getState()I

    move-result v0

    const/16 v2, 0xa

    if-eq v0, v2, :cond_35

    .line 650
    invoke-static {}, Lcom/android/server/bluetooth/AutoOnFeature;->pause()V

    .line 651
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    .line 653
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    .line 651
    invoke-direct {p0, v1, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendDisableMsg(ILjava/lang/String;)V

    goto :goto_46

    :cond_35
    if-nez p1, :cond_46

    .line 655
    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->shouldBluetoothBeOn(Z)Z

    move-result p1

    if-nez p1, :cond_46

    .line 656
    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->getState()I

    move-result p1

    if-eq p1, v1, :cond_46

    .line 657
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->autoOnSetupTimer()V

    :cond_46
    :goto_46
    return-void
.end method

.method private handleSwitchUser(Landroid/os/UserHandle;)V
    .registers 5

    .line 1507
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleSwitchUser("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1508
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    const/16 v0, 0x12c

    invoke-virtual {p0, v0, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method private internalHandleOnBootPhase(Landroid/os/UserHandle;)V
    .registers 5

    .line 1466
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "internalHandleOnBootPhase("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "): Bluetooth boot completed"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1468
    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isAdieFail()Z

    move-result v1

    .line 1470
    invoke-virtual {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->initialize(Landroid/os/UserHandle;)V

    .line 1472
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isBluetoothDisallowed()Z

    move-result p1

    if-eqz p1, :cond_29

    return-void

    .line 1476
    :cond_29
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/pm/PackageManager;->isSafeMode()Z

    move-result p1

    .line 1477
    iget-boolean v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnableExternal:Z

    if-eqz v2, :cond_53

    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isBluetoothPersistedStateOnBluetooth()Z

    move-result v2

    if-eqz v2, :cond_53

    if-nez p1, :cond_53

    if-nez v1, :cond_53

    .line 1478
    const-string p1, "internalHandleOnBootPhase: Auto-enabling Bluetooth."

    invoke-static {v0, p1}, Lcom/android/server/bluetooth/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1479
    iget-boolean p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mQuietEnableExternal:Z

    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    .line 1482
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x6

    .line 1479
    invoke-direct {p0, p1, v1, v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendEnableMsg(ZILjava/lang/String;)V

    goto :goto_6b

    .line 1483
    :cond_53
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isNameAndAddressSet()Z

    move-result p1

    if-nez p1, :cond_68

    if-nez v1, :cond_68

    .line 1484
    const-string p1, "internalHandleOnBootPhase: Getting adapter name and address"

    invoke-static {v0, p1}, Lcom/android/server/bluetooth/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1485
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    const/16 v0, 0xc8

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    goto :goto_6b

    .line 1487
    :cond_68
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->autoOnSetupTimer()V

    .line 1490
    :goto_6b
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->autoOnHiddenListener()V

    .line 1492
    iget-boolean p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mUseNewAirplaneMode:Z

    if-nez p1, :cond_81

    .line 1493
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBluetoothAirplaneModeListener:Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;

    new-instance v0, Lcom/android/server/bluetooth/BluetoothModeChangeHelper;

    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/android/server/bluetooth/BluetoothModeChangeHelper;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, v0}, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->start(Lcom/android/server/bluetooth/BluetoothModeChangeHelper;)V

    .line 1494
    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->setApmEnhancementState()V

    :cond_81
    return-void
.end method

.method private isAirplaneModeOn()Z
    .registers 2

    .line 869
    iget-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mUseNewAirplaneMode:Z

    if-eqz v0, :cond_9

    .line 870
    invoke-static {}, Lcom/android/server/bluetooth/airplane/AirplaneModeListener;->isOn()Z

    move-result p0

    return p0

    .line 872
    :cond_9
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBluetoothAirplaneModeListener:Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;

    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->isAirplaneModeOn()Z

    move-result p0

    return p0
.end method

.method private static isAutomotive(Landroid/content/Context;)Z
    .registers 2

    .line 3018
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const-string v0, "android.hardware.type.automotive"

    invoke-virtual {p0, v0}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private isBinding()Z
    .registers 2

    .line 2309
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    const/16 v0, 0x64

    invoke-virtual {p0, v0}, Landroid/os/Handler;->hasMessages(I)Z

    move-result p0

    return p0
.end method

.method private isBleState(I)Z
    .registers 2

    .line 0
    packed-switch p1, :pswitch_data_8

    const/4 p0, 0x0

    return p0

    :pswitch_5
    const/4 p0, 0x1

    return p0

    nop

    :pswitch_data_8
    .packed-switch 0xe
        :pswitch_5
        :pswitch_5
        :pswitch_5
    .end packed-switch
.end method

.method private static isBleSupported(Landroid/content/Context;)Z
    .registers 2

    .line 3008
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const-string v0, "android.hardware.bluetooth_le"

    invoke-virtual {p0, v0}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private isBluetoothDisallowed()Z
    .registers 5

    .line 2590
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 2592
    :try_start_4
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    const-class v2, Landroid/os/UserManager;

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/UserManager;

    const-string v2, "no_bluetooth"

    sget-object v3, Landroid/os/UserHandle;->SYSTEM:Landroid/os/UserHandle;

    .line 2593
    invoke-virtual {p0, v2, v3}, Landroid/os/UserManager;->hasUserRestrictionForUser(Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result p0
    :try_end_16
    .catchall {:try_start_4 .. :try_end_16} :catchall_1a

    .line 2595
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return p0

    :catchall_1a
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 2596
    throw p0
.end method

.method private isBluetoothPersistedStateOn()Z
    .registers 5

    .line 886
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothServerProxy;->getInstance()Lcom/android/server/bluetooth/BluetoothServerProxy;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContentResolver:Landroid/content/ContentResolver;

    const/4 v1, 0x1

    .line 887
    invoke-virtual {v0, p0, v1}, Lcom/android/server/bluetooth/BluetoothServerProxy;->getBluetoothPersistedState(Landroid/content/ContentResolver;I)I

    move-result p0

    .line 888
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isBluetoothPersistedStateOn: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p0, :cond_24

    goto :goto_25

    :cond_24
    const/4 v1, 0x0

    :goto_25
    return v1
.end method

.method private isBluetoothPersistedStateOnAirplane()Z
    .registers 5

    .line 894
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothServerProxy;->getInstance()Lcom/android/server/bluetooth/BluetoothServerProxy;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContentResolver:Landroid/content/ContentResolver;

    const/4 v1, 0x1

    .line 895
    invoke-virtual {v0, p0, v1}, Lcom/android/server/bluetooth/BluetoothServerProxy;->getBluetoothPersistedState(Landroid/content/ContentResolver;I)I

    move-result p0

    .line 896
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isBluetoothPersistedStateOnAirplane: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x2

    if-ne p0, v0, :cond_25

    goto :goto_26

    :cond_25
    const/4 v1, 0x0

    :goto_26
    return v1
.end method

.method private isBluetoothPersistedStateOnBluetooth()Z
    .registers 5

    .line 903
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothServerProxy;->getInstance()Lcom/android/server/bluetooth/BluetoothServerProxy;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContentResolver:Landroid/content/ContentResolver;

    const/4 v1, 0x1

    .line 904
    invoke-virtual {v0, p0, v1}, Lcom/android/server/bluetooth/BluetoothServerProxy;->getBluetoothPersistedState(Landroid/content/ContentResolver;I)I

    move-result p0

    .line 905
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isBluetoothPersistedStateOnBluetooth: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-ne p0, v1, :cond_24

    goto :goto_25

    :cond_24
    const/4 v1, 0x0

    :goto_25
    return v1
.end method

.method private isNameAndAddressSet()Z
    .registers 3

    .line 928
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mName:Ljava/lang/String;

    if-eqz v0, :cond_18

    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAddress:Ljava/lang/String;

    if-eqz v1, :cond_18

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_18

    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAddress:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_18

    const/4 p0, 0x1

    goto :goto_19

    :cond_18
    const/4 p0, 0x0

    :goto_19
    return p0
.end method

.method private isSatelliteModeOn()Z
    .registers 2

    .line 877
    iget-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mUseNewSatelliteMode:Z

    if-eqz v0, :cond_9

    .line 878
    invoke-static {}, Lcom/android/server/bluetooth/satellite/SatelliteModeListener;->isOn()Z

    move-result p0

    return p0

    .line 880
    :cond_9
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBluetoothSatelliteModeListener:Lcom/android/server/bluetooth/BluetoothSatelliteModeListener;

    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothSatelliteModeListener;->isSatelliteModeOn()Z

    move-result p0

    return p0
.end method

.method private static isTv(Landroid/content/Context;)Z
    .registers 2

    .line 3038
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 3039
    const-string v0, "android.hardware.type.television"

    invoke-virtual {p0, v0}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_17

    const-string v0, "android.software.leanback"

    .line 3040
    invoke-virtual {p0, v0}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_15

    goto :goto_17

    :cond_15
    const/4 p0, 0x0

    goto :goto_18

    :cond_17
    :goto_17
    const/4 p0, 0x1

    :goto_18
    return p0
.end method

.method private static isWatch(Landroid/content/Context;)Z
    .registers 2

    .line 3028
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const-string v0, "android.hardware.type.watch"

    invoke-virtual {p0, v0}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private synthetic lambda$delayModeChangedIfNeeded$0(Ljava/lang/Object;Ljava/lang/Runnable;Ljava/lang/String;)V
    .registers 4

    .line 515
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/bluetooth/BluetoothManagerService;->delayModeChangedIfNeeded(Ljava/lang/Object;Ljava/lang/Runnable;Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$handleOnBootPhase$7(Landroid/os/UserHandle;)V
    .registers 2

    .line 1438
    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->internalHandleOnBootPhase(Landroid/os/UserHandle;)V

    return-void
.end method

.method private synthetic lambda$isAutoOnEnabled$9()Ljava/lang/Boolean;
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2983
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCurrentUserContext:Landroid/content/Context;

    invoke-static {p0}, Lcom/android/server/bluetooth/AutoOnFeature;->isUserEnabled(Landroid/content/Context;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$isAutoOnSupported$8()Ljava/lang/Boolean;
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2975
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCurrentUserContext:Landroid/content/Context;

    .line 2976
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    .line 2975
    invoke-static {p0}, Lcom/android/server/bluetooth/AutoOnFeature;->isUserSupported(Landroid/content/ContentResolver;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$onAirplaneModeChanged$1(Z)V
    .registers 2

    .line 542
    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->handleAirplaneModeChanged(Z)V

    return-void
.end method

.method private synthetic lambda$onAirplaneModeChanged$2(Z)V
    .registers 4

    .line 540
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->ON_AIRPLANE_MODE_CHANGED_TOKEN:Ljava/lang/Object;

    new-instance v1, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/bluetooth/BluetoothManagerService;Z)V

    const-string p1, "onAirplaneModeChanged"

    invoke-direct {p0, v0, v1, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->delayModeChangedIfNeeded(Ljava/lang/Object;Ljava/lang/Runnable;Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$onSatelliteModeChanged$3(Z)V
    .registers 2

    .line 556
    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->handleSatelliteModeChanged(Z)V

    return-void
.end method

.method private synthetic lambda$onSatelliteModeChanged$4(Z)V
    .registers 4

    .line 554
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->ON_SATELLITE_MODE_CHANGED_TOKEN:Ljava/lang/Object;

    new-instance v1, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/bluetooth/BluetoothManagerService;Z)V

    const-string p1, "onSatelliteModeChanged"

    invoke-direct {p0, v0, v1, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->delayModeChangedIfNeeded(Ljava/lang/Object;Ljava/lang/Runnable;Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$onSwitchUser$5(Landroid/os/UserHandle;)V
    .registers 2

    .line 569
    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->handleSwitchUser(Landroid/os/UserHandle;)V

    return-void
.end method

.method private synthetic lambda$onSwitchUser$6(Landroid/os/UserHandle;)V
    .registers 4

    .line 567
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->ON_SWITCH_USER_TOKEN:Ljava/lang/Object;

    new-instance v1, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda12;-><init>(Lcom/android/server/bluetooth/BluetoothManagerService;Landroid/os/UserHandle;)V

    const-string p1, "onSwitchUser"

    invoke-direct {p0, v0, v1, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->delayModeChangedIfNeeded(Ljava/lang/Object;Ljava/lang/Runnable;Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$setAutoOnEnabled$10(Z)V
    .registers 6

    .line 2993
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mLooper:Landroid/os/Looper;

    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCurrentUserContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    new-instance v3, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda6;

    invoke-direct {v3, p0}, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda6;-><init>(Lcom/android/server/bluetooth/BluetoothManagerService;)V

    invoke-static {v0, v1, v2, p1, v3}, Lcom/android/server/bluetooth/AutoOnFeature;->setUserEnabled(Landroid/os/Looper;Landroid/content/Context;Lcom/android/server/bluetooth/BluetoothAdapterState;ZLkotlin/jvm/functions/Function0;)V

    return-void
.end method

.method private loadStoredNameAndAddress()V
    .registers 4

    .line 933
    invoke-static {}, Lcom/android/bluetooth/x/android/sysprop/BluetoothProperties;->isAdapterAddressValidationEnabled()Ljava/util/Optional;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_25

    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContentResolver:Landroid/content/ContentResolver;

    const-string v1, "bluetooth_addr_valid"

    const/4 v2, 0x0

    .line 934
    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-nez v0, :cond_25

    .line 937
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v0, "There is no valid bluetooth name and address stored"

    invoke-static {p0, v0}, Lcom/android/server/bluetooth/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 941
    :cond_25
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothServerProxy;->getInstance()Lcom/android/server/bluetooth/BluetoothServerProxy;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContentResolver:Landroid/content/ContentResolver;

    const-string v2, "bluetooth_name"

    .line 942
    invoke-virtual {v0, v1, v2}, Lcom/android/server/bluetooth/BluetoothServerProxy;->settingsSecureGetString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mName:Ljava/lang/String;

    .line 944
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothServerProxy;->getInstance()Lcom/android/server/bluetooth/BluetoothServerProxy;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContentResolver:Landroid/content/ContentResolver;

    const-string v2, "bluetooth_address"

    .line 945
    invoke-virtual {v0, v1, v2}, Lcom/android/server/bluetooth/BluetoothServerProxy;->settingsSecureGetString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAddress:Ljava/lang/String;

    .line 947
    sget-boolean v0, Lcom/android/server/bluetooth/BluetoothManagerService;->VDBG:Z

    if-eqz v0, :cond_67

    .line 948
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "loadStoredNameAndAddress: Name="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", Address="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAddress:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_67
    return-void
.end method

.method private persistBluetoothSetting(I)V
    .registers 5

    .line 911
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Persisting Bluetooth Setting: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 913
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 915
    :try_start_1a
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    .line 916
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v2, "bluetooth_on"

    .line 915
    invoke-static {p0, v2, p1}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    :try_end_25
    .catchall {:try_start_1a .. :try_end_25} :catchall_29

    .line 918
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_29
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 919
    throw p0
.end method

.method private postAndWait(Ljava/util/concurrent/Callable;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/concurrent/Callable<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 2958
    new-instance v0, Ljava/util/concurrent/FutureTask;

    invoke-direct {v0, p1}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    .line 2960
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2962
    :try_start_a
    sget-object p0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x1

    invoke-virtual {v0, v1, v2, p0}, Ljava/util/concurrent/FutureTask;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p0
    :try_end_12
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_a .. :try_end_12} :catch_15
    .catch Ljava/lang/InterruptedException; {:try_start_a .. :try_end_12} :catch_15
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_a .. :try_end_12} :catch_13

    return-object p0

    :catch_13
    move-exception p0

    goto :goto_17

    :catch_15
    move-exception p0

    goto :goto_1f

    .line 2966
    :goto_17
    invoke-virtual {p0}, Ljava/util/concurrent/ExecutionException;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    invoke-static {p0}, Llibcore/util/SneakyThrow;->sneakyThrow(Ljava/lang/Throwable;)V

    goto :goto_22

    .line 2964
    :goto_1f
    invoke-static {p0}, Llibcore/util/SneakyThrow;->sneakyThrow(Ljava/lang/Throwable;)V

    :goto_22
    const/4 p0, 0x0

    return-object p0
.end method

.method private propagateForegroundUserId(I)V
    .registers 4

    .line 1014
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->lock()V

    .line 1016
    :try_start_9
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    if-eqz v0, :cond_1b

    .line 1017
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/android/server/bluetooth/AdapterBinder;->setForegroundUserId(ILandroid/content/AttributionSource;)V
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_16} :catch_19
    .catchall {:try_start_9 .. :try_end_16} :catchall_17

    goto :goto_1b

    :catchall_17
    move-exception p1

    goto :goto_2e

    :catch_19
    move-exception p1

    goto :goto_25

    .line 1022
    :cond_1b
    :goto_1b
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    goto :goto_2d

    .line 1020
    :goto_25
    :try_start_25
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v1, "Unable to set foreground user id"

    invoke-static {v0, v1, p1}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2c
    .catchall {:try_start_25 .. :try_end_2c} :catchall_17

    goto :goto_1b

    :goto_2d
    return-void

    .line 1022
    :goto_2e
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    .line 1023
    throw p1
.end method

.method private readFromNode()Ljava/lang/String;
    .registers 6

    const/4 p0, 0x0

    .line 345
    :try_start_1
    new-instance v0, Ljava/io/File;

    const-string v1, "/proc/driver/bt_dbg"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x1

    .line 347
    new-array v2, v1, [C
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_b} :catch_46

    .line 349
    :try_start_b
    new-instance v3, Ljava/io/FileReader;

    invoke-direct {v3, v0}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V
    :try_end_10
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_10} :catch_4d
    .catchall {:try_start_b .. :try_end_10} :catchall_48

    const/4 v0, 0x0

    .line 350
    :try_start_11
    invoke-virtual {v3, v2, v0, v1}, Ljava/io/FileReader;->read([CII)I

    move-result v0

    if-lez v0, :cond_42

    .line 351
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, v2}, Ljava/lang/String;-><init>([C)V
    :try_end_1c
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_1c} :catch_3d
    .catchall {:try_start_11 .. :try_end_1c} :catchall_38

    .line 352
    :try_start_1c
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "readFromNode contents = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_32
    .catch Ljava/io/IOException; {:try_start_1c .. :try_end_32} :catch_36
    .catchall {:try_start_1c .. :try_end_32} :catchall_34

    move-object p0, v0

    goto :goto_42

    :catchall_34
    move-exception p0

    goto :goto_68

    :catch_36
    move-exception p0

    goto :goto_51

    :catchall_38
    move-exception v0

    move-object v4, v0

    move-object v0, p0

    move-object p0, v4

    goto :goto_68

    :catch_3d
    move-exception v0

    move-object v4, v0

    move-object v0, p0

    move-object p0, v4

    goto :goto_51

    .line 359
    :cond_42
    :goto_42
    :try_start_42
    invoke-virtual {v3}, Ljava/io/FileReader;->close()V
    :try_end_45
    .catch Ljava/lang/Exception; {:try_start_42 .. :try_end_45} :catch_46

    goto :goto_78

    :catch_46
    move-exception v0

    goto :goto_6e

    :catchall_48
    move-exception v0

    move-object v3, p0

    move-object p0, v0

    move-object v0, v3

    goto :goto_68

    :catch_4d
    move-exception v0

    move-object v3, p0

    move-object p0, v0

    move-object v0, v3

    .line 355
    :goto_51
    :try_start_51
    sget-object v1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v2, "IOException"

    invoke-static {v1, v2}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 356
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V
    :try_end_5b
    .catchall {:try_start_51 .. :try_end_5b} :catchall_34

    if-eqz v3, :cond_66

    .line 359
    :try_start_5d
    invoke-virtual {v3}, Ljava/io/FileReader;->close()V

    goto :goto_66

    :catch_61
    move-exception p0

    move-object v4, v0

    move-object v0, p0

    move-object p0, v4

    goto :goto_6e

    :cond_66
    :goto_66
    move-object p0, v0

    goto :goto_78

    :goto_68
    if-eqz v3, :cond_6d

    invoke-virtual {v3}, Ljava/io/FileReader;->close()V

    .line 361
    :cond_6d
    throw p0
    :try_end_6e
    .catch Ljava/lang/Exception; {:try_start_5d .. :try_end_6e} :catch_61

    .line 363
    :goto_6e
    sget-object v1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v2, "Exception"

    invoke-static {v1, v2}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 364
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_78
    return-object p0
.end method

.method private recoverBluetoothServiceFromError(Z)V
    .registers 7
    .annotation build Landroid/annotation/RequiresPermission;
        allOf = {
            "android.permission.BLUETOOTH_CONNECT",
            "android.permission.BLUETOOTH_PRIVILEGED"
        }
    .end annotation

    .line 2528
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v1, "recoverBluetoothServiceFromError"

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2532
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    sget-object v1, Lcom/android/server/bluetooth/BluetoothManagerService;->ON_AIRPLANE_MODE_CHANGED_TOKEN:Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Landroid/os/Handler;->hasMessages(ILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 2533
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    const/4 v0, 0x1

    goto :goto_1a

    :cond_19
    move v0, v2

    .line 2536
    :goto_1a
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->lock()V

    .line 2538
    :try_start_23
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    if-eqz v1, :cond_38

    .line 2540
    iget-object v3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBluetoothCallback:Landroid/bluetooth/IBluetoothCallback;

    iget-object v4, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Lcom/android/server/bluetooth/AdapterBinder;->unregisterCallback(Landroid/bluetooth/IBluetoothCallback;Landroid/content/AttributionSource;)V
    :try_end_32
    .catch Landroid/os/RemoteException; {:try_start_23 .. :try_end_32} :catch_36
    .catchall {:try_start_23 .. :try_end_32} :catchall_33

    goto :goto_38

    :catchall_33
    move-exception p1

    goto/16 :goto_bc

    :catch_36
    move-exception v1

    goto :goto_42

    .line 2545
    :cond_38
    :goto_38
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    goto :goto_4a

    .line 2543
    :goto_42
    :try_start_42
    sget-object v3, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v4, "Unable to unregister"

    invoke-static {v3, v4, v1}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_49
    .catchall {:try_start_42 .. :try_end_49} :catchall_33

    goto :goto_38

    :goto_4a
    const-wide/16 v3, 0x1f4

    .line 2548
    invoke-static {v3, v4}, Landroid/os/SystemClock;->sleep(J)V

    .line 2551
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    .line 2553
    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x5

    .line 2551
    invoke-direct {p0, v3, v1, v2}, Lcom/android/server/bluetooth/BluetoothManagerService;->addActiveLog(ILjava/lang/String;Z)V

    .line 2555
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->handleDisable()V

    const/16 v1, 0xa

    .line 2557
    filled-new-array {v1}, [I

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/android/server/bluetooth/BluetoothManagerService;->waitForState([I)Z

    .line 2559
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendBluetoothServiceDownCallback()V

    .line 2561
    iget-object v3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v3}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->lock()V

    .line 2563
    :try_start_71
    iget-object v3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    if-eqz v3, :cond_82

    const/4 v3, 0x0

    .line 2564
    iput-object v3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    .line 2566
    iget-object v3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mConnection:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothServiceConnection;

    invoke-virtual {v3, v4}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V
    :try_end_7f
    .catchall {:try_start_71 .. :try_end_7f} :catchall_80

    goto :goto_82

    :catchall_80
    move-exception p1

    goto :goto_b2

    .line 2569
    :cond_82
    :goto_82
    iget-object v3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v3}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    .line 2572
    iget-object v3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    const/16 v4, 0x3c

    invoke-virtual {v3, v4}, Landroid/os/Handler;->removeMessages(I)V

    .line 2573
    iget-object v3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    invoke-virtual {v3, v1}, Lcom/android/server/bluetooth/BluetoothAdapterState;->set(I)V

    if-eqz p1, :cond_9c

    .line 2576
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->clearBleApps()V

    .line 2579
    :cond_9c
    iput-boolean v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnable:Z

    .line 2582
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    sget v1, Lcom/android/server/bluetooth/BluetoothManagerService;->ERROR_RESTART_TIME_MS:I

    int-to-long v1, v1

    const/16 v3, 0x2a

    invoke-virtual {p1, v3, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    if-eqz v0, :cond_b1

    .line 2585
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isAirplaneModeOn()Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->onAirplaneModeChanged(Z)Lkotlin/Unit;

    :cond_b1
    return-void

    .line 2569
    :goto_b2
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    .line 2570
    throw p1

    .line 2545
    :goto_bc
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    .line 2546
    throw p1
.end method

.method private registerForBleScanModeChange()V
    .registers 4

    .line 1085
    new-instance v0, Lcom/android/server/bluetooth/BluetoothManagerService$4;

    new-instance v1, Landroid/os/Handler;

    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mLooper:Landroid/os/Looper;

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-direct {v0, p0, v1}, Lcom/android/server/bluetooth/BluetoothManagerService$4;-><init>(Lcom/android/server/bluetooth/BluetoothManagerService;Landroid/os/Handler;)V

    .line 1114
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContentResolver:Landroid/content/ContentResolver;

    const-string v1, "ble_scan_always_enabled"

    .line 1115
    invoke-static {v1}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x0

    .line 1114
    invoke-virtual {p0, v1, v2, v0}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    return-void
.end method

.method private resolveSystemService(Landroid/content/Intent;)Landroid/content/ComponentName;
    .registers 7
    .param p1    # Landroid/content/Intent;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 2868
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/content/pm/PackageManager;->queryIntentServices(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object p0

    const/4 v1, 0x0

    if-nez p0, :cond_f

    return-object v1

    .line 2873
    :cond_f
    :goto_f
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_60

    .line 2874
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/ResolveInfo;

    .line 2875
    iget-object v3, v2, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    iget-object v3, v3, Landroid/content/pm/ServiceInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v3, v3, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit8 v3, v3, 0x1

    if-nez v3, :cond_26

    goto :goto_36

    .line 2878
    :cond_26
    new-instance v3, Landroid/content/ComponentName;

    iget-object v2, v2, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    iget-object v4, v2, Landroid/content/pm/ServiceInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v4, v4, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    iget-object v2, v2, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    invoke-direct {v3, v4, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    if-nez v1, :cond_39

    move-object v1, v3

    :goto_36
    add-int/lit8 v0, v0, 0x1

    goto :goto_f

    .line 2882
    :cond_39
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Multiple system services handle "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ": "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_60
    return-object v1
.end method

.method private sendBluetoothOffCallback()V
    .registers 8

    .line 1536
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCallbacks:Landroid/os/RemoteCallbackList;

    monitor-enter v0

    .line 1538
    :try_start_3
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v1

    .line 1539
    sget-object v2, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Broadcasting onBluetoothOff() to "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " receivers."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_24
    .catchall {:try_start_3 .. :try_end_24} :catchall_33

    const/4 v2, 0x0

    :goto_25
    if-ge v2, v1, :cond_4f

    .line 1542
    :try_start_27
    iget-object v3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v3, v2}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v3

    check-cast v3, Landroid/bluetooth/IBluetoothManagerCallback;

    invoke-interface {v3}, Landroid/bluetooth/IBluetoothManagerCallback;->onBluetoothOff()V
    :try_end_32
    .catch Landroid/os/RemoteException; {:try_start_27 .. :try_end_32} :catch_35
    .catchall {:try_start_27 .. :try_end_32} :catchall_33

    goto :goto_4c

    :catchall_33
    move-exception v1

    goto :goto_58

    :catch_35
    move-exception v3

    .line 1544
    :try_start_36
    sget-object v4, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Unable to call onBluetoothOff() on callback #"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5, v3}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_4c
    .catchall {:try_start_36 .. :try_end_4c} :catchall_33

    :goto_4c
    add-int/lit8 v2, v2, 0x1

    goto :goto_25

    .line 1548
    :cond_4f
    :try_start_4f
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {p0}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 1550
    monitor-exit v0

    return-void

    :catchall_56
    move-exception p0

    goto :goto_5e

    .line 1548
    :goto_58
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {p0}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 1549
    throw v1

    .line 1550
    :goto_5e
    monitor-exit v0
    :try_end_5f
    .catchall {:try_start_4f .. :try_end_5f} :catchall_56

    throw p0
.end method

.method private sendBluetoothOnCallback()V
    .registers 8

    .line 1518
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCallbacks:Landroid/os/RemoteCallbackList;

    monitor-enter v0

    .line 1520
    :try_start_3
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v1

    .line 1521
    sget-object v2, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Broadcasting onBluetoothOn() to "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " receivers."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_24
    .catchall {:try_start_3 .. :try_end_24} :catchall_33

    const/4 v2, 0x0

    :goto_25
    if-ge v2, v1, :cond_4f

    .line 1524
    :try_start_27
    iget-object v3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v3, v2}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v3

    check-cast v3, Landroid/bluetooth/IBluetoothManagerCallback;

    invoke-interface {v3}, Landroid/bluetooth/IBluetoothManagerCallback;->onBluetoothOn()V
    :try_end_32
    .catch Landroid/os/RemoteException; {:try_start_27 .. :try_end_32} :catch_35
    .catchall {:try_start_27 .. :try_end_32} :catchall_33

    goto :goto_4c

    :catchall_33
    move-exception v1

    goto :goto_58

    :catch_35
    move-exception v3

    .line 1526
    :try_start_36
    sget-object v4, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Unable to call onBluetoothOn() on callback #"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5, v3}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_4c
    .catchall {:try_start_36 .. :try_end_4c} :catchall_33

    :goto_4c
    add-int/lit8 v2, v2, 0x1

    goto :goto_25

    .line 1530
    :cond_4f
    :try_start_4f
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {p0}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 1532
    monitor-exit v0

    return-void

    :catchall_56
    move-exception p0

    goto :goto_5e

    .line 1530
    :goto_58
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {p0}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 1531
    throw v1

    .line 1532
    :goto_5e
    monitor-exit v0
    :try_end_5f
    .catchall {:try_start_4f .. :try_end_5f} :catchall_56

    throw p0
.end method

.method private sendBluetoothServiceDownCallback()V
    .registers 8

    .line 1578
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCallbacks:Landroid/os/RemoteCallbackList;

    monitor-enter v0

    .line 1580
    :try_start_3
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v1

    .line 1581
    sget-object v2, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "sendBluetoothServiceDownCallback(): to "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " receivers"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_24
    .catchall {:try_start_3 .. :try_end_24} :catchall_33

    const/4 v2, 0x0

    :goto_25
    if-ge v2, v1, :cond_4f

    .line 1584
    :try_start_27
    iget-object v3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v3, v2}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v3

    check-cast v3, Landroid/bluetooth/IBluetoothManagerCallback;

    invoke-interface {v3}, Landroid/bluetooth/IBluetoothManagerCallback;->onBluetoothServiceDown()V
    :try_end_32
    .catch Landroid/os/RemoteException; {:try_start_27 .. :try_end_32} :catch_35
    .catchall {:try_start_27 .. :try_end_32} :catchall_33

    goto :goto_4c

    :catchall_33
    move-exception v1

    goto :goto_58

    :catch_35
    move-exception v3

    .line 1586
    :try_start_36
    sget-object v4, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Unable to call onBluetoothServiceDown() on callback #"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5, v3}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_4c
    .catchall {:try_start_36 .. :try_end_4c} :catchall_33

    :goto_4c
    add-int/lit8 v2, v2, 0x1

    goto :goto_25

    .line 1590
    :cond_4f
    :try_start_4f
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {p0}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 1592
    monitor-exit v0

    return-void

    :catchall_56
    move-exception p0

    goto :goto_5e

    .line 1590
    :goto_58
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {p0}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 1591
    throw v1

    .line 1592
    :goto_5e
    monitor-exit v0
    :try_end_5f
    .catchall {:try_start_4f .. :try_end_5f} :catchall_56

    throw p0
.end method

.method private sendBluetoothServiceUpCallback()V
    .registers 8

    .line 1555
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCallbacks:Landroid/os/RemoteCallbackList;

    monitor-enter v0

    .line 1556
    :try_start_3
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->lock()V
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_6e

    .line 1558
    :try_start_c
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v1

    .line 1559
    sget-object v2, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "sendBluetoothServiceUpCallback(): to "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " receivers"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2d
    .catchall {:try_start_c .. :try_end_2d} :catchall_42

    const/4 v2, 0x0

    :goto_2e
    if-ge v2, v1, :cond_5e

    .line 1562
    :try_start_30
    iget-object v3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCallbacks:Landroid/os/RemoteCallbackList;

    .line 1563
    invoke-virtual {v3, v2}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v3

    check-cast v3, Landroid/bluetooth/IBluetoothManagerCallback;

    iget-object v4, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    .line 1564
    invoke-virtual {v4}, Lcom/android/server/bluetooth/AdapterBinder;->getAdapterBinder()Landroid/bluetooth/IBluetooth;

    move-result-object v4

    invoke-interface {v3, v4}, Landroid/bluetooth/IBluetoothManagerCallback;->onBluetoothServiceUp(Landroid/bluetooth/IBluetooth;)V
    :try_end_41
    .catch Landroid/os/RemoteException; {:try_start_30 .. :try_end_41} :catch_44
    .catchall {:try_start_30 .. :try_end_41} :catchall_42

    goto :goto_5b

    :catchall_42
    move-exception v1

    goto :goto_70

    :catch_44
    move-exception v3

    .line 1566
    :try_start_45
    sget-object v4, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Unable to call onBluetoothServiceUp() on callback #"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5, v3}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_5b
    .catchall {:try_start_45 .. :try_end_5b} :catchall_42

    :goto_5b
    add-int/lit8 v2, v2, 0x1

    goto :goto_2e

    .line 1570
    :cond_5e
    :try_start_5e
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 1571
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    .line 1573
    monitor-exit v0

    return-void

    :catchall_6e
    move-exception p0

    goto :goto_7f

    .line 1570
    :goto_70
    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 1571
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    .line 1572
    throw v1

    .line 1573
    :goto_7f
    monitor-exit v0
    :try_end_80
    .catchall {:try_start_5e .. :try_end_80} :catchall_6e

    throw p0
.end method

.method private sendBrEdrDownCallback()V
    .registers 4
    .annotation build Landroid/annotation/RequiresPermission;
        allOf = {
            "android.permission.BLUETOOTH_CONNECT",
            "android.permission.BLUETOOTH_PRIVILEGED"
        }
    .end annotation

    .line 1291
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->lock()V

    .line 1293
    :try_start_9
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    if-nez v0, :cond_22

    .line 1294
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v1, "sendBrEdrDownCallback: mAdapter is null"

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_14} :catch_20
    .catchall {:try_start_9 .. :try_end_14} :catchall_1e

    .line 1309
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    return-void

    :catchall_1e
    move-exception v0

    goto :goto_64

    :catch_20
    move-exception v0

    goto :goto_5b

    .line 1298
    :cond_22
    :try_start_22
    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isBleAppPresent()Z

    move-result v0

    if-eqz v0, :cond_3f

    iget-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mIsUserSwitch:Z

    if-nez v0, :cond_3f

    .line 1300
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v1, "sendBrEdrDownCallback: Staying in BLE_ON"

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1301
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/bluetooth/AdapterBinder;->unregAllGattClient(Landroid/content/AttributionSource;)V

    goto :goto_51

    .line 1303
    :cond_3f
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v1, "sendBrEdrDownCallback: Stopping ble"

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1304
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/bluetooth/AdapterBinder;->stopBle(Landroid/content/AttributionSource;)V
    :try_end_51
    .catch Landroid/os/RemoteException; {:try_start_22 .. :try_end_51} :catch_20
    .catchall {:try_start_22 .. :try_end_51} :catchall_1e

    .line 1309
    :goto_51
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    goto :goto_63

    .line 1307
    :goto_5b
    :try_start_5b
    sget-object v1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v2, "sendBrEdrDownCallback: Call to mAdapter failed."

    invoke-static {v1, v2, v0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_62
    .catchall {:try_start_5b .. :try_end_62} :catchall_1e

    goto :goto_51

    :goto_63
    return-void

    .line 1309
    :goto_64
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    .line 1310
    throw v0
.end method

.method private sendDisableMsg(ILjava/lang/String;)V
    .registers 5

    .line 2459
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    const/4 v0, 0x0

    .line 2460
    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->addActiveLog(ILjava/lang/String;Z)V

    return-void
.end method

.method private sendEnableMsg(ZILjava/lang/String;)V
    .registers 5

    const/4 v0, 0x0

    .line 2464
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendEnableMsg(ZILjava/lang/String;Z)V

    return-void
.end method

.method private sendEnableMsg(ZILjava/lang/String;Z)V
    .registers 7

    .line 2468
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1, p1, p4}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    .line 2469
    invoke-direct {p0, p2, p3, v1}, Lcom/android/server/bluetooth/BluetoothManagerService;->addActiveLog(ILjava/lang/String;Z)V

    .line 2470
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mLastEnabledTime:J

    return-void
.end method

.method private shouldBluetoothBeOn(Z)Z
    .registers 4

    .line 662
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isBluetoothPersistedStateOn()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_f

    .line 663
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string p1, "shouldBluetoothBeOn: User want BT off."

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_f
    if-eqz p1, :cond_19

    .line 668
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string p1, "shouldBluetoothBeOn: BT should be off as satellite mode is on."

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 672
    :cond_19
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isAirplaneModeOn()Z

    move-result p1

    if-eqz p1, :cond_2d

    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isBluetoothPersistedStateOnAirplane()Z

    move-result p0

    if-eqz p0, :cond_2d

    .line 673
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string p1, "shouldBluetoothBeOn: BT should be off as airplaneMode is on."

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 677
    :cond_2d
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string p1, "shouldBluetoothBeOn: BT should be on."

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x1

    return p0
.end method

.method private storeNameAndAddress(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    if-eqz p1, :cond_2f

    .line 961
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContentResolver:Landroid/content/ContentResolver;

    const-string v1, "bluetooth_name"

    invoke-static {v0, v1, p1}, Landroid/provider/Settings$Secure;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 962
    iput-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mName:Ljava/lang/String;

    goto :goto_2f

    .line 964
    :cond_f
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Failed to store name="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ". Name is still "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mName:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2f
    :goto_2f
    if-eqz p2, :cond_5e

    .line 969
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContentResolver:Landroid/content/ContentResolver;

    const-string v0, "bluetooth_address"

    invoke-static {p1, v0, p2}, Landroid/provider/Settings$Secure;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3e

    .line 971
    iput-object p2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAddress:Ljava/lang/String;

    goto :goto_5e

    .line 973
    :cond_3e
    sget-object p1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Failed to store address="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ". Address is still "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAddress:Ljava/lang/String;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 977
    :cond_5e
    :goto_5e
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mName:Ljava/lang/String;

    if-eqz p1, :cond_6e

    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAddress:Ljava/lang/String;

    if-eqz p1, :cond_6e

    .line 978
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContentResolver:Landroid/content/ContentResolver;

    const-string p2, "bluetooth_addr_valid"

    const/4 v0, 0x1

    invoke-static {p1, p2, v0}, Landroid/provider/Settings$Secure;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 980
    :cond_6e
    sget-boolean p1, Lcom/android/server/bluetooth/BluetoothManagerService;->VDBG:Z

    if-eqz p1, :cond_94

    .line 981
    sget-object p1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "storeNameAndAddress: Name="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mName:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", Address="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAddress:Ljava/lang/String;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_94
    return-void
.end method

.method static timeToLog(J)Ljava/lang/String;
    .registers 4

    .line 244
    const-string v0, "MM-dd HH:mm:ss.SSS"

    invoke-static {v0}, Ljava/time/format/DateTimeFormatter;->ofPattern(Ljava/lang/String;)Ljava/time/format/DateTimeFormatter;

    move-result-object v0

    .line 245
    invoke-static {}, Ljava/time/ZoneId;->systemDefault()Ljava/time/ZoneId;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/time/format/DateTimeFormatter;->withZone(Ljava/time/ZoneId;)Ljava/time/format/DateTimeFormatter;

    move-result-object v0

    .line 246
    invoke-static {p0, p1}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/time/format/DateTimeFormatter;->format(Ljava/time/temporal/TemporalAccessor;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private updateBleAppCount(Landroid/os/IBinder;ZLjava/lang/String;)I
    .registers 7

    .line 1134
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateBleAppCount("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1135
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBleApps:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/bluetooth/BluetoothManagerService$ClientDeathRecipient;

    const/4 v2, 0x0

    if-nez v1, :cond_71

    if-eqz p2, :cond_71

    .line 1137
    new-instance p2, Lcom/android/server/bluetooth/BluetoothManagerService$ClientDeathRecipient;

    invoke-direct {p2, p0, p3}, Lcom/android/server/bluetooth/BluetoothManagerService$ClientDeathRecipient;-><init>(Lcom/android/server/bluetooth/BluetoothManagerService;Ljava/lang/String;)V

    .line 1139
    :try_start_36
    invoke-interface {p1, p2, v2}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_39
    .catch Landroid/os/RemoteException; {:try_start_36 .. :try_end_39} :catch_55

    .line 1143
    iget-object p3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBleApps:Ljava/util/Map;

    invoke-interface {p3, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1144
    sget-object p1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, " linkToDeath"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_93

    .line 1141
    :catch_55
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "BLE app ("

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ") already dead!"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_71
    if-nez p2, :cond_93

    if-eqz v1, :cond_93

    .line 1147
    invoke-interface {p1, v1, v2}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    .line 1148
    iget-object p2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBleApps:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1149
    sget-object p1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, " unlinkToDeath"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1151
    :cond_93
    :goto_93
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBleApps:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result p0

    .line 1152
    sget-object p1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, " Number of BLE app registered: appCount="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return p0
.end method

.method private updateOppLauncherComponentState(Landroid/os/UserHandle;Z)V
    .registers 19

    move-object/from16 v0, p0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz p2, :cond_8

    const/4 v3, 0x2

    goto :goto_1d

    .line 2613
    :cond_8
    :try_start_8
    invoke-static {}, Lcom/android/bluetooth/x/android/sysprop/BluetoothProperties;->isProfileOppEnabled()Ljava/util/Optional;

    move-result-object v3

    sget-object v4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v3, v4}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_1c

    move v3, v2

    goto :goto_1d

    :cond_1c
    move v3, v1

    .line 2621
    :goto_1d
    const-string v4, "com.android.bluetooth.opp.BluetoothOppLauncherActivity"

    const-string v5, "com.android.bluetooth.opp.BluetoothOppBtEnableActivity"

    const-string v6, "com.android.bluetooth.opp.BluetoothOppBtEnablingActivity"

    const-string v7, "com.android.bluetooth.opp.BluetoothOppBtErrorActivity"

    .line 2622
    invoke-static {v4, v5, v6, v7}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    .line 2630
    iget-object v5, v0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v5

    .line 2631
    iget-object v0, v0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    move-object/from16 v6, p1

    .line 2632
    invoke-virtual {v0, v6, v1}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v6

    const/16 v0, 0x3ea

    .line 2633
    invoke-virtual {v5, v0}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object v7

    .line 2634
    array-length v8, v7

    move v9, v1

    :goto_43
    if-ge v9, v8, :cond_e7

    aget-object v0, v7, v9

    .line 2635
    sget-object v10, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Searching package "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Lcom/android/server/bluetooth/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5d
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_5d} :catch_ad

    const-wide/32 v10, 0x402201

    .line 2641
    :try_start_60
    invoke-static {v10, v11}, Landroid/content/pm/PackageManager$PackageInfoFlags;->of(J)Landroid/content/pm/PackageManager$PackageInfoFlags;

    move-result-object v10

    .line 2639
    invoke-virtual {v5, v0, v10}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;Landroid/content/pm/PackageManager$PackageInfoFlags;)Landroid/content/pm/PackageInfo;

    move-result-object v10
    :try_end_68
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_60 .. :try_end_68} :catch_cc
    .catch Ljava/lang/Exception; {:try_start_60 .. :try_end_68} :catch_b4

    .line 2654
    :try_start_68
    iget-object v10, v10, Landroid/content/pm/PackageInfo;->activities:[Landroid/content/pm/ActivityInfo;

    if-nez v10, :cond_6e

    goto/16 :goto_e2

    .line 2657
    :cond_6e
    array-length v11, v10

    move v12, v1

    :goto_70
    if-ge v12, v11, :cond_e2

    aget-object v13, v10, v12

    .line 2658
    sget-object v14, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Checking activity "

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v13, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v14, v1}, Lcom/android/server/bluetooth/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 2659
    iget-object v1, v13, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-interface {v4, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b0

    .line 2660
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_98
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_af

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 2661
    new-instance v5, Landroid/content/ComponentName;

    invoke-direct {v5, v0, v4}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v6, v5, v3, v2}, Landroid/content/pm/PackageManager;->setComponentEnabledSetting(Landroid/content/ComponentName;II)V

    goto :goto_98

    :catch_ad
    move-exception v0

    goto :goto_ef

    :cond_af
    return-void

    :cond_b0
    add-int/lit8 v12, v12, 0x1

    const/4 v1, 0x0

    goto :goto_70

    :catch_b4
    move-exception v0

    .line 2651
    sget-object v1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Error while loading package"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_e2

    .line 2648
    :catch_cc
    sget-object v1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Could not find package "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_e2
    :goto_e2
    add-int/lit8 v9, v9, 0x1

    const/4 v1, 0x0

    goto/16 :goto_43

    .line 2671
    :cond_e7
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v1, "Cannot toggle Bluetooth OPP activities, could not find them in any package"

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_ee
    .catch Ljava/lang/Exception; {:try_start_68 .. :try_end_ee} :catch_ad

    goto :goto_105

    .line 2675
    :goto_ef
    sget-object v1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "updateOppLauncherComponentState failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_105
    return-void
.end method

.method private varargs waitForState([I)Z
    .registers 3

    .line 2455
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->getSyncTimeout()Ljava/time/Duration;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lcom/android/server/bluetooth/BluetoothAdapterState;->waitForState(Ljava/time/Duration;[I)Z

    move-result p0

    return p0
.end method

.method private writeToNode(Ljava/lang/String;)V
    .registers 4

    .line 323
    :try_start_0
    new-instance p0, Ljava/io/File;

    const-string v0, "/proc/driver/bt_dbg"

    invoke-direct {p0, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_7} :catch_14

    const/4 v0, 0x0

    .line 326
    :try_start_8
    new-instance v1, Ljava/io/FileWriter;

    invoke-direct {v1, p0}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_d} :catch_1e
    .catchall {:try_start_8 .. :try_end_d} :catchall_1c

    .line 327
    :try_start_d
    invoke-virtual {v1, p1}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V
    :try_end_10
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_10} :catch_19
    .catchall {:try_start_d .. :try_end_10} :catchall_16

    .line 333
    :try_start_10
    invoke-virtual {v1}, Ljava/io/FileWriter;->close()V
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_13} :catch_14

    goto :goto_3f

    :catch_14
    move-exception p0

    goto :goto_35

    :catchall_16
    move-exception p0

    move-object v0, v1

    goto :goto_2f

    :catch_19
    move-exception p0

    move-object v0, v1

    goto :goto_1f

    :catchall_1c
    move-exception p0

    goto :goto_2f

    :catch_1e
    move-exception p0

    .line 329
    :goto_1f
    :try_start_1f
    sget-object p1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v1, "IOException"

    invoke-static {p1, v1}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 330
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V
    :try_end_29
    .catchall {:try_start_1f .. :try_end_29} :catchall_1c

    if-eqz v0, :cond_3f

    .line 333
    :try_start_2b
    invoke-virtual {v0}, Ljava/io/FileWriter;->close()V

    goto :goto_3f

    :goto_2f
    if-eqz v0, :cond_34

    invoke-virtual {v0}, Ljava/io/FileWriter;->close()V

    .line 335
    :cond_34
    throw p0
    :try_end_35
    .catch Ljava/lang/Exception; {:try_start_2b .. :try_end_35} :catch_14

    .line 337
    :goto_35
    sget-object p1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v0, "Exception"

    invoke-static {p1, v0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 338
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_3f
    :goto_3f
    return-void
.end method


# virtual methods
.method disable(Ljava/lang/String;Z)Z
    .registers 9

    .line 1378
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "disable("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, "):"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " mAdapter="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " isBinding="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1382
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isBinding()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " mState="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1378
    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1385
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mReceiver:Landroid/content/BroadcastReceiver;

    monitor-enter v0

    .line 1386
    :try_start_46
    iget-boolean v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mUseNewAirplaneMode:Z

    const/4 v2, 0x0

    if-nez v1, :cond_53

    .line 1387
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBluetoothAirplaneModeListener:Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;

    invoke-virtual {v1, v2}, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->notifyUserToggledBluetooth(Z)V

    goto :goto_61

    :catchall_51
    move-exception p0

    goto :goto_73

    .line 1390
    :cond_53
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v3
    :try_end_57
    .catchall {:try_start_46 .. :try_end_57} :catchall_51

    .line 1392
    :try_start_57
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContentResolver:Landroid/content/ContentResolver;

    iget-object v5, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCurrentUserContext:Landroid/content/Context;

    invoke-static {v1, v5, v2}, Lcom/android/server/bluetooth/airplane/AirplaneModeListener;->notifyUserToggledBluetooth(Landroid/content/ContentResolver;Landroid/content/Context;Z)V
    :try_end_5e
    .catchall {:try_start_57 .. :try_end_5e} :catchall_6e

    .line 1395
    :try_start_5e
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    :goto_61
    if-eqz p2, :cond_66

    .line 1400
    invoke-direct {p0, v2}, Lcom/android/server/bluetooth/BluetoothManagerService;->persistBluetoothSetting(I)V

    .line 1402
    :cond_66
    iput-boolean v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnableExternal:Z

    const/4 p2, 0x1

    .line 1403
    invoke-direct {p0, p2, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendDisableMsg(ILjava/lang/String;)V

    .line 1405
    monitor-exit v0

    return p2

    :catchall_6e
    move-exception p0

    .line 1395
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1396
    throw p0

    .line 1405
    :goto_73
    monitor-exit v0
    :try_end_74
    .catchall {:try_start_5e .. :try_end_74} :catchall_51

    throw p0
.end method

.method disableBle(Ljava/lang/String;Landroid/os/IBinder;)Z
    .registers 7

    .line 1198
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "disableBle("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "):"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " mAdapter="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " isBinding="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1202
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isBinding()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " mState="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1198
    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1205
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isSatelliteModeOn()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_50

    .line 1206
    const-string p0, "disableBle: not disabling - satellite mode is on."

    invoke-static {v0, p0}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 1210
    :cond_50
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    const/16 v3, 0xa

    filled-new-array {v3}, [I

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/android/server/bluetooth/BluetoothAdapterState;->oneOf([I)Z

    move-result v1

    if-eqz v1, :cond_64

    .line 1211
    const-string p0, "disableBle: Already disabled"

    invoke-static {v0, p0}, Lcom/android/server/bluetooth/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 1215
    :cond_64
    invoke-direct {p0, p2, v2, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->updateBleAppCount(Landroid/os/IBinder;ZLjava/lang/String;)I

    .line 1217
    iget-object p2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    const/16 v0, 0xf

    filled-new-array {v0}, [I

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/android/server/bluetooth/BluetoothAdapterState;->oneOf([I)Z

    move-result p2

    const/4 v0, 0x1

    if-eqz p2, :cond_8d

    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isBleAppPresent()Z

    move-result p2

    if-nez p2, :cond_8d

    .line 1218
    iget-boolean p2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnable:Z

    if-eqz p2, :cond_83

    .line 1219
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->disableBleScanMode()V

    .line 1221
    :cond_83
    iget-boolean p2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnableExternal:Z

    if-nez p2, :cond_8d

    .line 1222
    invoke-direct {p0, v0, p1, v2}, Lcom/android/server/bluetooth/BluetoothManagerService;->addActiveLog(ILjava/lang/String;Z)V

    .line 1226
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendBrEdrDownCallback()V

    :cond_8d
    return v0
.end method

.method doBind(Landroid/content/Intent;Landroid/content/ServiceConnection;ILandroid/os/UserHandle;)Z
    .registers 6

    .line 2346
    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->resolveSystemService(Landroid/content/Intent;)Landroid/content/ComponentName;

    move-result-object v0

    .line 2347
    invoke-virtual {p1, v0}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    if-eqz v0, :cond_14

    .line 2348
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/content/Context;->bindServiceAsUser(Landroid/content/Intent;Landroid/content/ServiceConnection;ILandroid/os/UserHandle;)Z

    move-result p0

    if-nez p0, :cond_12

    goto :goto_14

    :cond_12
    const/4 p0, 0x1

    return p0

    .line 2349
    :cond_14
    :goto_14
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Fail to bind to: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0
.end method

.method dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 20

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    .line 2684
    array-length v3, v2

    const/4 v4, 0x0

    if-lez v3, :cond_18

    aget-object v3, v2, v4

    const-string v5, "--proto"

    invoke-virtual {v3, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_18

    .line 2685
    invoke-direct/range {p0 .. p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->dumpProto(Ljava/io/FileDescriptor;)V

    return-void

    .line 2690
    :cond_18
    const-string v3, "Bluetooth Status"

    invoke-virtual {v1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2691
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "  enabled: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p0 .. p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isEnabled()Z

    move-result v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2692
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "  state: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2693
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "  address: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAddress:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2694
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "  name: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v0, Lcom/android/server/bluetooth/BluetoothManagerService;->mName:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2695
    iget-boolean v3, v0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnable:Z

    if-eqz v3, :cond_c9

    .line 2696
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    iget-wide v7, v0, Lcom/android/server/bluetooth/BluetoothManagerService;->mLastEnabledTime:J

    sub-long/2addr v5, v7

    .line 2697
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-wide/32 v7, 0x36ee80

    div-long v7, v5, v7

    long-to-int v7, v7

    .line 2701
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const-wide/32 v8, 0xea60

    div-long v8, v5, v8

    const-wide/16 v10, 0x3c

    rem-long/2addr v8, v10

    long-to-int v8, v8

    .line 2702
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const-wide/16 v12, 0x3e8

    div-long v14, v5, v12

    rem-long/2addr v14, v10

    long-to-int v9, v14

    .line 2703
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    rem-long/2addr v5, v12

    long-to-int v5, v5

    .line 2704
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v7, v8, v9, v5}, [Ljava/lang/Object;

    move-result-object v5

    .line 2698
    const-string v6, "%02d:%02d:%02d.%03d"

    invoke-static {v3, v6, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 2705
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "  time since enabled: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2708
    :cond_c9
    iget-object v3, v0, Lcom/android/server/bluetooth/BluetoothManagerService;->mActiveLogs:Ljava/util/LinkedList;

    invoke-virtual {v3}, Ljava/util/LinkedList;->size()I

    move-result v3

    const-string v5, "  "

    if-nez v3, :cond_d9

    .line 2709
    const-string v3, "\nBluetooth never enabled!"

    invoke-virtual {v1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_103

    .line 2711
    :cond_d9
    const-string v3, "\nEnable log:"

    invoke-virtual {v1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2712
    iget-object v3, v0, Lcom/android/server/bluetooth/BluetoothManagerService;->mActiveLogs:Ljava/util/LinkedList;

    invoke-virtual {v3}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_e4
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_103

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/server/bluetooth/BluetoothManagerService$ActiveLog;

    .line 2713
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_e4

    .line 2717
    :cond_103
    :goto_103
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\nBluetooth crashed "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCrashes:I

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " time"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCrashes:I

    const-string v7, "s"

    const-string v8, ""

    const/4 v9, 0x1

    if-ne v6, v9, :cond_122

    move-object v6, v8

    goto :goto_123

    :cond_122
    move-object v6, v7

    :goto_123
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2718
    iget v3, v0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCrashes:I

    const/16 v6, 0x64

    if-ne v3, v6, :cond_138

    .line 2719
    const-string v3, "(last 100)"

    invoke-virtual {v1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2721
    :cond_138
    iget-object v3, v0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCrashTimestamps:Ljava/util/LinkedList;

    invoke-virtual {v3}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_13e
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_165

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Long;

    .line 2722
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v11

    invoke-static {v11, v12}, Lcom/android/server/bluetooth/BluetoothManagerService;->timeToLog(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_13e

    .line 2725
    :cond_165
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\n"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBleApps:Ljava/util/Map;

    .line 2727
    invoke-interface {v6}, Ljava/util/Map;->size()I

    move-result v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " BLE app"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2729
    iget-object v6, v0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBleApps:Ljava/util/Map;

    invoke-interface {v6}, Ljava/util/Map;->size()I

    move-result v6

    if-ne v6, v9, :cond_186

    move-object v7, v8

    :cond_186
    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " registered"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 2725
    invoke-virtual {v1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2731
    iget-object v3, v0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBleApps:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_19f
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1c2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/server/bluetooth/BluetoothManagerService$ClientDeathRecipient;

    .line 2732
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Lcom/android/server/bluetooth/BluetoothManagerService$ClientDeathRecipient;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_19f

    .line 2735
    :cond_1c2
    const-string v3, "\nBluetoothManagerService:"

    invoke-virtual {v1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2736
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "  mEnable:"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v5, v0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnable:Z

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2737
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "  mQuietEnable:"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v5, v0, Lcom/android/server/bluetooth/BluetoothManagerService;->mQuietEnable:Z

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2738
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "  mEnableExternal:"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v5, v0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnableExternal:Z

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2739
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "  mQuietEnableExternal:"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v5, v0, Lcom/android/server/bluetooth/BluetoothManagerService;->mQuietEnableExternal:Z

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2741
    invoke-virtual {v1, v8}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2742
    invoke-virtual/range {p2 .. p2}, Ljava/io/PrintWriter;->flush()V

    .line 2743
    array-length v3, v2

    if-nez v3, :cond_22e

    .line 2745
    new-array v2, v9, [Ljava/lang/String;

    .line 2746
    const-string v3, "--print"

    aput-object v3, v2, v4

    .line 2750
    :cond_22e
    :try_start_22e
    invoke-direct {v0, v1}, Lcom/android/server/bluetooth/BluetoothManagerService;->dumpBluetoothFlags(Ljava/io/PrintWriter;)V
    :try_end_231
    .catch Ljava/lang/Exception; {:try_start_22e .. :try_end_231} :catch_232

    goto :goto_237

    .line 2752
    :catch_232
    const-string v3, "Exception while dumping Bluetooth Flags"

    invoke-virtual {v1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2755
    :goto_237
    iget-object v0, v0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    if-nez v0, :cond_23e

    .line 2756
    const-string v0, "Bluetooth Service not connected"

    goto :goto_24f

    .line 2759
    :cond_23e
    :try_start_23e
    invoke-virtual {v0}, Lcom/android/server/bluetooth/AdapterBinder;->getAdapterBinder()Landroid/bluetooth/IBluetooth;

    move-result-object v0

    invoke-interface {v0}, Landroid/bluetooth/IBluetooth;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    move-object/from16 v3, p1

    invoke-interface {v0, v3, v2}, Landroid/os/IBinder;->dumpAsync(Ljava/io/FileDescriptor;[Ljava/lang/String;)V
    :try_end_24b
    .catch Landroid/os/RemoteException; {:try_start_23e .. :try_end_24b} :catch_24d

    const/4 v0, 0x0

    goto :goto_24f

    .line 2761
    :catch_24d
    const-string v0, "RemoteException while dumping Bluetooth Service"

    :goto_24f
    if-eqz v0, :cond_254

    .line 2765
    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    :cond_254
    return-void
.end method

.method enable(Ljava/lang/String;)Z
    .registers 9

    .line 1342
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "enable("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "):"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " mAdapter="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " isBinding="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1346
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isBinding()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " mState="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1342
    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1349
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isSatelliteModeOn()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_48

    .line 1350
    const-string p0, "enable: not enabling - satellite mode is on."

    invoke-static {v0, p0}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 1354
    :cond_48
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mReceiver:Landroid/content/BroadcastReceiver;

    monitor-enter v0

    .line 1355
    :try_start_4b
    iput-boolean v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mQuietEnableExternal:Z

    const/4 v1, 0x1

    .line 1356
    iput-boolean v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnableExternal:Z

    .line 1357
    iget-boolean v3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mUseNewAirplaneMode:Z

    if-nez v3, :cond_5c

    .line 1358
    iget-object v3, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBluetoothAirplaneModeListener:Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;

    invoke-virtual {v3, v1}, Lcom/android/server/bluetooth/BluetoothAirplaneModeListener;->notifyUserToggledBluetooth(Z)V

    goto :goto_6a

    :catchall_5a
    move-exception p0

    goto :goto_74

    .line 1361
    :cond_5c
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v3
    :try_end_60
    .catchall {:try_start_4b .. :try_end_60} :catchall_5a

    .line 1363
    :try_start_60
    iget-object v5, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContentResolver:Landroid/content/ContentResolver;

    iget-object v6, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCurrentUserContext:Landroid/content/Context;

    invoke-static {v5, v6, v1}, Lcom/android/server/bluetooth/airplane/AirplaneModeListener;->notifyUserToggledBluetooth(Landroid/content/ContentResolver;Landroid/content/Context;Z)V
    :try_end_67
    .catchall {:try_start_60 .. :try_end_67} :catchall_6f

    .line 1366
    :try_start_67
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1369
    :goto_6a
    invoke-direct {p0, v2, v1, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendEnableMsg(ZILjava/lang/String;)V

    .line 1373
    monitor-exit v0

    return v1

    :catchall_6f
    move-exception p0

    .line 1366
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1367
    throw p0

    .line 1373
    :goto_74
    monitor-exit v0
    :try_end_75
    .catchall {:try_start_67 .. :try_end_75} :catchall_5a

    throw p0
.end method

.method enableBle(Ljava/lang/String;Landroid/os/IBinder;)Z
    .registers 11

    .line 1157
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "enableBle("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "):"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " mAdapter="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " isBinding="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1161
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isBinding()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " mState="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1157
    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1164
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isAirplaneModeOn()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_50

    .line 1165
    const-string p0, "enableBle: not enabling - Airplane mode is on"

    invoke-static {v0, p0}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 1169
    :cond_50
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isSatelliteModeOn()Z

    move-result v1

    if-eqz v1, :cond_5c

    .line 1170
    const-string p0, "enableBle: not enabling - Satellite mode is on."

    invoke-static {v0, p0}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_5c
    const/4 v1, 0x1

    .line 1175
    invoke-direct {p0, p2, v1, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->updateBleAppCount(Landroid/os/IBinder;ZLjava/lang/String;)I

    .line 1177
    iget-object p2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    const/16 v3, 0xd

    const/16 v4, 0xe

    const/16 v5, 0xc

    const/16 v6, 0xf

    const/16 v7, 0xb

    filled-new-array {v5, v6, v7, v3, v4}, [I

    move-result-object v3

    invoke-virtual {p2, v3}, Lcom/android/server/bluetooth/BluetoothAdapterState;->oneOf([I)Z

    move-result p2

    if-eqz p2, :cond_8d

    .line 1183
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "enableBle: Bluetooth is already in state"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/android/server/bluetooth/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 1186
    :cond_8d
    iget-object p2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mReceiver:Landroid/content/BroadcastReceiver;

    monitor-enter p2

    .line 1188
    :try_start_90
    invoke-direct {p0, v2, v1, p1, v1}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendEnableMsg(ZILjava/lang/String;Z)V

    .line 1193
    monitor-exit p2

    return v1

    :catchall_95
    move-exception p0

    monitor-exit p2
    :try_end_97
    .catchall {:try_start_90 .. :try_end_97} :catchall_95

    throw p0
.end method

.method enableNoAutoConnect(Ljava/lang/String;)Z
    .registers 4

    .line 1325
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isSatelliteModeOn()Z

    move-result v0

    if-eqz v0, :cond_23

    .line 1326
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "enableNoAutoConnect("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "): Blocked by satellite mode"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    .line 1330
    :cond_23
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mReceiver:Landroid/content/BroadcastReceiver;

    monitor-enter v0

    const/4 v1, 0x1

    .line 1331
    :try_start_27
    iput-boolean v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mQuietEnableExternal:Z

    .line 1332
    iput-boolean v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnableExternal:Z

    .line 1333
    invoke-direct {p0, v1, v1, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendEnableMsg(ZILjava/lang/String;)V

    .line 1337
    monitor-exit v0

    return v1

    :catchall_30
    move-exception p0

    monitor-exit v0
    :try_end_32
    .catchall {:try_start_27 .. :try_end_32} :catchall_30

    throw p0
.end method

.method getAddress()Ljava/lang/String;
    .registers 4

    .line 1596
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->lock()V

    .line 1598
    :try_start_9
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    if-eqz v0, :cond_25

    .line 1599
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/bluetooth/AdapterBinder;->getAddress(Landroid/content/AttributionSource;)Ljava/lang/String;

    move-result-object v0
    :try_end_17
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_17} :catch_23
    .catchall {:try_start_9 .. :try_end_17} :catchall_21

    .line 1607
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    return-object v0

    :catchall_21
    move-exception v0

    goto :goto_3a

    :catch_23
    move-exception v0

    goto :goto_2f

    :cond_25
    :goto_25
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    goto :goto_37

    .line 1602
    :goto_2f
    :try_start_2f
    sget-object v1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v2, "getAddress(): Unable to retrieve address remotely. Returning cached address"

    invoke-static {v1, v2, v0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_36
    .catchall {:try_start_2f .. :try_end_36} :catchall_21

    goto :goto_25

    .line 1613
    :goto_37
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAddress:Ljava/lang/String;

    return-object p0

    .line 1607
    :goto_3a
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    .line 1608
    throw v0
.end method

.method getBinder()Landroid/bluetooth/IBluetoothManager$Stub;
    .registers 1

    .line 864
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBinder:Lcom/android/server/bluetooth/BluetoothServiceBinder;

    return-object p0
.end method

.method getBtHciSnoopLogMode()I
    .registers 2

    .line 2923
    invoke-static {}, Lcom/android/bluetooth/x/android/sysprop/BluetoothProperties;->snoop_log_mode()Ljava/util/Optional;

    move-result-object p0

    sget-object v0, Lcom/android/bluetooth/x/android/sysprop/BluetoothProperties$snoop_log_mode_values;->DISABLED:Lcom/android/bluetooth/x/android/sysprop/BluetoothProperties$snoop_log_mode_values;

    .line 2924
    invoke-virtual {p0, v0}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/bluetooth/x/android/sysprop/BluetoothProperties$snoop_log_mode_values;

    .line 2925
    sget-object v0, Lcom/android/bluetooth/x/android/sysprop/BluetoothProperties$snoop_log_mode_values;->FILTERED:Lcom/android/bluetooth/x/android/sysprop/BluetoothProperties$snoop_log_mode_values;

    if-ne p0, v0, :cond_12

    const/4 p0, 0x1

    return p0

    .line 2927
    :cond_12
    sget-object v0, Lcom/android/bluetooth/x/android/sysprop/BluetoothProperties$snoop_log_mode_values;->FULL:Lcom/android/bluetooth/x/android/sysprop/BluetoothProperties$snoop_log_mode_values;

    if-ne p0, v0, :cond_18

    const/4 p0, 0x2

    return p0

    :cond_18
    const/4 p0, 0x0

    return p0
.end method

.method getCurrentUserContext()Landroid/content/Context;
    .registers 1

    .line 1073
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCurrentUserContext:Landroid/content/Context;

    return-object p0
.end method

.method getName()Ljava/lang/String;
    .registers 4

    .line 1617
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->lock()V

    .line 1619
    :try_start_9
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    if-eqz v0, :cond_25

    .line 1620
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/bluetooth/AdapterBinder;->getName(Landroid/content/AttributionSource;)Ljava/lang/String;

    move-result-object v0
    :try_end_17
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_17} :catch_23
    .catchall {:try_start_9 .. :try_end_17} :catchall_21

    .line 1625
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    return-object v0

    :catchall_21
    move-exception v0

    goto :goto_3a

    :catch_23
    move-exception v0

    goto :goto_2f

    :cond_25
    :goto_25
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    goto :goto_37

    .line 1623
    :goto_2f
    :try_start_2f
    sget-object v1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v2, "getName(): Unable to retrieve name remotely. Returning cached name"

    invoke-static {v1, v2, v0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_36
    .catchall {:try_start_2f .. :try_end_36} :catchall_21

    goto :goto_25

    .line 1631
    :goto_37
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mName:Ljava/lang/String;

    return-object p0

    .line 1625
    :goto_3a
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    .line 1626
    throw v0
.end method

.method getState()I
    .registers 1

    .line 1027
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothAdapterState;->get()I

    move-result p0

    return p0
.end method

.method handleOnBootPhase(Landroid/os/UserHandle;)V
    .registers 4

    .line 1438
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    new-instance v1, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda14;

    invoke-direct {v1, p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda14;-><init>(Lcom/android/server/bluetooth/BluetoothManagerService;Landroid/os/UserHandle;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method handleOnUnlockUser(Landroid/os/UserHandle;)V
    .registers 5

    .line 1513
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleOnUnlockUser("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1514
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    const/16 v0, 0x12d

    invoke-virtual {p0, v0, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method initialize(Landroid/os/UserHandle;)V
    .registers 10
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1443
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    const/4 v1, 0x0

    .line 1445
    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object p1

    const-string v0, "Current User Context cannot be null"

    .line 1444
    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-object v0, p1

    check-cast v0, Landroid/content/Context;

    iput-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCurrentUserContext:Landroid/content/Context;

    .line 1447
    iget-boolean p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mUseNewAirplaneMode:Z

    if-eqz p1, :cond_34

    .line 1448
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mLooper:Landroid/os/Looper;

    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContentResolver:Landroid/content/ContentResolver;

    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    new-instance v3, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda15;

    invoke-direct {v3, p0}, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda15;-><init>(Lcom/android/server/bluetooth/BluetoothManagerService;)V

    new-instance v4, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda16;

    invoke-direct {v4, p0}, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda16;-><init>(Lcom/android/server/bluetooth/BluetoothManagerService;)V

    new-instance v5, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda17;

    invoke-direct {v5, p0}, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda17;-><init>(Lcom/android/server/bluetooth/BluetoothManagerService;)V

    new-instance v6, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda18;

    invoke-direct {v6, p0}, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda18;-><init>(Lcom/android/server/bluetooth/BluetoothManagerService;)V

    sget-object v7, Lkotlin/time/TimeSource$Monotonic;->INSTANCE:Lkotlin/time/TimeSource$Monotonic;

    invoke-static/range {v0 .. v7}, Lcom/android/server/bluetooth/airplane/AirplaneModeListener;->initialize(Landroid/os/Looper;Landroid/content/ContentResolver;Lcom/android/server/bluetooth/BluetoothAdapterState;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/time/TimeSource;)V

    .line 1459
    :cond_34
    iget-boolean p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mUseNewSatelliteMode:Z

    if-eqz p1, :cond_44

    .line 1460
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mLooper:Landroid/os/Looper;

    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContentResolver:Landroid/content/ContentResolver;

    new-instance v1, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda19;

    invoke-direct {v1, p0}, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda19;-><init>(Lcom/android/server/bluetooth/BluetoothManagerService;)V

    invoke-static {p1, v0, v1}, Lcom/android/server/bluetooth/satellite/SatelliteModeListener;->initialize(Landroid/os/Looper;Landroid/content/ContentResolver;Lkotlin/jvm/functions/Function1;)V

    :cond_44
    return-void
.end method

.method public isAdieFail()Z
    .registers 6

    .line 298
    sget-boolean v0, Lcom/android/server/bluetooth/BluetoothManagerService;->VDBG:Z

    const/4 v1, 0x0

    if-nez v0, :cond_d

    .line 299
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v0, "user load, skip a-die check"

    invoke-static {p0, v0}, Lcom/android/server/bluetooth/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 302
    :cond_d
    const-string v0, "vendor.connsys.bt.adie.chipid"

    const-string v2, ""

    invoke-static {v0, v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "0x6639"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_25

    .line 303
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v0, "chip 0x6639 retrun adie pass"

    invoke-static {p0, v0}, Lcom/android/server/bluetooth/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 305
    :cond_25
    invoke-static {v0, v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "0x6653"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_39

    .line 306
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v0, "chip 0x6653 retrun adie pass"

    invoke-static {p0, v0}, Lcom/android/server/bluetooth/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 309
    :cond_39
    const-string v0, "4w2T8M65K5?2af+a ON"

    invoke-direct {p0, v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->writeToNode(Ljava/lang/String;)V

    .line 310
    const-string v0, "0x12 0x00 0x00"

    invoke-direct {p0, v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->writeToNode(Ljava/lang/String;)V

    .line 311
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->readFromNode()Ljava/lang/String;

    move-result-object v0

    .line 312
    const-string v1, "4w2T8M65K5?2af+a OFF"

    if-eqz v0, :cond_55

    .line 313
    invoke-direct {p0, v1}, Lcom/android/server/bluetooth/BluetoothManagerService;->writeToNode(Ljava/lang/String;)V

    .line 314
    const-string p0, "1"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 316
    :cond_55
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v2, "read exception happen return true"

    invoke-static {v0, v2}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 317
    invoke-direct {p0, v1}, Lcom/android/server/bluetooth/BluetoothManagerService;->writeToNode(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0
.end method

.method isAutoOnEnabled()Z
    .registers 2

    .line 2980
    iget-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mDeviceConfigAllowAutoOn:Z

    if-eqz v0, :cond_14

    .line 2983
    new-instance v0, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/bluetooth/BluetoothManagerService;)V

    invoke-direct {p0, v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->postAndWait(Ljava/util/concurrent/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0

    .line 2981
    :cond_14
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "AutoOnFeature is not supported in current config"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method isAutoOnSupported()Z
    .registers 2

    .line 2972
    iget-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mDeviceConfigAllowAutoOn:Z

    if-eqz v0, :cond_17

    new-instance v0, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda13;

    invoke-direct {v0, p0}, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda13;-><init>(Lcom/android/server/bluetooth/BluetoothManagerService;)V

    .line 2973
    invoke-direct {p0, v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->postAndWait(Ljava/util/concurrent/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_17

    const/4 p0, 0x1

    goto :goto_18

    :cond_17
    const/4 p0, 0x0

    :goto_18
    return p0
.end method

.method isBleAppPresent()Z
    .registers 4

    .line 1238
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isBleAppPresent(): Number of BLE app registered: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBleApps:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1239
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBleApps:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result p0

    if-lez p0, :cond_26

    const/4 p0, 0x1

    goto :goto_27

    :cond_26
    const/4 p0, 0x0

    :goto_27
    return p0
.end method

.method isBleScanAlwaysAvailable()Z
    .registers 3

    .line 1056
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isAirplaneModeOn()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    iget-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mEnable:Z

    if-nez v0, :cond_c

    return v1

    .line 1060
    :cond_c
    :try_start_c
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContentResolver:Landroid/content/ContentResolver;

    const-string v0, "ble_scan_always_enabled"

    invoke-static {p0, v0}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result p0
    :try_end_14
    .catch Landroid/provider/Settings$SettingNotFoundException; {:try_start_c .. :try_end_14} :catch_17

    if-eqz p0, :cond_17

    const/4 v1, 0x1

    :catch_17
    :cond_17
    return v1
.end method

.method isEnabled()Z
    .registers 2

    .line 1004
    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->getState()I

    move-result p0

    const/16 v0, 0xc

    if-ne p0, v0, :cond_a

    const/4 p0, 0x1

    goto :goto_b

    :cond_a
    const/4 p0, 0x0

    :goto_b
    return p0
.end method

.method isHearingAidProfileSupported()Z
    .registers 1

    .line 1069
    iget-boolean p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mIsHearingAidProfileSupported:Z

    return p0
.end method

.method isMediaProfileConnected()Z
    .registers 3

    .line 1077
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    if-eqz v0, :cond_20

    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    const/16 v1, 0xc

    filled-new-array {v1}, [I

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/bluetooth/BluetoothAdapterState;->oneOf([I)Z

    move-result v0

    if-nez v0, :cond_13

    goto :goto_20

    .line 1080
    :cond_13
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/android/server/bluetooth/AdapterBinder;->isMediaProfileConnected(Landroid/content/AttributionSource;)Z

    move-result p0

    return p0

    :cond_20
    :goto_20
    const/4 p0, 0x0

    return p0
.end method

.method onAirplaneModeChanged(Z)Lkotlin/Unit;
    .registers 6
    .annotation build Landroid/annotation/RequiresPermission;
        value = "android.permission.BLUETOOTH_PRIVILEGED"
    .end annotation

    .line 538
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    new-instance v1, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/bluetooth/BluetoothManagerService;Z)V

    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->ON_AIRPLANE_MODE_CHANGED_TOKEN:Ljava/lang/Object;

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v1, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;Ljava/lang/Object;J)Z

    .line 546
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method onFactoryReset()Z
    .registers 7

    .line 426
    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->getState()I

    move-result v0

    const/16 v1, 0xe

    const/16 v2, 0xc

    const/16 v3, 0xf

    const/4 v4, 0x0

    if-eq v0, v1, :cond_15

    const/16 v1, 0xb

    if-eq v0, v1, :cond_15

    const/16 v1, 0xd

    if-ne v0, v1, :cond_20

    .line 430
    :cond_15
    filled-new-array {v3, v2}, [I

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->waitForState([I)Z

    move-result v0

    if-nez v0, :cond_20

    return v4

    .line 436
    :cond_20
    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->clearBleApps()V

    .line 437
    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->getState()I

    move-result v0

    .line 438
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->lock()V

    .line 440
    :try_start_30
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;
    :try_end_32
    .catch Landroid/os/RemoteException; {:try_start_30 .. :try_end_32} :catch_63
    .catchall {:try_start_30 .. :try_end_32} :catchall_61

    if-nez v1, :cond_3e

    .line 461
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    return v4

    :cond_3e
    const/4 v1, 0x1

    const/16 v5, 0xa

    if-ne v0, v3, :cond_65

    .line 444
    :try_start_43
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    .line 446
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 444
    invoke-direct {p0, v5, v0, v4}, Lcom/android/server/bluetooth/BluetoothManagerService;->addActiveLog(ILjava/lang/String;Z)V

    .line 448
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/server/bluetooth/AdapterBinder;->stopBle(Landroid/content/AttributionSource;)V
    :try_end_57
    .catch Landroid/os/RemoteException; {:try_start_43 .. :try_end_57} :catch_63
    .catchall {:try_start_43 .. :try_end_57} :catchall_61

    .line 461
    :goto_57
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    return v1

    :catchall_61
    move-exception v0

    goto :goto_8f

    :catch_63
    move-exception v0

    goto :goto_86

    :cond_65
    if-ne v0, v2, :cond_7c

    .line 451
    :try_start_67
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    .line 453
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 451
    invoke-direct {p0, v5, v0, v4}, Lcom/android/server/bluetooth/BluetoothManagerService;->addActiveLog(ILjava/lang/String;Z)V

    .line 455
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/server/bluetooth/AdapterBinder;->disable(Landroid/content/AttributionSource;)V
    :try_end_7b
    .catch Landroid/os/RemoteException; {:try_start_67 .. :try_end_7b} :catch_63
    .catchall {:try_start_67 .. :try_end_7b} :catchall_61

    goto :goto_57

    .line 461
    :cond_7c
    :goto_7c
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    goto :goto_8e

    .line 459
    :goto_86
    :try_start_86
    sget-object v1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v2, "Unable to shutdown Bluetooth"

    invoke-static {v1, v2, v0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_8d
    .catchall {:try_start_86 .. :try_end_8d} :catchall_61

    goto :goto_7c

    :goto_8e
    return v4

    .line 461
    :goto_8f
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    .line 462
    throw v0
.end method

.method onSatelliteModeChanged(Z)Lkotlin/Unit;
    .registers 6
    .annotation build Landroid/annotation/RequiresPermission;
        value = "android.permission.BLUETOOTH_PRIVILEGED"
    .end annotation

    .line 552
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    new-instance v1, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/bluetooth/BluetoothManagerService;Z)V

    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->ON_SATELLITE_MODE_CHANGED_TOKEN:Ljava/lang/Object;

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v1, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;Ljava/lang/Object;J)Z

    .line 560
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method onSwitchUser(Landroid/os/UserHandle;)V
    .registers 6
    .annotation build Landroid/annotation/RequiresPermission;
        value = "android.permission.BLUETOOTH_PRIVILEGED"
    .end annotation

    .line 565
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    new-instance v1, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda7;-><init>(Lcom/android/server/bluetooth/BluetoothManagerService;Landroid/os/UserHandle;)V

    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->ON_SWITCH_USER_TOKEN:Ljava/lang/Object;

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v1, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;Ljava/lang/Object;J)Z

    return-void
.end method

.method public onUserRestrictionsChanged(Landroid/os/UserHandle;)V
    .registers 5

    .line 403
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mUserManager:Landroid/os/UserManager;

    const-string v1, "no_bluetooth"

    .line 404
    invoke-virtual {v0, v1, p1}, Landroid/os/UserManager;->hasUserRestrictionForUser(Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result v0

    .line 407
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mUserManager:Landroid/os/UserManager;

    const-string v2, "no_bluetooth_sharing"

    .line 408
    invoke-virtual {v1, v2, p1}, Landroid/os/UserManager;->hasUserRestrictionForUser(Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result v1

    if-nez v1, :cond_17

    if-eqz v0, :cond_15

    goto :goto_17

    :cond_15
    const/4 v1, 0x0

    goto :goto_18

    :cond_17
    :goto_17
    const/4 v1, 0x1

    .line 413
    :goto_18
    invoke-direct {p0, p1, v1}, Lcom/android/server/bluetooth/BluetoothManagerService;->updateOppLauncherComponentState(Landroid/os/UserHandle;Z)V

    .line 417
    sget-object v1, Landroid/os/UserHandle;->SYSTEM:Landroid/os/UserHandle;

    invoke-virtual {v1, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2f

    if-eqz v0, :cond_2f

    .line 418
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    .line 420
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x3

    .line 418
    invoke-direct {p0, v0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->sendDisableMsg(ILjava/lang/String;)V

    :cond_2f
    return-void
.end method

.method registerAdapter(Landroid/bluetooth/IBluetoothManagerCallback;)Landroid/bluetooth/IBluetooth;
    .registers 4

    .line 986
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCallbacks:Landroid/os/RemoteCallbackList;

    monitor-enter v0

    .line 987
    :try_start_3
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1, p1}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z

    .line 988
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_32

    .line 990
    :try_start_9
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->lock()V

    .line 991
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    if-eqz p1, :cond_1d

    invoke-virtual {p1}, Lcom/android/server/bluetooth/AdapterBinder;->getAdapterBinder()Landroid/bluetooth/IBluetooth;

    move-result-object p1
    :try_end_1a
    .catchall {:try_start_9 .. :try_end_1a} :catchall_1b

    goto :goto_1e

    :catchall_1b
    move-exception p1

    goto :goto_28

    :cond_1d
    const/4 p1, 0x0

    .line 993
    :goto_1e
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    return-object p1

    :goto_28
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    .line 994
    throw p1

    :catchall_32
    move-exception p0

    .line 988
    :try_start_33
    monitor-exit v0
    :try_end_34
    .catchall {:try_start_33 .. :try_end_34} :catchall_32

    throw p0
.end method

.method sendToggleNotification(Ljava/lang/String;)Lkotlin/Unit;
    .registers 4

    .line 523
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.bluetooth.notification.action.SEND_TOGGLE_NOTIFICATION"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 525
    invoke-direct {p0, v0}, Lcom/android/server/bluetooth/BluetoothManagerService;->resolveSystemService(Landroid/content/Intent;)Landroid/content/ComponentName;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 526
    const-string v1, "android.bluetooth.notification.extra.NOTIFICATION_REASON"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 528
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCurrentUserContext:Landroid/content/Context;

    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 529
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method setApmEnhancementState()V
    .registers 3
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1501
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    .line 1502
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "apm_enhancement_enabled"

    const/4 v1, 0x1

    .line 1501
    invoke-static {p0, v0, v1}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    return-void
.end method

.method setAutoOnEnabled(Z)V
    .registers 3

    .line 2987
    iget-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mDeviceConfigAllowAutoOn:Z

    if-eqz v0, :cond_11

    .line 2990
    new-instance v0, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/bluetooth/BluetoothManagerService;Z)V

    .line 2991
    invoke-static {v0}, Ljava/util/concurrent/Executors;->callable(Ljava/lang/Runnable;)Ljava/util/concurrent/Callable;

    move-result-object p1

    .line 2990
    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->postAndWait(Ljava/util/concurrent/Callable;)Ljava/lang/Object;

    return-void

    .line 2988
    :cond_11
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "AutoOnFeature is not supported in current config"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method setBtHciSnoopLogMode(I)I
    .registers 5

    if-eqz p1, :cond_27

    const/4 p0, 0x1

    if-eq p1, p0, :cond_24

    const/4 p0, 0x2

    if-eq p1, p0, :cond_21

    .line 2909
    sget-object p0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setBtHciSnoopLogMode: Not a valid mode:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/16 p0, 0x15

    return p0

    .line 2906
    :cond_21
    sget-object p0, Lcom/android/bluetooth/x/android/sysprop/BluetoothProperties$snoop_log_mode_values;->FULL:Lcom/android/bluetooth/x/android/sysprop/BluetoothProperties$snoop_log_mode_values;

    goto :goto_29

    .line 2903
    :cond_24
    sget-object p0, Lcom/android/bluetooth/x/android/sysprop/BluetoothProperties$snoop_log_mode_values;->FILTERED:Lcom/android/bluetooth/x/android/sysprop/BluetoothProperties$snoop_log_mode_values;

    goto :goto_29

    .line 2900
    :cond_27
    sget-object p0, Lcom/android/bluetooth/x/android/sysprop/BluetoothProperties$snoop_log_mode_values;->DISABLED:Lcom/android/bluetooth/x/android/sysprop/BluetoothProperties$snoop_log_mode_values;

    .line 2913
    :goto_29
    :try_start_29
    invoke-static {p0}, Lcom/android/bluetooth/x/android/sysprop/BluetoothProperties;->snoop_log_mode(Lcom/android/bluetooth/x/android/sysprop/BluetoothProperties$snoop_log_mode_values;)V
    :try_end_2c
    .catch Ljava/lang/RuntimeException; {:try_start_29 .. :try_end_2c} :catch_2e

    const/4 p0, 0x0

    return p0

    :catch_2e
    move-exception p0

    .line 2915
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setBtHciSnoopLogMode: Failed to set mode to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ": "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const p0, 0x7fffffff

    return p0
.end method

.method unbindAndFinish()V
    .registers 4
    .annotation build Landroid/annotation/RequiresPermission;
        value = "android.permission.BLUETOOTH_PRIVILEGED"
    .end annotation

    .line 1411
    sget-object v0, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "unbindAndFinish(): mAdapter="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " isBinding="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isBinding()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1413
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->lock()V

    .line 1415
    :try_start_2d
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    const/16 v1, 0x3c

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 1416
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;
    :try_end_36
    .catchall {:try_start_2d .. :try_end_36} :catchall_44

    if-eqz v0, :cond_5f

    .line 1419
    :try_start_38
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mBluetoothCallback:Landroid/bluetooth/IBluetoothCallback;

    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    .line 1420
    invoke-virtual {v2}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v2

    .line 1419
    invoke-virtual {v0, v1, v2}, Lcom/android/server/bluetooth/AdapterBinder;->unregisterCallback(Landroid/bluetooth/IBluetoothCallback;Landroid/content/AttributionSource;)V
    :try_end_43
    .catch Landroid/os/RemoteException; {:try_start_38 .. :try_end_43} :catch_46
    .catchall {:try_start_38 .. :try_end_43} :catchall_44

    goto :goto_4e

    :catchall_44
    move-exception v0

    goto :goto_69

    :catch_46
    move-exception v0

    .line 1422
    :try_start_47
    sget-object v1, Lcom/android/server/bluetooth/BluetoothManagerService;->TAG:Ljava/lang/String;

    const-string v2, "Unable to unregister BluetoothCallback"

    invoke-static {v1, v2, v0}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_4e
    const/4 v0, 0x0

    .line 1424
    iput-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapter:Lcom/android/server/bluetooth/AdapterBinder;

    .line 1425
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mConnection:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothServiceConnection;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    .line 1426
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mHandler:Lcom/android/server/bluetooth/BluetoothManagerService$BluetoothHandler;

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V
    :try_end_5f
    .catchall {:try_start_47 .. :try_end_5f} :catchall_44

    .line 1429
    :cond_5f
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    return-void

    :goto_69
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mAdapterLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    .line 1430
    throw v0
.end method

.method unregisterAdapter(Landroid/bluetooth/IBluetoothManagerCallback;)V
    .registers 3

    .line 998
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCallbacks:Landroid/os/RemoteCallbackList;

    monitor-enter v0

    .line 999
    :try_start_3
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {p0, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    .line 1000
    monitor-exit v0

    return-void

    :catchall_a
    move-exception p0

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw p0
.end method

.method waitForManagerState(I)Z
    .registers 3

    .line 2451
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService;->mState:Lcom/android/server/bluetooth/BluetoothAdapterState;

    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->getSyncTimeout()Ljava/time/Duration;

    move-result-object v0

    filled-new-array {p1}, [I

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/android/server/bluetooth/BluetoothAdapterState;->waitForState(Ljava/time/Duration;[I)Z

    move-result p0

    return p0
.end method
