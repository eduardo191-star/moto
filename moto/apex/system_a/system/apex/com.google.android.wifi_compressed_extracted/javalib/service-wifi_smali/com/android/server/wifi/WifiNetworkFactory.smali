.class public Lcom/android/server/wifi/WifiNetworkFactory;
.super Lcom/android/wifi/x/android/net/NetworkFactory;
.source "WifiNetworkFactory.java"


# static fields
.field public static final CACHED_SCAN_RESULTS_MAX_AGE_IN_MILLIS:I = 0x7530

.field public static final NUM_OF_ACCESS_POINT_LIMIT_PER_APP:I = 0x32

.field public static final PERIODIC_SCAN_INTERVAL_MS:I = 0x2710

.field private static final SCORE_FILTER:I = 0x3c

.field public static final UI_START_INTENT_ACTION:Ljava/lang/String; = "com.android.settings.wifi.action.NETWORK_REQUEST"

.field public static final UI_START_INTENT_CATEGORY:Ljava/lang/String; = "android.intent.category.DEFAULT"

.field public static final UI_START_INTENT_EXTRA_APP_NAME:Ljava/lang/String; = "com.android.settings.wifi.extra.APP_NAME"

.field public static final UI_START_INTENT_EXTRA_REQUEST_IS_FOR_SINGLE_NETWORK:Ljava/lang/String; = "com.android.settings.wifi.extra.REQUEST_IS_FOR_SINGLE_NETWORK"

.field public static final USER_APPROVED_SCAN_RETRY_MAX:I = 0x3

.field public static final USER_SELECTED_NETWORK_CONNECT_RETRY_MAX:I = 0x3


# instance fields
.field private mActiveMatchedScanResults:Ljava/util/Map;

.field private final mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

.field private mActiveSpecificNetworkRequest:Landroid/net/NetworkRequest;

.field private mActiveSpecificNetworkRequestSpecifier:Landroid/net/wifi/WifiNetworkSpecifier;

.field private final mActivityManager:Landroid/app/ActivityManager;

.field private final mAlarmManager:Landroid/app/AlarmManager;

.field private final mAppOpsManager:Landroid/app/AppOpsManager;

.field private mApprovedApp:Ljava/lang/String;

.field private final mCapabilitiesFilter:Landroid/net/NetworkCapabilities;

.field private final mClientModeImplMonitor:Lcom/android/server/wifi/ClientModeImplMonitor;

.field private mClientModeManager:Lcom/android/server/wifi/ClientModeManager;

.field private mClientModeManagerRole:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

.field private final mClock:Lcom/android/server/wifi/Clock;

.field private mCmiListener:Lcom/android/server/wifi/WifiNetworkFactory$CmiListener;

.field private mCompanionDeviceManager:Landroid/companion/CompanionDeviceManager;

.field private final mConnectHelper:Lcom/android/server/wifi/ConnectHelper;

.field private mConnectedSpecificNetworkRequest:Landroid/net/NetworkRequest;

.field private mConnectedSpecificNetworkRequestSpecifier:Landroid/net/wifi/WifiNetworkSpecifier;

.field private mConnectedUids:Ljava/util/Set;

.field private mConnectionStartTimeMillis:J

.field private final mConnectionTimeoutAlarmListener:Lcom/android/server/wifi/WifiNetworkFactory$ConnectionTimeoutAlarmListener;

.field private mConnectionTimeoutSet:Z

.field private final mContext:Landroid/net/wifi/WifiContext;

.field private mDisconnectionCallbackTriggered:Z

.field private final mFacade:Lcom/android/server/wifi/FrameworkFacade;

.field private final mFeatureFlags:Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

.field private final mFeatureIdPerApp:Ljava/util/HashMap;

.field private mGenericConnectionReqCount:I

.field private final mHandler:Landroid/os/Handler;

.field private mHasNewDataToSerialize:Z

.field private mIsPeriodicScanEnabled:Z

.field private mIsPeriodicScanPaused:Z

.field private final mLocalOnlyDisconnectionStatusListenerPerApp:Ljava/util/HashMap;

.field private final mLocalOnlyStatusListenerPerApp:Ljava/util/HashMap;

.field private final mMultiInternetManager:Lcom/android/server/wifi/MultiInternetManager;

.field private mPendingConnectionSuccess:Z

.field private final mPeriodicScanTimerListener:Lcom/android/server/wifi/WifiNetworkFactory$PeriodicScanAlarmListener;

.field private mPeriodicScanTimerSet:Z

.field private mRegisteredCallbacks:Landroid/os/RemoteCallbackList;

.field private final mScanListener:Lcom/android/server/wifi/WifiNetworkFactory$NetworkFactoryScanListener;

.field private final mScanSettings:Landroid/net/wifi/WifiScanner$ScanSettings;

.field private mShouldHaveInternetCapabilities:Z

.field private mShouldTriggerScanImmediately:Z

.field private mSkipUserDialogue:Z

.field public final mUserApprovedAccessPointMap:Ljava/util/Map;

.field private mUserApprovedScanRetryCount:I

.field private mUserSelectedNetwork:Landroid/net/wifi/WifiConfiguration;

.field private mUserSelectedNetworkConnectRetryCount:I

.field private mVerboseLoggingEnabled:Z

.field private final mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

.field private final mWifiConfigStore:Lcom/android/server/wifi/WifiConfigStore;

.field private final mWifiConnectivityManager:Lcom/android/server/wifi/WifiConnectivityManager;

.field private final mWifiInjector:Lcom/android/server/wifi/WifiInjector;

.field private final mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

.field private final mWifiNative:Lcom/android/server/wifi/WifiNative;

.field private final mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

.field private mWifiScanner:Landroid/net/wifi/WifiScanner;


# direct methods
.method public static synthetic $r8$lambda$1MmOPFJjtMBww37vztJuBGpfMjc(Ljava/lang/String;ILcom/android/server/wifi/WifiNetworkFactory$AccessPoint;)Z
    .registers 4

    .line 1864
    iget-object v0, p2, Lcom/android/server/wifi/WifiNetworkFactory$AccessPoint;->ssid:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_e

    iget p0, p2, Lcom/android/server/wifi/WifiNetworkFactory$AccessPoint;->networkType:I

    if-ne p0, p1, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$2RO0wUSP0oiozCivSjO2bIeLUdA(Landroid/net/wifi/ScanResult;)Landroid/net/wifi/ScanResult;
    .registers 1

    .line 0
    return-object p0
.end method

.method public static synthetic $r8$lambda$LIIHDvCq7ntMX_fy5s0ghQIrLZw(JLjava/util/Map$Entry;)Z
    .registers 7

    .line 2039
    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/net/wifi/ScanResult;

    iget-wide v0, p2, Landroid/net/wifi/ScanResult;->timestamp:J

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    sub-long/2addr p0, v0

    const-wide/16 v0, 0x7530

    cmp-long p0, p0, v0

    if-ltz p0, :cond_14

    const/4 p0, 0x1

    return p0

    :cond_14
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$RIwVHns_TJevxgJJ8SkvkS0V8SE(Landroid/net/wifi/ScanResult;)Ljava/lang/String;
    .registers 1

    .line 2035
    iget-object p0, p0, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic $r8$lambda$RfXeRqOIMYIsgBK3umQJeh2WOLs(I)[Landroid/net/wifi/ScanResult;
    .registers 1

    .line 2068
    new-array p0, p0, [Landroid/net/wifi/ScanResult;

    return-object p0
.end method

.method public static synthetic $r8$lambda$g2hvvNtoLN7Rsu3WC90IxjnYOpE(Landroid/net/wifi/ScanResult;Landroid/net/wifi/ScanResult;)Landroid/net/wifi/ScanResult;
    .registers 2

    .line 0
    return-object p0
.end method

.method public static synthetic $r8$lambda$gtyDmjBbWd-I4qtE6dKUocuKrS4(Landroid/net/wifi/ScanResult;)Ljava/lang/Integer;
    .registers 1

    .line 1826
    iget p0, p0, Landroid/net/wifi/ScanResult;->level:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$j12PHXIFARIyZ7_Y2Z6Qm1sKIa8(JLandroid/net/wifi/ScanResult;)Z
    .registers 7

    .line 2066
    iget-wide v0, p2, Landroid/net/wifi/ScanResult;->timestamp:J

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    sub-long/2addr p0, v0

    const-wide/16 v0, 0x7530

    cmp-long p0, p0, v0

    if-gez p0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$uvJAryrWzCyJ0vlDuPG6zoz_sWE(Lcom/android/server/wifi/ScanResultMatchInfo;Landroid/net/wifi/ScanResult;)Z
    .registers 2

    .line 1824
    invoke-static {p1}, Lcom/android/server/wifi/ScanResultMatchInfo;->fromScanResult(Landroid/net/wifi/ScanResult;)Lcom/android/server/wifi/ScanResultMatchInfo;

    move-result-object p1

    .line 1823
    invoke-static {p1, p0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$vVi0nLyXosZ1fFeJIIxfJHBjIaU(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiNetworkFactory;->lambda$hasNetworkForInternet$0(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmActiveMatchedScanResults(Lcom/android/server/wifi/WifiNetworkFactory;)Ljava/util/Map;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveMatchedScanResults:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmActiveModeWarden(Lcom/android/server/wifi/WifiNetworkFactory;)Lcom/android/server/wifi/ActiveModeWarden;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmActiveSpecificNetworkRequest(Lcom/android/server/wifi/WifiNetworkFactory;)Landroid/net/NetworkRequest;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequest:Landroid/net/NetworkRequest;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmClientModeManager(Lcom/android/server/wifi/WifiNetworkFactory;)Lcom/android/server/wifi/ClientModeManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mClientModeManager:Lcom/android/server/wifi/ClientModeManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmClock(Lcom/android/server/wifi/WifiNetworkFactory;)Lcom/android/server/wifi/Clock;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mClock:Lcom/android/server/wifi/Clock;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmConnectedSpecificNetworkRequest(Lcom/android/server/wifi/WifiNetworkFactory;)Landroid/net/NetworkRequest;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mConnectedSpecificNetworkRequest:Landroid/net/NetworkRequest;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHandler(Lcom/android/server/wifi/WifiNetworkFactory;)Landroid/os/Handler;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHasNewDataToSerialize(Lcom/android/server/wifi/WifiNetworkFactory;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mHasNewDataToSerialize:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmSkipUserDialogue(Lcom/android/server/wifi/WifiNetworkFactory;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mSkipUserDialogue:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmUserSelectedNetwork(Lcom/android/server/wifi/WifiNetworkFactory;)Landroid/net/wifi/WifiConfiguration;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mUserSelectedNetwork:Landroid/net/wifi/WifiConfiguration;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/WifiNetworkFactory;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mVerboseLoggingEnabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/WifiNetworkFactory;)Lcom/android/server/wifi/WifiMetrics;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmClientModeManager(Lcom/android/server/wifi/WifiNetworkFactory;Lcom/android/server/wifi/ClientModeManager;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mClientModeManager:Lcom/android/server/wifi/ClientModeManager;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmClientModeManagerRole(Lcom/android/server/wifi/WifiNetworkFactory;Lcom/android/server/wifi/ActiveModeManager$ClientRole;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mClientModeManagerRole:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmConnectionTimeoutSet(Lcom/android/server/wifi/WifiNetworkFactory;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mConnectionTimeoutSet:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmHasNewDataToSerialize(Lcom/android/server/wifi/WifiNetworkFactory;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mHasNewDataToSerialize:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmPeriodicScanTimerSet(Lcom/android/server/wifi/WifiNetworkFactory;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mPeriodicScanTimerSet:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleClientModeManagerRemovalOrFailure(Lcom/android/server/wifi/WifiNetworkFactory;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNetworkFactory;->handleClientModeManagerRemovalOrFailure()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleClientModeManagerRetrieval(Lcom/android/server/wifi/WifiNetworkFactory;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNetworkFactory;->handleClientModeManagerRetrieval()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleConnectToNetworkUserSelection(Lcom/android/server/wifi/WifiNetworkFactory;Landroid/net/wifi/WifiConfiguration;Z)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiNetworkFactory;->handleConnectToNetworkUserSelection(Landroid/net/wifi/WifiConfiguration;Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleNetworkConnectionFailure(Lcom/android/server/wifi/WifiNetworkFactory;Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;II)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/WifiNetworkFactory;->handleNetworkConnectionFailure(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;II)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleRejectUserSelection(Lcom/android/server/wifi/WifiNetworkFactory;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNetworkFactory;->handleRejectUserSelection()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleScanResults(Lcom/android/server/wifi/WifiNetworkFactory;[Landroid/net/wifi/ScanResult;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkFactory;->handleScanResults([Landroid/net/wifi/ScanResult;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleScreenStateChanged(Lcom/android/server/wifi/WifiNetworkFactory;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkFactory;->handleScreenStateChanged(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mremoveClientModeManagerIfNecessary(Lcom/android/server/wifi/WifiNetworkFactory;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNetworkFactory;->removeClientModeManagerIfNecessary()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mscheduleNextPeriodicScan(Lcom/android/server/wifi/WifiNetworkFactory;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNetworkFactory;->scheduleNextPeriodicScan()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msendNetworkRequestMatchCallbacksForActiveRequest(Lcom/android/server/wifi/WifiNetworkFactory;Ljava/util/Collection;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkFactory;->sendNetworkRequestMatchCallbacksForActiveRequest(Ljava/util/Collection;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstartScan(Lcom/android/server/wifi/WifiNetworkFactory;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNetworkFactory;->startScan()V

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/net/wifi/WifiContext;Landroid/net/NetworkCapabilities;Landroid/app/ActivityManager;Landroid/app/AlarmManager;Landroid/app/AppOpsManager;Lcom/android/server/wifi/Clock;Lcom/android/server/wifi/WifiInjector;Lcom/android/server/wifi/WifiConnectivityManager;Lcom/android/server/wifi/WifiConfigManager;Lcom/android/server/wifi/WifiConfigStore;Lcom/android/server/wifi/util/WifiPermissionsUtil;Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/ConnectHelper;Lcom/android/server/wifi/ClientModeImplMonitor;Lcom/android/server/wifi/FrameworkFacade;Lcom/android/server/wifi/MultiInternetManager;)V
    .registers 26

    move-object/from16 v0, p11

    move-object/from16 v1, p15

    .line 584
    const-string v2, "WifiNetworkFactory"

    invoke-direct {p0, p1, p2, v2, p3}, Lcom/android/wifi/x/android/net/NetworkFactory;-><init>(Landroid/os/Looper;Landroid/content/Context;Ljava/lang/String;Landroid/net/NetworkCapabilities;)V

    const/4 v2, 0x0

    .line 164
    iput-object v2, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mApprovedApp:Ljava/lang/String;

    const/4 v3, 0x0

    .line 166
    iput v3, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mGenericConnectionReqCount:I

    .line 177
    iput-boolean v3, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mShouldHaveInternetCapabilities:Z

    .line 178
    new-instance v4, Landroid/util/ArraySet;

    invoke-direct {v4}, Landroid/util/ArraySet;-><init>()V

    iput-object v4, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mConnectedUids:Ljava/util/Set;

    const-wide/16 v4, -0x1

    .line 186
    iput-wide v4, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mConnectionStartTimeMillis:J

    .line 193
    iput-boolean v3, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mVerboseLoggingEnabled:Z

    .line 194
    iput-boolean v3, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mPeriodicScanTimerSet:Z

    .line 195
    iput-boolean v3, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mConnectionTimeoutSet:Z

    .line 196
    iput-boolean v3, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mIsPeriodicScanEnabled:Z

    .line 197
    iput-boolean v3, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mIsPeriodicScanPaused:Z

    .line 199
    iput-boolean v3, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mPendingConnectionSuccess:Z

    .line 203
    iput-boolean v3, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mHasNewDataToSerialize:Z

    .line 204
    iput-boolean v3, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mDisconnectionCallbackTriggered:Z

    .line 206
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    iput-object v4, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mLocalOnlyStatusListenerPerApp:Ljava/util/HashMap;

    .line 208
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    iput-object v4, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mFeatureIdPerApp:Ljava/util/HashMap;

    .line 209
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    iput-object v4, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mLocalOnlyDisconnectionStatusListenerPerApp:Ljava/util/HashMap;

    .line 211
    iput-boolean v3, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mShouldTriggerScanImmediately:Z

    .line 585
    iput-object p2, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mContext:Landroid/net/wifi/WifiContext;

    .line 586
    iput-object p4, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActivityManager:Landroid/app/ActivityManager;

    .line 587
    iput-object p5, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mAlarmManager:Landroid/app/AlarmManager;

    .line 588
    iput-object p6, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mAppOpsManager:Landroid/app/AppOpsManager;

    .line 589
    iput-object p7, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mClock:Lcom/android/server/wifi/Clock;

    .line 590
    new-instance p2, Landroid/os/Handler;

    invoke-direct {p2, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p2, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mHandler:Landroid/os/Handler;

    .line 591
    iput-object p8, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    move-object p1, p9

    .line 592
    iput-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mWifiConnectivityManager:Lcom/android/server/wifi/WifiConnectivityManager;

    move-object/from16 p1, p10

    .line 593
    iput-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 594
    iput-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mWifiConfigStore:Lcom/android/server/wifi/WifiConfigStore;

    move-object/from16 p1, p12

    .line 595
    iput-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    move-object/from16 p1, p13

    .line 596
    iput-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    move-object/from16 p1, p14

    .line 597
    iput-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    .line 598
    iput-object v1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    move-object/from16 p1, p16

    .line 599
    iput-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mConnectHelper:Lcom/android/server/wifi/ConnectHelper;

    move-object/from16 p1, p17

    .line 600
    iput-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mClientModeImplMonitor:Lcom/android/server/wifi/ClientModeImplMonitor;

    .line 602
    new-instance p1, Landroid/net/wifi/WifiScanner$ScanSettings;

    invoke-direct {p1}, Landroid/net/wifi/WifiScanner$ScanSettings;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mScanSettings:Landroid/net/wifi/WifiScanner$ScanSettings;

    const/4 p2, 0x2

    .line 603
    iput p2, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->type:I

    .line 604
    new-array p2, v3, [Landroid/net/wifi/WifiScanner$ChannelSpec;

    iput-object p2, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->channels:[Landroid/net/wifi/WifiScanner$ChannelSpec;

    const/16 p2, 0x1f

    .line 605
    iput p2, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->band:I

    const/4 p2, 0x1

    .line 606
    iput p2, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->reportEvents:I

    .line 607
    new-instance p1, Lcom/android/server/wifi/WifiNetworkFactory$NetworkFactoryScanListener;

    invoke-direct {p1, p0, v2}, Lcom/android/server/wifi/WifiNetworkFactory$NetworkFactoryScanListener;-><init>(Lcom/android/server/wifi/WifiNetworkFactory;Lcom/android/server/wifi/WifiNetworkFactory-IA;)V

    iput-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mScanListener:Lcom/android/server/wifi/WifiNetworkFactory$NetworkFactoryScanListener;

    .line 608
    new-instance p1, Lcom/android/server/wifi/WifiNetworkFactory$PeriodicScanAlarmListener;

    invoke-direct {p1, p0, v2}, Lcom/android/server/wifi/WifiNetworkFactory$PeriodicScanAlarmListener;-><init>(Lcom/android/server/wifi/WifiNetworkFactory;Lcom/android/server/wifi/WifiNetworkFactory-IA;)V

    iput-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mPeriodicScanTimerListener:Lcom/android/server/wifi/WifiNetworkFactory$PeriodicScanAlarmListener;

    .line 609
    new-instance p1, Lcom/android/server/wifi/WifiNetworkFactory$ConnectionTimeoutAlarmListener;

    invoke-direct {p1, p0, v2}, Lcom/android/server/wifi/WifiNetworkFactory$ConnectionTimeoutAlarmListener;-><init>(Lcom/android/server/wifi/WifiNetworkFactory;Lcom/android/server/wifi/WifiNetworkFactory-IA;)V

    iput-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mConnectionTimeoutAlarmListener:Lcom/android/server/wifi/WifiNetworkFactory$ConnectionTimeoutAlarmListener;

    .line 610
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mUserApprovedAccessPointMap:Ljava/util/Map;

    move-object/from16 p1, p18

    .line 611
    iput-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mFacade:Lcom/android/server/wifi/FrameworkFacade;

    move-object/from16 p1, p19

    .line 612
    iput-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mMultiInternetManager:Lcom/android/server/wifi/MultiInternetManager;

    .line 613
    iput-object p3, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mCapabilitiesFilter:Landroid/net/NetworkCapabilities;

    .line 614
    invoke-virtual {p8}, Lcom/android/server/wifi/WifiInjector;->getDeviceConfigFacade()Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/DeviceConfigFacade;->getFeatureFlags()Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mFeatureFlags:Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

    .line 617
    new-instance p1, Lcom/android/server/wifi/WifiNetworkFactory$NetworkRequestDataSource;

    invoke-direct {p1, p0, v2}, Lcom/android/server/wifi/WifiNetworkFactory$NetworkRequestDataSource;-><init>(Lcom/android/server/wifi/WifiNetworkFactory;Lcom/android/server/wifi/WifiNetworkFactory-IA;)V

    .line 618
    invoke-virtual {p8, p1}, Lcom/android/server/wifi/WifiInjector;->makeNetworkRequestStoreData(Lcom/android/server/wifi/NetworkRequestStoreData$DataSource;)Lcom/android/server/wifi/NetworkRequestStoreData;

    move-result-object p1

    .line 617
    invoke-virtual {v0, p1}, Lcom/android/server/wifi/WifiConfigStore;->registerStoreData(Lcom/android/server/wifi/WifiConfigStore$StoreData;)Z

    .line 620
    new-instance p1, Lcom/android/server/wifi/WifiNetworkFactory$ModeChangeCallback;

    invoke-direct {p1, p0, v2}, Lcom/android/server/wifi/WifiNetworkFactory$ModeChangeCallback;-><init>(Lcom/android/server/wifi/WifiNetworkFactory;Lcom/android/server/wifi/WifiNetworkFactory-IA;)V

    invoke-virtual {v1, p1}, Lcom/android/server/wifi/ActiveModeWarden;->registerModeChangeCallback(Lcom/android/server/wifi/ActiveModeWarden$ModeChangeCallback;)V

    const/16 p1, 0x3c

    .line 622
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/net/NetworkFactory;->setScoreFilter(I)V

    .line 624
    invoke-virtual {p8}, Lcom/android/server/wifi/WifiInjector;->getWifiDeviceStateChangeManager()Lcom/android/server/wifi/WifiDeviceStateChangeManager;

    move-result-object p1

    new-instance p2, Lcom/android/server/wifi/WifiNetworkFactory$1;

    invoke-direct {p2, p0}, Lcom/android/server/wifi/WifiNetworkFactory$1;-><init>(Lcom/android/server/wifi/WifiNetworkFactory;)V

    .line 625
    invoke-virtual {p1, p2}, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->registerStateChangeCallback(Lcom/android/server/wifi/WifiDeviceStateChangeManager$StateChangeCallback;)V

    return-void
.end method

.method private addNetworkToUserApprovedAccessPointMap(Landroid/net/wifi/WifiConfiguration;)V
    .registers 8

    .line 1918
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequestSpecifier:Landroid/net/wifi/WifiNetworkSpecifier;

    if-eqz v0, :cond_99

    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveMatchedScanResults:Ljava/util/Map;

    if-nez v0, :cond_a

    goto/16 :goto_99

    .line 1924
    :cond_a
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 1927
    invoke-static {p1}, Lcom/android/server/wifi/ScanResultMatchInfo;->fromWifiConfiguration(Landroid/net/wifi/WifiConfiguration;)Lcom/android/server/wifi/ScanResultMatchInfo;

    move-result-object p1

    .line 1928
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveMatchedScanResults:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1d
    :goto_1d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_48

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/ScanResult;

    .line 1929
    invoke-static {v2}, Lcom/android/server/wifi/ScanResultMatchInfo;->fromScanResult(Landroid/net/wifi/ScanResult;)Lcom/android/server/wifi/ScanResultMatchInfo;

    move-result-object v3

    .line 1930
    invoke-virtual {v3, p1}, Lcom/android/server/wifi/ScanResultMatchInfo;->matchForNetworkSelection(Lcom/android/server/wifi/ScanResultMatchInfo;)Landroid/net/wifi/SecurityParams;

    move-result-object v3

    if-eqz v3, :cond_1d

    .line 1932
    new-instance v4, Lcom/android/server/wifi/WifiNetworkFactory$AccessPoint;

    iget-object v5, v2, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    iget-object v2, v2, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    .line 1933
    invoke-static {v2}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object v2

    .line 1934
    invoke-virtual {v3}, Landroid/net/wifi/SecurityParams;->getSecurityType()I

    move-result v3

    invoke-direct {v4, v5, v2, v3}, Lcom/android/server/wifi/WifiNetworkFactory$AccessPoint;-><init>(Ljava/lang/String;Landroid/net/MacAddress;I)V

    .line 1935
    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_1d

    .line 1938
    :cond_48
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_4f

    goto :goto_99

    .line 1940
    :cond_4f
    iget-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequest:Landroid/net/NetworkRequest;

    invoke-virtual {p1}, Landroid/net/NetworkRequest;->getRequestorPackageName()Ljava/lang/String;

    move-result-object p1

    .line 1941
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mUserApprovedAccessPointMap:Ljava/util/Map;

    .line 1942
    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/LinkedHashSet;

    if-nez v1, :cond_6e

    .line 1944
    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    .line 1945
    iget-object v2, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mUserApprovedAccessPointMap:Ljava/util/Map;

    invoke-interface {v2, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1947
    iget-object v2, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v2}, Lcom/android/server/wifi/WifiMetrics;->incrementNetworkRequestApiNumApps()V

    .line 1949
    :cond_6e
    iget-boolean v2, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mVerboseLoggingEnabled:Z

    if-eqz v2, :cond_8d

    .line 1950
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Adding "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " to user approved access point for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v2, "WifiNetworkFactory"

    invoke-static {v2, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1954
    :cond_8d
    invoke-virtual {v1, v0}, Ljava/util/LinkedHashSet;->removeAll(Ljava/util/Collection;)Z

    .line 1955
    invoke-virtual {v1, v0}, Ljava/util/LinkedHashSet;->addAll(Ljava/util/Collection;)Z

    .line 1956
    invoke-static {v1}, Lcom/android/server/wifi/WifiNetworkFactory;->cleanUpLRUAccessPoints(Ljava/util/Set;)V

    .line 1957
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNetworkFactory;->saveToStore()V

    :cond_99
    :goto_99
    return-void
.end method

.method private addNetworkToWifiConfigManager(Landroid/net/wifi/WifiConfiguration;)I
    .registers 7

    .line 1089
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 1090
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    .line 1091
    const-string v1, "WifiNetworkFactory"

    if-eqz v0, :cond_1c

    .line 1092
    invoke-static {v0, p1}, Lcom/android/server/wifi/WifiConfigurationUtil;->hasCredentialChanged(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;)Z

    move-result p0

    if-eqz p0, :cond_19

    .line 1095
    const-string p0, "Network config already present in config manager, reusing"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1097
    :cond_19
    iget p0, v0, Landroid/net/wifi/WifiConfiguration;->networkId:I

    return p0

    .line 1099
    :cond_1c
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget-object v2, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequest:Landroid/net/NetworkRequest;

    .line 1101
    invoke-virtual {v2}, Landroid/net/NetworkRequest;->getRequestorUid()I

    move-result v2

    iget-object v3, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequest:Landroid/net/NetworkRequest;

    .line 1102
    invoke-virtual {v3}, Landroid/net/NetworkRequest;->getRequestorPackageName()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    .line 1100
    invoke-virtual {v0, p1, v2, v3, v4}, Lcom/android/server/wifi/WifiConfigManager;->addOrUpdateNetwork(Landroid/net/wifi/WifiConfiguration;ILjava/lang/String;Z)Lcom/android/server/wifi/NetworkUpdateResult;

    move-result-object p1

    .line 1103
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_48

    .line 1104
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Added network to config manager "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/android/server/wifi/NetworkUpdateResult;->getNetworkId()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1106
    :cond_48
    invoke-virtual {p1}, Lcom/android/server/wifi/NetworkUpdateResult;->getNetworkId()I

    move-result p0

    return p0
.end method

.method private canNewRequestOverrideExistingRequest(Landroid/net/NetworkRequest;Landroid/net/NetworkRequest;)Z
    .registers 7

    const/4 v0, 0x1

    if-nez p2, :cond_4

    return v0

    .line 718
    :cond_4
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {p1}, Landroid/net/NetworkRequest;->getRequestorUid()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkSettingsPermission(I)Z

    move-result v1

    if-eqz v1, :cond_11

    return v0

    .line 722
    :cond_11
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v2, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {p1}, Landroid/net/NetworkRequest;->getRequestorPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/android/server/wifi/FrameworkFacade;->isRequestFromForegroundApp(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_20

    return v0

    .line 726
    :cond_20
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mContext:Landroid/net/wifi/WifiContext;

    .line 727
    invoke-virtual {p2}, Landroid/net/NetworkRequest;->getRequestorPackageName()Ljava/lang/String;

    move-result-object v2

    .line 726
    invoke-virtual {v1, p0, v2}, Lcom/android/server/wifi/FrameworkFacade;->isRequestFromForegroundApp(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_2f

    return v0

    .line 730
    :cond_2f
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Already processing request from a foreground app "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 731
    invoke-virtual {p2}, Landroid/net/NetworkRequest;->getRequestorPackageName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ". Rejecting request from "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 732
    invoke-virtual {p1}, Landroid/net/NetworkRequest;->getRequestorPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 730
    const-string p1, "WifiNetworkFactory"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0
.end method

.method private cancelPeriodicScans()V
    .registers 4

    const/4 v0, 0x0

    .line 1625
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mShouldTriggerScanImmediately:Z

    .line 1626
    iget-boolean v1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mPeriodicScanTimerSet:Z

    if-eqz v1, :cond_10

    .line 1627
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mAlarmManager:Landroid/app/AlarmManager;

    iget-object v2, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mPeriodicScanTimerListener:Lcom/android/server/wifi/WifiNetworkFactory$PeriodicScanAlarmListener;

    invoke-virtual {v1, v2}, Landroid/app/AlarmManager;->cancel(Landroid/app/AlarmManager$OnAlarmListener;)V

    .line 1628
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mPeriodicScanTimerSet:Z

    .line 1631
    :cond_10
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mScanSettings:Landroid/net/wifi/WifiScanner$ScanSettings;

    iget-object p0, p0, Landroid/net/wifi/WifiScanner$ScanSettings;->hiddenNetworks:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    return-void
.end method

.method private static cleanUpLRUAccessPoints(Ljava/util/Set;)V
    .registers 4

    .line 2075
    invoke-interface {p0}, Ljava/util/Set;->size()I

    move-result v0

    const/16 v1, 0x32

    if-gt v0, v1, :cond_9

    goto :goto_20

    .line 2078
    :cond_9
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 2079
    :goto_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_20

    invoke-interface {p0}, Ljava/util/Set;->size()I

    move-result v2

    if-le v2, v1, :cond_20

    .line 2080
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 2081
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_d

    :cond_20
    :goto_20
    return-void
.end method

.method private cleanupActiveRequest()V
    .registers 7

    .line 1383
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiNetworkFactory"

    if-eqz v0, :cond_b

    const-string v0, "cleanupActiveRequest"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1385
    :cond_b
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mRegisteredCallbacks:Landroid/os/RemoteCallbackList;

    const/4 v2, 0x0

    if-eqz v0, :cond_2f

    .line 1386
    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    move v3, v2

    .line 1394
    :goto_15
    iget-object v4, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mRegisteredCallbacks:Landroid/os/RemoteCallbackList;

    if-ge v3, v0, :cond_2c

    .line 1389
    :try_start_19
    invoke-virtual {v4, v3}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v4

    check-cast v4, Landroid/net/wifi/INetworkRequestMatchCallback;

    invoke-interface {v4}, Landroid/net/wifi/INetworkRequestMatchCallback;->onAbort()V
    :try_end_22
    .catch Landroid/os/RemoteException; {:try_start_19 .. :try_end_22} :catch_23

    goto :goto_29

    :catch_23
    move-exception v4

    .line 1391
    const-string v5, "Unable to invoke network request abort callback "

    invoke-static {v1, v5, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_29
    add-int/lit8 v3, v3, 0x1

    goto :goto_15

    .line 1394
    :cond_2c
    invoke-virtual {v4}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 1397
    :cond_2f
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequest:Landroid/net/NetworkRequest;

    if-eqz v0, :cond_36

    .line 1398
    invoke-virtual {p0, v0}, Lcom/android/wifi/x/android/net/NetworkFactory;->releaseRequestAsUnfulfillableByAnyFactory(Landroid/net/NetworkRequest;)V

    .line 1401
    :cond_36
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNetworkFactory;->cancelPeriodicScans()V

    const/4 v0, 0x0

    .line 1403
    iput-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequest:Landroid/net/NetworkRequest;

    .line 1404
    iput-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequestSpecifier:Landroid/net/wifi/WifiNetworkSpecifier;

    .line 1405
    iput-boolean v2, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mSkipUserDialogue:Z

    .line 1406
    iput v2, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mUserSelectedNetworkConnectRetryCount:I

    .line 1407
    iput-boolean v2, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mIsPeriodicScanEnabled:Z

    .line 1408
    iput-boolean v2, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mIsPeriodicScanPaused:Z

    .line 1409
    iput-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveMatchedScanResults:Ljava/util/Map;

    .line 1410
    iput-boolean v2, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mPendingConnectionSuccess:Z

    .line 1412
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mRegisteredCallbacks:Landroid/os/RemoteCallbackList;

    if-eqz v1, :cond_51

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->kill()V

    .line 1413
    :cond_51
    iput-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mRegisteredCallbacks:Landroid/os/RemoteCallbackList;

    return-void
.end method

.method private connectToNetwork(Landroid/net/wifi/WifiConfiguration;)V
    .registers 11

    .line 1140
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkFactory;->addNetworkToWifiConfigManager(Landroid/net/wifi/WifiConfiguration;)I

    move-result p1

    .line 1142
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    const/4 v1, 0x7

    invoke-virtual {v0, p1, v1}, Lcom/android/server/wifi/WifiMetrics;->setNominatorForNetwork(II)V

    .line 1144
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mClientModeManagerRole:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    sget-object v1, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_PRIMARY:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    .line 1147
    iget-object v2, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    if-ne v0, v1, :cond_16

    .line 1145
    invoke-virtual {v2}, Lcom/android/server/wifi/WifiMetrics;->incrementNetworkRequestApiNumConnectOnPrimaryIface()V

    goto :goto_19

    .line 1147
    :cond_16
    invoke-virtual {v2}, Lcom/android/server/wifi/WifiMetrics;->incrementNetworkRequestApiNumConnectOnSecondaryIface()V

    .line 1152
    :goto_19
    new-instance v0, Lcom/android/server/wifi/WifiNetworkFactory$ConnectActionListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/wifi/WifiNetworkFactory$ConnectActionListener;-><init>(Lcom/android/server/wifi/WifiNetworkFactory;Lcom/android/server/wifi/WifiNetworkFactory-IA;)V

    .line 1153
    iget-object v2, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mConnectHelper:Lcom/android/server/wifi/ConnectHelper;

    iget-object v3, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mClientModeManager:Lcom/android/server/wifi/ClientModeManager;

    new-instance v4, Lcom/android/server/wifi/NetworkUpdateResult;

    invoke-direct {v4, p1}, Lcom/android/server/wifi/NetworkUpdateResult;-><init>(I)V

    new-instance v5, Lcom/android/server/wifi/util/ActionListenerWrapper;

    invoke-direct {v5, v0}, Lcom/android/server/wifi/util/ActionListenerWrapper;-><init>(Landroid/net/wifi/IActionListener;)V

    iget-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequest:Landroid/net/NetworkRequest;

    .line 1157
    invoke-virtual {p1}, Landroid/net/NetworkRequest;->getRequestorUid()I

    move-result v6

    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequest:Landroid/net/NetworkRequest;

    .line 1158
    invoke-virtual {p0}, Landroid/net/NetworkRequest;->getRequestorPackageName()Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x0

    .line 1153
    invoke-virtual/range {v2 .. v8}, Lcom/android/server/wifi/ConnectHelper;->connectToNetwork(Lcom/android/server/wifi/ClientModeManager;Lcom/android/server/wifi/NetworkUpdateResult;Lcom/android/server/wifi/util/ActionListenerWrapper;ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private doesScanResultMatchWifiNetworkSpecifier(Landroid/net/wifi/WifiNetworkSpecifier;Landroid/net/wifi/ScanResult;)Z
    .registers 6

    .line 1679
    iget-object p0, p1, Landroid/net/wifi/WifiNetworkSpecifier;->ssidPatternMatcher:Landroid/os/PatternMatcher;

    iget-object v0, p2, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-virtual {p0, v0}, Landroid/os/PatternMatcher;->match(Ljava/lang/String;)Z

    move-result p0

    const/4 v0, 0x0

    if-nez p0, :cond_c

    return v0

    .line 1682
    :cond_c
    iget-object p0, p2, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    invoke-static {p0}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object p0

    .line 1683
    iget-object v1, p1, Landroid/net/wifi/WifiNetworkSpecifier;->bssidPatternMatcher:Landroid/util/Pair;

    iget-object v1, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Landroid/net/MacAddress;

    .line 1684
    iget-object v2, p1, Landroid/net/wifi/WifiNetworkSpecifier;->bssidPatternMatcher:Landroid/util/Pair;

    iget-object v2, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Landroid/net/MacAddress;

    .line 1685
    invoke-virtual {p0, v1, v2}, Landroid/net/MacAddress;->matches(Landroid/net/MacAddress;Landroid/net/MacAddress;)Z

    move-result p0

    if-nez p0, :cond_25

    return v0

    .line 1688
    :cond_25
    invoke-static {p2}, Lcom/android/server/wifi/ScanResultMatchInfo;->fromScanResult(Landroid/net/wifi/ScanResult;)Lcom/android/server/wifi/ScanResultMatchInfo;

    move-result-object p0

    .line 1689
    iget-object p1, p1, Landroid/net/wifi/WifiNetworkSpecifier;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    .line 1690
    invoke-static {p1}, Lcom/android/server/wifi/ScanResultMatchInfo;->fromWifiConfiguration(Landroid/net/wifi/WifiConfiguration;)Lcom/android/server/wifi/ScanResultMatchInfo;

    move-result-object p1

    .line 1691
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ScanResultMatchInfo;->networkTypeEquals(Lcom/android/server/wifi/ScanResultMatchInfo;)Z

    move-result p0

    return p0
.end method

.method private findBestScanResultFromActiveMatchedScanResultsForNetwork(Lcom/android/server/wifi/ScanResultMatchInfo;)Landroid/net/wifi/ScanResult;
    .registers 5

    .line 1818
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequestSpecifier:Landroid/net/wifi/WifiNetworkSpecifier;

    const/4 v1, 0x0

    if-eqz v0, :cond_4e

    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveMatchedScanResults:Ljava/util/Map;

    if-nez v0, :cond_a

    goto :goto_4e

    .line 1821
    :cond_a
    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    .line 1822
    invoke-interface {v0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v2, Lcom/android/server/wifi/WifiNetworkFactory$$ExternalSyntheticLambda8;

    invoke-direct {v2, p1}, Lcom/android/server/wifi/WifiNetworkFactory$$ExternalSyntheticLambda8;-><init>(Lcom/android/server/wifi/ScanResultMatchInfo;)V

    .line 1823
    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lcom/android/server/wifi/WifiNetworkFactory$$ExternalSyntheticLambda9;

    invoke-direct {v0}, Lcom/android/server/wifi/WifiNetworkFactory$$ExternalSyntheticLambda9;-><init>()V

    .line 1826
    invoke-static {v0}, Ljava/util/Comparator;->comparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->max(Ljava/util/Comparator;)Ljava/util/Optional;

    move-result-object p1

    .line 1827
    invoke-virtual {p1, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/wifi/ScanResult;

    .line 1828
    const-string v0, "WifiNetworkFactory"

    if-nez p1, :cond_38

    .line 1829
    const-string p0, "Expected to find at least one matching scan result"

    invoke-static {v0, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 1832
    :cond_38
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_4d

    .line 1833
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "Best bssid selected for the request "

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4d
    return-object p1

    :cond_4e
    :goto_4e
    return-object v1
.end method

.method private getAppName(Ljava/lang/String;I)Ljava/lang/CharSequence;
    .registers 6

    .line 1751
    const-string v0, ""

    .line 1753
    :try_start_2
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v1}, Landroid/net/wifi/WifiContext;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 1754
    invoke-static {p2}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object p2

    const/4 v2, 0x0

    .line 1753
    invoke-virtual {v1, p1, v2, p2}, Landroid/content/pm/PackageManager;->getApplicationInfoAsUser(Ljava/lang/String;ILandroid/os/UserHandle;)Landroid/content/pm/ApplicationInfo;

    move-result-object p1
    :try_end_11
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_2 .. :try_end_11} :catch_1f

    .line 1759
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {p0}, Landroid/net/wifi/WifiContext;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object p0

    if-eqz p0, :cond_1e

    return-object p0

    :cond_1e
    return-object v0

    .line 1756
    :catch_1f
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Failed to find app name for "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiNetworkFactory"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method

.method private getFilteredCachedScanResults()[Landroid/net/wifi/ScanResult;
    .registers 4

    .line 2061
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mWifiScanner:Landroid/net/wifi/WifiScanner;

    invoke-virtual {v0}, Landroid/net/wifi/WifiScanner;->getSingleScanResults()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_2e

    .line 2062
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_f

    goto :goto_2e

    .line 2063
    :cond_f
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {p0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v1

    .line 2064
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/wifi/WifiNetworkFactory$$ExternalSyntheticLambda4;

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/WifiNetworkFactory$$ExternalSyntheticLambda4;-><init>(J)V

    .line 2065
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/wifi/WifiNetworkFactory$$ExternalSyntheticLambda5;

    invoke-direct {v0}, Lcom/android/server/wifi/WifiNetworkFactory$$ExternalSyntheticLambda5;-><init>()V

    .line 2068
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->toArray(Ljava/util/function/IntFunction;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Landroid/net/wifi/ScanResult;

    return-object p0

    :cond_2e
    :goto_2e
    const/4 p0, 0x0

    .line 2062
    new-array p0, p0, [Landroid/net/wifi/ScanResult;

    return-object p0
.end method

.method private getNetworksMatchingActiveNetworkRequest([Landroid/net/wifi/ScanResult;)Ljava/util/List;
    .registers 9

    .line 1698
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequestSpecifier:Landroid/net/wifi/WifiNetworkSpecifier;

    const-string v1, "WifiNetworkFactory"

    if-nez v0, :cond_e

    .line 1699
    const-string p0, "Scan results received with no active network request. Ignoring..."

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1700
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0

    .line 1702
    :cond_e
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1703
    iget-object v2, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequestSpecifier:Landroid/net/wifi/WifiNetworkSpecifier;

    .line 1705
    array-length v3, p1

    const/4 v4, 0x0

    :goto_17
    if-ge v4, v3, :cond_27

    aget-object v5, p1, v4

    .line 1706
    invoke-direct {p0, v2, v5}, Lcom/android/server/wifi/WifiNetworkFactory;->doesScanResultMatchWifiNetworkSpecifier(Landroid/net/wifi/WifiNetworkSpecifier;Landroid/net/wifi/ScanResult;)Z

    move-result v6

    if-eqz v6, :cond_24

    .line 1707
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_24
    add-int/lit8 v4, v4, 0x1

    goto :goto_17

    .line 1710
    :cond_27
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_3c

    .line 1711
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "List of scan results matching the active request "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3c
    return-object v0
.end method

.method private handleClientModeManagerRemovalOrFailure()V
    .registers 5

    .line 1581
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequest:Landroid/net/NetworkRequest;

    const-string v1, "ClientModeManager retrieval failed or removed, cancelling "

    const-string v2, "WifiNetworkFactory"

    if-eqz v0, :cond_1c

    .line 1582
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequest:Landroid/net/NetworkRequest;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1584
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNetworkFactory;->teardownForActiveRequest()V

    .line 1586
    :cond_1c
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mConnectedSpecificNetworkRequest:Landroid/net/NetworkRequest;

    if-eqz v0, :cond_34

    .line 1587
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mConnectedSpecificNetworkRequest:Landroid/net/NetworkRequest;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1589
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiNetworkFactory;->teardownForConnectedNetwork()V

    :cond_34
    return-void
.end method

.method private handleClientModeManagerRetrieval()V
    .registers 4

    .line 1538
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiNetworkFactory"

    if-eqz v0, :cond_19

    .line 1539
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "ClientModeManager retrieved: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mClientModeManager:Lcom/android/server/wifi/ClientModeManager;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1541
    :cond_19
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mUserSelectedNetwork:Landroid/net/wifi/WifiConfiguration;

    if-nez v0, :cond_23

    .line 1542
    const-string p0, "No user selected network to connect to. Ignoring ClientModeManagerretrieval.."

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1548
    :cond_23
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_5c

    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mClientModeManager:Lcom/android/server/wifi/ClientModeManager;

    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mUserSelectedNetwork:Landroid/net/wifi/WifiConfiguration;

    iget-object v2, v1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    iget-object v1, v1, Landroid/net/wifi/WifiConfiguration;->BSSID:Ljava/lang/String;

    .line 1549
    invoke-static {v0, v2, v1}, Lcom/android/server/wifi/ActiveModeWarden;->isClientModeManagerConnectedOrConnectingToBssid(Lcom/android/server/wifi/ClientModeManager;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5c

    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mConnectedSpecificNetworkRequest:Landroid/net/NetworkRequest;

    if-eqz v0, :cond_5c

    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mConnectedSpecificNetworkRequestSpecifier:Landroid/net/wifi/WifiNetworkSpecifier;

    iget-object v0, v0, Landroid/net/wifi/WifiNetworkSpecifier;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequestSpecifier:Landroid/net/wifi/WifiNetworkSpecifier;

    iget-object v1, v1, Landroid/net/wifi/WifiNetworkSpecifier;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    .line 1552
    invoke-static {v0, v1}, Lcom/android/server/wifi/WifiConfigurationUtil;->hasCredentialChanged(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;)Z

    move-result v0

    if-nez v0, :cond_5c

    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequest:Landroid/net/NetworkRequest;

    .line 1556
    invoke-virtual {v1}, Landroid/net/NetworkRequest;->getRequestorUid()I

    move-result v1

    .line 1555
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkEnterCarModePrioritized(I)Z

    move-result v0

    if-nez v0, :cond_5c

    const/4 v0, 0x0

    .line 1558
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiNetworkFactory;->setupForConnectedRequest(Z)V

    return-void

    .line 1564
    :cond_5c
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mClientModeManagerRole:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    sget-object v1, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_PRIMARY:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    const/4 v2, 0x1

    if-ne v0, v1, :cond_68

    .line 1565
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mWifiConnectivityManager:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-virtual {v0, v2}, Lcom/android/server/wifi/WifiConnectivityManager;->setSpecificNetworkRequestInProgress(Z)V

    .line 1569
    :cond_68
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mClientModeManager:Lcom/android/server/wifi/ClientModeManager;

    if-eqz v0, :cond_6f

    .line 1570
    invoke-interface {v0}, Lcom/android/server/wifi/ClientMode;->disconnect()V

    .line 1572
    :cond_6f
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mUserSelectedNetwork:Landroid/net/wifi/WifiConfiguration;

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiNetworkFactory;->removeNetworkFromWifiConfigManager(Landroid/net/wifi/WifiConfiguration;)V

    .line 1575
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mUserSelectedNetwork:Landroid/net/wifi/WifiConfiguration;

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiNetworkFactory;->connectToNetwork(Landroid/net/wifi/WifiConfiguration;)V

    .line 1577
    iput-boolean v2, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mPendingConnectionSuccess:Z

    return-void
.end method

.method private handleConnectToNetworkUserSelection(Landroid/net/wifi/WifiConfiguration;Z)V
    .registers 5

    .line 1224
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "User initiated connect to network: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " (apChannel:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Landroid/net/wifi/WifiConfiguration;->apChannel:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiNetworkFactory"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1228
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNetworkFactory;->cancelPeriodicScans()V

    const/4 v0, 0x0

    .line 1229
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mIsPeriodicScanEnabled:Z

    .line 1230
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequestSpecifier:Landroid/net/wifi/WifiNetworkSpecifier;

    if-nez v1, :cond_2f

    goto :goto_33

    .line 1231
    :cond_2f
    invoke-virtual {v1}, Landroid/net/wifi/WifiNetworkSpecifier;->isPreferSecondarySta()Z

    move-result v0

    .line 1234
    :goto_33
    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/wifi/WifiNetworkFactory;->handleConnectToNetworkUserSelectionInternal(Landroid/net/wifi/WifiConfiguration;ZZ)V

    .line 1237
    iget-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mUserSelectedNetwork:Landroid/net/wifi/WifiConfiguration;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkFactory;->addNetworkToUserApprovedAccessPointMap(Landroid/net/wifi/WifiConfiguration;)V

    return-void
.end method

.method private handleConnectToNetworkUserSelectionInternal(Landroid/net/wifi/WifiConfiguration;ZZ)V
    .registers 11

    .line 1165
    new-instance v0, Landroid/net/wifi/WifiConfiguration;

    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequestSpecifier:Landroid/net/wifi/WifiNetworkSpecifier;

    iget-object v1, v1, Landroid/net/wifi/WifiNetworkSpecifier;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    invoke-direct {v0, v1}, Landroid/net/wifi/WifiConfiguration;-><init>(Landroid/net/wifi/WifiConfiguration;)V

    .line 1167
    iget-object v1, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    iput-object v1, v0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 1169
    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->BSSID:Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz p1, :cond_15

    .line 1171
    iput-object p1, v0, Landroid/net/wifi/WifiConfiguration;->BSSID:Ljava/lang/String;

    goto :goto_25

    .line 1175
    :cond_15
    invoke-static {v0}, Lcom/android/server/wifi/ScanResultMatchInfo;->fromWifiConfiguration(Landroid/net/wifi/WifiConfiguration;)Lcom/android/server/wifi/ScanResultMatchInfo;

    move-result-object p1

    .line 1174
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkFactory;->findBestScanResultFromActiveMatchedScanResultsForNetwork(Lcom/android/server/wifi/ScanResultMatchInfo;)Landroid/net/wifi/ScanResult;

    move-result-object p1

    if-eqz p1, :cond_22

    .line 1176
    iget-object p1, p1, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    goto :goto_23

    :cond_22
    move-object p1, v1

    :goto_23
    iput-object p1, v0, Landroid/net/wifi/WifiConfiguration;->BSSID:Ljava/lang/String;

    :goto_25
    const/4 p1, 0x1

    .line 1179
    iput-boolean p1, v0, Landroid/net/wifi/WifiConfiguration;->ephemeral:Z

    const/4 v2, 0x0

    .line 1182
    iput-boolean v2, v0, Landroid/net/wifi/WifiConfiguration;->shared:Z

    .line 1183
    iput-boolean p1, v0, Landroid/net/wifi/WifiConfiguration;->fromWifiNetworkSpecifier:Z

    .line 1189
    iput-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mUserSelectedNetwork:Landroid/net/wifi/WifiConfiguration;

    .line 1192
    iget-boolean p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mVerboseLoggingEnabled:Z

    if-eqz p1, :cond_46

    .line 1193
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v3, "Requesting new ClientModeManager instance - didUserSeeUi = "

    invoke-direct {p1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v3, "WifiNetworkFactory"

    invoke-static {v3, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1196
    :cond_46
    iput-boolean v2, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mShouldHaveInternetCapabilities:Z

    .line 1197
    new-instance p1, Lcom/android/server/wifi/WifiNetworkFactory$ClientModeManagerRequestListener;

    invoke-direct {p1, p0, v1}, Lcom/android/server/wifi/WifiNetworkFactory$ClientModeManagerRequestListener;-><init>(Lcom/android/server/wifi/WifiNetworkFactory;Lcom/android/server/wifi/WifiNetworkFactory-IA;)V

    .line 1198
    iget-object v2, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    iget-object v3, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequest:Landroid/net/NetworkRequest;

    .line 1199
    invoke-virtual {v3}, Landroid/net/NetworkRequest;->getRequestorUid()I

    move-result v3

    .line 1198
    invoke-virtual {v2, v3}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkEnterCarModePrioritized(I)Z

    move-result v2

    if-eqz v2, :cond_6f

    .line 1200
    iget-object v2, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mUserSelectedNetwork:Landroid/net/wifi/WifiConfiguration;

    invoke-direct {p0, v2}, Lcom/android/server/wifi/WifiNetworkFactory;->hasNetworkForInternet(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mShouldHaveInternetCapabilities:Z

    if-eqz v2, :cond_6f

    .line 1202
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-virtual {p0}, Lcom/android/server/wifi/ActiveModeWarden;->getPrimaryClientModeManager()Lcom/android/server/wifi/ClientModeManager;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/android/server/wifi/WifiNetworkFactory$ClientModeManagerRequestListener;->onAnswer(Lcom/android/server/wifi/ClientModeManager;)V

    return-void

    .line 1206
    :cond_6f
    new-instance v2, Landroid/os/WorkSource;

    iget-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequest:Landroid/net/NetworkRequest;

    invoke-virtual {p1}, Landroid/net/NetworkRequest;->getRequestorUid()I

    move-result p1

    iget-object v3, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequest:Landroid/net/NetworkRequest;

    .line 1207
    invoke-virtual {v3}, Landroid/net/NetworkRequest;->getRequestorPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, p1, v3}, Landroid/os/WorkSource;-><init>(ILjava/lang/String;)V

    move-object p1, v0

    .line 1209
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    move-object v3, v1

    new-instance v1, Lcom/android/server/wifi/WifiNetworkFactory$ClientModeManagerRequestListener;

    invoke-direct {v1, p0, v3}, Lcom/android/server/wifi/WifiNetworkFactory$ClientModeManagerRequestListener;-><init>(Lcom/android/server/wifi/WifiNetworkFactory;Lcom/android/server/wifi/WifiNetworkFactory-IA;)V

    iget-object v3, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    iget-object v4, p1, Landroid/net/wifi/WifiConfiguration;->BSSID:Ljava/lang/String;

    move v5, p2

    move v6, p3

    invoke-virtual/range {v0 .. v6}, Lcom/android/server/wifi/ActiveModeWarden;->requestLocalOnlyClientModeManager(Lcom/android/server/wifi/ActiveModeWarden$ExternalClientModeManagerRequestListener;Landroid/os/WorkSource;Ljava/lang/String;Ljava/lang/String;ZZ)V

    return-void
.end method

.method private handleNetworkConnectionFailure(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;II)V
    .registers 8

    .line 1306
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mUserSelectedNetwork:Landroid/net/wifi/WifiConfiguration;

    if-eqz v0, :cond_e2

    if-nez p1, :cond_8

    goto/16 :goto_e2

    .line 1309
    :cond_8
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiNetworkFactory;->isUserSelectedNetwork(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)Z

    move-result v0

    const-string v1, "WifiNetworkFactory"

    if-nez v0, :cond_2f

    .line 1310
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p3, "Connection failed to unknown network "

    invoke-direct {p0, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ":"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ". Ignoring..."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1315
    :cond_2f
    iget-boolean p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mPendingConnectionSuccess:Z

    if-eqz p1, :cond_c8

    iget-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequest:Landroid/net/NetworkRequest;

    if-nez p1, :cond_39

    goto/16 :goto_c8

    :cond_39
    const/4 p1, 0x0

    const/4 p2, 0x3

    if-ne p3, p2, :cond_41

    if-ne p4, p2, :cond_41

    const/4 p4, 0x1

    goto :goto_42

    :cond_41
    move p4, p1

    .line 1325
    :goto_42
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Failed to connect to network "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mUserSelectedNetwork:Landroid/net/wifi/WifiConfiguration;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    if-nez p4, :cond_78

    .line 1326
    iget p4, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mUserSelectedNetworkConnectRetryCount:I

    add-int/lit8 v0, p4, 0x1

    iput v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mUserSelectedNetworkConnectRetryCount:I

    if-ge p4, p2, :cond_78

    .line 1328
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Retrying connection attempt, attempt# "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p2, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mUserSelectedNetworkConnectRetryCount:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1330
    iget-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mUserSelectedNetwork:Landroid/net/wifi/WifiConfiguration;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkFactory;->connectToNetwork(Landroid/net/wifi/WifiConfiguration;)V

    return-void

    .line 1333
    :cond_78
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p4, "Connection failures, cancelling "

    invoke-direct {p2, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p4, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mUserSelectedNetwork:Landroid/net/wifi/WifiConfiguration;

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1334
    iget-object p2, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mRegisteredCallbacks:Landroid/os/RemoteCallbackList;

    if-eqz p2, :cond_af

    .line 1335
    invoke-virtual {p2}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result p2

    .line 1344
    :goto_93
    iget-object p4, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mRegisteredCallbacks:Landroid/os/RemoteCallbackList;

    if-ge p1, p2, :cond_ac

    .line 1338
    :try_start_97
    invoke-virtual {p4, p1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object p4

    check-cast p4, Landroid/net/wifi/INetworkRequestMatchCallback;

    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mUserSelectedNetwork:Landroid/net/wifi/WifiConfiguration;

    invoke-interface {p4, v0}, Landroid/net/wifi/INetworkRequestMatchCallback;->onUserSelectionConnectFailure(Landroid/net/wifi/WifiConfiguration;)V
    :try_end_a2
    .catch Landroid/os/RemoteException; {:try_start_97 .. :try_end_a2} :catch_a3

    goto :goto_a9

    :catch_a3
    move-exception p4

    .line 1341
    const-string v0, "Unable to invoke network request connect failure callback "

    invoke-static {v1, v0, p4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_a9
    add-int/lit8 p1, p1, 0x1

    goto :goto_93

    .line 1344
    :cond_ac
    invoke-virtual {p4}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 1346
    :cond_af
    iget-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequest:Landroid/net/NetworkRequest;

    invoke-virtual {p1}, Landroid/net/NetworkRequest;->getRequestorPackageName()Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequest:Landroid/net/NetworkRequest;

    .line 1347
    invoke-virtual {p2}, Landroid/net/NetworkRequest;->getRequestorUid()I

    move-result p2

    iget-object p4, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequestSpecifier:Landroid/net/wifi/WifiNetworkSpecifier;

    .line 1349
    invoke-direct {p0, p3}, Lcom/android/server/wifi/WifiNetworkFactory;->internalConnectionEventToLocalOnlyFailureCode(I)I

    move-result p3

    .line 1346
    invoke-direct {p0, p1, p2, p4, p3}, Lcom/android/server/wifi/WifiNetworkFactory;->sendConnectionFailureIfAllowed(Ljava/lang/String;ILandroid/net/wifi/WifiNetworkSpecifier;I)V

    .line 1350
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNetworkFactory;->teardownForActiveRequest()V

    return-void

    .line 1316
    :cond_c8
    :goto_c8
    iget-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mConnectedSpecificNetworkRequest:Landroid/net/NetworkRequest;

    if-eqz p1, :cond_e2

    .line 1317
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Connection is terminated, cancelling "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mConnectedSpecificNetworkRequest:Landroid/net/NetworkRequest;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1319
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiNetworkFactory;->teardownForConnectedNetwork()V

    :cond_e2
    :goto_e2
    return-void
.end method

.method private handleNetworkConnectionSuccess(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)V
    .registers 5

    .line 1286
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mUserSelectedNetwork:Landroid/net/wifi/WifiConfiguration;

    if-eqz v0, :cond_49

    if-eqz p1, :cond_49

    iget-boolean v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mPendingConnectionSuccess:Z

    if-nez v0, :cond_b

    goto :goto_49

    .line 1290
    :cond_b
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiNetworkFactory;->isUserSelectedNetwork(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)Z

    move-result v0

    const-string v1, "WifiNetworkFactory"

    if-nez v0, :cond_32

    .line 1291
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Connected to unknown network "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ":"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ". Ignoring..."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1295
    :cond_32
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Connected to network "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mUserSelectedNetwork:Landroid/net/wifi/WifiConfiguration;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x1

    .line 1298
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkFactory;->setupForConnectedRequest(Z)V

    :cond_49
    :goto_49
    return-void
.end method

.method private handleRejectUserSelection()V
    .registers 5

    .line 1241
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "User dismissed notification, cancelling "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequest:Landroid/net/NetworkRequest;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiNetworkFactory"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1242
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequestSpecifier:Landroid/net/wifi/WifiNetworkSpecifier;

    if-eqz v0, :cond_2d

    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequest:Landroid/net/NetworkRequest;

    if-eqz v0, :cond_2d

    .line 1245
    invoke-virtual {v0}, Landroid/net/NetworkRequest;->getRequestorPackageName()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequest:Landroid/net/NetworkRequest;

    .line 1246
    invoke-virtual {v1}, Landroid/net/NetworkRequest;->getRequestorUid()I

    move-result v1

    iget-object v2, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequestSpecifier:Landroid/net/wifi/WifiNetworkSpecifier;

    const/4 v3, 0x6

    .line 1245
    invoke-direct {p0, v0, v1, v2, v3}, Lcom/android/server/wifi/WifiNetworkFactory;->sendConnectionFailureIfAllowed(Ljava/lang/String;ILandroid/net/wifi/WifiNetworkSpecifier;I)V

    .line 1250
    :cond_2d
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNetworkFactory;->teardownForActiveRequest()V

    .line 1251
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiMetrics;->incrementNetworkRequestApiNumUserReject()V

    return-void
.end method

.method private handleScanResults([Landroid/net/wifi/ScanResult;)V
    .registers 6

    .line 2021
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkFactory;->getNetworksMatchingActiveNetworkRequest([Landroid/net/wifi/ScanResult;)Ljava/util/List;

    move-result-object p1

    .line 2022
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveMatchedScanResults:Ljava/util/Map;

    if-eqz v0, :cond_e

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 2023
    :cond_e
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1d

    .line 2026
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    .line 2027
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    .line 2026
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiMetrics;->incrementNetworkRequestApiMatchSizeHistogram(I)V

    .line 2030
    :cond_1d
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveMatchedScanResults:Ljava/util/Map;

    if-nez v0, :cond_28

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveMatchedScanResults:Ljava/util/Map;

    .line 2032
    :cond_28
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveMatchedScanResults:Ljava/util/Map;

    .line 2033
    invoke-interface {p1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v1, Lcom/android/server/wifi/WifiNetworkFactory$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/android/server/wifi/WifiNetworkFactory$$ExternalSyntheticLambda0;-><init>()V

    new-instance v2, Lcom/android/server/wifi/WifiNetworkFactory$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Lcom/android/server/wifi/WifiNetworkFactory$$ExternalSyntheticLambda1;-><init>()V

    new-instance v3, Lcom/android/server/wifi/WifiNetworkFactory$$ExternalSyntheticLambda2;

    invoke-direct {v3}, Lcom/android/server/wifi/WifiNetworkFactory$$ExternalSyntheticLambda2;-><init>()V

    .line 2034
    invoke-static {v1, v2, v3}, Ljava/util/stream/Collectors;->toMap(Ljava/util/function/Function;Ljava/util/function/Function;Ljava/util/function/BinaryOperator;)Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    .line 2032
    invoke-interface {v0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 2037
    iget-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {p1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v0

    .line 2038
    iget-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveMatchedScanResults:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    new-instance v2, Lcom/android/server/wifi/WifiNetworkFactory$$ExternalSyntheticLambda3;

    invoke-direct {v2, v0, v1}, Lcom/android/server/wifi/WifiNetworkFactory$$ExternalSyntheticLambda3;-><init>(J)V

    invoke-interface {p1, v2}, Ljava/util/Set;->removeIf(Ljava/util/function/Predicate;)Z

    .line 2041
    iget-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveMatchedScanResults:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_ce

    iget-boolean p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mSkipUserDialogue:Z

    if-eqz p1, :cond_ce

    .line 2042
    iget-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequestSpecifier:Landroid/net/wifi/WifiNetworkSpecifier;

    iget-object p1, p1, Landroid/net/wifi/WifiNetworkSpecifier;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    .line 2043
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequestSpecifier:Landroid/net/wifi/WifiNetworkSpecifier;

    iget-object v2, v2, Landroid/net/wifi/WifiNetworkSpecifier;->ssidPatternMatcher:Landroid/os/PatternMatcher;

    .line 2044
    invoke-virtual {v2}, Landroid/os/PatternMatcher;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 2046
    invoke-static {p1}, Lcom/android/server/wifi/ScanResultMatchInfo;->fromWifiConfiguration(Landroid/net/wifi/WifiConfiguration;)Lcom/android/server/wifi/ScanResultMatchInfo;

    move-result-object v0

    .line 2045
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiNetworkFactory;->findBestScanResultFromActiveMatchedScanResultsForNetwork(Lcom/android/server/wifi/ScanResultMatchInfo;)Landroid/net/wifi/ScanResult;

    move-result-object v0

    if-eqz v0, :cond_96

    .line 2047
    iget-object v1, v0, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    goto :goto_97

    :cond_96
    const/4 v1, 0x0

    :goto_97
    iput-object v1, p1, Landroid/net/wifi/WifiConfiguration;->BSSID:Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_9f

    .line 2048
    iget v0, v0, Landroid/net/wifi/ScanResult;->frequency:I

    goto :goto_a0

    :cond_9f
    move v0, v1

    :goto_a0
    iput v0, p1, Landroid/net/wifi/WifiConfiguration;->apChannel:I

    .line 2049
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Bypassing user dialog for connection to SSID="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", BSSID="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->BSSID:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", apChannel="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/net/wifi/WifiConfiguration;->apChannel:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "WifiNetworkFactory"

    invoke-static {v2, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 2052
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/WifiNetworkFactory;->handleConnectToNetworkUserSelection(Landroid/net/wifi/WifiConfiguration;Z)V

    :cond_ce
    return-void
.end method

.method private handleScreenStateChanged(Z)V
    .registers 4

    .line 1359
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequest:Landroid/net/NetworkRequest;

    if-eqz v0, :cond_34

    iget-boolean v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mIsPeriodicScanEnabled:Z

    if-nez v0, :cond_9

    goto :goto_34

    .line 1360
    :cond_9
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mSkipUserDialogue:Z

    if-eqz v0, :cond_e

    goto :goto_34

    .line 1364
    :cond_e
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mIsPeriodicScanPaused:Z

    if-eq p1, v0, :cond_13

    goto :goto_34

    .line 1375
    :cond_13
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mVerboseLoggingEnabled:Z

    .line 1370
    const-string v1, "WifiNetworkFactory"

    if-eqz p1, :cond_27

    if-eqz v0, :cond_20

    .line 1371
    const-string p1, "Resuming scans on screen on"

    invoke-static {v1, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_20
    const/4 p1, 0x0

    .line 1372
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mIsPeriodicScanPaused:Z

    .line 1373
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNetworkFactory;->startScan()V

    return-void

    :cond_27
    if-eqz v0, :cond_2e

    .line 1375
    const-string p1, "Pausing scans on screen off"

    invoke-static {v1, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1376
    :cond_2e
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNetworkFactory;->cancelPeriodicScans()V

    const/4 p1, 0x1

    .line 1377
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mIsPeriodicScanPaused:Z

    :cond_34
    :goto_34
    return-void
.end method

.method private hasNetworkForInternet(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 3

    .line 1215
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetworksWithPasswords()Ljava/util/List;

    move-result-object p0

    .line 1216
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/wifi/WifiNetworkFactory$$ExternalSyntheticLambda7;

    invoke-direct {v0, p1}, Lcom/android/server/wifi/WifiNetworkFactory$$ExternalSyntheticLambda7;-><init>(Landroid/net/wifi/WifiConfiguration;)V

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method private internalConnectionEventToLocalOnlyFailureCode(I)I
    .registers 4

    .line 0
    const/4 p0, 0x2

    if-eq p1, p0, :cond_13

    const/4 v0, 0x3

    if-eq p1, v0, :cond_12

    const/4 v1, 0x4

    if-eq p1, v1, :cond_12

    packed-switch p1, :pswitch_data_16

    const/4 p0, 0x0

    return p0

    :pswitch_e
    const/4 p0, 0x5

    return p0

    :pswitch_10
    return v1

    :pswitch_11
    return v0

    :cond_12
    return p0

    :cond_13
    :pswitch_13
    const/4 p0, 0x1

    return p0

    nop

    :pswitch_data_16
    .packed-switch 0xa
        :pswitch_11
        :pswitch_13
        :pswitch_10
        :pswitch_e
    .end packed-switch
.end method

.method private isAccessPointApprovedForActiveRequest(Ljava/lang/String;Landroid/net/MacAddress;IZ)Z
    .registers 8

    .line 1894
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequest:Landroid/net/NetworkRequest;

    invoke-virtual {v0}, Landroid/net/NetworkRequest;->getRequestorPackageName()Ljava/lang/String;

    move-result-object v0

    .line 1895
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequest:Landroid/net/NetworkRequest;

    .line 1896
    invoke-virtual {v1}, Landroid/net/NetworkRequest;->getRequestorUid()I

    move-result v1

    invoke-static {v1}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v1

    .line 1898
    invoke-direct {p0, p2, v1, v0}, Lcom/android/server/wifi/WifiNetworkFactory;->isAccessPointApprovedInCompanionDeviceManager(Landroid/net/MacAddress;Landroid/os/UserHandle;Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_18

    return v2

    :cond_18
    if-nez p4, :cond_21

    .line 1903
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/android/server/wifi/WifiNetworkFactory;->isAccessPointApprovedInInternalApprovalList(Ljava/lang/String;Landroid/net/MacAddress;ILjava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_21

    return v2

    .line 1908
    :cond_21
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mApprovedApp:Ljava/lang/String;

    invoke-static {p0, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_2a

    return v2

    :cond_2a
    const/4 p0, 0x0

    return p0
.end method

.method private isAccessPointApprovedInCompanionDeviceManager(Landroid/net/MacAddress;Landroid/os/UserHandle;Ljava/lang/String;)Z
    .registers 6

    .line 1878
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mCompanionDeviceManager:Landroid/companion/CompanionDeviceManager;

    if-nez v0, :cond_10

    .line 1879
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mContext:Landroid/net/wifi/WifiContext;

    const-class v1, Landroid/companion/CompanionDeviceManager;

    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiContext;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/companion/CompanionDeviceManager;

    iput-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mCompanionDeviceManager:Landroid/companion/CompanionDeviceManager;

    .line 1881
    :cond_10
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mCompanionDeviceManager:Landroid/companion/CompanionDeviceManager;

    invoke-virtual {v0, p3, p1, p2}, Landroid/companion/CompanionDeviceManager;->isDeviceAssociatedForWifiConnection(Ljava/lang/String;Landroid/net/MacAddress;Landroid/os/UserHandle;)Z

    move-result p2

    if-nez p2, :cond_1a

    const/4 p0, 0x0

    return p0

    .line 1884
    :cond_1a
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_39

    .line 1885
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Found "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " in CompanionDeviceManager approved access point for "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiNetworkFactory"

    invoke-static {p1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_39
    const/4 p0, 0x1

    return p0
.end method

.method private isAccessPointApprovedInInternalApprovalList(Ljava/lang/String;Landroid/net/MacAddress;ILjava/lang/String;)Z
    .registers 12

    .line 1841
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mUserApprovedAccessPointMap:Ljava/util/Map;

    .line 1842
    invoke-interface {v0, p4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    const/4 v1, 0x0

    if-nez v0, :cond_c

    return v1

    .line 1844
    :cond_c
    new-instance v2, Lcom/android/server/wifi/WifiNetworkFactory$AccessPoint;

    invoke-direct {v2, p1, p2, p3}, Lcom/android/server/wifi/WifiNetworkFactory$AccessPoint;-><init>(Ljava/lang/String;Landroid/net/MacAddress;I)V

    .line 1846
    invoke-interface {v0, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x1

    const-string v5, " in internal user approved access point for "

    const-string v6, "WifiNetworkFactory"

    if-eqz v3, :cond_3e

    .line 1848
    invoke-interface {v0, v2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 1849
    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1850
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_3d

    .line 1851
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Found "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v6, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3d
    return v4

    :cond_3e
    if-eqz p3, :cond_6f

    const/4 p2, 0x6

    if-ne p3, p2, :cond_44

    goto :goto_6f

    .line 1863
    :cond_44
    invoke-interface {v0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object p2

    new-instance v0, Lcom/android/server/wifi/WifiNetworkFactory$$ExternalSyntheticLambda6;

    invoke-direct {v0, p1, p3}, Lcom/android/server/wifi/WifiNetworkFactory$$ExternalSyntheticLambda6;-><init>(Ljava/lang/String;I)V

    .line 1864
    invoke-interface {p2, v0}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p2

    if-eqz p2, :cond_6f

    .line 1865
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_6e

    .line 1866
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Found SSID="

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v6, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6e
    return v4

    :cond_6f
    :goto_6f
    return v1
.end method

.method private isActiveRequestForSingleAccessPoint()Z
    .registers 3

    .line 1779
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequestSpecifier:Landroid/net/wifi/WifiNetworkSpecifier;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 1781
    :cond_6
    iget-object v0, v0, Landroid/net/wifi/WifiNetworkSpecifier;->ssidPatternMatcher:Landroid/os/PatternMatcher;

    invoke-virtual {v0}, Landroid/os/PatternMatcher;->getType()I

    move-result v0

    if-eqz v0, :cond_f

    return v1

    .line 1785
    :cond_f
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequestSpecifier:Landroid/net/wifi/WifiNetworkSpecifier;

    iget-object p0, p0, Landroid/net/wifi/WifiNetworkSpecifier;->bssidPatternMatcher:Landroid/util/Pair;

    iget-object p0, p0, Landroid/util/Pair;->second:Ljava/lang/Object;

    sget-object v0, Landroid/net/MacAddress;->BROADCAST_ADDRESS:Landroid/net/MacAddress;

    invoke-static {p0, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1e

    return v1

    :cond_1e
    const/4 p0, 0x1

    return p0
.end method

.method private isActiveRequestForSingleNetwork()Z
    .registers 4

    .line 1796
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequestSpecifier:Landroid/net/wifi/WifiNetworkSpecifier;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 1798
    :cond_6
    iget-object v0, v0, Landroid/net/wifi/WifiNetworkSpecifier;->ssidPatternMatcher:Landroid/os/PatternMatcher;

    invoke-virtual {v0}, Landroid/os/PatternMatcher;->getType()I

    move-result v0

    const/4 v2, 0x1

    if-nez v0, :cond_10

    return v2

    .line 1802
    :cond_10
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequestSpecifier:Landroid/net/wifi/WifiNetworkSpecifier;

    iget-object p0, p0, Landroid/net/wifi/WifiNetworkSpecifier;->bssidPatternMatcher:Landroid/util/Pair;

    iget-object p0, p0, Landroid/util/Pair;->second:Ljava/lang/Object;

    sget-object v0, Landroid/net/MacAddress;->BROADCAST_ADDRESS:Landroid/net/MacAddress;

    invoke-static {p0, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1f

    return v2

    :cond_1f
    return v1
.end method

.method private isUserSelectedNetwork(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)Z
    .registers 5

    .line 1255
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mUserSelectedNetwork:Landroid/net/wifi/WifiConfiguration;

    iget-object v0, v0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    iget-object v1, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_e

    return v1

    .line 1258
    :cond_e
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mUserSelectedNetwork:Landroid/net/wifi/WifiConfiguration;

    iget-object v0, v0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    invoke-static {v0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1b

    return v1

    .line 1262
    :cond_1b
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mUserSelectedNetwork:Landroid/net/wifi/WifiConfiguration;

    iget-object p0, p0, Landroid/net/wifi/WifiConfiguration;->BSSID:Ljava/lang/String;

    invoke-static {p0, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_26

    return v1

    :cond_26
    const/4 p0, 0x1

    return p0
.end method

.method private static synthetic lambda$hasNetworkForInternet$0(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;)Z
    .registers 4

    .line 1216
    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    iget-object v1, p0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 1217
    invoke-static {p1, p0}, Lcom/android/server/wifi/WifiConfigurationUtil;->hasCredentialChanged(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;)Z

    move-result p0

    if-nez p0, :cond_1a

    iget-boolean p0, p1, Landroid/net/wifi/WifiConfiguration;->fromWifiNetworkSpecifier:Z

    if-nez p0, :cond_1a

    iget-boolean p0, p1, Landroid/net/wifi/WifiConfiguration;->noInternetAccessExpected:Z

    if-nez p0, :cond_1a

    const/4 p0, 0x1

    return p0

    :cond_1a
    const/4 p0, 0x0

    return p0
.end method

.method private removeClientModeManagerIfNecessary()V
    .registers 3

    .line 1424
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mClientModeManager:Lcom/android/server/wifi/ClientModeManager;

    if-eqz v0, :cond_2f

    .line 1426
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mWifiConnectivityManager:Lcom/android/server/wifi/WifiConnectivityManager;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiConnectivityManager;->setSpecificNetworkRequestInProgress(Z)V

    .line 1427
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_23

    .line 1428
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "removeClientModeManager, role: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mClientModeManagerRole:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiNetworkFactory"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1430
    :cond_23
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mClientModeManager:Lcom/android/server/wifi/ClientModeManager;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ActiveModeWarden;->removeClientModeManager(Lcom/android/server/wifi/ClientModeManager;)V

    const/4 v0, 0x0

    .line 1432
    iput-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mClientModeManager:Lcom/android/server/wifi/ClientModeManager;

    .line 1433
    iput-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mClientModeManagerRole:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    :cond_2f
    return-void
.end method

.method private removeNetworkFromWifiConfigManager(Landroid/net/wifi/WifiConfiguration;)V
    .registers 7

    if-nez p1, :cond_3

    goto :goto_4a

    .line 1114
    :cond_3
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 1115
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;

    move-result-object p1

    .line 1116
    const-string v0, "WifiNetworkFactory"

    if-nez p1, :cond_17

    .line 1117
    const-string p0, "Network not present in config manager"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1121
    :cond_17
    iget-boolean v1, p1, Landroid/net/wifi/WifiConfiguration;->ephemeral:Z

    if-eqz v1, :cond_4a

    iget-boolean v1, p1, Landroid/net/wifi/WifiConfiguration;->fromWifiNetworkSpecifier:Z

    if-eqz v1, :cond_4a

    .line 1122
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget v2, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    iget v3, p1, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    iget-object v4, p1, Landroid/net/wifi/WifiConfiguration;->creatorName:Ljava/lang/String;

    .line 1123
    invoke-virtual {v1, v2, v3, v4}, Lcom/android/server/wifi/WifiConfigManager;->removeNetwork(IILjava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_33

    .line 1126
    const-string p0, "Failed to remove network from config manager"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1127
    :cond_33
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_4a

    .line 1128
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "Removed network from config manager "

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4a
    :goto_4a
    return-void
.end method

.method private retrieveWifiScanner()V
    .registers 2

    .line 1532
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mWifiScanner:Landroid/net/wifi/WifiScanner;

    if-eqz v0, :cond_5

    return-void

    .line 1533
    :cond_5
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getWifiScanner()Landroid/net/wifi/WifiScanner;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mWifiScanner:Landroid/net/wifi/WifiScanner;

    .line 1534
    invoke-static {v0}, Lcom/android/wifi/x/com/android/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private saveToStore()V
    .registers 2

    const/4 v0, 0x1

    .line 648
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mHasNewDataToSerialize:Z

    .line 649
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConfigManager;->saveToStore()Z

    move-result p0

    if-nez p0, :cond_12

    .line 650
    const-string p0, "WifiNetworkFactory"

    const-string v0, "Failed to save to store"

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_12
    return-void
.end method

.method private scheduleNextPeriodicScan()V
    .registers 11

    .line 1635
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mShouldTriggerScanImmediately:Z

    const/4 v1, 0x0

    .line 1636
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mShouldTriggerScanImmediately:Z

    .line 1637
    iget-boolean v1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mIsPeriodicScanPaused:Z

    const-string v2, "WifiNetworkFactory"

    if-eqz v1, :cond_11

    .line 1638
    const-string p0, "Scan triggered when periodic scanning paused. Ignoring..."

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1641
    :cond_11
    iget-boolean v1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mVerboseLoggingEnabled:Z

    if-eqz v1, :cond_28

    .line 1642
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "mUserSelectedScanRetryCount: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mUserApprovedScanRetryCount:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1644
    :cond_28
    iget-boolean v1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mSkipUserDialogue:Z

    if-eqz v1, :cond_35

    iget v1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mUserApprovedScanRetryCount:I

    const/4 v2, 0x3

    if-lt v1, v2, :cond_35

    .line 1645
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNetworkFactory;->cleanupActiveRequest()V

    return-void

    :cond_35
    if-eqz v0, :cond_3b

    .line 1649
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNetworkFactory;->startScan()V

    return-void

    .line 1652
    :cond_3b
    iget-object v3, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mAlarmManager:Landroid/app/AlarmManager;

    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mClock:Lcom/android/server/wifi/Clock;

    .line 1653
    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v0

    const-wide/16 v4, 0x2710

    add-long v5, v0, v4

    iget-object v8, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mPeriodicScanTimerListener:Lcom/android/server/wifi/WifiNetworkFactory$PeriodicScanAlarmListener;

    iget-object v9, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mHandler:Landroid/os/Handler;

    const/4 v4, 0x2

    .line 1652
    const-string v7, "WifiNetworkFactory"

    invoke-virtual/range {v3 .. v9}, Landroid/app/AlarmManager;->set(IJLjava/lang/String;Landroid/app/AlarmManager$OnAlarmListener;Landroid/os/Handler;)V

    const/4 v0, 0x1

    .line 1655
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mPeriodicScanTimerSet:Z

    return-void
.end method

.method private sendConnectionFailureIfAllowed(Ljava/lang/String;ILandroid/net/wifi/WifiNetworkSpecifier;I)V
    .registers 9

    .line 2261
    iget-object p2, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mLocalOnlyStatusListenerPerApp:Ljava/util/HashMap;

    .line 2262
    invoke-virtual {p2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/os/RemoteCallbackList;

    if-eqz p2, :cond_51

    .line 2263
    invoke-virtual {p2}, Landroid/os/RemoteCallbackList;->getRegisteredCallbackCount()I

    move-result v0

    if-nez v0, :cond_11

    goto :goto_51

    .line 2267
    :cond_11
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mVerboseLoggingEnabled:Z

    const-string v0, "WifiNetworkFactory"

    if-eqz p0, :cond_28

    .line 2268
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "Sending connection failure event to "

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 2270
    :cond_28
    invoke-virtual {p2}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result p0

    const/4 p1, 0x0

    :goto_2d
    if-ge p1, p0, :cond_4e

    .line 2273
    :try_start_2f
    invoke-virtual {p2, p1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/ILocalOnlyConnectionStatusListener;

    invoke-interface {v1, p3, p4}, Landroid/net/wifi/ILocalOnlyConnectionStatusListener;->onConnectionStatus(Landroid/net/wifi/WifiNetworkSpecifier;I)V
    :try_end_38
    .catch Landroid/os/RemoteException; {:try_start_2f .. :try_end_38} :catch_39

    goto :goto_4b

    :catch_39
    move-exception v1

    .line 2276
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "sendNetworkCallback: remote exception -- "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_4b
    add-int/lit8 p1, p1, 0x1

    goto :goto_2d

    .line 2279
    :cond_4e
    invoke-virtual {p2}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    :cond_51
    :goto_51
    return-void
.end method

.method private sendNetworkRequestMatchCallbacksForActiveRequest(Ljava/util/Collection;)V
    .registers 7

    .line 1719
    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 1720
    :cond_7
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mRegisteredCallbacks:Landroid/os/RemoteCallbackList;

    const-string v1, "WifiNetworkFactory"

    if-eqz v0, :cond_3b

    .line 1721
    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->getRegisteredCallbackCount()I

    move-result v0

    if-nez v0, :cond_14

    goto :goto_3b

    .line 1726
    :cond_14
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mRegisteredCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    const/4 v2, 0x0

    .line 1735
    :goto_1b
    iget-object v3, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mRegisteredCallbacks:Landroid/os/RemoteCallbackList;

    if-ge v2, v0, :cond_37

    .line 1729
    :try_start_1f
    invoke-virtual {v3, v2}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v3

    check-cast v3, Landroid/net/wifi/INetworkRequestMatchCallback;

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-interface {v3, v4}, Landroid/net/wifi/INetworkRequestMatchCallback;->onMatch(Ljava/util/List;)V
    :try_end_2d
    .catch Landroid/os/RemoteException; {:try_start_1f .. :try_end_2d} :catch_2e

    goto :goto_34

    :catch_2e
    move-exception v3

    .line 1732
    const-string v4, "Unable to invoke network request match callback "

    invoke-static {v1, v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_34
    add-int/lit8 v2, v2, 0x1

    goto :goto_1b

    .line 1735
    :cond_37
    invoke-virtual {v3}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    return-void

    .line 1722
    :cond_3b
    :goto_3b
    const-string p0, "No callback registered for sending network request matches. Ignoring..."

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private setupForActiveRequest()V
    .registers 2

    .line 1418
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequest:Landroid/net/NetworkRequest;

    if-eqz v0, :cond_7

    .line 1419
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNetworkFactory;->cleanupActiveRequest()V

    :cond_7
    return-void
.end method

.method private setupForConnectedRequest(Z)V
    .registers 8

    .line 1452
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mRegisteredCallbacks:Landroid/os/RemoteCallbackList;

    const/4 v1, 0x0

    if-eqz v0, :cond_28

    .line 1453
    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    move v2, v1

    .line 1462
    :goto_a
    iget-object v3, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mRegisteredCallbacks:Landroid/os/RemoteCallbackList;

    if-ge v2, v0, :cond_25

    .line 1456
    :try_start_e
    invoke-virtual {v3, v2}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v3

    check-cast v3, Landroid/net/wifi/INetworkRequestMatchCallback;

    iget-object v4, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mUserSelectedNetwork:Landroid/net/wifi/WifiConfiguration;

    invoke-interface {v3, v4}, Landroid/net/wifi/INetworkRequestMatchCallback;->onUserSelectionConnectSuccess(Landroid/net/wifi/WifiConfiguration;)V
    :try_end_19
    .catch Landroid/os/RemoteException; {:try_start_e .. :try_end_19} :catch_1a

    goto :goto_22

    :catch_1a
    move-exception v3

    .line 1459
    const-string v4, "WifiNetworkFactory"

    const-string v5, "Unable to invoke network request connect failure callback "

    invoke-static {v4, v5, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_22
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    .line 1462
    :cond_25
    invoke-virtual {v3}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    :cond_28
    if-eqz p1, :cond_39

    .line 1465
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequest:Landroid/net/NetworkRequest;

    iput-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mConnectedSpecificNetworkRequest:Landroid/net/NetworkRequest;

    .line 1466
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequestSpecifier:Landroid/net/wifi/WifiNetworkSpecifier;

    iput-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mConnectedSpecificNetworkRequestSpecifier:Landroid/net/wifi/WifiNetworkSpecifier;

    .line 1467
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mConnectedUids:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 1468
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mDisconnectionCallbackTriggered:Z

    .line 1471
    :cond_39
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mConnectedUids:Ljava/util/Set;

    iget-object v2, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequest:Landroid/net/NetworkRequest;

    invoke-virtual {v2}, Landroid/net/NetworkRequest;->getRequestorUid()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const/4 v0, 0x0

    .line 1472
    iput-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequest:Landroid/net/NetworkRequest;

    .line 1473
    iput-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequestSpecifier:Landroid/net/wifi/WifiNetworkSpecifier;

    .line 1474
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mSkipUserDialogue:Z

    .line 1475
    iput-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveMatchedScanResults:Ljava/util/Map;

    .line 1476
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mPendingConnectionSuccess:Z

    if-nez p1, :cond_5b

    .line 1478
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mClientModeManager:Lcom/android/server/wifi/ClientModeManager;

    invoke-interface {p0}, Lcom/android/server/wifi/ClientMode;->updateCapabilities()V

    return-void

    .line 1482
    :cond_5b
    iget-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {p1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mConnectionStartTimeMillis:J

    .line 1483
    iget-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mClientModeManagerRole:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    sget-object v0, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_PRIMARY:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    .line 1486
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    if-ne p1, v0, :cond_6f

    .line 1484
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiMetrics;->incrementNetworkRequestApiNumConnectSuccessOnPrimaryIface()V

    goto :goto_7e

    .line 1486
    :cond_6f
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiMetrics;->incrementNetworkRequestApiNumConnectSuccessOnSecondaryIface()V

    .line 1489
    new-instance p1, Lcom/android/server/wifi/WifiNetworkFactory$CmiListener;

    invoke-direct {p1, p0}, Lcom/android/server/wifi/WifiNetworkFactory$CmiListener;-><init>(Lcom/android/server/wifi/WifiNetworkFactory;)V

    iput-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mCmiListener:Lcom/android/server/wifi/WifiNetworkFactory$CmiListener;

    .line 1490
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mClientModeImplMonitor:Lcom/android/server/wifi/ClientModeImplMonitor;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ClientModeImplMonitor;->registerListener(Lcom/android/server/wifi/ClientModeImplListener;)V

    :goto_7e
    return-void
.end method

.method private startPeriodicScans()V
    .registers 11

    .line 1594
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequestSpecifier:Landroid/net/wifi/WifiNetworkSpecifier;

    if-nez v0, :cond_c

    .line 1595
    const-string p0, "WifiNetworkFactory"

    const-string v0, "Periodic scan triggered when there is no active network request. Ignoring..."

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1600
    :cond_c
    iget-object v1, v0, Landroid/net/wifi/WifiNetworkSpecifier;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    .line 1601
    iget-boolean v1, v1, Landroid/net/wifi/WifiConfiguration;->hiddenSSID:Z

    if-eqz v1, :cond_2f

    .line 1603
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mScanSettings:Landroid/net/wifi/WifiScanner$ScanSettings;

    iget-object v1, v1, Landroid/net/wifi/WifiScanner$ScanSettings;->hiddenNetworks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 1604
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mScanSettings:Landroid/net/wifi/WifiScanner$ScanSettings;

    iget-object v1, v1, Landroid/net/wifi/WifiScanner$ScanSettings;->hiddenNetworks:Ljava/util/List;

    new-instance v2, Landroid/net/wifi/WifiScanner$ScanSettings$HiddenNetwork;

    iget-object v3, v0, Landroid/net/wifi/WifiNetworkSpecifier;->ssidPatternMatcher:Landroid/os/PatternMatcher;

    .line 1605
    invoke-virtual {v3}, Landroid/os/PatternMatcher;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/android/server/wifi/util/NativeUtil;->addEnclosingQuotes(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/net/wifi/WifiScanner$ScanSettings$HiddenNetwork;-><init>(Ljava/lang/String;)V

    .line 1604
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1607
    :cond_2f
    invoke-virtual {v0}, Landroid/net/wifi/WifiNetworkSpecifier;->getPreferredChannelFrequenciesMhz()[I

    move-result-object v0

    .line 1608
    array-length v1, v0

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-lez v1, :cond_5d

    .line 1610
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mScanSettings:Landroid/net/wifi/WifiScanner$ScanSettings;

    array-length v4, v0

    new-array v4, v4, [Landroid/net/wifi/WifiScanner$ChannelSpec;

    iput-object v4, v1, Landroid/net/wifi/WifiScanner$ScanSettings;->channels:[Landroid/net/wifi/WifiScanner$ChannelSpec;

    .line 1611
    array-length v1, v0

    move v4, v3

    move v5, v4

    :goto_42
    if-ge v4, v1, :cond_57

    aget v6, v0, v4

    .line 1612
    iget-object v7, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mScanSettings:Landroid/net/wifi/WifiScanner$ScanSettings;

    iget-object v7, v7, Landroid/net/wifi/WifiScanner$ScanSettings;->channels:[Landroid/net/wifi/WifiScanner$ChannelSpec;

    add-int/lit8 v8, v5, 0x1

    new-instance v9, Landroid/net/wifi/WifiScanner$ChannelSpec;

    invoke-direct {v9, v6}, Landroid/net/wifi/WifiScanner$ChannelSpec;-><init>(I)V

    aput-object v9, v7, v5

    add-int/lit8 v4, v4, 0x1

    move v5, v8

    goto :goto_42

    .line 1614
    :cond_57
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mScanSettings:Landroid/net/wifi/WifiScanner$ScanSettings;

    iput v3, v0, Landroid/net/wifi/WifiScanner$ScanSettings;->band:I

    .line 1615
    iput-boolean v2, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mShouldTriggerScanImmediately:Z

    .line 1617
    :cond_5d
    iput-boolean v2, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mIsPeriodicScanEnabled:Z

    .line 1618
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNetworkFactory;->startScan()V

    .line 1620
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mScanSettings:Landroid/net/wifi/WifiScanner$ScanSettings;

    new-array v0, v3, [Landroid/net/wifi/WifiScanner$ChannelSpec;

    iput-object v0, p0, Landroid/net/wifi/WifiScanner$ScanSettings;->channels:[Landroid/net/wifi/WifiScanner$ChannelSpec;

    const/16 v0, 0x1f

    .line 1621
    iput v0, p0, Landroid/net/wifi/WifiScanner$ScanSettings;->band:I

    return-void
.end method

.method private startScan()V
    .registers 6

    .line 1659
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequestSpecifier:Landroid/net/wifi/WifiNetworkSpecifier;

    const-string v1, "WifiNetworkFactory"

    if-nez v0, :cond_c

    .line 1660
    const-string p0, "Scan triggered when there is no active network request. Ignoring..."

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1663
    :cond_c
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mIsPeriodicScanEnabled:Z

    if-nez v0, :cond_16

    .line 1664
    const-string p0, "Scan triggered after user selected network. Ignoring..."

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1667
    :cond_16
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_2d

    .line 1668
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Starting the next scan for "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequestSpecifier:Landroid/net/wifi/WifiNetworkSpecifier;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1670
    :cond_2d
    iget v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mUserApprovedScanRetryCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mUserApprovedScanRetryCount:I

    .line 1672
    new-instance v0, Landroid/os/WorkSource;

    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequest:Landroid/net/NetworkRequest;

    invoke-virtual {v1}, Landroid/net/NetworkRequest;->getRequestorUid()I

    move-result v1

    invoke-direct {v0, v1}, Landroid/os/WorkSource;-><init>(I)V

    .line 1673
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mWifiScanner:Landroid/net/wifi/WifiScanner;

    new-instance v2, Landroid/net/wifi/WifiScanner$ScanSettings;

    iget-object v3, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mScanSettings:Landroid/net/wifi/WifiScanner$ScanSettings;

    invoke-direct {v2, v3}, Landroid/net/wifi/WifiScanner$ScanSettings;-><init>(Landroid/net/wifi/WifiScanner$ScanSettings;)V

    new-instance v3, Lcom/android/wifi/x/com/android/modules/utils/HandlerExecutor;

    iget-object v4, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mHandler:Landroid/os/Handler;

    invoke-direct {v3, v4}, Lcom/android/wifi/x/com/android/modules/utils/HandlerExecutor;-><init>(Landroid/os/Handler;)V

    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mScanListener:Lcom/android/server/wifi/WifiNetworkFactory$NetworkFactoryScanListener;

    invoke-virtual {v1, v2, v3, p0, v0}, Landroid/net/wifi/WifiScanner;->startScan(Landroid/net/wifi/WifiScanner$ScanSettings;Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiScanner$ScanListener;Landroid/os/WorkSource;)V

    return-void
.end method

.method private startUi()V
    .registers 4

    .line 1764
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 1765
    const-string v1, "com.android.settings.wifi.action.NETWORK_REQUEST"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 1766
    const-string v1, "android.intent.category.DEFAULT"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v1, 0x10400000

    .line 1767
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 1768
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequest:Landroid/net/NetworkRequest;

    .line 1769
    invoke-virtual {v1}, Landroid/net/NetworkRequest;->getRequestorPackageName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequest:Landroid/net/NetworkRequest;

    .line 1770
    invoke-virtual {v2}, Landroid/net/NetworkRequest;->getRequestorUid()I

    move-result v2

    .line 1769
    invoke-direct {p0, v1, v2}, Lcom/android/server/wifi/WifiNetworkFactory;->getAppName(Ljava/lang/String;I)Ljava/lang/CharSequence;

    move-result-object v1

    .line 1768
    const-string v2, "com.android.settings.wifi.extra.APP_NAME"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/CharSequence;)Landroid/content/Intent;

    .line 1771
    const-string v1, "com.android.settings.wifi.extra.REQUEST_IS_FOR_SINGLE_NETWORK"

    .line 1772
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNetworkFactory;->isActiveRequestForSingleNetwork()Z

    move-result v2

    .line 1771
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 1773
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mContext:Landroid/net/wifi/WifiContext;

    sget-object v1, Landroid/os/UserHandle;->CURRENT:Landroid/os/UserHandle;

    invoke-virtual {p0, v0, v1}, Landroid/net/wifi/WifiContext;->startActivityAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    return-void
.end method

.method private teardownForActiveRequest()V
    .registers 3

    .line 1439
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mPendingConnectionSuccess:Z

    if-eqz v0, :cond_10

    .line 1440
    const-string v0, "WifiNetworkFactory"

    const-string v1, "Disconnecting from network on reset"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1441
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mUserSelectedNetwork:Landroid/net/wifi/WifiConfiguration;

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiNetworkFactory;->removeNetworkFromWifiConfigManager(Landroid/net/wifi/WifiConfiguration;)V

    .line 1443
    :cond_10
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNetworkFactory;->cleanupActiveRequest()V

    .line 1445
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mConnectedSpecificNetworkRequest:Landroid/net/NetworkRequest;

    if-nez v0, :cond_1a

    .line 1446
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNetworkFactory;->removeClientModeManagerIfNecessary()V

    :cond_1a
    return-void
.end method

.method private triggerConnectIfUserApprovedMatchFound(Z[Landroid/net/wifi/ScanResult;)Z
    .registers 9

    .line 1969
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequestSpecifier:Landroid/net/wifi/WifiNetworkSpecifier;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 1970
    :cond_6
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNetworkFactory;->isActiveRequestForSingleAccessPoint()Z

    move-result v0

    .line 1971
    const-string v2, "WifiNetworkFactory"

    if-nez v0, :cond_1a

    invoke-direct {p0}, Lcom/android/server/wifi/WifiNetworkFactory;->isActiveRequestForSingleNetwork()Z

    move-result v3

    if-nez v3, :cond_1a

    .line 1972
    const-string p0, "ActiveRequest not for single access point or network."

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 1976
    :cond_1a
    iget-object v3, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequestSpecifier:Landroid/net/wifi/WifiNetworkSpecifier;

    iget-object v3, v3, Landroid/net/wifi/WifiNetworkSpecifier;->ssidPatternMatcher:Landroid/os/PatternMatcher;

    invoke-virtual {v3}, Landroid/os/PatternMatcher;->getPath()Ljava/lang/String;

    move-result-object v3

    .line 1977
    iget-object v4, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequestSpecifier:Landroid/net/wifi/WifiNetworkSpecifier;

    iget-object v4, v4, Landroid/net/wifi/WifiNetworkSpecifier;->bssidPatternMatcher:Landroid/util/Pair;

    iget-object v4, v4, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v4, Landroid/net/MacAddress;

    .line 1978
    iget-object v5, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequestSpecifier:Landroid/net/wifi/WifiNetworkSpecifier;

    iget-object v5, v5, Landroid/net/wifi/WifiNetworkSpecifier;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    .line 1979
    invoke-static {v5}, Lcom/android/server/wifi/ScanResultMatchInfo;->fromWifiConfiguration(Landroid/net/wifi/WifiConfiguration;)Lcom/android/server/wifi/ScanResultMatchInfo;

    move-result-object v5

    .line 1981
    invoke-virtual {v5}, Lcom/android/server/wifi/ScanResultMatchInfo;->getFirstAvailableSecurityParams()Landroid/net/wifi/SecurityParams;

    move-result-object v5

    if-nez v5, :cond_39

    return v1

    .line 1983
    :cond_39
    invoke-virtual {v5}, Landroid/net/wifi/SecurityParams;->getSecurityType()I

    move-result v5

    .line 1985
    invoke-direct {p0, v3, v4, v5, p1}, Lcom/android/server/wifi/WifiNetworkFactory;->isAccessPointApprovedForActiveRequest(Ljava/lang/String;Landroid/net/MacAddress;IZ)Z

    move-result p1

    if-eqz p1, :cond_aa

    iget-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 1987
    invoke-static {v3}, Landroid/net/wifi/util/ScanResultUtil;->createQuotedSsid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 1986
    invoke-virtual {p1, v5}, Lcom/android/server/wifi/WifiConfigManager;->isNetworkTemporarilyDisabledByUser(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_50

    goto :goto_aa

    .line 1994
    :cond_50
    invoke-direct {p0, p2}, Lcom/android/server/wifi/WifiNetworkFactory;->getNetworksMatchingActiveNetworkRequest([Landroid/net/wifi/ScanResult;)Ljava/util/List;

    move-result-object p1

    const/4 p2, 0x1

    if-eqz v0, :cond_a2

    .line 1995
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_a2

    .line 1996
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Approved access point found in matching scan results. Triggering connect "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1999
    iget-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequestSpecifier:Landroid/net/wifi/WifiNetworkSpecifier;

    iget-object p1, p1, Landroid/net/wifi/WifiNetworkSpecifier;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    .line 2000
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "\""

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 2001
    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Landroid/net/wifi/WifiConfiguration;->BSSID:Ljava/lang/String;

    .line 2002
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequestSpecifier:Landroid/net/wifi/WifiNetworkSpecifier;

    .line 2003
    invoke-virtual {v0}, Landroid/net/wifi/WifiNetworkSpecifier;->isPreferSecondarySta()Z

    move-result v0

    .line 2002
    invoke-direct {p0, p1, v1, v0}, Lcom/android/server/wifi/WifiNetworkFactory;->handleConnectToNetworkUserSelectionInternal(Landroid/net/wifi/WifiConfiguration;ZZ)V

    .line 2004
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiMetrics;->incrementNetworkRequestApiNumUserApprovalBypass()V

    return p2

    .line 2009
    :cond_a2
    const-string p1, "Approved network found. Allowing user dialogue to get bypassed."

    invoke-static {v2, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 2010
    iput-boolean p2, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mSkipUserDialogue:Z

    return v1

    .line 1988
    :cond_aa
    :goto_aa
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_b3

    .line 1989
    const-string p0, "No approved access point found"

    invoke-static {v2, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_b3
    return v1
.end method


# virtual methods
.method public acceptRequest(Landroid/net/NetworkRequest;)Z
    .registers 9

    .line 787
    invoke-virtual {p1}, Landroid/net/NetworkRequest;->getNetworkSpecifier()Landroid/net/NetworkSpecifier;

    move-result-object v0

    .line 788
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 789
    invoke-virtual {p1}, Landroid/net/NetworkRequest;->getRequestorUid()I

    move-result v2

    .line 788
    invoke-virtual {v1, v2}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkSettingsPermission(I)Z

    move-result v1

    const/4 v2, 0x1

    .line 790
    const-string v3, "WifiNetworkFactory"

    if-nez v0, :cond_15

    goto/16 :goto_116

    .line 794
    :cond_15
    instance-of v4, v0, Landroid/net/wifi/WifiNetworkSpecifier;

    const-string v5, ". Rejecting"

    const/4 v6, 0x0

    if-nez v4, :cond_31

    .line 795
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Unsupported network specifier: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v6

    .line 799
    :cond_31
    iget-object v4, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mMultiInternetManager:Lcom/android/server/wifi/MultiInternetManager;

    invoke-virtual {v4}, Lcom/android/server/wifi/MultiInternetManager;->isStaConcurrencyForMultiInternetEnabled()Z

    move-result v4

    if-eqz v4, :cond_40

    .line 800
    invoke-static {p1, v1}, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory;->isWifiMultiInternetRequest(Landroid/net/NetworkRequest;Z)Z

    move-result v1

    if-eqz v1, :cond_40

    return v6

    .line 805
    :cond_40
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiNetworkFactory;->isRequestWithWifiNetworkSpecifierValid(Landroid/net/NetworkRequest;)Z

    move-result v1

    if-nez v1, :cond_5e

    .line 806
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid network specifier: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 807
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/net/NetworkFactory;->releaseRequestAsUnfulfillableByAnyFactory(Landroid/net/NetworkRequest;)V

    return v6

    .line 810
    :cond_5e
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v0}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isGuestUser()Z

    move-result v0

    if-eqz v0, :cond_6f

    .line 811
    const-string v0, "network specifier from guest user, reject"

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 812
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/net/NetworkFactory;->releaseRequestAsUnfulfillableByAnyFactory(Landroid/net/NetworkRequest;)V

    return v6

    .line 815
    :cond_6f
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequest:Landroid/net/NetworkRequest;

    invoke-static {v0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12c

    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mConnectedSpecificNetworkRequest:Landroid/net/NetworkRequest;

    .line 816
    invoke-static {v0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_81

    goto/16 :goto_12c

    .line 821
    :cond_81
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 822
    invoke-virtual {p1}, Landroid/net/NetworkRequest;->getRequestorUid()I

    move-result v1

    .line 821
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkSettingsPermission(I)Z

    move-result v0

    if-nez v0, :cond_b4

    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mContext:Landroid/net/wifi/WifiContext;

    .line 824
    invoke-virtual {p1}, Landroid/net/NetworkRequest;->getRequestorPackageName()Ljava/lang/String;

    move-result-object v4

    .line 823
    invoke-virtual {v0, v1, v4}, Lcom/android/server/wifi/FrameworkFacade;->isRequestFromForegroundAppOrService(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_b4

    .line 825
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Request not from foreground app or service. Rejecting request from "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 826
    invoke-virtual {p1}, Landroid/net/NetworkRequest;->getRequestorPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 825
    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 827
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/net/NetworkFactory;->releaseRequestAsUnfulfillableByAnyFactory(Landroid/net/NetworkRequest;)V

    return v6

    .line 832
    :cond_b4
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequest:Landroid/net/NetworkRequest;

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/WifiNetworkFactory;->canNewRequestOverrideExistingRequest(Landroid/net/NetworkRequest;Landroid/net/NetworkRequest;)Z

    move-result v0

    if-nez v0, :cond_d5

    .line 834
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Request cannot override active request. Rejecting request from "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 835
    invoke-virtual {p1}, Landroid/net/NetworkRequest;->getRequestorPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 834
    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 836
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/net/NetworkFactory;->releaseRequestAsUnfulfillableByAnyFactory(Landroid/net/NetworkRequest;)V

    return v6

    .line 841
    :cond_d5
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mConnectedSpecificNetworkRequest:Landroid/net/NetworkRequest;

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/WifiNetworkFactory;->canNewRequestOverrideExistingRequest(Landroid/net/NetworkRequest;Landroid/net/NetworkRequest;)Z

    move-result v0

    if-nez v0, :cond_f6

    .line 843
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Request cannot override connected request. Rejecting request from "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 844
    invoke-virtual {p1}, Landroid/net/NetworkRequest;->getRequestorPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 843
    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 845
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/net/NetworkFactory;->releaseRequestAsUnfulfillableByAnyFactory(Landroid/net/NetworkRequest;)V

    return v6

    .line 848
    :cond_f6
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_116

    .line 850
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mContext:Landroid/net/wifi/WifiContext;

    .line 851
    invoke-virtual {p1}, Landroid/net/NetworkRequest;->getRequestorPackageName()Ljava/lang/String;

    move-result-object v4

    .line 850
    invoke-virtual {v0, v1, v4}, Lcom/android/server/wifi/FrameworkFacade;->isRequestFromForegroundApp(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_10b

    .line 852
    const-string v0, "app"

    goto :goto_10d

    :cond_10b
    const-string v0, "service"

    :goto_10d
    const-string v1, "Accepted network request with specifier from fg "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 849
    invoke-static {v3, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 855
    :cond_116
    :goto_116
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_12b

    .line 856
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Accepted network request "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_12b
    return v2

    .line 817
    :cond_12c
    :goto_12c
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "acceptRequest: Already processing the request "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2
.end method

.method public addCallback(Landroid/net/wifi/INetworkRequestMatchCallback;)V
    .registers 5

    .line 665
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequest:Landroid/net/NetworkRequest;

    const-string v1, "WifiNetworkFactory"

    if-nez v0, :cond_22

    .line 666
    const-string p0, "No valid network request. Ignoring callback registration"

    invoke-static {v1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 668
    :try_start_b
    invoke-interface {p1}, Landroid/net/wifi/INetworkRequestMatchCallback;->onAbort()V
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_e} :catch_f

    return-void

    :catch_f
    move-exception p0

    .line 670
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Unable to invoke network request abort callback "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void

    .line 674
    :cond_22
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mRegisteredCallbacks:Landroid/os/RemoteCallbackList;

    if-nez v0, :cond_2d

    .line 675
    new-instance v0, Landroid/os/RemoteCallbackList;

    invoke-direct {v0}, Landroid/os/RemoteCallbackList;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mRegisteredCallbacks:Landroid/os/RemoteCallbackList;

    .line 677
    :cond_2d
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mRegisteredCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0, p1}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z

    move-result v0

    if-nez v0, :cond_3b

    .line 678
    const-string p0, "Failed to add callback"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 681
    :cond_3b
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_56

    .line 682
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Adding callback. Num callbacks: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mRegisteredCallbacks:Landroid/os/RemoteCallbackList;

    .line 683
    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->getRegisteredCallbackCount()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 682
    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 687
    :cond_56
    :try_start_56
    new-instance v0, Lcom/android/server/wifi/WifiNetworkFactory$NetworkFactoryUserSelectionCallback;

    iget-object v2, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequest:Landroid/net/NetworkRequest;

    invoke-direct {v0, p0, v2}, Lcom/android/server/wifi/WifiNetworkFactory$NetworkFactoryUserSelectionCallback;-><init>(Lcom/android/server/wifi/WifiNetworkFactory;Landroid/net/NetworkRequest;)V

    invoke-interface {p1, v0}, Landroid/net/wifi/INetworkRequestMatchCallback;->onUserSelectionCallbackRegistration(Landroid/net/wifi/INetworkRequestUserSelectionCallback;)V
    :try_end_60
    .catch Landroid/os/RemoteException; {:try_start_56 .. :try_end_60} :catch_6c

    .line 696
    iget-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveMatchedScanResults:Ljava/util/Map;

    if-eqz p1, :cond_6b

    .line 698
    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    .line 697
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkFactory;->sendNetworkRequestMatchCallbacksForActiveRequest(Ljava/util/Collection;)V

    :cond_6b
    return-void

    :catch_6c
    move-exception p0

    .line 690
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Unable to invoke user selection registration callback "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public addLocalOnlyConnectionStatusListener(Landroid/net/wifi/ILocalOnlyConnectionStatusListener;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 2125
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mLocalOnlyStatusListenerPerApp:Ljava/util/HashMap;

    .line 2126
    invoke-virtual {v0, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/RemoteCallbackList;

    if-nez v0, :cond_f

    .line 2128
    new-instance v0, Landroid/os/RemoteCallbackList;

    invoke-direct {v0}, Landroid/os/RemoteCallbackList;-><init>()V

    .line 2130
    :cond_f
    invoke-virtual {v0, p1}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z

    .line 2131
    iget-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mLocalOnlyStatusListenerPerApp:Ljava/util/HashMap;

    invoke-virtual {p1, p2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2132
    iget-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mFeatureIdPerApp:Ljava/util/HashMap;

    invoke-virtual {p1, p2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_24

    .line 2133
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mFeatureIdPerApp:Ljava/util/HashMap;

    invoke-virtual {p0, p2, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_24
    return-void
.end method

.method public addLocalOnlyDisconnectionStatusListener(Landroid/net/wifi/ILocalOnlyDisconnectionStatusListener;Ljava/lang/String;)V
    .registers 4

    .line 2233
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mLocalOnlyDisconnectionStatusListenerPerApp:Ljava/util/HashMap;

    .line 2234
    invoke-virtual {v0, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/RemoteCallbackList;

    if-nez v0, :cond_f

    .line 2236
    new-instance v0, Landroid/os/RemoteCallbackList;

    invoke-direct {v0}, Landroid/os/RemoteCallbackList;-><init>()V

    .line 2238
    :cond_f
    invoke-virtual {v0, p1}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z

    .line 2239
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mLocalOnlyDisconnectionStatusListenerPerApp:Ljava/util/HashMap;

    invoke-virtual {p0, p2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public clear()V
    .registers 3

    .line 2306
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mUserApprovedAccessPointMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    const/4 v0, 0x0

    .line 2307
    iput-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mApprovedApp:Ljava/lang/String;

    .line 2309
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mLocalOnlyStatusListenerPerApp:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_12
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_22

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/RemoteCallbackList;

    .line 2310
    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->kill()V

    goto :goto_12

    .line 2312
    :cond_22
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mLocalOnlyStatusListenerPerApp:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 2313
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mFeatureIdPerApp:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 2314
    const-string v0, "WifiNetworkFactory"

    const-string v1, "Cleared all internal state"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2315
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNetworkFactory;->saveToStore()V

    return-void
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 4

    .line 1006
    invoke-super {p0, p1, p2, p3}, Lcom/android/wifi/x/android/net/NetworkFactory;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 1007
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "WifiNetworkFactory: mGenericConnectionReqCount "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p3, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mGenericConnectionReqCount:I

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1008
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "WifiNetworkFactory: mActiveSpecificNetworkRequest "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequest:Landroid/net/NetworkRequest;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1009
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "WifiNetworkFactory: mUserApprovedAccessPointMap "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mUserApprovedAccessPointMap:Ljava/util/Map;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1010
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "WifiNetworkFactory: mLocalOnlyDisconnectionStatusListenerPerApp "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mLocalOnlyDisconnectionStatusListenerPerApp:Ljava/util/HashMap;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method public enableVerboseLogging(Z)V
    .registers 2

    .line 658
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mVerboseLoggingEnabled:Z

    return-void
.end method

.method public getSpecificNetworkRequestUidAndPackageName(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)Landroid/util/Pair;
    .registers 6

    const/4 v0, -0x1

    .line 1037
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 1031
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mUserSelectedNetwork:Landroid/net/wifi/WifiConfiguration;

    const-string v2, ""

    if-eqz v1, :cond_70

    if-nez p1, :cond_e

    goto :goto_70

    .line 1034
    :cond_e
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiNetworkFactory;->isUserSelectedNetwork(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_39

    .line 1035
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "Connected to unknown network "

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ":"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ". Ignoring..."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiNetworkFactory"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1037
    invoke-static {v0, v2}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p0

    return-object p0

    .line 1039
    :cond_39
    iget-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mConnectedSpecificNetworkRequestSpecifier:Landroid/net/wifi/WifiNetworkSpecifier;

    if-eqz p1, :cond_52

    .line 1040
    iget-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mConnectedSpecificNetworkRequest:Landroid/net/NetworkRequest;

    invoke-virtual {p1}, Landroid/net/NetworkRequest;->getRequestorUid()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mConnectedSpecificNetworkRequest:Landroid/net/NetworkRequest;

    .line 1041
    invoke-virtual {p0}, Landroid/net/NetworkRequest;->getRequestorPackageName()Ljava/lang/String;

    move-result-object p0

    .line 1040
    invoke-static {p1, p0}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p0

    return-object p0

    .line 1043
    :cond_52
    iget-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequestSpecifier:Landroid/net/wifi/WifiNetworkSpecifier;

    if-eqz p1, :cond_6b

    .line 1044
    iget-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequest:Landroid/net/NetworkRequest;

    invoke-virtual {p1}, Landroid/net/NetworkRequest;->getRequestorUid()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequest:Landroid/net/NetworkRequest;

    .line 1045
    invoke-virtual {p0}, Landroid/net/NetworkRequest;->getRequestorPackageName()Ljava/lang/String;

    move-result-object p0

    .line 1044
    invoke-static {p1, p0}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p0

    return-object p0

    .line 1047
    :cond_6b
    invoke-static {v0, v2}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p0

    return-object p0

    .line 1032
    :cond_70
    :goto_70
    invoke-static {v0, v2}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p0

    return-object p0
.end method

.method public getSpecificNetworkRequestUids(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)Ljava/util/Set;
    .registers 4

    .line 1059
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mUserSelectedNetwork:Landroid/net/wifi/WifiConfiguration;

    if-eqz v0, :cond_4d

    if-nez p1, :cond_7

    goto :goto_4d

    .line 1062
    :cond_7
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiNetworkFactory;->isUserSelectedNetwork(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_30

    .line 1063
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Connected to unknown network "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ":"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ". Ignoring..."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiNetworkFactory"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1065
    sget-object p0, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    return-object p0

    .line 1067
    :cond_30
    iget-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mConnectedSpecificNetworkRequestSpecifier:Landroid/net/wifi/WifiNetworkSpecifier;

    if-eqz p1, :cond_37

    .line 1068
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mConnectedUids:Ljava/util/Set;

    return-object p0

    .line 1070
    :cond_37
    iget-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequestSpecifier:Landroid/net/wifi/WifiNetworkSpecifier;

    if-eqz p1, :cond_4a

    .line 1071
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequest:Landroid/net/NetworkRequest;

    invoke-virtual {p0}, Landroid/net/NetworkRequest;->getRequestorUid()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Set;->of(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object p0

    return-object p0

    .line 1073
    :cond_4a
    sget-object p0, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    return-object p0

    .line 1060
    :cond_4d
    :goto_4d
    sget-object p0, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    return-object p0
.end method

.method public handleConnectionAttemptEnded(ILandroid/net/wifi/WifiConfiguration;Ljava/lang/String;I)V
    .registers 6

    const/4 v0, 0x1

    if-ne p1, v0, :cond_7

    .line 1275
    invoke-direct {p0, p2, p3}, Lcom/android/server/wifi/WifiNetworkFactory;->handleNetworkConnectionSuccess(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)V

    return-void

    .line 1277
    :cond_7
    invoke-direct {p0, p2, p3, p1, p4}, Lcom/android/server/wifi/WifiNetworkFactory;->handleNetworkConnectionFailure(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;II)V

    return-void
.end method

.method public hasConnectionRequests()Z
    .registers 2

    .line 1018
    iget v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mGenericConnectionReqCount:I

    if-gtz v0, :cond_f

    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequest:Landroid/net/NetworkRequest;

    if-nez v0, :cond_f

    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mConnectedSpecificNetworkRequest:Landroid/net/NetworkRequest;

    if-eqz p0, :cond_d

    goto :goto_f

    :cond_d
    const/4 p0, 0x0

    return p0

    :cond_f
    :goto_f
    const/4 p0, 0x1

    return p0
.end method

.method public hasUserApprovedApp(Ljava/lang/String;)Z
    .registers 2

    .line 2102
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mApprovedApp:Ljava/lang/String;

    invoke-static {p1, p0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    return p0
.end method

.method public isConnectedToConfig(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 3

    if-eqz p1, :cond_26

    .line 2160
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mConnectedSpecificNetworkRequest:Landroid/net/NetworkRequest;

    if-eqz v0, :cond_26

    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mConnectedSpecificNetworkRequestSpecifier:Landroid/net/wifi/WifiNetworkSpecifier;

    if-eqz v0, :cond_26

    iget-object v0, v0, Landroid/net/wifi/WifiNetworkSpecifier;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    if-eqz v0, :cond_26

    iget-boolean v0, p1, Landroid/net/wifi/WifiConfiguration;->fromWifiNetworkSpecifier:Z

    if-eqz v0, :cond_26

    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mUserSelectedNetwork:Landroid/net/wifi/WifiConfiguration;

    if-nez v0, :cond_17

    goto :goto_26

    .line 2168
    :cond_17
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object p1

    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mUserSelectedNetwork:Landroid/net/wifi/WifiConfiguration;

    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_26
    :goto_26
    const/4 p0, 0x0

    return p0
.end method

.method isRequestWithWifiNetworkSpecifierValid(Landroid/net/NetworkRequest;)Z
    .registers 9

    .line 737
    invoke-virtual {p1}, Landroid/net/NetworkRequest;->getNetworkSpecifier()Landroid/net/NetworkSpecifier;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiNetworkSpecifier;

    const/16 v1, 0xc

    .line 740
    invoke-virtual {p1, v1}, Landroid/net/NetworkRequest;->hasCapability(I)Z

    move-result v1

    const/4 v2, 0x0

    const-string v3, "WifiNetworkFactory"

    if-eqz v1, :cond_17

    .line 741
    const-string p0, "Request with wifi network specifier cannot contain NET_CAPABILITY_INTERNET. Rejecting"

    invoke-static {v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 745
    :cond_17
    invoke-virtual {p1}, Landroid/net/NetworkRequest;->getRequestorUid()I

    move-result v1

    const/4 v4, -0x1

    if-ne v1, v4, :cond_24

    .line 746
    const-string p0, "Request with wifi network specifier should contain valid uid. Rejecting"

    invoke-static {v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 749
    :cond_24
    invoke-virtual {p1}, Landroid/net/NetworkRequest;->getRequestorPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_34

    .line 750
    const-string p0, "Request with wifi network specifier should contain valid package name.Rejecting"

    invoke-static {v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 755
    :cond_34
    :try_start_34
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mAppOpsManager:Landroid/app/AppOpsManager;

    .line 756
    invoke-virtual {p1}, Landroid/net/NetworkRequest;->getRequestorUid()I

    move-result v5

    invoke-virtual {p1}, Landroid/net/NetworkRequest;->getRequestorPackageName()Ljava/lang/String;

    move-result-object v6

    .line 755
    invoke-virtual {v1, v5, v6}, Landroid/app/AppOpsManager;->checkPackage(ILjava/lang/String;)V
    :try_end_41
    .catch Ljava/lang/SecurityException; {:try_start_34 .. :try_end_41} :catch_9e

    .line 763
    invoke-virtual {v0}, Landroid/net/wifi/WifiNetworkSpecifier;->getBand()I

    move-result p1

    if-eq p1, v4, :cond_4d

    .line 764
    const-string p0, "Requesting specific frequency bands is not yet supported. Rejecting"

    invoke-static {v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 767
    :cond_4d
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {p0}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const p1, 0x7f05006d

    .line 768
    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    .line 767
    invoke-static {v0, p0}, Lcom/android/server/wifi/WifiConfigurationUtil;->validateNetworkSpecifier(Landroid/net/wifi/WifiNetworkSpecifier;I)Z

    move-result p0

    const-string p1, ". Rejecting "

    if-nez p0, :cond_77

    .line 769
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid wifi network specifier: "

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 772
    :cond_77
    iget-object p0, v0, Landroid/net/wifi/WifiNetworkSpecifier;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    iget-object p0, p0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    if-eqz p0, :cond_9c

    iget-object p0, v0, Landroid/net/wifi/WifiNetworkSpecifier;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    iget-object p0, p0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    .line 773
    invoke-virtual {p0}, Landroid/net/wifi/WifiEnterpriseConfig;->isTrustOnFirstUseEnabled()Z

    move-result p0

    if-eqz p0, :cond_9c

    .line 774
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid wifi network specifier with TOFU enabled: "

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_9c
    const/4 p0, 0x1

    return p0

    :catch_9e
    move-exception p0

    .line 758
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid uid/package name "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/net/NetworkRequest;->getRequestorUid()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 759
    invoke-virtual {p1}, Landroid/net/NetworkRequest;->getRequestorPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ". Rejecting"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 758
    invoke-static {v3, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v2
.end method

.method protected needNetworkFor(Landroid/net/NetworkRequest;)V
    .registers 14

    .line 869
    invoke-virtual {p1}, Landroid/net/NetworkRequest;->getNetworkSpecifier()Landroid/net/NetworkSpecifier;

    move-result-object v0

    .line 870
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 871
    invoke-virtual {p1}, Landroid/net/NetworkRequest;->getRequestorUid()I

    move-result v2

    .line 870
    invoke-virtual {v1, v2}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkSettingsPermission(I)Z

    move-result v1

    const/4 v2, 0x1

    if-nez v0, :cond_1e

    .line 874
    iget p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mGenericConnectionReqCount:I

    add-int/2addr p1, v2

    iput p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mGenericConnectionReqCount:I

    if-ne p1, v2, :cond_14c

    .line 875
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mWifiConnectivityManager:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-virtual {p0, v2}, Lcom/android/server/wifi/WifiConnectivityManager;->setTrustedConnectionAllowed(Z)V

    return-void

    .line 879
    :cond_1e
    instance-of v3, v0, Landroid/net/wifi/WifiNetworkSpecifier;

    const-string v4, "WifiNetworkFactory"

    if-nez v3, :cond_3b

    .line 880
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Unsupported network specifier: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ". Ignoring"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 884
    :cond_3b
    iget-object v3, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mMultiInternetManager:Lcom/android/server/wifi/MultiInternetManager;

    invoke-virtual {v3}, Lcom/android/server/wifi/MultiInternetManager;->isStaConcurrencyForMultiInternetEnabled()Z

    move-result v3

    if-eqz v3, :cond_4b

    .line 885
    invoke-static {p1, v1}, Lcom/android/server/wifi/MultiInternetWifiNetworkFactory;->isWifiMultiInternetRequest(Landroid/net/NetworkRequest;Z)Z

    move-result v1

    if-eqz v1, :cond_4b

    goto/16 :goto_14c

    .line 890
    :cond_4b
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiNetworkFactory;->isRequestWithWifiNetworkSpecifierValid(Landroid/net/NetworkRequest;)Z

    move-result v1

    if-nez v1, :cond_6b

    .line 891
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid network specifier: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ". Rejecting"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 892
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/net/NetworkFactory;->releaseRequestAsUnfulfillableByAnyFactory(Landroid/net/NetworkRequest;)V

    return-void

    .line 895
    :cond_6b
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isGuestUser()Z

    move-result v1

    if-eqz v1, :cond_7c

    .line 896
    const-string v0, "network specifier from guest user, reject"

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 897
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/net/NetworkFactory;->releaseRequestAsUnfulfillableByAnyFactory(Landroid/net/NetworkRequest;)V

    return-void

    .line 901
    :cond_7c
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-virtual {v1}, Lcom/android/server/wifi/ActiveModeWarden;->hasPrimaryClientModeManager()Z

    move-result v1

    if-nez v1, :cond_8d

    .line 902
    const-string v0, "Request with wifi network specifier when wifi is off.Rejecting"

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 904
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/net/NetworkFactory;->releaseRequestAsUnfulfillableByAnyFactory(Landroid/net/NetworkRequest;)V

    return-void

    .line 907
    :cond_8d
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequest:Landroid/net/NetworkRequest;

    invoke-static {v1, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_14d

    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mConnectedSpecificNetworkRequest:Landroid/net/NetworkRequest;

    .line 908
    invoke-static {v1, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9f

    goto/16 :goto_14d

    .line 913
    :cond_9f
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNetworkFactory;->retrieveWifiScanner()V

    .line 915
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNetworkFactory;->setupForActiveRequest()V

    .line 917
    iput-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequest:Landroid/net/NetworkRequest;

    .line 918
    check-cast v0, Landroid/net/wifi/WifiNetworkSpecifier;

    .line 919
    new-instance v5, Landroid/net/wifi/WifiNetworkSpecifier;

    iget-object v6, v0, Landroid/net/wifi/WifiNetworkSpecifier;->ssidPatternMatcher:Landroid/os/PatternMatcher;

    iget-object v7, v0, Landroid/net/wifi/WifiNetworkSpecifier;->bssidPatternMatcher:Landroid/util/Pair;

    .line 920
    invoke-virtual {v0}, Landroid/net/wifi/WifiNetworkSpecifier;->getBand()I

    move-result v8

    iget-object v9, v0, Landroid/net/wifi/WifiNetworkSpecifier;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    .line 921
    invoke-virtual {v0}, Landroid/net/wifi/WifiNetworkSpecifier;->getPreferredChannelFrequenciesMhz()[I

    move-result-object v10

    .line 922
    invoke-virtual {v0}, Landroid/net/wifi/WifiNetworkSpecifier;->isPreferSecondarySta()Z

    move-result v11

    invoke-direct/range {v5 .. v11}, Landroid/net/wifi/WifiNetworkSpecifier;-><init>(Landroid/os/PatternMatcher;Landroid/util/Pair;ILandroid/net/wifi/WifiConfiguration;[IZ)V

    iput-object v5, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequestSpecifier:Landroid/net/wifi/WifiNetworkSpecifier;

    const/4 p1, 0x0

    .line 923
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mSkipUserDialogue:Z

    .line 924
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiMetrics;->incrementNetworkRequestApiNumRequest()V

    .line 931
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v0}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f02003a

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_10c

    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequest:Landroid/net/NetworkRequest;

    .line 934
    invoke-virtual {v1}, Landroid/net/NetworkRequest;->getRequestorPackageName()Ljava/lang/String;

    move-result-object v1

    iget-object v3, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequest:Landroid/net/NetworkRequest;

    .line 935
    invoke-virtual {v3}, Landroid/net/NetworkRequest;->getRequestorUid()I

    move-result v3

    const/16 v5, 0x1f

    .line 933
    invoke-virtual {v0, v1, v5, v3}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isTargetSdkLessThan(Ljava/lang/String;II)Z

    move-result v0

    if-nez v0, :cond_10c

    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mClientModeManager:Lcom/android/server/wifi/ClientModeManager;

    if-nez v0, :cond_10c

    .line 937
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    new-instance v1, Landroid/os/WorkSource;

    iget-object v3, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequest:Landroid/net/NetworkRequest;

    .line 938
    invoke-virtual {v3}, Landroid/net/NetworkRequest;->getRequestorUid()I

    move-result v3

    iget-object v5, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequest:Landroid/net/NetworkRequest;

    .line 939
    invoke-virtual {v5}, Landroid/net/NetworkRequest;->getRequestorPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v1, v3, v5}, Landroid/os/WorkSource;-><init>(ILjava/lang/String;)V

    .line 937
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiNative;->isItPossibleToCreateStaIface(Landroid/os/WorkSource;)Z

    move-result v0

    xor-int/2addr v0, v2

    goto :goto_10d

    :cond_10c
    move v0, p1

    .line 942
    :goto_10d
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNetworkFactory;->getFilteredCachedScanResults()[Landroid/net/wifi/ScanResult;

    move-result-object v1

    .line 943
    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/WifiNetworkFactory;->triggerConnectIfUserApprovedMatchFound(Z[Landroid/net/wifi/ScanResult;)Z

    move-result v0

    if-nez v0, :cond_14c

    .line 948
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_132

    .line 949
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Using cached "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length v2, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " scan results"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 951
    :cond_132
    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiNetworkFactory;->handleScanResults([Landroid/net/wifi/ScanResult;)V

    .line 953
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mSkipUserDialogue:Z

    if-nez v0, :cond_147

    .line 954
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNetworkFactory;->startUi()V

    .line 955
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveMatchedScanResults:Ljava/util/Map;

    if-eqz v0, :cond_147

    .line 957
    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    .line 956
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiNetworkFactory;->sendNetworkRequestMatchCallbacksForActiveRequest(Ljava/util/Collection;)V

    .line 960
    :cond_147
    iput p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mUserApprovedScanRetryCount:I

    .line 961
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNetworkFactory;->startPeriodicScans()V

    :cond_14c
    :goto_14c
    return-void

    .line 909
    :cond_14d
    :goto_14d
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "needNetworkFor: Already processing the request "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method protected releaseNetworkFor(Landroid/net/NetworkRequest;)V
    .registers 5

    .line 968
    invoke-virtual {p1}, Landroid/net/NetworkRequest;->getNetworkSpecifier()Landroid/net/NetworkSpecifier;

    move-result-object v0

    .line 969
    const-string v1, "WifiNetworkFactory"

    if-nez v0, :cond_1f

    .line 971
    iget p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mGenericConnectionReqCount:I

    if-nez p1, :cond_12

    .line 972
    const-string p0, "No valid network request to release"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_12
    add-int/lit8 p1, p1, -0x1

    .line 975
    iput p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mGenericConnectionReqCount:I

    if-nez p1, :cond_1e

    .line 976
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mWifiConnectivityManager:Lcom/android/server/wifi/WifiConnectivityManager;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->setTrustedConnectionAllowed(Z)V

    :cond_1e
    return-void

    .line 980
    :cond_1f
    instance-of v0, v0, Landroid/net/wifi/WifiNetworkSpecifier;

    if-nez v0, :cond_29

    .line 981
    const-string p0, "Unsupported network specifier mentioned. Ignoring"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 984
    :cond_29
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequest:Landroid/net/NetworkRequest;

    if-nez v0, :cond_37

    iget-object v2, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mConnectedSpecificNetworkRequest:Landroid/net/NetworkRequest;

    if-nez v2, :cond_37

    .line 985
    const-string p0, "Network release received with no active/connected request. Ignoring"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 989
    :cond_37
    invoke-static {v0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_54

    .line 990
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "App released active request, cancelling "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequest:Landroid/net/NetworkRequest;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 992
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNetworkFactory;->teardownForActiveRequest()V

    return-void

    .line 993
    :cond_54
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mConnectedSpecificNetworkRequest:Landroid/net/NetworkRequest;

    invoke-static {v0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_73

    .line 994
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "App released connected request, cancelling "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mConnectedSpecificNetworkRequest:Landroid/net/NetworkRequest;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 996
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiNetworkFactory;->teardownForConnectedNetwork()V

    return-void

    .line 998
    :cond_73
    const-string p0, "Network specifier does not match the active/connected request. Ignoring"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public removeApp(Ljava/lang/String;)V
    .registers 4

    .line 2109
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mUserApprovedAccessPointMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1b

    .line 2110
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Removing all approved access points for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiNetworkFactory"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2112
    :cond_1b
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mLocalOnlyStatusListenerPerApp:Ljava/util/HashMap;

    .line 2113
    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/RemoteCallbackList;

    if-eqz v0, :cond_28

    .line 2114
    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->kill()V

    .line 2115
    :cond_28
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mFeatureIdPerApp:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2116
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNetworkFactory;->saveToStore()V

    return-void
.end method

.method public removeCallback(Landroid/net/wifi/INetworkRequestMatchCallback;)V
    .registers 3

    .line 706
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mRegisteredCallbacks:Landroid/os/RemoteCallbackList;

    if-nez v0, :cond_5

    goto :goto_25

    .line 707
    :cond_5
    invoke-virtual {v0, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    .line 708
    iget-boolean p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mVerboseLoggingEnabled:Z

    if-eqz p1, :cond_25

    .line 709
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Removing callback. Num callbacks: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mRegisteredCallbacks:Landroid/os/RemoteCallbackList;

    .line 710
    invoke-virtual {p0}, Landroid/os/RemoteCallbackList;->getRegisteredCallbackCount()I

    move-result p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 709
    const-string p1, "WifiNetworkFactory"

    invoke-static {p1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_25
    :goto_25
    return-void
.end method

.method public removeLocalOnlyConnectionStatusListener(Landroid/net/wifi/ILocalOnlyConnectionStatusListener;Ljava/lang/String;)V
    .registers 5

    .line 2142
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mLocalOnlyStatusListenerPerApp:Ljava/util/HashMap;

    .line 2143
    invoke-virtual {v0, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/RemoteCallbackList;

    if-eqz v0, :cond_10

    .line 2144
    invoke-virtual {v0, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    move-result p1

    if-nez p1, :cond_28

    .line 2145
    :cond_10
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "removeLocalOnlyConnectionFailureListener: Listener from "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " already unregister."

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "WifiNetworkFactory"

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_28
    if-eqz v0, :cond_3a

    .line 2148
    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->getRegisteredCallbackCount()I

    move-result p1

    if-nez p1, :cond_3a

    .line 2149
    iget-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mLocalOnlyStatusListenerPerApp:Ljava/util/HashMap;

    invoke-virtual {p1, p2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2150
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mFeatureIdPerApp:Ljava/util/HashMap;

    invoke-virtual {p0, p2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3a
    return-void
.end method

.method public removeLocalOnlyDisconnectionStatusListener(Landroid/net/wifi/ILocalOnlyDisconnectionStatusListener;Ljava/lang/String;)V
    .registers 5

    .line 2247
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mLocalOnlyDisconnectionStatusListenerPerApp:Ljava/util/HashMap;

    .line 2248
    invoke-virtual {v0, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/RemoteCallbackList;

    if-eqz v0, :cond_10

    .line 2249
    invoke-virtual {v0, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    move-result p1

    if-nez p1, :cond_28

    .line 2250
    :cond_10
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "removeLocalOnlyDisconnectionStatusListener: Listener from "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " already unregister."

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "WifiNetworkFactory"

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_28
    if-eqz v0, :cond_35

    .line 2253
    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->getRegisteredCallbackCount()I

    move-result p1

    if-nez p1, :cond_35

    .line 2254
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mLocalOnlyStatusListenerPerApp:Ljava/util/HashMap;

    invoke-virtual {p0, p2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_35
    return-void
.end method

.method public setUserApprovedApp(Ljava/lang/String;Z)V
    .registers 3

    if-eqz p2, :cond_5

    .line 2091
    iput-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mApprovedApp:Ljava/lang/String;

    return-void

    .line 2092
    :cond_5
    iget-object p2, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mApprovedApp:Ljava/lang/String;

    invoke-static {p1, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_10

    const/4 p1, 0x0

    .line 2093
    iput-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mApprovedApp:Ljava/lang/String;

    :cond_10
    return-void
.end method

.method public shouldHaveInternetCapabilities()Z
    .registers 1

    .line 1081
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mShouldHaveInternetCapabilities:Z

    return p0
.end method

.method public teardownForConnectedNetwork()V
    .registers 8

    .line 1496
    const-string v0, "WifiNetworkFactory"

    const-string v1, "Disconnecting from network on reset"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1497
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mUserSelectedNetwork:Landroid/net/wifi/WifiConfiguration;

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiNetworkFactory;->removeNetworkFromWifiConfigManager(Landroid/net/wifi/WifiConfiguration;)V

    const/4 v0, 0x0

    .line 1498
    iput-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mConnectedSpecificNetworkRequest:Landroid/net/NetworkRequest;

    .line 1499
    iput-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mConnectedSpecificNetworkRequestSpecifier:Landroid/net/wifi/WifiNetworkSpecifier;

    .line 1500
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mConnectedUids:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->clear()V

    .line 1502
    iget-wide v1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mConnectionStartTimeMillis:J

    const-wide/16 v3, -0x1

    cmp-long v1, v1, v3

    if-eqz v1, :cond_3f

    .line 1503
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mClock:Lcom/android/server/wifi/Clock;

    .line 1504
    invoke-virtual {v1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v1

    iget-wide v5, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mConnectionStartTimeMillis:J

    sub-long/2addr v1, v5

    const-wide/16 v5, 0x3e8

    .line 1503
    div-long/2addr v1, v5

    invoke-static {v1, v2}, Ljava/lang/Math;->toIntExact(J)I

    move-result v1

    .line 1505
    iget-object v2, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mClientModeManagerRole:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    sget-object v5, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_PRIMARY:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    .line 1510
    iget-object v6, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    if-ne v2, v5, :cond_3a

    .line 1506
    invoke-virtual {v6, v1}, Lcom/android/server/wifi/WifiMetrics;->incrementNetworkRequestApiConnectionDurationSecOnPrimaryIfaceHistogram(I)V

    goto :goto_3d

    .line 1511
    :cond_3a
    invoke-virtual {v6, v1}, Lcom/android/server/wifi/WifiMetrics;->incrementNetworkRequestApiConnectionDurationSecOnSecondaryIfaceHistogram(I)V

    .line 1514
    :goto_3d
    iput-wide v3, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mConnectionStartTimeMillis:J

    .line 1516
    :cond_3f
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mCmiListener:Lcom/android/server/wifi/WifiNetworkFactory$CmiListener;

    if-eqz v1, :cond_4f

    .line 1517
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiNetworkFactory$CmiListener;->checkForConcurrencyEndAndIncrementMetrics()V

    .line 1518
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mClientModeImplMonitor:Lcom/android/server/wifi/ClientModeImplMonitor;

    iget-object v2, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mCmiListener:Lcom/android/server/wifi/WifiNetworkFactory$CmiListener;

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/ClientModeImplMonitor;->unregisterListener(Lcom/android/server/wifi/ClientModeImplListener;)V

    .line 1519
    iput-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mCmiListener:Lcom/android/server/wifi/WifiNetworkFactory$CmiListener;

    .line 1522
    :cond_4f
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mActiveSpecificNetworkRequest:Landroid/net/NetworkRequest;

    if-nez v0, :cond_56

    .line 1523
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNetworkFactory;->removeClientModeManagerIfNecessary()V

    :cond_56
    return-void
.end method

.method updateSubIdsInCapabilitiesFilter(Ljava/util/Set;)V
    .registers 4

    .line 638
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 639
    new-instance v0, Landroid/net/NetworkCapabilities$Builder;

    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkFactory;->mCapabilitiesFilter:Landroid/net/NetworkCapabilities;

    invoke-direct {v0, v1}, Landroid/net/NetworkCapabilities$Builder;-><init>(Landroid/net/NetworkCapabilities;)V

    .line 641
    invoke-virtual {v0, p1}, Landroid/net/NetworkCapabilities$Builder;->setSubscriptionIds(Ljava/util/Set;)Landroid/net/NetworkCapabilities$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/NetworkCapabilities$Builder;->build()Landroid/net/NetworkCapabilities;

    move-result-object p1

    .line 642
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/net/NetworkFactory;->setCapabilityFilter(Landroid/net/NetworkCapabilities;)V

    :cond_18
    return-void
.end method
