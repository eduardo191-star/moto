.class public Lcom/android/server/wifi/p2p/WifiP2pNative;
.super Ljava/lang/Object;
.source "WifiP2pNative.java"


# instance fields
.field private mCachedFeatureSet:J

.field private final mFeatureFlags:Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

.field private final mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

.field private mInterfaceDestroyedListener:Lcom/android/server/wifi/p2p/WifiP2pNative$InterfaceDestroyedListenerInternal;

.field private final mLock:Ljava/lang/Object;

.field private final mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

.field private mP2pIface:Lcom/android/server/wifi/WifiNative$Iface;

.field private mP2pIfaceName:Ljava/lang/String;

.field private final mPropertyService:Lcom/android/server/wifi/PropertyService;

.field private mServiceVersion:I

.field private final mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

.field private mVerboseLoggingEnabled:Z

.field private final mWifiInjector:Lcom/android/server/wifi/WifiInjector;

.field private final mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

.field private final mWifiNative:Lcom/android/server/wifi/WifiNative;

.field private final mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;


# direct methods
.method static bridge synthetic -$$Nest$fgetmInterfaceDestroyedListener(Lcom/android/server/wifi/p2p/WifiP2pNative;)Lcom/android/server/wifi/p2p/WifiP2pNative$InterfaceDestroyedListenerInternal;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mInterfaceDestroyedListener:Lcom/android/server/wifi/p2p/WifiP2pNative$InterfaceDestroyedListenerInternal;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLock(Lcom/android/server/wifi/p2p/WifiP2pNative;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmP2pIface(Lcom/android/server/wifi/p2p/WifiP2pNative;)Lcom/android/server/wifi/WifiNative$Iface;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mP2pIface:Lcom/android/server/wifi/WifiNative$Iface;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSupplicantP2pIfaceHal(Lcom/android/server/wifi/p2p/WifiP2pNative;)Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/p2p/WifiP2pNative;)Lcom/android/server/wifi/WifiMetrics;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiNative(Lcom/android/server/wifi/p2p/WifiP2pNative;)Lcom/android/server/wifi/WifiNative;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmP2pIface(Lcom/android/server/wifi/p2p/WifiP2pNative;Lcom/android/server/wifi/WifiNative$Iface;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mP2pIface:Lcom/android/server/wifi/WifiNative$Iface;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmP2pIfaceName(Lcom/android/server/wifi/p2p/WifiP2pNative;Ljava/lang/String;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mP2pIfaceName:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/android/server/wifi/nl80211/Nl80211Native;Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/WifiVendorHal;Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;Lcom/android/server/wifi/HalDeviceManager;Lcom/android/server/wifi/PropertyService;Lcom/android/server/wifi/WifiInjector;)V
    .registers 11

    .line 150
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 67
    iput-boolean v0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mVerboseLoggingEnabled:Z

    .line 77
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mLock:Ljava/lang/Object;

    const/4 v0, -0x1

    .line 81
    iput v0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mServiceVersion:I

    const-wide/16 v0, 0x0

    .line 82
    iput-wide v0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mCachedFeatureSet:J

    .line 151
    iput-object p2, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    .line 152
    iput-object p3, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    .line 153
    iput-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    .line 154
    iput-object p4, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    .line 155
    iput-object p5, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    .line 156
    iput-object p6, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    .line 157
    iput-object p7, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mPropertyService:Lcom/android/server/wifi/PropertyService;

    .line 158
    iput-object p8, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 159
    invoke-virtual {p8}, Lcom/android/server/wifi/WifiInjector;->getDeviceConfigFacade()Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/DeviceConfigFacade;->getFeatureFlags()Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mFeatureFlags:Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

    return-void
.end method

.method private abortWifiRunningScanIfNeeded(Z)V
    .registers 4

    if-nez p1, :cond_3

    goto :goto_1f

    .line 815
    :cond_3
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiNative;->getClientInterfaceNames()Ljava/util/Set;

    move-result-object p1

    .line 817
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 818
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/nl80211/Nl80211Native;->abortScan(Ljava/lang/String;)V

    goto :goto_d

    :cond_1f
    :goto_1f
    return-void
.end method

.method private getCachedServiceVersion()I
    .registers 3

    .line 372
    iget v0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mServiceVersion:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_19

    .line 373
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getSettingsConfigStore()Lcom/android/server/wifi/WifiSettingsConfigStore;

    move-result-object v0

    sget-object v1, Lcom/android/server/wifi/WifiSettingsConfigStore;->SUPPLICANT_HAL_AIDL_SERVICE_VERSION:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiSettingsConfigStore;->get(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mServiceVersion:I

    .line 376
    :cond_19
    iget p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mServiceVersion:I

    return p0
.end method

.method private getDriverIndependentFeatures()J
    .registers 3

    .line 360
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pNative;->getCachedServiceVersion()I

    move-result v0

    const/4 v1, 0x1

    if-lt v0, v1, :cond_12

    .line 364
    iget p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mServiceVersion:I

    const/4 v0, 0x2

    if-lt p0, v0, :cond_f

    const-wide/16 v0, 0xf

    return-wide v0

    :cond_f
    const-wide/16 v0, 0x7

    return-wide v0

    :cond_12
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method private isPccModeAllowLegacyAndR2ConnectionSupported()Z
    .registers 5

    .line 808
    iget-wide v0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mCachedFeatureSet:J

    const-wide/16 v2, 0x20

    and-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-eqz p0, :cond_d

    const/4 p0, 0x1

    return p0

    :cond_d
    const/4 p0, 0x0

    return p0
.end method

.method private isWiFiDirectR2Supported()Z
    .registers 5

    .line 801
    iget-wide v0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mCachedFeatureSet:J

    const-wide/16 v2, 0x10

    and-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-eqz p0, :cond_d

    const/4 p0, 0x1

    return p0

    :cond_d
    const/4 p0, 0x0

    return p0
.end method

.method private waitForSupplicantConnection()Z
    .registers 6

    .line 179
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->isInitializationStarted()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_12

    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    .line 180
    invoke-virtual {v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->initialize()Z

    move-result v0

    if-nez v0, :cond_12

    return v1

    :cond_12
    move v0, v1

    :goto_13
    add-int/lit8 v2, v0, 0x1

    const/16 v3, 0x32

    if-ge v0, v3, :cond_2a

    .line 186
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->isInitializationComplete()Z

    move-result v0

    if-eqz v0, :cond_23

    const/4 p0, 0x1

    return p0

    :cond_23
    const-wide/16 v3, 0x64

    .line 190
    :try_start_25
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_28
    .catch Ljava/lang/InterruptedException; {:try_start_25 .. :try_end_28} :catch_28

    :catch_28
    move v0, v2

    goto :goto_13

    :cond_2a
    return v1
.end method


# virtual methods
.method public authorizeConnectRequestOnGroupOwner(Landroid/net/wifi/p2p/WifiP2pConfig;Ljava/lang/String;)Z
    .registers 3

    .line 1204
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->authorizeConnectRequestOnGroupOwner(Landroid/net/wifi/p2p/WifiP2pConfig;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public configureEapolIpAddressAllocationParams(IIII)Z
    .registers 5

    .line 1120
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->configureEapolIpAddressAllocationParams(IIII)Z

    move-result p0

    return p0
.end method

.method public enableVerboseLogging(ZZ)V
    .registers 3

    .line 166
    iput-boolean p1, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mVerboseLoggingEnabled:Z

    .line 167
    invoke-static {p1, p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->enableVerboseLogging(ZZ)V

    return-void
.end method

.method public getDirInfo()Landroid/net/wifi/p2p/WifiP2pDirInfo;
    .registers 1

    .line 1178
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->getDirInfo()Landroid/net/wifi/p2p/WifiP2pDirInfo;

    move-result-object p0

    return-object p0
.end method

.method public getGroupCapability(Ljava/lang/String;)I
    .registers 2

    .line 908
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->getGroupCapability(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public getNfcHandoverRequest()Ljava/lang/String;
    .registers 1

    .line 986
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->getNfcHandoverRequest()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getNfcHandoverSelect()Ljava/lang/String;
    .registers 1

    .line 995
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->getNfcHandoverSelect()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getP2pClientList(I)Ljava/lang/String;
    .registers 2

    .line 1023
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->getClientList(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getSupportedFeatures()J
    .registers 5

    .line 349
    iget-wide v0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mCachedFeatureSet:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_21

    .line 350
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pNative;->getDriverIndependentFeatures()J

    move-result-wide v0

    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 351
    invoke-virtual {v2}, Lcom/android/server/wifi/WifiInjector;->getSettingsConfigStore()Lcom/android/server/wifi/WifiSettingsConfigStore;

    move-result-object v2

    sget-object v3, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_P2P_SUPPORTED_FEATURES:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    invoke-virtual {v2, v3}, Lcom/android/server/wifi/WifiSettingsConfigStore;->get(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    or-long/2addr v0, v2

    iput-wide v0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mCachedFeatureSet:J

    .line 354
    :cond_21
    iget-wide v0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mCachedFeatureSet:J

    return-wide v0
.end method

.method public initiatorReportNfcHandover(Ljava/lang/String;)Z
    .registers 2

    .line 1004
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->initiatorReportNfcHandover(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public is5g6gDbsSupported()Z
    .registers 4

    .line 1098
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1099
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mP2pIfaceName:Ljava/lang/String;

    const/4 v2, 0x0

    if-nez v1, :cond_c

    monitor-exit v0

    return v2

    :catchall_a
    move-exception p0

    goto :goto_20

    .line 1100
    :cond_c
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    invoke-virtual {v1}, Lcom/android/server/wifi/HalDeviceManager;->isSupported()Z

    move-result v1

    if-nez v1, :cond_16

    monitor-exit v0

    return v2

    .line 1101
    :cond_16
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mP2pIfaceName:Ljava/lang/String;

    invoke-virtual {v1, p0}, Lcom/android/server/wifi/HalDeviceManager;->is5g6gDbsSupportedOnP2pIface(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1102
    :goto_20
    monitor-exit v0
    :try_end_21
    .catchall {:try_start_3 .. :try_end_21} :catchall_a

    throw p0
.end method

.method public p2pCancelConnect()Z
    .registers 1

    .line 684
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->cancelConnect()Z

    move-result p0

    return p0
.end method

.method public p2pConnect(Landroid/net/wifi/p2p/WifiP2pConfig;Z)Ljava/lang/String;
    .registers 3

    .line 669
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->connect(Landroid/net/wifi/p2p/WifiP2pConfig;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public p2pExtListen(ZIILandroid/net/wifi/p2p/WifiP2pExtListenParams;)Z
    .registers 5

    .line 611
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->configureExtListen(ZIILandroid/net/wifi/p2p/WifiP2pExtListenParams;)Z

    move-result p0

    return p0
.end method

.method public p2pFind(I)Z
    .registers 2

    .line 543
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->find(I)Z

    move-result p0

    return p0
.end method

.method public p2pFind(III)Z
    .registers 4

    .line 568
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->find(III)Z

    move-result p0

    return p0
.end method

.method public p2pFindWithParams(Landroid/net/wifi/p2p/WifiP2pDiscoveryConfig;I)Z
    .registers 3

    .line 581
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->findWithParams(Landroid/net/wifi/p2p/WifiP2pDiscoveryConfig;I)Z

    move-result p0

    return p0
.end method

.method public p2pFlush()Z
    .registers 1

    .line 651
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->flush()Z

    move-result p0

    return p0
.end method

.method public p2pGetDeviceAddress()Ljava/lang/String;
    .registers 1

    .line 896
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->getDeviceAddress()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public p2pGetSsid(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 887
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->getSsid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public p2pGroupAdd(IZ)Z
    .registers 4

    .line 724
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0, p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->groupAdd(IZZ)Z

    move-result p0

    return p0
.end method

.method public p2pGroupAdd(Landroid/net/wifi/p2p/WifiP2pConfig;Z)Z
    .registers 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 737
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkAtLeastB()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_10

    .line 738
    invoke-virtual {v1}, Landroid/net/wifi/p2p/WifiP2pConfig;->getPccModeConnectionType()I

    move-result v2

    goto :goto_11

    :cond_10
    move v2, v3

    .line 741
    :goto_11
    iget v4, v1, Landroid/net/wifi/p2p/WifiP2pConfig;->groupOwnerBand:I

    const/4 v5, 0x3

    const/4 v6, 0x2

    const/4 v7, 0x1

    if-eq v4, v7, :cond_24

    if-eq v4, v6, :cond_22

    if-eq v4, v5, :cond_20

    .line 753
    iget v4, v1, Landroid/net/wifi/p2p/WifiP2pConfig;->groupOwnerBand:I

    :goto_1e
    move v13, v4

    goto :goto_25

    :cond_20
    const/4 v4, 0x6

    goto :goto_1e

    :cond_22
    const/4 v4, 0x5

    goto :goto_1e

    :cond_24
    move v13, v6

    .line 755
    :goto_25
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkAtLeastB()Z

    move-result v4

    if-eqz v4, :cond_76

    .line 757
    iget v4, v1, Landroid/net/wifi/p2p/WifiP2pConfig;->groupOwnerBand:I

    const-string v8, "WifiP2pNative"

    if-eq v5, v4, :cond_33

    if-ne v6, v2, :cond_3f

    .line 759
    :cond_33
    invoke-direct {v0}, Lcom/android/server/wifi/p2p/WifiP2pNative;->isWiFiDirectR2Supported()Z

    move-result v4

    if-nez v4, :cond_3f

    .line 760
    const-string v0, "Failed to add the group - Wi-Fi Direct R2 not supported"

    invoke-static {v8, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    :cond_3f
    if-ne v7, v2, :cond_4d

    .line 766
    invoke-direct {v0}, Lcom/android/server/wifi/p2p/WifiP2pNative;->isPccModeAllowLegacyAndR2ConnectionSupported()Z

    move-result v4

    if-nez v4, :cond_4d

    .line 767
    const-string v0, "Failed to add the group - R1/R2 compatibility not supported"

    invoke-static {v8, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    .line 772
    :cond_4d
    iget v4, v1, Landroid/net/wifi/p2p/WifiP2pConfig;->groupOwnerBand:I

    if-ne v5, v4, :cond_65

    if-eq v6, v2, :cond_65

    .line 774
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to add the group in 6GHz band - ConnectionType: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    :cond_65
    if-nez v2, :cond_76

    .line 781
    invoke-direct {v0}, Lcom/android/server/wifi/p2p/WifiP2pNative;->isPccModeAllowLegacyAndR2ConnectionSupported()Z

    move-result v4

    if-eqz v4, :cond_76

    .line 782
    const-string v2, "Upgrade Legacy connection to R1/R2 compatibility"

    invoke-static {v8, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    move v11, v7

    :goto_73
    move/from16 v15, p2

    goto :goto_78

    :cond_76
    move v11, v2

    goto :goto_73

    .line 788
    :goto_78
    invoke-direct {v0, v15}, Lcom/android/server/wifi/p2p/WifiP2pNative;->abortWifiRunningScanIfNeeded(Z)V

    .line 789
    iget-object v8, v0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    iget-object v9, v1, Landroid/net/wifi/p2p/WifiP2pConfig;->networkName:Ljava/lang/String;

    iget-object v10, v1, Landroid/net/wifi/p2p/WifiP2pConfig;->passphrase:Ljava/lang/String;

    iget v0, v1, Landroid/net/wifi/p2p/WifiP2pConfig;->netId:I

    const/4 v2, -0x2

    if-ne v0, v2, :cond_88

    move v12, v7

    goto :goto_89

    :cond_88
    move v12, v3

    :goto_89
    iget-object v14, v1, Landroid/net/wifi/p2p/WifiP2pConfig;->deviceAddress:Ljava/lang/String;

    invoke-virtual/range {v8 .. v15}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->groupAdd(Ljava/lang/String;Ljava/lang/String;IZILjava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public p2pGroupAdd(ZZ)Z
    .registers 3

    .line 710
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->groupAdd(ZZ)Z

    move-result p0

    return p0
.end method

.method public p2pGroupRemove(Ljava/lang/String;)Z
    .registers 2

    .line 831
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->groupRemove(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public p2pInvite(Landroid/net/wifi/p2p/WifiP2pGroup;Ljava/lang/String;)Z
    .registers 3

    .line 862
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->invite(Landroid/net/wifi/p2p/WifiP2pGroup;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public p2pListNetworks(Landroid/net/wifi/p2p/WifiP2pGroupList;)Z
    .registers 2

    .line 395
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->loadGroups(Landroid/net/wifi/p2p/WifiP2pGroupList;)Z

    move-result p0

    return p0
.end method

.method public p2pProvisionDiscovery(Landroid/net/wifi/p2p/WifiP2pConfig;)Z
    .registers 2

    .line 697
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->provisionDiscovery(Landroid/net/wifi/p2p/WifiP2pConfig;)Z

    move-result p0

    return p0
.end method

.method public p2pReinvoke(ILjava/lang/String;I)Z
    .registers 4

    .line 876
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->reinvoke(ILjava/lang/String;I)Z

    move-result p0

    return p0
.end method

.method public p2pReject(Ljava/lang/String;)Z
    .registers 2

    .line 845
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->reject(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public p2pServDiscCancelReq(Ljava/lang/String;)Z
    .registers 2

    .line 965
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->cancelServiceDiscovery(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public p2pServDiscReq(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 955
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->requestServiceDiscovery(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public p2pServiceAdd(Landroid/net/wifi/p2p/nsd/WifiP2pServiceInfo;)Z
    .registers 2

    .line 919
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->serviceAdd(Landroid/net/wifi/p2p/nsd/WifiP2pServiceInfo;)Z

    move-result p0

    return p0
.end method

.method public p2pServiceDel(Landroid/net/wifi/p2p/nsd/WifiP2pServiceInfo;)Z
    .registers 2

    .line 930
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->serviceRemove(Landroid/net/wifi/p2p/nsd/WifiP2pServiceInfo;)Z

    move-result p0

    return p0
.end method

.method public p2pServiceFlush()Z
    .registers 1

    .line 940
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->serviceFlush()Z

    move-result p0

    return p0
.end method

.method public p2pSetListenChannel(I)Z
    .registers 2

    .line 627
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->setListenChannel(I)Z

    move-result p0

    return p0
.end method

.method public p2pSetOperatingChannel(ILjava/util/List;)Z
    .registers 3

    if-nez p2, :cond_b

    .line 639
    const-string p0, "WifiP2pNative"

    const-string p1, "unsafeChannels is null."

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    .line 642
    :cond_b
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->setOperatingChannel(ILjava/util/List;)Z

    move-result p0

    return p0
.end method

.method public p2pStopFind()Z
    .registers 1

    .line 590
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->stopFind()Z

    move-result p0

    return p0
.end method

.method public removeClient(Ljava/lang/String;)Z
    .registers 3

    .line 1075
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->removeClient(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public removeP2pNetwork(I)Z
    .registers 2

    .line 440
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->removeNetwork(I)Z

    move-result p0

    return p0
.end method

.method public removeVendorElements()Z
    .registers 2

    .line 1092
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->setVendorElements(Ljava/util/Set;)Z

    move-result p0

    return p0
.end method

.method public replaceRequestorWs(Landroid/os/WorkSource;)Z
    .registers 4

    .line 327
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 328
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    invoke-virtual {v1}, Lcom/android/server/wifi/HalDeviceManager;->isSupported()Z

    move-result v1

    if-eqz v1, :cond_1c

    .line 329
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mP2pIfaceName:Ljava/lang/String;

    if-nez v1, :cond_14

    const/4 p0, 0x0

    monitor-exit v0

    return p0

    :catchall_12
    move-exception p0

    goto :goto_26

    .line 330
    :cond_14
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    invoke-virtual {p0, v1, p1}, Lcom/android/server/wifi/HalDeviceManager;->replaceRequestorWsForP2pIface(Ljava/lang/String;Landroid/os/WorkSource;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 332
    :cond_1c
    const-string p0, "WifiP2pNative"

    const-string p1, "HAL is not supported. Ignore replace requestorWs"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x1

    .line 333
    monitor-exit v0

    return p0

    .line 335
    :goto_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_3 .. :try_end_27} :catchall_12

    throw p0
.end method

.method public responderReportNfcHandover(Ljava/lang/String;)Z
    .registers 2

    .line 1013
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->responderReportNfcHandover(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public saveConfig()Z
    .registers 1

    .line 1043
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->saveConfig()Z

    move-result p0

    return p0
.end method

.method public setConfigMethods(Ljava/lang/String;)Z
    .registers 2

    .line 460
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->setWpsConfigMethods(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public setDeviceName(Ljava/lang/String;)Z
    .registers 2

    .line 386
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->setWpsDeviceName(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public setMacRandomization(Z)Z
    .registers 2

    .line 1053
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->setMacRandomization(Z)Z

    move-result p0

    return p0
.end method

.method public setMiracastMode(I)V
    .registers 2

    .line 977
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->setMiracastMode(I)Z

    return-void
.end method

.method public setP2pClientList(ILjava/lang/String;)Z
    .registers 3

    .line 1034
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->setClientList(ILjava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public setP2pDeviceType(Ljava/lang/String;)Z
    .registers 2

    .line 450
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->setWpsDeviceType(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public setP2pGroupIdle(Ljava/lang/String;I)Z
    .registers 3

    .line 487
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->setGroupIdle(Ljava/lang/String;I)Z

    move-result p0

    return p0
.end method

.method public setP2pPowerSave(Ljava/lang/String;Z)Z
    .registers 3

    .line 500
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->setPowerSave(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public setP2pSsidPostfix(Ljava/lang/String;)Z
    .registers 2

    .line 471
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->setSsidPostfix(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public setVendorElements(Ljava/util/Set;)Z
    .registers 2

    .line 1085
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->setVendorElements(Ljava/util/Set;)Z

    move-result p0

    return p0
.end method

.method public setWfdDeviceInfo(Ljava/lang/String;)Z
    .registers 2

    .line 521
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->setWfdDeviceInfo(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public setWfdEnable(Z)Z
    .registers 2

    .line 510
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->enableWfd(Z)Z

    move-result p0

    return p0
.end method

.method public setWfdR2DeviceInfo(Ljava/lang/String;)Z
    .registers 2

    .line 1064
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->setWfdR2DeviceInfo(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public setupInterface(Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListener;Landroid/os/Handler;Landroid/os/WorkSource;I)Ljava/lang/String;
    .registers 9

    .line 246
    const-string v0, "P2P Supported features: "

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 247
    :try_start_5
    const-string v2, "WifiP2pNative"

    const-string v3, "Setup P2P interface"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 248
    iget-object v2, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mP2pIfaceName:Ljava/lang/String;

    if-nez v2, :cond_d3

    const/4 v2, 0x0

    if-nez p1, :cond_15

    move-object v3, v2

    goto :goto_1a

    .line 251
    :cond_15
    new-instance v3, Lcom/android/server/wifi/p2p/WifiP2pNative$InterfaceDestroyedListenerInternal;

    invoke-direct {v3, p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pNative$InterfaceDestroyedListenerInternal;-><init>(Lcom/android/server/wifi/p2p/WifiP2pNative;Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListener;)V

    :goto_1a
    iput-object v3, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mInterfaceDestroyedListener:Lcom/android/server/wifi/p2p/WifiP2pNative$InterfaceDestroyedListenerInternal;

    .line 252
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {p1, v3, p2, p3}, Lcom/android/server/wifi/WifiNative;->createP2pIface(Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListener;Landroid/os/Handler;Landroid/os/WorkSource;)Lcom/android/server/wifi/WifiNative$Iface;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mP2pIface:Lcom/android/server/wifi/WifiNative$Iface;

    if-eqz p1, :cond_2e

    .line 255
    iget-object p1, p1, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    iput-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mP2pIfaceName:Ljava/lang/String;

    goto :goto_2e

    :catchall_2b
    move-exception p0

    goto/16 :goto_f1

    .line 257
    :cond_2e
    :goto_2e
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mP2pIfaceName:Ljava/lang/String;

    if-nez p1, :cond_49

    .line 258
    const-string p1, "WifiP2pNative"

    const-string p2, "Failed to create P2p iface"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 259
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    const/4 p2, 0x3

    invoke-virtual {p1, p2, p3}, Lcom/android/server/wifi/HalDeviceManager;->isItPossibleToCreateIface(ILandroid/os/WorkSource;)Z

    move-result p1

    if-eqz p1, :cond_47

    .line 261
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiMetrics;->incrementNumSetupP2pInterfaceFailureDueToHal()V

    .line 263
    :cond_47
    monitor-exit v1

    return-object v2

    .line 265
    :cond_49
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pNative;->waitForSupplicantConnection()Z

    move-result p1

    if-nez p1, :cond_60

    .line 266
    const-string p1, "WifiP2pNative"

    const-string p2, "Failed to connect to supplicant"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 267
    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/WifiP2pNative;->teardownInterface()V

    .line 268
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiMetrics;->incrementNumSetupP2pInterfaceFailureDueToSupplicant()V

    .line 269
    monitor-exit v1

    return-object v2

    .line 271
    :cond_60
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    iget-object p2, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mP2pIfaceName:Ljava/lang/String;

    invoke-virtual {p1, p2, p4}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->setupIface(Ljava/lang/String;I)Z

    move-result p1

    if-nez p1, :cond_7b

    .line 272
    const-string p1, "WifiP2pNative"

    const-string p2, "Failed to setup P2p iface in supplicant"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 273
    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/WifiP2pNative;->teardownInterface()V

    .line 274
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiMetrics;->incrementNumSetupP2pInterfaceFailureDueToSupplicant()V

    .line 275
    monitor-exit v1

    return-object v2

    .line 277
    :cond_7b
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    new-instance p2, Lcom/android/server/wifi/p2p/WifiP2pNative$SupplicantDeathHandlerInternal;

    invoke-direct {p2, p0, v2}, Lcom/android/server/wifi/p2p/WifiP2pNative$SupplicantDeathHandlerInternal;-><init>(Lcom/android/server/wifi/p2p/WifiP2pNative;Lcom/android/server/wifi/p2p/WifiP2pNative-IA;)V

    invoke-virtual {p1, p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->registerDeathHandler(Lcom/android/server/wifi/WifiNative$SupplicantDeathEventHandler;)Z

    move-result p1

    if-nez p1, :cond_99

    .line 279
    const-string p1, "WifiP2pNative"

    const-string p2, "Failed to register supplicant death handler(because hidl supplicant?)"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 281
    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/WifiP2pNative;->teardownInterface()V

    .line 282
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiMetrics;->incrementNumSetupP2pInterfaceFailureDueToSupplicant()V

    .line 283
    monitor-exit v1

    return-object v2

    .line 285
    :cond_99
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->getSupportedFeatures()J

    move-result-wide p1

    .line 286
    iget-object p3, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p3}, Lcom/android/server/wifi/WifiInjector;->getSettingsConfigStore()Lcom/android/server/wifi/WifiSettingsConfigStore;

    move-result-object p3

    sget-object p4, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_P2P_SUPPORTED_FEATURES:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    .line 287
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {p3, p4, v2}, Lcom/android/server/wifi/WifiSettingsConfigStore;->put(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;Ljava/lang/Object;)V

    .line 288
    invoke-direct {p0}, Lcom/android/server/wifi/p2p/WifiP2pNative;->getDriverIndependentFeatures()J

    move-result-wide p3

    or-long/2addr p1, p3

    iput-wide p1, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mCachedFeatureSet:J

    .line 289
    const-string p1, "WifiP2pNative"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide p3, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mCachedFeatureSet:J

    invoke-virtual {p2, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 290
    const-string p1, "WifiP2pNative"

    const-string p2, "P2P interface setup completed"

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 291
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mP2pIfaceName:Ljava/lang/String;

    monitor-exit v1

    return-object p0

    .line 293
    :cond_d3
    const-string p1, "WifiP2pNative"

    const-string p2, "P2P interface already exists"

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 294
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    invoke-virtual {p1}, Lcom/android/server/wifi/HalDeviceManager;->isSupported()Z

    move-result p1

    if-eqz p1, :cond_e5

    .line 295
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mP2pIfaceName:Ljava/lang/String;

    goto :goto_ef

    .line 296
    :cond_e5
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mPropertyService:Lcom/android/server/wifi/PropertyService;

    const-string p1, "wifi.direct.interface"

    const-string p2, "p2p0"

    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/PropertyService;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_ef
    monitor-exit v1

    return-object p0

    .line 298
    :goto_f1
    monitor-exit v1
    :try_end_f2
    .catchall {:try_start_5 .. :try_end_f2} :catchall_2b

    throw p0
.end method

.method public startUsdBasedServiceAdvertisement(Landroid/net/wifi/p2p/nsd/WifiP2pUsdBasedServiceConfig;Landroid/net/wifi/p2p/WifiP2pUsdBasedLocalServiceAdvertisementConfig;I)I
    .registers 4

    .line 1157
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->startUsdBasedServiceAdvertisement(Landroid/net/wifi/p2p/nsd/WifiP2pUsdBasedServiceConfig;Landroid/net/wifi/p2p/WifiP2pUsdBasedLocalServiceAdvertisementConfig;I)I

    move-result p0

    return p0
.end method

.method public startUsdBasedServiceDiscovery(Landroid/net/wifi/p2p/nsd/WifiP2pUsdBasedServiceConfig;Landroid/net/wifi/p2p/WifiP2pUsdBasedServiceDiscoveryConfig;I)I
    .registers 4

    .line 1133
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->startUsdBasedServiceDiscovery(Landroid/net/wifi/p2p/nsd/WifiP2pUsdBasedServiceConfig;Landroid/net/wifi/p2p/WifiP2pUsdBasedServiceDiscoveryConfig;I)I

    move-result p0

    return p0
.end method

.method public startWpsPbc(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 3

    .line 408
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->startWpsPbc(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public startWpsPinDisplay(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 430
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->startWpsPinDisplay(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public startWpsPinKeypad(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 3

    .line 419
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->startWpsPinKeypad(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public stopP2pSupplicantIfNecessary()V
    .registers 2

    .line 201
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->isInitializationStarted()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 202
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->terminate()V

    :cond_d
    return-void
.end method

.method public stopUsdBasedServiceAdvertisement(I)V
    .registers 2

    .line 1168
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->stopUsdBasedServiceAdvertisement(I)V

    return-void
.end method

.method public stopUsdBasedServiceDiscovery(I)V
    .registers 2

    .line 1144
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->stopUsdBasedServiceDiscovery(I)V

    return-void
.end method

.method public teardownInterface()V
    .registers 5

    .line 305
    const-string v0, "Teardown P2P interface:"

    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 306
    :try_start_5
    const-string v2, "WifiP2pNative"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mP2pIfaceName:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 307
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/HalDeviceManager;->isSupported()Z

    move-result v0

    if-eqz v0, :cond_33

    .line 308
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mP2pIfaceName:Ljava/lang/String;

    if-eqz v0, :cond_4b

    .line 309
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/HalDeviceManager;->removeP2pIface(Ljava/lang/String;)Z

    .line 310
    const-string p0, "WifiP2pNative"

    const-string v0, "P2P interface teardown completed"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4b

    :catchall_31
    move-exception p0

    goto :goto_4d

    .line 313
    :cond_33
    const-string v0, "WifiP2pNative"

    const-string v2, "HAL is not supported. Destroy listener for the interface."

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 314
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mPropertyService:Lcom/android/server/wifi/PropertyService;

    const-string v2, "wifi.direct.interface"

    const-string v3, "p2p0"

    invoke-interface {v0, v2, v3}, Lcom/android/server/wifi/PropertyService;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 316
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mInterfaceDestroyedListener:Lcom/android/server/wifi/p2p/WifiP2pNative$InterfaceDestroyedListenerInternal;

    if-eqz p0, :cond_4b

    .line 317
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pNative$InterfaceDestroyedListenerInternal;->teardownAndInvalidate(Ljava/lang/String;)V

    .line 320
    :cond_4b
    :goto_4b
    monitor-exit v1

    return-void

    :goto_4d
    monitor-exit v1
    :try_end_4e
    .catchall {:try_start_5 .. :try_end_4e} :catchall_31

    throw p0
.end method

.method public validateDirInfo(Landroid/net/wifi/p2p/WifiP2pDirInfo;)I
    .registers 2

    .line 1189
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pNative;->mSupplicantP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->validateDirInfo(Landroid/net/wifi/p2p/WifiP2pDirInfo;)I

    move-result p0

    return p0
.end method
