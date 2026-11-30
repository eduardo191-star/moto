.class public Lcom/android/server/wifi/WifiNative;
.super Ljava/lang/Object;
.source "WifiNative.java"


# instance fields
.field private final mBuildProperties:Lcom/android/server/wifi/BuildProperties;

.field private mCachedCoexRestrictions:I

.field private final mCachedCoexUnsafeChannels:Ljava/util/List;

.field private mCachedFeatureSet:Ljava/util/BitSet;

.field private mCachedMloMode:I

.field private mCachedTwtCapabilities:Ljava/util/Map;

.field private mCachedUsdCapabilities:Lcom/android/server/wifi/SupplicantStaIfaceHal$UsdCapabilitiesInternal;

.field private final mContext:Landroid/net/wifi/WifiContext;

.field private mCountryCodeChangeListener:Lcom/android/server/wifi/WifiNative$CountryCodeChangeListenerInternal;

.field private final mFakeScanDetails:Ljava/util/ArrayList;

.field private final mHandler:Landroid/os/Handler;

.field private final mHostapdHal:Lcom/android/server/wifi/HostapdHal;

.field private final mIfaceMgr:Lcom/android/server/wifi/WifiNative$IfaceManager;

.field private mInterfaceListener:Lcom/android/server/wifi/WifiNative$InterfaceEventCallback;

.field private mInterfaceObserver:Lcom/android/server/wifi/WifiNative$InterfaceObserverInternal;

.field private mIsEnhancedOpenSupported:Z

.field private mIsLocationModeEnabled:Z

.field mIsRsnOverridingSupported:Z

.field private mLastLocationModeEnabledTimeMs:J

.field private final mLock:Ljava/lang/Object;

.field private mMockWifiModem:Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;

.field private mNetdWrapper:Lcom/android/server/wifi/util/NetdWrapper;

.field private final mNl80211IfacesForBridgedAp:Ljava/util/Map;

.field private final mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

.field private final mPropertyService:Lcom/android/server/wifi/PropertyService;

.field private mQosPolicyFeatureEnabled:Z

.field private final mRandom:Ljava/util/Random;

.field private mStatusListeners:Ljava/util/HashSet;

.field private final mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

.field mUnknownAkmMap:Landroid/util/SparseIntArray;

.field private mUseFakeScanDetails:Z

.field private mVerboseLoggingEnabled:Z

.field private final mWifiInjector:Lcom/android/server/wifi/WifiInjector;

.field private final mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

.field private final mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

.field private final mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;


# direct methods
.method static bridge synthetic -$$Nest$fgetmContext(Lcom/android/server/wifi/WifiNative;)Landroid/net/wifi/WifiContext;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mContext:Landroid/net/wifi/WifiContext;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHandler(Lcom/android/server/wifi/WifiNative;)Landroid/os/Handler;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIfaceMgr(Lcom/android/server/wifi/WifiNative;)Lcom/android/server/wifi/WifiNative$IfaceManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mIfaceMgr:Lcom/android/server/wifi/WifiNative$IfaceManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmInterfaceListener(Lcom/android/server/wifi/WifiNative;)Lcom/android/server/wifi/WifiNative$InterfaceEventCallback;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mInterfaceListener:Lcom/android/server/wifi/WifiNative$InterfaceEventCallback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLock(Lcom/android/server/wifi/WifiNative;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/WifiNative;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiNative;->mVerboseLoggingEnabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/WifiNative;)Lcom/android/server/wifi/WifiMetrics;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiMonitor(Lcom/android/server/wifi/WifiNative;)Lcom/android/server/wifi/WifiMonitor;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$monInterfaceDestroyed(Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/WifiNative$Iface;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNative;->onInterfaceDestroyed(Lcom/android/server/wifi/WifiNative$Iface;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monInterfaceStateChanged(Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/WifiNative$Iface;Z)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiNative;->onInterfaceStateChanged(Lcom/android/server/wifi/WifiNative$Iface;Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monNativeDaemonDeath(Lcom/android/server/wifi/WifiNative;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNative;->onNativeDaemonDeath()V

    return-void
.end method

.method public constructor <init>(Lcom/android/server/wifi/WifiVendorHal;Lcom/android/server/wifi/SupplicantStaIfaceHal;Lcom/android/server/wifi/HostapdHal;Lcom/android/server/wifi/nl80211/Nl80211Native;Lcom/android/server/wifi/WifiMonitor;Lcom/android/server/wifi/PropertyService;Lcom/android/server/wifi/WifiMetrics;Landroid/os/Handler;Ljava/util/Random;Lcom/android/server/wifi/BuildProperties;Lcom/android/server/wifi/WifiInjector;)V
    .registers 16

    .line 187
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 149
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiNative;->mVerboseLoggingEnabled:Z

    .line 150
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiNative;->mIsEnhancedOpenSupported:Z

    .line 151
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiNative;->mIsRsnOverridingSupported:Z

    .line 152
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/WifiNative;->mCachedCoexUnsafeChannels:Ljava/util/List;

    .line 156
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/WifiNative;->mFakeScanDetails:Ljava/util/ArrayList;

    const/4 v1, 0x0

    .line 157
    iput-object v1, p0, Lcom/android/server/wifi/WifiNative;->mCachedFeatureSet:Ljava/util/BitSet;

    .line 158
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiNative;->mQosPolicyFeatureEnabled:Z

    .line 159
    new-instance v2, Landroid/util/ArrayMap;

    invoke-direct {v2}, Landroid/util/ArrayMap;-><init>()V

    iput-object v2, p0, Lcom/android/server/wifi/WifiNative;->mNl80211IfacesForBridgedAp:Ljava/util/Map;

    .line 160
    iput-object v1, p0, Lcom/android/server/wifi/WifiNative;->mMockWifiModem:Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;

    .line 163
    iput v0, p0, Lcom/android/server/wifi/WifiNative;->mCachedMloMode:I

    .line 164
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiNative;->mIsLocationModeEnabled:Z

    const-wide/16 v2, 0x0

    .line 165
    iput-wide v2, p0, Lcom/android/server/wifi/WifiNative;->mLastLocationModeEnabledTimeMs:J

    .line 166
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiNative;->mCachedTwtCapabilities:Ljava/util/Map;

    .line 174
    iput-object v1, p0, Lcom/android/server/wifi/WifiNative;->mCachedUsdCapabilities:Lcom/android/server/wifi/SupplicantStaIfaceHal$UsdCapabilitiesInternal;

    .line 731
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiNative;->mLock:Ljava/lang/Object;

    .line 732
    new-instance v0, Lcom/android/server/wifi/WifiNative$IfaceManager;

    invoke-direct {v0, v1}, Lcom/android/server/wifi/WifiNative$IfaceManager;-><init>(Lcom/android/server/wifi/WifiNative-IA;)V

    iput-object v0, p0, Lcom/android/server/wifi/WifiNative;->mIfaceMgr:Lcom/android/server/wifi/WifiNative$IfaceManager;

    .line 733
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiNative;->mStatusListeners:Ljava/util/HashSet;

    .line 188
    iput-object p1, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    .line 189
    iput-object p2, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    .line 190
    iput-object p3, p0, Lcom/android/server/wifi/WifiNative;->mHostapdHal:Lcom/android/server/wifi/HostapdHal;

    .line 191
    iput-object p4, p0, Lcom/android/server/wifi/WifiNative;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    .line 192
    iput-object p5, p0, Lcom/android/server/wifi/WifiNative;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    .line 193
    iput-object p6, p0, Lcom/android/server/wifi/WifiNative;->mPropertyService:Lcom/android/server/wifi/PropertyService;

    .line 194
    iput-object p7, p0, Lcom/android/server/wifi/WifiNative;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    .line 195
    iput-object p8, p0, Lcom/android/server/wifi/WifiNative;->mHandler:Landroid/os/Handler;

    .line 196
    iput-object p9, p0, Lcom/android/server/wifi/WifiNative;->mRandom:Ljava/util/Random;

    .line 197
    iput-object p10, p0, Lcom/android/server/wifi/WifiNative;->mBuildProperties:Lcom/android/server/wifi/BuildProperties;

    .line 198
    iput-object p11, p0, Lcom/android/server/wifi/WifiNative;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 199
    invoke-virtual {p11}, Lcom/android/server/wifi/WifiInjector;->getContext()Landroid/net/wifi/WifiContext;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/WifiNative;->mContext:Landroid/net/wifi/WifiContext;

    .line 200
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNative;->initializeUnknownAkmMapping()V

    return-void
.end method

.method private buildProbeRequestFrame([B[B)[B
    .registers 6

    const/16 v0, 0x1a

    .line 2446
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 2448
    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    const/16 v1, 0x40

    .line 2451
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    const/4 v1, 0x0

    .line 2454
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    const/16 v2, 0x3c

    .line 2459
    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 2462
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 2464
    invoke-virtual {v0, p2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 2466
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 2478
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mRandom:Ljava/util/Random;

    invoke-virtual {p0}, Ljava/util/Random;->nextInt()I

    move-result p0

    const p1, 0xfff0

    and-int/2addr p0, p1

    int-to-short p0, p0

    .line 2479
    invoke-virtual {v0, p0}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 2484
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 2486
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 2488
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    return-object p0
.end method

.method private convertNativeScanResults(Ljava/lang/String;Ljava/util/List;)Ljava/util/ArrayList;
    .registers 20

    move-object/from16 v1, p0

    .line 2242
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 2243
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_b
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const-string v4, "WifiNative"

    if-eqz v0, :cond_137

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/nl80211/NativeScanResult;

    .line 2244
    invoke-virtual {v0}, Lcom/android/server/wifi/nl80211/NativeScanResult;->getSsid()[B

    move-result-object v5

    array-length v5, v5

    const/16 v6, 0x20

    if-le v5, v6, :cond_3c

    .line 2245
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Invalid SSID length (> 32 bytes): "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 2246
    invoke-virtual {v0}, Lcom/android/server/wifi/nl80211/NativeScanResult;->getSsid()[B

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2245
    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_b

    .line 2249
    :cond_3c
    invoke-virtual {v0}, Lcom/android/server/wifi/nl80211/NativeScanResult;->getSsid()[B

    move-result-object v5

    invoke-static {v5}, Landroid/net/wifi/WifiSsid;->fromBytes([B)Landroid/net/wifi/WifiSsid;

    move-result-object v5

    .line 2250
    invoke-virtual {v0}, Lcom/android/server/wifi/nl80211/NativeScanResult;->getBssid()Landroid/net/MacAddress;

    move-result-object v6

    if-nez v6, :cond_5c

    .line 2252
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v6, "Invalid MAC (BSSID) for SSID "

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_b

    .line 2255
    :cond_5c
    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    .line 2257
    invoke-virtual {v0}, Lcom/android/server/wifi/nl80211/NativeScanResult;->getInformationElements()[B

    move-result-object v7

    invoke-static {v7}, Lcom/android/server/wifi/util/InformationElementUtil;->parseInformationElements([B)[Landroid/net/wifi/ScanResult$InformationElement;

    move-result-object v14

    .line 2258
    new-instance v9, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;

    invoke-direct {v9}, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;-><init>()V

    .line 2262
    invoke-virtual {v0}, Lcom/android/server/wifi/nl80211/NativeScanResult;->getCapabilities()I

    move-result v11

    iget-boolean v12, v1, Lcom/android/server/wifi/WifiNative;->mIsEnhancedOpenSupported:Z

    iget-boolean v13, v1, Lcom/android/server/wifi/WifiNative;->mIsRsnOverridingSupported:Z

    move-object v10, v14

    .line 2265
    invoke-virtual {v0}, Lcom/android/server/wifi/nl80211/NativeScanResult;->getFrequencyMhz()I

    move-result v14

    iget-object v15, v1, Lcom/android/server/wifi/WifiNative;->mUnknownAkmMap:Landroid/util/SparseIntArray;

    .line 2260
    invoke-virtual/range {v9 .. v15}, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->from([Landroid/net/wifi/ScanResult$InformationElement;IZZILandroid/util/SparseIntArray;)V

    .line 2267
    invoke-virtual {v9}, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->generateCapabilitiesString()Ljava/lang/String;

    move-result-object v9

    .line 2270
    :try_start_83
    new-instance v7, Lcom/android/server/wifi/hotspot2/NetworkDetail;

    invoke-virtual {v0}, Lcom/android/server/wifi/nl80211/NativeScanResult;->getFrequencyMhz()I

    move-result v11

    const/4 v12, 0x0

    invoke-direct {v7, v8, v10, v12, v11}, Lcom/android/server/wifi/hotspot2/NetworkDetail;-><init>(Ljava/lang/String;[Landroid/net/wifi/ScanResult$InformationElement;Ljava/util/List;I)V
    :try_end_8d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_83 .. :try_end_8d} :catch_121

    .line 2276
    iget-object v4, v1, Lcom/android/server/wifi/WifiNative;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v4}, Lcom/android/server/wifi/WifiInjector;->getSsidTranslator()Lcom/android/server/wifi/SsidTranslator;

    move-result-object v4

    .line 2277
    invoke-virtual {v4, v5, v6}, Lcom/android/server/wifi/SsidTranslator;->getTranslatedSsidAndRecordBssidCharset(Landroid/net/wifi/WifiSsid;Landroid/net/MacAddress;)Landroid/net/wifi/WifiSsid;

    move-result-object v4

    .line 2278
    new-instance v5, Lcom/android/server/wifi/ScanDetail;

    .line 2279
    invoke-virtual {v0}, Lcom/android/server/wifi/nl80211/NativeScanResult;->getSignalMbm()I

    move-result v6

    div-int/lit8 v6, v6, 0x64

    invoke-virtual {v0}, Lcom/android/server/wifi/nl80211/NativeScanResult;->getFrequencyMhz()I

    move-result v11

    invoke-virtual {v0}, Lcom/android/server/wifi/nl80211/NativeScanResult;->getTsf()J

    move-result-wide v12

    const/4 v15, 0x0

    .line 2280
    invoke-virtual {v0}, Lcom/android/server/wifi/nl80211/NativeScanResult;->getInformationElements()[B

    move-result-object v16

    move-object v14, v10

    move v10, v6

    move-object v6, v7

    move-object v7, v4

    invoke-direct/range {v5 .. v16}, Lcom/android/server/wifi/ScanDetail;-><init>(Lcom/android/server/wifi/hotspot2/NetworkDetail;Landroid/net/wifi/WifiSsid;Ljava/lang/String;Ljava/lang/String;IIJ[Landroid/net/wifi/ScanResult$InformationElement;Ljava/util/List;[B)V

    .line 2281
    invoke-virtual {v5}, Lcom/android/server/wifi/ScanDetail;->getScanResult()Landroid/net/wifi/ScanResult;

    move-result-object v4

    .line 2282
    invoke-virtual {v6}, Lcom/android/server/wifi/hotspot2/NetworkDetail;->getWifiMode()I

    move-result v7

    invoke-static {v7}, Lcom/android/server/wifi/WifiNative;->wifiModeToWifiStandard(I)I

    move-result v7

    invoke-virtual {v4, v7}, Landroid/net/wifi/ScanResult;->setWifiStandard(I)V

    move-object/from16 v7, p1

    .line 2283
    iput-object v7, v4, Landroid/net/wifi/ScanResult;->ifaceName:Ljava/lang/String;

    .line 2287
    invoke-virtual {v0}, Lcom/android/server/wifi/nl80211/NativeScanResult;->getRadioChainInfos()Ljava/util/List;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    new-array v8, v8, [Landroid/net/wifi/ScanResult$RadioChainInfo;

    iput-object v8, v4, Landroid/net/wifi/ScanResult;->radioChainInfos:[Landroid/net/wifi/ScanResult$RadioChainInfo;

    .line 2289
    invoke-virtual {v0}, Lcom/android/server/wifi/nl80211/NativeScanResult;->getRadioChainInfos()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v8, 0x0

    :goto_db
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_107

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/android/server/wifi/nl80211/RadioChainInfo;

    .line 2290
    iget-object v10, v4, Landroid/net/wifi/ScanResult;->radioChainInfos:[Landroid/net/wifi/ScanResult$RadioChainInfo;

    new-instance v11, Landroid/net/wifi/ScanResult$RadioChainInfo;

    invoke-direct {v11}, Landroid/net/wifi/ScanResult$RadioChainInfo;-><init>()V

    aput-object v11, v10, v8

    .line 2291
    iget-object v10, v4, Landroid/net/wifi/ScanResult;->radioChainInfos:[Landroid/net/wifi/ScanResult$RadioChainInfo;

    aget-object v10, v10, v8

    invoke-virtual {v9}, Lcom/android/server/wifi/nl80211/RadioChainInfo;->getChainId()I

    move-result v11

    iput v11, v10, Landroid/net/wifi/ScanResult$RadioChainInfo;->id:I

    .line 2292
    iget-object v10, v4, Landroid/net/wifi/ScanResult;->radioChainInfos:[Landroid/net/wifi/ScanResult$RadioChainInfo;

    aget-object v10, v10, v8

    invoke-virtual {v9}, Lcom/android/server/wifi/nl80211/RadioChainInfo;->getLevelDbm()I

    move-result v9

    iput v9, v10, Landroid/net/wifi/ScanResult$RadioChainInfo;->level:I

    add-int/lit8 v8, v8, 0x1

    goto :goto_db

    .line 2297
    :cond_107
    invoke-virtual {v6}, Lcom/android/server/wifi/hotspot2/NetworkDetail;->getMldMacAddress()Landroid/net/MacAddress;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/net/wifi/ScanResult;->setApMldMacAddress(Landroid/net/MacAddress;)V

    .line 2298
    invoke-virtual {v6}, Lcom/android/server/wifi/hotspot2/NetworkDetail;->getMloLinkId()I

    move-result v0

    invoke-virtual {v4, v0}, Landroid/net/wifi/ScanResult;->setApMloLinkId(I)V

    .line 2299
    invoke-virtual {v6}, Lcom/android/server/wifi/hotspot2/NetworkDetail;->getAffiliatedMloLinks()Ljava/util/List;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/net/wifi/ScanResult;->setAffiliatedMloLinks(Ljava/util/List;)V

    .line 2301
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_b

    :catch_121
    move-exception v0

    move-object/from16 v7, p1

    .line 2272
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Illegal argument for scan result with bssid: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto/16 :goto_b

    .line 2303
    :cond_137
    iget-boolean v0, v1, Lcom/android/server/wifi/WifiNative;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_155

    .line 2304
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "get "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " scan results from nl80211"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_155
    return-object v2
.end method

.method private createApIface(Lcom/android/server/wifi/WifiNative$Iface;Landroid/os/WorkSource;IZLcom/android/server/wifi/SoftApManager;Ljava/util/List;)Ljava/lang/String;
    .registers 10

    .line 1331
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1332
    :try_start_3
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiVendorHal;->isVendorHalSupported()Z

    move-result v0

    if-eqz v0, :cond_1f

    move-object v0, p0

    .line 1333
    iget-object p0, v0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    move-object v2, p1

    new-instance p1, Lcom/android/server/wifi/WifiNative$InterfaceDestoyedListenerInternal;

    iget v2, v2, Lcom/android/server/wifi/WifiNative$Iface;->id:I

    invoke-direct {p1, v0, v2}, Lcom/android/server/wifi/WifiNative$InterfaceDestoyedListenerInternal;-><init>(Lcom/android/server/wifi/WifiNative;I)V

    invoke-virtual/range {p0 .. p6}, Lcom/android/server/wifi/WifiVendorHal;->createApIface(Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListener;Landroid/os/WorkSource;IZLcom/android/server/wifi/SoftApManager;Ljava/util/List;)Ljava/lang/String;

    move-result-object p0

    monitor-exit v1

    return-object p0

    :catchall_1c
    move-exception v0

    move-object p0, v0

    goto :goto_2e

    :cond_1f
    move-object v0, p0

    move-object v2, p1

    .line 1337
    const-string p0, "WifiNative"

    const-string p1, "Vendor Hal not supported, ignoring createApIface."

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1338
    invoke-direct {v0, v2}, Lcom/android/server/wifi/WifiNative;->handleIfaceCreationWhenVendorHalNotSupported(Lcom/android/server/wifi/WifiNative$Iface;)Ljava/lang/String;

    move-result-object p0

    monitor-exit v1

    return-object p0

    .line 1340
    :goto_2e
    monitor-exit v1
    :try_end_2f
    .catchall {:try_start_3 .. :try_end_2f} :catchall_1c

    throw p0
.end method

.method private createP2pIfaceFromHalOrGetNameFromProperty(Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListener;Landroid/os/Handler;Landroid/os/WorkSource;)Ljava/lang/String;
    .registers 6

    .line 1346
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1347
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiVendorHal;->isVendorHalSupported()Z

    move-result v1

    if-eqz v1, :cond_19

    .line 1348
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiInjector;->getHalDeviceManager()Lcom/android/server/wifi/HalDeviceManager;

    move-result-object p0

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/HalDeviceManager;->createP2pIface(Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListener;Landroid/os/Handler;Landroid/os/WorkSource;)Ljava/lang/String;

    move-result-object p0

    monitor-exit v0

    return-object p0

    :catchall_17
    move-exception p0

    goto :goto_2c

    .line 1351
    :cond_19
    const-string p1, "WifiNative"

    const-string p2, "Vendor Hal not supported, ignoring createStaIface."

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1352
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mPropertyService:Lcom/android/server/wifi/PropertyService;

    const-string p1, "wifi.direct.interface"

    const-string p2, "p2p0"

    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/PropertyService;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 1354
    :goto_2c
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_3 .. :try_end_2d} :catchall_17

    throw p0
.end method

.method private createStaIface(Lcom/android/server/wifi/WifiNative$Iface;Landroid/os/WorkSource;Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;
    .registers 7

    .line 1311
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1312
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiVendorHal;->isVendorHalSupported()Z

    move-result v1

    if-eqz v1, :cond_1c

    .line 1313
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    new-instance v2, Lcom/android/server/wifi/WifiNative$InterfaceDestoyedListenerInternal;

    iget p1, p1, Lcom/android/server/wifi/WifiNative$Iface;->id:I

    invoke-direct {v2, p0, p1}, Lcom/android/server/wifi/WifiNative$InterfaceDestoyedListenerInternal;-><init>(Lcom/android/server/wifi/WifiNative;I)V

    invoke-virtual {v1, v2, p2, p3}, Lcom/android/server/wifi/WifiVendorHal;->createStaIface(Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListener;Landroid/os/WorkSource;Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object p0

    monitor-exit v0

    return-object p0

    :catchall_1a
    move-exception p0

    goto :goto_29

    .line 1317
    :cond_1c
    const-string p2, "WifiNative"

    const-string p3, "Vendor Hal not supported, ignoring createStaIface."

    invoke-static {p2, p3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1318
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNative;->handleIfaceCreationWhenVendorHalNotSupported(Lcom/android/server/wifi/WifiNative$Iface;)Ljava/lang/String;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 1320
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_3 .. :try_end_2a} :catchall_1a

    throw p0
.end method

.method private getCachedScanResultsFilteredByLocationModeEnabled([Landroid/net/wifi/ScanResult;)[Landroid/net/wifi/ScanResult;
    .registers 13

    .line 3925
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 3926
    array-length v1, p1

    const/4 v2, 0x0

    move v3, v2

    :goto_8
    if-ge v3, v1, :cond_21

    aget-object v4, p1, v3

    .line 3927
    iget-boolean v5, p0, Lcom/android/server/wifi/WifiNative;->mIsLocationModeEnabled:Z

    if-eqz v5, :cond_1e

    iget-wide v5, v4, Landroid/net/wifi/ScanResult;->timestamp:J

    iget-wide v7, p0, Lcom/android/server/wifi/WifiNative;->mLastLocationModeEnabledTimeMs:J

    const-wide/16 v9, 0x3e8

    mul-long/2addr v7, v9

    cmp-long v5, v5, v7

    if-ltz v5, :cond_1e

    .line 3929
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1e
    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    .line 3932
    :cond_21
    new-array p0, v2, [Landroid/net/wifi/ScanResult;

    invoke-interface {v0, p0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Landroid/net/wifi/ScanResult;

    return-object p0
.end method

.method private getCompleteFeatureSetFromConfigStore()Ljava/util/BitSet;
    .registers 3

    .line 5524
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mCachedFeatureSet:Ljava/util/BitSet;

    if-nez v0, :cond_37

    .line 5525
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getSettingsConfigStore()Lcom/android/server/wifi/WifiSettingsConfigStore;

    move-result-object v0

    sget-object v1, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_NATIVE_EXTENDED_SUPPORTED_FEATURES:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    .line 5526
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiSettingsConfigStore;->get(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [J

    if-eqz v0, :cond_1f

    .line 5527
    array-length v1, v0

    if-nez v1, :cond_18

    goto :goto_1f

    .line 5533
    :cond_18
    invoke-static {v0}, Ljava/util/BitSet;->valueOf([J)Ljava/util/BitSet;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/WifiNative;->mCachedFeatureSet:Ljava/util/BitSet;

    goto :goto_37

    .line 5529
    :cond_1f
    :goto_1f
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getSettingsConfigStore()Lcom/android/server/wifi/WifiSettingsConfigStore;

    move-result-object v0

    sget-object v1, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_NATIVE_SUPPORTED_FEATURES:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    .line 5530
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiSettingsConfigStore;->get(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    .line 5531
    invoke-static {v0, v1}, Lcom/android/server/wifi/util/GeneralUtil;->longToBitset(J)Ljava/util/BitSet;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/WifiNative;->mCachedFeatureSet:Ljava/util/BitSet;

    .line 5536
    :cond_37
    :goto_37
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mCachedFeatureSet:Ljava/util/BitSet;

    return-object p0
.end method

.method private getSupportedFeatureSetInternal(Ljava/lang/String;)Ljava/util/BitSet;
    .registers 5

    .line 4221
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->getAdvancedCapabilities(Ljava/lang/String;)Ljava/util/BitSet;

    move-result-object v0

    .line 4222
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {v1, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->getWpaDriverFeatureSet(Ljava/lang/String;)Ljava/util/BitSet;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/BitSet;->or(Ljava/util/BitSet;)V

    .line 4223
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {v1, p1}, Lcom/android/server/wifi/WifiVendorHal;->getSupportedFeatureSet(Ljava/lang/String;)Ljava/util/BitSet;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/BitSet;->or(Ljava/util/BitSet;)V

    .line 4224
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v1

    if-eqz v1, :cond_41

    const/16 v1, 0x1f

    .line 4225
    invoke-virtual {v0, v1}, Ljava/util/BitSet;->get(I)Z

    move-result v1

    if-eqz v1, :cond_41

    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mContext:Landroid/net/wifi/WifiContext;

    .line 4226
    invoke-virtual {v1}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f020023

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v1

    if-eqz v1, :cond_41

    const/16 v1, 0x36

    .line 4228
    invoke-virtual {v0, v1}, Ljava/util/BitSet;->set(I)V

    .line 4229
    const-string v1, "WifiNative"

    const-string v2, ": DPP AKM supported"

    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 4232
    :cond_41
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {v1, p1}, Lcom/android/server/wifi/WifiVendorHal;->getTwtCapabilities(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v1

    if-eqz v1, :cond_4e

    .line 4233
    iget-object v2, p0, Lcom/android/server/wifi/WifiNative;->mCachedTwtCapabilities:Ljava/util/Map;

    invoke-interface {v2, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4234
    :cond_4e
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {v1, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->getUsdCapabilities(Ljava/lang/String;)Lcom/android/server/wifi/SupplicantStaIfaceHal$UsdCapabilitiesInternal;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/WifiNative;->mCachedUsdCapabilities:Lcom/android/server/wifi/SupplicantStaIfaceHal$UsdCapabilitiesInternal;

    if-eqz p1, :cond_6c

    .line 4236
    iget-object p1, p0, Lcom/android/server/wifi/WifiNative;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {p1}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v1, 0x7f020074

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p1

    if-nez p1, :cond_6c

    .line 4238
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mCachedUsdCapabilities:Lcom/android/server/wifi/SupplicantStaIfaceHal$UsdCapabilitiesInternal;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal$UsdCapabilitiesInternal;->isUsdPublisherSupported:Z

    :cond_6c
    return-object v0
.end method

.method private handleIfaceCreationWhenVendorHalNotSupported(Lcom/android/server/wifi/WifiNative$Iface;)Ljava/lang/String;
    .registers 6

    .line 1293
    const-string v0, "Successfully torn down "

    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1294
    :try_start_5
    iget-object v2, p0, Lcom/android/server/wifi/WifiNative;->mIfaceMgr:Lcom/android/server/wifi/WifiNative$IfaceManager;

    iget p1, p1, Lcom/android/server/wifi/WifiNative$Iface;->id:I

    invoke-virtual {v2, p1}, Lcom/android/server/wifi/WifiNative$IfaceManager;->removeExistingIface(I)Lcom/android/server/wifi/WifiNative$Iface;

    move-result-object p1

    if-eqz p1, :cond_26

    .line 1296
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNative;->onInterfaceDestroyed(Lcom/android/server/wifi/WifiNative$Iface;)V

    .line 1297
    const-string v2, "WifiNative"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_26

    :catchall_24
    move-exception p0

    goto :goto_32

    .line 1300
    :cond_26
    :goto_26
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mPropertyService:Lcom/android/server/wifi/PropertyService;

    const-string p1, "wifi.interface"

    const-string v0, "wlan0"

    invoke-interface {p0, p1, v0}, Lcom/android/server/wifi/PropertyService;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    monitor-exit v1

    return-object p0

    .line 1301
    :goto_32
    monitor-exit v1
    :try_end_33
    .catchall {:try_start_5 .. :try_end_33} :catchall_24

    throw p0
.end method

.method private handleIfaceRemovalWhenVendorHalNotSupported(Lcom/android/server/wifi/WifiNative$Iface;)Z
    .registers 6

    .line 1471
    const-string v0, "Successfully torn down "

    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1472
    :try_start_5
    iget-object v2, p0, Lcom/android/server/wifi/WifiNative;->mIfaceMgr:Lcom/android/server/wifi/WifiNative$IfaceManager;

    iget v3, p1, Lcom/android/server/wifi/WifiNative$Iface;->id:I

    invoke-static {v2, v3}, Lcom/android/server/wifi/WifiNative$IfaceManager;->-$$Nest$mremoveIface(Lcom/android/server/wifi/WifiNative$IfaceManager;I)Lcom/android/server/wifi/WifiNative$Iface;

    .line 1473
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNative;->onInterfaceDestroyed(Lcom/android/server/wifi/WifiNative$Iface;)V

    .line 1474
    const-string p0, "WifiNative"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x1

    .line 1475
    monitor-exit v1

    return p0

    :catchall_23
    move-exception p0

    .line 1476
    monitor-exit v1
    :try_end_25
    .catchall {:try_start_5 .. :try_end_25} :catchall_23

    throw p0
.end method

.method private initializeUnknownAkmMapping()V
    .registers 11

    .line 204
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mContext:Landroid/net/wifi/WifiContext;

    .line 205
    invoke-virtual {v0}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f01001c

    .line 206
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_11

    goto/16 :goto_cf

    .line 210
    :cond_11
    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_14
    if-ge v3, v1, :cond_cf

    aget-object v4, v0, v3

    if-nez v4, :cond_1c

    goto/16 :goto_cb

    .line 214
    :cond_1c
    const-string v5, ","

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 215
    array-length v6, v5

    const/4 v7, 0x2

    const-string v8, "WifiNative"

    if-eq v6, v7, :cond_40

    .line 216
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Failed to parse config_wifiUnknownAkmToKnownAkmMapping line="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ". Should contain only two values separated by comma"

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v8, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_cb

    .line 224
    :cond_40
    :try_start_40
    aget-object v6, v5, v2

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    const/4 v7, 0x1

    .line 225
    aget-object v5, v5, v7

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    .line 229
    invoke-static {v5}, Lcom/android/server/wifi/util/InformationElementUtil$Capabilities;->akmToScanResultKeyManagementScheme(I)I

    move-result v7

    const/16 v9, 0x17

    if-eq v7, v9, :cond_8d

    .line 232
    iget-object v5, p0, Lcom/android/server/wifi/WifiNative;->mUnknownAkmMap:Landroid/util/SparseIntArray;

    if-nez v5, :cond_6b

    .line 233
    new-instance v5, Landroid/util/SparseIntArray;

    invoke-direct {v5}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v5, p0, Lcom/android/server/wifi/WifiNative;->mUnknownAkmMap:Landroid/util/SparseIntArray;

    goto :goto_6b

    :catch_69
    move-exception v5

    goto :goto_b2

    .line 235
    :cond_6b
    :goto_6b
    iget-object v5, p0, Lcom/android/server/wifi/WifiNative;->mUnknownAkmMap:Landroid/util/SparseIntArray;

    invoke-virtual {v5, v6, v7}, Landroid/util/SparseIntArray;->put(II)V

    .line 236
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "unknown AKM = "

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " - converted keyMgmtScheme: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v8, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_cb

    .line 243
    :cond_8d
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Known AKM: "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " is not defined in the framework. Hence Failed to add AKM: "

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " in UnknownAkmMap. Parsed config from overlay: "

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v8, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_b1
    .catch Ljava/lang/Exception; {:try_start_40 .. :try_end_b1} :catch_69

    goto :goto_cb

    .line 256
    :goto_b2
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Parsing config_wifiUnknownAkmToKnownAkmMapping line="

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ". Exception occurred:"

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v8, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_cb
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_14

    :cond_cf
    :goto_cf
    return-void
.end method

.method private onClientInterfaceForConnectivityDestroyed(Lcom/android/server/wifi/WifiNative$Iface;)V
    .registers 8

    .line 924
    const-string v0, "Failed to teardown nl80211 iface on "

    const-string v1, "Failed to teardown iface in supplicant on "

    const-string v2, "Failed to unregister network observer on "

    iget-object v3, p0, Lcom/android/server/wifi/WifiNative;->mLock:Ljava/lang/Object;

    monitor-enter v3

    .line 925
    :try_start_9
    iget-object v4, p0, Lcom/android/server/wifi/WifiNative;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object v5, p1, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    invoke-virtual {v4, v5}, Lcom/android/server/wifi/WifiMonitor;->stopMonitoring(Ljava/lang/String;)V

    .line 926
    iget-object v4, p1, Lcom/android/server/wifi/WifiNative$Iface;->networkObserver:Lcom/android/server/wifi/WifiNative$NetworkObserverInternal;

    invoke-direct {p0, v4}, Lcom/android/server/wifi/WifiNative;->unregisterNetworkObserver(Lcom/android/server/wifi/WifiNative$NetworkObserverInternal;)Z

    move-result v4

    if-nez v4, :cond_2c

    .line 927
    const-string v4, "WifiNative"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2c

    :catchall_2a
    move-exception p0

    goto :goto_6a

    .line 929
    :cond_2c
    :goto_2c
    iget-object v2, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    iget-object v4, p1, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    invoke-virtual {v2, v4}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->teardownIface(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_47

    .line 930
    const-string v2, "WifiNative"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 932
    :cond_47
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    iget-object v2, p1, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/nl80211/Nl80211Native;->tearDownClientInterface(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_62

    .line 933
    const-string v1, "WifiNative"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 935
    :cond_62
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNative;->stopSupplicantIfNecessary()V

    .line 936
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNative;->stopHalAndNl80211NativeIfNecessary()V

    .line 937
    monitor-exit v3

    return-void

    :goto_6a
    monitor-exit v3
    :try_end_6b
    .catchall {:try_start_9 .. :try_end_6b} :catchall_2a

    throw p0
.end method

.method private onClientInterfaceForScanDestroyed(Lcom/android/server/wifi/WifiNative$Iface;)V
    .registers 7

    .line 942
    const-string v0, "Failed to teardown nl80211 iface on "

    const-string v1, "Failed to unregister network observer on "

    iget-object v2, p0, Lcom/android/server/wifi/WifiNative;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 943
    :try_start_7
    iget-object v3, p0, Lcom/android/server/wifi/WifiNative;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object v4, p1, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/android/server/wifi/WifiMonitor;->stopMonitoring(Ljava/lang/String;)V

    .line 944
    iget-object v3, p1, Lcom/android/server/wifi/WifiNative$Iface;->networkObserver:Lcom/android/server/wifi/WifiNative$NetworkObserverInternal;

    invoke-direct {p0, v3}, Lcom/android/server/wifi/WifiNative;->unregisterNetworkObserver(Lcom/android/server/wifi/WifiNative$NetworkObserverInternal;)Z

    move-result v3

    if-nez v3, :cond_2a

    .line 945
    const-string v3, "WifiNative"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2a

    :catchall_28
    move-exception p0

    goto :goto_4a

    .line 947
    :cond_2a
    :goto_2a
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    iget-object v3, p1, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    invoke-virtual {v1, v3}, Lcom/android/server/wifi/nl80211/Nl80211Native;->tearDownClientInterface(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_45

    .line 948
    const-string v1, "WifiNative"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 950
    :cond_45
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNative;->stopHalAndNl80211NativeIfNecessary()V

    .line 951
    monitor-exit v2

    return-void

    :goto_4a
    monitor-exit v2
    :try_end_4b
    .catchall {:try_start_7 .. :try_end_4b} :catchall_28

    throw p0
.end method

.method private onInterfaceDestroyed(Lcom/android/server/wifi/WifiNative$Iface;)V
    .registers 5

    .line 978
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 979
    :try_start_3
    iget v1, p1, Lcom/android/server/wifi/WifiNative$Iface;->type:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_e

    .line 980
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNative;->onClientInterfaceForConnectivityDestroyed(Lcom/android/server/wifi/WifiNative$Iface;)V

    goto :goto_1a

    :catchall_c
    move-exception p0

    goto :goto_2b

    :cond_e
    const/4 v2, 0x2

    if-ne v1, v2, :cond_15

    .line 982
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNative;->onClientInterfaceForScanDestroyed(Lcom/android/server/wifi/WifiNative$Iface;)V

    goto :goto_1a

    :cond_15
    if-nez v1, :cond_1a

    .line 984
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNative;->onSoftApInterfaceDestroyed(Lcom/android/server/wifi/WifiNative$Iface;)V

    .line 989
    :cond_1a
    :goto_1a
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiVendorHal;->isVendorHalReady()Z

    move-result p0

    if-eqz p0, :cond_29

    .line 990
    iget-object p0, p1, Lcom/android/server/wifi/WifiNative$Iface;->externalListener:Lcom/android/server/wifi/WifiNative$InterfaceCallback;

    iget-object p1, p1, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    invoke-interface {p0, p1}, Lcom/android/server/wifi/WifiNative$InterfaceCallback;->onDestroyed(Ljava/lang/String;)V

    .line 992
    :cond_29
    monitor-exit v0

    return-void

    :goto_2b
    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_3 .. :try_end_2c} :catchall_c

    throw p0
.end method

.method private onInterfaceStateChanged(Lcom/android/server/wifi/WifiNative$Iface;Z)V
    .registers 7

    .line 1097
    const-string v0, "Interface state changed on "

    const-string v1, "Interface status unchanged on "

    iget-object v2, p0, Lcom/android/server/wifi/WifiNative;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 1099
    :try_start_7
    iget-boolean v3, p1, Lcom/android/server/wifi/WifiNative$Iface;->isUp:Z

    if-ne p2, v3, :cond_32

    .line 1100
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiNative;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_30

    .line 1101
    const-string p0, "WifiNative"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " from "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, ", Ignoring..."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_30

    :catchall_2e
    move-exception p0

    goto :goto_74

    .line 1104
    :cond_30
    :goto_30
    monitor-exit v2

    return-void

    .line 1106
    :cond_32
    const-string v1, "WifiNative"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", isUp="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4b
    .catchall {:try_start_7 .. :try_end_4b} :catchall_2e

    .line 1110
    iget-object v0, p1, Lcom/android/server/wifi/WifiNative$Iface;->externalListener:Lcom/android/server/wifi/WifiNative$InterfaceCallback;

    if-eqz p2, :cond_55

    .line 1108
    :try_start_4f
    iget-object p0, p1, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    invoke-interface {v0, p0}, Lcom/android/server/wifi/WifiNative$InterfaceCallback;->onUp(Ljava/lang/String;)V

    goto :goto_70

    .line 1110
    :cond_55
    iget-object v1, p1, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/android/server/wifi/WifiNative$InterfaceCallback;->onDown(Ljava/lang/String;)V

    .line 1111
    iget v0, p1, Lcom/android/server/wifi/WifiNative$Iface;->type:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_6b

    const/4 v1, 0x2

    if-ne v0, v1, :cond_63

    goto :goto_6b

    :cond_63
    if-nez v0, :cond_70

    .line 1115
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiMetrics;->incrementNumSoftApInterfaceDown()V

    goto :goto_70

    .line 1113
    :cond_6b
    :goto_6b
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiMetrics;->incrementNumClientInterfaceDown()V

    .line 1118
    :cond_70
    :goto_70
    iput-boolean p2, p1, Lcom/android/server/wifi/WifiNative$Iface;->isUp:Z

    .line 1119
    monitor-exit v2

    return-void

    :goto_74
    monitor-exit v2
    :try_end_75
    .catchall {:try_start_4f .. :try_end_75} :catchall_2e

    throw p0
.end method

.method private onNativeDaemonDeath()V
    .registers 5

    .line 1029
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1030
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mStatusListeners:Ljava/util/HashSet;

    invoke-virtual {v1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/WifiNative$StatusListener;

    const/4 v3, 0x0

    .line 1031
    invoke-interface {v2, v3}, Lcom/android/server/wifi/WifiNative$StatusListener;->onStatusChanged(Z)V

    goto :goto_9

    :catchall_1a
    move-exception p0

    goto :goto_35

    .line 1033
    :cond_1c
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mStatusListeners:Ljava/util/HashSet;

    invoke-virtual {p0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_22
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_33

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/WifiNative$StatusListener;

    const/4 v2, 0x1

    .line 1034
    invoke-interface {v1, v2}, Lcom/android/server/wifi/WifiNative$StatusListener;->onStatusChanged(Z)V

    goto :goto_22

    .line 1036
    :cond_33
    monitor-exit v0

    return-void

    :goto_35
    monitor-exit v0
    :try_end_36
    .catchall {:try_start_3 .. :try_end_36} :catchall_1a

    throw p0
.end method

.method private onSoftApInterfaceDestroyed(Lcom/android/server/wifi/WifiNative$Iface;)V
    .registers 8

    .line 956
    const-string v0, "Failed to teardown iface in nl80211 on "

    const-string v1, "Failed to remove access point on "

    const-string v2, "Failed to unregister network observer on "

    iget-object v3, p0, Lcom/android/server/wifi/WifiNative;->mLock:Ljava/lang/Object;

    monitor-enter v3

    .line 957
    :try_start_9
    iget-object v4, p1, Lcom/android/server/wifi/WifiNative$Iface;->networkObserver:Lcom/android/server/wifi/WifiNative$NetworkObserverInternal;

    invoke-direct {p0, v4}, Lcom/android/server/wifi/WifiNative;->unregisterNetworkObserver(Lcom/android/server/wifi/WifiNative$NetworkObserverInternal;)Z

    move-result v4

    if-nez v4, :cond_25

    .line 958
    const-string v4, "WifiNative"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_25

    :catchall_23
    move-exception p0

    goto :goto_6e

    .line 960
    :cond_25
    :goto_25
    iget-object v2, p0, Lcom/android/server/wifi/WifiNative;->mHostapdHal:Lcom/android/server/wifi/HostapdHal;

    iget-object v4, p1, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    invoke-virtual {v2, v4}, Lcom/android/server/wifi/HostapdHal;->removeAccessPoint(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_40

    .line 961
    const-string v2, "WifiNative"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 963
    :cond_40
    iget-object v1, p1, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    .line 964
    iget-object v2, p0, Lcom/android/server/wifi/WifiNative;->mNl80211IfacesForBridgedAp:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_4d

    move-object v1, v2

    .line 968
    :cond_4d
    iget-object v2, p0, Lcom/android/server/wifi/WifiNative;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {v2, v1}, Lcom/android/server/wifi/nl80211/Nl80211Native;->tearDownSoftApInterface(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_66

    .line 969
    const-string v1, "WifiNative"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 971
    :cond_66
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNative;->stopHostapdIfNecessary()V

    .line 972
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNative;->stopHalAndNl80211NativeIfNecessary()V

    .line 973
    monitor-exit v3

    return-void

    :goto_6e
    monitor-exit v3
    :try_end_6f
    .catchall {:try_start_9 .. :try_end_6f} :catchall_23

    throw p0
.end method

.method private registerInterfaceObserver()V
    .registers 4

    .line 893
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getWifiGlobals()Lcom/android/server/wifi/WifiGlobals;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiGlobals;->isWifiInterfaceAddedSelfRecoveryEnabled()Z

    move-result v0

    if-nez v0, :cond_d

    return-void

    .line 896
    :cond_d
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mInterfaceObserver:Lcom/android/server/wifi/WifiNative$InterfaceObserverInternal;

    const-string v1, "WifiNative"

    if-eqz v0, :cond_19

    .line 897
    const-string p0, "Interface observer has previously been registered."

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 900
    :cond_19
    new-instance v0, Lcom/android/server/wifi/WifiNative$InterfaceObserverInternal;

    const/4 v2, 0x0

    invoke-direct {v0, p0, v2}, Lcom/android/server/wifi/WifiNative$InterfaceObserverInternal;-><init>(Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/WifiNative-IA;)V

    iput-object v0, p0, Lcom/android/server/wifi/WifiNative;->mInterfaceObserver:Lcom/android/server/wifi/WifiNative$InterfaceObserverInternal;

    .line 901
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mNetdWrapper:Lcom/android/server/wifi/util/NetdWrapper;

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/util/NetdWrapper;->registerObserver(Lcom/android/server/wifi/util/NetdWrapper$NetdEventObserver;)V

    .line 902
    const-string p0, "Registered new interface observer."

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private registerNetworkObserver(Lcom/android/server/wifi/WifiNative$NetworkObserverInternal;)Z
    .registers 2

    if-nez p1, :cond_4

    const/4 p0, 0x0

    return p0

    .line 908
    :cond_4
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mNetdWrapper:Lcom/android/server/wifi/util/NetdWrapper;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/util/NetdWrapper;->registerObserver(Lcom/android/server/wifi/util/NetdWrapper$NetdEventObserver;)V

    const/4 p0, 0x1

    return p0
.end method

.method private registerNl80211ListenerIfNecessary()V
    .registers 3

    .line 777
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mCountryCodeChangeListener:Lcom/android/server/wifi/WifiNative$CountryCodeChangeListenerInternal;

    if-nez v0, :cond_1e

    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 779
    new-instance v0, Lcom/android/server/wifi/WifiNative$CountryCodeChangeListenerInternal;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/server/wifi/WifiNative$CountryCodeChangeListenerInternal;-><init>(Lcom/android/server/wifi/WifiNative-IA;)V

    iput-object v0, p0, Lcom/android/server/wifi/WifiNative;->mCountryCodeChangeListener:Lcom/android/server/wifi/WifiNative$CountryCodeChangeListenerInternal;

    .line 780
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    new-instance v1, Lcom/android/server/wifi/WifiNative$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/android/server/wifi/WifiNative$$ExternalSyntheticLambda0;-><init>()V

    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mCountryCodeChangeListener:Lcom/android/server/wifi/WifiNative$CountryCodeChangeListenerInternal;

    invoke-virtual {v0, v1, p0}, Lcom/android/server/wifi/nl80211/Nl80211Native;->registerCountryCodeChangedListener(Ljava/util/concurrent/Executor;Lcom/android/server/wifi/nl80211/Nl80211Native$CountryCodeChangedListener;)Z

    :cond_1e
    return-void
.end method

.method private removeApIface(Lcom/android/server/wifi/WifiNative$Iface;)Z
    .registers 5

    .line 1499
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1500
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiVendorHal;->isVendorHalSupported()Z

    move-result v1

    if-eqz v1, :cond_17

    .line 1501
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    iget-object p1, p1, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->removeApIface(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_15
    move-exception p0

    goto :goto_24

    .line 1503
    :cond_17
    const-string v1, "WifiNative"

    const-string v2, "Vendor Hal not supported, ignoring removeApIface."

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1504
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNative;->handleIfaceRemovalWhenVendorHalNotSupported(Lcom/android/server/wifi/WifiNative$Iface;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1506
    :goto_24
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_3 .. :try_end_25} :catchall_15

    throw p0
.end method

.method private removeStaIface(Lcom/android/server/wifi/WifiNative$Iface;)Z
    .registers 5

    .line 1485
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1486
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiVendorHal;->isVendorHalSupported()Z

    move-result v1

    if-eqz v1, :cond_17

    .line 1487
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    iget-object p1, p1, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->removeStaIface(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_15
    move-exception p0

    goto :goto_24

    .line 1489
    :cond_17
    const-string v1, "WifiNative"

    const-string v2, "Vendor Hal not supported, ignoring removeStaIface."

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1490
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNative;->handleIfaceRemovalWhenVendorHalNotSupported(Lcom/android/server/wifi/WifiNative$Iface;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1492
    :goto_24
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_3 .. :try_end_25} :catchall_15

    throw p0
.end method

.method private saveCompleteFeatureSetInConfigStoreIfNecessary(Ljava/util/BitSet;)V
    .registers 4

    .line 5511
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNative;->getCompleteFeatureSetFromConfigStore()Ljava/util/BitSet;

    move-result-object v0

    .line 5512
    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_32

    .line 5513
    iput-object p1, p0, Lcom/android/server/wifi/WifiNative;->mCachedFeatureSet:Ljava/util/BitSet;

    .line 5514
    iget-object p1, p0, Lcom/android/server/wifi/WifiNative;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getSettingsConfigStore()Lcom/android/server/wifi/WifiSettingsConfigStore;

    move-result-object p1

    sget-object v0, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_NATIVE_EXTENDED_SUPPORTED_FEATURES:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mCachedFeatureSet:Ljava/util/BitSet;

    .line 5515
    invoke-virtual {v1}, Ljava/util/BitSet;->toLongArray()[J

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/android/server/wifi/WifiSettingsConfigStore;->put(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;Ljava/lang/Object;)V

    .line 5516
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Supported features is updated in config store: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mCachedFeatureSet:Ljava/util/BitSet;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiNative"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_32
    return-void
.end method

.method private startAndWaitForHostapdConnection()Z
    .registers 6

    .line 2500
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mHostapdHal:Lcom/android/server/wifi/HostapdHal;

    invoke-virtual {v0}, Lcom/android/server/wifi/HostapdHal;->isInitializationStarted()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_12

    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mHostapdHal:Lcom/android/server/wifi/HostapdHal;

    .line 2501
    invoke-virtual {v0}, Lcom/android/server/wifi/HostapdHal;->initialize()Z

    move-result v0

    if-nez v0, :cond_12

    return v1

    .line 2504
    :cond_12
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mHostapdHal:Lcom/android/server/wifi/HostapdHal;

    invoke-virtual {v0}, Lcom/android/server/wifi/HostapdHal;->startDaemon()Z

    move-result v0

    if-nez v0, :cond_22

    .line 2505
    const-string p0, "WifiNative"

    const-string v0, "Failed to startup hostapd"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_22
    move v0, v1

    :goto_23
    if-nez v1, :cond_3b

    add-int/lit8 v2, v0, 0x1

    const/16 v3, 0x32

    if-ge v0, v3, :cond_3b

    .line 2512
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mHostapdHal:Lcom/android/server/wifi/HostapdHal;

    invoke-virtual {v0}, Lcom/android/server/wifi/HostapdHal;->isInitializationComplete()Z

    move-result v1

    if-eqz v1, :cond_34

    goto :goto_3b

    :cond_34
    const-wide/16 v3, 0x64

    .line 2517
    :try_start_36
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_39
    .catch Ljava/lang/InterruptedException; {:try_start_36 .. :try_end_39} :catch_39

    :catch_39
    move v0, v2

    goto :goto_23

    :cond_3b
    :goto_3b
    return v1
.end method

.method private startAndWaitForSupplicantConnection()Z
    .registers 6

    .line 794
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {v0}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->isInitializationStarted()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_12

    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    .line 795
    invoke-virtual {v0}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->initialize()Z

    move-result v0

    if-nez v0, :cond_12

    return v1

    .line 798
    :cond_12
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {v0}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->startDaemon()Z

    move-result v0

    if-nez v0, :cond_22

    .line 799
    const-string p0, "WifiNative"

    const-string v0, "Failed to startup supplicant"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_22
    move v0, v1

    :goto_23
    if-nez v1, :cond_3b

    add-int/lit8 v2, v0, 0x1

    const/16 v3, 0x32

    if-ge v0, v3, :cond_3b

    .line 806
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {v0}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->isInitializationComplete()Z

    move-result v1

    if-eqz v1, :cond_34

    goto :goto_3b

    :cond_34
    const-wide/16 v3, 0x64

    .line 811
    :try_start_36
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_39
    .catch Ljava/lang/InterruptedException; {:try_start_36 .. :try_end_39} :catch_39

    :catch_39
    move v0, v2

    goto :goto_23

    :cond_3b
    :goto_3b
    return v1
.end method

.method private startHal()Z
    .registers 5

    .line 737
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 738
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mIfaceMgr:Lcom/android/server/wifi/WifiNative$IfaceManager;

    invoke-static {v1}, Lcom/android/server/wifi/WifiNative$IfaceManager;->-$$Nest$mhasAnyIface(Lcom/android/server/wifi/WifiNative$IfaceManager;)Z

    move-result v1

    if-nez v1, :cond_3e

    .line 739
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiVendorHal;->isVendorHalSupported()Z

    move-result v1

    if-eqz v1, :cond_37

    .line 740
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiVendorHal;->startVendorHal()Z

    move-result v1

    if-nez v1, :cond_27

    .line 741
    const-string p0, "WifiNative"

    const-string v1, "Failed to start vendor HAL"

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    .line 742
    monitor-exit v0

    return p0

    :catchall_25
    move-exception p0

    goto :goto_44

    .line 744
    :cond_27
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v1

    if-eqz v1, :cond_3e

    .line 745
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    iget-object v2, p0, Lcom/android/server/wifi/WifiNative;->mCachedCoexUnsafeChannels:Ljava/util/List;

    iget v3, p0, Lcom/android/server/wifi/WifiNative;->mCachedCoexRestrictions:I

    invoke-virtual {v1, v2, v3}, Lcom/android/server/wifi/WifiVendorHal;->setCoexUnsafeChannels(Ljava/util/List;I)Z

    goto :goto_3e

    .line 749
    :cond_37
    const-string v1, "WifiNative"

    const-string v2, "Vendor Hal not supported, ignoring start."

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 752
    :cond_3e
    :goto_3e
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNative;->registerNl80211ListenerIfNecessary()V

    const/4 p0, 0x1

    .line 753
    monitor-exit v0

    return p0

    .line 754
    :goto_44
    monitor-exit v0
    :try_end_45
    .catchall {:try_start_3 .. :try_end_45} :catchall_25

    throw p0
.end method

.method private startHostapd()Z
    .registers 6

    .line 859
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 860
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mIfaceMgr:Lcom/android/server/wifi/WifiNative$IfaceManager;

    invoke-static {v1}, Lcom/android/server/wifi/WifiNative$IfaceManager;->-$$Nest$mhasAnyApIface(Lcom/android/server/wifi/WifiNative$IfaceManager;)Z

    move-result v1

    if-nez v1, :cond_34

    .line 861
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNative;->startAndWaitForHostapdConnection()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_1d

    .line 862
    const-string p0, "WifiNative"

    const-string v1, "Failed to connect to hostapd"

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 863
    monitor-exit v0

    return v2

    :catchall_1b
    move-exception p0

    goto :goto_37

    .line 865
    :cond_1d
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mHostapdHal:Lcom/android/server/wifi/HostapdHal;

    new-instance v3, Lcom/android/server/wifi/WifiNative$HostapdDeathHandlerInternal;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lcom/android/server/wifi/WifiNative$HostapdDeathHandlerInternal;-><init>(Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/WifiNative-IA;)V

    invoke-virtual {v1, v3}, Lcom/android/server/wifi/HostapdHal;->registerDeathHandler(Lcom/android/server/wifi/WifiNative$HostapdDeathEventHandler;)Z

    move-result p0

    if-nez p0, :cond_34

    .line 867
    const-string p0, "WifiNative"

    const-string v1, "Failed to register hostapd death handler"

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 868
    monitor-exit v0

    return v2

    :cond_34
    const/4 p0, 0x1

    .line 871
    monitor-exit v0

    return p0

    .line 872
    :goto_37
    monitor-exit v0
    :try_end_38
    .catchall {:try_start_3 .. :try_end_38} :catchall_1b

    throw p0
.end method

.method private startSupplicant()Z
    .registers 6

    .line 820
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 821
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mIfaceMgr:Lcom/android/server/wifi/WifiNative$IfaceManager;

    invoke-static {v1}, Lcom/android/server/wifi/WifiNative$IfaceManager;->-$$Nest$mhasAnyStaIfaceForConnectivity(Lcom/android/server/wifi/WifiNative$IfaceManager;)Z

    move-result v1

    if-nez v1, :cond_34

    .line 822
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNative;->startAndWaitForSupplicantConnection()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_1d

    .line 823
    const-string p0, "WifiNative"

    const-string v1, "Failed to connect to supplicant"

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 824
    monitor-exit v0

    return v2

    :catchall_1b
    move-exception p0

    goto :goto_37

    .line 826
    :cond_1d
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    new-instance v3, Lcom/android/server/wifi/WifiNative$SupplicantDeathHandlerInternal;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lcom/android/server/wifi/WifiNative$SupplicantDeathHandlerInternal;-><init>(Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/WifiNative-IA;)V

    invoke-virtual {v1, v3}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->registerDeathHandler(Lcom/android/server/wifi/WifiNative$SupplicantDeathEventHandler;)Z

    move-result p0

    if-nez p0, :cond_34

    .line 828
    const-string p0, "WifiNative"

    const-string v1, "Failed to register supplicant death handler"

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 829
    monitor-exit v0

    return v2

    :cond_34
    const/4 p0, 0x1

    .line 832
    monitor-exit v0

    return p0

    .line 833
    :goto_37
    monitor-exit v0
    :try_end_38
    .catchall {:try_start_3 .. :try_end_38} :catchall_1b

    throw p0
.end method

.method private stopHalAndNl80211NativeIfNecessary()V
    .registers 4

    .line 759
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 760
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mIfaceMgr:Lcom/android/server/wifi/WifiNative$IfaceManager;

    invoke-static {v1}, Lcom/android/server/wifi/WifiNative$IfaceManager;->-$$Nest$mhasAnyIface(Lcom/android/server/wifi/WifiNative$IfaceManager;)Z

    move-result v1

    if-nez v1, :cond_32

    .line 761
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {v1}, Lcom/android/server/wifi/nl80211/Nl80211Native;->tearDownInterfaces()Z

    move-result v1

    if-nez v1, :cond_1d

    .line 762
    const-string v1, "WifiNative"

    const-string v2, "Failed to teardown ifaces from nl80211"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1d

    :catchall_1b
    move-exception p0

    goto :goto_34

    .line 764
    :cond_1d
    :goto_1d
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiVendorHal;->isVendorHalSupported()Z

    move-result v1

    if-eqz v1, :cond_2b

    .line 765
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiVendorHal;->stopVendorHal()V

    goto :goto_32

    .line 767
    :cond_2b
    const-string p0, "WifiNative"

    const-string v1, "Vendor Hal not supported, ignoring stop."

    invoke-static {p0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 770
    :cond_32
    :goto_32
    monitor-exit v0

    return-void

    :goto_34
    monitor-exit v0
    :try_end_35
    .catchall {:try_start_3 .. :try_end_35} :catchall_1b

    throw p0
.end method

.method private stopHostapdIfNecessary()V
    .registers 4

    .line 877
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 878
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mIfaceMgr:Lcom/android/server/wifi/WifiNative$IfaceManager;

    invoke-static {v1}, Lcom/android/server/wifi/WifiNative$IfaceManager;->-$$Nest$mhasAnyApIface(Lcom/android/server/wifi/WifiNative$IfaceManager;)Z

    move-result v1

    if-nez v1, :cond_22

    .line 879
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mHostapdHal:Lcom/android/server/wifi/HostapdHal;

    invoke-virtual {v1}, Lcom/android/server/wifi/HostapdHal;->deregisterDeathHandler()Z

    move-result v1

    if-nez v1, :cond_1d

    .line 880
    const-string v1, "WifiNative"

    const-string v2, "Failed to deregister hostapd death handler"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1d

    :catchall_1b
    move-exception p0

    goto :goto_24

    .line 882
    :cond_1d
    :goto_1d
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mHostapdHal:Lcom/android/server/wifi/HostapdHal;

    invoke-virtual {p0}, Lcom/android/server/wifi/HostapdHal;->terminate()V

    .line 884
    :cond_22
    monitor-exit v0

    return-void

    :goto_24
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_3 .. :try_end_25} :catchall_1b

    throw p0
.end method

.method private stopSupplicantIfNecessary()V
    .registers 4

    .line 838
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 839
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mIfaceMgr:Lcom/android/server/wifi/WifiNative$IfaceManager;

    invoke-static {v1}, Lcom/android/server/wifi/WifiNative$IfaceManager;->-$$Nest$mhasAnyStaIfaceForConnectivity(Lcom/android/server/wifi/WifiNative$IfaceManager;)Z

    move-result v1

    if-nez v1, :cond_44

    .line 840
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->isInitializationStarted()Z

    move-result v1

    if-eqz v1, :cond_25

    .line 841
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->deregisterDeathHandler()Z

    move-result v1

    if-nez v1, :cond_25

    .line 842
    const-string v1, "WifiNative"

    const-string v2, "Failed to deregister supplicant death handler"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_25

    :catchall_23
    move-exception p0

    goto :goto_46

    .line 846
    :cond_25
    :goto_25
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mIfaceMgr:Lcom/android/server/wifi/WifiNative$IfaceManager;

    invoke-static {v1}, Lcom/android/server/wifi/WifiNative$IfaceManager;->-$$Nest$mhasAnyP2pIface(Lcom/android/server/wifi/WifiNative$IfaceManager;)Z

    move-result v1

    if-nez v1, :cond_44

    .line 847
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->isInitializationStarted()Z

    move-result v1

    if-eqz v1, :cond_3b

    .line 848
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->terminate()V

    goto :goto_44

    .line 850
    :cond_3b
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiInjector;->getWifiP2pNative()Lcom/android/server/wifi/p2p/WifiP2pNative;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/WifiP2pNative;->stopP2pSupplicantIfNecessary()V

    .line 854
    :cond_44
    :goto_44
    monitor-exit v0

    return-void

    :goto_46
    monitor-exit v0
    :try_end_47
    .catchall {:try_start_3 .. :try_end_47} :catchall_23

    throw p0
.end method

.method private takeBugReportInterfaceFailureIfNeeded(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 1617
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getDeviceConfigFacade()Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/DeviceConfigFacade;->isInterfaceFailureBugreportEnabled()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 1618
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiInjector;->getWifiDiagnostics()Lcom/android/server/wifi/WifiDiagnostics;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/WifiDiagnostics;->takeBugReport(Ljava/lang/String;Ljava/lang/String;)V

    :cond_15
    return-void
.end method

.method private unregisterNetworkObserver(Lcom/android/server/wifi/WifiNative$NetworkObserverInternal;)Z
    .registers 2

    if-nez p1, :cond_4

    const/4 p0, 0x0

    return p0

    .line 915
    :cond_4
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mNetdWrapper:Lcom/android/server/wifi/util/NetdWrapper;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/util/NetdWrapper;->unregisterObserver(Lcom/android/server/wifi/util/NetdWrapper$NetdEventObserver;)V

    const/4 p0, 0x1

    return p0
.end method

.method private updateSupportedBandForStaInternal(Lcom/android/server/wifi/WifiNative$Iface;)V
    .registers 7

    .line 4244
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    const/16 v1, 0x1f

    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 4245
    invoke-virtual {v0, v1, v2, v3}, Lcom/android/server/wifi/WifiVendorHal;->getUsableChannels(III)Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_3e

    .line 4251
    invoke-virtual {p0, v2}, Lcom/android/server/wifi/WifiNative;->getChannelsForBand(I)[I

    move-result-object v0

    array-length v0, v0

    if-lez v0, :cond_14

    goto :goto_15

    :cond_14
    move v2, v3

    :goto_15
    const/4 v0, 0x2

    .line 4254
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiNative;->getChannelsForBand(I)[I

    move-result-object v0

    array-length v0, v0

    if-gtz v0, :cond_25

    const/4 v0, 0x4

    .line 4255
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiNative;->getChannelsForBand(I)[I

    move-result-object v0

    array-length v0, v0

    if-lez v0, :cond_27

    :cond_25
    or-int/lit8 v2, v2, 0x2

    :cond_27
    const/16 v0, 0x8

    .line 4258
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiNative;->getChannelsForBand(I)[I

    move-result-object v0

    array-length v0, v0

    if-lez v0, :cond_32

    or-int/lit8 v2, v2, 0x8

    :cond_32
    const/16 v0, 0x10

    .line 4261
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiNative;->getChannelsForBand(I)[I

    move-result-object v0

    array-length v0, v0

    if-lez v0, :cond_76

    or-int/lit8 v2, v2, 0x10

    goto :goto_76

    :cond_3e
    move v1, v3

    .line 4265
    :goto_3f
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v3, v2, :cond_75

    .line 4266
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/WifiAvailableChannel;

    invoke-virtual {v2}, Landroid/net/wifi/WifiAvailableChannel;->getFrequencyMhz()I

    move-result v2

    .line 4267
    invoke-static {v2}, Landroid/net/wifi/ScanResult;->is24GHz(I)Z

    move-result v4

    if-eqz v4, :cond_58

    or-int/lit8 v1, v1, 0x1

    goto :goto_72

    .line 4269
    :cond_58
    invoke-static {v2}, Landroid/net/wifi/ScanResult;->is5GHz(I)Z

    move-result v4

    if-eqz v4, :cond_61

    or-int/lit8 v1, v1, 0x2

    goto :goto_72

    .line 4271
    :cond_61
    invoke-static {v2}, Landroid/net/wifi/ScanResult;->is6GHz(I)Z

    move-result v4

    if-eqz v4, :cond_6a

    or-int/lit8 v1, v1, 0x8

    goto :goto_72

    .line 4273
    :cond_6a
    invoke-static {v2}, Landroid/net/wifi/ScanResult;->is60GHz(I)Z

    move-result v2

    if-eqz v2, :cond_72

    or-int/lit8 v1, v1, 0x10

    :cond_72
    :goto_72
    add-int/lit8 v3, v3, 0x1

    goto :goto_3f

    :cond_75
    move v2, v1

    .line 4278
    :cond_76
    :goto_76
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiNative;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_9b

    .line 4279
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "updateSupportedBandForStaInternal "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p1, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " : 0x"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4280
    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 4279
    const-string v0, "WifiNative"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 4282
    :cond_9b
    iput v2, p1, Lcom/android/server/wifi/WifiNative$Iface;->bandsSupported:I

    return-void
.end method

.method private static wifiModeToWifiStandard(I)I
    .registers 1

    .line 0
    packed-switch p0, :pswitch_data_10

    const/4 p0, 0x0

    return p0

    :pswitch_5
    const/16 p0, 0x8

    return p0

    :pswitch_8
    const/4 p0, 0x6

    return p0

    :pswitch_a
    const/4 p0, 0x5

    return p0

    :pswitch_c
    const/4 p0, 0x4

    return p0

    :pswitch_e
    const/4 p0, 0x1

    return p0

    :pswitch_data_10
    .packed-switch 0x1
        :pswitch_e
        :pswitch_e
        :pswitch_e
        :pswitch_c
        :pswitch_a
        :pswitch_8
        :pswitch_5
    .end packed-switch
.end method


# virtual methods
.method public addDppPeerUri(Ljava/lang/String;Ljava/lang/String;)I
    .registers 3

    .line 3350
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->addDppPeerUri(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public addFakeScanDetail(Lcom/android/server/wifi/ScanDetail;)V
    .registers 3

    .line 2186
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mFakeScanDetails:Ljava/util/ArrayList;

    monitor-enter v0

    .line 2187
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mFakeScanDetails:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2188
    monitor-exit v0

    return-void

    :catchall_a
    move-exception p0

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw p0
.end method

.method public addHlpReq(Ljava/lang/String;Landroid/net/MacAddress;[B)Z
    .registers 4

    .line 2876
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p2}, Landroid/net/MacAddress;->toByteArray()[B

    move-result-object p2

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->addHlpReq(Ljava/lang/String;[B[B)Z

    move-result p0

    return p0
.end method

.method addQosPolicyRequestForScs(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;
    .registers 3

    .line 5421
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->addQosPolicyRequestForScs(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public canDeviceSupportCreateTypeCombo(Landroid/util/SparseArray;)Z
    .registers 3

    .line 4023
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 4024
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->canDeviceSupportCreateTypeCombo(Landroid/util/SparseArray;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_b
    move-exception p0

    .line 4025
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw p0
.end method

.method public cancelUsdPublish(Ljava/lang/String;I)V
    .registers 3

    .line 341
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->cancelUsdPublish(Ljava/lang/String;I)V

    return-void
.end method

.method public cancelUsdSubscribe(Ljava/lang/String;I)V
    .registers 3

    .line 348
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->cancelUsdSubscribe(Ljava/lang/String;I)V

    return-void
.end method

.method public configureNeighborDiscoveryOffload(Ljava/lang/String;Z)Z
    .registers 3

    .line 5049
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/WifiVendorHal;->configureNeighborDiscoveryOffload(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public configureRoaming(Ljava/lang/String;Lcom/android/server/wifi/WifiNative$RoamingConfig;)Z
    .registers 3

    .line 5126
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/WifiVendorHal;->configureRoaming(Ljava/lang/String;Lcom/android/server/wifi/WifiNative$RoamingConfig;)Z

    move-result p0

    return p0
.end method

.method public connectToNetwork(Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;)Z
    .registers 4

    .line 3198
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/nl80211/Nl80211Native;->abortScan(Ljava/lang/String;)V

    .line 3199
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->connectToNetwork(Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;)Z

    move-result p0

    return p0
.end method

.method public countryCodeChanged(Ljava/lang/String;)V
    .registers 4

    .line 5488
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    if-eqz v0, :cond_28

    .line 5490
    :try_start_6
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/nl80211/Nl80211Native;->notifyCountryCodeChanged(Ljava/lang/String;)V
    :try_end_b
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_b} :catch_c

    return-void

    :catch_c
    move-exception p0

    .line 5492
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Fail to notify Nl80211Native country code changed to "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "due to exception:"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiNative"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_28
    return-void
.end method

.method public createNanIface(Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListener;Landroid/os/Handler;Landroid/os/WorkSource;Z)Lcom/android/server/wifi/WifiNative$Iface;
    .registers 9

    .line 1411
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1413
    :try_start_3
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNative;->startHal()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_15

    .line 1414
    const-string p0, "WifiNative"

    const-string p1, "Failed to start Hal"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1415
    monitor-exit v0

    return-object v2

    :catchall_13
    move-exception p0

    goto :goto_4d

    .line 1418
    :cond_15
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mIfaceMgr:Lcom/android/server/wifi/WifiNative$IfaceManager;

    const/4 v3, 0x4

    invoke-static {v1, v3}, Lcom/android/server/wifi/WifiNative$IfaceManager;->-$$Nest$mallocateIface(Lcom/android/server/wifi/WifiNative$IfaceManager;I)Lcom/android/server/wifi/WifiNative$Iface;

    move-result-object v1

    if-eqz v1, :cond_41

    .line 1420
    iget-object v3, p0, Lcom/android/server/wifi/WifiNative;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v3}, Lcom/android/server/wifi/WifiInjector;->getHalDeviceManager()Lcom/android/server/wifi/HalDeviceManager;

    move-result-object v3

    invoke-virtual {v3, p1, p2, p3, p4}, Lcom/android/server/wifi/HalDeviceManager;->createNanIface(Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListener;Landroid/os/Handler;Landroid/os/WorkSource;Z)Lcom/android/server/wifi/hal/WifiNanIface;

    move-result-object p1

    if-eqz p1, :cond_3a

    .line 1423
    iput-object p1, v1, Lcom/android/server/wifi/WifiNative$Iface;->iface:Lcom/android/server/wifi/hal/WifiHal$WifiInterface;

    .line 1424
    invoke-virtual {p1}, Lcom/android/server/wifi/hal/WifiNanIface;->getName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v1, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    .line 1425
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_3a

    .line 1426
    monitor-exit v0

    return-object v1

    .line 1429
    :cond_3a
    iget-object p1, p0, Lcom/android/server/wifi/WifiNative;->mIfaceMgr:Lcom/android/server/wifi/WifiNative$IfaceManager;

    iget p2, v1, Lcom/android/server/wifi/WifiNative$Iface;->id:I

    invoke-static {p1, p2}, Lcom/android/server/wifi/WifiNative$IfaceManager;->-$$Nest$mremoveIface(Lcom/android/server/wifi/WifiNative$IfaceManager;I)Lcom/android/server/wifi/WifiNative$Iface;

    .line 1431
    :cond_41
    const-string p1, "WifiNative"

    const-string p2, "Failed to allocate new Nan iface"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1432
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNative;->stopHalAndNl80211NativeIfNecessary()V

    .line 1433
    monitor-exit v0

    return-object v2

    .line 1434
    :goto_4d
    monitor-exit v0
    :try_end_4e
    .catchall {:try_start_3 .. :try_end_4e} :catchall_13

    throw p0
.end method

.method public createP2pIface(Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListener;Landroid/os/Handler;Landroid/os/WorkSource;)Lcom/android/server/wifi/WifiNative$Iface;
    .registers 8

    .line 1365
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1367
    :try_start_3
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNative;->startHal()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_1a

    .line 1368
    const-string p1, "WifiNative"

    const-string p2, "Failed to start Hal"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1369
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiMetrics;->incrementNumSetupP2pInterfaceFailureDueToHal()V

    .line 1370
    monitor-exit v0

    return-object v2

    :catchall_18
    move-exception p0

    goto :goto_55

    .line 1373
    :cond_1a
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mIfaceMgr:Lcom/android/server/wifi/WifiNative$IfaceManager;

    const/4 v3, 0x3

    invoke-static {v1, v3}, Lcom/android/server/wifi/WifiNative$IfaceManager;->-$$Nest$mallocateIface(Lcom/android/server/wifi/WifiNative$IfaceManager;I)Lcom/android/server/wifi/WifiNative$Iface;

    move-result-object v1

    if-nez v1, :cond_2f

    .line 1375
    const-string p1, "WifiNative"

    const-string p2, "Failed to allocate new P2P iface"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1376
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNative;->stopHalAndNl80211NativeIfNecessary()V

    .line 1377
    monitor-exit v0

    return-object v2

    .line 1379
    :cond_2f
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/WifiNative;->createP2pIfaceFromHalOrGetNameFromProperty(Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListener;Landroid/os/Handler;Landroid/os/WorkSource;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v1, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    .line 1381
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_53

    .line 1382
    const-string p1, "WifiNative"

    const-string p2, "Failed to create P2p iface in HalDeviceManager"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1383
    iget-object p1, p0, Lcom/android/server/wifi/WifiNative;->mIfaceMgr:Lcom/android/server/wifi/WifiNative$IfaceManager;

    iget p2, v1, Lcom/android/server/wifi/WifiNative$Iface;->id:I

    invoke-static {p1, p2}, Lcom/android/server/wifi/WifiNative$IfaceManager;->-$$Nest$mremoveIface(Lcom/android/server/wifi/WifiNative$IfaceManager;I)Lcom/android/server/wifi/WifiNative$Iface;

    .line 1384
    iget-object p1, p0, Lcom/android/server/wifi/WifiNative;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiMetrics;->incrementNumSetupP2pInterfaceFailureDueToHal()V

    .line 1385
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNative;->stopHalAndNl80211NativeIfNecessary()V

    .line 1386
    monitor-exit v0

    return-object v2

    .line 1388
    :cond_53
    monitor-exit v0

    return-object v1

    .line 1389
    :goto_55
    monitor-exit v0
    :try_end_56
    .catchall {:try_start_3 .. :try_end_56} :catchall_18

    throw p0
.end method

.method public disableMscs(Ljava/lang/String;)V
    .registers 2

    .line 5786
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->disableMscs(Ljava/lang/String;)V

    return-void
.end method

.method public disableNetwork(Ljava/lang/String;)Z
    .registers 2

    .line 3238
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->disableCurrentNetwork(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public disconnect(Ljava/lang/String;)Z
    .registers 2

    .line 2717
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->disconnect(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method protected dump(Ljava/io/PrintWriter;)V
    .registers 5

    .line 4712
    const-string v0, "Dump of WifiNative"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4713
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mIsLocationModeEnabled: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/android/server/wifi/WifiNative;->mIsLocationModeEnabled:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4714
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mLastLocationModeEnabledTimeMs: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/android/server/wifi/WifiNative;->mLastLocationModeEnabledTimeMs:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4715
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mHostapdHal:Lcom/android/server/wifi/HostapdHal;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/HostapdHal;->dump(Ljava/io/PrintWriter;)V

    .line 4716
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->dump(Ljava/io/PrintWriter;)V

    return-void
.end method

.method public enableFirmwareRoaming(Ljava/lang/String;I)I
    .registers 3

    .line 5110
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/WifiVendorHal;->enableFirmwareRoaming(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public enableMscs(Landroid/net/wifi/MscsParams;Ljava/lang/String;)V
    .registers 3

    .line 5768
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->enableMscs(Landroid/net/wifi/MscsParams;Ljava/lang/String;)V

    return-void
.end method

.method public enableStaAutoReconnect(Ljava/lang/String;Z)Z
    .registers 3

    .line 3179
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->enableAutoReconnect(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public enableVerboseLogging(ZZ)V
    .registers 5

    .line 270
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "enableVerboseLogging "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " hal "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiNative"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 271
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiNative;->mVerboseLoggingEnabled:Z

    .line 272
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/nl80211/Nl80211Native;->enableVerboseLogging(Z)V

    .line 273
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {v0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->enableVerboseLogging(ZZ)V

    .line 274
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mHostapdHal:Lcom/android/server/wifi/HostapdHal;

    invoke-virtual {v0, p1, p2}, Lcom/android/server/wifi/HostapdHal;->enableVerboseLogging(ZZ)V

    .line 275
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {v0, p1, p2}, Lcom/android/server/wifi/WifiVendorHal;->enableVerboseLogging(ZZ)V

    .line 276
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mIfaceMgr:Lcom/android/server/wifi/WifiNative$IfaceManager;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiNative$IfaceManager;->enableVerboseLogging(Z)V

    return-void
.end method

.method public flushAllHlp(Ljava/lang/String;)Z
    .registers 2

    .line 2865
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->flushAllHlp(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public flushRingBufferData()Z
    .registers 1

    .line 4685
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiVendorHal;->flushRingBufferData()Z

    move-result p0

    return p0
.end method

.method public forceClientDisconnect(Ljava/lang/String;Landroid/net/MacAddress;I)Z
    .registers 4

    .line 2576
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mHostapdHal:Lcom/android/server/wifi/HostapdHal;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/HostapdHal;->forceClientDisconnect(Ljava/lang/String;Landroid/net/MacAddress;I)Z

    move-result p0

    return p0
.end method

.method public generateDppBootstrapInfoForResponder(Ljava/lang/String;Ljava/lang/String;I)Lcom/android/server/wifi/WifiNative$DppBootstrapQrCodeInfo;
    .registers 5

    .line 3486
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    .line 3487
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiNative;->getMacAddress(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 3486
    invoke-virtual {v0, p1, p0, p2, p3}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->generateDppBootstrapInfoForResponder(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/android/server/wifi/WifiNative$DppBootstrapQrCodeInfo;

    move-result-object p0

    return-object p0
.end method

.method public generateSelfDppConfiguration(Ljava/lang/String;Ljava/lang/String;[B)Z
    .registers 4

    .line 5463
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->generateSelfDppConfiguration(Ljava/lang/String;Ljava/lang/String;[B)Z

    move-result p0

    return p0
.end method

.method public getApfCapabilities(Ljava/lang/String;)Landroid/net/apf/ApfCapabilities;
    .registers 2

    .line 4512
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->getApfCapabilities(Ljava/lang/String;)Landroid/net/apf/ApfCapabilities;

    move-result-object p0

    return-object p0
.end method

.method public getBgScanCapabilities(Ljava/lang/String;Lcom/android/server/wifi/WifiNative$ScanCapabilities;)Z
    .registers 3

    .line 3625
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/WifiVendorHal;->getBgScanCapabilities(Ljava/lang/String;Lcom/android/server/wifi/WifiNative$ScanCapabilities;)Z

    move-result p0

    return p0
.end method

.method public getBgScanResults(Ljava/lang/String;)[Landroid/net/wifi/WifiScanner$ScanData;
    .registers 2

    .line 3907
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->getBgScanResults(Ljava/lang/String;)[Landroid/net/wifi/WifiScanner$ScanData;

    move-result-object p0

    return-object p0
.end method

.method public getBridgedApInstances(Ljava/lang/String;)Ljava/util/List;
    .registers 4

    .line 1457
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1458
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiVendorHal;->isVendorHalSupported()Z

    move-result v1

    if-eqz v1, :cond_15

    .line 1459
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->getBridgedApInstances(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    monitor-exit v0

    return-object p0

    :catchall_13
    move-exception p0

    goto :goto_1f

    .line 1461
    :cond_15
    const-string p0, "WifiNative"

    const-string p1, "Vendor Hal not supported, ignoring getBridgedApInstances."

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    .line 1462
    monitor-exit v0

    return-object p0

    .line 1464
    :goto_1f
    monitor-exit v0
    :try_end_20
    .catchall {:try_start_3 .. :try_end_20} :catchall_13

    throw p0
.end method

.method getCachedScanResults(Ljava/lang/String;)Landroid/net/wifi/WifiScanner$ScanData;
    .registers 10

    .line 3940
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/WifiVendorHal;->getCachedScanData(Ljava/lang/String;)Landroid/net/wifi/WifiScanner$ScanData;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_e

    .line 3941
    invoke-virtual {p1}, Landroid/net/wifi/WifiScanner$ScanData;->getResults()[Landroid/net/wifi/ScanResult;

    move-result-object v1

    goto :goto_f

    :cond_e
    move-object v1, v0

    :goto_f
    if-nez v1, :cond_12

    return-object v0

    .line 3945
    :cond_12
    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiNative;->getCachedScanResultsFilteredByLocationModeEnabled([Landroid/net/wifi/ScanResult;)[Landroid/net/wifi/ScanResult;

    move-result-object v7

    .line 3947
    new-instance v2, Landroid/net/wifi/WifiScanner$ScanData;

    const/4 v5, 0x0

    invoke-virtual {p1}, Landroid/net/wifi/WifiScanner$ScanData;->getScannedBands()I

    move-result v6

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct/range {v2 .. v7}, Landroid/net/wifi/WifiScanner$ScanData;-><init>(IIII[Landroid/net/wifi/ScanResult;)V

    return-object v2
.end method

.method public getCachedScanResultsFromAllClientIfaces()Landroid/net/wifi/WifiScanner$ScanData;
    .registers 4

    .line 3955
    new-instance v0, Landroid/net/wifi/WifiScanner$ScanData;

    invoke-direct {v0}, Landroid/net/wifi/WifiScanner$ScanData;-><init>()V

    .line 3956
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiNative;->getClientInterfaceNames()Ljava/util/Set;

    move-result-object v1

    .line 3957
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_28

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 3958
    invoke-virtual {p0, v2}, Lcom/android/server/wifi/WifiNative;->getCachedScanResults(Ljava/lang/String;)Landroid/net/wifi/WifiScanner$ScanData;

    move-result-object v2

    if-nez v2, :cond_20

    goto :goto_d

    .line 3962
    :cond_20
    invoke-virtual {v2}, Landroid/net/wifi/WifiScanner$ScanData;->getResults()[Landroid/net/wifi/ScanResult;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/net/wifi/WifiScanner$ScanData;->addResults([Landroid/net/wifi/ScanResult;)V

    goto :goto_d

    :cond_28
    return-object v0
.end method

.method public getChannelsForBand(I)[I
    .registers 3

    .line 2078
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-nez v0, :cond_e

    const/16 v0, 0x10

    if-ne p1, v0, :cond_e

    const/4 p0, 0x0

    .line 2080
    new-array p0, p0, [I

    return-object p0

    .line 2082
    :cond_e
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/nl80211/Nl80211Native;->getChannelsMhzForBand(I)[I

    move-result-object p0

    return-object p0
.end method

.method public getClientInterfaceNames()Ljava/util/Set;
    .registers 2

    .line 2042
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2043
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mIfaceMgr:Lcom/android/server/wifi/WifiNative$IfaceManager;

    invoke-static {p0}, Lcom/android/server/wifi/WifiNative$IfaceManager;->-$$Nest$mfindAllStaIfaceNames(Lcom/android/server/wifi/WifiNative$IfaceManager;)Ljava/util/Set;

    move-result-object p0

    monitor-exit v0

    return-object p0

    :catchall_b
    move-exception p0

    .line 2044
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw p0
.end method

.method public getConnectionCapabilities(Ljava/lang/String;)Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;
    .registers 2

    .line 4314
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->getConnectionCapabilities(Ljava/lang/String;)Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;

    move-result-object p0

    return-object p0
.end method

.method public getConnectionMloLinksInfo(Ljava/lang/String;)Lcom/android/server/wifi/WifiNative$ConnectionMloLinksInfo;
    .registers 2

    .line 4504
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->getConnectionMloLinksInfo(Ljava/lang/String;)Lcom/android/server/wifi/WifiNative$ConnectionMloLinksInfo;

    move-result-object p0

    return-object p0
.end method

.method public getCurrentNetworkSecurityParams(Ljava/lang/String;)Landroid/net/wifi/SecurityParams;
    .registers 2

    .line 5364
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->getCurrentNetworkSecurityParams(Ljava/lang/String;)Landroid/net/wifi/SecurityParams;

    move-result-object p0

    return-object p0
.end method

.method public getDeviceWiphyCapabilities(Ljava/lang/String;)Landroid/net/wifi/nl80211/DeviceWiphyCapabilities;
    .registers 6
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x0

    .line 5194
    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/WifiNative;->getDeviceWiphyCapabilities(Ljava/lang/String;Z)Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;

    move-result-object p0

    if-nez p0, :cond_9

    const/4 p0, 0x0

    return-object p0

    .line 5202
    :cond_9
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object p1

    const/4 v1, 0x4

    .line 5205
    :try_start_e
    invoke-virtual {p0, v1}, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->isWifiStandardSupported(I)Z

    move-result v2

    .line 5204
    invoke-virtual {p1, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    const/4 v2, 0x5

    .line 5207
    invoke-virtual {p0, v2}, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->isWifiStandardSupported(I)Z

    move-result v3

    .line 5206
    invoke-virtual {p1, v3}, Landroid/os/Parcel;->writeBoolean(Z)V

    const/4 v3, 0x6

    .line 5209
    invoke-virtual {p0, v3}, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->isWifiStandardSupported(I)Z

    move-result v3

    .line 5208
    invoke-virtual {p1, v3}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 5210
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v3

    if-eqz v3, :cond_37

    const/16 v3, 0x8

    .line 5212
    invoke-virtual {p0, v3}, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->isWifiStandardSupported(I)Z

    move-result v3

    .line 5211
    invoke-virtual {p1, v3}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto :goto_37

    :catchall_35
    move-exception p0

    goto :goto_7d

    :cond_37
    :goto_37
    const/4 v3, 0x3

    .line 5216
    invoke-virtual {p0, v3}, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->isChannelWidthSupported(I)Z

    move-result v3

    .line 5215
    invoke-virtual {p1, v3}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 5218
    invoke-virtual {p0, v1}, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->isChannelWidthSupported(I)Z

    move-result v1

    .line 5217
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 5219
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v1

    if-eqz v1, :cond_53

    .line 5221
    invoke-virtual {p0, v2}, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->isChannelWidthSupported(I)Z

    move-result v1

    .line 5220
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 5223
    :cond_53
    invoke-virtual {p0}, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->getMaxNumberTxSpatialStreams()I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 5224
    invoke-virtual {p0}, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->getMaxNumberRxSpatialStreams()I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 5226
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v1

    if-eqz v1, :cond_6e

    .line 5227
    invoke-virtual {p0}, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->getMaxNumberAkms()I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeInt(I)V

    .line 5230
    :cond_6e
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 5232
    sget-object p0, Landroid/net/wifi/nl80211/DeviceWiphyCapabilities;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 5233
    invoke-interface {p0, p1}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/wifi/nl80211/DeviceWiphyCapabilities;
    :try_end_79
    .catchall {:try_start_e .. :try_end_79} :catchall_35

    .line 5235
    invoke-virtual {p1}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :goto_7d
    invoke-virtual {p1}, Landroid/os/Parcel;->recycle()V

    .line 5236
    throw p0
.end method

.method public getDeviceWiphyCapabilities(Ljava/lang/String;Z)Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;
    .registers 7

    .line 5250
    const-string v0, "Failed to get device capabilities, interface not found: "

    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 5251
    :try_start_5
    iget-object v2, p0, Lcom/android/server/wifi/WifiNative;->mIfaceMgr:Lcom/android/server/wifi/WifiNative$IfaceManager;

    invoke-static {v2, p1}, Lcom/android/server/wifi/WifiNative$IfaceManager;->-$$Nest$mgetIface(Lcom/android/server/wifi/WifiNative$IfaceManager;Ljava/lang/String;)Lcom/android/server/wifi/WifiNative$Iface;

    move-result-object v2

    if-nez v2, :cond_23

    .line 5253
    const-string p0, "WifiNative"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    .line 5254
    monitor-exit v1

    return-object p0

    :catchall_21
    move-exception p0

    goto :goto_82

    .line 5256
    :cond_23
    iget-object v0, v2, Lcom/android/server/wifi/WifiNative$Iface;->phyCapabilities:Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;

    if-nez v0, :cond_4d

    if-eqz p2, :cond_45

    .line 5258
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiNative;->getBridgedApInstances(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_4d

    .line 5259
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p2

    if-eqz p2, :cond_4d

    .line 5260
    iget-object p2, p0, Lcom/android/server/wifi/WifiNative;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    const/4 v0, 0x0

    .line 5261
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 5260
    invoke-virtual {p2, p1}, Lcom/android/server/wifi/nl80211/Nl80211Native;->getDeviceWiphyCapabilities(Ljava/lang/String;)Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;

    move-result-object p1

    iput-object p1, v2, Lcom/android/server/wifi/WifiNative$Iface;->phyCapabilities:Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;

    goto :goto_4d

    .line 5264
    :cond_45
    iget-object p2, p0, Lcom/android/server/wifi/WifiNative;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {p2, p1}, Lcom/android/server/wifi/nl80211/Nl80211Native;->getDeviceWiphyCapabilities(Ljava/lang/String;)Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;

    move-result-object p1

    iput-object p1, v2, Lcom/android/server/wifi/WifiNative$Iface;->phyCapabilities:Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;

    .line 5267
    :cond_4d
    :goto_4d
    iget-object p1, v2, Lcom/android/server/wifi/WifiNative$Iface;->phyCapabilities:Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;

    if-eqz p1, :cond_7e

    const/16 p2, 0x8

    .line 5268
    invoke-virtual {p1, p2}, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->isWifiStandardSupported(I)Z

    move-result p1

    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 5269
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getSettingsConfigStore()Lcom/android/server/wifi/WifiSettingsConfigStore;

    move-result-object v0

    sget-object v3, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_WIPHY_11BE_SUPPORTED:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    .line 5270
    invoke-virtual {v0, v3}, Lcom/android/server/wifi/WifiSettingsConfigStore;->get(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eq p1, v0, :cond_7e

    .line 5271
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiInjector;->getSettingsConfigStore()Lcom/android/server/wifi/WifiSettingsConfigStore;

    move-result-object p0

    iget-object p1, v2, Lcom/android/server/wifi/WifiNative$Iface;->phyCapabilities:Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;

    .line 5273
    invoke-virtual {p1, p2}, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->isWifiStandardSupported(I)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    .line 5271
    invoke-virtual {p0, v3, p1}, Lcom/android/server/wifi/WifiSettingsConfigStore;->put(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;Ljava/lang/Object;)V

    .line 5276
    :cond_7e
    iget-object p0, v2, Lcom/android/server/wifi/WifiNative$Iface;->phyCapabilities:Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;

    monitor-exit v1

    return-object p0

    .line 5277
    :goto_82
    monitor-exit v1
    :try_end_83
    .catchall {:try_start_5 .. :try_end_83} :catchall_21

    throw p0
.end method

.method public getDriverStateDump()[B
    .registers 1

    .line 4703
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiVendorHal;->getDriverStateDump()[B

    move-result-object p0

    return-object p0
.end method

.method public getDriverVersion()Ljava/lang/String;
    .registers 1

    .line 4626
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiVendorHal;->getDriverVersion()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getEapAnonymousIdentity(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 3020
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    .line 3021
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->getCurrentNetworkEapAnonymousIdentity(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 3023
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_d

    return-object p0

    :cond_d
    const/16 p1, 0x21

    .line 3027
    invoke-virtual {p0, p1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result p1

    if-ltz p1, :cond_33

    .line 3029
    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_2d

    .line 3031
    const-string p1, "Unexpected anonymous identity: "

    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiNative"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0

    :cond_2d
    add-int/lit8 p1, p1, 0x1

    .line 3036
    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_33
    return-object p0
.end method

.method public getFirmwareVersion()Ljava/lang/String;
    .registers 1

    .line 4635
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiVendorHal;->getFirmwareVersion()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getFwMemoryDump()[B
    .registers 1

    .line 4694
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiVendorHal;->getFwMemoryDump()[B

    move-result-object p0

    return-object p0
.end method

.method public getMacAddress(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 2727
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->getMacAddress(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getMaxMloAssociationLinkCount(Ljava/lang/String;)I
    .registers 2

    .line 5696
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->getMaxMloAssociationLinkCount(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public getMaxMloStrLinkCount(Ljava/lang/String;)I
    .registers 2

    .line 5718
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->getMaxMloStrLinkCount(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public getMaxSsidsPerScan(Ljava/lang/String;)I
    .registers 3

    .line 2233
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 2234
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/nl80211/Nl80211Native;->getMaxSsidsPerScan(Ljava/lang/String;)I

    move-result p0

    return p0

    :cond_d
    const/4 p0, -0x1

    return p0
.end method

.method public getMaxSupportedConcurrentTdlsSessions(Ljava/lang/String;)I
    .registers 2

    .line 5503
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->getMaxSupportedConcurrentTdlsSessions(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public getMloMode()I
    .registers 1

    .line 5676
    iget p0, p0, Lcom/android/server/wifi/WifiNative;->mCachedMloMode:I

    return p0
.end method

.method public getMockWifiServiceName()Ljava/lang/String;
    .registers 3

    .line 5626
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mMockWifiModem:Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;

    if-eqz p0, :cond_9

    invoke-virtual {p0}, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->getServiceName()Ljava/lang/String;

    move-result-object p0

    goto :goto_a

    :cond_9
    const/4 p0, 0x0

    .line 5627
    :goto_a
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "getMockWifiServiceName - service name is "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiNative"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object p0
.end method

.method public getPnoScanResults(Ljava/lang/String;)Ljava/util/ArrayList;
    .registers 6

    .line 2214
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mMockWifiModem:Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;

    const/4 v1, 0x1

    if-eqz v0, :cond_28

    const/4 v2, 0x0

    const-string v3, "getPnoScanResults"

    .line 2215
    invoke-virtual {v0, v2, v3}, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->isMethodConfigured(ILjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_28

    .line 2217
    const-string v0, "WifiNative"

    const-string v2, "getPnoScanResults was called from mock wificond"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2218
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mMockWifiModem:Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;

    .line 2219
    invoke-virtual {v0}, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->getWifiNl80211Manager()Landroid/net/wifi/nl80211/WifiNl80211Manager;

    move-result-object v0

    .line 2220
    invoke-virtual {v0, p1, v1}, Landroid/net/wifi/nl80211/WifiNl80211Manager;->getScanResults(Ljava/lang/String;I)Ljava/util/List;

    move-result-object v0

    .line 2222
    invoke-static {v0}, Lcom/android/server/wifi/nl80211/Nl80211Native;->wificondScansToNl80211NativeScans(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 2221
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/WifiNative;->convertNativeScanResults(Ljava/lang/String;Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object p0

    return-object p0

    .line 2224
    :cond_28
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {v0, p1, v1}, Lcom/android/server/wifi/nl80211/Nl80211Native;->getScanResults(Ljava/lang/String;I)Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/WifiNative;->convertNativeScanResults(Ljava/lang/String;Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object p0

    return-object p0
.end method

.method public getRingBufferData(Ljava/lang/String;)Z
    .registers 2

    .line 4676
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->getRingBufferData(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public getRingBufferStatus()[Lcom/android/server/wifi/WifiNative$RingBufferStatus;
    .registers 1

    .line 4666
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiVendorHal;->getRingBufferStatus()[Lcom/android/server/wifi/WifiNative$RingBufferStatus;

    move-result-object p0

    return-object p0
.end method

.method public getRoamingCapabilities(Ljava/lang/String;)Lcom/android/server/wifi/WifiNative$RoamingCapabilities;
    .registers 2

    .line 5069
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->getRoamingCapabilities(Ljava/lang/String;)Lcom/android/server/wifi/WifiNative$RoamingCapabilities;

    move-result-object p0

    return-object p0
.end method

.method public getRxPktFates(Ljava/lang/String;)Ljava/util/List;
    .registers 2

    .line 4950
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->getRxPktFates(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getScanResults(Ljava/lang/String;)Ljava/util/ArrayList;
    .registers 12

    .line 2140
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiNative;->mUseFakeScanDetails:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_3f

    .line 2141
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mFakeScanDetails:Ljava/util/ArrayList;

    monitor-enter v0

    .line 2142
    :try_start_8
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 2143
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mFakeScanDetails:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v3

    :goto_13
    if-ge v1, v3, :cond_3b

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v1, v1, 0x1

    check-cast v4, Lcom/android/server/wifi/ScanDetail;

    .line 2144
    new-instance v5, Lcom/android/server/wifi/ScanDetail;

    invoke-direct {v5, v4}, Lcom/android/server/wifi/ScanDetail;-><init>(Lcom/android/server/wifi/ScanDetail;)V

    .line 2145
    invoke-virtual {v5}, Lcom/android/server/wifi/ScanDetail;->getScanResult()Landroid/net/wifi/ScanResult;

    move-result-object v4

    iput-object p1, v4, Landroid/net/wifi/ScanResult;->ifaceName:Ljava/lang/String;

    .line 2147
    invoke-virtual {v5}, Lcom/android/server/wifi/ScanDetail;->getScanResult()Landroid/net/wifi/ScanResult;

    move-result-object v4

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    const-wide/16 v8, 0x3e8

    mul-long/2addr v6, v8

    iput-wide v6, v4, Landroid/net/wifi/ScanResult;->timestamp:J

    .line 2148
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_13

    :catchall_39
    move-exception p0

    goto :goto_3d

    .line 2150
    :cond_3b
    monitor-exit v0

    return-object v2

    .line 2151
    :goto_3d
    monitor-exit v0
    :try_end_3e
    .catchall {:try_start_8 .. :try_end_3e} :catchall_39

    throw p0

    .line 2153
    :cond_3f
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mMockWifiModem:Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;

    if-eqz v0, :cond_65

    const-string v2, "getScanResults"

    .line 2154
    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->isMethodConfigured(ILjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_65

    .line 2156
    const-string v0, "WifiNative"

    const-string v2, "getScanResults was called from mock wificond"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2157
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mMockWifiModem:Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;

    .line 2158
    invoke-virtual {v0}, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->getWifiNl80211Manager()Landroid/net/wifi/nl80211/WifiNl80211Manager;

    move-result-object v0

    .line 2159
    invoke-virtual {v0, p1, v1}, Landroid/net/wifi/nl80211/WifiNl80211Manager;->getScanResults(Ljava/lang/String;I)Ljava/util/List;

    move-result-object v0

    .line 2161
    invoke-static {v0}, Lcom/android/server/wifi/nl80211/Nl80211Native;->wificondScansToNl80211NativeScans(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 2160
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/WifiNative;->convertNativeScanResults(Ljava/lang/String;Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object p0

    return-object p0

    .line 2163
    :cond_65
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {v0, p1, v1}, Lcom/android/server/wifi/nl80211/Nl80211Native;->getScanResults(Ljava/lang/String;I)Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/WifiNative;->convertNativeScanResults(Ljava/lang/String;Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object p0

    return-object p0
.end method

.method public getStaFactoryMacAddress(Ljava/lang/String;)Landroid/net/MacAddress;
    .registers 2

    .line 2618
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->getStaFactoryMacAddress(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object p0

    return-object p0
.end method

.method public getStatsTwtSession(ILjava/lang/String;I)Z
    .registers 4

    .line 5913
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/WifiVendorHal;->getStatsTwtSession(ILjava/lang/String;I)Z

    move-result p0

    return p0
.end method

.method public getSupportedBandCombinations(Ljava/lang/String;)Ljava/util/Set;
    .registers 2

    .line 5746
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->getSupportedBandCombinations(Ljava/lang/String;)Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public getSupportedBandsForSta(Ljava/lang/String;)I
    .registers 3

    .line 4203
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mLock:Ljava/lang/Object;

    monitor-enter v0

    if-eqz p1, :cond_13

    .line 4205
    :try_start_5
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mIfaceMgr:Lcom/android/server/wifi/WifiNative$IfaceManager;

    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiNative$IfaceManager;->-$$Nest$mgetIface(Lcom/android/server/wifi/WifiNative$IfaceManager;Ljava/lang/String;)Lcom/android/server/wifi/WifiNative$Iface;

    move-result-object p0

    if-eqz p0, :cond_13

    .line 4207
    iget p0, p0, Lcom/android/server/wifi/WifiNative$Iface;->bandsSupported:I

    monitor-exit v0

    return p0

    :catchall_11
    move-exception p0

    goto :goto_16

    :cond_13
    const/4 p0, 0x0

    .line 4210
    monitor-exit v0

    return p0

    .line 4211
    :goto_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_5 .. :try_end_17} :catchall_11

    throw p0
.end method

.method public getSupportedFeatureSet(Ljava/lang/String;)Ljava/util/BitSet;
    .registers 4

    .line 4181
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 4184
    :try_start_3
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNative;->getCompleteFeatureSetFromConfigStore()Ljava/util/BitSet;

    move-result-object v1

    if-eqz p1, :cond_19

    .line 4189
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mIfaceMgr:Lcom/android/server/wifi/WifiNative$IfaceManager;

    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiNative$IfaceManager;->-$$Nest$mgetIface(Lcom/android/server/wifi/WifiNative$IfaceManager;Ljava/lang/String;)Lcom/android/server/wifi/WifiNative$Iface;

    move-result-object p0

    if-eqz p0, :cond_19

    .line 4191
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative$Iface;->featureSet:Ljava/util/BitSet;

    invoke-virtual {v1, p0}, Ljava/util/BitSet;->or(Ljava/util/BitSet;)V

    goto :goto_19

    :catchall_17
    move-exception p0

    goto :goto_1b

    .line 4194
    :cond_19
    :goto_19
    monitor-exit v0

    return-object v1

    .line 4195
    :goto_1b
    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_3 .. :try_end_1c} :catchall_17

    throw p0
.end method

.method public getSupportedLoggerFeatureSet()I
    .registers 1

    .line 4608
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiVendorHal;->getSupportedLoggerFeatureSet()I

    move-result p0

    return p0
.end method

.method public getTwtCapabilities(Ljava/lang/String;)Landroid/os/Bundle;
    .registers 2

    .line 283
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mCachedTwtCapabilities:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/Bundle;

    return-object p0
.end method

.method public getTxPktFates(Ljava/lang/String;)Ljava/util/List;
    .registers 2

    .line 4940
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->getTxPktFates(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getUsableChannels(III)Ljava/util/List;
    .registers 4

    .line 4016
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/WifiVendorHal;->getUsableChannels(III)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getUsdCapabilities()Lcom/android/server/wifi/SupplicantStaIfaceHal$UsdCapabilitiesInternal;
    .registers 1

    .line 304
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mCachedUsdCapabilities:Lcom/android/server/wifi/SupplicantStaIfaceHal$UsdCapabilitiesInternal;

    return-object p0
.end method

.method public getWifiLinkLayerStats(Ljava/lang/String;)Lcom/android/server/wifi/WifiLinkLayerStats;
    .registers 10

    .line 3973
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/WifiVendorHal;->getWifiLinkLayerStats(Ljava/lang/String;)Lcom/android/server/wifi/WifiLinkLayerStats;

    move-result-object v0

    if-eqz v0, :cond_65

    .line 3975
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiLinkLayerStats;->aggregateLinkLayerStats()V

    .line 3976
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiNative;->getMloMode()I

    move-result v1

    iput v1, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->wifiMloMode:I

    .line 3977
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiNative;->getCachedScanResults(Ljava/lang/String;)Landroid/net/wifi/WifiScanner$ScanData;

    move-result-object p0

    if-eqz p0, :cond_1c

    .line 3978
    invoke-virtual {p0}, Landroid/net/wifi/WifiScanner$ScanData;->getResults()[Landroid/net/wifi/ScanResult;

    move-result-object p0

    goto :goto_1d

    :cond_1c
    const/4 p0, 0x0

    :goto_1d
    if-eqz p0, :cond_65

    .line 3979
    array-length p1, p0

    if-lez p1, :cond_65

    const/4 p1, 0x0

    move v1, p1

    .line 3980
    :goto_24
    iget-object v2, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->links:[Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;

    array-length v2, v2

    if-ge v1, v2, :cond_65

    .line 3981
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    move v3, p1

    .line 3982
    :goto_2f
    array-length v4, p0

    if-ge v3, v4, :cond_5c

    .line 3984
    aget-object v4, p0, v3

    iget v4, v4, Landroid/net/wifi/ScanResult;->frequency:I

    iget-object v5, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->links:[Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;

    aget-object v5, v5, v1

    iget v5, v5, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->frequencyMhz:I

    if-eq v4, v5, :cond_3f

    goto :goto_59

    .line 3988
    :cond_3f
    new-instance v4, Lcom/android/server/wifi/WifiLinkLayerStats$ScanResultWithSameFreq;

    invoke-direct {v4}, Lcom/android/server/wifi/WifiLinkLayerStats$ScanResultWithSameFreq;-><init>()V

    .line 3989
    aget-object v5, p0, v3

    iget-wide v6, v5, Landroid/net/wifi/ScanResult;->timestamp:J

    iput-wide v6, v4, Lcom/android/server/wifi/WifiLinkLayerStats$ScanResultWithSameFreq;->scan_result_timestamp_micros:J

    .line 3991
    iget v6, v5, Landroid/net/wifi/ScanResult;->level:I

    iput v6, v4, Lcom/android/server/wifi/WifiLinkLayerStats$ScanResultWithSameFreq;->rssi:I

    .line 3992
    iget v6, v5, Landroid/net/wifi/ScanResult;->frequency:I

    iput v6, v4, Lcom/android/server/wifi/WifiLinkLayerStats$ScanResultWithSameFreq;->frequencyMhz:I

    .line 3994
    iget-object v5, v5, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    iput-object v5, v4, Lcom/android/server/wifi/WifiLinkLayerStats$ScanResultWithSameFreq;->bssid:Ljava/lang/String;

    .line 3995
    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_59
    add-int/lit8 v3, v3, 0x1

    goto :goto_2f

    .line 3997
    :cond_5c
    iget-object v3, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->links:[Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;

    aget-object v3, v3, v1

    iput-object v2, v3, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->scan_results_same_freq:Ljava/util/List;

    add-int/lit8 v1, v1, 0x1

    goto :goto_24

    :cond_65
    return-object v0
.end method

.method public getWlanWakeReasonCount()Lcom/android/server/wifi/WlanWakeReasonAndCounts;
    .registers 1

    .line 5038
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiVendorHal;->getWlanWakeReasonCount()Lcom/android/server/wifi/WlanWakeReasonAndCounts;

    move-result-object p0

    return-object p0
.end method

.method hasAnyApIface()Z
    .registers 1

    .line 5561
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mIfaceMgr:Lcom/android/server/wifi/WifiNative$IfaceManager;

    invoke-static {p0}, Lcom/android/server/wifi/WifiNative$IfaceManager;->-$$Nest$mhasAnyApIface(Lcom/android/server/wifi/WifiNative$IfaceManager;)Z

    move-result p0

    return p0
.end method

.method hasAnyIface()Z
    .registers 1

    .line 5567
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mIfaceMgr:Lcom/android/server/wifi/WifiNative$IfaceManager;

    invoke-static {p0}, Lcom/android/server/wifi/WifiNative$IfaceManager;->-$$Nest$mhasAnyIface(Lcom/android/server/wifi/WifiNative$IfaceManager;)Z

    move-result p0

    return p0
.end method

.method hasAnyP2pIface()Z
    .registers 1

    .line 5573
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mIfaceMgr:Lcom/android/server/wifi/WifiNative$IfaceManager;

    invoke-static {p0}, Lcom/android/server/wifi/WifiNative$IfaceManager;->-$$Nest$mhasAnyP2pIface(Lcom/android/server/wifi/WifiNative$IfaceManager;)Z

    move-result p0

    return p0
.end method

.method hasAnyStaIfaceForConnectivity()Z
    .registers 1

    .line 5549
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mIfaceMgr:Lcom/android/server/wifi/WifiNative$IfaceManager;

    invoke-static {p0}, Lcom/android/server/wifi/WifiNative$IfaceManager;->-$$Nest$mhasAnyStaIfaceForConnectivity(Lcom/android/server/wifi/WifiNative$IfaceManager;)Z

    move-result p0

    return p0
.end method

.method hasAnyStaIfaceForScan()Z
    .registers 1

    .line 5555
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mIfaceMgr:Lcom/android/server/wifi/WifiNative$IfaceManager;

    invoke-static {p0}, Lcom/android/server/wifi/WifiNative$IfaceManager;->-$$Nest$mhasAnyStaIfaceForScan(Lcom/android/server/wifi/WifiNative$IfaceManager;)Z

    move-result p0

    return p0
.end method

.method public initialize()Z
    .registers 5

    .line 1551
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1552
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    new-instance v2, Lcom/android/server/wifi/WifiNative$VendorHalDeathHandlerInternal;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lcom/android/server/wifi/WifiNative$VendorHalDeathHandlerInternal;-><init>(Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/WifiNative-IA;)V

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiVendorHal;->initialize(Lcom/android/server/wifi/WifiNative$VendorHalDeathEventHandler;)Z

    move-result v1

    if-nez v1, :cond_1d

    .line 1553
    const-string p0, "WifiNative"

    const-string v1, "Failed to initialize vendor HAL"

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    .line 1554
    monitor-exit v0

    return p0

    :catchall_1b
    move-exception p0

    goto :goto_41

    .line 1556
    :cond_1d
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    new-instance v2, Lcom/android/server/wifi/WifiNative$WificondDeathHandlerInternal;

    invoke-direct {v2, p0, v3}, Lcom/android/server/wifi/WifiNative$WificondDeathHandlerInternal;-><init>(Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/WifiNative-IA;)V

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/nl80211/Nl80211Native;->setWificondOnServiceDeadCallback(Ljava/lang/Runnable;)V

    .line 1557
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {v1}, Lcom/android/server/wifi/nl80211/Nl80211Native;->tearDownInterfaces()Z

    .line 1558
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    new-instance v2, Lcom/android/server/wifi/WifiNative$VendorHalRadioModeChangeHandlerInternal;

    invoke-direct {v2, p0, v3}, Lcom/android/server/wifi/WifiNative$VendorHalRadioModeChangeHandlerInternal;-><init>(Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/WifiNative-IA;)V

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiVendorHal;->registerRadioModeChangeHandler(Lcom/android/server/wifi/WifiNative$VendorHalRadioModeChangeEventHandler;)V

    .line 1560
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiInjector;->makeNetdWrapper()Lcom/android/server/wifi/util/NetdWrapper;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/WifiNative;->mNetdWrapper:Lcom/android/server/wifi/util/NetdWrapper;

    const/4 p0, 0x1

    .line 1561
    monitor-exit v0

    return p0

    .line 1562
    :goto_41
    monitor-exit v0
    :try_end_42
    .catchall {:try_start_3 .. :try_end_42} :catchall_1b

    throw p0
.end method

.method public installPacketFilter(Ljava/lang/String;[B)Z
    .registers 3

    .line 4523
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/WifiVendorHal;->installPacketFilter(Ljava/lang/String;[B)Z

    move-result p0

    return p0
.end method

.method public isApSetMacAddressSupported(Ljava/lang/String;)Z
    .registers 2

    .line 2609
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->isApSetMacAddressSupported(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public isBandCombinationSupported(Ljava/lang/String;Ljava/util/List;)Z
    .registers 3

    .line 5733
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/WifiVendorHal;->isBandCombinationSupported(Ljava/lang/String;Ljava/util/List;)Z

    move-result p0

    return p0
.end method

.method public isHalStarted()Z
    .registers 1

    .line 3597
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiVendorHal;->isHalStarted()Z

    move-result p0

    return p0
.end method

.method public isHalSupported()Z
    .registers 1

    .line 3604
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiVendorHal;->isVendorHalSupported()Z

    move-result p0

    return p0
.end method

.method public isInterfaceUp(Ljava/lang/String;)Z
    .registers 6

    .line 1967
    const-string v0, "Trying to get iface state on invalid iface="

    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1968
    :try_start_5
    iget-object v2, p0, Lcom/android/server/wifi/WifiNative;->mIfaceMgr:Lcom/android/server/wifi/WifiNative$IfaceManager;

    invoke-static {v2, p1}, Lcom/android/server/wifi/WifiNative$IfaceManager;->-$$Nest$mgetIface(Lcom/android/server/wifi/WifiNative$IfaceManager;Ljava/lang/String;)Lcom/android/server/wifi/WifiNative$Iface;

    move-result-object v2

    const/4 v3, 0x0

    if-nez v2, :cond_23

    .line 1970
    const-string p0, "WifiNative"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1971
    monitor-exit v1
    :try_end_20
    .catchall {:try_start_5 .. :try_end_20} :catchall_21

    return v3

    :catchall_21
    move-exception p0

    goto :goto_35

    .line 1974
    :cond_23
    :try_start_23
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mNetdWrapper:Lcom/android/server/wifi/util/NetdWrapper;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/util/NetdWrapper;->isInterfaceUp(Ljava/lang/String;)Z

    move-result p0
    :try_end_29
    .catch Ljava/lang/IllegalStateException; {:try_start_23 .. :try_end_29} :catch_2b
    .catchall {:try_start_23 .. :try_end_29} :catchall_21

    :try_start_29
    monitor-exit v1

    return p0

    :catch_2b
    move-exception p0

    .line 1976
    const-string p1, "WifiNative"

    const-string v0, "Unable to get interface config"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1977
    monitor-exit v1

    return v3

    .line 1979
    :goto_35
    monitor-exit v1
    :try_end_36
    .catchall {:try_start_29 .. :try_end_36} :catchall_21

    throw p0
.end method

.method public isItPossibleToCreateApIface(Landroid/os/WorkSource;)Z
    .registers 4

    .line 4083
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 4084
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiNative;->isHalStarted()Z

    move-result v1

    if-nez v1, :cond_16

    .line 4085
    new-instance p1, Lcom/android/server/wifi/WifiNative$7;

    invoke-direct {p1, p0}, Lcom/android/server/wifi/WifiNative$7;-><init>(Lcom/android/server/wifi/WifiNative;)V

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiNative;->canDeviceSupportCreateTypeCombo(Landroid/util/SparseArray;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_14
    move-exception p0

    goto :goto_1e

    .line 4090
    :cond_16
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->isItPossibleToCreateApIface(Landroid/os/WorkSource;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 4091
    :goto_1e
    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_3 .. :try_end_1f} :catchall_14

    throw p0
.end method

.method public isItPossibleToCreateBridgedApIface(Landroid/os/WorkSource;)Z
    .registers 4

    .line 4098
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 4099
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiNative;->isHalStarted()Z

    move-result v1

    if-nez v1, :cond_16

    .line 4100
    new-instance p1, Lcom/android/server/wifi/WifiNative$8;

    invoke-direct {p1, p0}, Lcom/android/server/wifi/WifiNative$8;-><init>(Lcom/android/server/wifi/WifiNative;)V

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiNative;->canDeviceSupportCreateTypeCombo(Landroid/util/SparseArray;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_14
    move-exception p0

    goto :goto_1e

    .line 4105
    :cond_16
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->isItPossibleToCreateBridgedApIface(Landroid/os/WorkSource;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 4106
    :goto_1e
    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_3 .. :try_end_1f} :catchall_14

    throw p0
.end method

.method public isItPossibleToCreateStaIface(Landroid/os/WorkSource;)Z
    .registers 4

    .line 4129
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 4130
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiNative;->isHalStarted()Z

    move-result v1

    if-nez v1, :cond_16

    .line 4131
    new-instance p1, Lcom/android/server/wifi/WifiNative$9;

    invoke-direct {p1, p0}, Lcom/android/server/wifi/WifiNative$9;-><init>(Lcom/android/server/wifi/WifiNative;)V

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiNative;->canDeviceSupportCreateTypeCombo(Landroid/util/SparseArray;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_14
    move-exception p0

    goto :goto_1e

    .line 4136
    :cond_16
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->isItPossibleToCreateStaIface(Landroid/os/WorkSource;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 4137
    :goto_1e
    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_3 .. :try_end_1f} :catchall_14

    throw p0
.end method

.method public isMLDApSupportMLO()Z
    .registers 2

    .line 1695
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNative;->getCompleteFeatureSetFromConfigStore()Ljava/util/BitSet;

    move-result-object v0

    .line 1696
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiInjector;->getWifiGlobals()Lcom/android/server/wifi/WifiGlobals;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiGlobals;->isMLDApSupported()Z

    move-result p0

    if-eqz p0, :cond_1a

    const/16 p0, 0x3f

    .line 1697
    invoke-virtual {v0, p0}, Ljava/util/BitSet;->get(I)Z

    move-result p0

    if-eqz p0, :cond_1a

    const/4 p0, 0x1

    return p0

    :cond_1a
    const/4 p0, 0x0

    return p0
.end method

.method public isMultipleMLDSupportedOnSap()Z
    .registers 2

    .line 1707
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNative;->getCompleteFeatureSetFromConfigStore()Ljava/util/BitSet;

    move-result-object p0

    const/16 v0, 0x40

    .line 1708
    invoke-virtual {p0, v0}, Ljava/util/BitSet;->get(I)Z

    move-result p0

    return p0
.end method

.method public isNanStaConcurrencySupported()Z
    .registers 4

    .line 4070
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 4071
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    new-instance v2, Lcom/android/server/wifi/WifiNative$6;

    invoke-direct {v2, p0}, Lcom/android/server/wifi/WifiNative$6;-><init>(Lcom/android/server/wifi/WifiNative;)V

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiVendorHal;->canDeviceSupportCreateTypeCombo(Landroid/util/SparseArray;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_10
    move-exception p0

    .line 4076
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_10

    throw p0
.end method

.method public isP2pStaConcurrencySupported()Z
    .registers 4

    .line 4057
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 4058
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    new-instance v2, Lcom/android/server/wifi/WifiNative$5;

    invoke-direct {v2, p0}, Lcom/android/server/wifi/WifiNative$5;-><init>(Lcom/android/server/wifi/WifiNative;)V

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiVendorHal;->canDeviceSupportCreateTypeCombo(Landroid/util/SparseArray;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_10
    move-exception p0

    .line 4063
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_10

    throw p0
.end method

.method public isQosPolicyFeatureEnabled()Z
    .registers 1

    .line 5371
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiNative;->mQosPolicyFeatureEnabled:Z

    return p0
.end method

.method public isStaApConcurrencySupported()Z
    .registers 4

    .line 4032
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 4033
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    new-instance v2, Lcom/android/server/wifi/WifiNative$3;

    invoke-direct {v2, p0}, Lcom/android/server/wifi/WifiNative$3;-><init>(Lcom/android/server/wifi/WifiNative;)V

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiVendorHal;->canDeviceSupportCreateTypeCombo(Landroid/util/SparseArray;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_10
    move-exception p0

    .line 4038
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_10

    throw p0
.end method

.method public isStaStaConcurrencySupported()Z
    .registers 4

    .line 4045
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 4046
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    new-instance v2, Lcom/android/server/wifi/WifiNative$4;

    invoke-direct {v2, p0}, Lcom/android/server/wifi/WifiNative$4;-><init>(Lcom/android/server/wifi/WifiNative;)V

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiVendorHal;->canDeviceSupportCreateTypeCombo(Landroid/util/SparseArray;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_10
    move-exception p0

    .line 4050
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_10

    throw p0
.end method

.method public isSupplicantAidlServiceVersionAtLeast(I)Z
    .registers 2

    .line 3538
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->isAidlServiceVersionAtLeast(I)Z

    move-result p0

    return p0
.end method

.method public isSupplicantUsingAidlService()Z
    .registers 1

    .line 3528
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->isAidlService()Z

    move-result p0

    return p0
.end method

.method public isUsdPublisherSupported()Z
    .registers 1

    .line 297
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mCachedUsdCapabilities:Lcom/android/server/wifi/SupplicantStaIfaceHal$UsdCapabilitiesInternal;

    if-eqz p0, :cond_a

    iget-boolean p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal$UsdCapabilitiesInternal;->isUsdPublisherSupported:Z

    if-eqz p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method public isUsdSubscriberSupported()Z
    .registers 1

    .line 290
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mCachedUsdCapabilities:Lcom/android/server/wifi/SupplicantStaIfaceHal$UsdCapabilitiesInternal;

    if-eqz p0, :cond_a

    iget-boolean p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal$UsdCapabilitiesInternal;->isUsdSubscriberSupported:Z

    if-eqz p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method public isWifiStandardSupported(Ljava/lang/String;I)Z
    .registers 4

    .line 5170
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 5171
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mIfaceMgr:Lcom/android/server/wifi/WifiNative$IfaceManager;

    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiNative$IfaceManager;->-$$Nest$mgetIface(Lcom/android/server/wifi/WifiNative$IfaceManager;Ljava/lang/String;)Lcom/android/server/wifi/WifiNative$Iface;

    move-result-object p0

    if-eqz p0, :cond_18

    .line 5172
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative$Iface;->phyCapabilities:Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;

    if-nez p0, :cond_10

    goto :goto_18

    .line 5175
    :cond_10
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->isWifiStandardSupported(I)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_16
    move-exception p0

    goto :goto_1b

    :cond_18
    :goto_18
    const/4 p0, 0x0

    .line 5173
    monitor-exit v0

    return p0

    .line 5176
    :goto_1b
    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_3 .. :try_end_1c} :catchall_16

    throw p0
.end method

.method public probeLink(Ljava/lang/String;Landroid/net/MacAddress;Landroid/net/wifi/nl80211/WifiNl80211Manager$SendMgmtFrameCallback;I)V
    .registers 8

    .line 2418
    const-string v0, "WifiNative"

    if-nez p3, :cond_a

    .line 2419
    const-string p0, "callback cannot be null!"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_a
    const/4 v1, 0x1

    if-nez p2, :cond_16

    .line 2424
    const-string p0, "Receiver MAC address cannot be null!"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2425
    invoke-interface {p3, v1}, Landroid/net/wifi/nl80211/WifiNl80211Manager$SendMgmtFrameCallback;->onFailure(I)V

    return-void

    .line 2429
    :cond_16
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiNative;->getMacAddress(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_25

    .line 2431
    const-string p0, "Failed to get this device\'s MAC Address"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2432
    invoke-interface {p3, v1}, Landroid/net/wifi/nl80211/WifiNl80211Manager$SendMgmtFrameCallback;->onFailure(I)V

    return-void

    .line 2437
    :cond_25
    invoke-virtual {p2}, Landroid/net/MacAddress;->toByteArray()[B

    move-result-object p2

    .line 2438
    invoke-static {v2}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToByteArray(Ljava/lang/String;)[B

    move-result-object v0

    .line 2436
    invoke-direct {p0, p2, v0}, Lcom/android/server/wifi/WifiNative;->buildProbeRequestFrame([B[B)[B

    move-result-object p2

    .line 2439
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/WifiNative;->sendMgmtFrame(Ljava/lang/String;[BLandroid/net/wifi/nl80211/WifiNl80211Manager$SendMgmtFrameCallback;I)V

    return-void
.end method

.method public readPacketFilter(Ljava/lang/String;)[B
    .registers 2

    .line 4533
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->readPacketFilter(Ljava/lang/String;)[B

    move-result-object p0

    return-object p0
.end method

.method public reassociate(Ljava/lang/String;)Z
    .registers 2

    .line 2707
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->reassociate(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public reconnect(Ljava/lang/String;)Z
    .registers 2

    .line 2697
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->reconnect(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public registerCountryCodeEventListener(Lcom/android/server/wifi/WifiCountryCode$ChangeListener;)V
    .registers 2

    .line 5351
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNative;->registerNl80211ListenerIfNecessary()V

    .line 5352
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mCountryCodeChangeListener:Lcom/android/server/wifi/WifiNative$CountryCodeChangeListenerInternal;

    if-eqz p0, :cond_a

    .line 5353
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiNative$CountryCodeChangeListenerInternal;->setChangeListener(Lcom/android/server/wifi/WifiCountryCode$ChangeListener;)V

    :cond_a
    return-void
.end method

.method public registerDppEventCallback(Lcom/android/server/wifi/WifiNative$DppEventCallback;)V
    .registers 2

    .line 3519
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->registerDppCallback(Lcom/android/server/wifi/WifiNative$DppEventCallback;)V

    return-void
.end method

.method public registerQosScsResponseCallback(Lcom/android/server/wifi/SupplicantStaIfaceHal$QosScsResponseCallback;)V
    .registers 2

    .line 5450
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->registerQosScsResponseCallback(Lcom/android/server/wifi/SupplicantStaIfaceHal$QosScsResponseCallback;)V

    return-void
.end method

.method public registerStatusListener(Lcom/android/server/wifi/WifiNative$StatusListener;)V
    .registers 3

    .line 1585
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1586
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mStatusListeners:Ljava/util/HashSet;

    invoke-virtual {p0, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 1587
    monitor-exit v0

    return-void

    :catchall_a
    move-exception p0

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw p0
.end method

.method public registerSubsystemRestartListener(Lcom/android/server/wifi/HalDeviceManager$SubsystemRestartListener;)V
    .registers 2

    if-eqz p1, :cond_7

    .line 1541
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->registerSubsystemRestartListener(Lcom/android/server/wifi/HalDeviceManager$SubsystemRestartListener;)V

    :cond_7
    return-void
.end method

.method public registerTwtCallbacks(Lcom/android/server/wifi/WifiNative$WifiTwtEvents;)V
    .registers 2

    .line 5889
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->registerTwtCallbacks(Lcom/android/server/wifi/WifiNative$WifiTwtEvents;)V

    return-void
.end method

.method public registerUsdEventsCallback(Lcom/android/server/wifi/usd/UsdRequestManager$UsdNativeEventsCallback;)V
    .registers 2

    .line 319
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->registerUsdEventsCallback(Lcom/android/server/wifi/usd/UsdRequestManager$UsdNativeEventsCallback;)V

    return-void
.end method

.method public removeAllNetworks(Ljava/lang/String;)Z
    .registers 2

    .line 3229
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->removeAllNetworks(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public removeAllQosPolicies(Ljava/lang/String;)Z
    .registers 3

    .line 5399
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiNative;->mQosPolicyFeatureEnabled:Z

    if-nez v0, :cond_d

    .line 5400
    const-string p0, "WifiNative"

    const-string p1, "Unable to remove all QoS policies, feature is not enabled"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    .line 5403
    :cond_d
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->removeAllQosPolicies(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public removeDppUri(Ljava/lang/String;I)Z
    .registers 3

    .line 3361
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->removeDppUri(Ljava/lang/String;I)Z

    move-result p0

    return p0
.end method

.method public removeIfaceInstanceFromBridgedApIface(Ljava/lang/String;Ljava/lang/String;Z)Z
    .registers 5

    .line 1519
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mLock:Ljava/lang/Object;

    monitor-enter v0

    if-eqz p3, :cond_f

    .line 1520
    :try_start_5
    iget-object p3, p0, Lcom/android/server/wifi/WifiNative;->mHostapdHal:Lcom/android/server/wifi/HostapdHal;

    if-eqz p3, :cond_f

    .line 1521
    invoke-virtual {p3, p1, p2}, Lcom/android/server/wifi/HostapdHal;->removeLinkFromMultipleLinkBridgedApIface(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_f

    :catchall_d
    move-exception p0

    goto :goto_22

    .line 1524
    :cond_f
    :goto_f
    iget-object p3, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p3}, Lcom/android/server/wifi/WifiVendorHal;->isVendorHalSupported()Z

    move-result p3

    if-eqz p3, :cond_1f

    .line 1525
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/WifiVendorHal;->removeIfaceInstanceFromBridgedApIface(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :cond_1f
    const/4 p0, 0x0

    .line 1528
    monitor-exit v0

    return p0

    .line 1530
    :goto_22
    monitor-exit v0
    :try_end_23
    .catchall {:try_start_5 .. :try_end_23} :catchall_d

    throw p0
.end method

.method public removeNetworkCachedData(I)V
    .registers 2

    .line 3326
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->removeNetworkCachedData(I)V

    return-void
.end method

.method public removeNetworkCachedDataIfNeeded(ILandroid/net/MacAddress;)V
    .registers 3

    .line 3335
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->removeNetworkCachedDataIfNeeded(ILandroid/net/MacAddress;)V

    return-void
.end method

.method removeQosPolicyForScs(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;
    .registers 3

    .line 5439
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->removeQosPolicyForScs(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public replaceStaIfaceRequestorWs(Ljava/lang/String;Landroid/os/WorkSource;)Z
    .registers 8

    .line 1942
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mIfaceMgr:Lcom/android/server/wifi/WifiNative$IfaceManager;

    invoke-static {v0, p1}, Lcom/android/server/wifi/WifiNative$IfaceManager;->-$$Nest$mgetIface(Lcom/android/server/wifi/WifiNative$IfaceManager;Ljava/lang/String;)Lcom/android/server/wifi/WifiNative$Iface;

    move-result-object v0

    const/4 v1, 0x0

    .line 1943
    const-string v2, "WifiNative"

    if-nez v0, :cond_1d

    .line 1944
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Called replaceStaIfaceRequestorWs() on an invalid iface="

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 1947
    :cond_1d
    iget-object p1, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiVendorHal;->isVendorHalSupported()Z

    move-result p1

    const/4 v3, 0x1

    if-nez p1, :cond_27

    return v3

    .line 1951
    :cond_27
    iget-object p1, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    iget-object v4, v0, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    invoke-virtual {p1, v4, p2}, Lcom/android/server/wifi/WifiVendorHal;->replaceStaIfaceRequestorWs(Ljava/lang/String;Landroid/os/WorkSource;)Z

    move-result p1

    if-nez p1, :cond_48

    .line 1952
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Failed to replace requestor ws on "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1953
    iget-object p1, v0, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiNative;->teardownInterface(Ljava/lang/String;)V

    return v1

    :cond_48
    return v3
.end method

.method public requestAnqp(Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;Ljava/util/Set;)Z
    .registers 7

    if-eqz p2, :cond_43

    if-eqz p3, :cond_a

    .line 3263
    invoke-interface {p3}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_13

    :cond_a
    if-eqz p4, :cond_43

    .line 3264
    invoke-interface {p4}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_13

    goto :goto_43

    .line 3268
    :cond_13
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 3269
    invoke-interface {p3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_1c
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_34

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 3270
    invoke-virtual {v1}, Ljava/lang/Integer;->shortValue()S

    move-result v1

    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1c

    .line 3272
    :cond_34
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    .line 3273
    invoke-virtual {p3, p4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 3274
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1, p2, v0, p3}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->initiateAnqpQuery(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;)Z

    move-result p0

    return p0

    .line 3265
    :cond_43
    :goto_43
    const-string p0, "WifiNative"

    const-string p1, "Invalid arguments for ANQP request."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0
.end method

.method public requestIcon(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4

    if-eqz p2, :cond_c

    if-nez p3, :cond_5

    goto :goto_c

    .line 3291
    :cond_5
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->initiateHs20IconQuery(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 3288
    :cond_c
    :goto_c
    const-string p0, "WifiNative"

    const-string p1, "Invalid arguments for Icon request."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0
.end method

.method public requestVenueUrlAnqp(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 3

    if-nez p2, :cond_b

    .line 3304
    const-string p0, "WifiNative"

    const-string p1, "Invalid arguments for Venue URL ANQP request."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    .line 3307
    :cond_b
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->initiateVenueUrlAnqpQuery(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public resendMscs(Ljava/lang/String;)V
    .registers 2

    .line 5777
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->resendMscs(Ljava/lang/String;)V

    return-void
.end method

.method public resetApMacToFactoryMacAddress(Ljava/lang/String;)Z
    .registers 2

    .line 2637
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->resetApMacToFactoryMacAddress(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public resetFakeScanDetails()V
    .registers 2

    .line 2195
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mFakeScanDetails:Ljava/util/ArrayList;

    monitor-enter v0

    .line 2196
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mFakeScanDetails:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->clear()V

    .line 2197
    monitor-exit v0

    return-void

    :catchall_a
    move-exception p0

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw p0
.end method

.method public resetLogHandler()Z
    .registers 1

    .line 4617
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiVendorHal;->resetLogHandler()Z

    move-result p0

    return p0
.end method

.method public roamToNetwork(Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;)Z
    .registers 4

    .line 3218
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/nl80211/Nl80211Native;->abortScan(Ljava/lang/String;)V

    .line 3219
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->roamToNetwork(Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;)Z

    move-result p0

    return p0
.end method

.method public scan(Ljava/lang/String;ILjava/util/Set;Ljava/util/List;Z[B)I
    .registers 12

    move-object v0, p4

    .line 2101
    new-instance p4, Ljava/util/ArrayList;

    invoke-direct {p4}, Ljava/util/ArrayList;-><init>()V

    .line 2102
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_38

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Ljava/lang/String;

    .line 2106
    :try_start_17
    invoke-static {v2}, Lcom/android/server/wifi/util/NativeUtil;->decodeSsid(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    .line 2105
    invoke-static {v0}, Lcom/android/server/wifi/util/NativeUtil;->byteArrayFromArrayList(Ljava/util/ArrayList;)[B

    move-result-object v0

    .line 2104
    invoke-interface {p4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_22
    .catch Ljava/lang/IllegalArgumentException; {:try_start_17 .. :try_end_22} :catch_23

    goto :goto_a

    :catch_23
    move-exception v0

    .line 2108
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Illegal argument "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "WifiNative"

    invoke-static {v3, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_a

    .line 2114
    :cond_38
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 2115
    const-string v1, "android.net.wifi.nl80211.SCANNING_PARAM_ENABLE_6GHZ_RNR"

    invoke-virtual {v0, v1, p5}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2117
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result p5

    if-eqz p5, :cond_55

    .line 2118
    const-string p5, "android.net.wifi.nl80211.extra.SCANNING_PARAM_VENDOR_IES"

    invoke-virtual {v0, p5, p6}, Landroid/os/Bundle;->putByteArray(Ljava/lang/String;[B)V

    .line 2120
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    move-object p5, v0

    invoke-virtual/range {p0 .. p5}, Lcom/android/server/wifi/nl80211/Nl80211Native;->startScan(Ljava/lang/String;ILjava/util/Set;Ljava/util/List;Landroid/os/Bundle;)I

    move-result p0

    goto :goto_61

    :cond_55
    move-object p5, v0

    .line 2123
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual/range {p0 .. p5}, Lcom/android/server/wifi/nl80211/Nl80211Native;->startScanPreU(Ljava/lang/String;ILjava/util/Set;Ljava/util/List;Landroid/os/Bundle;)Z

    move-result p0

    if-eqz p0, :cond_60

    const/4 p0, 0x0

    goto :goto_61

    :cond_60
    const/4 p0, -0x1

    :goto_61
    return p0
.end method

.method public selectTxPowerScenario(Lcom/android/server/wifi/SarInfo;)Z
    .registers 2

    .line 5147
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->selectTxPowerScenario(Lcom/android/server/wifi/SarInfo;)Z

    move-result p0

    return p0
.end method

.method public sendMgmtFrame(Ljava/lang/String;[BLandroid/net/wifi/nl80211/WifiNl80211Manager$SendMgmtFrameCallback;I)V
    .registers 11

    .line 2399
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    new-instance v4, Lcom/android/server/wifi/WifiNative$$ExternalSyntheticLambda0;

    invoke-direct {v4}, Lcom/android/server/wifi/WifiNative$$ExternalSyntheticLambda0;-><init>()V

    move-object v1, p1

    move-object v2, p2

    move-object v5, p3

    move v3, p4

    invoke-virtual/range {v0 .. v5}, Lcom/android/server/wifi/nl80211/Nl80211Native;->sendMgmtFrame(Ljava/lang/String;[BILjava/util/concurrent/Executor;Landroid/net/wifi/nl80211/WifiNl80211Manager$SendMgmtFrameCallback;)V

    return-void
.end method

.method public sendQosPolicyResponse(Ljava/lang/String;IZLjava/util/List;)Z
    .registers 6

    .line 5385
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiNative;->mQosPolicyFeatureEnabled:Z

    if-nez v0, :cond_d

    .line 5386
    const-string p0, "WifiNative"

    const-string p1, "Unable to send QoS policy response, feature is not enabled"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    .line 5389
    :cond_d
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->sendQosPolicyResponse(Ljava/lang/String;IZLjava/util/List;)Z

    move-result p0

    return p0
.end method

.method public sendUsdMessage(Ljava/lang/String;IILandroid/net/MacAddress;[B)Z
    .registers 6

    .line 356
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual/range {p0 .. p5}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->sendUsdMessage(Ljava/lang/String;IILandroid/net/MacAddress;[B)Z

    move-result p0

    return p0
.end method

.method public setAfcChannelAllowance(Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;)Z
    .registers 2

    .line 5757
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->setAfcChannelAllowance(Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;)Z

    move-result p0

    return p0
.end method

.method public setApCountryCode(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4

    .line 4543
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {v0, p1, p2}, Lcom/android/server/wifi/WifiVendorHal;->setApCountryCode(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_11

    .line 4544
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mCountryCodeChangeListener:Lcom/android/server/wifi/WifiNative$CountryCodeChangeListenerInternal;

    if-eqz p0, :cond_f

    .line 4545
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/WifiNative$CountryCodeChangeListenerInternal;->onSetCountryCodeSucceeded(Ljava/lang/String;)V

    :cond_f
    const/4 p0, 0x1

    return p0

    :cond_11
    const/4 p0, 0x0

    return p0
.end method

.method public setApMacAddress(Ljava/lang/String;Landroid/net/MacAddress;)Z
    .registers 3

    .line 2600
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/WifiVendorHal;->setApMacAddress(Ljava/lang/String;Landroid/net/MacAddress;)Z

    move-result p0

    return p0
.end method

.method public setBluetoothCoexistenceMode(Ljava/lang/String;I)Z
    .registers 3

    .line 2813
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->setBtCoexistenceMode(Ljava/lang/String;I)Z

    move-result p0

    return p0
.end method

.method public setBluetoothCoexistenceScanMode(Ljava/lang/String;Z)Z
    .registers 3

    .line 2827
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->setBtCoexistenceScanModeEnabled(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public setChipCountryCode(Ljava/lang/String;)Z
    .registers 3

    .line 4558
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/WifiVendorHal;->setChipCountryCode(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 4559
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mCountryCodeChangeListener:Lcom/android/server/wifi/WifiNative$CountryCodeChangeListenerInternal;

    if-eqz p0, :cond_f

    .line 4560
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiNative$CountryCodeChangeListenerInternal;->onSetCountryCodeSucceeded(Ljava/lang/String;)V

    :cond_f
    const/4 p0, 0x1

    return p0

    :cond_11
    const/4 p0, 0x0

    return p0
.end method

.method public setCoexUnsafeChannels(Ljava/util/List;I)V
    .registers 4

    .line 2647
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mCachedCoexUnsafeChannels:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 2648
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mCachedCoexUnsafeChannels:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 2649
    iput p2, p0, Lcom/android/server/wifi/WifiNative;->mCachedCoexRestrictions:I

    .line 2650
    iget-object p1, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mCachedCoexUnsafeChannels:Ljava/util/List;

    invoke-virtual {p1, p0, p2}, Lcom/android/server/wifi/WifiVendorHal;->setCoexUnsafeChannels(Ljava/util/List;I)Z

    return-void
.end method

.method public setConcurrencyPriority(Z)Z
    .registers 2

    .line 3168
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->setConcurrencyPriority(Z)Z

    move-result p0

    return p0
.end method

.method public setDeviceWiphyCapabilities(Ljava/lang/String;Landroid/net/wifi/nl80211/DeviceWiphyCapabilities;)V
    .registers 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 5293
    new-instance v0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;

    invoke-direct {v0, p2}, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;-><init>(Landroid/net/wifi/nl80211/DeviceWiphyCapabilities;)V

    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/WifiNative;->setDeviceWiphyCapabilities(Ljava/lang/String;Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;)V

    return-void
.end method

.method public setDeviceWiphyCapabilities(Ljava/lang/String;Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;)V
    .registers 5

    .line 5304
    const-string v0, "Failed to set device capabilities, interface not found: "

    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 5305
    :try_start_5
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mIfaceMgr:Lcom/android/server/wifi/WifiNative$IfaceManager;

    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiNative$IfaceManager;->-$$Nest$mgetIface(Lcom/android/server/wifi/WifiNative$IfaceManager;Ljava/lang/String;)Lcom/android/server/wifi/WifiNative$Iface;

    move-result-object p0

    if-nez p0, :cond_22

    .line 5307
    const-string p0, "WifiNative"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 5308
    monitor-exit v1

    return-void

    :catchall_20
    move-exception p0

    goto :goto_26

    .line 5310
    :cond_22
    iput-object p2, p0, Lcom/android/server/wifi/WifiNative$Iface;->phyCapabilities:Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;

    .line 5311
    monitor-exit v1

    return-void

    :goto_26
    monitor-exit v1
    :try_end_27
    .catchall {:try_start_5 .. :try_end_27} :catchall_20

    throw p0
.end method

.method public setDtimMultiplier(Ljava/lang/String;I)Z
    .registers 3

    .line 5654
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/WifiVendorHal;->setDtimMultiplier(Ljava/lang/String;I)Z

    move-result p0

    return p0
.end method

.method public setEapAnonymousIdentity(Ljava/lang/String;Ljava/lang/String;Z)Z
    .registers 4

    if-nez p2, :cond_b

    .line 5477
    const-string p0, "WifiNative"

    const-string p1, "Cannot set null anonymous identity."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    .line 5480
    :cond_b
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->setEapAnonymousIdentity(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public setExternalSim(Ljava/lang/String;Z)Z
    .registers 3

    .line 2939
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->setExternalSim(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public setLocationModeEnabled(Z)V
    .registers 5

    .line 3914
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiNative;->mIsLocationModeEnabled:Z

    if-nez v0, :cond_c

    if-eqz p1, :cond_c

    .line 3915
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/wifi/WifiNative;->mLastLocationModeEnabledTimeMs:J

    .line 3917
    :cond_c
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mIsLocationModeEnabled "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " mLastLocationModeEnabledTimeMs "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/wifi/WifiNative;->mLastLocationModeEnabledTimeMs:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiNative"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3919
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiNative;->mIsLocationModeEnabled:Z

    return-void
.end method

.method public setLoggingEventHandler(Lcom/android/server/wifi/WifiNative$WifiLoggerEventHandler;)Z
    .registers 2

    .line 4582
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->setLoggingEventHandler(Lcom/android/server/wifi/WifiNative$WifiLoggerEventHandler;)Z

    move-result p0

    return p0
.end method

.method public setLowLatencyMode(Z)Z
    .registers 2

    .line 3157
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->setLowLatencyMode(Z)Z

    move-result p0

    return p0
.end method

.method public setMboCellularDataStatus(Ljava/lang/String;Z)V
    .registers 3

    .line 5158
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->setMboCellularDataStatus(Ljava/lang/String;Z)Z

    return-void
.end method

.method public setMloMode(I)I
    .registers 3

    .line 5664
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/WifiVendorHal;->setMloMode(I)I

    move-result v0

    if-nez v0, :cond_a

    .line 5666
    iput p1, p0, Lcom/android/server/wifi/WifiNative;->mCachedMloMode:I

    :cond_a
    return v0
.end method

.method public setMockWifiMethods(Ljava/lang/String;)Z
    .registers 2

    .line 5637
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mMockWifiModem:Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;

    if-eqz p0, :cond_c

    if-nez p1, :cond_7

    goto :goto_c

    .line 5640
    :cond_7
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->setMockedMethods(Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_c
    :goto_c
    const/4 p0, 0x0

    return p0
.end method

.method public setMockWifiService(Ljava/lang/String;)V
    .registers 8

    .line 5583
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "set MockWifiModemService to "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiNative"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5584
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_27

    .line 5585
    iget-object p1, p0, Lcom/android/server/wifi/WifiNative;->mMockWifiModem:Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;

    invoke-virtual {p1}, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->unbindMockModemService()V

    const/4 p1, 0x0

    .line 5586
    iput-object p1, p0, Lcom/android/server/wifi/WifiNative;->mMockWifiModem:Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;

    .line 5587
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiInjector;->setMockWifiServiceUtil(Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;)V

    return-void

    .line 5590
    :cond_27
    new-instance v0, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;

    iget-object v2, p0, Lcom/android/server/wifi/WifiNative;->mContext:Landroid/net/wifi/WifiContext;

    iget-object v3, p0, Lcom/android/server/wifi/WifiNative;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    invoke-direct {v0, v2, p1, v3}, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;-><init>(Landroid/content/Context;Ljava/lang/String;Lcom/android/server/wifi/WifiMonitor;)V

    iput-object v0, p0, Lcom/android/server/wifi/WifiNative;->mMockWifiModem:Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;

    .line 5591
    iget-object p1, p0, Lcom/android/server/wifi/WifiNative;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p1, v0}, Lcom/android/server/wifi/WifiInjector;->setMockWifiServiceUtil(Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;)V

    .line 5592
    iget-object p1, p0, Lcom/android/server/wifi/WifiNative;->mMockWifiModem:Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;

    if-nez p1, :cond_41

    .line 5593
    const-string p0, "MockWifiServiceUtil creation failed."

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 5598
    :cond_41
    invoke-virtual {p1}, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->bindAllMockModemService()V

    const/4 p1, 0x0

    move v0, p1

    :goto_46
    const/4 v2, 0x2

    if-ge v0, v2, :cond_9e

    move v2, p1

    .line 5604
    :cond_4a
    iget-object v3, p0, Lcom/android/server/wifi/WifiNative;->mMockWifiModem:Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;

    invoke-virtual {v3, v0}, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->getServiceBinder(I)Landroid/os/IBinder;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    if-nez v3, :cond_78

    .line 5607
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Retry("

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ") for "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/android/server/wifi/WifiNative;->mMockWifiModem:Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;

    .line 5608
    invoke-virtual {v5, v0}, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->getModuleName(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 5607
    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v4, 0x12c

    .line 5610
    :try_start_75
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_78
    .catch Ljava/lang/InterruptedException; {:try_start_75 .. :try_end_78} :catch_78

    :catch_78
    :cond_78
    if-nez v3, :cond_7d

    const/4 v4, 0x3

    if-lt v2, v4, :cond_4a

    :cond_7d
    if-nez v3, :cond_9b

    .line 5617
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Mock "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/android/server/wifi/WifiNative;->mMockWifiModem:Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;

    invoke-virtual {v3, v0}, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->getModuleName(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " bind fail"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9b
    add-int/lit8 v0, v0, 0x1

    goto :goto_46

    :cond_9e
    return-void
.end method

.method public setMultiStaPrimaryConnection(Ljava/lang/String;)Z
    .registers 3

    .line 4147
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 4148
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->setMultiStaPrimaryConnection(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_b
    move-exception p0

    .line 4149
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw p0
.end method

.method public setMultiStaUseCase(I)Z
    .registers 3

    .line 4169
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 4170
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->setMultiStaUseCase(I)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_b
    move-exception p0

    .line 4171
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw p0
.end method

.method public setNetworkBSSID(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 3

    .line 3248
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->setCurrentNetworkBssid(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public setPowerSave(Ljava/lang/String;Z)V
    .registers 3

    .line 3147
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->setPowerSave(Ljava/lang/String;Z)Z

    return-void
.end method

.method public setRoamingMode(Ljava/lang/String;I)I
    .registers 3

    .line 5823
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/WifiVendorHal;->setRoamingMode(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public setScanMode(Ljava/lang/String;Z)Z
    .registers 3

    .line 5322
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/WifiVendorHal;->setScanMode(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public setStaCountryCode(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4

    .line 2850
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {v0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->setCountryCode(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_11

    .line 2851
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mCountryCodeChangeListener:Lcom/android/server/wifi/WifiNative$CountryCodeChangeListenerInternal;

    if-eqz p0, :cond_f

    .line 2852
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/WifiNative$CountryCodeChangeListenerInternal;->onSetCountryCodeSucceeded(Ljava/lang/String;)V

    :cond_f
    const/4 p0, 0x1

    return p0

    :cond_11
    const/4 p0, 0x0

    return p0
.end method

.method public setStaMacAddress(Ljava/lang/String;Landroid/net/MacAddress;)Z
    .registers 3

    .line 2589
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiNative;->disconnect(Ljava/lang/String;)Z

    .line 2590
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/WifiVendorHal;->setStaMacAddress(Ljava/lang/String;Landroid/net/MacAddress;)Z

    move-result p0

    return p0
.end method

.method public setSupplicantLogLevel(Z)V
    .registers 2

    .line 2687
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->setLogLevel(Z)Z

    return-void
.end method

.method public setSuspendOptimizations(Ljava/lang/String;Z)Z
    .registers 3

    .line 2839
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->setSuspendModeEnabled(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public setVoipMode(I)Z
    .registers 2

    .line 5923
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->setVoipMode(I)Z

    move-result p0

    return p0
.end method

.method public setWifiNativeInterfaceEventCallback(Lcom/android/server/wifi/WifiNative$InterfaceEventCallback;)V
    .registers 2

    .line 1149
    iput-object p1, p0, Lcom/android/server/wifi/WifiNative;->mInterfaceListener:Lcom/android/server/wifi/WifiNative$InterfaceEventCallback;

    .line 1150
    const-string p0, "WifiNative"

    const-string p1, "setWifiNativeInterfaceEventCallback"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public setupInterfaceForClientInScanMode(Lcom/android/server/wifi/WifiNative$InterfaceCallback;Landroid/os/WorkSource;Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;
    .registers 13

    .line 1636
    const-string v0, "Successfully setup "

    const-string v1, "Failed to register network observer for iface="

    const-string v2, "Failed to setup iface in nl80211="

    iget-object v3, p0, Lcom/android/server/wifi/WifiNative;->mLock:Ljava/lang/Object;

    monitor-enter v3

    .line 1637
    :try_start_9
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNative;->startHal()Z

    move-result v4

    const/4 v5, 0x0

    if-nez v4, :cond_21

    .line 1638
    const-string p1, "WifiNative"

    const-string p2, "Failed to start Hal"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1639
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiMetrics;->incrementNumSetupClientInterfaceFailureDueToHal()V

    .line 1640
    monitor-exit v3

    return-object v5

    :catchall_1e
    move-exception p0

    goto/16 :goto_114

    .line 1642
    :cond_21
    iget-object v4, p0, Lcom/android/server/wifi/WifiNative;->mIfaceMgr:Lcom/android/server/wifi/WifiNative$IfaceManager;

    const/4 v6, 0x2

    invoke-static {v4, v6}, Lcom/android/server/wifi/WifiNative$IfaceManager;->-$$Nest$mallocateIface(Lcom/android/server/wifi/WifiNative$IfaceManager;I)Lcom/android/server/wifi/WifiNative$Iface;

    move-result-object v4

    if-nez v4, :cond_33

    .line 1644
    const-string p0, "WifiNative"

    const-string p1, "Failed to allocate new STA iface"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1645
    monitor-exit v3

    return-object v5

    .line 1647
    :cond_33
    iput-object p1, v4, Lcom/android/server/wifi/WifiNative$Iface;->externalListener:Lcom/android/server/wifi/WifiNative$InterfaceCallback;

    .line 1648
    invoke-direct {p0, v4, p2, p3}, Lcom/android/server/wifi/WifiNative;->createStaIface(Lcom/android/server/wifi/WifiNative$Iface;Landroid/os/WorkSource;Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v4, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    .line 1649
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_56

    .line 1650
    const-string p1, "WifiNative"

    const-string p2, "Failed to create iface in vendor HAL"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1651
    iget-object p1, p0, Lcom/android/server/wifi/WifiNative;->mIfaceMgr:Lcom/android/server/wifi/WifiNative$IfaceManager;

    iget p2, v4, Lcom/android/server/wifi/WifiNative$Iface;->id:I

    invoke-static {p1, p2}, Lcom/android/server/wifi/WifiNative$IfaceManager;->-$$Nest$mremoveIface(Lcom/android/server/wifi/WifiNative$IfaceManager;I)Lcom/android/server/wifi/WifiNative$Iface;

    .line 1652
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiMetrics;->incrementNumSetupClientInterfaceFailureDueToHal()V

    .line 1653
    monitor-exit v3

    return-object v5

    .line 1655
    :cond_56
    iget-object p1, p0, Lcom/android/server/wifi/WifiNative;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    iget-object p2, v4, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    new-instance p3, Lcom/android/server/wifi/WifiNative$$ExternalSyntheticLambda0;

    invoke-direct {p3}, Lcom/android/server/wifi/WifiNative$$ExternalSyntheticLambda0;-><init>()V

    new-instance v6, Lcom/android/server/wifi/WifiNative$NormalScanEventCallback;

    iget-object v7, v4, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    invoke-direct {v6, p0, v7}, Lcom/android/server/wifi/WifiNative$NormalScanEventCallback;-><init>(Lcom/android/server/wifi/WifiNative;Ljava/lang/String;)V

    new-instance v7, Lcom/android/server/wifi/WifiNative$PnoScanEventCallback;

    iget-object v8, v4, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    invoke-direct {v7, p0, v8}, Lcom/android/server/wifi/WifiNative$PnoScanEventCallback;-><init>(Lcom/android/server/wifi/WifiNative;Ljava/lang/String;)V

    invoke-virtual {p1, p2, p3, v6, v7}, Lcom/android/server/wifi/nl80211/Nl80211Native;->setupInterfaceForClientMode(Ljava/lang/String;Ljava/util/concurrent/Executor;Lcom/android/server/wifi/nl80211/Nl80211Native$ScanEventCallback;Lcom/android/server/wifi/nl80211/Nl80211Native$ScanEventCallback;)Z

    move-result p1

    if-nez p1, :cond_92

    .line 1658
    const-string p1, "WifiNative"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, v4, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1659
    iget-object p1, v4, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiNative;->teardownInterface(Ljava/lang/String;)V

    .line 1660
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiMetrics;->incrementNumSetupClientInterfaceFailureDueToWificond()V

    .line 1661
    monitor-exit v3

    return-object v5

    .line 1663
    :cond_92
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNative;->registerInterfaceObserver()V

    .line 1664
    new-instance p1, Lcom/android/server/wifi/WifiNative$NetworkObserverInternal;

    iget p2, v4, Lcom/android/server/wifi/WifiNative$Iface;->id:I

    invoke-direct {p1, p0, p2}, Lcom/android/server/wifi/WifiNative$NetworkObserverInternal;-><init>(Lcom/android/server/wifi/WifiNative;I)V

    iput-object p1, v4, Lcom/android/server/wifi/WifiNative$Iface;->networkObserver:Lcom/android/server/wifi/WifiNative$NetworkObserverInternal;

    .line 1665
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNative;->registerNetworkObserver(Lcom/android/server/wifi/WifiNative$NetworkObserverInternal;)Z

    move-result p1

    if-nez p1, :cond_be

    .line 1666
    const-string p1, "WifiNative"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, v4, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1667
    iget-object p1, v4, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiNative;->teardownInterface(Ljava/lang/String;)V

    .line 1668
    monitor-exit v3

    return-object v5

    .line 1670
    :cond_be
    iget-object p1, p0, Lcom/android/server/wifi/WifiNative;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object p2, v4, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    invoke-virtual {p1, p2}, Lcom/android/server/wifi/WifiMonitor;->startMonitoring(Ljava/lang/String;)V

    .line 1673
    iget-object p1, v4, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiNative;->isInterfaceUp(Ljava/lang/String;)Z

    move-result p1

    invoke-direct {p0, v4, p1}, Lcom/android/server/wifi/WifiNative;->onInterfaceStateChanged(Lcom/android/server/wifi/WifiNative$Iface;Z)V

    .line 1674
    iget-object p1, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    iget-object p2, v4, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    invoke-virtual {p1, p2}, Lcom/android/server/wifi/WifiVendorHal;->enableLinkLayerStats(Ljava/lang/String;)V

    .line 1675
    const-string p1, "WifiNative"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1677
    iget-object p1, v4, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNative;->getSupportedFeatureSetInternal(Ljava/lang/String;)Ljava/util/BitSet;

    move-result-object p1

    iput-object p1, v4, Lcom/android/server/wifi/WifiNative$Iface;->featureSet:Ljava/util/BitSet;

    .line 1678
    invoke-direct {p0, v4}, Lcom/android/server/wifi/WifiNative;->updateSupportedBandForStaInternal(Lcom/android/server/wifi/WifiNative$Iface;)V

    .line 1680
    iget-object p1, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    iget-object p2, p0, Lcom/android/server/wifi/WifiNative;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {p2}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const p3, 0x7f02002c

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p2

    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mContext:Landroid/net/wifi/WifiContext;

    .line 1682
    invoke-virtual {p0}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const p3, 0x7f02002b

    invoke-virtual {p0, p3}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p0

    .line 1680
    invoke-virtual {p1, p2, p0}, Lcom/android/server/wifi/WifiVendorHal;->enableStaChannelForPeerNetwork(ZZ)Z

    .line 1684
    iget-object p0, v4, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    monitor-exit v3

    return-object p0

    .line 1685
    :goto_114
    monitor-exit v3
    :try_end_115
    .catchall {:try_start_9 .. :try_end_115} :catchall_1e

    throw p0
.end method

.method public setupInterfaceForSoftApMode(Lcom/android/server/wifi/WifiNative$InterfaceCallback;Landroid/os/WorkSource;IZLcom/android/server/wifi/SoftApManager;Ljava/util/List;Z)Ljava/lang/String;
    .registers 23

    move-object/from16 v5, p5

    .line 1730
    const-string v7, "Successfully setup "

    const-string v8, "Failed to register network observer on "

    const-string v9, "Failed to setup softAp iface in Nl80211Native on "

    const-string v10, "Failed to get bridged AP instances"

    iget-object v11, p0, Lcom/android/server/wifi/WifiNative;->mLock:Ljava/lang/Object;

    monitor-enter v11

    .line 1731
    :try_start_d
    const-string v12, "Wi-Fi BugReport (softAp interface failure)"

    .line 1733
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNative;->startHal()Z

    move-result v0

    const/4 v13, 0x0

    if-nez v0, :cond_2f

    .line 1734
    const-string v0, "Failed to start softAp Hal"

    .line 1735
    const-string v1, "WifiNative"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1736
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiMetrics;->incrementNumSetupSoftApInterfaceFailureDueToHal()V

    .line 1737
    invoke-direct {p0, v12, v0}, Lcom/android/server/wifi/WifiNative;->takeBugReportInterfaceFailureIfNeeded(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x5

    .line 1738
    invoke-virtual {v5, p0}, Lcom/android/server/wifi/SoftApManager;->writeSoftApStartedEvent(I)V

    .line 1739
    monitor-exit v11

    return-object v13

    :catchall_2b
    move-exception v0

    move-object p0, v0

    goto/16 :goto_148

    .line 1741
    :cond_2f
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNative;->startHostapd()Z

    move-result v0

    if-nez v0, :cond_4a

    .line 1742
    const-string v0, "Failed to start softAp hostapd"

    .line 1743
    const-string v1, "WifiNative"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1744
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiMetrics;->incrementNumSetupSoftApInterfaceFailureDueToHostapd()V

    .line 1745
    invoke-direct {p0, v12, v0}, Lcom/android/server/wifi/WifiNative;->takeBugReportInterfaceFailureIfNeeded(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x6

    .line 1746
    invoke-virtual {v5, p0}, Lcom/android/server/wifi/SoftApManager;->writeSoftApStartedEvent(I)V

    .line 1748
    monitor-exit v11

    return-object v13

    .line 1750
    :cond_4a
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mIfaceMgr:Lcom/android/server/wifi/WifiNative$IfaceManager;

    const/4 v14, 0x0

    invoke-static {v0, v14}, Lcom/android/server/wifi/WifiNative$IfaceManager;->-$$Nest$mallocateIface(Lcom/android/server/wifi/WifiNative$IfaceManager;I)Lcom/android/server/wifi/WifiNative$Iface;

    move-result-object v1

    if-nez v1, :cond_5c

    .line 1752
    const-string p0, "WifiNative"

    const-string v0, "Failed to allocate new AP iface"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1753
    monitor-exit v11

    return-object v13

    :cond_5c
    move-object/from16 v0, p1

    .line 1755
    iput-object v0, v1, Lcom/android/server/wifi/WifiNative$Iface;->externalListener:Lcom/android/server/wifi/WifiNative$InterfaceCallback;

    move-object v0, p0

    move-object/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move-object/from16 v6, p6

    .line 1756
    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/WifiNative;->createApIface(Lcom/android/server/wifi/WifiNative$Iface;Landroid/os/WorkSource;IZLcom/android/server/wifi/SoftApManager;Ljava/util/List;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    .line 1758
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_8d

    .line 1759
    const-string v2, "Failed to create softAp iface in vendor HAL"

    .line 1760
    const-string v3, "WifiNative"

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1761
    iget-object v3, p0, Lcom/android/server/wifi/WifiNative;->mIfaceMgr:Lcom/android/server/wifi/WifiNative$IfaceManager;

    iget v1, v1, Lcom/android/server/wifi/WifiNative$Iface;->id:I

    invoke-static {v3, v1}, Lcom/android/server/wifi/WifiNative$IfaceManager;->-$$Nest$mremoveIface(Lcom/android/server/wifi/WifiNative$IfaceManager;I)Lcom/android/server/wifi/WifiNative$Iface;

    .line 1762
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiMetrics;->incrementNumSetupSoftApInterfaceFailureDueToHal()V

    .line 1763
    invoke-direct {p0, v12, v2}, Lcom/android/server/wifi/WifiNative;->takeBugReportInterfaceFailureIfNeeded(Ljava/lang/String;Ljava/lang/String;)V

    .line 1764
    monitor-exit v11

    return-object v13

    .line 1766
    :cond_8d
    iget-object v2, v1, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    if-eqz p4, :cond_d0

    if-nez p7, :cond_d0

    .line 1768
    invoke-virtual {p0, v2}, Lcom/android/server/wifi/WifiNative;->getBridgedApInstances(Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_ae

    .line 1769
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-nez v3, :cond_a0

    goto :goto_ae

    .line 1778
    :cond_a0
    invoke-interface {v2, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 1779
    iget-object v3, p0, Lcom/android/server/wifi/WifiNative;->mNl80211IfacesForBridgedAp:Ljava/util/Map;

    iget-object v4, v1, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    invoke-interface {v3, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_d0

    .line 1770
    :cond_ae
    :goto_ae
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v1, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1771
    const-string v3, "WifiNative"

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1772
    iget-object v1, v1, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/android/server/wifi/WifiNative;->teardownInterface(Ljava/lang/String;)V

    .line 1773
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiMetrics;->incrementNumSetupSoftApInterfaceFailureDueToHal()V

    .line 1774
    invoke-direct {p0, v12, v2}, Lcom/android/server/wifi/WifiNative;->takeBugReportInterfaceFailureIfNeeded(Ljava/lang/String;Ljava/lang/String;)V

    .line 1775
    monitor-exit v11

    return-object v13

    .line 1781
    :cond_d0
    :goto_d0
    iget-object v3, p0, Lcom/android/server/wifi/WifiNative;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {v3, v2}, Lcom/android/server/wifi/nl80211/Nl80211Native;->setupInterfaceForSoftApMode(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_f8

    .line 1782
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1783
    const-string v3, "WifiNative"

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1784
    iget-object v1, v1, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/android/server/wifi/WifiNative;->teardownInterface(Ljava/lang/String;)V

    .line 1785
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiMetrics;->incrementNumSetupSoftApInterfaceFailureDueToWificond()V

    .line 1786
    invoke-direct {p0, v12, v2}, Lcom/android/server/wifi/WifiNative;->takeBugReportInterfaceFailureIfNeeded(Ljava/lang/String;Ljava/lang/String;)V

    .line 1787
    monitor-exit v11

    return-object v13

    .line 1789
    :cond_f8
    new-instance v2, Lcom/android/server/wifi/WifiNative$NetworkObserverInternal;

    iget v3, v1, Lcom/android/server/wifi/WifiNative$Iface;->id:I

    invoke-direct {v2, p0, v3}, Lcom/android/server/wifi/WifiNative$NetworkObserverInternal;-><init>(Lcom/android/server/wifi/WifiNative;I)V

    iput-object v2, v1, Lcom/android/server/wifi/WifiNative$Iface;->networkObserver:Lcom/android/server/wifi/WifiNative$NetworkObserverInternal;

    .line 1790
    invoke-direct {p0, v2}, Lcom/android/server/wifi/WifiNative;->registerNetworkObserver(Lcom/android/server/wifi/WifiNative$NetworkObserverInternal;)Z

    move-result v2

    if-nez v2, :cond_11f

    .line 1791
    const-string v2, "WifiNative"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1792
    iget-object v1, v1, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/android/server/wifi/WifiNative;->teardownInterface(Ljava/lang/String;)V

    .line 1793
    monitor-exit v11

    return-object v13

    .line 1797
    :cond_11f
    iget-object v2, v1, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    invoke-virtual {p0, v2}, Lcom/android/server/wifi/WifiNative;->isInterfaceUp(Ljava/lang/String;)Z

    move-result v2

    invoke-direct {p0, v1, v2}, Lcom/android/server/wifi/WifiNative;->onInterfaceStateChanged(Lcom/android/server/wifi/WifiNative$Iface;Z)V

    .line 1798
    const-string v2, "WifiNative"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1800
    iget-object v2, v1, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    invoke-direct {p0, v2}, Lcom/android/server/wifi/WifiNative;->getSupportedFeatureSetInternal(Ljava/lang/String;)Ljava/util/BitSet;

    move-result-object v2

    iput-object v2, v1, Lcom/android/server/wifi/WifiNative$Iface;->featureSet:Ljava/util/BitSet;

    .line 1801
    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiNative;->updateSupportedBandForStaInternal(Lcom/android/server/wifi/WifiNative$Iface;)V

    .line 1802
    iget-object p0, v1, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    monitor-exit v11

    return-object p0

    .line 1803
    :goto_148
    monitor-exit v11
    :try_end_149
    .catchall {:try_start_d .. :try_end_149} :catchall_2b

    throw p0
.end method

.method public setupTwtSession(ILjava/lang/String;Landroid/net/wifi/twt/TwtRequest;)Z
    .registers 4

    .line 5880
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/WifiVendorHal;->setupTwtSession(ILjava/lang/String;Landroid/net/wifi/twt/TwtRequest;)Z

    move-result p0

    return p0
.end method

.method public shouldDowngradeToSingleApForConcurrency(Landroid/os/WorkSource;)Z
    .registers 6

    .line 4114
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 4115
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiVendorHal;->isHalStarted()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 4116
    monitor-exit v0

    return v2

    :catchall_e
    move-exception p0

    goto :goto_25

    .line 4118
    :cond_10
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    const/4 v3, 0x2

    invoke-virtual {v1, v3, p1}, Lcom/android/server/wifi/WifiVendorHal;->canDeviceSupportAdditionalIface(ILandroid/os/WorkSource;)Z

    move-result v1

    if-nez v1, :cond_23

    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    const/4 v1, 0x1

    .line 4120
    invoke-virtual {p0, v1, p1}, Lcom/android/server/wifi/WifiVendorHal;->canDeviceSupportAdditionalIface(ILandroid/os/WorkSource;)Z

    move-result p0

    if-eqz p0, :cond_23

    move v2, v1

    :cond_23
    monitor-exit v0

    return v2

    .line 4122
    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_3 .. :try_end_26} :catchall_e

    throw p0
.end method

.method public signalPoll(Ljava/lang/String;)Lcom/android/server/wifi/WifiSignalPollResults;
    .registers 9

    .line 4327
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mMockWifiModem:Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;

    if-eqz v0, :cond_32

    const/4 v1, 0x0

    const-string v2, "signalPoll"

    .line 4328
    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->isMethodConfigured(ILjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_32

    .line 4330
    const-string v0, "WifiNative"

    const-string v1, "signalPoll was called from mock wificond"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 4333
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mMockWifiModem:Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;

    .line 4334
    invoke-virtual {v0}, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->getWifiNl80211Manager()Landroid/net/wifi/nl80211/WifiNl80211Manager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/net/wifi/nl80211/WifiNl80211Manager;->signalPoll(Ljava/lang/String;)Landroid/net/wifi/nl80211/WifiNl80211Manager$SignalPollResult;

    move-result-object v0

    if-eqz v0, :cond_32

    .line 4338
    new-instance v1, Lcom/android/server/wifi/WifiSignalPollResults;

    invoke-direct {v1}, Lcom/android/server/wifi/WifiSignalPollResults;-><init>()V

    .line 4339
    iget v3, v0, Landroid/net/wifi/nl80211/WifiNl80211Manager$SignalPollResult;->currentRssiDbm:I

    iget v4, v0, Landroid/net/wifi/nl80211/WifiNl80211Manager$SignalPollResult;->txBitrateMbps:I

    iget v5, v0, Landroid/net/wifi/nl80211/WifiNl80211Manager$SignalPollResult;->rxBitrateMbps:I

    iget v6, v0, Landroid/net/wifi/nl80211/WifiNl80211Manager$SignalPollResult;->associationFrequencyMHz:I

    const/4 v2, 0x0

    invoke-virtual/range {v1 .. v6}, Lcom/android/server/wifi/WifiSignalPollResults;->addEntry(IIIII)V

    return-object v1

    .line 4345
    :cond_32
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->getSignalPollResults(Ljava/lang/String;)Lcom/android/server/wifi/WifiSignalPollResults;

    move-result-object v0

    if-nez v0, :cond_54

    .line 4349
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/nl80211/Nl80211Native;->signalPoll(Ljava/lang/String;)Lcom/android/server/wifi/nl80211/Nl80211Native$SignalPollResult;

    move-result-object p0

    if-eqz p0, :cond_54

    .line 4353
    new-instance v1, Lcom/android/server/wifi/WifiSignalPollResults;

    invoke-direct {v1}, Lcom/android/server/wifi/WifiSignalPollResults;-><init>()V

    .line 4354
    iget v3, p0, Lcom/android/server/wifi/nl80211/Nl80211Native$SignalPollResult;->currentRssiDbm:I

    iget v4, p0, Lcom/android/server/wifi/nl80211/Nl80211Native$SignalPollResult;->txBitrateMbps:I

    iget v5, p0, Lcom/android/server/wifi/nl80211/Nl80211Native$SignalPollResult;->rxBitrateMbps:I

    iget v6, p0, Lcom/android/server/wifi/nl80211/Nl80211Native$SignalPollResult;->associationFrequencyMHz:I

    const/4 v2, 0x0

    invoke-virtual/range {v1 .. v6}, Lcom/android/server/wifi/WifiSignalPollResults;->addEntry(IIIII)V

    return-object v1

    :cond_54
    return-object v0
.end method

.method public simAuthFailedResponse(Ljava/lang/String;)Z
    .registers 2

    .line 2986
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->sendCurrentNetworkEapSimGsmAuthFailure(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public simAuthResponse(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    .line 2965
    const-string v0, "GSM-AUTH"

    invoke-virtual {v0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 2966
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1, p3}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->sendCurrentNetworkEapSimGsmAuthResponse(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 2968
    :cond_f
    const-string v0, "UMTS-AUTH"

    invoke-virtual {v0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 2969
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1, p3}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->sendCurrentNetworkEapSimUmtsAuthResponse(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 2971
    :cond_1e
    const-string v0, "UMTS-AUTS"

    invoke-virtual {v0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2d

    .line 2972
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1, p3}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->sendCurrentNetworkEapSimUmtsAutsResponse(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_2d
    const/4 p0, 0x0

    return p0
.end method

.method public simIdentityResponse(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4

    .line 3009
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->sendCurrentNetworkEapIdentityResponse(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public startBgScan(Ljava/lang/String;Lcom/android/server/wifi/WifiNative$ScanSettings;Lcom/android/server/wifi/WifiNative$ScanEventHandler;)Z
    .registers 4

    .line 3875
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/WifiVendorHal;->startBgScan(Ljava/lang/String;Lcom/android/server/wifi/WifiNative$ScanSettings;Lcom/android/server/wifi/WifiNative$ScanEventHandler;)Z

    move-result p0

    return p0
.end method

.method public startDppConfiguratorInitiator(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;II[B)Z
    .registers 10

    .line 3390
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual/range {p0 .. p9}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->startDppConfiguratorInitiator(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;II[B)Z

    move-result p0

    return p0
.end method

.method public startDppEnrolleeInitiator(Ljava/lang/String;II)Z
    .registers 4

    .line 3404
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->startDppEnrolleeInitiator(Ljava/lang/String;II)Z

    move-result p0

    return p0
.end method

.method public startDppEnrolleeResponder(Ljava/lang/String;I)Z
    .registers 3

    .line 3498
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->startDppEnrolleeResponder(Ljava/lang/String;I)Z

    move-result p0

    return p0
.end method

.method public startFakingScanDetails()V
    .registers 4

    .line 2172
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mBuildProperties:Lcom/android/server/wifi/BuildProperties;

    invoke-interface {v0}, Lcom/android/server/wifi/BuildProperties;->isUserBuild()Z

    move-result v0

    const-string v1, "WifiNative"

    if-eqz v0, :cond_10

    .line 2173
    const-string p0, "Can\'t fake scan results in a user build!"

    invoke-static {v1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 2176
    :cond_10
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Starting faking scan results - "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/wifi/WifiNative;->mFakeScanDetails:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    .line 2177
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiNative;->mUseFakeScanDetails:Z

    return-void
.end method

.method public startFilteringMulticastV4Packets(Ljava/lang/String;)Z
    .registers 4

    .line 2758
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->stopRxFilter(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    .line 2759
    invoke-virtual {v0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->removeRxFilter(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_1b

    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    .line 2761
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->startRxFilter(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1b

    const/4 p0, 0x1

    return p0

    :cond_1b
    return v1
.end method

.method public startLoggingRingBuffer(IIIILjava/lang/String;)Z
    .registers 6

    .line 4597
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual/range {p0 .. p5}, Lcom/android/server/wifi/WifiVendorHal;->startLoggingRingBuffer(IIIILjava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public startPktFateMonitoring(Ljava/lang/String;)Z
    .registers 2

    .line 4929
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->startPktFateMonitoring(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public startPnoScan(Ljava/lang/String;Lcom/android/server/wifi/WifiNative$PnoSettings;)Z
    .registers 6

    .line 2338
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mMockWifiModem:Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;

    if-eqz v0, :cond_2d

    const/4 v1, 0x0

    const-string v2, "startPnoScan"

    .line 2339
    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->isMethodConfigured(ILjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2d

    .line 2341
    const-string v0, "WifiNative"

    const-string v1, "startPnoScan was called from mock wificond"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2342
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mMockWifiModem:Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;

    invoke-virtual {v0}, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->getWifiNl80211Manager()Landroid/net/wifi/nl80211/WifiNl80211Manager;

    move-result-object v0

    .line 2343
    invoke-virtual {p2}, Lcom/android/server/wifi/WifiNative$PnoSettings;->toWificondPnoSettings()Landroid/net/wifi/nl80211/PnoSettings;

    move-result-object p2

    new-instance v1, Lcom/android/server/wifi/WifiNative$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/android/server/wifi/WifiNative$$ExternalSyntheticLambda0;-><init>()V

    new-instance v2, Lcom/android/server/wifi/WifiNative$1;

    invoke-direct {v2, p0}, Lcom/android/server/wifi/WifiNative$1;-><init>(Lcom/android/server/wifi/WifiNative;)V

    invoke-virtual {v0, p1, p2, v1, v2}, Landroid/net/wifi/nl80211/WifiNl80211Manager;->startPnoScan(Ljava/lang/String;Landroid/net/wifi/nl80211/PnoSettings;Ljava/util/concurrent/Executor;Landroid/net/wifi/nl80211/WifiNl80211Manager$PnoScanRequestCallback;)Z

    move-result p0

    return p0

    .line 2355
    :cond_2d
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {p2}, Lcom/android/server/wifi/WifiNative$PnoSettings;->toNl80211NativePnoSettings()Lcom/android/server/wifi/nl80211/PnoSettings;

    move-result-object p2

    new-instance v1, Lcom/android/server/wifi/WifiNative$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/android/server/wifi/WifiNative$$ExternalSyntheticLambda0;-><init>()V

    new-instance v2, Lcom/android/server/wifi/WifiNative$2;

    invoke-direct {v2, p0}, Lcom/android/server/wifi/WifiNative$2;-><init>(Lcom/android/server/wifi/WifiNative;)V

    invoke-virtual {v0, p1, p2, v1, v2}, Lcom/android/server/wifi/nl80211/Nl80211Native;->startPnoScan(Ljava/lang/String;Lcom/android/server/wifi/nl80211/PnoSettings;Ljava/util/concurrent/Executor;Lcom/android/server/wifi/nl80211/Nl80211Native$PnoScanRequestCallback;)Z

    move-result p0

    return p0
.end method

.method public startRssiMonitoring(Ljava/lang/String;BBLcom/android/server/wifi/WifiNative$WifiRssiEventHandler;)I
    .registers 5

    .line 5018
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/WifiVendorHal;->startRssiMonitoring(Ljava/lang/String;BBLcom/android/server/wifi/WifiNative$WifiRssiEventHandler;)I

    move-result p0

    return p0
.end method

.method public startSendingOffloadedPacket(Ljava/lang/String;I[B[BII)I
    .registers 16

    .line 4986
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiNative;->getMacAddress(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToByteArray(Ljava/lang/String;)[B

    move-result-object v4

    .line 4987
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    move-object v2, p1

    move v3, p2

    move-object v5, p3

    move-object v6, p4

    move v7, p5

    move v8, p6

    invoke-virtual/range {v1 .. v8}, Lcom/android/server/wifi/WifiVendorHal;->startSendingOffloadedPacket(Ljava/lang/String;I[B[B[BII)I

    move-result p0

    return p0
.end method

.method public startSoftAp(Ljava/lang/String;Landroid/net/wifi/SoftApConfiguration;ZLcom/android/server/wifi/WifiNative$SoftApHalCallback;Z)I
    .registers 15

    .line 2536
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mHostapdHal:Lcom/android/server/wifi/HostapdHal;

    invoke-virtual {v0}, Lcom/android/server/wifi/HostapdHal;->isApInfoCallbackSupported()Z

    move-result v0

    const-string v1, "WifiNative"

    if-eqz v0, :cond_1a

    .line 2537
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mHostapdHal:Lcom/android/server/wifi/HostapdHal;

    invoke-virtual {v0, p1, p4}, Lcom/android/server/wifi/HostapdHal;->registerApCallback(Ljava/lang/String;Lcom/android/server/wifi/WifiNative$SoftApHalCallback;)Z

    move-result v0

    if-nez v0, :cond_34

    .line 2538
    const-string p0, "Failed to register ap hal event callback"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/16 p0, 0xc

    return p0

    .line 2542
    :cond_1a
    new-instance v0, Lcom/android/server/wifi/WifiNative$SoftApHalCallbackFromWificond;

    invoke-direct {v0, p0, p1, p4}, Lcom/android/server/wifi/WifiNative$SoftApHalCallbackFromWificond;-><init>(Lcom/android/server/wifi/WifiNative;Ljava/lang/String;Lcom/android/server/wifi/WifiNative$SoftApHalCallback;)V

    .line 2544
    iget-object v2, p0, Lcom/android/server/wifi/WifiNative;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    new-instance v3, Lcom/android/server/wifi/WifiNative$$ExternalSyntheticLambda0;

    invoke-direct {v3}, Lcom/android/server/wifi/WifiNative$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {v2, p1, v3, v0}, Lcom/android/server/wifi/nl80211/Nl80211Native;->registerApCallback(Ljava/lang/String;Ljava/util/concurrent/Executor;Landroid/net/wifi/nl80211/WifiNl80211Manager$SoftApCallback;)Z

    move-result v0

    if-nez v0, :cond_34

    .line 2546
    const-string p0, "Failed to register ap hal event callback from wificond"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/16 p0, 0xd

    return p0

    .line 2550
    :cond_34
    iget-object v2, p0, Lcom/android/server/wifi/WifiNative;->mHostapdHal:Lcom/android/server/wifi/HostapdHal;

    .line 2552
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiNative;->getBridgedApInstances(Ljava/lang/String;)Ljava/util/List;

    move-result-object v7

    .line 2553
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v8, Lcom/android/server/wifi/WifiNative$$ExternalSyntheticLambda1;

    invoke-direct {v8, p4}, Lcom/android/server/wifi/WifiNative$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/WifiNative$SoftApHalCallback;)V

    move-object v3, p1

    move-object v4, p2

    move v5, p3

    move v6, p5

    .line 2550
    invoke-virtual/range {v2 .. v8}, Lcom/android/server/wifi/HostapdHal;->addAccessPoint(Ljava/lang/String;Landroid/net/wifi/SoftApConfiguration;ZZLjava/util/List;Ljava/lang/Runnable;)Z

    move-result p1

    if-nez p1, :cond_5e

    .line 2555
    const-string p1, "Failed to add softAp"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2556
    iget-object p2, p0, Lcom/android/server/wifi/WifiNative;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {p2}, Lcom/android/server/wifi/WifiMetrics;->incrementNumSetupSoftApInterfaceFailureDueToHostapd()V

    .line 2557
    const-string p2, "Wi-Fi BugReport (softap interface failure)"

    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/WifiNative;->takeBugReportInterfaceFailureIfNeeded(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p0, 0xe

    return p0

    :cond_5e
    const/4 p0, 0x1

    return p0
.end method

.method public startSubsystemRestart()Z
    .registers 1

    .line 5342
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiVendorHal;->startSubsystemRestart()Z

    move-result p0

    return p0
.end method

.method public startTdls(Ljava/lang/String;Ljava/lang/String;Z)Z
    .registers 5

    .line 2893
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    if-eqz p3, :cond_e

    .line 2890
    invoke-virtual {v0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->initiateTdlsDiscover(Ljava/lang/String;Ljava/lang/String;)Z

    .line 2891
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->initiateTdlsSetup(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 2893
    :cond_e
    invoke-virtual {v0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->initiateTdlsTeardown(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public startUsdPublish(Ljava/lang/String;ILandroid/net/wifi/usd/PublishConfig;)Z
    .registers 4

    .line 311
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->startUsdPublish(Ljava/lang/String;ILandroid/net/wifi/usd/PublishConfig;)Z

    move-result p0

    return p0
.end method

.method public startUsdSubscribe(Ljava/lang/String;ILandroid/net/wifi/usd/SubscribeConfig;)Z
    .registers 4

    .line 327
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->startUsdSubscribe(Ljava/lang/String;ILandroid/net/wifi/usd/SubscribeConfig;)Z

    move-result p0

    return p0
.end method

.method public stopBgScan(Ljava/lang/String;)V
    .registers 2

    .line 3883
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->stopBgScan(Ljava/lang/String;)V

    return-void
.end method

.method public stopDppInitiator(Ljava/lang/String;)Z
    .registers 2

    .line 3371
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->stopDppInitiator(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public stopDppResponder(Ljava/lang/String;I)Z
    .registers 3

    .line 3509
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->stopDppResponder(Ljava/lang/String;I)Z

    move-result p0

    return p0
.end method

.method public stopFakingScanDetails()V
    .registers 2

    const/4 v0, 0x0

    .line 2204
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiNative;->mUseFakeScanDetails:Z

    return-void
.end method

.method public stopFilteringMulticastV4Packets(Ljava/lang/String;)Z
    .registers 4

    .line 2770
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->stopRxFilter(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    .line 2771
    invoke-virtual {v0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->addRxFilter(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_1b

    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    .line 2773
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->startRxFilter(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1b

    const/4 p0, 0x1

    return p0

    :cond_1b
    return v1
.end method

.method public stopFilteringMulticastV6Packets(Ljava/lang/String;)Z
    .registers 4

    .line 2794
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->stopRxFilter(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1a

    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    const/4 v1, 0x1

    .line 2795
    invoke-virtual {v0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->addRxFilter(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_1a

    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    .line 2797
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->startRxFilter(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1a

    return v1

    :cond_1a
    const/4 p0, 0x0

    return p0
.end method

.method public stopPnoScan(Ljava/lang/String;)Z
    .registers 2

    .line 2380
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mNl80211Native:Lcom/android/server/wifi/nl80211/Nl80211Native;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/nl80211/Nl80211Native;->stopPnoScan(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public stopRssiMonitoring(Ljava/lang/String;)I
    .registers 2

    .line 5029
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->stopRssiMonitoring(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public stopSendingOffloadedPacket(Ljava/lang/String;I)I
    .registers 3

    .line 4999
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/WifiVendorHal;->stopSendingOffloadedPacket(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public switchClientInterfaceToConnectivityMode(Ljava/lang/String;Landroid/os/WorkSource;)Z
    .registers 9

    .line 1872
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1874
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mIfaceMgr:Lcom/android/server/wifi/WifiNative$IfaceManager;

    invoke-static {v1}, Lcom/android/server/wifi/WifiNative$IfaceManager;->-$$Nest$mgetIfaceIdIter(Lcom/android/server/wifi/WifiNative$IfaceManager;)Ljava/util/Iterator;

    move-result-object v1

    .line 1875
    :cond_9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_4b

    .line 1876
    iget-object v2, p0, Lcom/android/server/wifi/WifiNative;->mIfaceMgr:Lcom/android/server/wifi/WifiNative$IfaceManager;

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-static {v2, v4}, Lcom/android/server/wifi/WifiNative$IfaceManager;->-$$Nest$mgetIface(Lcom/android/server/wifi/WifiNative$IfaceManager;I)Lcom/android/server/wifi/WifiNative$Iface;

    move-result-object v2

    .line 1877
    iget-object v4, v2, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    invoke-virtual {v4, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_9

    .line 1878
    iget v4, v2, Lcom/android/server/wifi/WifiNative$Iface;->type:I

    const/4 v5, 0x2

    if-ne v4, v5, :cond_2e

    goto :goto_4c

    :cond_2e
    if-ne v4, v3, :cond_9

    .line 1882
    const-string p0, "WifiNative"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Already in connectivity mode on iface="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1883
    monitor-exit v0

    return v3

    :catchall_48
    move-exception p0

    goto/16 :goto_165

    :cond_4b
    const/4 v2, 0x0

    :goto_4c
    const/4 v1, 0x0

    if-nez v2, :cond_67

    .line 1889
    const-string p0, "WifiNative"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Trying to switch to connectivity mode on an invalid iface="

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1891
    monitor-exit v0

    return v1

    .line 1894
    :cond_67
    iget-object p1, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiVendorHal;->isVendorHalSupported()Z

    move-result p1

    if-eqz p1, :cond_96

    iget-object p1, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    iget-object v4, v2, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    .line 1895
    invoke-virtual {p1, v4, p2}, Lcom/android/server/wifi/WifiVendorHal;->replaceStaIfaceRequestorWs(Ljava/lang/String;Landroid/os/WorkSource;)Z

    move-result p1

    if-nez p1, :cond_96

    .line 1896
    const-string p1, "WifiNative"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Failed to replace requestor ws on "

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1897
    iget-object p1, v2, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiNative;->teardownInterface(Ljava/lang/String;)V

    .line 1898
    monitor-exit v0

    return v1

    .line 1900
    :cond_96
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNative;->startSupplicant()Z

    move-result p1

    if-nez p1, :cond_af

    .line 1901
    const-string p1, "WifiNative"

    const-string p2, "Failed to start supplicant"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1902
    iget-object p1, v2, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiNative;->teardownInterface(Ljava/lang/String;)V

    .line 1903
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiMetrics;->incrementNumSetupClientInterfaceFailureDueToSupplicant()V

    .line 1904
    monitor-exit v0

    return v1

    .line 1906
    :cond_af
    iget-object p1, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    iget-object p2, v2, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    invoke-virtual {p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->setupIface(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_db

    .line 1907
    const-string p1, "WifiNative"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Failed to setup iface in supplicant on "

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1908
    iget-object p1, v2, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiNative;->teardownInterface(Ljava/lang/String;)V

    .line 1909
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiMetrics;->incrementNumSetupClientInterfaceFailureDueToSupplicant()V

    .line 1910
    monitor-exit v0

    return v1

    .line 1912
    :cond_db
    iget-object p1, p0, Lcom/android/server/wifi/WifiNative;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {p1}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f02003e

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p1

    if-eqz p1, :cond_114

    .line 1914
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiNative;->isSupplicantUsingAidlService()Z

    move-result p1

    if-eqz p1, :cond_114

    .line 1915
    iget-object p1, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    iget-object p2, v2, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    .line 1916
    invoke-virtual {p1, p2, v3}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->setNetworkCentricQosPolicyFeatureEnabled(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/server/wifi/WifiNative;->mQosPolicyFeatureEnabled:Z

    if-nez p1, :cond_114

    .line 1918
    const-string p1, "WifiNative"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Failed to enable QoS policy feature for iface "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v2, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1921
    :cond_114
    iput v3, v2, Lcom/android/server/wifi/WifiNative$Iface;->type:I

    .line 1922
    iget-object p1, v2, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNative;->getSupportedFeatureSetInternal(Ljava/lang/String;)Ljava/util/BitSet;

    move-result-object p1

    iput-object p1, v2, Lcom/android/server/wifi/WifiNative$Iface;->featureSet:Ljava/util/BitSet;

    .line 1923
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNative;->saveCompleteFeatureSetInConfigStoreIfNecessary(Ljava/util/BitSet;)V

    .line 1924
    invoke-direct {p0, v2}, Lcom/android/server/wifi/WifiNative;->updateSupportedBandForStaInternal(Lcom/android/server/wifi/WifiNative$Iface;)V

    .line 1925
    iget-object p1, v2, Lcom/android/server/wifi/WifiNative$Iface;->featureSet:Ljava/util/BitSet;

    const/16 p2, 0x1d

    invoke-virtual {p1, p2}, Ljava/util/BitSet;->get(I)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/server/wifi/WifiNative;->mIsEnhancedOpenSupported:Z

    const/4 p1, 0x4

    .line 1927
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiNative;->isSupplicantAidlServiceVersionAtLeast(I)Z

    move-result p1

    if-eqz p1, :cond_13e

    .line 1928
    iget-object p1, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    iget-object p2, v2, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    invoke-virtual {p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->isRsnOverridingSupported(Ljava/lang/String;)Z

    move-result p1

    goto :goto_14b

    .line 1929
    :cond_13e
    iget-object p1, p0, Lcom/android/server/wifi/WifiNative;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {p1}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f020049

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p1

    :goto_14b
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiNative;->mIsRsnOverridingSupported:Z

    .line 1932
    const-string p0, "WifiNative"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Successfully switched to connectivity mode on iface="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1933
    monitor-exit v0

    return v3

    .line 1934
    :goto_165
    monitor-exit v0
    :try_end_166
    .catchall {:try_start_3 .. :try_end_166} :catchall_48

    throw p0
.end method

.method public switchClientInterfaceToScanMode(Ljava/lang/String;Landroid/os/WorkSource;)Z
    .registers 10

    .line 1818
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1820
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mIfaceMgr:Lcom/android/server/wifi/WifiNative$IfaceManager;

    invoke-static {v1}, Lcom/android/server/wifi/WifiNative$IfaceManager;->-$$Nest$mgetIfaceIdIter(Lcom/android/server/wifi/WifiNative$IfaceManager;)Ljava/util/Iterator;

    move-result-object v1

    .line 1821
    :cond_9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v2, :cond_4c

    .line 1822
    iget-object v2, p0, Lcom/android/server/wifi/WifiNative;->mIfaceMgr:Lcom/android/server/wifi/WifiNative$IfaceManager;

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-static {v2, v6}, Lcom/android/server/wifi/WifiNative$IfaceManager;->-$$Nest$mgetIface(Lcom/android/server/wifi/WifiNative$IfaceManager;I)Lcom/android/server/wifi/WifiNative$Iface;

    move-result-object v2

    .line 1823
    iget-object v6, v2, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    invoke-virtual {v6, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_9

    .line 1824
    iget v6, v2, Lcom/android/server/wifi/WifiNative$Iface;->type:I

    if-ne v6, v5, :cond_2f

    goto :goto_4d

    :cond_2f
    if-ne v6, v3, :cond_9

    .line 1828
    const-string p0, "WifiNative"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Already in scan mode on iface="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1829
    monitor-exit v0

    return v5

    :catchall_49
    move-exception p0

    goto/16 :goto_e8

    :cond_4c
    move-object v2, v4

    :goto_4d
    const/4 v1, 0x0

    if-nez v2, :cond_68

    .line 1835
    const-string p0, "WifiNative"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Trying to switch to scan mode on an invalid iface="

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1836
    monitor-exit v0

    return v1

    .line 1839
    :cond_68
    iget-object p1, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiVendorHal;->isVendorHalSupported()Z

    move-result p1

    if-eqz p1, :cond_97

    iget-object p1, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    iget-object v6, v2, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    .line 1840
    invoke-virtual {p1, v6, p2}, Lcom/android/server/wifi/WifiVendorHal;->replaceStaIfaceRequestorWs(Ljava/lang/String;Landroid/os/WorkSource;)Z

    move-result p1

    if-nez p1, :cond_97

    .line 1841
    const-string p1, "WifiNative"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Failed to replace requestor ws on "

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1842
    iget-object p1, v2, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiNative;->teardownInterface(Ljava/lang/String;)V

    .line 1843
    monitor-exit v0

    return v1

    .line 1845
    :cond_97
    iget-object p1, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    iget-object p2, v2, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    invoke-virtual {p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->teardownIface(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_be

    .line 1846
    const-string p1, "WifiNative"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Failed to teardown iface in supplicant on "

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1847
    iget-object p1, v2, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiNative;->teardownInterface(Ljava/lang/String;)V

    .line 1848
    monitor-exit v0

    return v1

    .line 1850
    :cond_be
    iput v3, v2, Lcom/android/server/wifi/WifiNative$Iface;->type:I

    .line 1851
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNative;->stopSupplicantIfNecessary()V

    .line 1852
    iget-object p1, v2, Lcom/android/server/wifi/WifiNative$Iface;->name:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNative;->getSupportedFeatureSetInternal(Ljava/lang/String;)Ljava/util/BitSet;

    move-result-object p1

    iput-object p1, v2, Lcom/android/server/wifi/WifiNative$Iface;->featureSet:Ljava/util/BitSet;

    .line 1853
    invoke-direct {p0, v2}, Lcom/android/server/wifi/WifiNative;->updateSupportedBandForStaInternal(Lcom/android/server/wifi/WifiNative$Iface;)V

    .line 1854
    iput-object v4, v2, Lcom/android/server/wifi/WifiNative$Iface;->phyCapabilities:Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;

    .line 1855
    const-string p0, "WifiNative"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Successfully switched to scan mode on iface="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1856
    monitor-exit v0

    return v5

    .line 1857
    :goto_e8
    monitor-exit v0
    :try_end_e9
    .catchall {:try_start_3 .. :try_end_e9} :catchall_49

    throw p0
.end method

.method public tearDownTwtSession(ILjava/lang/String;I)Z
    .registers 4

    .line 5901
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mWifiVendorHal:Lcom/android/server/wifi/WifiVendorHal;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/WifiVendorHal;->tearDownTwtSession(ILjava/lang/String;I)Z

    move-result p0

    return p0
.end method

.method public teardownInterface(Ljava/lang/String;)V
    .registers 9

    .line 1992
    const-string v0, "Successfully initiated teardown for iface="

    const-string v1, "Failed to remove iface in vendor HAL="

    const-string v2, "Failed to remove iface in vendor HAL="

    const-string v3, "Trying to teardown an invalid iface="

    iget-object v4, p0, Lcom/android/server/wifi/WifiNative;->mLock:Ljava/lang/Object;

    monitor-enter v4

    .line 1993
    :try_start_b
    iget-object v5, p0, Lcom/android/server/wifi/WifiNative;->mIfaceMgr:Lcom/android/server/wifi/WifiNative$IfaceManager;

    invoke-static {v5, p1}, Lcom/android/server/wifi/WifiNative$IfaceManager;->-$$Nest$mgetIface(Lcom/android/server/wifi/WifiNative$IfaceManager;Ljava/lang/String;)Lcom/android/server/wifi/WifiNative$Iface;

    move-result-object v5

    if-nez v5, :cond_28

    .line 1995
    const-string p0, "WifiNative"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1996
    monitor-exit v4

    return-void

    :catchall_26
    move-exception p0

    goto :goto_78

    .line 2000
    :cond_28
    iget v3, v5, Lcom/android/server/wifi/WifiNative$Iface;->type:I

    const/4 v6, 0x1

    if-eq v3, v6, :cond_4c

    const/4 v6, 0x2

    if-ne v3, v6, :cond_31

    goto :goto_4c

    :cond_31
    if-nez v3, :cond_65

    .line 2007
    invoke-direct {p0, v5}, Lcom/android/server/wifi/WifiNative;->removeApIface(Lcom/android/server/wifi/WifiNative$Iface;)Z

    move-result p0

    if-nez p0, :cond_65

    .line 2008
    const-string p0, "WifiNative"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2009
    monitor-exit v4

    return-void

    .line 2002
    :cond_4c
    :goto_4c
    invoke-direct {p0, v5}, Lcom/android/server/wifi/WifiNative;->removeStaIface(Lcom/android/server/wifi/WifiNative$Iface;)Z

    move-result p0

    if-nez p0, :cond_65

    .line 2003
    const-string p0, "WifiNative"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2004
    monitor-exit v4

    return-void

    .line 2012
    :cond_65
    const-string p0, "WifiNative"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2013
    monitor-exit v4

    return-void

    :goto_78
    monitor-exit v4
    :try_end_79
    .catchall {:try_start_b .. :try_end_79} :catchall_26

    throw p0
.end method

.method public teardownNanIface(I)V
    .registers 4

    .line 1443
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1444
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mIfaceMgr:Lcom/android/server/wifi/WifiNative$IfaceManager;

    invoke-static {v1, p1}, Lcom/android/server/wifi/WifiNative$IfaceManager;->-$$Nest$mremoveIface(Lcom/android/server/wifi/WifiNative$IfaceManager;I)Lcom/android/server/wifi/WifiNative$Iface;

    .line 1445
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNative;->stopHalAndNl80211NativeIfNecessary()V

    .line 1446
    monitor-exit v0

    return-void

    :catchall_d
    move-exception p0

    monitor-exit v0
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_d

    throw p0
.end method

.method public teardownP2pIface(I)V
    .registers 4

    .line 1398
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1399
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative;->mIfaceMgr:Lcom/android/server/wifi/WifiNative$IfaceManager;

    invoke-static {v1, p1}, Lcom/android/server/wifi/WifiNative$IfaceManager;->-$$Nest$mremoveIface(Lcom/android/server/wifi/WifiNative$IfaceManager;I)Lcom/android/server/wifi/WifiNative$Iface;

    .line 1400
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNative;->stopHalAndNl80211NativeIfNecessary()V

    .line 1401
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNative;->stopSupplicantIfNecessary()V

    .line 1402
    monitor-exit v0

    return-void

    :catchall_10
    move-exception p0

    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_10

    throw p0
.end method

.method public umtsAuthFailedResponse(Ljava/lang/String;)Z
    .registers 2

    .line 2996
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->sendCurrentNetworkEapSimUmtsAuthFailure(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public updateLinkedNetworks(Ljava/lang/String;ILjava/util/Map;)Z
    .registers 4

    .line 5334
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->updateLinkedNetworks(Ljava/lang/String;ILjava/util/Map;)Z

    move-result p0

    return p0
.end method

.method public updateUsdPublish(Ljava/lang/String;I[B)V
    .registers 4

    .line 334
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative;->mSupplicantStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHal;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->updateUsdPublish(Ljava/lang/String;I[B)V

    return-void
.end method
