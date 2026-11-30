.class public Lcom/android/server/wifi/WifiCountryCode;
.super Ljava/lang/Object;
.source "WifiCountryCode.java"


# static fields
.field private static final FORMATTER:Ljava/text/SimpleDateFormat;


# instance fields
.field private final mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

.field private mAllCmmReadyTimestamp:Ljava/lang/String;

.field private final mAmmToReadyForChangeMap:Ljava/util/Map;

.field private final mClock:Lcom/android/server/wifi/Clock;

.field private final mContext:Landroid/net/wifi/WifiContext;

.field private mDisconnectWifiToForceUpdateCount:I

.field private mDriverCountryCode:Ljava/lang/String;

.field private mDriverCountryCodeUpdatedTimestamp:J

.field private mFrameworkCountryCode:Ljava/lang/String;

.field private mFrameworkCountryCodeUpdatedTimestamp:J

.field private mIsCountryCodePendingToUpdateToCmm:Z

.field private mLastReceivedActiveDriverCountryCode:Ljava/lang/String;

.field private mListeners:Ljava/util/List;

.field private mOverrideCountryCode:Ljava/lang/String;

.field private final mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

.field private final mSettingsConfigStore:Lcom/android/server/wifi/WifiSettingsConfigStore;

.field private mTelephonyCountryCode:Ljava/lang/String;

.field private mTelephonyCountryTimestamp:Ljava/lang/String;

.field private final mTelephonyManager:Landroid/telephony/TelephonyManager;

.field private mVerboseLoggingEnabled:Z

.field private final mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

.field private final mWifiNative:Lcom/android/server/wifi/WifiNative;

.field private final mWifiP2pMetrics:Lcom/android/server/wifi/p2p/WifiP2pMetrics;

.field private final mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

.field private final mWorldModeCountryCode:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$fgetmAmmToReadyForChangeMap(Lcom/android/server/wifi/WifiCountryCode;)Ljava/util/Map;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiCountryCode;->mAmmToReadyForChangeMap:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLastReceivedActiveDriverCountryCode(Lcom/android/server/wifi/WifiCountryCode;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiCountryCode;->mLastReceivedActiveDriverCountryCode:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiNative(Lcom/android/server/wifi/WifiCountryCode;)Lcom/android/server/wifi/WifiNative;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiCountryCode;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmLastReceivedActiveDriverCountryCode(Lcom/android/server/wifi/WifiCountryCode;Ljava/lang/String;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/WifiCountryCode;->mLastReceivedActiveDriverCountryCode:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$mevaluateAllCmmStateAndApplyIfAllReady(Lcom/android/server/wifi/WifiCountryCode;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiCountryCode;->evaluateAllCmmStateAndApplyIfAllReady()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleCountryCodeChanged(Lcom/android/server/wifi/WifiCountryCode;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiCountryCode;->handleCountryCodeChanged(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$misDriverSupportedRegChangedEvent(Lcom/android/server/wifi/WifiCountryCode;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiCountryCode;->isDriverSupportedRegChangedEvent()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mresetFrameworkCountryCode(Lcom/android/server/wifi/WifiCountryCode;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiCountryCode;->resetFrameworkCountryCode()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 98
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "MM-dd HH:mm:ss.SSS"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/android/server/wifi/WifiCountryCode;->FORMATTER:Ljava/text/SimpleDateFormat;

    return-void
.end method

.method public constructor <init>(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/p2p/WifiP2pMetrics;Lcom/android/server/wifi/ClientModeImplMonitor;Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/WifiSettingsConfigStore;Lcom/android/server/wifi/Clock;Lcom/android/server/wifi/util/WifiPermissionsUtil;Lcom/android/server/wifi/WifiCarrierInfoManager;)V
    .registers 14

    .line 216
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 82
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiCountryCode;->mListeners:Ljava/util/List;

    const/4 v0, 0x0

    .line 83
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiCountryCode;->mVerboseLoggingEnabled:Z

    const/4 v1, 0x1

    .line 84
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiCountryCode;->mIsCountryCodePendingToUpdateToCmm:Z

    .line 96
    new-instance v1, Landroid/util/ArrayMap;

    invoke-direct {v1}, Landroid/util/ArrayMap;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/WifiCountryCode;->mAmmToReadyForChangeMap:Ljava/util/Map;

    const/4 v1, 0x0

    .line 100
    iput-object v1, p0, Lcom/android/server/wifi/WifiCountryCode;->mTelephonyCountryCode:Ljava/lang/String;

    .line 101
    iput-object v1, p0, Lcom/android/server/wifi/WifiCountryCode;->mOverrideCountryCode:Ljava/lang/String;

    .line 102
    iput-object v1, p0, Lcom/android/server/wifi/WifiCountryCode;->mDriverCountryCode:Ljava/lang/String;

    .line 103
    iput-object v1, p0, Lcom/android/server/wifi/WifiCountryCode;->mFrameworkCountryCode:Ljava/lang/String;

    .line 104
    iput-object v1, p0, Lcom/android/server/wifi/WifiCountryCode;->mLastReceivedActiveDriverCountryCode:Ljava/lang/String;

    const-wide/16 v2, 0x0

    .line 105
    iput-wide v2, p0, Lcom/android/server/wifi/WifiCountryCode;->mDriverCountryCodeUpdatedTimestamp:J

    .line 106
    iput-object v1, p0, Lcom/android/server/wifi/WifiCountryCode;->mTelephonyCountryTimestamp:Ljava/lang/String;

    .line 107
    iput-wide v2, p0, Lcom/android/server/wifi/WifiCountryCode;->mFrameworkCountryCodeUpdatedTimestamp:J

    .line 108
    iput-object v1, p0, Lcom/android/server/wifi/WifiCountryCode;->mAllCmmReadyTimestamp:Ljava/lang/String;

    .line 109
    iput v0, p0, Lcom/android/server/wifi/WifiCountryCode;->mDisconnectWifiToForceUpdateCount:I

    .line 217
    iput-object p1, p0, Lcom/android/server/wifi/WifiCountryCode;->mContext:Landroid/net/wifi/WifiContext;

    .line 218
    const-string v0, "phone"

    invoke-virtual {p1, v0}, Landroid/net/wifi/WifiContext;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    iput-object v0, p0, Lcom/android/server/wifi/WifiCountryCode;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    .line 219
    iput-object p2, p0, Lcom/android/server/wifi/WifiCountryCode;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    .line 220
    iput-object p3, p0, Lcom/android/server/wifi/WifiCountryCode;->mWifiP2pMetrics:Lcom/android/server/wifi/p2p/WifiP2pMetrics;

    .line 221
    iput-object p5, p0, Lcom/android/server/wifi/WifiCountryCode;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    .line 222
    iput-object p6, p0, Lcom/android/server/wifi/WifiCountryCode;->mSettingsConfigStore:Lcom/android/server/wifi/WifiSettingsConfigStore;

    .line 223
    iput-object p7, p0, Lcom/android/server/wifi/WifiCountryCode;->mClock:Lcom/android/server/wifi/Clock;

    .line 224
    iput-object p8, p0, Lcom/android/server/wifi/WifiCountryCode;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 225
    iput-object p9, p0, Lcom/android/server/wifi/WifiCountryCode;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    .line 226
    invoke-virtual {p1}, Landroid/net/wifi/WifiContext;->getResourceCache()Landroid/net/wifi/util/WifiResourceCache;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/WifiCountryCode;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    .line 228
    new-instance p3, Lcom/android/server/wifi/WifiCountryCode$ModeChangeCallbackInternal;

    invoke-direct {p3, p0, v1}, Lcom/android/server/wifi/WifiCountryCode$ModeChangeCallbackInternal;-><init>(Lcom/android/server/wifi/WifiCountryCode;Lcom/android/server/wifi/WifiCountryCode-IA;)V

    invoke-virtual {p2, p3}, Lcom/android/server/wifi/ActiveModeWarden;->registerModeChangeCallback(Lcom/android/server/wifi/ActiveModeWarden$ModeChangeCallback;)V

    .line 229
    new-instance p2, Lcom/android/server/wifi/WifiCountryCode$ClientModeListenerInternal;

    invoke-direct {p2, p0, v1}, Lcom/android/server/wifi/WifiCountryCode$ClientModeListenerInternal;-><init>(Lcom/android/server/wifi/WifiCountryCode;Lcom/android/server/wifi/WifiCountryCode-IA;)V

    invoke-virtual {p4, p2}, Lcom/android/server/wifi/ClientModeImplMonitor;->registerListener(Lcom/android/server/wifi/ClientModeImplListener;)V

    .line 230
    new-instance p2, Lcom/android/server/wifi/WifiCountryCode$CountryChangeListenerInternal;

    invoke-direct {p2, p0, v1}, Lcom/android/server/wifi/WifiCountryCode$CountryChangeListenerInternal;-><init>(Lcom/android/server/wifi/WifiCountryCode;Lcom/android/server/wifi/WifiCountryCode-IA;)V

    invoke-virtual {p5, p2}, Lcom/android/server/wifi/WifiNative;->registerCountryCodeEventListener(Lcom/android/server/wifi/WifiCountryCode$ChangeListener;)V

    const p2, 0x7f080007

    .line 233
    invoke-virtual {p1, p2}, Landroid/net/wifi/util/WifiResourceCache;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/WifiCountryCode;->mWorldModeCountryCode:Ljava/lang/String;

    .line 235
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Default country code from system property ro.boot.wificountrycode is "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 236
    invoke-static {}, Lcom/android/server/wifi/WifiCountryCode;->getOemDefaultCountryCode()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 235
    const-string p1, "WifiCountryCode"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private disconnectWifiToForceUpdateIfNeeded()V
    .registers 4

    .line 506
    invoke-direct {p0}, Lcom/android/server/wifi/WifiCountryCode;->shouldDisconnectWifiToForceUpdate()Z

    move-result v0

    if-eqz v0, :cond_34

    .line 507
    const-string v0, "WifiCountryCode"

    const-string v1, "Disconnect wifi to force update"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 509
    iget-object v0, p0, Lcom/android/server/wifi/WifiCountryCode;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-virtual {v0}, Lcom/android/server/wifi/ActiveModeWarden;->getInternetConnectivityClientModeManagers()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_17
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/ClientModeManager;

    .line 510
    invoke-interface {v1}, Lcom/android/server/wifi/ClientMode;->isConnected()Z

    move-result v2

    if-nez v2, :cond_2a

    goto :goto_17

    .line 513
    :cond_2a
    invoke-interface {v1}, Lcom/android/server/wifi/ClientMode;->disconnect()V

    goto :goto_17

    .line 515
    :cond_2e
    iget v0, p0, Lcom/android/server/wifi/WifiCountryCode;->mDisconnectWifiToForceUpdateCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/server/wifi/WifiCountryCode;->mDisconnectWifiToForceUpdateCount:I

    :cond_34
    return-void
.end method

.method private evaluateAllCmmStateAndApplyIfAllReady()V
    .registers 5

    .line 349
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "evaluateAllCmmStateAndApplyIfAllReady: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/WifiCountryCode;->mAmmToReadyForChangeMap:Ljava/util/Map;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiCountryCode"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 350
    invoke-direct {p0}, Lcom/android/server/wifi/WifiCountryCode;->isAllCmmReady()Z

    move-result v0

    if-eqz v0, :cond_39

    iget-boolean v0, p0, Lcom/android/server/wifi/WifiCountryCode;->mIsCountryCodePendingToUpdateToCmm:Z

    if-eqz v0, :cond_39

    .line 351
    sget-object v0, Lcom/android/server/wifi/WifiCountryCode;->FORMATTER:Ljava/text/SimpleDateFormat;

    new-instance v1, Ljava/util/Date;

    iget-object v2, p0, Lcom/android/server/wifi/WifiCountryCode;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v2}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide v2

    invoke-direct {v1, v2, v3}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/WifiCountryCode;->mAllCmmReadyTimestamp:Ljava/lang/String;

    .line 354
    invoke-direct {p0}, Lcom/android/server/wifi/WifiCountryCode;->initializeTelephonyCountryCodeIfNeeded()V

    const/4 v0, 0x1

    .line 355
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiCountryCode;->updateCountryCode(Z)V

    :cond_39
    return-void
.end method

.method private findCountryCodeFromScanResults(Ljava/util/List;)Ljava/lang/String;
    .registers 9

    .line 474
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v1, 0x0

    move-object v2, v0

    :cond_7
    :goto_7
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const-string v4, "WifiCountryCode"

    if-eqz v3, :cond_47

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/ScanDetail;

    .line 475
    invoke-virtual {v3}, Lcom/android/server/wifi/ScanDetail;->getNetworkDetail()Lcom/android/server/wifi/hotspot2/NetworkDetail;

    move-result-object v5

    .line 476
    invoke-virtual {v5}, Lcom/android/server/wifi/hotspot2/NetworkDetail;->getCountryCode()Ljava/lang/String;

    move-result-object v5

    .line 477
    invoke-virtual {v3}, Lcom/android/server/wifi/ScanDetail;->getScanResult()Landroid/net/wifi/ScanResult;

    move-result-object v3

    iget v3, v3, Landroid/net/wifi/ScanResult;->level:I

    const/16 v6, -0x55

    if-ge v3, v6, :cond_28

    goto :goto_7

    :cond_28
    if-eqz v5, :cond_7

    .line 480
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_31

    goto :goto_7

    :cond_31
    if-nez v2, :cond_34

    move-object v2, v5

    .line 486
    :cond_34
    invoke-virtual {v2, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_44

    .line 487
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiCountryCode;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_43

    .line 488
    const-string p0, "CC doesn\'t match"

    invoke-static {v4, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_43
    return-object v0

    :cond_44
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 494
    :cond_47
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiCountryCode;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_62

    .line 495
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_62
    if-nez v1, :cond_65

    return-object v0

    .line 500
    :cond_65
    const-string p0, "US"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_6f

    const/4 p0, 0x3

    goto :goto_70

    :cond_6f
    const/4 p0, 0x2

    :goto_70
    if-lt v1, p0, :cond_73

    return-object v2

    :cond_73
    return-object v0
.end method

.method public static getOemDefaultCountryCode()Ljava/lang/String;
    .registers 2

    .line 244
    const-string v0, "ro.boot.wificountrycode"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 245
    invoke-static {v0}, Lcom/android/server/wifi/WifiCountryCode;->isValid(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_13

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_13
    const/4 v0, 0x0

    return-object v0
.end method

.method private handleCountryCodeChanged(Ljava/lang/String;)V
    .registers 4

    .line 760
    iget-object v0, p0, Lcom/android/server/wifi/WifiCountryCode;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/wifi/WifiCountryCode;->mDriverCountryCodeUpdatedTimestamp:J

    .line 761
    iput-object p1, p0, Lcom/android/server/wifi/WifiCountryCode;->mDriverCountryCode:Ljava/lang/String;

    .line 762
    iget-object v0, p0, Lcom/android/server/wifi/WifiCountryCode;->mWifiP2pMetrics:Lcom/android/server/wifi/p2p/WifiP2pMetrics;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiCountryCode;->isDriverCountryCodeWorldMode()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/p2p/WifiP2pMetrics;->setIsCountryCodeWorldMode(Z)V

    .line 763
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiCountryCode;->notifyListener(Ljava/lang/String;)V

    if-nez p1, :cond_1b

    const/4 p1, 0x1

    .line 765
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiCountryCode;->mIsCountryCodePendingToUpdateToCmm:Z

    :cond_1b
    return-void
.end method

.method private hasCalling()Z
    .registers 2

    .line 314
    iget-object p0, p0, Lcom/android/server/wifi/WifiCountryCode;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {p0}, Landroid/net/wifi/WifiContext;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const-string v0, "android.hardware.telephony.calling"

    invoke-virtual {p0, v0}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private initializeTelephonyCountryCodeIfNeeded()V
    .registers 3

    .line 319
    iget-object v0, p0, Lcom/android/server/wifi/WifiCountryCode;->mTelephonyCountryCode:Ljava/lang/String;

    if-nez v0, :cond_14

    .line 320
    const-string v0, "WifiCountryCode"

    const-string v1, "Reading country code from telephony"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 321
    iget-object v0, p0, Lcom/android/server/wifi/WifiCountryCode;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getNetworkCountryIso()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiCountryCode;->setTelephonyCountryCode(Ljava/lang/String;)V

    :cond_14
    return-void
.end method

.method private isAllCmmReady()Z
    .registers 6

    .line 334
    iget-object v0, p0, Lcom/android/server/wifi/WifiCountryCode;->mAmmToReadyForChangeMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :cond_c
    :goto_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/ActiveModeManager;

    .line 335
    instance-of v4, v3, Lcom/android/server/wifi/ConcreteClientModeManager;

    if-eqz v4, :cond_c

    .line 337
    iget-object v2, p0, Lcom/android/server/wifi/WifiCountryCode;->mAmmToReadyForChangeMap:Ljava/util/Map;

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-nez v2, :cond_2b

    return v1

    :cond_2b
    const/4 v2, 0x1

    goto :goto_c

    :cond_2d
    return v2
.end method

.method private isCcUpdateGenericEnabled()Z
    .registers 2

    .line 467
    iget-object p0, p0, Lcom/android/server/wifi/WifiCountryCode;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v0, 0x7f020073

    invoke-virtual {p0, v0}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p0

    return p0
.end method

.method private isDriverSupportedRegChangedEvent()Z
    .registers 2

    .line 623
    iget-object p0, p0, Lcom/android/server/wifi/WifiCountryCode;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v0, 0x7f020024

    invoke-virtual {p0, v0}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p0

    return p0
.end method

.method public static isValid(Ljava/lang/String;)Z
    .registers 3

    if-eqz p0, :cond_1a

    .line 254
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1a

    .line 255
    invoke-virtual {p0}, Ljava/lang/String;->chars()Ljava/util/stream/IntStream;

    move-result-object p0

    new-instance v0, Lcom/android/server/wifi/WifiCountryCode$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/server/wifi/WifiCountryCode$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {p0, v0}, Ljava/util/stream/IntStream;->allMatch(Ljava/util/function/IntPredicate;)Z

    move-result p0

    if-eqz p0, :cond_1a

    const/4 p0, 0x1

    return p0

    :cond_1a
    const/4 p0, 0x0

    return p0
.end method

.method private notifyListener(Ljava/lang/String;)V
    .registers 3

    .line 790
    iget-object v0, p0, Lcom/android/server/wifi/WifiCountryCode;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/ActiveModeWarden;->updateClientScanModeAfterCountryCodeUpdate(Ljava/lang/String;)V

    .line 791
    iget-object p0, p0, Lcom/android/server/wifi/WifiCountryCode;->mListeners:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/WifiCountryCode$ChangeListener;

    .line 792
    invoke-interface {v0, p1}, Lcom/android/server/wifi/WifiCountryCode$ChangeListener;->onDriverCountryCodeChanged(Ljava/lang/String;)V

    goto :goto_b

    :cond_1b
    return-void
.end method

.method private pickCountryCode(Z)Ljava/lang/String;
    .registers 3

    .line 654
    iget-object v0, p0, Lcom/android/server/wifi/WifiCountryCode;->mOverrideCountryCode:Ljava/lang/String;

    if-eqz v0, :cond_5

    return-object v0

    .line 657
    :cond_5
    iget-object v0, p0, Lcom/android/server/wifi/WifiCountryCode;->mTelephonyCountryCode:Ljava/lang/String;

    if-eqz v0, :cond_a

    return-object v0

    :cond_a
    if-eqz p1, :cond_11

    .line 660
    iget-object p1, p0, Lcom/android/server/wifi/WifiCountryCode;->mDriverCountryCode:Ljava/lang/String;

    if-eqz p1, :cond_11

    return-object p1

    .line 665
    :cond_11
    iget-object p1, p0, Lcom/android/server/wifi/WifiCountryCode;->mFrameworkCountryCode:Ljava/lang/String;

    if-eqz p1, :cond_1e

    invoke-direct {p0}, Lcom/android/server/wifi/WifiCountryCode;->isCcUpdateGenericEnabled()Z

    move-result p1

    if-eqz p1, :cond_1e

    .line 666
    iget-object p0, p0, Lcom/android/server/wifi/WifiCountryCode;->mFrameworkCountryCode:Ljava/lang/String;

    return-object p0

    .line 668
    :cond_1e
    iget-object p0, p0, Lcom/android/server/wifi/WifiCountryCode;->mSettingsConfigStore:Lcom/android/server/wifi/WifiSettingsConfigStore;

    sget-object p1, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_DEFAULT_COUNTRY_CODE:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiSettingsConfigStore;->get(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method private resetFrameworkCountryCode()V
    .registers 3

    const/4 v0, 0x0

    .line 672
    iput-object v0, p0, Lcom/android/server/wifi/WifiCountryCode;->mFrameworkCountryCode:Ljava/lang/String;

    const-wide/16 v0, 0x0

    .line 673
    iput-wide v0, p0, Lcom/android/server/wifi/WifiCountryCode;->mFrameworkCountryCodeUpdatedTimestamp:J

    const/4 v0, 0x0

    .line 674
    iput v0, p0, Lcom/android/server/wifi/WifiCountryCode;->mDisconnectWifiToForceUpdateCount:I

    return-void
.end method

.method private setCountryCodeNative(Ljava/lang/String;Z)Z
    .registers 21

    move-object/from16 v0, p0

    move-object/from16 v5, p1

    move/from16 v7, p2

    .line 678
    iget-object v1, v0, Lcom/android/server/wifi/WifiCountryCode;->mAmmToReadyForChangeMap:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    .line 681
    iget-object v2, v0, Lcom/android/server/wifi/WifiCountryCode;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v3, 0x7f02006c

    .line 682
    invoke-virtual {v2, v3}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result v2

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-nez v2, :cond_22

    .line 683
    invoke-direct {v0}, Lcom/android/server/wifi/WifiCountryCode;->isAllCmmReady()Z

    move-result v2

    if-eqz v2, :cond_20

    goto :goto_22

    :cond_20
    move v10, v9

    goto :goto_23

    :cond_22
    :goto_22
    move v10, v8

    .line 684
    :goto_23
    const-string v11, "WifiCountryCode"

    if-nez v10, :cond_2f

    .line 685
    const-string v2, "skip update supplicant not ready yet"

    invoke-static {v11, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 686
    invoke-direct {v0}, Lcom/android/server/wifi/WifiCountryCode;->disconnectWifiToForceUpdateIfNeeded()V

    .line 688
    :cond_2f
    iget-object v2, v0, Lcom/android/server/wifi/WifiCountryCode;->mDriverCountryCode:Ljava/lang/String;

    invoke-static {v2, v5}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v12

    .line 689
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "setCountryCodeNative: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", isClientModeOnly: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " mDriverCountryCode: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v0, Lcom/android/server/wifi/WifiCountryCode;->mDriverCountryCode:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v11, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 692
    iput-boolean v8, v0, Lcom/android/server/wifi/WifiCountryCode;->mIsCountryCodePendingToUpdateToCmm:Z

    .line 693
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v13

    move v14, v9

    :goto_5f
    move v15, v14

    :cond_60
    :goto_60
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_118

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/ActiveModeManager;

    if-eqz v10, :cond_a1

    if-nez v15, :cond_a1

    .line 694
    instance-of v2, v1, Lcom/android/server/wifi/ConcreteClientModeManager;

    if-eqz v2, :cond_a1

    .line 699
    check-cast v1, Lcom/android/server/wifi/ConcreteClientModeManager;

    .line 700
    invoke-virtual {v1, v5}, Lcom/android/server/wifi/ConcreteClientModeManager;->setCountryCode(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_8e

    .line 701
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to set country code (ConcreteClientModeManager) to "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v11, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_60

    .line 708
    :cond_8e
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v1

    if-nez v1, :cond_9d

    invoke-direct {v0}, Lcom/android/server/wifi/WifiCountryCode;->isDriverSupportedRegChangedEvent()Z

    move-result v1

    if-nez v1, :cond_9d

    .line 709
    invoke-direct/range {p0 .. p1}, Lcom/android/server/wifi/WifiCountryCode;->handleCountryCodeChanged(Ljava/lang/String;)V

    .line 712
    :cond_9d
    iput-boolean v9, v0, Lcom/android/server/wifi/WifiCountryCode;->mIsCountryCodePendingToUpdateToCmm:Z

    move v14, v8

    goto :goto_5f

    :cond_a1
    if-nez v7, :cond_60

    .line 714
    instance-of v2, v1, Lcom/android/server/wifi/SoftApManager;

    if-eqz v2, :cond_60

    .line 715
    check-cast v1, Lcom/android/server/wifi/SoftApManager;

    .line 716
    iget-object v2, v0, Lcom/android/server/wifi/WifiCountryCode;->mDriverCountryCode:Ljava/lang/String;

    if-eqz v2, :cond_60

    if-eqz v12, :cond_b0

    goto :goto_60

    .line 722
    :cond_b0
    iget-object v2, v0, Lcom/android/server/wifi/WifiCountryCode;->mContext:Landroid/net/wifi/WifiContext;

    invoke-static {v2}, Lcom/android/server/wifi/util/ApConfigUtil;->isSoftApRestartRequiredWhenCountryCodeChanged(Landroid/net/wifi/WifiContext;)Z

    move-result v2

    if-eqz v2, :cond_f6

    .line 723
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "restart SoftAp required because country code changed to "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v11, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 725
    invoke-virtual {v1}, Lcom/android/server/wifi/SoftApManager;->getSoftApModeConfiguration()Lcom/android/server/wifi/SoftApModeConfiguration;

    move-result-object v2

    move-object v3, v1

    .line 726
    new-instance v1, Lcom/android/server/wifi/SoftApModeConfiguration;

    move-object v4, v2

    .line 727
    invoke-virtual {v4}, Lcom/android/server/wifi/SoftApModeConfiguration;->getTargetMode()I

    move-result v2

    move-object v6, v3

    invoke-virtual {v4}, Lcom/android/server/wifi/SoftApModeConfiguration;->getSoftApConfiguration()Landroid/net/wifi/SoftApConfiguration;

    move-result-object v3

    move-object/from16 v16, v4

    .line 728
    invoke-virtual/range {v16 .. v16}, Lcom/android/server/wifi/SoftApModeConfiguration;->getCapability()Landroid/net/wifi/SoftApCapability;

    move-result-object v4

    invoke-virtual/range {v16 .. v16}, Lcom/android/server/wifi/SoftApModeConfiguration;->getTetheringRequest()Landroid/net/TetheringManager$TetheringRequest;

    move-result-object v16

    move-object/from16 v17, v6

    move-object/from16 v6, v16

    invoke-direct/range {v1 .. v6}, Lcom/android/server/wifi/SoftApModeConfiguration;-><init>(ILandroid/net/wifi/SoftApConfiguration;Landroid/net/wifi/SoftApCapability;Ljava/lang/String;Landroid/net/TetheringManager$TetheringRequest;)V

    .line 729
    iget-object v2, v0, Lcom/android/server/wifi/WifiCountryCode;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-virtual/range {v17 .. v17}, Lcom/android/server/wifi/SoftApManager;->getRequestorWs()Landroid/os/WorkSource;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Lcom/android/server/wifi/ActiveModeWarden;->restartSoftApForCcChange(Lcom/android/server/wifi/SoftApModeConfiguration;Landroid/os/WorkSource;)V

    goto/16 :goto_60

    :cond_f6
    move-object v3, v1

    .line 740
    invoke-virtual {v3, v5}, Lcom/android/server/wifi/SoftApManager;->updateCountryCode(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_115

    .line 741
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Can\'t set country code (SoftApManager) to "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " when SAP on (Device doesn\'t support runtime update)"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v11, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_60

    :cond_115
    move v14, v8

    goto/16 :goto_60

    :cond_118
    if-nez v14, :cond_132

    .line 750
    iget-object v0, v0, Lcom/android/server/wifi/WifiCountryCode;->mListeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_120
    :goto_120
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_132

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/WifiCountryCode$ChangeListener;

    if-eqz v5, :cond_120

    .line 752
    invoke-interface {v1, v5}, Lcom/android/server/wifi/WifiCountryCode$ChangeListener;->onCountryCodeChangePending(Ljava/lang/String;)V

    goto :goto_120

    :cond_132
    return v14
.end method

.method private setTelephonyCountryCode(Ljava/lang/String;)V
    .registers 7

    .line 388
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Set telephony country code to: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiCountryCode"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 389
    sget-object v0, Lcom/android/server/wifi/WifiCountryCode;->FORMATTER:Ljava/text/SimpleDateFormat;

    new-instance v2, Ljava/util/Date;

    iget-object v3, p0, Lcom/android/server/wifi/WifiCountryCode;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v3}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide v3

    invoke-direct {v2, v3, v4}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/WifiCountryCode;->mTelephonyCountryTimestamp:Ljava/lang/String;

    .line 392
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_40

    .line 393
    iget-object p1, p0, Lcom/android/server/wifi/WifiCountryCode;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v0, 0x7f02008a

    .line 394
    invoke-virtual {p1, v0}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result p1

    if-eqz p1, :cond_3f

    .line 395
    const-string p1, "Received empty country code, reset to default country code"

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    .line 396
    iput-object p1, p0, Lcom/android/server/wifi/WifiCountryCode;->mTelephonyCountryCode:Ljava/lang/String;

    :cond_3f
    return-void

    .line 399
    :cond_40
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/WifiCountryCode;->mTelephonyCountryCode:Ljava/lang/String;

    return-void
.end method

.method private shouldDisconnectWifiToForceUpdate()Z
    .registers 8

    .line 520
    invoke-direct {p0}, Lcom/android/server/wifi/WifiCountryCode;->hasCalling()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_10

    iget-object v0, p0, Lcom/android/server/wifi/WifiCountryCode;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->isWifiCallingAvailable()Z

    move-result v0

    if-eqz v0, :cond_10

    return v1

    .line 524
    :cond_10
    iget-object v0, p0, Lcom/android/server/wifi/WifiCountryCode;->mTelephonyCountryCode:Ljava/lang/String;

    if-eqz v0, :cond_64

    iget-object v2, p0, Lcom/android/server/wifi/WifiCountryCode;->mDriverCountryCode:Ljava/lang/String;

    .line 525
    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1d

    goto :goto_64

    .line 529
    :cond_1d
    iget v0, p0, Lcom/android/server/wifi/WifiCountryCode;->mDisconnectWifiToForceUpdateCount:I

    const/4 v2, 0x1

    if-lt v0, v2, :cond_23

    return v1

    .line 533
    :cond_23
    iget-object v0, p0, Lcom/android/server/wifi/WifiCountryCode;->mDriverCountryCode:Ljava/lang/String;

    if-eqz v0, :cond_30

    iget-object v3, p0, Lcom/android/server/wifi/WifiCountryCode;->mWorldModeCountryCode:Ljava/lang/String;

    .line 534
    invoke-virtual {v0, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_30

    return v1

    .line 539
    :cond_30
    iget-object p0, p0, Lcom/android/server/wifi/WifiCountryCode;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-virtual {p0}, Lcom/android/server/wifi/ActiveModeWarden;->getInternetConnectivityClientModeManagers()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_3a
    :goto_3a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_64

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/ClientModeManager;

    .line 540
    invoke-interface {v0}, Lcom/android/server/wifi/ClientMode;->isConnected()Z

    move-result v3

    if-nez v3, :cond_4d

    goto :goto_3a

    .line 543
    :cond_4d
    invoke-interface {v0}, Lcom/android/server/wifi/ClientMode;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v0

    .line 544
    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getSuccessfulTxPacketsPerSecond()D

    move-result-wide v3

    const-wide/high16 v5, 0x4030000000000000L    # 16.0

    cmpg-double v3, v3, v5

    if-gez v3, :cond_3a

    .line 545
    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getSuccessfulRxPacketsPerSecond()D

    move-result-wide v3

    cmpg-double v0, v3, v5

    if-gez v0, :cond_3a

    return v2

    :cond_64
    :goto_64
    return v1
.end method

.method private updateCountryCode(Z)V
    .registers 5

    const/4 v0, 0x0

    .line 630
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiCountryCode;->pickCountryCode(Z)Ljava/lang/String;

    move-result-object v0

    .line 631
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "updateCountryCode to "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "WifiCountryCode"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v0, :cond_1d

    .line 639
    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/WifiCountryCode;->setCountryCodeNative(Ljava/lang/String;Z)Z

    :cond_1d
    return-void
.end method


# virtual methods
.method public declared-synchronized clearOverrideCountryCode()V
    .registers 2

    monitor-enter p0

    const/4 v0, 0x0

    .line 383
    :try_start_2
    iput-object v0, p0, Lcom/android/server/wifi/WifiCountryCode;->mOverrideCountryCode:Ljava/lang/String;

    const/4 v0, 0x0

    .line 384
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiCountryCode;->updateCountryCode(Z)V
    :try_end_8
    .catchall {:try_start_2 .. :try_end_8} :catchall_a

    .line 385
    monitor-exit p0

    return-void

    :catchall_a
    move-exception v0

    :try_start_b
    monitor-exit p0
    :try_end_c
    .catchall {:try_start_b .. :try_end_c} :catchall_a

    throw v0
.end method

.method public declared-synchronized dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 21

    move-object/from16 v1, p0

    move-object/from16 v0, p2

    const-string v2, "isDriverSupportedRegChangedEvent: "

    const-string v3, "mFrameworkCountryCodeUpdatedTimestamp: "

    const-string v4, "mFrameworkCountryCode: "

    const-string v5, "mDriverCountryCodeUpdatedTimestamp: "

    const-string v6, "mDriverCountryCode: "

    const-string v7, "mDisconnectWifiToForceUpdateCount: "

    const-string v8, "mAmmToReadyForChangeMap: "

    const-string v9, "isAllCmmReady: "

    const-string v10, "mAllCmmReadyTimestamp: "

    const-string v11, "mOverrideCountryCode: "

    const-string v12, "mTelephonyCountryTimestamp: "

    const-string v13, "mTelephonyCountryCode: "

    const-string v14, "DefaultCountryCode(config store): "

    const-string v15, "DefaultCountryCode(system property): "

    move-object/from16 p1, v2

    const-string v2, "mRevertCountryCodeOnCellularLoss: "

    monitor-enter p0

    move-object/from16 p3, v3

    .line 597
    :try_start_27
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v1, Lcom/android/server/wifi/WifiCountryCode;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    move-object/from16 v16, v4

    const v4, 0x7f02008a

    .line 598
    invoke-virtual {v2, v4}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 597
    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 600
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/android/server/wifi/WifiCountryCode;->getOemDefaultCountryCode()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 601
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v1, Lcom/android/server/wifi/WifiCountryCode;->mSettingsConfigStore:Lcom/android/server/wifi/WifiSettingsConfigStore;

    sget-object v4, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_DEFAULT_COUNTRY_CODE:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    .line 602
    invoke-virtual {v3, v4}, Lcom/android/server/wifi/WifiSettingsConfigStore;->get(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 601
    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 603
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v1, Lcom/android/server/wifi/WifiCountryCode;->mTelephonyCountryCode:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 604
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v1, Lcom/android/server/wifi/WifiCountryCode;->mTelephonyCountryTimestamp:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 605
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v1, Lcom/android/server/wifi/WifiCountryCode;->mOverrideCountryCode:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 606
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v1, Lcom/android/server/wifi/WifiCountryCode;->mAllCmmReadyTimestamp:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 607
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {v1}, Lcom/android/server/wifi/WifiCountryCode;->isAllCmmReady()Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 608
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v1, Lcom/android/server/wifi/WifiCountryCode;->mAmmToReadyForChangeMap:Ljava/util/Map;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 609
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, v1, Lcom/android/server/wifi/WifiCountryCode;->mDisconnectWifiToForceUpdateCount:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 610
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v1, Lcom/android/server/wifi/WifiCountryCode;->mDriverCountryCode:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 611
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 612
    iget-wide v3, v1, Lcom/android/server/wifi/WifiCountryCode;->mDriverCountryCodeUpdatedTimestamp:J

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-eqz v3, :cond_114

    .line 613
    sget-object v3, Lcom/android/server/wifi/WifiCountryCode;->FORMATTER:Ljava/text/SimpleDateFormat;

    new-instance v4, Ljava/util/Date;

    iget-wide v7, v1, Lcom/android/server/wifi/WifiCountryCode;->mDriverCountryCodeUpdatedTimestamp:J

    invoke-direct {v4, v7, v8}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v3, v4}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v3

    goto :goto_116

    :catchall_112
    move-exception v0

    goto :goto_171

    :cond_114
    const-string v3, "N/A"

    :goto_116
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 611
    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 614
    new-instance v2, Ljava/lang/StringBuilder;

    move-object/from16 v3, v16

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v1, Lcom/android/server/wifi/WifiCountryCode;->mFrameworkCountryCode:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 615
    new-instance v2, Ljava/lang/StringBuilder;

    move-object/from16 v3, p3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 616
    iget-wide v3, v1, Lcom/android/server/wifi/WifiCountryCode;->mFrameworkCountryCodeUpdatedTimestamp:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_14e

    .line 617
    sget-object v3, Lcom/android/server/wifi/WifiCountryCode;->FORMATTER:Ljava/text/SimpleDateFormat;

    new-instance v4, Ljava/util/Date;

    iget-wide v5, v1, Lcom/android/server/wifi/WifiCountryCode;->mFrameworkCountryCodeUpdatedTimestamp:J

    invoke-direct {v4, v5, v6}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v3, v4}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v3

    goto :goto_150

    :cond_14e
    const-string v3, "N/A"

    :goto_150
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 615
    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 618
    new-instance v2, Ljava/lang/StringBuilder;

    move-object/from16 v3, p1

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 619
    invoke-direct {v1}, Lcom/android/server/wifi/WifiCountryCode;->isDriverSupportedRegChangedEvent()Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 618
    invoke-virtual {v0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_16f
    .catchall {:try_start_27 .. :try_end_16f} :catchall_112

    .line 620
    monitor-exit p0

    return-void

    :goto_171
    :try_start_171
    monitor-exit p0
    :try_end_172
    .catchall {:try_start_171 .. :try_end_172} :catchall_112

    throw v0
.end method

.method public enableVerboseLogging(Z)V
    .registers 2

    .line 310
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiCountryCode;->mVerboseLoggingEnabled:Z

    return-void
.end method

.method public declared-synchronized getCountryCode()Ljava/lang/String;
    .registers 2

    monitor-enter p0

    .line 573
    :try_start_1
    invoke-direct {p0}, Lcom/android/server/wifi/WifiCountryCode;->initializeTelephonyCountryCodeIfNeeded()V

    const/4 v0, 0x1

    .line 574
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiCountryCode;->pickCountryCode(Z)Ljava/lang/String;

    move-result-object v0
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_b

    monitor-exit p0

    return-object v0

    :catchall_b
    move-exception v0

    :try_start_c
    monitor-exit p0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_b

    throw v0
.end method

.method public declared-synchronized getCurrentDriverCountryCode()Ljava/lang/String;
    .registers 2

    monitor-enter p0

    .line 560
    :try_start_1
    iget-object v0, p0, Lcom/android/server/wifi/WifiCountryCode;->mDriverCountryCode:Ljava/lang/String;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return-object v0

    :catchall_5
    move-exception v0

    :try_start_6
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_6 .. :try_end_7} :catchall_5

    throw v0
.end method

.method public isDriverCountryCodeWorldMode()Z
    .registers 2

    .line 773
    iget-object v0, p0, Lcom/android/server/wifi/WifiCountryCode;->mDriverCountryCode:Ljava/lang/String;

    if-nez v0, :cond_6

    const/4 p0, 0x1

    return p0

    .line 776
    :cond_6
    iget-object p0, p0, Lcom/android/server/wifi/WifiCountryCode;->mWorldModeCountryCode:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public registerListener(Lcom/android/server/wifi/WifiCountryCode$ChangeListener;)V
    .registers 3

    .line 288
    iget-object v0, p0, Lcom/android/server/wifi/WifiCountryCode;->mListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 294
    iget-object p0, p0, Lcom/android/server/wifi/WifiCountryCode;->mDriverCountryCode:Ljava/lang/String;

    if-eqz p0, :cond_c

    .line 295
    invoke-interface {p1, p0}, Lcom/android/server/wifi/WifiCountryCode$ChangeListener;->onDriverCountryCodeChanged(Ljava/lang/String;)V

    :cond_c
    return-void
.end method

.method public declared-synchronized setDefaultCountryCode(Ljava/lang/String;)V
    .registers 6

    const-string v0, "Default country code updated in config store: "

    monitor-enter p0

    .line 582
    :try_start_3
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_14

    .line 583
    const-string p1, "WifiCountryCode"

    const-string v0, "Fail to set default country code because the country code is empty"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_12

    .line 584
    monitor-exit p0

    return-void

    :catchall_12
    move-exception p1

    goto :goto_30

    .line 587
    :cond_14
    :try_start_14
    iget-object v1, p0, Lcom/android/server/wifi/WifiCountryCode;->mSettingsConfigStore:Lcom/android/server/wifi/WifiSettingsConfigStore;

    sget-object v2, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_DEFAULT_COUNTRY_CODE:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 588
    invoke-virtual {p1, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    .line 587
    invoke-virtual {v1, v2, v3}, Lcom/android/server/wifi/WifiSettingsConfigStore;->put(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;Ljava/lang/Object;)V

    .line 589
    const-string v1, "WifiCountryCode"

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    .line 590
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiCountryCode;->updateCountryCode(Z)V
    :try_end_2e
    .catchall {:try_start_14 .. :try_end_2e} :catchall_12

    .line 591
    monitor-exit p0

    return-void

    :goto_30
    :try_start_30
    monitor-exit p0
    :try_end_31
    .catchall {:try_start_30 .. :try_end_31} :catchall_12

    throw p1
.end method

.method public declared-synchronized setOverrideCountryCode(Ljava/lang/String;)V
    .registers 3

    monitor-enter p0

    .line 366
    :try_start_1
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 367
    const-string p1, "WifiCountryCode"

    const-string v0, "Fail to override country code becausethe received country code is empty"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_e
    .catchall {:try_start_1 .. :try_end_e} :catchall_10

    .line 369
    monitor-exit p0

    return-void

    :catchall_10
    move-exception p1

    goto :goto_2a

    .line 372
    :cond_12
    :try_start_12
    const-string v0, "00"

    invoke-static {v0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 373
    iget-object p1, p0, Lcom/android/server/wifi/WifiCountryCode;->mWorldModeCountryCode:Ljava/lang/String;

    .line 375
    :cond_1c
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/WifiCountryCode;->mOverrideCountryCode:Ljava/lang/String;

    const/4 p1, 0x0

    .line 376
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiCountryCode;->updateCountryCode(Z)V
    :try_end_28
    .catchall {:try_start_12 .. :try_end_28} :catchall_10

    .line 377
    monitor-exit p0

    return-void

    :goto_2a
    :try_start_2a
    monitor-exit p0
    :try_end_2b
    .catchall {:try_start_2a .. :try_end_2b} :catchall_10

    throw p1
.end method

.method public setTelephonyCountryCodeAndUpdate(Ljava/lang/String;)Z
    .registers 5

    .line 411
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "WifiCountryCode"

    const/4 v2, 0x0

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lcom/android/server/wifi/WifiCountryCode;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    .line 412
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getNetworkCountryIso()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1b

    .line 413
    const-string p0, "Skip Telephony CC update to empty because there is an available CC from default active SIM"

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 420
    :cond_1b
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiCountryCode;->setTelephonyCountryCode(Ljava/lang/String;)V

    .line 421
    iget-object p1, p0, Lcom/android/server/wifi/WifiCountryCode;->mOverrideCountryCode:Ljava/lang/String;

    if-eqz p1, :cond_28

    .line 422
    const-string p0, "Skip Telephony CC update due to override country code set"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 426
    :cond_28
    invoke-direct {p0, v2}, Lcom/android/server/wifi/WifiCountryCode;->updateCountryCode(Z)V

    const/4 p0, 0x1

    return p0
.end method

.method public unregisterListener(Lcom/android/server/wifi/WifiCountryCode$ChangeListener;)V
    .registers 2

    .line 303
    iget-object p0, p0, Lcom/android/server/wifi/WifiCountryCode;->mListeners:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public updateCountryCodeFromScanResults(Ljava/util/List;)V
    .registers 5

    .line 439
    iget-object v0, p0, Lcom/android/server/wifi/WifiCountryCode;->mTelephonyCountryCode:Ljava/lang/String;

    if-eqz v0, :cond_5

    goto :goto_22

    .line 443
    :cond_5
    invoke-direct {p0}, Lcom/android/server/wifi/WifiCountryCode;->isCcUpdateGenericEnabled()Z

    move-result v0

    if-nez v0, :cond_c

    goto :goto_22

    .line 447
    :cond_c
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiCountryCode;->findCountryCodeFromScanResults(Ljava/util/List;)Ljava/lang/String;

    move-result-object p1

    .line 448
    const-string v0, "WifiCountryCode"

    if-nez p1, :cond_1a

    .line 449
    const-string p0, "Skip framework CC update because it is empty"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 452
    :cond_1a
    iget-object v1, p0, Lcom/android/server/wifi/WifiCountryCode;->mFrameworkCountryCode:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_23

    :goto_22
    return-void

    .line 456
    :cond_23
    iget-object v1, p0, Lcom/android/server/wifi/WifiCountryCode;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v1}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/android/server/wifi/WifiCountryCode;->mFrameworkCountryCodeUpdatedTimestamp:J

    .line 457
    iput-object p1, p0, Lcom/android/server/wifi/WifiCountryCode;->mFrameworkCountryCode:Ljava/lang/String;

    .line 458
    iget-object p1, p0, Lcom/android/server/wifi/WifiCountryCode;->mOverrideCountryCode:Ljava/lang/String;

    if-eqz p1, :cond_37

    .line 459
    const-string p0, "Skip framework CC update due to override country code set"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_37
    const/4 p1, 0x0

    .line 463
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiCountryCode;->updateCountryCode(Z)V

    return-void
.end method
