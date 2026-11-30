.class public Lcom/android/internal/telephony/satellite/SatelliteController;
.super Landroid/os/Handler;
.source "SatelliteController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;,
        Lcom/android/internal/telephony/satellite/SatelliteController$BTWifiNFCStateReceiver;,
        Lcom/android/internal/telephony/satellite/SatelliteController$UwbAdapterStateCallback;,
        Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteControllerHandlerRequest;,
        Lcom/android/internal/telephony/satellite/SatelliteController$ProvisionSatelliteServiceArgument;,
        Lcom/android/internal/telephony/satellite/SatelliteController$RequestHandleSatelliteAttachRestrictionForCarrierArgument;,
        Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteTransmissionUpdateArgument;
    }
.end annotation


# static fields
.field private static final blacklist DEBUG:Z

.field public static final blacklist DEFAULT_CARRIER_EMERGENCY_CALL_WAIT_FOR_CONNECTION_TIMEOUT_MILLIS:J

.field public static final blacklist INVALID_EMERGENCY_CALL_TO_SATELLITE_HANDOVER_TYPE:I = -0x1

.field public static final blacklist SATELLITE_MODE_ENABLED_FALSE:I = 0x0

.field public static final blacklist SATELLITE_MODE_ENABLED_TRUE:I = 0x1

.field public static final blacklist SATELLITE_SHARED_PREF:Ljava/lang/String; = "satellite_shared_pref"

.field public static final blacklist SATELLITE_SUBSCRIPTION_ID:Ljava/lang/String; = "satellite_subscription_id"

.field public static final blacklist TIMEOUT_TYPE_DEMO_POINTING_ALIGNED_DURATION_MILLIS:I = 0x2

.field public static final blacklist TIMEOUT_TYPE_DEMO_POINTING_NOT_ALIGNED_DURATION_MILLIS:I = 0x3

.field public static final blacklist TIMEOUT_TYPE_WAIT_FOR_SATELLITE_ENABLING_RESPONSE:I = 0x1

.field private static blacklist sInstance:Lcom/android/internal/telephony/satellite/SatelliteController;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private static blacklist sNextSatelliteEnableRequestId:Ljava/util/concurrent/atomic/AtomicLong;


# instance fields
.field private blacklist mBTStateEnabled:Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mRadioStateLock"
        }
    .end annotation
.end field

.field private final blacklist mBTWifiNFCSateReceiver:Lcom/android/internal/telephony/satellite/SatelliteController$BTWifiNFCStateReceiver;

.field private final blacklist mCarrierConfigArray:Landroid/util/SparseArray;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mCarrierConfigArrayLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/os/PersistableBundle;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mCarrierConfigArrayLock:Ljava/lang/Object;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mCarrierConfigChangeListener:Landroid/telephony/CarrierConfigManager$CarrierConfigChangeListener;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mCarrierConfigManager:Landroid/telephony/CarrierConfigManager;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mCarrierRoamingSatelliteControllerStats:Lcom/android/internal/telephony/satellite/metrics/CarrierRoamingSatelliteControllerStats;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mCarrierRoamingSatelliteSessionStatsMap:Ljava/util/Map;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mSatelliteConnectedLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/android/internal/telephony/satellite/metrics/CarrierRoamingSatelliteSessionStats;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mCi:Lcom/android/internal/telephony/CommandsInterface;

.field private final blacklist mConfigDataUpdatedCallback:Lcom/android/internal/telephony/configupdate/ConfigProviderAdaptor$Callback;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mContentResolver:Landroid/content/ContentResolver;

.field private final blacklist mContext:Landroid/content/Context;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mControllerMetricsStats:Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mDSM:Lcom/android/internal/telephony/DeviceStateMonitor;

.field private final blacklist mDatagramController:Lcom/android/internal/telephony/satellite/DatagramController;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mDelayInSendingEventDisplayEmergencyMessage:I

.field private blacklist mDemoPointingAlignedDurationMillis:J

.field private blacklist mDemoPointingNotAlignedDurationMillis:J

.field private blacklist mDeviceRotationLockToBackupAndRestore:Ljava/lang/String;

.field private blacklist mDisableBTOnSatelliteEnabled:Z

.field private blacklist mDisableNFCOnSatelliteEnabled:Z

.field private blacklist mDisableUWBOnSatelliteEnabled:Z

.field private blacklist mDisableWifiOnSatelliteEnabled:Z

.field private blacklist mEnforcedEmergencyCallToSatelliteHandoverType:I

.field private blacklist mEntitlementBarredPlmnListPerCarrier:Landroid/util/SparseArray;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mSupportedSatelliteServicesLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private blacklist mEntitlementPlmnListPerCarrier:Landroid/util/SparseArray;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mSupportedSatelliteServicesLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private final blacklist mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mInitialized:Landroid/util/SparseBooleanArray;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mSatelliteConnectedLock"
        }
    .end annotation
.end field

.field private blacklist mIsDemoModeEnabled:Z

.field private blacklist mIsEmergency:Z

.field private final blacklist mIsModemEnabledReportingNtnSignalStrength:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private blacklist mIsRadioOn:Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mIsRadioOnLock"
        }
    .end annotation
.end field

.field private final blacklist mIsRadioOnLock:Ljava/lang/Object;

.field private final blacklist mIsSatelliteAttachEnabledForCarrierArrayPerSub:Ljava/util/Map;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mIsSatelliteEnabledLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mIsSatelliteEnabled:Ljava/lang/Boolean;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mIsSatelliteEnabledLock"
        }
    .end annotation
.end field

.field private final blacklist mIsSatelliteEnabledLock:Ljava/lang/Object;

.field private blacklist mIsSatelliteSupported:Ljava/lang/Boolean;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mIsSatelliteSupportedLock"
        }
    .end annotation
.end field

.field private final blacklist mIsSatelliteSupportedLock:Ljava/lang/Object;

.field private blacklist mIsSatelliteViaOemProvisioned:Ljava/lang/Boolean;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mSatelliteViaOemProvisionLock"
        }
    .end annotation
.end field

.field private blacklist mLastEmergencyCallTime:J
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation
.end field

.field private final blacklist mLastNotifiedNtnMode:Landroid/util/SparseBooleanArray;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mSatelliteConnectedLock"
        }
    .end annotation
.end field

.field private final blacklist mLastSatelliteDisconnectedTimesMillis:Landroid/util/SparseArray;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mSatelliteConnectedLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mLatestRequestedStateForNtnSignalStrengthReport:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final blacklist mLock:Ljava/lang/Object;

.field private final blacklist mMergedPlmnListPerCarrier:Landroid/util/SparseArray;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mSupportedSatelliteServicesLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private blacklist mNeedsSatellitePointing:Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mNeedsSatellitePointingLock"
        }
    .end annotation
.end field

.field private final blacklist mNeedsSatellitePointingLock:Ljava/lang/Object;

.field private blacklist mNfcStateEnabled:Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mRadioStateLock"
        }
    .end annotation
.end field

.field private blacklist mNtnSignalStrength:Landroid/telephony/satellite/NtnSignalStrength;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mNtnSignalsStrengthLock"
        }
    .end annotation
.end field

.field private final blacklist mNtnSignalStrengthChangedListeners:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Landroid/os/IBinder;",
            "Landroid/telephony/satellite/INtnSignalStrengthCallback;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mNtnSignalsStrengthLock:Ljava/lang/Object;

.field private blacklist mOverriddenIsSatelliteViaOemProvisioned:Ljava/lang/Boolean;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mSatelliteViaOemProvisionLock"
        }
    .end annotation
.end field

.field private blacklist mPersistentLogger:Landroid/telephony/PersistentLogger;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private final blacklist mPointingAppController:Lcom/android/internal/telephony/satellite/PointingAppController;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mProvisionMetricsStats:Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mRadioStateLock:Ljava/lang/Object;

.field private final blacklist mRegisteredForNtnSignalStrengthChanged:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final blacklist mRegisteredForPendingDatagramCountWithSatelliteService:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final blacklist mRegisteredForProvisionStateChangedWithSatelliteService:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final blacklist mRegisteredForSatelliteCapabilitiesChanged:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final blacklist mRegisteredForSatelliteModemStateChangedWithSatelliteService:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final blacklist mRegisteredForSatelliteSupportedStateChanged:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final blacklist mSatModeCapabilitiesForCarrierRoaming:Ljava/util/Map;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mSatelliteConnectedLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field

.field private final blacklist mSatelliteAttachRestrictionForCarrierArray:Ljava/util/Map;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mIsSatelliteEnabledLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field

.field private blacklist mSatelliteCapabilities:Landroid/telephony/satellite/SatelliteCapabilities;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mSatelliteCapabilitiesLock"
        }
    .end annotation
.end field

.field private final blacklist mSatelliteCapabilitiesChangedListeners:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Landroid/os/IBinder;",
            "Landroid/telephony/satellite/ISatelliteCapabilitiesCallback;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mSatelliteCapabilitiesLock:Ljava/lang/Object;

.field private final blacklist mSatelliteConfigUpdateChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;

.field private final blacklist mSatelliteConnectedLock:Ljava/lang/Object;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mSatelliteEmergencyModeDurationMillis:J

.field private blacklist mSatelliteEnabledRequest:Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mSatelliteEnabledRequestLock"
        }
    .end annotation
.end field

.field private final blacklist mSatelliteEnabledRequestLock:Ljava/lang/Object;

.field private blacklist mSatelliteEntitlementStatusPerCarrier:Landroid/util/SparseBooleanArray;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mSupportedSatelliteServicesLock"
        }
    .end annotation
.end field

.field private final blacklist mSatelliteModemInterface:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mSatellitePlmnListFromOverlayConfig:Ljava/util/List;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mSatelliteProvisionCallbacks:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Integer;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field

.field private final blacklist mSatelliteProvisionStateChangedListeners:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Landroid/os/IBinder;",
            "Landroid/telephony/satellite/ISatelliteProvisionStateCallback;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mSatelliteServicesSupportedByCarriers:Ljava/util/Map;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mSupportedSatelliteServicesLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;>;>;"
        }
    .end annotation
.end field

.field protected blacklist mSatelliteSessionController:Lcom/android/internal/telephony/satellite/SatelliteSessionController;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PRIVATE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation
.end field

.field private final blacklist mSatelliteSupportedStateChangedListeners:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Landroid/os/IBinder;",
            "Landroid/telephony/satellite/ISatelliteSupportedStateCallback;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mSatelliteViaOemProvisionLock:Ljava/lang/Object;

.field private blacklist mSessionMetricsStats:Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mSessionProcessingTimeStamp:J

.field private blacklist mSessionStartTimeStamp:J

.field private blacklist mSharedPreferences:Landroid/content/SharedPreferences;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mSupportedSatelliteServicesLock:Ljava/lang/Object;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mUwbAdapterStateCallback:Lcom/android/internal/telephony/satellite/SatelliteController$UwbAdapterStateCallback;

.field private blacklist mUwbStateEnabled:Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mRadioStateLock"
        }
    .end annotation
.end field

.field private blacklist mWaitTimeForSatelliteEnablingResponse:J

.field private blacklist mWaitingForDisableSatelliteModemResponse:Z

.field private blacklist mWaitingForRadioDisabled:Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mSatelliteEnabledRequestLock"
        }
    .end annotation
.end field

.field private blacklist mWaitingForSatelliteModemOff:Z

.field private final blacklist mWasSatelliteConnectedViaCarrier:Landroid/util/SparseBooleanArray;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mSatelliteConnectedLock"
        }
    .end annotation
.end field

.field private blacklist mWifiStateEnabled:Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mRadioStateLock"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic blacklist $r8$lambda$6ItuD7L5uJQzwpNTfq165FefPdo(Lcom/android/internal/telephony/satellite/SatelliteController;)Landroid/content/Intent;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->lambda$showSatelliteSystemNotification$14()Landroid/content/Intent;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$9nwSdB0r0BFtqgS8NlvrzGt0L3k(Lcom/android/internal/telephony/satellite/SatelliteController;Landroid/telephony/satellite/ISatelliteCapabilitiesCallback;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->lambda$handleEventSatelliteCapabilitiesChanged$7(Landroid/telephony/satellite/ISatelliteCapabilitiesCallback;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$BePeRBj1vbZmt1BBWIc_WZFFxO4(Lcom/android/internal/telephony/satellite/SatelliteController;IIII)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/internal/telephony/satellite/SatelliteController;->lambda$new$0(IIII)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$CRuph9OdM5udM32iq680coAS_Gg(Lcom/android/internal/telephony/satellite/SatelliteController;Landroid/telephony/satellite/ISatelliteProvisionStateCallback;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->lambda$handleEventSatelliteProvisionStateChanged$3(Landroid/telephony/satellite/ISatelliteProvisionStateCallback;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$EIAtoAMYJH9keMAf1hLREhMJD0s(Lcom/android/internal/telephony/satellite/SatelliteController;ZLjava/util/List;Landroid/telephony/satellite/ISatelliteSupportedStateCallback;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/internal/telephony/satellite/SatelliteController;->lambda$handleEventSatelliteSupportedStateChanged$8(ZLjava/util/List;Landroid/telephony/satellite/ISatelliteSupportedStateCallback;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$K0WgnrfjG-x0ucOJLLJJgEZq7gg(Landroid/content/Intent;)Landroid/content/Intent;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->lambda$showSatelliteSystemNotification$13(Landroid/content/Intent;)Landroid/content/Intent;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$ZbSUix__sQYtbtIXT3os-ywMmT8(Lcom/android/internal/telephony/satellite/SatelliteController;Ljava/lang/String;)Ljava/util/Optional;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->lambda$showSatelliteSystemNotification$12(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$j0ILPSCZzJcHgPuRUljRl8Y-H_8(Lcom/android/internal/telephony/satellite/SatelliteController;Ljava/lang/Integer;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->lambda$evaluateEnablingSatelliteForCarrier$11(Ljava/lang/Integer;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$knOJ_lo7-Li9fKCpMEUsbFx_qfI(Landroid/util/Pair;)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->lambda$replaceDeviceRotationValue$10(Landroid/util/Pair;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$nFKjl-mtoqxMCyQpYNz2Q-4Hv_A(Lcom/android/internal/telephony/satellite/SatelliteController;Ljava/lang/String;[BI)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/internal/telephony/satellite/SatelliteController;->lambda$provisionSatelliteService$1(Ljava/lang/String;[BI)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$ppPpBK9dNGO2OX3l6lxQqRt9Ras(Lcom/android/internal/telephony/satellite/SatelliteController;Landroid/telephony/satellite/INtnSignalStrengthCallback;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->lambda$handleEventNtnSignalStrengthChanged$5(Landroid/telephony/satellite/INtnSignalStrengthCallback;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$qRbip26Mm7LNyIOMzuO-e5fBhgY(Lcom/android/internal/telephony/satellite/SatelliteController;Landroid/telephony/satellite/SatelliteCapabilities;Ljava/util/List;Landroid/telephony/satellite/ISatelliteCapabilitiesCallback;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/internal/telephony/satellite/SatelliteController;->lambda$handleEventSatelliteCapabilitiesChanged$6(Landroid/telephony/satellite/SatelliteCapabilities;Ljava/util/List;Landroid/telephony/satellite/ISatelliteCapabilitiesCallback;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$ukyCjhy8eJiws9KCyl4eQ6Fg6qE(Lcom/android/internal/telephony/satellite/SatelliteController;Landroid/telephony/satellite/ISatelliteSupportedStateCallback;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->lambda$handleEventSatelliteSupportedStateChanged$9(Landroid/telephony/satellite/ISatelliteSupportedStateCallback;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$vlRKjgHY3YkUij7u5ruvuE4e6c4(Lcom/android/internal/telephony/satellite/SatelliteController;ZLjava/util/List;Landroid/telephony/satellite/ISatelliteProvisionStateCallback;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/internal/telephony/satellite/SatelliteController;->lambda$handleEventSatelliteProvisionStateChanged$2(ZLjava/util/List;Landroid/telephony/satellite/ISatelliteProvisionStateCallback;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$z_qRVc41viryUKM4TucpFY2vmis(Lcom/android/internal/telephony/satellite/SatelliteController;Landroid/telephony/satellite/NtnSignalStrength;Ljava/util/List;Landroid/telephony/satellite/INtnSignalStrengthCallback;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/internal/telephony/satellite/SatelliteController;->lambda$handleEventNtnSignalStrengthChanged$4(Landroid/telephony/satellite/NtnSignalStrength;Ljava/util/List;Landroid/telephony/satellite/INtnSignalStrengthCallback;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmBTStateEnabled(Lcom/android/internal/telephony/satellite/SatelliteController;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mBTStateEnabled:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmNfcStateEnabled(Lcom/android/internal/telephony/satellite/SatelliteController;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mNfcStateEnabled:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmRadioStateLock(Lcom/android/internal/telephony/satellite/SatelliteController;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mRadioStateLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmUwbStateEnabled(Lcom/android/internal/telephony/satellite/SatelliteController;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mUwbStateEnabled:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmWifiStateEnabled(Lcom/android/internal/telephony/satellite/SatelliteController;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mWifiStateEnabled:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmBTStateEnabled(Lcom/android/internal/telephony/satellite/SatelliteController;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mBTStateEnabled:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmNfcStateEnabled(Lcom/android/internal/telephony/satellite/SatelliteController;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mNfcStateEnabled:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmUwbStateEnabled(Lcom/android/internal/telephony/satellite/SatelliteController;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mUwbStateEnabled:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmWifiStateEnabled(Lcom/android/internal/telephony/satellite/SatelliteController;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mWifiStateEnabled:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mevaluateToSendSatelliteEnabledSuccess(Lcom/android/internal/telephony/satellite/SatelliteController;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->evaluateToSendSatelliteEnabledSuccess()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mplogd(Lcom/android/internal/telephony/satellite/SatelliteController;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msendRequestAsync(Lcom/android/internal/telephony/satellite/SatelliteController;ILjava/lang/Object;Lcom/android/internal/telephony/Phone;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/internal/telephony/satellite/SatelliteController;->sendRequestAsync(ILjava/lang/Object;Lcom/android/internal/telephony/Phone;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetsNextSatelliteEnableRequestId()Ljava/util/concurrent/atomic/AtomicLong;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/internal/telephony/satellite/SatelliteController;->sNextSatelliteEnableRequestId:Ljava/util/concurrent/atomic/AtomicLong;

    return-object v0
.end method

.method static bridge synthetic blacklist -$$Nest$smlogd(Ljava/lang/String;)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->logd(Ljava/lang/String;)V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 3

    .line 158
    const-string v0, "user"

    sget-object v1, Landroid/os/Build;->TYPE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    sput-boolean v0, Lcom/android/internal/telephony/satellite/SatelliteController;->DEBUG:Z

    .line 180
    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x1e

    .line 181
    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v0

    sput-wide v0, Lcom/android/internal/telephony/satellite/SatelliteController;->DEFAULT_CARRIER_EMERGENCY_CALL_WAIT_FOR_CONNECTION_TIMEOUT_MILLIS:J

    .line 424
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v1, 0x0

    invoke-direct {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    sput-object v0, Lcom/android/internal/telephony/satellite/SatelliteController;->sNextSatelliteEnableRequestId:Ljava/util/concurrent/atomic/AtomicLong;

    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;)V
    .registers 12
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/os/Looper;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Lcom/android/internal/telephony/flags/FeatureFlags;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PRIVATE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    .line 488
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 240
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mRadioStateLock:Ljava/lang/Object;

    const/4 v0, 0x0

    .line 243
    iput-boolean v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mBTStateEnabled:Z

    .line 245
    iput-boolean v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mNfcStateEnabled:Z

    .line 247
    iput-boolean v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mUwbStateEnabled:Z

    .line 249
    iput-boolean v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mWifiStateEnabled:Z

    .line 253
    iput-boolean v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mDisableBTOnSatelliteEnabled:Z

    .line 254
    iput-boolean v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mDisableNFCOnSatelliteEnabled:Z

    .line 255
    iput-boolean v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mDisableUWBOnSatelliteEnabled:Z

    .line 256
    iput-boolean v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mDisableWifiOnSatelliteEnabled:Z

    .line 258
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteEnabledRequestLock:Ljava/lang/Object;

    const/4 v1, 0x0

    .line 259
    iput-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteEnabledRequest:Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;

    .line 264
    iput-boolean v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mWaitingForRadioDisabled:Z

    .line 267
    iput-boolean v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mWaitingForDisableSatelliteModemResponse:Z

    .line 268
    iput-boolean v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mWaitingForSatelliteModemOff:Z

    .line 270
    new-instance v2, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v2, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mRegisteredForProvisionStateChangedWithSatelliteService:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 272
    new-instance v2, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v2, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mRegisteredForPendingDatagramCountWithSatelliteService:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 274
    new-instance v2, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v2, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mRegisteredForSatelliteModemStateChangedWithSatelliteService:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 276
    new-instance v2, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v2, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mRegisteredForNtnSignalStrengthChanged:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 277
    new-instance v2, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v2, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mRegisteredForSatelliteCapabilitiesChanged:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 279
    new-instance v2, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v2, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsModemEnabledReportingNtnSignalStrength:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 281
    new-instance v2, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v2, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mLatestRequestedStateForNtnSignalStrengthReport:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 283
    new-instance v2, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v2, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mRegisteredForSatelliteSupportedStateChanged:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 288
    new-instance v2, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v2}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteProvisionCallbacks:Ljava/util/concurrent/ConcurrentHashMap;

    .line 294
    new-instance v2, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v2}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteProvisionStateChangedListeners:Ljava/util/concurrent/ConcurrentHashMap;

    .line 300
    new-instance v2, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v2}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mNtnSignalStrengthChangedListeners:Ljava/util/concurrent/ConcurrentHashMap;

    .line 306
    new-instance v2, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v2}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteCapabilitiesChangedListeners:Ljava/util/concurrent/ConcurrentHashMap;

    .line 311
    new-instance v2, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v2}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteSupportedStateChangedListeners:Ljava/util/concurrent/ConcurrentHashMap;

    .line 313
    new-instance v2, Ljava/lang/Object;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteSupportedLock:Ljava/lang/Object;

    .line 314
    iput-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteSupported:Ljava/lang/Boolean;

    .line 316
    iput-boolean v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsDemoModeEnabled:Z

    .line 317
    iput-boolean v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsEmergency:Z

    .line 318
    new-instance v2, Ljava/lang/Object;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteEnabledLock:Ljava/lang/Object;

    .line 319
    iput-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteEnabled:Ljava/lang/Boolean;

    .line 321
    new-instance v2, Ljava/lang/Object;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsRadioOnLock:Ljava/lang/Object;

    .line 322
    iput-boolean v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsRadioOn:Z

    .line 324
    new-instance v3, Ljava/lang/Object;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    iput-object v3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteViaOemProvisionLock:Ljava/lang/Object;

    .line 325
    iput-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteViaOemProvisioned:Ljava/lang/Boolean;

    .line 327
    iput-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mOverriddenIsSatelliteViaOemProvisioned:Ljava/lang/Boolean;

    .line 329
    new-instance v3, Ljava/lang/Object;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    iput-object v3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteCapabilitiesLock:Ljava/lang/Object;

    .line 332
    new-instance v3, Ljava/lang/Object;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    iput-object v3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mNeedsSatellitePointingLock:Ljava/lang/Object;

    .line 333
    iput-boolean v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mNeedsSatellitePointing:Z

    .line 335
    new-instance v3, Ljava/lang/Object;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    iput-object v3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mNtnSignalsStrengthLock:Ljava/lang/Object;

    .line 336
    new-instance v3, Landroid/telephony/satellite/NtnSignalStrength;

    invoke-direct {v3, v0}, Landroid/telephony/satellite/NtnSignalStrength;-><init>(I)V

    iput-object v3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mNtnSignalStrength:Landroid/telephony/satellite/NtnSignalStrength;

    .line 342
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    iput-object v3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteServicesSupportedByCarriers:Ljava/util/Map;

    .line 345
    new-instance v3, Ljava/lang/Object;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    iput-object v3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSupportedSatelliteServicesLock:Ljava/lang/Object;

    .line 351
    new-instance v3, Ljava/lang/Object;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    iput-object v3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mCarrierConfigArrayLock:Ljava/lang/Object;

    .line 352
    new-instance v3, Landroid/util/SparseArray;

    invoke-direct {v3}, Landroid/util/SparseArray;-><init>()V

    iput-object v3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mCarrierConfigArray:Landroid/util/SparseArray;

    .line 354
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    iput-object v3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteAttachRestrictionForCarrierArray:Ljava/util/Map;

    .line 358
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    iput-object v3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteAttachEnabledForCarrierArrayPerSub:Ljava/util/Map;

    .line 364
    new-instance v3, Ljava/lang/Object;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    iput-object v3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteConnectedLock:Ljava/lang/Object;

    .line 366
    new-instance v3, Landroid/util/SparseArray;

    invoke-direct {v3}, Landroid/util/SparseArray;-><init>()V

    iput-object v3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mLastSatelliteDisconnectedTimesMillis:Landroid/util/SparseArray;

    .line 373
    new-instance v3, Landroid/util/SparseBooleanArray;

    invoke-direct {v3}, Landroid/util/SparseBooleanArray;-><init>()V

    iput-object v3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mWasSatelliteConnectedViaCarrier:Landroid/util/SparseBooleanArray;

    .line 377
    new-instance v3, Landroid/util/SparseBooleanArray;

    invoke-direct {v3}, Landroid/util/SparseBooleanArray;-><init>()V

    iput-object v3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mLastNotifiedNtnMode:Landroid/util/SparseBooleanArray;

    .line 380
    new-instance v3, Landroid/util/SparseBooleanArray;

    invoke-direct {v3}, Landroid/util/SparseBooleanArray;-><init>()V

    iput-object v3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mInitialized:Landroid/util/SparseBooleanArray;

    .line 383
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    iput-object v3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mCarrierRoamingSatelliteSessionStatsMap:Ljava/util/Map;

    .line 391
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    iput-object v3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatModeCapabilitiesForCarrierRoaming:Ljava/util/Map;

    const/4 v3, -0x1

    .line 400
    iput v3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mEnforcedEmergencyCallToSatelliteHandoverType:I

    .line 402
    iput v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mDelayInSendingEventDisplayEmergencyMessage:I

    .line 403
    iput-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSharedPreferences:Landroid/content/SharedPreferences;

    .line 405
    iput-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mPersistentLogger:Landroid/telephony/PersistentLogger;

    .line 411
    new-instance v3, Landroid/util/SparseBooleanArray;

    invoke-direct {v3}, Landroid/util/SparseBooleanArray;-><init>()V

    iput-object v3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteEntitlementStatusPerCarrier:Landroid/util/SparseBooleanArray;

    .line 414
    new-instance v3, Landroid/util/SparseArray;

    invoke-direct {v3}, Landroid/util/SparseArray;-><init>()V

    iput-object v3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mEntitlementPlmnListPerCarrier:Landroid/util/SparseArray;

    .line 417
    new-instance v3, Landroid/util/SparseArray;

    invoke-direct {v3}, Landroid/util/SparseArray;-><init>()V

    iput-object v3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mEntitlementBarredPlmnListPerCarrier:Landroid/util/SparseArray;

    .line 422
    new-instance v3, Landroid/util/SparseArray;

    invoke-direct {v3}, Landroid/util/SparseArray;-><init>()V

    iput-object v3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mMergedPlmnListPerCarrier:Landroid/util/SparseArray;

    .line 428
    new-instance v3, Ljava/lang/Object;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    iput-object v3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mLock:Ljava/lang/Object;

    .line 444
    new-instance v3, Lcom/android/internal/telephony/RegistrantList;

    invoke-direct {v3}, Lcom/android/internal/telephony/RegistrantList;-><init>()V

    iput-object v3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteConfigUpdateChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;

    .line 452
    iput-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mDeviceRotationLockToBackupAndRestore:Ljava/lang/String;

    .line 490
    invoke-direct {p0, p1, p3}, Lcom/android/internal/telephony/satellite/SatelliteController;->isSatellitePersistentLoggingEnabled(Landroid/content/Context;Lcom/android/internal/telephony/flags/FeatureFlags;)Z

    move-result v3

    if-eqz v3, :cond_16f

    .line 491
    new-instance v3, Landroid/telephony/PersistentLogger;

    .line 492
    invoke-static {p1}, Landroid/telephony/DropBoxManagerLoggerBackend;->getInstance(Landroid/content/Context;)Landroid/telephony/DropBoxManagerLoggerBackend;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/telephony/PersistentLogger;-><init>(Landroid/telephony/PersistentLoggerBackend;)V

    iput-object v3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mPersistentLogger:Landroid/telephony/PersistentLogger;

    .line 495
    :cond_16f
    iput-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mContext:Landroid/content/Context;

    .line 496
    iput-object p3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 497
    invoke-static {}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v3

    .line 498
    iget-object v4, v3, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    iput-object v4, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    .line 499
    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getDeviceStateMonitor()Lcom/android/internal/telephony/DeviceStateMonitor;

    move-result-object v5

    iput-object v5, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mDSM:Lcom/android/internal/telephony/DeviceStateMonitor;

    .line 502
    invoke-static {p1, p0, p3}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->make(Landroid/content/Context;Lcom/android/internal/telephony/satellite/SatelliteController;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    move-result-object v6

    iput-object v6, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteModemInterface:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    .line 507
    invoke-static {p1, p3}, Lcom/android/internal/telephony/satellite/PointingAppController;->make(Landroid/content/Context;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/satellite/PointingAppController;

    move-result-object v6

    iput-object v6, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mPointingAppController:Lcom/android/internal/telephony/satellite/PointingAppController;

    .line 511
    invoke-static {p1}, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->make(Landroid/content/Context;)Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;

    move-result-object v7

    iput-object v7, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mControllerMetricsStats:Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;

    .line 512
    invoke-static {}, Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;->getOrCreateInstance()Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;

    move-result-object v7

    iput-object v7, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mProvisionMetricsStats:Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;

    .line 513
    invoke-static {}, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->getInstance()Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;

    move-result-object v7

    iput-object v7, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSessionMetricsStats:Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;

    .line 515
    invoke-static {}, Lcom/android/internal/telephony/satellite/metrics/CarrierRoamingSatelliteControllerStats;->getOrCreateInstance()Lcom/android/internal/telephony/satellite/metrics/CarrierRoamingSatelliteControllerStats;

    move-result-object v7

    iput-object v7, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mCarrierRoamingSatelliteControllerStats:Lcom/android/internal/telephony/satellite/metrics/CarrierRoamingSatelliteControllerStats;

    .line 516
    invoke-static {}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getInstance()Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    move-result-object v7

    iput-object v7, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    .line 520
    invoke-static {p1, p2, p3, v6}, Lcom/android/internal/telephony/satellite/DatagramController;->make(Landroid/content/Context;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;Lcom/android/internal/telephony/satellite/PointingAppController;)Lcom/android/internal/telephony/satellite/DatagramController;

    move-result-object p3

    iput-object p3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mDatagramController:Lcom/android/internal/telephony/satellite/DatagramController;

    const/16 p3, 0x17

    .line 523
    invoke-interface {v4, p0, p3, v1}, Lcom/android/internal/telephony/CommandsInterface;->registerForRadioStateChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 524
    monitor-enter v2

    .line 525
    :try_start_1b7
    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->isRadioOn()Z

    move-result p3

    iput-boolean p3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsRadioOn:Z

    .line 526
    monitor-exit v2
    :try_end_1be
    .catchall {:try_start_1b7 .. :try_end_1be} :catchall_24d

    .line 528
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->registerForSatelliteProvisionStateChanged()V

    .line 529
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->registerForPendingDatagramCount()V

    .line 530
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->registerForSatelliteModemStateChanged()V

    .line 531
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->registerForServiceStateChanged()V

    .line 532
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p3

    iput-object p3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mContentResolver:Landroid/content/ContentResolver;

    .line 533
    const-class p3, Landroid/telephony/CarrierConfigManager;

    invoke-virtual {p1, p3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/telephony/CarrierConfigManager;

    iput-object p3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mCarrierConfigManager:Landroid/telephony/CarrierConfigManager;

    .line 535
    new-instance v2, Lcom/android/internal/telephony/satellite/SatelliteController$BTWifiNFCStateReceiver;

    invoke-direct {v2, p0}, Lcom/android/internal/telephony/satellite/SatelliteController$BTWifiNFCStateReceiver;-><init>(Lcom/android/internal/telephony/satellite/SatelliteController;)V

    iput-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mBTWifiNFCSateReceiver:Lcom/android/internal/telephony/satellite/SatelliteController$BTWifiNFCStateReceiver;

    .line 536
    new-instance v2, Lcom/android/internal/telephony/satellite/SatelliteController$UwbAdapterStateCallback;

    invoke-direct {v2, p0}, Lcom/android/internal/telephony/satellite/SatelliteController$UwbAdapterStateCallback;-><init>(Lcom/android/internal/telephony/satellite/SatelliteController;)V

    iput-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mUwbAdapterStateCallback:Lcom/android/internal/telephony/satellite/SatelliteController$UwbAdapterStateCallback;

    .line 537
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->initializeSatelliteModeRadios()V

    .line 539
    new-instance v2, Lcom/android/internal/telephony/satellite/SatelliteController$1;

    invoke-direct {v2, p0, p0}, Lcom/android/internal/telephony/satellite/SatelliteController$1;-><init>(Lcom/android/internal/telephony/satellite/SatelliteController;Landroid/os/Handler;)V

    .line 545
    iget-object v3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mContentResolver:Landroid/content/ContentResolver;

    if-eqz v3, :cond_1fd

    .line 546
    const-string v4, "satellite_mode_radios"

    .line 547
    invoke-static {v4}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    .line 546
    invoke-virtual {v3, v4, v0, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 551
    :cond_1fd
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->readSatellitePlmnsFromOverlayConfig()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatellitePlmnListFromOverlayConfig:Ljava/util/List;

    .line 552
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->updateSupportedSatelliteServicesForActiveSubscriptions()V

    .line 553
    new-instance v0, Lcom/android/internal/telephony/satellite/SatelliteController$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lcom/android/internal/telephony/satellite/SatelliteController$$ExternalSyntheticLambda6;-><init>(Lcom/android/internal/telephony/satellite/SatelliteController;)V

    iput-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mCarrierConfigChangeListener:Landroid/telephony/CarrierConfigManager$CarrierConfigChangeListener;

    .line 556
    new-instance v2, Landroid/os/HandlerExecutor;

    new-instance v3, Landroid/os/Handler;

    invoke-direct {v3, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-direct {v2, v3}, Landroid/os/HandlerExecutor;-><init>(Landroid/os/Handler;)V

    invoke-virtual {p3, v2, v0}, Landroid/telephony/CarrierConfigManager;->registerCarrierConfigChangeListener(Ljava/util/concurrent/Executor;Landroid/telephony/CarrierConfigManager$CarrierConfigChangeListener;)V

    .line 559
    new-instance p2, Lcom/android/internal/telephony/satellite/SatelliteController$2;

    invoke-direct {p2, p0}, Lcom/android/internal/telephony/satellite/SatelliteController$2;-><init>(Lcom/android/internal/telephony/satellite/SatelliteController;)V

    iput-object p2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mConfigDataUpdatedCallback:Lcom/android/internal/telephony/configupdate/ConfigProviderAdaptor$Callback;

    .line 568
    invoke-static {}, Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;->getInstance()Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;

    move-result-object p3

    .line 569
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    invoke-virtual {p3, v0, p2}, Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;->registerCallback(Ljava/util/concurrent/Executor;Lcom/android/internal/telephony/configupdate/ConfigProviderAdaptor$Callback;)V

    const/16 p2, 0x23

    .line 571
    invoke-virtual {v5, p0, p2, v1}, Lcom/android/internal/telephony/DeviceStateMonitor;->registerForSignalStrengthReportDecision(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 573
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->loadSatelliteSharedPreferences()Z

    .line 574
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->getWaitForSatelliteEnablingResponseTimeoutMillis()J

    move-result-wide p2

    iput-wide p2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mWaitTimeForSatelliteEnablingResponse:J

    .line 575
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->getDemoPointingAlignedDurationMillisFromResources()J

    move-result-wide p2

    iput-wide p2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mDemoPointingAlignedDurationMillis:J

    .line 577
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->getDemoPointingNotAlignedDurationMillisFromResources()J

    move-result-wide p2

    iput-wide p2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mDemoPointingNotAlignedDurationMillis:J

    .line 579
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->getSatelliteEmergencyModeDurationFromOverlayConfig(Landroid/content/Context;)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteEmergencyModeDurationMillis:J

    return-void

    :catchall_24d
    move-exception p0

    .line 526
    :try_start_24e
    monitor-exit v2
    :try_end_24f
    .catchall {:try_start_24e .. :try_end_24f} :catchall_24d

    throw p0
.end method

.method private blacklist calculateSessionDurationTimeSec()I
    .registers 5

    .line 4864
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSessionStartTimeStamp:J

    sub-long/2addr v0, v2

    iget-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSessionMetricsStats:Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;

    .line 4865
    invoke-virtual {v2}, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->getSessionInitializationProcessingTimeMillis()J

    move-result-wide v2

    sub-long/2addr v0, v2

    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSessionMetricsStats:Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;

    .line 4866
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->getSessionTerminationProcessingTimeMillis()J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    long-to-int p0, v0

    return p0
.end method

.method private blacklist configureSatellitePlmnForCarrier(I)V
    .registers 7

    .line 3816
    const-string v0, "configureSatellitePlmnForCarrier"

    invoke-static {v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->logd(Ljava/lang/String;)V

    .line 3817
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->carrierEnabledSatelliteFlag()Z

    move-result v0

    if-nez v0, :cond_13

    .line 3818
    const-string p0, "configureSatellitePlmnForCarrier: carrierEnabledSatelliteFlag is disabled"

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->logd(Ljava/lang/String;)V

    return-void

    .line 3821
    :cond_13
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSupportedSatelliteServicesLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3822
    :try_start_16
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mMergedPlmnListPerCarrier:Landroid/util/SparseArray;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1, p1, v2}, Landroid/util/SparseArray;->get(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 3823
    invoke-interface {v1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object v1

    .line 3824
    iget-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mEntitlementBarredPlmnListPerCarrier:Landroid/util/SparseArray;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v2, p1, v3}, Landroid/util/SparseArray;->get(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 3825
    invoke-interface {v2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object v2

    .line 3826
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->getSlotIndex(I)I

    move-result p1

    .line 3827
    iget-object v3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteModemInterface:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    iget-object v4, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatellitePlmnListFromOverlayConfig:Ljava/util/List;

    .line 3828
    invoke-static {v1, v4, v2}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->mergeStrLists(Ljava/util/List;Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    const/16 v4, 0x1d

    .line 3830
    invoke-virtual {p0, v4}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p0

    .line 3827
    invoke-virtual {v3, p1, v1, v2, p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->setSatellitePlmn(ILjava/util/List;Ljava/util/List;Landroid/os/Message;)V

    .line 3831
    monitor-exit v0

    return-void

    :catchall_57
    move-exception p0

    monitor-exit v0
    :try_end_59
    .catchall {:try_start_16 .. :try_end_59} :catchall_57

    throw p0
.end method

.method private blacklist determineSystemNotification()V
    .registers 6

    .line 4734
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->carrierEnabledSatelliteFlag()Z

    move-result v0

    if-nez v0, :cond_e

    .line 4735
    const-string p0, "determineSystemNotification: carrierEnabledSatelliteFlag is disabled"

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->logd(Ljava/lang/String;)V

    return-void

    .line 4739
    :cond_e
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->isUsingNonTerrestrialNetworkViaCarrier()Landroid/util/Pair;

    move-result-object v0

    .line 4740
    iget-object v1, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_6c

    .line 4741
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSharedPreferences:Landroid/content/SharedPreferences;

    const/4 v2, 0x0

    if-nez v1, :cond_41

    .line 4743
    :try_start_21
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mContext:Landroid/content/Context;

    const-string v3, "satellite_shared_pref"

    invoke-virtual {v1, v3, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSharedPreferences:Landroid/content/SharedPreferences;
    :try_end_2b
    .catch Ljava/lang/Exception; {:try_start_21 .. :try_end_2b} :catch_2c

    goto :goto_41

    :catch_2c
    move-exception v1

    .line 4746
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Cannot get default shared preferences: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/internal/telephony/satellite/SatelliteController;->loge(Ljava/lang/String;)V

    .line 4749
    :cond_41
    :goto_41
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSharedPreferences:Landroid/content/SharedPreferences;

    if-nez v1, :cond_4b

    .line 4750
    const-string p0, "determineSystemNotification: Cannot get default shared preferences"

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->loge(Ljava/lang/String;)V

    return-void

    .line 4753
    :cond_4b
    const-string v3, "satellite_system_notification_done_key"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_6c

    .line 4754
    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->showSatelliteSystemNotification(I)V

    .line 4755
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSharedPreferences:Landroid/content/SharedPreferences;

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const/4 v0, 0x1

    invoke-interface {p0, v3, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 4756
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_6c
    return-void
.end method

.method private blacklist evaluateEnablingSatelliteForCarrier(IILjava/util/function/Consumer;)V
    .registers 7
    .param p3    # Ljava/util/function/Consumer;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    if-nez p3, :cond_7

    .line 4262
    new-instance p3, Lcom/android/internal/telephony/satellite/SatelliteController$$ExternalSyntheticLambda12;

    invoke-direct {p3, p0}, Lcom/android/internal/telephony/satellite/SatelliteController$$ExternalSyntheticLambda12;-><init>(Lcom/android/internal/telephony/satellite/SatelliteController;)V

    .line 4266
    :cond_7
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->isSatelliteSupportedViaCarrier(I)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1b

    .line 4267
    const-string p1, "Satellite for carrier is not supported. Only user setting is stored"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 4268
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p3, p0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void

    .line 4274
    :cond_1b
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->isSatelliteRestrictedForCarrier(I)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 4275
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->isSatelliteEnabledForCarrierAtModem(I)Z

    move-result v2

    if-eq v0, v2, :cond_56

    .line 4276
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteModemInterface:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    invoke-virtual {v1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->isSatelliteServiceSupported()Z

    move-result v1

    if-eqz v1, :cond_4d

    .line 4277
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->getSlotIndex(I)I

    move-result v1

    .line 4278
    new-instance v2, Lcom/android/internal/telephony/satellite/SatelliteController$RequestHandleSatelliteAttachRestrictionForCarrierArgument;

    invoke-direct {v2, p1, p2, p3}, Lcom/android/internal/telephony/satellite/SatelliteController$RequestHandleSatelliteAttachRestrictionForCarrierArgument;-><init>(IILjava/util/function/Consumer;)V

    .line 4281
    new-instance p2, Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteControllerHandlerRequest;

    .line 4283
    invoke-static {p1}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object p1

    invoke-direct {p2, v2, p1}, Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteControllerHandlerRequest;-><init>(Ljava/lang/Object;Lcom/android/internal/telephony/Phone;)V

    const/16 p1, 0x1f

    .line 4284
    invoke-virtual {p0, p1, p2}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    .line 4286
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteModemInterface:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    invoke-virtual {p0, v1, v0, p1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->requestSetSatelliteEnabledForCarrier(IZLandroid/os/Message;)V

    goto :goto_5d

    :cond_4d
    const/4 p0, 0x6

    .line 4289
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p3, p0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    goto :goto_5d

    .line 4292
    :cond_56
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p3, p0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    :goto_5d
    return-void
.end method

.method private blacklist evaluateOemSatelliteRequestAllowed(Z)I
    .registers 4

    .line 4298
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->oemEnabledSatelliteFlag()Z

    move-result v0

    const/16 v1, 0xb

    if-nez v0, :cond_10

    .line 4299
    const-string p1, "oemEnabledSatelliteFlag is disabled"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    return v1

    .line 4302
    :cond_10
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteModemInterface:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    invoke-virtual {v0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->isSatelliteServiceSupported()Z

    move-result v0

    if-nez v0, :cond_1e

    .line 4303
    const-string p1, "evaluateOemSatelliteRequestAllowed: satellite service is not supported"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    return v1

    .line 4307
    :cond_1e
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->isSatelliteSupportedViaOemInternal()Ljava/lang/Boolean;

    move-result-object v0

    const/4 v1, 0x6

    if-nez v0, :cond_2b

    .line 4309
    const-string p1, "evaluateOemSatelliteRequestAllowed: satelliteSupported is null"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    return v1

    .line 4312
    :cond_2b
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_34

    const/16 p0, 0x14

    return p0

    :cond_34
    if-eqz p1, :cond_4b

    .line 4317
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->isSatelliteViaOemProvisioned()Ljava/lang/Boolean;

    move-result-object p1

    if-nez p1, :cond_42

    .line 4319
    const-string p1, "evaluateOemSatelliteRequestAllowed: satelliteProvisioned is null"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    return v1

    .line 4322
    :cond_42
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-nez p0, :cond_4b

    const/16 p0, 0xd

    return p0

    :cond_4b
    const/4 p0, 0x0

    return p0
.end method

.method private blacklist evaluateToSendSatelliteEnabledSuccess()V
    .registers 5

    .line 3760
    const-string v0, "evaluateToSendSatelliteEnabledSuccess"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 3761
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteEnabledRequestLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3762
    :try_start_8
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->areAllRadiosDisabled()Z

    move-result v1

    if-eqz v1, :cond_56

    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteEnabledRequest:Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;

    if-eqz v1, :cond_56

    iget-boolean v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mWaitingForRadioDisabled:Z

    if-eqz v1, :cond_56

    .line 3764
    const-string v1, "Sending success to callback that sent enable satellite request"

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 3765
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteEnabledRequest:Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;

    iget-boolean v1, v1, Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;->enableDemoMode:Z

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/satellite/SatelliteController;->setDemoModeEnabled(Z)V

    .line 3766
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteEnabledRequest:Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;

    iget-boolean v1, v1, Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;->isEmergency:Z

    iput-boolean v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsEmergency:Z

    .line 3767
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteEnabledLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_2b
    .catchall {:try_start_8 .. :try_end_2b} :catchall_51

    .line 3768
    :try_start_2b
    iget-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteEnabledRequest:Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;

    iget-boolean v2, v2, Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;->enableSatellite:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iput-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteEnabled:Ljava/lang/Boolean;

    .line 3769
    monitor-exit v1
    :try_end_36
    .catchall {:try_start_2b .. :try_end_36} :catchall_53

    .line 3770
    :try_start_36
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteEnabledRequest:Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;

    iget-object v1, v1, Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;->callback:Ljava/util/function/Consumer;

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 3771
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteEnabledRequest:Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;

    iget-boolean v1, v1, Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;->enableSatellite:Z

    const-string v3, "EVENT_SET_SATELLITE_ENABLED_DONE"

    invoke-direct {p0, v1, v3}, Lcom/android/internal/telephony/satellite/SatelliteController;->updateSatelliteEnabledState(ZLjava/lang/String;)V

    const/4 v1, 0x0

    .line 3774
    iput-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteEnabledRequest:Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;

    .line 3775
    iput-boolean v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mWaitingForRadioDisabled:Z
    :try_end_50
    .catchall {:try_start_36 .. :try_end_50} :catchall_51

    goto :goto_56

    :catchall_51
    move-exception p0

    goto :goto_58

    :catchall_53
    move-exception p0

    .line 3769
    :try_start_54
    monitor-exit v1
    :try_end_55
    .catchall {:try_start_54 .. :try_end_55} :catchall_53

    :try_start_55
    throw p0

    .line 3777
    :cond_56
    :goto_56
    monitor-exit v0

    return-void

    :goto_58
    monitor-exit v0
    :try_end_59
    .catchall {:try_start_55 .. :try_end_59} :catchall_51

    throw p0
.end method

.method private blacklist getCarrierEmergencyCallWaitForConnectionTimeoutMillis(I)I
    .registers 2

    .line 3002
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->getPersistableBundle(I)Landroid/os/PersistableBundle;

    move-result-object p0

    .line 3003
    const-string p1, "emergency_call_to_satellite_t911_handover_timeout_millis_int"

    invoke-virtual {p0, p1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private blacklist getConfigForSubId(I)Landroid/os/PersistableBundle;
    .registers 9
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 3966
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mCarrierConfigManager:Landroid/telephony/CarrierConfigManager;

    const-string v5, "emergency_messaging_supported_bool"

    const-string v6, "emergency_call_to_satellite_t911_handover_timeout_millis_int"

    const-string v0, "carrier_supported_satellite_services_per_provider_bundle"

    const-string v1, "satellite_attach_supported_bool"

    const-string v2, "satellite_connection_hysteresis_sec_int"

    const-string v3, "satellite_entitlement_supported_bool"

    const-string v4, "carrier_roaming_satellite_default_services_int_array"

    filled-new-array/range {v0 .. v6}, [Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Landroid/telephony/CarrierConfigManager;->getConfigForSubId(I[Ljava/lang/String;)Landroid/os/PersistableBundle;

    move-result-object p0

    if-eqz p0, :cond_20

    .line 3974
    invoke-virtual {p0}, Landroid/os/PersistableBundle;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_24

    .line 3975
    :cond_20
    invoke-static {}, Landroid/telephony/CarrierConfigManager;->getDefaultConfig()Landroid/os/PersistableBundle;

    move-result-object p0

    :cond_24
    return-object p0
.end method

.method private blacklist getDemoPointingAlignedDurationMillisFromResources()J
    .registers 3

    .line 4881
    :try_start_0
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x10e0068

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0
    :try_end_d
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_d} :catch_f

    int-to-long v0, p0

    goto :goto_26

    :catch_f
    move-exception p0

    .line 4884
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getPointingAlignedDurationMillis: ex="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->loge(Ljava/lang/String;)V

    const-wide/16 v0, 0x3a98

    :goto_26
    return-wide v0
.end method

.method private blacklist getDemoPointingNotAlignedDurationMillisFromResources()J
    .registers 3

    .line 4898
    :try_start_0
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x10e0069

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0
    :try_end_d
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_d} :catch_f

    int-to-long v0, p0

    goto :goto_26

    :catch_f
    move-exception p0

    .line 4901
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getPointingNotAlignedDurationMillis: ex="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->loge(Ljava/lang/String;)V

    const-wide/16 v0, 0x7530

    :goto_26
    return-wide v0
.end method

.method public static blacklist getInstance()Lcom/android/internal/telephony/satellite/SatelliteController;
    .registers 1

    .line 458
    sget-object v0, Lcom/android/internal/telephony/satellite/SatelliteController;->sInstance:Lcom/android/internal/telephony/satellite/SatelliteController;

    if-nez v0, :cond_9

    .line 459
    const-string v0, "SatelliteController was not yet initialized."

    invoke-static {v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->loge(Ljava/lang/String;)V

    .line 461
    :cond_9
    sget-object v0, Lcom/android/internal/telephony/satellite/SatelliteController;->sInstance:Lcom/android/internal/telephony/satellite/SatelliteController;

    return-object v0
.end method

.method private blacklist getPersistableBundle(I)Landroid/os/PersistableBundle;
    .registers 4
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 4851
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mCarrierConfigArrayLock:Ljava/lang/Object;

    monitor-enter v0

    .line 4852
    :try_start_3
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mCarrierConfigArray:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/PersistableBundle;

    if-nez v1, :cond_19

    .line 4854
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->getConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v1

    .line 4855
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mCarrierConfigArray:Landroid/util/SparseArray;

    invoke-virtual {p0, p1, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_19

    :catchall_17
    move-exception p0

    goto :goto_1b

    .line 4857
    :cond_19
    :goto_19
    monitor-exit v0

    return-object v1

    .line 4858
    :goto_1b
    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_3 .. :try_end_1c} :catchall_17

    throw p0
.end method

.method private blacklist getPersistedOemEnabledSatelliteProvisionStatus()Z
    .registers 4

    .line 4492
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteViaOemProvisionLock:Ljava/lang/Object;

    monitor-enter v0

    .line 4493
    :try_start_3
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->loadSatelliteSharedPreferences()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_e

    monitor-exit v0

    return v2

    :catchall_c
    move-exception p0

    goto :goto_21

    .line 4495
    :cond_e
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSharedPreferences:Landroid/content/SharedPreferences;

    if-nez v1, :cond_19

    .line 4496
    const-string v1, "getPersistedOemEnabledSatelliteProvisionStatus: mSharedPreferences is null"

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/satellite/SatelliteController;->ploge(Ljava/lang/String;)V

    .line 4497
    monitor-exit v0

    return v2

    .line 4499
    :cond_19
    const-string p0, "oem_enabled_satellite_provision_status_key"

    invoke-interface {v1, p0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 4502
    :goto_21
    monitor-exit v0
    :try_end_22
    .catchall {:try_start_3 .. :try_end_22} :catchall_c

    throw p0
.end method

.method private blacklist getSatelliteConnectionHysteresisTimeMillis(I)J
    .registers 4

    .line 4471
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->getPersistableBundle(I)Landroid/os/PersistableBundle;

    move-result-object p0

    .line 4472
    const-string p1, "satellite_connection_hysteresis_sec_int"

    invoke-virtual {p0, p1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result p0

    int-to-long p0, p0

    const-wide/16 v0, 0x3e8

    mul-long/2addr p0, v0

    return-wide p0
.end method

.method private blacklist getSatelliteEmergencyModeDurationFromOverlayConfig(Landroid/content/Context;)J
    .registers 5
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    const/16 v0, 0x12c

    .line 5027
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 5029
    :try_start_6
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v1, 0x10e0103

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0
    :try_end_15
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_6 .. :try_end_15} :catch_16

    goto :goto_2b

    :catch_16
    move-exception p1

    .line 5032
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getSatelliteEmergencyModeDurationFromOverlayConfig: got ex="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->ploge(Ljava/lang/String;)V

    .line 5034
    :goto_2b
    sget-object p0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p1

    int-to-long v0, p1

    invoke-virtual {p0, v0, v1}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide p0

    return-wide p0
.end method

.method private blacklist getWaitForSatelliteEnablingResponseTimeoutMillis()J
    .registers 3

    .line 4549
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x10e0141

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    int-to-long v0, p0

    return-wide v0
.end method

.method private blacklist getWwanIsInService(Landroid/telephony/ServiceState;)Z
    .registers 3

    const/4 p0, 0x1

    .line 4914
    invoke-virtual {p1, p0}, Landroid/telephony/ServiceState;->getNetworkRegistrationInfoListForTransportType(I)Ljava/util/List;

    move-result-object p1

    .line 4916
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_21

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/NetworkRegistrationInfo;

    .line 4917
    invoke-virtual {v0}, Landroid/telephony/NetworkRegistrationInfo;->isInService()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 4918
    const-string p1, "getWwanIsInService: return true"

    invoke-static {p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->logv(Ljava/lang/String;)V

    return p0

    .line 4923
    :cond_21
    const-string p0, "getWwanIsInService: return false"

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->logv(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method private blacklist handleCarrierConfigChanged(IIII)V
    .registers 7

    .line 3982
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleCarrierConfigChanged(): slotIndex("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "), subId("

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "), carrierId("

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "), specificCarrierId("

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    const/4 p1, -0x1

    if-ne p2, p1, :cond_35

    return-void

    .line 3989
    :cond_35
    invoke-virtual {p0, p2}, Lcom/android/internal/telephony/satellite/SatelliteController;->updateCarrierConfig(I)V

    .line 3990
    invoke-direct {p0, p2}, Lcom/android/internal/telephony/satellite/SatelliteController;->updateEntitlementPlmnListPerCarrier(I)V

    .line 3991
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->updateSupportedSatelliteServicesForActiveSubscriptions()V

    .line 3992
    invoke-direct {p0, p2}, Lcom/android/internal/telephony/satellite/SatelliteController;->processNewCarrierConfigData(I)V

    .line 3993
    invoke-direct {p0, p2}, Lcom/android/internal/telephony/satellite/SatelliteController;->resetCarrierRoamingSatelliteModeParams(I)V

    return-void
.end method

.method private blacklist handleCmdUpdateNtnSignalStrengthReporting(Z)V
    .registers 3

    .line 4665
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->oemEnabledSatelliteFlag()Z

    move-result v0

    if-nez v0, :cond_e

    .line 4666
    const-string p1, "handleCmdUpdateNtnSignalStrengthReporting: oemEnabledSatelliteFlag is disabled"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    return-void

    .line 4671
    :cond_e
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->isSatelliteEnabled()Z

    move-result v0

    if-nez v0, :cond_1a

    .line 4672
    const-string p1, "handleCmdUpdateNtnSignalStrengthReporting: ignore request, satellite is disabled"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    return-void

    .line 4677
    :cond_1a
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mLatestRequestedStateForNtnSignalStrengthReport:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 4678
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsModemEnabledReportingNtnSignalStrength:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-ne v0, p1, :cond_42

    .line 4679
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "handleCmdUpdateNtnSignalStrengthReporting: ignore request. mIsModemEnabledReportingNtnSignalStrength="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsModemEnabledReportingNtnSignalStrength:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 4681
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 4679
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    return-void

    .line 4685
    :cond_42
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->updateNtnSignalStrengthReporting(Z)V

    return-void
.end method

.method private blacklist handleEventConfigDataUpdated()V
    .registers 5

    .line 1473
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->updateSupportedSatelliteServicesForActiveSubscriptions()V

    .line 1474
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getActiveSubIdList(Z)[I

    move-result-object v0

    if-eqz v0, :cond_18

    .line 1476
    array-length v1, v0

    const/4 v2, 0x0

    :goto_e
    if-ge v2, v1, :cond_1d

    aget v3, v0, v2

    .line 1477
    invoke-direct {p0, v3}, Lcom/android/internal/telephony/satellite/SatelliteController;->processNewCarrierConfigData(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    .line 1480
    :cond_18
    const-string v0, "updateSupportedSatelliteServicesForActiveSubscriptions: activeSubIds is null"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->ploge(Ljava/lang/String;)V

    :cond_1d
    return-void
.end method

.method private blacklist handleEventDeprovisionSatelliteServiceDone(Lcom/android/internal/telephony/satellite/SatelliteController$ProvisionSatelliteServiceArgument;I)V
    .registers 6
    .param p1    # Lcom/android/internal/telephony/satellite/SatelliteController$ProvisionSatelliteServiceArgument;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    if-nez p1, :cond_8

    .line 3185
    const-string p1, "handleEventDeprovisionSatelliteServiceDone: arg is null"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->ploge(Ljava/lang/String;)V

    return-void

    .line 3188
    :cond_8
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleEventDeprovisionSatelliteServiceDone: result="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", subId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Lcom/android/internal/telephony/satellite/SatelliteController$ProvisionSatelliteServiceArgument;->subId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    const/4 v0, 0x0

    if-eqz p2, :cond_3a

    const/16 v1, 0xb

    if-ne p2, v1, :cond_2e

    goto :goto_3a

    .line 3201
    :cond_2e
    iget-object p1, p1, Lcom/android/internal/telephony/satellite/SatelliteController$ProvisionSatelliteServiceArgument;->callback:Ljava/util/function/Consumer;

    if-eqz p1, :cond_53

    .line 3202
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    goto :goto_53

    .line 3193
    :cond_3a
    :goto_3a
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->persistOemEnabledSatelliteProvisionStatus(Z)V

    .line 3194
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteViaOemProvisionLock:Ljava/lang/Object;

    monitor-enter v1

    .line 3195
    :try_start_40
    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteViaOemProvisioned:Ljava/lang/Boolean;

    .line 3196
    monitor-exit v1
    :try_end_45
    .catchall {:try_start_40 .. :try_end_45} :catchall_66

    .line 3197
    iget-object p1, p1, Lcom/android/internal/telephony/satellite/SatelliteController$ProvisionSatelliteServiceArgument;->callback:Ljava/util/function/Consumer;

    if-eqz p1, :cond_50

    .line 3198
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 3200
    :cond_50
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->handleEventSatelliteProvisionStateChanged(Z)V

    .line 3204
    :cond_53
    :goto_53
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mProvisionMetricsStats:Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;

    invoke-virtual {p1, p2}, Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;->setResultCode(I)Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;

    move-result-object p1

    .line 3205
    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;->setIsProvisionRequest(Z)Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;

    move-result-object p1

    .line 3206
    invoke-virtual {p1}, Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;->reportProvisionMetrics()V

    .line 3207
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mControllerMetricsStats:Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;

    invoke-virtual {p0, p2}, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->reportDeprovisionCount(I)V

    return-void

    :catchall_66
    move-exception p0

    .line 3196
    :try_start_67
    monitor-exit v1
    :try_end_68
    .catchall {:try_start_67 .. :try_end_68} :catchall_66

    throw p0
.end method

.method private blacklist handleEventNtnSignalStrengthChanged(Landroid/telephony/satellite/NtnSignalStrength;)V
    .registers 5

    .line 3533
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleEventNtnSignalStrengthChanged: ntnSignalStrength="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->logd(Ljava/lang/String;)V

    .line 3534
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->oemEnabledSatelliteFlag()Z

    move-result v0

    if-nez v0, :cond_22

    .line 3535
    const-string p0, "handleEventNtnSignalStrengthChanged: oemEnabledSatelliteFlag is disabled"

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->logd(Ljava/lang/String;)V

    return-void

    .line 3539
    :cond_22
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mNtnSignalsStrengthLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3540
    :try_start_25
    iput-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mNtnSignalStrength:Landroid/telephony/satellite/NtnSignalStrength;

    .line 3541
    monitor-exit v0
    :try_end_28
    .catchall {:try_start_25 .. :try_end_28} :catchall_4d

    .line 3542
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSessionMetricsStats:Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;

    invoke-virtual {p1}, Landroid/telephony/satellite/NtnSignalStrength;->getLevel()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->updateMaxNtnSignalStrengthLevel(I)Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;

    .line 3544
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 3545
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mNtnSignalStrengthChangedListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    new-instance v2, Lcom/android/internal/telephony/satellite/SatelliteController$$ExternalSyntheticLambda10;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/internal/telephony/satellite/SatelliteController$$ExternalSyntheticLambda10;-><init>(Lcom/android/internal/telephony/satellite/SatelliteController;Landroid/telephony/satellite/NtnSignalStrength;Ljava/util/List;)V

    invoke-interface {v1, v2}, Ljava/util/Collection;->forEach(Ljava/util/function/Consumer;)V

    .line 3553
    new-instance p1, Lcom/android/internal/telephony/satellite/SatelliteController$$ExternalSyntheticLambda11;

    invoke-direct {p1, p0}, Lcom/android/internal/telephony/satellite/SatelliteController$$ExternalSyntheticLambda11;-><init>(Lcom/android/internal/telephony/satellite/SatelliteController;)V

    invoke-interface {v0, p1}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    return-void

    :catchall_4d
    move-exception p0

    .line 3541
    :try_start_4e
    monitor-exit v0
    :try_end_4f
    .catchall {:try_start_4e .. :try_end_4f} :catchall_4d

    throw p0
.end method

.method private blacklist handleEventProvisionSatelliteServiceDone(Lcom/android/internal/telephony/satellite/SatelliteController$ProvisionSatelliteServiceArgument;I)V
    .registers 6
    .param p1    # Lcom/android/internal/telephony/satellite/SatelliteController$ProvisionSatelliteServiceArgument;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 3149
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleEventProvisionSatelliteServiceDone: result="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", subId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Lcom/android/internal/telephony/satellite/SatelliteController$ProvisionSatelliteServiceArgument;->subId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 3152
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteProvisionCallbacks:Ljava/util/concurrent/ConcurrentHashMap;

    iget v1, p1, Lcom/android/internal/telephony/satellite/SatelliteController$ProvisionSatelliteServiceArgument;->subId:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/function/Consumer;

    const/4 v1, 0x1

    if-nez v0, :cond_59

    .line 3154
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "handleEventProvisionSatelliteServiceDone: callback is null for subId="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Lcom/android/internal/telephony/satellite/SatelliteController$ProvisionSatelliteServiceArgument;->subId:I

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->ploge(Ljava/lang/String;)V

    .line 3156
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mProvisionMetricsStats:Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;

    const/4 p2, 0x6

    .line 3157
    invoke-virtual {p1, p2}, Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;->setResultCode(I)Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;

    move-result-object p1

    .line 3158
    invoke-virtual {p1, v1}, Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;->setIsProvisionRequest(Z)Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;

    move-result-object p1

    .line 3159
    invoke-virtual {p1}, Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;->reportProvisionMetrics()V

    .line 3160
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mControllerMetricsStats:Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;

    invoke-virtual {p0, p2}, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->reportProvisionCount(I)V

    return-void

    :cond_59
    if-eqz p2, :cond_68

    const/16 p1, 0xb

    if-ne p2, p1, :cond_60

    goto :goto_68

    .line 3173
    :cond_60
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    goto :goto_7e

    .line 3166
    :cond_68
    :goto_68
    invoke-direct {p0, v1}, Lcom/android/internal/telephony/satellite/SatelliteController;->persistOemEnabledSatelliteProvisionStatus(Z)V

    .line 3167
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteViaOemProvisionLock:Ljava/lang/Object;

    monitor-enter p1

    .line 3168
    :try_start_6e
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteViaOemProvisioned:Ljava/lang/Boolean;

    .line 3169
    monitor-exit p1
    :try_end_73
    .catchall {:try_start_6e .. :try_end_73} :catchall_91

    const/4 p1, 0x0

    .line 3170
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 3171
    invoke-direct {p0, v1}, Lcom/android/internal/telephony/satellite/SatelliteController;->handleEventSatelliteProvisionStateChanged(Z)V

    .line 3175
    :goto_7e
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mProvisionMetricsStats:Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;

    invoke-virtual {p1, p2}, Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;->setResultCode(I)Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;

    move-result-object p1

    .line 3176
    invoke-virtual {p1, v1}, Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;->setIsProvisionRequest(Z)Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;

    move-result-object p1

    .line 3177
    invoke-virtual {p1}, Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;->reportProvisionMetrics()V

    .line 3178
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mControllerMetricsStats:Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;

    invoke-virtual {p0, p2}, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->reportProvisionCount(I)V

    return-void

    :catchall_91
    move-exception p0

    .line 3169
    :try_start_92
    monitor-exit p1
    :try_end_93
    .catchall {:try_start_92 .. :try_end_93} :catchall_91

    throw p0
.end method

.method private blacklist handleEventSatelliteCapabilitiesChanged(Landroid/telephony/satellite/SatelliteCapabilities;)V
    .registers 5

    .line 3559
    const-string v0, "handleEventSatelliteCapabilitiesChanged()"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 3560
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->oemEnabledSatelliteFlag()Z

    move-result v0

    if-nez v0, :cond_13

    .line 3561
    const-string p1, "handleEventSatelliteCapabilitiesChanged: oemEnabledSatelliteFlag is disabled"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    return-void

    .line 3565
    :cond_13
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteCapabilitiesLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3566
    :try_start_16
    iput-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteCapabilities:Landroid/telephony/satellite/SatelliteCapabilities;

    .line 3567
    monitor-exit v0
    :try_end_19
    .catchall {:try_start_16 .. :try_end_19} :catchall_35

    .line 3569
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 3570
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteCapabilitiesChangedListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    new-instance v2, Lcom/android/internal/telephony/satellite/SatelliteController$$ExternalSyntheticLambda13;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/internal/telephony/satellite/SatelliteController$$ExternalSyntheticLambda13;-><init>(Lcom/android/internal/telephony/satellite/SatelliteController;Landroid/telephony/satellite/SatelliteCapabilities;Ljava/util/List;)V

    invoke-interface {v1, v2}, Ljava/util/Collection;->forEach(Ljava/util/function/Consumer;)V

    .line 3578
    new-instance p1, Lcom/android/internal/telephony/satellite/SatelliteController$$ExternalSyntheticLambda14;

    invoke-direct {p1, p0}, Lcom/android/internal/telephony/satellite/SatelliteController$$ExternalSyntheticLambda14;-><init>(Lcom/android/internal/telephony/satellite/SatelliteController;)V

    invoke-interface {v0, p1}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    return-void

    :catchall_35
    move-exception p0

    .line 3567
    :try_start_36
    monitor-exit v0
    :try_end_37
    .catchall {:try_start_36 .. :try_end_37} :catchall_35

    throw p0
.end method

.method private blacklist handleEventSatelliteModemStateChanged(I)V
    .registers 6

    .line 3498
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleEventSatelliteModemStateChanged: state="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    const/4 v0, 0x4

    const/4 v1, 0x5

    if-eq p1, v1, :cond_29

    if-ne p1, v0, :cond_1b

    goto :goto_29

    .line 3524
    :cond_1b
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteSessionController:Lcom/android/internal/telephony/satellite/SatelliteSessionController;

    if-eqz v0, :cond_23

    .line 3525
    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->onSatelliteModemStateChanged(I)V

    goto :goto_7d

    .line 3527
    :cond_23
    const-string p1, "handleEventSatelliteModemStateChanged: mSatelliteSessionController is null"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->ploge(Ljava/lang/String;)V

    goto :goto_7d

    .line 3501
    :cond_29
    :goto_29
    iget-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteEnabledLock:Ljava/lang/Object;

    monitor-enter v2

    const/4 v3, 0x0

    if-eq p1, v1, :cond_64

    .line 3502
    :try_start_2f
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteEnabled:Ljava/lang/Boolean;

    if-eqz v1, :cond_3c

    .line 3503
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->isSatelliteEnabled()Z

    move-result v1

    if-eqz v1, :cond_41

    goto :goto_3c

    :catchall_3a
    move-exception p0

    goto :goto_80

    :cond_3c
    :goto_3c
    iget-boolean v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mWaitingForDisableSatelliteModemResponse:Z

    if-nez v1, :cond_41

    goto :goto_64

    .line 3516
    :cond_41
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Either waiting for the response of disabling satellite modem or the event should be ignored because isSatelliteEnabled="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3518
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->isSatelliteEnabled()Z

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", mIsSatelliteEnabled="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteEnabled:Ljava/lang/Boolean;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 3516
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    goto :goto_7a

    :cond_64
    :goto_64
    if-ne p1, v0, :cond_68

    move p1, v3

    goto :goto_69

    :cond_68
    const/4 p1, 0x7

    .line 3509
    :goto_69
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteEnabledRequestLock:Ljava/lang/Object;

    monitor-enter v0
    :try_end_6c
    .catchall {:try_start_2f .. :try_end_6c} :catchall_3a

    .line 3510
    :try_start_6c
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteEnabledRequest:Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;

    if-eqz v1, :cond_75

    .line 3511
    iget-object v1, v1, Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;->callback:Ljava/util/function/Consumer;

    goto :goto_76

    :catchall_73
    move-exception p0

    goto :goto_7e

    :cond_75
    const/4 v1, 0x0

    .line 3513
    :goto_76
    monitor-exit v0
    :try_end_77
    .catchall {:try_start_6c .. :try_end_77} :catchall_73

    .line 3514
    :try_start_77
    invoke-direct {p0, p1, v1}, Lcom/android/internal/telephony/satellite/SatelliteController;->moveSatelliteToOffStateAndCleanUpResources(ILjava/util/function/Consumer;)V

    .line 3521
    :goto_7a
    iput-boolean v3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mWaitingForSatelliteModemOff:Z

    .line 3522
    monitor-exit v2
    :try_end_7d
    .catchall {:try_start_77 .. :try_end_7d} :catchall_3a

    :goto_7d
    return-void

    .line 3513
    :goto_7e
    :try_start_7e
    monitor-exit v0
    :try_end_7f
    .catchall {:try_start_7e .. :try_end_7f} :catchall_73

    :try_start_7f
    throw p0

    .line 3522
    :goto_80
    monitor-exit v2
    :try_end_81
    .catchall {:try_start_7f .. :try_end_81} :catchall_3a

    throw p0
.end method

.method private blacklist handleEventSatelliteProvisionStateChanged(Z)V
    .registers 5

    .line 3475
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleSatelliteProvisionStateChangedEvent: provisioned="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 3477
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteViaOemProvisionLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3478
    :try_start_17
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->persistOemEnabledSatelliteProvisionStatus(Z)V

    .line 3479
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteViaOemProvisioned:Ljava/lang/Boolean;

    .line 3480
    monitor-exit v0
    :try_end_21
    .catchall {:try_start_17 .. :try_end_21} :catchall_3d

    .line 3482
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 3483
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteProvisionStateChangedListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    new-instance v2, Lcom/android/internal/telephony/satellite/SatelliteController$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/internal/telephony/satellite/SatelliteController$$ExternalSyntheticLambda3;-><init>(Lcom/android/internal/telephony/satellite/SatelliteController;ZLjava/util/List;)V

    invoke-interface {v1, v2}, Ljava/util/Collection;->forEach(Ljava/util/function/Consumer;)V

    .line 3491
    new-instance p1, Lcom/android/internal/telephony/satellite/SatelliteController$$ExternalSyntheticLambda4;

    invoke-direct {p1, p0}, Lcom/android/internal/telephony/satellite/SatelliteController$$ExternalSyntheticLambda4;-><init>(Lcom/android/internal/telephony/satellite/SatelliteController;)V

    invoke-interface {v0, p1}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    return-void

    :catchall_3d
    move-exception p0

    .line 3480
    :try_start_3e
    monitor-exit v0
    :try_end_3f
    .catchall {:try_start_3e .. :try_end_3f} :catchall_3d

    throw p0
.end method

.method private blacklist handleEventSatelliteSupportedStateChanged(Z)V
    .registers 11

    .line 3584
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleSatelliteSupportedStateChangedEvent: supported="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 3586
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteSupportedLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3587
    :try_start_17
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteSupported:Ljava/lang/Boolean;

    if-eqz v1, :cond_25

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-ne v1, p1, :cond_25

    .line 3592
    monitor-exit v0

    return-void

    :catchall_23
    move-exception p0

    goto :goto_74

    .line 3595
    :cond_25
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->updateSatelliteSupportedStateWhenSatelliteServiceConnected(Z)V

    .line 3599
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteEnabledLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_2b
    .catchall {:try_start_17 .. :try_end_2b} :catchall_23

    if-nez p1, :cond_4e

    .line 3600
    :try_start_2d
    iget-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteEnabled:Ljava/lang/Boolean;

    if-eqz v2, :cond_4e

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_4e

    .line 3601
    const-string v2, "Invoke requestSatelliteEnabled(), supported=false, mIsSatelliteEnabled=true"

    invoke-direct {p0, v2}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 3603
    new-instance v8, Lcom/android/internal/telephony/satellite/SatelliteController$12;

    invoke-direct {v8, p0}, Lcom/android/internal/telephony/satellite/SatelliteController$12;-><init>(Lcom/android/internal/telephony/satellite/SatelliteController;)V

    const v4, 0x7fffffff

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v3, p0

    invoke-virtual/range {v3 .. v8}, Lcom/android/internal/telephony/satellite/SatelliteController;->requestSatelliteEnabled(IZZZLcom/android/internal/telephony/IIntegerConsumer;)V

    goto :goto_4e

    :catchall_4c
    move-exception p0

    goto :goto_72

    .line 3616
    :cond_4e
    :goto_4e
    monitor-exit v1
    :try_end_4f
    .catchall {:try_start_2d .. :try_end_4f} :catchall_4c

    .line 3617
    :try_start_4f
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteSupported:Ljava/lang/Boolean;

    .line 3618
    monitor-exit v0
    :try_end_56
    .catchall {:try_start_4f .. :try_end_56} :catchall_23

    .line 3620
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 3621
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteSupportedStateChangedListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    new-instance v2, Lcom/android/internal/telephony/satellite/SatelliteController$$ExternalSyntheticLambda8;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/internal/telephony/satellite/SatelliteController$$ExternalSyntheticLambda8;-><init>(Lcom/android/internal/telephony/satellite/SatelliteController;ZLjava/util/List;)V

    invoke-interface {v1, v2}, Ljava/util/Collection;->forEach(Ljava/util/function/Consumer;)V

    .line 3629
    new-instance p1, Lcom/android/internal/telephony/satellite/SatelliteController$$ExternalSyntheticLambda9;

    invoke-direct {p1, p0}, Lcom/android/internal/telephony/satellite/SatelliteController$$ExternalSyntheticLambda9;-><init>(Lcom/android/internal/telephony/satellite/SatelliteController;)V

    invoke-interface {v0, p1}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    return-void

    .line 3616
    :goto_72
    :try_start_72
    monitor-exit v1
    :try_end_73
    .catchall {:try_start_72 .. :try_end_73} :catchall_4c

    :try_start_73
    throw p0

    .line 3618
    :goto_74
    monitor-exit v0
    :try_end_75
    .catchall {:try_start_73 .. :try_end_75} :catchall_23

    throw p0
.end method

.method private blacklist handleEventServiceStateChanged()V
    .registers 1

    .line 4366
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->handleServiceStateForSatelliteConnectionViaCarrier()V

    .line 4367
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->determineSystemNotification()V

    return-void
.end method

.method private blacklist handleEventWaitForSatelliteEnablingResponseTimedOut(Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;)V
    .registers 10
    .param p1    # Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 4591
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Timed out to wait for response of the satellite enabling request ID="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p1, Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;->requestId:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", enableSatellite="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p1, Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;->enableSatellite:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogw(Ljava/lang/String;)V

    .line 4594
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteEnabledRequestLock:Ljava/lang/Object;

    monitor-enter v0

    .line 4595
    :try_start_23
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteEnabledRequest:Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;

    const/4 v2, 0x0

    if-eqz v1, :cond_4f

    .line 4596
    iget-boolean v3, v1, Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;->enableSatellite:Z

    if-eqz v3, :cond_44

    iget-boolean v3, p1, Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;->enableSatellite:Z

    if-nez v3, :cond_44

    iget-boolean v3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mWaitingForRadioDisabled:Z

    if-eqz v3, :cond_44

    .line 4600
    iget-object v1, v1, Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;->callback:Ljava/util/function/Consumer;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 4601
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->resetSatelliteEnabledRequest()V

    goto :goto_4f

    :catchall_41
    move-exception p0

    goto/16 :goto_10e

    .line 4602
    :cond_44
    iget-wide v3, v1, Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;->requestId:J

    iget-wide v5, p1, Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;->requestId:J

    cmp-long v1, v3, v5

    if-nez v1, :cond_4f

    .line 4603
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->resetSatelliteEnabledRequest()V

    .line 4606
    :cond_4f
    :goto_4f
    monitor-exit v0
    :try_end_50
    .catchall {:try_start_23 .. :try_end_50} :catchall_41

    .line 4607
    iget-object v0, p1, Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;->callback:Ljava/util/function/Consumer;

    const/16 v1, 0x18

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 4609
    iget-object v3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteEnabledLock:Ljava/lang/Object;

    monitor-enter v3

    .line 4610
    :try_start_5e
    iget-boolean p1, p1, Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;->enableSatellite:Z

    const/4 v0, 0x0

    const-wide/16 v4, 0x0

    if-eqz p1, :cond_c4

    .line 4611
    iget-boolean p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mWaitingForDisableSatelliteModemResponse:Z

    if-nez p1, :cond_95

    iget-boolean p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mWaitingForSatelliteModemOff:Z

    if-nez p1, :cond_95

    .line 4612
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->resetSatelliteEnabledRequest()V

    .line 4613
    new-instance p1, Lcom/android/internal/telephony/satellite/SatelliteController$14;

    invoke-direct {p1, p0}, Lcom/android/internal/telephony/satellite/SatelliteController$14;-><init>(Lcom/android/internal/telephony/satellite/SatelliteController;)V

    .line 4621
    new-instance v6, Lcom/android/internal/telephony/data/AccessNetworksManager$QualifiedNetworksServiceCallback$$ExternalSyntheticLambda0;

    invoke-direct {v6, p1}, Lcom/android/internal/telephony/data/AccessNetworksManager$QualifiedNetworksServiceCallback$$ExternalSyntheticLambda0;-><init>(Lcom/android/internal/telephony/IIntegerConsumer;)V

    invoke-static {v6}, Lcom/android/internal/util/FunctionalUtils;->ignoreRemoteException(Lcom/android/internal/util/FunctionalUtils$RemoteExceptionIgnoringConsumer;)Ljava/util/function/Consumer;

    move-result-object p1

    .line 4622
    new-instance v6, Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;

    invoke-direct {v6, v2, v2, v2, p1}, Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;-><init>(ZZZLjava/util/function/Consumer;)V

    .line 4624
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteEnabledRequestLock:Ljava/lang/Object;

    monitor-enter p1
    :try_end_86
    .catchall {:try_start_5e .. :try_end_86} :catchall_8f

    .line 4625
    :try_start_86
    iput-object v6, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteEnabledRequest:Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;

    .line 4626
    monitor-exit p1
    :try_end_89
    .catchall {:try_start_86 .. :try_end_89} :catchall_92

    const/16 p1, 0xb

    .line 4627
    :try_start_8b
    invoke-direct {p0, p1, v6, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->sendRequestAsync(ILjava/lang/Object;Lcom/android/internal/telephony/Phone;)V
    :try_end_8e
    .catchall {:try_start_8b .. :try_end_8e} :catchall_8f

    goto :goto_95

    :catchall_8f
    move-exception p0

    goto/16 :goto_10c

    :catchall_92
    move-exception p0

    .line 4626
    :try_start_93
    monitor-exit p1
    :try_end_94
    .catchall {:try_start_93 .. :try_end_94} :catchall_92

    :try_start_94
    throw p0

    .line 4629
    :cond_95
    :goto_95
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->notifyEnablementFailedToSatelliteSessionController()V

    .line 4630
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mControllerMetricsStats:Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;

    invoke-virtual {p1}, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->reportServiceEnablementFailCount()V

    .line 4631
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSessionMetricsStats:Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;

    invoke-virtual {p1, v1}, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->setInitializationResult(I)Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;

    move-result-object p1

    .line 4632
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->getSupportedNtnRadioTechnology()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->setSatelliteTechnology(I)Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;

    move-result-object p1

    .line 4634
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v6, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSessionProcessingTimeStamp:J

    sub-long/2addr v0, v6

    .line 4633
    invoke-virtual {p1, v0, v1}, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->setInitializationProcessingTime(J)Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;

    move-result-object p1

    iget-boolean v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsDemoModeEnabled:Z

    .line 4635
    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->setIsDemoMode(Z)Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;

    move-result-object p1

    .line 4636
    invoke-virtual {p1}, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->reportSessionMetrics()V

    .line 4637
    iput-wide v4, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSessionStartTimeStamp:J

    .line 4638
    iput-wide v4, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSessionProcessingTimeStamp:J

    goto :goto_108

    .line 4643
    :cond_c4
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mNeedsSatellitePointingLock:Ljava/lang/Object;

    monitor-enter p1
    :try_end_c7
    .catchall {:try_start_94 .. :try_end_c7} :catchall_8f

    .line 4644
    :try_start_c7
    iget-boolean v6, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mNeedsSatellitePointing:Z

    if-eqz v6, :cond_d3

    .line 4645
    iget-object v6, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mPointingAppController:Lcom/android/internal/telephony/satellite/PointingAppController;

    invoke-virtual {v6}, Lcom/android/internal/telephony/satellite/PointingAppController;->removeListenerForPointingUI()V

    goto :goto_d3

    :catchall_d1
    move-exception p0

    goto :goto_10a

    .line 4647
    :cond_d3
    :goto_d3
    monitor-exit p1
    :try_end_d4
    .catchall {:try_start_c7 .. :try_end_d4} :catchall_d1

    .line 4648
    :try_start_d4
    invoke-direct {p0, v1, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->moveSatelliteToOffStateAndCleanUpResources(ILjava/util/function/Consumer;)V

    .line 4649
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mControllerMetricsStats:Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;

    invoke-virtual {p1}, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->onSatelliteDisabled()V

    .line 4650
    iput-boolean v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mWaitingForDisableSatelliteModemResponse:Z

    .line 4651
    iput-boolean v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mWaitingForSatelliteModemOff:Z

    .line 4652
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSessionMetricsStats:Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;

    invoke-virtual {p1, v1}, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->setTerminationResult(I)Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;

    move-result-object p1

    .line 4653
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->getSupportedNtnRadioTechnology()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->setSatelliteTechnology(I)Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;

    move-result-object p1

    .line 4655
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v6, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSessionProcessingTimeStamp:J

    sub-long/2addr v0, v6

    .line 4654
    invoke-virtual {p1, v0, v1}, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->setTerminationProcessingTime(J)Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;

    move-result-object p1

    .line 4656
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->calculateSessionDurationTimeSec()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->setSessionDurationSec(I)Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;

    move-result-object p1

    .line 4657
    invoke-virtual {p1}, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->reportSessionMetrics()V

    .line 4658
    iput-wide v4, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSessionStartTimeStamp:J

    .line 4659
    iput-wide v4, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSessionProcessingTimeStamp:J

    .line 4661
    :goto_108
    monitor-exit v3
    :try_end_109
    .catchall {:try_start_d4 .. :try_end_109} :catchall_8f

    return-void

    .line 4647
    :goto_10a
    :try_start_10a
    monitor-exit p1
    :try_end_10b
    .catchall {:try_start_10a .. :try_end_10b} :catchall_d1

    :try_start_10b
    throw p0

    .line 4661
    :goto_10c
    monitor-exit v3
    :try_end_10d
    .catchall {:try_start_10b .. :try_end_10d} :catchall_8f

    throw p0

    .line 4606
    :goto_10e
    :try_start_10e
    monitor-exit v0
    :try_end_10f
    .catchall {:try_start_10e .. :try_end_10f} :catchall_41

    throw p0
.end method

.method private blacklist handleIsSatelliteProvisionedDoneEvent(Landroid/os/AsyncResult;)V
    .registers 7
    .param p1    # Landroid/os/AsyncResult;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 4521
    iget-object v0, p1, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v0, Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteControllerHandlerRequest;

    .line 4522
    const-string v1, "handleIsSatelliteProvisionedDoneEvent"

    invoke-static {p1, v1}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->getSatelliteError(Landroid/os/AsyncResult;Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_21

    .line 4526
    iget-object p1, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-nez p1, :cond_1a

    .line 4527
    const-string p1, "handleIsSatelliteProvisionedDoneEvent: result is null"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->ploge(Ljava/lang/String;)V

    const/4 v1, 0x6

    :cond_18
    move p1, v3

    goto :goto_2b

    .line 4530
    :cond_1a
    check-cast p1, [I

    aget p1, p1, v3

    if-ne p1, v2, :cond_18

    goto :goto_2a

    :cond_21
    const/16 p1, 0xb

    if-ne v1, p1, :cond_18

    .line 4533
    const-string p1, "handleIsSatelliteProvisionedDoneEvent: Modem does not support this request"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    :goto_2a
    move p1, v2

    :goto_2b
    if-eqz p1, :cond_34

    .line 4537
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->getPersistedOemEnabledSatelliteProvisionStatus()Z

    move-result v4

    if-eqz v4, :cond_34

    goto :goto_35

    :cond_34
    move v2, v3

    .line 4538
    :goto_35
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isSatelliteProvisionedInModem="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, ", isSatelliteViaOemProvisioned="

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 4540
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    .line 4541
    const-string v3, "satellite_provisioned"

    invoke-virtual {p1, v3, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 4542
    iget-object v3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteViaOemProvisionLock:Ljava/lang/Object;

    monitor-enter v3

    .line 4543
    :try_start_5e
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iput-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteViaOemProvisioned:Ljava/lang/Boolean;

    .line 4544
    monitor-exit v3
    :try_end_65
    .catchall {:try_start_5e .. :try_end_65} :catchall_6d

    .line 4545
    iget-object p0, v0, Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteControllerHandlerRequest;->argument:Ljava/lang/Object;

    check-cast p0, Landroid/os/ResultReceiver;

    invoke-virtual {p0, v1, p1}, Landroid/os/ResultReceiver;->send(ILandroid/os/Bundle;)V

    return-void

    :catchall_6d
    move-exception p0

    .line 4544
    :try_start_6e
    monitor-exit v3
    :try_end_6f
    .catchall {:try_start_6e .. :try_end_6f} :catchall_6d

    throw p0
.end method

.method private blacklist handlePersistentLoggingOnSessionEnd(Z)V
    .registers 3

    .line 4987
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mPersistentLogger:Landroid/telephony/PersistentLogger;

    if-nez v0, :cond_5

    return-void

    .line 4990
    :cond_5
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mContext:Landroid/content/Context;

    .line 4991
    invoke-static {p0}, Landroid/telephony/DropBoxManagerLoggerBackend;->getInstance(Landroid/content/Context;)Landroid/telephony/DropBoxManagerLoggerBackend;

    move-result-object p0

    if-eqz p1, :cond_10

    .line 4994
    invoke-virtual {p0}, Landroid/telephony/DropBoxManagerLoggerBackend;->flushAsync()V

    :cond_10
    const/4 p1, 0x0

    .line 4997
    invoke-virtual {p0, p1}, Landroid/telephony/DropBoxManagerLoggerBackend;->setLoggingEnabled(Z)V

    return-void
.end method

.method private blacklist handlePersistentLoggingOnSessionStart(Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;)V
    .registers 3

    .line 4978
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mPersistentLogger:Landroid/telephony/PersistentLogger;

    if-nez v0, :cond_5

    return-void

    .line 4981
    :cond_5
    iget-boolean p1, p1, Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;->isEmergency:Z

    if-eqz p1, :cond_13

    .line 4982
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mContext:Landroid/content/Context;

    invoke-static {p0}, Landroid/telephony/DropBoxManagerLoggerBackend;->getInstance(Landroid/content/Context;)Landroid/telephony/DropBoxManagerLoggerBackend;

    move-result-object p0

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Landroid/telephony/DropBoxManagerLoggerBackend;->setLoggingEnabled(Z)V

    :cond_13
    return-void
.end method

.method private blacklist handleRequestSatelliteAttachRestrictionForCarrierCmd(Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteControllerHandlerRequest;)V
    .registers 4

    .line 3332
    iget-object p1, p1, Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteControllerHandlerRequest;->argument:Ljava/lang/Object;

    check-cast p1, Lcom/android/internal/telephony/satellite/SatelliteController$RequestHandleSatelliteAttachRestrictionForCarrierArgument;

    .line 3335
    iget v0, p1, Lcom/android/internal/telephony/satellite/SatelliteController$RequestHandleSatelliteAttachRestrictionForCarrierArgument;->reason:I

    if-nez v0, :cond_1b

    .line 3336
    iget v0, p1, Lcom/android/internal/telephony/satellite/SatelliteController$RequestHandleSatelliteAttachRestrictionForCarrierArgument;->subId:I

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->persistSatelliteAttachEnabledForCarrierSetting(I)Z

    move-result v0

    if-nez v0, :cond_1b

    .line 3337
    iget-object p0, p1, Lcom/android/internal/telephony/satellite/SatelliteController$RequestHandleSatelliteAttachRestrictionForCarrierArgument;->callback:Ljava/util/function/Consumer;

    const/4 p1, 0x6

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void

    .line 3342
    :cond_1b
    iget v0, p1, Lcom/android/internal/telephony/satellite/SatelliteController$RequestHandleSatelliteAttachRestrictionForCarrierArgument;->subId:I

    iget v1, p1, Lcom/android/internal/telephony/satellite/SatelliteController$RequestHandleSatelliteAttachRestrictionForCarrierArgument;->reason:I

    iget-object p1, p1, Lcom/android/internal/telephony/satellite/SatelliteController$RequestHandleSatelliteAttachRestrictionForCarrierArgument;->callback:Ljava/util/function/Consumer;

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->evaluateEnablingSatelliteForCarrier(IILjava/util/function/Consumer;)V

    return-void
.end method

.method private blacklist handleSatelliteEnabled(Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteControllerHandlerRequest;)V
    .registers 7

    .line 3303
    iget-object v0, p1, Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteControllerHandlerRequest;->argument:Ljava/lang/Object;

    check-cast v0, Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;

    .line 3305
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->handlePersistentLoggingOnSessionStart(Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;)V

    .line 3306
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteSessionController:Lcom/android/internal/telephony/satellite/SatelliteSessionController;

    if-eqz v1, :cond_11

    .line 3307
    iget-boolean v2, v0, Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;->enableSatellite:Z

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->onSatelliteEnablementStarted(Z)V

    goto :goto_16

    .line 3309
    :cond_11
    const-string v1, "handleSatelliteEnabled: mSatelliteSessionController is not initialized yet"

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/satellite/SatelliteController;->ploge(Ljava/lang/String;)V

    .line 3312
    :goto_16
    iget-boolean v1, v0, Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;->enableSatellite:Z

    if-nez v1, :cond_2f

    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteModemInterface:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    invoke-virtual {v1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->isSatelliteServiceSupported()Z

    move-result v1

    if-eqz v1, :cond_2f

    .line 3313
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteEnabledLock:Ljava/lang/Object;

    monitor-enter v1

    const/4 v2, 0x1

    .line 3314
    :try_start_26
    iput-boolean v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mWaitingForDisableSatelliteModemResponse:Z

    .line 3315
    iput-boolean v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mWaitingForSatelliteModemOff:Z

    .line 3316
    monitor-exit v1

    goto :goto_2f

    :catchall_2c
    move-exception p0

    monitor-exit v1
    :try_end_2e
    .catchall {:try_start_26 .. :try_end_2e} :catchall_2c

    throw p0

    :cond_2f
    :goto_2f
    const/16 v1, 0xc

    .line 3319
    invoke-virtual {p0, v1, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    .line 3320
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteModemInterface:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    iget-boolean v2, v0, Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;->enableSatellite:Z

    iget-boolean v3, v0, Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;->enableDemoMode:Z

    iget-boolean v4, v0, Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;->isEmergency:Z

    invoke-virtual {v1, v2, v3, v4, p1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->requestSatelliteEnabled(ZZZLandroid/os/Message;)V

    .line 3322
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->startWaitForSatelliteEnablingResponseTimer(Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;)V

    .line 3324
    iget-boolean p1, v0, Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;->enableSatellite:Z

    if-eqz p1, :cond_4d

    .line 3325
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSessionStartTimeStamp:J

    .line 3327
    :cond_4d
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSessionProcessingTimeStamp:J

    return-void
.end method

.method private blacklist handleServiceStateForSatelliteConnectionViaCarrier()V
    .registers 12

    .line 4371
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getPhones()[Lcom/android/internal/telephony/Phone;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_7
    if-ge v3, v1, :cond_e5

    aget-object v4, v0, v3

    .line 4372
    invoke-virtual {v4}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v5

    .line 4373
    invoke-interface {v4}, Lcom/android/internal/telephony/PhoneInternalInterface;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v6

    if-nez v6, :cond_17

    goto/16 :goto_df

    .line 4378
    :cond_17
    iget-object v7, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteConnectedLock:Ljava/lang/Object;

    monitor-enter v7

    .line 4379
    :try_start_1a
    iget-object v8, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mCarrierRoamingSatelliteSessionStatsMap:Ljava/util/Map;

    .line 4380
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/internal/telephony/satellite/metrics/CarrierRoamingSatelliteSessionStats;

    .line 4382
    invoke-virtual {v6}, Landroid/telephony/ServiceState;->isUsingNonTerrestrialNetwork()Z

    move-result v9

    if-eqz v9, :cond_71

    if-eqz v8, :cond_40

    .line 4384
    invoke-virtual {v8, v4}, Lcom/android/internal/telephony/satellite/metrics/CarrierRoamingSatelliteSessionStats;->onSignalStrength(Lcom/android/internal/telephony/Phone;)V

    .line 4385
    iget-object v9, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mWasSatelliteConnectedViaCarrier:Landroid/util/SparseBooleanArray;

    invoke-virtual {v9, v5}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v9

    if-nez v9, :cond_40

    .line 4387
    invoke-virtual {v8, v4}, Lcom/android/internal/telephony/satellite/metrics/CarrierRoamingSatelliteSessionStats;->onConnectionStart(Lcom/android/internal/telephony/Phone;)V

    goto :goto_40

    :catchall_3d
    move-exception p0

    goto/16 :goto_e3

    .line 4391
    :cond_40
    :goto_40
    invoke-direct {p0, v5}, Lcom/android/internal/telephony/satellite/SatelliteController;->resetCarrierRoamingSatelliteModeParams(I)V

    .line 4392
    iget-object v8, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mWasSatelliteConnectedViaCarrier:Landroid/util/SparseBooleanArray;

    const/4 v9, 0x1

    invoke-virtual {v8, v5, v9}, Landroid/util/SparseBooleanArray;->put(IZ)V

    .line 4395
    invoke-virtual {v6}, Landroid/telephony/ServiceState;->getNetworkRegistrationInfoList()Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_51
    :goto_51
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_db

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/telephony/NetworkRegistrationInfo;

    .line 4396
    invoke-virtual {v8}, Landroid/telephony/NetworkRegistrationInfo;->isNonTerrestrialNetwork()Z

    move-result v9

    if-eqz v9, :cond_51

    .line 4397
    iget-object v9, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatModeCapabilitiesForCarrierRoaming:Ljava/util/Map;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    .line 4398
    invoke-virtual {v8}, Landroid/telephony/NetworkRegistrationInfo;->getAvailableServices()Ljava/util/List;

    move-result-object v8

    .line 4397
    invoke-interface {v9, v10, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_51

    .line 4402
    :cond_71
    iget-object v9, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mWasSatelliteConnectedViaCarrier:Landroid/util/SparseBooleanArray;

    invoke-virtual {v9, v5}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v9

    .line 4403
    invoke-direct {p0, v6}, Lcom/android/internal/telephony/satellite/SatelliteController;->getWwanIsInService(Landroid/telephony/ServiceState;)Z

    move-result v6

    if-eqz v6, :cond_81

    .line 4404
    invoke-direct {p0, v5}, Lcom/android/internal/telephony/satellite/SatelliteController;->resetCarrierRoamingSatelliteModeParams(I)V

    goto :goto_d6

    :cond_81
    if-eqz v9, :cond_d6

    .line 4408
    iget-object v6, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mLastSatelliteDisconnectedTimesMillis:Landroid/util/SparseArray;

    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->getElapsedRealtime()J

    move-result-wide v9

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-virtual {v6, v5, v9}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 4410
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "sendMessageDelayed subId:"

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, " phoneId:"

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4411
    invoke-virtual {v4}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, " time:"

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4412
    invoke-direct {p0, v5}, Lcom/android/internal/telephony/satellite/SatelliteController;->getSatelliteConnectionHysteresisTimeMillis(I)J

    move-result-wide v9

    invoke-virtual {v6, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 4410
    invoke-direct {p0, v6}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 4414
    invoke-virtual {v4}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/16 v9, 0x2a

    .line 4413
    invoke-virtual {p0, v9, v6}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v6

    .line 4415
    invoke-direct {p0, v5}, Lcom/android/internal/telephony/satellite/SatelliteController;->getSatelliteConnectionHysteresisTimeMillis(I)J

    move-result-wide v9

    .line 4413
    invoke-virtual {p0, v6, v9, v10}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    if-eqz v8, :cond_d6

    .line 4419
    invoke-virtual {v8}, Lcom/android/internal/telephony/satellite/metrics/CarrierRoamingSatelliteSessionStats;->onConnectionEnd()V

    .line 4422
    :cond_d6
    :goto_d6
    iget-object v6, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mWasSatelliteConnectedViaCarrier:Landroid/util/SparseBooleanArray;

    invoke-virtual {v6, v5, v2}, Landroid/util/SparseBooleanArray;->put(IZ)V

    .line 4424
    :cond_db
    invoke-direct {p0, v4}, Lcom/android/internal/telephony/satellite/SatelliteController;->updateLastNotifiedNtnModeAndNotify(Lcom/android/internal/telephony/Phone;)V

    .line 4425
    monitor-exit v7

    :goto_df
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_7

    :goto_e3
    monitor-exit v7
    :try_end_e4
    .catchall {:try_start_1a .. :try_end_e4} :catchall_3d

    throw p0

    :cond_e5
    return-void
.end method

.method private blacklist handleSetSatellitePlmnInfoDoneEvent(Landroid/os/Message;)V
    .registers 2

    .line 3835
    iget-object p0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p0, Landroid/os/AsyncResult;

    .line 3836
    const-string p1, "handleSetSatellitePlmnInfoCmd"

    invoke-static {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->getSatelliteError(Landroid/os/AsyncResult;Ljava/lang/String;)I

    return-void
.end method

.method private blacklist handleStartSatelliteTransmissionUpdatesDone(Landroid/os/AsyncResult;)V
    .registers 5
    .param p1    # Landroid/os/AsyncResult;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 3211
    iget-object v0, p1, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v0, Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteControllerHandlerRequest;

    .line 3212
    iget-object v0, v0, Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteControllerHandlerRequest;->argument:Ljava/lang/Object;

    check-cast v0, Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteTransmissionUpdateArgument;

    .line 3214
    const-string v1, "handleStartSatelliteTransmissionUpdatesDone"

    invoke-static {p1, v1}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->getSatelliteError(Landroid/os/AsyncResult;Ljava/lang/String;)I

    move-result p1

    .line 3216
    iget-object v1, v0, Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteTransmissionUpdateArgument;->errorCallback:Ljava/util/function/Consumer;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    if-eqz p1, :cond_2b

    .line 3219
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mPointingAppController:Lcom/android/internal/telephony/satellite/PointingAppController;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Lcom/android/internal/telephony/satellite/PointingAppController;->setStartedSatelliteTransmissionUpdates(Z)V

    .line 3222
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mPointingAppController:Lcom/android/internal/telephony/satellite/PointingAppController;

    iget p1, v0, Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteTransmissionUpdateArgument;->subId:I

    iget-object v1, v0, Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteTransmissionUpdateArgument;->errorCallback:Ljava/util/function/Consumer;

    iget-object v0, v0, Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteTransmissionUpdateArgument;->callback:Landroid/telephony/satellite/ISatelliteTransmissionUpdateCallback;

    invoke-virtual {p0, p1, v1, v0}, Lcom/android/internal/telephony/satellite/PointingAppController;->unregisterForSatelliteTransmissionUpdates(ILjava/util/function/Consumer;Landroid/telephony/satellite/ISatelliteTransmissionUpdateCallback;)V

    goto :goto_31

    .line 3225
    :cond_2b
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mPointingAppController:Lcom/android/internal/telephony/satellite/PointingAppController;

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/satellite/PointingAppController;->setStartedSatelliteTransmissionUpdates(Z)V

    :goto_31
    return-void
.end method

.method private blacklist hasReasonToRestrictSatelliteCommunicationForCarrier(I)Z
    .registers 4

    .line 4134
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteEnabledLock:Ljava/lang/Object;

    monitor-enter v0

    .line 4135
    :try_start_3
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteAttachRestrictionForCarrierArray:Ljava/util/Map;

    .line 4136
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {p0, p1, v1}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    monitor-exit v0

    return p0

    :catchall_1b
    move-exception p0

    .line 4137
    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_3 .. :try_end_1d} :catchall_1b

    throw p0
.end method

.method private blacklist isFoldable(Landroid/content/Context;)Z
    .registers 2

    .line 3700
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const p1, 0x1070079

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object p0

    array-length p0, p0

    if-lez p0, :cond_10

    const/4 p0, 0x1

    goto :goto_11

    :cond_10
    const/4 p0, 0x0

    :goto_11
    return p0
.end method

.method private blacklist isHandoverTypeValid(I)Z
    .registers 3

    .line 0
    const/4 p0, 0x1

    if-eq p1, p0, :cond_8

    const/4 v0, 0x2

    if-ne p1, v0, :cond_7

    goto :goto_8

    :cond_7
    const/4 p0, 0x0

    :cond_8
    :goto_8
    return p0
.end method

.method private blacklist isMockModemAllowed()Z
    .registers 2

    .line 3812
    sget-boolean p0, Lcom/android/internal/telephony/satellite/SatelliteController;->DEBUG:Z

    if-nez p0, :cond_d

    const-string p0, "persist.radio.allow_mock_modem"

    const/4 v0, 0x0

    invoke-static {p0, v0}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_e

    :cond_d
    const/4 v0, 0x1

    :cond_e
    return v0
.end method

.method private blacklist isSatelliteAttachEnabledForCarrierByUser(I)Z
    .registers 9

    .line 4082
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteEnabledLock:Ljava/lang/Object;

    monitor-enter v0

    .line 4083
    :try_start_3
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteAttachRestrictionForCarrierArray:Ljava/util/Map;

    .line 4084
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    const/4 v2, 0x0

    if-eqz v1, :cond_21

    .line 4087
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    .line 4086
    invoke-interface {v1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    monitor-exit v0

    return p0

    :catchall_1e
    move-exception p0

    goto/16 :goto_bf

    .line 4089
    :cond_21
    const-string v1, "isSatelliteAttachEnabledForCarrierByUser() no correspondent cache, load from persist storage"

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V
    :try_end_26
    .catchall {:try_start_3 .. :try_end_26} :catchall_1e

    .line 4092
    :try_start_26
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    const-string v3, "satellite_attach_enabled_for_carrier"

    iget-object v4, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mContext:Landroid/content/Context;

    .line 4095
    invoke-virtual {v4}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mContext:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object v5

    .line 4093
    invoke-virtual {v1, p1, v3, v4, v5}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getSubscriptionProperty(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_54

    .line 4098
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isSatelliteAttachEnabledForCarrierByUser: invalid subId, subId="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->ploge(Ljava/lang/String;)V
    :try_end_50
    .catch Ljava/lang/IllegalArgumentException; {:try_start_26 .. :try_end_50} :catch_52
    .catch Ljava/lang/SecurityException; {:try_start_26 .. :try_end_50} :catch_52
    .catchall {:try_start_26 .. :try_end_50} :catchall_1e

    .line 4100
    :try_start_50
    monitor-exit v0
    :try_end_51
    .catchall {:try_start_50 .. :try_end_51} :catchall_1e

    return v2

    :catch_52
    move-exception p1

    goto :goto_a9

    .line 4103
    :cond_54
    :try_start_54
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_75

    .line 4104
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isSatelliteAttachEnabledForCarrierByUser: no data for subId("

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->ploge(Ljava/lang/String;)V
    :try_end_73
    .catch Ljava/lang/IllegalArgumentException; {:try_start_54 .. :try_end_73} :catch_52
    .catch Ljava/lang/SecurityException; {:try_start_54 .. :try_end_73} :catch_52
    .catchall {:try_start_54 .. :try_end_73} :catchall_1e

    .line 4106
    :try_start_73
    monitor-exit v0
    :try_end_74
    .catchall {:try_start_73 .. :try_end_74} :catchall_1e

    return v2

    .line 4109
    :cond_75
    :try_start_75
    iget-object v3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteEnabledLock:Ljava/lang/Object;

    monitor-enter v3
    :try_end_78
    .catch Ljava/lang/IllegalArgumentException; {:try_start_75 .. :try_end_78} :catch_52
    .catch Ljava/lang/SecurityException; {:try_start_75 .. :try_end_78} :catch_52
    .catchall {:try_start_75 .. :try_end_78} :catchall_1e

    .line 4110
    :try_start_78
    const-string v4, "1"

    invoke-virtual {v1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a4

    .line 4112
    iget-object v4, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteAttachRestrictionForCarrierArray:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V

    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4113
    iget-object v4, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteAttachRestrictionForCarrierArray:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v4, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    .line 4114
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 4113
    invoke-interface {p1, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_a4

    :catchall_a2
    move-exception p1

    goto :goto_a7

    .line 4116
    :cond_a4
    :goto_a4
    monitor-exit v3
    :try_end_a5
    .catchall {:try_start_78 .. :try_end_a5} :catchall_a2

    :try_start_a5
    monitor-exit v0
    :try_end_a6
    .catchall {:try_start_a5 .. :try_end_a6} :catchall_1e

    return v1

    .line 4117
    :goto_a7
    :try_start_a7
    monitor-exit v3
    :try_end_a8
    .catchall {:try_start_a7 .. :try_end_a8} :catchall_a2

    :try_start_a8
    throw p1
    :try_end_a9
    .catch Ljava/lang/IllegalArgumentException; {:try_start_a8 .. :try_end_a9} :catch_52
    .catch Ljava/lang/SecurityException; {:try_start_a8 .. :try_end_a9} :catch_52
    .catchall {:try_start_a8 .. :try_end_a9} :catchall_1e

    .line 4119
    :goto_a9
    :try_start_a9
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isSatelliteAttachEnabledForCarrierByUser: ex="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->ploge(Ljava/lang/String;)V

    .line 4120
    monitor-exit v0

    return v2

    .line 4123
    :goto_bf
    monitor-exit v0
    :try_end_c0
    .catchall {:try_start_a9 .. :try_end_c0} :catchall_1e

    throw p0
.end method

.method private blacklist isSatelliteEmergencyMessagingSupportedViaCarrier(I)Z
    .registers 3

    .line 2831
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->isSatelliteSupportedViaCarrier(I)Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 2834
    :cond_8
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->getPersistableBundle(I)Landroid/os/PersistableBundle;

    move-result-object p0

    .line 2835
    const-string p1, "emergency_messaging_supported_bool"

    invoke-virtual {p0, p1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private blacklist isSatelliteEnabledForCarrierAtModem(I)Z
    .registers 4

    .line 4238
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteEnabledLock:Ljava/lang/Object;

    monitor-enter v0

    .line 4239
    :try_start_3
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteAttachEnabledForCarrierArrayPerSub:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {p0, p1, v1}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_17
    move-exception p0

    .line 4240
    monitor-exit v0
    :try_end_19
    .catchall {:try_start_3 .. :try_end_19} :catchall_17

    throw p0
.end method

.method private blacklist isSatellitePersistentLoggingEnabled(Landroid/content/Context;Lcom/android/internal/telephony/flags/FeatureFlags;)Z
    .registers 3
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/android/internal/telephony/flags/FeatureFlags;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 4945
    invoke-interface {p2}, Lcom/android/internal/telephony/flags/FeatureFlags;->satellitePersistentLogging()Z

    move-result p0

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    .line 4949
    :cond_8
    :try_start_8
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const p1, 0x1110159

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p0
    :try_end_13
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_13} :catch_14

    return p0

    :catch_14
    const/4 p0, 0x0

    return p0
.end method

.method private blacklist isSatelliteRestrictedForCarrier(I)Z
    .registers 3

    .line 4227
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->isSatelliteAttachEnabledForCarrierByUser(I)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 4228
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->hasReasonToRestrictSatelliteCommunicationForCarrier(I)Z

    move-result p0

    if-eqz p0, :cond_d

    goto :goto_f

    :cond_d
    const/4 p0, 0x0

    goto :goto_10

    :cond_f
    :goto_f
    const/4 p0, 0x1

    :goto_10
    return p0
.end method

.method private blacklist isSatelliteSupportedViaCarrier(I)Z
    .registers 2

    .line 4068
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->getConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object p0

    const-string p1, "satellite_attach_supported_bool"

    .line 4069
    invoke-virtual {p0, p1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private blacklist isSatelliteSupportedViaOemInternal()Ljava/lang/Boolean;
    .registers 3

    .line 3125
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteSupportedLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3126
    :try_start_3
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteSupported:Ljava/lang/Boolean;

    if-eqz v1, :cond_b

    .line 3128
    monitor-exit v0

    return-object v1

    :catchall_9
    move-exception p0

    goto :goto_19

    .line 3130
    :cond_b
    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_9

    .line 3135
    new-instance v0, Lcom/android/internal/telephony/satellite/SatelliteController$8;

    invoke-direct {v0, p0, p0}, Lcom/android/internal/telephony/satellite/SatelliteController$8;-><init>(Lcom/android/internal/telephony/satellite/SatelliteController;Landroid/os/Handler;)V

    const v1, 0x7fffffff

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->requestIsSatelliteSupported(ILandroid/os/ResultReceiver;)V

    const/4 p0, 0x0

    return-object p0

    .line 3130
    :goto_19
    :try_start_19
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_19 .. :try_end_1a} :catchall_9

    throw p0
.end method

.method private blacklist isUsingNonTerrestrialNetworkViaCarrier()Landroid/util/Pair;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/Pair<",
            "Ljava/lang/Boolean;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 2843
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {p0}, Lcom/android/internal/telephony/flags/FeatureFlags;->carrierEnabledSatelliteFlag()Z

    move-result p0

    const/4 v0, 0x0

    if-nez p0, :cond_16

    .line 2844
    const-string p0, "isUsingNonTerrestrialNetwork: carrierEnabledSatelliteFlag is disabled"

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->logd(Ljava/lang/String;)V

    .line 2845
    new-instance p0, Landroid/util/Pair;

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {p0, v1, v0}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0

    .line 2847
    :cond_16
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getPhones()[Lcom/android/internal/telephony/Phone;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    :goto_1c
    if-ge v2, v1, :cond_3f

    aget-object v3, p0, v2

    .line 2848
    invoke-interface {v3}, Lcom/android/internal/telephony/PhoneInternalInterface;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v4

    if-eqz v4, :cond_3c

    .line 2849
    invoke-virtual {v4}, Landroid/telephony/ServiceState;->isUsingNonTerrestrialNetwork()Z

    move-result v4

    if-eqz v4, :cond_3c

    .line 2850
    new-instance p0, Landroid/util/Pair;

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0

    :cond_3c
    add-int/lit8 v2, v2, 0x1

    goto :goto_1c

    .line 2853
    :cond_3f
    new-instance p0, Landroid/util/Pair;

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {p0, v1, v0}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0
.end method

.method private blacklist isValidPlmnList(Ljava/util/List;)Z
    .registers 4
    .param p1    # Ljava/util/List;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 3111
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 3112
    invoke-static {v0}, Lcom/android/internal/telephony/util/TelephonyUtils;->isValidPlmn(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 3113
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Invalid PLMN = "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->ploge(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    :cond_2c
    const/4 p0, 0x1

    return p0
.end method

.method private synthetic blacklist lambda$evaluateEnablingSatelliteForCarrier$11(Ljava/lang/Integer;)V
    .registers 4

    .line 4262
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "evaluateEnablingSatelliteForCarrier: SetSatelliteAttachEnableForCarrier error code ="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic blacklist lambda$handleEventNtnSignalStrengthChanged$4(Landroid/telephony/satellite/NtnSignalStrength;Ljava/util/List;Landroid/telephony/satellite/INtnSignalStrengthCallback;)V
    .registers 6

    .line 3547
    :try_start_0
    invoke-interface {p3, p1}, Landroid/telephony/satellite/INtnSignalStrengthCallback;->onNtnSignalStrengthChanged(Landroid/telephony/satellite/NtnSignalStrength;)V
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_3} :catch_4

    goto :goto_1c

    :catch_4
    move-exception p1

    .line 3549
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleEventNtnSignalStrengthChanged RemoteException: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 3550
    invoke-interface {p2, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1c
    return-void
.end method

.method private synthetic blacklist lambda$handleEventNtnSignalStrengthChanged$5(Landroid/telephony/satellite/INtnSignalStrengthCallback;)V
    .registers 2

    .line 3554
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mNtnSignalStrengthChangedListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-interface {p1}, Landroid/telephony/satellite/INtnSignalStrengthCallback;->asBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private synthetic blacklist lambda$handleEventSatelliteCapabilitiesChanged$6(Landroid/telephony/satellite/SatelliteCapabilities;Ljava/util/List;Landroid/telephony/satellite/ISatelliteCapabilitiesCallback;)V
    .registers 6

    .line 3572
    :try_start_0
    invoke-interface {p3, p1}, Landroid/telephony/satellite/ISatelliteCapabilitiesCallback;->onSatelliteCapabilitiesChanged(Landroid/telephony/satellite/SatelliteCapabilities;)V
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_3} :catch_4

    goto :goto_1c

    :catch_4
    move-exception p1

    .line 3574
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleEventSatelliteCapabilitiesChanged RemoteException: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 3575
    invoke-interface {p2, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1c
    return-void
.end method

.method private synthetic blacklist lambda$handleEventSatelliteCapabilitiesChanged$7(Landroid/telephony/satellite/ISatelliteCapabilitiesCallback;)V
    .registers 2

    .line 3579
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteCapabilitiesChangedListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-interface {p1}, Landroid/telephony/satellite/ISatelliteCapabilitiesCallback;->asBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private synthetic blacklist lambda$handleEventSatelliteProvisionStateChanged$2(ZLjava/util/List;Landroid/telephony/satellite/ISatelliteProvisionStateCallback;)V
    .registers 6

    .line 3485
    :try_start_0
    invoke-interface {p3, p1}, Landroid/telephony/satellite/ISatelliteProvisionStateCallback;->onSatelliteProvisionStateChanged(Z)V
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_3} :catch_4

    goto :goto_1c

    :catch_4
    move-exception p1

    .line 3487
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleSatelliteProvisionStateChangedEvent RemoteException: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 3488
    invoke-interface {p2, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1c
    return-void
.end method

.method private synthetic blacklist lambda$handleEventSatelliteProvisionStateChanged$3(Landroid/telephony/satellite/ISatelliteProvisionStateCallback;)V
    .registers 2

    .line 3492
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteProvisionStateChangedListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-interface {p1}, Landroid/telephony/satellite/ISatelliteProvisionStateCallback;->asBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private synthetic blacklist lambda$handleEventSatelliteSupportedStateChanged$8(ZLjava/util/List;Landroid/telephony/satellite/ISatelliteSupportedStateCallback;)V
    .registers 6

    .line 3623
    :try_start_0
    invoke-interface {p3, p1}, Landroid/telephony/satellite/ISatelliteSupportedStateCallback;->onSatelliteSupportedStateChanged(Z)V
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_3} :catch_4

    goto :goto_1c

    :catch_4
    move-exception p1

    .line 3625
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleSatelliteSupportedStateChangedEvent RemoteException: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 3626
    invoke-interface {p2, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1c
    return-void
.end method

.method private synthetic blacklist lambda$handleEventSatelliteSupportedStateChanged$9(Landroid/telephony/satellite/ISatelliteSupportedStateCallback;)V
    .registers 2

    .line 3630
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteSupportedStateChangedListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-interface {p1}, Landroid/telephony/satellite/ISatelliteSupportedStateCallback;->asBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private synthetic blacklist lambda$new$0(IIII)V
    .registers 5

    .line 555
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/internal/telephony/satellite/SatelliteController;->handleCarrierConfigChanged(IIII)V

    return-void
.end method

.method private synthetic blacklist lambda$provisionSatelliteService$1(Ljava/lang/String;[BI)V
    .registers 6

    .line 1823
    new-instance v0, Lcom/android/internal/telephony/satellite/SatelliteController$ProvisionSatelliteServiceArgument;

    const/4 v1, 0x0

    invoke-direct {v0, p1, p2, v1, p3}, Lcom/android/internal/telephony/satellite/SatelliteController$ProvisionSatelliteServiceArgument;-><init>(Ljava/lang/String;[BLjava/util/function/Consumer;I)V

    const/16 p1, 0x9

    invoke-direct {p0, p1, v0, v1}, Lcom/android/internal/telephony/satellite/SatelliteController;->sendRequestAsync(ILjava/lang/Object;Lcom/android/internal/telephony/Phone;)V

    .line 1826
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mProvisionMetricsStats:Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;->setIsCanceled(Z)Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;

    return-void
.end method

.method private static synthetic blacklist lambda$replaceDeviceRotationValue$10(Landroid/util/Pair;)Ljava/lang/String;
    .registers 3

    .line 3740
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Landroid/util/Pair;->first:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Landroid/util/Pair;->second:Ljava/lang/Object;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$showSatelliteSystemNotification$12(Ljava/lang/String;)Ljava/util/Optional;
    .registers 2

    .line 4790
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 4791
    invoke-virtual {p0, p1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic blacklist lambda$showSatelliteSystemNotification$13(Landroid/content/Intent;)Landroid/content/Intent;
    .registers 2

    .line 4796
    const-string v0, "android.intent.action.MAIN"

    invoke-virtual {p0, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 4797
    const-string v0, "android.intent.category.HOME"

    invoke-virtual {p0, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    return-object p0
.end method

.method private synthetic blacklist lambda$showSatelliteSystemNotification$14()Landroid/content/Intent;
    .registers 2

    .line 4800
    const-string v0, "showSatelliteSystemNotification: no default sms package name, Invoke default sms compose window instead"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->ploge(Ljava/lang/String;)V

    .line 4802
    new-instance p0, Landroid/content/Intent;

    const-string v0, "android.intent.action.VIEW"

    invoke-direct {p0, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 4803
    const-string v0, "sms:"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    return-object p0
.end method

.method private blacklist loadSatelliteSharedPreferences()Z
    .registers 5

    .line 4506
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSharedPreferences:Landroid/content/SharedPreferences;

    if-nez v0, :cond_26

    const/4 v0, 0x0

    .line 4508
    :try_start_5
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mContext:Landroid/content/Context;

    const-string v2, "satellite_shared_pref"

    .line 4509
    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSharedPreferences:Landroid/content/SharedPreferences;
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_f} :catch_10

    goto :goto_26

    :catch_10
    move-exception v1

    .line 4512
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "loadSatelliteSharedPreferences: Cannot get default shared preferences, e="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/satellite/SatelliteController;->ploge(Ljava/lang/String;)V

    return v0

    :cond_26
    :goto_26
    const/4 p0, 0x1

    return p0
.end method

.method private blacklist logCarrierRoamingSatelliteSessionStats(Lcom/android/internal/telephony/Phone;ZZ)V
    .registers 6
    .param p1    # Lcom/android/internal/telephony/Phone;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 4452
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteConnectedLock:Ljava/lang/Object;

    monitor-enter v0

    .line 4453
    :try_start_3
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v1

    if-nez p2, :cond_22

    if-eqz p3, :cond_22

    .line 4457
    invoke-static {v1}, Lcom/android/internal/telephony/satellite/metrics/CarrierRoamingSatelliteSessionStats;->getInstance(I)Lcom/android/internal/telephony/satellite/metrics/CarrierRoamingSatelliteSessionStats;

    move-result-object p2

    .line 4458
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getCarrierId()I

    move-result p3

    invoke-virtual {p2, p3, p1}, Lcom/android/internal/telephony/satellite/metrics/CarrierRoamingSatelliteSessionStats;->onSessionStart(ILcom/android/internal/telephony/Phone;)V

    .line 4459
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mCarrierRoamingSatelliteSessionStatsMap:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3e

    :catchall_20
    move-exception p0

    goto :goto_40

    :cond_22
    if-eqz p2, :cond_3e

    if-nez p3, :cond_3e

    .line 4462
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mCarrierRoamingSatelliteSessionStatsMap:Ljava/util/Map;

    .line 4463
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/internal/telephony/satellite/metrics/CarrierRoamingSatelliteSessionStats;

    .line 4464
    invoke-virtual {p1}, Lcom/android/internal/telephony/satellite/metrics/CarrierRoamingSatelliteSessionStats;->onSessionEnd()V

    .line 4465
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mCarrierRoamingSatelliteSessionStatsMap:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4467
    :cond_3e
    :goto_3e
    monitor-exit v0

    return-void

    :goto_40
    monitor-exit v0
    :try_end_41
    .catchall {:try_start_3 .. :try_end_41} :catchall_20

    throw p0
.end method

.method private static blacklist logd(Ljava/lang/String;)V
    .registers 2
    .param p0    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 4932
    const-string v0, "SatelliteController"

    invoke-static {v0, p0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static blacklist loge(Ljava/lang/String;)V
    .registers 2
    .param p0    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 4940
    const-string v0, "SatelliteController"

    invoke-static {v0, p0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static blacklist logv(Ljava/lang/String;)V
    .registers 2
    .param p0    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 4928
    const-string v0, "SatelliteController"

    invoke-static {v0, p0}, Landroid/telephony/Rlog;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static blacklist make(Landroid/content/Context;Lcom/android/internal/telephony/flags/FeatureFlags;)V
    .registers 4
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/android/internal/telephony/flags/FeatureFlags;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 470
    sget-object v0, Lcom/android/internal/telephony/satellite/SatelliteController;->sInstance:Lcom/android/internal/telephony/satellite/SatelliteController;

    if-nez v0, :cond_19

    .line 471
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "SatelliteController"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 472
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 473
    new-instance v1, Lcom/android/internal/telephony/satellite/SatelliteController;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v1, p0, v0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;-><init>(Landroid/content/Context;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    sput-object v1, Lcom/android/internal/telephony/satellite/SatelliteController;->sInstance:Lcom/android/internal/telephony/satellite/SatelliteController;

    :cond_19
    return-void
.end method

.method private blacklist moveSatelliteToOffStateAndCleanUpResources(ILjava/util/function/Consumer;)V
    .registers 6
    .param p2    # Ljava/util/function/Consumer;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 3790
    const-string v0, "moveSatelliteToOffStateAndCleanUpResources"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 3791
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteEnabledLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3792
    :try_start_8
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->resetSatelliteEnabledRequest()V

    const/4 v1, 0x0

    .line 3793
    invoke-direct {p0, v1}, Lcom/android/internal/telephony/satellite/SatelliteController;->setDemoModeEnabled(Z)V

    .line 3794
    iget-boolean v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsEmergency:Z

    invoke-direct {p0, v2}, Lcom/android/internal/telephony/satellite/SatelliteController;->handlePersistentLoggingOnSessionEnd(Z)V

    .line 3795
    iput-boolean v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsEmergency:Z

    .line 3796
    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteEnabled:Ljava/lang/Boolean;

    .line 3797
    invoke-virtual {p0, v1}, Lcom/android/internal/telephony/satellite/SatelliteController;->setSettingsKeyForSatelliteMode(I)V

    .line 3798
    invoke-virtual {p0, v1}, Lcom/android/internal/telephony/satellite/SatelliteController;->setSettingsKeyToAllowDeviceRotation(I)V

    if-eqz p2, :cond_2c

    .line 3799
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    goto :goto_2c

    :catchall_2a
    move-exception p0

    goto :goto_33

    .line 3800
    :cond_2c
    :goto_2c
    const-string p1, "moveSatelliteToOffStateAndCleanUpResources"

    invoke-direct {p0, v1, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->updateSatelliteEnabledState(ZLjava/lang/String;)V

    .line 3802
    monitor-exit v0

    return-void

    :goto_33
    monitor-exit v0
    :try_end_34
    .catchall {:try_start_8 .. :try_end_34} :catchall_2a

    throw p0
.end method

.method private blacklist notifyEnablementFailedToSatelliteSessionController()V
    .registers 2

    .line 4870
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteSessionController:Lcom/android/internal/telephony/satellite/SatelliteSessionController;

    if-eqz v0, :cond_8

    .line 4871
    invoke-virtual {v0}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->onSatelliteEnablementFailed()V

    goto :goto_d

    .line 4873
    :cond_8
    const-string v0, "notifyEnablementFailedToSatelliteSessionController: mSatelliteSessionController is not initialized yet"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->ploge(Ljava/lang/String;)V

    :goto_d
    return-void
.end method

.method private blacklist notifyRequester(Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteControllerHandlerRequest;)V
    .registers 2

    .line 1486
    monitor-enter p1

    .line 1487
    :try_start_1
    invoke-virtual {p1}, Ljava/lang/Object;->notifyAll()V

    .line 1488
    monitor-exit p1

    return-void

    :catchall_6
    move-exception p0

    monitor-exit p1
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_6

    throw p0
.end method

.method private blacklist persistOemEnabledSatelliteProvisionStatus(Z)V
    .registers 5

    .line 4477
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteViaOemProvisionLock:Ljava/lang/Object;

    monitor-enter v0

    .line 4478
    :try_start_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "persistOemEnabledSatelliteProvisionStatus: isProvisioned="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 4480
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->loadSatelliteSharedPreferences()Z

    move-result v1

    if-nez v1, :cond_21

    monitor-exit v0

    return-void

    :catchall_1f
    move-exception p0

    goto :goto_3a

    .line 4482
    :cond_21
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSharedPreferences:Landroid/content/SharedPreferences;

    if-nez v1, :cond_2b

    .line 4483
    const-string p1, "persistOemEnabledSatelliteProvisionStatus: mSharedPreferences is null"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->ploge(Ljava/lang/String;)V

    goto :goto_38

    .line 4485
    :cond_2b
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "oem_enabled_satellite_provision_status_key"

    invoke-interface {p0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 4486
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 4488
    :goto_38
    monitor-exit v0

    return-void

    :goto_3a
    monitor-exit v0
    :try_end_3b
    .catchall {:try_start_3 .. :try_end_3b} :catchall_1f

    throw p0
.end method

.method private blacklist plogd(Ljava/lang/String;)V
    .registers 3
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 4957
    const-string v0, "SatelliteController"

    invoke-static {v0, p1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4958
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mPersistentLogger:Landroid/telephony/PersistentLogger;

    if-eqz p0, :cond_c

    .line 4959
    invoke-virtual {p0, v0, p1}, Landroid/telephony/PersistentLogger;->debug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_c
    return-void
.end method

.method private blacklist ploge(Ljava/lang/String;)V
    .registers 3
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 4971
    const-string v0, "SatelliteController"

    invoke-static {v0, p1}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4972
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mPersistentLogger:Landroid/telephony/PersistentLogger;

    if-eqz p0, :cond_c

    .line 4973
    invoke-virtual {p0, v0, p1}, Landroid/telephony/PersistentLogger;->error(Ljava/lang/String;Ljava/lang/String;)V

    :cond_c
    return-void
.end method

.method private blacklist plogw(Ljava/lang/String;)V
    .registers 3
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 4964
    const-string v0, "SatelliteController"

    invoke-static {v0, p1}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 4965
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mPersistentLogger:Landroid/telephony/PersistentLogger;

    if-eqz p0, :cond_c

    .line 4966
    invoke-virtual {p0, v0, p1}, Landroid/telephony/PersistentLogger;->warn(Ljava/lang/String;Ljava/lang/String;)V

    :cond_c
    return-void
.end method

.method private blacklist processNewCarrierConfigData(I)V
    .registers 2

    .line 3997
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->configureSatellitePlmnForCarrier(I)V

    .line 3998
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->setSatelliteAttachEnabledForCarrierOnSimLoaded(I)V

    .line 3999
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->updateRestrictReasonForEntitlementPerCarrier(I)V

    return-void
.end method

.method private blacklist readSatellitePlmnsFromOverlayConfig()Ljava/util/List;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 3947
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->carrierEnabledSatelliteFlag()Z

    move-result v0

    if-nez v0, :cond_13

    .line 3948
    const-string p0, "readSatellitePlmnsFromOverlayConfig: carrierEnabledSatelliteFlag is disabled"

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->logd(Ljava/lang/String;)V

    .line 3949
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0

    :cond_13
    const v0, 0x10700bc

    .line 3952
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->readStringArrayFromOverlayConfig(I)[Ljava/lang/String;

    move-result-object p0

    .line 3954
    invoke-static {p0}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private blacklist readStringArrayFromOverlayConfig(I)[Ljava/lang/String;
    .registers 5
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 4057
    :try_start_0
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p0
    :try_end_a
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_a} :catch_b

    goto :goto_29

    :catch_b
    move-exception v0

    .line 4059
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "readStringArrayFromOverlayConfig: id= "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", ex="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->ploge(Ljava/lang/String;)V

    const/4 p0, 0x0

    :goto_29
    if-nez p0, :cond_2e

    const/4 p0, 0x0

    .line 4062
    new-array p0, p0, [Ljava/lang/String;

    :cond_2e
    return-object p0
.end method

.method private blacklist readSupportedSatelliteServicesFromCarrierConfig(I)Ljava/util/Map;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    .line 3959
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->getPersistableBundle(I)Landroid/os/PersistableBundle;

    move-result-object p0

    .line 3960
    const-string p1, "carrier_supported_satellite_services_per_provider_bundle"

    .line 3961
    invoke-virtual {p0, p1}, Landroid/os/PersistableBundle;->getPersistableBundle(Ljava/lang/String;)Landroid/os/PersistableBundle;

    move-result-object p0

    .line 3960
    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->parseSupportedSatelliteServices(Landroid/os/PersistableBundle;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method private blacklist registerForCapabilitiesChanged()V
    .registers 4

    .line 3450
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->oemEnabledSatelliteFlag()Z

    move-result v0

    if-nez v0, :cond_e

    .line 3451
    const-string v0, "registerForCapabilitiesChanged: oemEnabledSatelliteFlag is disabled"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    return-void

    .line 3455
    :cond_e
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteModemInterface:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    invoke-virtual {v0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->isSatelliteServiceSupported()Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 3456
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mRegisteredForSatelliteCapabilitiesChanged:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_2c

    .line 3457
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteModemInterface:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    const/16 v1, 0x26

    const/4 v2, 0x0

    invoke-virtual {v0, p0, v1, v2}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->registerForSatelliteCapabilitiesChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 3459
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mRegisteredForSatelliteCapabilitiesChanged:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    :cond_2c
    return-void
.end method

.method private blacklist registerForNtnSignalStrengthChanged()V
    .registers 4

    .line 3435
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->oemEnabledSatelliteFlag()Z

    move-result v0

    if-nez v0, :cond_e

    .line 3436
    const-string v0, "registerForNtnSignalStrengthChanged: oemEnabledSatelliteFlag is disabled"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    return-void

    .line 3440
    :cond_e
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteModemInterface:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    invoke-virtual {v0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->isSatelliteServiceSupported()Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 3441
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mRegisteredForNtnSignalStrengthChanged:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_2c

    .line 3442
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteModemInterface:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    const/16 v1, 0x22

    const/4 v2, 0x0

    invoke-virtual {v0, p0, v1, v2}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->registerForNtnSignalStrengthChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 3444
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mRegisteredForNtnSignalStrengthChanged:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    :cond_2c
    return-void
.end method

.method private blacklist registerForPendingDatagramCount()V
    .registers 4

    .line 3415
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteModemInterface:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    invoke-virtual {v0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->isSatelliteServiceSupported()Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 3416
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mRegisteredForPendingDatagramCountWithSatelliteService:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_1e

    .line 3417
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteModemInterface:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    const/16 v1, 0x1b

    const/4 v2, 0x0

    invoke-virtual {v0, p0, v1, v2}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->registerForPendingDatagrams(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 3419
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mRegisteredForPendingDatagramCountWithSatelliteService:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    :cond_1e
    return-void
.end method

.method private blacklist registerForSatelliteModemStateChanged()V
    .registers 4

    .line 3425
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteModemInterface:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    invoke-virtual {v0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->isSatelliteServiceSupported()Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 3426
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mRegisteredForSatelliteModemStateChangedWithSatelliteService:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_1e

    .line 3427
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteModemInterface:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    const/16 v1, 0x1c

    const/4 v2, 0x0

    invoke-virtual {v0, p0, v1, v2}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->registerForSatelliteModemStateChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 3429
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mRegisteredForSatelliteModemStateChangedWithSatelliteService:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    :cond_1e
    return-void
.end method

.method private blacklist registerForSatelliteProvisionStateChanged()V
    .registers 4

    .line 3405
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteModemInterface:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    invoke-virtual {v0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->isSatelliteServiceSupported()Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 3406
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mRegisteredForProvisionStateChangedWithSatelliteService:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_1e

    .line 3407
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteModemInterface:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    const/16 v1, 0x1a

    const/4 v2, 0x0

    invoke-virtual {v0, p0, v1, v2}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->registerForSatelliteProvisionStateChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 3409
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mRegisteredForProvisionStateChangedWithSatelliteService:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    :cond_1e
    return-void
.end method

.method private blacklist registerForSatelliteSupportedStateChanged()V
    .registers 4

    .line 3465
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteModemInterface:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    invoke-virtual {v0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->isSatelliteServiceSupported()Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 3466
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mRegisteredForSatelliteSupportedStateChanged:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_1e

    .line 3467
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteModemInterface:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    const/16 v1, 0x29

    const/4 v2, 0x0

    invoke-virtual {v0, p0, v1, v2}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->registerForSatelliteSupportedStateChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 3469
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mRegisteredForSatelliteSupportedStateChanged:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    :cond_1e
    return-void
.end method

.method private blacklist registerForServiceStateChanged()V
    .registers 7

    .line 4357
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->carrierEnabledSatelliteFlag()Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 4360
    :cond_9
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getPhones()[Lcom/android/internal/telephony/Phone;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_f
    if-ge v2, v1, :cond_1c

    aget-object v3, v0, v2

    const/16 v4, 0x25

    const/4 v5, 0x0

    .line 4361
    invoke-virtual {v3, p0, v4, v5}, Lcom/android/internal/telephony/Phone;->registerForServiceStateChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_f

    :cond_1c
    return-void
.end method

.method private static blacklist replaceDeviceRotationValue(Ljava/lang/String;II)Ljava/lang/String;
    .registers 11
    .param p0    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 3717
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 3719
    const-string v1, ":"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 3720
    array-length v3, v2

    rem-int/lit8 v3, v3, 0x2

    if-eqz v3, :cond_16

    .line 3722
    const-string p1, "The length of key-value pair do not match. Return without modification."

    invoke-static {p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->loge(Ljava/lang/String;)V

    return-object p0

    :cond_16
    const/4 v3, 0x0

    .line 3727
    :goto_17
    array-length v4, v2

    if-ge v3, v4, :cond_54

    .line 3729
    :try_start_1a
    aget-object v4, v2, v3

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    add-int/lit8 v5, v3, 0x1

    .line 3730
    aget-object v5, v2, v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    .line 3731
    new-instance v6, Landroid/util/Pair;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    if-ne v4, p1, :cond_31

    move v5, p2

    :cond_31
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-direct {v6, v7, v4}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_3b
    .catch Ljava/lang/NumberFormatException; {:try_start_1a .. :try_end_3b} :catch_3e
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_1a .. :try_end_3b} :catch_3e

    add-int/lit8 v3, v3, 0x2

    goto :goto_17

    :catch_3e
    move-exception p1

    .line 3734
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "got error while parsing key-value. Return without modification. e:"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->loge(Ljava/lang/String;)V

    return-object p0

    .line 3739
    :cond_54
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p1, Lcom/android/internal/telephony/satellite/SatelliteController$$ExternalSyntheticLambda5;

    invoke-direct {p1}, Lcom/android/internal/telephony/satellite/SatelliteController$$ExternalSyntheticLambda5;-><init>()V

    .line 3740
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 3741
    invoke-static {v1}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method private blacklist resetCarrierRoamingSatelliteModeParams()V
    .registers 5

    .line 4832
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->carrierEnabledSatelliteFlag()Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 4834
    :cond_9
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getPhones()[Lcom/android/internal/telephony/Phone;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_f
    if-ge v2, v1, :cond_1d

    aget-object v3, v0, v2

    .line 4835
    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v3

    invoke-direct {p0, v3}, Lcom/android/internal/telephony/satellite/SatelliteController;->resetCarrierRoamingSatelliteModeParams(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_f

    :cond_1d
    return-void
.end method

.method private blacklist resetCarrierRoamingSatelliteModeParams(I)V
    .registers 5

    .line 4840
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->carrierEnabledSatelliteFlag()Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 4842
    :cond_9
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteConnectedLock:Ljava/lang/Object;

    monitor-enter v0

    .line 4843
    :try_start_c
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mLastSatelliteDisconnectedTimesMillis:Landroid/util/SparseArray;

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 4844
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatModeCapabilitiesForCarrierRoaming:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4845
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mWasSatelliteConnectedViaCarrier:Landroid/util/SparseBooleanArray;

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1}, Landroid/util/SparseBooleanArray;->put(IZ)V

    .line 4846
    monitor-exit v0

    return-void

    :catchall_23
    move-exception p0

    monitor-exit v0
    :try_end_25
    .catchall {:try_start_c .. :try_end_25} :catchall_23

    throw p0
.end method

.method private blacklist resetSatelliteEnabledRequest()V
    .registers 3

    .line 3781
    const-string v0, "resetSatelliteEnabledRequest"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 3782
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteEnabledRequestLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 3783
    :try_start_9
    iput-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteEnabledRequest:Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;

    const/4 v1, 0x0

    .line 3784
    iput-boolean v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mWaitingForRadioDisabled:Z

    .line 3785
    monitor-exit v0

    return-void

    :catchall_10
    move-exception p0

    monitor-exit v0
    :try_end_12
    .catchall {:try_start_9 .. :try_end_12} :catchall_10

    throw p0
.end method

.method private blacklist sendErrorAndReportSessionMetrics(ILjava/util/function/Consumer;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 4347
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 4348
    iget-object p2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSessionMetricsStats:Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;

    invoke-virtual {p2, p1}, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->setInitializationResult(I)Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;

    move-result-object p1

    .line 4349
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->getSupportedNtnRadioTechnology()I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->setSatelliteTechnology(I)Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;

    move-result-object p1

    iget-boolean p2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsDemoModeEnabled:Z

    .line 4350
    invoke-virtual {p1, p2}, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->setIsDemoMode(Z)Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;

    move-result-object p1

    .line 4351
    invoke-virtual {p1}, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->reportSessionMetrics()V

    const-wide/16 p1, 0x0

    .line 4352
    iput-wide p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSessionStartTimeStamp:J

    .line 4353
    iput-wide p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSessionProcessingTimeStamp:J

    return-void
.end method

.method private blacklist sendRequestAsync(ILjava/lang/Object;Lcom/android/internal/telephony/Phone;)V
    .registers 5
    .param p2    # Ljava/lang/Object;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Lcom/android/internal/telephony/Phone;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 3237
    new-instance v0, Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteControllerHandlerRequest;

    invoke-direct {v0, p2, p3}, Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteControllerHandlerRequest;-><init>(Ljava/lang/Object;Lcom/android/internal/telephony/Phone;)V

    .line 3239
    invoke-virtual {p0, p1, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    .line 3240
    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method private blacklist setDemoModeEnabled(Z)V
    .registers 3

    .line 3806
    iput-boolean p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsDemoModeEnabled:Z

    .line 3807
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mDatagramController:Lcom/android/internal/telephony/satellite/DatagramController;

    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/satellite/DatagramController;->setDemoMode(Z)V

    .line 3808
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "setDemoModeEnabled: mIsDemoModeEnabled="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsDemoModeEnabled:Z

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    return-void
.end method

.method private blacklist setSatelliteAttachEnabledForCarrierOnSimLoaded(I)V
    .registers 6

    .line 4043
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteEnabledLock:Ljava/lang/Object;

    monitor-enter v0

    .line 4044
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->isSatelliteAttachEnabledForCarrierByUser(I)Z

    move-result v1

    if-eqz v1, :cond_25

    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteAttachEnabledForCarrierArrayPerSub:Ljava/util/Map;

    .line 4045
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 4046
    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 4045
    invoke-interface {v1, v2, v3}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-nez v1, :cond_25

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 4047
    invoke-direct {p0, p1, v1, v2}, Lcom/android/internal/telephony/satellite/SatelliteController;->evaluateEnablingSatelliteForCarrier(IILjava/util/function/Consumer;)V

    goto :goto_25

    :catchall_23
    move-exception p0

    goto :goto_27

    .line 4050
    :cond_25
    :goto_25
    monitor-exit v0

    return-void

    :goto_27
    monitor-exit v0
    :try_end_28
    .catchall {:try_start_3 .. :try_end_28} :catchall_23

    throw p0
.end method

.method private blacklist shouldProcessEventSetSatelliteEnabledDone(Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;)Z
    .registers 4
    .param p1    # Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 4581
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteEnabledRequestLock:Ljava/lang/Object;

    monitor-enter v0

    const/16 v1, 0x27

    .line 4582
    :try_start_5
    invoke-virtual {p0, v1, p1}, Landroid/os/Handler;->hasMessages(ILjava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_10

    .line 4583
    monitor-exit v0

    const/4 p0, 0x1

    return p0

    :catchall_e
    move-exception p0

    goto :goto_13

    .line 4585
    :cond_10
    monitor-exit v0

    const/4 p0, 0x0

    return p0

    .line 4586
    :goto_13
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_5 .. :try_end_14} :catchall_e

    throw p0
.end method

.method private blacklist showSatelliteSystemNotification(I)V
    .registers 12

    .line 4762
    const-string v0, "showSatelliteSystemNotification"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 4763
    new-instance v0, Landroid/app/NotificationChannel;

    const-string v1, "satelliteChannel"

    const/4 v2, 0x3

    const-string v3, "satellite"

    invoke-direct {v0, v3, v1, v2}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    const/4 v1, 0x0

    .line 4768
    invoke-virtual {v0, v1, v1}, Landroid/app/NotificationChannel;->setSound(Landroid/net/Uri;Landroid/media/AudioAttributes;)V

    .line 4769
    iget-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mContext:Landroid/content/Context;

    const-class v4, Landroid/app/NotificationManager;

    invoke-virtual {v2, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/NotificationManager;

    .line 4771
    invoke-virtual {v2, v0}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 4773
    new-instance v0, Landroid/app/Notification$Builder;

    iget-object v4, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mContext:Landroid/content/Context;

    invoke-direct {v0, v4}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    iget-object v4, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mContext:Landroid/content/Context;

    .line 4774
    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x10408fd

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v0

    iget-object v4, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mContext:Landroid/content/Context;

    .line 4776
    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x10408fc

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v0

    const v4, 0x1080372

    .line 4778
    invoke-virtual {v0, v4}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 4779
    invoke-virtual {v0, v3}, Landroid/app/Notification$Builder;->setChannelId(Ljava/lang/String;)Landroid/app/Notification$Builder;

    move-result-object v0

    const/4 v3, 0x1

    .line 4780
    invoke-virtual {v0, v3}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    move-result-object v0

    iget-object v4, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mContext:Landroid/content/Context;

    const v5, 0x106001c

    .line 4781
    invoke-virtual {v4, v5}, Landroid/content/Context;->getColor(I)I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/app/Notification$Builder;->setColor(I)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 4783
    invoke-virtual {v0, v3}, Landroid/app/Notification$Builder;->setVisibility(I)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 4787
    iget-object v4, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mContext:Landroid/content/Context;

    .line 4788
    invoke-static {v4}, Landroid/provider/Telephony$Sms;->getDefaultSmsPackage(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    .line 4787
    invoke-static {v4}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v4

    new-instance v5, Lcom/android/internal/telephony/satellite/SatelliteController$$ExternalSyntheticLambda0;

    invoke-direct {v5, p0}, Lcom/android/internal/telephony/satellite/SatelliteController$$ExternalSyntheticLambda0;-><init>(Lcom/android/internal/telephony/satellite/SatelliteController;)V

    .line 4789
    invoke-virtual {v4, v5}, Ljava/util/Optional;->flatMap(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object v4

    .line 4794
    new-instance v5, Lcom/android/internal/telephony/satellite/SatelliteController$$ExternalSyntheticLambda1;

    invoke-direct {v5}, Lcom/android/internal/telephony/satellite/SatelliteController$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {v4, v5}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object v4

    new-instance v5, Lcom/android/internal/telephony/satellite/SatelliteController$$ExternalSyntheticLambda2;

    invoke-direct {v5, p0}, Lcom/android/internal/telephony/satellite/SatelliteController$$ExternalSyntheticLambda2;-><init>(Lcom/android/internal/telephony/satellite/SatelliteController;)V

    .line 4799
    invoke-virtual {v4, v5}, Ljava/util/Optional;->orElseGet(Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/Intent;

    .line 4807
    iget-object v5, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mContext:Landroid/content/Context;

    const/4 v6, 0x0

    const/high16 v7, 0x4000000

    invoke-static {v5, v6, v4, v7}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v4

    .line 4809
    new-instance v5, Landroid/app/Notification$Action$Builder;

    iget-object v8, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mContext:Landroid/content/Context;

    .line 4810
    invoke-virtual {v8}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    const v9, 0x10408fb

    invoke-virtual {v8, v9}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v5, v6, v8, v4}, Landroid/app/Notification$Action$Builder;-><init>(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 4811
    invoke-virtual {v5}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object v4

    .line 4812
    invoke-virtual {v0, v4}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    .line 4815
    new-instance v4, Landroid/content/Intent;

    const-string v5, "android.settings.SATELLITE_SETTING"

    invoke-direct {v4, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 4816
    const-string v5, "sub_id"

    invoke-virtual {v4, v5, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 4817
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mContext:Landroid/content/Context;

    invoke-static {p1, v6, v4, v7}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    .line 4820
    new-instance v4, Landroid/app/Notification$Action$Builder;

    iget-object v5, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mContext:Landroid/content/Context;

    .line 4821
    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x10408fa

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v1, v5, p1}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 4822
    invoke-virtual {v4}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object p1

    .line 4823
    invoke-virtual {v0, p1}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    .line 4826
    invoke-virtual {v0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    sget-object v0, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    .line 4825
    const-string v1, "SatelliteController"

    invoke-virtual {v2, v1, v3, p1, v0}, Landroid/app/NotificationManager;->notifyAsUser(Ljava/lang/String;ILandroid/app/Notification;Landroid/os/UserHandle;)V

    .line 4828
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mCarrierRoamingSatelliteControllerStats:Lcom/android/internal/telephony/satellite/metrics/CarrierRoamingSatelliteControllerStats;

    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/metrics/CarrierRoamingSatelliteControllerStats;->reportCountOfSatelliteNotificationDisplayed()V

    return-void
.end method

.method private blacklist startWaitForSatelliteEnablingResponseTimer(Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;)V
    .registers 7
    .param p1    # Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 4555
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteEnabledRequestLock:Ljava/lang/Object;

    monitor-enter v0

    const/16 v1, 0x27

    .line 4556
    :try_start_5
    invoke-virtual {p0, v1, p1}, Landroid/os/Handler;->hasMessages(ILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2a

    .line 4557
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "WaitForSatelliteEnablingResponseTimer of request ID "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p1, Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;->requestId:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " was already started"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 4559
    monitor-exit v0

    return-void

    :catchall_28
    move-exception p0

    goto :goto_5f

    .line 4561
    :cond_2a
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Start timer to wait for response of the satellite enabling request ID="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v3, p1, Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;->requestId:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, ", enableSatellite="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p1, Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;->enableSatellite:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, ", mWaitTimeForSatelliteEnablingResponse="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mWaitTimeForSatelliteEnablingResponse:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 4565
    invoke-virtual {p0, v1, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    iget-wide v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mWaitTimeForSatelliteEnablingResponse:J

    invoke-virtual {p0, p1, v1, v2}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 4567
    monitor-exit v0

    return-void

    :goto_5f
    monitor-exit v0
    :try_end_60
    .catchall {:try_start_5 .. :try_end_60} :catchall_28

    throw p0
.end method

.method private blacklist stopWaitForSatelliteEnablingResponseTimer(Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;)V
    .registers 6
    .param p1    # Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 4572
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteEnabledRequestLock:Ljava/lang/Object;

    monitor-enter v0

    .line 4573
    :try_start_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Stop timer to wait for response of the satellite enabling request ID="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p1, Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;->requestId:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ", enableSatellite="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p1, Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;->enableSatellite:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    const/16 v1, 0x27

    .line 4575
    invoke-virtual {p0, v1, p1}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    .line 4576
    monitor-exit v0

    return-void

    :catchall_2a
    move-exception p0

    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_3 .. :try_end_2c} :catchall_2a

    throw p0
.end method

.method private blacklist updateEntitlementPlmnListPerCarrier(I)V
    .registers 6

    .line 4014
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->getConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v0

    const-string v1, "satellite_entitlement_supported_bool"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_13

    .line 4015
    const-string p1, "don\'t support entitlement"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    return-void

    .line 4019
    :cond_13
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSupportedSatelliteServicesLock:Ljava/lang/Object;

    monitor-enter v0

    .line 4020
    :try_start_16
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mEntitlementPlmnListPerCarrier:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->indexOfKey(I)I

    move-result v1

    if-gez v1, :cond_57

    .line 4021
    const-string v1, "updateEntitlementPlmnListPerCarrier: no correspondent cache, load from persist storage"

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 4023
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    .line 4024
    invoke-virtual {v1, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getSatelliteEntitlementPlmnList(I)Ljava/util/List;

    move-result-object v1

    .line 4025
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_38

    .line 4026
    const-string p1, "updateEntitlementPlmnListPerCarrier: read empty list"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 4027
    monitor-exit v0

    return-void

    :catchall_36
    move-exception p0

    goto :goto_59

    .line 4029
    :cond_38
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "updateEntitlementPlmnListPerCarrier: entitlementPlmnList="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ","

    .line 4030
    invoke-static {v3, v1}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 4029
    invoke-direct {p0, v2}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 4031
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mEntitlementPlmnListPerCarrier:Landroid/util/SparseArray;

    invoke-virtual {p0, p1, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 4033
    :cond_57
    monitor-exit v0

    return-void

    :goto_59
    monitor-exit v0
    :try_end_5a
    .catchall {:try_start_16 .. :try_end_5a} :catchall_36

    throw p0
.end method

.method private blacklist updateLastNotifiedNtnModeAndNotify(Lcom/android/internal/telephony/Phone;)V
    .registers 8
    .param p1    # Lcom/android/internal/telephony/Phone;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 4430
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->carrierEnabledSatelliteFlag()Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    :cond_9
    if-nez p1, :cond_c

    return-void

    .line 4436
    :cond_c
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v0

    .line 4437
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteConnectedLock:Ljava/lang/Object;

    monitor-enter v1

    .line 4438
    :try_start_13
    iget-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mInitialized:Landroid/util/SparseBooleanArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v2

    .line 4439
    iget-object v3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mLastNotifiedNtnMode:Landroid/util/SparseBooleanArray;

    invoke-virtual {v3, v0}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v3

    .line 4440
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->isInSatelliteModeForCarrierRoaming(Lcom/android/internal/telephony/Phone;)Z

    move-result v4

    if-eqz v2, :cond_27

    if-eq v3, v4, :cond_3d

    :cond_27
    if-nez v2, :cond_32

    .line 4442
    iget-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mInitialized:Landroid/util/SparseBooleanArray;

    const/4 v5, 0x1

    invoke-virtual {v2, v0, v5}, Landroid/util/SparseBooleanArray;->put(IZ)V

    goto :goto_32

    :catchall_30
    move-exception p0

    goto :goto_3f

    .line 4443
    :cond_32
    :goto_32
    iget-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mLastNotifiedNtnMode:Landroid/util/SparseBooleanArray;

    invoke-virtual {v2, v0, v4}, Landroid/util/SparseBooleanArray;->put(IZ)V

    .line 4444
    invoke-virtual {p1, v4}, Lcom/android/internal/telephony/Phone;->notifyCarrierRoamingNtnModeChanged(Z)V

    .line 4445
    invoke-direct {p0, p1, v3, v4}, Lcom/android/internal/telephony/satellite/SatelliteController;->logCarrierRoamingSatelliteSessionStats(Lcom/android/internal/telephony/Phone;ZZ)V

    .line 4447
    :cond_3d
    monitor-exit v1

    return-void

    :goto_3f
    monitor-exit v1
    :try_end_40
    .catchall {:try_start_13 .. :try_end_40} :catchall_30

    throw p0
.end method

.method private blacklist updateNtnSignalStrengthReporting(Z)V
    .registers 5

    .line 4689
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->oemEnabledSatelliteFlag()Z

    move-result v0

    if-nez v0, :cond_e

    .line 4690
    const-string p1, "updateNtnSignalStrengthReporting: oemEnabledSatelliteFlag is disabled"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    return-void

    .line 4695
    :cond_e
    new-instance v0, Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteControllerHandlerRequest;

    .line 4696
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteControllerHandlerRequest;-><init>(Ljava/lang/Object;Lcom/android/internal/telephony/Phone;)V

    const/16 v1, 0x24

    .line 4697
    invoke-virtual {p0, v1, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    if-eqz p1, :cond_2e

    .line 4700
    const-string p1, "updateNtnSignalStrengthReporting: startSendingNtnSignalStrength"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 4701
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteModemInterface:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->startSendingNtnSignalStrength(Landroid/os/Message;)V

    goto :goto_38

    .line 4703
    :cond_2e
    const-string p1, "updateNtnSignalStrengthReporting: stopSendingNtnSignalStrength"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 4704
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteModemInterface:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->stopSendingNtnSignalStrength(Landroid/os/Message;)V

    :goto_38
    return-void
.end method

.method private blacklist updatePlmnListPerCarrier(I)V
    .registers 6

    .line 3866
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updatePlmnListPerCarrier: subId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 3867
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSupportedSatelliteServicesLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3869
    :try_start_17
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->getConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v1

    const-string v2, "satellite_entitlement_supported_bool"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_7a

    .line 3871
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mEntitlementPlmnListPerCarrier:Landroid/util/SparseArray;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1, p1, v2}, Landroid/util/SparseArray;->get(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 3872
    invoke-interface {v1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object v1

    .line 3873
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "updatePlmnListPerCarrier: entitlementPlmnList="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ","

    .line 3874
    invoke-static {v3, v1}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " size="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3875
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 3873
    invoke-direct {p0, v2}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 3876
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_7a

    .line 3877
    iget-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mMergedPlmnListPerCarrier:Landroid/util/SparseArray;

    invoke-virtual {v2, p1, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3878
    const-string p1, "mMergedPlmnListPerCarrier is updated by Entitlement"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 3879
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mCarrierRoamingSatelliteControllerStats:Lcom/android/internal/telephony/satellite/metrics/CarrierRoamingSatelliteControllerStats;

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/satellite/metrics/CarrierRoamingSatelliteControllerStats;->reportConfigDataSource(I)V

    .line 3881
    monitor-exit v0

    return-void

    :catchall_77
    move-exception p0

    goto/16 :goto_125

    .line 3885
    :cond_7a
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->getSatelliteConfig()Lcom/android/internal/telephony/satellite/SatelliteConfig;

    move-result-object v1

    if-eqz v1, :cond_c3

    .line 3887
    iget-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mContext:Landroid/content/Context;

    const-class v3, Landroid/telephony/TelephonyManager;

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/telephony/TelephonyManager;

    .line 3888
    invoke-virtual {v2, p1}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telephony/TelephonyManager;->getSimCarrierId()I

    move-result v2

    .line 3889
    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/satellite/SatelliteConfig;->getAllSatellitePlmnsForCarrier(I)Ljava/util/List;

    move-result-object v1

    .line 3890
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_c3

    .line 3891
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "mMergedPlmnListPerCarrier is updated by ConfigUpdater : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ","

    .line 3892
    invoke-static {v3, v1}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 3891
    invoke-direct {p0, v2}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 3893
    iget-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mMergedPlmnListPerCarrier:Landroid/util/SparseArray;

    invoke-virtual {v2, p1, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3894
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mCarrierRoamingSatelliteControllerStats:Lcom/android/internal/telephony/satellite/metrics/CarrierRoamingSatelliteControllerStats;

    const/4 p1, 0x2

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/satellite/metrics/CarrierRoamingSatelliteControllerStats;->reportConfigDataSource(I)V

    .line 3896
    monitor-exit v0

    return-void

    .line 3900
    :cond_c3
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteServicesSupportedByCarriers:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_114

    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteServicesSupportedByCarriers:Ljava/util/Map;

    .line 3901
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_114

    .line 3902
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteServicesSupportedByCarriers:Ljava/util/Map;

    .line 3903
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object v1

    .line 3904
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "mMergedPlmnListPerCarrier is updated by carrier config: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ","

    .line 3905
    invoke-static {v3, v1}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 3904
    invoke-direct {p0, v2}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 3906
    iget-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mCarrierRoamingSatelliteControllerStats:Lcom/android/internal/telephony/satellite/metrics/CarrierRoamingSatelliteControllerStats;

    const/4 v3, 0x3

    invoke-virtual {v2, v3}, Lcom/android/internal/telephony/satellite/metrics/CarrierRoamingSatelliteControllerStats;->reportConfigDataSource(I)V

    goto :goto_11e

    .line 3909
    :cond_114
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 3910
    const-string v2, "Empty mMergedPlmnListPerCarrier"

    invoke-direct {p0, v2}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 3912
    :goto_11e
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mMergedPlmnListPerCarrier:Landroid/util/SparseArray;

    invoke-virtual {p0, p1, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3913
    monitor-exit v0

    return-void

    :goto_125
    monitor-exit v0
    :try_end_126
    .catchall {:try_start_17 .. :try_end_126} :catchall_77

    throw p0
.end method

.method private blacklist updateRestrictReasonForEntitlementPerCarrier(I)V
    .registers 9

    .line 4141
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->getConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v0

    const-string v1, "satellite_entitlement_supported_bool"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_13

    .line 4142
    const-string p1, "don\'t support entitlement"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    return-void

    .line 4146
    :cond_13
    new-instance v0, Lcom/android/internal/telephony/satellite/SatelliteController$13;

    invoke-direct {v0, p0}, Lcom/android/internal/telephony/satellite/SatelliteController$13;-><init>(Lcom/android/internal/telephony/satellite/SatelliteController;)V

    .line 4152
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSupportedSatelliteServicesLock:Ljava/lang/Object;

    monitor-enter v1

    .line 4153
    :try_start_1b
    iget-object v3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteEntitlementStatusPerCarrier:Landroid/util/SparseBooleanArray;

    invoke-virtual {v3, p1}, Landroid/util/SparseBooleanArray;->indexOfKey(I)I

    move-result v3

    if-gez v3, :cond_9e

    .line 4154
    const-string v3, "updateRestrictReasonForEntitlementPerCarrier: no correspondent cache, load from persist storage"

    invoke-direct {p0, v3}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V
    :try_end_28
    .catchall {:try_start_1b .. :try_end_28} :catchall_3d

    .line 4158
    :try_start_28
    iget-object v3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    const-string v4, "satellite_entitlement_status"

    iget-object v5, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mContext:Landroid/content/Context;

    .line 4160
    invoke-virtual {v5}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mContext:Landroid/content/Context;

    .line 4161
    invoke-virtual {v6}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object v6

    .line 4159
    invoke-virtual {v3, p1, v4, v5, v6}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getSubscriptionProperty(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3
    :try_end_3c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_28 .. :try_end_3c} :catch_3f
    .catch Ljava/lang/SecurityException; {:try_start_28 .. :try_end_3c} :catch_3f
    .catchall {:try_start_28 .. :try_end_3c} :catchall_3d

    goto :goto_55

    :catchall_3d
    move-exception p0

    goto :goto_ac

    :catch_3f
    move-exception v3

    .line 4163
    :try_start_40
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "updateRestrictReasonForEntitlementPerCarrier, e="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/android/internal/telephony/satellite/SatelliteController;->ploge(Ljava/lang/String;)V

    const/4 v3, 0x0

    :goto_55
    if-nez v3, :cond_72

    .line 4167
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "updateRestrictReasonForEntitlementPerCarrier: invalid subId, subId="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " set to default value"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/android/internal/telephony/satellite/SatelliteController;->ploge(Ljava/lang/String;)V

    .line 4169
    const-string v3, "0"

    .line 4172
    :cond_72
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_93

    .line 4173
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "updateRestrictReasonForEntitlementPerCarrier: no data for subId("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "). set to default value"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/android/internal/telephony/satellite/SatelliteController;->ploge(Ljava/lang/String;)V

    .line 4175
    const-string v3, "0"

    .line 4177
    :cond_93
    const-string v4, "1"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    .line 4178
    iget-object v4, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteEntitlementStatusPerCarrier:Landroid/util/SparseBooleanArray;

    invoke-virtual {v4, p1, v3}, Landroid/util/SparseBooleanArray;->put(IZ)V

    .line 4181
    :cond_9e
    iget-object v3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteEntitlementStatusPerCarrier:Landroid/util/SparseBooleanArray;

    invoke-virtual {v3, p1, v2}, Landroid/util/SparseBooleanArray;->get(IZ)Z

    move-result v2

    if-nez v2, :cond_aa

    const/4 v2, 0x2

    .line 4182
    invoke-virtual {p0, p1, v2, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->addAttachRestrictionForCarrier(IILcom/android/internal/telephony/IIntegerConsumer;)V

    .line 4185
    :cond_aa
    monitor-exit v1

    return-void

    :goto_ac
    monitor-exit v1
    :try_end_ad
    .catchall {:try_start_40 .. :try_end_ad} :catchall_3d

    throw p0
.end method

.method private blacklist updateSatelliteEnabledState(ZLjava/lang/String;)V
    .registers 5

    .line 3390
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteEnabledLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3391
    :try_start_3
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteEnabled:Ljava/lang/Boolean;

    .line 3392
    monitor-exit v0
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_36

    .line 3393
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteSessionController:Lcom/android/internal/telephony/satellite/SatelliteSessionController;

    if-eqz v0, :cond_19

    .line 3394
    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->onSatelliteEnabledStateChanged(Z)V

    .line 3395
    iget-object p2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteSessionController:Lcom/android/internal/telephony/satellite/SatelliteSessionController;

    iget-boolean v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsDemoModeEnabled:Z

    invoke-virtual {p2, v0}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->setDemoMode(Z)V

    goto :goto_2d

    .line 3397
    :cond_19
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ": mSatelliteSessionController is not initialized yet"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/android/internal/telephony/satellite/SatelliteController;->ploge(Ljava/lang/String;)V

    :goto_2d
    if-nez p1, :cond_35

    .line 3400
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsModemEnabledReportingNtnSignalStrength:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    :cond_35
    return-void

    :catchall_36
    move-exception p0

    .line 3392
    :try_start_37
    monitor-exit v0
    :try_end_38
    .catchall {:try_start_37 .. :try_end_38} :catchall_36

    throw p0
.end method

.method private blacklist updateSatelliteSupportedStateWhenSatelliteServiceConnected(Z)V
    .registers 5

    .line 3346
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteSupportedLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3347
    :try_start_3
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteSupported:Ljava/lang/Boolean;

    .line 3348
    monitor-exit v0
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_54

    .line 3349
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mContext:Landroid/content/Context;

    .line 3350
    invoke-virtual {p0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v1

    iget-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 3349
    invoke-static {v0, v1, v2, p1}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->make(Landroid/content/Context;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;Z)Lcom/android/internal/telephony/satellite/SatelliteSessionController;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteSessionController:Lcom/android/internal/telephony/satellite/SatelliteSessionController;

    .line 3351
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "create a new SatelliteSessionController due to isSatelliteSupported state has changed to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    if-eqz p1, :cond_50

    .line 3355
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->registerForSatelliteProvisionStateChanged()V

    .line 3356
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->registerForPendingDatagramCount()V

    .line 3357
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->registerForSatelliteModemStateChanged()V

    .line 3358
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->registerForNtnSignalStrengthChanged()V

    .line 3359
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->registerForCapabilitiesChanged()V

    .line 3361
    new-instance p1, Lcom/android/internal/telephony/satellite/SatelliteController$10;

    invoke-direct {p1, p0, p0}, Lcom/android/internal/telephony/satellite/SatelliteController$10;-><init>(Lcom/android/internal/telephony/satellite/SatelliteController;Landroid/os/Handler;)V

    const v0, 0x7fffffff

    invoke-virtual {p0, v0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->requestIsSatelliteProvisioned(ILandroid/os/ResultReceiver;)V

    .line 3377
    new-instance p1, Lcom/android/internal/telephony/satellite/SatelliteController$11;

    invoke-direct {p1, p0, p0}, Lcom/android/internal/telephony/satellite/SatelliteController$11;-><init>(Lcom/android/internal/telephony/satellite/SatelliteController;Landroid/os/Handler;)V

    invoke-virtual {p0, v0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->requestSatelliteCapabilities(ILandroid/os/ResultReceiver;)V

    .line 3386
    :cond_50
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->registerForSatelliteSupportedStateChanged()V

    return-void

    :catchall_54
    move-exception p0

    .line 3348
    :try_start_55
    monitor-exit v0
    :try_end_56
    .catchall {:try_start_55 .. :try_end_56} :catchall_54

    throw p0
.end method

.method private blacklist updateSupportedSatelliteServices(I)V
    .registers 6

    .line 3917
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateSupportedSatelliteServices with subId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 3918
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSupportedSatelliteServicesLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3919
    :try_start_17
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->getSatelliteConfig()Lcom/android/internal/telephony/satellite/SatelliteConfig;

    move-result-object v1

    .line 3921
    iget-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mContext:Landroid/content/Context;

    const-class v3, Landroid/telephony/TelephonyManager;

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/telephony/TelephonyManager;

    .line 3922
    invoke-virtual {v2, p1}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telephony/TelephonyManager;->getSimCarrierId()I

    move-result v2

    if-eqz v1, :cond_66

    .line 3926
    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/satellite/SatelliteConfig;->getSupportedSatelliteServices(I)Ljava/util/Map;

    move-result-object v1

    .line 3927
    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_61

    .line 3928
    iget-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteServicesSupportedByCarriers:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3929
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "updateSupportedSatelliteServices using ConfigUpdater, supportedServicesPerPlmn = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3930
    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 3929
    invoke-direct {p0, v1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 3931
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->updatePlmnListPerCarrier(I)V

    .line 3932
    monitor-exit v0

    return-void

    :catchall_5f
    move-exception p0

    goto :goto_7d

    .line 3934
    :cond_61
    const-string v1, "supportedServicesPerPlmn is empty"

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 3938
    :cond_66
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteServicesSupportedByCarriers:Ljava/util/Map;

    .line 3939
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->readSupportedSatelliteServicesFromCarrierConfig(I)Ljava/util/Map;

    move-result-object v3

    .line 3938
    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3940
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->updatePlmnListPerCarrier(I)V

    .line 3941
    const-string p1, "updateSupportedSatelliteServices using carrier config"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 3942
    monitor-exit v0

    return-void

    :goto_7d
    monitor-exit v0
    :try_end_7e
    .catchall {:try_start_17 .. :try_end_7e} :catchall_5f

    throw p0
.end method

.method private blacklist updateSupportedSatelliteServicesForActiveSubscriptions()V
    .registers 6

    .line 3840
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->carrierEnabledSatelliteFlag()Z

    move-result v0

    if-nez v0, :cond_e

    .line 3841
    const-string p0, "updateSupportedSatelliteServicesForActiveSubscriptions: carrierEnabledSatelliteFlag is disabled"

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->logd(Ljava/lang/String;)V

    return-void

    .line 3846
    :cond_e
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSupportedSatelliteServicesLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3847
    :try_start_11
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteServicesSupportedByCarriers:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 3848
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mMergedPlmnListPerCarrier:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->clear()V

    .line 3849
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getActiveSubIdList(Z)[I

    move-result-object v1

    if-eqz v1, :cond_32

    .line 3851
    array-length v2, v1

    const/4 v3, 0x0

    :goto_26
    if-ge v3, v2, :cond_37

    aget v4, v1, v3

    .line 3852
    invoke-direct {p0, v4}, Lcom/android/internal/telephony/satellite/SatelliteController;->updateSupportedSatelliteServices(I)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_26

    :catchall_30
    move-exception p0

    goto :goto_39

    .line 3855
    :cond_32
    const-string p0, "updateSupportedSatelliteServicesForActiveSubscriptions: activeSubIds is null"

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->loge(Ljava/lang/String;)V

    .line 3858
    :cond_37
    monitor-exit v0

    return-void

    :goto_39
    monitor-exit v0
    :try_end_3a
    .catchall {:try_start_11 .. :try_end_3a} :catchall_30

    throw p0
.end method


# virtual methods
.method public blacklist addAttachRestrictionForCarrier(IILcom/android/internal/telephony/IIntegerConsumer;)V
    .registers 8
    .param p3    # Lcom/android/internal/telephony/IIntegerConsumer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 2133
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/android/internal/telephony/data/AccessNetworksManager$QualifiedNetworksServiceCallback$$ExternalSyntheticLambda0;

    invoke-direct {v0, p3}, Lcom/android/internal/telephony/data/AccessNetworksManager$QualifiedNetworksServiceCallback$$ExternalSyntheticLambda0;-><init>(Lcom/android/internal/telephony/IIntegerConsumer;)V

    invoke-static {v0}, Lcom/android/internal/util/FunctionalUtils;->ignoreRemoteException(Lcom/android/internal/util/FunctionalUtils$RemoteExceptionIgnoringConsumer;)Ljava/util/function/Consumer;

    move-result-object p3

    .line 2134
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->carrierEnabledSatelliteFlag()Z

    move-result v0

    if-nez v0, :cond_23

    const/16 p0, 0xb

    .line 2135
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p3, p0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 2136
    const-string p0, "addAttachRestrictionForCarrier: carrierEnabledSatelliteFlag is disabled"

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->logd(Ljava/lang/String;)V

    return-void

    .line 2141
    :cond_23
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteEnabledLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2142
    :try_start_26
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteAttachRestrictionForCarrierArray:Ljava/util/Map;

    .line 2143
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v3

    .line 2142
    invoke-interface {v1, v2, v3}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    .line 2143
    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4d

    .line 2144
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteAttachRestrictionForCarrierArray:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_6d

    :catchall_4b
    move-exception p0

    goto :goto_90

    .line 2145
    :cond_4d
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteAttachRestrictionForCarrierArray:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6d

    const/4 p0, 0x0

    .line 2146
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p3, p0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 2147
    monitor-exit v0

    return-void

    .line 2149
    :cond_6d
    :goto_6d
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteAttachRestrictionForCarrierArray:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 2150
    monitor-exit v0
    :try_end_81
    .catchall {:try_start_26 .. :try_end_81} :catchall_4b

    .line 2151
    new-instance v0, Lcom/android/internal/telephony/satellite/SatelliteController$RequestHandleSatelliteAttachRestrictionForCarrierArgument;

    invoke-direct {v0, p1, p2, p3}, Lcom/android/internal/telephony/satellite/SatelliteController$RequestHandleSatelliteAttachRestrictionForCarrierArgument;-><init>(IILjava/util/function/Consumer;)V

    const/16 p2, 0x1e

    .line 2155
    invoke-static {p1}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object p1

    .line 2154
    invoke-direct {p0, p2, v0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->sendRequestAsync(ILjava/lang/Object;Lcom/android/internal/telephony/Phone;)V

    return-void

    .line 2150
    :goto_90
    :try_start_90
    monitor-exit v0
    :try_end_91
    .catchall {:try_start_90 .. :try_end_91} :catchall_4b

    throw p0
.end method

.method protected blacklist areAllRadiosDisabled()Z
    .registers 3
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PRIVATE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    .line 3746
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mRadioStateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3747
    :try_start_3
    iget-boolean v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mDisableBTOnSatelliteEnabled:Z

    if-eqz v1, :cond_e

    iget-boolean v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mBTStateEnabled:Z

    if-nez v1, :cond_26

    goto :goto_e

    :catchall_c
    move-exception p0

    goto :goto_36

    :cond_e
    :goto_e
    iget-boolean v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mDisableNFCOnSatelliteEnabled:Z

    if-eqz v1, :cond_16

    iget-boolean v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mNfcStateEnabled:Z

    if-nez v1, :cond_26

    :cond_16
    iget-boolean v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mDisableWifiOnSatelliteEnabled:Z

    if-eqz v1, :cond_1e

    iget-boolean v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mWifiStateEnabled:Z

    if-nez v1, :cond_26

    :cond_1e
    iget-boolean v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mDisableUWBOnSatelliteEnabled:Z

    if-eqz v1, :cond_2e

    iget-boolean v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mUwbStateEnabled:Z

    if-eqz v1, :cond_2e

    .line 3751
    :cond_26
    const-string v1, "All radios are not disabled yet."

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 3752
    monitor-exit v0

    const/4 p0, 0x0

    return p0

    .line 3754
    :cond_2e
    const-string v1, "All radios are disabled."

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 3755
    monitor-exit v0

    const/4 p0, 0x1

    return p0

    .line 3756
    :goto_36
    monitor-exit v0
    :try_end_37
    .catchall {:try_start_3 .. :try_end_37} :catchall_c

    throw p0
.end method

.method public blacklist deprovisionSatelliteService(ILjava/lang/String;Lcom/android/internal/telephony/IIntegerConsumer;)V
    .registers 6
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Lcom/android/internal/telephony/IIntegerConsumer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1844
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/android/internal/telephony/data/AccessNetworksManager$QualifiedNetworksServiceCallback$$ExternalSyntheticLambda0;

    invoke-direct {v0, p3}, Lcom/android/internal/telephony/data/AccessNetworksManager$QualifiedNetworksServiceCallback$$ExternalSyntheticLambda0;-><init>(Lcom/android/internal/telephony/IIntegerConsumer;)V

    invoke-static {v0}, Lcom/android/internal/util/FunctionalUtils;->ignoreRemoteException(Lcom/android/internal/util/FunctionalUtils$RemoteExceptionIgnoringConsumer;)Ljava/util/function/Consumer;

    move-result-object p3

    const/4 v0, 0x0

    .line 1845
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->evaluateOemSatelliteRequestAllowed(Z)I

    move-result v1

    if-eqz v1, :cond_1b

    .line 1847
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p3, p0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void

    .line 1851
    :cond_1b
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->isSatelliteViaOemProvisioned()Ljava/lang/Boolean;

    move-result-object v1

    if-nez v1, :cond_2a

    const/4 p0, 0x6

    .line 1853
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p3, p0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void

    .line 1856
    :cond_2a
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-nez v1, :cond_38

    .line 1857
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p3, p0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void

    .line 1861
    :cond_38
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mContext:Landroid/content/Context;

    invoke-static {p1, v0}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->getValidSatelliteSubId(ILandroid/content/Context;)I

    move-result p1

    .line 1862
    new-instance v0, Lcom/android/internal/telephony/satellite/SatelliteController$ProvisionSatelliteServiceArgument;

    const/4 v1, 0x0

    invoke-direct {v0, p2, v1, p3, p1}, Lcom/android/internal/telephony/satellite/SatelliteController$ProvisionSatelliteServiceArgument;-><init>(Ljava/lang/String;[BLjava/util/function/Consumer;I)V

    const/16 p1, 0x9

    invoke-direct {p0, p1, v0, v1}, Lcom/android/internal/telephony/satellite/SatelliteController;->sendRequestAsync(ILjava/lang/Object;Lcom/android/internal/telephony/Phone;)V

    return-void
.end method

.method public blacklist getAttachRestrictionReasonsForCarrier(I)Ljava/util/Set;
    .registers 3
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 2205
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->carrierEnabledSatelliteFlag()Z

    move-result v0

    if-nez v0, :cond_13

    .line 2206
    const-string p0, "getAttachRestrictionReasonsForCarrier: carrierEnabledSatelliteFlag is disabled"

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->logd(Ljava/lang/String;)V

    .line 2208
    new-instance p0, Ljava/util/HashSet;

    invoke-direct {p0}, Ljava/util/HashSet;-><init>()V

    return-object p0

    .line 2210
    :cond_13
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteEnabledLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2211
    :try_start_16
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteAttachRestrictionForCarrierArray:Ljava/util/Map;

    .line 2212
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Set;

    if-nez p0, :cond_2d

    .line 2214
    new-instance p0, Ljava/util/HashSet;

    invoke-direct {p0}, Ljava/util/HashSet;-><init>()V

    monitor-exit v0

    return-object p0

    :catchall_2b
    move-exception p0

    goto :goto_34

    .line 2216
    :cond_2d
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1, p0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    monitor-exit v0

    return-object p1

    .line 2217
    :goto_34
    monitor-exit v0
    :try_end_35
    .catchall {:try_start_16 .. :try_end_35} :catchall_2b

    throw p0
.end method

.method public blacklist getCapabilitiesForCarrierRoamingSatelliteMode(Lcom/android/internal/telephony/Phone;)Ljava/util/List;
    .registers 5
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/internal/telephony/Phone;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 2944
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->carrierEnabledSatelliteFlag()Z

    move-result v0

    if-nez v0, :cond_13

    .line 2945
    const-string p0, "getCapabilitiesForCarrierRoamingSatelliteMode: carrierEnabledSatelliteFlag is disabled"

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->logd(Ljava/lang/String;)V

    .line 2947
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0

    .line 2950
    :cond_13
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteConnectedLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2951
    :try_start_16
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result p1

    .line 2952
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatModeCapabilitiesForCarrierRoaming:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_36

    .line 2953
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatModeCapabilitiesForCarrierRoaming:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    monitor-exit v0

    return-object p0

    :catchall_34
    move-exception p0

    goto :goto_3d

    .line 2955
    :cond_36
    monitor-exit v0
    :try_end_37
    .catchall {:try_start_16 .. :try_end_37} :catchall_34

    .line 2957
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0

    .line 2955
    :goto_3d
    :try_start_3d
    monitor-exit v0
    :try_end_3e
    .catchall {:try_start_3d .. :try_end_3e} :catchall_34

    throw p0
.end method

.method public blacklist getCarrierEmergencyCallWaitForConnectionTimeoutMillis()J
    .registers 11

    .line 2979
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getPhones()[Lcom/android/internal/telephony/Phone;

    move-result-object v0

    array-length v1, v0

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    move-wide v5, v2

    :goto_9
    if-ge v4, v1, :cond_31

    aget-object v7, v0, v4

    .line 2980
    invoke-virtual {v7}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v8

    invoke-direct {p0, v8}, Lcom/android/internal/telephony/satellite/SatelliteController;->isSatelliteEmergencyMessagingSupportedViaCarrier(I)Z

    move-result v8

    if-nez v8, :cond_18

    goto :goto_2e

    .line 2985
    :cond_18
    invoke-virtual {v7}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v8

    invoke-direct {p0, v8}, Lcom/android/internal/telephony/satellite/SatelliteController;->getCarrierEmergencyCallWaitForConnectionTimeoutMillis(I)I

    move-result v8

    .line 2988
    invoke-virtual {p0, v7}, Lcom/android/internal/telephony/satellite/SatelliteController;->isInSatelliteModeForCarrierRoaming(Lcom/android/internal/telephony/Phone;)Z

    move-result v7

    if-eqz v7, :cond_28

    int-to-long v0, v8

    return-wide v0

    :cond_28
    int-to-long v7, v8

    cmp-long v9, v5, v7

    if-gez v9, :cond_2e

    move-wide v5, v7

    :cond_2e
    :goto_2e
    add-int/lit8 v4, v4, 0x1

    goto :goto_9

    :cond_31
    cmp-long p0, v5, v2

    if-eqz p0, :cond_36

    return-wide v5

    .line 2998
    :cond_36
    sget-wide v0, Lcom/android/internal/telephony/satellite/SatelliteController;->DEFAULT_CARRIER_EMERGENCY_CALL_WAIT_FOR_CONNECTION_TIMEOUT_MILLIS:J

    return-wide v0
.end method

.method protected blacklist getDelayInSendingEventDisplayEmergencyMessage()I
    .registers 1
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PACKAGE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    .line 2617
    iget p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mDelayInSendingEventDisplayEmergencyMessage:I

    return p0
.end method

.method public blacklist getDemoPointingAlignedDurationMillis()J
    .registers 3
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PACKAGE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    .line 4892
    iget-wide v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mDemoPointingAlignedDurationMillis:J

    return-wide v0
.end method

.method public blacklist getDemoPointingNotAlignedDurationMillis()J
    .registers 3
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PACKAGE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    .line 4909
    iget-wide v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mDemoPointingNotAlignedDurationMillis:J

    return-wide v0
.end method

.method protected blacklist getElapsedRealtime()J
    .registers 3
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PRIVATE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    .line 3008
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    return-wide v0
.end method

.method protected blacklist getEnforcedEmergencyCallToSatelliteHandoverType()I
    .registers 1
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PACKAGE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    .line 2612
    iget p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mEnforcedEmergencyCallToSatelliteHandoverType:I

    return p0
.end method

.method public blacklist getSatelliteConfig()Lcom/android/internal/telephony/satellite/SatelliteConfig;
    .registers 2

    .line 605
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->getSatelliteConfigParser()Lcom/android/internal/telephony/satellite/SatelliteConfigParser;

    move-result-object p0

    if-nez p0, :cond_f

    .line 607
    const-string p0, "SatelliteController"

    const-string v0, "satelliteConfigParser is not ready"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0

    .line 610
    :cond_f
    invoke-virtual {p0}, Lcom/android/internal/telephony/configupdate/ConfigParser;->getConfig()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/internal/telephony/satellite/SatelliteConfig;

    return-object p0
.end method

.method public blacklist getSatelliteConfigParser()Lcom/android/internal/telephony/satellite/SatelliteConfigParser;
    .registers 2
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PRIVATE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    .line 619
    invoke-static {}, Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;->getInstance()Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;

    move-result-object p0

    const-string v0, "satellite"

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/configupdate/TelephonyConfigUpdateInstallReceiver;->getConfigParser(Ljava/lang/String;)Lcom/android/internal/telephony/configupdate/ConfigParser;

    move-result-object p0

    check-cast p0, Lcom/android/internal/telephony/satellite/SatelliteConfigParser;

    return-object p0
.end method

.method public blacklist getSatellitePlmnsForCarrier(I)Ljava/util/List;
    .registers 4
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 2710
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->carrierEnabledSatelliteFlag()Z

    move-result v0

    if-nez v0, :cond_13

    .line 2711
    const-string p0, "getSatellitePlmnsForCarrier: carrierEnabledSatelliteFlag is disabled"

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->logd(Ljava/lang/String;)V

    .line 2712
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0

    .line 2715
    :cond_13
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->isSatelliteSupportedViaCarrier(I)Z

    move-result v0

    if-nez v0, :cond_24

    .line 2716
    const-string p0, "Satellite for carrier is not supported."

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->logd(Ljava/lang/String;)V

    .line 2717
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0

    .line 2720
    :cond_24
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSupportedSatelliteServicesLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2721
    :try_start_27
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mMergedPlmnListPerCarrier:Landroid/util/SparseArray;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0, p1, v1}, Landroid/util/SparseArray;->get(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object p0

    monitor-exit v0

    return-object p0

    :catchall_3e
    move-exception p0

    .line 2722
    monitor-exit v0
    :try_end_40
    .catchall {:try_start_27 .. :try_end_40} :catchall_3e

    throw p0
.end method

.method protected blacklist getSupportedNtnRadioTechnology()I
    .registers 3
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 4336
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteCapabilitiesLock:Ljava/lang/Object;

    monitor-enter v0

    .line 4337
    :try_start_3
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteCapabilities:Landroid/telephony/satellite/SatelliteCapabilities;

    const/4 v1, 0x0

    if-eqz p0, :cond_26

    .line 4338
    invoke-virtual {p0}, Landroid/telephony/satellite/SatelliteCapabilities;->getSupportedRadioTechnologies()Ljava/util/Set;

    move-result-object p0

    .line 4339
    invoke-interface {p0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/stream/Stream;->findFirst()Ljava/util/Optional;

    move-result-object p0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    monitor-exit v0

    return p0

    :catchall_24
    move-exception p0

    goto :goto_28

    .line 4341
    :cond_26
    monitor-exit v0

    return v1

    .line 4342
    :goto_28
    monitor-exit v0
    :try_end_29
    .catchall {:try_start_3 .. :try_end_29} :catchall_24

    throw p0
.end method

.method public blacklist getSupportedSatelliteServices(ILjava/lang/String;)Ljava/util/List;
    .registers 6
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 2733
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->carrierEnabledSatelliteFlag()Z

    move-result v0

    if-nez v0, :cond_13

    .line 2734
    const-string p0, "getSupportedSatelliteServices: carrierEnabledSatelliteFlag is disabled"

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->logd(Ljava/lang/String;)V

    .line 2735
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0

    .line 2737
    :cond_13
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSupportedSatelliteServicesLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2738
    :try_start_16
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteServicesSupportedByCarriers:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_63

    .line 2739
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteServicesSupportedByCarriers:Ljava/util/Map;

    .line 2740
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    if-eqz v1, :cond_46

    .line 2741
    invoke-interface {v1, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_46

    .line 2742
    new-instance p0, Ljava/util/ArrayList;

    invoke-interface {v1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Collection;

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    monitor-exit v0

    return-object p0

    :catchall_43
    move-exception p0

    goto/16 :goto_c7

    .line 2744
    :cond_46
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getSupportedSatelliteServices: subId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", supportedServices does not contain key plmn="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/internal/telephony/satellite/SatelliteController;->loge(Ljava/lang/String;)V

    goto :goto_77

    .line 2748
    :cond_63
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getSupportedSatelliteServices: mSatelliteServicesSupportedByCarriers does not contain key subId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/internal/telephony/satellite/SatelliteController;->loge(Ljava/lang/String;)V

    .line 2754
    :goto_77
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->getPersistableBundle(I)Landroid/os/PersistableBundle;

    move-result-object p0

    .line 2755
    const-string v1, "carrier_roaming_satellite_default_services_int_array"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object p0

    if-nez p0, :cond_8f

    .line 2758
    const-string p0, "getSupportedSatelliteServices: defaultCapabilities is null"

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->logd(Ljava/lang/String;)V

    .line 2759
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    monitor-exit v0

    return-object p0

    .line 2761
    :cond_8f
    invoke-static {p0}, Ljava/util/Arrays;->stream([I)Ljava/util/stream/IntStream;

    move-result-object p0

    .line 2762
    invoke-interface {p0}, Ljava/util/stream/IntStream;->boxed()Ljava/util/stream/Stream;

    move-result-object p0

    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    .line 2763
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getSupportedSatelliteServices: subId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", supportedServices does not contain key plmn="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", return default values "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->logd(Ljava/lang/String;)V

    .line 2766
    monitor-exit v0

    return-object p0

    .line 2767
    :goto_c7
    monitor-exit v0
    :try_end_c8
    .catchall {:try_start_16 .. :try_end_c8} :catchall_43

    throw p0
.end method

.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 11

    .line 900
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0xe

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x6

    const/4 v5, 0x1

    const/4 v6, 0x0

    .line 1031
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    packed-switch v0, :pswitch_data_65c

    .line 1466
    :pswitch_10
    const-string p0, "SatelliteController"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SatelliteControllerHandler: unexpected message code: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_65b

    .line 1459
    :pswitch_2a
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 1460
    invoke-static {p1}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object p1

    .line 1461
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->updateLastNotifiedNtnModeAndNotify(Lcom/android/internal/telephony/Phone;)V

    goto/16 :goto_65b

    .line 1443
    :pswitch_3b
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/AsyncResult;

    .line 1444
    iget-object p1, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-nez p1, :cond_4a

    .line 1445
    const-string p1, "EVENT_SATELLITE_SUPPORTED_STATE_CHANGED: result is null"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->ploge(Ljava/lang/String;)V

    goto/16 :goto_65b

    .line 1447
    :cond_4a
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->handleEventSatelliteSupportedStateChanged(Z)V

    goto/16 :goto_65b

    .line 1453
    :pswitch_55
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->handleEventConfigDataUpdated()V

    .line 1454
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteConfigUpdateChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {p0}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants()V

    goto/16 :goto_65b

    .line 1105
    :pswitch_5f
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->handleEventWaitForSatelliteEnablingResponseTimedOut(Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;)V

    goto/16 :goto_65b

    .line 1433
    :pswitch_68
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/AsyncResult;

    .line 1434
    iget-object p1, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-nez p1, :cond_77

    .line 1435
    const-string p1, "EVENT_SATELLITE_CAPABILITIES_CHANGED: result is null"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->ploge(Ljava/lang/String;)V

    goto/16 :goto_65b

    .line 1437
    :cond_77
    check-cast p1, Landroid/telephony/satellite/SatelliteCapabilities;

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->handleEventSatelliteCapabilitiesChanged(Landroid/telephony/satellite/SatelliteCapabilities;)V

    goto/16 :goto_65b

    .line 1428
    :pswitch_7e
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->handleEventServiceStateChanged()V

    goto/16 :goto_65b

    .line 1405
    :pswitch_83
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/AsyncResult;

    .line 1406
    iget-object v0, p1, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v0, Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteControllerHandlerRequest;

    .line 1407
    iget-object v1, v0, Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteControllerHandlerRequest;->argument:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    .line 1408
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "EVENT_UPDATE_NTN_SIGNAL_STRENGTH_REPORTING_DONE: shouldReport="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->getSatelliteError(Landroid/os/AsyncResult;Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_cd

    .line 1412
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsModemEnabledReportingNtnSignalStrength:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 1413
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mLatestRequestedStateForNtnSignalStrengthReport:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsModemEnabledReportingNtnSignalStrength:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 1414
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eq p1, v0, :cond_65b

    .line 1415
    const-string p1, "mLatestRequestedStateForNtnSignalStrengthReport does not match with mIsModemEnabledReportingNtnSignalStrength"

    invoke-static {p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->logd(Ljava/lang/String;)V

    .line 1417
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mLatestRequestedStateForNtnSignalStrengthReport:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 1418
    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    .line 1417
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->updateNtnSignalStrengthReporting(Z)V

    goto/16 :goto_65b

    .line 1421
    :cond_cd
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, v0, Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteControllerHandlerRequest;->argument:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_df

    const-string v0, "startSendingNtnSignalStrength"

    goto :goto_e1

    .line 1422
    :cond_df
    const-string v0, "stopSendingNtnSignalStrength"

    :goto_e1
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "returns "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1421
    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->loge(Ljava/lang/String;)V

    goto/16 :goto_65b

    .line 1395
    :pswitch_f5
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/AsyncResult;

    .line 1396
    iget-object p1, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    .line 1400
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->handleCmdUpdateNtnSignalStrengthReporting(Z)V

    goto/16 :goto_65b

    .line 1385
    :pswitch_106
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/AsyncResult;

    .line 1386
    iget-object p1, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-nez p1, :cond_115

    .line 1387
    const-string p1, "EVENT_NTN_SIGNAL_STRENGTH_CHANGED: result is null"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->ploge(Ljava/lang/String;)V

    goto/16 :goto_65b

    .line 1389
    :cond_115
    check-cast p1, Landroid/telephony/satellite/NtnSignalStrength;

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->handleEventNtnSignalStrengthChanged(Landroid/telephony/satellite/NtnSignalStrength;)V

    goto/16 :goto_65b

    .line 1349
    :pswitch_11c
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/AsyncResult;

    .line 1350
    iget-object v0, p1, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v0, Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteControllerHandlerRequest;

    .line 1351
    iget-object v0, v0, Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteControllerHandlerRequest;->argument:Ljava/lang/Object;

    check-cast v0, Landroid/os/ResultReceiver;

    .line 1352
    const-string v1, "requestNtnSignalStrength"

    invoke-static {p1, v1}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->getSatelliteError(Landroid/os/AsyncResult;Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_172

    .line 1355
    iget-object p1, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast p1, Landroid/telephony/satellite/NtnSignalStrength;

    if-eqz p1, :cond_14e

    .line 1357
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mNtnSignalsStrengthLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1358
    :try_start_139
    iput-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mNtnSignalStrength:Landroid/telephony/satellite/NtnSignalStrength;

    .line 1359
    monitor-exit v1
    :try_end_13c
    .catchall {:try_start_139 .. :try_end_13c} :catchall_14b

    .line 1360
    new-instance p0, Landroid/os/Bundle;

    invoke-direct {p0}, Landroid/os/Bundle;-><init>()V

    .line 1361
    const-string v1, "ntn_signal_strength"

    invoke-virtual {p0, v1, p1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 1362
    invoke-virtual {v0, v6, p0}, Landroid/os/ResultReceiver;->send(ILandroid/os/Bundle;)V

    goto/16 :goto_65b

    :catchall_14b
    move-exception p0

    .line 1359
    :try_start_14c
    monitor-exit v1
    :try_end_14d
    .catchall {:try_start_14c .. :try_end_14d} :catchall_14b

    throw p0

    .line 1364
    :cond_14e
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mNtnSignalsStrengthLock:Ljava/lang/Object;

    monitor-enter p1

    .line 1365
    :try_start_151
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mNtnSignalStrength:Landroid/telephony/satellite/NtnSignalStrength;

    invoke-virtual {v1}, Landroid/telephony/satellite/NtnSignalStrength;->getLevel()I

    move-result v1

    if-eqz v1, :cond_163

    .line 1366
    new-instance v1, Landroid/telephony/satellite/NtnSignalStrength;

    invoke-direct {v1, v6}, Landroid/telephony/satellite/NtnSignalStrength;-><init>(I)V

    iput-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mNtnSignalStrength:Landroid/telephony/satellite/NtnSignalStrength;

    goto :goto_163

    :catchall_161
    move-exception p0

    goto :goto_170

    .line 1369
    :cond_163
    :goto_163
    monitor-exit p1
    :try_end_164
    .catchall {:try_start_151 .. :try_end_164} :catchall_161

    .line 1370
    const-string p1, "EVENT_REQUEST_NTN_SIGNAL_STRENGTH_DONE: ntnSignalStrength is null"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->ploge(Ljava/lang/String;)V

    const/16 p0, 0x9

    .line 1371
    invoke-virtual {v0, p0, v3}, Landroid/os/ResultReceiver;->send(ILandroid/os/Bundle;)V

    goto/16 :goto_65b

    .line 1369
    :goto_170
    :try_start_170
    monitor-exit p1
    :try_end_171
    .catchall {:try_start_170 .. :try_end_171} :catchall_161

    throw p0

    .line 1374
    :cond_172
    iget-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mNtnSignalsStrengthLock:Ljava/lang/Object;

    monitor-enter v2

    .line 1375
    :try_start_175
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mNtnSignalStrength:Landroid/telephony/satellite/NtnSignalStrength;

    invoke-virtual {p1}, Landroid/telephony/satellite/NtnSignalStrength;->getLevel()I

    move-result p1

    if-eqz p1, :cond_187

    .line 1376
    new-instance p1, Landroid/telephony/satellite/NtnSignalStrength;

    invoke-direct {p1, v6}, Landroid/telephony/satellite/NtnSignalStrength;-><init>(I)V

    iput-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mNtnSignalStrength:Landroid/telephony/satellite/NtnSignalStrength;

    goto :goto_187

    :catchall_185
    move-exception p0

    goto :goto_18d

    .line 1378
    :cond_187
    :goto_187
    monitor-exit v2
    :try_end_188
    .catchall {:try_start_175 .. :try_end_188} :catchall_185

    .line 1379
    invoke-virtual {v0, v1, v3}, Landroid/os/ResultReceiver;->send(ILandroid/os/Bundle;)V

    goto/16 :goto_65b

    .line 1378
    :goto_18d
    :try_start_18d
    monitor-exit v2
    :try_end_18e
    .catchall {:try_start_18d .. :try_end_18e} :catchall_185

    throw p0

    .line 1341
    :pswitch_18f
    const-string v0, "CMD_REQUEST_NTN_SIGNAL_STRENGTH"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 1342
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteControllerHandlerRequest;

    const/16 v0, 0x21

    .line 1343
    invoke-virtual {p0, v0, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    .line 1344
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteModemInterface:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->requestNtnSignalStrength(Landroid/os/Message;)V

    goto/16 :goto_65b

    .line 1317
    :pswitch_1a5
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/AsyncResult;

    .line 1318
    iget-object v0, p1, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v0, Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteControllerHandlerRequest;

    .line 1319
    iget-object v0, v0, Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteControllerHandlerRequest;->argument:Ljava/lang/Object;

    check-cast v0, Lcom/android/internal/telephony/satellite/SatelliteController$RequestHandleSatelliteAttachRestrictionForCarrierArgument;

    .line 1322
    iget v1, v0, Lcom/android/internal/telephony/satellite/SatelliteController$RequestHandleSatelliteAttachRestrictionForCarrierArgument;->subId:I

    .line 1323
    const-string v2, "requestSetSatelliteEnabledForCarrier"

    invoke-static {p1, v2}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->getSatelliteError(Landroid/os/AsyncResult;Ljava/lang/String;)I

    move-result p1

    .line 1326
    iget-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteEnabledLock:Ljava/lang/Object;

    monitor-enter v2

    if-nez p1, :cond_1e4

    .line 1328
    :try_start_1be
    iget-object v3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteAttachRestrictionForCarrierArray:Ljava/util/Map;

    iget v4, v0, Lcom/android/internal/telephony/satellite/SatelliteController$RequestHandleSatelliteAttachRestrictionForCarrierArgument;->subId:I

    .line 1329
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v3, v4, v5}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Set;->isEmpty()Z

    move-result v3

    .line 1330
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteAttachEnabledForCarrierArrayPerSub:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-interface {p0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1ed

    :catchall_1e2
    move-exception p0

    goto :goto_1f9

    .line 1332
    :cond_1e4
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteAttachEnabledForCarrierArrayPerSub:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1334
    :goto_1ed
    monitor-exit v2
    :try_end_1ee
    .catchall {:try_start_1be .. :try_end_1ee} :catchall_1e2

    .line 1336
    iget-object p0, v0, Lcom/android/internal/telephony/satellite/SatelliteController$RequestHandleSatelliteAttachRestrictionForCarrierArgument;->callback:Ljava/util/function/Consumer;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    goto/16 :goto_65b

    .line 1334
    :goto_1f9
    :try_start_1f9
    monitor-exit v2
    :try_end_1fa
    .catchall {:try_start_1f9 .. :try_end_1fa} :catchall_1e2

    throw p0

    .line 1310
    :pswitch_1fb
    const-string v0, "CMD_EVALUATE_SATELLITE_ATTACH_RESTRICTION_CHANGE"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 1311
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteControllerHandlerRequest;

    .line 1312
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->handleRequestSatelliteAttachRestrictionForCarrierCmd(Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteControllerHandlerRequest;)V

    goto/16 :goto_65b

    .line 1306
    :pswitch_209
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->handleSetSatellitePlmnInfoDoneEvent(Landroid/os/Message;)V

    goto/16 :goto_65b

    .line 1297
    :pswitch_20e
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/AsyncResult;

    .line 1298
    iget-object p1, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-nez p1, :cond_21d

    .line 1299
    const-string p1, "EVENT_SATELLITE_MODEM_STATE_CHANGED: result is null"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->ploge(Ljava/lang/String;)V

    goto/16 :goto_65b

    .line 1301
    :cond_21d
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->handleEventSatelliteModemStateChanged(I)V

    goto/16 :goto_65b

    .line 1285
    :pswitch_228
    const-string p1, "Received EVENT_PENDING_DATAGRAMS"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 1286
    new-instance p1, Lcom/android/internal/telephony/satellite/SatelliteController$4;

    invoke-direct {p1, p0}, Lcom/android/internal/telephony/satellite/SatelliteController$4;-><init>(Lcom/android/internal/telephony/satellite/SatelliteController;)V

    const v0, 0x7fffffff

    .line 1292
    invoke-virtual {p0, v0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->pollPendingDatagrams(ILcom/android/internal/telephony/IIntegerConsumer;)V

    goto/16 :goto_65b

    .line 1276
    :pswitch_23a
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/AsyncResult;

    .line 1277
    iget-object p1, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-nez p1, :cond_249

    .line 1278
    const-string p1, "EVENT_SATELLITE_PROVISION_STATE_CHANGED: result is null"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->ploge(Ljava/lang/String;)V

    goto/16 :goto_65b

    .line 1280
    :cond_249
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->handleEventSatelliteProvisionStateChanged(Z)V

    goto/16 :goto_65b

    .line 1271
    :pswitch_254
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/AsyncResult;

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->handleIsSatelliteProvisionedDoneEvent(Landroid/os/AsyncResult;)V

    goto/16 :goto_65b

    .line 1264
    :pswitch_25d
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteControllerHandlerRequest;

    const/16 v0, 0x19

    .line 1265
    invoke-virtual {p0, v0, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    .line 1266
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteModemInterface:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->requestIsSatelliteProvisioned(Landroid/os/Message;)V

    goto/16 :goto_65b

    .line 1233
    :pswitch_26e
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsRadioOnLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1234
    :try_start_271
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "EVENT_RADIO_STATE_CHANGED: radioState="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    invoke-interface {v1}, Lcom/android/internal/telephony/CommandsInterface;->getRadioState()I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->logd(Ljava/lang/String;)V

    .line 1235
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    invoke-interface {p1}, Lcom/android/internal/telephony/CommandsInterface;->getRadioState()I

    move-result p1

    if-ne p1, v5, :cond_298

    .line 1236
    iput-boolean v5, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsRadioOn:Z

    goto :goto_2a3

    :catchall_296
    move-exception p0

    goto :goto_2d3

    .line 1237
    :cond_298
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    invoke-interface {p1}, Lcom/android/internal/telephony/CommandsInterface;->getRadioState()I

    move-result p1

    if-nez p1, :cond_2a3

    .line 1238
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->resetCarrierRoamingSatelliteModeParams()V

    .line 1240
    :cond_2a3
    :goto_2a3
    monitor-exit v0
    :try_end_2a4
    .catchall {:try_start_271 .. :try_end_2a4} :catchall_296

    .line 1242
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    invoke-interface {p1}, Lcom/android/internal/telephony/CommandsInterface;->getRadioState()I

    move-result p1

    if-eq p1, v2, :cond_65b

    .line 1243
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteModemInterface:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    invoke-virtual {p1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->isSatelliteServiceConnected()Z

    move-result p1

    if-eqz p1, :cond_65b

    .line 1244
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteSupportedLock:Ljava/lang/Object;

    monitor-enter p1

    .line 1245
    :try_start_2b7
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteSupported:Ljava/lang/Boolean;

    if-eqz v0, :cond_2c4

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_2ce

    goto :goto_2c4

    :catchall_2c2
    move-exception p0

    goto :goto_2d1

    .line 1246
    :cond_2c4
    :goto_2c4
    new-instance v0, Lcom/android/internal/telephony/satellite/SatelliteController$3;

    invoke-direct {v0, p0, p0}, Lcom/android/internal/telephony/satellite/SatelliteController$3;-><init>(Lcom/android/internal/telephony/satellite/SatelliteController;Landroid/os/Handler;)V

    const/16 v1, 0xf

    .line 1255
    invoke-direct {p0, v1, v0, v3}, Lcom/android/internal/telephony/satellite/SatelliteController;->sendRequestAsync(ILjava/lang/Object;Lcom/android/internal/telephony/Phone;)V

    .line 1257
    :cond_2ce
    monitor-exit p1

    goto/16 :goto_65b

    :goto_2d1
    monitor-exit p1
    :try_end_2d2
    .catchall {:try_start_2b7 .. :try_end_2d2} :catchall_2c2

    throw p0

    .line 1240
    :goto_2d3
    :try_start_2d3
    monitor-exit v0
    :try_end_2d4
    .catchall {:try_start_2d3 .. :try_end_2d4} :catchall_296

    throw p0

    .line 1209
    :pswitch_2d5
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/AsyncResult;

    .line 1210
    iget-object v0, p1, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v0, Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteControllerHandlerRequest;

    .line 1211
    const-string v1, "requestTimeForNextSatelliteVisibility"

    invoke-static {p1, v1}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->getSatelliteError(Landroid/os/AsyncResult;Ljava/lang/String;)I

    move-result v1

    .line 1213
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    if-nez v1, :cond_2fd

    .line 1215
    iget-object p1, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-nez p1, :cond_2f4

    .line 1216
    const-string p1, "requestTimeForNextSatelliteVisibility: result is null"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->ploge(Ljava/lang/String;)V

    goto :goto_2fe

    .line 1219
    :cond_2f4
    check-cast p1, [I

    aget p0, p1, v6

    .line 1224
    const-string p1, "satellite_next_visibility"

    invoke-virtual {v2, p1, p0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    :cond_2fd
    move v4, v1

    .line 1228
    :goto_2fe
    iget-object p0, v0, Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteControllerHandlerRequest;->argument:Ljava/lang/Object;

    check-cast p0, Landroid/os/ResultReceiver;

    invoke-virtual {p0, v4, v2}, Landroid/os/ResultReceiver;->send(ILandroid/os/Bundle;)V

    goto/16 :goto_65b

    .line 1201
    :pswitch_307
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteControllerHandlerRequest;

    const/16 v0, 0x16

    .line 1202
    invoke-virtual {p0, v0, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    .line 1204
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteModemInterface:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->requestTimeForNextSatelliteVisibility(Landroid/os/Message;)V

    goto/16 :goto_65b

    .line 1174
    :pswitch_318
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/AsyncResult;

    .line 1175
    iget-object v0, p1, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v0, Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteControllerHandlerRequest;

    .line 1176
    const-string v1, "getSatelliteCapabilities"

    invoke-static {p1, v1}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->getSatelliteError(Landroid/os/AsyncResult;Ljava/lang/String;)I

    move-result v1

    .line 1178
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    if-nez v1, :cond_355

    .line 1180
    iget-object p1, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-nez p1, :cond_337

    .line 1181
    const-string p1, "getSatelliteCapabilities: result is null"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->ploge(Ljava/lang/String;)V

    goto :goto_356

    .line 1184
    :cond_337
    check-cast p1, Landroid/telephony/satellite/SatelliteCapabilities;

    .line 1185
    iget-object v3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mNeedsSatellitePointingLock:Ljava/lang/Object;

    monitor-enter v3

    .line 1186
    :try_start_33c
    invoke-virtual {p1}, Landroid/telephony/satellite/SatelliteCapabilities;->isPointingRequired()Z

    move-result v4

    iput-boolean v4, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mNeedsSatellitePointing:Z

    .line 1187
    monitor-exit v3
    :try_end_343
    .catchall {:try_start_33c .. :try_end_343} :catchall_352

    .line 1189
    const-string v3, "satellite_capabilities"

    invoke-virtual {v2, v3, p1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 1191
    iget-object v4, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteCapabilitiesLock:Ljava/lang/Object;

    monitor-enter v4

    .line 1192
    :try_start_34b
    iput-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteCapabilities:Landroid/telephony/satellite/SatelliteCapabilities;

    .line 1193
    monitor-exit v4

    goto :goto_355

    :catchall_34f
    move-exception p0

    monitor-exit v4
    :try_end_351
    .catchall {:try_start_34b .. :try_end_351} :catchall_34f

    throw p0

    :catchall_352
    move-exception p0

    .line 1187
    :try_start_353
    monitor-exit v3
    :try_end_354
    .catchall {:try_start_353 .. :try_end_354} :catchall_352

    throw p0

    :cond_355
    :goto_355
    move v4, v1

    .line 1196
    :goto_356
    iget-object p0, v0, Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteControllerHandlerRequest;->argument:Ljava/lang/Object;

    check-cast p0, Landroid/os/ResultReceiver;

    invoke-virtual {p0, v4, v2}, Landroid/os/ResultReceiver;->send(ILandroid/os/Bundle;)V

    goto/16 :goto_65b

    .line 1167
    :pswitch_35f
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteControllerHandlerRequest;

    const/16 v0, 0x12

    .line 1168
    invoke-virtual {p0, v0, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    .line 1169
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteModemInterface:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->requestSatelliteCapabilities(Landroid/os/Message;)V

    goto/16 :goto_65b

    .line 1147
    :pswitch_370
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/AsyncResult;

    .line 1148
    iget-object v0, p1, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v0, Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteControllerHandlerRequest;

    .line 1149
    const-string v1, "isSatelliteSupported"

    invoke-static {p1, v1}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->getSatelliteError(Landroid/os/AsyncResult;Ljava/lang/String;)I

    move-result v1

    .line 1150
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    if-nez v1, :cond_3b1

    .line 1152
    iget-object p1, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-nez p1, :cond_38f

    .line 1153
    const-string p1, "isSatelliteSupported: result is null"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->ploge(Ljava/lang/String;)V

    goto :goto_3b2

    .line 1156
    :cond_38f
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    .line 1157
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isSatelliteSupported: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 1158
    const-string v3, "satellite_supported"

    invoke-virtual {v2, v3, p1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1159
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->updateSatelliteSupportedStateWhenSatelliteServiceConnected(Z)V

    :cond_3b1
    move v4, v1

    .line 1162
    :goto_3b2
    iget-object p0, v0, Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteControllerHandlerRequest;->argument:Ljava/lang/Object;

    check-cast p0, Landroid/os/ResultReceiver;

    invoke-virtual {p0, v4, v2}, Landroid/os/ResultReceiver;->send(ILandroid/os/Bundle;)V

    goto/16 :goto_65b

    .line 1140
    :pswitch_3bb
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteControllerHandlerRequest;

    const/16 v0, 0x10

    .line 1141
    invoke-virtual {p0, v0, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    .line 1142
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteModemInterface:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->requestIsSatelliteSupported(Landroid/os/Message;)V

    goto/16 :goto_65b

    .line 1117
    :pswitch_3cc
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/AsyncResult;

    .line 1118
    iget-object v0, p1, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v0, Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteControllerHandlerRequest;

    .line 1119
    const-string v1, "isSatelliteEnabled"

    invoke-static {p1, v1}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->getSatelliteError(Landroid/os/AsyncResult;Ljava/lang/String;)I

    move-result v1

    .line 1121
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    if-nez v1, :cond_3fe

    .line 1123
    iget-object p1, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-nez p1, :cond_3eb

    .line 1124
    const-string p1, "isSatelliteEnabled: result is null"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->ploge(Ljava/lang/String;)V

    goto :goto_406

    .line 1127
    :cond_3eb
    check-cast p1, [I

    aget p1, p1, v6

    if-ne p1, v5, :cond_3f2

    goto :goto_3f3

    :cond_3f2
    move v5, v6

    .line 1129
    :goto_3f3
    const-string p1, "satellite_enabled"

    invoke-virtual {v2, p1, v5}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1130
    const-string p1, "EVENT_IS_SATELLITE_ENABLED_DONE"

    invoke-direct {p0, v5, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->updateSatelliteEnabledState(ZLjava/lang/String;)V

    goto :goto_405

    :cond_3fe
    const/16 p1, 0xb

    if-ne v1, p1, :cond_405

    .line 1133
    invoke-direct {p0, v6}, Lcom/android/internal/telephony/satellite/SatelliteController;->updateSatelliteSupportedStateWhenSatelliteServiceConnected(Z)V

    :cond_405
    :goto_405
    move v4, v1

    .line 1135
    :goto_406
    iget-object p0, v0, Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteControllerHandlerRequest;->argument:Ljava/lang/Object;

    check-cast p0, Landroid/os/ResultReceiver;

    invoke-virtual {p0, v4, v2}, Landroid/os/ResultReceiver;->send(ILandroid/os/Bundle;)V

    goto/16 :goto_65b

    .line 1110
    :pswitch_40f
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteControllerHandlerRequest;

    .line 1111
    invoke-virtual {p0, v1, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    .line 1112
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteModemInterface:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->requestIsSatelliteEnabled(Landroid/os/Message;)V

    goto/16 :goto_65b

    .line 990
    :pswitch_41e
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/AsyncResult;

    .line 991
    iget-object v0, p1, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v0, Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteControllerHandlerRequest;

    .line 992
    iget-object v0, v0, Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteControllerHandlerRequest;->argument:Ljava/lang/Object;

    check-cast v0, Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;

    .line 994
    const-string v1, "setSatelliteEnabled"

    invoke-static {p1, v1}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->getSatelliteError(Landroid/os/AsyncResult;Ljava/lang/String;)I

    move-result p1

    .line 995
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "EVENT_SET_SATELLITE_ENABLED_DONE = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 1001
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->shouldProcessEventSetSatelliteEnabledDone(Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;)Z

    move-result v1

    if-nez v1, :cond_470

    .line 1002
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "The request ID="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, v0, Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;->requestId:J

    invoke-virtual {p1, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", enableSatellite="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v0, v0, Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;->enableSatellite:Z

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " was already processed"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogw(Ljava/lang/String;)V

    return-void

    .line 1006
    :cond_470
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->stopWaitForSatelliteEnablingResponseTimer(Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;)V

    if-nez p1, :cond_4d9

    .line 1009
    iget-boolean v1, v0, Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;->enableSatellite:Z

    if-eqz v1, :cond_48c

    .line 1010
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteEnabledRequestLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1011
    :try_start_47c
    iput-boolean v5, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mWaitingForRadioDisabled:Z

    .line 1012
    monitor-exit v1
    :try_end_47f
    .catchall {:try_start_47c .. :try_end_47f} :catchall_489

    .line 1013
    invoke-virtual {p0, v5}, Lcom/android/internal/telephony/satellite/SatelliteController;->setSettingsKeyForSatelliteMode(I)V

    .line 1014
    invoke-virtual {p0, v5}, Lcom/android/internal/telephony/satellite/SatelliteController;->setSettingsKeyToAllowDeviceRotation(I)V

    .line 1015
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->evaluateToSendSatelliteEnabledSuccess()V

    goto :goto_4c8

    :catchall_489
    move-exception p0

    .line 1012
    :try_start_48a
    monitor-exit v1
    :try_end_48b
    .catchall {:try_start_48a .. :try_end_48b} :catchall_489

    throw p0

    .line 1021
    :cond_48c
    iget-boolean v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mNeedsSatellitePointing:Z

    if-eqz v1, :cond_495

    .line 1022
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mPointingAppController:Lcom/android/internal/telephony/satellite/PointingAppController;

    invoke-virtual {v1}, Lcom/android/internal/telephony/satellite/PointingAppController;->removeListenerForPointingUI()V

    .line 1024
    :cond_495
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteEnabledRequestLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1025
    :try_start_498
    iget-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteEnabledRequest:Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;

    if-eqz v2, :cond_4b0

    iget-boolean v3, v2, Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;->enableSatellite:Z

    if-ne v3, v5, :cond_4b0

    iget-boolean v3, v0, Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;->enableSatellite:Z

    if-nez v3, :cond_4b0

    iget-boolean v3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mWaitingForRadioDisabled:Z

    if-eqz v3, :cond_4b0

    .line 1030
    iget-object v2, v2, Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;->callback:Ljava/util/function/Consumer;

    invoke-interface {v2, v7}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    goto :goto_4b0

    :catchall_4ae
    move-exception p0

    goto :goto_4d7

    .line 1033
    :cond_4b0
    :goto_4b0
    monitor-exit v1
    :try_end_4b1
    .catchall {:try_start_498 .. :try_end_4b1} :catchall_4ae

    .line 1035
    iget-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteEnabledLock:Ljava/lang/Object;

    monitor-enter v2

    .line 1036
    :try_start_4b4
    iget-boolean v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mWaitingForSatelliteModemOff:Z

    if-nez v1, :cond_4c0

    .line 1037
    iget-object v1, v0, Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;->callback:Ljava/util/function/Consumer;

    invoke-direct {p0, v6, v1}, Lcom/android/internal/telephony/satellite/SatelliteController;->moveSatelliteToOffStateAndCleanUpResources(ILjava/util/function/Consumer;)V

    goto :goto_4c5

    :catchall_4be
    move-exception p0

    goto :goto_4d5

    .line 1041
    :cond_4c0
    const-string v1, "Wait for satellite modem off before updating satellite modem state"

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 1044
    :goto_4c5
    iput-boolean v6, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mWaitingForDisableSatelliteModemResponse:Z

    .line 1045
    monitor-exit v2
    :try_end_4c8
    .catchall {:try_start_4b4 .. :try_end_4c8} :catchall_4be

    .line 1048
    :goto_4c8
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mLatestRequestedStateForNtnSignalStrengthReport:Ljava/util/concurrent/atomic/AtomicBoolean;

    iget-boolean v2, v0, Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;->enableSatellite:Z

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 1049
    iget-boolean v1, v0, Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;->enableSatellite:Z

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/satellite/SatelliteController;->updateNtnSignalStrengthReporting(Z)V

    goto :goto_505

    .line 1045
    :goto_4d5
    :try_start_4d5
    monitor-exit v2
    :try_end_4d6
    .catchall {:try_start_4d5 .. :try_end_4d6} :catchall_4be

    throw p0

    .line 1033
    :goto_4d7
    :try_start_4d7
    monitor-exit v1
    :try_end_4d8
    .catchall {:try_start_4d7 .. :try_end_4d8} :catchall_4ae

    throw p0

    .line 1051
    :cond_4d9
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteEnabledRequestLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1052
    :try_start_4dc
    iget-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteEnabledRequest:Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;

    if-eqz v2, :cond_4f5

    iget-boolean v3, v2, Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;->enableSatellite:Z

    if-ne v3, v5, :cond_4f5

    iget-boolean v3, v0, Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;->enableSatellite:Z

    if-nez v3, :cond_4f5

    iget-boolean v3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mWaitingForRadioDisabled:Z

    if-eqz v3, :cond_4f5

    .line 1057
    iget-object v2, v2, Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;->callback:Ljava/util/function/Consumer;

    invoke-interface {v2, v7}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    goto :goto_4f5

    :catchall_4f2
    move-exception p0

    goto/16 :goto_57c

    .line 1060
    :cond_4f5
    :goto_4f5
    monitor-exit v1
    :try_end_4f6
    .catchall {:try_start_4dc .. :try_end_4f6} :catchall_4f2

    .line 1061
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->notifyEnablementFailedToSatelliteSessionController()V

    .line 1062
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->resetSatelliteEnabledRequest()V

    .line 1065
    iget-object v1, v0, Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;->callback:Ljava/util/function/Consumer;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 1068
    :goto_505
    iget-boolean v0, v0, Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;->enableSatellite:Z

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_547

    .line 1069
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSessionMetricsStats:Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;

    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->setInitializationResult(I)Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;

    move-result-object v0

    .line 1070
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->getSupportedNtnRadioTechnology()I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->setSatelliteTechnology(I)Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;

    move-result-object v0

    .line 1072
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iget-wide v5, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSessionProcessingTimeStamp:J

    sub-long/2addr v3, v5

    .line 1071
    invoke-virtual {v0, v3, v4}, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->setInitializationProcessingTime(J)Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;

    move-result-object v0

    iget-boolean v3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsDemoModeEnabled:Z

    .line 1073
    invoke-virtual {v0, v3}, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->setIsDemoMode(Z)Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;

    .line 1074
    iput-wide v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSessionProcessingTimeStamp:J

    if-nez p1, :cond_539

    .line 1077
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mControllerMetricsStats:Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;

    invoke-virtual {p1}, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->onSatelliteEnabled()V

    .line 1078
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mControllerMetricsStats:Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;

    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->reportServiceEnablementSuccessCount()V

    goto/16 :goto_65b

    .line 1080
    :cond_539
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSessionMetricsStats:Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;

    invoke-virtual {p1}, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->reportSessionMetrics()V

    .line 1081
    iput-wide v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSessionStartTimeStamp:J

    .line 1082
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mControllerMetricsStats:Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;

    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->reportServiceEnablementFailCount()V

    goto/16 :goto_65b

    .line 1085
    :cond_547
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSessionMetricsStats:Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;

    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->setTerminationResult(I)Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;

    move-result-object p1

    .line 1086
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iget-wide v7, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSessionProcessingTimeStamp:J

    sub-long/2addr v3, v7

    invoke-virtual {p1, v3, v4}, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->setTerminationProcessingTime(J)Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;

    move-result-object p1

    .line 1088
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->calculateSessionDurationTimeSec()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->setSessionDurationSec(I)Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;

    move-result-object p1

    .line 1089
    invoke-virtual {p1}, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->reportSessionMetrics()V

    .line 1090
    iput-wide v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSessionStartTimeStamp:J

    .line 1091
    iput-wide v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSessionProcessingTimeStamp:J

    .line 1093
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mControllerMetricsStats:Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;

    invoke-virtual {p1}, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->onSatelliteDisabled()V

    .line 1095
    iget-boolean p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsEmergency:Z

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->handlePersistentLoggingOnSessionEnd(Z)V

    .line 1097
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteEnabledLock:Ljava/lang/Object;

    monitor-enter p1

    .line 1098
    :try_start_574
    iput-boolean v6, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mWaitingForDisableSatelliteModemResponse:Z

    .line 1099
    monitor-exit p1

    goto/16 :goto_65b

    :catchall_579
    move-exception p0

    monitor-exit p1
    :try_end_57b
    .catchall {:try_start_574 .. :try_end_57b} :catchall_579

    throw p0

    .line 1060
    :goto_57c
    :try_start_57c
    monitor-exit v1
    :try_end_57d
    .catchall {:try_start_57c .. :try_end_57d} :catchall_4f2

    throw p0

    .line 984
    :pswitch_57e
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteControllerHandlerRequest;

    .line 985
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->handleSatelliteEnabled(Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteControllerHandlerRequest;)V

    goto/16 :goto_65b

    .line 974
    :pswitch_587
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/AsyncResult;

    .line 975
    iget-object v0, p1, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v0, Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteControllerHandlerRequest;

    .line 976
    const-string v1, "deprovisionSatelliteService"

    invoke-static {p1, v1}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->getSatelliteError(Landroid/os/AsyncResult;Ljava/lang/String;)I

    move-result p1

    .line 978
    iget-object v0, v0, Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteControllerHandlerRequest;->argument:Ljava/lang/Object;

    check-cast v0, Lcom/android/internal/telephony/satellite/SatelliteController$ProvisionSatelliteServiceArgument;

    invoke-direct {p0, v0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->handleEventDeprovisionSatelliteServiceDone(Lcom/android/internal/telephony/satellite/SatelliteController$ProvisionSatelliteServiceArgument;I)V

    goto/16 :goto_65b

    .line 962
    :pswitch_59e
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteControllerHandlerRequest;

    .line 963
    iget-object v0, p1, Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteControllerHandlerRequest;->argument:Ljava/lang/Object;

    check-cast v0, Lcom/android/internal/telephony/satellite/SatelliteController$ProvisionSatelliteServiceArgument;

    const/16 v1, 0xa

    .line 965
    invoke-virtual {p0, v1, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    .line 966
    iget-object v1, v0, Lcom/android/internal/telephony/satellite/SatelliteController$ProvisionSatelliteServiceArgument;->callback:Ljava/util/function/Consumer;

    if-eqz v1, :cond_5b5

    .line 967
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mProvisionMetricsStats:Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;

    invoke-virtual {v1}, Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;->setProvisioningStartTime()V

    .line 969
    :cond_5b5
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteModemInterface:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    iget-object v0, v0, Lcom/android/internal/telephony/satellite/SatelliteController$ProvisionSatelliteServiceArgument;->token:Ljava/lang/String;

    invoke-virtual {p0, v0, p1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->deprovisionSatelliteService(Ljava/lang/String;Landroid/os/Message;)V

    goto/16 :goto_65b

    .line 951
    :pswitch_5be
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/AsyncResult;

    .line 952
    iget-object v0, p1, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v0, Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteControllerHandlerRequest;

    .line 953
    const-string v1, "provisionSatelliteService"

    invoke-static {p1, v1}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->getSatelliteError(Landroid/os/AsyncResult;Ljava/lang/String;)I

    move-result p1

    .line 955
    iget-object v1, v0, Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteControllerHandlerRequest;->argument:Ljava/lang/Object;

    check-cast v1, Lcom/android/internal/telephony/satellite/SatelliteController$ProvisionSatelliteServiceArgument;

    invoke-direct {p0, v1, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->handleEventProvisionSatelliteServiceDone(Lcom/android/internal/telephony/satellite/SatelliteController$ProvisionSatelliteServiceArgument;I)V

    .line 957
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->notifyRequester(Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteControllerHandlerRequest;)V

    goto/16 :goto_65b

    .line 932
    :pswitch_5d8
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteControllerHandlerRequest;

    .line 933
    iget-object v0, p1, Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteControllerHandlerRequest;->argument:Ljava/lang/Object;

    check-cast v0, Lcom/android/internal/telephony/satellite/SatelliteController$ProvisionSatelliteServiceArgument;

    .line 935
    iget-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteProvisionCallbacks:Ljava/util/concurrent/ConcurrentHashMap;

    iget v3, v0, Lcom/android/internal/telephony/satellite/SatelliteController$ProvisionSatelliteServiceArgument;->subId:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5fb

    .line 936
    iget-object v0, v0, Lcom/android/internal/telephony/satellite/SatelliteController$ProvisionSatelliteServiceArgument;->callback:Ljava/util/function/Consumer;

    .line 937
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 936
    invoke-interface {v0, v1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 938
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->notifyRequester(Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteControllerHandlerRequest;)V

    goto :goto_65b

    .line 941
    :cond_5fb
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteProvisionCallbacks:Ljava/util/concurrent/ConcurrentHashMap;

    iget v2, v0, Lcom/android/internal/telephony/satellite/SatelliteController$ProvisionSatelliteServiceArgument;->subId:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v3, v0, Lcom/android/internal/telephony/satellite/SatelliteController$ProvisionSatelliteServiceArgument;->callback:Ljava/util/function/Consumer;

    invoke-virtual {v1, v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x8

    .line 942
    invoke-virtual {p0, v1, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    .line 944
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mProvisionMetricsStats:Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;

    invoke-virtual {v1}, Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;->setProvisioningStartTime()V

    .line 945
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteModemInterface:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    iget-object v1, v0, Lcom/android/internal/telephony/satellite/SatelliteController$ProvisionSatelliteServiceArgument;->token:Ljava/lang/String;

    iget-object v0, v0, Lcom/android/internal/telephony/satellite/SatelliteController$ProvisionSatelliteServiceArgument;->provisionData:[B

    invoke-virtual {p0, v1, v0, p1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->provisionSatelliteService(Ljava/lang/String;[BLandroid/os/Message;)V

    goto :goto_65b

    .line 923
    :pswitch_61d
    iget-object p0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p0, Landroid/os/AsyncResult;

    .line 924
    iget-object p1, p0, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast p1, Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteControllerHandlerRequest;

    .line 925
    const-string v0, "stopSatelliteTransmissionUpdates"

    invoke-static {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->getSatelliteError(Landroid/os/AsyncResult;Ljava/lang/String;)I

    move-result p0

    .line 927
    iget-object p1, p1, Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteControllerHandlerRequest;->argument:Ljava/lang/Object;

    check-cast p1, Ljava/util/function/Consumer;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p1, p0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    goto :goto_65b

    .line 915
    :pswitch_637
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteControllerHandlerRequest;

    const/4 v0, 0x4

    .line 917
    invoke-virtual {p0, v0, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    .line 918
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mPointingAppController:Lcom/android/internal/telephony/satellite/PointingAppController;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/satellite/PointingAppController;->stopSatelliteTransmissionUpdates(Landroid/os/Message;)V

    goto :goto_65b

    .line 910
    :pswitch_646
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/AsyncResult;

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->handleStartSatelliteTransmissionUpdatesDone(Landroid/os/AsyncResult;)V

    goto :goto_65b

    .line 902
    :pswitch_64e
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteControllerHandlerRequest;

    .line 904
    invoke-virtual {p0, v2, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    .line 905
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mPointingAppController:Lcom/android/internal/telephony/satellite/PointingAppController;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/satellite/PointingAppController;->startSatelliteTransmissionUpdates(Landroid/os/Message;)V

    :cond_65b
    :goto_65b
    return-void

    :pswitch_data_65c
    .packed-switch 0x1
        :pswitch_64e
        :pswitch_646
        :pswitch_637
        :pswitch_61d
        :pswitch_10
        :pswitch_10
        :pswitch_5d8
        :pswitch_5be
        :pswitch_59e
        :pswitch_587
        :pswitch_57e
        :pswitch_41e
        :pswitch_40f
        :pswitch_3cc
        :pswitch_3bb
        :pswitch_370
        :pswitch_35f
        :pswitch_318
        :pswitch_10
        :pswitch_10
        :pswitch_307
        :pswitch_2d5
        :pswitch_26e
        :pswitch_25d
        :pswitch_254
        :pswitch_23a
        :pswitch_228
        :pswitch_20e
        :pswitch_209
        :pswitch_1fb
        :pswitch_1a5
        :pswitch_18f
        :pswitch_11c
        :pswitch_106
        :pswitch_f5
        :pswitch_83
        :pswitch_7e
        :pswitch_68
        :pswitch_5f
        :pswitch_55
        :pswitch_3b
        :pswitch_2a
    .end packed-switch
.end method

.method protected blacklist initializeSatelliteModeRadios()V
    .registers 8
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PRIVATE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    .line 624
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mContentResolver:Landroid/content/ContentResolver;

    if-eqz v0, :cond_176

    .line 625
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 627
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mRadioStateLock:Ljava/lang/Object;

    monitor-enter v1

    const/4 v2, 0x0

    .line 629
    :try_start_d
    iput-boolean v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mDisableBTOnSatelliteEnabled:Z

    .line 630
    iput-boolean v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mDisableNFCOnSatelliteEnabled:Z

    .line 631
    iput-boolean v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mDisableWifiOnSatelliteEnabled:Z

    .line 632
    iput-boolean v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mDisableUWBOnSatelliteEnabled:Z

    .line 634
    iput-boolean v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mBTStateEnabled:Z

    .line 635
    iput-boolean v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mNfcStateEnabled:Z

    .line 636
    iput-boolean v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mWifiStateEnabled:Z

    .line 637
    iput-boolean v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mUwbStateEnabled:Z

    .line 640
    iget-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mContentResolver:Landroid/content/ContentResolver;

    const-string v3, "satellite_mode_radios"

    invoke-static {v2, v3}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_31

    .line 643
    const-string v0, "initializeSatelliteModeRadios: satelliteModeRadios is null"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->ploge(Ljava/lang/String;)V

    .line 644
    monitor-exit v1

    return-void

    :catchall_2e
    move-exception p0

    goto/16 :goto_174

    .line 646
    :cond_31
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Radios To be checked when satellite is on: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 648
    const-string v3, "bluetooth"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_61

    .line 649
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v3

    if-eqz v3, :cond_61

    .line 651
    iput-boolean v4, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mDisableBTOnSatelliteEnabled:Z

    .line 652
    invoke-virtual {v3}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v3

    iput-boolean v3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mBTStateEnabled:Z

    .line 653
    const-string v3, "android.bluetooth.adapter.action.STATE_CHANGED"

    invoke-virtual {v0, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 657
    :cond_61
    const-string v3, "nfc"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_8c

    .line 658
    iget-object v3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    if-eqz v3, :cond_7c

    .line 661
    iget-object v3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Landroid/nfc/NfcAdapter;->getDefaultAdapter(Landroid/content/Context;)Landroid/nfc/NfcAdapter;

    move-result-object v3

    goto :goto_7d

    :cond_7c
    const/4 v3, 0x0

    :goto_7d
    if-eqz v3, :cond_8c

    .line 664
    iput-boolean v4, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mDisableNFCOnSatelliteEnabled:Z

    .line 665
    invoke-virtual {v3}, Landroid/nfc/NfcAdapter;->isEnabled()Z

    move-result v3

    iput-boolean v3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mNfcStateEnabled:Z

    .line 666
    const-string v3, "android.nfc.action.ADAPTER_STATE_CHANGED"

    invoke-virtual {v0, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 670
    :cond_8c
    const-string v3, "wifi"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_ad

    .line 671
    iget-object v3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mContext:Landroid/content/Context;

    const-class v5, Landroid/net/wifi/WifiManager;

    invoke-virtual {v3, v5}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/wifi/WifiManager;

    if-eqz v3, :cond_ad

    .line 673
    iput-boolean v4, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mDisableWifiOnSatelliteEnabled:Z

    .line 674
    invoke-virtual {v3}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result v3

    iput-boolean v3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mWifiStateEnabled:Z

    .line 675
    const-string v3, "android.net.wifi.WIFI_STATE_CHANGED"

    invoke-virtual {v0, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
    :try_end_ad
    .catchall {:try_start_d .. :try_end_ad} :catchall_2e

    .line 681
    :cond_ad
    :try_start_ad
    iget-object v3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mContext:Landroid/content/Context;

    iget-object v5, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mBTWifiNFCSateReceiver:Lcom/android/internal/telephony/satellite/SatelliteController$BTWifiNFCStateReceiver;

    invoke-virtual {v3, v5}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_b4
    .catch Ljava/lang/IllegalArgumentException; {:try_start_ad .. :try_end_b4} :catch_b5
    .catchall {:try_start_ad .. :try_end_b4} :catchall_2e

    goto :goto_ca

    :catch_b5
    move-exception v3

    .line 683
    :try_start_b6
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "initializeSatelliteModeRadios: unregisterReceiver, e="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 685
    :goto_ca
    iget-object v3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mContext:Landroid/content/Context;

    iget-object v5, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mBTWifiNFCSateReceiver:Lcom/android/internal/telephony/satellite/SatelliteController$BTWifiNFCStateReceiver;

    invoke-virtual {v3, v5, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 687
    const-string v0, "uwb"

    invoke-virtual {v2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_10a

    .line 688
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mContext:Landroid/content/Context;

    const-class v2, Landroid/uwb/UwbManager;

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/uwb/UwbManager;

    if-eqz v0, :cond_10a

    .line 690
    iput-boolean v4, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mDisableUWBOnSatelliteEnabled:Z

    .line 691
    invoke-virtual {v0}, Landroid/uwb/UwbManager;->isUwbEnabled()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mUwbStateEnabled:Z

    .line 692
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2
    :try_end_f1
    .catchall {:try_start_b6 .. :try_end_f1} :catchall_2e

    .line 695
    :try_start_f1
    iget-object v4, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mUwbAdapterStateCallback:Lcom/android/internal/telephony/satellite/SatelliteController$UwbAdapterStateCallback;

    invoke-virtual {v0, v4}, Landroid/uwb/UwbManager;->unregisterAdapterStateCallback(Landroid/uwb/UwbManager$AdapterStateCallback;)V

    .line 696
    iget-object v4, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v4

    iget-object v5, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mUwbAdapterStateCallback:Lcom/android/internal/telephony/satellite/SatelliteController$UwbAdapterStateCallback;

    invoke-virtual {v0, v4, v5}, Landroid/uwb/UwbManager;->registerAdapterStateCallback(Ljava/util/concurrent/Executor;Landroid/uwb/UwbManager$AdapterStateCallback;)V
    :try_end_101
    .catchall {:try_start_f1 .. :try_end_101} :catchall_105

    .line 699
    :try_start_101
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    goto :goto_10a

    :catchall_105
    move-exception p0

    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 700
    throw p0

    .line 704
    :cond_10a
    :goto_10a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mDisableBTOnSatelliteEnabled: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mDisableBTOnSatelliteEnabled:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " mDisableNFCOnSatelliteEnabled: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mDisableNFCOnSatelliteEnabled:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " mDisableWifiOnSatelliteEnabled: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mDisableWifiOnSatelliteEnabled:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " mDisableUWBOnSatelliteEnabled: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mDisableUWBOnSatelliteEnabled:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 709
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mBTStateEnabled: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mBTStateEnabled:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " mNfcStateEnabled: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mNfcStateEnabled:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " mWifiStateEnabled: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mWifiStateEnabled:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " mUwbStateEnabled: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mUwbStateEnabled:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 713
    monitor-exit v1

    goto :goto_176

    :goto_174
    monitor-exit v1
    :try_end_175
    .catchall {:try_start_101 .. :try_end_175} :catchall_2e

    throw p0

    :cond_176
    :goto_176
    return-void
.end method

.method public blacklist isDemoModeEnabled()Z
    .registers 2

    .line 1668
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->oemEnabledSatelliteFlag()Z

    move-result v0

    if-nez v0, :cond_f

    .line 1669
    const-string v0, "isDemoModeEnabled: oemEnabledSatelliteFlag is disabled"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    .line 1672
    :cond_f
    iget-boolean p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsDemoModeEnabled:Z

    return p0
.end method

.method public blacklist isInEmergencyMode()Z
    .registers 8

    .line 5014
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 5015
    :try_start_3
    iget-wide v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mLastEmergencyCallTime:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0

    return v2

    :catchall_e
    move-exception p0

    goto :goto_27

    .line 5017
    :cond_10
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->getElapsedRealtime()J

    move-result-wide v3

    .line 5018
    iget-wide v5, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mLastEmergencyCallTime:J

    sub-long/2addr v3, v5

    iget-wide v5, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteEmergencyModeDurationMillis:J

    cmp-long v1, v3, v5

    if-gtz v1, :cond_25

    .line 5019
    const-string v1, "Satellite is in emergency mode"

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 5020
    monitor-exit v0

    const/4 p0, 0x1

    return p0

    .line 5022
    :cond_25
    monitor-exit v0

    return v2

    .line 5023
    :goto_27
    monitor-exit v0
    :try_end_28
    .catchall {:try_start_3 .. :try_end_28} :catchall_e

    throw p0
.end method

.method public blacklist isInSatelliteModeForCarrierRoaming(Lcom/android/internal/telephony/Phone;)Z
    .registers 12
    .param p1    # Lcom/android/internal/telephony/Phone;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 2890
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->carrierEnabledSatelliteFlag()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_f

    .line 2891
    const-string p0, "isInSatelliteModeForCarrierRoaming: carrierEnabledSatelliteFlag is disabled"

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->logd(Ljava/lang/String;)V

    return v1

    :cond_f
    if-nez p1, :cond_12

    return v1

    .line 2899
    :cond_12
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v0

    .line 2900
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->isSatelliteSupportedViaCarrier(I)Z

    move-result v2

    if-nez v2, :cond_1d

    return v1

    .line 2904
    :cond_1d
    invoke-interface {p1}, Lcom/android/internal/telephony/PhoneInternalInterface;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object p1

    if-nez p1, :cond_24

    return v1

    .line 2909
    :cond_24
    invoke-virtual {p1}, Landroid/telephony/ServiceState;->isUsingNonTerrestrialNetwork()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_2c

    return v3

    .line 2913
    :cond_2c
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->getWwanIsInService(Landroid/telephony/ServiceState;)Z

    move-result p1

    if-eqz p1, :cond_36

    .line 2915
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->resetCarrierRoamingSatelliteModeParams(I)V

    return v1

    .line 2919
    :cond_36
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteConnectedLock:Ljava/lang/Object;

    monitor-enter p1

    .line 2920
    :try_start_39
    iget-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mLastSatelliteDisconnectedTimesMillis:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    .line 2922
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->getSatelliteConnectionHysteresisTimeMillis(I)J

    move-result-wide v4

    if-eqz v2, :cond_71

    .line 2924
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->getElapsedRealtime()J

    move-result-wide v6

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    sub-long/2addr v6, v8

    cmp-long v2, v6, v4

    if-gtz v2, :cond_71

    .line 2926
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "isInSatelliteModeForCarrierRoaming: subId:"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " is connected to satellite within hysteresis time"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->logd(Ljava/lang/String;)V

    .line 2928
    monitor-exit p1

    return v3

    :catchall_6f
    move-exception p0

    goto :goto_76

    .line 2930
    :cond_71
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->resetCarrierRoamingSatelliteModeParams(I)V

    .line 2931
    monitor-exit p1

    return v1

    .line 2933
    :goto_76
    monitor-exit p1
    :try_end_77
    .catchall {:try_start_39 .. :try_end_77} :catchall_6f

    throw p0
.end method

.method public blacklist isSatelliteAttachRequired()Z
    .registers 5

    .line 2777
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->oemEnabledSatelliteFlag()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_f

    .line 2778
    const-string v0, "isSatelliteAttachRequired: oemEnabledSatelliteFlag is disabled"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    return v1

    .line 2782
    :cond_f
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteCapabilitiesLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2783
    :try_start_12
    iget-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteCapabilities:Landroid/telephony/satellite/SatelliteCapabilities;

    if-nez v2, :cond_1f

    .line 2784
    const-string v2, "isSatelliteAttachRequired: mSatelliteCapabilities is null"

    invoke-direct {p0, v2}, Lcom/android/internal/telephony/satellite/SatelliteController;->ploge(Ljava/lang/String;)V

    .line 2785
    monitor-exit v0

    return v1

    :catchall_1d
    move-exception p0

    goto :goto_32

    .line 2787
    :cond_1f
    invoke-virtual {v2}, Landroid/telephony/satellite/SatelliteCapabilities;->getSupportedRadioTechnologies()Ljava/util/Set;

    move-result-object p0

    const/4 v2, 0x1

    .line 2788
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 2787
    invoke-interface {p0, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_30

    .line 2789
    monitor-exit v0

    return v2

    .line 2791
    :cond_30
    monitor-exit v0

    return v1

    .line 2792
    :goto_32
    monitor-exit v0
    :try_end_33
    .catchall {:try_start_12 .. :try_end_33} :catchall_1d

    throw p0
.end method

.method public blacklist isSatelliteBeingEnabled()Z
    .registers 3

    .line 1631
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->oemEnabledSatelliteFlag()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_f

    .line 1632
    const-string v0, "isSatelliteBeingEnabled: oemEnabledSatelliteFlag is disabled"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    return v1

    .line 1636
    :cond_f
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteSessionController:Lcom/android/internal/telephony/satellite/SatelliteSessionController;

    if-eqz p0, :cond_18

    .line 1637
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->isInEnablingState()Z

    move-result p0

    return p0

    :cond_18
    return v1
.end method

.method public blacklist isSatelliteConnectedViaCarrierWithinHysteresisTime()Z
    .registers 8

    .line 2862
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->carrierEnabledSatelliteFlag()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_f

    .line 2863
    const-string p0, "isSatelliteConnectedViaCarrierWithinHysteresisTime: carrierEnabledSatelliteFlag is disabled"

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->logd(Ljava/lang/String;)V

    return v1

    .line 2867
    :cond_f
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->isUsingNonTerrestrialNetworkViaCarrier()Landroid/util/Pair;

    move-result-object v0

    iget-object v0, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_1f

    return v2

    .line 2870
    :cond_1f
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getPhones()[Lcom/android/internal/telephony/Phone;

    move-result-object v0

    array-length v3, v0

    move v4, v1

    :goto_25
    if-ge v4, v3, :cond_50

    aget-object v5, v0, v4

    .line 2871
    invoke-virtual {p0, v5}, Lcom/android/internal/telephony/satellite/SatelliteController;->isInSatelliteModeForCarrierRoaming(Lcom/android/internal/telephony/Phone;)Z

    move-result v6

    if-eqz v6, :cond_4d

    .line 2872
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "isSatelliteConnectedViaCarrierWithinHysteresisTime: subId:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2873
    invoke-virtual {v5}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " is connected to satellite within hysteresis time"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 2872
    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->logd(Ljava/lang/String;)V

    return v2

    :cond_4d
    add-int/lit8 v4, v4, 0x1

    goto :goto_25

    :cond_50
    return v1
.end method

.method public blacklist isSatelliteEmergencyMessagingSupportedViaCarrier()Z
    .registers 6

    .line 2817
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->carrierEnabledSatelliteFlag()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_f

    .line 2818
    const-string p0, "isSatelliteEmergencyMessagingSupportedViaCarrier: carrierEnabledSatelliteFlag is disabled"

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->logd(Ljava/lang/String;)V

    return v1

    .line 2822
    :cond_f
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getPhones()[Lcom/android/internal/telephony/Phone;

    move-result-object v0

    array-length v2, v0

    move v3, v1

    :goto_15
    if-ge v3, v2, :cond_28

    aget-object v4, v0, v3

    .line 2823
    invoke-virtual {v4}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v4

    invoke-direct {p0, v4}, Lcom/android/internal/telephony/satellite/SatelliteController;->isSatelliteEmergencyMessagingSupportedViaCarrier(I)Z

    move-result v4

    if-eqz v4, :cond_25

    const/4 p0, 0x1

    return p0

    :cond_25
    add-int/lit8 v3, v3, 0x1

    goto :goto_15

    :cond_28
    return v1
.end method

.method public blacklist isSatelliteEnabled()Z
    .registers 3

    .line 1617
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->oemEnabledSatelliteFlag()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_f

    .line 1618
    const-string v0, "isSatelliteEnabled: oemEnabledSatelliteFlag is disabled"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    return v1

    .line 1621
    :cond_f
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteEnabled:Ljava/lang/Boolean;

    if-nez p0, :cond_14

    return v1

    .line 1622
    :cond_14
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public blacklist isSatelliteSupportedViaCarrier()Z
    .registers 6

    .line 2800
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->carrierEnabledSatelliteFlag()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_f

    .line 2801
    const-string p0, "isSatelliteSupportedViaCarrier: carrierEnabledSatelliteFlag is disabled"

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->logd(Ljava/lang/String;)V

    return v1

    .line 2804
    :cond_f
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getPhones()[Lcom/android/internal/telephony/Phone;

    move-result-object v0

    array-length v2, v0

    move v3, v1

    :goto_15
    if-ge v3, v2, :cond_28

    aget-object v4, v0, v3

    .line 2805
    invoke-virtual {v4}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v4

    invoke-direct {p0, v4}, Lcom/android/internal/telephony/satellite/SatelliteController;->isSatelliteSupportedViaCarrier(I)Z

    move-result v4

    if-eqz v4, :cond_25

    const/4 p0, 0x1

    return p0

    :cond_25
    add-int/lit8 v3, v3, 0x1

    goto :goto_15

    :cond_28
    return v1
.end method

.method public blacklist isSatelliteSupportedViaOem()Z
    .registers 3

    .line 2696
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->oemEnabledSatelliteFlag()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_f

    .line 2697
    const-string v0, "isSatelliteSupported: oemEnabledSatelliteFlag is disabled"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    return v1

    .line 2700
    :cond_f
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->isSatelliteSupportedViaOemInternal()Ljava/lang/Boolean;

    move-result-object p0

    if-eqz p0, :cond_19

    .line 2701
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    :cond_19
    return v1
.end method

.method protected blacklist isSatelliteViaOemProvisioned()Ljava/lang/Boolean;
    .registers 3
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PACKAGE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    .line 3282
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteViaOemProvisionLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3283
    :try_start_3
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mOverriddenIsSatelliteViaOemProvisioned:Ljava/lang/Boolean;

    if-eqz v1, :cond_b

    .line 3284
    monitor-exit v0

    return-object v1

    :catchall_9
    move-exception p0

    goto :goto_1f

    .line 3287
    :cond_b
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteViaOemProvisioned:Ljava/lang/Boolean;

    if-eqz v1, :cond_11

    .line 3288
    monitor-exit v0

    return-object v1

    .line 3290
    :cond_11
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_9

    .line 3292
    new-instance v0, Lcom/android/internal/telephony/satellite/SatelliteController$9;

    invoke-direct {v0, p0, p0}, Lcom/android/internal/telephony/satellite/SatelliteController$9;-><init>(Lcom/android/internal/telephony/satellite/SatelliteController;Landroid/os/Handler;)V

    const v1, 0x7fffffff

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->requestIsSatelliteProvisioned(ILandroid/os/ResultReceiver;)V

    const/4 p0, 0x0

    return-object p0

    .line 3290
    :goto_1f
    :try_start_1f
    monitor-exit v0
    :try_end_20
    .catchall {:try_start_1f .. :try_end_20} :catchall_9

    throw p0
.end method

.method public blacklist onCellularRadioPowerOffRequested()V
    .registers 9

    .line 2672
    const-string v0, "onCellularRadioPowerOffRequested()"

    invoke-static {v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->logd(Ljava/lang/String;)V

    .line 2673
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->oemEnabledSatelliteFlag()Z

    move-result v0

    if-nez v0, :cond_13

    .line 2674
    const-string v0, "onCellularRadioPowerOffRequested: oemEnabledSatelliteFlag is disabled"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    return-void

    .line 2678
    :cond_13
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsRadioOnLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 2679
    :try_start_17
    iput-boolean v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsRadioOn:Z

    .line 2680
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_17 .. :try_end_1a} :catchall_2a

    .line 2681
    new-instance v7, Lcom/android/internal/telephony/satellite/SatelliteController$6;

    invoke-direct {v7, p0}, Lcom/android/internal/telephony/satellite/SatelliteController$6;-><init>(Lcom/android/internal/telephony/satellite/SatelliteController;)V

    const v3, 0x7fffffff

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, p0

    invoke-virtual/range {v2 .. v7}, Lcom/android/internal/telephony/satellite/SatelliteController;->requestSatelliteEnabled(IZZZLcom/android/internal/telephony/IIntegerConsumer;)V

    return-void

    :catchall_2a
    move-exception p0

    .line 2680
    :try_start_2b
    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_2b .. :try_end_2c} :catchall_2a

    throw p0
.end method

.method public blacklist onSatelliteEntitlementStatusUpdated(IZLjava/util/List;Ljava/util/List;Lcom/android/internal/telephony/IIntegerConsumer;)V
    .registers 10
    .param p3    # Ljava/util/List;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p4    # Ljava/util/List;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p5    # Lcom/android/internal/telephony/IIntegerConsumer;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IZ",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/android/internal/telephony/IIntegerConsumer;",
            ")V"
        }
    .end annotation

    .line 3048
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->carrierEnabledSatelliteFlag()Z

    move-result v0

    if-nez v0, :cond_e

    .line 3049
    const-string p0, "onSatelliteEntitlementStatusUpdated: carrierEnabledSatelliteFlag is not enabled"

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->logd(Ljava/lang/String;)V

    return-void

    :cond_e
    if-nez p5, :cond_15

    .line 3054
    new-instance p5, Lcom/android/internal/telephony/satellite/SatelliteController$7;

    invoke-direct {p5, p0}, Lcom/android/internal/telephony/satellite/SatelliteController$7;-><init>(Lcom/android/internal/telephony/satellite/SatelliteController;)V

    :cond_15
    if-nez p3, :cond_1c

    .line 3062
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    :cond_1c
    if-nez p4, :cond_23

    .line 3065
    new-instance p4, Ljava/util/ArrayList;

    invoke-direct {p4}, Ljava/util/ArrayList;-><init>()V

    .line 3067
    :cond_23
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onSatelliteEntitlementStatusUpdated subId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", entitlementEnabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", allowedPlmnList=["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ","

    .line 3069
    invoke-static {v1, p3}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "], barredPlmnList=["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ","

    .line 3070
    invoke-static {v1, p4}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3067
    invoke-static {v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->logd(Ljava/lang/String;)V

    .line 3072
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSupportedSatelliteServicesLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3073
    :try_start_63
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteEntitlementStatusPerCarrier:Landroid/util/SparseBooleanArray;

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v2}, Landroid/util/SparseBooleanArray;->get(IZ)Z

    move-result v1

    if-eq v1, p2, :cond_ac

    .line 3074
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "update the carrier satellite enabled to "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/internal/telephony/satellite/SatelliteController;->logd(Ljava/lang/String;)V

    .line 3075
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteEntitlementStatusPerCarrier:Landroid/util/SparseBooleanArray;

    invoke-virtual {v1, p1, p2}, Landroid/util/SparseBooleanArray;->put(IZ)V
    :try_end_85
    .catchall {:try_start_63 .. :try_end_85} :catchall_8e

    .line 3077
    :try_start_85
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    const-string v3, "satellite_entitlement_status"

    if-eqz p2, :cond_92

    .line 3078
    const-string p2, "1"

    goto :goto_94

    :catchall_8e
    move-exception p0

    goto :goto_ea

    :catch_90
    move-exception p2

    goto :goto_98

    :cond_92
    const-string p2, "0"

    .line 3077
    :goto_94
    invoke-virtual {v1, p1, v3, p2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->setSubscriptionProperty(ILjava/lang/String;Ljava/lang/String;)V
    :try_end_97
    .catch Ljava/lang/IllegalArgumentException; {:try_start_85 .. :try_end_97} :catch_90
    .catch Ljava/lang/SecurityException; {:try_start_85 .. :try_end_97} :catch_90
    .catchall {:try_start_85 .. :try_end_97} :catchall_8e

    goto :goto_ac

    .line 3080
    :goto_98
    :try_start_98
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onSatelliteEntitlementStatusUpdated: setSubscriptionProperty, e="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/android/internal/telephony/satellite/SatelliteController;->loge(Ljava/lang/String;)V

    .line 3084
    :cond_ac
    :goto_ac
    invoke-direct {p0, p3}, Lcom/android/internal/telephony/satellite/SatelliteController;->isValidPlmnList(Ljava/util/List;)Z

    move-result p2

    if-eqz p2, :cond_d3

    invoke-direct {p0, p4}, Lcom/android/internal/telephony/satellite/SatelliteController;->isValidPlmnList(Ljava/util/List;)Z

    move-result p2

    if-eqz p2, :cond_d3

    .line 3085
    iget-object p2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mMergedPlmnListPerCarrier:Landroid/util/SparseArray;

    invoke-virtual {p2, p1}, Landroid/util/SparseArray;->remove(I)V

    .line 3086
    iget-object p2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mEntitlementPlmnListPerCarrier:Landroid/util/SparseArray;

    invoke-virtual {p2, p1, p3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3087
    iget-object p2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mEntitlementBarredPlmnListPerCarrier:Landroid/util/SparseArray;

    invoke-virtual {p2, p1, p4}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3088
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->updatePlmnListPerCarrier(I)V

    .line 3089
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->configureSatellitePlmnForCarrier(I)V

    .line 3090
    iget-object p2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    invoke-virtual {p2, p1, p3}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->setSatelliteEntitlementPlmnList(ILjava/util/List;)V

    goto :goto_d8

    .line 3092
    :cond_d3
    const-string p2, "onSatelliteEntitlementStatusUpdated: either invalid allowedPlmnList or invalid barredPlmnList"

    invoke-static {p2}, Lcom/android/internal/telephony/satellite/SatelliteController;->loge(Ljava/lang/String;)V

    .line 3096
    :goto_d8
    iget-object p2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteEntitlementStatusPerCarrier:Landroid/util/SparseBooleanArray;

    invoke-virtual {p2, p1, v2}, Landroid/util/SparseBooleanArray;->get(IZ)Z

    move-result p2

    const/4 p3, 0x2

    if-eqz p2, :cond_e5

    .line 3097
    invoke-virtual {p0, p1, p3, p5}, Lcom/android/internal/telephony/satellite/SatelliteController;->removeAttachRestrictionForCarrier(IILcom/android/internal/telephony/IIntegerConsumer;)V

    goto :goto_e8

    .line 3100
    :cond_e5
    invoke-virtual {p0, p1, p3, p5}, Lcom/android/internal/telephony/satellite/SatelliteController;->addAttachRestrictionForCarrier(IILcom/android/internal/telephony/IIntegerConsumer;)V

    .line 3103
    :goto_e8
    monitor-exit v0

    return-void

    :goto_ea
    monitor-exit v0
    :try_end_eb
    .catchall {:try_start_98 .. :try_end_eb} :catchall_8e

    throw p0
.end method

.method public blacklist onSatelliteServiceConnected()V
    .registers 4
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PACKAGE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    .line 2641
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->oemEnabledSatelliteFlag()Z

    move-result v0

    if-nez v0, :cond_e

    .line 2642
    const-string v0, "onSatelliteServiceConnected: oemEnabledSatelliteFlag is disabled"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    return-void

    .line 2645
    :cond_e
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteModemInterface:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    invoke-virtual {v0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->isSatelliteServiceSupported()Z

    move-result v0

    if-eqz v0, :cond_2f

    .line 2646
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteSupportedLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2647
    :try_start_19
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteSupported:Ljava/lang/Boolean;

    if-nez v1, :cond_2b

    .line 2648
    new-instance v1, Lcom/android/internal/telephony/satellite/SatelliteController$5;

    invoke-direct {v1, p0, p0}, Lcom/android/internal/telephony/satellite/SatelliteController$5;-><init>(Lcom/android/internal/telephony/satellite/SatelliteController;Landroid/os/Handler;)V

    const v2, 0x7fffffff

    .line 2656
    invoke-virtual {p0, v2, v1}, Lcom/android/internal/telephony/satellite/SatelliteController;->requestIsSatelliteSupported(ILandroid/os/ResultReceiver;)V

    goto :goto_2b

    :catchall_29
    move-exception p0

    goto :goto_2d

    .line 2659
    :cond_2b
    :goto_2b
    monitor-exit v0

    goto :goto_34

    :goto_2d
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_19 .. :try_end_2e} :catchall_29

    throw p0

    .line 2661
    :cond_2f
    const-string v0, "onSatelliteServiceConnected: Satellite vendor service is not supported. Ignored the event"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    :goto_34
    return-void
.end method

.method protected blacklist persistSatelliteAttachEnabledForCarrierSetting(I)Z
    .registers 8
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PRIVATE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    .line 4198
    const-string v0, "persistSatelliteAttachEnabledForCarrierSetting"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 4199
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_21

    .line 4200
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "persistSatelliteAttachEnabledForCarrierSetting: subId is not valid, subId="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->ploge(Ljava/lang/String;)V

    return v1

    .line 4205
    :cond_21
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteEnabledLock:Ljava/lang/Object;

    monitor-enter v0

    .line 4207
    :try_start_24
    iget-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    const-string v3, "satellite_attach_enabled_for_carrier"

    .line 4210
    iget-object v4, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteAttachRestrictionForCarrierArray:Ljava/util/Map;

    .line 4209
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Set;

    .line 4210
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_45

    .line 4211
    const-string v4, "0"

    goto :goto_47

    :catchall_41
    move-exception p0

    goto :goto_63

    :catch_43
    move-exception p1

    goto :goto_4d

    :cond_45
    const-string v4, "1"

    .line 4207
    :goto_47
    invoke-virtual {v2, p1, v3, v4}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->setSubscriptionProperty(ILjava/lang/String;Ljava/lang/String;)V
    :try_end_4a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_24 .. :try_end_4a} :catch_43
    .catch Ljava/lang/SecurityException; {:try_start_24 .. :try_end_4a} :catch_43
    .catchall {:try_start_24 .. :try_end_4a} :catchall_41

    .line 4216
    :try_start_4a
    monitor-exit v0

    const/4 p0, 0x1

    return p0

    .line 4213
    :goto_4d
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "persistSatelliteAttachEnabledForCarrierSetting, ex="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->ploge(Ljava/lang/String;)V

    .line 4214
    monitor-exit v0

    return v1

    .line 4216
    :goto_63
    monitor-exit v0
    :try_end_64
    .catchall {:try_start_4a .. :try_end_64} :catchall_41

    throw p0
.end method

.method public blacklist pollPendingDatagrams(ILcom/android/internal/telephony/IIntegerConsumer;)V
    .registers 4
    .param p2    # Lcom/android/internal/telephony/IIntegerConsumer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 2032
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/android/internal/telephony/data/AccessNetworksManager$QualifiedNetworksServiceCallback$$ExternalSyntheticLambda0;

    invoke-direct {v0, p2}, Lcom/android/internal/telephony/data/AccessNetworksManager$QualifiedNetworksServiceCallback$$ExternalSyntheticLambda0;-><init>(Lcom/android/internal/telephony/IIntegerConsumer;)V

    invoke-static {v0}, Lcom/android/internal/util/FunctionalUtils;->ignoreRemoteException(Lcom/android/internal/util/FunctionalUtils$RemoteExceptionIgnoringConsumer;)Ljava/util/function/Consumer;

    move-result-object p2

    const/4 v0, 0x1

    .line 2033
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->evaluateOemSatelliteRequestAllowed(Z)I

    move-result v0

    if-eqz v0, :cond_1b

    .line 2035
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p2, p0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void

    .line 2039
    :cond_1b
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mContext:Landroid/content/Context;

    invoke-static {p1, v0}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->getValidSatelliteSubId(ILandroid/content/Context;)I

    move-result p1

    .line 2040
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mDatagramController:Lcom/android/internal/telephony/satellite/DatagramController;

    invoke-virtual {p0, p1, p2}, Lcom/android/internal/telephony/satellite/DatagramController;->pollPendingSatelliteDatagrams(ILjava/util/function/Consumer;)V

    return-void
.end method

.method public blacklist provisionSatelliteService(ILjava/lang/String;[BLcom/android/internal/telephony/IIntegerConsumer;)Landroid/os/ICancellationSignal;
    .registers 9
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # [B
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4    # Lcom/android/internal/telephony/IIntegerConsumer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 1798
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/android/internal/telephony/data/AccessNetworksManager$QualifiedNetworksServiceCallback$$ExternalSyntheticLambda0;

    invoke-direct {v0, p4}, Lcom/android/internal/telephony/data/AccessNetworksManager$QualifiedNetworksServiceCallback$$ExternalSyntheticLambda0;-><init>(Lcom/android/internal/telephony/IIntegerConsumer;)V

    invoke-static {v0}, Lcom/android/internal/util/FunctionalUtils;->ignoreRemoteException(Lcom/android/internal/util/FunctionalUtils$RemoteExceptionIgnoringConsumer;)Ljava/util/function/Consumer;

    move-result-object p4

    const/4 v0, 0x0

    .line 1799
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->evaluateOemSatelliteRequestAllowed(Z)I

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1c

    .line 1801
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p4, p0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-object v2

    .line 1805
    :cond_1c
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mContext:Landroid/content/Context;

    invoke-static {p1, v1}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->getValidSatelliteSubId(ILandroid/content/Context;)I

    move-result p1

    .line 1806
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteProvisionCallbacks:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_38

    const/16 p0, 0xe

    .line 1807
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p4, p0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-object v2

    .line 1811
    :cond_38
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->isSatelliteViaOemProvisioned()Ljava/lang/Boolean;

    move-result-object v1

    if-eqz v1, :cond_4c

    .line 1812
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_4c

    .line 1813
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p4, p0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-object v2

    .line 1817
    :cond_4c
    new-instance v0, Lcom/android/internal/telephony/satellite/SatelliteController$ProvisionSatelliteServiceArgument;

    invoke-direct {v0, p2, p3, p4, p1}, Lcom/android/internal/telephony/satellite/SatelliteController$ProvisionSatelliteServiceArgument;-><init>(Ljava/lang/String;[BLjava/util/function/Consumer;I)V

    const/4 p4, 0x7

    invoke-direct {p0, p4, v0, v2}, Lcom/android/internal/telephony/satellite/SatelliteController;->sendRequestAsync(ILjava/lang/Object;Lcom/android/internal/telephony/Phone;)V

    .line 1821
    invoke-static {}, Landroid/os/CancellationSignal;->createTransport()Landroid/os/ICancellationSignal;

    move-result-object p4

    .line 1822
    invoke-static {p4}, Landroid/os/CancellationSignal;->fromTransport(Landroid/os/ICancellationSignal;)Landroid/os/CancellationSignal;

    move-result-object v0

    new-instance v1, Lcom/android/internal/telephony/satellite/SatelliteController$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, p2, p3, p1}, Lcom/android/internal/telephony/satellite/SatelliteController$$ExternalSyntheticLambda7;-><init>(Lcom/android/internal/telephony/satellite/SatelliteController;Ljava/lang/String;[BI)V

    invoke-virtual {v0, v1}, Landroid/os/CancellationSignal;->setOnCancelListener(Landroid/os/CancellationSignal$OnCancelListener;)V

    return-object p4
.end method

.method public blacklist registerForCapabilitiesChanged(ILandroid/telephony/satellite/ISatelliteCapabilitiesCallback;)I
    .registers 3
    .param p2    # Landroid/telephony/satellite/ISatelliteCapabilitiesCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    const/4 p1, 0x1

    .line 2317
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->evaluateOemSatelliteRequestAllowed(Z)I

    move-result p1

    if-eqz p1, :cond_8

    return p1

    .line 2320
    :cond_8
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteCapabilitiesChangedListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-interface {p2}, Landroid/telephony/satellite/ISatelliteCapabilitiesCallback;->asBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p0, 0x0

    return p0
.end method

.method public blacklist registerForConfigUpdateChanged(Landroid/os/Handler;ILjava/lang/Object;)V
    .registers 5

    .line 589
    new-instance v0, Lcom/android/internal/telephony/Registrant;

    invoke-direct {v0, p1, p2, p3}, Lcom/android/internal/telephony/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 590
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteConfigUpdateChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/RegistrantList;->add(Lcom/android/internal/telephony/Registrant;)V

    return-void
.end method

.method public blacklist registerForIncomingDatagram(ILandroid/telephony/satellite/ISatelliteDatagramCallback;)I
    .registers 5
    .param p2    # Landroid/telephony/satellite/ISatelliteDatagramCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1988
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->oemEnabledSatelliteFlag()Z

    move-result v0

    const/16 v1, 0x14

    if-nez v0, :cond_10

    .line 1989
    const-string p1, "registerForIncomingDatagram: oemEnabledSatelliteFlag is disabled"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    return v1

    .line 1992
    :cond_10
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteModemInterface:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    invoke-virtual {v0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->isSatelliteServiceSupported()Z

    move-result v0

    if-nez v0, :cond_19

    return v1

    .line 1995
    :cond_19
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "registerForIncomingDatagram: callback="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 1996
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mDatagramController:Lcom/android/internal/telephony/satellite/DatagramController;

    invoke-virtual {p0, p1, p2}, Lcom/android/internal/telephony/satellite/DatagramController;->registerForSatelliteDatagram(ILandroid/telephony/satellite/ISatelliteDatagramCallback;)I

    move-result p0

    return p0
.end method

.method public blacklist registerForNtnSignalStrengthChanged(ILandroid/telephony/satellite/INtnSignalStrengthCallback;)V
    .registers 5
    .param p2    # Landroid/telephony/satellite/INtnSignalStrengthCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const/4 p1, 0x1

    .line 2269
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->evaluateOemSatelliteRequestAllowed(Z)I

    move-result p1

    if-nez p1, :cond_4a

    .line 2271
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mNtnSignalStrengthChangedListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-interface {p2}, Landroid/telephony/satellite/INtnSignalStrengthCallback;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-virtual {p1, v0, p2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2272
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mNtnSignalsStrengthLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2274
    :try_start_13
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mNtnSignalStrength:Landroid/telephony/satellite/NtnSignalStrength;

    invoke-interface {p2, p1}, Landroid/telephony/satellite/INtnSignalStrengthCallback;->onNtnSignalStrengthChanged(Landroid/telephony/satellite/NtnSignalStrength;)V

    .line 2275
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "registerForNtnSignalStrengthChanged: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mNtnSignalStrength:Landroid/telephony/satellite/NtnSignalStrength;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_13 .. :try_end_2e} :catch_31
    .catchall {:try_start_13 .. :try_end_2e} :catchall_2f

    goto :goto_46

    :catchall_2f
    move-exception p0

    goto :goto_48

    :catch_31
    move-exception p1

    .line 2277
    :try_start_32
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "registerForNtnSignalStrengthChanged: RemoteException ex="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->ploge(Ljava/lang/String;)V

    .line 2280
    :goto_46
    monitor-exit v0

    return-void

    :goto_48
    monitor-exit v0
    :try_end_49
    .catchall {:try_start_32 .. :try_end_49} :catchall_2f

    throw p0

    .line 2282
    :cond_4a
    new-instance p0, Landroid/os/RemoteException;

    new-instance p2, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "registration fails: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, p2}, Landroid/os/RemoteException;-><init>(Ljava/lang/Throwable;)V

    throw p0
.end method

.method public blacklist registerForSatelliteModemStateChanged(ILandroid/telephony/satellite/ISatelliteModemStateCallback;)I
    .registers 3
    .param p2    # Landroid/telephony/satellite/ISatelliteModemStateCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1942
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {p1}, Lcom/android/internal/telephony/flags/FeatureFlags;->oemEnabledSatelliteFlag()Z

    move-result p1

    if-nez p1, :cond_10

    .line 1943
    const-string p1, "registerForSatelliteModemStateChanged: oemEnabledSatelliteFlag is disabled"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    const/16 p0, 0x14

    return p0

    .line 1946
    :cond_10
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteSessionController:Lcom/android/internal/telephony/satellite/SatelliteSessionController;

    if-eqz p1, :cond_19

    .line 1947
    invoke-virtual {p1, p2}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->registerForSatelliteModemStateChanged(Landroid/telephony/satellite/ISatelliteModemStateCallback;)V

    const/4 p0, 0x0

    return p0

    .line 1949
    :cond_19
    const-string p1, "registerForSatelliteModemStateChanged: mSatelliteSessionController is not initialized yet"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->ploge(Ljava/lang/String;)V

    const/4 p0, 0x6

    return p0
.end method

.method public blacklist registerForSatelliteProvisionStateChanged(ILandroid/telephony/satellite/ISatelliteProvisionStateCallback;)I
    .registers 4
    .param p2    # Landroid/telephony/satellite/ISatelliteProvisionStateCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    const/4 p1, 0x0

    .line 1877
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->evaluateOemSatelliteRequestAllowed(Z)I

    move-result v0

    if-eqz v0, :cond_8

    return v0

    .line 1882
    :cond_8
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteProvisionStateChangedListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-interface {p2}, Landroid/telephony/satellite/ISatelliteProvisionStateCallback;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-virtual {p0, v0, p2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return p1
.end method

.method public blacklist registerForSatelliteSupportedStateChanged(ILandroid/telephony/satellite/ISatelliteSupportedStateCallback;)I
    .registers 3
    .param p2    # Landroid/telephony/satellite/ISatelliteSupportedStateCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 2353
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {p1}, Lcom/android/internal/telephony/flags/FeatureFlags;->oemEnabledSatelliteFlag()Z

    move-result p1

    if-nez p1, :cond_10

    .line 2354
    const-string p1, "registerForSatelliteSupportedStateChanged: oemEnabledSatelliteFlag is disabled"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    const/16 p0, 0xb

    return p0

    .line 2358
    :cond_10
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteSupportedStateChangedListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-interface {p2}, Landroid/telephony/satellite/ISatelliteSupportedStateCallback;->asBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p0, 0x0

    return p0
.end method

.method public blacklist registerIccRefresh(Landroid/os/Handler;I)V
    .registers 7

    .line 3017
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getPhones()[Lcom/android/internal/telephony/Phone;

    move-result-object p0

    array-length v0, p0

    const/4 v1, 0x0

    :goto_6
    if-ge v1, v0, :cond_13

    aget-object v2, p0, v1

    .line 3018
    iget-object v2, v2, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    const/4 v3, 0x0

    .line 3019
    invoke-interface {v2, p1, p2, v3}, Lcom/android/internal/telephony/CommandsInterface;->registerForIccRefresh(Landroid/os/Handler;ILjava/lang/Object;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_13
    return-void
.end method

.method public blacklist removeAttachRestrictionForCarrier(IILcom/android/internal/telephony/IIntegerConsumer;)V
    .registers 8
    .param p3    # Lcom/android/internal/telephony/IIntegerConsumer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 2172
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/android/internal/telephony/data/AccessNetworksManager$QualifiedNetworksServiceCallback$$ExternalSyntheticLambda0;

    invoke-direct {v0, p3}, Lcom/android/internal/telephony/data/AccessNetworksManager$QualifiedNetworksServiceCallback$$ExternalSyntheticLambda0;-><init>(Lcom/android/internal/telephony/IIntegerConsumer;)V

    invoke-static {v0}, Lcom/android/internal/util/FunctionalUtils;->ignoreRemoteException(Lcom/android/internal/util/FunctionalUtils$RemoteExceptionIgnoringConsumer;)Ljava/util/function/Consumer;

    move-result-object p3

    .line 2173
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->carrierEnabledSatelliteFlag()Z

    move-result v0

    if-nez v0, :cond_23

    const/16 p0, 0xb

    .line 2174
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p3, p0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 2175
    const-string p0, "removeAttachRestrictionForCarrier: carrierEnabledSatelliteFlag is disabled"

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->logd(Ljava/lang/String;)V

    return-void

    .line 2180
    :cond_23
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteEnabledLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2181
    :try_start_26
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteAttachRestrictionForCarrierArray:Ljava/util/Map;

    .line 2182
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v3

    .line 2181
    invoke-interface {v1, v2, v3}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    .line 2182
    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_78

    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteAttachRestrictionForCarrierArray:Ljava/util/Map;

    .line 2183
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_53

    goto :goto_78

    .line 2187
    :cond_53
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteAttachRestrictionForCarrierArray:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 2188
    monitor-exit v0
    :try_end_67
    .catchall {:try_start_26 .. :try_end_67} :catchall_76

    .line 2189
    new-instance v0, Lcom/android/internal/telephony/satellite/SatelliteController$RequestHandleSatelliteAttachRestrictionForCarrierArgument;

    invoke-direct {v0, p1, p2, p3}, Lcom/android/internal/telephony/satellite/SatelliteController$RequestHandleSatelliteAttachRestrictionForCarrierArgument;-><init>(IILjava/util/function/Consumer;)V

    const/16 p2, 0x1e

    .line 2193
    invoke-static {p1}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object p1

    .line 2192
    invoke-direct {p0, p2, v0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->sendRequestAsync(ILjava/lang/Object;Lcom/android/internal/telephony/Phone;)V

    return-void

    :catchall_76
    move-exception p0

    goto :goto_82

    :cond_78
    :goto_78
    const/4 p0, 0x0

    .line 2184
    :try_start_79
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p3, p0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 2185
    monitor-exit v0

    return-void

    .line 2188
    :goto_82
    monitor-exit v0
    :try_end_83
    .catchall {:try_start_79 .. :try_end_83} :catchall_76

    throw p0
.end method

.method public blacklist requestIsDemoModeEnabled(ILandroid/os/ResultReceiver;)V
    .registers 4
    .param p2    # Landroid/os/ResultReceiver;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    const/4 p1, 0x1

    .line 1651
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->evaluateOemSatelliteRequestAllowed(Z)I

    move-result p1

    if-eqz p1, :cond_c

    const/4 p0, 0x0

    .line 1653
    invoke-virtual {p2, p1, p0}, Landroid/os/ResultReceiver;->send(ILandroid/os/Bundle;)V

    return-void

    .line 1657
    :cond_c
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    .line 1658
    const-string v0, "demo_mode_enabled"

    iget-boolean p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsDemoModeEnabled:Z

    invoke-virtual {p1, v0, p0}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    const/4 p0, 0x0

    .line 1659
    invoke-virtual {p2, p0, p1}, Landroid/os/ResultReceiver;->send(ILandroid/os/Bundle;)V

    return-void
.end method

.method public blacklist requestIsSatelliteEnabled(ILandroid/os/ResultReceiver;)V
    .registers 6
    .param p2    # Landroid/os/ResultReceiver;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    const/4 p1, 0x0

    .line 1591
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->evaluateOemSatelliteRequestAllowed(Z)I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    .line 1593
    invoke-virtual {p2, v0, v1}, Landroid/os/ResultReceiver;->send(ILandroid/os/Bundle;)V

    return-void

    .line 1597
    :cond_c
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteEnabledLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1598
    :try_start_f
    iget-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteEnabled:Ljava/lang/Boolean;

    if-eqz v2, :cond_2a

    .line 1600
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 1601
    const-string v2, "satellite_enabled"

    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteEnabled:Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    invoke-virtual {v1, v2, p0}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1602
    invoke-virtual {p2, p1, v1}, Landroid/os/ResultReceiver;->send(ILandroid/os/Bundle;)V

    .line 1603
    monitor-exit v0

    return-void

    :catchall_28
    move-exception p0

    goto :goto_31

    .line 1605
    :cond_2a
    monitor-exit v0
    :try_end_2b
    .catchall {:try_start_f .. :try_end_2b} :catchall_28

    const/16 p1, 0xd

    .line 1607
    invoke-direct {p0, p1, p2, v1}, Lcom/android/internal/telephony/satellite/SatelliteController;->sendRequestAsync(ILjava/lang/Object;Lcom/android/internal/telephony/Phone;)V

    return-void

    .line 1605
    :goto_31
    :try_start_31
    monitor-exit v0
    :try_end_32
    .catchall {:try_start_31 .. :try_end_32} :catchall_28

    throw p0
.end method

.method public blacklist requestIsSatelliteProvisioned(ILandroid/os/ResultReceiver;)V
    .registers 6
    .param p2    # Landroid/os/ResultReceiver;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    const/4 p1, 0x0

    .line 1913
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->evaluateOemSatelliteRequestAllowed(Z)I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    .line 1915
    invoke-virtual {p2, v0, v1}, Landroid/os/ResultReceiver;->send(ILandroid/os/Bundle;)V

    return-void

    .line 1919
    :cond_c
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteViaOemProvisionLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1920
    :try_start_f
    iget-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteViaOemProvisioned:Ljava/lang/Boolean;

    if-eqz v2, :cond_2a

    .line 1921
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 1922
    const-string v2, "satellite_provisioned"

    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteViaOemProvisioned:Ljava/lang/Boolean;

    .line 1923
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    .line 1922
    invoke-virtual {v1, v2, p0}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1924
    invoke-virtual {p2, p1, v1}, Landroid/os/ResultReceiver;->send(ILandroid/os/Bundle;)V

    .line 1925
    monitor-exit v0

    return-void

    :catchall_28
    move-exception p0

    goto :goto_31

    .line 1927
    :cond_2a
    monitor-exit v0
    :try_end_2b
    .catchall {:try_start_f .. :try_end_2b} :catchall_28

    const/16 p1, 0x18

    .line 1929
    invoke-direct {p0, p1, p2, v1}, Lcom/android/internal/telephony/satellite/SatelliteController;->sendRequestAsync(ILjava/lang/Object;Lcom/android/internal/telephony/Phone;)V

    return-void

    .line 1927
    :goto_31
    :try_start_31
    monitor-exit v0
    :try_end_32
    .catchall {:try_start_31 .. :try_end_32} :catchall_28

    throw p0
.end method

.method public blacklist requestIsSatelliteSupported(ILandroid/os/ResultReceiver;)V
    .registers 6
    .param p2    # Landroid/os/ResultReceiver;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1683
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->oemEnabledSatelliteFlag()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_14

    .line 1684
    const-string p1, "requestIsSatelliteSupported: oemEnabledSatelliteFlag is disabled"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    const/16 p0, 0x14

    .line 1685
    invoke-virtual {p2, p0, v1}, Landroid/os/ResultReceiver;->send(ILandroid/os/Bundle;)V

    return-void

    .line 1688
    :cond_14
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteSupportedLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1689
    :try_start_17
    iget-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteSupported:Ljava/lang/Boolean;

    if-eqz v2, :cond_38

    .line 1691
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 1692
    const-string v2, "satellite_supported"

    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteSupported:Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    invoke-virtual {v1, v2, p0}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1693
    const-string p0, "satellite_subscription_id"

    invoke-virtual {v1, p0, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const/4 p0, 0x0

    .line 1694
    invoke-virtual {p2, p0, v1}, Landroid/os/ResultReceiver;->send(ILandroid/os/Bundle;)V

    .line 1695
    monitor-exit v0

    return-void

    :catchall_36
    move-exception p0

    goto :goto_3f

    .line 1697
    :cond_38
    monitor-exit v0
    :try_end_39
    .catchall {:try_start_17 .. :try_end_39} :catchall_36

    const/16 p1, 0xf

    .line 1699
    invoke-direct {p0, p1, p2, v1}, Lcom/android/internal/telephony/satellite/SatelliteController;->sendRequestAsync(ILjava/lang/Object;Lcom/android/internal/telephony/Phone;)V

    return-void

    .line 1697
    :goto_3f
    :try_start_3f
    monitor-exit v0
    :try_end_40
    .catchall {:try_start_3f .. :try_end_40} :catchall_36

    throw p0
.end method

.method public blacklist requestNtnSignalStrength(ILandroid/os/ResultReceiver;)V
    .registers 5
    .param p2    # Landroid/os/ResultReceiver;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    const/4 p1, 0x1

    .line 2230
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->evaluateOemSatelliteRequestAllowed(Z)I

    move-result p1

    if-eqz p1, :cond_c

    const/4 p0, 0x0

    .line 2232
    invoke-virtual {p2, p1, p0}, Landroid/os/ResultReceiver;->send(ILandroid/os/Bundle;)V

    return-void

    .line 2238
    :cond_c
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mNtnSignalsStrengthLock:Ljava/lang/Object;

    monitor-enter p1

    .line 2239
    :try_start_f
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mNtnSignalStrength:Landroid/telephony/satellite/NtnSignalStrength;

    invoke-virtual {v0}, Landroid/telephony/satellite/NtnSignalStrength;->getLevel()I

    move-result v0

    if-eqz v0, :cond_2b

    .line 2240
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 2241
    const-string v1, "ntn_signal_strength"

    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mNtnSignalStrength:Landroid/telephony/satellite/NtnSignalStrength;

    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    const/4 p0, 0x0

    .line 2242
    invoke-virtual {p2, p0, v0}, Landroid/os/ResultReceiver;->send(ILandroid/os/Bundle;)V

    .line 2243
    monitor-exit p1

    return-void

    :catchall_29
    move-exception p0

    goto :goto_36

    .line 2245
    :cond_2b
    monitor-exit p1
    :try_end_2c
    .catchall {:try_start_f .. :try_end_2c} :catchall_29

    .line 2247
    invoke-static {}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object p1

    const/16 v0, 0x20

    .line 2248
    invoke-direct {p0, v0, p2, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->sendRequestAsync(ILjava/lang/Object;Lcom/android/internal/telephony/Phone;)V

    return-void

    .line 2245
    :goto_36
    :try_start_36
    monitor-exit p1
    :try_end_37
    .catchall {:try_start_36 .. :try_end_37} :catchall_29

    throw p0
.end method

.method public blacklist requestSatelliteCapabilities(ILandroid/os/ResultReceiver;)V
    .registers 6
    .param p2    # Landroid/os/ResultReceiver;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    const/4 p1, 0x0

    .line 1710
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->evaluateOemSatelliteRequestAllowed(Z)I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    .line 1712
    invoke-virtual {p2, v0, v1}, Landroid/os/ResultReceiver;->send(ILandroid/os/Bundle;)V

    return-void

    .line 1716
    :cond_c
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteCapabilitiesLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1717
    :try_start_f
    iget-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteCapabilities:Landroid/telephony/satellite/SatelliteCapabilities;

    if-eqz v2, :cond_26

    .line 1718
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 1719
    const-string v2, "satellite_capabilities"

    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteCapabilities:Landroid/telephony/satellite/SatelliteCapabilities;

    invoke-virtual {v1, v2, p0}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 1721
    invoke-virtual {p2, p1, v1}, Landroid/os/ResultReceiver;->send(ILandroid/os/Bundle;)V

    .line 1722
    monitor-exit v0

    return-void

    :catchall_24
    move-exception p0

    goto :goto_2d

    .line 1724
    :cond_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_f .. :try_end_27} :catchall_24

    const/16 p1, 0x11

    .line 1726
    invoke-direct {p0, p1, p2, v1}, Lcom/android/internal/telephony/satellite/SatelliteController;->sendRequestAsync(ILjava/lang/Object;Lcom/android/internal/telephony/Phone;)V

    return-void

    .line 1724
    :goto_2d
    :try_start_2d
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_2d .. :try_end_2e} :catchall_24

    throw p0
.end method

.method public blacklist requestSatelliteEnabled(IZZZLcom/android/internal/telephony/IIntegerConsumer;)V
    .registers 9
    .param p5    # Lcom/android/internal/telephony/IIntegerConsumer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1505
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "requestSatelliteEnabled subId: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " enableSatellite: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, " enableDemoMode: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, " isEmergency: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 1507
    invoke-static {p5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p1, Lcom/android/internal/telephony/data/AccessNetworksManager$QualifiedNetworksServiceCallback$$ExternalSyntheticLambda0;

    invoke-direct {p1, p5}, Lcom/android/internal/telephony/data/AccessNetworksManager$QualifiedNetworksServiceCallback$$ExternalSyntheticLambda0;-><init>(Lcom/android/internal/telephony/IIntegerConsumer;)V

    invoke-static {p1}, Lcom/android/internal/util/FunctionalUtils;->ignoreRemoteException(Lcom/android/internal/util/FunctionalUtils$RemoteExceptionIgnoringConsumer;)Ljava/util/function/Consumer;

    move-result-object p1

    const/4 p5, 0x1

    .line 1508
    invoke-direct {p0, p5}, Lcom/android/internal/telephony/satellite/SatelliteController;->evaluateOemSatelliteRequestAllowed(Z)I

    move-result v0

    if-eqz v0, :cond_43

    .line 1510
    invoke-direct {p0, v0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->sendErrorAndReportSessionMetrics(ILjava/util/function/Consumer;)V

    return-void

    :cond_43
    const/4 v0, 0x0

    if-eqz p2, :cond_5e

    .line 1515
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsRadioOnLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1516
    :try_start_49
    iget-boolean v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsRadioOn:Z

    if-nez v2, :cond_5a

    .line 1517
    const-string p2, "Radio is not on, can not enable satellite"

    invoke-direct {p0, p2}, Lcom/android/internal/telephony/satellite/SatelliteController;->ploge(Ljava/lang/String;)V

    const/4 p2, 0x7

    .line 1518
    invoke-direct {p0, p2, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->sendErrorAndReportSessionMetrics(ILjava/util/function/Consumer;)V

    .line 1520
    monitor-exit v1

    return-void

    :catchall_58
    move-exception p0

    goto :goto_5c

    .line 1522
    :cond_5a
    monitor-exit v1

    goto :goto_5f

    :goto_5c
    monitor-exit v1
    :try_end_5d
    .catchall {:try_start_49 .. :try_end_5d} :catchall_58

    throw p0

    :cond_5e
    move p3, v0

    .line 1528
    :goto_5f
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteEnabledLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1529
    :try_start_62
    iget-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteEnabled:Ljava/lang/Boolean;

    if-eqz v2, :cond_a7

    .line 1530
    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-ne v2, p2, :cond_a7

    .line 1531
    iget-boolean p4, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsDemoModeEnabled:Z

    if-eq p3, p4, :cond_8e

    .line 1532
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "Received invalid demo mode while satellite session is enabled enableDemoMode = "

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/android/internal/telephony/satellite/SatelliteController;->ploge(Ljava/lang/String;)V

    const/16 p2, 0x8

    .line 1534
    invoke-direct {p0, p2, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->sendErrorAndReportSessionMetrics(ILjava/util/function/Consumer;)V

    .line 1536
    monitor-exit v1

    return-void

    :catchall_8b
    move-exception p0

    goto/16 :goto_10b

    .line 1538
    :cond_8e
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "Enable request matches with current state enableSatellite = "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 1540
    invoke-direct {p0, v0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->sendErrorAndReportSessionMetrics(ILjava/util/function/Consumer;)V

    .line 1542
    monitor-exit v1

    return-void

    .line 1546
    :cond_a7
    monitor-exit v1
    :try_end_a8
    .catchall {:try_start_62 .. :try_end_a8} :catchall_8b

    .line 1548
    new-instance v0, Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;

    invoke-direct {v0, p2, p3, p4, p1}, Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;-><init>(ZZZLjava/util/function/Consumer;)V

    .line 1561
    iget-object p3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteEnabledRequestLock:Ljava/lang/Object;

    monitor-enter p3

    .line 1562
    :try_start_b0
    iget-object p4, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteEnabledRequest:Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;

    if-nez p4, :cond_b9

    .line 1563
    iput-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteEnabledRequest:Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;

    goto :goto_101

    :catchall_b7
    move-exception p0

    goto :goto_109

    .line 1564
    :cond_b9
    iget-boolean p4, p4, Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;->enableSatellite:Z

    iget-boolean v1, v0, Lcom/android/internal/telephony/satellite/SatelliteController$RequestSatelliteEnabledArgument;->enableSatellite:Z

    if-ne p4, v1, :cond_df

    .line 1565
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string p5, "requestSatelliteEnabled enableSatellite: "

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p2, " is already in progress."

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    const/16 p2, 0x15

    .line 1567
    invoke-direct {p0, p2, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->sendErrorAndReportSessionMetrics(ILjava/util/function/Consumer;)V

    .line 1569
    monitor-exit p3

    return-void

    :cond_df
    if-nez p4, :cond_101

    if-ne v1, p5, :cond_101

    .line 1572
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "requestSatelliteEnabled enableSatellite: "

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p2, " cannot be processed. Disable satellite is already in progress."

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 1574
    invoke-direct {p0, p5, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->sendErrorAndReportSessionMetrics(ILjava/util/function/Consumer;)V

    .line 1576
    monitor-exit p3

    return-void

    .line 1578
    :cond_101
    :goto_101
    monitor-exit p3
    :try_end_102
    .catchall {:try_start_b0 .. :try_end_102} :catchall_b7

    const/16 p1, 0xb

    const/4 p2, 0x0

    .line 1580
    invoke-direct {p0, p1, v0, p2}, Lcom/android/internal/telephony/satellite/SatelliteController;->sendRequestAsync(ILjava/lang/Object;Lcom/android/internal/telephony/Phone;)V

    return-void

    .line 1578
    :goto_109
    :try_start_109
    monitor-exit p3
    :try_end_10a
    .catchall {:try_start_109 .. :try_end_10a} :catchall_b7

    throw p0

    .line 1546
    :goto_10b
    :try_start_10b
    monitor-exit v1
    :try_end_10c
    .catchall {:try_start_10b .. :try_end_10c} :catchall_8b

    throw p0
.end method

.method public blacklist requestSatelliteSessionStats(ILandroid/os/ResultReceiver;)V
    .registers 4
    .param p2    # Landroid/os/ResultReceiver;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 2968
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->oemEnabledSatelliteFlag()Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 2971
    :cond_9
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSessionMetricsStats:Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;

    invoke-virtual {p0, p1, p2}, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->requestSatelliteSessionStats(ILandroid/os/ResultReceiver;)V

    return-void
.end method

.method public blacklist requestTimeForNextSatelliteVisibility(ILandroid/os/ResultReceiver;)V
    .registers 4
    .param p2    # Landroid/os/ResultReceiver;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    const/4 p1, 0x1

    .line 2094
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->evaluateOemSatelliteRequestAllowed(Z)I

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_c

    .line 2096
    invoke-virtual {p2, p1, v0}, Landroid/os/ResultReceiver;->send(ILandroid/os/Bundle;)V

    return-void

    :cond_c
    const/16 p1, 0x15

    .line 2100
    invoke-direct {p0, p1, p2, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->sendRequestAsync(ILjava/lang/Object;Lcom/android/internal/telephony/Phone;)V

    return-void
.end method

.method public blacklist sendDatagram(IILandroid/telephony/satellite/SatelliteDatagram;ZLcom/android/internal/telephony/IIntegerConsumer;)V
    .registers 13
    .param p5    # Lcom/android/internal/telephony/IIntegerConsumer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 2062
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sendSatelliteDatagram: subId: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " datagramType: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " needFullScreenPointingUI: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 2065
    invoke-static {p5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/android/internal/telephony/data/AccessNetworksManager$QualifiedNetworksServiceCallback$$ExternalSyntheticLambda0;

    invoke-direct {v0, p5}, Lcom/android/internal/telephony/data/AccessNetworksManager$QualifiedNetworksServiceCallback$$ExternalSyntheticLambda0;-><init>(Lcom/android/internal/telephony/IIntegerConsumer;)V

    invoke-static {v0}, Lcom/android/internal/util/FunctionalUtils;->ignoreRemoteException(Lcom/android/internal/util/FunctionalUtils$RemoteExceptionIgnoringConsumer;)Ljava/util/function/Consumer;

    move-result-object v6

    const/4 p5, 0x1

    .line 2066
    invoke-direct {p0, p5}, Lcom/android/internal/telephony/satellite/SatelliteController;->evaluateOemSatelliteRequestAllowed(Z)I

    move-result p5

    if-eqz p5, :cond_3f

    .line 2068
    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v6, p0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void

    .line 2075
    :cond_3f
    iget-boolean p5, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mNeedsSatellitePointing:Z

    if-eqz p5, :cond_4c

    .line 2077
    iget-object p5, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mPointingAppController:Lcom/android/internal/telephony/satellite/PointingAppController;

    iget-boolean v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsDemoModeEnabled:Z

    iget-boolean v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsEmergency:Z

    invoke-virtual {p5, p4, v0, v1}, Lcom/android/internal/telephony/satellite/PointingAppController;->startPointingUI(ZZZ)V

    .line 2081
    :cond_4c
    iget-object p5, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mContext:Landroid/content/Context;

    invoke-static {p1, p5}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->getValidSatelliteSubId(ILandroid/content/Context;)I

    move-result v2

    .line 2082
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mDatagramController:Lcom/android/internal/telephony/satellite/DatagramController;

    move v3, p2

    move-object v4, p3

    move v5, p4

    invoke-virtual/range {v1 .. v6}, Lcom/android/internal/telephony/satellite/DatagramController;->sendSatelliteDatagram(IILandroid/telephony/satellite/SatelliteDatagram;ZLjava/util/function/Consumer;)V

    return-void
.end method

.method public blacklist setDatagramControllerBooleanConfig(ZIZ)Z
    .registers 6

    .line 2463
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->oemEnabledSatelliteFlag()Z

    move-result v0

    if-nez v0, :cond_f

    .line 2464
    const-string p0, "setDatagramControllerBooleanConfig: oemEnabledSatelliteFlag is disabled"

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->logd(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    .line 2467
    :cond_f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setDatagramControllerBooleanConfig: reset="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", booleanType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", enable="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->logd(Ljava/lang/String;)V

    .line 2469
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mDatagramController:Lcom/android/internal/telephony/satellite/DatagramController;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/internal/telephony/satellite/DatagramController;->setDatagramControllerBooleanConfig(ZIZ)Z

    move-result p0

    return p0
.end method

.method public blacklist setDatagramControllerTimeoutDuration(ZIJ)Z
    .registers 7

    .line 2444
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->oemEnabledSatelliteFlag()Z

    move-result v0

    if-nez v0, :cond_f

    .line 2445
    const-string p1, "setDatagramControllerTimeoutDuration: oemEnabledSatelliteFlag is disabled"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    .line 2448
    :cond_f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setDatagramControllerTimeoutDuration: reset="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", timeoutType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", timeoutMillis="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 2450
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mDatagramController:Lcom/android/internal/telephony/satellite/DatagramController;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/internal/telephony/satellite/DatagramController;->setDatagramControllerTimeoutDuration(ZIJ)Z

    move-result p0

    return p0
.end method

.method public blacklist setDeviceAlignedWithSatellite(IZ)V
    .registers 3
    .param p1    # I
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Z
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 2110
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {p1}, Lcom/android/internal/telephony/flags/FeatureFlags;->oemEnabledSatelliteFlag()Z

    move-result p1

    if-nez p1, :cond_e

    .line 2111
    const-string p1, "setDeviceAlignedWithSatellite: oemEnabledSatelliteFlag is disabled"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    return-void

    .line 2115
    :cond_e
    invoke-static {}, Lcom/android/internal/telephony/satellite/DemoSimulator;->getInstance()Lcom/android/internal/telephony/satellite/DemoSimulator;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/android/internal/telephony/satellite/DemoSimulator;->setDeviceAlignedWithSatellite(Z)V

    .line 2116
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mDatagramController:Lcom/android/internal/telephony/satellite/DatagramController;

    invoke-virtual {p0, p2}, Lcom/android/internal/telephony/satellite/DatagramController;->setDeviceAlignedWithSatellite(Z)V

    return-void
.end method

.method public blacklist setEmergencyCallToSatelliteHandoverType(II)Z
    .registers 5

    .line 2572
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->isMockModemAllowed()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_d

    .line 2573
    const-string p1, "setEmergencyCallToSatelliteHandoverType: mock modem not allowed"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->ploge(Ljava/lang/String;)V

    return v1

    .line 2576
    :cond_d
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->isHandoverTypeValid(I)Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 2577
    iput p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mEnforcedEmergencyCallToSatelliteHandoverType:I

    if-lez p2, :cond_18

    goto :goto_19

    :cond_18
    move p2, v1

    .line 2578
    :goto_19
    iput p2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mDelayInSendingEventDisplayEmergencyMessage:I

    goto :goto_21

    :cond_1c
    const/4 p1, -0x1

    .line 2580
    iput p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mEnforcedEmergencyCallToSatelliteHandoverType:I

    .line 2582
    iput v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mDelayInSendingEventDisplayEmergencyMessage:I

    :goto_21
    const/4 p0, 0x1

    return p0
.end method

.method public blacklist setLastEmergencyCallTime()V
    .registers 5

    .line 5004
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 5005
    :try_start_3
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->getElapsedRealtime()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mLastEmergencyCallTime:J

    .line 5006
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mLastEmergencyCallTime="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mLastEmergencyCallTime:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 5007
    monitor-exit v0

    return-void

    :catchall_21
    move-exception p0

    monitor-exit v0
    :try_end_23
    .catchall {:try_start_3 .. :try_end_23} :catchall_21

    throw p0
.end method

.method public blacklist setOemEnabledSatelliteProvisionStatus(ZZ)Z
    .registers 4

    .line 2596
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->isMockModemAllowed()Z

    move-result v0

    if-nez v0, :cond_d

    .line 2597
    const-string p1, "setOemEnabledSatelliteProvisionStatus: mock modem not allowed"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->ploge(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    .line 2600
    :cond_d
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteViaOemProvisionLock:Ljava/lang/Object;

    monitor-enter v0

    if-eqz p1, :cond_18

    const/4 p1, 0x0

    .line 2602
    :try_start_13
    iput-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mOverriddenIsSatelliteViaOemProvisioned:Ljava/lang/Boolean;

    goto :goto_1e

    :catchall_16
    move-exception p0

    goto :goto_21

    .line 2604
    :cond_18
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mOverriddenIsSatelliteViaOemProvisioned:Ljava/lang/Boolean;

    .line 2606
    :goto_1e
    monitor-exit v0

    const/4 p0, 0x1

    return p0

    :goto_21
    monitor-exit v0
    :try_end_22
    .catchall {:try_start_13 .. :try_end_22} :catchall_16

    throw p0
.end method

.method public blacklist setSatelliteControllerTimeoutDuration(ZIJ)Z
    .registers 8

    .line 2482
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->oemEnabledSatelliteFlag()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_f

    .line 2483
    const-string p1, "setSatelliteControllerTimeoutDuration: oemEnabledSatelliteFlag is disabled"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    return v1

    .line 2486
    :cond_f
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->isMockModemAllowed()Z

    move-result v0

    if-nez v0, :cond_1b

    .line 2487
    const-string p1, "setSatelliteControllerTimeoutDuration: mock modem is not allowed"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    return v1

    .line 2490
    :cond_1b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setSatelliteControllerTimeoutDuration: reset="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", timeoutType="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", timeoutMillis="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    const/4 v0, 0x1

    if-ne p2, v0, :cond_64

    if-eqz p1, :cond_4b

    .line 2495
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->getWaitForSatelliteEnablingResponseTimeoutMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mWaitTimeForSatelliteEnablingResponse:J

    goto :goto_4d

    .line 2497
    :cond_4b
    iput-wide p3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mWaitTimeForSatelliteEnablingResponse:J

    .line 2499
    :goto_4d
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "mWaitTimeForSatelliteEnablingResponse="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide p2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mWaitTimeForSatelliteEnablingResponse:J

    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    goto :goto_81

    :cond_64
    const/4 v2, 0x2

    if-ne p2, v2, :cond_73

    if-eqz p1, :cond_70

    .line 2503
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->getDemoPointingAlignedDurationMillisFromResources()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mDemoPointingAlignedDurationMillis:J

    goto :goto_81

    .line 2505
    :cond_70
    iput-wide p3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mDemoPointingAlignedDurationMillis:J

    goto :goto_81

    :cond_73
    const/4 v2, 0x3

    if-ne p2, v2, :cond_82

    if-eqz p1, :cond_7f

    .line 2510
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->getDemoPointingNotAlignedDurationMillisFromResources()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mDemoPointingNotAlignedDurationMillis:J

    goto :goto_81

    .line 2512
    :cond_7f
    iput-wide p3, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mDemoPointingNotAlignedDurationMillis:J

    :goto_81
    return v0

    .line 2515
    :cond_82
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Invalid timeoutType="

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogw(Ljava/lang/String;)V

    return v1
.end method

.method public blacklist setSatelliteGatewayServicePackageName(Ljava/lang/String;)Z
    .registers 4
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 2529
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->oemEnabledSatelliteFlag()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_f

    .line 2530
    const-string p1, "setSatelliteGatewayServicePackageName: oemEnabledSatelliteFlag is disabled"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    return v1

    .line 2533
    :cond_f
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteSessionController:Lcom/android/internal/telephony/satellite/SatelliteSessionController;

    if-nez v0, :cond_19

    .line 2534
    const-string p1, "mSatelliteSessionController is not initialized yet"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->ploge(Ljava/lang/String;)V

    return v1

    .line 2537
    :cond_19
    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->setSatelliteGatewayServicePackageName(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public blacklist setSatelliteListeningTimeoutDuration(J)Z
    .registers 5

    .line 2424
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->oemEnabledSatelliteFlag()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_f

    .line 2425
    const-string p1, "setSatelliteListeningTimeoutDuration: oemEnabledSatelliteFlag is disabled"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    return v1

    .line 2428
    :cond_f
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteSessionController:Lcom/android/internal/telephony/satellite/SatelliteSessionController;

    if-nez v0, :cond_19

    .line 2429
    const-string p1, "mSatelliteSessionController is not initialized yet"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->ploge(Ljava/lang/String;)V

    return v1

    .line 2432
    :cond_19
    invoke-virtual {v0, p1, p2}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->setSatelliteListeningTimeoutDuration(J)Z

    move-result p0

    return p0
.end method

.method public blacklist setSatellitePointingUiClassName(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 2551
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->oemEnabledSatelliteFlag()Z

    move-result v0

    if-nez v0, :cond_f

    .line 2552
    const-string p1, "setSatellitePointingUiClassName: oemEnabledSatelliteFlag is disabled"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    .line 2555
    :cond_f
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mPointingAppController:Lcom/android/internal/telephony/satellite/PointingAppController;

    invoke-virtual {p0, p1, p2}, Lcom/android/internal/telephony/satellite/PointingAppController;->setSatellitePointingUiClassName(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public blacklist setSatelliteServicePackageName(Ljava/lang/String;)Z
    .registers 5
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 2388
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->oemEnabledSatelliteFlag()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_f

    .line 2389
    const-string p1, "setSatelliteServicePackageName: oemEnabledSatelliteFlag is disabled"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    return v1

    .line 2392
    :cond_f
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->isMockModemAllowed()Z

    move-result v0

    if-nez v0, :cond_1b

    .line 2393
    const-string p1, "setSatelliteServicePackageName: mock modem not allowed"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    return v1

    .line 2398
    :cond_1b
    const-string v0, "setSatelliteServicePackageName: Resetting cached states"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 2399
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteSupportedLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 2400
    :try_start_24
    iput-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteSupported:Ljava/lang/Boolean;

    .line 2401
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_24 .. :try_end_27} :catchall_49

    .line 2402
    iget-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteViaOemProvisionLock:Ljava/lang/Object;

    monitor-enter v2

    .line 2403
    :try_start_2a
    iput-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteViaOemProvisioned:Ljava/lang/Boolean;

    .line 2404
    monitor-exit v2
    :try_end_2d
    .catchall {:try_start_2a .. :try_end_2d} :catchall_46

    .line 2405
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteEnabledLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2406
    :try_start_30
    iput-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mIsSatelliteEnabled:Ljava/lang/Boolean;

    .line 2407
    monitor-exit v0
    :try_end_33
    .catchall {:try_start_30 .. :try_end_33} :catchall_43

    .line 2408
    iget-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteCapabilitiesLock:Ljava/lang/Object;

    monitor-enter v2

    .line 2409
    :try_start_36
    iput-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteCapabilities:Landroid/telephony/satellite/SatelliteCapabilities;

    .line 2410
    monitor-exit v2
    :try_end_39
    .catchall {:try_start_36 .. :try_end_39} :catchall_40

    .line 2411
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteModemInterface:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->setSatelliteServicePackageName(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    :catchall_40
    move-exception p0

    .line 2410
    :try_start_41
    monitor-exit v2
    :try_end_42
    .catchall {:try_start_41 .. :try_end_42} :catchall_40

    throw p0

    :catchall_43
    move-exception p0

    .line 2407
    :try_start_44
    monitor-exit v0
    :try_end_45
    .catchall {:try_start_44 .. :try_end_45} :catchall_43

    throw p0

    :catchall_46
    move-exception p0

    .line 2404
    :try_start_47
    monitor-exit v2
    :try_end_48
    .catchall {:try_start_47 .. :try_end_48} :catchall_46

    throw p0

    :catchall_49
    move-exception p0

    .line 2401
    :try_start_4a
    monitor-exit v0
    :try_end_4b
    .catchall {:try_start_4a .. :try_end_4b} :catchall_49

    throw p0
.end method

.method protected blacklist setSettingsKeyForSatelliteMode(I)V
    .registers 4
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PRIVATE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    .line 3636
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setSettingsKeyForSatelliteMode val: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 3637
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "satellite_mode_enabled"

    invoke-static {p0, v0, p1}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    return-void
.end method

.method protected blacklist setSettingsKeyToAllowDeviceRotation(I)V
    .registers 5
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PRIVATE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    .line 3656
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mContext:Landroid/content/Context;

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->isFoldable(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 3660
    :cond_9
    const-string v0, ""

    const-string v1, "device_state_rotation_lock"

    if-eqz p1, :cond_61

    const/4 v2, 0x1

    if-eq p1, v2, :cond_2c

    .line 3688
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "setSettingsKeyToAllowDeviceRotation("

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "), never reach here."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->loge(Ljava/lang/String;)V

    goto :goto_83

    .line 3662
    :cond_2c
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mContentResolver:Landroid/content/ContentResolver;

    .line 3663
    invoke-static {p1, v1}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mDeviceRotationLockToBackupAndRestore:Ljava/lang/String;

    if-nez p1, :cond_37

    goto :goto_38

    :cond_37
    move-object v0, p1

    :goto_38
    const/4 p1, 0x2

    .line 3665
    invoke-static {v0, p1, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->replaceDeviceRotationValue(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object p1

    .line 3670
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mContentResolver:Landroid/content/ContentResolver;

    invoke-static {v0, v1, p1}, Landroid/provider/Settings$Secure;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 3672
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setSettingsKeyToAllowDeviceRotation(TRUE), RotationSettings is changed from "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mDeviceRotationLockToBackupAndRestore:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " to "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->logd(Ljava/lang/String;)V

    goto :goto_83

    .line 3677
    :cond_61
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mDeviceRotationLockToBackupAndRestore:Ljava/lang/String;

    if-nez p1, :cond_66

    goto :goto_83

    .line 3680
    :cond_66
    iget-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mContentResolver:Landroid/content/ContentResolver;

    invoke-static {v2, v1, p1}, Landroid/provider/Settings$Secure;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 3683
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setSettingsKeyToAllowDeviceRotation(FALSE), RotationSettings is restored to"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mDeviceRotationLockToBackupAndRestore:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->logd(Ljava/lang/String;)V

    .line 3685
    iput-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mDeviceRotationLockToBackupAndRestore:Ljava/lang/String;

    :goto_83
    return-void
.end method

.method public blacklist setShouldSendDatagramToModemInDemoMode(Z)Z
    .registers 4

    .line 4719
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->oemEnabledSatelliteFlag()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_f

    .line 4720
    const-string p1, "setShouldSendDatagramToModemInDemoMode: oemEnabledSatelliteFlag is disabled"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    return v1

    .line 4724
    :cond_f
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->isMockModemAllowed()Z

    move-result v0

    if-nez v0, :cond_1b

    .line 4725
    const-string p1, "setShouldSendDatagramToModemInDemoMode: mock modem not allowed."

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    return v1

    .line 4729
    :cond_1b
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mDatagramController:Lcom/android/internal/telephony/satellite/DatagramController;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/satellite/DatagramController;->setShouldSendDatagramToModemInDemoMode(Z)V

    const/4 p0, 0x1

    return p0
.end method

.method public blacklist startSatelliteTransmissionUpdates(ILcom/android/internal/telephony/IIntegerConsumer;Landroid/telephony/satellite/ISatelliteTransmissionUpdateCallback;)V
    .registers 6
    .param p2    # Lcom/android/internal/telephony/IIntegerConsumer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Landroid/telephony/satellite/ISatelliteTransmissionUpdateCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1741
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/android/internal/telephony/data/AccessNetworksManager$QualifiedNetworksServiceCallback$$ExternalSyntheticLambda0;

    invoke-direct {v0, p2}, Lcom/android/internal/telephony/data/AccessNetworksManager$QualifiedNetworksServiceCallback$$ExternalSyntheticLambda0;-><init>(Lcom/android/internal/telephony/IIntegerConsumer;)V

    invoke-static {v0}, Lcom/android/internal/util/FunctionalUtils;->ignoreRemoteException(Lcom/android/internal/util/FunctionalUtils$RemoteExceptionIgnoringConsumer;)Ljava/util/function/Consumer;

    move-result-object p2

    const/4 v0, 0x1

    .line 1742
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->evaluateOemSatelliteRequestAllowed(Z)I

    move-result v1

    if-eqz v1, :cond_1b

    .line 1744
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p2, p0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void

    .line 1748
    :cond_1b
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mContext:Landroid/content/Context;

    invoke-static {p1, v1}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->getValidSatelliteSubId(ILandroid/content/Context;)I

    move-result p1

    .line 1749
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mPointingAppController:Lcom/android/internal/telephony/satellite/PointingAppController;

    invoke-virtual {v1, p1, p3}, Lcom/android/internal/telephony/satellite/PointingAppController;->registerForSatelliteTransmissionUpdates(ILandroid/telephony/satellite/ISatelliteTransmissionUpdateCallback;)V

    .line 1750
    new-instance v1, Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteTransmissionUpdateArgument;

    invoke-direct {v1, p2, p3, p1}, Lcom/android/internal/telephony/satellite/SatelliteController$SatelliteTransmissionUpdateArgument;-><init>(Ljava/util/function/Consumer;Landroid/telephony/satellite/ISatelliteTransmissionUpdateCallback;I)V

    const/4 p1, 0x0

    invoke-direct {p0, v0, v1, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->sendRequestAsync(ILjava/lang/Object;Lcom/android/internal/telephony/Phone;)V

    return-void
.end method

.method public blacklist stopSatelliteTransmissionUpdates(ILcom/android/internal/telephony/IIntegerConsumer;Landroid/telephony/satellite/ISatelliteTransmissionUpdateCallback;)V
    .registers 5
    .param p2    # Lcom/android/internal/telephony/IIntegerConsumer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Landroid/telephony/satellite/ISatelliteTransmissionUpdateCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1765
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/android/internal/telephony/data/AccessNetworksManager$QualifiedNetworksServiceCallback$$ExternalSyntheticLambda0;

    invoke-direct {v0, p2}, Lcom/android/internal/telephony/data/AccessNetworksManager$QualifiedNetworksServiceCallback$$ExternalSyntheticLambda0;-><init>(Lcom/android/internal/telephony/IIntegerConsumer;)V

    invoke-static {v0}, Lcom/android/internal/util/FunctionalUtils;->ignoreRemoteException(Lcom/android/internal/util/FunctionalUtils$RemoteExceptionIgnoringConsumer;)Ljava/util/function/Consumer;

    move-result-object p2

    const/4 v0, 0x1

    .line 1766
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->evaluateOemSatelliteRequestAllowed(Z)I

    move-result v0

    if-eqz v0, :cond_1b

    .line 1768
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p2, p0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void

    .line 1772
    :cond_1b
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mContext:Landroid/content/Context;

    invoke-static {p1, v0}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->getValidSatelliteSubId(ILandroid/content/Context;)I

    move-result p1

    .line 1773
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mPointingAppController:Lcom/android/internal/telephony/satellite/PointingAppController;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/internal/telephony/satellite/PointingAppController;->unregisterForSatelliteTransmissionUpdates(ILjava/util/function/Consumer;Landroid/telephony/satellite/ISatelliteTransmissionUpdateCallback;)V

    const/4 p1, 0x3

    const/4 p3, 0x0

    .line 1779
    invoke-direct {p0, p1, p2, p3}, Lcom/android/internal/telephony/satellite/SatelliteController;->sendRequestAsync(ILjava/lang/Object;Lcom/android/internal/telephony/Phone;)V

    return-void
.end method

.method public blacklist unRegisterIccRefresh(Landroid/os/Handler;)V
    .registers 5

    .line 3028
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getPhones()[Lcom/android/internal/telephony/Phone;

    move-result-object p0

    array-length v0, p0

    const/4 v1, 0x0

    :goto_6
    if-ge v1, v0, :cond_12

    aget-object v2, p0, v1

    .line 3029
    iget-object v2, v2, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    .line 3030
    invoke-interface {v2, p1}, Lcom/android/internal/telephony/CommandsInterface;->unregisterForIccRefresh(Landroid/os/Handler;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_12
    return-void
.end method

.method public blacklist unregisterForCapabilitiesChanged(ILandroid/telephony/satellite/ISatelliteCapabilitiesCallback;)V
    .registers 3
    .param p2    # Landroid/telephony/satellite/ISatelliteCapabilitiesCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    const/4 p1, 0x1

    .line 2337
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->evaluateOemSatelliteRequestAllowed(Z)I

    move-result p1

    if-nez p1, :cond_10

    .line 2339
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteCapabilitiesChangedListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-interface {p2}, Landroid/telephony/satellite/ISatelliteCapabilitiesCallback;->asBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_10
    return-void
.end method

.method public blacklist unregisterForConfigUpdateChanged(Landroid/os/Handler;)V
    .registers 2

    .line 598
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteConfigUpdateChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/RegistrantList;->remove(Landroid/os/Handler;)V

    return-void
.end method

.method public blacklist unregisterForIncomingDatagram(ILandroid/telephony/satellite/ISatelliteDatagramCallback;)V
    .registers 5
    .param p2    # Landroid/telephony/satellite/ISatelliteDatagramCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 2009
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->oemEnabledSatelliteFlag()Z

    move-result v0

    if-nez v0, :cond_e

    .line 2010
    const-string p1, "unregisterForIncomingDatagram: oemEnabledSatelliteFlag is disabled"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    return-void

    .line 2013
    :cond_e
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteModemInterface:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    invoke-virtual {v0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->isSatelliteServiceSupported()Z

    move-result v0

    if-nez v0, :cond_17

    return-void

    .line 2016
    :cond_17
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "unregisterForIncomingDatagram: callback="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    .line 2017
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mDatagramController:Lcom/android/internal/telephony/satellite/DatagramController;

    invoke-virtual {p0, p1, p2}, Lcom/android/internal/telephony/satellite/DatagramController;->unregisterForSatelliteDatagram(ILandroid/telephony/satellite/ISatelliteDatagramCallback;)V

    return-void
.end method

.method public blacklist unregisterForModemStateChanged(ILandroid/telephony/satellite/ISatelliteModemStateCallback;)V
    .registers 3
    .param p2    # Landroid/telephony/satellite/ISatelliteModemStateCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1966
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {p1}, Lcom/android/internal/telephony/flags/FeatureFlags;->oemEnabledSatelliteFlag()Z

    move-result p1

    if-nez p1, :cond_e

    .line 1967
    const-string p1, "unregisterForModemStateChanged: oemEnabledSatelliteFlag is disabled"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    return-void

    .line 1970
    :cond_e
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteSessionController:Lcom/android/internal/telephony/satellite/SatelliteSessionController;

    if-eqz p1, :cond_16

    .line 1971
    invoke-virtual {p1, p2}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->unregisterForSatelliteModemStateChanged(Landroid/telephony/satellite/ISatelliteModemStateCallback;)V

    goto :goto_1b

    .line 1973
    :cond_16
    const-string p1, "unregisterForModemStateChanged: mSatelliteSessionController is not initialized yet"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->ploge(Ljava/lang/String;)V

    :goto_1b
    return-void
.end method

.method public blacklist unregisterForNtnSignalStrengthChanged(ILandroid/telephony/satellite/INtnSignalStrengthCallback;)V
    .registers 3
    .param p2    # Landroid/telephony/satellite/INtnSignalStrengthCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    const/4 p1, 0x1

    .line 2299
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->evaluateOemSatelliteRequestAllowed(Z)I

    move-result p1

    if-nez p1, :cond_10

    .line 2301
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mNtnSignalStrengthChangedListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-interface {p2}, Landroid/telephony/satellite/INtnSignalStrengthCallback;->asBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_10
    return-void
.end method

.method public blacklist unregisterForSatelliteProvisionStateChanged(ILandroid/telephony/satellite/ISatelliteProvisionStateCallback;)V
    .registers 3
    .param p2    # Landroid/telephony/satellite/ISatelliteProvisionStateCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1896
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {p1}, Lcom/android/internal/telephony/flags/FeatureFlags;->oemEnabledSatelliteFlag()Z

    move-result p1

    if-nez p1, :cond_e

    .line 1897
    const-string p1, "unregisterForSatelliteProvisionStateChanged: oemEnabledSatelliteFlag is disabled"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    return-void

    .line 1901
    :cond_e
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteProvisionStateChangedListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-interface {p2}, Landroid/telephony/satellite/ISatelliteProvisionStateCallback;->asBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public blacklist unregisterForSatelliteSupportedStateChanged(ILandroid/telephony/satellite/ISatelliteSupportedStateCallback;)V
    .registers 3
    .param p2    # Landroid/telephony/satellite/ISatelliteSupportedStateCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 2372
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {p1}, Lcom/android/internal/telephony/flags/FeatureFlags;->oemEnabledSatelliteFlag()Z

    move-result p1

    if-nez p1, :cond_e

    .line 2373
    const-string p1, "unregisterForSatelliteSupportedStateChanged: oemEnabledSatelliteFlag is disabled"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->plogd(Ljava/lang/String;)V

    return-void

    .line 2377
    :cond_e
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mSatelliteSupportedStateChangedListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-interface {p2}, Landroid/telephony/satellite/ISatelliteSupportedStateCallback;->asBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method protected blacklist updateCarrierConfig(I)V
    .registers 4
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PRIVATE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    .line 4004
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mCarrierConfigArrayLock:Ljava/lang/Object;

    monitor-enter v0

    .line 4005
    :try_start_3
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteController;->mCarrierConfigArray:Landroid/util/SparseArray;

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->getConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object p0

    invoke-virtual {v1, p1, p0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 4006
    monitor-exit v0

    return-void

    :catchall_e
    move-exception p0

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_e

    throw p0
.end method
