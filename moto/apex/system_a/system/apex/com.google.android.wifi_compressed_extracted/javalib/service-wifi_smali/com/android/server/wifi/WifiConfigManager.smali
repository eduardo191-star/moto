.class public Lcom/android/server/wifi/WifiConfigManager;
.super Ljava/lang/Object;
.source "WifiConfigManager.java"


# static fields
.field public static final BUFFERED_WRITE_ALARM_TAG:Ljava/lang/String; = "WriteBufferAlarm"

.field private static final DEFAULT_MAC_ADDRESS:Landroid/net/MacAddress;

.field public static final LINK_CONFIGURATION_MAX_SCAN_CACHE_ENTRIES:I = 0x6

.field protected static final NON_PERSISTENT_MAC_REFRESH_MS_MAX:J = 0x5265c00L

.field protected static final NON_PERSISTENT_MAC_REFRESH_MS_MIN:J = 0x1b7740L

.field protected static final NON_PERSISTENT_MAC_WAIT_AFTER_DISCONNECT_MS:J = 0xdbba00L

.field public static final PASSWORD_MASK:Ljava/lang/String; = "*"

.field public static final SCAN_CACHE_ENTRIES_MAX_SIZE:I = 0xc0

.field public static final SCAN_CACHE_ENTRIES_TRIM_SIZE:I = 0x80

.field public static final SCAN_RESULT_MISSING_COUNT_THRESHOLD:I = 0x1

.field public static final USER_DISCONNECT_NETWORK_BLOCK_EXPIRY_MS:J = 0x36ee80L


# instance fields
.field private final mAlarmManager:Landroid/app/AlarmManager;

.field private final mBackupManagerProxy:Lcom/android/server/wifi/BackupManagerProxy;

.field private final mBufferedWriteListener:Landroid/app/AlarmManager$OnAlarmListener;

.field private mBufferedWritePending:Z

.field private final mBuildProperties:Lcom/android/server/wifi/BuildProperties;

.field private mCellularConnectivityStatus:I

.field private final mClock:Lcom/android/server/wifi/Clock;

.field private final mConfiguredNetworks:Lcom/android/server/wifi/ConfigurationMap;

.field private final mContext:Landroid/content/Context;

.field private mCurrentUserId:I

.field private final mCustomDhcpOptions:Ljava/util/Map;

.field private mDeferredUserUnlockRead:Z

.field private final mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

.field private final mFeatureFlags:Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

.field private final mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

.field private final mHandler:Landroid/os/Handler;

.field private mIsCurrentUserAdmin:Z

.field private mIsCurrentUserStopHandled:Z

.field private mLastSelectedNetworkId:I

.field private mLastSelectedTimeStamp:J

.field private final mListeners:Ljava/util/Set;

.field private final mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

.field private final mLruConnectionTracker:Lcom/android/server/wifi/util/LruConnectionTracker;

.field private final mMacAddressUtil:Lcom/android/server/wifi/MacAddressUtil;

.field private final mNetworkListSharedStoreData:Lcom/android/server/wifi/NetworkListSharedStoreData;

.field private final mNetworkListUserStoreData:Lcom/android/server/wifi/NetworkListUserStoreData;

.field private mNextNetworkId:I

.field private final mNonCarrierMergedNetworksStatusTracker:Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;

.field private mOnRestrictAutoJoinToSubIdCallback:Lcom/android/server/wifi/WifiConfigManager$OnRestrictAutoJoinToSubIdCallback;

.field private mPendingStoreRead:Z

.field private mPendingUnlockStoreRead:Z

.field private final mRandomizedMacAddressMapping:Ljava/util/Map;

.field private final mRandomizedMacStoreData:Lcom/android/server/wifi/RandomizedMacStoreData;

.field private final mScanDetailCaches:Ljava/util/Map;

.field private final mScanListComparator:Lcom/android/server/wifi/WifiConfigurationUtil$WifiConfigurationComparator;

.field private final mUserManager:Landroid/os/UserManager;

.field private final mUserTemporarilyDisabledList:Lcom/android/server/wifi/util/MissingCounterTimerLockList;

.field private mVerboseLoggingEnabled:Z

.field private final mWifiBlocklistMonitor:Lcom/android/server/wifi/WifiBlocklistMonitor;

.field private final mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

.field private final mWifiConfigStore:Lcom/android/server/wifi/WifiConfigStore;

.field private final mWifiInjector:Lcom/android/server/wifi/WifiInjector;

.field private final mWifiKeyStore:Lcom/android/server/wifi/WifiKeyStore;

.field private final mWifiLastResortWatchdog:Lcom/android/server/wifi/WifiLastResortWatchdog;

.field private final mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

.field private final mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

.field private final mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;


# direct methods
.method public static synthetic $r8$lambda$05WvUKCqdBstF308mQi6M3rTViw(Landroid/net/wifi/WifiConfiguration;)V
    .registers 2

    .line 1975
    iget v0, p0, Landroid/net/wifi/WifiConfiguration;->numRebootsSinceLastUse:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroid/net/wifi/WifiConfiguration;->numRebootsSinceLastUse:I

    return-void
.end method

.method public static synthetic $r8$lambda$44xtwvX5pKo-bj7U-KWp2obUfOQ(Landroid/net/wifi/WifiConfiguration;)Ljava/lang/Integer;
    .registers 1

    .line 2101
    iget p0, p0, Landroid/net/wifi/WifiConfiguration;->numAssociation:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$7-4NL2xuy4Jl5tyjnkn5yBKqeWg(Landroid/net/wifi/WifiConfiguration;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/wifi/WifiConfigManager;->lambda$removeExcessNetworks$2(Landroid/net/wifi/WifiConfiguration;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$DR2j6Dod4I5Bi-YCWMkLwEn2lsc(Landroid/net/wifi/WifiConfiguration;)Ljava/lang/Integer;
    .registers 1

    .line 2088
    iget p0, p0, Landroid/net/wifi/WifiConfiguration;->numRebootsSinceLastUse:I

    neg-int p0, p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$F0zodzACAdO0BtphLuMTfr7IHSk(Landroid/net/wifi/WifiConfiguration;)Ljava/lang/Boolean;
    .registers 2

    .line 2084
    iget p0, p0, Landroid/net/wifi/WifiConfiguration;->carrierId:I

    const/4 v0, -0x1

    if-eq p0, v0, :cond_7

    const/4 p0, 0x1

    goto :goto_8

    :cond_7
    const/4 p0, 0x0

    :goto_8
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$VUT2jocrK364gEa3nrQINvBdXx0(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 1

    .line 4762
    iget-object p0, p0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {p0}, Landroid/net/wifi/WifiEnterpriseConfig;->hasCaCertificate()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public static synthetic $r8$lambda$ZG_VQAGwSzWrv5glgZNq5DiHins(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 1

    .line 3375
    iget-boolean p0, p0, Landroid/net/wifi/WifiConfiguration;->hiddenSSID:Z

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public static synthetic $r8$lambda$_TI5WtOP-4kHljqIKb63LNWSi0k(Landroid/net/wifi/WifiConfiguration;)Ljava/lang/Boolean;
    .registers 2

    .line 2093
    :try_start_0
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->getAuthType()I

    move-result p0

    if-eqz p0, :cond_c

    const/16 v0, 0x9

    if-eq p0, v0, :cond_c

    const/4 p0, 0x1

    goto :goto_d

    :cond_c
    const/4 p0, 0x0

    .line 2094
    :goto_d
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0
    :try_end_11
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_11} :catch_12

    return-object p0

    .line 2098
    :catch_12
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p0
.end method

.method public static synthetic $r8$lambda$fAlS7UUmr2H0jEG-In8pS3slUzc(Landroid/net/wifi/WifiConfiguration;)Ljava/lang/Integer;
    .registers 1

    .line 2087
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->getDeletionPriority()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$flqP__FK66NKB8vBOZ861DUedHg(Landroid/net/wifi/WifiConfiguration;)Ljava/lang/Long;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/wifi/WifiConfigManager;->lambda$removeExcessNetworks$5(Landroid/net/wifi/WifiConfiguration;)Ljava/lang/Long;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$ovpnyujR5Ul2oCOyfsxfk6WGvCg(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 1

    .line 4761
    iget-object p0, p0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {p0}, Landroid/net/wifi/WifiEnterpriseConfig;->isEapMethodServerCertUsed()Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$vLDlJ9hdHnHiA7sbTSrSu3yZuFg(ZLandroid/net/wifi/WifiConfiguration;)V
    .registers 2

    .line 4764
    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {p1, p0}, Landroid/net/wifi/WifiEnterpriseConfig;->enableTrustOnFirstUse(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$xEHGwbxFJpS9lc0XvzYbZ52UR3o(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/wifi/WifiConfigManager;->lambda$updateTrustOnFirstUseFlag$9(Landroid/net/wifi/WifiConfiguration;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmBufferedWritePending(Lcom/android/server/wifi/WifiConfigManager;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiConfigManager;->mBufferedWritePending:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmLruConnectionTracker(Lcom/android/server/wifi/WifiConfigManager;)Lcom/android/server/wifi/util/LruConnectionTracker;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigManager;->mLruConnectionTracker:Lcom/android/server/wifi/util/LruConnectionTracker;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmOnRestrictAutoJoinToSubIdCallback(Lcom/android/server/wifi/WifiConfigManager;)Lcom/android/server/wifi/WifiConfigManager$OnRestrictAutoJoinToSubIdCallback;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigManager;->mOnRestrictAutoJoinToSubIdCallback:Lcom/android/server/wifi/WifiConfigManager$OnRestrictAutoJoinToSubIdCallback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mwriteBufferedData(Lcom/android/server/wifi/WifiConfigManager;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConfigManager;->writeBufferedData()Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 278
    const-string v0, "02:00:00:00:00:00"

    .line 279
    invoke-static {v0}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/WifiConfigManager;->DEFAULT_MAC_ADDRESS:Landroid/net/MacAddress;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/android/server/wifi/WifiKeyStore;Lcom/android/server/wifi/WifiConfigStore;Lcom/android/server/wifi/NetworkListSharedStoreData;Lcom/android/server/wifi/NetworkListUserStoreData;Lcom/android/server/wifi/RandomizedMacStoreData;Lcom/android/server/wifi/util/LruConnectionTracker;Lcom/android/server/wifi/WifiInjector;Landroid/os/Handler;)V
    .registers 14

    .line 475
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 137
    iput v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mCellularConnectivityStatus:I

    .line 143
    new-instance v1, Lcom/android/server/wifi/WifiConfigManager$1;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/WifiConfigManager$1;-><init>(Lcom/android/server/wifi/WifiConfigManager;)V

    iput-object v1, p0, Lcom/android/server/wifi/WifiConfigManager;->mBufferedWriteListener:Landroid/app/AlarmManager$OnAlarmListener;

    .line 303
    new-instance v1, Lcom/android/server/wifi/WifiConfigManager$2;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/WifiConfigManager$2;-><init>(Lcom/android/server/wifi/WifiConfigManager;)V

    iput-object v1, p0, Lcom/android/server/wifi/WifiConfigManager;->mScanListComparator:Lcom/android/server/wifi/WifiConfigurationUtil$WifiConfigurationComparator;

    .line 387
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mVerboseLoggingEnabled:Z

    .line 391
    sget-object v1, Landroid/os/UserHandle;->SYSTEM:Landroid/os/UserHandle;

    invoke-virtual {v1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/WifiConfigManager;->mCurrentUserId:I

    .line 396
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mIsCurrentUserStopHandled:Z

    .line 401
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mIsCurrentUserAdmin:Z

    const/4 v1, 0x1

    .line 407
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiConfigManager;->mPendingUnlockStoreRead:Z

    .line 413
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiConfigManager;->mPendingStoreRead:Z

    .line 417
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mDeferredUserUnlockRead:Z

    .line 422
    iput v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mNextNetworkId:I

    const/4 v0, -0x1

    .line 429
    iput v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mLastSelectedNetworkId:I

    const-wide/16 v2, -0x1

    .line 430
    iput-wide v2, p0, Lcom/android/server/wifi/WifiConfigManager;->mLastSelectedTimeStamp:J

    .line 463
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mCustomDhcpOptions:Ljava/util/Map;

    .line 476
    iput-object p1, p0, Lcom/android/server/wifi/WifiConfigManager;->mContext:Landroid/content/Context;

    .line 477
    iput-object p9, p0, Lcom/android/server/wifi/WifiConfigManager;->mHandler:Landroid/os/Handler;

    .line 478
    iput-object p8, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 479
    invoke-virtual {p8}, Lcom/android/server/wifi/WifiInjector;->getClock()Lcom/android/server/wifi/Clock;

    move-result-object p9

    iput-object p9, p0, Lcom/android/server/wifi/WifiConfigManager;->mClock:Lcom/android/server/wifi/Clock;

    .line 480
    invoke-virtual {p8}, Lcom/android/server/wifi/WifiInjector;->getUserManager()Landroid/os/UserManager;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mUserManager:Landroid/os/UserManager;

    .line 481
    invoke-virtual {p8}, Lcom/android/server/wifi/WifiInjector;->getWifiCarrierInfoManager()Lcom/android/server/wifi/WifiCarrierInfoManager;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    .line 482
    invoke-virtual {p8}, Lcom/android/server/wifi/WifiInjector;->getWifiMetrics()Lcom/android/server/wifi/WifiMetrics;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    .line 483
    invoke-virtual {p8}, Lcom/android/server/wifi/WifiInjector;->getWifiBlocklistMonitor()Lcom/android/server/wifi/WifiBlocklistMonitor;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiBlocklistMonitor:Lcom/android/server/wifi/WifiBlocklistMonitor;

    .line 484
    invoke-virtual {p8}, Lcom/android/server/wifi/WifiInjector;->getWifiLastResortWatchdog()Lcom/android/server/wifi/WifiLastResortWatchdog;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiLastResortWatchdog:Lcom/android/server/wifi/WifiLastResortWatchdog;

    .line 485
    invoke-virtual {p8}, Lcom/android/server/wifi/WifiInjector;->getWifiScoreCard()Lcom/android/server/wifi/WifiScoreCard;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    .line 486
    invoke-virtual {p8}, Lcom/android/server/wifi/WifiInjector;->getWifiPermissionsUtil()Lcom/android/server/wifi/util/WifiPermissionsUtil;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 487
    invoke-virtual {p8}, Lcom/android/server/wifi/WifiInjector;->getFrameworkFacade()Lcom/android/server/wifi/FrameworkFacade;

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/wifi/WifiConfigManager;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    .line 488
    invoke-virtual {p8}, Lcom/android/server/wifi/WifiInjector;->getDeviceConfigFacade()Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/wifi/WifiConfigManager;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    .line 489
    invoke-virtual {v2}, Lcom/android/server/wifi/DeviceConfigFacade;->getFeatureFlags()Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/wifi/WifiConfigManager;->mFeatureFlags:Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

    .line 490
    invoke-virtual {p8}, Lcom/android/server/wifi/WifiInjector;->getMacAddressUtil()Lcom/android/server/wifi/MacAddressUtil;

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/wifi/WifiConfigManager;->mMacAddressUtil:Lcom/android/server/wifi/MacAddressUtil;

    .line 491
    invoke-virtual {p8}, Lcom/android/server/wifi/WifiInjector;->getBuildProperties()Lcom/android/server/wifi/BuildProperties;

    move-result-object p8

    iput-object p8, p0, Lcom/android/server/wifi/WifiConfigManager;->mBuildProperties:Lcom/android/server/wifi/BuildProperties;

    .line 493
    new-instance p8, Lcom/android/server/wifi/BackupManagerProxy;

    invoke-direct {p8}, Lcom/android/server/wifi/BackupManagerProxy;-><init>()V

    iput-object p8, p0, Lcom/android/server/wifi/WifiConfigManager;->mBackupManagerProxy:Lcom/android/server/wifi/BackupManagerProxy;

    .line 494
    iput-object p2, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiKeyStore:Lcom/android/server/wifi/WifiKeyStore;

    .line 495
    iput-object p3, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiConfigStore:Lcom/android/server/wifi/WifiConfigStore;

    .line 496
    new-instance p2, Lcom/android/server/wifi/ConfigurationMap;

    invoke-direct {p2, v0}, Lcom/android/server/wifi/ConfigurationMap;-><init>(Lcom/android/server/wifi/util/WifiPermissionsUtil;)V

    iput-object p2, p0, Lcom/android/server/wifi/WifiConfigManager;->mConfiguredNetworks:Lcom/android/server/wifi/ConfigurationMap;

    .line 497
    new-instance p2, Ljava/util/HashMap;

    const/16 p8, 0x10

    const/high16 v0, 0x3f400000    # 0.75f

    invoke-direct {p2, p8, v0}, Ljava/util/HashMap;-><init>(IF)V

    iput-object p2, p0, Lcom/android/server/wifi/WifiConfigManager;->mScanDetailCaches:Ljava/util/Map;

    .line 498
    new-instance p2, Lcom/android/server/wifi/util/MissingCounterTimerLockList;

    invoke-direct {p2, v1, p9}, Lcom/android/server/wifi/util/MissingCounterTimerLockList;-><init>(ILcom/android/server/wifi/Clock;)V

    iput-object p2, p0, Lcom/android/server/wifi/WifiConfigManager;->mUserTemporarilyDisabledList:Lcom/android/server/wifi/util/MissingCounterTimerLockList;

    .line 500
    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    iput-object p2, p0, Lcom/android/server/wifi/WifiConfigManager;->mRandomizedMacAddressMapping:Ljava/util/Map;

    .line 501
    new-instance p2, Landroid/util/ArraySet;

    invoke-direct {p2}, Landroid/util/ArraySet;-><init>()V

    iput-object p2, p0, Lcom/android/server/wifi/WifiConfigManager;->mListeners:Ljava/util/Set;

    .line 502
    new-instance p2, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;

    invoke-direct {p2, p9}, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;-><init>(Lcom/android/server/wifi/Clock;)V

    iput-object p2, p0, Lcom/android/server/wifi/WifiConfigManager;->mNonCarrierMergedNetworksStatusTracker:Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;

    .line 503
    new-instance p8, Lcom/android/server/wifi/WifiConfigManager$3;

    invoke-direct {p8, p0}, Lcom/android/server/wifi/WifiConfigManager$3;-><init>(Lcom/android/server/wifi/WifiConfigManager;)V

    invoke-virtual {p2, p8}, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->setListener(Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker$Callback;)V

    .line 521
    iput-object p4, p0, Lcom/android/server/wifi/WifiConfigManager;->mNetworkListSharedStoreData:Lcom/android/server/wifi/NetworkListSharedStoreData;

    .line 522
    iput-object p5, p0, Lcom/android/server/wifi/WifiConfigManager;->mNetworkListUserStoreData:Lcom/android/server/wifi/NetworkListUserStoreData;

    .line 523
    iput-object p6, p0, Lcom/android/server/wifi/WifiConfigManager;->mRandomizedMacStoreData:Lcom/android/server/wifi/RandomizedMacStoreData;

    .line 524
    invoke-virtual {p3, p4}, Lcom/android/server/wifi/WifiConfigStore;->registerStoreData(Lcom/android/server/wifi/WifiConfigStore$StoreData;)Z

    .line 525
    invoke-virtual {p3, p5}, Lcom/android/server/wifi/WifiConfigStore;->registerStoreData(Lcom/android/server/wifi/WifiConfigStore$StoreData;)Z

    .line 526
    invoke-virtual {p3, p6}, Lcom/android/server/wifi/WifiConfigStore;->registerStoreData(Lcom/android/server/wifi/WifiConfigStore$StoreData;)Z

    .line 528
    new-instance p2, Lcom/android/wifi/x/android/util/LocalLog;

    .line 529
    const-class p3, Landroid/app/ActivityManager;

    invoke-virtual {p1, p3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/app/ActivityManager;

    invoke-virtual {p3}, Landroid/app/ActivityManager;->isLowRamDevice()Z

    move-result p3

    if-eqz p3, :cond_f0

    const/16 p3, 0x80

    goto :goto_f2

    :cond_f0
    const/16 p3, 0x100

    :goto_f2
    invoke-direct {p2, p3}, Lcom/android/wifi/x/android/util/LocalLog;-><init>(I)V

    iput-object p2, p0, Lcom/android/server/wifi/WifiConfigManager;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    .line 530
    iput-object p7, p0, Lcom/android/server/wifi/WifiConfigManager;->mLruConnectionTracker:Lcom/android/server/wifi/util/LruConnectionTracker;

    .line 531
    const-class p2, Landroid/app/AlarmManager;

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/AlarmManager;

    iput-object p1, p0, Lcom/android/server/wifi/WifiConfigManager;->mAlarmManager:Landroid/app/AlarmManager;

    return-void
.end method

.method private addOrUpdateNetworkInternal(Landroid/net/wifi/WifiConfiguration;ILjava/lang/String;Z)Landroid/util/Pair;
    .registers 24

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    move/from16 v3, p2

    move-object/from16 v4, p3

    .line 1618
    iget-boolean v1, v0, Lcom/android/server/wifi/WifiConfigManager;->mVerboseLoggingEnabled:Z

    const-string v6, "WifiConfigManager"

    if-eqz v1, :cond_23

    .line 1619
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v5, "Adding/Updating network "

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Landroid/net/wifi/WifiConfiguration;->getPrintableSsid()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v6, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1623
    :cond_23
    iget-object v1, v0, Lcom/android/server/wifi/WifiConfigManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiInjector;->getActiveModeWarden()Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object v1

    .line 1624
    invoke-virtual {v1}, Lcom/android/server/wifi/ActiveModeWarden;->getPrimaryClientModeManager()Lcom/android/server/wifi/ClientModeManager;

    move-result-object v1

    invoke-interface {v1}, Lcom/android/server/wifi/ClientMode;->getSupportedFeaturesBitSet()Ljava/util/BitSet;

    move-result-object v7

    .line 1627
    invoke-direct/range {p0 .. p1}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetwork(Landroid/net/wifi/WifiConfiguration;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v1

    const/4 v5, 0x5

    const/4 v8, 0x1

    const/4 v9, -0x1

    if-nez v1, :cond_62

    .line 1630
    invoke-static {v2, v7, v8}, Lcom/android/server/wifi/WifiConfigurationUtil;->validate(Landroid/net/wifi/WifiConfiguration;Ljava/util/BitSet;Z)Z

    move-result v10

    if-nez v10, :cond_50

    .line 1632
    const-string v0, "Cannot add network with invalid config"

    invoke-static {v6, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1633
    new-instance v0, Landroid/util/Pair;

    new-instance v2, Lcom/android/server/wifi/NetworkUpdateResult;

    invoke-direct {v2, v9, v5}, Lcom/android/server/wifi/NetworkUpdateResult;-><init>(II)V

    invoke-direct {v0, v2, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0

    .line 1639
    :cond_50
    invoke-direct/range {p0 .. p3}, Lcom/android/server/wifi/WifiConfigManager;->createNewInternalWifiConfigurationFromExternal(Landroid/net/wifi/WifiConfiguration;ILjava/lang/String;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v1

    .line 1644
    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v0, v10}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetwork(Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v10

    move-object/from16 v18, v10

    move-object v10, v1

    move-object/from16 v1, v18

    goto :goto_63

    :cond_62
    const/4 v10, 0x0

    .line 1647
    :goto_63
    const-string v11, "UID "

    const/4 v12, 0x0

    if-eqz v1, :cond_c2

    .line 1648
    invoke-static {v2, v7, v12}, Lcom/android/server/wifi/WifiConfigurationUtil;->validate(Landroid/net/wifi/WifiConfiguration;Ljava/util/BitSet;Z)Z

    move-result v10

    if-nez v10, :cond_7e

    .line 1650
    const-string v0, "Cannot update network with invalid config"

    invoke-static {v6, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1651
    new-instance v0, Landroid/util/Pair;

    new-instance v2, Lcom/android/server/wifi/NetworkUpdateResult;

    invoke-direct {v2, v9, v5}, Lcom/android/server/wifi/NetworkUpdateResult;-><init>(II)V

    invoke-direct {v0, v2, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0

    .line 1658
    :cond_7e
    invoke-direct {v0, v1, v3, v4, v8}, Lcom/android/server/wifi/WifiConfigManager;->canModifyNetwork(Landroid/net/wifi/WifiConfiguration;ILjava/lang/String;Z)Z

    move-result v5

    if-nez v5, :cond_ab

    .line 1660
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " does not have permission to update configuration "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1661
    invoke-virtual {v2}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1660
    invoke-static {v6, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1662
    new-instance v0, Landroid/util/Pair;

    new-instance v2, Lcom/android/server/wifi/NetworkUpdateResult;

    const/4 v3, 0x6

    invoke-direct {v2, v9, v3}, Lcom/android/server/wifi/NetworkUpdateResult;-><init>(II)V

    invoke-direct {v0, v2, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0

    .line 1667
    :cond_ab
    iget-object v5, v0, Lcom/android/server/wifi/WifiConfigManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v5, v3}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkSettingsPermission(I)Z

    move-result v5

    if-eqz v5, :cond_bc

    .line 1668
    invoke-virtual {v2}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result v5

    if-nez v5, :cond_bc

    .line 1669
    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/WifiConfigManager;->logUserActionEvents(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;)V

    :cond_bc
    move/from16 v5, p4

    .line 1672
    invoke-direct/range {v0 .. v5}, Lcom/android/server/wifi/WifiConfigManager;->updateExistingInternalWifiConfigurationFromExternal(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;ILjava/lang/String;Z)Landroid/net/wifi/WifiConfiguration;

    move-result-object v10

    .line 1676
    :cond_c2
    invoke-static {v10}, Lcom/android/server/wifi/WifiConfigurationUtil;->addUpgradableSecurityTypeIfNecessary(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v5

    if-nez v5, :cond_d3

    .line 1677
    new-instance v0, Landroid/util/Pair;

    new-instance v2, Lcom/android/server/wifi/NetworkUpdateResult;

    invoke-direct {v2, v9}, Lcom/android/server/wifi/NetworkUpdateResult;-><init>(I)V

    invoke-direct {v0, v2, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0

    .line 1683
    :cond_d3
    invoke-static {v1, v10}, Lcom/android/server/wifi/WifiConfigurationUtil;->hasProxyChanged(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;)Z

    move-result v5

    if-eqz v5, :cond_10a

    .line 1684
    invoke-direct {v0, v3, v4}, Lcom/android/server/wifi/WifiConfigManager;->canModifyProxySettings(ILjava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_10a

    .line 1685
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " does not have permission to modify proxy Settings "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1686
    invoke-virtual {v2}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ". Must have NETWORK_SETTINGS, or be device or profile owner."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1685
    invoke-static {v6, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1688
    new-instance v0, Landroid/util/Pair;

    new-instance v2, Lcom/android/server/wifi/NetworkUpdateResult;

    invoke-direct {v2, v9}, Lcom/android/server/wifi/NetworkUpdateResult;-><init>(I)V

    invoke-direct {v0, v2, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0

    .line 1694
    :cond_10a
    invoke-static {v1, v10}, Lcom/android/server/wifi/WifiConfigurationUtil;->hasRepeaterEnabledChanged(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;)Z

    move-result v5

    if-eqz v5, :cond_14b

    iget-object v5, v0, Lcom/android/server/wifi/WifiConfigManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 1696
    invoke-virtual {v5, v3}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkSettingsPermission(I)Z

    move-result v5

    if-nez v5, :cond_14b

    iget-object v5, v0, Lcom/android/server/wifi/WifiConfigManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 1697
    invoke-virtual {v5, v3}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkConfigOverridePermission(I)Z

    move-result v5

    if-nez v5, :cond_14b

    .line 1698
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " does not have permission to modify Repeater Enabled Settings  , or add a network with Repeater Enabled set to true "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1701
    invoke-virtual {v2}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ". Must have NETWORK_SETTINGS."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1698
    invoke-static {v6, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1702
    new-instance v0, Landroid/util/Pair;

    new-instance v2, Lcom/android/server/wifi/NetworkUpdateResult;

    invoke-direct {v2, v9}, Lcom/android/server/wifi/NetworkUpdateResult;-><init>(I)V

    invoke-direct {v0, v2, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0

    .line 1707
    :cond_14b
    invoke-static {v1, v10}, Lcom/android/server/wifi/WifiConfigurationUtil;->hasMacRandomizationSettingsChanged(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;)Z

    move-result v5

    if-eqz v5, :cond_1b8

    iget-object v5, v0, Lcom/android/server/wifi/WifiConfigManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 1708
    invoke-virtual {v5, v3}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkSettingsPermission(I)Z

    move-result v5

    if-nez v5, :cond_1b8

    iget-object v5, v0, Lcom/android/server/wifi/WifiConfigManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 1709
    invoke-virtual {v5, v3}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkSetupWizardPermission(I)Z

    move-result v5

    if-nez v5, :cond_1b8

    iget-object v5, v0, Lcom/android/server/wifi/WifiConfigManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 1710
    invoke-virtual {v5, v3}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkConfigOverridePermission(I)Z

    move-result v5

    if-nez v5, :cond_1b8

    .line 1711
    invoke-virtual {v10}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result v5

    if-eqz v5, :cond_173

    iget v5, v10, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    if-eq v3, v5, :cond_1b8

    :cond_173
    iget-boolean v5, v2, Landroid/net/wifi/WifiConfiguration;->fromWifiNetworkSuggestion:Z

    if-nez v5, :cond_1b8

    iget-object v5, v0, Lcom/android/server/wifi/WifiConfigManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    iget-object v13, v0, Lcom/android/server/wifi/WifiConfigManager;->mContext:Landroid/content/Context;

    .line 1713
    invoke-virtual {v5, v13}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isDeviceInDemoMode(Landroid/content/Context;)Z

    move-result v5

    if-nez v5, :cond_1b8

    iget-object v5, v0, Lcom/android/server/wifi/WifiConfigManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 1714
    invoke-virtual {v5, v3, v4}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isAdmin(ILjava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_18d

    iget v5, v10, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    if-eq v3, v5, :cond_1b8

    .line 1716
    :cond_18d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " does not have permission to modify MAC randomization Settings "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1717
    invoke-virtual {v2}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ". Must have NETWORK_SETTINGS or NETWORK_SETUP_WIZARD or be in Demo Mode or be the creator adding or updating a passpoint network or be an admin updating their own network."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1716
    invoke-static {v6, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1721
    new-instance v0, Landroid/util/Pair;

    new-instance v2, Lcom/android/server/wifi/NetworkUpdateResult;

    invoke-direct {v2, v9}, Lcom/android/server/wifi/NetworkUpdateResult;-><init>(I)V

    invoke-direct {v0, v2, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0

    .line 1726
    :cond_1b8
    invoke-static {v1, v10}, Lcom/android/server/wifi/WifiConfigurationUtil;->hasSendDhcpHostnameEnabledChanged(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;)Z

    move-result v5

    if-eqz v5, :cond_1f9

    iget-object v5, v0, Lcom/android/server/wifi/WifiConfigManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 1727
    invoke-virtual {v5, v3}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkSettingsPermission(I)Z

    move-result v5

    if-nez v5, :cond_1f9

    iget-object v5, v0, Lcom/android/server/wifi/WifiConfigManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 1728
    invoke-virtual {v5, v3}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkSetupWizardPermission(I)Z

    move-result v5

    if-nez v5, :cond_1f9

    .line 1729
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " does not have permission to modify send DHCP hostname setting "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1730
    invoke-virtual {v2}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ". Must have NETWORK_SETTINGS or NETWORK_SETUP_WIZARD."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1729
    invoke-static {v6, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1732
    new-instance v0, Landroid/util/Pair;

    new-instance v2, Lcom/android/server/wifi/NetworkUpdateResult;

    invoke-direct {v2, v9}, Lcom/android/server/wifi/NetworkUpdateResult;-><init>(I)V

    invoke-direct {v0, v2, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0

    .line 1737
    :cond_1f9
    invoke-virtual {v2}, Landroid/net/wifi/WifiConfiguration;->isEnterprise()Z

    move-result v5

    if-eqz v5, :cond_26e

    iget-object v5, v2, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    .line 1738
    invoke-virtual {v5}, Landroid/net/wifi/WifiEnterpriseConfig;->isEapMethodServerCertUsed()Z

    move-result v5

    if-eqz v5, :cond_26e

    iget-object v5, v2, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    .line 1739
    invoke-virtual {v5}, Landroid/net/wifi/WifiEnterpriseConfig;->isMandatoryParameterSetForServerCertValidation()Z

    move-result v5

    if-nez v5, :cond_26e

    iget-object v5, v2, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    .line 1740
    invoke-virtual {v5}, Landroid/net/wifi/WifiEnterpriseConfig;->isTrustOnFirstUseEnabled()Z

    move-result v5

    if-nez v5, :cond_26e

    .line 1741
    iget-object v5, v0, Lcom/android/server/wifi/WifiConfigManager;->mContext:Landroid/content/Context;

    const-string v11, "android.permission.NETWORK_SETTINGS"

    invoke-virtual {v5, v11, v9, v3}, Landroid/content/Context;->checkPermission(Ljava/lang/String;II)I

    move-result v5

    if-eqz v5, :cond_22e

    iget-object v5, v0, Lcom/android/server/wifi/WifiConfigManager;->mContext:Landroid/content/Context;

    const-string v11, "android.permission.NETWORK_SETUP_WIZARD"

    .line 1743
    invoke-virtual {v5, v11, v9, v3}, Landroid/content/Context;->checkPermission(Ljava/lang/String;II)I

    move-result v5

    if-nez v5, :cond_22c

    goto :goto_22e

    :cond_22c
    move v5, v12

    goto :goto_22f

    :cond_22e
    :goto_22e
    move v5, v8

    .line 1745
    :goto_22f
    iget-object v11, v0, Lcom/android/server/wifi/WifiConfigManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v11}, Lcom/android/server/wifi/WifiInjector;->getWifiGlobals()Lcom/android/server/wifi/WifiGlobals;

    move-result-object v11

    invoke-virtual {v11}, Lcom/android/server/wifi/WifiGlobals;->isInsecureEnterpriseConfigurationAllowed()Z

    move-result v11

    if-eqz v11, :cond_25c

    if-nez v5, :cond_23e

    goto :goto_25c

    .line 1754
    :cond_23e
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v11, "Insecure Enterprise network "

    invoke-direct {v5, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v11, v2, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, " configured by Settings/SUW"

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v6, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1759
    iget-object v5, v10, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {v5, v8}, Landroid/net/wifi/WifiEnterpriseConfig;->setUserApproveNoCaCert(Z)V

    goto :goto_26e

    .line 1747
    :cond_25c
    :goto_25c
    const-string v0, "Enterprise network configuration is missing either a Root CA or a domain name"

    invoke-static {v6, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1749
    new-instance v0, Landroid/util/Pair;

    new-instance v2, Lcom/android/server/wifi/NetworkUpdateResult;

    const/16 v3, 0xa

    invoke-direct {v2, v9, v3}, Lcom/android/server/wifi/NetworkUpdateResult;-><init>(II)V

    invoke-direct {v0, v2, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0

    .line 1765
    :cond_26e
    :goto_26e
    invoke-virtual {v2}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result v5

    if-nez v5, :cond_291

    iget-boolean v5, v2, Landroid/net/wifi/WifiConfiguration;->fromWifiNetworkSuggestion:Z

    if-nez v5, :cond_291

    invoke-virtual {v2}, Landroid/net/wifi/WifiConfiguration;->isEnterprise()Z

    move-result v5

    if-eqz v5, :cond_291

    .line 1766
    iget-object v5, v0, Lcom/android/server/wifi/WifiConfigManager;->mWifiKeyStore:Lcom/android/server/wifi/WifiKeyStore;

    invoke-virtual {v5, v10, v1}, Lcom/android/server/wifi/WifiKeyStore;->updateNetworkKeys(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;)Z

    move-result v5

    if-nez v5, :cond_291

    .line 1767
    new-instance v0, Landroid/util/Pair;

    new-instance v2, Lcom/android/server/wifi/NetworkUpdateResult;

    invoke-direct {v2, v9}, Lcom/android/server/wifi/NetworkUpdateResult;-><init>(I)V

    invoke-direct {v0, v2, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0

    .line 1774
    :cond_291
    invoke-virtual {v2}, Landroid/net/wifi/WifiConfiguration;->isEnterprise()Z

    move-result v5

    if-eqz v5, :cond_2e7

    iget-object v5, v2, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {v5}, Landroid/net/wifi/WifiEnterpriseConfig;->isTrustOnFirstUseEnabled()Z

    move-result v5

    if-eqz v5, :cond_2e7

    const/16 v5, 0x34

    .line 1775
    invoke-virtual {v7, v5}, Ljava/util/BitSet;->get(I)Z

    move-result v5

    if-nez v5, :cond_2b7

    .line 1776
    const-string v0, "Trust On First Use could not be set when Trust On First Use is not supported."

    invoke-static {v6, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1778
    new-instance v0, Landroid/util/Pair;

    new-instance v2, Lcom/android/server/wifi/NetworkUpdateResult;

    invoke-direct {v2, v9}, Lcom/android/server/wifi/NetworkUpdateResult;-><init>(I)V

    invoke-direct {v0, v2, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0

    .line 1782
    :cond_2b7
    iget-object v5, v2, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {v5}, Landroid/net/wifi/WifiEnterpriseConfig;->isEapMethodServerCertUsed()Z

    move-result v5

    if-nez v5, :cond_2cf

    .line 1783
    const-string v0, "Trust On First Use could not be set when the server certificate is not used."

    invoke-static {v6, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1785
    new-instance v0, Landroid/util/Pair;

    new-instance v2, Lcom/android/server/wifi/NetworkUpdateResult;

    invoke-direct {v2, v9}, Lcom/android/server/wifi/NetworkUpdateResult;-><init>(I)V

    invoke-direct {v0, v2, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0

    .line 1788
    :cond_2cf
    iget-object v2, v2, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {v2}, Landroid/net/wifi/WifiEnterpriseConfig;->hasCaCertificate()Z

    move-result v2

    if-eqz v2, :cond_2e7

    .line 1789
    const-string v0, "Trust On First Use could not be set when Root CA certificate is set."

    invoke-static {v6, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1791
    new-instance v0, Landroid/util/Pair;

    new-instance v2, Lcom/android/server/wifi/NetworkUpdateResult;

    invoke-direct {v2, v9}, Lcom/android/server/wifi/NetworkUpdateResult;-><init>(I)V

    invoke-direct {v0, v2, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0

    :cond_2e7
    if-nez v1, :cond_2ec

    move/from16 v17, v8

    goto :goto_2ee

    :cond_2ec
    move/from16 v17, v12

    :goto_2ee
    if-nez v17, :cond_2f9

    .line 1801
    invoke-static {v1, v10}, Lcom/android/server/wifi/WifiConfigurationUtil;->hasIpChanged(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;)Z

    move-result v2

    if-eqz v2, :cond_2f7

    goto :goto_2f9

    :cond_2f7
    move v14, v12

    goto :goto_2fa

    :cond_2f9
    :goto_2f9
    move v14, v8

    :goto_2fa
    if-nez v17, :cond_305

    .line 1804
    invoke-static {v1, v10}, Lcom/android/server/wifi/WifiConfigurationUtil;->hasProxyChanged(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;)Z

    move-result v2

    if-eqz v2, :cond_303

    goto :goto_305

    :cond_303
    move v15, v12

    goto :goto_306

    :cond_305
    :goto_305
    move v15, v8

    :goto_306
    if-nez v17, :cond_312

    .line 1808
    invoke-static {v1, v10}, Lcom/android/server/wifi/WifiConfigurationUtil;->hasCredentialChanged(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;)Z

    move-result v2

    if-eqz v2, :cond_30f

    goto :goto_312

    :cond_30f
    move/from16 v16, v12

    goto :goto_314

    :cond_312
    :goto_312
    move/from16 v16, v8

    :goto_314
    if-eqz v16, :cond_333

    .line 1811
    invoke-virtual {v10}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v2

    invoke-virtual {v2, v12}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setHasEverConnected(Z)V

    .line 1812
    invoke-virtual {v10, v8}, Landroid/net/wifi/WifiConfiguration;->setHasPreSharedKeyChanged(Z)V

    .line 1813
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "Credential changed for netId="

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v5, v10, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v6, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_333
    if-eqz v1, :cond_340

    .line 1820
    :try_start_335
    iget-object v2, v0, Lcom/android/server/wifi/WifiConfigManager;->mConfiguredNetworks:Lcom/android/server/wifi/ConfigurationMap;

    iget v5, v1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v2, v5}, Lcom/android/server/wifi/ConfigurationMap;->remove(I)Landroid/net/wifi/WifiConfiguration;

    goto :goto_340

    :catch_33d
    move-exception v0

    goto/16 :goto_3c0

    .line 1822
    :cond_340
    :goto_340
    iget-object v2, v0, Lcom/android/server/wifi/WifiConfigManager;->mConfiguredNetworks:Lcom/android/server/wifi/ConfigurationMap;

    invoke-virtual {v2, v10}, Lcom/android/server/wifi/ConfigurationMap;->put(Landroid/net/wifi/WifiConfiguration;)Landroid/net/wifi/WifiConfiguration;
    :try_end_345
    .catch Ljava/lang/IllegalArgumentException; {:try_start_335 .. :try_end_345} :catch_33d

    .line 1829
    invoke-direct {v0, v3, v4}, Lcom/android/server/wifi/WifiConfigManager;->removeExcessNetworks(ILjava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_365

    .line 1830
    iget-object v2, v0, Lcom/android/server/wifi/WifiConfigManager;->mConfiguredNetworks:Lcom/android/server/wifi/ConfigurationMap;

    iget v3, v10, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v2, v3}, Lcom/android/server/wifi/ConfigurationMap;->getForAllUsers(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object v2

    if-nez v2, :cond_365

    .line 1831
    const-string v0, "Cannot add network because number of configured networks is maxed."

    invoke-static {v6, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1832
    new-instance v0, Landroid/util/Pair;

    new-instance v2, Lcom/android/server/wifi/NetworkUpdateResult;

    invoke-direct {v2, v9}, Lcom/android/server/wifi/NetworkUpdateResult;-><init>(I)V

    invoke-direct {v0, v2, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0

    .line 1840
    :cond_365
    iget-boolean v2, v10, Landroid/net/wifi/WifiConfiguration;->fromWifiNetworkSuggestion:Z

    if-nez v2, :cond_376

    .line 1841
    invoke-virtual {v10}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result v2

    if-eqz v2, :cond_371

    if-eqz v17, :cond_376

    .line 1842
    :cond_371
    iget v2, v10, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v0, v2}, Lcom/android/server/wifi/WifiConfigManager;->userEnabledNetwork(I)Z

    .line 1846
    :cond_376
    iget-object v2, v0, Lcom/android/server/wifi/WifiConfigManager;->mBackupManagerProxy:Lcom/android/server/wifi/BackupManagerProxy;

    invoke-virtual {v2}, Lcom/android/server/wifi/BackupManagerProxy;->notifyDataChanged()V

    .line 1848
    new-instance v11, Lcom/android/server/wifi/NetworkUpdateResult;

    iget v12, v10, Landroid/net/wifi/WifiConfiguration;->networkId:I

    const/4 v13, 0x0

    invoke-direct/range {v11 .. v17}, Lcom/android/server/wifi/NetworkUpdateResult;-><init>(IIZZZZ)V

    .line 1856
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "addOrUpdateNetworkInternal: added/updated config. netId="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, v10, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " configKey="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1858
    invoke-virtual {v10}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " uid="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v10, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    .line 1859
    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " name="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v10, Landroid/net/wifi/WifiConfiguration;->creatorName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1856
    invoke-direct {v0, v2}, Lcom/android/server/wifi/WifiConfigManager;->localLog(Ljava/lang/String;)V

    .line 1861
    new-instance v0, Landroid/util/Pair;

    invoke-direct {v0, v11, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0

    .line 1824
    :goto_3c0
    const-string v2, "Failed to add network to config map"

    invoke-static {v6, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1825
    new-instance v0, Landroid/util/Pair;

    new-instance v2, Lcom/android/server/wifi/NetworkUpdateResult;

    invoke-direct {v2, v9}, Lcom/android/server/wifi/NetworkUpdateResult;-><init>(I)V

    invoke-direct {v0, v2, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0
.end method

.method private attemptNetworkLinking(Landroid/net/wifi/WifiConfiguration;)V
    .registers 8

    .line 3319
    invoke-static {p1}, Lcom/android/server/wifi/WifiConfigurationUtil;->isConfigLinkable(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v0

    if-nez v0, :cond_8

    goto/16 :goto_6f

    .line 3321
    :cond_8
    iget v0, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiConfigManager;->getScanDetailCacheForNetwork(I)Lcom/android/server/wifi/ScanDetailCache;

    move-result-object v0

    const/4 v1, 0x6

    if-eqz v0, :cond_18

    .line 3324
    invoke-virtual {v0}, Lcom/android/server/wifi/ScanDetailCache;->size()I

    move-result v2

    if-le v2, v1, :cond_18

    goto :goto_6f

    .line 3327
    :cond_18
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetworks()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_20
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/wifi/WifiConfiguration;

    .line 3328
    invoke-virtual {v3}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3b

    goto :goto_20

    .line 3331
    :cond_3b
    iget-boolean v4, v3, Landroid/net/wifi/WifiConfiguration;->ephemeral:Z

    if-eqz v4, :cond_40

    goto :goto_20

    .line 3334
    :cond_40
    invoke-virtual {v3}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v4

    invoke-virtual {v4}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->isNetworkEnabled()Z

    move-result v4

    if-nez v4, :cond_4b

    goto :goto_20

    .line 3340
    :cond_4b
    invoke-static {v3}, Lcom/android/server/wifi/WifiConfigurationUtil;->isConfigLinkable(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v4

    if-nez v4, :cond_52

    goto :goto_20

    .line 3341
    :cond_52
    iget v4, v3, Landroid/net/wifi/WifiConfiguration;->networkId:I

    .line 3342
    invoke-virtual {p0, v4}, Lcom/android/server/wifi/WifiConfigManager;->getScanDetailCacheForNetwork(I)Lcom/android/server/wifi/ScanDetailCache;

    move-result-object v4

    if-eqz v4, :cond_61

    .line 3345
    invoke-virtual {v4}, Lcom/android/server/wifi/ScanDetailCache;->size()I

    move-result v5

    if-le v5, v1, :cond_61

    goto :goto_20

    .line 3349
    :cond_61
    invoke-direct {p0, p1, v3, v0, v4}, Lcom/android/server/wifi/WifiConfigManager;->shouldNetworksBeLinked(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;Lcom/android/server/wifi/ScanDetailCache;Lcom/android/server/wifi/ScanDetailCache;)Z

    move-result v4

    if-eqz v4, :cond_6b

    .line 3351
    invoke-direct {p0, p1, v3}, Lcom/android/server/wifi/WifiConfigManager;->linkNetworks(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;)V

    goto :goto_20

    .line 3353
    :cond_6b
    invoke-direct {p0, p1, v3}, Lcom/android/server/wifi/WifiConfigManager;->unlinkNetworks(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;)V

    goto :goto_20

    :cond_6f
    :goto_6f
    return-void
.end method

.method private canModifyNetwork(Landroid/net/wifi/WifiConfiguration;ILjava/lang/String;Z)Z
    .registers 8

    .line 1176
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result p4

    const/16 v0, 0x3f2

    const/4 v1, 0x1

    if-eqz p4, :cond_c

    if-ne p2, v0, :cond_c

    return v1

    .line 1183
    :cond_c
    iget-object p4, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    if-eqz p4, :cond_19

    if-ne p2, v0, :cond_19

    .line 1185
    invoke-virtual {p4}, Landroid/net/wifi/WifiEnterpriseConfig;->isAuthenticationSimBased()Z

    move-result p4

    if-eqz p4, :cond_19

    return v1

    .line 1201
    :cond_19
    iget-object p4, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 1202
    invoke-virtual {p4, p2, p3}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isOrganizationOwnedDeviceAdmin(ILjava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_22

    return v1

    .line 1210
    :cond_22
    iget p3, p1, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    const/4 p4, 0x0

    if-ne p3, p2, :cond_29

    move v0, v1

    goto :goto_2a

    :cond_29
    move v0, p4

    .line 1214
    :goto_2a
    iget-object v2, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->creatorName:Ljava/lang/String;

    .line 1215
    invoke-virtual {v2, p3, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isOrganizationOwnedDeviceAdmin(ILjava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_51

    if-nez v0, :cond_50

    .line 1220
    iget-object p1, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 1221
    invoke-virtual {p1, p2}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkSettingsPermission(I)Z

    move-result p1

    if-nez p1, :cond_50

    iget-object p1, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 1222
    invoke-virtual {p1, p2}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkSetupWizardPermission(I)Z

    move-result p1

    if-nez p1, :cond_50

    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 1223
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkConfigOverridePermission(I)Z

    move-result p0

    if-eqz p0, :cond_4f

    goto :goto_50

    :cond_4f
    return p4

    :cond_50
    :goto_50
    return v1

    .line 1226
    :cond_51
    iget-object p1, p0, Lcom/android/server/wifi/WifiConfigManager;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    .line 1227
    const-string p3, "wifi_device_owner_configs_lockdown"

    invoke-static {p1, p3, p4}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p1

    if-eqz p1, :cond_60

    goto :goto_79

    .line 1229
    :cond_60
    iget-object p1, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 1231
    invoke-virtual {p1, p2}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkSettingsPermission(I)Z

    move-result p1

    if-nez p1, :cond_7a

    iget-object p1, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 1232
    invoke-virtual {p1, p2}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkSetupWizardPermission(I)Z

    move-result p1

    if-nez p1, :cond_7a

    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 1233
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkConfigOverridePermission(I)Z

    move-result p0

    if-eqz p0, :cond_79

    goto :goto_7a

    :cond_79
    :goto_79
    return p4

    :cond_7a
    :goto_7a
    return v1
.end method

.method private canModifyProxySettings(ILjava/lang/String;)Z
    .registers 6

    .line 4202
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v0, p1, p2}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isAdmin(ILjava/lang/String;)Z

    move-result p2

    .line 4203
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 4204
    invoke-virtual {v0, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkSettingsPermission(I)Z

    move-result v0

    .line 4205
    iget-object v1, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 4206
    invoke-virtual {v1, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkSetupWizardPermission(I)Z

    move-result v1

    .line 4207
    iget-object v2, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 4208
    invoke-virtual {v2, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkManagedProvisioningPermission(I)Z

    move-result v2

    if-nez p2, :cond_5a

    if-nez v0, :cond_5a

    if-nez v1, :cond_5a

    if-nez v2, :cond_5a

    .line 4210
    iget-object v2, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 4212
    invoke-virtual {v2, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkConfigOverridePermission(I)Z

    move-result v2

    if-eqz v2, :cond_29

    goto :goto_5a

    .line 4215
    :cond_29
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiConfigManager;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_58

    .line 4216
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v2, "UID: "

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " cannot modify WifiConfiguration proxy settings. hasNetworkSettings="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, " hasNetworkSetupWizard="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, " Admin="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiConfigManager"

    invoke-static {p1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_58
    const/4 p0, 0x0

    return p0

    :cond_5a
    :goto_5a
    const/4 p0, 0x1

    return p0
.end method

.method private clearConnectChoiceInternal(Landroid/net/wifi/WifiConfiguration;)V
    .registers 3

    .line 4396
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setConnectChoice(Ljava/lang/String;)V

    .line 4397
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setConnectChoiceRssi(I)V

    return-void
.end method

.method private clearInternalData()V
    .registers 2

    .line 3774
    const-string v0, "clearInternalData: Clearing all internal data"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConfigManager;->localLog(Ljava/lang/String;)V

    .line 3775
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mConfiguredNetworks:Lcom/android/server/wifi/ConfigurationMap;

    invoke-virtual {v0}, Lcom/android/server/wifi/ConfigurationMap;->clear()V

    .line 3776
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mUserTemporarilyDisabledList:Lcom/android/server/wifi/util/MissingCounterTimerLockList;

    invoke-virtual {v0}, Lcom/android/server/wifi/util/MissingCounterTimerLockList;->clear()V

    .line 3777
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mNonCarrierMergedNetworksStatusTracker:Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;

    invoke-virtual {v0}, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->clear()V

    .line 3778
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mRandomizedMacAddressMapping:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 3779
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mScanDetailCaches:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 3780
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConfigManager;->clearLastSelectedNetwork()V

    return-void
.end method

.method private clearInternalDataForUser(I)Ljava/util/Set;
    .registers 9

    .line 3794
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "clearInternalUserData: Clearing user internal data for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConfigManager;->localLog(Ljava/lang/String;)V

    .line 3795
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 3797
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetworks()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_88

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/WifiConfiguration;

    .line 3798
    iget-boolean v4, v2, Landroid/net/wifi/WifiConfiguration;->shared:Z

    if-nez v4, :cond_39

    iget-object v4, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    iget v5, v2, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    .line 3799
    invoke-virtual {v4, v5, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->doesUidBelongToUser(II)Z

    move-result v4

    if-nez v4, :cond_3d

    :cond_39
    iget-boolean v4, v2, Landroid/net/wifi/WifiConfiguration;->ephemeral:Z

    if-eqz v4, :cond_1e

    .line 3801
    :cond_3d
    iget v4, v2, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 3802
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "clearInternalUserData: removed config. netId="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v5, v2, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " configKey="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3804
    invoke-virtual {v2}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 3802
    invoke-direct {p0, v4}, Lcom/android/server/wifi/WifiConfigManager;->localLog(Ljava/lang/String;)V

    .line 3805
    iget-object v4, p0, Lcom/android/server/wifi/WifiConfigManager;->mConfiguredNetworks:Lcom/android/server/wifi/ConfigurationMap;

    iget v5, v2, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v4, v5}, Lcom/android/server/wifi/ConfigurationMap;->remove(I)Landroid/net/wifi/WifiConfiguration;

    .line 3806
    iget-object v4, p0, Lcom/android/server/wifi/WifiConfigManager;->mListeners:Ljava/util/Set;

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_72
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1e

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/wifi/WifiConfigManager$OnNetworkUpdateListener;

    const/16 v6, 0x3f2

    .line 3808
    invoke-direct {p0, v2, v3, v6}, Lcom/android/server/wifi/WifiConfigManager;->createExternalWifiConfiguration(Landroid/net/wifi/WifiConfiguration;ZI)Landroid/net/wifi/WifiConfiguration;

    move-result-object v6

    .line 3807
    invoke-interface {v5, v6}, Lcom/android/server/wifi/WifiConfigManager$OnNetworkUpdateListener;->onNetworkRemoved(Landroid/net/wifi/WifiConfiguration;)V

    goto :goto_72

    .line 3812
    :cond_88
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_92

    const/4 p1, 0x0

    .line 3813
    invoke-direct {p0, v3, p1}, Lcom/android/server/wifi/WifiConfigManager;->sendConfiguredNetworkChangedBroadcast(ILandroid/net/wifi/WifiConfiguration;)V

    .line 3815
    :cond_92
    iget-object p1, p0, Lcom/android/server/wifi/WifiConfigManager;->mUserTemporarilyDisabledList:Lcom/android/server/wifi/util/MissingCounterTimerLockList;

    invoke-virtual {p1}, Lcom/android/server/wifi/util/MissingCounterTimerLockList;->clear()V

    .line 3816
    iget-object p1, p0, Lcom/android/server/wifi/WifiConfigManager;->mNonCarrierMergedNetworksStatusTracker:Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;

    invoke-virtual {p1}, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->clear()V

    .line 3817
    iget-object p1, p0, Lcom/android/server/wifi/WifiConfigManager;->mScanDetailCaches:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->clear()V

    .line 3818
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConfigManager;->clearLastSelectedNetwork()V

    return-object v0
.end method

.method private createExternalWifiConfiguration(Landroid/net/wifi/WifiConfiguration;ZI)Landroid/net/wifi/WifiConfiguration;
    .registers 5

    if-nez p1, :cond_f

    .line 799
    const-string p0, "WifiConfigManager"

    const-string p1, "Unexpected null configuration in createExternalWifiConfiguration"

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 800
    new-instance p0, Landroid/net/wifi/WifiConfiguration;

    invoke-direct {p0}, Landroid/net/wifi/WifiConfiguration;-><init>()V

    return-object p0

    .line 802
    :cond_f
    new-instance v0, Landroid/net/wifi/WifiConfiguration;

    invoke-direct {v0, p1}, Landroid/net/wifi/WifiConfiguration;-><init>(Landroid/net/wifi/WifiConfiguration;)V

    if-eqz p2, :cond_19

    .line 804
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConfigManager;->maskPasswordsInWifiConfiguration(Landroid/net/wifi/WifiConfiguration;)V

    :cond_19
    const/16 p2, 0x3f2

    if-eq p3, p2, :cond_28

    const/16 p2, 0x3e8

    if-eq p3, p2, :cond_28

    .line 806
    iget p1, p1, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    if-eq p3, p1, :cond_28

    .line 808
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConfigManager;->maskRandomizedMacAddressInWifiConfiguration(Landroid/net/wifi/WifiConfiguration;)V

    .line 810
    :cond_28
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConfigManager;->isMacRandomizationSupported()Z

    move-result p0

    if-nez p0, :cond_31

    const/4 p0, 0x0

    .line 811
    iput p0, v0, Landroid/net/wifi/WifiConfiguration;->macRandomizationSetting:I

    :cond_31
    return-object v0
.end method

.method private createNewInternalWifiConfigurationFromExternal(Landroid/net/wifi/WifiConfiguration;ILjava/lang/String;)Landroid/net/wifi/WifiConfiguration;
    .registers 7

    .line 1484
    new-instance v0, Landroid/net/wifi/WifiConfiguration;

    invoke-direct {v0}, Landroid/net/wifi/WifiConfiguration;-><init>()V

    .line 1487
    iget v1, p0, Lcom/android/server/wifi/WifiConfigManager;->mNextNetworkId:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/android/server/wifi/WifiConfigManager;->mNextNetworkId:I

    iput v1, v0, Landroid/net/wifi/WifiConfiguration;->networkId:I

    .line 1490
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConfigManager;->setDefaultsInWifiConfiguration(Landroid/net/wifi/WifiConfiguration;)V

    .line 1493
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->convertLegacyFieldsToSecurityParamsIfNeeded()V

    .line 1496
    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/WifiConfigManager;->mergeWithInternalWifiConfiguration(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;)V

    .line 1501
    iget-boolean v1, p1, Landroid/net/wifi/WifiConfiguration;->noInternetAccessExpected:Z

    iput-boolean v1, v0, Landroid/net/wifi/WifiConfiguration;->noInternetAccessExpected:Z

    .line 1502
    iget-boolean v1, p1, Landroid/net/wifi/WifiConfiguration;->ephemeral:Z

    iput-boolean v1, v0, Landroid/net/wifi/WifiConfiguration;->ephemeral:Z

    .line 1503
    iget-boolean v1, p1, Landroid/net/wifi/WifiConfiguration;->osu:Z

    iput-boolean v1, v0, Landroid/net/wifi/WifiConfiguration;->osu:Z

    .line 1504
    iget-boolean v1, p1, Landroid/net/wifi/WifiConfiguration;->fromWifiNetworkSuggestion:Z

    iput-boolean v1, v0, Landroid/net/wifi/WifiConfiguration;->fromWifiNetworkSuggestion:Z

    .line 1505
    iget-boolean v1, p1, Landroid/net/wifi/WifiConfiguration;->fromWifiNetworkSpecifier:Z

    iput-boolean v1, v0, Landroid/net/wifi/WifiConfiguration;->fromWifiNetworkSpecifier:Z

    .line 1506
    iget-boolean v1, p1, Landroid/net/wifi/WifiConfiguration;->useExternalScores:Z

    iput-boolean v1, v0, Landroid/net/wifi/WifiConfiguration;->useExternalScores:Z

    .line 1507
    iget-boolean v1, p1, Landroid/net/wifi/WifiConfiguration;->shared:Z

    iput-boolean v1, v0, Landroid/net/wifi/WifiConfiguration;->shared:Z

    .line 1508
    iget-object v1, p1, Landroid/net/wifi/WifiConfiguration;->updateIdentifier:Ljava/lang/String;

    iput-object v1, v0, Landroid/net/wifi/WifiConfiguration;->updateIdentifier:Ljava/lang/String;

    .line 1509
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getPasspointUniqueId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/net/wifi/WifiConfiguration;->setPasspointUniqueId(Ljava/lang/String;)V

    .line 1518
    iput p2, v0, Landroid/net/wifi/WifiConfiguration;->lastUpdateUid:I

    iput p2, v0, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    if-eqz p3, :cond_44

    goto :goto_4e

    .line 1524
    :cond_44
    iget-object p1, p0, Lcom/android/server/wifi/WifiConfigManager;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/content/pm/PackageManager;->getNameForUid(I)Ljava/lang/String;

    move-result-object p3

    :goto_4e
    iput-object p3, v0, Landroid/net/wifi/WifiConfiguration;->lastUpdateName:Ljava/lang/String;

    iput-object p3, v0, Landroid/net/wifi/WifiConfiguration;->creatorName:Ljava/lang/String;

    .line 1525
    iget-object p1, p0, Lcom/android/server/wifi/WifiConfigManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {p1}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide p1

    iput-wide p1, v0, Landroid/net/wifi/WifiConfiguration;->lastUpdated:J

    const/4 p1, 0x0

    .line 1526
    iput p1, v0, Landroid/net/wifi/WifiConfiguration;->numRebootsSinceLastUse:I

    .line 1527
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConfigManager;->initRandomizedMacForInternalConfig(Landroid/net/wifi/WifiConfiguration;)V

    .line 1528
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkNewerThanB()Z

    move-result p2

    if-eqz p2, :cond_a1

    .line 1529
    invoke-static {}, Lcom/android/wifi/x/android/security/Flags;->aapmFeatureDisableInsecureWifiAutojoin()Z

    move-result p2

    if-eqz p2, :cond_a1

    .line 1530
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getSecurityParamsList()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_74
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_a1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/net/wifi/SecurityParams;

    .line 1531
    invoke-virtual {p3, p1}, Landroid/net/wifi/SecurityParams;->isSecurityType(I)Z

    move-result v1

    if-nez v1, :cond_94

    const/4 v1, 0x1

    .line 1532
    invoke-virtual {p3, v1}, Landroid/net/wifi/SecurityParams;->isSecurityType(I)Z

    move-result v1

    if-nez v1, :cond_94

    const/4 v1, 0x6

    .line 1533
    invoke-virtual {p3, v1}, Landroid/net/wifi/SecurityParams;->isSecurityType(I)Z

    move-result p3

    if-eqz p3, :cond_74

    .line 1535
    :cond_94
    iget p3, v0, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    iget-object v1, v0, Landroid/net/wifi/WifiConfiguration;->creatorName:Ljava/lang/String;

    invoke-direct {p0, p3, v1}, Lcom/android/server/wifi/WifiConfigManager;->isDeviceOwnerProfileOwner(ILjava/lang/String;)Z

    move-result p3

    if-nez p3, :cond_74

    .line 1537
    invoke-virtual {v0, p1}, Landroid/net/wifi/WifiConfiguration;->setAutoJoinInAdvancedProtectionModeEnabled(Z)V

    :cond_a1
    return-object v0
.end method

.method private generateRandomizedMacAddresses()V
    .registers 5

    .line 3927
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetworks()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_8
    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_24

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiConfiguration;

    .line 3928
    sget-object v2, Lcom/android/server/wifi/WifiConfigManager;->DEFAULT_MAC_ADDRESS:Landroid/net/MacAddress;

    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration;->getRandomizedMacAddress()Landroid/net/MacAddress;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 3929
    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiConfigManager;->initRandomizedMacForInternalConfig(Landroid/net/wifi/WifiConfiguration;)V

    goto :goto_8

    :cond_24
    return-void
.end method

.method private static getAltSubjectMatchFromAltSubjectName(Ljava/security/cert/X509Certificate;)Ljava/lang/String;
    .registers 8

    const/4 v0, 0x0

    .line 4627
    :try_start_1
    invoke-virtual {p0}, Ljava/security/cert/X509Certificate;->getSubjectAlternativeNames()Ljava/util/Collection;

    move-result-object p0
    :try_end_5
    .catch Ljava/security/cert/CertificateParsingException; {:try_start_1 .. :try_end_5} :catch_6

    goto :goto_7

    :catch_6
    move-object p0, v0

    :goto_7
    if-nez p0, :cond_a

    return-object v0

    .line 4633
    :cond_a
    invoke-interface {p0}, Ljava/util/Collection;->size()I

    move-result v1

    if-nez v1, :cond_11

    return-object v0

    .line 4635
    :cond_11
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 4636
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_93

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 4637
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x2

    if-eq v4, v3, :cond_2e

    goto :goto_1a

    :cond_2e
    const/4 v3, 0x0

    .line 4638
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    instance-of v5, v5, Ljava/lang/Integer;

    if-nez v5, :cond_38

    goto :goto_1a

    :cond_38
    const/4 v5, 0x1

    .line 4639
    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    instance-of v6, v6, Ljava/lang/String;

    if-nez v6, :cond_42

    goto :goto_1a

    .line 4641
    :cond_42
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 4642
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-ne v5, v3, :cond_59

    .line 4644
    const-string v3, "EMAIL:"

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_69

    :cond_59
    if-ne v4, v3, :cond_61

    .line 4646
    const-string v3, "DNS:"

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_69

    :cond_61
    const/4 v4, 0x6

    if-ne v4, v3, :cond_7a

    .line 4648
    const-string v3, "URI:"

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4653
    :goto_69
    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4654
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1a

    .line 4650
    :cond_7a
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "Ignore type "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " for altSubjectMatch"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "WifiConfigManager"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1a

    .line 4656
    :cond_93
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p0

    if-lez p0, :cond_a0

    .line 4658
    const-string p0, ";"

    invoke-static {p0, v1}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_a0
    return-object v0
.end method

.method private getConfiguredNetworkWithoutMasking(Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;
    .registers 2

    .line 4527
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetwork(Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    if-nez p0, :cond_8

    const/4 p0, 0x0

    return-object p0

    .line 4531
    :cond_8
    new-instance p1, Landroid/net/wifi/WifiConfiguration;

    invoke-direct {p1, p0}, Landroid/net/wifi/WifiConfiguration;-><init>(Landroid/net/wifi/WifiConfiguration;)V

    return-object p1
.end method

.method private getConfiguredNetworks(ZZZI)Ljava/util/List;
    .registers 8

    .line 842
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    .line 843
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetworks()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_d
    :goto_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiConfiguration;

    if-eqz p1, :cond_26

    .line 844
    iget-boolean v2, v1, Landroid/net/wifi/WifiConfiguration;->ephemeral:Z

    if-nez v2, :cond_d

    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result v2

    if-eqz v2, :cond_26

    goto :goto_d

    .line 852
    :cond_26
    invoke-direct {p0, v1, p2, p4}, Lcom/android/server/wifi/WifiConfigManager;->createExternalWifiConfiguration(Landroid/net/wifi/WifiConfiguration;ZI)Landroid/net/wifi/WifiConfiguration;

    move-result-object v1

    invoke-interface {p3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_d

    :cond_2e
    return-object p3
.end method

.method private getCreatorPackageName(Landroid/net/wifi/WifiConfiguration;)Ljava/lang/String;
    .registers 3

    .line 2197
    iget-object p0, p1, Landroid/net/wifi/WifiConfiguration;->creatorName:Ljava/lang/String;

    .line 2200
    const-string p1, ":"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_b

    return-object p0

    :cond_b
    const/4 v0, 0x0

    .line 2204
    invoke-virtual {p0, p1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getInternalConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;
    .registers 4

    const/4 v0, -0x1

    if-ne p1, v0, :cond_5

    const/4 p0, 0x0

    return-object p0

    .line 1097
    :cond_5
    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigManager;->mConfiguredNetworks:Lcom/android/server/wifi/ConfigurationMap;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ConfigurationMap;->getForCurrentUser(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    if-nez p0, :cond_20

    .line 1099
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Cannot find network with networkId "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "WifiConfigManager"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_20
    return-object p0
.end method

.method private getInternalConfiguredNetwork(Landroid/net/wifi/WifiConfiguration;)Landroid/net/wifi/WifiConfiguration;
    .registers 4

    .line 1071
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mConfiguredNetworks:Lcom/android/server/wifi/ConfigurationMap;

    iget v1, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ConfigurationMap;->getForCurrentUser(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-eqz v0, :cond_b

    return-object v0

    .line 1075
    :cond_b
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mConfiguredNetworks:Lcom/android/server/wifi/ConfigurationMap;

    .line 1076
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v1

    .line 1075
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ConfigurationMap;->getByConfigKeyForCurrentUser(Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-eqz v0, :cond_18

    return-object v0

    .line 1080
    :cond_18
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetworkByUpgradableType(Landroid/net/wifi/WifiConfiguration;)Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    if-nez p0, :cond_44

    .line 1082
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Cannot find network with networkId "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " or configKey "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1083
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " or upgradable security type check"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1082
    const-string v0, "WifiConfigManager"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_44
    return-object p0
.end method

.method private getInternalConfiguredNetwork(Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;
    .registers 4

    .line 1109
    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigManager;->mConfiguredNetworks:Lcom/android/server/wifi/ConfigurationMap;

    .line 1110
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ConfigurationMap;->getByConfigKeyForCurrentUser(Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    if-nez p0, :cond_1b

    .line 1112
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Cannot find network with configKey "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "WifiConfigManager"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1b
    return-object p0
.end method

.method private getInternalConfiguredNetworkByUpgradableType(Landroid/net/wifi/WifiConfiguration;)Landroid/net/wifi/WifiConfiguration;
    .registers 7

    .line 1032
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getDefaultSecurityParams()Landroid/net/wifi/SecurityParams;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/SecurityParams;->getSecurityType()I

    move-result v0

    .line 1033
    new-instance v1, Landroid/net/wifi/WifiConfiguration;

    invoke-direct {v1, p1}, Landroid/net/wifi/WifiConfiguration;-><init>(Landroid/net/wifi/WifiConfiguration;)V

    const/4 p1, 0x6

    if-eqz v0, :cond_36

    if-eq v0, p1, :cond_31

    const/4 p1, 0x3

    const/16 v2, 0x9

    if-eq v0, v2, :cond_2d

    const/4 v3, 0x4

    const/4 v4, 0x2

    if-eq v0, v4, :cond_29

    if-eq v0, p1, :cond_25

    if-eq v0, v3, :cond_21

    const/4 p0, 0x0

    return-object p0

    .line 1039
    :cond_21
    invoke-virtual {v1, v4}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(I)V

    goto :goto_39

    .line 1042
    :cond_25
    invoke-virtual {v1, v2}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(I)V

    goto :goto_39

    .line 1036
    :cond_29
    invoke-virtual {v1, v3}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(I)V

    goto :goto_39

    .line 1046
    :cond_2d
    invoke-virtual {v1, p1}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(I)V

    goto :goto_39

    :cond_31
    const/4 p1, 0x0

    .line 1053
    invoke-virtual {v1, p1}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(I)V

    goto :goto_39

    .line 1050
    :cond_36
    invoke-virtual {v1, p1}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(I)V

    .line 1058
    :goto_39
    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigManager;->mConfiguredNetworks:Lcom/android/server/wifi/ConfigurationMap;

    .line 1059
    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object p1

    .line 1058
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ConfigurationMap;->getByConfigKeyForCurrentUser(Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    return-object p0
.end method

.method private getInternalConfiguredNetworks()Ljava/util/Collection;
    .registers 1

    .line 1026
    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigManager;->mConfiguredNetworks:Lcom/android/server/wifi/ConfigurationMap;

    invoke-virtual {p0}, Lcom/android/server/wifi/ConfigurationMap;->valuesForCurrentUser()Ljava/util/Collection;

    move-result-object p0

    return-object p0
.end method

.method private getOrCreateScanDetailCacheForNetwork(Landroid/net/wifi/WifiConfiguration;)Lcom/android/server/wifi/ScanDetailCache;
    .registers 5

    if-nez p1, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 2982
    :cond_4
    iget v0, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiConfigManager;->getScanDetailCacheForNetwork(I)Lcom/android/server/wifi/ScanDetailCache;

    move-result-object v0

    if-nez v0, :cond_25

    .line 2983
    iget v1, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_25

    .line 2984
    new-instance v0, Lcom/android/server/wifi/ScanDetailCache;

    const/16 v1, 0xc0

    const/16 v2, 0x80

    invoke-direct {v0, p1, v1, v2}, Lcom/android/server/wifi/ScanDetailCache;-><init>(Landroid/net/wifi/WifiConfiguration;II)V

    .line 2986
    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigManager;->mScanDetailCaches:Ljava/util/Map;

    iget p1, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_25
    return-object v0
.end method

.method private handleConfigStoreFailure(Z)Z
    .registers 4

    .line 3971
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mBuildProperties:Lcom/android/server/wifi/BuildProperties;

    invoke-interface {v0}, Lcom/android/server/wifi/BuildProperties;->isUserBuild()Z

    move-result v0

    if-nez v0, :cond_a

    const/4 p0, 0x0

    return p0

    .line 3974
    :cond_a
    const-string v0, "WifiConfigManager"

    const-string v1, "Ignoring config store errors on user build"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    if-nez p1, :cond_1b

    .line 3976
    sget-object p1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 3977
    sget-object v0, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    .line 3976
    invoke-direct {p0, p1, p1, v0}, Lcom/android/server/wifi/WifiConfigManager;->loadInternalData(Ljava/util/List;Ljava/util/List;Ljava/util/Map;)V

    goto :goto_20

    .line 3979
    :cond_1b
    sget-object p1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->loadInternalDataFromUserStore(Ljava/util/List;)V

    :goto_20
    const/4 p0, 0x1

    return p0
.end method

.method private handleUserUnlockOrSwitch(I)V
    .registers 4

    .line 3639
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_17

    .line 3640
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Loading from store after user switch/unlock for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiConfigManager"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 3643
    :cond_17
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->loadFromUserStoreAfterUnlockOrSwitch(I)Z

    move-result p1

    if-eqz p1, :cond_23

    .line 3644
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConfigManager;->writeBufferedData()Z

    const/4 p1, 0x0

    .line 3645
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiConfigManager;->mPendingUnlockStoreRead:Z

    :cond_23
    return-void
.end method

.method private initRandomizedMacForInternalConfig(Landroid/net/wifi/WifiConfiguration;)V
    .registers 3

    .line 3912
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->shouldUseNonPersistentRandomization(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 3913
    invoke-static {}, Lcom/android/wifi/x/com/android/net/module/util/MacAddressUtils;->createRandomUnicastAddress()Landroid/net/MacAddress;

    move-result-object v0

    goto :goto_f

    .line 3914
    :cond_b
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getPersistentMacAddress(Landroid/net/wifi/WifiConfiguration;)Landroid/net/MacAddress;

    move-result-object v0

    :goto_f
    if-eqz v0, :cond_14

    .line 3916
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/WifiConfigManager;->setRandomizedMacAddress(Landroid/net/wifi/WifiConfiguration;Landroid/net/MacAddress;)V

    :cond_14
    return-void
.end method

.method private isDeviceOwnerProfileOwner(ILjava/lang/String;)Z
    .registers 4

    .line 1987
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v0, p1, p2}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isDeviceOwner(ILjava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_13

    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 1988
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isProfileOwner(ILjava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_11

    goto :goto_13

    :cond_11
    const/4 p0, 0x0

    return p0

    :cond_13
    :goto_13
    const/4 p0, 0x1

    return p0
.end method

.method private isDeviceOwnerProfileOwnerOrSystem(ILjava/lang/String;)Z
    .registers 4

    .line 1980
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v0, p1, p2}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isDeviceOwner(ILjava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_23

    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 1981
    invoke-virtual {v0, p1, p2}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isProfileOwner(ILjava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_23

    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 1982
    invoke-virtual {v0, p2, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isSystem(Ljava/lang/String;I)Z

    move-result p2

    if-nez p2, :cond_23

    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 1983
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isSignedWithPlatformKey(I)Z

    move-result p0

    if-eqz p0, :cond_21

    goto :goto_23

    :cond_21
    const/4 p0, 0x0

    return p0

    :cond_23
    :goto_23
    const/4 p0, 0x1

    return p0
.end method

.method private isMacRandomizationSupported()Z
    .registers 2

    .line 821
    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigManager;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f02007f

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p0

    return p0
.end method

.method private isNetworkOptInForNonPersistentRandomization(Ljava/lang/String;)Z
    .registers 6

    .line 602
    new-instance v0, Landroid/util/ArraySet;

    iget-object v1, p0, Lcom/android/server/wifi/WifiConfigManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f01001f

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/util/ArraySet;-><init>([Ljava/lang/Object;)V

    .line 604
    iget-object v1, p0, Lcom/android/server/wifi/WifiConfigManager;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    invoke-virtual {v1}, Lcom/android/server/wifi/DeviceConfigFacade;->getNonPersistentMacRandomizationSsidBlocklist()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_4e

    .line 605
    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_26

    goto :goto_4e

    .line 608
    :cond_26
    new-instance v0, Landroid/util/ArraySet;

    iget-object v1, p0, Lcom/android/server/wifi/WifiConfigManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f01001e

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/util/ArraySet;-><init>([Ljava/lang/Object;)V

    .line 610
    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigManager;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    invoke-virtual {p0}, Lcom/android/server/wifi/DeviceConfigFacade;->getNonPersistentMacRandomizationSsidAllowlist()Ljava/util/Set;

    move-result-object p0

    .line 611
    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4c

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4b

    goto :goto_4c

    :cond_4b
    return v2

    :cond_4c
    :goto_4c
    const/4 p0, 0x1

    return p0

    :cond_4e
    :goto_4e
    return v2
.end method

.method private static synthetic lambda$removeExcessNetworks$2(Landroid/net/wifi/WifiConfiguration;)Ljava/lang/Boolean;
    .registers 1

    .line 2086
    iget-boolean p0, p0, Landroid/net/wifi/WifiConfiguration;->isCurrentlyConnected:Z

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic lambda$removeExcessNetworks$5(Landroid/net/wifi/WifiConfiguration;)Ljava/lang/Long;
    .registers 5

    .line 2090
    iget-wide v0, p0, Landroid/net/wifi/WifiConfiguration;->lastConnected:J

    iget-wide v2, p0, Landroid/net/wifi/WifiConfiguration;->lastUpdated:J

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic lambda$updateTrustOnFirstUseFlag$9(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 1

    .line 4760
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->isEnterprise()Z

    move-result p0

    return p0
.end method

.method private linkNetworks(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;)V
    .registers 5

    const/4 v0, 0x1

    .line 3282
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 3270
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiConfigManager;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_2c

    .line 3271
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "linkNetworks will link "

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " and "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3272
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 3271
    const-string v1, "WifiConfigManager"

    invoke-static {v1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 3274
    :cond_2c
    iget-object p0, p2, Landroid/net/wifi/WifiConfiguration;->linkedConfigurations:Ljava/util/HashMap;

    if-nez p0, :cond_37

    .line 3275
    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    iput-object p0, p2, Landroid/net/wifi/WifiConfiguration;->linkedConfigurations:Ljava/util/HashMap;

    .line 3277
    :cond_37
    iget-object p0, p1, Landroid/net/wifi/WifiConfiguration;->linkedConfigurations:Ljava/util/HashMap;

    if-nez p0, :cond_42

    .line 3278
    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    iput-object p0, p1, Landroid/net/wifi/WifiConfiguration;->linkedConfigurations:Ljava/util/HashMap;

    .line 3282
    :cond_42
    iget-object p0, p2, Landroid/net/wifi/WifiConfiguration;->linkedConfigurations:Ljava/util/HashMap;

    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3283
    iget-object p0, p1, Landroid/net/wifi/WifiConfiguration;->linkedConfigurations:Ljava/util/HashMap;

    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private loadFromUserStoreAfterUnlockOrSwitch(I)Z
    .registers 6

    .line 4039
    const-string v0, "WifiConfigManager"

    const/4 v1, 0x1

    :try_start_3
    iget-object v2, p0, Lcom/android/server/wifi/WifiConfigManager;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v3, p0, Lcom/android/server/wifi/WifiConfigManager;->mContext:Landroid/content/Context;

    .line 4041
    invoke-virtual {v2, v3}, Lcom/android/server/wifi/FrameworkFacade;->isNiapModeOn(Landroid/content/Context;)Z

    move-result v2

    .line 4040
    invoke-static {p1, v2}, Lcom/android/server/wifi/WifiConfigStore;->createUserFiles(IZ)Ljava/util/List;

    move-result-object p1

    if-nez p1, :cond_1c

    .line 4043
    const-string p1, "Failed to create user store files"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    :catch_18
    move-exception p1

    goto :goto_2b

    :catch_1a
    move-exception p1

    goto :goto_35

    .line 4046
    :cond_1c
    iget-object v2, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiConfigStore:Lcom/android/server/wifi/WifiConfigStore;

    invoke-virtual {v2, p1}, Lcom/android/server/wifi/WifiConfigStore;->switchUserStoresAndRead(Ljava/util/List;)V
    :try_end_21
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_21} :catch_1a
    .catch Ljava/lang/IllegalStateException; {:try_start_3 .. :try_end_21} :catch_1a
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_3 .. :try_end_21} :catch_18

    .line 4055
    iget-object p1, p0, Lcom/android/server/wifi/WifiConfigManager;->mNetworkListUserStoreData:Lcom/android/server/wifi/NetworkListUserStoreData;

    invoke-virtual {p1}, Lcom/android/server/wifi/NetworkListStoreData;->getConfigurations()Ljava/util/List;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->loadInternalDataFromUserStore(Ljava/util/List;)V

    return v1

    .line 4051
    :goto_2b
    const-string v2, "XML deserialization of store failed. All saved private networks are lost!"

    invoke-static {v0, v2, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 4053
    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiConfigManager;->handleConfigStoreFailure(Z)Z

    move-result p0

    return p0

    .line 4048
    :goto_35
    const-string v2, "Reading from new store failed. All saved private networks are lost!"

    invoke-static {v0, v2, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 4049
    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiConfigManager;->handleConfigStoreFailure(Z)Z

    move-result p0

    return p0
.end method

.method private loadInternalData(Ljava/util/List;Ljava/util/List;Ljava/util/Map;)V
    .registers 4

    .line 3951
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConfigManager;->clearInternalData()V

    .line 3952
    invoke-direct {p0, p1, p3}, Lcom/android/server/wifi/WifiConfigManager;->loadInternalDataFromSharedStore(Ljava/util/List;Ljava/util/Map;)V

    .line 3953
    invoke-direct {p0, p2}, Lcom/android/server/wifi/WifiConfigManager;->loadInternalDataFromUserStore(Ljava/util/List;)V

    .line 3954
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConfigManager;->generateRandomizedMacAddresses()V

    .line 3955
    iget-object p1, p0, Lcom/android/server/wifi/WifiConfigManager;->mConfiguredNetworks:Lcom/android/server/wifi/ConfigurationMap;

    invoke-virtual {p1}, Lcom/android/server/wifi/ConfigurationMap;->sizeForAllUsers()I

    move-result p1

    if-nez p1, :cond_1b

    .line 3956
    const-string p1, "WifiConfigManager"

    const-string p2, "No stored networks found."

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 3961
    :cond_1b
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConfigManager;->resetSimNetworks()V

    const/4 p1, 0x0

    const/4 p2, 0x0

    .line 3962
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/WifiConfigManager;->sendConfiguredNetworkChangedBroadcast(ILandroid/net/wifi/WifiConfiguration;)V

    .line 3963
    iput-boolean p2, p0, Lcom/android/server/wifi/WifiConfigManager;->mPendingStoreRead:Z

    return-void
.end method

.method private loadInternalDataFromSharedStore(Ljava/util/List;Ljava/util/Map;)V
    .registers 9

    .line 3832
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getActiveModeWarden()Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object v0

    .line 3833
    invoke-virtual {v0}, Lcom/android/server/wifi/ActiveModeWarden;->getPrimaryClientModeManager()Lcom/android/server/wifi/ClientModeManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/server/wifi/ClientMode;->getSupportedFeaturesBitSet()Ljava/util/BitSet;

    move-result-object v0

    .line 3835
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_12
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_86

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiConfiguration;

    const/4 v2, 0x1

    .line 3836
    invoke-static {v1, v0, v2}, Lcom/android/server/wifi/WifiConfigurationUtil;->validate(Landroid/net/wifi/WifiConfiguration;Ljava/util/BitSet;Z)Z

    move-result v2

    const-string v3, "WifiConfigManager"

    if-nez v2, :cond_39

    .line 3838
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "Skipping malformed network from shared store: "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_12

    .line 3842
    :cond_39
    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetwork(Landroid/net/wifi/WifiConfiguration;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v2

    if-eqz v2, :cond_58

    .line 3844
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Merging network from shared store "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 3845
    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 3844
    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3846
    invoke-direct {p0, v2, v1}, Lcom/android/server/wifi/WifiConfigManager;->mergeWithInternalWifiConfiguration(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;)V

    goto :goto_12

    .line 3850
    :cond_58
    iget v2, p0, Lcom/android/server/wifi/WifiConfigManager;->mNextNetworkId:I

    add-int/lit8 v4, v2, 0x1

    iput v4, p0, Lcom/android/server/wifi/WifiConfigManager;->mNextNetworkId:I

    iput v2, v1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    .line 3851
    iget-boolean v2, p0, Lcom/android/server/wifi/WifiConfigManager;->mVerboseLoggingEnabled:Z

    if-eqz v2, :cond_79

    .line 3852
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "Adding network from shared store "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 3853
    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 3852
    invoke-static {v3, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 3856
    :cond_79
    :try_start_79
    iget-object v2, p0, Lcom/android/server/wifi/WifiConfigManager;->mConfiguredNetworks:Lcom/android/server/wifi/ConfigurationMap;

    invoke-virtual {v2, v1}, Lcom/android/server/wifi/ConfigurationMap;->put(Landroid/net/wifi/WifiConfiguration;)Landroid/net/wifi/WifiConfiguration;
    :try_end_7e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_79 .. :try_end_7e} :catch_7f

    goto :goto_12

    :catch_7f
    move-exception v1

    .line 3858
    const-string v2, "Failed to add network to config map"

    invoke-static {v3, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_12

    .line 3861
    :cond_86
    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigManager;->mRandomizedMacAddressMapping:Ljava/util/Map;

    invoke-interface {p0, p2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    return-void
.end method

.method private loadInternalDataFromUserStore(Ljava/util/List;)V
    .registers 8

    .line 3871
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getActiveModeWarden()Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object v0

    .line 3872
    invoke-virtual {v0}, Lcom/android/server/wifi/ActiveModeWarden;->getPrimaryClientModeManager()Lcom/android/server/wifi/ClientModeManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/server/wifi/ClientMode;->getSupportedFeaturesBitSet()Ljava/util/BitSet;

    move-result-object v0

    .line 3874
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_12
    :goto_12
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiConfiguration;

    const/4 v2, 0x1

    .line 3875
    invoke-static {v1, v0, v2}, Lcom/android/server/wifi/WifiConfigurationUtil;->validate(Landroid/net/wifi/WifiConfiguration;Ljava/util/BitSet;Z)Z

    move-result v2

    const-string v3, "WifiConfigManager"

    if-nez v2, :cond_39

    .line 3877
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "Skipping malformed network from user store: "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_12

    .line 3881
    :cond_39
    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetwork(Landroid/net/wifi/WifiConfiguration;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v2

    if-eqz v2, :cond_58

    .line 3883
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Merging network from user store "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 3884
    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 3883
    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3885
    invoke-direct {p0, v2, v1}, Lcom/android/server/wifi/WifiConfigManager;->mergeWithInternalWifiConfiguration(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;)V

    goto :goto_12

    .line 3889
    :cond_58
    iget v2, p0, Lcom/android/server/wifi/WifiConfigManager;->mNextNetworkId:I

    add-int/lit8 v4, v2, 0x1

    iput v4, p0, Lcom/android/server/wifi/WifiConfigManager;->mNextNetworkId:I

    iput v2, v1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    .line 3890
    iget-boolean v2, p0, Lcom/android/server/wifi/WifiConfigManager;->mVerboseLoggingEnabled:Z

    if-eqz v2, :cond_79

    .line 3891
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "Adding network from user store "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 3892
    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 3891
    invoke-static {v3, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 3895
    :cond_79
    :try_start_79
    iget-object v2, p0, Lcom/android/server/wifi/WifiConfigManager;->mConfiguredNetworks:Lcom/android/server/wifi/ConfigurationMap;

    invoke-virtual {v2, v1}, Lcom/android/server/wifi/ConfigurationMap;->put(Landroid/net/wifi/WifiConfiguration;)Landroid/net/wifi/WifiConfiguration;
    :try_end_7e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_79 .. :try_end_7e} :catch_7f

    goto :goto_85

    :catch_7f
    move-exception v2

    .line 3897
    const-string v4, "Failed to add network to config map"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3900
    :goto_85
    iget-boolean v2, v1, Landroid/net/wifi/WifiConfiguration;->isMostRecentlyConnected:Z

    if-eqz v2, :cond_12

    .line 3901
    iget-object v2, p0, Lcom/android/server/wifi/WifiConfigManager;->mLruConnectionTracker:Lcom/android/server/wifi/util/LruConnectionTracker;

    invoke-virtual {v2, v1}, Lcom/android/server/wifi/util/LruConnectionTracker;->addNetwork(Landroid/net/wifi/WifiConfiguration;)V

    goto :goto_12

    :cond_8f
    return-void
.end method

.method private localLog(Ljava/lang/String;)V
    .registers 2

    .line 4165
    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigManager;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    if-eqz p0, :cond_7

    .line 4166
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/util/LocalLog;->log(Ljava/lang/String;)V

    :cond_7
    return-void
.end method

.method private logUserActionEvents(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;)V
    .registers 6

    .line 1584
    iget v0, p1, Landroid/net/wifi/WifiConfiguration;->meteredOverride:I

    iget v1, p2, Landroid/net/wifi/WifiConfiguration;->meteredOverride:I

    if-eq v0, v1, :cond_11

    .line 1585
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    .line 1586
    invoke-static {v1}, Lcom/android/server/wifi/WifiMetrics;->convertMeteredOverrideEnumToUserActionEventType(I)I

    move-result v1

    iget v2, p2, Landroid/net/wifi/WifiConfiguration;->networkId:I

    .line 1585
    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/WifiMetrics;->logUserActionEvent(II)V

    .line 1592
    :cond_11
    iget p1, p1, Landroid/net/wifi/WifiConfiguration;->macRandomizationSetting:I

    iget v0, p2, Landroid/net/wifi/WifiConfiguration;->macRandomizationSetting:I

    if-eq p1, v0, :cond_23

    .line 1593
    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    if-nez v0, :cond_1d

    const/4 p1, 0x6

    goto :goto_1e

    :cond_1d
    const/4 p1, 0x5

    .line 1596
    :goto_1e
    iget p2, p2, Landroid/net/wifi/WifiConfiguration;->networkId:I

    .line 1593
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/WifiMetrics;->logUserActionEvent(II)V

    :cond_23
    return-void
.end method

.method private maskPasswordsInWifiConfiguration(Landroid/net/wifi/WifiConfiguration;)V
    .registers 5

    .line 759
    iget-object p0, p1, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    const-string v0, "*"

    if-nez p0, :cond_c

    .line 760
    iput-object v0, p1, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    .line 762
    :cond_c
    iget-object p0, p1, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    if-eqz p0, :cond_25

    const/4 p0, 0x0

    .line 763
    :goto_11
    iget-object v1, p1, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    array-length v2, v1

    if-ge p0, v2, :cond_25

    .line 764
    aget-object v1, v1, p0

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_22

    .line 765
    iget-object v1, p1, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    aput-object v0, v1, p0

    :cond_22
    add-int/lit8 p0, p0, 0x1

    goto :goto_11

    .line 769
    :cond_25
    iget-object p0, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    if-eqz p0, :cond_38

    .line 770
    invoke-virtual {p0}, Landroid/net/wifi/WifiEnterpriseConfig;->getPassword()Ljava/lang/String;

    move-result-object p0

    .line 769
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_38

    .line 771
    iget-object p0, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {p0, v0}, Landroid/net/wifi/WifiEnterpriseConfig;->setPassword(Ljava/lang/String;)V

    :cond_38
    return-void
.end method

.method private maskRandomizedMacAddressInWifiConfiguration(Landroid/net/wifi/WifiConfiguration;)V
    .registers 3

    .line 782
    sget-object v0, Lcom/android/server/wifi/WifiConfigManager;->DEFAULT_MAC_ADDRESS:Landroid/net/MacAddress;

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/WifiConfigManager;->setRandomizedMacAddress(Landroid/net/wifi/WifiConfiguration;Landroid/net/MacAddress;)V

    return-void
.end method

.method private mergeDppSecurityParamsWithInternalWifiConfiguration(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;)V
    .registers 5

    const/16 p0, 0xd

    .line 1280
    invoke-virtual {p2, p0}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result p0

    if-nez p0, :cond_9

    goto :goto_3b

    .line 1284
    :cond_9
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getDppConnector()[B

    move-result-object p0

    array-length p0, p0

    if-eqz p0, :cond_2d

    .line 1285
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getDppCSignKey()[B

    move-result-object p0

    array-length p0, p0

    if-eqz p0, :cond_2d

    .line 1286
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getDppNetAccessKey()[B

    move-result-object p0

    array-length p0, p0

    if-eqz p0, :cond_2d

    .line 1287
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getDppConnector()[B

    move-result-object p0

    .line 1288
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getDppCSignKey()[B

    move-result-object v0

    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getDppNetAccessKey()[B

    move-result-object v1

    .line 1287
    invoke-virtual {p1, p0, v0, v1}, Landroid/net/wifi/WifiConfiguration;->setDppConnectionKeys([B[B[B)V

    .line 1291
    :cond_2d
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getDppPrivateEcKey()[B

    move-result-object p0

    array-length p0, p0

    if-eqz p0, :cond_3b

    .line 1292
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getDppPrivateEcKey()[B

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/net/wifi/WifiConfiguration;->setDppConfigurator([B)V

    :cond_3b
    :goto_3b
    return-void
.end method

.method private mergeSecurityParamsListWithInternalWifiConfiguration(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;)V
    .registers 5

    .line 1239
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getSecurityParamsList()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_12

    .line 1240
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getSecurityParamsList()Ljava/util/List;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(Ljava/util/List;)V

    return-void

    .line 1244
    :cond_12
    invoke-static {p2}, Lcom/android/server/wifi/WifiConfigurationUtil;->addUpgradableSecurityTypeIfNecessary(Landroid/net/wifi/WifiConfiguration;)Z

    .line 1256
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getDefaultSecurityParams()Landroid/net/wifi/SecurityParams;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/wifi/SecurityParams;->getSecurityType()I

    move-result p0

    .line 1257
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getDefaultSecurityParams()Landroid/net/wifi/SecurityParams;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/SecurityParams;->getSecurityType()I

    move-result v0

    if-eq p0, v0, :cond_63

    .line 1259
    invoke-virtual {p1, v0}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result v1

    if-eqz v1, :cond_4f

    .line 1261
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getDefaultSecurityParams()Landroid/net/wifi/SecurityParams;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/wifi/SecurityParams;->isAddedByAutoUpgrade()Z

    move-result v1

    .line 1260
    invoke-virtual {p1, v0, v1}, Landroid/net/wifi/WifiConfiguration;->setSecurityParamsIsAddedByAutoUpgrade(IZ)V

    const/4 v1, 0x2

    if-ne p0, v1, :cond_63

    const/4 p0, 0x4

    if-ne v0, p0, :cond_63

    .line 1264
    iget-object p0, p2, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    const/4 v0, 0x0

    .line 1265
    invoke-static {p0, v0, v0, v0}, Lcom/android/server/wifi/WifiConfigurationUtil;->validatePassword(Ljava/lang/String;ZZZ)Z

    move-result p0

    if-nez p0, :cond_63

    .line 1266
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getSecurityParamsList()Ljava/util/List;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(Ljava/util/List;)V

    return-void

    .line 1268
    :cond_4f
    invoke-virtual {p2, p0}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result v1

    if-eqz v1, :cond_5c

    .line 1269
    invoke-virtual {p1, v0}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(I)V

    .line 1270
    invoke-virtual {p1, p0}, Landroid/net/wifi/WifiConfiguration;->addSecurityParams(I)V

    return-void

    .line 1272
    :cond_5c
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getSecurityParamsList()Ljava/util/List;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(Ljava/util/List;)V

    :cond_63
    return-void
.end method

.method private static mergeTofuConnectionState(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;)I
    .registers 3

    .line 1299
    iget-object p0, p0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {p0}, Landroid/net/wifi/WifiEnterpriseConfig;->getTofuConnectionState()I

    move-result p0

    const/4 v0, 0x2

    if-eq p0, v0, :cond_13

    const/4 v0, 0x3

    if-ne p0, v0, :cond_d

    goto :goto_13

    .line 1305
    :cond_d
    iget-object p0, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {p0}, Landroid/net/wifi/WifiEnterpriseConfig;->isTrustOnFirstUseEnabled()Z

    move-result p0

    :cond_13
    :goto_13
    return p0
.end method

.method private mergeWithInternalWifiConfiguration(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;)V
    .registers 8

    .line 1329
    iget-object v0, p2, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_30

    .line 1331
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_2c

    iget-object v0, p2, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v2, 0x22

    if-eq v0, v2, :cond_2c

    .line 1332
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getSsidTranslator()Lcom/android/server/wifi/SsidTranslator;

    move-result-object v0

    iget-object v2, p2, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 1333
    invoke-static {v2}, Landroid/net/wifi/WifiSsid;->fromString(Ljava/lang/String;)Landroid/net/wifi/WifiSsid;

    move-result-object v2

    .line 1332
    invoke-virtual {v0, v2}, Lcom/android/server/wifi/SsidTranslator;->getTranslatedSsid(Landroid/net/wifi/WifiSsid;)Landroid/net/wifi/WifiSsid;

    move-result-object v0

    .line 1333
    invoke-virtual {v0}, Landroid/net/wifi/WifiSsid;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    goto :goto_30

    .line 1335
    :cond_2c
    iget-object v0, p2, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    iput-object v0, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 1338
    :cond_30
    :goto_30
    iget-object v0, p2, Landroid/net/wifi/WifiConfiguration;->BSSID:Ljava/lang/String;

    if-nez v0, :cond_36

    const/4 v0, 0x0

    goto :goto_3a

    .line 1339
    :cond_36
    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    :goto_3a
    iput-object v0, p1, Landroid/net/wifi/WifiConfiguration;->BSSID:Ljava/lang/String;

    .line 1340
    iget-boolean v0, p2, Landroid/net/wifi/WifiConfiguration;->hiddenSSID:Z

    const/4 v2, 0x1

    if-eqz v0, :cond_44

    .line 1341
    iput-boolean v2, p1, Landroid/net/wifi/WifiConfiguration;->hiddenSSID:Z

    goto :goto_54

    .line 1343
    :cond_44
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getDefaultSecurityParams()Landroid/net/wifi/SecurityParams;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/SecurityParams;->getSecurityType()I

    move-result v0

    .line 1342
    invoke-virtual {p1, v0}, Landroid/net/wifi/WifiConfiguration;->getSecurityParams(I)Landroid/net/wifi/SecurityParams;

    move-result-object v0

    if-eqz v0, :cond_54

    .line 1347
    iput-boolean v1, p1, Landroid/net/wifi/WifiConfiguration;->hiddenSSID:Z

    .line 1350
    :cond_54
    :goto_54
    iget-object v0, p2, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    const-string v3, "*"

    if-eqz v0, :cond_64

    .line 1351
    invoke-virtual {v0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_64

    .line 1352
    iget-object v0, p2, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    iput-object v0, p1, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    .line 1357
    :cond_64
    iget-object v0, p2, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    if-eqz v0, :cond_8c

    move v0, v1

    .line 1359
    :goto_69
    iget-object v4, p1, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    array-length v4, v4

    if-ge v1, v4, :cond_86

    .line 1360
    iget-object v4, p2, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    aget-object v4, v4, v1

    if-eqz v4, :cond_83

    .line 1361
    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_83

    .line 1362
    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    iget-object v4, p2, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    aget-object v4, v4, v1

    aput-object v4, v0, v1

    move v0, v2

    :cond_83
    add-int/lit8 v1, v1, 0x1

    goto :goto_69

    :cond_86
    if-eqz v0, :cond_8c

    .line 1367
    iget v0, p2, Landroid/net/wifi/WifiConfiguration;->wepTxKeyIndex:I

    iput v0, p1, Landroid/net/wifi/WifiConfiguration;->wepTxKeyIndex:I

    .line 1370
    :cond_8c
    iget-object v0, p2, Landroid/net/wifi/WifiConfiguration;->FQDN:Ljava/lang/String;

    if-eqz v0, :cond_92

    .line 1371
    iput-object v0, p1, Landroid/net/wifi/WifiConfiguration;->FQDN:Ljava/lang/String;

    .line 1373
    :cond_92
    iget-object v0, p2, Landroid/net/wifi/WifiConfiguration;->providerFriendlyName:Ljava/lang/String;

    if-eqz v0, :cond_98

    .line 1374
    iput-object v0, p1, Landroid/net/wifi/WifiConfiguration;->providerFriendlyName:Ljava/lang/String;

    .line 1376
    :cond_98
    iget-object v0, p2, Landroid/net/wifi/WifiConfiguration;->roamingConsortiumIds:[J

    if-eqz v0, :cond_a4

    .line 1377
    invoke-virtual {v0}, [J->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [J

    iput-object v0, p1, Landroid/net/wifi/WifiConfiguration;->roamingConsortiumIds:[J

    .line 1380
    :cond_a4
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiConfigManager;->mergeSecurityParamsListWithInternalWifiConfiguration(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;)V

    .line 1381
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiConfigManager;->mergeDppSecurityParamsWithInternalWifiConfiguration(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;)V

    .line 1384
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getIpConfiguration()Landroid/net/IpConfiguration;

    move-result-object p0

    if-eqz p0, :cond_ea

    .line 1385
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getIpAssignment()Landroid/net/IpConfiguration$IpAssignment;

    move-result-object p0

    .line 1386
    sget-object v0, Landroid/net/IpConfiguration$IpAssignment;->UNASSIGNED:Landroid/net/IpConfiguration$IpAssignment;

    if-eq p0, v0, :cond_cb

    .line 1387
    invoke-virtual {p1, p0}, Landroid/net/wifi/WifiConfiguration;->setIpAssignment(Landroid/net/IpConfiguration$IpAssignment;)V

    .line 1388
    sget-object v0, Landroid/net/IpConfiguration$IpAssignment;->STATIC:Landroid/net/IpConfiguration$IpAssignment;

    if-ne p0, v0, :cond_cb

    .line 1389
    new-instance p0, Landroid/net/StaticIpConfiguration;

    .line 1390
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getStaticIpConfiguration()Landroid/net/StaticIpConfiguration;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/StaticIpConfiguration;-><init>(Landroid/net/StaticIpConfiguration;)V

    .line 1389
    invoke-virtual {p1, p0}, Landroid/net/wifi/WifiConfiguration;->setStaticIpConfiguration(Landroid/net/StaticIpConfiguration;)V

    .line 1393
    :cond_cb
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getProxySettings()Landroid/net/IpConfiguration$ProxySettings;

    move-result-object p0

    .line 1394
    sget-object v0, Landroid/net/IpConfiguration$ProxySettings;->UNASSIGNED:Landroid/net/IpConfiguration$ProxySettings;

    if-eq p0, v0, :cond_ea

    .line 1395
    invoke-virtual {p1, p0}, Landroid/net/wifi/WifiConfiguration;->setProxySettings(Landroid/net/IpConfiguration$ProxySettings;)V

    .line 1396
    sget-object v0, Landroid/net/IpConfiguration$ProxySettings;->PAC:Landroid/net/IpConfiguration$ProxySettings;

    if-eq p0, v0, :cond_de

    sget-object v0, Landroid/net/IpConfiguration$ProxySettings;->STATIC:Landroid/net/IpConfiguration$ProxySettings;

    if-ne p0, v0, :cond_ea

    .line 1398
    :cond_de
    new-instance p0, Landroid/net/ProxyInfo;

    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getHttpProxy()Landroid/net/ProxyInfo;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/ProxyInfo;-><init>(Landroid/net/ProxyInfo;)V

    invoke-virtual {p1, p0}, Landroid/net/wifi/WifiConfiguration;->setHttpProxy(Landroid/net/ProxyInfo;)V

    .line 1403
    :cond_ea
    iget-boolean p0, p2, Landroid/net/wifi/WifiConfiguration;->allowAutojoin:Z

    iput-boolean p0, p1, Landroid/net/wifi/WifiConfiguration;->allowAutojoin:Z

    .line 1404
    invoke-static {}, Lcom/android/wifi/x/android/security/Flags;->aapmFeatureDisableInsecureWifiAutojoin()Z

    move-result p0

    if-eqz p0, :cond_fb

    .line 1406
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->isAutoJoinInAdvancedProtectionModeEnabled()Z

    move-result p0

    .line 1405
    invoke-virtual {p1, p0}, Landroid/net/wifi/WifiConfiguration;->setAutoJoinInAdvancedProtectionModeEnabled(Z)V

    .line 1410
    :cond_fb
    iget-object p0, p2, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    if-eqz p0, :cond_125

    .line 1411
    iget-object p0, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    .line 1412
    invoke-virtual {p0}, Landroid/net/wifi/WifiEnterpriseConfig;->isUserApproveNoCaCert()Z

    move-result p0

    .line 1413
    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {v0}, Landroid/net/wifi/WifiEnterpriseConfig;->getTofuDialogState()I

    move-result v0

    .line 1414
    invoke-static {p1, p2}, Lcom/android/server/wifi/WifiConfigManager;->mergeTofuConnectionState(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;)I

    move-result v1

    .line 1415
    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    iget-object v4, p2, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {v2, v4, v3}, Landroid/net/wifi/WifiEnterpriseConfig;->copyFromExternal(Landroid/net/wifi/WifiEnterpriseConfig;Ljava/lang/String;)V

    .line 1417
    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {v2, p0}, Landroid/net/wifi/WifiEnterpriseConfig;->setUserApproveNoCaCert(Z)V

    .line 1418
    iget-object p0, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {p0, v0}, Landroid/net/wifi/WifiEnterpriseConfig;->setTofuDialogState(I)V

    .line 1419
    iget-object p0, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {p0, v1}, Landroid/net/wifi/WifiEnterpriseConfig;->setTofuConnectionState(I)V

    .line 1423
    :cond_125
    iget-boolean p0, p2, Landroid/net/wifi/WifiConfiguration;->meteredHint:Z

    iput-boolean p0, p1, Landroid/net/wifi/WifiConfiguration;->meteredHint:Z

    .line 1424
    iget p0, p2, Landroid/net/wifi/WifiConfiguration;->meteredOverride:I

    iput p0, p1, Landroid/net/wifi/WifiConfiguration;->meteredOverride:I

    .line 1426
    iget-boolean p0, p2, Landroid/net/wifi/WifiConfiguration;->trusted:Z

    iput-boolean p0, p1, Landroid/net/wifi/WifiConfiguration;->trusted:Z

    .line 1427
    iget-boolean p0, p2, Landroid/net/wifi/WifiConfiguration;->oemPaid:Z

    iput-boolean p0, p1, Landroid/net/wifi/WifiConfiguration;->oemPaid:Z

    .line 1428
    iget-boolean p0, p2, Landroid/net/wifi/WifiConfiguration;->oemPrivate:Z

    iput-boolean p0, p1, Landroid/net/wifi/WifiConfiguration;->oemPrivate:Z

    .line 1429
    iget-boolean p0, p2, Landroid/net/wifi/WifiConfiguration;->carrierMerged:Z

    iput-boolean p0, p1, Landroid/net/wifi/WifiConfiguration;->carrierMerged:Z

    .line 1430
    iget-boolean p0, p2, Landroid/net/wifi/WifiConfiguration;->restricted:Z

    iput-boolean p0, p1, Landroid/net/wifi/WifiConfiguration;->restricted:Z

    .line 1433
    iget p0, p2, Landroid/net/wifi/WifiConfiguration;->macRandomizationSetting:I

    iput p0, p1, Landroid/net/wifi/WifiConfiguration;->macRandomizationSetting:I

    .line 1434
    iget p0, p2, Landroid/net/wifi/WifiConfiguration;->carrierId:I

    iput p0, p1, Landroid/net/wifi/WifiConfiguration;->carrierId:I

    .line 1435
    iget-boolean p0, p2, Landroid/net/wifi/WifiConfiguration;->isHomeProviderNetwork:Z

    iput-boolean p0, p1, Landroid/net/wifi/WifiConfiguration;->isHomeProviderNetwork:Z

    .line 1436
    iget p0, p2, Landroid/net/wifi/WifiConfiguration;->subscriptionId:I

    iput p0, p1, Landroid/net/wifi/WifiConfiguration;->subscriptionId:I

    .line 1437
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getSubscriptionGroup()Landroid/os/ParcelUuid;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/net/wifi/WifiConfiguration;->setSubscriptionGroup(Landroid/os/ParcelUuid;)V

    .line 1438
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object p0

    .line 1439
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getConnectChoice()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setConnectChoice(Ljava/lang/String;)V

    .line 1440
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object p0

    .line 1441
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getConnectChoiceRssi()I

    move-result v0

    .line 1440
    invoke-virtual {p0, v0}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setConnectChoiceRssi(I)V

    .line 1442
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getBssidAllowlistInternal()Ljava/util/List;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/net/wifi/WifiConfiguration;->setBssidAllowlist(Ljava/util/List;)V

    .line 1443
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->isRepeaterEnabled()Z

    move-result p0

    invoke-virtual {p1, p0}, Landroid/net/wifi/WifiConfiguration;->setRepeaterEnabled(Z)V

    .line 1444
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->isSendDhcpHostnameEnabled()Z

    move-result p0

    invoke-virtual {p1, p0}, Landroid/net/wifi/WifiConfiguration;->setSendDhcpHostnameEnabled(Z)V

    .line 1445
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->isWifi7Enabled()Z

    move-result p0

    invoke-virtual {p1, p0}, Landroid/net/wifi/WifiConfiguration;->setWifi7Enabled(Z)V

    return-void
.end method

.method private removeExcessNetworks(ILjava/lang/String;)Z
    .registers 7

    .line 2049
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f050068

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    .line 2051
    iget-object v1, p0, Lcom/android/server/wifi/WifiConfigManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f050069

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    .line 2054
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiConfigManager;->isDeviceOwnerProfileOwnerOrSystem(ILjava/lang/String;)Z

    move-result p1

    const/4 p2, 0x0

    if-gez v0, :cond_26

    if-nez p1, :cond_25

    if-gez v1, :cond_26

    :cond_25
    return p2

    :cond_26
    const/16 v2, 0x3f2

    .line 2061
    invoke-virtual {p0, v2}, Lcom/android/server/wifi/WifiConfigManager;->getSavedNetworks(I)Ljava/util/List;

    move-result-object v2

    if-ltz v0, :cond_34

    .line 2063
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    sub-int/2addr v3, v0

    goto :goto_35

    :cond_34
    const/4 v3, -0x1

    :goto_35
    if-nez p1, :cond_4c

    if-ltz v1, :cond_4c

    .line 2067
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result p1

    if-le p1, v1, :cond_4c

    .line 2068
    invoke-virtual {p0, v2}, Lcom/android/server/wifi/WifiConfigManager;->filterNonAppAddedNetworks(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    .line 2069
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr v0, v1

    if-lez v0, :cond_4c

    move-object v2, p1

    move v3, v0

    :cond_4c
    if-gtz v3, :cond_4f

    return p2

    .line 2083
    :cond_4f
    invoke-interface {v2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance p2, Lcom/android/server/wifi/WifiConfigManager$$ExternalSyntheticLambda0;

    invoke-direct {p2}, Lcom/android/server/wifi/WifiConfigManager$$ExternalSyntheticLambda0;-><init>()V

    .line 2084
    invoke-static {p2}, Ljava/util/Comparator;->comparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object p2

    new-instance v0, Lcom/android/server/wifi/WifiConfigManager$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/android/server/wifi/WifiConfigManager$$ExternalSyntheticLambda1;-><init>()V

    .line 2086
    invoke-interface {p2, v0}, Ljava/util/Comparator;->thenComparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object p2

    new-instance v0, Lcom/android/server/wifi/WifiConfigManager$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/android/server/wifi/WifiConfigManager$$ExternalSyntheticLambda2;-><init>()V

    .line 2087
    invoke-interface {p2, v0}, Ljava/util/Comparator;->thenComparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object p2

    new-instance v0, Lcom/android/server/wifi/WifiConfigManager$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lcom/android/server/wifi/WifiConfigManager$$ExternalSyntheticLambda3;-><init>()V

    .line 2088
    invoke-interface {p2, v0}, Ljava/util/Comparator;->thenComparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object p2

    new-instance v0, Lcom/android/server/wifi/WifiConfigManager$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Lcom/android/server/wifi/WifiConfigManager$$ExternalSyntheticLambda4;-><init>()V

    .line 2089
    invoke-interface {p2, v0}, Ljava/util/Comparator;->thenComparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object p2

    new-instance v0, Lcom/android/server/wifi/WifiConfigManager$$ExternalSyntheticLambda5;

    invoke-direct {v0}, Lcom/android/server/wifi/WifiConfigManager$$ExternalSyntheticLambda5;-><init>()V

    .line 2091
    invoke-interface {p2, v0}, Ljava/util/Comparator;->thenComparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object p2

    new-instance v0, Lcom/android/server/wifi/WifiConfigManager$$ExternalSyntheticLambda6;

    invoke-direct {v0}, Lcom/android/server/wifi/WifiConfigManager$$ExternalSyntheticLambda6;-><init>()V

    .line 2101
    invoke-interface {p2, v0}, Ljava/util/Comparator;->thenComparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object p2

    .line 2084
    invoke-interface {p1, p2}, Ljava/util/stream/Stream;->sorted(Ljava/util/Comparator;)Ljava/util/stream/Stream;

    move-result-object p1

    int-to-long v0, v3

    .line 2102
    invoke-interface {p1, v0, v1}, Ljava/util/stream/Stream;->limit(J)Ljava/util/stream/Stream;

    move-result-object p1

    .line 2103
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 2104
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_a9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_dc

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/net/wifi/WifiConfiguration;

    .line 2105
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mConfiguredNetworks:Lcom/android/server/wifi/ConfigurationMap;

    iget v1, p2, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ConfigurationMap;->remove(I)Landroid/net/wifi/WifiConfiguration;

    .line 2106
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "removeExcessNetworks: removed config. netId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p2, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " configKey="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2108
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 2106
    invoke-direct {p0, p2}, Lcom/android/server/wifi/WifiConfigManager;->localLog(Ljava/lang/String;)V

    goto :goto_a9

    :cond_dc
    const/4 p0, 0x1

    return p0
.end method

.method private removeNetworkInternal(Landroid/net/wifi/WifiConfiguration;I)Z
    .registers 6

    .line 2121
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_1b

    .line 2122
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Removing network "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getPrintableSsid()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiConfigManager"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 2127
    :cond_1b
    iget-boolean v0, p1, Landroid/net/wifi/WifiConfiguration;->fromWifiNetworkSuggestion:Z

    if-nez v0, :cond_33

    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result v0

    if-nez v0, :cond_33

    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->isEnterprise()Z

    move-result v0

    if-eqz v0, :cond_33

    .line 2128
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiKeyStore:Lcom/android/server/wifi/WifiKeyStore;

    iget-object v1, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/WifiKeyStore;->removeKeys(Landroid/net/wifi/WifiEnterpriseConfig;Z)V

    .line 2134
    :cond_33
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result v0

    if-nez v0, :cond_44

    iget-boolean v0, p1, Landroid/net/wifi/WifiConfiguration;->fromWifiNetworkSuggestion:Z

    if-nez v0, :cond_44

    .line 2135
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiConfigManager;->removeConnectChoiceFromAllNetworks(Ljava/lang/String;)V

    .line 2137
    :cond_44
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mConfiguredNetworks:Lcom/android/server/wifi/ConfigurationMap;

    iget v1, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ConfigurationMap;->remove(I)Landroid/net/wifi/WifiConfiguration;

    .line 2138
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mScanDetailCaches:Ljava/util/Map;

    iget v1, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2140
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mBackupManagerProxy:Lcom/android/server/wifi/BackupManagerProxy;

    invoke-virtual {v0}, Lcom/android/server/wifi/BackupManagerProxy;->notifyDataChanged()V

    .line 2141
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiBlocklistMonitor:Lcom/android/server/wifi/WifiBlocklistMonitor;

    iget-object v1, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiBlocklistMonitor;->handleNetworkRemoved(Ljava/lang/String;)V

    .line 2143
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "removeNetworkInternal: removed config. netId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " configKey="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2145
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " uid="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2146
    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " name="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/android/server/wifi/WifiConfigManager;->mContext:Landroid/content/Context;

    .line 2147
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/content/pm/PackageManager;->getNameForUid(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2143
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->localLog(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0
.end method

.method private removeUserChoiceFromDisabledNetwork(Ljava/lang/String;I)V
    .registers 8

    .line 3523
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetworks()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_8
    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiConfiguration;

    .line 3524
    iget-object v2, v1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-static {v2, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_24

    iget-object v2, v1, Landroid/net/wifi/WifiConfiguration;->FQDN:Ljava/lang/String;

    invoke-static {v2, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 3525
    :cond_24
    iget-object v2, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v2, p2}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkSettingsPermission(I)Z

    move-result v2

    if-eqz v2, :cond_34

    .line 3526
    iget-object v2, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    const/4 v3, 0x2

    iget v4, v1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v2, v3, v4}, Lcom/android/server/wifi/WifiMetrics;->logUserActionEvent(II)V

    .line 3529
    :cond_34
    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/android/server/wifi/WifiConfigManager;->removeConnectChoiceFromAllNetworks(Ljava/lang/String;)V

    goto :goto_8

    :cond_3c
    return-void
.end method

.method private saveToScanDetailCacheForNetwork(Landroid/net/wifi/WifiConfiguration;Lcom/android/server/wifi/ScanDetail;)V
    .registers 6

    .line 3000
    invoke-virtual {p2}, Lcom/android/server/wifi/ScanDetail;->getScanResult()Landroid/net/wifi/ScanResult;

    move-result-object v0

    .line 3002
    iget-object v1, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiScoreCard;->lookupNetwork(Ljava/lang/String;)Lcom/android/server/wifi/WifiScoreCard$PerNetwork;

    move-result-object v1

    .line 3003
    iget v2, v0, Landroid/net/wifi/ScanResult;->frequency:I

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->addFrequency(I)V

    .line 3004
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getOrCreateScanDetailCacheForNetwork(Landroid/net/wifi/WifiConfiguration;)Lcom/android/server/wifi/ScanDetailCache;

    move-result-object p0

    if-nez p0, :cond_2f

    .line 3006
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Could not allocate scan cache for "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getPrintableSsid()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiConfigManager"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 3011
    :cond_2f
    iget-boolean p1, p1, Landroid/net/wifi/WifiConfiguration;->ephemeral:Z

    if-eqz p1, :cond_36

    const/4 p1, 0x1

    .line 3014
    iput-boolean p1, v0, Landroid/net/wifi/ScanResult;->untrusted:Z

    .line 3018
    :cond_36
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/ScanDetailCache;->put(Lcom/android/server/wifi/ScanDetail;)V

    return-void
.end method

.method private sendConfiguredNetworkChangedBroadcast(ILandroid/net/wifi/WifiConfiguration;)V
    .registers 12

    .line 1144
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.net.wifi.CONFIGURED_NETWORKS_CHANGE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v2, 0x4000000

    .line 1145
    invoke-virtual {v0, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1146
    const-string v3, "multipleChanges"

    const/4 v4, 0x1

    invoke-virtual {v0, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 1147
    const-string v5, "changeReason"

    invoke-virtual {v0, v5, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1148
    iget-object v6, p0, Lcom/android/server/wifi/WifiConfigManager;->mContext:Landroid/content/Context;

    sget-object v7, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    const-string v8, "android.permission.ACCESS_WIFI_STATE"

    invoke-virtual {v6, v0, v7, v8}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;Ljava/lang/String;)V

    .line 1151
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1152
    invoke-virtual {v0, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    if-nez p2, :cond_2c

    move v1, v4

    goto :goto_2d

    :cond_2c
    const/4 v1, 0x0

    .line 1153
    :goto_2d
    invoke-virtual {v0, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 1154
    invoke-virtual {v0, v5, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    if-nez p2, :cond_37

    const/4 p1, 0x0

    goto :goto_3c

    :cond_37
    const/4 p1, -0x1

    .line 1156
    invoke-direct {p0, p2, v4, p1}, Lcom/android/server/wifi/WifiConfigManager;->createExternalWifiConfiguration(Landroid/net/wifi/WifiConfiguration;ZI)Landroid/net/wifi/WifiConfiguration;

    move-result-object p1

    .line 1155
    :goto_3c
    const-string p2, "wifiConfiguration"

    invoke-virtual {v0, p2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 1157
    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigManager;->mContext:Landroid/content/Context;

    sget-object p1, Landroid/os/UserHandle;->SYSTEM:Landroid/os/UserHandle;

    const-string p2, "android.permission.NETWORK_STACK"

    invoke-virtual {p0, v0, p1, p2}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;Ljava/lang/String;)V

    return-void
.end method

.method private sendNetworkSelectionStatusChangedUpdate(Landroid/net/wifi/WifiConfiguration;II)V
    .registers 8

    const/16 v0, 0x3f2

    const/4 v1, 0x1

    if-eqz p2, :cond_44

    if-eq p2, v1, :cond_2a

    const/4 v2, 0x2

    if-eq p2, v2, :cond_b

    goto :goto_5e

    .line 2428
    :cond_b
    iget-object p2, p0, Lcom/android/server/wifi/WifiConfigManager;->mListeners:Ljava/util/Set;

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_11
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5e

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/WifiConfigManager$OnNetworkUpdateListener;

    .line 2429
    new-instance v3, Landroid/net/wifi/WifiConfiguration;

    invoke-direct {v3, p1}, Landroid/net/wifi/WifiConfiguration;-><init>(Landroid/net/wifi/WifiConfiguration;)V

    .line 2431
    invoke-direct {p0, p1, v1, v0}, Lcom/android/server/wifi/WifiConfigManager;->createExternalWifiConfiguration(Landroid/net/wifi/WifiConfiguration;ZI)Landroid/net/wifi/WifiConfiguration;

    move-result-object v3

    .line 2430
    invoke-interface {v2, v3, p3}, Lcom/android/server/wifi/WifiConfigManager$OnNetworkUpdateListener;->onNetworkPermanentlyDisabled(Landroid/net/wifi/WifiConfiguration;I)V

    goto :goto_11

    .line 2421
    :cond_2a
    iget-object p2, p0, Lcom/android/server/wifi/WifiConfigManager;->mListeners:Ljava/util/Set;

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_30
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5e

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/WifiConfigManager$OnNetworkUpdateListener;

    .line 2423
    invoke-direct {p0, p1, v1, v0}, Lcom/android/server/wifi/WifiConfigManager;->createExternalWifiConfiguration(Landroid/net/wifi/WifiConfiguration;ZI)Landroid/net/wifi/WifiConfiguration;

    move-result-object v3

    .line 2422
    invoke-interface {v2, v3, p3}, Lcom/android/server/wifi/WifiConfigManager$OnNetworkUpdateListener;->onNetworkTemporarilyDisabled(Landroid/net/wifi/WifiConfiguration;I)V

    goto :goto_30

    .line 2415
    :cond_44
    iget-object p2, p0, Lcom/android/server/wifi/WifiConfigManager;->mListeners:Ljava/util/Set;

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_4a
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_5e

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/android/server/wifi/WifiConfigManager$OnNetworkUpdateListener;

    .line 2417
    invoke-direct {p0, p1, v1, v0}, Lcom/android/server/wifi/WifiConfigManager;->createExternalWifiConfiguration(Landroid/net/wifi/WifiConfiguration;ZI)Landroid/net/wifi/WifiConfiguration;

    move-result-object v2

    .line 2416
    invoke-interface {p3, v2}, Lcom/android/server/wifi/WifiConfigManager$OnNetworkUpdateListener;->onNetworkEnabled(Landroid/net/wifi/WifiConfiguration;)V

    goto :goto_4a

    :cond_5e
    :goto_5e
    return-void
.end method

.method private setConnectChoiceInternal(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;I)V
    .registers 6

    .line 4401
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setConnectChoice(Ljava/lang/String;)V

    .line 4402
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v0

    invoke-virtual {v0, p3}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setConnectChoiceRssi(I)V

    .line 4403
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Add connect choice key: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " rssi: "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " to "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4404
    invoke-static {p1}, Lcom/android/server/wifi/WifiNetworkSelector;->toNetworkString(Landroid/net/wifi/WifiConfiguration;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 4403
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->localLog(Ljava/lang/String;)V

    return-void
.end method

.method private setDefaultsInWifiConfiguration(Landroid/net/wifi/WifiConfiguration;)V
    .registers 3

    .line 1463
    sget-object p0, Landroid/net/IpConfiguration$IpAssignment;->DHCP:Landroid/net/IpConfiguration$IpAssignment;

    invoke-virtual {p1, p0}, Landroid/net/wifi/WifiConfiguration;->setIpAssignment(Landroid/net/IpConfiguration$IpAssignment;)V

    .line 1464
    sget-object p0, Landroid/net/IpConfiguration$ProxySettings;->NONE:Landroid/net/IpConfiguration$ProxySettings;

    invoke-virtual {p1, p0}, Landroid/net/wifi/WifiConfiguration;->setProxySettings(Landroid/net/IpConfiguration$ProxySettings;)V

    const/4 p0, 0x1

    .line 1466
    iput p0, p1, Landroid/net/wifi/WifiConfiguration;->status:I

    .line 1467
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object p0

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setNetworkSelectionStatus(I)V

    .line 1469
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object p0

    const/4 p1, 0x7

    invoke-virtual {p0, p1}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setNetworkSelectionDisableReason(I)V

    return-void
.end method

.method private setLastSelectedNetwork(I)V
    .registers 4

    .line 2915
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_17

    .line 2916
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Setting last selected network to "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiConfigManager"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 2918
    :cond_17
    iput p1, p0, Lcom/android/server/wifi/WifiConfigManager;->mLastSelectedNetworkId:I

    .line 2919
    iget-object p1, p0, Lcom/android/server/wifi/WifiConfigManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {p1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mLastSelectedTimeStamp:J

    return-void
.end method

.method private setNetworkStatus(Landroid/net/wifi/WifiConfiguration;I)V
    .registers 3

    .line 2359
    iput p2, p1, Landroid/net/wifi/WifiConfiguration;->status:I

    const/4 p2, 0x2

    .line 2360
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/WifiConfigManager;->sendConfiguredNetworkChangedBroadcast(ILandroid/net/wifi/WifiConfiguration;)V

    return-void
.end method

.method private setRandomizedMacAddress(Landroid/net/wifi/WifiConfiguration;Landroid/net/MacAddress;)V
    .registers 5

    .line 682
    invoke-virtual {p1, p2}, Landroid/net/wifi/WifiConfiguration;->setRandomizedMacAddress(Landroid/net/MacAddress;)V

    .line 683
    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {p0}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide v0

    iput-wide v0, p1, Landroid/net/wifi/WifiConfiguration;->randomizedMacLastModifiedTimeMs:J

    return-void
.end method

.method private setRandomizedMacToPersistentMac(Landroid/net/wifi/WifiConfiguration;)Landroid/net/MacAddress;
    .registers 4

    .line 694
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getPersistentMacAddress(Landroid/net/wifi/WifiConfiguration;)Landroid/net/MacAddress;

    move-result-object v0

    if-eqz v0, :cond_1a

    .line 695
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getRandomizedMacAddress()Landroid/net/MacAddress;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11

    goto :goto_1a

    .line 698
    :cond_11
    iget p1, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p1

    .line 699
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/WifiConfigManager;->setRandomizedMacAddress(Landroid/net/wifi/WifiConfiguration;Landroid/net/MacAddress;)V

    :cond_1a
    :goto_1a
    return-object v0
.end method

.method private setUserConnectChoice(II)Z
    .registers 6

    .line 4344
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "userSelectNetwork: network ID="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConfigManager;->localLog(Ljava/lang/String;)V

    .line 4345
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_31

    .line 4347
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1f

    goto :goto_31

    .line 4353
    :cond_1f
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->isNetworkEnabled()Z

    move-result p1

    if-nez p1, :cond_2c

    .line 4354
    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/WifiConfigManager;->updateNetworkSelectionStatus(Landroid/net/wifi/WifiConfiguration;I)Z

    .line 4357
    :cond_2c
    invoke-virtual {p0, v0, p2}, Lcom/android/server/wifi/WifiConfigManager;->setLegacyUserConnectChoice(Landroid/net/wifi/WifiConfiguration;I)Z

    move-result p0

    return p0

    .line 4348
    :cond_31
    :goto_31
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "userSelectNetwork: Invalid configuration with nid="

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->localLog(Ljava/lang/String;)V

    return v1
.end method

.method private shouldEnableNonPersistentRandomizationOnOpenNetwork(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 3

    .line 593
    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigManager;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f020014

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p0

    const/4 v0, 0x0

    if-nez p0, :cond_11

    return v0

    .line 597
    :cond_11
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->hasEverConnected()Z

    move-result p0

    if-eqz p0, :cond_27

    .line 598
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->hasNeverDetectedCaptivePortal()Z

    move-result p0

    if-eqz p0, :cond_27

    const/4 p0, 0x1

    return p0

    :cond_27
    return v0
.end method

.method private shouldNetworksBeLinked(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;Lcom/android/server/wifi/ScanDetailCache;Lcom/android/server/wifi/ScanDetailCache;)Z
    .registers 16

    .line 3207
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f020088

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1b

    .line 3209
    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    iget-object v2, p2, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    invoke-static {v0, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1b

    return v1

    .line 3216
    :cond_1b
    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->defaultGwMacAddress:Ljava/lang/String;

    if-eqz v0, :cond_2e

    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->defaultGwMacAddress:Ljava/lang/String;

    const/4 v6, 0x0

    const/16 v7, 0xe

    const/4 v3, 0x1

    const/4 v4, 0x0

    .line 3217
    const-string v5, "00:00:5E:00:01"

    invoke-virtual/range {v2 .. v7}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result v0

    if-nez v0, :cond_41

    :cond_2e
    iget-object v0, p2, Landroid/net/wifi/WifiConfiguration;->defaultGwMacAddress:Ljava/lang/String;

    if-eqz v0, :cond_42

    iget-object v2, p2, Landroid/net/wifi/WifiConfiguration;->defaultGwMacAddress:Ljava/lang/String;

    const/4 v6, 0x0

    const/16 v7, 0xe

    const/4 v3, 0x1

    const/4 v4, 0x0

    .line 3220
    const-string v5, "00:00:5E:00:01"

    invoke-virtual/range {v2 .. v7}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result v0

    if-eqz v0, :cond_42

    :cond_41
    return v1

    .line 3226
    :cond_42
    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->defaultGwMacAddress:Ljava/lang/String;

    const/4 v2, 0x1

    const-string v3, " and "

    const-string v4, "WifiConfigManager"

    if-eqz v0, :cond_84

    iget-object v0, p2, Landroid/net/wifi/WifiConfiguration;->defaultGwMacAddress:Ljava/lang/String;

    if-eqz v0, :cond_84

    .line 3228
    iget-object p3, p1, Landroid/net/wifi/WifiConfiguration;->defaultGwMacAddress:Ljava/lang/String;

    iget-object p4, p2, Landroid/net/wifi/WifiConfiguration;->defaultGwMacAddress:Ljava/lang/String;

    invoke-virtual {p3, p4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_83

    .line 3229
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiConfigManager;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_82

    .line 3230
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p3, "shouldNetworksBeLinked link due to same gw "

    invoke-direct {p0, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p2, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " GW "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->defaultGwMacAddress:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_82
    return v2

    :cond_83
    return v1

    .line 3241
    :cond_84
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v5, 0x7f020011

    invoke-virtual {v0, v5}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-nez v0, :cond_94

    return v1

    :cond_94
    if-eqz p3, :cond_fd

    if-eqz p4, :cond_fd

    .line 3246
    invoke-virtual {p3}, Lcom/android/server/wifi/ScanDetailCache;->keySet()Ljava/util/Collection;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_a0
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_fd

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Ljava/lang/String;

    .line 3247
    invoke-virtual {p4}, Lcom/android/server/wifi/ScanDetailCache;->keySet()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_b5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_a0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v8, v6

    check-cast v8, Ljava/lang/String;

    const/4 v9, 0x0

    const/16 v10, 0x10

    const/4 v6, 0x1

    const/4 v7, 0x0

    .line 3248
    invoke-virtual/range {v5 .. v10}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result v6

    if-eqz v6, :cond_b5

    .line 3250
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiConfigManager;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_fc

    .line 3251
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p3, "shouldNetworksBeLinked link due to DBDC BSSID match "

    invoke-direct {p0, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p2, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " bssida "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " bssidb "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_fc
    return v2

    :cond_fd
    return v1
.end method

.method private startBufferedWriteAlarm()V
    .registers 9

    .line 4076
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mBufferedWritePending:Z

    if-nez v0, :cond_1d

    .line 4077
    iget-object v1, p0, Lcom/android/server/wifi/WifiConfigManager;->mAlarmManager:Landroid/app/AlarmManager;

    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mClock:Lcom/android/server/wifi/Clock;

    .line 4079
    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v2

    const-wide/16 v4, 0x2710

    add-long v3, v2, v4

    iget-object v6, p0, Lcom/android/server/wifi/WifiConfigManager;->mBufferedWriteListener:Landroid/app/AlarmManager$OnAlarmListener;

    iget-object v7, p0, Lcom/android/server/wifi/WifiConfigManager;->mHandler:Landroid/os/Handler;

    const/4 v2, 0x2

    .line 4077
    const-string v5, "WriteBufferAlarm"

    invoke-virtual/range {v1 .. v7}, Landroid/app/AlarmManager;->set(IJLjava/lang/String;Landroid/app/AlarmManager$OnAlarmListener;Landroid/os/Handler;)V

    const/4 v0, 0x1

    .line 4083
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mBufferedWritePending:Z

    :cond_1d
    return-void
.end method

.method private stopBufferedWriteAlarm()V
    .registers 3

    .line 4089
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mBufferedWritePending:Z

    if-eqz v0, :cond_e

    .line 4090
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mAlarmManager:Landroid/app/AlarmManager;

    iget-object v1, p0, Lcom/android/server/wifi/WifiConfigManager;->mBufferedWriteListener:Landroid/app/AlarmManager$OnAlarmListener;

    invoke-virtual {v0, v1}, Landroid/app/AlarmManager;->cancel(Landroid/app/AlarmManager$OnAlarmListener;)V

    const/4 v0, 0x0

    .line 4091
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mBufferedWritePending:Z

    :cond_e
    return-void
.end method

.method private unlinkNetworks(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;)V
    .registers 8

    .line 3293
    iget-object v0, p2, Landroid/net/wifi/WifiConfiguration;->linkedConfigurations:Ljava/util/HashMap;

    const-string v1, " from "

    const-string v2, "unlinkNetworks un-link "

    const-string v3, "WifiConfigManager"

    if-eqz v0, :cond_40

    iget-object v0, p2, Landroid/net/wifi/WifiConfiguration;->linkedConfigurations:Ljava/util/HashMap;

    .line 3294
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_40

    .line 3295
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_37

    .line 3296
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3297
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3296
    invoke-static {v3, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 3299
    :cond_37
    iget-object v0, p2, Landroid/net/wifi/WifiConfiguration;->linkedConfigurations:Ljava/util/HashMap;

    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3301
    :cond_40
    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->linkedConfigurations:Ljava/util/HashMap;

    if-eqz v0, :cond_7a

    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->linkedConfigurations:Ljava/util/HashMap;

    .line 3302
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_7a

    .line 3303
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiConfigManager;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_71

    .line 3304
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3305
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 3304
    invoke-static {v3, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 3307
    :cond_71
    iget-object p0, p1, Landroid/net/wifi/WifiConfiguration;->linkedConfigurations:Ljava/util/HashMap;

    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_7a
    return-void
.end method

.method private updateExistingInternalWifiConfigurationFromExternal(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;ILjava/lang/String;Z)Landroid/net/wifi/WifiConfiguration;
    .registers 7

    .line 1560
    new-instance v0, Landroid/net/wifi/WifiConfiguration;

    invoke-direct {v0, p1}, Landroid/net/wifi/WifiConfiguration;-><init>(Landroid/net/wifi/WifiConfiguration;)V

    .line 1563
    invoke-direct {p0, v0, p2}, Lcom/android/server/wifi/WifiConfigManager;->mergeWithInternalWifiConfiguration(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;)V

    .line 1566
    iput p3, v0, Landroid/net/wifi/WifiConfiguration;->lastUpdateUid:I

    if-eqz p4, :cond_d

    goto :goto_17

    .line 1568
    :cond_d
    iget-object p1, p0, Lcom/android/server/wifi/WifiConfigManager;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    invoke-virtual {p1, p3}, Landroid/content/pm/PackageManager;->getNameForUid(I)Ljava/lang/String;

    move-result-object p4

    :goto_17
    iput-object p4, v0, Landroid/net/wifi/WifiConfiguration;->lastUpdateName:Ljava/lang/String;

    .line 1569
    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {p0}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide p0

    iput-wide p0, v0, Landroid/net/wifi/WifiConfiguration;->lastUpdated:J

    const/4 p0, 0x0

    .line 1570
    iput p0, v0, Landroid/net/wifi/WifiConfiguration;->numRebootsSinceLastUse:I

    if-eqz p5, :cond_2c

    .line 1572
    iget-object p0, v0, Landroid/net/wifi/WifiConfiguration;->lastUpdateName:Ljava/lang/String;

    iput-object p0, v0, Landroid/net/wifi/WifiConfiguration;->creatorName:Ljava/lang/String;

    .line 1573
    iput p3, v0, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    :cond_2c
    return-object v0
.end method

.method private updateLastConnectUid(II)Z
    .registers 6

    .line 2597
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiConfigManager"

    if-eqz v0, :cond_17

    .line 2598
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Update network last connect UID for "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 2600
    :cond_17
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v0, p2}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->doesUidBelongToCurrentUserOrDeviceOwner(I)Z

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_37

    .line 2601
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "UID "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " not visible to the current user"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 2604
    :cond_37
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    if-nez p0, :cond_3e

    return v2

    .line 2608
    :cond_3e
    iput p2, p0, Landroid/net/wifi/WifiConfiguration;->lastConnectUid:I

    const/4 p0, 0x1

    return p0
.end method

.method private updateNetworkSelectionStatus(Landroid/net/wifi/WifiConfiguration;I)Z
    .registers 8

    .line 2388
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v0

    .line 2389
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getNetworkSelectionStatus()I

    move-result v0

    .line 2390
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getDisableReasonCounter(I)I

    move-result v1

    .line 2392
    iget-object v3, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiBlocklistMonitor:Lcom/android/server/wifi/WifiBlocklistMonitor;

    invoke-virtual {v3, p1, p2}, Lcom/android/server/wifi/WifiBlocklistMonitor;->updateNetworkSelectionStatus(Landroid/net/wifi/WifiConfiguration;I)Z

    move-result v3

    if-nez v3, :cond_1b

    const/4 p0, 0x0

    return p0

    .line 2395
    :cond_1b
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v3

    .line 2396
    invoke-virtual {v3}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getNetworkSelectionStatus()I

    move-result v3

    .line 2397
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getDisableReasonCounter(I)I

    move-result v4

    if-eq v0, v3, :cond_34

    .line 2400
    invoke-direct {p0, p1, v3, p2}, Lcom/android/server/wifi/WifiConfigManager;->sendNetworkSelectionStatusChangedUpdate(Landroid/net/wifi/WifiConfiguration;II)V

    .line 2401
    invoke-direct {p0, v2, p1}, Lcom/android/server/wifi/WifiConfigManager;->sendConfiguredNetworkChangedBroadcast(ILandroid/net/wifi/WifiConfiguration;)V

    goto :goto_39

    :cond_34
    if-eq v1, v4, :cond_39

    .line 2405
    invoke-direct {p0, v2, p1}, Lcom/android/server/wifi/WifiConfigManager;->sendConfiguredNetworkChangedBroadcast(ILandroid/net/wifi/WifiConfiguration;)V

    .line 2407
    :cond_39
    :goto_39
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConfigManager;->saveToStore()Z

    const/4 p0, 0x1

    return p0
.end method

.method private updateRandomizedMacIfNeeded(Landroid/net/wifi/WifiConfiguration;)Landroid/net/MacAddress;
    .registers 6

    .line 710
    iget-wide v0, p1, Landroid/net/wifi/WifiConfiguration;->randomizedMacExpirationTimeMs:J

    iget-object v2, p0, Lcom/android/server/wifi/WifiConfigManager;->mClock:Lcom/android/server/wifi/Clock;

    .line 711
    invoke-virtual {v2}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-ltz v0, :cond_22

    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide v0

    iget-wide v2, p1, Landroid/net/wifi/WifiConfiguration;->randomizedMacLastModifiedTimeMs:J

    sub-long/2addr v0, v2

    const-wide/32 v2, 0x5265c00

    cmp-long v0, v0, v2

    if-ltz v0, :cond_1d

    goto :goto_22

    .line 714
    :cond_1d
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getRandomizedMacAddress()Landroid/net/MacAddress;

    move-result-object p0

    return-object p0

    .line 716
    :cond_22
    :goto_22
    iget p1, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p1

    .line 717
    invoke-static {}, Lcom/android/wifi/x/com/android/net/module/util/MacAddressUtils;->createRandomUnicastAddress()Landroid/net/MacAddress;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/WifiConfigManager;->setRandomizedMacAddress(Landroid/net/wifi/WifiConfiguration;Landroid/net/MacAddress;)V

    .line 718
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getRandomizedMacAddress()Landroid/net/MacAddress;

    move-result-object p0

    return-object p0
.end method

.method private declared-synchronized writeBufferedData()Z
    .registers 9

    monitor-enter p0

    .line 4096
    :try_start_1
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConfigManager;->stopBufferedWriteAlarm()V

    .line 4097
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4098
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 4100
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 4101
    iget-object v3, p0, Lcom/android/server/wifi/WifiConfigManager;->mConfiguredNetworks:Lcom/android/server/wifi/ConfigurationMap;

    invoke-virtual {v3}, Lcom/android/server/wifi/ConfigurationMap;->valuesForAllUsers()Ljava/util/Collection;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1d
    :goto_1d
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_94

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/wifi/WifiConfiguration;

    .line 4103
    iget-boolean v5, v4, Landroid/net/wifi/WifiConfiguration;->ephemeral:Z

    if-nez v5, :cond_1d

    invoke-virtual {v4}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result v5

    if-eqz v5, :cond_3b

    iget-boolean v5, v4, Landroid/net/wifi/WifiConfiguration;->isLegacyPasspointConfig:Z

    if-nez v5, :cond_3b

    goto :goto_1d

    :catchall_38
    move-exception v0

    goto/16 :goto_f0

    .line 4109
    :cond_3b
    iget-boolean v5, v4, Landroid/net/wifi/WifiConfiguration;->isLegacyPasspointConfig:Z

    if-eqz v5, :cond_73

    iget-object v5, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    iget v6, v4, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    iget v7, p0, Lcom/android/server/wifi/WifiConfigManager;->mCurrentUserId:I

    .line 4110
    invoke-virtual {v5, v6, v7}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->doesUidBelongToUser(II)Z

    move-result v5

    if-eqz v5, :cond_73

    .line 4111
    iget v5, v4, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 4113
    invoke-static {v4}, Lcom/android/server/wifi/hotspot2/PasspointManager;->addLegacyPasspointConfig(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v5

    if-nez v5, :cond_1d

    .line 4114
    const-string v5, "WifiConfigManager"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Failed to migrate legacy Passpoint config: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v4, Landroid/net/wifi/WifiConfiguration;->FQDN:Ljava/lang/String;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1d

    .line 4120
    :cond_73
    iget-object v5, p0, Lcom/android/server/wifi/WifiConfigManager;->mLruConnectionTracker:Lcom/android/server/wifi/util/LruConnectionTracker;

    .line 4121
    invoke-virtual {v5, v4}, Lcom/android/server/wifi/util/LruConnectionTracker;->isMostRecentlyConnected(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v5

    iput-boolean v5, v4, Landroid/net/wifi/WifiConfiguration;->isMostRecentlyConnected:Z

    .line 4130
    iget-boolean v5, v4, Landroid/net/wifi/WifiConfiguration;->shared:Z

    if-nez v5, :cond_90

    iget-object v5, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    iget v6, v4, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    iget v7, p0, Lcom/android/server/wifi/WifiConfigManager;->mCurrentUserId:I

    .line 4131
    invoke-virtual {v5, v6, v7}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->doesUidBelongToUser(II)Z

    move-result v5

    if-nez v5, :cond_8c

    goto :goto_90

    .line 4134
    :cond_8c
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1d

    .line 4132
    :cond_90
    :goto_90
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1d

    .line 4138
    :cond_94
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    move v5, v4

    :goto_9a
    if-ge v5, v3, :cond_ae

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    .line 4139
    iget-object v7, p0, Lcom/android/server/wifi/WifiConfigManager;->mConfiguredNetworks:Lcom/android/server/wifi/ConfigurationMap;

    invoke-virtual {v7, v6}, Lcom/android/server/wifi/ConfigurationMap;->remove(I)Landroid/net/wifi/WifiConfiguration;

    goto :goto_9a

    .line 4143
    :cond_ae
    iget-object v2, p0, Lcom/android/server/wifi/WifiConfigManager;->mNetworkListSharedStoreData:Lcom/android/server/wifi/NetworkListSharedStoreData;

    invoke-virtual {v2, v0}, Lcom/android/server/wifi/NetworkListStoreData;->setConfigurations(Ljava/util/List;)V

    .line 4144
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mNetworkListUserStoreData:Lcom/android/server/wifi/NetworkListUserStoreData;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/NetworkListStoreData;->setConfigurations(Ljava/util/List;)V

    .line 4145
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mRandomizedMacStoreData:Lcom/android/server/wifi/RandomizedMacStoreData;

    iget-object v1, p0, Lcom/android/server/wifi/WifiConfigManager;->mRandomizedMacAddressMapping:Ljava/util/Map;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/RandomizedMacStoreData;->setMacMapping(Ljava/util/Map;)V
    :try_end_bf
    .catchall {:try_start_1 .. :try_end_bf} :catchall_38

    .line 4148
    :try_start_bf
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v0

    .line 4149
    iget-object v2, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiConfigStore:Lcom/android/server/wifi/WifiConfigStore;

    invoke-virtual {v2}, Lcom/android/server/wifi/WifiConfigStore;->write()V

    .line 4150
    iget-object v2, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v3, p0, Lcom/android/server/wifi/WifiConfigManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v3}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v5

    sub-long/2addr v5, v0

    long-to-int v0, v5

    invoke-virtual {v2, v0}, Lcom/android/server/wifi/WifiMetrics;->wifiConfigStored(I)V
    :try_end_d7
    .catch Ljava/io/IOException; {:try_start_bf .. :try_end_d7} :catch_dc
    .catch Ljava/lang/IllegalStateException; {:try_start_bf .. :try_end_d7} :catch_dc
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_bf .. :try_end_d7} :catch_da
    .catchall {:try_start_bf .. :try_end_d7} :catchall_38

    .line 4158
    monitor-exit p0

    const/4 p0, 0x1

    return p0

    :catch_da
    move-exception v0

    goto :goto_de

    :catch_dc
    move-exception v0

    goto :goto_e7

    .line 4155
    :goto_de
    :try_start_de
    const-string v1, "WifiConfigManager"

    const-string v2, "XML serialization for store failed. Saved networks maybe lost!"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_e5
    .catchall {:try_start_de .. :try_end_e5} :catchall_38

    .line 4156
    monitor-exit p0

    return v4

    .line 4152
    :goto_e7
    :try_start_e7
    const-string v1, "WifiConfigManager"

    const-string v2, "Writing to store failed. Saved networks maybe lost!"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_ee
    .catchall {:try_start_e7 .. :try_end_ee} :catchall_38

    .line 4153
    monitor-exit p0

    return v4

    :goto_f0
    :try_start_f0
    monitor-exit p0
    :try_end_f1
    .catchall {:try_start_f0 .. :try_end_f1} :catchall_38

    throw v0
.end method


# virtual methods
.method public addCustomDhcpOptions(Landroid/net/wifi/WifiSsid;[BLjava/util/List;)V
    .registers 5

    .line 4839
    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigManager;->mCustomDhcpOptions:Ljava/util/Map;

    new-instance v0, Lcom/android/server/wifi/WifiConfigManager$NetworkIdentifier;

    invoke-direct {v0, p1, p2}, Lcom/android/server/wifi/WifiConfigManager$NetworkIdentifier;-><init>(Landroid/net/wifi/WifiSsid;[B)V

    invoke-interface {p0, v0, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public addNetwork(Landroid/net/wifi/WifiConfiguration;I)Lcom/android/server/wifi/NetworkUpdateResult;
    .registers 4

    .line 1948
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->convertLegacyFieldsToSecurityParamsIfNeeded()V

    .line 1949
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetwork(Landroid/net/wifi/WifiConfiguration;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-nez v0, :cond_e

    .line 1950
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/WifiConfigManager;->addOrUpdateNetwork(Landroid/net/wifi/WifiConfiguration;I)Lcom/android/server/wifi/NetworkUpdateResult;

    move-result-object p0

    return-object p0

    .line 1952
    :cond_e
    new-instance p0, Lcom/android/server/wifi/NetworkUpdateResult;

    const/4 p1, -0x1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/NetworkUpdateResult;-><init>(I)V

    return-object p0
.end method

.method public addOnNetworkUpdateListener(Lcom/android/server/wifi/WifiConfigManager$OnNetworkUpdateListener;)V
    .registers 2

    if-nez p1, :cond_a

    .line 4229
    const-string p0, "WifiConfigManager"

    const-string p1, "addOnNetworkUpdateListener: listener must not be null"

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 4232
    :cond_a
    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigManager;->mListeners:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addOrUpdateNetwork(Landroid/net/wifi/WifiConfiguration;I)Lcom/android/server/wifi/NetworkUpdateResult;
    .registers 5

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 1966
    invoke-virtual {p0, p1, p2, v0, v1}, Lcom/android/server/wifi/WifiConfigManager;->addOrUpdateNetwork(Landroid/net/wifi/WifiConfiguration;ILjava/lang/String;Z)Lcom/android/server/wifi/NetworkUpdateResult;

    move-result-object p0

    return-object p0
.end method

.method public addOrUpdateNetwork(Landroid/net/wifi/WifiConfiguration;ILjava/lang/String;Z)Lcom/android/server/wifi/NetworkUpdateResult;
    .registers 9

    .line 1878
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v0, p2}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->doesUidBelongToCurrentUserOrDeviceOwner(I)Z

    move-result v0

    const-string v1, "UID "

    const/4 v2, -0x1

    const-string v3, "WifiConfigManager"

    if-nez v0, :cond_27

    .line 1879
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " not visible to the current user"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1880
    new-instance p0, Lcom/android/server/wifi/NetworkUpdateResult;

    invoke-direct {p0, v2}, Lcom/android/server/wifi/NetworkUpdateResult;-><init>(I)V

    return-object p0

    :cond_27
    if-nez p1, :cond_34

    .line 1883
    const-string p0, "Cannot add/update network with null config"

    invoke-static {v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1884
    new-instance p0, Lcom/android/server/wifi/NetworkUpdateResult;

    invoke-direct {p0, v2}, Lcom/android/server/wifi/NetworkUpdateResult;-><init>(I)V

    return-object p0

    .line 1886
    :cond_34
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v0

    if-eqz v0, :cond_6c

    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getVendorData()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_6c

    .line 1887
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getVendorData()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_6c

    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 1888
    invoke-virtual {v0, p2}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkManageWifiNetworkSelectionPermission(I)Z

    move-result v0

    if-nez v0, :cond_6c

    .line 1889
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " does not have permission to include vendor data"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1890
    new-instance p0, Lcom/android/server/wifi/NetworkUpdateResult;

    invoke-direct {p0, v2}, Lcom/android/server/wifi/NetworkUpdateResult;-><init>(I)V

    return-object p0

    .line 1892
    :cond_6c
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mPendingStoreRead:Z

    if-eqz v0, :cond_7b

    .line 1893
    const-string p0, "Cannot add/update network before store is read!"

    invoke-static {v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1894
    new-instance p0, Lcom/android/server/wifi/NetworkUpdateResult;

    invoke-direct {p0, v2}, Lcom/android/server/wifi/NetworkUpdateResult;-><init>(I)V

    return-object p0

    .line 1896
    :cond_7b
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->convertLegacyFieldsToSecurityParamsIfNeeded()V

    .line 1897
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetwork(Landroid/net/wifi/WifiConfiguration;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    .line 1898
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->isEphemeral()Z

    move-result v1

    if-nez v1, :cond_99

    if-eqz v0, :cond_99

    .line 1900
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->isEphemeral()Z

    move-result v1

    if-eqz v1, :cond_99

    .line 1904
    iget v1, v0, Landroid/net/wifi/WifiConfiguration;->networkId:I

    iget v0, v0, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->creatorName:Ljava/lang/String;

    invoke-virtual {p0, v1, v0, v2}, Lcom/android/server/wifi/WifiConfigManager;->removeNetwork(IILjava/lang/String;)Z

    .line 1909
    :cond_99
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/WifiConfigManager;->addOrUpdateNetworkInternal(Landroid/net/wifi/WifiConfiguration;ILjava/lang/String;Z)Landroid/util/Pair;

    move-result-object p2

    .line 1911
    iget-object p3, p2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p3, Lcom/android/server/wifi/NetworkUpdateResult;

    .line 1912
    iget-object p2, p2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p2, Landroid/net/wifi/WifiConfiguration;

    .line 1913
    invoke-virtual {p3}, Lcom/android/server/wifi/NetworkUpdateResult;->isSuccess()Z

    move-result p4

    if-nez p4, :cond_c1

    .line 1914
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Failed to add/update network "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getPrintableSsid()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object p3

    .line 1917
    :cond_c1
    invoke-virtual {p3}, Lcom/android/server/wifi/NetworkUpdateResult;->getNetworkId()I

    move-result p4

    invoke-direct {p0, p4}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p4

    .line 1919
    invoke-virtual {p3}, Lcom/android/server/wifi/NetworkUpdateResult;->isNewNetwork()Z

    move-result v0

    if-eqz v0, :cond_d1

    const/4 v0, 0x0

    goto :goto_d2

    :cond_d1
    const/4 v0, 0x2

    .line 1918
    :goto_d2
    invoke-direct {p0, v0, p4}, Lcom/android/server/wifi/WifiConfigManager;->sendConfiguredNetworkChangedBroadcast(ILandroid/net/wifi/WifiConfiguration;)V

    .line 1923
    iget-boolean v0, p1, Landroid/net/wifi/WifiConfiguration;->ephemeral:Z

    if-nez v0, :cond_e2

    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result p1

    if-nez p1, :cond_e2

    .line 1924
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConfigManager;->saveToStore()Z

    .line 1927
    :cond_e2
    iget-object p1, p0, Lcom/android/server/wifi/WifiConfigManager;->mListeners:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_e8
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_115

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/WifiConfigManager$OnNetworkUpdateListener;

    .line 1928
    invoke-virtual {p3}, Lcom/android/server/wifi/NetworkUpdateResult;->isNewNetwork()Z

    move-result v1

    const/16 v2, 0x3f2

    const/4 v3, 0x1

    if-eqz v1, :cond_105

    .line 1930
    invoke-direct {p0, p4, v3, v2}, Lcom/android/server/wifi/WifiConfigManager;->createExternalWifiConfiguration(Landroid/net/wifi/WifiConfiguration;ZI)Landroid/net/wifi/WifiConfiguration;

    move-result-object v1

    .line 1929
    invoke-interface {v0, v1}, Lcom/android/server/wifi/WifiConfigManager$OnNetworkUpdateListener;->onNetworkAdded(Landroid/net/wifi/WifiConfiguration;)V

    goto :goto_e8

    .line 1933
    :cond_105
    invoke-direct {p0, p4, v3, v2}, Lcom/android/server/wifi/WifiConfigManager;->createExternalWifiConfiguration(Landroid/net/wifi/WifiConfiguration;ZI)Landroid/net/wifi/WifiConfiguration;

    move-result-object v1

    .line 1934
    invoke-direct {p0, p2, v3, v2}, Lcom/android/server/wifi/WifiConfigManager;->createExternalWifiConfiguration(Landroid/net/wifi/WifiConfiguration;ZI)Landroid/net/wifi/WifiConfiguration;

    move-result-object v2

    .line 1935
    invoke-virtual {p3}, Lcom/android/server/wifi/NetworkUpdateResult;->hasCredentialChanged()Z

    move-result v3

    .line 1932
    invoke-interface {v0, v1, v2, v3}, Lcom/android/server/wifi/WifiConfigManager$OnNetworkUpdateListener;->onNetworkUpdated(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;Z)V

    goto :goto_e8

    :cond_115
    return-object p3
.end method

.method public allowAutojoin(IZ)Z
    .registers 6

    .line 2567
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiConfigManager"

    if-eqz v0, :cond_1f

    .line 2568
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Setting allowAutojoin to "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " for netId "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 2570
    :cond_1f
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-nez v0, :cond_3d

    .line 2572
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "allowAutojoin: Supplied networkId "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " has no matching config"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    .line 2577
    :cond_3d
    iput-boolean p2, v0, Landroid/net/wifi/WifiConfiguration;->allowAutojoin:Z

    if-nez p2, :cond_4b

    .line 2579
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->removeConnectChoiceFromAllNetworks(Ljava/lang/String;)V

    .line 2580
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConfigManager;->clearConnectChoiceInternal(Landroid/net/wifi/WifiConfiguration;)V

    :cond_4b
    const/4 p1, 0x2

    .line 2582
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/WifiConfigManager;->sendConfiguredNetworkChangedBroadcast(ILandroid/net/wifi/WifiConfiguration;)V

    .line 2583
    iget-boolean p1, v0, Landroid/net/wifi/WifiConfiguration;->ephemeral:Z

    if-nez p1, :cond_56

    .line 2584
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConfigManager;->saveToStore()Z

    :cond_56
    const/4 p0, 0x1

    return p0
.end method

.method public cleanupExpiredRecentFailureReasons()V
    .registers 9

    .line 4288
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f05007b

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    const v1, 0xea60

    mul-int/2addr v0, v1

    int-to-long v0, v0

    .line 4290
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetworks()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1a
    :goto_1a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_49

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/wifi/WifiConfiguration;

    .line 4291
    iget-object v4, v3, Landroid/net/wifi/WifiConfiguration;->recentFailure:Landroid/net/wifi/WifiConfiguration$RecentFailure;

    invoke-virtual {v4}, Landroid/net/wifi/WifiConfiguration$RecentFailure;->getAssociationStatus()I

    move-result v4

    if-eqz v4, :cond_1a

    iget-object v4, p0, Lcom/android/server/wifi/WifiConfigManager;->mClock:Lcom/android/server/wifi/Clock;

    .line 4293
    invoke-virtual {v4}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v4

    iget-object v6, v3, Landroid/net/wifi/WifiConfiguration;->recentFailure:Landroid/net/wifi/WifiConfiguration$RecentFailure;

    .line 4294
    invoke-virtual {v6}, Landroid/net/wifi/WifiConfiguration$RecentFailure;->getLastUpdateTimeSinceBootMillis()J

    move-result-wide v6

    add-long/2addr v6, v0

    cmp-long v4, v4, v6

    if-ltz v4, :cond_1a

    .line 4295
    iget-object v4, v3, Landroid/net/wifi/WifiConfiguration;->recentFailure:Landroid/net/wifi/WifiConfiguration$RecentFailure;

    invoke-virtual {v4}, Landroid/net/wifi/WifiConfiguration$RecentFailure;->clear()V

    const/4 v4, 0x2

    .line 4296
    invoke-direct {p0, v4, v3}, Lcom/android/server/wifi/WifiConfigManager;->sendConfiguredNetworkChangedBroadcast(ILandroid/net/wifi/WifiConfiguration;)V

    goto :goto_1a

    :cond_49
    return-void
.end method

.method public clearLastSelectedNetwork()V
    .registers 3

    .line 2902
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_b

    .line 2903
    const-string v0, "WifiConfigManager"

    const-string v1, "Clearing last selected network"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_b
    const/4 v0, -0x1

    .line 2905
    iput v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mLastSelectedNetworkId:I

    const-wide/16 v0, -0x1

    .line 2906
    iput-wide v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mLastSelectedTimeStamp:J

    return-void
.end method

.method public clearNetworkCandidateScanResult(I)Z
    .registers 5

    .line 2731
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_17

    .line 2732
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Clear network candidate scan result for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiConfigManager"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 2734
    :cond_17
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    const/4 p1, 0x0

    if-nez p0, :cond_1f

    return p1

    .line 2738
    :cond_1f
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setCandidate(Landroid/net/wifi/ScanResult;)V

    .line 2739
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v0

    const/high16 v2, -0x80000000

    invoke-virtual {v0, v2}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setCandidateScore(I)V

    .line 2740
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setSeenInLastQualifiedNetworkSelection(Z)V

    .line 2741
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setCandidateSecurityParams(Landroid/net/wifi/SecurityParams;)V

    const/4 p0, 0x1

    return p0
.end method

.method public clearRecentFailureReason(I)V
    .registers 2

    .line 4277
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    if-nez p0, :cond_7

    return-void

    .line 4281
    :cond_7
    iget-object p0, p0, Landroid/net/wifi/WifiConfiguration;->recentFailure:Landroid/net/wifi/WifiConfiguration$RecentFailure;

    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration$RecentFailure;->clear()V

    return-void
.end method

.method public clearUserTemporarilyDisabledList()V
    .registers 1

    .line 3561
    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigManager;->mUserTemporarilyDisabledList:Lcom/android/server/wifi/util/MissingCounterTimerLockList;

    invoke-virtual {p0}, Lcom/android/server/wifi/util/MissingCounterTimerLockList;->clear()V

    return-void
.end method

.method public considerStopRestrictingAutoJoinToSubscriptionId()V
    .registers 3

    .line 546
    iget v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mCellularConnectivityStatus:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_b

    .line 547
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConfigManager;->stopRestrictingAutoJoinToSubscriptionId()V

    const/4 v0, 0x0

    .line 548
    iput v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mCellularConnectivityStatus:I

    :cond_b
    return-void
.end method

.method public disableNetwork(IILjava/lang/String;)Z
    .registers 11

    .line 2527
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiConfigManager"

    if-eqz v0, :cond_17

    .line 2528
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Disabling network "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 2530
    :cond_17
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v0, p2}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->doesUidBelongToCurrentUserOrDeviceOwner(I)Z

    move-result v0

    const-string v2, " package "

    const-string v3, "UID "

    const/4 v4, 0x0

    if-nez v0, :cond_3f

    .line 2531
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " not visible to the current user"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v4

    .line 2535
    :cond_3f
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-nez v0, :cond_46

    return v4

    .line 2541
    :cond_46
    iget v5, p0, Lcom/android/server/wifi/WifiConfigManager;->mLastSelectedNetworkId:I

    if-ne p1, v5, :cond_4d

    .line 2542
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConfigManager;->clearLastSelectedNetwork()V

    :cond_4d
    const/4 v5, 0x1

    .line 2544
    invoke-direct {p0, v0, p2, p3, v5}, Lcom/android/server/wifi/WifiConfigManager;->canModifyNetwork(Landroid/net/wifi/WifiConfiguration;ILjava/lang/String;Z)Z

    move-result v6

    if-nez v6, :cond_76

    .line 2545
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " does not have permission to update configuration "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2547
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 2545
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v4

    :cond_76
    const/4 p2, 0x7

    .line 2550
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/WifiConfigManager;->updateNetworkSelectionStatus(II)Z

    move-result p1

    if-nez p1, :cond_7e

    return v4

    .line 2554
    :cond_7e
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConfigManager;->saveToStore()Z

    return v5
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 7

    .line 4174
    const-string v0, "Dump of WifiConfigManager"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4175
    const-string v0, "WifiConfigManager - Log Begin ----"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4176
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/wifi/x/android/util/LocalLog;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 4177
    const-string v0, "WifiConfigManager - Log End ----"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4178
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "WifiConfigManager - mIsCurrentUserAdmin:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/android/server/wifi/WifiConfigManager;->mIsCurrentUserAdmin:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4179
    const-string v0, "WifiConfigManager - Configured networks Begin ----"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4180
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetworks()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_34
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_44

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiConfiguration;

    .line 4181
    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    goto :goto_34

    .line 4183
    :cond_44
    const-string v0, "WifiConfigManager - Configured networks End ----"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4184
    const-string v0, "WifiConfigManager - ConfigurationMap Begin ----"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4185
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mConfiguredNetworks:Lcom/android/server/wifi/ConfigurationMap;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/server/wifi/ConfigurationMap;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 4186
    const-string v0, "WifiConfigManager - ConfigurationMap End ----"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4187
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "WifiConfigManager - Next network ID to be allocated "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/WifiConfigManager;->mNextNetworkId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4188
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "WifiConfigManager - Last selected network ID "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/WifiConfigManager;->mLastSelectedNetworkId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4189
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "WifiConfigManager - PNO scan frequency culling enabled = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/WifiConfigManager;->mContext:Landroid/content/Context;

    .line 4190
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f020045

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 4189
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4191
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "WifiConfigManager - PNO scan recency sorting enabled = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/WifiConfigManager;->mContext:Landroid/content/Context;

    .line 4192
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f020046

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 4191
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4193
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiConfigStore:Lcom/android/server/wifi/WifiConfigStore;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/server/wifi/WifiConfigStore;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 4194
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/server/wifi/WifiCarrierInfoManager;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 4195
    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigManager;->mNonCarrierMergedNetworksStatusTracker:Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    return-void
.end method

.method public enableNetwork(IZILjava/lang/String;)Z
    .registers 10

    .line 2486
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiConfigManager"

    if-eqz v0, :cond_24

    .line 2487
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Enabling network "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " (disableOthers "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 2489
    :cond_24
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v0, p3}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->doesUidBelongToCurrentUserOrDeviceOwner(I)Z

    move-result v0

    const-string v2, "UID "

    const/4 v3, 0x0

    if-nez v0, :cond_44

    .line 2490
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " not visible to the current user"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    .line 2493
    :cond_44
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-nez v0, :cond_4b

    return v3

    :cond_4b
    if-eqz p2, :cond_50

    .line 2501
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->setLastSelectedNetwork(I)V

    :cond_50
    const/4 p2, 0x1

    .line 2504
    invoke-direct {p0, v0, p3, p4, p2}, Lcom/android/server/wifi/WifiConfigManager;->canModifyNetwork(Landroid/net/wifi/WifiConfiguration;ILjava/lang/String;Z)Z

    move-result v4

    if-nez v4, :cond_7b

    .line 2505
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " package "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " does not have permission to update configuration "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2507
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 2505
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    .line 2510
    :cond_7b
    invoke-virtual {p0, p1, v3}, Lcom/android/server/wifi/WifiConfigManager;->updateNetworkSelectionStatus(II)Z

    move-result p1

    if-nez p1, :cond_82

    return v3

    .line 2514
    :cond_82
    iget-object p1, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiBlocklistMonitor:Lcom/android/server/wifi/WifiBlocklistMonitor;

    iget-object p3, v0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {p1, p3}, Lcom/android/server/wifi/WifiBlocklistMonitor;->clearBssidBlocklistForSsid(Ljava/lang/String;)V

    .line 2515
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConfigManager;->saveToStore()Z

    return p2
.end method

.method public enableTemporaryDisabledNetworks()V
    .registers 4

    .line 2444
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiBlocklistMonitor:Lcom/android/server/wifi/WifiBlocklistMonitor;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiBlocklistMonitor;->clearBssidBlocklist()V

    .line 2445
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetworks()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_d
    :goto_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_28

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiConfiguration;

    .line 2446
    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->isNetworkTemporaryDisabled()Z

    move-result v2

    if-eqz v2, :cond_d

    const/4 v2, 0x0

    .line 2447
    invoke-direct {p0, v1, v2}, Lcom/android/server/wifi/WifiConfigManager;->updateNetworkSelectionStatus(Landroid/net/wifi/WifiConfiguration;I)Z

    goto :goto_d

    :cond_28
    return-void
.end method

.method public enableVerboseLogging(Z)V
    .registers 3

    .line 746
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiConfigManager;->mVerboseLoggingEnabled:Z

    .line 747
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiConfigStore:Lcom/android/server/wifi/WifiConfigStore;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/WifiConfigStore;->enableVerboseLogging(Z)V

    .line 748
    iget-object p1, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiKeyStore:Lcom/android/server/wifi/WifiKeyStore;

    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mVerboseLoggingEnabled:Z

    invoke-virtual {p1, v0}, Lcom/android/server/wifi/WifiKeyStore;->enableVerboseLogging(Z)V

    .line 749
    iget-object p1, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiBlocklistMonitor:Lcom/android/server/wifi/WifiBlocklistMonitor;

    iget-boolean p0, p0, Lcom/android/server/wifi/WifiConfigManager;->mVerboseLoggingEnabled:Z

    invoke-virtual {p1, p0}, Lcom/android/server/wifi/WifiBlocklistMonitor;->enableVerboseLogging(Z)V

    return-void
.end method

.method protected filterNonAppAddedNetworks(Ljava/util/List;)Ljava/util/List;
    .registers 8

    .line 2004
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2005
    new-instance v1, Landroid/util/ArrayMap;

    invoke-direct {v1}, Landroid/util/ArrayMap;-><init>()V

    .line 2007
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_e
    :goto_e
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_50

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/WifiConfiguration;

    .line 2008
    new-instance v3, Landroid/util/Pair;

    iget v4, v2, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    .line 2009
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget-object v5, v2, Landroid/net/wifi/WifiConfiguration;->creatorName:Ljava/lang/String;

    invoke-direct {v3, v4, v5}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 2013
    invoke-interface {v1, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_38

    .line 2014
    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    goto :goto_4a

    .line 2016
    :cond_38
    iget v4, v2, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    iget-object v5, v2, Landroid/net/wifi/WifiConfiguration;->creatorName:Ljava/lang/String;

    invoke-direct {p0, v4, v5}, Lcom/android/server/wifi/WifiConfigManager;->isDeviceOwnerProfileOwnerOrSystem(ILjava/lang/String;)Z

    move-result v4

    xor-int/lit8 v4, v4, 0x1

    .line 2018
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    invoke-interface {v1, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move v3, v4

    :goto_4a
    if-eqz v3, :cond_e

    .line 2022
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_e

    :cond_50
    return-object v0
.end method

.method public findScanRssi(II)I
    .registers 10

    .line 4311
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getScanDetailCacheForNetwork(I)Lcom/android/server/wifi/ScanDetailCache;

    move-result-object p1

    const/16 v0, -0x7f

    if-eqz p1, :cond_41

    .line 4312
    invoke-virtual {p1}, Lcom/android/server/wifi/ScanDetailCache;->size()I

    move-result v1

    if-nez v1, :cond_f

    goto :goto_41

    .line 4313
    :cond_f
    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {p0}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide v1

    .line 4314
    invoke-virtual {p1}, Lcom/android/server/wifi/ScanDetailCache;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1d
    :goto_1d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_41

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/ScanDetail;

    .line 4315
    invoke-virtual {p1}, Lcom/android/server/wifi/ScanDetail;->getScanResult()Landroid/net/wifi/ScanResult;

    move-result-object p1

    if-nez p1, :cond_30

    goto :goto_1d

    .line 4317
    :cond_30
    iget-wide v3, p1, Landroid/net/wifi/ScanResult;->seen:J

    sub-long v3, v1, v3

    int-to-long v5, p2

    cmp-long v3, v3, v5

    if-gez v3, :cond_1d

    .line 4320
    iget p1, p1, Landroid/net/wifi/ScanResult;->level:I

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    move v0, p1

    goto :goto_1d

    :cond_41
    :goto_41
    return v0
.end method

.method public getAutoJoinRestrictionSubId()I
    .registers 1

    .line 3499
    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigManager;->mNonCarrierMergedNetworksStatusTracker:Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;

    invoke-virtual {p0}, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->getRestrictionSubId()I

    move-result p0

    return p0
.end method

.method public getConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;
    .registers 4

    .line 957
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p1

    if-nez p1, :cond_8

    const/4 p0, 0x0

    return-object p0

    :cond_8
    const/4 v0, 0x1

    const/16 v1, 0x3f2

    .line 963
    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/WifiConfigManager;->createExternalWifiConfiguration(Landroid/net/wifi/WifiConfiguration;ZI)Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    return-object p0
.end method

.method public getConfiguredNetwork(Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;
    .registers 4

    .line 974
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetwork(Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;

    move-result-object p1

    if-nez p1, :cond_8

    const/4 p0, 0x0

    return-object p0

    :cond_8
    const/4 v0, 0x1

    const/16 v1, 0x3f2

    .line 980
    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/WifiConfigManager;->createExternalWifiConfiguration(Landroid/net/wifi/WifiConfiguration;ZI)Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    return-object p0
.end method

.method public getConfiguredNetworkWithPassword(I)Landroid/net/wifi/WifiConfiguration;
    .registers 4

    .line 994
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p1

    if-nez p1, :cond_8

    const/4 p0, 0x0

    return-object p0

    :cond_8
    const/4 v0, 0x0

    const/16 v1, 0x3f2

    .line 1000
    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/WifiConfigManager;->createExternalWifiConfiguration(Landroid/net/wifi/WifiConfiguration;ZI)Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    return-object p0
.end method

.method public getConfiguredNetworkWithPassword(Landroid/net/wifi/WifiSsid;I)Landroid/net/wifi/WifiConfiguration;
    .registers 5

    const/4 v0, 0x0

    const/16 v1, 0x3f2

    .line 894
    invoke-direct {p0, v0, v0, v0, v1}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetworks(ZZZI)Ljava/util/List;

    move-result-object p0

    .line 897
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2f

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiConfiguration;

    .line 899
    iget-object v1, v0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-static {v1}, Landroid/net/wifi/WifiSsid;->fromString(Ljava/lang/String;)Landroid/net/wifi/WifiSsid;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/net/wifi/WifiSsid;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 900
    invoke-virtual {v0, p2}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 901
    new-instance p0, Landroid/net/wifi/WifiConfiguration;

    invoke-direct {p0, v0}, Landroid/net/wifi/WifiConfiguration;-><init>(Landroid/net/wifi/WifiConfiguration;)V

    return-object p0

    :cond_2f
    const/4 p0, 0x0

    return-object p0
.end method

.method public getConfiguredNetworkWithoutMasking(I)Landroid/net/wifi/WifiConfiguration;
    .registers 2

    .line 1014
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    if-nez p0, :cond_8

    const/4 p0, 0x0

    return-object p0

    .line 1018
    :cond_8
    new-instance p1, Landroid/net/wifi/WifiConfiguration;

    invoke-direct {p1, p0}, Landroid/net/wifi/WifiConfiguration;-><init>(Landroid/net/wifi/WifiConfiguration;)V

    return-object p1
.end method

.method public getConfiguredNetworks()Ljava/util/List;
    .registers 4

    const/4 v0, 0x1

    const/16 v1, 0x3f2

    const/4 v2, 0x0

    .line 863
    invoke-direct {p0, v2, v0, v2, v1}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetworks(ZZZI)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getConfiguredNetworksWithPasswords()Ljava/util/List;
    .registers 3

    const/4 v0, 0x0

    const/16 v1, 0x3f2

    .line 877
    invoke-direct {p0, v0, v0, v0, v1}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetworks(ZZZI)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getCurrentUserId()I
    .registers 1

    .line 4907
    iget p0, p0, Lcom/android/server/wifi/WifiConfigManager;->mCurrentUserId:I

    return p0
.end method

.method public getCustomDhcpOptions(Landroid/net/wifi/WifiSsid;Ljava/util/List;)Ljava/util/List;
    .registers 7

    .line 4863
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 4864
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_9
    :goto_9
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_28

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    .line 4865
    iget-object v2, p0, Lcom/android/server/wifi/WifiConfigManager;->mCustomDhcpOptions:Ljava/util/Map;

    new-instance v3, Lcom/android/server/wifi/WifiConfigManager$NetworkIdentifier;

    invoke-direct {v3, p1, v1}, Lcom/android/server/wifi/WifiConfigManager$NetworkIdentifier;-><init>(Landroid/net/wifi/WifiSsid;[B)V

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    if-eqz v1, :cond_9

    .line 4867
    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    goto :goto_9

    .line 4870
    :cond_28
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object p0
.end method

.method public getLastSelectedNetwork()I
    .registers 1

    .line 2930
    iget p0, p0, Lcom/android/server/wifi/WifiConfigManager;->mLastSelectedNetworkId:I

    return p0
.end method

.method public getLastSelectedNetworkConfigKey()Ljava/lang/String;
    .registers 4

    .line 2940
    iget v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mLastSelectedNetworkId:I

    const/4 v1, -0x1

    const-string v2, ""

    if-ne v0, v1, :cond_8

    return-object v2

    .line 2943
    :cond_8
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    if-nez p0, :cond_f

    return-object v2

    .line 2947
    :cond_f
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getLastSelectedTimeStamp()J
    .registers 3

    .line 2957
    iget-wide v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mLastSelectedTimeStamp:J

    return-wide v0
.end method

.method public getLinkedNetworksWithoutMasking(I)Ljava/util/Map;
    .registers 8

    .line 4555
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_8

    return-object v0

    .line 4560
    :cond_8
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 4561
    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->linkedConfigurations:Ljava/util/HashMap;

    if-nez p1, :cond_12

    return-object v0

    .line 4565
    :cond_12
    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_59

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 4566
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetworkWithoutMasking(Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v2

    if-nez v2, :cond_2d

    goto :goto_1a

    .line 4569
    :cond_2d
    invoke-static {v2}, Lcom/android/server/wifi/WifiConfigurationUtil;->isConfigLinkable(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v3

    if-nez v3, :cond_34

    goto :goto_1a

    :cond_34
    const/4 v3, 0x2

    .line 4572
    invoke-static {v3}, Landroid/net/wifi/SecurityParams;->createSecurityParamsBySecurityType(I)Landroid/net/wifi/SecurityParams;

    move-result-object v4

    .line 4575
    invoke-virtual {v2, v3}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result v5

    if-eqz v5, :cond_49

    .line 4576
    invoke-virtual {v2, v3}, Landroid/net/wifi/WifiConfiguration;->getSecurityParams(I)Landroid/net/wifi/SecurityParams;

    move-result-object v3

    .line 4577
    invoke-virtual {v3}, Landroid/net/wifi/SecurityParams;->isEnabled()Z

    move-result v3

    if-nez v3, :cond_4e

    :cond_49
    const/4 v3, 0x4

    .line 4578
    invoke-static {v3}, Landroid/net/wifi/SecurityParams;->createSecurityParamsBySecurityType(I)Landroid/net/wifi/SecurityParams;

    move-result-object v4

    .line 4582
    :cond_4e
    invoke-virtual {v2}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v3

    invoke-virtual {v3, v4}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setCandidateSecurityParams(Landroid/net/wifi/SecurityParams;)V

    .line 4583
    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1a

    :cond_59
    return-object v1
.end method

.method public getMostRecentScanResultsForConfiguredNetworks(I)Ljava/util/List;
    .registers 11

    .line 4439
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4440
    iget-object v1, p0, Lcom/android/server/wifi/WifiConfigManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v1}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide v1

    .line 4441
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetworks()Ljava/util/Collection;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_13
    :goto_13
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3c

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/wifi/WifiConfiguration;

    .line 4442
    iget v4, v4, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {p0, v4}, Lcom/android/server/wifi/WifiConfigManager;->getScanDetailCacheForNetwork(I)Lcom/android/server/wifi/ScanDetailCache;

    move-result-object v4

    if-nez v4, :cond_28

    goto :goto_13

    .line 4446
    :cond_28
    invoke-virtual {v4}, Lcom/android/server/wifi/ScanDetailCache;->getMostRecentScanResult()Landroid/net/wifi/ScanResult;

    move-result-object v4

    if-nez v4, :cond_2f

    goto :goto_13

    .line 4450
    :cond_2f
    iget-wide v5, v4, Landroid/net/wifi/ScanResult;->seen:J

    sub-long v5, v1, v5

    int-to-long v7, p1

    cmp-long v5, v5, v7

    if-gez v5, :cond_13

    .line 4451
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_13

    :cond_3c
    return-object v0
.end method

.method public getPersistentMacAddress(Landroid/net/wifi/WifiConfiguration;)Landroid/net/MacAddress;
    .registers 5

    .line 636
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mRandomizedMacAddressMapping:Ljava/util/Map;

    .line 637
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getNetworkKey()Ljava/lang/String;

    move-result-object v1

    .line 636
    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 640
    const-string v1, "WifiConfigManager"

    if-eqz v0, :cond_23

    .line 642
    :try_start_10
    invoke-static {v0}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object p0
    :try_end_14
    .catch Ljava/lang/IllegalArgumentException; {:try_start_10 .. :try_end_14} :catch_15

    return-object p0

    .line 644
    :catch_15
    const-string v0, "Error creating randomized MAC address from stored value."

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 645
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mRandomizedMacAddressMapping:Ljava/util/Map;

    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getNetworkKey()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 648
    :cond_23
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getNetworkKey()Ljava/lang/String;

    move-result-object v0

    .line 649
    iget v2, p1, Landroid/net/wifi/WifiConfiguration;->persistentMacRandomizationSeed:I

    if-eqz v2, :cond_45

    .line 650
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "-"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p1, Landroid/net/wifi/WifiConfiguration;->persistentMacRandomizationSeed:I

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 652
    :cond_45
    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigManager;->mMacAddressUtil:Lcom/android/server/wifi/MacAddressUtil;

    const/16 v2, 0x3f2

    invoke-virtual {p0, v0, v2}, Lcom/android/server/wifi/MacAddressUtil;->calculatePersistentMacForSta(Ljava/lang/String;I)Landroid/net/MacAddress;

    move-result-object p0

    if-nez p0, :cond_64

    .line 655
    const-string p0, "Failed to generate MAC address from KeyStore even after retrying. Using locally generated MAC address instead."

    invoke-static {v1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 657
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getRandomizedMacAddress()Landroid/net/MacAddress;

    move-result-object p0

    .line 658
    sget-object p1, Lcom/android/server/wifi/WifiConfigManager;->DEFAULT_MAC_ADDRESS:Landroid/net/MacAddress;

    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_64

    .line 659
    invoke-static {}, Lcom/android/wifi/x/com/android/net/module/util/MacAddressUtils;->createRandomUnicastAddress()Landroid/net/MacAddress;

    move-result-object p0

    :cond_64
    return-object p0
.end method

.method protected getRandomizedMacAddressMappingSize()I
    .registers 1

    .line 616
    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigManager;->mRandomizedMacAddressMapping:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result p0

    return p0
.end method

.method public getRandomizedMacAndUpdateIfNeeded(Landroid/net/wifi/WifiConfiguration;Z)Landroid/net/MacAddress;
    .registers 4

    .line 730
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->shouldUseNonPersistentRandomization(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 731
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->updateRandomizedMacIfNeeded(Landroid/net/wifi/WifiConfiguration;)Landroid/net/MacAddress;

    move-result-object p0

    goto :goto_f

    .line 732
    :cond_b
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->setRandomizedMacToPersistentMac(Landroid/net/wifi/WifiConfiguration;)Landroid/net/MacAddress;

    move-result-object p0

    :goto_f
    if-eqz p2, :cond_15

    .line 737
    invoke-static {p0}, Lcom/android/server/wifi/MacAddressUtil;->nextMacAddress(Landroid/net/MacAddress;)Landroid/net/MacAddress;

    move-result-object p0

    :cond_15
    return-object p0
.end method

.method public getSavedNetworkForScanDetail(Lcom/android/server/wifi/ScanDetail;)Landroid/net/wifi/WifiConfiguration;
    .registers 2

    .line 3064
    invoke-virtual {p1}, Lcom/android/server/wifi/ScanDetail;->getScanResult()Landroid/net/wifi/ScanResult;

    move-result-object p1

    if-nez p1, :cond_f

    .line 3066
    const-string p0, "WifiConfigManager"

    const-string p1, "No scan result found in scan detail"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0

    .line 3069
    :cond_f
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getSavedNetworkForScanResult(Landroid/net/wifi/ScanResult;)Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    return-object p0
.end method

.method public getSavedNetworkForScanDetailAndCache(Lcom/android/server/wifi/ScanDetail;)Landroid/net/wifi/WifiConfiguration;
    .registers 4

    .line 3119
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getSavedNetworkForScanDetail(Lcom/android/server/wifi/ScanDetail;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return-object p0

    .line 3123
    :cond_8
    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/WifiConfigManager;->saveToScanDetailCacheForNetwork(Landroid/net/wifi/WifiConfiguration;Lcom/android/server/wifi/ScanDetail;)V

    .line 3129
    invoke-virtual {p1}, Lcom/android/server/wifi/ScanDetail;->getNetworkDetail()Lcom/android/server/wifi/hotspot2/NetworkDetail;

    move-result-object v1

    if-eqz v1, :cond_25

    .line 3130
    invoke-virtual {p1}, Lcom/android/server/wifi/ScanDetail;->getNetworkDetail()Lcom/android/server/wifi/hotspot2/NetworkDetail;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/wifi/hotspot2/NetworkDetail;->getDtimInterval()I

    move-result v1

    if-lez v1, :cond_25

    .line 3131
    invoke-virtual {p1}, Lcom/android/server/wifi/ScanDetail;->getNetworkDetail()Lcom/android/server/wifi/hotspot2/NetworkDetail;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/NetworkDetail;->getDtimInterval()I

    move-result p1

    iput p1, v0, Landroid/net/wifi/WifiConfiguration;->dtimInterval:I

    :cond_25
    const/4 p1, 0x1

    const/16 v1, 0x3f2

    .line 3133
    invoke-direct {p0, v0, p1, v1}, Lcom/android/server/wifi/WifiConfigManager;->createExternalWifiConfiguration(Landroid/net/wifi/WifiConfiguration;ZI)Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    return-object p0
.end method

.method public getSavedNetworkForScanResult(Landroid/net/wifi/ScanResult;)Landroid/net/wifi/WifiConfiguration;
    .registers 5

    .line 3081
    const-string v0, "WifiConfigManager"

    .line 3083
    :try_start_2
    iget-object v1, p0, Lcom/android/server/wifi/WifiConfigManager;->mConfiguredNetworks:Lcom/android/server/wifi/ConfigurationMap;

    invoke-virtual {v1, p1}, Lcom/android/server/wifi/ConfigurationMap;->getByScanResultForCurrentUser(Landroid/net/wifi/ScanResult;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v1
    :try_end_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_8} :catch_9

    goto :goto_10

    :catch_9
    move-exception v1

    .line 3085
    const-string v2, "Failed to lookup network from config map"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v1, 0x0

    :goto_10
    if-eqz v1, :cond_44

    .line 3088
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiConfigManager;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_44

    .line 3089
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v2, "getSavedNetworkFromScanResult Found "

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " for "

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p1, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "["

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, Landroid/net/wifi/ScanResult;->capabilities:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "]"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_44
    return-object v1
.end method

.method public getSavedNetworks(I)Ljava/util/List;
    .registers 4

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 914
    invoke-direct {p0, v0, v0, v1, p1}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetworks(ZZZI)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getScanDetailCacheForNetwork(I)Lcom/android/server/wifi/ScanDetailCache;
    .registers 2

    .line 2969
    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigManager;->mScanDetailCaches:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/ScanDetailCache;

    return-object p0
.end method

.method public getScanListComparator()Ljava/util/Comparator;
    .registers 1

    .line 4327
    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigManager;->mScanListComparator:Lcom/android/server/wifi/WifiConfigurationUtil$WifiConfigurationComparator;

    return-object p0
.end method

.method public handleUserStop(I)V
    .registers 4

    .line 3753
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_17

    .line 3754
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Handling user stop for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiConfigManager"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 3756
    :cond_17
    iget v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mCurrentUserId:I

    if-ne p1, v0, :cond_2f

    iget-object p1, p0, Lcom/android/server/wifi/WifiConfigManager;->mUserManager:Landroid/os/UserManager;

    .line 3757
    invoke-static {v0}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/UserManager;->isUserUnlockingOrUnlocked(Landroid/os/UserHandle;)Z

    move-result p1

    if-eqz p1, :cond_2f

    .line 3758
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConfigManager;->writeBufferedData()Z

    .line 3759
    iget p1, p0, Lcom/android/server/wifi/WifiConfigManager;->mCurrentUserId:I

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->clearInternalDataForUser(I)Ljava/util/Set;

    :cond_2f
    return-void
.end method

.method public handleUserSwitch(I)Ljava/util/Set;
    .registers 7

    .line 3664
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiConfigManager"

    if-eqz v0, :cond_17

    .line 3665
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Handling user switch for "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 3667
    :cond_17
    iget v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mCurrentUserId:I

    if-ne p1, v0, :cond_32

    .line 3668
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "User already in foreground "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 3669
    new-instance p0, Ljava/util/HashSet;

    invoke-direct {p0}, Ljava/util/HashSet;-><init>()V

    return-object p0

    .line 3671
    :cond_32
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mPendingStoreRead:Z

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_4e

    .line 3672
    const-string v0, "User switch before store is read!"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 3673
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mConfiguredNetworks:Lcom/android/server/wifi/ConfigurationMap;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/ConfigurationMap;->setNewUser(I)V

    .line 3674
    iput p1, p0, Lcom/android/server/wifi/WifiConfigManager;->mCurrentUserId:I

    .line 3676
    iput-boolean v3, p0, Lcom/android/server/wifi/WifiConfigManager;->mDeferredUserUnlockRead:Z

    .line 3678
    iput-boolean v2, p0, Lcom/android/server/wifi/WifiConfigManager;->mPendingUnlockStoreRead:Z

    .line 3679
    new-instance p0, Ljava/util/HashSet;

    invoke-direct {p0}, Ljava/util/HashSet;-><init>()V

    return-object p0

    .line 3681
    :cond_4e
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 3684
    iget-boolean v4, p0, Lcom/android/server/wifi/WifiConfigManager;->mIsCurrentUserStopHandled:Z

    if-nez v4, :cond_6e

    .line 3685
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mUserManager:Landroid/os/UserManager;

    iget v4, p0, Lcom/android/server/wifi/WifiConfigManager;->mCurrentUserId:I

    invoke-static {v4}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/os/UserManager;->isUserUnlockingOrUnlocked(Landroid/os/UserHandle;)Z

    move-result v0

    if-eqz v0, :cond_68

    .line 3686
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConfigManager;->writeBufferedData()Z

    .line 3689
    :cond_68
    iget v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mCurrentUserId:I

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConfigManager;->clearInternalDataForUser(I)Ljava/util/Set;

    move-result-object v0

    .line 3691
    :cond_6e
    iget-object v4, p0, Lcom/android/server/wifi/WifiConfigManager;->mConfiguredNetworks:Lcom/android/server/wifi/ConfigurationMap;

    invoke-virtual {v4, p1}, Lcom/android/server/wifi/ConfigurationMap;->setNewUser(I)V

    .line 3692
    iput p1, p0, Lcom/android/server/wifi/WifiConfigManager;->mCurrentUserId:I

    .line 3693
    iput-boolean v3, p0, Lcom/android/server/wifi/WifiConfigManager;->mIsCurrentUserStopHandled:Z

    .line 3700
    iget-object v3, p0, Lcom/android/server/wifi/WifiConfigManager;->mUserManager:Landroid/os/UserManager;

    invoke-static {p1}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object p1

    invoke-virtual {v3, p1}, Landroid/os/UserManager;->isUserUnlockingOrUnlocked(Landroid/os/UserHandle;)Z

    move-result p1

    if-eqz p1, :cond_90

    .line 3701
    iget p1, p0, Lcom/android/server/wifi/WifiConfigManager;->mCurrentUserId:I

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->handleUserUnlockOrSwitch(I)V

    .line 3703
    iget-object p1, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    iget p0, p0, Lcom/android/server/wifi/WifiConfigManager;->mCurrentUserId:I

    invoke-virtual {p1, p0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->onUnlockedUserSwitching(I)V

    return-object v0

    .line 3706
    :cond_90
    iput-boolean v2, p0, Lcom/android/server/wifi/WifiConfigManager;->mPendingUnlockStoreRead:Z

    .line 3707
    const-string p0, "Waiting for user unlock to load from store"

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method

.method public handleUserUnlock(I)V
    .registers 5

    .line 3721
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiConfigManager"

    if-eqz v0, :cond_17

    .line 3722
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Handling user unlock for "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 3724
    :cond_17
    iget v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mCurrentUserId:I

    if-eq p1, v0, :cond_2d

    .line 3725
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Ignore user unlock for non current user "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 3734
    :cond_2d
    iget-boolean p1, p0, Lcom/android/server/wifi/WifiConfigManager;->mPendingStoreRead:Z

    if-eqz p1, :cond_3a

    .line 3735
    const-string p1, "Ignore user unlock until store is read!"

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x1

    .line 3736
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiConfigManager;->mDeferredUserUnlockRead:Z

    return-void

    .line 3739
    :cond_3a
    iget-boolean p1, p0, Lcom/android/server/wifi/WifiConfigManager;->mPendingUnlockStoreRead:Z

    if-eqz p1, :cond_41

    .line 3740
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConfigManager;->handleUserUnlockOrSwitch(I)V

    :cond_41
    return-void
.end method

.method public incrementNetworkNoInternetAccessReports(I)Z
    .registers 4

    .line 2834
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    const/4 p1, 0x0

    if-nez p0, :cond_8

    return p1

    .line 2838
    :cond_8
    iget v0, p0, Landroid/net/wifi/WifiConfiguration;->numNoInternetAccessReports:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Landroid/net/wifi/WifiConfiguration;->numNoInternetAccessReports:I

    .line 2839
    iput-boolean p1, p0, Landroid/net/wifi/WifiConfiguration;->validatedInternetAccess:Z

    return v1
.end method

.method public incrementNumRebootsSinceLastUse()V
    .registers 3

    .line 1975
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetworks()Ljava/util/Collection;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/WifiConfigManager$$ExternalSyntheticLambda12;

    invoke-direct {v1}, Lcom/android/server/wifi/WifiConfigManager$$ExternalSyntheticLambda12;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/Collection;->forEach(Ljava/util/function/Consumer;)V

    .line 1976
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConfigManager;->saveToStore()Z

    return-void
.end method

.method public isAutoJoinRestrictedToSubId()Z
    .registers 1

    .line 3507
    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigManager;->mNonCarrierMergedNetworksStatusTracker:Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;

    invoke-virtual {p0}, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->isRestrictionActive()Z

    move-result p0

    return p0
.end method

.method public isInFlakyRandomizationSsidHotlist(I)Z
    .registers 3

    .line 2348
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p1

    if-eqz p1, :cond_1a

    .line 2349
    iget v0, p1, Landroid/net/wifi/WifiConfiguration;->macRandomizationSetting:I

    if-eqz v0, :cond_1a

    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigManager;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    .line 2351
    invoke-virtual {p0}, Lcom/android/server/wifi/DeviceConfigFacade;->getRandomizationFlakySsidHotlist()Ljava/util/Set;

    move-result-object p0

    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1a

    const/4 p0, 0x1

    return p0

    :cond_1a
    const/4 p0, 0x0

    return p0
.end method

.method public isNetworkTemporarilyDisabledByUser(Ljava/lang/String;)Z
    .registers 3

    .line 3401
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mUserTemporarilyDisabledList:Lcom/android/server/wifi/util/MissingCounterTimerLockList;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/util/MissingCounterTimerLockList;->isLocked(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 p0, 0x1

    return p0

    .line 3404
    :cond_a
    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigManager;->mUserTemporarilyDisabledList:Lcom/android/server/wifi/util/MissingCounterTimerLockList;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/util/MissingCounterTimerLockList;->remove(Ljava/lang/Object;)Z

    const/4 p0, 0x0

    return p0
.end method

.method public isNonCarrierMergedNetworkTemporarilyDisabled(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 2

    .line 3416
    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigManager;->mNonCarrierMergedNetworksStatusTracker:Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->isNetworkDisabled(Landroid/net/wifi/WifiConfiguration;)Z

    move-result p0

    return p0
.end method

.method public isWifi7Enabled(I)Z
    .registers 2

    .line 941
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    if-nez p0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 945
    :cond_8
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->isWifi7Enabled()Z

    move-result p0

    return p0
.end method

.method public loadFromStore()Z
    .registers 6

    .line 3998
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mDeferredUserUnlockRead:Z

    const/4 v1, 0x0

    const-string v2, "WifiConfigManager"

    if-eqz v0, :cond_29

    .line 3999
    const-string v0, "Handling user unlock before loading from store."

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 4000
    iget v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mCurrentUserId:I

    iget-object v3, p0, Lcom/android/server/wifi/WifiConfigManager;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v4, p0, Lcom/android/server/wifi/WifiConfigManager;->mContext:Landroid/content/Context;

    .line 4002
    invoke-virtual {v3, v4}, Lcom/android/server/wifi/FrameworkFacade;->isNiapModeOn(Landroid/content/Context;)Z

    move-result v3

    .line 4001
    invoke-static {v0, v3}, Lcom/android/server/wifi/WifiConfigStore;->createUserFiles(IZ)Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_22

    .line 4004
    const-string p0, "Failed to create user store files"

    invoke-static {v2, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 4007
    :cond_22
    iget-object v3, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiConfigStore:Lcom/android/server/wifi/WifiConfigStore;

    invoke-virtual {v3, v0}, Lcom/android/server/wifi/WifiConfigStore;->setUserStores(Ljava/util/List;)V

    .line 4008
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiConfigManager;->mDeferredUserUnlockRead:Z

    .line 4011
    :cond_29
    :try_start_29
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiConfigStore:Lcom/android/server/wifi/WifiConfigStore;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiConfigStore;->read()V
    :try_end_2e
    .catch Ljava/io/IOException; {:try_start_29 .. :try_end_2e} :catch_47
    .catch Ljava/lang/IllegalStateException; {:try_start_29 .. :try_end_2e} :catch_47
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_29 .. :try_end_2e} :catch_45

    .line 4019
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mNetworkListSharedStoreData:Lcom/android/server/wifi/NetworkListSharedStoreData;

    invoke-virtual {v0}, Lcom/android/server/wifi/NetworkListStoreData;->getConfigurations()Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/WifiConfigManager;->mNetworkListUserStoreData:Lcom/android/server/wifi/NetworkListUserStoreData;

    .line 4020
    invoke-virtual {v1}, Lcom/android/server/wifi/NetworkListStoreData;->getConfigurations()Ljava/util/List;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wifi/WifiConfigManager;->mRandomizedMacStoreData:Lcom/android/server/wifi/RandomizedMacStoreData;

    .line 4021
    invoke-virtual {v2}, Lcom/android/server/wifi/RandomizedMacStoreData;->getMacMapping()Ljava/util/Map;

    move-result-object v2

    .line 4019
    invoke-direct {p0, v0, v1, v2}, Lcom/android/server/wifi/WifiConfigManager;->loadInternalData(Ljava/util/List;Ljava/util/List;Ljava/util/Map;)V

    const/4 p0, 0x1

    return p0

    :catch_45
    move-exception v0

    goto :goto_49

    :catch_47
    move-exception v0

    goto :goto_53

    .line 4016
    :goto_49
    const-string v3, "XML deserialization of store failed. All saved networks are lost!"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 4017
    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiConfigManager;->handleConfigStoreFailure(Z)Z

    move-result p0

    return p0

    .line 4013
    :goto_53
    const-string v3, "Reading from new store failed. All saved networks are lost!"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 4014
    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiConfigManager;->handleConfigStoreFailure(Z)Z

    move-result p0

    return p0
.end method

.method public noteCaptivePortalDetected(I)V
    .registers 2

    .line 2664
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    if-eqz p0, :cond_e

    .line 2666
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setHasNeverDetectedCaptivePortal(Z)V

    :cond_e
    return-void
.end method

.method public onCellularConnectivityChanged(I)V
    .registers 4

    .line 538
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onCellularConnectivityChanged:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConfigManager;->localLog(Ljava/lang/String;)V

    .line 539
    iput p1, p0, Lcom/android/server/wifi/WifiConfigManager;->mCellularConnectivityStatus:I

    return-void
.end method

.method public refreshMacRandomization(I)V
    .registers 4

    .line 4891
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    if-nez p0, :cond_1f

    .line 4893
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "refreshMacRandomization networkId "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " not found"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiConfigManager"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1f
    const-wide/16 v0, 0x0

    .line 4896
    iput-wide v0, p0, Landroid/net/wifi/WifiConfiguration;->randomizedMacExpirationTimeMs:J

    .line 4897
    iput-wide v0, p0, Landroid/net/wifi/WifiConfiguration;->randomizedMacLastModifiedTimeMs:J

    .line 4898
    iget p1, p0, Landroid/net/wifi/WifiConfiguration;->persistentMacRandomizationSeed:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Landroid/net/wifi/WifiConfiguration;->persistentMacRandomizationSeed:I

    return-void
.end method

.method public removeAllEphemeralOrPasspointConfiguredNetworks()Z
    .registers 9

    .line 2268
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiConfigManager"

    if-eqz v0, :cond_b

    .line 2269
    const-string v0, "Removing all passpoint or ephemeral configured networks"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 2272
    :cond_b
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mConfiguredNetworks:Lcom/android/server/wifi/ConfigurationMap;

    .line 2273
    invoke-virtual {v0}, Lcom/android/server/wifi/ConfigurationMap;->valuesForAllUsers()Ljava/util/Collection;

    move-result-object v0

    const/4 v2, 0x0

    new-array v3, v2, [Landroid/net/wifi/WifiConfiguration;

    invoke-interface {v0, v3}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/net/wifi/WifiConfiguration;

    .line 2274
    array-length v3, v0

    move v4, v2

    :goto_1c
    if-ge v2, v3, :cond_6d

    aget-object v5, v0, v2

    .line 2275
    invoke-virtual {v5}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result v6

    const/4 v7, 0x1

    if-eqz v6, :cond_47

    .line 2276
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "Removing passpoint network config "

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2277
    iget v4, v5, Landroid/net/wifi/WifiConfiguration;->networkId:I

    iget v6, v5, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    iget-object v5, v5, Landroid/net/wifi/WifiConfiguration;->creatorName:Ljava/lang/String;

    invoke-virtual {p0, v4, v6, v5}, Lcom/android/server/wifi/WifiConfigManager;->removeNetwork(IILjava/lang/String;)Z

    :goto_45
    move v4, v7

    goto :goto_6a

    .line 2279
    :cond_47
    iget-boolean v6, v5, Landroid/net/wifi/WifiConfiguration;->ephemeral:Z

    if-eqz v6, :cond_6a

    .line 2280
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "Removing ephemeral network config "

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2281
    iget v4, v5, Landroid/net/wifi/WifiConfiguration;->networkId:I

    iget v6, v5, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    iget-object v5, v5, Landroid/net/wifi/WifiConfiguration;->creatorName:Ljava/lang/String;

    invoke-virtual {p0, v4, v6, v5}, Lcom/android/server/wifi/WifiConfigManager;->removeNetwork(IILjava/lang/String;)Z

    goto :goto_45

    :cond_6a
    :goto_6a
    add-int/lit8 v2, v2, 0x1

    goto :goto_1c

    :cond_6d
    return v4
.end method

.method public removeConnectChoiceFromAllNetworks(Ljava/lang/String;)V
    .registers 8

    .line 2807
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiConfigManager"

    if-eqz v0, :cond_17

    .line 2808
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Removing connect choice from all networks "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_17
    if-nez p1, :cond_1a

    goto :goto_7b

    .line 2813
    :cond_1a
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetworks()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_22
    :goto_22
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_65

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/WifiConfiguration;

    .line 2814
    invoke-virtual {v2}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v3

    .line 2815
    invoke-virtual {v3}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getConnectChoice()Ljava/lang/String;

    move-result-object v3

    .line 2816
    invoke-static {v3, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_22

    .line 2817
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "remove connect choice:"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " from "

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v2, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " : "

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v2, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2819
    invoke-direct {p0, v2}, Lcom/android/server/wifi/WifiConfigManager;->clearConnectChoiceInternal(Landroid/net/wifi/WifiConfiguration;)V

    goto :goto_22

    .line 2822
    :cond_65
    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigManager;->mListeners:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_6b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/WifiConfigManager$OnNetworkUpdateListener;

    .line 2823
    invoke-interface {v0, p1}, Lcom/android/server/wifi/WifiConfigManager$OnNetworkUpdateListener;->onConnectChoiceRemoved(Ljava/lang/String;)V

    goto :goto_6b

    :cond_7b
    :goto_7b
    return-void
.end method

.method public removeCustomDhcpOptions(Landroid/net/wifi/WifiSsid;[B)V
    .registers 4

    .line 4849
    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigManager;->mCustomDhcpOptions:Ljava/util/Map;

    new-instance v0, Lcom/android/server/wifi/WifiConfigManager$NetworkIdentifier;

    invoke-direct {v0, p1, p2}, Lcom/android/server/wifi/WifiConfigManager$NetworkIdentifier;-><init>(Landroid/net/wifi/WifiSsid;[B)V

    invoke-interface {p0, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public removeEphemeralCarrierNetworks(Ljava/util/Set;)V
    .registers 8

    .line 3612
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_9

    const-string v0, "removeEphemeralCarrierNetwork"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConfigManager;->localLog(Ljava/lang/String;)V

    .line 3613
    :cond_9
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mConfiguredNetworks:Lcom/android/server/wifi/ConfigurationMap;

    .line 3614
    invoke-virtual {v0}, Lcom/android/server/wifi/ConfigurationMap;->valuesForAllUsers()Ljava/util/Collection;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Landroid/net/wifi/WifiConfiguration;

    invoke-interface {v0, v2}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/net/wifi/WifiConfiguration;

    .line 3615
    array-length v2, v0

    :goto_19
    if-ge v1, v2, :cond_3c

    aget-object v3, v0, v1

    .line 3616
    iget-boolean v4, v3, Landroid/net/wifi/WifiConfiguration;->ephemeral:Z

    if-eqz v4, :cond_39

    iget v4, v3, Landroid/net/wifi/WifiConfiguration;->subscriptionId:I

    const/4 v5, -0x1

    if-ne v4, v5, :cond_27

    goto :goto_39

    .line 3620
    :cond_27
    iget-object v4, v3, Landroid/net/wifi/WifiConfiguration;->creatorName:Ljava/lang/String;

    invoke-interface {p1, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_30

    goto :goto_39

    .line 3623
    :cond_30
    iget v4, v3, Landroid/net/wifi/WifiConfiguration;->networkId:I

    iget v5, v3, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    iget-object v3, v3, Landroid/net/wifi/WifiConfiguration;->creatorName:Ljava/lang/String;

    invoke-virtual {p0, v4, v5, v3}, Lcom/android/server/wifi/WifiConfigManager;->removeNetwork(IILjava/lang/String;)Z

    :cond_39
    :goto_39
    add-int/lit8 v1, v1, 0x1

    goto :goto_19

    :cond_3c
    return-void
.end method

.method public removeNetwork(IILjava/lang/String;)Z
    .registers 10

    .line 2159
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v0, p2}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->doesUidBelongToCurrentUserOrDeviceOwner(I)Z

    move-result v0

    const-string v1, "UID "

    const-string v2, "WifiConfigManager"

    const/4 v3, 0x0

    if-nez v0, :cond_22

    .line 2160
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " not visible to the current user"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    .line 2163
    :cond_22
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-nez v0, :cond_29

    return v3

    .line 2168
    :cond_29
    iget-boolean v4, p0, Lcom/android/server/wifi/WifiConfigManager;->mIsCurrentUserAdmin:Z

    const/4 v5, 0x1

    xor-int/2addr v4, v5

    invoke-direct {p0, v0, p2, p3, v4}, Lcom/android/server/wifi/WifiConfigManager;->canModifyNetwork(Landroid/net/wifi/WifiConfiguration;ILjava/lang/String;Z)Z

    move-result p3

    if-nez p3, :cond_4f

    .line 2170
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " does not have permission to delete configuration "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2171
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 2170
    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    .line 2174
    :cond_4f
    invoke-direct {p0, v0, p2}, Lcom/android/server/wifi/WifiConfigManager;->removeNetworkInternal(Landroid/net/wifi/WifiConfiguration;I)Z

    move-result p2

    if-nez p2, :cond_6b

    .line 2175
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Failed to remove network "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getPrintableSsid()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    .line 2178
    :cond_6b
    iget p2, p0, Lcom/android/server/wifi/WifiConfigManager;->mLastSelectedNetworkId:I

    if-ne p1, p2, :cond_72

    .line 2179
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConfigManager;->clearLastSelectedNetwork()V

    .line 2181
    :cond_72
    iget-boolean p1, v0, Landroid/net/wifi/WifiConfiguration;->ephemeral:Z

    if-nez p1, :cond_81

    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result p1

    if-nez p1, :cond_81

    .line 2182
    iget-object p1, p0, Lcom/android/server/wifi/WifiConfigManager;->mLruConnectionTracker:Lcom/android/server/wifi/util/LruConnectionTracker;

    invoke-virtual {p1, v0}, Lcom/android/server/wifi/util/LruConnectionTracker;->removeNetwork(Landroid/net/wifi/WifiConfiguration;)V

    .line 2184
    :cond_81
    invoke-direct {p0, v5, v0}, Lcom/android/server/wifi/WifiConfigManager;->sendConfiguredNetworkChangedBroadcast(ILandroid/net/wifi/WifiConfiguration;)V

    .line 2186
    iget-boolean p1, v0, Landroid/net/wifi/WifiConfiguration;->ephemeral:Z

    if-nez p1, :cond_91

    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result p1

    if-nez p1, :cond_91

    .line 2187
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConfigManager;->saveToStore()Z

    .line 2189
    :cond_91
    iget-object p1, p0, Lcom/android/server/wifi/WifiConfigManager;->mListeners:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_97
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_ad

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/server/wifi/WifiConfigManager$OnNetworkUpdateListener;

    const/16 p3, 0x3f2

    .line 2191
    invoke-direct {p0, v0, v5, p3}, Lcom/android/server/wifi/WifiConfigManager;->createExternalWifiConfiguration(Landroid/net/wifi/WifiConfiguration;ZI)Landroid/net/wifi/WifiConfiguration;

    move-result-object p3

    .line 2190
    invoke-interface {p2, p3}, Lcom/android/server/wifi/WifiConfigManager$OnNetworkUpdateListener;->onNetworkRemoved(Landroid/net/wifi/WifiConfiguration;)V

    goto :goto_97

    :cond_ad
    return v5
.end method

.method public removeNetworksForApp(Landroid/content/pm/ApplicationInfo;)Ljava/util/Set;
    .registers 10

    if-eqz p1, :cond_8b

    .line 2215
    iget-object v0, p1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    if-nez v0, :cond_8

    goto/16 :goto_8b

    .line 2218
    :cond_8
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Remove all networks for app "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiConfigManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2219
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    .line 2220
    iget-object v1, p0, Lcom/android/server/wifi/WifiConfigManager;->mConfiguredNetworks:Lcom/android/server/wifi/ConfigurationMap;

    .line 2221
    invoke-virtual {v1}, Lcom/android/server/wifi/ConfigurationMap;->valuesForAllUsers()Ljava/util/Collection;

    move-result-object v1

    const/4 v2, 0x0

    new-array v3, v2, [Landroid/net/wifi/WifiConfiguration;

    invoke-interface {v1, v3}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Landroid/net/wifi/WifiConfiguration;

    .line 2222
    array-length v3, v1

    :goto_30
    if-ge v2, v3, :cond_8a

    aget-object v4, v1, v2

    .line 2223
    iget v5, p1, Landroid/content/pm/ApplicationInfo;->uid:I

    iget v6, v4, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    if-ne v5, v6, :cond_87

    iget-object v5, p1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    .line 2224
    invoke-direct {p0, v4}, Lcom/android/server/wifi/WifiConfigManager;->getCreatorPackageName(Landroid/net/wifi/WifiConfiguration;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_47

    goto :goto_87

    .line 2227
    :cond_47
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Removing network "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, v4, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ", application \""

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "\" uninstalled from user "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, p1, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 2229
    invoke-static {v6}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 2227
    invoke-direct {p0, v5}, Lcom/android/server/wifi/WifiConfigManager;->localLog(Ljava/lang/String;)V

    .line 2230
    iget v5, v4, Landroid/net/wifi/WifiConfiguration;->networkId:I

    iget v6, v4, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    iget-object v7, v4, Landroid/net/wifi/WifiConfiguration;->creatorName:Ljava/lang/String;

    invoke-virtual {p0, v5, v6, v7}, Lcom/android/server/wifi/WifiConfigManager;->removeNetwork(IILjava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_87

    .line 2231
    iget v4, v4, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_87
    :goto_87
    add-int/lit8 v2, v2, 0x1

    goto :goto_30

    :cond_8a
    return-object v0

    .line 2216
    :cond_8b
    :goto_8b
    sget-object p0, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    return-object p0
.end method

.method removeNetworksForUser(I)Ljava/util/Set;
    .registers 10

    .line 2245
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Remove all networks for user "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiConfigManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2246
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    .line 2247
    iget-object v1, p0, Lcom/android/server/wifi/WifiConfigManager;->mConfiguredNetworks:Lcom/android/server/wifi/ConfigurationMap;

    .line 2248
    invoke-virtual {v1}, Lcom/android/server/wifi/ConfigurationMap;->valuesForAllUsers()Ljava/util/Collection;

    move-result-object v1

    const/4 v2, 0x0

    new-array v3, v2, [Landroid/net/wifi/WifiConfiguration;

    invoke-interface {v1, v3}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Landroid/net/wifi/WifiConfiguration;

    .line 2249
    array-length v3, v1

    :goto_28
    if-ge v2, v3, :cond_6b

    aget-object v4, v1, v2

    .line 2250
    invoke-virtual {v4}, Landroid/net/wifi/WifiConfiguration;->getCreatorUserIdInternal()I

    move-result v5

    if-eq p1, v5, :cond_33

    goto :goto_68

    .line 2253
    :cond_33
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Removing network "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, v4, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ", user "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " removed"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/android/server/wifi/WifiConfigManager;->localLog(Ljava/lang/String;)V

    .line 2254
    iget v5, v4, Landroid/net/wifi/WifiConfiguration;->networkId:I

    iget v6, v4, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    iget-object v7, v4, Landroid/net/wifi/WifiConfiguration;->creatorName:Ljava/lang/String;

    invoke-virtual {p0, v5, v6, v7}, Lcom/android/server/wifi/WifiConfigManager;->removeNetwork(IILjava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_68

    .line 2255
    iget v4, v4, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_68
    :goto_68
    add-int/lit8 v2, v2, 0x1

    goto :goto_28

    :cond_6b
    return-object v0
.end method

.method public removeNonCallerConfiguredNetwork(I)Z
    .registers 9

    .line 2325
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiConfigManager"

    if-eqz v0, :cond_17

    .line 2326
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "removeNonCallerConfiguredNetwork caller = "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 2329
    :cond_17
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mConfiguredNetworks:Lcom/android/server/wifi/ConfigurationMap;

    .line 2330
    invoke-virtual {v0}, Lcom/android/server/wifi/ConfigurationMap;->valuesForAllUsers()Ljava/util/Collection;

    move-result-object v0

    const/4 v2, 0x0

    new-array v3, v2, [Landroid/net/wifi/WifiConfiguration;

    invoke-interface {v0, v3}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/net/wifi/WifiConfiguration;

    .line 2331
    array-length v3, v0

    move v4, v2

    :goto_28
    if-ge v2, v3, :cond_52

    aget-object v5, v0, v2

    .line 2332
    iget v6, v5, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    if-eq v6, p1, :cond_4f

    .line 2333
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "Removing non-caller network config "

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2334
    iget v4, v5, Landroid/net/wifi/WifiConfiguration;->networkId:I

    iget v6, v5, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    iget-object v5, v5, Landroid/net/wifi/WifiConfiguration;->creatorName:Ljava/lang/String;

    invoke-virtual {p0, v4, v6, v5}, Lcom/android/server/wifi/WifiConfigManager;->removeNetwork(IILjava/lang/String;)Z

    const/4 v4, 0x1

    :cond_4f
    add-int/lit8 v2, v2, 0x1

    goto :goto_28

    :cond_52
    return v4
.end method

.method public removeOnNetworkUpdateListener(Lcom/android/server/wifi/WifiConfigManager$OnNetworkUpdateListener;)V
    .registers 2

    if-nez p1, :cond_a

    .line 4240
    const-string p0, "WifiConfigManager"

    const-string p1, "removeOnNetworkUpdateListener: listener must not be null"

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 4243
    :cond_a
    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigManager;->mListeners:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public removePasspointConfiguredNetwork(Ljava/lang/String;)Z
    .registers 4

    .line 2310
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetwork(Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;

    move-result-object p1

    if-eqz p1, :cond_2e

    .line 2311
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result v0

    if-eqz v0, :cond_2e

    .line 2312
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Removing passpoint network config "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiConfigManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2313
    iget v0, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    iget v1, p1, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->creatorName:Ljava/lang/String;

    invoke-virtual {p0, v0, v1, p1}, Lcom/android/server/wifi/WifiConfigManager;->removeNetwork(IILjava/lang/String;)Z

    move-result p0

    return p0

    :cond_2e
    const/4 p0, 0x0

    return p0
.end method

.method public removeSuggestionConfiguredNetwork(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 5

    .line 2295
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v0

    .line 2294
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetwork(Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-eqz v0, :cond_34

    .line 2296
    iget-boolean v1, v0, Landroid/net/wifi/WifiConfiguration;->ephemeral:Z

    if-eqz v1, :cond_34

    iget-boolean v1, v0, Landroid/net/wifi/WifiConfiguration;->fromWifiNetworkSuggestion:Z

    if-eqz v1, :cond_34

    .line 2297
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Removing suggestion network config "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "WifiConfigManager"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2298
    iget v0, v0, Landroid/net/wifi/WifiConfiguration;->networkId:I

    iget v1, p1, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->creatorName:Ljava/lang/String;

    invoke-virtual {p0, v0, v1, p1}, Lcom/android/server/wifi/WifiConfigManager;->removeNetwork(IILjava/lang/String;)Z

    move-result p0

    return p0

    :cond_34
    const/4 p0, 0x0

    return p0
.end method

.method public resetSimNetworks()V
    .registers 9

    .line 3568
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_9

    const-string v0, "resetSimNetworks"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConfigManager;->localLog(Ljava/lang/String;)V

    .line 3569
    :cond_9
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetworks()Ljava/util/Collection;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Landroid/net/wifi/WifiConfiguration;

    .line 3570
    invoke-interface {v0, v2}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/net/wifi/WifiConfiguration;

    .line 3571
    array-length v2, v0

    :goto_17
    if-ge v1, v2, :cond_95

    aget-object v3, v0, v1

    .line 3572
    iget-object v4, v3, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    if-eqz v4, :cond_92

    .line 3573
    invoke-virtual {v4}, Landroid/net/wifi/WifiEnterpriseConfig;->isAuthenticationSimBased()Z

    move-result v4

    if-nez v4, :cond_26

    goto :goto_92

    .line 3576
    :cond_26
    iget-boolean v4, v3, Landroid/net/wifi/WifiConfiguration;->ephemeral:Z

    if-nez v4, :cond_89

    invoke-virtual {v3}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result v4

    if-eqz v4, :cond_31

    goto :goto_89

    .line 3580
    :cond_31
    iget-object v4, v3, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {v4}, Landroid/net/wifi/WifiEnterpriseConfig;->getEapMethod()I

    move-result v4

    if-nez v4, :cond_70

    .line 3581
    iget-object v4, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    .line 3582
    invoke-virtual {v4, v3}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getSimIdentity(Landroid/net/wifi/WifiConfiguration;)Landroid/util/Pair;

    move-result-object v4

    .line 3583
    iget-boolean v5, p0, Lcom/android/server/wifi/WifiConfigManager;->mVerboseLoggingEnabled:Z

    const-string v6, "WifiConfigManager"

    if-eqz v5, :cond_5e

    .line 3584
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v7, "New identity for config "

    invoke-direct {v5, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v7, ": "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v6, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5e
    if-nez v4, :cond_66

    .line 3588
    const-string v3, "Identity is null"

    invoke-static {v6, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_92

    .line 3590
    :cond_66
    iget-object v3, v3, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    iget-object v4, v4, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/net/wifi/WifiEnterpriseConfig;->setIdentity(Ljava/lang/String;)V

    goto :goto_92

    .line 3596
    :cond_70
    iget-object v4, v3, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    const-string v5, ""

    invoke-virtual {v4, v5}, Landroid/net/wifi/WifiEnterpriseConfig;->setIdentity(Ljava/lang/String;)V

    .line 3597
    iget-object v4, v3, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    .line 3598
    invoke-virtual {v4}, Landroid/net/wifi/WifiEnterpriseConfig;->getAnonymousIdentity()Ljava/lang/String;

    move-result-object v4

    .line 3597
    invoke-static {v4}, Lcom/android/server/wifi/WifiCarrierInfoManager;->isAnonymousAtRealmIdentity(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_92

    .line 3599
    iget-object v3, v3, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {v3, v5}, Landroid/net/wifi/WifiEnterpriseConfig;->setAnonymousIdentity(Ljava/lang/String;)V

    goto :goto_92

    .line 3577
    :cond_89
    :goto_89
    iget v4, v3, Landroid/net/wifi/WifiConfiguration;->networkId:I

    iget v5, v3, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    iget-object v3, v3, Landroid/net/wifi/WifiConfiguration;->creatorName:Ljava/lang/String;

    invoke-virtual {p0, v4, v5, v3}, Lcom/android/server/wifi/WifiConfigManager;->removeNetwork(IILjava/lang/String;)Z

    :cond_92
    :goto_92
    add-int/lit8 v1, v1, 0x1

    goto :goto_17

    :cond_95
    return-void
.end method

.method public retrieveHiddenNetworkList(Z)Ljava/util/List;
    .registers 7

    .line 3372
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 3373
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetworks()Ljava/util/List;

    move-result-object v1

    .line 3375
    new-instance v2, Lcom/android/server/wifi/WifiConfigManager$$ExternalSyntheticLambda7;

    invoke-direct {v2}, Lcom/android/server/wifi/WifiConfigManager$$ExternalSyntheticLambda7;-><init>()V

    invoke-interface {v1, v2}, Ljava/util/List;->removeIf(Ljava/util/function/Predicate;)Z

    .line 3376
    iget-object v2, p0, Lcom/android/server/wifi/WifiConfigManager;->mScanListComparator:Lcom/android/server/wifi/WifiConfigurationUtil$WifiConfigurationComparator;

    invoke-interface {v1, v2}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 3378
    new-instance v2, Ljava/util/LinkedHashSet;

    invoke-direct {v2}, Ljava/util/LinkedHashSet;-><init>()V

    .line 3379
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_46

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/wifi/WifiConfiguration;

    if-eqz p1, :cond_32

    .line 3380
    iget-boolean v4, v3, Landroid/net/wifi/WifiConfiguration;->allowAutojoin:Z

    if-nez v4, :cond_32

    goto :goto_1f

    .line 3383
    :cond_32
    iget-object v4, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v4}, Lcom/android/server/wifi/WifiInjector;->getSsidTranslator()Lcom/android/server/wifi/SsidTranslator;

    move-result-object v4

    iget-object v3, v3, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 3384
    invoke-static {v3}, Landroid/net/wifi/WifiSsid;->fromString(Ljava/lang/String;)Landroid/net/wifi/WifiSsid;

    move-result-object v3

    invoke-virtual {v4, v3}, Lcom/android/server/wifi/SsidTranslator;->getAllPossibleOriginalSsids(Landroid/net/wifi/WifiSsid;)Ljava/util/List;

    move-result-object v3

    .line 3383
    invoke-interface {v2, v3}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    goto :goto_1f

    .line 3386
    :cond_46
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_4a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_63

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/wifi/WifiSsid;

    .line 3387
    new-instance v1, Landroid/net/wifi/WifiScanner$ScanSettings$HiddenNetwork;

    invoke-virtual {p1}, Landroid/net/wifi/WifiSsid;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Landroid/net/wifi/WifiScanner$ScanSettings$HiddenNetwork;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4a

    :cond_63
    return-object v0
.end method

.method public declared-synchronized saveToStore()Z
    .registers 3

    monitor-enter p0

    .line 4065
    :try_start_1
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mPendingStoreRead:Z

    if-eqz v0, :cond_11

    .line 4066
    const-string v0, "WifiConfigManager"

    const-string v1, "Cannot save to store before store is read!"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_c
    .catchall {:try_start_1 .. :try_end_c} :catchall_f

    .line 4067
    monitor-exit p0

    const/4 p0, 0x0

    return p0

    :catchall_f
    move-exception v0

    goto :goto_17

    .line 4070
    :cond_11
    :try_start_11
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConfigManager;->startBufferedWriteAlarm()V
    :try_end_14
    .catchall {:try_start_11 .. :try_end_14} :catchall_f

    .line 4071
    monitor-exit p0

    const/4 p0, 0x1

    return p0

    :goto_17
    :try_start_17
    monitor-exit p0
    :try_end_18
    .catchall {:try_start_17 .. :try_end_18} :catchall_f

    throw v0
.end method

.method public setIpProvisioningTimedOut(IZ)Z
    .registers 3

    .line 2888
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    if-nez p0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 2892
    :cond_8
    invoke-virtual {p0, p2}, Landroid/net/wifi/WifiConfiguration;->setIpProvisioningTimedOut(Z)V

    const/4 p0, 0x1

    return p0
.end method

.method public setLegacyUserConnectChoice(Landroid/net/wifi/WifiConfiguration;I)Z
    .registers 12

    .line 4367
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetworks()Ljava/util/Collection;

    move-result-object v0

    .line 4368
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 4369
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v2

    .line 4370
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v3, 0x0

    :cond_12
    :goto_12
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/wifi/WifiConfiguration;

    .line 4371
    invoke-virtual {v4}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v5

    .line 4372
    iget v6, v4, Landroid/net/wifi/WifiConfiguration;->networkId:I

    iget v7, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    const/4 v8, 0x1

    if-ne v6, v7, :cond_5d

    .line 4373
    invoke-virtual {v5}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getConnectChoice()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_12

    .line 4374
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v6, "Remove user selection preference of "

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getConnectChoice()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " from "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v4, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " : "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v4, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/android/server/wifi/WifiConfigManager;->localLog(Ljava/lang/String;)V

    .line 4376
    invoke-direct {p0, v4}, Lcom/android/server/wifi/WifiConfigManager;->clearConnectChoiceInternal(Landroid/net/wifi/WifiConfiguration;)V

    :goto_5b
    move v3, v8

    goto :goto_12

    .line 4382
    :cond_5d
    invoke-virtual {v5}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getSeenInLastQualifiedNetworkSelection()Z

    move-result v5

    if-eqz v5, :cond_12

    .line 4383
    invoke-direct {p0, v4, v2, p2}, Lcom/android/server/wifi/WifiConfigManager;->setConnectChoiceInternal(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;I)V

    .line 4385
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5b

    .line 4389
    :cond_6a
    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigManager;->mListeners:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_70
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_80

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/WifiConfigManager$OnNetworkUpdateListener;

    .line 4390
    invoke-interface {p1, v1, v2, p2}, Lcom/android/server/wifi/WifiConfigManager$OnNetworkUpdateListener;->onConnectChoiceSet(Ljava/util/List;Ljava/lang/String;I)V

    goto :goto_70

    :cond_80
    return v3
.end method

.method public setNetworkCandidateScanResult(ILandroid/net/wifi/ScanResult;ILandroid/net/wifi/SecurityParams;)Z
    .registers 8

    .line 2761
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiConfigManager"

    if-eqz v0, :cond_27

    .line 2762
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Set network candidate scan result "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " for "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " with security params "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 2765
    :cond_27
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    if-nez p0, :cond_40

    .line 2767
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Cannot find network for "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    .line 2770
    :cond_40
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setCandidate(Landroid/net/wifi/ScanResult;)V

    .line 2771
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object p1

    invoke-virtual {p1, p3}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setCandidateScore(I)V

    .line 2772
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setSeenInLastQualifiedNetworkSelection(Z)V

    .line 2773
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object p0

    invoke-virtual {p0, p4}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setCandidateSecurityParams(Landroid/net/wifi/SecurityParams;)V

    return p2
.end method

.method public setNetworkDefaultGwMacAddress(ILjava/lang/String;)Z
    .registers 3

    .line 2711
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    if-nez p0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 2715
    :cond_8
    iput-object p2, p0, Landroid/net/wifi/WifiConfiguration;->defaultGwMacAddress:Ljava/lang/String;

    const/4 p0, 0x1

    return p0
.end method

.method public setNetworkLastUsedSecurityParams(ILandroid/net/wifi/SecurityParams;)Z
    .registers 5

    .line 2785
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    .line 2786
    const-string v1, "WifiConfigManager"

    if-nez v0, :cond_1b

    .line 2787
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Cannot find network for "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    .line 2790
    :cond_1b
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setLastUsedSecurityParams(Landroid/net/wifi/SecurityParams;)V

    .line 2791
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiConfigManager;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_47

    .line 2792
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Update last used security param for "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " with security type "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2793
    invoke-virtual {p2}, Landroid/net/wifi/SecurityParams;->getSecurityType()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 2792
    invoke-static {v1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_47
    const/4 p0, 0x1

    return p0
.end method

.method public setNetworkNoInternetAccessExpected(IZ)Z
    .registers 3

    .line 2872
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    if-nez p0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 2876
    :cond_8
    iput-boolean p2, p0, Landroid/net/wifi/WifiConfiguration;->noInternetAccessExpected:Z

    const/4 p0, 0x1

    return p0
.end method

.method public setNetworkValidatedInternetAccess(IZ)Z
    .registers 5

    .line 2851
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_8

    return v0

    .line 2855
    :cond_8
    iput-boolean p2, p1, Landroid/net/wifi/WifiConfiguration;->validatedInternetAccess:Z

    const/4 v1, 0x1

    if-eqz p2, :cond_16

    .line 2857
    iput v0, p1, Landroid/net/wifi/WifiConfiguration;->numNoInternetAccessReports:I

    .line 2858
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setHasEverValidatedInternetAccess(Z)V

    .line 2860
    :cond_16
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConfigManager;->saveToStore()Z

    return v1
.end method

.method public setRecentFailureAssociationStatus(II)V
    .registers 7

    .line 4261
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p1

    if-nez p1, :cond_7

    goto :goto_23

    .line 4265
    :cond_7
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v0, p2}, Lcom/android/server/wifi/WifiMetrics;->incrementRecentFailureAssociationStatusCount(I)V

    .line 4266
    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->recentFailure:Landroid/net/wifi/WifiConfiguration$RecentFailure;

    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration$RecentFailure;->getAssociationStatus()I

    move-result v0

    .line 4267
    iget-object v1, p1, Landroid/net/wifi/WifiConfiguration;->recentFailure:Landroid/net/wifi/WifiConfiguration$RecentFailure;

    iget-object v2, p0, Lcom/android/server/wifi/WifiConfigManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v2}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v2

    invoke-virtual {v1, p2, v2, v3}, Landroid/net/wifi/WifiConfiguration$RecentFailure;->setAssociationStatus(IJ)V

    if-eq v0, p2, :cond_23

    const/4 p2, 0x2

    .line 4269
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/WifiConfigManager;->sendConfiguredNetworkChangedBroadcast(ILandroid/net/wifi/WifiConfiguration;)V

    :cond_23
    :goto_23
    return-void
.end method

.method public setRestrictAutoJoinToSubIdCallback(Lcom/android/server/wifi/WifiConfigManager$OnRestrictAutoJoinToSubIdCallback;)V
    .registers 2

    .line 4251
    iput-object p1, p0, Lcom/android/server/wifi/WifiConfigManager;->mOnRestrictAutoJoinToSubIdCallback:Lcom/android/server/wifi/WifiConfigManager$OnRestrictAutoJoinToSubIdCallback;

    return-void
.end method

.method public setTofuDialogApproved(IZ)V
    .registers 3

    .line 4802
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    if-nez p0, :cond_7

    goto :goto_16

    .line 4804
    :cond_7
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->isEnterprise()Z

    move-result p1

    if-nez p1, :cond_e

    goto :goto_16

    .line 4805
    :cond_e
    iget-object p1, p0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {p1}, Landroid/net/wifi/WifiEnterpriseConfig;->isEapMethodServerCertUsed()Z

    move-result p1

    if-nez p1, :cond_17

    :goto_16
    return-void

    .line 4806
    :cond_17
    iget-object p0, p0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {p0, p2}, Landroid/net/wifi/WifiEnterpriseConfig;->setTofuDialogApproved(Z)V

    return-void
.end method

.method public setTofuPostConnectionState(II)V
    .registers 4

    const/4 v0, 0x2

    if-eq p2, v0, :cond_1a

    const/4 v0, 0x3

    if-eq p2, v0, :cond_1a

    .line 4820
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Invalid post-connection TOFU state "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiConfigManager"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 4823
    :cond_1a
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    if-nez p0, :cond_21

    goto :goto_30

    .line 4825
    :cond_21
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->isEnterprise()Z

    move-result p1

    if-nez p1, :cond_28

    goto :goto_30

    .line 4826
    :cond_28
    iget-object p1, p0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {p1}, Landroid/net/wifi/WifiEnterpriseConfig;->isEapMethodServerCertUsed()Z

    move-result p1

    if-nez p1, :cond_31

    :goto_30
    return-void

    .line 4827
    :cond_31
    iget-object p0, p0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {p0, p2}, Landroid/net/wifi/WifiEnterpriseConfig;->setTofuConnectionState(I)V

    return-void
.end method

.method public setUserApproveNoCaCert(IZ)V
    .registers 3

    .line 4774
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    if-nez p0, :cond_7

    goto :goto_16

    .line 4776
    :cond_7
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->isEnterprise()Z

    move-result p1

    if-nez p1, :cond_e

    goto :goto_16

    .line 4777
    :cond_e
    iget-object p1, p0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {p1}, Landroid/net/wifi/WifiEnterpriseConfig;->isEapMethodServerCertUsed()Z

    move-result p1

    if-nez p1, :cond_17

    :goto_16
    return-void

    .line 4778
    :cond_17
    iget-object p0, p0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {p0, p2}, Landroid/net/wifi/WifiEnterpriseConfig;->setUserApproveNoCaCert(Z)V

    return-void
.end method

.method public shouldUseNonPersistentRandomization(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 6

    .line 559
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConfigManager;->isMacRandomizationSupported()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_51

    iget v0, p1, Landroid/net/wifi/WifiConfiguration;->macRandomizationSetting:I

    if-nez v0, :cond_c

    goto :goto_51

    .line 565
    :cond_c
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v2, p0, Lcom/android/server/wifi/WifiConfigManager;->mContext:Landroid/content/Context;

    const-string v3, "non_persistent_mac_randomization_force_enabled"

    invoke-virtual {v0, v2, v3, v1}, Lcom/android/server/wifi/FrameworkFacade;->getIntegerSetting(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_1a

    return v2

    .line 571
    :cond_1a
    iget v0, p1, Landroid/net/wifi/WifiConfiguration;->macRandomizationSetting:I

    const/4 v3, 0x2

    if-ne v0, v3, :cond_20

    return v2

    :cond_20
    if-ne v0, v2, :cond_23

    return v1

    .line 579
    :cond_23
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getIpConfiguration()Landroid/net/IpConfiguration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/IpConfiguration;->getIpAssignment()Landroid/net/IpConfiguration$IpAssignment;

    move-result-object v0

    sget-object v3, Landroid/net/IpConfiguration$IpAssignment;->STATIC:Landroid/net/IpConfiguration$IpAssignment;

    if-ne v0, v3, :cond_30

    return v1

    .line 582
    :cond_30
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->isOpenNetwork()Z

    move-result v0

    if-eqz v0, :cond_3d

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->shouldEnableNonPersistentRandomizationOnOpenNetwork(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v0

    if-eqz v0, :cond_3d

    return v2

    .line 585
    :cond_3d
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result v0

    if-eqz v0, :cond_4a

    .line 586
    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->FQDN:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->isNetworkOptInForNonPersistentRandomization(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 588
    :cond_4a
    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->isNetworkOptInForNonPersistentRandomization(Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_51
    :goto_51
    return v1
.end method

.method public startRestrictingAutoJoinToSubscriptionId(I)V
    .registers 11

    .line 3453
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f050006

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    .line 3455
    iget-object v1, p0, Lcom/android/server/wifi/WifiConfigManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f050005

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    .line 3457
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "startRestrictingAutoJoinToSubscriptionId: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " minDisableDurationMinutes:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " maxDisableDurationMinutes:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/android/server/wifi/WifiConfigManager;->localLog(Ljava/lang/String;)V

    const v2, 0xea60

    mul-int/2addr v1, v2

    int-to-long v7, v1

    .line 3462
    iget-object v1, p0, Lcom/android/server/wifi/WifiConfigManager;->mNonCarrierMergedNetworksStatusTracker:Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;

    invoke-virtual {v1}, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->clear()V

    .line 3463
    iget-object v3, p0, Lcom/android/server/wifi/WifiConfigManager;->mNonCarrierMergedNetworksStatusTracker:Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;

    mul-int/2addr v0, v2

    int-to-long v5, v0

    move v4, p1

    invoke-virtual/range {v3 .. v8}, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->disableAllNonCarrierMergedNetworks(IJJ)V

    .line 3466
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetworks()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_55
    :goto_55
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_94

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Landroid/net/wifi/WifiConfiguration;

    .line 3467
    iget v1, v4, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {p0, v1}, Lcom/android/server/wifi/WifiConfigManager;->getScanDetailCacheForNetwork(I)Lcom/android/server/wifi/ScanDetailCache;

    move-result-object v1

    if-nez v1, :cond_6b

    goto :goto_55

    .line 3471
    :cond_6b
    invoke-virtual {v1}, Lcom/android/server/wifi/ScanDetailCache;->getMostRecentScanResult()Landroid/net/wifi/ScanResult;

    move-result-object v1

    if-nez v1, :cond_72

    goto :goto_55

    .line 3475
    :cond_72
    iget-object v2, p0, Lcom/android/server/wifi/WifiConfigManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v2}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide v2

    iget-wide v5, v1, Landroid/net/wifi/ScanResult;->seen:J

    sub-long/2addr v2, v5

    const-wide/32 v5, 0x927c0

    cmp-long v1, v2, v5

    if-gez v1, :cond_55

    .line 3478
    iget-boolean v1, v4, Landroid/net/wifi/WifiConfiguration;->carrierMerged:Z

    if-eqz v1, :cond_8b

    iget v1, v4, Landroid/net/wifi/WifiConfiguration;->subscriptionId:I

    if-ne v1, p1, :cond_8b

    goto :goto_55

    .line 3481
    :cond_8b
    iget-object v3, p0, Lcom/android/server/wifi/WifiConfigManager;->mNonCarrierMergedNetworksStatusTracker:Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;

    const-wide/32 v5, 0x36ee80

    invoke-virtual/range {v3 .. v8}, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->temporarilyDisableNetwork(Landroid/net/wifi/WifiConfiguration;JJ)V

    goto :goto_55

    :cond_94
    return-void
.end method

.method public stopRestrictingAutoJoinToSubscriptionId()V
    .registers 1

    .line 3491
    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigManager;->mNonCarrierMergedNetworksStatusTracker:Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;

    invoke-virtual {p0}, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->clear()V

    return-void
.end method

.method public tryEnableNetwork(I)Z
    .registers 4

    .line 2464
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_8

    return v0

    .line 2468
    :cond_8
    iget-object v1, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiBlocklistMonitor:Lcom/android/server/wifi/WifiBlocklistMonitor;

    invoke-virtual {v1, p1}, Lcom/android/server/wifi/WifiBlocklistMonitor;->shouldEnableNetwork(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v1

    if-eqz v1, :cond_15

    .line 2469
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/WifiConfigManager;->updateNetworkSelectionStatus(Landroid/net/wifi/WifiConfiguration;I)Z

    move-result p0

    return p0

    :cond_15
    return v0
.end method

.method public updateBeforeConnect(IILjava/lang/String;Z)V
    .registers 6

    .line 4410
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->userEnabledNetwork(I)Z

    const/4 v0, 0x0

    .line 4411
    invoke-virtual {p0, p1, p4, p2, v0}, Lcom/android/server/wifi/WifiConfigManager;->enableNetwork(IZILjava/lang/String;)Z

    move-result p4

    if-eqz p4, :cond_12

    .line 4412
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiConfigManager;->updateLastConnectUid(II)Z

    move-result p0

    if-nez p0, :cond_11

    goto :goto_12

    :cond_11
    return-void

    .line 4413
    :cond_12
    :goto_12
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p4, "connect Allowing uid "

    invoke-direct {p0, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " packageName "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " with insufficient permissions to connect="

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiConfigManager"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public updateBeforeSaveNetwork(Landroid/net/wifi/WifiConfiguration;ILjava/lang/String;)Lcom/android/server/wifi/NetworkUpdateResult;
    .registers 9

    .line 4421
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/WifiConfigManager;->addOrUpdateNetwork(Landroid/net/wifi/WifiConfiguration;I)Lcom/android/server/wifi/NetworkUpdateResult;

    move-result-object p3

    .line 4422
    invoke-virtual {p3}, Lcom/android/server/wifi/NetworkUpdateResult;->isSuccess()Z

    move-result v0

    const-string v1, " failed"

    const-string v2, "WifiConfigManager"

    if-nez v0, :cond_23

    .line 4423
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "saveNetwork adding/updating config="

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object p3

    .line 4426
    :cond_23
    invoke-virtual {p3}, Lcom/android/server/wifi/NetworkUpdateResult;->getNetworkId()I

    move-result v0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {p0, v0, v3, p2, v4}, Lcom/android/server/wifi/WifiConfigManager;->enableNetwork(IZILjava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_48

    .line 4427
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "saveNetwork enabling config="

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4428
    invoke-static {}, Lcom/android/server/wifi/NetworkUpdateResult;->makeFailed()Lcom/android/server/wifi/NetworkUpdateResult;

    move-result-object p0

    return-object p0

    :cond_48
    return-object p3
.end method

.method public updateCaCertificate(ILjava/security/cert/X509Certificate;Ljava/security/cert/X509Certificate;Ljava/lang/String;Z)Z
    .registers 11

    .line 4679
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    const/4 v1, 0x0

    .line 4680
    const-string v2, "WifiConfigManager"

    if-nez v0, :cond_1b

    .line 4681
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "No network for network ID "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 4684
    :cond_1b
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->isEnterprise()Z

    move-result v3

    const-string v4, "Network "

    if-nez v3, :cond_38

    .line 4685
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " is not an Enterprise network"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 4688
    :cond_38
    iget-object v3, v0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {v3}, Landroid/net/wifi/WifiEnterpriseConfig;->isEapMethodServerCertUsed()Z

    move-result v3

    if-nez v3, :cond_55

    .line 4689
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " does not need verifying server cert"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_55
    if-nez p2, :cond_5d

    .line 4693
    const-string p0, "Root CA cert is null"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_5d
    if-nez p3, :cond_65

    .line 4697
    const-string p0, "Server cert is null"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 4701
    :cond_65
    invoke-virtual {p3}, Ljava/security/cert/X509Certificate;->getSubjectX500Principal()Ljavax/security/auth/x500/X500Principal;

    move-result-object p1

    invoke-virtual {p1}, Ljavax/security/auth/x500/X500Principal;->getName()Ljava/lang/String;

    move-result-object p1

    .line 4700
    invoke-static {p1}, Lcom/android/server/wifi/util/CertificateSubjectInfo;->parse(Ljava/lang/String;)Lcom/android/server/wifi/util/CertificateSubjectInfo;

    move-result-object p1

    if-nez p1, :cond_79

    .line 4703
    const-string p0, "Invalid Server CA cert subject"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 4707
    :cond_79
    new-instance v3, Landroid/net/wifi/WifiConfiguration;

    invoke-direct {v3, v0}, Landroid/net/wifi/WifiConfiguration;-><init>(Landroid/net/wifi/WifiConfiguration;)V

    .line 4709
    :try_start_7e
    iget-object v4, v3, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {v4}, Landroid/net/wifi/WifiEnterpriseConfig;->isTrustOnFirstUseEnabled()Z

    move-result v4

    if-eqz v4, :cond_a7

    if-eqz p5, :cond_92

    .line 4711
    iget-object p4, v3, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    .line 4712
    invoke-static {}, Lcom/android/server/wifi/WifiConfigurationUtil;->getSystemTrustStorePath()Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p4, p5}, Landroid/net/wifi/WifiEnterpriseConfig;->setCaPath(Ljava/lang/String;)V

    goto :goto_a1

    .line 4713
    :cond_92
    invoke-static {p4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p5
    :try_end_96
    .catch Ljava/lang/IllegalArgumentException; {:try_start_7e .. :try_end_96} :catch_126

    .line 4716
    iget-object v4, v3, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    if-eqz p5, :cond_9e

    .line 4714
    :try_start_9a
    invoke-virtual {v4, p2}, Landroid/net/wifi/WifiEnterpriseConfig;->setCaCertificateForTrustOnFirstUse(Ljava/security/cert/X509Certificate;)V

    goto :goto_a1

    .line 4716
    :cond_9e
    invoke-virtual {v4, p4}, Landroid/net/wifi/WifiEnterpriseConfig;->setServerCertificateHash(Ljava/lang/String;)V

    .line 4718
    :goto_a1
    iget-object p4, v3, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {p4, v1}, Landroid/net/wifi/WifiEnterpriseConfig;->enableTrustOnFirstUse(Z)V

    goto :goto_ac

    .line 4722
    :cond_a7
    iget-object p4, v3, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {p4, p2}, Landroid/net/wifi/WifiEnterpriseConfig;->setCaCertificate(Ljava/security/cert/X509Certificate;)V
    :try_end_ac
    .catch Ljava/lang/IllegalArgumentException; {:try_start_9a .. :try_end_ac} :catch_126

    .line 4730
    :goto_ac
    invoke-static {p3}, Lcom/android/server/wifi/WifiConfigManager;->getAltSubjectMatchFromAltSubjectName(Ljava/security/cert/X509Certificate;)Ljava/lang/String;

    move-result-object p2

    .line 4731
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p3

    .line 4737
    iget-boolean p4, p0, Lcom/android/server/wifi/WifiConfigManager;->mVerboseLoggingEnabled:Z

    if-nez p3, :cond_d1

    if-eqz p4, :cond_cb

    .line 4733
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "Set altSubjectMatch to "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4735
    :cond_cb
    iget-object p1, v3, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {p1, p2}, Landroid/net/wifi/WifiEnterpriseConfig;->setAltSubjectMatch(Ljava/lang/String;)V

    goto :goto_ed

    :cond_d1
    if-eqz p4, :cond_e6

    .line 4738
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Set domainSuffixMatch to "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p1, Lcom/android/server/wifi/util/CertificateSubjectInfo;->commonName:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v2, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4740
    :cond_e6
    iget-object p2, v3, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    iget-object p1, p1, Lcom/android/server/wifi/util/CertificateSubjectInfo;->commonName:Ljava/lang/String;

    invoke-virtual {p2, p1}, Landroid/net/wifi/WifiEnterpriseConfig;->setDomainSuffixMatch(Ljava/lang/String;)V

    .line 4742
    :goto_ed
    iget-object p1, v3, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {p1, v1}, Landroid/net/wifi/WifiEnterpriseConfig;->setUserApproveNoCaCert(Z)V

    .line 4744
    iget p1, v0, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    invoke-virtual {p0, v3, p1}, Lcom/android/server/wifi/WifiConfigManager;->addOrUpdateNetwork(Landroid/net/wifi/WifiConfiguration;I)Lcom/android/server/wifi/NetworkUpdateResult;

    move-result-object p1

    .line 4745
    invoke-virtual {p1}, Lcom/android/server/wifi/NetworkUpdateResult;->isSuccess()Z

    move-result p1

    if-nez p1, :cond_124

    .line 4746
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Failed to install CA cert for network "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, v0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4747
    iget-object p1, p0, Lcom/android/server/wifi/WifiConfigManager;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigManager;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const p3, 0x7f080031

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Lcom/android/server/wifi/FrameworkFacade;->showToast(Landroid/content/Context;Ljava/lang/String;)V

    return v1

    :cond_124
    const/4 p0, 0x1

    return p0

    .line 4725
    :catch_126
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Failed to set CA cert: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method

.method public updateFilsAkms(IZZ)V
    .registers 4

    .line 4595
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    if-nez p0, :cond_7

    return-void

    .line 4599
    :cond_7
    invoke-virtual {p0, p2, p3}, Landroid/net/wifi/WifiConfiguration;->enableFils(ZZ)V

    return-void
.end method

.method public updateIsAddedByAutoUpgradeFlag(IIZ)V
    .registers 4

    .line 4612
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p1

    if-nez p1, :cond_7

    return-void

    .line 4616
    :cond_7
    invoke-virtual {p1, p2, p3}, Landroid/net/wifi/WifiConfiguration;->setSecurityParamsIsAddedByAutoUpgrade(IZ)V

    .line 4617
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConfigManager;->saveToStore()Z

    return-void
.end method

.method public updateLinkedNetworks(I)V
    .registers 3

    .line 4540
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p1

    if-nez p1, :cond_7

    return-void

    .line 4544
    :cond_7
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p1, Landroid/net/wifi/WifiConfiguration;->linkedConfigurations:Ljava/util/HashMap;

    .line 4545
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->attemptNetworkLinking(Landroid/net/wifi/WifiConfiguration;)V

    return-void
.end method

.method public updateNetworkAfterConnect(IZZI)Z
    .registers 7

    .line 2632
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_17

    .line 2633
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Update network after connect for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiConfigManager"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 2635
    :cond_17
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_1f

    return v0

    .line 2641
    :cond_1f
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result v1

    if-nez v1, :cond_32

    iget-boolean v1, p1, Landroid/net/wifi/WifiConfiguration;->fromWifiNetworkSuggestion:Z

    if-nez v1, :cond_2d

    iget-boolean v1, p1, Landroid/net/wifi/WifiConfiguration;->ephemeral:Z

    if-nez v1, :cond_32

    .line 2642
    :cond_2d
    iget-object v1, p0, Lcom/android/server/wifi/WifiConfigManager;->mLruConnectionTracker:Lcom/android/server/wifi/util/LruConnectionTracker;

    invoke-virtual {v1, p1}, Lcom/android/server/wifi/util/LruConnectionTracker;->addNetwork(Landroid/net/wifi/WifiConfiguration;)V

    :cond_32
    if-eqz p3, :cond_39

    .line 2645
    iget p3, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-direct {p0, p3, p4}, Lcom/android/server/wifi/WifiConfigManager;->setUserConnectChoice(II)Z

    .line 2647
    :cond_39
    iget-object p3, p0, Lcom/android/server/wifi/WifiConfigManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {p3}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide p3

    iput-wide p3, p1, Landroid/net/wifi/WifiConfiguration;->lastConnected:J

    .line 2648
    iput v0, p1, Landroid/net/wifi/WifiConfiguration;->numRebootsSinceLastUse:I

    .line 2649
    iget p3, p1, Landroid/net/wifi/WifiConfiguration;->numAssociation:I

    const/4 p4, 0x1

    add-int/2addr p3, p4

    iput p3, p1, Landroid/net/wifi/WifiConfiguration;->numAssociation:I

    .line 2650
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object p3

    invoke-virtual {p3}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->clearDisableReasonCounter()V

    .line 2651
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object p3

    invoke-virtual {p3, p4}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setHasEverConnected(Z)V

    .line 2652
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/WifiConfigManager;->setNetworkStatus(Landroid/net/wifi/WifiConfiguration;I)V

    .line 2653
    iput-boolean p4, p1, Landroid/net/wifi/WifiConfiguration;->isCurrentlyConnected:Z

    .line 2654
    invoke-virtual {p1, p2}, Landroid/net/wifi/WifiConfiguration;->setIsUserSelected(Z)Z

    .line 2655
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConfigManager;->saveToStore()Z

    return p4
.end method

.method public updateNetworkAfterDisconnect(I)Z
    .registers 9

    .line 2682
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_17

    .line 2683
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Update network after disconnect for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiConfigManager"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 2685
    :cond_17
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_1f

    return v0

    .line 2689
    :cond_1f
    iget-object v1, p0, Lcom/android/server/wifi/WifiConfigManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v1}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide v1

    iput-wide v1, p1, Landroid/net/wifi/WifiConfiguration;->lastDisconnected:J

    .line 2690
    iget-wide v1, p1, Landroid/net/wifi/WifiConfiguration;->randomizedMacExpirationTimeMs:J

    iget-wide v3, p1, Landroid/net/wifi/WifiConfiguration;->lastDisconnected:J

    const-wide/32 v5, 0xdbba00

    add-long/2addr v3, v5

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    iput-wide v1, p1, Landroid/net/wifi/WifiConfiguration;->randomizedMacExpirationTimeMs:J

    .line 2694
    iget v1, p1, Landroid/net/wifi/WifiConfiguration;->status:I

    if-nez v1, :cond_3d

    const/4 v1, 0x2

    .line 2695
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/WifiConfigManager;->setNetworkStatus(Landroid/net/wifi/WifiConfiguration;I)V

    .line 2697
    :cond_3d
    iput-boolean v0, p1, Landroid/net/wifi/WifiConfiguration;->isCurrentlyConnected:Z

    .line 2698
    invoke-virtual {p1, v0}, Landroid/net/wifi/WifiConfiguration;->setIsUserSelected(Z)Z

    .line 2699
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConfigManager;->saveToStore()Z

    const/4 p0, 0x1

    return p0
.end method

.method public updateNetworkSelectionStatus(II)Z
    .registers 3

    .line 2380
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p1

    if-nez p1, :cond_8

    const/4 p0, 0x0

    return p0

    .line 2384
    :cond_8
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiConfigManager;->updateNetworkSelectionStatus(Landroid/net/wifi/WifiConfiguration;I)Z

    move-result p0

    return p0
.end method

.method public updateNetworkTransitionDisable(II)Z
    .registers 10

    .line 4466
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "updateNetworkTransitionDisable: network ID="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " indication: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConfigManager;->localLog(Ljava/lang/String;)V

    .line 4468
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    .line 4469
    const-string v1, "WifiConfigManager"

    const/4 v2, 0x0

    if-nez v0, :cond_34

    .line 4470
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Cannot find network for "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 4473
    :cond_34
    iget-object v3, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v3}, Lcom/android/server/wifi/WifiInjector;->getActiveModeWarden()Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object v3

    .line 4474
    invoke-virtual {v3}, Lcom/android/server/wifi/ActiveModeWarden;->getPrimaryClientModeManager()Lcom/android/server/wifi/ClientModeManager;

    move-result-object v3

    invoke-interface {v3}, Lcom/android/server/wifi/ClientMode;->getSupportedFeaturesBitSet()Ljava/util/BitSet;

    move-result-object v3

    const/16 v4, 0x1b

    .line 4475
    invoke-virtual {v3, v4}, Ljava/util/BitSet;->get(I)Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_59

    iget-object v3, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 4476
    invoke-virtual {v3}, Lcom/android/server/wifi/WifiInjector;->getWifiGlobals()Lcom/android/server/wifi/WifiGlobals;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/server/wifi/WifiGlobals;->isWpa3SaeUpgradeEnabled()Z

    move-result v3

    if-eqz v3, :cond_59

    move v3, v4

    goto :goto_5a

    :cond_59
    move v3, v2

    .line 4478
    :goto_5a
    new-instance v5, Landroid/net/wifi/WifiConfiguration;

    invoke-direct {v5, v0}, Landroid/net/wifi/WifiConfiguration;-><init>(Landroid/net/wifi/WifiConfiguration;)V

    and-int/lit8 v6, p2, 0x1

    if-eqz v6, :cond_72

    if-eqz v3, :cond_72

    const/4 v3, 0x4

    .line 4482
    invoke-virtual {v0, v3}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result v3

    if-eqz v3, :cond_72

    const/4 v3, 0x2

    .line 4483
    invoke-virtual {v0, v3, v2}, Landroid/net/wifi/WifiConfiguration;->setSecurityParamsEnabled(IZ)V

    move v3, v4

    goto :goto_73

    :cond_72
    move v3, v2

    :goto_73
    and-int/lit8 v6, p2, 0x2

    if-eqz v6, :cond_7b

    .line 4487
    invoke-virtual {v0, v4}, Landroid/net/wifi/WifiConfiguration;->enableSaePkOnlyMode(Z)V

    move v3, v4

    .line 4490
    :cond_7b
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v6

    .line 4491
    invoke-virtual {v6}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getLastUsedSecurityParams()Landroid/net/wifi/SecurityParams;

    move-result-object v6

    if-nez v6, :cond_97

    .line 4493
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Cannot find network connection security parameters for "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_97
    and-int/lit8 p1, p2, 0x4

    if-eqz p1, :cond_a8

    .line 4497
    invoke-virtual {v6}, Landroid/net/wifi/SecurityParams;->getSecurityType()I

    move-result p1

    const/16 v1, 0x9

    if-ne p1, v1, :cond_a8

    const/4 p1, 0x3

    .line 4499
    invoke-virtual {v0, p1, v2}, Landroid/net/wifi/WifiConfiguration;->setSecurityParamsEnabled(IZ)V

    move v3, v4

    :cond_a8
    and-int/lit8 p1, p2, 0x8

    if-eqz p1, :cond_b7

    .line 4503
    invoke-virtual {v6}, Landroid/net/wifi/SecurityParams;->getSecurityType()I

    move-result p1

    const/4 p2, 0x6

    if-ne p1, p2, :cond_b7

    .line 4504
    invoke-virtual {v0, v2, v2}, Landroid/net/wifi/WifiConfiguration;->setSecurityParamsEnabled(IZ)V

    move v3, v4

    :cond_b7
    if-eqz v3, :cond_d3

    .line 4508
    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigManager;->mListeners:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_bf
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_d3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/WifiConfigManager$OnNetworkUpdateListener;

    .line 4509
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getSecurityParamsList()Ljava/util/List;

    move-result-object p2

    invoke-interface {p1, v5, p2}, Lcom/android/server/wifi/WifiConfigManager$OnNetworkUpdateListener;->onSecurityParamsUpdate(Landroid/net/wifi/WifiConfiguration;Ljava/util/List;)V

    goto :goto_bf

    :cond_d3
    return v4
.end method

.method public updateRandomizedMacExpireTime(Landroid/net/wifi/WifiConfiguration;J)V
    .registers 6

    .line 670
    iget p1, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p1

    if-nez p1, :cond_9

    return-void

    :cond_9
    const-wide v0, 0xffffffffL

    and-long/2addr p2, v0

    const-wide/16 v0, 0x3e8

    mul-long/2addr p2, v0

    const-wide/32 v0, 0x1b7740

    .line 675
    invoke-static {v0, v1, p2, p3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p2

    const-wide/32 v0, 0x5265c00

    .line 676
    invoke-static {v0, v1, p2, p3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p2

    .line 677
    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {p0}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide v0

    add-long/2addr v0, p2

    iput-wide v0, p1, Landroid/net/wifi/WifiConfiguration;->randomizedMacExpirationTimeMs:J

    return-void
.end method

.method public updateScanDetailCacheFromScanDetailForSavedNetwork(Lcom/android/server/wifi/ScanDetail;)V
    .registers 3

    .line 3103
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getSavedNetworkForScanDetail(Lcom/android/server/wifi/ScanDetail;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-nez v0, :cond_7

    return-void

    .line 3107
    :cond_7
    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/WifiConfigManager;->saveToScanDetailCacheForNetwork(Landroid/net/wifi/WifiConfiguration;Lcom/android/server/wifi/ScanDetail;)V

    return-void
.end method

.method public updateScanDetailCacheFromWifiInfo(Landroid/net/wifi/WifiInfo;)V
    .registers 12

    .line 3144
    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getNetworkId()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    .line 3145
    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getNetworkId()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/android/server/wifi/WifiConfigManager;->getScanDetailCacheForNetwork(I)Lcom/android/server/wifi/ScanDetailCache;

    move-result-object v1

    if-eqz v0, :cond_92

    if-eqz v1, :cond_92

    .line 3147
    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/ScanDetailCache;->getScanDetail(Ljava/lang/String;)Lcom/android/server/wifi/ScanDetail;

    move-result-object v1

    if-eqz v1, :cond_92

    .line 3149
    invoke-virtual {v1}, Lcom/android/server/wifi/ScanDetail;->getScanResult()Landroid/net/wifi/ScanResult;

    move-result-object v2

    .line 3150
    iget-wide v3, v2, Landroid/net/wifi/ScanResult;->seen:J

    .line 3151
    iget v5, v2, Landroid/net/wifi/ScanResult;->level:I

    .line 3153
    invoke-virtual {v1}, Lcom/android/server/wifi/ScanDetail;->setSeen()J

    .line 3154
    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result p1

    iput p1, v2, Landroid/net/wifi/ScanResult;->level:I

    .line 3157
    iget-wide v6, v2, Landroid/net/wifi/ScanResult;->seen:J

    sub-long/2addr v6, v3

    const-wide/16 v8, 0x0

    cmp-long p1, v3, v8

    if-lez p1, :cond_59

    cmp-long p1, v6, v8

    if-lez p1, :cond_59

    const-wide/16 v3, 0x4e20

    cmp-long p1, v6, v3

    if-gez p1, :cond_59

    long-to-double v3, v6

    const-wide v6, 0x40e3880000000000L    # 40000.0

    div-double/2addr v3, v6

    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    sub-double/2addr v6, v3

    .line 3161
    iget p1, v2, Landroid/net/wifi/ScanResult;->level:I

    int-to-double v3, p1

    const-wide/high16 v8, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v8, v6

    mul-double/2addr v3, v8

    int-to-double v8, v5

    mul-double/2addr v8, v6

    add-double/2addr v3, v8

    double-to-int p1, v3

    iput p1, v2, Landroid/net/wifi/ScanResult;->level:I

    .line 3164
    :cond_59
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiConfigManager;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_92

    .line 3165
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Updating scan detail cache freq="

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, v2, Landroid/net/wifi/ScanResult;->frequency:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " BSSID="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, v2, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " RSSI="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, v2, Landroid/net/wifi/ScanResult;->level:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " for "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3168
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 3165
    const-string p1, "WifiConfigManager"

    invoke-static {p1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_92
    return-void
.end method

.method public updateScanDetailForNetwork(ILcom/android/server/wifi/ScanDetail;)V
    .registers 3

    .line 3183
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p1

    if-nez p1, :cond_7

    return-void

    .line 3187
    :cond_7
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiConfigManager;->saveToScanDetailCacheForNetwork(Landroid/net/wifi/WifiConfiguration;Lcom/android/server/wifi/ScanDetail;)V

    return-void
.end method

.method public updateTrustOnFirstUseFlag(Z)V
    .registers 3

    .line 4759
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetworks()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/wifi/WifiConfigManager$$ExternalSyntheticLambda8;

    invoke-direct {v0}, Lcom/android/server/wifi/WifiConfigManager$$ExternalSyntheticLambda8;-><init>()V

    .line 4760
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/wifi/WifiConfigManager$$ExternalSyntheticLambda9;

    invoke-direct {v0}, Lcom/android/server/wifi/WifiConfigManager$$ExternalSyntheticLambda9;-><init>()V

    .line 4761
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/wifi/WifiConfigManager$$ExternalSyntheticLambda10;

    invoke-direct {v0}, Lcom/android/server/wifi/WifiConfigManager$$ExternalSyntheticLambda10;-><init>()V

    .line 4762
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/wifi/WifiConfigManager$$ExternalSyntheticLambda11;

    invoke-direct {v0, p1}, Lcom/android/server/wifi/WifiConfigManager$$ExternalSyntheticLambda11;-><init>(Z)V

    .line 4763
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    return-void
.end method

.method public updateUserDisabledList(Ljava/util/List;)V
    .registers 4

    .line 3517
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mUserTemporarilyDisabledList:Lcom/android/server/wifi/util/MissingCounterTimerLockList;

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1, p1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/util/MissingCounterTimerLockList;->update(Ljava/util/Set;)V

    .line 3518
    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigManager;->mNonCarrierMergedNetworksStatusTracker:Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0, p1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/NonCarrierMergedNetworksStatusTracker;->update(Ljava/util/Set;)V

    return-void
.end method

.method public userEnabledNetwork(I)Z
    .registers 4

    .line 3540
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getInternalConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p1

    if-nez p1, :cond_8

    const/4 p0, 0x0

    return p0

    .line 3545
    :cond_8
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 3546
    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->FQDN:Ljava/lang/String;

    goto :goto_13

    .line 3548
    :cond_11
    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 3550
    :goto_13
    iget-object v1, p0, Lcom/android/server/wifi/WifiConfigManager;->mUserTemporarilyDisabledList:Lcom/android/server/wifi/util/MissingCounterTimerLockList;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/util/MissingCounterTimerLockList;->remove(Ljava/lang/Object;)Z

    .line 3551
    iget-object v1, p0, Lcom/android/server/wifi/WifiConfigManager;->mWifiBlocklistMonitor:Lcom/android/server/wifi/WifiBlocklistMonitor;

    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v1, p1}, Lcom/android/server/wifi/WifiBlocklistMonitor;->clearBssidBlocklistForSsid(Ljava/lang/String;)V

    .line 3552
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Enable disabled network: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " num="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigManager;->mUserTemporarilyDisabledList:Lcom/android/server/wifi/util/MissingCounterTimerLockList;

    .line 3553
    invoke-virtual {p0}, Lcom/android/server/wifi/util/MissingCounterTimerLockList;->size()I

    move-result p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 3552
    const-string p1, "WifiConfigManager"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x1

    return p0
.end method

.method public userTemporarilyDisabledNetwork(Ljava/lang/String;I)V
    .registers 10

    .line 3436
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f050005

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    .line 3438
    iget-object v1, p0, Lcom/android/server/wifi/WifiConfigManager;->mUserTemporarilyDisabledList:Lcom/android/server/wifi/util/MissingCounterTimerLockList;

    const v2, 0xea60

    mul-int/2addr v2, v0

    int-to-long v5, v2

    const-wide/32 v3, 0x36ee80

    move-object v2, p1

    invoke-virtual/range {v1 .. v6}, Lcom/android/server/wifi/util/MissingCounterTimerLockList;->add(Ljava/lang/Object;JJ)V

    .line 3440
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Temporarily disable network: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " uid="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " num="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/WifiConfigManager;->mUserTemporarilyDisabledList:Lcom/android/server/wifi/util/MissingCounterTimerLockList;

    .line 3441
    invoke-virtual {v1}, Lcom/android/server/wifi/util/MissingCounterTimerLockList;->size()I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", maxDisableDurationMinutes:"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 3440
    const-string v0, "WifiConfigManager"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3443
    invoke-direct {p0, v2, p2}, Lcom/android/server/wifi/WifiConfigManager;->removeUserChoiceFromDisabledNetwork(Ljava/lang/String;I)V

    .line 3444
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConfigManager;->saveToStore()Z

    return-void
.end method

.method public writeDataToStorage()V
    .registers 2

    .line 4877
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiConfigManager;->mPendingStoreRead:Z

    if-eqz v0, :cond_c

    .line 4878
    const-string p0, "WifiConfigManager"

    const-string v0, "Cannot save to store before store is read!"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 4881
    :cond_c
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConfigManager;->writeBufferedData()Z

    return-void
.end method
