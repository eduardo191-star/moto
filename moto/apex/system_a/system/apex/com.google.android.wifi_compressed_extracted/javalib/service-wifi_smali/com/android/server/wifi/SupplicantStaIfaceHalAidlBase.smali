.class public abstract Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;
.super Ljava/lang/Object;
.source "SupplicantStaIfaceHalAidlBase.java"

# interfaces
.implements Lcom/android/server/wifi/ISupplicantStaIfaceHal;


# static fields
.field public static final IGNORE_NETWORK_NOT_FOUND_DURATION_MS:J = 0x3e8L

.field private static final IS_LEGACY_KEYSTORE_MIGRATION_READ_ONLY:Z

.field private static final IS_PROXIMITY_RANGING_IMPL:Z

.field private static final WPS_DEVICE_TYPE_PATTERN:Ljava/util/regex/Pattern;


# instance fields
.field private final mClock:Lcom/android/server/wifi/Clock;

.field protected final mContext:Landroid/content/Context;

.field private mCurrentNetworkConnectTimestamp:Ljava/util/Map;

.field private mCurrentNetworkFallbackSsidIndex:Ljava/util/Map;

.field private mCurrentNetworkFallbackSsids:Ljava/util/Map;

.field private mCurrentNetworkLocalConfigs:Ljava/util/Map;

.field private mCurrentNetworkRemoteHandles:Ljava/util/Map;

.field protected mDeathEventHandler:Lcom/android/server/wifi/WifiNative$SupplicantDeathEventHandler;

.field private mDppCallback:Lcom/android/server/wifi/WifiNative$DppEventCallback;

.field private final mEventHandler:Landroid/os/Handler;

.field protected mHasMigratedLegacyKeystoreAliases:Z

.field protected mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;

.field private mISupplicantStaIfaceCallbacks:Ljava/util/Map;

.field protected mISupplicantStaIfaces:Ljava/util/Map;

.field private final mIsUsingMainlineSupplicant:Z

.field protected mKeystoreMigrationStatusConsumer:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase$KeystoreMigrationStatusConsumer;

.field private mLastMscsParams:Landroid/net/wifi/MscsParams;

.field private mLinkedNetworkLocalAndRemoteConfigs:Ljava/util/Map;

.field protected final mLock:Ljava/lang/Object;

.field private mNonStandardCertCallback:Lcom/android/wifi/x/android/hardware/wifi/supplicant/INonStandardCertCallback;

.field mPmkCacheManager:Lcom/android/server/wifi/PmkCacheManager;

.field private mQosScsResponseCallback:Lcom/android/server/wifi/SupplicantStaIfaceHal$QosScsResponseCallback;

.field protected mServiceVersion:I

.field private final mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

.field private mUsdEventsCallback:Lcom/android/server/wifi/usd/UsdNativeManager$UsdEventsCallback;

.field protected mVerboseHalLoggingEnabled:Z

.field protected mVerboseLoggingEnabled:Z

.field protected mWaitForDeathLatch:Ljava/util/concurrent/CountDownLatch;

.field private final mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

.field protected final mWifiInjector:Lcom/android/server/wifi/WifiInjector;

.field private final mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

.field private final mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;


# direct methods
.method public static synthetic $r8$lambda$W5y4_vz1IVVSCjtkbNPlizsEyMI(Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;Ljava/lang/String;Ljava/util/ArrayList;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->lambda$connectToNetwork$0(Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;Ljava/lang/String;Ljava/util/ArrayList;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 159
    const-string v0, "^(\\d{1,2})-([0-9a-fA-F]{8})-(\\d{1,2})$"

    .line 160
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->WPS_DEVICE_TYPE_PATTERN:Ljava/util/regex/Pattern;

    const/4 v0, 0x0

    .line 162
    sput-boolean v0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->IS_PROXIMITY_RANGING_IMPL:Z

    const/4 v0, 0x1

    .line 164
    sput-boolean v0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->IS_LEGACY_KEYSTORE_MIGRATION_READ_ONLY:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/server/wifi/WifiMonitor;Landroid/os/Handler;Lcom/android/server/wifi/Clock;Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/WifiGlobals;Lcom/android/server/wifi/SsidTranslator;Lcom/android/server/wifi/WifiInjector;Z)V
    .registers 13

    .line 237
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 166
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    const/4 v0, 0x0

    .line 167
    iput-boolean v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mVerboseLoggingEnabled:Z

    .line 168
    iput-boolean v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mVerboseHalLoggingEnabled:Z

    const/4 v1, -0x1

    .line 169
    iput v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mServiceVersion:I

    const/4 v1, 0x0

    .line 172
    iput-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;

    .line 173
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mISupplicantStaIfaces:Ljava/util/Map;

    .line 174
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mISupplicantStaIfaceCallbacks:Ljava/util/Map;

    .line 176
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mCurrentNetworkRemoteHandles:Ljava/util/Map;

    .line 178
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mCurrentNetworkLocalConfigs:Ljava/util/Map;

    .line 179
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mCurrentNetworkConnectTimestamp:Ljava/util/Map;

    .line 180
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mCurrentNetworkFallbackSsids:Ljava/util/Map;

    .line 181
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mCurrentNetworkFallbackSsidIndex:Ljava/util/Map;

    .line 182
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLinkedNetworkLocalAndRemoteConfigs:Ljava/util/Map;

    .line 190
    iput-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mDppCallback:Lcom/android/server/wifi/WifiNative$DppEventCallback;

    .line 201
    iput-boolean v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mHasMigratedLegacyKeystoreAliases:Z

    .line 211
    iput-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mUsdEventsCallback:Lcom/android/server/wifi/usd/UsdNativeManager$UsdEventsCallback;

    .line 238
    iput-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mContext:Landroid/content/Context;

    .line 239
    iput-object p2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    .line 240
    iput-object p3, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mEventHandler:Landroid/os/Handler;

    .line 241
    iput-object p4, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mClock:Lcom/android/server/wifi/Clock;

    .line 242
    iput-object p5, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    .line 243
    iput-object p6, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 244
    iput-object p7, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

    .line 245
    new-instance p1, Lcom/android/server/wifi/PmkCacheManager;

    invoke-direct {p1, p4, p3}, Lcom/android/server/wifi/PmkCacheManager;-><init>(Lcom/android/server/wifi/Clock;Landroid/os/Handler;)V

    iput-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mPmkCacheManager:Lcom/android/server/wifi/PmkCacheManager;

    .line 246
    iput-object p8, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 247
    iput-boolean p9, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mIsUsingMainlineSupplicant:Z

    return-void
.end method

.method private addIface(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;
    .registers 6

    .line 427
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 428
    :try_start_3
    const-string v1, "addIface"

    .line 429
    invoke-virtual {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkSupplicantAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_10

    .line 430
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return-object v3

    :catchall_e
    move-exception p0

    goto :goto_2f

    .line 433
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;

    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;->addStaInterface(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object p0
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_16} :catch_1c
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_16} :catch_1a
    .catch Ljava/util/NoSuchElementException; {:try_start_10 .. :try_end_16} :catch_18
    .catch Ljava/lang/IllegalArgumentException; {:try_start_10 .. :try_end_16} :catch_18
    .catchall {:try_start_10 .. :try_end_16} :catchall_e

    :try_start_16
    monitor-exit v0

    return-object p0

    :catch_18
    move-exception p0

    goto :goto_1e

    :catch_1a
    move-exception p1

    goto :goto_26

    :catch_1c
    move-exception p1

    goto :goto_2a

    .line 439
    :goto_1e
    const-string p1, "SupplicantStaIfaceHalAidlBase"

    const-string v1, "Encountered exception at addIface: "

    invoke-static {p1, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_2d

    .line 437
    :goto_26
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2d

    .line 435
    :goto_2a
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 441
    :goto_2d
    monitor-exit v0

    return-object v3

    .line 442
    :goto_2f
    monitor-exit v0
    :try_end_30
    .catchall {:try_start_16 .. :try_end_30} :catchall_e

    throw p0
.end method

.method private addNetwork(Ljava/lang/String;)Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;
    .registers 5

    .line 1050
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1052
    :try_start_3
    const-string v1, "addNetwork"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 1054
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return-object v2

    :catchall_e
    move-exception p0

    goto :goto_2b

    .line 1057
    :cond_10
    :try_start_10
    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;->addNetwork()Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;

    move-result-object v1

    .line 1059
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getStaNetworkHalMockable(Ljava/lang/String;Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;)Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;

    move-result-object p0
    :try_end_18
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_18} :catch_1c
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_18} :catch_1a
    .catchall {:try_start_10 .. :try_end_18} :catchall_e

    :try_start_18
    monitor-exit v0

    return-object p0

    :catch_1a
    move-exception p1

    goto :goto_1e

    :catch_1c
    move-exception p1

    goto :goto_24

    .line 1063
    :goto_1e
    const-string v1, "addNetwork"

    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_29

    .line 1061
    :goto_24
    const-string v1, "addNetwork"

    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1065
    :goto_29
    monitor-exit v0

    return-object v2

    .line 1066
    :goto_2b
    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_18 .. :try_end_2c} :catchall_e

    throw p0
.end method

.method private addNetworkAndSaveConfig(Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;)Landroid/util/Pair;
    .registers 11

    .line 547
    const-string v0, "Failed to save variables for: "

    const-string v1, "Exception while saving config params: "

    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v2

    const/4 v3, 0x0

    if-nez p2, :cond_15

    .line 549
    :try_start_a
    const-string p0, "SupplicantStaIfaceHalAidlBase"

    const-string p1, "Cannot add null network."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 550
    monitor-exit v2

    return-object v3

    :catchall_13
    move-exception p0

    goto :goto_6e

    .line 552
    :cond_15
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->addNetwork(Ljava/lang/String;)Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;

    move-result-object v4

    if-nez v4, :cond_24

    .line 554
    const-string p0, "SupplicantStaIfaceHalAidlBase"

    const-string p1, "Failed to add network."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 555
    monitor-exit v2
    :try_end_23
    .catchall {:try_start_a .. :try_end_23} :catchall_13

    return-object v3

    .line 559
    :cond_24
    :try_start_24
    invoke-virtual {v4, p2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->saveWifiConfiguration(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v1
    :try_end_28
    .catch Ljava/lang/IllegalArgumentException; {:try_start_24 .. :try_end_28} :catch_29
    .catchall {:try_start_24 .. :try_end_28} :catchall_13

    goto :goto_3c

    :catch_29
    move-exception v5

    .line 561
    :try_start_2a
    const-string v6, "SupplicantStaIfaceHalAidlBase"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v6, v1, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v1, 0x0

    :goto_3c
    if-nez v1, :cond_62

    .line 564
    const-string v1, "SupplicantStaIfaceHalAidlBase"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 565
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->removeAllNetworks(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_60

    .line 566
    const-string p0, "SupplicantStaIfaceHalAidlBase"

    const-string p1, "Failed to remove all networks on failure."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 568
    :cond_60
    monitor-exit v2

    return-object v3

    .line 570
    :cond_62
    new-instance p0, Landroid/util/Pair;

    new-instance p1, Landroid/net/wifi/WifiConfiguration;

    invoke-direct {p1, p2}, Landroid/net/wifi/WifiConfiguration;-><init>(Landroid/net/wifi/WifiConfiguration;)V

    invoke-direct {p0, v4, p1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    monitor-exit v2

    return-object p0

    .line 571
    :goto_6e
    monitor-exit v2
    :try_end_6f
    .catchall {:try_start_2a .. :try_end_6f} :catchall_13

    throw p0
.end method

.method private addRxFilter(Ljava/lang/String;B)Z
    .registers 5

    .line 1829
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1831
    :try_start_3
    const-string v1, "addRxFilter"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    .line 1833
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_25

    .line 1836
    :cond_10
    :try_start_10
    invoke-interface {p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;->addRxFilter(B)V
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_13} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_13} :catch_16
    .catchall {:try_start_10 .. :try_end_13} :catchall_e

    const/4 p0, 0x1

    .line 1837
    :try_start_14
    monitor-exit v0

    return p0

    :catch_16
    move-exception p1

    .line 1841
    const-string p2, "addRxFilter"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_23

    :catch_1d
    move-exception p1

    .line 1839
    const-string p2, "addRxFilter"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1843
    :goto_23
    monitor-exit v0

    return v1

    .line 1844
    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_14 .. :try_end_26} :catchall_e

    throw p0
.end method

.method private aidlWpaDrvFeatureSetToFrameworkV2(I)Ljava/util/BitSet;
    .registers 5

    .line 2623
    iget-boolean v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mIsUsingMainlineSupplicant:Z

    if-nez v0, :cond_11

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->isServiceVersionAtLeast(I)Z

    move-result v0

    if-nez v0, :cond_11

    new-instance p0, Ljava/util/BitSet;

    invoke-direct {p0}, Ljava/util/BitSet;-><init>()V

    return-object p0

    .line 2626
    :cond_11
    new-instance v0, Ljava/util/BitSet;

    invoke-direct {v0}, Ljava/util/BitSet;-><init>()V

    and-int/lit8 v1, p1, 0x20

    .line 2628
    const-string v2, "SupplicantStaIfaceHalAidlBase"

    if-eqz v1, :cond_2a

    const/16 v1, 0x37

    .line 2629
    invoke-virtual {v0, v1}, Ljava/util/BitSet;->set(I)V

    .line 2630
    iget-boolean v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mVerboseLoggingEnabled:Z

    if-eqz v1, :cond_2a

    .line 2631
    const-string v1, "getWpaDriverFeatureSetV2: EAP-TLS minimum version supported"

    invoke-static {v2, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2a
    and-int/lit8 p1, p1, 0x40

    if-eqz p1, :cond_3c

    const/16 p1, 0x38

    .line 2636
    invoke-virtual {v0, p1}, Ljava/util/BitSet;->set(I)V

    .line 2637
    iget-boolean p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_3c

    .line 2638
    const-string p0, "getWpaDriverFeatureSetV2: EAP-TLS v1.3 supported"

    invoke-static {v2, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3c
    return-object v0
.end method

.method private checkStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;
    .registers 6

    .line 2402
    const-string v0, "Can\'t call "

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 2403
    :try_start_5
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getStaIface(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object p0

    if-nez p0, :cond_29

    .line 2405
    const-string p0, "SupplicantStaIfaceHalAidlBase"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ", ISupplicantStaIface is null for iface="

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    .line 2407
    monitor-exit v1

    return-object p0

    :catchall_27
    move-exception p0

    goto :goto_2b

    .line 2409
    :cond_29
    monitor-exit v1

    return-object p0

    .line 2410
    :goto_2b
    monitor-exit v1
    :try_end_2c
    .catchall {:try_start_5 .. :try_end_2c} :catchall_27

    throw p0
.end method

.method private checkStaNetworkAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;
    .registers 6

    .line 2419
    const-string v0, "Can\'t call "

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 2421
    :try_start_5
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getCurrentNetworkRemoteHandle(Ljava/lang/String;)Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;

    move-result-object p0

    if-nez p0, :cond_2e

    .line 2423
    const-string p0, "SupplicantStaIfaceHalAidlBase"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ", SupplicantStaNetwork for iface="

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " is null."

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    .line 2425
    monitor-exit v1

    return-object p0

    :catchall_2c
    move-exception p0

    goto :goto_30

    .line 2427
    :cond_2e
    monitor-exit v1

    return-object p0

    .line 2428
    :goto_30
    monitor-exit v1
    :try_end_31
    .catchall {:try_start_5 .. :try_end_31} :catchall_2c

    throw p0
.end method

.method private configureMscsInternal(Landroid/net/wifi/MscsParams;Ljava/lang/String;)V
    .registers 5

    .line 3947
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3948
    :try_start_3
    iget-boolean v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mIsUsingMainlineSupplicant:Z

    if-nez v1, :cond_12

    const/4 v1, 0x3

    invoke-virtual {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->isServiceVersionAtLeast(I)Z

    move-result v1

    if-nez v1, :cond_12

    .line 3949
    monitor-exit v0

    return-void

    :catchall_10
    move-exception p0

    goto :goto_31

    .line 3951
    :cond_12
    const-string v1, "configureMscsInternal"

    .line 3952
    invoke-direct {p0, p2, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object p2

    if-nez p2, :cond_1c

    .line 3954
    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_3 .. :try_end_1b} :catchall_10

    return-void

    .line 3958
    :cond_1c
    :try_start_1c
    invoke-static {p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->frameworkToHalMscsParams(Landroid/net/wifi/MscsParams;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/MscsParams;

    move-result-object p1

    .line 3959
    invoke-interface {p2, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;->configureMscs(Lcom/android/wifi/x/android/hardware/wifi/supplicant/MscsParams;)V
    :try_end_23
    .catch Landroid/os/RemoteException; {:try_start_1c .. :try_end_23} :catch_26
    .catch Landroid/os/ServiceSpecificException; {:try_start_1c .. :try_end_23} :catch_24
    .catchall {:try_start_1c .. :try_end_23} :catchall_10

    goto :goto_2f

    :catch_24
    move-exception p1

    goto :goto_28

    :catch_26
    move-exception p1

    goto :goto_2c

    .line 3963
    :goto_28
    :try_start_28
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2f

    .line 3961
    :goto_2c
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3965
    :goto_2f
    monitor-exit v0

    return-void

    :goto_31
    monitor-exit v0
    :try_end_32
    .catchall {:try_start_28 .. :try_end_32} :catchall_10

    throw p0
.end method

.method private connectToNetwork(Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiSsid;)Z
    .registers 15

    .line 654
    const-string v0, "Failed to select network configuration: "

    const-string v1, "Set PMK cache for config id "

    const-string v2, "No valid remote network handle for network configuration: "

    const-string v3, "Failed to add/save network configuration: "

    const-string v4, "Selecting supplicant SSID "

    const-string v5, "connectToNetwork "

    iget-object v6, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v6

    .line 655
    :try_start_f
    const-string v7, "SupplicantStaIfaceHalAidlBase"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ", actualSsid="

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v7, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 656
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getCurrentNetworkLocalConfig(Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v5

    const/4 v7, 0x0

    if-nez p3, :cond_85

    .line 657
    invoke-static {p2, v5}, Lcom/android/server/wifi/WifiConfigurationUtil;->isSameNetwork(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;)Z

    move-result v8

    if-eqz v8, :cond_85

    .line 658
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object p3

    .line 659
    invoke-virtual {p3}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getNetworkSelectionBSSID()Ljava/lang/String;

    move-result-object p3

    .line 660
    invoke-virtual {v5}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v3

    .line 661
    invoke-virtual {v3}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getNetworkSelectionBSSID()Ljava/lang/String;

    move-result-object v3

    .line 662
    invoke-static {p3, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_5b

    .line 663
    const-string p3, "SupplicantStaIfaceHalAidlBase"

    const-string v3, "Network is already saved, will not trigger remove and add."

    invoke-static {p3, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_136

    :catchall_58
    move-exception p0

    goto/16 :goto_1c2

    .line 665
    :cond_5b
    const-string p3, "SupplicantStaIfaceHalAidlBase"

    const-string v3, "Network is already saved, but need to update BSSID."

    invoke-static {p3, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 668
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object p3

    invoke-virtual {p3}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getNetworkSelectionBSSID()Ljava/lang/String;

    move-result-object p3

    .line 666
    invoke-virtual {p0, p1, p3}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->setCurrentNetworkBssid(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p3

    if-nez p3, :cond_79

    .line 669
    const-string p0, "SupplicantStaIfaceHalAidlBase"

    const-string p1, "Failed to set current network BSSID."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 670
    monitor-exit v6

    return v7

    .line 672
    :cond_79
    iget-object p3, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mCurrentNetworkLocalConfigs:Ljava/util/Map;

    new-instance v3, Landroid/net/wifi/WifiConfiguration;

    invoke-direct {v3, p2}, Landroid/net/wifi/WifiConfiguration;-><init>(Landroid/net/wifi/WifiConfiguration;)V

    invoke-interface {p3, p1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_136

    .line 675
    :cond_85
    iget-object v5, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mCurrentNetworkRemoteHandles:Ljava/util/Map;

    invoke-interface {v5, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 676
    iget-object v5, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mCurrentNetworkLocalConfigs:Ljava/util/Map;

    invoke-interface {v5, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 677
    iget-object v5, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLinkedNetworkLocalAndRemoteConfigs:Ljava/util/Map;

    invoke-interface {v5, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 678
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->removeAllNetworks(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_a3

    .line 679
    const-string p0, "SupplicantStaIfaceHalAidlBase"

    const-string p1, "Failed to remove existing networks"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 680
    monitor-exit v6

    return v7

    .line 682
    :cond_a3
    new-instance v5, Landroid/net/wifi/WifiConfiguration;

    invoke-direct {v5, p2}, Landroid/net/wifi/WifiConfiguration;-><init>(Landroid/net/wifi/WifiConfiguration;)V

    if-eqz p3, :cond_b1

    .line 684
    invoke-virtual {p3}, Landroid/net/wifi/WifiSsid;->toString()Ljava/lang/String;

    move-result-object p3

    iput-object p3, v5, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    goto :goto_107

    .line 686
    :cond_b1
    iget-object p3, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mCurrentNetworkFallbackSsids:Ljava/util/Map;

    invoke-interface {p3, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 687
    iget-object p3, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mCurrentNetworkFallbackSsidIndex:Ljava/util/Map;

    invoke-interface {p3, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 688
    iget-object p3, p2, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    if-eqz p3, :cond_107

    .line 691
    invoke-static {p3}, Landroid/net/wifi/WifiSsid;->fromString(Ljava/lang/String;)Landroid/net/wifi/WifiSsid;

    move-result-object p3

    .line 692
    iget-object v8, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

    invoke-virtual {v8, p2}, Lcom/android/server/wifi/SsidTranslator;->getOriginalSsid(Landroid/net/wifi/WifiConfiguration;)Landroid/net/wifi/WifiSsid;

    move-result-object v8

    if-eqz v8, :cond_102

    .line 694
    const-string v9, "SupplicantStaIfaceHalAidlBase"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v9, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 695
    invoke-virtual {v8}, Landroid/net/wifi/WifiSsid;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v5, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 697
    iget-object v4, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

    .line 698
    invoke-virtual {v4, p3}, Lcom/android/server/wifi/SsidTranslator;->getAllPossibleOriginalSsids(Landroid/net/wifi/WifiSsid;)Ljava/util/List;

    move-result-object v4

    .line 699
    invoke-interface {v4, v8}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 700
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_102

    .line 703
    invoke-interface {v4, v7, v8}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 704
    iget-object v8, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mCurrentNetworkFallbackSsids:Ljava/util/Map;

    invoke-interface {v8, p1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 705
    iget-object v4, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mCurrentNetworkFallbackSsidIndex:Ljava/util/Map;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v4, p1, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 710
    :cond_102
    iget-object v4, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

    invoke-virtual {v4, p3, p1}, Lcom/android/server/wifi/SsidTranslator;->setTranslatedSsidForStaIface(Landroid/net/wifi/WifiSsid;Ljava/lang/String;)V

    .line 714
    :cond_107
    :goto_107
    invoke-direct {p0, p1, v5}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->addNetworkAndSaveConfig(Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;)Landroid/util/Pair;

    move-result-object p3

    if-nez p3, :cond_124

    .line 716
    const-string p0, "SupplicantStaIfaceHalAidlBase"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 717
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 716
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 718
    monitor-exit v6

    return v7

    .line 720
    :cond_124
    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mCurrentNetworkRemoteHandles:Ljava/util/Map;

    iget-object v4, p3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v4, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;

    invoke-interface {v3, p1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 721
    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mCurrentNetworkLocalConfigs:Ljava/util/Map;

    iget-object p3, p3, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p3, Landroid/net/wifi/WifiConfiguration;

    invoke-interface {v3, p1, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 724
    :goto_136
    const-string p3, "connectToNetwork"

    .line 725
    invoke-direct {p0, p1, p3}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaNetworkAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;

    move-result-object p3

    if-nez p3, :cond_155

    .line 727
    const-string p0, "SupplicantStaIfaceHalAidlBase"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 728
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 727
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 729
    monitor-exit v6

    return v7

    .line 732
    :cond_155
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v2

    .line 733
    invoke-virtual {v2}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getCandidateSecurityParams()Landroid/net/wifi/SecurityParams;

    move-result-object v2

    if-eqz v2, :cond_193

    const/4 v3, 0x2

    .line 734
    invoke-virtual {v2, v3}, Landroid/net/wifi/SecurityParams;->isSecurityType(I)Z

    move-result v3

    if-nez v3, :cond_193

    const/16 v3, 0xd

    .line 735
    invoke-virtual {v2, v3}, Landroid/net/wifi/SecurityParams;->isSecurityType(I)Z

    move-result v2

    if-nez v2, :cond_193

    .line 736
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mPmkCacheManager:Lcom/android/server/wifi/PmkCacheManager;

    iget v3, p2, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v2, v3}, Lcom/android/server/wifi/PmkCacheManager;->get(I)Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_193

    .line 738
    const-string v3, "SupplicantStaIfaceHalAidlBase"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p2, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 739
    new-instance v1, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p3, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;Ljava/lang/String;)V

    invoke-interface {v2, v1}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 747
    :cond_193
    invoke-virtual {p3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->select()Z

    move-result p3

    if-nez p3, :cond_1b0

    .line 748
    const-string p0, "SupplicantStaIfaceHalAidlBase"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 749
    monitor-exit v6

    return v7

    .line 751
    :cond_1b0
    iget-object p2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mCurrentNetworkConnectTimestamp:Ljava/util/Map;

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {p0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-interface {p2, p1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p0, 0x1

    .line 752
    monitor-exit v6

    return p0

    .line 753
    :goto_1c2
    monitor-exit v6
    :try_end_1c3
    .catchall {:try_start_f .. :try_end_1c3} :catchall_58

    throw p0
.end method

.method private frameworkToAidlDppAkm(I)I
    .registers 2

    if-eqz p1, :cond_14

    const/4 p0, 0x1

    if-eq p1, p0, :cond_13

    const/4 p0, 0x2

    if-eq p1, p0, :cond_13

    const/4 p0, 0x3

    if-eq p1, p0, :cond_13

    .line 2784
    const-string p0, "SupplicantStaIfaceHalAidlBase"

    const-string p1, "Invalid DppAkm received"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    :cond_13
    return p0

    :cond_14
    const/4 p0, 0x0

    return p0
.end method

.method private frameworkToAidlDppCurve(I)I
    .registers 2

    if-eqz p1, :cond_1a

    const/4 p0, 0x1

    if-eq p1, p0, :cond_19

    const/4 p0, 0x2

    if-eq p1, p0, :cond_19

    const/4 p0, 0x3

    if-eq p1, p0, :cond_19

    const/4 p0, 0x4

    if-eq p1, p0, :cond_19

    const/4 p0, 0x5

    if-eq p1, p0, :cond_19

    .line 2804
    const-string p0, "SupplicantStaIfaceHalAidlBase"

    const-string p1, "Invalid DppCurve received"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    :cond_19
    return p0

    :cond_1a
    const/4 p0, 0x0

    return p0
.end method

.method private frameworkToAidlDppNetRole(I)I
    .registers 2

    if-eqz p1, :cond_e

    const/4 p0, 0x1

    if-eq p1, p0, :cond_d

    .line 2816
    const-string p0, "SupplicantStaIfaceHalAidlBase"

    const-string p1, "Invalid DppNetRole received"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    :cond_d
    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method protected static frameworkToHalDeliveryRatio(I)B
    .registers 4

    const/4 v0, 0x1

    packed-switch p0, :pswitch_data_2c

    .line 2922
    :pswitch_4
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid delivery ratio received: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "SupplicantStaIfaceHalAidlBase"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    :pswitch_18
    const/16 p0, 0x9

    return p0

    :pswitch_1b
    const/16 p0, 0x8

    return p0

    :pswitch_1e
    const/4 p0, 0x7

    return p0

    :pswitch_20
    const/4 p0, 0x6

    return p0

    :pswitch_22
    const/4 p0, 0x5

    return p0

    :pswitch_24
    const/4 p0, 0x4

    return p0

    :pswitch_26
    const/4 p0, 0x3

    return p0

    :pswitch_28
    const/4 p0, 0x2

    return p0

    :pswitch_2a
    return v0

    nop

    :pswitch_data_2c
    .packed-switch 0x0
        :pswitch_2a
        :pswitch_28
        :pswitch_26
        :pswitch_24
        :pswitch_4
        :pswitch_22
        :pswitch_20
        :pswitch_1e
        :pswitch_1b
        :pswitch_18
    .end packed-switch
.end method

.method private static frameworkToHalDeviceIdentityKeyArray(Ljava/util/List;)[Lcom/android/wifi/x/android/hardware/wifi/supplicant/DeviceIdentityKey;
    .registers 5

    const/4 v0, 0x0

    if-eqz p0, :cond_29

    .line 4189
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_29

    .line 4192
    :cond_a
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [Lcom/android/wifi/x/android/hardware/wifi/supplicant/DeviceIdentityKey;

    .line 4193
    :goto_10
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_28

    .line 4194
    new-instance v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/DeviceIdentityKey;

    invoke-direct {v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/DeviceIdentityKey;-><init>()V

    .line 4195
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    iput-object v3, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/DeviceIdentityKey;->data:[B

    .line 4196
    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_10

    :cond_28
    return-object v1

    .line 4190
    :cond_29
    :goto_29
    new-array p0, v0, [Lcom/android/wifi/x/android/hardware/wifi/supplicant/DeviceIdentityKey;

    return-object p0
.end method

.method private static frameworkToHalFrameClassifierMask(I)B
    .registers 3

    .line 0
    and-int/lit8 v0, p0, 0x1

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    and-int/lit8 v1, p0, 0x2

    if-eqz v1, :cond_e

    or-int/lit8 v0, v0, 0x2

    int-to-byte v0, v0

    :cond_e
    and-int/lit8 v1, p0, 0x4

    if-eqz v1, :cond_15

    or-int/lit8 v0, v0, 0x4

    int-to-byte v0, v0

    :cond_15
    and-int/lit8 v1, p0, 0x8

    if-eqz v1, :cond_1c

    or-int/lit8 v0, v0, 0x8

    int-to-byte v0, v0

    :cond_1c
    and-int/lit8 v1, p0, 0x10

    if-eqz v1, :cond_23

    or-int/lit8 v0, v0, 0x10

    int-to-byte v0, v0

    :cond_23
    and-int/lit8 v1, p0, 0x20

    if-eqz v1, :cond_2a

    or-int/lit8 v0, v0, 0x20

    int-to-byte v0, v0

    :cond_2a
    and-int/lit8 v1, p0, 0x40

    if-eqz v1, :cond_31

    or-int/lit8 v0, v0, 0x40

    int-to-byte v0, v0

    :cond_31
    and-int/lit16 p0, p0, 0x80

    if-eqz p0, :cond_39

    or-int/lit16 p0, v0, 0x80

    int-to-byte p0, p0

    return p0

    :cond_39
    return v0
.end method

.method private static frameworkToHalMscsParams(Landroid/net/wifi/MscsParams;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/MscsParams;
    .registers 3

    .line 3907
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/MscsParams;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/MscsParams;-><init>()V

    .line 3909
    invoke-virtual {p0}, Landroid/net/wifi/MscsParams;->getUserPriorityBitmap()I

    move-result v1

    int-to-byte v1, v1

    iput-byte v1, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/MscsParams;->upBitmap:B

    .line 3910
    invoke-virtual {p0}, Landroid/net/wifi/MscsParams;->getUserPriorityLimit()I

    move-result v1

    int-to-byte v1, v1

    iput-byte v1, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/MscsParams;->upLimit:B

    .line 3911
    invoke-virtual {p0}, Landroid/net/wifi/MscsParams;->getStreamTimeoutUs()I

    move-result v1

    iput v1, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/MscsParams;->streamTimeoutUs:I

    .line 3913
    invoke-virtual {p0}, Landroid/net/wifi/MscsParams;->getFrameClassifierFields()I

    move-result p0

    invoke-static {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->frameworkToHalFrameClassifierMask(I)B

    move-result p0

    iput-byte p0, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/MscsParams;->frameClassifierMask:B

    return-object v0
.end method

.method protected static frameworkToHalPolicyDirection(I)B
    .registers 4

    const/4 v0, 0x1

    if-eqz p0, :cond_1a

    const/4 v1, 0x0

    if-eq p0, v0, :cond_19

    .line 2936
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Invalid direction received: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "SupplicantStaIfaceHalAidlBase"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_19
    return v1

    :cond_1a
    return v0
.end method

.method private static frameworkToHalProtoType(I)I
    .registers 2

    .line 0
    const/4 v0, 0x1

    if-eqz p0, :cond_9

    if-eq p0, v0, :cond_7

    const/4 p0, 0x0

    return p0

    :cond_7
    const/4 p0, 0x2

    return p0

    :cond_9
    return v0
.end method

.method private frameworkToHalPublishConfig(Landroid/net/wifi/usd/PublishConfig;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdPublishConfig;
    .registers 7

    .line 4145
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdPublishConfig;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdPublishConfig;-><init>()V

    const/4 v1, 0x1

    .line 4147
    iput-boolean v1, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdPublishConfig;->isFsd:Z

    .line 4149
    invoke-virtual {p1}, Landroid/net/wifi/usd/PublishConfig;->getSolicitedTransmissionType()I

    move-result v2

    .line 4148
    invoke-static {v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->frameworkToHalTransmissionType(I)I

    move-result v2

    iput v2, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdPublishConfig;->transmissionType:I

    .line 4150
    invoke-virtual {p1}, Landroid/net/wifi/usd/PublishConfig;->getAnnouncementPeriodMillis()I

    move-result v2

    iput v2, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdPublishConfig;->announcementPeriodMillis:I

    const/4 v2, 0x2

    .line 4151
    iput-byte v2, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdPublishConfig;->publishType:B

    .line 4153
    new-instance v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;

    invoke-direct {v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;-><init>()V

    iput-object v2, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdPublishConfig;->usdBaseConfig:Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;

    .line 4154
    sget-boolean v2, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->IS_PROXIMITY_RANGING_IMPL:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_72

    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkNewerThanB()Z

    move-result v2

    if-eqz v2, :cond_72

    .line 4156
    invoke-virtual {p1}, Landroid/net/wifi/usd/PublishConfig;->getPublishType()I

    move-result v2

    invoke-static {v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->frameworkToHalPublishType(I)B

    move-result v2

    iput-byte v2, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdPublishConfig;->publishType:B

    .line 4157
    iget-boolean v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mIsUsingMainlineSupplicant:Z

    if-nez v2, :cond_42

    const/4 v2, 0x5

    invoke-virtual {p0, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->isServiceVersionAtLeast(I)Z

    move-result p0

    if-eqz p0, :cond_72

    .line 4158
    :cond_42
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdPublishConfig;->usdBaseConfig:Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;

    .line 4159
    invoke-virtual {p1}, Landroid/net/wifi/usd/PublishConfig;->isProximityRangingEnabled()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;->isRangingEnabled:Z

    .line 4160
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdPublishConfig;->usdBaseConfig:Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;

    new-instance v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/DeviceIdentityKey;

    invoke-direct {v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/DeviceIdentityKey;-><init>()V

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;->selfDevIk:Lcom/android/wifi/x/android/hardware/wifi/supplicant/DeviceIdentityKey;

    .line 4161
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdPublishConfig;->usdBaseConfig:Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;

    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;->selfDevIk:Lcom/android/wifi/x/android/hardware/wifi/supplicant/DeviceIdentityKey;

    .line 4162
    invoke-virtual {p1}, Landroid/net/wifi/usd/PublishConfig;->getSelfDeviceIdentityKey()[B

    move-result-object v2

    if-eqz v2, :cond_62

    .line 4163
    invoke-virtual {p1}, Landroid/net/wifi/usd/PublishConfig;->getSelfDeviceIdentityKey()[B

    move-result-object v2

    goto :goto_64

    :cond_62
    new-array v2, v3, [B

    :goto_64
    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/DeviceIdentityKey;->data:[B

    .line 4164
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdPublishConfig;->usdBaseConfig:Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;

    .line 4165
    invoke-virtual {p1}, Landroid/net/wifi/usd/PublishConfig;->getPeerDeviceIdentityKeys()Ljava/util/List;

    move-result-object v2

    .line 4164
    invoke-static {v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->frameworkToHalDeviceIdentityKeyArray(Ljava/util/List;)[Lcom/android/wifi/x/android/hardware/wifi/supplicant/DeviceIdentityKey;

    move-result-object v2

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;->peerDevIks:[Lcom/android/wifi/x/android/hardware/wifi/supplicant/DeviceIdentityKey;

    .line 4168
    :cond_72
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdPublishConfig;->usdBaseConfig:Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;

    invoke-virtual {p1}, Landroid/net/wifi/usd/PublishConfig;->getTtlSeconds()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;->ttlSec:I

    .line 4169
    invoke-virtual {p1}, Landroid/net/wifi/usd/PublishConfig;->getOperatingFrequenciesMhz()[I

    move-result-object p0

    .line 4170
    iget-object v2, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdPublishConfig;->usdBaseConfig:Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;

    if-nez p0, :cond_85

    const/16 v4, 0x985

    goto :goto_87

    :cond_85
    aget v4, p0, v3

    :goto_87
    iput v4, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;->defaultFreqMhz:I

    if-eqz p0, :cond_95

    .line 4172
    array-length v4, p0

    if-gt v4, v1, :cond_8f

    goto :goto_95

    :cond_8f
    array-length v4, p0

    invoke-static {p0, v1, v4}, Ljava/util/Arrays;->copyOfRange([III)[I

    move-result-object p0

    goto :goto_97

    :cond_95
    :goto_95
    new-array p0, v3, [I

    :goto_97
    iput-object p0, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;->freqsMhz:[I

    .line 4174
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdPublishConfig;->usdBaseConfig:Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;

    invoke-virtual {p1}, Landroid/net/wifi/usd/PublishConfig;->getServiceName()[B

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;->serviceName:Ljava/lang/String;

    .line 4175
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdPublishConfig;->usdBaseConfig:Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;

    .line 4176
    invoke-virtual {p1}, Landroid/net/wifi/usd/PublishConfig;->getServiceSpecificInfo()[B

    move-result-object v1

    if-eqz v1, :cond_b2

    .line 4177
    invoke-virtual {p1}, Landroid/net/wifi/usd/PublishConfig;->getServiceSpecificInfo()[B

    move-result-object v1

    goto :goto_b4

    :cond_b2
    new-array v1, v3, [B

    :goto_b4
    iput-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;->serviceSpecificInfo:[B

    .line 4178
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdPublishConfig;->usdBaseConfig:Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;

    invoke-virtual {p1}, Landroid/net/wifi/usd/PublishConfig;->getRxMatchFilterTlv()[B

    move-result-object v1

    if-eqz v1, :cond_c3

    .line 4179
    invoke-virtual {p1}, Landroid/net/wifi/usd/PublishConfig;->getRxMatchFilterTlv()[B

    move-result-object v1

    goto :goto_c5

    :cond_c3
    new-array v1, v3, [B

    :goto_c5
    iput-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;->rxMatchFilter:[B

    .line 4180
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdPublishConfig;->usdBaseConfig:Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;

    invoke-virtual {p1}, Landroid/net/wifi/usd/PublishConfig;->getTxMatchFilterTlv()[B

    move-result-object v1

    if-eqz v1, :cond_d4

    .line 4181
    invoke-virtual {p1}, Landroid/net/wifi/usd/PublishConfig;->getTxMatchFilterTlv()[B

    move-result-object v1

    goto :goto_d6

    :cond_d4
    new-array v1, v3, [B

    :goto_d6
    iput-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;->txMatchFilter:[B

    .line 4182
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdPublishConfig;->usdBaseConfig:Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;

    .line 4183
    invoke-virtual {p1}, Landroid/net/wifi/usd/PublishConfig;->getServiceProtoType()I

    move-result p1

    .line 4182
    invoke-static {p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->frameworkToHalProtoType(I)I

    move-result p1

    iput p1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;->serviceProtoType:I

    return-object v0
.end method

.method private static frameworkToHalPublishType(I)B
    .registers 3

    .line 0
    const/4 v0, 0x2

    if-ne p0, v0, :cond_5

    const/4 p0, 0x0

    return p0

    :cond_5
    const/4 v1, 0x1

    if-ne p0, v1, :cond_9

    return v1

    :cond_9
    return v0
.end method

.method protected static frameworkToHalQosCharacteristics(Landroid/net/wifi/QosCharacteristics;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;
    .registers 5

    .line 2947
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;-><init>()V

    .line 2948
    invoke-virtual {p0}, Landroid/net/wifi/QosCharacteristics;->getMinServiceIntervalMicros()I

    move-result v1

    iput v1, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;->minServiceIntervalUs:I

    .line 2949
    invoke-virtual {p0}, Landroid/net/wifi/QosCharacteristics;->getMaxServiceIntervalMicros()I

    move-result v1

    iput v1, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;->maxServiceIntervalUs:I

    .line 2950
    invoke-virtual {p0}, Landroid/net/wifi/QosCharacteristics;->getMinDataRateKbps()I

    move-result v1

    iput v1, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;->minDataRateKbps:I

    .line 2951
    invoke-virtual {p0}, Landroid/net/wifi/QosCharacteristics;->getDelayBoundMicros()I

    move-result v1

    iput v1, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;->delayBoundUs:I

    const/4 v1, 0x1

    .line 2954
    invoke-virtual {p0, v1}, Landroid/net/wifi/QosCharacteristics;->containsOptionalField(I)Z

    move-result v2

    if-eqz v2, :cond_2c

    .line 2957
    invoke-virtual {p0}, Landroid/net/wifi/QosCharacteristics;->getMaxMsduSizeOctets()I

    move-result v2

    int-to-char v2, v2

    iput-char v2, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;->maxMsduSizeOctets:C

    goto :goto_2d

    :cond_2c
    const/4 v1, 0x0

    :goto_2d
    const/4 v2, 0x2

    .line 2959
    invoke-virtual {p0, v2}, Landroid/net/wifi/QosCharacteristics;->containsOptionalField(I)Z

    move-result v2

    if-eqz v2, :cond_43

    or-int/lit8 v1, v1, 0x6

    .line 2963
    invoke-virtual {p0}, Landroid/net/wifi/QosCharacteristics;->getServiceStartTimeMicros()I

    move-result v2

    iput v2, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;->serviceStartTimeUs:I

    .line 2964
    invoke-virtual {p0}, Landroid/net/wifi/QosCharacteristics;->getServiceStartTimeLinkId()I

    move-result v2

    int-to-byte v2, v2

    iput-byte v2, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;->serviceStartTimeLinkId:B

    :cond_43
    const/4 v2, 0x4

    .line 2966
    invoke-virtual {p0, v2}, Landroid/net/wifi/QosCharacteristics;->containsOptionalField(I)Z

    move-result v2

    if-eqz v2, :cond_52

    or-int/lit8 v1, v1, 0x8

    .line 2969
    invoke-virtual {p0}, Landroid/net/wifi/QosCharacteristics;->getMeanDataRateKbps()I

    move-result v2

    iput v2, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;->meanDataRateKbps:I

    :cond_52
    const/16 v2, 0x8

    .line 2971
    invoke-virtual {p0, v2}, Landroid/net/wifi/QosCharacteristics;->containsOptionalField(I)Z

    move-result v2

    if-eqz v2, :cond_62

    or-int/lit8 v1, v1, 0x10

    .line 2974
    invoke-virtual {p0}, Landroid/net/wifi/QosCharacteristics;->getBurstSizeOctets()I

    move-result v2

    iput v2, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;->burstSizeOctets:I

    :cond_62
    const/16 v2, 0x10

    .line 2976
    invoke-virtual {p0, v2}, Landroid/net/wifi/QosCharacteristics;->containsOptionalField(I)Z

    move-result v2

    if-eqz v2, :cond_73

    or-int/lit8 v1, v1, 0x20

    .line 2979
    invoke-virtual {p0}, Landroid/net/wifi/QosCharacteristics;->getMsduLifetimeMillis()I

    move-result v2

    int-to-char v2, v2

    iput-char v2, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;->msduLifetimeMs:C

    :cond_73
    const/16 v2, 0x20

    .line 2981
    invoke-virtual {p0, v2}, Landroid/net/wifi/QosCharacteristics;->containsOptionalField(I)Z

    move-result v2

    if-eqz v2, :cond_95

    or-int/lit8 v1, v1, 0x40

    .line 2984
    new-instance v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/MsduDeliveryInfo;

    invoke-direct {v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/MsduDeliveryInfo;-><init>()V

    .line 2986
    invoke-virtual {p0}, Landroid/net/wifi/QosCharacteristics;->getDeliveryRatio()I

    move-result v3

    invoke-static {v3}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->frameworkToHalDeliveryRatio(I)B

    move-result v3

    iput-byte v3, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/MsduDeliveryInfo;->deliveryRatio:B

    .line 2987
    invoke-virtual {p0}, Landroid/net/wifi/QosCharacteristics;->getCountExponent()I

    move-result p0

    int-to-byte p0, p0

    iput-byte p0, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/MsduDeliveryInfo;->countExponent:B

    .line 2988
    iput-object v2, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;->msduDeliveryInfo:Lcom/android/wifi/x/android/hardware/wifi/supplicant/MsduDeliveryInfo;

    .line 2991
    :cond_95
    iput v1, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;->optionalFieldMask:I

    return-object v0
.end method

.method private frameworkToHalQosPolicyScsDataList(Ljava/util/List;)[Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyScsData;
    .registers 5

    .line 3058
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyScsData;

    .line 3060
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v1, 0x0

    :goto_b
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_20

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/QosPolicyParams;

    .line 3061
    invoke-virtual {p0, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->frameworkToHalQosPolicyScsData(Landroid/net/wifi/QosPolicyParams;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyScsData;

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    :cond_20
    return-object v0
.end method

.method private frameworkToHalSubscribeConfig(Landroid/net/wifi/usd/SubscribeConfig;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdSubscribeConfig;
    .registers 7

    .line 4252
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdSubscribeConfig;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdSubscribeConfig;-><init>()V

    .line 4253
    invoke-virtual {p1}, Landroid/net/wifi/usd/SubscribeConfig;->getSubscribeType()I

    move-result v1

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->frameworkToHalSubscriberType(I)B

    move-result v1

    iput-byte v1, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdSubscribeConfig;->subscribeType:B

    .line 4254
    invoke-virtual {p1}, Landroid/net/wifi/usd/SubscribeConfig;->getQueryPeriodMillis()I

    move-result v1

    iput v1, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdSubscribeConfig;->queryPeriodMillis:I

    .line 4255
    new-instance v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;

    invoke-direct {v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;-><init>()V

    iput-object v1, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdSubscribeConfig;->usdBaseConfig:Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;

    .line 4256
    invoke-virtual {p1}, Landroid/net/wifi/usd/SubscribeConfig;->getServiceName()[B

    move-result-object v2

    invoke-static {v2}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;->serviceName:Ljava/lang/String;

    .line 4257
    sget-boolean v1, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->IS_PROXIMITY_RANGING_IMPL:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_82

    .line 4258
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkNewerThanB()Z

    move-result v1

    if-eqz v1, :cond_6c

    iget-boolean v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mIsUsingMainlineSupplicant:Z

    if-nez v1, :cond_3c

    const/4 v1, 0x5

    .line 4259
    invoke-virtual {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->isServiceVersionAtLeast(I)Z

    move-result p0

    if-eqz p0, :cond_6c

    .line 4260
    :cond_3c
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdSubscribeConfig;->usdBaseConfig:Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;

    .line 4261
    invoke-virtual {p1}, Landroid/net/wifi/usd/SubscribeConfig;->isProximityRangingEnabled()Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;->isRangingEnabled:Z

    .line 4262
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdSubscribeConfig;->usdBaseConfig:Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;

    new-instance v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/DeviceIdentityKey;

    invoke-direct {v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/DeviceIdentityKey;-><init>()V

    iput-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;->selfDevIk:Lcom/android/wifi/x/android/hardware/wifi/supplicant/DeviceIdentityKey;

    .line 4263
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdSubscribeConfig;->usdBaseConfig:Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;

    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;->selfDevIk:Lcom/android/wifi/x/android/hardware/wifi/supplicant/DeviceIdentityKey;

    .line 4264
    invoke-virtual {p1}, Landroid/net/wifi/usd/SubscribeConfig;->getSelfDeviceIdentityKey()[B

    move-result-object v1

    if-eqz v1, :cond_5c

    .line 4265
    invoke-virtual {p1}, Landroid/net/wifi/usd/SubscribeConfig;->getSelfDeviceIdentityKey()[B

    move-result-object v1

    goto :goto_5e

    :cond_5c
    new-array v1, v2, [B

    :goto_5e
    iput-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/DeviceIdentityKey;->data:[B

    .line 4266
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdSubscribeConfig;->usdBaseConfig:Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;

    .line 4267
    invoke-virtual {p1}, Landroid/net/wifi/usd/SubscribeConfig;->getPeerDeviceIdentityKeys()Ljava/util/List;

    move-result-object v1

    .line 4266
    invoke-static {v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->frameworkToHalDeviceIdentityKeyArray(Ljava/util/List;)[Lcom/android/wifi/x/android/hardware/wifi/supplicant/DeviceIdentityKey;

    move-result-object v1

    iput-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;->peerDevIks:[Lcom/android/wifi/x/android/hardware/wifi/supplicant/DeviceIdentityKey;

    .line 4271
    :cond_6c
    invoke-virtual {p1}, Landroid/net/wifi/usd/SubscribeConfig;->getServiceName()[B

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object p0

    .line 4270
    const-string v1, "android.net.wifi.usd.ANY_SERVICE"

    invoke-virtual {v1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_82

    .line 4272
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdSubscribeConfig;->usdBaseConfig:Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;

    const-string v1, ""

    iput-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;->serviceName:Ljava/lang/String;

    .line 4275
    :cond_82
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdSubscribeConfig;->usdBaseConfig:Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;

    invoke-virtual {p1}, Landroid/net/wifi/usd/SubscribeConfig;->getTtlSeconds()I

    move-result v1

    iput v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;->ttlSec:I

    .line 4276
    invoke-virtual {p1}, Landroid/net/wifi/usd/SubscribeConfig;->getOperatingFrequenciesMhz()[I

    move-result-object p0

    .line 4277
    iget-object v1, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdSubscribeConfig;->usdBaseConfig:Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;

    if-nez p0, :cond_95

    const/16 v3, 0x985

    goto :goto_97

    :cond_95
    aget v3, p0, v2

    :goto_97
    iput v3, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;->defaultFreqMhz:I

    if-eqz p0, :cond_a6

    .line 4279
    array-length v3, p0

    const/4 v4, 0x1

    if-gt v3, v4, :cond_a0

    goto :goto_a6

    :cond_a0
    array-length v3, p0

    invoke-static {p0, v4, v3}, Ljava/util/Arrays;->copyOfRange([III)[I

    move-result-object p0

    goto :goto_a8

    :cond_a6
    :goto_a6
    new-array p0, v2, [I

    :goto_a8
    iput-object p0, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;->freqsMhz:[I

    .line 4281
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdSubscribeConfig;->usdBaseConfig:Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;

    .line 4282
    invoke-virtual {p1}, Landroid/net/wifi/usd/SubscribeConfig;->getServiceSpecificInfo()[B

    move-result-object v1

    if-eqz v1, :cond_b7

    .line 4283
    invoke-virtual {p1}, Landroid/net/wifi/usd/SubscribeConfig;->getServiceSpecificInfo()[B

    move-result-object v1

    goto :goto_b9

    :cond_b7
    new-array v1, v2, [B

    :goto_b9
    iput-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;->serviceSpecificInfo:[B

    .line 4284
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdSubscribeConfig;->usdBaseConfig:Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;

    invoke-virtual {p1}, Landroid/net/wifi/usd/SubscribeConfig;->getRxMatchFilterTlv()[B

    move-result-object v1

    if-eqz v1, :cond_c8

    .line 4285
    invoke-virtual {p1}, Landroid/net/wifi/usd/SubscribeConfig;->getRxMatchFilterTlv()[B

    move-result-object v1

    goto :goto_ca

    :cond_c8
    new-array v1, v2, [B

    :goto_ca
    iput-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;->rxMatchFilter:[B

    .line 4286
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdSubscribeConfig;->usdBaseConfig:Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;

    invoke-virtual {p1}, Landroid/net/wifi/usd/SubscribeConfig;->getTxMatchFilterTlv()[B

    move-result-object v1

    if-eqz v1, :cond_d9

    .line 4287
    invoke-virtual {p1}, Landroid/net/wifi/usd/SubscribeConfig;->getTxMatchFilterTlv()[B

    move-result-object v1

    goto :goto_db

    :cond_d9
    new-array v1, v2, [B

    :goto_db
    iput-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;->txMatchFilter:[B

    .line 4288
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdSubscribeConfig;->usdBaseConfig:Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;

    .line 4289
    invoke-virtual {p1}, Landroid/net/wifi/usd/SubscribeConfig;->getServiceProtoType()I

    move-result p1

    .line 4288
    invoke-static {p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->frameworkToHalProtoType(I)I

    move-result p1

    iput p1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;->serviceProtoType:I

    return-object v0
.end method

.method private frameworkToHalSubscriberType(I)B
    .registers 2

    .line 0
    const/4 p0, 0x1

    if-ne p1, p0, :cond_4

    return p0

    :cond_4
    const/4 p0, 0x0

    return p0
.end method

.method private static frameworkToHalTransmissionType(I)I
    .registers 2

    .line 0
    const/4 v0, 0x1

    if-ne p0, v0, :cond_4

    return v0

    :cond_4
    const/4 p0, 0x0

    return p0
.end method

.method private getChannelBandwidth(I)I
    .registers 2

    .line 0
    const/4 p0, 0x1

    if-eq p1, p0, :cond_12

    const/4 p0, 0x2

    if-eq p1, p0, :cond_12

    const/4 p0, 0x3

    if-eq p1, p0, :cond_12

    const/4 p0, 0x4

    if-eq p1, p0, :cond_12

    const/4 p0, 0x7

    if-eq p1, p0, :cond_11

    const/4 p0, 0x0

    return p0

    :cond_11
    const/4 p0, 0x5

    :cond_12
    return p0
.end method

.method private getCurrentNetworkRemoteHandle(Ljava/lang/String;)Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;
    .registers 3

    .line 524
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 525
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mCurrentNetworkRemoteHandles:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;

    monitor-exit v0

    return-object p0

    :catchall_d
    move-exception p0

    .line 526
    monitor-exit v0
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_d

    throw p0
.end method

.method private getKeyMgmtCapabilities(Ljava/lang/String;)I
    .registers 5

    .line 2605
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2607
    :try_start_3
    const-string v1, "getKeyMgmtCapabilities"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    .line 2609
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_25

    .line 2612
    :cond_10
    :try_start_10
    invoke-interface {p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;->getKeyMgmtCapabilities()I

    move-result p0
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_14} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_14} :catch_16
    .catchall {:try_start_10 .. :try_end_14} :catchall_e

    :try_start_14
    monitor-exit v0

    return p0

    :catch_16
    move-exception p1

    .line 2616
    const-string v2, "getKeyMgmtCapabilities"

    invoke-virtual {p0, p1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_23

    :catch_1d
    move-exception p1

    .line 2614
    const-string v2, "getKeyMgmtCapabilities"

    invoke-virtual {p0, p1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2618
    :goto_23
    monitor-exit v0

    return v1

    .line 2619
    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_14 .. :try_end_26} :catchall_e

    throw p0
.end method

.method private getStaIface(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;
    .registers 3

    .line 514
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 515
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mISupplicantStaIfaces:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    monitor-exit v0

    return-object p0

    :catchall_d
    move-exception p0

    .line 516
    monitor-exit v0
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_d

    throw p0
.end method

.method private getWifiStandard(I)I
    .registers 4

    .line 0
    const/4 p0, 0x1

    if-eq p1, p0, :cond_18

    const/4 p0, 0x2

    const/4 v0, 0x4

    if-eq p1, p0, :cond_17

    const/4 p0, 0x3

    const/4 v1, 0x5

    if-eq p1, p0, :cond_16

    if-eq p1, v0, :cond_14

    if-eq p1, v1, :cond_11

    const/4 p0, 0x0

    return p0

    :cond_11
    const/16 p0, 0x8

    return p0

    :cond_14
    const/4 p0, 0x6

    return p0

    :cond_16
    return v1

    :cond_17
    return v0

    :cond_18
    return p0
.end method

.method private getWpaDriverCapabilities(Ljava/lang/String;)I
    .registers 5

    .line 2720
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2722
    :try_start_3
    const-string v1, "getWpaDriverCapabilities"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    .line 2724
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_25

    .line 2727
    :cond_10
    :try_start_10
    invoke-interface {p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;->getWpaDriverCapabilities()I

    move-result p0
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_14} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_14} :catch_16
    .catchall {:try_start_10 .. :try_end_14} :catchall_e

    :try_start_14
    monitor-exit v0

    return p0

    :catch_16
    move-exception p1

    .line 2731
    const-string v2, "getWpaDriverCapabilities"

    invoke-virtual {p0, p1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_23

    :catch_1d
    move-exception p1

    .line 2729
    const-string v2, "getWpaDriverCapabilities"

    invoke-virtual {p0, p1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2733
    :goto_23
    monitor-exit v0

    return v1

    .line 2734
    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_14 .. :try_end_26} :catchall_e

    throw p0
.end method

.method public static halToFrameworkQosPolicy(Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyData;)Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyRequest;
    .registers 15

    .line 2859
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyData;->classifierParams:Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams;

    .line 2860
    iget v1, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams;->classifierParamMask:I

    const/4 v2, 0x1

    .line 2870
    invoke-static {v1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->qosClassifierParamHasValue(II)Z

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    if-eqz v3, :cond_12

    .line 2872
    iget-object v3, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams;->srcIp:[B

    move v7, v2

    move-object v8, v3

    goto :goto_14

    :cond_12
    move-object v8, v4

    move v7, v5

    :goto_14
    const/4 v3, 0x2

    .line 2874
    invoke-static {v1, v3}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->qosClassifierParamHasValue(II)Z

    move-result v6

    if-eqz v6, :cond_20

    .line 2876
    iget-object v6, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams;->dstIp:[B

    move v9, v2

    move-object v10, v6

    goto :goto_22

    :cond_20
    move-object v10, v4

    move v9, v5

    :goto_22
    const/4 v6, 0x4

    .line 2878
    invoke-static {v1, v6}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->qosClassifierParamHasValue(II)Z

    move-result v6

    const/4 v11, -0x1

    if-eqz v6, :cond_2d

    .line 2880
    iget v6, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams;->srcPort:I

    goto :goto_2e

    :cond_2d
    move v6, v11

    :goto_2e
    const/16 v12, 0x8

    .line 2882
    invoke-static {v1, v12}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->qosClassifierParamHasValue(II)Z

    move-result v12

    if-eqz v12, :cond_42

    .line 2884
    new-array v4, v3, [I

    .line 2885
    iget-object v3, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams;->dstPortRange:Lcom/android/wifi/x/android/hardware/wifi/supplicant/PortRange;

    iget v12, v3, Lcom/android/wifi/x/android/hardware/wifi/supplicant/PortRange;->startPort:I

    aput v12, v4, v5

    .line 2886
    iget v3, v3, Lcom/android/wifi/x/android/hardware/wifi/supplicant/PortRange;->endPort:I

    aput v3, v4, v2

    :cond_42
    move-object v12, v4

    const/16 v2, 0x10

    .line 2888
    invoke-static {v1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->qosClassifierParamHasValue(II)Z

    move-result v1

    if-eqz v1, :cond_4d

    .line 2890
    iget-byte v11, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams;->protocolNextHdr:B

    :cond_4d
    move v13, v11

    .line 2893
    new-instance v0, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyRequest;

    iget-byte v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyData;->policyId:B

    iget-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyData;->requestType:B

    .line 2894
    invoke-static {v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->halToFrameworkQosPolicyRequestType(B)I

    move-result v2

    iget-byte p0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyData;->dscp:B

    move v11, v6

    new-instance v6, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyClassifierParams;

    invoke-direct/range {v6 .. v13}, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyClassifierParams;-><init>(Z[BZ[BI[II)V

    invoke-direct {v0, v1, v2, p0, v6}, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyRequest;-><init>(BIBLcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyClassifierParams;)V

    return-object v0
.end method

.method protected static halToFrameworkQosPolicyRequestType(B)I
    .registers 3

    if-eqz p0, :cond_1b

    const/4 v0, 0x1

    if-eq p0, v0, :cond_1a

    .line 2845
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid QosPolicyRequestType received: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "SupplicantStaIfaceHalAidlBase"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    return p0

    :cond_1a
    return v0

    :cond_1b
    const/4 p0, 0x0

    return p0
.end method

.method private static halToFrameworkQosPolicyScsRequestStatusCode(I)I
    .registers 3

    if-eqz p0, :cond_21

    const/4 v0, 0x1

    if-eq p0, v0, :cond_20

    const/4 v0, 0x2

    if-eq p0, v0, :cond_20

    const/4 v0, 0x3

    if-eq p0, v0, :cond_20

    .line 3079
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid QosPolicyScsRequestStatusCode: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "SupplicantStaIfaceHalAidlBase"

    invoke-static {v0, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    return p0

    :cond_20
    return v0

    :cond_21
    const/4 p0, 0x0

    return p0
.end method

.method private static halToFrameworkQosPolicyScsRequestStatusList([Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyScsRequestStatus;)Ljava/util/List;
    .registers 7

    .line 3086
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 3087
    array-length v1, p0

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v1, :cond_1e

    aget-object v3, p0, v2

    .line 3088
    new-instance v4, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyStatus;

    iget-byte v5, v3, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyScsRequestStatus;->policyId:B

    iget v3, v3, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyScsRequestStatus;->qosPolicyScsRequestStatusCode:I

    .line 3090
    invoke-static {v3}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->halToFrameworkQosPolicyScsRequestStatusCode(I)I

    move-result v3

    invoke-direct {v4, v5, v3}, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyStatus;-><init>(II)V

    .line 3088
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_1e
    return-object v0
.end method

.method private initiateAnqpQuery(Ljava/lang/String;[B[I[I)Z
    .registers 7

    .line 1629
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1631
    :try_start_3
    const-string v1, "initiateAnqpQuery"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    .line 1633
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_25

    .line 1636
    :cond_10
    :try_start_10
    invoke-interface {p1, p2, p3, p4}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;->initiateAnqpQuery([B[I[I)V
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_13} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_13} :catch_16
    .catchall {:try_start_10 .. :try_end_13} :catchall_e

    const/4 p0, 0x1

    .line 1637
    :try_start_14
    monitor-exit v0

    return p0

    :catch_16
    move-exception p1

    .line 1641
    const-string p2, "initiateAnqpQuery"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_23

    :catch_1d
    move-exception p1

    .line 1639
    const-string p2, "initiateAnqpQuery"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1643
    :goto_23
    monitor-exit v0

    return v1

    .line 1644
    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_14 .. :try_end_26} :catchall_e

    throw p0
.end method

.method private initiateHs20IconQuery(Ljava/lang/String;[BLjava/lang/String;)Z
    .registers 6

    .line 1707
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1709
    :try_start_3
    const-string v1, "initiateHs20IconQuery"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    .line 1711
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_25

    .line 1714
    :cond_10
    :try_start_10
    invoke-interface {p1, p2, p3}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;->initiateHs20IconQuery([BLjava/lang/String;)V
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_13} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_13} :catch_16
    .catchall {:try_start_10 .. :try_end_13} :catchall_e

    const/4 p0, 0x1

    .line 1715
    :try_start_14
    monitor-exit v0

    return p0

    :catch_16
    move-exception p1

    .line 1719
    const-string p2, "initiateHs20IconQuery"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_23

    :catch_1d
    move-exception p1

    .line 1717
    const-string p2, "initiateHs20IconQuery"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1721
    :goto_23
    monitor-exit v0

    return v1

    .line 1722
    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_14 .. :try_end_26} :catchall_e

    throw p0
.end method

.method private initiateTdlsDiscover(Ljava/lang/String;[B)Z
    .registers 5

    .line 1501
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1503
    :try_start_3
    const-string v1, "initiateTdlsDiscover"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    .line 1505
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_25

    .line 1508
    :cond_10
    :try_start_10
    invoke-interface {p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;->initiateTdlsDiscover([B)V
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_13} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_13} :catch_16
    .catchall {:try_start_10 .. :try_end_13} :catchall_e

    const/4 p0, 0x1

    .line 1509
    :try_start_14
    monitor-exit v0

    return p0

    :catch_16
    move-exception p1

    .line 1513
    const-string p2, "initiateTdlsDiscover"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_23

    :catch_1d
    move-exception p1

    .line 1511
    const-string p2, "initiateTdlsDiscover"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1515
    :goto_23
    monitor-exit v0

    return v1

    .line 1516
    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_14 .. :try_end_26} :catchall_e

    throw p0
.end method

.method private initiateTdlsSetup(Ljava/lang/String;[B)Z
    .registers 5

    .line 1538
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1540
    :try_start_3
    const-string v1, "initiateTdlsSetup"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    .line 1542
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_25

    .line 1545
    :cond_10
    :try_start_10
    invoke-interface {p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;->initiateTdlsSetup([B)V
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_13} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_13} :catch_16
    .catchall {:try_start_10 .. :try_end_13} :catchall_e

    const/4 p0, 0x1

    .line 1546
    :try_start_14
    monitor-exit v0

    return p0

    :catch_16
    move-exception p1

    .line 1550
    const-string p2, "initiateTdlsSetup"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_23

    :catch_1d
    move-exception p1

    .line 1548
    const-string p2, "initiateTdlsSetup"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1552
    :goto_23
    monitor-exit v0

    return v1

    .line 1553
    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_14 .. :try_end_26} :catchall_e

    throw p0
.end method

.method private initiateTdlsTeardown(Ljava/lang/String;[B)Z
    .registers 5

    .line 1576
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1578
    :try_start_3
    const-string v1, "initiateTdlsTeardown"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    .line 1580
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_25

    .line 1583
    :cond_10
    :try_start_10
    invoke-interface {p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;->initiateTdlsTeardown([B)V
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_13} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_13} :catch_16
    .catchall {:try_start_10 .. :try_end_13} :catchall_e

    const/4 p0, 0x1

    .line 1584
    :try_start_14
    monitor-exit v0

    return p0

    :catch_16
    move-exception p1

    .line 1588
    const-string p2, "initiateTdlsTeardown"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_23

    :catch_1d
    move-exception p1

    .line 1586
    const-string p2, "initiateTdlsTeardown"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1590
    :goto_23
    monitor-exit v0

    return v1

    .line 1591
    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_14 .. :try_end_26} :catchall_e

    throw p0
.end method

.method private initiateVenueUrlAnqpQuery(Ljava/lang/String;[B)Z
    .registers 5

    .line 1667
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1669
    :try_start_3
    const-string v1, "initiateVenueUrlAnqpQuery"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    .line 1671
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_25

    .line 1674
    :cond_10
    :try_start_10
    invoke-interface {p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;->initiateVenueUrlAnqpQuery([B)V
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_13} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_13} :catch_16
    .catchall {:try_start_10 .. :try_end_13} :catchall_e

    const/4 p0, 0x1

    .line 1675
    :try_start_14
    monitor-exit v0

    return p0

    :catch_16
    move-exception p1

    .line 1679
    const-string p2, "initiateVenueUrlAnqpQuery"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_23

    :catch_1d
    move-exception p1

    .line 1677
    const-string p2, "initiateVenueUrlAnqpQuery"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1681
    :goto_23
    monitor-exit v0

    return v1

    .line 1682
    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_14 .. :try_end_26} :catchall_e

    throw p0
.end method

.method private synthetic lambda$connectToNetwork$0(Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;Ljava/lang/String;Ljava/util/ArrayList;)V
    .registers 4

    .line 740
    invoke-static {p3}, Lcom/android/server/wifi/util/NativeUtil;->byteArrayFromArrayList(Ljava/util/ArrayList;)[B

    move-result-object p3

    invoke-virtual {p1, p3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->setPmkCache([B)Z

    move-result p1

    if-eqz p1, :cond_10

    .line 741
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    const/4 p1, 0x1

    invoke-virtual {p0, p2, p1}, Lcom/android/server/wifi/WifiMetrics;->setConnectionPmkCache(Ljava/lang/String;Z)V

    :cond_10
    return-void
.end method

.method private listNetworks(Ljava/lang/String;)[I
    .registers 5

    .line 1144
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1146
    :try_start_3
    const-string v1, "listNetworks"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    .line 1148
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return-object v1

    :catchall_e
    move-exception p0

    goto :goto_25

    .line 1151
    :cond_10
    :try_start_10
    invoke-interface {p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;->listNetworks()[I

    move-result-object p0
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_14} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_14} :catch_16
    .catchall {:try_start_10 .. :try_end_14} :catchall_e

    :try_start_14
    monitor-exit v0

    return-object p0

    :catch_16
    move-exception p1

    .line 1155
    const-string v2, "listNetworks"

    invoke-virtual {p0, p1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_23

    :catch_1d
    move-exception p1

    .line 1153
    const-string v2, "listNetworks"

    invoke-virtual {p0, p1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1157
    :goto_23
    monitor-exit v0

    return-object v1

    .line 1158
    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_14 .. :try_end_26} :catchall_e

    throw p0
.end method

.method private static qosClassifierParamHasValue(II)Z
    .registers 2

    .line 0
    and-int/2addr p0, p1

    if-eqz p0, :cond_5

    const/4 p0, 0x1

    return p0

    :cond_5
    const/4 p0, 0x0

    return p0
.end method

.method private registerCallback(Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback;)Z
    .registers 6

    .line 1121
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1122
    :try_start_3
    const-string v1, "registerCallback"

    const/4 v2, 0x0

    if-nez p1, :cond_c

    .line 1124
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_a

    return v2

    :catchall_a
    move-exception p0

    goto :goto_1d

    .line 1127
    :cond_c
    :try_start_c
    invoke-interface {p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;->registerCallback(Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback;)V
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_c .. :try_end_f} :catch_17
    .catch Landroid/os/ServiceSpecificException; {:try_start_c .. :try_end_f} :catch_12
    .catchall {:try_start_c .. :try_end_f} :catchall_a

    const/4 p0, 0x1

    .line 1128
    :try_start_10
    monitor-exit v0

    return p0

    :catch_12
    move-exception p1

    .line 1132
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_1b

    :catch_17
    move-exception p1

    .line 1130
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1134
    :goto_1b
    monitor-exit v0

    return v2

    .line 1135
    :goto_1d
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_10 .. :try_end_1e} :catchall_a

    throw p0
.end method

.method private removeAllNetworksExcept(Ljava/lang/String;I)Z
    .registers 10

    .line 3636
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3637
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->listNetworks(Ljava/lang/String;)[I

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_15

    .line 3639
    const-string p0, "SupplicantStaIfaceHalAidlBase"

    const-string p1, "removeAllNetworksExcept failed, got null networks"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3640
    monitor-exit v0

    return v2

    :catchall_13
    move-exception p0

    goto :goto_42

    .line 3642
    :cond_15
    array-length v3, v1

    move v4, v2

    :goto_17
    if-ge v4, v3, :cond_3f

    aget v5, v1, v4

    if-ne p2, v5, :cond_1e

    goto :goto_3c

    .line 3646
    :cond_1e
    invoke-direct {p0, p1, v5}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->removeNetwork(Ljava/lang/String;I)Z

    move-result v6

    if-nez v6, :cond_3c

    .line 3647
    const-string p0, "SupplicantStaIfaceHalAidlBase"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "removeAllNetworksExcept failed to remove network: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3648
    monitor-exit v0

    return v2

    :cond_3c
    :goto_3c
    add-int/lit8 v4, v4, 0x1

    goto :goto_17

    :cond_3f
    const/4 p0, 0x1

    .line 3651
    monitor-exit v0

    return p0

    .line 3652
    :goto_42
    monitor-exit v0
    :try_end_43
    .catchall {:try_start_3 .. :try_end_43} :catchall_13

    throw p0
.end method

.method private removeNetwork(Ljava/lang/String;I)Z
    .registers 5

    .line 1075
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1077
    :try_start_3
    const-string v1, "removeNetwork"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    .line 1079
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_25

    .line 1082
    :cond_10
    :try_start_10
    invoke-interface {p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;->removeNetwork(I)V
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_13} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_13} :catch_16
    .catchall {:try_start_10 .. :try_end_13} :catchall_e

    const/4 p0, 0x1

    .line 1083
    :try_start_14
    monitor-exit v0

    return p0

    :catch_16
    move-exception p1

    .line 1087
    const-string p2, "removeNetwork"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_23

    :catch_1d
    move-exception p1

    .line 1085
    const-string p2, "removeNetwork"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1089
    :goto_23
    monitor-exit v0

    return v1

    .line 1090
    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_14 .. :try_end_26} :catchall_e

    throw p0
.end method

.method private removeRxFilter(Ljava/lang/String;B)Z
    .registers 5

    .line 1874
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1876
    :try_start_3
    const-string v1, "removeRxFilter"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    .line 1878
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_25

    .line 1881
    :cond_10
    :try_start_10
    invoke-interface {p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;->removeRxFilter(B)V
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_13} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_13} :catch_16
    .catchall {:try_start_10 .. :try_end_13} :catchall_e

    const/4 p0, 0x1

    .line 1882
    :try_start_14
    monitor-exit v0

    return p0

    :catch_16
    move-exception p1

    .line 1886
    const-string p2, "removeRxFilter"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_23

    :catch_1d
    move-exception p1

    .line 1884
    const-string p2, "removeRxFilter"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1888
    :goto_23
    monitor-exit v0

    return v1

    .line 1889
    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_14 .. :try_end_26} :catchall_e

    throw p0
.end method

.method private setBtCoexistenceMode(Ljava/lang/String;B)Z
    .registers 5

    .line 1923
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1925
    :try_start_3
    const-string v1, "setBtCoexistenceMode"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    .line 1927
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_25

    .line 1930
    :cond_10
    :try_start_10
    invoke-interface {p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;->setBtCoexistenceMode(B)V
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_13} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_13} :catch_16
    .catchall {:try_start_10 .. :try_end_13} :catchall_e

    const/4 p0, 0x1

    .line 1931
    :try_start_14
    monitor-exit v0

    return p0

    :catch_16
    move-exception p1

    .line 1935
    const-string p2, "setBtCoexistenceMode"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_23

    :catch_1d
    move-exception p1

    .line 1933
    const-string p2, "setBtCoexistenceMode"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1937
    :goto_23
    monitor-exit v0

    return v1

    .line 1938
    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_14 .. :try_end_26} :catchall_e

    throw p0
.end method

.method private setConcurrencyPriority(I)Z
    .registers 5

    .line 2367
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2369
    :try_start_3
    const-string v1, "setConcurrencyPriority"

    invoke-virtual {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkSupplicantAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 2370
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 2373
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;->setConcurrencyPriority(I)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 2374
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 2378
    :goto_1c
    const-string v1, "setConcurrencyPriority"

    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 2376
    :goto_22
    const-string v1, "setConcurrencyPriority"

    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2380
    :goto_27
    monitor-exit v0

    return v2

    .line 2381
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method private setCountryCode(Ljava/lang/String;[B)Z
    .registers 5

    .line 2013
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2015
    :try_start_3
    const-string v1, "setCountryCode"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    .line 2017
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_25

    .line 2020
    :cond_10
    :try_start_10
    invoke-interface {p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;->setCountryCode([B)V
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_13} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_13} :catch_16
    .catchall {:try_start_10 .. :try_end_13} :catchall_e

    const/4 p0, 0x1

    .line 2021
    :try_start_14
    monitor-exit v0

    return p0

    :catch_16
    move-exception p1

    .line 2025
    const-string p2, "setCountryCode"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_23

    :catch_1d
    move-exception p1

    .line 2023
    const-string p2, "setCountryCode"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2027
    :goto_23
    monitor-exit v0

    return v1

    .line 2028
    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_14 .. :try_end_26} :catchall_e

    throw p0
.end method

.method private setDebugParams(IZZ)Z
    .registers 7

    .line 2332
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2334
    :try_start_3
    const-string v1, "setDebugParams"

    invoke-virtual {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkSupplicantAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 2335
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 2338
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;

    invoke-interface {v1, p1, p2, p3}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;->setDebugParams(IZZ)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 2339
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_22

    .line 2343
    :goto_1c
    const-string p2, "setDebugParams"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 2341
    :goto_22
    const-string p2, "setDebugParams"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2345
    :goto_27
    monitor-exit v0

    return v2

    .line 2346
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method


# virtual methods
.method public addDppPeerUri(Ljava/lang/String;Ljava/lang/String;)I
    .registers 5

    .line 3245
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3247
    :try_start_3
    const-string v1, "addDppPeerUri"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, -0x1

    if-nez p1, :cond_10

    .line 3249
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_25

    .line 3252
    :cond_10
    :try_start_10
    invoke-interface {p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;->addDppPeerUri(Ljava/lang/String;)I

    move-result p0
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_14} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_14} :catch_16
    .catchall {:try_start_10 .. :try_end_14} :catchall_e

    :try_start_14
    monitor-exit v0

    return p0

    :catch_16
    move-exception p1

    .line 3256
    const-string p2, "addDppPeerUri"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_23

    :catch_1d
    move-exception p1

    .line 3254
    const-string p2, "addDppPeerUri"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3258
    :goto_23
    monitor-exit v0

    return v1

    .line 3259
    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_14 .. :try_end_26} :catchall_e

    throw p0
.end method

.method public addHlpReq(Ljava/lang/String;[B[B)Z
    .registers 6

    .line 2065
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2067
    :try_start_3
    const-string v1, "filsHlpAddRequest"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    .line 2069
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_25

    .line 2072
    :cond_10
    :try_start_10
    invoke-interface {p1, p2, p3}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;->filsHlpAddRequest([B[B)V
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_13} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_13} :catch_16
    .catchall {:try_start_10 .. :try_end_13} :catchall_e

    const/4 p0, 0x1

    .line 2073
    :try_start_14
    monitor-exit v0

    return p0

    :catch_16
    move-exception p1

    .line 2077
    const-string p2, "filsHlpAddRequest"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_23

    :catch_1d
    move-exception p1

    .line 2075
    const-string p2, "filsHlpAddRequest"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2079
    :goto_23
    monitor-exit v0

    return v1

    .line 2080
    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_14 .. :try_end_26} :catchall_e

    throw p0
.end method

.method protected addPmkCacheEntry(Ljava/lang/String;I[BJLjava/util/ArrayList;)V
    .registers 19

    .line 2498
    const-string v1, "Cannot add PMK cache: "

    const-string v0, "Cannot add PMK cache for "

    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 2499
    :try_start_7
    invoke-virtual/range {p0 .. p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getMacAddress(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3
    :try_end_b
    .catchall {:try_start_7 .. :try_end_b} :catchall_13

    if-eqz p3, :cond_19

    .line 2501
    :try_start_d
    invoke-static {p3}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object v4

    :goto_11
    move-object v8, v4

    goto :goto_1b

    :catchall_13
    move-exception v0

    move-object p0, v0

    goto :goto_51

    :catch_16
    move-exception v0

    move-object p0, v0

    goto :goto_3e

    :cond_19
    const/4 v4, 0x0

    goto :goto_11

    .line 2502
    :goto_1b
    iget-object v5, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mPmkCacheManager:Lcom/android/server/wifi/PmkCacheManager;

    invoke-static {v3}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object v6

    move v7, p2

    move-wide/from16 v9, p4

    move-object/from16 v11, p6

    invoke-virtual/range {v5 .. v11}, Lcom/android/server/wifi/PmkCacheManager;->add(Landroid/net/MacAddress;ILandroid/net/MacAddress;JLjava/util/ArrayList;)Z

    move-result p0

    if-nez p0, :cond_4f

    .line 2504
    const-string p0, "SupplicantStaIfaceHalAidlBase"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_d .. :try_end_3d} :catch_16
    .catchall {:try_start_d .. :try_end_3d} :catchall_13

    goto :goto_4f

    .line 2507
    :goto_3e
    :try_start_3e
    const-string p1, "SupplicantStaIfaceHalAidlBase"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2509
    :cond_4f
    :goto_4f
    monitor-exit v2

    return-void

    :goto_51
    monitor-exit v2
    :try_end_52
    .catchall {:try_start_3e .. :try_end_52} :catchall_13

    throw p0
.end method

.method public addQosPolicyRequestForScs(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;
    .registers 5

    .line 3745
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3747
    :try_start_3
    const-string v1, "addQosPolicyRequestForScs"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    .line 3749
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return-object v1

    :catchall_e
    move-exception p0

    goto :goto_2f

    .line 3752
    :cond_10
    :try_start_10
    invoke-direct {p0, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->frameworkToHalQosPolicyScsDataList(Ljava/util/List;)[Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyScsData;

    move-result-object p2

    .line 3754
    invoke-interface {p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;->addQosPolicyRequestForScs([Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyScsData;)[Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyScsRequestStatus;

    move-result-object p1

    .line 3755
    invoke-static {p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->halToFrameworkQosPolicyScsRequestStatusList([Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyScsRequestStatus;)Ljava/util/List;

    move-result-object p0
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1c} :catch_20
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_1c} :catch_1e
    .catchall {:try_start_10 .. :try_end_1c} :catchall_e

    :try_start_1c
    monitor-exit v0

    return-object p0

    :catch_1e
    move-exception p1

    goto :goto_22

    :catch_20
    move-exception p1

    goto :goto_28

    .line 3759
    :goto_22
    const-string p2, "addQosPolicyRequestForScs"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2d

    .line 3757
    :goto_28
    const-string p2, "addQosPolicyRequestForScs"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3761
    :goto_2d
    monitor-exit v0

    return-object v1

    .line 3762
    :goto_2f
    monitor-exit v0
    :try_end_30
    .catchall {:try_start_1c .. :try_end_30} :catchall_e

    throw p0
.end method

.method public addRxFilter(Ljava/lang/String;I)Z
    .registers 7

    .line 1811
    const-string v0, "Invalid Rx Filter type: "

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v1

    const/4 v2, 0x0

    if-eqz p2, :cond_21

    const/4 v3, 0x1

    if-eq p2, v3, :cond_20

    .line 1821
    :try_start_b
    const-string p0, "SupplicantStaIfaceHalAidlBase"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1822
    monitor-exit v1

    return v2

    :catchall_1e
    move-exception p0

    goto :goto_27

    :cond_20
    move v2, v3

    .line 1824
    :cond_21
    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->addRxFilter(Ljava/lang/String;B)Z

    move-result p0

    monitor-exit v1

    return p0

    .line 1825
    :goto_27
    monitor-exit v1
    :try_end_28
    .catchall {:try_start_b .. :try_end_28} :catchall_1e

    throw p0
.end method

.method public cancelUsdPublish(Ljava/lang/String;I)V
    .registers 4

    .line 4321
    iget-boolean v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mIsUsingMainlineSupplicant:Z

    if-nez v0, :cond_c

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->isServiceVersionAtLeast(I)Z

    move-result v0

    if-nez v0, :cond_c

    goto :goto_22

    .line 4325
    :cond_c
    const-string v0, "updateUsdPublish"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object p1

    if-nez p1, :cond_15

    goto :goto_22

    .line 4330
    :cond_15
    :try_start_15
    invoke-interface {p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;->cancelUsdPublish(I)V
    :try_end_18
    .catch Landroid/os/RemoteException; {:try_start_15 .. :try_end_18} :catch_1e
    .catch Landroid/os/ServiceSpecificException; {:try_start_15 .. :try_end_18} :catch_19

    return-void

    :catch_19
    move-exception p1

    .line 4334
    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_22

    :catch_1e
    move-exception p1

    .line 4332
    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    :goto_22
    return-void
.end method

.method public cancelUsdSubscribe(Ljava/lang/String;I)V
    .registers 4

    .line 4340
    iget-boolean v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mIsUsingMainlineSupplicant:Z

    if-nez v0, :cond_c

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->isServiceVersionAtLeast(I)Z

    move-result v0

    if-nez v0, :cond_c

    goto :goto_22

    .line 4344
    :cond_c
    const-string v0, "cancelUsdSubscribe"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object p1

    if-nez p1, :cond_15

    goto :goto_22

    .line 4349
    :cond_15
    :try_start_15
    invoke-interface {p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;->cancelUsdSubscribe(I)V
    :try_end_18
    .catch Landroid/os/RemoteException; {:try_start_15 .. :try_end_18} :catch_1e
    .catch Landroid/os/ServiceSpecificException; {:try_start_15 .. :try_end_18} :catch_19

    return-void

    :catch_19
    move-exception p1

    .line 4353
    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_22

    :catch_1e
    move-exception p1

    .line 4351
    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    :goto_22
    return-void
.end method

.method protected checkSupplicantAndLogFailure(Ljava/lang/String;)Z
    .registers 5

    .line 2388
    const-string v0, "Can\'t call "

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 2389
    :try_start_5
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;

    if-nez p0, :cond_24

    .line 2390
    const-string p0, "SupplicantStaIfaceHalAidlBase"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", ISupplicant is null"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    .line 2391
    monitor-exit v1

    return p0

    :catchall_22
    move-exception p0

    goto :goto_27

    :cond_24
    const/4 p0, 0x1

    .line 2393
    monitor-exit v1

    return p0

    .line 2394
    :goto_27
    monitor-exit v1
    :try_end_28
    .catchall {:try_start_5 .. :try_end_28} :catchall_22

    throw p0
.end method

.method protected clearState()V
    .registers 4

    .line 490
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 491
    :try_start_3
    const-string v1, "SupplicantStaIfaceHalAidlBase"

    const-string v2, "Clearing internal state"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x0

    .line 492
    iput-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;

    .line 493
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mISupplicantStaIfaces:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->clear()V

    .line 494
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mCurrentNetworkLocalConfigs:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->clear()V

    .line 495
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mCurrentNetworkRemoteHandles:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->clear()V

    .line 496
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLinkedNetworkLocalAndRemoteConfigs:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->clear()V

    .line 497
    iput-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mNonStandardCertCallback:Lcom/android/wifi/x/android/hardware/wifi/supplicant/INonStandardCertCallback;

    .line 498
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mCurrentNetworkConnectTimestamp:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 499
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mCurrentNetworkFallbackSsidIndex:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 500
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mCurrentNetworkFallbackSsids:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->clear()V

    .line 501
    monitor-exit v0

    return-void

    :catchall_34
    move-exception p0

    monitor-exit v0
    :try_end_36
    .catchall {:try_start_3 .. :try_end_36} :catchall_34

    throw p0
.end method

.method public connectToFallbackSsid(Ljava/lang/String;)Z
    .registers 10

    .line 614
    const-string v0, "connectToFallbackSsid "

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 615
    :try_start_5
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mCurrentNetworkFallbackSsids:Ljava/util/Map;

    invoke-interface {v2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    const/4 v3, 0x0

    if-eqz v2, :cond_66

    .line 616
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_17

    goto :goto_66

    .line 623
    :cond_17
    iget-object v4, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mCurrentNetworkFallbackSsidIndex:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, p1, v5}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/4 v5, 0x1

    add-int/2addr v4, v5

    .line 624
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v6

    if-lt v4, v6, :cond_30

    move v4, v3

    .line 627
    :cond_30
    iget-object v6, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mCurrentNetworkFallbackSsidIndex:Ljava/util/Map;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v6, p1, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 628
    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/WifiSsid;

    .line 629
    const-string v6, "SupplicantStaIfaceHalAidlBase"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " at index "

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 630
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getCurrentNetworkLocalConfig(Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    invoke-direct {p0, p1, v0, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->connectToNetwork(Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiSsid;)Z

    if-eqz v4, :cond_62

    move v3, v5

    .line 631
    :cond_62
    monitor-exit v1

    return v3

    :catchall_64
    move-exception p0

    goto :goto_68

    .line 617
    :cond_66
    :goto_66
    monitor-exit v1

    return v3

    .line 632
    :goto_68
    monitor-exit v1
    :try_end_69
    .catchall {:try_start_5 .. :try_end_69} :catchall_64

    throw p0
.end method

.method public connectToNetwork(Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;)Z
    .registers 4

    const/4 v0, 0x0

    .line 586
    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->connectToNetwork(Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiSsid;)Z

    move-result p0

    return p0
.end method

.method public deregisterDeathHandler()Z
    .registers 4

    .line 360
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 361
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mDeathEventHandler:Lcom/android/server/wifi/WifiNative$SupplicantDeathEventHandler;

    if-nez v1, :cond_11

    .line 362
    const-string v1, "SupplicantStaIfaceHalAidlBase"

    const-string v2, "No Death handler present"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_17

    :cond_11
    :goto_11
    const/4 v1, 0x0

    .line 364
    iput-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mDeathEventHandler:Lcom/android/server/wifi/WifiNative$SupplicantDeathEventHandler;

    const/4 p0, 0x1

    .line 365
    monitor-exit v0

    return p0

    .line 366
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public disableCurrentNetwork(Ljava/lang/String;)Z
    .registers 6

    .line 860
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 861
    :try_start_3
    const-string v1, "disableCurrentNetwork"

    .line 862
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaNetworkAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;

    move-result-object v1

    if-nez v1, :cond_10

    const/4 p0, 0x0

    .line 864
    monitor-exit v0

    return p0

    :catchall_e
    move-exception p0

    goto :goto_27

    .line 866
    :cond_10
    const-string v2, "SupplicantStaIfaceHalAidlBase"

    const-string v3, "Remove fallback ssids to avoid endless loop"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 867
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mCurrentNetworkFallbackSsids:Ljava/util/Map;

    invoke-interface {v2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 868
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mCurrentNetworkFallbackSsidIndex:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 869
    invoke-virtual {v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->disable()Z

    move-result p0

    monitor-exit v0

    return p0

    .line 870
    :goto_27
    monitor-exit v0
    :try_end_28
    .catchall {:try_start_3 .. :try_end_28} :catchall_e

    throw p0
.end method

.method public disableMscs(Ljava/lang/String;)V
    .registers 3

    .line 3973
    iget-boolean v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mIsUsingMainlineSupplicant:Z

    if-nez v0, :cond_c

    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->isServiceVersionAtLeast(I)Z

    move-result v0

    if-nez v0, :cond_c

    goto :goto_25

    :cond_c
    const/4 v0, 0x0

    .line 3977
    iput-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLastMscsParams:Landroid/net/wifi/MscsParams;

    .line 3978
    const-string v0, "disableMscs"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object p1

    if-nez p1, :cond_18

    goto :goto_25

    .line 3983
    :cond_18
    :try_start_18
    invoke-interface {p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;->disableMscs()V
    :try_end_1b
    .catch Landroid/os/RemoteException; {:try_start_18 .. :try_end_1b} :catch_21
    .catch Landroid/os/ServiceSpecificException; {:try_start_18 .. :try_end_1b} :catch_1c

    return-void

    :catch_1c
    move-exception p1

    .line 3987
    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_25

    :catch_21
    move-exception p1

    .line 3985
    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    :goto_25
    return-void
.end method

.method public disconnect(Ljava/lang/String;)Z
    .registers 5

    .line 1437
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1439
    :try_start_3
    const-string v1, "disconnect"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    .line 1441
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_25

    .line 1444
    :cond_10
    :try_start_10
    invoke-interface {p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;->disconnect()V
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_13} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_13} :catch_16
    .catchall {:try_start_10 .. :try_end_13} :catchall_e

    const/4 p0, 0x1

    .line 1445
    :try_start_14
    monitor-exit v0

    return p0

    :catch_16
    move-exception p1

    .line 1449
    const-string v2, "disconnect"

    invoke-virtual {p0, p1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_23

    :catch_1d
    move-exception p1

    .line 1447
    const-string v2, "disconnect"

    invoke-virtual {p0, p1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1451
    :goto_23
    monitor-exit v0

    return v1

    .line 1452
    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_14 .. :try_end_26} :catchall_e

    throw p0
.end method

.method protected dscpPolicyToAidlQosPolicyStatusCode(I)B
    .registers 4

    if-eqz p1, :cond_24

    const/4 p0, 0x1

    if-eq p1, p0, :cond_23

    const/4 v0, 0x2

    if-eq p1, v0, :cond_22

    const/4 v0, 0x3

    if-eq p1, v0, :cond_22

    const/4 v0, 0x4

    if-eq p1, v0, :cond_24

    .line 2833
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid DSCP policy failure code received: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "SupplicantStaIfaceHalAidlBase"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return p0

    :cond_22
    return v0

    :cond_23
    return p0

    :cond_24
    const/4 p0, 0x0

    return p0
.end method

.method public dump(Ljava/io/PrintWriter;)V
    .registers 4

    .line 4406
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mISupplicant: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;

    if-eqz v1, :cond_d

    const/4 v1, 0x1

    goto :goto_e

    :cond_d
    const/4 v1, 0x0

    :goto_e
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4407
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ifaces: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mISupplicantStaIfaces:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method public enableAutoReconnect(Ljava/lang/String;Z)Z
    .registers 5

    .line 2287
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2289
    :try_start_3
    const-string v1, "enableAutoReconnect"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    .line 2291
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_25

    .line 2294
    :cond_10
    :try_start_10
    invoke-interface {p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;->enableAutoReconnect(Z)V
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_13} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_13} :catch_16
    .catchall {:try_start_10 .. :try_end_13} :catchall_e

    const/4 p0, 0x1

    .line 2295
    :try_start_14
    monitor-exit v0

    return p0

    :catch_16
    move-exception p1

    .line 2299
    const-string p2, "enableAutoReconnect"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_23

    :catch_1d
    move-exception p1

    .line 2297
    const-string p2, "enableAutoReconnect"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2301
    :goto_23
    monitor-exit v0

    return v1

    .line 2302
    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_14 .. :try_end_26} :catchall_e

    throw p0
.end method

.method public enableMscs(Landroid/net/wifi/MscsParams;Ljava/lang/String;)V
    .registers 5

    .line 3922
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3923
    :try_start_3
    iget-boolean v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mIsUsingMainlineSupplicant:Z

    if-nez v1, :cond_12

    const/4 v1, 0x3

    invoke-virtual {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->isServiceVersionAtLeast(I)Z

    move-result v1

    if-nez v1, :cond_12

    .line 3924
    monitor-exit v0

    return-void

    :catchall_10
    move-exception p0

    goto :goto_19

    .line 3926
    :cond_12
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->configureMscsInternal(Landroid/net/wifi/MscsParams;Ljava/lang/String;)V

    .line 3927
    iput-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLastMscsParams:Landroid/net/wifi/MscsParams;

    .line 3928
    monitor-exit v0

    return-void

    :goto_19
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_10

    throw p0
.end method

.method public enableVerboseLogging(ZZ)V
    .registers 4

    .line 285
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 286
    :try_start_3
    iput-boolean p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mVerboseLoggingEnabled:Z

    .line 287
    iput-boolean p2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mVerboseHalLoggingEnabled:Z

    .line 288
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->setLogLevel(Z)Z

    .line 289
    monitor-exit v0

    return-void

    :catchall_c
    move-exception p0

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw p0
.end method

.method public flushAllHlp(Ljava/lang/String;)Z
    .registers 5

    .line 2038
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2040
    :try_start_3
    const-string v1, "filsHlpFlushRequest"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    .line 2042
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_25

    .line 2045
    :cond_10
    :try_start_10
    invoke-interface {p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;->filsHlpFlushRequest()V
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_13} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_13} :catch_16
    .catchall {:try_start_10 .. :try_end_13} :catchall_e

    const/4 p0, 0x1

    .line 2046
    :try_start_14
    monitor-exit v0

    return p0

    :catch_16
    move-exception p1

    .line 2050
    const-string v2, "filsHlpFlushRequest"

    invoke-virtual {p0, p1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_23

    :catch_1d
    move-exception p1

    .line 2048
    const-string v2, "filsHlpFlushRequest"

    invoke-virtual {p0, p1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2052
    :goto_23
    monitor-exit v0

    return v1

    .line 2053
    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_14 .. :try_end_26} :catchall_e

    throw p0
.end method

.method protected frameworkToHalQosPolicyScsData(Landroid/net/wifi/QosPolicyParams;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyScsData;
    .registers 10

    .line 3000
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyScsData;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyScsData;-><init>()V

    .line 3001
    invoke-virtual {p1}, Landroid/net/wifi/QosPolicyParams;->getTranslatedPolicyId()I

    move-result v1

    int-to-byte v1, v1

    iput-byte v1, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyScsData;->policyId:B

    .line 3002
    invoke-virtual {p1}, Landroid/net/wifi/QosPolicyParams;->getUserPriority()I

    move-result v1

    int-to-byte v1, v1

    iput-byte v1, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyScsData;->userPriority:B

    .line 3003
    new-instance v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams;

    invoke-direct {v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams;-><init>()V

    const/4 v2, 0x0

    .line 3006
    new-array v3, v2, [B

    iput-object v3, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams;->srcIp:[B

    .line 3007
    new-array v3, v2, [B

    iput-object v3, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams;->dstIp:[B

    .line 3008
    new-instance v3, Lcom/android/wifi/x/android/hardware/wifi/supplicant/PortRange;

    invoke-direct {v3}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/PortRange;-><init>()V

    iput-object v3, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams;->dstPortRange:Lcom/android/wifi/x/android/hardware/wifi/supplicant/PortRange;

    .line 3009
    new-array v3, v2, [B

    iput-object v3, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams;->flowLabelIpv6:[B

    .line 3010
    const-string v3, ""

    iput-object v3, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams;->domainName:Ljava/lang/String;

    .line 3011
    invoke-virtual {p1}, Landroid/net/wifi/QosPolicyParams;->getIpVersion()I

    move-result v3

    const/4 v4, 0x4

    const/4 v5, 0x1

    if-ne v3, v4, :cond_3a

    move v3, v2

    goto :goto_3b

    :cond_3a
    move v3, v5

    .line 3012
    :goto_3b
    iput-byte v3, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams;->ipVersion:B

    .line 3014
    invoke-virtual {p1}, Landroid/net/wifi/QosPolicyParams;->getSourceAddress()Ljava/net/InetAddress;

    move-result-object v3

    if-eqz v3, :cond_4f

    .line 3016
    invoke-virtual {p1}, Landroid/net/wifi/QosPolicyParams;->getSourceAddress()Ljava/net/InetAddress;

    move-result-object v3

    invoke-virtual {v3}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object v3

    iput-object v3, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams;->srcIp:[B

    move v3, v5

    goto :goto_50

    :cond_4f
    move v3, v2

    .line 3018
    :goto_50
    invoke-virtual {p1}, Landroid/net/wifi/QosPolicyParams;->getDestinationAddress()Ljava/net/InetAddress;

    move-result-object v4

    if-eqz v4, :cond_62

    or-int/lit8 v3, v3, 0x2

    .line 3020
    invoke-virtual {p1}, Landroid/net/wifi/QosPolicyParams;->getDestinationAddress()Ljava/net/InetAddress;

    move-result-object v4

    invoke-virtual {v4}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object v4

    iput-object v4, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams;->dstIp:[B

    .line 3022
    :cond_62
    invoke-virtual {p1}, Landroid/net/wifi/QosPolicyParams;->getSourcePort()I

    move-result v4

    const/4 v6, -0x1

    if-eq v4, v6, :cond_71

    or-int/lit8 v3, v3, 0x4

    .line 3024
    invoke-virtual {p1}, Landroid/net/wifi/QosPolicyParams;->getSourcePort()I

    move-result v4

    iput v4, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams;->srcPort:I

    .line 3026
    :cond_71
    invoke-virtual {p1}, Landroid/net/wifi/QosPolicyParams;->getDestinationPortRange()[I

    move-result-object v4

    if-eqz v4, :cond_8d

    or-int/lit8 v3, v3, 0x8

    .line 3028
    iget-object v4, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams;->dstPortRange:Lcom/android/wifi/x/android/hardware/wifi/supplicant/PortRange;

    invoke-virtual {p1}, Landroid/net/wifi/QosPolicyParams;->getDestinationPortRange()[I

    move-result-object v7

    aget v2, v7, v2

    iput v2, v4, Lcom/android/wifi/x/android/hardware/wifi/supplicant/PortRange;->startPort:I

    .line 3029
    iget-object v2, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams;->dstPortRange:Lcom/android/wifi/x/android/hardware/wifi/supplicant/PortRange;

    invoke-virtual {p1}, Landroid/net/wifi/QosPolicyParams;->getDestinationPortRange()[I

    move-result-object v4

    aget v4, v4, v5

    iput v4, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/PortRange;->endPort:I

    .line 3031
    :cond_8d
    invoke-virtual {p1}, Landroid/net/wifi/QosPolicyParams;->getProtocol()I

    move-result v2

    if-eq v2, v6, :cond_9c

    or-int/lit8 v3, v3, 0x10

    .line 3033
    invoke-virtual {p1}, Landroid/net/wifi/QosPolicyParams;->getProtocol()I

    move-result v2

    int-to-byte v2, v2

    iput-byte v2, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams;->protocolNextHdr:B

    .line 3035
    :cond_9c
    invoke-virtual {p1}, Landroid/net/wifi/QosPolicyParams;->getDscp()I

    move-result v2

    if-eq v2, v6, :cond_ab

    or-int/lit16 v3, v3, 0x80

    .line 3037
    invoke-virtual {p1}, Landroid/net/wifi/QosPolicyParams;->getDscp()I

    move-result v2

    int-to-byte v2, v2

    iput-byte v2, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams;->dscp:B

    .line 3039
    :cond_ab
    invoke-virtual {p1}, Landroid/net/wifi/QosPolicyParams;->getFlowLabel()[B

    move-result-object v2

    if-eqz v2, :cond_b9

    or-int/lit8 v3, v3, 0x20

    .line 3041
    invoke-virtual {p1}, Landroid/net/wifi/QosPolicyParams;->getFlowLabel()[B

    move-result-object v2

    iput-object v2, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams;->flowLabelIpv6:[B

    .line 3043
    :cond_b9
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v2

    if-eqz v2, :cond_e4

    const/4 v2, 0x3

    invoke-virtual {p0, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->isServiceVersionAtLeast(I)Z

    move-result v2

    if-nez v2, :cond_ca

    iget-boolean p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mIsUsingMainlineSupplicant:Z

    if-eqz p0, :cond_e4

    .line 3044
    :cond_ca
    invoke-virtual {p1}, Landroid/net/wifi/QosPolicyParams;->getDirection()I

    move-result p0

    invoke-static {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->frameworkToHalPolicyDirection(I)B

    move-result p0

    iput-byte p0, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyScsData;->direction:B

    .line 3045
    invoke-virtual {p1}, Landroid/net/wifi/QosPolicyParams;->getQosCharacteristics()Landroid/net/wifi/QosCharacteristics;

    move-result-object p0

    if-eqz p0, :cond_e4

    .line 3047
    invoke-virtual {p1}, Landroid/net/wifi/QosPolicyParams;->getQosCharacteristics()Landroid/net/wifi/QosCharacteristics;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->frameworkToHalQosCharacteristics(Landroid/net/wifi/QosCharacteristics;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;

    move-result-object p0

    iput-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyScsData;->QosCharacteristics:Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;

    .line 3051
    :cond_e4
    iput v3, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams;->classifierParamMask:I

    .line 3052
    iput-object v1, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyScsData;->classifierParams:Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyClassifierParams;

    return-object v0
.end method

.method public generateDppBootstrapInfoForResponder(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/android/server/wifi/WifiNative$DppBootstrapQrCodeInfo;
    .registers 8

    .line 3379
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3381
    :try_start_3
    new-instance v1, Lcom/android/server/wifi/WifiNative$DppBootstrapQrCodeInfo;

    invoke-direct {v1}, Lcom/android/server/wifi/WifiNative$DppBootstrapQrCodeInfo;-><init>()V

    .line 3383
    const-string v2, "generateDppBootstrapInfoForResponder"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object p1

    if-nez p1, :cond_14

    .line 3385
    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_12

    return-object v1

    :catchall_12
    move-exception p0

    goto :goto_3f

    .line 3389
    :cond_14
    :try_start_14
    invoke-static {p2}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToByteArray(Ljava/lang/String;)[B

    move-result-object p2

    .line 3390
    invoke-direct {p0, p4}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->frameworkToAidlDppCurve(I)I

    move-result p4

    .line 3388
    invoke-interface {p1, p2, p3, p4}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;->generateDppBootstrapInfoForResponder([BLjava/lang/String;I)Lcom/android/wifi/x/android/hardware/wifi/supplicant/DppResponderBootstrapInfo;

    move-result-object p1

    .line 3391
    iget p2, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/DppResponderBootstrapInfo;->bootstrapId:I

    iput p2, v1, Lcom/android/server/wifi/WifiNative$DppBootstrapQrCodeInfo;->bootstrapId:I

    .line 3392
    iget p2, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/DppResponderBootstrapInfo;->listenChannel:I

    iput p2, v1, Lcom/android/server/wifi/WifiNative$DppBootstrapQrCodeInfo;->listenChannel:I

    .line 3393
    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/DppResponderBootstrapInfo;->uri:Ljava/lang/String;

    iput-object p1, v1, Lcom/android/server/wifi/WifiNative$DppBootstrapQrCodeInfo;->uri:Ljava/lang/String;
    :try_end_2c
    .catch Landroid/os/RemoteException; {:try_start_14 .. :try_end_2c} :catch_30
    .catch Landroid/os/ServiceSpecificException; {:try_start_14 .. :try_end_2c} :catch_2e
    .catchall {:try_start_14 .. :try_end_2c} :catchall_12

    .line 3394
    :try_start_2c
    monitor-exit v0

    return-object v1

    :catch_2e
    move-exception p1

    goto :goto_32

    :catch_30
    move-exception p1

    goto :goto_38

    .line 3398
    :goto_32
    const-string p2, "generateDppBootstrapInfoForResponder"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_3d

    .line 3396
    :goto_38
    const-string p2, "generateDppBootstrapInfoForResponder"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3400
    :goto_3d
    monitor-exit v0

    return-object v1

    .line 3401
    :goto_3f
    monitor-exit v0
    :try_end_40
    .catchall {:try_start_2c .. :try_end_40} :catchall_12

    throw p0
.end method

.method public generateSelfDppConfiguration(Ljava/lang/String;Ljava/lang/String;[B)Z
    .registers 6

    .line 3825
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3827
    :try_start_3
    const-string v1, "generateSelfDppConfiguration"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    .line 3829
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_2b

    .line 3833
    :cond_10
    :try_start_10
    invoke-static {p2}, Lcom/android/server/wifi/util/NativeUtil;->removeEnclosingQuotes(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 3832
    invoke-interface {p1, p2, p3}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;->generateSelfDppConfiguration(Ljava/lang/String;[B)V
    :try_end_17
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_17} :catch_1c
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_17} :catch_1a
    .catchall {:try_start_10 .. :try_end_17} :catchall_e

    const/4 p0, 0x1

    .line 3834
    :try_start_18
    monitor-exit v0

    return p0

    :catch_1a
    move-exception p1

    goto :goto_1e

    :catch_1c
    move-exception p1

    goto :goto_24

    .line 3838
    :goto_1e
    const-string p2, "generateSelfDppConfiguration"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_29

    .line 3836
    :goto_24
    const-string p2, "generateSelfDppConfiguration"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3840
    :goto_29
    monitor-exit v0

    return v1

    .line 3841
    :goto_2b
    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_18 .. :try_end_2c} :catchall_e

    throw p0
.end method

.method public getAdvancedCapabilities(Ljava/lang/String;)Ljava/util/BitSet;
    .registers 7

    .line 2522
    const-string v0, "getAdvancedCapabilities: Capability flags = "

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 2524
    :try_start_5
    new-instance v2, Ljava/util/BitSet;

    invoke-direct {v2}, Ljava/util/BitSet;-><init>()V

    .line 2525
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getKeyMgmtCapabilities(Ljava/lang/String;)I

    move-result p1

    const/16 v3, 0x30

    .line 2527
    invoke-virtual {v2, v3}, Ljava/util/BitSet;->set(I)V

    const/16 v3, 0x33

    .line 2528
    invoke-virtual {v2, v3}, Ljava/util/BitSet;->set(I)V

    .line 2529
    iget-boolean v3, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mVerboseLoggingEnabled:Z

    if-eqz v3, :cond_2e

    .line 2530
    const-string v3, "SupplicantStaIfaceHalAidlBase"

    const-string v4, "getAdvancedCapabilities: Passpoint T&C supported"

    invoke-static {v3, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 2531
    const-string v3, "SupplicantStaIfaceHalAidlBase"

    const-string v4, "getAdvancedCapabilities: RFC 7542 decorated identity supported"

    invoke-static {v3, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2e

    :catchall_2b
    move-exception p0

    goto/16 :goto_e2

    :cond_2e
    :goto_2e
    and-int/lit16 v3, p1, 0x400

    if-eqz v3, :cond_42

    const/16 v3, 0x1b

    .line 2535
    invoke-virtual {v2, v3}, Ljava/util/BitSet;->set(I)V

    .line 2537
    iget-boolean v3, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mVerboseLoggingEnabled:Z

    if-eqz v3, :cond_42

    .line 2538
    const-string v3, "SupplicantStaIfaceHalAidlBase"

    const-string v4, "getAdvancedCapabilities: SAE supported"

    invoke-static {v3, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_42
    const/high16 v3, 0x20000

    and-int/2addr v3, p1

    if-eqz v3, :cond_57

    const/16 v3, 0x1c

    .line 2543
    invoke-virtual {v2, v3}, Ljava/util/BitSet;->set(I)V

    .line 2545
    iget-boolean v3, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mVerboseLoggingEnabled:Z

    if-eqz v3, :cond_57

    .line 2546
    const-string v3, "SupplicantStaIfaceHalAidlBase"

    const-string v4, "getAdvancedCapabilities: SUITE_B supported"

    invoke-static {v3, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_57
    const/high16 v3, 0x400000

    and-int/2addr v3, p1

    if-eqz v3, :cond_6c

    const/16 v3, 0x1d

    .line 2551
    invoke-virtual {v2, v3}, Ljava/util/BitSet;->set(I)V

    .line 2553
    iget-boolean v3, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mVerboseLoggingEnabled:Z

    if-eqz v3, :cond_6c

    .line 2554
    const-string v3, "SupplicantStaIfaceHalAidlBase"

    const-string v4, "getAdvancedCapabilities: OWE supported"

    invoke-static {v3, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6c
    const/high16 v3, 0x800000

    and-int/2addr v3, p1

    if-eqz v3, :cond_8d

    const/16 v3, 0x1f

    .line 2559
    invoke-virtual {v2, v3}, Ljava/util/BitSet;->set(I)V

    const/16 v3, 0x2f

    .line 2560
    invoke-virtual {v2, v3}, Ljava/util/BitSet;->set(I)V

    .line 2562
    iget-boolean v3, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mVerboseLoggingEnabled:Z

    if-eqz v3, :cond_8d

    .line 2563
    const-string v3, "SupplicantStaIfaceHalAidlBase"

    const-string v4, "getAdvancedCapabilities: DPP supported"

    invoke-static {v3, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 2564
    const-string v3, "SupplicantStaIfaceHalAidlBase"

    const-string v4, "getAdvancedCapabilities: DPP ENROLLEE RESPONDER supported"

    invoke-static {v3, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_8d
    and-int/lit16 v3, p1, 0x1000

    if-eqz v3, :cond_a1

    const/16 v3, 0x25

    .line 2569
    invoke-virtual {v2, v3}, Ljava/util/BitSet;->set(I)V

    .line 2571
    iget-boolean v3, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mVerboseLoggingEnabled:Z

    if-eqz v3, :cond_a1

    .line 2572
    const-string v3, "SupplicantStaIfaceHalAidlBase"

    const-string v4, "getAdvancedCapabilities: WAPI supported"

    invoke-static {v3, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_a1
    const/high16 v3, 0x40000

    and-int/2addr v3, p1

    if-eqz v3, :cond_b6

    const/16 v3, 0x26

    .line 2577
    invoke-virtual {v2, v3}, Ljava/util/BitSet;->set(I)V

    .line 2579
    iget-boolean v3, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mVerboseLoggingEnabled:Z

    if-eqz v3, :cond_b6

    .line 2580
    const-string v3, "SupplicantStaIfaceHalAidlBase"

    const-string v4, "getAdvancedCapabilities: FILS_SHA256 supported"

    invoke-static {v3, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_b6
    const/high16 v3, 0x80000

    and-int/2addr v3, p1

    if-eqz v3, :cond_cb

    const/16 v3, 0x27

    .line 2585
    invoke-virtual {v2, v3}, Ljava/util/BitSet;->set(I)V

    .line 2587
    iget-boolean v3, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mVerboseLoggingEnabled:Z

    if-eqz v3, :cond_cb

    .line 2588
    const-string v3, "SupplicantStaIfaceHalAidlBase"

    const-string v4, "getAdvancedCapabilities: FILS_SHA384 supported"

    invoke-static {v3, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 2592
    :cond_cb
    iget-boolean p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_e0

    .line 2593
    const-string p0, "SupplicantStaIfaceHalAidlBase"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 2596
    :cond_e0
    monitor-exit v1

    return-object v2

    .line 2597
    :goto_e2
    monitor-exit v1
    :try_end_e3
    .catchall {:try_start_5 .. :try_end_e3} :catchall_2b

    throw p0
.end method

.method public getConnectionCapabilities(Ljava/lang/String;)Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;
    .registers 6

    .line 3103
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3105
    :try_start_3
    new-instance v1, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;

    invoke-direct {v1}, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;-><init>()V

    .line 3106
    const-string v2, "getConnectionCapabilities"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object p1

    if-nez p1, :cond_14

    .line 3108
    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_12

    return-object v1

    :catchall_12
    move-exception p0

    goto :goto_67

    .line 3111
    :cond_14
    :try_start_14
    invoke-interface {p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;->getConnectionCapabilities()Lcom/android/wifi/x/android/hardware/wifi/supplicant/ConnectionCapabilities;

    move-result-object p1

    .line 3112
    iget v2, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ConnectionCapabilities;->technology:I

    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getWifiStandard(I)I

    move-result v2

    iput v2, v1, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;->wifiStandard:I

    .line 3113
    iget v2, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ConnectionCapabilities;->channelBandwidth:I

    invoke-direct {p0, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getChannelBandwidth(I)I

    move-result v2

    iput v2, v1, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;->channelBandwidth:I

    .line 3114
    iget v2, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ConnectionCapabilities;->legacyMode:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_2f

    const/4 v2, 0x1

    goto :goto_30

    :cond_2f
    const/4 v2, 0x0

    :goto_30
    iput-boolean v2, v1, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;->is11bMode:Z

    .line 3115
    iget v2, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ConnectionCapabilities;->maxNumberTxSpatialStreams:I

    iput v2, v1, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;->maxNumberTxSpatialStreams:I

    .line 3116
    iget v2, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ConnectionCapabilities;->maxNumberRxSpatialStreams:I

    iput v2, v1, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;->maxNumberRxSpatialStreams:I

    .line 3117
    iget-boolean v2, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ConnectionCapabilities;->apTidToLinkMapNegotiationSupported:Z

    iput-boolean v2, v1, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;->apTidToLinkMapNegotiationSupported:Z

    .line 3118
    iget-boolean v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mIsUsingMainlineSupplicant:Z

    if-nez v2, :cond_4e

    const/4 v2, 0x3

    invoke-virtual {p0, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->isServiceVersionAtLeast(I)Z

    move-result v2

    if-eqz v2, :cond_58

    goto :goto_4e

    :catch_4a
    move-exception p1

    goto :goto_5a

    :catch_4c
    move-exception p1

    goto :goto_60

    :cond_4e
    :goto_4e
    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ConnectionCapabilities;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    if-eqz p1, :cond_58

    .line 3120
    invoke-static {p1}, Lcom/android/server/wifi/util/HalAidlUtil;->halToFrameworkOuiKeyedDataList([Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;)Ljava/util/List;

    move-result-object p1

    iput-object p1, v1, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;->vendorData:Ljava/util/List;
    :try_end_58
    .catch Landroid/os/RemoteException; {:try_start_14 .. :try_end_58} :catch_4c
    .catch Landroid/os/ServiceSpecificException; {:try_start_14 .. :try_end_58} :catch_4a
    .catchall {:try_start_14 .. :try_end_58} :catchall_12

    .line 3122
    :cond_58
    :try_start_58
    monitor-exit v0

    return-object v1

    .line 3126
    :goto_5a
    const-string v2, "getConnectionCapabilities"

    invoke-virtual {p0, p1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_65

    .line 3124
    :goto_60
    const-string v2, "getConnectionCapabilities"

    invoke-virtual {p0, p1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3128
    :goto_65
    monitor-exit v0

    return-object v1

    .line 3129
    :goto_67
    monitor-exit v0
    :try_end_68
    .catchall {:try_start_58 .. :try_end_68} :catchall_12

    throw p0
.end method

.method public getConnectionMloLinksInfo(Ljava/lang/String;)Lcom/android/server/wifi/WifiNative$ConnectionMloLinksInfo;
    .registers 19

    move-object/from16 v1, p0

    .line 3185
    iget-object v2, v1, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 3187
    :try_start_5
    const-string v0, "getConnectionMloLinksInfo"

    move-object/from16 v3, p1

    invoke-direct {v1, v3, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object v0

    const/4 v3, 0x0

    if-nez v0, :cond_15

    .line 3189
    monitor-exit v2
    :try_end_11
    .catchall {:try_start_5 .. :try_end_11} :catchall_12

    return-object v3

    :catchall_12
    move-exception v0

    goto/16 :goto_d3

    .line 3192
    :cond_15
    :try_start_15
    invoke-interface {v0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;->getConnectionMloLinksInfo()Lcom/android/wifi/x/android/hardware/wifi/supplicant/MloLinksInfo;

    move-result-object v0
    :try_end_19
    .catch Landroid/os/RemoteException; {:try_start_15 .. :try_end_19} :catch_36
    .catch Landroid/os/ServiceSpecificException; {:try_start_15 .. :try_end_19} :catch_31
    .catch Ljava/lang/IllegalArgumentException; {:try_start_15 .. :try_end_19} :catch_2d
    .catchall {:try_start_15 .. :try_end_19} :catchall_12

    if-nez v0, :cond_1d

    .line 3194
    :try_start_1b
    monitor-exit v2
    :try_end_1c
    .catchall {:try_start_1b .. :try_end_1c} :catchall_12

    return-object v3

    .line 3197
    :cond_1d
    :try_start_1d
    new-instance v4, Lcom/android/server/wifi/WifiNative$ConnectionMloLinksInfo;

    invoke-direct {v4}, Lcom/android/server/wifi/WifiNative$ConnectionMloLinksInfo;-><init>()V

    .line 3201
    iget-object v5, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/MloLinksInfo;->apMldMacAddress:[B

    if-eqz v5, :cond_3b

    .line 3202
    invoke-static {v5}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object v5

    iput-object v5, v4, Lcom/android/server/wifi/WifiNative$ConnectionMloLinksInfo;->apMldMacAddress:Landroid/net/MacAddress;

    goto :goto_3b

    :catch_2d
    move-object/from16 p1, v3

    goto/16 :goto_bd

    :catch_31
    move-exception v0

    move-object/from16 p1, v3

    goto/16 :goto_c6

    :catch_36
    move-exception v0

    move-object/from16 p1, v3

    goto/16 :goto_cc

    .line 3204
    :cond_3b
    :goto_3b
    iget v5, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/MloLinksInfo;->apMloLinkId:I

    iput v5, v4, Lcom/android/server/wifi/WifiNative$ConnectionMloLinksInfo;->apMloLinkId:I

    .line 3205
    iget-object v5, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/MloLinksInfo;->links:[Lcom/android/wifi/x/android/hardware/wifi/supplicant/MloLink;

    array-length v5, v5

    new-array v5, v5, [Lcom/android/server/wifi/WifiNative$ConnectionMloLink;

    iput-object v5, v4, Lcom/android/server/wifi/WifiNative$ConnectionMloLinksInfo;->links:[Lcom/android/server/wifi/WifiNative$ConnectionMloLink;

    const/4 v5, 0x0

    .line 3207
    :goto_47
    iget-object v6, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/MloLinksInfo;->links:[Lcom/android/wifi/x/android/hardware/wifi/supplicant/MloLink;

    array-length v6, v6

    if-ge v5, v6, :cond_bb

    const/4 v6, 0x5

    .line 3208
    invoke-virtual {v1, v6}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->isServiceVersionAtLeast(I)Z

    move-result v7

    const/4 v8, -0x1

    if-eqz v7, :cond_5c

    .line 3209
    iget-object v7, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/MloLinksInfo;->links:[Lcom/android/wifi/x/android/hardware/wifi/supplicant/MloLink;

    aget-object v7, v7, v5

    iget v7, v7, Lcom/android/wifi/x/android/hardware/wifi/supplicant/MloLink;->channelBandwidth:I

    move v13, v7

    goto :goto_5d

    :cond_5c
    move v13, v8

    .line 3210
    :goto_5d
    invoke-virtual {v1, v6}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->isServiceVersionAtLeast(I)Z

    move-result v7

    if-eqz v7, :cond_6b

    .line 3211
    iget-object v7, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/MloLinksInfo;->links:[Lcom/android/wifi/x/android/hardware/wifi/supplicant/MloLink;

    aget-object v7, v7, v5

    iget v7, v7, Lcom/android/wifi/x/android/hardware/wifi/supplicant/MloLink;->maxNumberTxSpatialStreams:I

    move v14, v7

    goto :goto_6c

    :cond_6b
    move v14, v8

    .line 3212
    :goto_6c
    invoke-virtual {v1, v6}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->isServiceVersionAtLeast(I)Z

    move-result v6

    if-eqz v6, :cond_78

    .line 3213
    iget-object v6, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/MloLinksInfo;->links:[Lcom/android/wifi/x/android/hardware/wifi/supplicant/MloLink;

    aget-object v6, v6, v5

    iget v8, v6, Lcom/android/wifi/x/android/hardware/wifi/supplicant/MloLink;->maxNumberRxSpatialStreams:I

    :cond_78
    move v15, v8

    .line 3215
    iget-object v6, v4, Lcom/android/server/wifi/WifiNative$ConnectionMloLinksInfo;->links:[Lcom/android/server/wifi/WifiNative$ConnectionMloLink;

    move-object v7, v6

    new-instance v6, Lcom/android/server/wifi/WifiNative$ConnectionMloLink;

    iget-object v8, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/MloLinksInfo;->links:[Lcom/android/wifi/x/android/hardware/wifi/supplicant/MloLink;

    aget-object v8, v8, v5

    move-object v9, v7

    iget-byte v7, v8, Lcom/android/wifi/x/android/hardware/wifi/supplicant/MloLink;->linkId:B

    iget-object v8, v8, Lcom/android/wifi/x/android/hardware/wifi/supplicant/MloLink;->staLinkMacAddress:[B

    .line 3217
    invoke-static {v8}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object v8

    .line 3218
    iget-object v10, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/MloLinksInfo;->links:[Lcom/android/wifi/x/android/hardware/wifi/supplicant/MloLink;

    aget-object v10, v10, v5

    iget-object v10, v10, Lcom/android/wifi/x/android/hardware/wifi/supplicant/MloLink;->apLinkMacAddress:[B

    if-eqz v10, :cond_98

    invoke-static {v10}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object v10

    goto :goto_99

    :cond_98
    move-object v10, v3

    .line 3219
    :goto_99
    iget-object v11, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/MloLinksInfo;->links:[Lcom/android/wifi/x/android/hardware/wifi/supplicant/MloLink;

    aget-object v11, v11, v5

    move-object v12, v9

    move-object v9, v10

    iget-byte v10, v11, Lcom/android/wifi/x/android/hardware/wifi/supplicant/MloLink;->tidsUplinkMap:B
    :try_end_a1
    .catch Landroid/os/RemoteException; {:try_start_1d .. :try_end_a1} :catch_36
    .catch Landroid/os/ServiceSpecificException; {:try_start_1d .. :try_end_a1} :catch_31
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1d .. :try_end_a1} :catch_2d
    .catchall {:try_start_1d .. :try_end_a1} :catchall_12

    move-object/from16 p1, v3

    :try_start_a3
    iget-byte v3, v11, Lcom/android/wifi/x/android/hardware/wifi/supplicant/MloLink;->tidsDownlinkMap:B

    iget v11, v11, Lcom/android/wifi/x/android/hardware/wifi/supplicant/MloLink;->frequencyMHz:I

    move/from16 v16, v11

    move v11, v3

    move-object v3, v12

    move/from16 v12, v16

    invoke-direct/range {v6 .. v15}, Lcom/android/server/wifi/WifiNative$ConnectionMloLink;-><init>(ILandroid/net/MacAddress;Landroid/net/MacAddress;BBIIII)V

    aput-object v6, v3, v5
    :try_end_b2
    .catch Landroid/os/RemoteException; {:try_start_a3 .. :try_end_b2} :catch_b9
    .catch Landroid/os/ServiceSpecificException; {:try_start_a3 .. :try_end_b2} :catch_b7
    .catch Ljava/lang/IllegalArgumentException; {:try_start_a3 .. :try_end_b2} :catch_bd
    .catchall {:try_start_a3 .. :try_end_b2} :catchall_12

    add-int/lit8 v5, v5, 0x1

    move-object/from16 v3, p1

    goto :goto_47

    :catch_b7
    move-exception v0

    goto :goto_c6

    :catch_b9
    move-exception v0

    goto :goto_cc

    .line 3224
    :cond_bb
    :try_start_bb
    monitor-exit v2

    return-object v4

    .line 3230
    :catch_bd
    :goto_bd
    const-string v0, "SupplicantStaIfaceHalAidlBase"

    const-string v1, "Invalid STA Mac Address received from HAL"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3231
    monitor-exit v2

    return-object p1

    .line 3228
    :goto_c6
    const-string v3, "getConnectionMloLinksInfo"

    invoke-virtual {v1, v0, v3}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_d1

    .line 3226
    :goto_cc
    const-string v3, "getConnectionMloLinksInfo"

    invoke-virtual {v1, v0, v3}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3234
    :goto_d1
    monitor-exit v2

    return-object p1

    .line 3235
    :goto_d3
    monitor-exit v2
    :try_end_d4
    .catchall {:try_start_bb .. :try_end_d4} :catchall_12

    throw v0
.end method

.method public getCurrentNetworkEapAnonymousIdentity(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 916
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 917
    :try_start_3
    const-string v1, "getCurrentNetworkEapAnonymousIdentity"

    .line 918
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaNetworkAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;

    move-result-object p0

    if-nez p0, :cond_10

    const/4 p0, 0x0

    .line 921
    monitor-exit v0

    return-object p0

    :catchall_e
    move-exception p0

    goto :goto_16

    .line 923
    :cond_10
    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->fetchEapAnonymousIdentity()Ljava/lang/String;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 924
    :goto_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_e

    throw p0
.end method

.method protected getCurrentNetworkId(Ljava/lang/String;)I
    .registers 3

    .line 299
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 300
    :try_start_3
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getCurrentNetworkLocalConfig(Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    if-nez p0, :cond_e

    const/4 p0, -0x1

    .line 302
    monitor-exit v0

    return p0

    :catchall_c
    move-exception p0

    goto :goto_12

    .line 304
    :cond_e
    iget p0, p0, Landroid/net/wifi/WifiConfiguration;->networkId:I

    monitor-exit v0

    return p0

    .line 305
    :goto_12
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_c

    throw p0
.end method

.method protected getCurrentNetworkLocalConfig(Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;
    .registers 3

    .line 533
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 534
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mCurrentNetworkLocalConfigs:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/wifi/WifiConfiguration;

    monitor-exit v0

    return-object p0

    :catchall_d
    move-exception p0

    .line 535
    monitor-exit v0
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_d

    throw p0
.end method

.method public getCurrentNetworkSecurityParams(Ljava/lang/String;)Landroid/net/wifi/SecurityParams;
    .registers 2

    .line 3662
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getCurrentNetworkLocalConfig(Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    if-nez p0, :cond_8

    const/4 p0, 0x0

    return-object p0

    .line 3668
    :cond_8
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getCandidateSecurityParams()Landroid/net/wifi/SecurityParams;

    move-result-object p0

    return-object p0
.end method

.method protected abstract getCurrentServiceBinderMockable()Landroid/os/IBinder;
.end method

.method protected getDppCallback()Lcom/android/server/wifi/WifiNative$DppEventCallback;
    .registers 2

    .line 3466
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3467
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mDppCallback:Lcom/android/server/wifi/WifiNative$DppEventCallback;

    monitor-exit v0

    return-object p0

    :catchall_7
    move-exception p0

    .line 3468
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method public getMacAddress(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 1732
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1734
    :try_start_3
    const-string v1, "getMacAddress"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    .line 1736
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return-object v1

    :catchall_e
    move-exception p0

    goto :goto_35

    .line 1739
    :cond_10
    :try_start_10
    invoke-interface {p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;->getMacAddress()[B

    move-result-object p1

    .line 1740
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->macAddressFromByteArray([B)Ljava/lang/String;

    move-result-object p0
    :try_end_18
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_18} :catch_1e
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_18} :catch_1c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_10 .. :try_end_18} :catch_1a
    .catchall {:try_start_10 .. :try_end_18} :catchall_e

    :try_start_18
    monitor-exit v0

    return-object p0

    :catch_1a
    move-exception p0

    goto :goto_20

    :catch_1c
    move-exception p1

    goto :goto_28

    :catch_1e
    move-exception p1

    goto :goto_2e

    .line 1746
    :goto_20
    const-string p1, "SupplicantStaIfaceHalAidlBase"

    const-string v2, "Invalid MAC address value"

    invoke-static {p1, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_33

    .line 1744
    :goto_28
    const-string v2, "getMacAddress"

    invoke-virtual {p0, p1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_33

    .line 1742
    :goto_2e
    const-string v2, "getMacAddress"

    invoke-virtual {p0, p1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1748
    :goto_33
    monitor-exit v0

    return-object v1

    .line 1749
    :goto_35
    monitor-exit v0
    :try_end_36
    .catchall {:try_start_18 .. :try_end_36} :catchall_e

    throw p0
.end method

.method protected getQosScsResponseCallback()Lcom/android/server/wifi/SupplicantStaIfaceHal$QosScsResponseCallback;
    .registers 1

    .line 3812
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mQosScsResponseCallback:Lcom/android/server/wifi/SupplicantStaIfaceHal$QosScsResponseCallback;

    return-object p0
.end method

.method public getSignalPollResults(Ljava/lang/String;)Lcom/android/server/wifi/WifiSignalPollResults;
    .registers 12

    .line 3140
    iget-boolean v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mIsUsingMainlineSupplicant:Z

    const/4 v1, 0x0

    if-nez v0, :cond_d

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->isServiceVersionAtLeast(I)Z

    move-result v0

    if-nez v0, :cond_d

    return-object v1

    .line 3141
    :cond_d
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 3144
    :try_start_10
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getMockWifiServiceUtil()Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;

    move-result-object v0

    if-eqz v0, :cond_39

    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 3145
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getMockWifiServiceUtil()Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;

    move-result-object v0

    const-string v3, "ISupplicantStaIface#getSignalPollResults"

    const/4 v4, 0x1

    invoke-virtual {v0, v4, v3}, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->isMethodConfigured(ILjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_39

    .line 3149
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getMockWifiServiceUtil()Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->getMockSupplicantManager()Lcom/android/server/wifi/mockwifi/MockSupplicantManager;

    move-result-object v0

    .line 3150
    invoke-virtual {v0, p1}, Lcom/android/server/wifi/mockwifi/MockSupplicantManager;->getMockSupplicantStaIface(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object p1

    goto :goto_3f

    :catchall_36
    move-exception v0

    move-object p0, v0

    goto :goto_80

    .line 3152
    :cond_39
    const-string v0, "getSignalPollResult"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object p1

    :goto_3f
    if-nez p1, :cond_43

    .line 3155
    monitor-exit v2
    :try_end_42
    .catchall {:try_start_10 .. :try_end_42} :catchall_36

    return-object v1

    .line 3158
    :cond_43
    :try_start_43
    invoke-interface {p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;->getSignalPollResults()[Lcom/android/wifi/x/android/hardware/wifi/supplicant/SignalPollResult;

    move-result-object p1
    :try_end_47
    .catch Landroid/os/RemoteException; {:try_start_43 .. :try_end_47} :catch_6e
    .catch Landroid/os/ServiceSpecificException; {:try_start_43 .. :try_end_47} :catch_6b
    .catchall {:try_start_43 .. :try_end_47} :catchall_36

    if-nez p1, :cond_4b

    .line 3160
    :try_start_49
    monitor-exit v2
    :try_end_4a
    .catchall {:try_start_49 .. :try_end_4a} :catchall_36

    return-object v1

    .line 3162
    :cond_4b
    :try_start_4b
    new-instance v3, Lcom/android/server/wifi/WifiSignalPollResults;

    invoke-direct {v3}, Lcom/android/server/wifi/WifiSignalPollResults;-><init>()V

    .line 3164
    array-length v0, p1

    const/4 v4, 0x0

    move v9, v4

    :goto_53
    if-ge v9, v0, :cond_71

    aget-object v4, p1, v9

    move-object v5, v4

    .line 3165
    iget v4, v5, Lcom/android/wifi/x/android/hardware/wifi/supplicant/SignalPollResult;->linkId:I

    move-object v6, v5

    iget v5, v6, Lcom/android/wifi/x/android/hardware/wifi/supplicant/SignalPollResult;->currentRssiDbm:I

    move-object v7, v6

    iget v6, v7, Lcom/android/wifi/x/android/hardware/wifi/supplicant/SignalPollResult;->txBitrateMbps:I

    move-object v8, v7

    iget v7, v8, Lcom/android/wifi/x/android/hardware/wifi/supplicant/SignalPollResult;->rxBitrateMbps:I

    iget v8, v8, Lcom/android/wifi/x/android/hardware/wifi/supplicant/SignalPollResult;->frequencyMhz:I

    invoke-virtual/range {v3 .. v8}, Lcom/android/server/wifi/WifiSignalPollResults;->addEntry(IIIII)V
    :try_end_68
    .catch Landroid/os/RemoteException; {:try_start_4b .. :try_end_68} :catch_6e
    .catch Landroid/os/ServiceSpecificException; {:try_start_4b .. :try_end_68} :catch_6b
    .catchall {:try_start_4b .. :try_end_68} :catchall_36

    add-int/lit8 v9, v9, 0x1

    goto :goto_53

    :catch_6b
    move-exception v0

    move-object p1, v0

    goto :goto_73

    :catch_6e
    move-exception v0

    move-object p1, v0

    goto :goto_79

    .line 3168
    :cond_71
    :try_start_71
    monitor-exit v2

    return-object v3

    .line 3172
    :goto_73
    const-string v0, "getSignalPollResult"

    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_7e

    .line 3170
    :goto_79
    const-string v0, "getSignalPollResult"

    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3174
    :goto_7e
    monitor-exit v2

    return-object v1

    .line 3175
    :goto_80
    monitor-exit v2
    :try_end_81
    .catchall {:try_start_71 .. :try_end_81} :catchall_36

    throw p0
.end method

.method protected getStaNetworkHalMockable(Ljava/lang/String;Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;)Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;
    .registers 14

    .line 1104
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1105
    :try_start_3
    new-instance v2, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;

    iget v3, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mServiceVersion:I

    iget-object v6, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mContext:Landroid/content/Context;

    iget-object v7, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object v8, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 1109
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getAdvancedCapabilities(Ljava/lang/String;)Ljava/util/BitSet;

    move-result-object v9

    .line 1110
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getWpaDriverFeatureSet(Ljava/lang/String;)Ljava/util/BitSet;

    move-result-object v10

    move-object v5, p1

    move-object v4, p2

    invoke-direct/range {v2 .. v10}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;-><init>(ILcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetwork;Ljava/lang/String;Landroid/content/Context;Lcom/android/server/wifi/WifiMonitor;Lcom/android/server/wifi/WifiGlobals;Ljava/util/BitSet;Ljava/util/BitSet;)V

    .line 1112
    iget-boolean p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mVerboseLoggingEnabled:Z

    iget-boolean p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mVerboseHalLoggingEnabled:Z

    invoke-virtual {v2, p1, p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->enableVerboseLogging(ZZ)V

    .line 1115
    monitor-exit v1

    return-object v2

    :catchall_23
    move-exception v0

    move-object p0, v0

    .line 1116
    monitor-exit v1
    :try_end_26
    .catchall {:try_start_3 .. :try_end_26} :catchall_23

    throw p0
.end method

.method public getUsdCapabilities(Ljava/lang/String;)Lcom/android/server/wifi/SupplicantStaIfaceHal$UsdCapabilitiesInternal;
    .registers 15

    .line 4091
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 4092
    :try_start_3
    iget-boolean v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mIsUsingMainlineSupplicant:Z

    const/4 v2, 0x0

    if-nez v0, :cond_14

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->isServiceVersionAtLeast(I)Z

    move-result v0

    if-nez v0, :cond_14

    .line 4093
    monitor-exit v1

    return-object v2

    :catchall_11
    move-exception v0

    move-object p0, v0

    goto :goto_48

    .line 4095
    :cond_14
    const-string v3, "getUsdCapabilities"

    .line 4096
    invoke-direct {p0, p1, v3}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object p1

    if-nez p1, :cond_1e

    .line 4098
    monitor-exit v1
    :try_end_1d
    .catchall {:try_start_3 .. :try_end_1d} :catchall_11

    return-object v2

    .line 4101
    :cond_1e
    :try_start_1e
    invoke-interface {p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;->getUsdCapabilities()Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdCapabilities;

    move-result-object p1

    .line 4102
    new-instance v4, Lcom/android/server/wifi/SupplicantStaIfaceHal$UsdCapabilitiesInternal;

    iget-boolean v5, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdCapabilities;->isUsdPublisherSupported:Z

    iget-boolean v6, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdCapabilities;->isUsdSubscriberSupported:Z

    iget v7, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdCapabilities;->maxLocalSsiLengthBytes:I

    iget v8, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdCapabilities;->maxServiceNameLengthBytes:I

    iget v9, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdCapabilities;->maxMatchFilterLengthBytes:I

    iget v10, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdCapabilities;->maxNumPublishSessions:I

    iget v11, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdCapabilities;->maxNumSubscribeSessions:I

    iget-boolean v12, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdCapabilities;->isProximityRangingSupported:Z

    invoke-direct/range {v4 .. v12}, Lcom/android/server/wifi/SupplicantStaIfaceHal$UsdCapabilitiesInternal;-><init>(ZZIIIIIZ)V
    :try_end_37
    .catch Landroid/os/RemoteException; {:try_start_1e .. :try_end_37} :catch_3c
    .catch Landroid/os/ServiceSpecificException; {:try_start_1e .. :try_end_37} :catch_39
    .catchall {:try_start_1e .. :try_end_37} :catchall_11

    :try_start_37
    monitor-exit v1

    return-object v4

    :catch_39
    move-exception v0

    move-object p1, v0

    goto :goto_3f

    :catch_3c
    move-exception v0

    move-object p1, v0

    goto :goto_43

    .line 4114
    :goto_3f
    invoke-virtual {p0, p1, v3}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_46

    .line 4112
    :goto_43
    invoke-virtual {p0, p1, v3}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 4116
    :goto_46
    monitor-exit v1

    return-object v2

    .line 4117
    :goto_48
    monitor-exit v1
    :try_end_49
    .catchall {:try_start_37 .. :try_end_49} :catchall_11

    throw p0
.end method

.method public getUsdEventsCallback()Lcom/android/server/wifi/usd/UsdNativeManager$UsdEventsCallback;
    .registers 1

    .line 4397
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mUsdEventsCallback:Lcom/android/server/wifi/usd/UsdNativeManager$UsdEventsCallback;

    return-object p0
.end method

.method public getWpaDriverFeatureSet(Ljava/lang/String;)Ljava/util/BitSet;
    .registers 6

    .line 2648
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2650
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getWpaDriverCapabilities(Ljava/lang/String;)I

    move-result p1

    .line 2651
    new-instance v1, Ljava/util/BitSet;

    invoke-direct {v1}, Ljava/util/BitSet;-><init>()V

    and-int/lit8 v2, p1, 0x1

    if-eqz v2, :cond_37

    const/16 v2, 0x23

    .line 2654
    invoke-virtual {v1, v2}, Ljava/util/BitSet;->set(I)V

    .line 2655
    iget-boolean v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mVerboseLoggingEnabled:Z

    if-eqz v2, :cond_23

    .line 2656
    const-string v2, "SupplicantStaIfaceHalAidlBase"

    const-string v3, "getWpaDriverFeatureSet: MBO supported"

    invoke-static {v2, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_23

    :catchall_21
    move-exception p0

    goto :goto_7c

    :cond_23
    :goto_23
    and-int/lit8 v2, p1, 0x2

    if-eqz v2, :cond_37

    const/16 v2, 0x24

    .line 2659
    invoke-virtual {v1, v2}, Ljava/util/BitSet;->set(I)V

    .line 2660
    iget-boolean v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mVerboseLoggingEnabled:Z

    if-eqz v2, :cond_37

    .line 2661
    const-string v2, "SupplicantStaIfaceHalAidlBase"

    const-string v3, "getWpaDriverFeatureSet: OCE supported"

    invoke-static {v2, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_37
    and-int/lit8 v2, p1, 0x4

    if-eqz v2, :cond_4b

    const/16 v2, 0x28

    .line 2667
    invoke-virtual {v1, v2}, Ljava/util/BitSet;->set(I)V

    .line 2668
    iget-boolean v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mVerboseLoggingEnabled:Z

    if-eqz v2, :cond_4b

    .line 2669
    const-string v2, "SupplicantStaIfaceHalAidlBase"

    const-string v3, "getWpaDriverFeatureSet: SAE-PK supported"

    invoke-static {v2, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4b
    and-int/lit8 v2, p1, 0x8

    if-eqz v2, :cond_5f

    const/16 v2, 0x32

    .line 2674
    invoke-virtual {v1, v2}, Ljava/util/BitSet;->set(I)V

    .line 2675
    iget-boolean v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mVerboseLoggingEnabled:Z

    if-eqz v2, :cond_5f

    .line 2676
    const-string v2, "SupplicantStaIfaceHalAidlBase"

    const-string v3, "getWpaDriverFeatureSet: WFD-R2 supported"

    invoke-static {v2, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5f
    and-int/lit8 v2, p1, 0x10

    if-eqz v2, :cond_73

    const/16 v2, 0x34

    .line 2682
    invoke-virtual {v1, v2}, Ljava/util/BitSet;->set(I)V

    .line 2683
    iget-boolean v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mVerboseLoggingEnabled:Z

    if-eqz v2, :cond_73

    .line 2684
    const-string v2, "SupplicantStaIfaceHalAidlBase"

    const-string v3, "getWpaDriverFeatureSet: Trust-On-First-Use supported"

    invoke-static {v2, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 2688
    :cond_73
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->aidlWpaDrvFeatureSetToFrameworkV2(I)Ljava/util/BitSet;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/util/BitSet;->or(Ljava/util/BitSet;)V

    .line 2690
    monitor-exit v0

    return-object v1

    .line 2691
    :goto_7c
    monitor-exit v0
    :try_end_7d
    .catchall {:try_start_3 .. :try_end_7d} :catchall_21

    throw p0
.end method

.method protected handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V
    .registers 6

    .line 2443
    const-string v0, "ISupplicantStaIface."

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 2444
    :try_start_5
    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->clearState()V

    .line 2445
    const-string p0, "SupplicantStaIfaceHalAidlBase"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " failed with remote exception: "

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2447
    monitor-exit v1

    return-void

    :catchall_20
    move-exception p0

    monitor-exit v1
    :try_end_22
    .catchall {:try_start_5 .. :try_end_22} :catchall_20

    throw p0
.end method

.method protected handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V
    .registers 6

    .line 2451
    const-string v0, "ISupplicantStaIface."

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter p0

    .line 2452
    :try_start_5
    const-string v1, "SupplicantStaIfaceHalAidlBase"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " failed with service specific exception: "

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2454
    monitor-exit p0

    return-void

    :catchall_1d
    move-exception p1

    monitor-exit p0
    :try_end_1f
    .catchall {:try_start_5 .. :try_end_1f} :catchall_1d

    throw p1
.end method

.method public initiateAnqpQuery(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;)Z
    .registers 11

    .line 1606
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 1608
    :try_start_4
    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result v2

    new-array v2, v2, [I

    .line 1609
    invoke-virtual {p4}, Ljava/util/ArrayList;->size()I

    move-result v3

    new-array v3, v3, [I

    move v4, v1

    .line 1610
    :goto_11
    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v4, v5, :cond_2a

    .line 1611
    invoke-virtual {p3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Short;

    invoke-virtual {v5}, Ljava/lang/Short;->shortValue()S

    move-result v5

    aput v5, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_11

    :catchall_26
    move-exception p0

    goto :goto_62

    :catch_28
    move-exception p0

    goto :goto_4a

    :cond_2a
    move p3, v1

    .line 1613
    :goto_2b
    invoke-virtual {p4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge p3, v4, :cond_40

    .line 1614
    invoke-virtual {p4, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    aput v4, v3, p3

    add-int/lit8 p3, p3, 0x1

    goto :goto_2b

    .line 1618
    :cond_40
    invoke-static {p2}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToByteArray(Ljava/lang/String;)[B

    move-result-object p3

    .line 1616
    invoke-direct {p0, p1, p3, v2, v3}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->initiateAnqpQuery(Ljava/lang/String;[B[I[I)Z

    move-result p0
    :try_end_48
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4 .. :try_end_48} :catch_28
    .catchall {:try_start_4 .. :try_end_48} :catchall_26

    :try_start_48
    monitor-exit v0

    return p0

    .line 1621
    :goto_4a
    const-string p1, "SupplicantStaIfaceHalAidlBase"

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "Illegal argument "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1622
    monitor-exit v0

    return v1

    .line 1624
    :goto_62
    monitor-exit v0
    :try_end_63
    .catchall {:try_start_48 .. :try_end_63} :catchall_26

    throw p0
.end method

.method public initiateHs20IconQuery(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 7

    .line 1694
    const-string v0, "Illegal argument "

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1697
    :try_start_5
    invoke-static {p2}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToByteArray(Ljava/lang/String;)[B

    move-result-object v2

    .line 1696
    invoke-direct {p0, p1, v2, p3}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->initiateHs20IconQuery(Ljava/lang/String;[BLjava/lang/String;)Z

    move-result p0
    :try_end_d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5 .. :try_end_d} :catch_11
    .catchall {:try_start_5 .. :try_end_d} :catchall_f

    :try_start_d
    monitor-exit v1

    return p0

    :catchall_f
    move-exception p0

    goto :goto_26

    :catch_11
    move-exception p0

    .line 1699
    const-string p1, "SupplicantStaIfaceHalAidlBase"

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1700
    monitor-exit v1

    const/4 p0, 0x0

    return p0

    .line 1702
    :goto_26
    monitor-exit v1
    :try_end_27
    .catchall {:try_start_d .. :try_end_27} :catchall_f

    throw p0
.end method

.method public initiateTdlsDiscover(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 1489
    const-string v0, "Illegal argument "

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1492
    :try_start_5
    invoke-static {p2}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToByteArray(Ljava/lang/String;)[B

    move-result-object v2

    .line 1491
    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->initiateTdlsDiscover(Ljava/lang/String;[B)Z

    move-result p0
    :try_end_d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5 .. :try_end_d} :catch_11
    .catchall {:try_start_5 .. :try_end_d} :catchall_f

    :try_start_d
    monitor-exit v1

    return p0

    :catchall_f
    move-exception p0

    goto :goto_26

    :catch_11
    move-exception p0

    .line 1494
    const-string p1, "SupplicantStaIfaceHalAidlBase"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1495
    monitor-exit v1

    const/4 p0, 0x0

    return p0

    .line 1497
    :goto_26
    monitor-exit v1
    :try_end_27
    .catchall {:try_start_d .. :try_end_27} :catchall_f

    throw p0
.end method

.method public initiateTdlsSetup(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 1527
    const-string v0, "Illegal argument "

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1529
    :try_start_5
    invoke-static {p2}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToByteArray(Ljava/lang/String;)[B

    move-result-object v2

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->initiateTdlsSetup(Ljava/lang/String;[B)Z

    move-result p0
    :try_end_d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5 .. :try_end_d} :catch_11
    .catchall {:try_start_5 .. :try_end_d} :catchall_f

    :try_start_d
    monitor-exit v1

    return p0

    :catchall_f
    move-exception p0

    goto :goto_26

    :catch_11
    move-exception p0

    .line 1531
    const-string p1, "SupplicantStaIfaceHalAidlBase"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1532
    monitor-exit v1

    const/4 p0, 0x0

    return p0

    .line 1534
    :goto_26
    monitor-exit v1
    :try_end_27
    .catchall {:try_start_d .. :try_end_27} :catchall_f

    throw p0
.end method

.method public initiateTdlsTeardown(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 1564
    const-string v0, "Illegal argument "

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1567
    :try_start_5
    invoke-static {p2}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToByteArray(Ljava/lang/String;)[B

    move-result-object v2

    .line 1566
    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->initiateTdlsTeardown(Ljava/lang/String;[B)Z

    move-result p0
    :try_end_d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5 .. :try_end_d} :catch_11
    .catchall {:try_start_5 .. :try_end_d} :catchall_f

    :try_start_d
    monitor-exit v1

    return p0

    :catchall_f
    move-exception p0

    goto :goto_26

    :catch_11
    move-exception p0

    .line 1569
    const-string p1, "SupplicantStaIfaceHalAidlBase"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1570
    monitor-exit v1

    const/4 p0, 0x0

    return p0

    .line 1572
    :goto_26
    monitor-exit v1
    :try_end_27
    .catchall {:try_start_d .. :try_end_27} :catchall_f

    throw p0
.end method

.method public initiateVenueUrlAnqpQuery(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 1655
    const-string v0, "Illegal argument "

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1658
    :try_start_5
    invoke-static {p2}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToByteArray(Ljava/lang/String;)[B

    move-result-object v2

    .line 1657
    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->initiateVenueUrlAnqpQuery(Ljava/lang/String;[B)Z

    move-result p0
    :try_end_d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5 .. :try_end_d} :catch_11
    .catchall {:try_start_5 .. :try_end_d} :catchall_f

    :try_start_d
    monitor-exit v1

    return p0

    :catchall_f
    move-exception p0

    goto :goto_26

    :catch_11
    move-exception p0

    .line 1660
    const-string p1, "SupplicantStaIfaceHalAidlBase"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1661
    monitor-exit v1

    const/4 p0, 0x0

    return p0

    .line 1663
    :goto_26
    monitor-exit v1
    :try_end_27
    .catchall {:try_start_d .. :try_end_27} :catchall_f

    throw p0
.end method

.method public isRsnOverridingSupported(Ljava/lang/String;)Z
    .registers 6

    .line 2699
    const-string v0, "isRsnOverridingSupported: RSN Overriding supported: "

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 2701
    :try_start_5
    iget-boolean v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mIsUsingMainlineSupplicant:Z

    const/4 v3, 0x0

    if-nez v2, :cond_15

    const/4 v2, 0x4

    invoke-virtual {p0, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->isServiceVersionAtLeast(I)Z

    move-result v2

    if-nez v2, :cond_15

    .line 2702
    monitor-exit v1

    return v3

    :catchall_13
    move-exception p0

    goto :goto_35

    .line 2704
    :cond_15
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getWpaDriverCapabilities(Ljava/lang/String;)I

    move-result p1

    and-int/lit16 p1, p1, 0x80

    if-eqz p1, :cond_1e

    const/4 v3, 0x1

    .line 2707
    :cond_1e
    iget-boolean p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_33

    .line 2708
    const-string p0, "SupplicantStaIfaceHalAidlBase"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 2711
    :cond_33
    monitor-exit v1

    return v3

    .line 2712
    :goto_35
    monitor-exit v1
    :try_end_36
    .catchall {:try_start_5 .. :try_end_36} :catchall_13

    throw p0
.end method

.method protected isServiceVersionAtLeast(I)Z
    .registers 2

    .line 486
    iget p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mServiceVersion:I

    if-gt p1, p0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method protected isVerboseLoggingEnabled()Z
    .registers 2

    .line 293
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 294
    :try_start_3
    iget-boolean p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mVerboseLoggingEnabled:Z

    monitor-exit v0

    return p0

    :catchall_7
    move-exception p0

    .line 295
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method protected logCallback(Ljava/lang/String;)V
    .registers 5

    .line 2435
    const-string v0, "ISupplicantStaIfaceCallback."

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 2436
    :try_start_5
    iget-boolean p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_22

    .line 2437
    const-string p0, "SupplicantStaIfaceHalAidlBase"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " received"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_22

    :catchall_20
    move-exception p0

    goto :goto_24

    .line 2439
    :cond_22
    :goto_22
    monitor-exit v1

    return-void

    :goto_24
    monitor-exit v1
    :try_end_25
    .catchall {:try_start_5 .. :try_end_25} :catchall_20

    throw p0
.end method

.method public reassociate(Ljava/lang/String;)Z
    .registers 5

    .line 1386
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1388
    :try_start_3
    const-string v1, "reassociate"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    .line 1390
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_25

    .line 1393
    :cond_10
    :try_start_10
    invoke-interface {p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;->reassociate()V
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_13} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_13} :catch_16
    .catchall {:try_start_10 .. :try_end_13} :catchall_e

    const/4 p0, 0x1

    .line 1394
    :try_start_14
    monitor-exit v0

    return p0

    :catch_16
    move-exception p1

    .line 1398
    const-string v2, "reassociate"

    invoke-virtual {p0, p1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_23

    :catch_1d
    move-exception p1

    .line 1396
    const-string v2, "reassociate"

    invoke-virtual {p0, p1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1400
    :goto_23
    monitor-exit v0

    return v1

    .line 1401
    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_14 .. :try_end_26} :catchall_e

    throw p0
.end method

.method public reconnect(Ljava/lang/String;)Z
    .registers 5

    .line 1411
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1413
    :try_start_3
    const-string v1, "reconnect"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    .line 1415
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_25

    .line 1418
    :cond_10
    :try_start_10
    invoke-interface {p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;->reconnect()V
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_13} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_13} :catch_16
    .catchall {:try_start_10 .. :try_end_13} :catchall_e

    const/4 p0, 0x1

    .line 1419
    :try_start_14
    monitor-exit v0

    return p0

    :catch_16
    move-exception p1

    .line 1423
    const-string v2, "reconnect"

    invoke-virtual {p0, p1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_23

    :catch_1d
    move-exception p1

    .line 1421
    const-string v2, "reconnect"

    invoke-virtual {p0, p1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1425
    :goto_23
    monitor-exit v0

    return v1

    .line 1426
    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_14 .. :try_end_26} :catchall_e

    throw p0
.end method

.method public registerDeathHandler(Lcom/android/server/wifi/WifiNative$SupplicantDeathEventHandler;)Z
    .registers 5

    .line 345
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 346
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mDeathEventHandler:Lcom/android/server/wifi/WifiNative$SupplicantDeathEventHandler;

    if-eqz v1, :cond_11

    .line 347
    const-string v1, "SupplicantStaIfaceHalAidlBase"

    const-string v2, "Death handler already present"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_16

    .line 349
    :cond_11
    :goto_11
    iput-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mDeathEventHandler:Lcom/android/server/wifi/WifiNative$SupplicantDeathEventHandler;

    const/4 p0, 0x1

    .line 350
    monitor-exit v0

    return p0

    .line 351
    :goto_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_f

    throw p0
.end method

.method public registerDppCallback(Lcom/android/server/wifi/WifiNative$DppEventCallback;)V
    .registers 3

    .line 3460
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3461
    :try_start_3
    iput-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mDppCallback:Lcom/android/server/wifi/WifiNative$DppEventCallback;

    .line 3462
    monitor-exit v0

    return-void

    :catchall_7
    move-exception p0

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method protected registerNonStandardCertCallback()V
    .registers 4

    .line 4026
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 4028
    :try_start_3
    const-string v1, "registerNonStandardCertCallback"

    invoke-virtual {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkSupplicantAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_71

    iget-boolean v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mIsUsingMainlineSupplicant:Z

    if-nez v1, :cond_19

    const/4 v1, 0x2

    .line 4029
    invoke-virtual {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->isServiceVersionAtLeast(I)Z

    move-result v1

    if-nez v1, :cond_19

    goto :goto_71

    :catchall_17
    move-exception p0

    goto :goto_73

    .line 4031
    :cond_19
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mNonStandardCertCallback:Lcom/android/wifi/x/android/hardware/wifi/supplicant/INonStandardCertCallback;

    if-eqz v1, :cond_26

    .line 4032
    const-string p0, "SupplicantStaIfaceHalAidlBase"

    const-string v1, "Non-standard cert callback has already been registered"

    invoke-static {p0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 4033
    monitor-exit v0

    return-void

    .line 4036
    :cond_26
    iget-boolean v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mHasMigratedLegacyKeystoreAliases:Z

    if-nez v1, :cond_4b

    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkAtLeastB()Z

    move-result v1

    if-eqz v1, :cond_4b

    sget-boolean v1, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->IS_LEGACY_KEYSTORE_MIGRATION_READ_ONLY:Z

    if-eqz v1, :cond_4b

    .line 4038
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mKeystoreMigrationStatusConsumer:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase$KeystoreMigrationStatusConsumer;

    if-nez v1, :cond_3f

    .line 4040
    new-instance v1, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase$KeystoreMigrationStatusConsumer;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase$KeystoreMigrationStatusConsumer;-><init>(Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;)V

    iput-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mKeystoreMigrationStatusConsumer:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase$KeystoreMigrationStatusConsumer;

    .line 4042
    :cond_3f
    new-instance v1, Lcom/android/wifi/x/com/android/modules/utils/HandlerExecutor;

    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mEventHandler:Landroid/os/Handler;

    invoke-direct {v1, v2}, Lcom/android/wifi/x/com/android/modules/utils/HandlerExecutor;-><init>(Landroid/os/Handler;)V

    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mKeystoreMigrationStatusConsumer:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase$KeystoreMigrationStatusConsumer;

    invoke-static {v1, v2}, Landroid/net/wifi/WifiMigration;->migrateLegacyKeystoreToWifiBlobstore(Ljava/util/concurrent/Executor;Ljava/util/function/IntConsumer;)V
    :try_end_4b
    .catchall {:try_start_3 .. :try_end_4b} :catchall_17

    .line 4047
    :cond_4b
    :try_start_4b
    new-instance v1, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase$NonStandardCertCallback;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase$NonStandardCertCallback;-><init>(Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase-IA;)V

    .line 4048
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;

    invoke-interface {v2, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;->registerNonStandardCertCallback(Lcom/android/wifi/x/android/hardware/wifi/supplicant/INonStandardCertCallback;)V

    .line 4049
    iput-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mNonStandardCertCallback:Lcom/android/wifi/x/android/hardware/wifi/supplicant/INonStandardCertCallback;

    .line 4050
    const-string v1, "SupplicantStaIfaceHalAidlBase"

    const-string v2, "Non-standard cert callback was registered"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5f
    .catch Landroid/os/RemoteException; {:try_start_4b .. :try_end_5f} :catch_62
    .catch Landroid/os/ServiceSpecificException; {:try_start_4b .. :try_end_5f} :catch_60
    .catchall {:try_start_4b .. :try_end_5f} :catchall_17

    goto :goto_6f

    :catch_60
    move-exception v1

    goto :goto_64

    :catch_62
    move-exception v1

    goto :goto_6a

    .line 4054
    :goto_64
    :try_start_64
    const-string v2, "registerNonStandardCertCallback"

    invoke-virtual {p0, v1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_6f

    .line 4052
    :goto_6a
    const-string v2, "registerNonStandardCertCallback"

    invoke-virtual {p0, v1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 4056
    :goto_6f
    monitor-exit v0

    return-void

    .line 4030
    :cond_71
    :goto_71
    monitor-exit v0

    return-void

    .line 4056
    :goto_73
    monitor-exit v0
    :try_end_74
    .catchall {:try_start_64 .. :try_end_74} :catchall_17

    throw p0
.end method

.method public registerQosScsResponseCallback(Lcom/android/server/wifi/SupplicantStaIfaceHal$QosScsResponseCallback;)V
    .registers 4

    .line 3799
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    if-nez p1, :cond_10

    .line 3801
    :try_start_5
    const-string p0, "SupplicantStaIfaceHalAidlBase"

    const-string p1, "QosScsResponseCallback should not be null"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3802
    monitor-exit v0

    return-void

    :catchall_e
    move-exception p0

    goto :goto_21

    .line 3803
    :cond_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mQosScsResponseCallback:Lcom/android/server/wifi/SupplicantStaIfaceHal$QosScsResponseCallback;

    if-eqz v1, :cond_1d

    .line 3804
    const-string p0, "SupplicantStaIfaceHalAidlBase"

    const-string p1, "mQosScsResponseCallback has already been assigned"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3805
    monitor-exit v0

    return-void

    .line 3807
    :cond_1d
    iput-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mQosScsResponseCallback:Lcom/android/server/wifi/SupplicantStaIfaceHal$QosScsResponseCallback;

    .line 3808
    monitor-exit v0

    return-void

    :goto_21
    monitor-exit v0
    :try_end_22
    .catchall {:try_start_5 .. :try_end_22} :catchall_e

    throw p0
.end method

.method public registerUsdEventsCallback(Lcom/android/server/wifi/usd/UsdRequestManager$UsdNativeEventsCallback;)V
    .registers 2

    .line 4389
    iput-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mUsdEventsCallback:Lcom/android/server/wifi/usd/UsdNativeManager$UsdEventsCallback;

    return-void
.end method

.method public removeAllNetworks(Ljava/lang/String;)Z
    .registers 9

    .line 834
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 835
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->listNetworks(Ljava/lang/String;)[I

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_15

    .line 837
    const-string p0, "SupplicantStaIfaceHalAidlBase"

    const-string p1, "removeAllNetworks failed, got null networks"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 838
    monitor-exit v0

    return v2

    :catchall_13
    move-exception p0

    goto :goto_4e

    .line 840
    :cond_15
    array-length v3, v1

    move v4, v2

    :goto_17
    if-ge v4, v3, :cond_3c

    aget v5, v1, v4

    .line 841
    invoke-direct {p0, p1, v5}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->removeNetwork(Ljava/lang/String;I)Z

    move-result v6

    if-nez v6, :cond_39

    .line 842
    const-string p0, "SupplicantStaIfaceHalAidlBase"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "removeAllNetworks failed to remove network: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 843
    monitor-exit v0

    return v2

    :cond_39
    add-int/lit8 v4, v4, 0x1

    goto :goto_17

    .line 847
    :cond_3c
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mCurrentNetworkRemoteHandles:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 848
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mCurrentNetworkLocalConfigs:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 849
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLinkedNetworkLocalAndRemoteConfigs:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p0, 0x1

    .line 850
    monitor-exit v0

    return p0

    .line 851
    :goto_4e
    monitor-exit v0
    :try_end_4f
    .catchall {:try_start_3 .. :try_end_4f} :catchall_13

    throw p0
.end method

.method public removeAllQosPolicies(Ljava/lang/String;)Z
    .registers 4

    .line 3724
    const-string v0, "removeAllQosPolicies"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_a

    return v1

    .line 3730
    :cond_a
    :try_start_a
    invoke-interface {p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;->removeAllQosPolicies()V
    :try_end_d
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_d} :catch_14
    .catch Landroid/os/ServiceSpecificException; {:try_start_a .. :try_end_d} :catch_f

    const/4 p0, 0x1

    return p0

    :catch_f
    move-exception p1

    .line 3735
    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_18

    :catch_14
    move-exception p1

    .line 3733
    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    :goto_18
    return v1
.end method

.method public removeDppUri(Ljava/lang/String;I)Z
    .registers 5

    .line 3269
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3271
    :try_start_3
    const-string v1, "removeDppUri"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    .line 3273
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_25

    .line 3276
    :cond_10
    :try_start_10
    invoke-interface {p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;->removeDppUri(I)V
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_13} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_13} :catch_16
    .catchall {:try_start_10 .. :try_end_13} :catchall_e

    const/4 p0, 0x1

    .line 3277
    :try_start_14
    monitor-exit v0

    return p0

    :catch_16
    move-exception p1

    .line 3281
    const-string p2, "removeDppUri"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_23

    :catch_1d
    move-exception p1

    .line 3279
    const-string p2, "removeDppUri"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3283
    :goto_23
    monitor-exit v0

    return v1

    .line 3284
    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_14 .. :try_end_26} :catchall_e

    throw p0
.end method

.method public removeNetworkCachedData(I)V
    .registers 6

    .line 809
    const-string v0, "Remove cached HAL data for config id "

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 810
    :try_start_5
    const-string v2, "SupplicantStaIfaceHalAidlBase"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 811
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->removePmkCacheEntry(I)V

    .line 812
    monitor-exit v1

    return-void

    :catchall_1b
    move-exception p0

    monitor-exit v1
    :try_end_1d
    .catchall {:try_start_5 .. :try_end_1d} :catchall_1b

    throw p0
.end method

.method public removeNetworkCachedDataIfNeeded(ILandroid/net/MacAddress;)V
    .registers 4

    .line 823
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 824
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mPmkCacheManager:Lcom/android/server/wifi/PmkCacheManager;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/PmkCacheManager;->remove(ILandroid/net/MacAddress;)Z

    .line 825
    monitor-exit v0

    return-void

    :catchall_a
    move-exception p0

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw p0
.end method

.method protected removePmkCacheEntry(I)V
    .registers 3

    .line 2513
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2514
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mPmkCacheManager:Lcom/android/server/wifi/PmkCacheManager;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/PmkCacheManager;->remove(I)Z

    .line 2515
    monitor-exit v0

    return-void

    :catchall_a
    move-exception p0

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw p0
.end method

.method public removeQosPolicyForScs(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;
    .registers 8

    .line 3770
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3772
    :try_start_3
    const-string v1, "removeQosPolicyForScs"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    .line 3774
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return-object v1

    :catchall_e
    move-exception p0

    goto :goto_47

    .line 3777
    :cond_10
    :try_start_10
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    new-array v2, v2, [B

    const/4 v3, 0x0

    .line 3778
    :goto_17
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_30

    .line 3779
    invoke-interface {p2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Byte;

    invoke-virtual {v4}, Ljava/lang/Byte;->byteValue()B

    move-result v4

    aput-byte v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_17

    :catch_2c
    move-exception p1

    goto :goto_3a

    :catch_2e
    move-exception p1

    goto :goto_40

    .line 3782
    :cond_30
    invoke-interface {p1, v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;->removeQosPolicyForScs([B)[Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyScsRequestStatus;

    move-result-object p1

    .line 3783
    invoke-static {p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->halToFrameworkQosPolicyScsRequestStatusList([Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyScsRequestStatus;)Ljava/util/List;

    move-result-object p0
    :try_end_38
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_38} :catch_2e
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_38} :catch_2c
    .catchall {:try_start_10 .. :try_end_38} :catchall_e

    :try_start_38
    monitor-exit v0

    return-object p0

    .line 3787
    :goto_3a
    const-string p2, "removeQosPolicyForScs"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_45

    .line 3785
    :goto_40
    const-string p2, "removeQosPolicyForScs"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3789
    :goto_45
    monitor-exit v0

    return-object v1

    .line 3790
    :goto_47
    monitor-exit v0
    :try_end_48
    .catchall {:try_start_38 .. :try_end_48} :catchall_e

    throw p0
.end method

.method public removeRxFilter(Ljava/lang/String;I)Z
    .registers 7

    .line 1856
    const-string v0, "Invalid Rx Filter type: "

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v1

    const/4 v2, 0x0

    if-eqz p2, :cond_21

    const/4 v3, 0x1

    if-eq p2, v3, :cond_20

    .line 1866
    :try_start_b
    const-string p0, "SupplicantStaIfaceHalAidlBase"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1867
    monitor-exit v1

    return v2

    :catchall_1e
    move-exception p0

    goto :goto_27

    :cond_20
    move v2, v3

    .line 1869
    :cond_21
    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->removeRxFilter(Ljava/lang/String;B)Z

    move-result p0

    monitor-exit v1

    return p0

    .line 1870
    :goto_27
    monitor-exit v1
    :try_end_28
    .catchall {:try_start_b .. :try_end_28} :catchall_1e

    throw p0
.end method

.method public resendMscs(Ljava/lang/String;)V
    .registers 4

    .line 3935
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3936
    :try_start_3
    iget-boolean v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mIsUsingMainlineSupplicant:Z

    if-nez v1, :cond_12

    const/4 v1, 0x3

    invoke-virtual {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->isServiceVersionAtLeast(I)Z

    move-result v1

    if-nez v1, :cond_12

    .line 3937
    monitor-exit v0

    return-void

    :catchall_10
    move-exception p0

    goto :goto_1d

    .line 3939
    :cond_12
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLastMscsParams:Landroid/net/wifi/MscsParams;

    if-nez v1, :cond_18

    .line 3940
    monitor-exit v0

    return-void

    .line 3942
    :cond_18
    invoke-direct {p0, v1, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->configureMscsInternal(Landroid/net/wifi/MscsParams;Ljava/lang/String;)V

    .line 3943
    monitor-exit v0

    return-void

    :goto_1d
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_3 .. :try_end_1e} :catchall_10

    throw p0
.end method

.method public roamToNetwork(Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;)Z
    .registers 11

    .line 770
    const-string v0, "Failed to set new bssid on network: "

    const-string v1, "roamToNetwork"

    const-string v2, "Cannot roam to a different network, initiate new connection. Current network ID: "

    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v3

    .line 771
    :try_start_9
    iget v4, p2, Landroid/net/wifi/WifiConfiguration;->networkId:I

    const/4 v5, 0x1

    invoke-virtual {p0, p1, v4, v5}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->updateOnLinkedNetworkRoaming(Ljava/lang/String;IZ)Z

    move-result v4

    const/4 v6, 0x0

    if-eqz v4, :cond_2b

    .line 773
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getCurrentNetworkRemoteHandle(Ljava/lang/String;)Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;

    move-result-object p0

    if-nez p0, :cond_25

    .line 775
    const-string p0, "SupplicantStaIfaceHalAidlBase"

    const-string p1, "Roaming config matches a linked config, but a linked network handle was not found."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 777
    monitor-exit v3

    return v6

    :catchall_22
    move-exception p0

    goto/16 :goto_af

    .line 779
    :cond_25
    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->select()Z

    move-result p0

    monitor-exit v3

    return p0

    .line 781
    :cond_2b
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getCurrentNetworkId(Ljava/lang/String;)I

    move-result v4

    iget v7, p2, Landroid/net/wifi/WifiConfiguration;->networkId:I

    if-eq v4, v7, :cond_4e

    .line 782
    const-string v0, "SupplicantStaIfaceHalAidlBase"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 783
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getCurrentNetworkId(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 782
    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 784
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->connectToNetwork(Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;)Z

    move-result p0

    monitor-exit v3

    return p0

    .line 786
    :cond_4e
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getNetworkSelectionBSSID()Ljava/lang/String;

    move-result-object v2

    .line 787
    const-string v4, "SupplicantStaIfaceHalAidlBase"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " (bssid "

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 789
    const-string v1, "roamToNetwork"

    .line 790
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaNetworkAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;

    move-result-object v1

    if-eqz v1, :cond_98

    .line 791
    invoke-virtual {v1, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->setBssid(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_87

    goto :goto_98

    .line 795
    :cond_87
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->reassociate(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_96

    .line 796
    const-string p0, "SupplicantStaIfaceHalAidlBase"

    const-string p1, "Failed to trigger reassociate"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 797
    monitor-exit v3

    return v6

    .line 799
    :cond_96
    monitor-exit v3

    return v5

    .line 792
    :cond_98
    :goto_98
    const-string p0, "SupplicantStaIfaceHalAidlBase"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 793
    monitor-exit v3

    return v6

    .line 800
    :goto_af
    monitor-exit v3
    :try_end_b0
    .catchall {:try_start_9 .. :try_end_b0} :catchall_22

    throw p0
.end method

.method public sendCurrentNetworkEapIdentityResponse(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 937
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 938
    :try_start_3
    const-string v1, "sendCurrentNetworkEapIdentityResponse"

    .line 939
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaNetworkAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;

    move-result-object p0

    if-nez p0, :cond_10

    const/4 p0, 0x0

    .line 942
    monitor-exit v0

    return p0

    :catchall_e
    move-exception p0

    goto :goto_16

    .line 944
    :cond_10
    invoke-virtual {p0, p2, p3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->sendNetworkEapIdentityResponse(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 945
    :goto_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_e

    throw p0
.end method

.method public sendCurrentNetworkEapSimGsmAuthFailure(Ljava/lang/String;)Z
    .registers 4

    .line 975
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 976
    :try_start_3
    const-string v1, "sendCurrentNetworkEapSimGsmAuthFailure"

    .line 977
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaNetworkAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;

    move-result-object p0

    if-nez p0, :cond_10

    const/4 p0, 0x0

    .line 980
    monitor-exit v0

    return p0

    :catchall_e
    move-exception p0

    goto :goto_16

    .line 982
    :cond_10
    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->sendNetworkEapSimGsmAuthFailure()Z

    move-result p0

    monitor-exit v0

    return p0

    .line 983
    :goto_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_e

    throw p0
.end method

.method public sendCurrentNetworkEapSimGsmAuthResponse(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    .line 957
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 958
    :try_start_3
    const-string v1, "sendCurrentNetworkEapSimGsmAuthResponse"

    .line 959
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaNetworkAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;

    move-result-object p0

    if-nez p0, :cond_10

    const/4 p0, 0x0

    .line 962
    monitor-exit v0

    return p0

    :catchall_e
    move-exception p0

    goto :goto_16

    .line 964
    :cond_10
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->sendNetworkEapSimGsmAuthResponse(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 965
    :goto_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_e

    throw p0
.end method

.method public sendCurrentNetworkEapSimUmtsAuthFailure(Ljava/lang/String;)Z
    .registers 4

    .line 1033
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1034
    :try_start_3
    const-string v1, "sendCurrentNetworkEapSimUmtsAuthFailure"

    .line 1035
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaNetworkAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;

    move-result-object p0

    if-nez p0, :cond_10

    const/4 p0, 0x0

    .line 1038
    monitor-exit v0

    return p0

    :catchall_e
    move-exception p0

    goto :goto_16

    .line 1040
    :cond_10
    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->sendNetworkEapSimUmtsAuthFailure()Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1041
    :goto_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_e

    throw p0
.end method

.method public sendCurrentNetworkEapSimUmtsAuthResponse(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    .line 995
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 996
    :try_start_3
    const-string v1, "sendCurrentNetworkEapSimUmtsAuthResponse"

    .line 997
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaNetworkAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;

    move-result-object p0

    if-nez p0, :cond_10

    const/4 p0, 0x0

    .line 1000
    monitor-exit v0

    return p0

    :catchall_e
    move-exception p0

    goto :goto_16

    .line 1002
    :cond_10
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->sendNetworkEapSimUmtsAuthResponse(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1003
    :goto_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_e

    throw p0
.end method

.method public sendCurrentNetworkEapSimUmtsAutsResponse(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    .line 1015
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1016
    :try_start_3
    const-string v1, "sendCurrentNetworkEapSimUmtsAutsResponse"

    .line 1017
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaNetworkAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;

    move-result-object p0

    if-nez p0, :cond_10

    const/4 p0, 0x0

    .line 1020
    monitor-exit v0

    return p0

    :catchall_e
    move-exception p0

    goto :goto_16

    .line 1022
    :cond_10
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->sendNetworkEapSimUmtsAutsResponse(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1023
    :goto_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_e

    throw p0
.end method

.method public sendQosPolicyResponse(Ljava/lang/String;IZLjava/util/List;)Z
    .registers 12

    .line 3683
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3685
    :try_start_3
    const-string v1, "sendQosPolicyResponse"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    .line 3687
    monitor-exit v0

    return v1

    :catchall_e
    move-exception p0

    goto :goto_57

    .line 3691
    :cond_10
    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result v2

    new-array v2, v2, [Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyStatus;

    .line 3693
    invoke-interface {p4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p4

    move v3, v1

    :goto_1b
    invoke-interface {p4}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_42

    invoke-interface {p4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyStatus;

    if-nez v4, :cond_2b

    .line 3695
    monitor-exit v0

    return v1

    .line 3697
    :cond_2b
    new-instance v5, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyStatus;

    invoke-direct {v5}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyStatus;-><init>()V

    .line 3698
    iget v6, v4, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyStatus;->policyId:I

    int-to-byte v6, v6

    iput-byte v6, v5, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyStatus;->policyId:B

    .line 3699
    iget v4, v4, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyStatus;->statusCode:I

    invoke-virtual {p0, v4}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->dscpPolicyToAidlQosPolicyStatusCode(I)B

    move-result v4

    iput-byte v4, v5, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyStatus;->status:B

    .line 3701
    aput-object v5, v2, v3
    :try_end_3f
    .catchall {:try_start_3 .. :try_end_3f} :catchall_e

    add-int/lit8 v3, v3, 0x1

    goto :goto_1b

    .line 3706
    :cond_42
    :try_start_42
    invoke-interface {p1, p2, p3, v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;->sendQosPolicyResponse(IZ[Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyStatus;)V
    :try_end_45
    .catch Landroid/os/RemoteException; {:try_start_42 .. :try_end_45} :catch_4f
    .catch Landroid/os/ServiceSpecificException; {:try_start_42 .. :try_end_45} :catch_48
    .catchall {:try_start_42 .. :try_end_45} :catchall_e

    const/4 p0, 0x1

    .line 3707
    :try_start_46
    monitor-exit v0

    return p0

    :catch_48
    move-exception p1

    .line 3711
    const-string p2, "sendQosPolicyResponse"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_55

    :catch_4f
    move-exception p1

    .line 3709
    const-string p2, "sendQosPolicyResponse"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3713
    :goto_55
    monitor-exit v0

    return v1

    .line 3714
    :goto_57
    monitor-exit v0
    :try_end_58
    .catchall {:try_start_46 .. :try_end_58} :catchall_e

    throw p0
.end method

.method public sendUsdMessage(Ljava/lang/String;IILandroid/net/MacAddress;[B)Z
    .registers 9

    .line 4360
    iget-boolean v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mIsUsingMainlineSupplicant:Z

    const/4 v1, 0x0

    if-nez v0, :cond_d

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->isServiceVersionAtLeast(I)Z

    move-result v0

    if-nez v0, :cond_d

    return v1

    .line 4364
    :cond_d
    const-string v0, "sendUsdMessage"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object p1

    if-nez p1, :cond_16

    return v1

    .line 4369
    :cond_16
    :try_start_16
    new-instance v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdMessageInfo;

    invoke-direct {v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdMessageInfo;-><init>()V

    .line 4370
    iput p2, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdMessageInfo;->ownId:I

    .line 4371
    iput p3, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdMessageInfo;->peerId:I

    .line 4372
    invoke-virtual {p4}, Landroid/net/MacAddress;->toByteArray()[B

    move-result-object p2

    iput-object p2, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdMessageInfo;->peerMacAddress:[B

    .line 4373
    iput-object p5, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdMessageInfo;->message:[B

    .line 4374
    invoke-interface {p1, v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;->sendUsdMessage(Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdMessageInfo;)V
    :try_end_2a
    .catch Landroid/os/RemoteException; {:try_start_16 .. :try_end_2a} :catch_2e
    .catch Landroid/os/ServiceSpecificException; {:try_start_16 .. :try_end_2a} :catch_2c

    const/4 p0, 0x1

    return p0

    :catch_2c
    move-exception p1

    goto :goto_30

    :catch_2e
    move-exception p1

    goto :goto_34

    .line 4379
    :goto_30
    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_37

    .line 4377
    :goto_34
    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    :goto_37
    return v1
.end method

.method public setBtCoexistenceMode(Ljava/lang/String;I)Z
    .registers 7

    .line 1902
    const-string v0, "Invalid Bt Coex mode: "

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v1

    const/4 v2, 0x0

    if-eqz p2, :cond_24

    const/4 v3, 0x1

    if-eq p2, v3, :cond_23

    const/4 v3, 0x2

    if-eq p2, v3, :cond_23

    .line 1915
    :try_start_e
    const-string p0, "SupplicantStaIfaceHalAidlBase"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1916
    monitor-exit v1

    return v2

    :catchall_21
    move-exception p0

    goto :goto_2a

    :cond_23
    move v2, v3

    .line 1918
    :cond_24
    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->setBtCoexistenceMode(Ljava/lang/String;B)Z

    move-result p0

    monitor-exit v1

    return p0

    .line 1919
    :goto_2a
    monitor-exit v1
    :try_end_2b
    .catchall {:try_start_e .. :try_end_2b} :catchall_21

    throw p0
.end method

.method public setBtCoexistenceScanModeEnabled(Ljava/lang/String;Z)Z
    .registers 5

    .line 1948
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1950
    :try_start_3
    const-string v1, "setBtCoexistenceScanModeEnabled"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    .line 1952
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_25

    .line 1955
    :cond_10
    :try_start_10
    invoke-interface {p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;->setBtCoexistenceScanModeEnabled(Z)V
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_13} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_13} :catch_16
    .catchall {:try_start_10 .. :try_end_13} :catchall_e

    const/4 p0, 0x1

    .line 1956
    :try_start_14
    monitor-exit v0

    return p0

    :catch_16
    move-exception p1

    .line 1960
    const-string p2, "setBtCoexistenceScanModeEnabled"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_23

    :catch_1d
    move-exception p1

    .line 1958
    const-string p2, "setBtCoexistenceScanModeEnabled"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1962
    :goto_23
    monitor-exit v0

    return v1

    .line 1963
    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_14 .. :try_end_26} :catchall_e

    throw p0
.end method

.method public setConcurrencyPriority(Z)Z
    .registers 3

    .line 2357
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    if-eqz p1, :cond_e

    const/4 p1, 0x0

    .line 2359
    :try_start_6
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->setConcurrencyPriority(I)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_c
    move-exception p0

    goto :goto_15

    :cond_e
    const/4 p1, 0x1

    .line 2361
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->setConcurrencyPriority(I)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 2363
    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_6 .. :try_end_16} :catchall_c

    throw p0
.end method

.method public setCountryCode(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 7

    .line 2000
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2001
    :try_start_3
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_e

    .line 2002
    monitor-exit v0

    return v2

    :catchall_c
    move-exception p0

    goto :goto_1e

    .line 2004
    :cond_e
    invoke-static {p2}, Lcom/android/server/wifi/util/NativeUtil;->stringToByteArray(Ljava/lang/String;)[B

    move-result-object p2

    .line 2005
    array-length v1, p2

    const/4 v3, 0x2

    if-eq v1, v3, :cond_18

    .line 2006
    monitor-exit v0

    return v2

    .line 2008
    :cond_18
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->setCountryCode(Ljava/lang/String;[B)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 2009
    :goto_1e
    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_3 .. :try_end_1f} :catchall_c

    throw p0
.end method

.method public setCurrentNetworkBssid(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    .line 881
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 882
    :try_start_3
    const-string v1, "setCurrentNetworkBssid"

    .line 883
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaNetworkAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;

    move-result-object p0

    if-nez p0, :cond_10

    const/4 p0, 0x0

    .line 885
    monitor-exit v0

    return p0

    :catchall_e
    move-exception p0

    goto :goto_16

    .line 887
    :cond_10
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->setBssid(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 888
    :goto_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_e

    throw p0
.end method

.method protected setCurrentUserIdentity(I)Z
    .registers 2

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public setEapAnonymousIdentity(Ljava/lang/String;Ljava/lang/String;Z)Z
    .registers 7

    .line 3854
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3855
    :try_start_3
    const-string v1, "setEapAnonymousIdentity"

    .line 3856
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaNetworkAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 3857
    monitor-exit v0

    return v2

    :catchall_e
    move-exception p0

    goto :goto_41

    :cond_10
    if-nez p2, :cond_14

    .line 3858
    monitor-exit v0

    return v2

    .line 3859
    :cond_14
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getCurrentNetworkLocalConfig(Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    if-nez p0, :cond_1c

    .line 3860
    monitor-exit v0

    return v2

    .line 3861
    :cond_1c
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->isEnterprise()Z

    move-result p1

    if-nez p1, :cond_24

    monitor-exit v0

    return v2

    :cond_24
    if-eqz p3, :cond_39

    .line 3864
    invoke-virtual {p2}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->setEapAnonymousIdentity([B)Z

    move-result p1

    if-nez p1, :cond_39

    .line 3865
    const-string p0, "SupplicantStaIfaceHalAidlBase"

    const-string p1, "Cannot set EAP anonymous identity."

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 3866
    monitor-exit v0

    return v2

    .line 3871
    :cond_39
    iget-object p0, p0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {p0, p2}, Landroid/net/wifi/WifiEnterpriseConfig;->setAnonymousIdentity(Ljava/lang/String;)V

    const/4 p0, 0x1

    .line 3872
    monitor-exit v0

    return p0

    .line 3873
    :goto_41
    monitor-exit v0
    :try_end_42
    .catchall {:try_start_3 .. :try_end_42} :catchall_e

    throw p0
.end method

.method public setExternalSim(Ljava/lang/String;Z)Z
    .registers 5

    .line 2260
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2262
    :try_start_3
    const-string v1, "setExternalSim"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    .line 2264
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_25

    .line 2267
    :cond_10
    :try_start_10
    invoke-interface {p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;->setExternalSim(Z)V
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_13} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_13} :catch_16
    .catchall {:try_start_10 .. :try_end_13} :catchall_e

    const/4 p0, 0x1

    .line 2268
    :try_start_14
    monitor-exit v0

    return p0

    :catch_16
    move-exception p1

    .line 2272
    const-string p2, "setExternalSim"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_23

    :catch_1d
    move-exception p1

    .line 2270
    const-string p2, "setExternalSim"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2274
    :goto_23
    monitor-exit v0

    return v1

    .line 2275
    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_14 .. :try_end_26} :catchall_e

    throw p0
.end method

.method public setLogLevel(Z)Z
    .registers 5

    .line 2312
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    if-eqz p1, :cond_7

    const/4 v1, 0x2

    goto :goto_8

    :cond_7
    const/4 v1, 0x3

    :goto_8
    const/4 v2, 0x0

    if-eqz p1, :cond_17

    .line 2316
    :try_start_b
    iget-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 2317
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiGlobals;->getShowKeyVerboseLoggingModeEnabled()Z

    move-result p1

    if-eqz p1, :cond_17

    const/4 p1, 0x1

    goto :goto_18

    :catchall_15
    move-exception p0

    goto :goto_1e

    :cond_17
    move p1, v2

    .line 2316
    :goto_18
    invoke-direct {p0, v1, v2, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->setDebugParams(IZZ)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 2318
    :goto_1e
    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_b .. :try_end_1f} :catchall_15

    throw p0
.end method

.method public setMboCellularDataStatus(Ljava/lang/String;Z)Z
    .registers 5

    .line 3479
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3481
    :try_start_3
    const-string v1, "setMboCellularDataStatus"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    .line 3483
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_25

    .line 3486
    :cond_10
    :try_start_10
    invoke-interface {p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;->setMboCellularDataStatus(Z)V
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_13} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_13} :catch_16
    .catchall {:try_start_10 .. :try_end_13} :catchall_e

    const/4 p0, 0x1

    .line 3487
    :try_start_14
    monitor-exit v0

    return p0

    :catch_16
    move-exception p1

    .line 3491
    const-string p2, "setMboCellularDataStatus"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_23

    :catch_1d
    move-exception p1

    .line 3489
    const-string p2, "setMboCellularDataStatus"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3493
    :goto_23
    monitor-exit v0

    return v1

    .line 3494
    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_14 .. :try_end_26} :catchall_e

    throw p0
.end method

.method public setNetworkCentricQosPolicyFeatureEnabled(Ljava/lang/String;Z)Z
    .registers 6

    .line 3506
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3507
    :try_start_3
    const-string v1, "setNetworkCentricQosPolicyFeatureEnabled"

    .line 3508
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object p1

    const/4 v2, 0x0

    if-nez p1, :cond_10

    .line 3510
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_21

    .line 3513
    :cond_10
    :try_start_10
    invoke-interface {p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;->setQosPolicyFeatureEnabled(Z)V
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_13} :catch_1b
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_13} :catch_16
    .catchall {:try_start_10 .. :try_end_13} :catchall_e

    const/4 p0, 0x1

    .line 3514
    :try_start_14
    monitor-exit v0

    return p0

    :catch_16
    move-exception p1

    .line 3518
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_1f

    :catch_1b
    move-exception p1

    .line 3516
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3520
    :goto_1f
    monitor-exit v0

    return v2

    .line 3521
    :goto_21
    monitor-exit v0
    :try_end_22
    .catchall {:try_start_14 .. :try_end_22} :catchall_e

    throw p0
.end method

.method public setPowerSave(Ljava/lang/String;Z)Z
    .registers 5

    .line 1463
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1465
    :try_start_3
    const-string v1, "setPowerSave"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    .line 1467
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_25

    .line 1470
    :cond_10
    :try_start_10
    invoke-interface {p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;->setPowerSave(Z)V
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_13} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_13} :catch_16
    .catchall {:try_start_10 .. :try_end_13} :catchall_e

    const/4 p0, 0x1

    .line 1471
    :try_start_14
    monitor-exit v0

    return p0

    :catch_16
    move-exception p1

    .line 1475
    const-string p2, "setPowerSave"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_23

    :catch_1d
    move-exception p1

    .line 1473
    const-string p2, "setPowerSave"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1477
    :goto_23
    monitor-exit v0

    return v1

    .line 1478
    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_14 .. :try_end_26} :catchall_e

    throw p0
.end method

.method public setSuspendModeEnabled(Ljava/lang/String;Z)Z
    .registers 5

    .line 1974
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1976
    :try_start_3
    const-string v1, "setSuspendModeEnabled"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    .line 1978
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_25

    .line 1981
    :cond_10
    :try_start_10
    invoke-interface {p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;->setSuspendModeEnabled(Z)V
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_13} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_13} :catch_16
    .catchall {:try_start_10 .. :try_end_13} :catchall_e

    const/4 p0, 0x1

    .line 1982
    :try_start_14
    monitor-exit v0

    return p0

    :catch_16
    move-exception p1

    .line 1986
    const-string p2, "setSuspendModeEnabled"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_23

    :catch_1d
    move-exception p1

    .line 1984
    const-string p2, "setSuspendModeEnabled"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1988
    :goto_23
    monitor-exit v0

    return v1

    .line 1989
    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_14 .. :try_end_26} :catchall_e

    throw p0
.end method

.method public setupIface(Ljava/lang/String;)Z
    .registers 14

    .line 386
    const-string v8, "Unable to register callback for iface "

    const-string v0, "Unable to add iface "

    const-string v3, "Fail to configure userId to "

    const-string v4, "Iface "

    iget-object v9, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v9

    .line 387
    :try_start_b
    invoke-direct/range {p0 .. p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getStaIface(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object v5

    const/4 v10, 0x0

    if-eqz v5, :cond_2d

    .line 388
    const-string v0, "SupplicantStaIfaceHalAidlBase"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " already exists."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 389
    monitor-exit v9

    return v10

    :catchall_2a
    move-exception v0

    goto/16 :goto_af

    .line 391
    :cond_2d
    iget-boolean v4, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mIsUsingMainlineSupplicant:Z

    if-eqz v4, :cond_5c

    .line 392
    iget-object v4, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v4}, Lcom/android/server/wifi/WifiInjector;->getWifiConfigManager()Lcom/android/server/wifi/WifiConfigManager;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/server/wifi/WifiConfigManager;->getCurrentUserId()I

    move-result v4

    .line 393
    invoke-virtual {p0, v4}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->setCurrentUserIdentity(I)Z

    move-result v5

    if-nez v5, :cond_5c

    .line 394
    const-string v0, "SupplicantStaIfaceHalAidlBase"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " for iface: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 396
    monitor-exit v9

    return v10

    .line 399
    :cond_5c
    invoke-direct/range {p0 .. p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->addIface(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object v11

    if-nez v11, :cond_75

    .line 401
    const-string v1, "SupplicantStaIfaceHalAidlBase"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 402
    monitor-exit v9

    return v10

    .line 405
    :cond_75
    new-instance v0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;

    new-instance v3, Ljava/lang/Object;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    iget-object v4, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mContext:Landroid/content/Context;

    iget-object v5, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object v6, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

    iget-object v7, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mEventHandler:Landroid/os/Handler;

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v7}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;-><init>(Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;Ljava/lang/String;Ljava/lang/Object;Landroid/content/Context;Lcom/android/server/wifi/WifiMonitor;Lcom/android/server/wifi/SsidTranslator;Landroid/os/Handler;)V

    .line 408
    invoke-direct {p0, v11, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->registerCallback(Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback;)Z

    move-result v3

    if-eqz v3, :cond_9c

    .line 409
    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mISupplicantStaIfaces:Ljava/util/Map;

    invoke-interface {v3, p1, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 411
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mISupplicantStaIfaceCallbacks:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x1

    .line 412
    monitor-exit v9

    return v0

    .line 414
    :cond_9c
    const-string v0, "SupplicantStaIfaceHalAidlBase"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 415
    monitor-exit v9

    return v10

    .line 417
    :goto_af
    monitor-exit v9
    :try_end_b0
    .catchall {:try_start_b .. :try_end_b0} :catchall_2a

    throw v0
.end method

.method public shouldIgnoreNetworkNotFound(Ljava/lang/String;)Z
    .registers 7

    .line 597
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 598
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v1

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mCurrentNetworkConnectTimestamp:Ljava/util/Map;

    const-wide/16 v3, -0x1

    .line 600
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    .line 599
    invoke-interface {p0, p1, v3}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide p0

    sub-long/2addr v1, p0

    const-wide/16 p0, 0x3e8

    cmp-long p0, v1, p0

    if-gez p0, :cond_24

    const/4 p0, 0x1

    goto :goto_25

    :cond_24
    const/4 p0, 0x0

    :goto_25
    monitor-exit v0

    return p0

    :catchall_27
    move-exception p0

    .line 602
    monitor-exit v0
    :try_end_29
    .catchall {:try_start_3 .. :try_end_29} :catchall_27

    throw p0
.end method

.method public startDppConfiguratorInitiator(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;II[B)Z
    .registers 13

    .line 3321
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 3323
    :try_start_3
    const-string v0, "startDppConfiguratorInitiator"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object p1

    const/4 v2, 0x0

    if-nez p1, :cond_11

    .line 3325
    monitor-exit v1
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception v0

    move-object p0, v0

    goto :goto_4f

    :cond_11
    if-eqz p5, :cond_14

    goto :goto_16

    .line 3329
    :cond_14
    :try_start_14
    const-string p5, ""

    :goto_16
    if-eqz p6, :cond_19

    goto :goto_1b

    :cond_19
    const-string p6, ""

    .line 3330
    :goto_1b
    invoke-direct {p0, p7}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->frameworkToAidlDppNetRole(I)I

    move-result p7

    invoke-direct {p0, p8}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->frameworkToAidlDppAkm(I)I

    move-result p8

    if-eqz p9, :cond_26

    goto :goto_28

    .line 3331
    :cond_26
    new-array p9, v2, [B

    .line 3328
    :goto_28
    invoke-interface/range {p1 .. p9}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;->startDppConfiguratorInitiator(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;II[B)[B

    move-result-object p1

    if-eqz p1, :cond_3f

    .line 3332
    array-length p2, p1

    if-lez p2, :cond_3f

    iget-object p2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mDppCallback:Lcom/android/server/wifi/WifiNative$DppEventCallback;

    if-eqz p2, :cond_3f

    .line 3333
    invoke-interface {p2, p1}, Lcom/android/server/wifi/WifiNative$DppEventCallback;->onDppConfiguratorKeyUpdate([B)V
    :try_end_38
    .catch Landroid/os/RemoteException; {:try_start_14 .. :try_end_38} :catch_3c
    .catch Landroid/os/ServiceSpecificException; {:try_start_14 .. :try_end_38} :catch_39
    .catchall {:try_start_14 .. :try_end_38} :catchall_e

    goto :goto_3f

    :catch_39
    move-exception v0

    move-object p1, v0

    goto :goto_42

    :catch_3c
    move-exception v0

    move-object p1, v0

    goto :goto_48

    :cond_3f
    :goto_3f
    const/4 p0, 0x1

    .line 3335
    :try_start_40
    monitor-exit v1

    return p0

    .line 3339
    :goto_42
    const-string p2, "startDppConfiguratorInitiator"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_4d

    .line 3337
    :goto_48
    const-string p2, "startDppConfiguratorInitiator"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3341
    :goto_4d
    monitor-exit v1

    return v2

    .line 3342
    :goto_4f
    monitor-exit v1
    :try_end_50
    .catchall {:try_start_40 .. :try_end_50} :catchall_e

    throw p0
.end method

.method public startDppEnrolleeInitiator(Ljava/lang/String;II)Z
    .registers 6

    .line 3353
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3355
    :try_start_3
    const-string v1, "startDppEnrolleeInitiator"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    .line 3357
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_25

    .line 3360
    :cond_10
    :try_start_10
    invoke-interface {p1, p2, p3}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;->startDppEnrolleeInitiator(II)V
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_13} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_13} :catch_16
    .catchall {:try_start_10 .. :try_end_13} :catchall_e

    const/4 p0, 0x1

    .line 3361
    :try_start_14
    monitor-exit v0

    return p0

    :catch_16
    move-exception p1

    .line 3365
    const-string p2, "startDppEnrolleeInitiator"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_23

    :catch_1d
    move-exception p1

    .line 3363
    const-string p2, "startDppEnrolleeInitiator"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3367
    :goto_23
    monitor-exit v0

    return v1

    .line 3368
    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_14 .. :try_end_26} :catchall_e

    throw p0
.end method

.method public startDppEnrolleeResponder(Ljava/lang/String;I)Z
    .registers 5

    .line 3411
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3413
    :try_start_3
    const-string v1, "startDppEnrolleeResponder"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    .line 3415
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_25

    .line 3418
    :cond_10
    :try_start_10
    invoke-interface {p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;->startDppEnrolleeResponder(I)V
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_13} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_13} :catch_16
    .catchall {:try_start_10 .. :try_end_13} :catchall_e

    const/4 p0, 0x1

    .line 3419
    :try_start_14
    monitor-exit v0

    return p0

    :catch_16
    move-exception p1

    .line 3423
    const-string p2, "startDppEnrolleeResponder"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_23

    :catch_1d
    move-exception p1

    .line 3421
    const-string p2, "startDppEnrolleeResponder"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3425
    :goto_23
    monitor-exit v0

    return v1

    .line 3426
    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_14 .. :try_end_26} :catchall_e

    throw p0
.end method

.method public startRxFilter(Ljava/lang/String;)Z
    .registers 5

    .line 1759
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1761
    :try_start_3
    const-string v1, "startRxFilter"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    .line 1763
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_25

    .line 1766
    :cond_10
    :try_start_10
    invoke-interface {p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;->startRxFilter()V
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_13} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_13} :catch_16
    .catchall {:try_start_10 .. :try_end_13} :catchall_e

    const/4 p0, 0x1

    .line 1767
    :try_start_14
    monitor-exit v0

    return p0

    :catch_16
    move-exception p1

    .line 1771
    const-string v2, "startRxFilter"

    invoke-virtual {p0, p1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_23

    :catch_1d
    move-exception p1

    .line 1769
    const-string v2, "startRxFilter"

    invoke-virtual {p0, p1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1773
    :goto_23
    monitor-exit v0

    return v1

    .line 1774
    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_14 .. :try_end_26} :catchall_e

    throw p0
.end method

.method public startUsdPublish(Ljava/lang/String;ILandroid/net/wifi/usd/PublishConfig;)Z
    .registers 7

    .line 4122
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 4123
    :try_start_3
    iget-boolean v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mIsUsingMainlineSupplicant:Z

    const/4 v2, 0x0

    if-nez v1, :cond_13

    const/4 v1, 0x4

    invoke-virtual {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->isServiceVersionAtLeast(I)Z

    move-result v1

    if-nez v1, :cond_13

    .line 4124
    monitor-exit v0

    return v2

    :catchall_11
    move-exception p0

    goto :goto_34

    .line 4126
    :cond_13
    const-string v1, "startUsdPublish"

    .line 4127
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object p1

    if-nez p1, :cond_1d

    .line 4129
    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_3 .. :try_end_1c} :catchall_11

    return v2

    .line 4132
    :cond_1d
    :try_start_1d
    invoke-direct {p0, p3}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->frameworkToHalPublishConfig(Landroid/net/wifi/usd/PublishConfig;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdPublishConfig;

    move-result-object p3

    invoke-interface {p1, p2, p3}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;->startUsdPublish(ILcom/android/wifi/x/android/hardware/wifi/supplicant/UsdPublishConfig;)V
    :try_end_24
    .catch Landroid/os/RemoteException; {:try_start_1d .. :try_end_24} :catch_29
    .catch Landroid/os/ServiceSpecificException; {:try_start_1d .. :try_end_24} :catch_27
    .catchall {:try_start_1d .. :try_end_24} :catchall_11

    const/4 p0, 0x1

    .line 4133
    :try_start_25
    monitor-exit v0

    return p0

    :catch_27
    move-exception p1

    goto :goto_2b

    :catch_29
    move-exception p1

    goto :goto_2f

    .line 4137
    :goto_2b
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_32

    .line 4135
    :goto_2f
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 4139
    :goto_32
    monitor-exit v0

    return v2

    .line 4140
    :goto_34
    monitor-exit v0
    :try_end_35
    .catchall {:try_start_25 .. :try_end_35} :catchall_11

    throw p0
.end method

.method public startUsdSubscribe(Ljava/lang/String;ILandroid/net/wifi/usd/SubscribeConfig;)Z
    .registers 6

    .line 4231
    iget-boolean v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mIsUsingMainlineSupplicant:Z

    const/4 v1, 0x0

    if-nez v0, :cond_d

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->isServiceVersionAtLeast(I)Z

    move-result v0

    if-nez v0, :cond_d

    return v1

    .line 4235
    :cond_d
    const-string v0, "startUsdSubscribe"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object p1

    if-nez p1, :cond_16

    return v1

    .line 4240
    :cond_16
    :try_start_16
    invoke-direct {p0, p3}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->frameworkToHalSubscribeConfig(Landroid/net/wifi/usd/SubscribeConfig;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdSubscribeConfig;

    move-result-object p3

    invoke-interface {p1, p2, p3}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;->startUsdSubscribe(ILcom/android/wifi/x/android/hardware/wifi/supplicant/UsdSubscribeConfig;)V
    :try_end_1d
    .catch Landroid/os/RemoteException; {:try_start_16 .. :try_end_1d} :catch_21
    .catch Landroid/os/ServiceSpecificException; {:try_start_16 .. :try_end_1d} :catch_1f

    const/4 p0, 0x1

    return p0

    :catch_1f
    move-exception p1

    goto :goto_23

    :catch_21
    move-exception p1

    goto :goto_27

    .line 4245
    :goto_23
    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2a

    .line 4243
    :goto_27
    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    :goto_2a
    return v1
.end method

.method public stopDppInitiator(Ljava/lang/String;)Z
    .registers 5

    .line 3294
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3296
    :try_start_3
    const-string v1, "stopDppInitiator"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    .line 3298
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_25

    .line 3301
    :cond_10
    :try_start_10
    invoke-interface {p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;->stopDppInitiator()V
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_13} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_13} :catch_16
    .catchall {:try_start_10 .. :try_end_13} :catchall_e

    const/4 p0, 0x1

    .line 3302
    :try_start_14
    monitor-exit v0

    return p0

    :catch_16
    move-exception p1

    .line 3306
    const-string v2, "stopDppInitiator"

    invoke-virtual {p0, p1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_23

    :catch_1d
    move-exception p1

    .line 3304
    const-string v2, "stopDppInitiator"

    invoke-virtual {p0, p1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3308
    :goto_23
    monitor-exit v0

    return v1

    .line 3309
    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_14 .. :try_end_26} :catchall_e

    throw p0
.end method

.method public stopDppResponder(Ljava/lang/String;I)Z
    .registers 5

    .line 3436
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3438
    :try_start_3
    const-string v1, "stopDppResponder"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    .line 3440
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_25

    .line 3443
    :cond_10
    :try_start_10
    invoke-interface {p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;->stopDppResponder(I)V
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_13} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_13} :catch_16
    .catchall {:try_start_10 .. :try_end_13} :catchall_e

    const/4 p0, 0x1

    .line 3444
    :try_start_14
    monitor-exit v0

    return p0

    :catch_16
    move-exception p1

    .line 3448
    const-string p2, "stopDppResponder"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_23

    :catch_1d
    move-exception p1

    .line 3446
    const-string p2, "stopDppResponder"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3450
    :goto_23
    monitor-exit v0

    return v1

    .line 3451
    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_14 .. :try_end_26} :catchall_e

    throw p0
.end method

.method public stopRxFilter(Ljava/lang/String;)Z
    .registers 5

    .line 1784
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1786
    :try_start_3
    const-string v1, "stopRxFilter"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    .line 1788
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_25

    .line 1791
    :cond_10
    :try_start_10
    invoke-interface {p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;->stopRxFilter()V
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_13} :catch_1d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_13} :catch_16
    .catchall {:try_start_10 .. :try_end_13} :catchall_e

    const/4 p0, 0x1

    .line 1792
    :try_start_14
    monitor-exit v0

    return p0

    :catch_16
    move-exception p1

    .line 1796
    const-string v2, "stopRxFilter"

    invoke-virtual {p0, p1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_23

    :catch_1d
    move-exception p1

    .line 1794
    const-string v2, "stopRxFilter"

    invoke-virtual {p0, p1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1798
    :goto_23
    monitor-exit v0

    return v1

    .line 1799
    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_14 .. :try_end_26} :catchall_e

    throw p0
.end method

.method public teardownIface(Ljava/lang/String;)Z
    .registers 6

    .line 452
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 454
    :try_start_3
    const-string v1, "teardownIface"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 455
    monitor-exit v0

    return v2

    :catchall_e
    move-exception p0

    goto :goto_50

    .line 457
    :cond_10
    const-string v1, "teardownIface"

    invoke-virtual {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkSupplicantAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1a

    .line 458
    monitor-exit v0
    :try_end_19
    .catchall {:try_start_3 .. :try_end_19} :catchall_e

    return v2

    .line 462
    :cond_1a
    :try_start_1a
    new-instance v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/IfaceInfo;

    invoke-direct {v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/IfaceInfo;-><init>()V

    .line 463
    iput-object p1, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/IfaceInfo;->name:Ljava/lang/String;

    .line 464
    iput v2, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/IfaceInfo;->type:I

    .line 465
    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;

    invoke-interface {v3, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;->removeInterface(Lcom/android/wifi/x/android/hardware/wifi/supplicant/IfaceInfo;)V

    .line 466
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mISupplicantStaIfaces:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 467
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mISupplicantStaIfaceCallbacks:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_32
    .catch Landroid/os/RemoteException; {:try_start_1a .. :try_end_32} :catch_39
    .catch Landroid/os/ServiceSpecificException; {:try_start_1a .. :try_end_32} :catch_37
    .catch Ljava/util/NoSuchElementException; {:try_start_1a .. :try_end_32} :catch_35
    .catchall {:try_start_1a .. :try_end_32} :catchall_e

    const/4 p0, 0x1

    .line 468
    :try_start_33
    monitor-exit v0

    return p0

    :catch_35
    move-exception p0

    goto :goto_3b

    :catch_37
    move-exception p1

    goto :goto_43

    :catch_39
    move-exception p1

    goto :goto_49

    .line 474
    :goto_3b
    const-string p1, "SupplicantStaIfaceHalAidlBase"

    const-string v1, "Encountered exception at teardownIface: "

    invoke-static {p1, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_4e

    .line 472
    :goto_43
    const-string v1, "teardownIface"

    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_4e

    .line 470
    :goto_49
    const-string v1, "teardownIface"

    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 476
    :goto_4e
    monitor-exit v0

    return v2

    .line 477
    :goto_50
    monitor-exit v0
    :try_end_51
    .catchall {:try_start_33 .. :try_end_51} :catchall_e

    throw p0
.end method

.method public terminate()V
    .registers 4

    .line 313
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 315
    :try_start_3
    const-string v1, "terminate"

    invoke-virtual {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkSupplicantAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_f

    .line 316
    monitor-exit v0

    return-void

    :catchall_d
    move-exception p0

    goto :goto_4f

    .line 318
    :cond_f
    const-string v1, "SupplicantStaIfaceHalAidlBase"

    const-string v2, "Terminate supplicant service"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_d

    .line 320
    :try_start_16
    new-instance v1, Ljava/util/concurrent/CountDownLatch;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mWaitForDeathLatch:Ljava/util/concurrent/CountDownLatch;

    .line 321
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;

    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;->terminate()V
    :try_end_23
    .catch Landroid/os/RemoteException; {:try_start_16 .. :try_end_23} :catch_24
    .catchall {:try_start_16 .. :try_end_23} :catchall_d

    goto :goto_2a

    :catch_24
    move-exception v1

    .line 323
    :try_start_25
    const-string v2, "terminate"

    invoke-virtual {p0, v1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 325
    :goto_2a
    monitor-exit v0
    :try_end_2b
    .catchall {:try_start_25 .. :try_end_2b} :catchall_d

    .line 329
    :try_start_2b
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mWaitForDeathLatch:Ljava/util/concurrent/CountDownLatch;

    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x32

    invoke-virtual {p0, v1, v2, v0}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result p0

    if-nez p0, :cond_3f

    .line 330
    const-string p0, "SupplicantStaIfaceHalAidlBase"

    const-string v0, "Timed out waiting for confirmation of supplicant death"

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4e

    .line 332
    :cond_3f
    const-string p0, "SupplicantStaIfaceHalAidlBase"

    const-string v0, "Got service death confirmation"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_46
    .catch Ljava/lang/InterruptedException; {:try_start_2b .. :try_end_46} :catch_47

    goto :goto_4e

    .line 335
    :catch_47
    const-string p0, "SupplicantStaIfaceHalAidlBase"

    const-string v0, "Failed to wait for supplicant death"

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_4e
    return-void

    .line 325
    :goto_4f
    :try_start_4f
    monitor-exit v0
    :try_end_50
    .catchall {:try_start_4f .. :try_end_50} :catchall_d

    throw p0
.end method

.method public updateLinkedNetworks(Ljava/lang/String;ILjava/util/Map;)Z
    .registers 12

    .line 3575
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3576
    :try_start_3
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getCurrentNetworkLocalConfig(Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v1

    .line 3578
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getCurrentNetworkRemoteHandle(Ljava/lang/String;)Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v1, :cond_c6

    if-nez v2, :cond_12

    goto/16 :goto_c6

    .line 3585
    :cond_12
    iget v4, v1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    if-eq p2, v4, :cond_22

    .line 3586
    const-string p0, "SupplicantStaIfaceHalAidlBase"

    const-string p1, "current config network id is not matching"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3587
    monitor-exit v0

    return v3

    :catchall_1f
    move-exception p0

    goto/16 :goto_cf

    .line 3590
    :cond_22
    invoke-virtual {v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->getNetworkId()I

    move-result p2

    const/4 v4, -0x1

    if-ne p2, v4, :cond_32

    .line 3592
    const-string p0, "SupplicantStaIfaceHalAidlBase"

    const-string p1, "current handle getNetworkId failed"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3593
    monitor-exit v0

    return v3

    .line 3596
    :cond_32
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->removeAllNetworksExcept(Ljava/lang/String;I)Z

    move-result p2

    if-nez p2, :cond_41

    .line 3597
    const-string p0, "SupplicantStaIfaceHalAidlBase"

    const-string p1, "couldn\'t remove non-current supplicant networks"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3598
    monitor-exit v0

    return v3

    .line 3601
    :cond_41
    iget-object p2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLinkedNetworkLocalAndRemoteConfigs:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p2, 0x1

    if-eqz p3, :cond_bd

    .line 3603
    invoke-interface {p3}, Ljava/util/Map;->size()I

    move-result v4

    if-nez v4, :cond_50

    goto :goto_bd

    .line 3608
    :cond_50
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 3610
    new-instance v5, Landroid/util/Pair;

    invoke-direct {v5, v2, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3611
    invoke-interface {p3}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_65
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_b6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 3612
    const-string v5, "SupplicantStaIfaceHalAidlBase"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "add linked network: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3614
    invoke-interface {p3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/net/wifi/WifiConfiguration;

    invoke-direct {p0, p1, v5}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->addNetworkAndSaveConfig(Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;)Landroid/util/Pair;

    move-result-object v5

    if-nez v5, :cond_ab

    .line 3616
    const-string p0, "SupplicantStaIfaceHalAidlBase"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "failed to add/save linked network: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3617
    monitor-exit v0

    return v3

    .line 3619
    :cond_ab
    iget-object v2, v5, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;

    invoke-virtual {v2, p2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->enable(Z)Z

    .line 3620
    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_65

    .line 3623
    :cond_b6
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLinkedNetworkLocalAndRemoteConfigs:Ljava/util/Map;

    invoke-interface {p0, p1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3625
    monitor-exit v0

    return p2

    .line 3604
    :cond_bd
    :goto_bd
    const-string p0, "SupplicantStaIfaceHalAidlBase"

    const-string p1, "cleared linked networks"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3605
    monitor-exit v0

    return p2

    .line 3581
    :cond_c6
    :goto_c6
    const-string p0, "SupplicantStaIfaceHalAidlBase"

    const-string p1, "current network not configured yet."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3582
    monitor-exit v0

    return v3

    .line 3626
    :goto_cf
    monitor-exit v0
    :try_end_d0
    .catchall {:try_start_3 .. :try_end_d0} :catchall_1f

    throw p0
.end method

.method public updateOnLinkedNetworkRoaming(Ljava/lang/String;IZ)Z
    .registers 9

    .line 3538
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3539
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLinkedNetworkLocalAndRemoteConfigs:Ljava/util/Map;

    .line 3540
    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 3542
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getCurrentNetworkRemoteHandle(Ljava/lang/String;)Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;

    move-result-object v2

    .line 3543
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getCurrentNetworkLocalConfig(Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v3

    const/4 v4, 0x0

    if-eqz v1, :cond_6f

    if-eqz v2, :cond_6f

    if-nez v3, :cond_1b

    goto :goto_6f

    :cond_1b
    if-eqz p3, :cond_24

    .line 3547
    iget v2, v3, Landroid/net/wifi/WifiConfiguration;->networkId:I

    if-ne v2, p2, :cond_2c

    goto :goto_2a

    :catchall_22
    move-exception p0

    goto :goto_71

    .line 3548
    :cond_24
    invoke-virtual {v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->getNetworkId()I

    move-result v2

    if-ne v2, p2, :cond_2c

    .line 3549
    :goto_2a
    monitor-exit v0

    return v4

    .line 3552
    :cond_2c
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_30
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/util/Pair;

    if-eqz p3, :cond_47

    .line 3553
    iget-object v3, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v3, Landroid/net/wifi/WifiConfiguration;

    iget v3, v3, Landroid/net/wifi/WifiConfiguration;->networkId:I

    if-ne v3, p2, :cond_30

    goto :goto_51

    :cond_47
    iget-object v3, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;

    .line 3554
    invoke-virtual {v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;->getNetworkId()I

    move-result v3

    if-ne v3, p2, :cond_30

    .line 3555
    :goto_51
    const-string p2, "SupplicantStaIfaceHalAidlBase"

    const-string p3, "Roamed to linked network, make linked network as current network"

    invoke-static {p2, p3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3556
    iget-object p2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mCurrentNetworkRemoteHandles:Ljava/util/Map;

    iget-object p3, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p3, Lcom/android/server/wifi/SupplicantStaNetworkHalAidlImpl;

    invoke-interface {p2, p1, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3557
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mCurrentNetworkLocalConfigs:Ljava/util/Map;

    iget-object p2, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p2, Landroid/net/wifi/WifiConfiguration;

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p0, 0x1

    .line 3558
    monitor-exit v0

    return p0

    .line 3561
    :cond_6d
    monitor-exit v0

    return v4

    .line 3545
    :cond_6f
    :goto_6f
    monitor-exit v0

    return v4

    .line 3562
    :goto_71
    monitor-exit v0
    :try_end_72
    .catchall {:try_start_3 .. :try_end_72} :catchall_22

    throw p0
.end method

.method public updateUsdPublish(Ljava/lang/String;I[B)V
    .registers 5

    .line 4302
    iget-boolean v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mIsUsingMainlineSupplicant:Z

    if-nez v0, :cond_c

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->isServiceVersionAtLeast(I)Z

    move-result v0

    if-nez v0, :cond_c

    goto :goto_22

    .line 4306
    :cond_c
    const-string v0, "updateUsdPublish"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->checkStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object p1

    if-nez p1, :cond_15

    goto :goto_22

    .line 4311
    :cond_15
    :try_start_15
    invoke-interface {p1, p2, p3}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;->updateUsdPublish(I[B)V
    :try_end_18
    .catch Landroid/os/RemoteException; {:try_start_15 .. :try_end_18} :catch_1e
    .catch Landroid/os/ServiceSpecificException; {:try_start_15 .. :try_end_18} :catch_19

    return-void

    :catch_19
    move-exception p1

    .line 4315
    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_22

    :catch_1e
    move-exception p1

    .line 4313
    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    :goto_22
    return-void
.end method
