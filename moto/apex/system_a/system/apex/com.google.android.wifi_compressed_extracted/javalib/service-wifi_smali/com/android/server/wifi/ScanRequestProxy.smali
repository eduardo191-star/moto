.class public Lcom/android/server/wifi/ScanRequestProxy;
.super Ljava/lang/Object;
.source "ScanRequestProxy.java"


# static fields
.field public static final SCAN_REQUEST_THROTTLE_INTERVAL_BG_APPS_MS:I = 0x1b7740

.field public static final SCAN_REQUEST_THROTTLE_MAX_IN_TIME_WINDOW_FG_APPS:I = 0x4

.field public static final SCAN_REQUEST_THROTTLE_TIME_WINDOW_FG_APPS_MS:I = 0x1d4c0


# instance fields
.field private final mActivityManager:Landroid/app/ActivityManager;

.field private final mAppOps:Landroid/app/AppOpsManager;

.field private final mClock:Lcom/android/server/wifi/Clock;

.field private final mContext:Landroid/content/Context;

.field private final mFullScanCache:Ljava/util/Map;

.field private mIsFirstScanStateChangedBroadcastSent:Z

.field private mLastScanTimestampForBgApps:J

.field private final mLastScanTimestampsForFgApps:Landroid/util/ArrayMap;

.field private final mPartialScanCache:Landroid/util/LruCache;

.field private final mRegisteredScanResultsCallbacks:Landroid/os/RemoteCallbackList;

.field private mScanningEnabled:Z

.field private mScanningForHiddenNetworksEnabled:Z

.field private final mSettingsConfigStore:Lcom/android/server/wifi/WifiSettingsConfigStore;

.field private mThrottleEnabled:Z

.field private final mThrottleEnabledLock:Ljava/lang/Object;

.field private mVerboseLoggingEnabled:Z

.field private final mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

.field private final mWifiInjector:Lcom/android/server/wifi/WifiInjector;

.field private final mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

.field private final mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

.field private mWifiScanner:Lcom/android/server/wifi/scanner/WifiScannerInternal;

.field private final mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;


# direct methods
.method public static synthetic $r8$lambda$5EAqmMgl2lEwPHiTGPjmChYf-k0(Ljava/lang/String;Landroid/net/wifi/ScanResult;)Z
    .registers 3

    .line 731
    invoke-virtual {p1}, Landroid/net/wifi/ScanResult;->getWifiSsid()Landroid/net/wifi/WifiSsid;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/WifiSsid;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_16

    .line 732
    invoke-static {p1}, Landroid/net/wifi/util/ScanResultUtil;->isScanResultForWpa2EnterpriseOnlyNetwork(Landroid/net/wifi/ScanResult;)Z

    move-result p0

    if-eqz p0, :cond_16

    const/4 p0, 0x1

    return p0

    :cond_16
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$CZUiQBIiZRD08eiqJqVva9JflsQ(Ljava/lang/String;Landroid/net/wifi/ScanResult;)Z
    .registers 3

    .line 696
    invoke-virtual {p1}, Landroid/net/wifi/ScanResult;->getWifiSsid()Landroid/net/wifi/WifiSsid;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/WifiSsid;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_16

    .line 697
    invoke-static {p1}, Landroid/net/wifi/util/ScanResultUtil;->isScanResultForPskOnlyNetwork(Landroid/net/wifi/ScanResult;)Z

    move-result p0

    if-eqz p0, :cond_16

    const/4 p0, 0x1

    return p0

    :cond_16
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$GoUU6CErEy7foaIrf9jpVC_WbdY(Ljava/lang/String;Landroid/net/wifi/ScanResult;)Z
    .registers 3

    .line 703
    invoke-virtual {p1}, Landroid/net/wifi/ScanResult;->getWifiSsid()Landroid/net/wifi/WifiSsid;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/WifiSsid;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_16

    .line 704
    invoke-static {p1}, Landroid/net/wifi/util/ScanResultUtil;->isScanResultForSaeOnlyNetwork(Landroid/net/wifi/ScanResult;)Z

    move-result p0

    if-eqz p0, :cond_16

    const/4 p0, 0x1

    return p0

    :cond_16
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$_VPW7Bly7sOdOgtiZqgE36kI2x0(Ljava/lang/String;Landroid/net/wifi/ScanResult;)Z
    .registers 3

    .line 724
    invoke-virtual {p1}, Landroid/net/wifi/ScanResult;->getWifiSsid()Landroid/net/wifi/WifiSsid;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/WifiSsid;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_16

    .line 725
    invoke-static {p1}, Landroid/net/wifi/util/ScanResultUtil;->isScanResultForOweOnlyNetwork(Landroid/net/wifi/ScanResult;)Z

    move-result p0

    if-eqz p0, :cond_16

    const/4 p0, 0x1

    return p0

    :cond_16
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$bP9ywNeiQbHvbX1POhu75SG7gwg(Ljava/lang/String;Landroid/net/wifi/ScanResult;)Z
    .registers 3

    .line 710
    iget-object v0, p1, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-static {v0}, Landroid/net/wifi/util/ScanResultUtil;->createQuotedSsid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_14

    .line 711
    invoke-static {p1}, Landroid/net/wifi/util/ScanResultUtil;->isScanResultForPskSaeTransitionNetwork(Landroid/net/wifi/ScanResult;)Z

    move-result p0

    if-eqz p0, :cond_14

    const/4 p0, 0x1

    return p0

    :cond_14
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$gJhd86NgWa1fESVZbchZ6VCLdAk(Ljava/lang/String;Landroid/net/wifi/ScanResult;)Z
    .registers 3

    .line 717
    invoke-virtual {p1}, Landroid/net/wifi/ScanResult;->getWifiSsid()Landroid/net/wifi/WifiSsid;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/WifiSsid;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_16

    .line 718
    invoke-static {p1}, Landroid/net/wifi/util/ScanResultUtil;->isScanResultForOpenOnlyNetwork(Landroid/net/wifi/ScanResult;)Z

    move-result p0

    if-eqz p0, :cond_16

    const/4 p0, 0x1

    return p0

    :cond_16
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$o2ZAA2x399xTQmjJ6oOp2NWngWQ(Ljava/lang/String;Landroid/net/wifi/ScanResult;)Z
    .registers 3

    .line 738
    invoke-virtual {p1}, Landroid/net/wifi/ScanResult;->getWifiSsid()Landroid/net/wifi/WifiSsid;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/WifiSsid;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_16

    .line 739
    invoke-static {p1}, Landroid/net/wifi/util/ScanResultUtil;->isScanResultForWpa3EnterpriseOnlyNetwork(Landroid/net/wifi/ScanResult;)Z

    move-result p0

    if-eqz p0, :cond_16

    const/4 p0, 0x1

    return p0

    :cond_16
    const/4 p0, 0x0

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmFullScanCache(Lcom/android/server/wifi/ScanRequestProxy;)Ljava/util/Map;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ScanRequestProxy;->mFullScanCache:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPartialScanCache(Lcom/android/server/wifi/ScanRequestProxy;)Landroid/util/LruCache;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ScanRequestProxy;->mPartialScanCache:Landroid/util/LruCache;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/ScanRequestProxy;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/ScanRequestProxy;->mVerboseLoggingEnabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$msendScanResultBroadcast(Lcom/android/server/wifi/ScanRequestProxy;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ScanRequestProxy;->sendScanResultBroadcast(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msendScanResultsAvailableToCallbacks(Lcom/android/server/wifi/ScanRequestProxy;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/ScanRequestProxy;->sendScanResultsAvailableToCallbacks()V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Landroid/app/AppOpsManager;Landroid/app/ActivityManager;Lcom/android/server/wifi/WifiInjector;Lcom/android/server/wifi/WifiConfigManager;Lcom/android/server/wifi/util/WifiPermissionsUtil;Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/Clock;Lcom/android/server/wifi/WifiThreadRunner;Lcom/android/server/wifi/WifiSettingsConfigStore;)V
    .registers 13

    .line 243
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 109
    iput-boolean v0, p0, Lcom/android/server/wifi/ScanRequestProxy;->mVerboseLoggingEnabled:Z

    .line 110
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/ScanRequestProxy;->mThrottleEnabledLock:Ljava/lang/Object;

    const/4 v1, 0x1

    .line 111
    iput-boolean v1, p0, Lcom/android/server/wifi/ScanRequestProxy;->mThrottleEnabled:Z

    .line 114
    iput-boolean v0, p0, Lcom/android/server/wifi/ScanRequestProxy;->mScanningEnabled:Z

    .line 115
    iput-boolean v0, p0, Lcom/android/server/wifi/ScanRequestProxy;->mIsFirstScanStateChangedBroadcastSent:Z

    .line 117
    iput-boolean v0, p0, Lcom/android/server/wifi/ScanRequestProxy;->mScanningForHiddenNetworksEnabled:Z

    const-wide/16 v0, 0x0

    .line 119
    iput-wide v0, p0, Lcom/android/server/wifi/ScanRequestProxy;->mLastScanTimestampForBgApps:J

    .line 123
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/ScanRequestProxy;->mLastScanTimestampsForFgApps:Landroid/util/ArrayMap;

    .line 128
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/ScanRequestProxy;->mFullScanCache:Ljava/util/Map;

    .line 130
    new-instance v0, Landroid/util/LruCache;

    const/16 v1, 0xc8

    invoke-direct {v0, v1}, Landroid/util/LruCache;-><init>(I)V

    iput-object v0, p0, Lcom/android/server/wifi/ScanRequestProxy;->mPartialScanCache:Landroid/util/LruCache;

    .line 244
    iput-object p1, p0, Lcom/android/server/wifi/ScanRequestProxy;->mContext:Landroid/content/Context;

    .line 245
    iput-object p9, p0, Lcom/android/server/wifi/ScanRequestProxy;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    .line 246
    iput-object p2, p0, Lcom/android/server/wifi/ScanRequestProxy;->mAppOps:Landroid/app/AppOpsManager;

    .line 247
    iput-object p3, p0, Lcom/android/server/wifi/ScanRequestProxy;->mActivityManager:Landroid/app/ActivityManager;

    .line 248
    iput-object p4, p0, Lcom/android/server/wifi/ScanRequestProxy;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 249
    iput-object p5, p0, Lcom/android/server/wifi/ScanRequestProxy;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 250
    iput-object p6, p0, Lcom/android/server/wifi/ScanRequestProxy;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 251
    iput-object p7, p0, Lcom/android/server/wifi/ScanRequestProxy;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    .line 252
    iput-object p8, p0, Lcom/android/server/wifi/ScanRequestProxy;->mClock:Lcom/android/server/wifi/Clock;

    .line 253
    iput-object p10, p0, Lcom/android/server/wifi/ScanRequestProxy;->mSettingsConfigStore:Lcom/android/server/wifi/WifiSettingsConfigStore;

    .line 254
    new-instance p1, Landroid/os/RemoteCallbackList;

    invoke-direct {p1}, Landroid/os/RemoteCallbackList;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/ScanRequestProxy;->mRegisteredScanResultsCallbacks:Landroid/os/RemoteCallbackList;

    return-void
.end method

.method private clearScanResults()V
    .registers 4

    .line 606
    iget-object v0, p0, Lcom/android/server/wifi/ScanRequestProxy;->mThrottleEnabledLock:Ljava/lang/Object;

    monitor-enter v0

    .line 607
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/ScanRequestProxy;->mFullScanCache:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 608
    iget-object v1, p0, Lcom/android/server/wifi/ScanRequestProxy;->mPartialScanCache:Landroid/util/LruCache;

    invoke-virtual {v1}, Landroid/util/LruCache;->evictAll()V

    const-wide/16 v1, 0x0

    .line 609
    iput-wide v1, p0, Lcom/android/server/wifi/ScanRequestProxy;->mLastScanTimestampForBgApps:J

    .line 610
    iget-object p0, p0, Lcom/android/server/wifi/ScanRequestProxy;->mLastScanTimestampsForFgApps:Landroid/util/ArrayMap;

    invoke-virtual {p0}, Landroid/util/ArrayMap;->clear()V

    .line 611
    monitor-exit v0

    return-void

    :catchall_18
    move-exception p0

    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_18

    throw p0
.end method

.method private combineScanResultsCache()Ljava/util/Map;
    .registers 3

    .line 644
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 645
    iget-object v1, p0, Lcom/android/server/wifi/ScanRequestProxy;->mFullScanCache:Ljava/util/Map;

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 646
    iget-object p0, p0, Lcom/android/server/wifi/ScanRequestProxy;->mPartialScanCache:Landroid/util/LruCache;

    invoke-virtual {p0}, Landroid/util/LruCache;->snapshot()Ljava/util/Map;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    return-object v0
.end method

.method static createBroadcastOptionsForScanResultsAvailable(Z)Landroid/os/Bundle;
    .registers 3

    .line 365
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return-object p0

    .line 370
    :cond_8
    invoke-static {}, Landroid/app/BroadcastOptions;->makeBasic()Landroid/app/BroadcastOptions;

    move-result-object v0

    const-string v1, "android.net.wifi.SCAN_RESULTS"

    .line 372
    invoke-static {p0}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p0

    .line 371
    invoke-virtual {v0, v1, p0}, Landroid/app/BroadcastOptions;->setDeliveryGroupMatchingKey(Ljava/lang/String;Ljava/lang/String;)Landroid/app/BroadcastOptions;

    move-result-object p0

    const/4 v0, 0x1

    .line 373
    invoke-virtual {p0, v0}, Landroid/app/BroadcastOptions;->setDeliveryGroupPolicy(I)Landroid/app/BroadcastOptions;

    move-result-object p0

    const/4 v0, 0x2

    .line 374
    invoke-virtual {p0, v0}, Landroid/app/BroadcastOptions;->setDeferralPolicy(I)Landroid/app/BroadcastOptions;

    move-result-object p0

    .line 375
    invoke-virtual {p0}, Landroid/app/BroadcastOptions;->toBundle()Landroid/os/Bundle;

    move-result-object p0

    return-object p0
.end method

.method private enableScanningInternal(Z)V
    .registers 4

    .line 307
    invoke-direct {p0}, Lcom/android/server/wifi/ScanRequestProxy;->retrieveWifiScannerIfNecessary()Z

    move-result v0

    const-string v1, "WifiScanRequestProxy"

    if-nez v0, :cond_e

    .line 308
    const-string p0, "Failed to retrieve wifiscanner"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 311
    :cond_e
    iget-object v0, p0, Lcom/android/server/wifi/ScanRequestProxy;->mWifiScanner:Lcom/android/server/wifi/scanner/WifiScannerInternal;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/scanner/WifiScannerInternal;->setScanningEnabled(Z)V

    if-nez p1, :cond_18

    .line 312
    invoke-direct {p0}, Lcom/android/server/wifi/ScanRequestProxy;->clearScanResults()V

    :cond_18
    if-eqz p1, :cond_1d

    .line 313
    const-string p0, "enabled"

    goto :goto_1f

    :cond_1d
    const-string p0, "disabled"

    :goto_1f
    const-string p1, "Scanning is "

    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private getOrCreateScanRequestTimestampsForForegroundApp(ILjava/lang/String;)Ljava/util/LinkedList;
    .registers 4

    .line 395
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p1, p2}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p1

    .line 396
    iget-object p2, p0, Lcom/android/server/wifi/ScanRequestProxy;->mThrottleEnabledLock:Ljava/lang/Object;

    monitor-enter p2

    .line 397
    :try_start_b
    iget-object v0, p0, Lcom/android/server/wifi/ScanRequestProxy;->mLastScanTimestampsForFgApps:Landroid/util/ArrayMap;

    .line 398
    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/LinkedList;

    if-nez v0, :cond_22

    .line 400
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    .line 401
    iget-object p0, p0, Lcom/android/server/wifi/ScanRequestProxy;->mLastScanTimestampsForFgApps:Landroid/util/ArrayMap;

    invoke-virtual {p0, p1, v0}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_22

    :catchall_20
    move-exception p0

    goto :goto_24

    .line 403
    :cond_22
    :goto_22
    monitor-exit p2

    return-object v0

    .line 404
    :goto_24
    monitor-exit p2
    :try_end_25
    .catchall {:try_start_b .. :try_end_25} :catchall_20

    throw p0
.end method

.method private getPackageImportance(ILjava/lang/String;)I
    .registers 4

    .line 474
    :try_start_0
    iget-object v0, p0, Lcom/android/server/wifi/ScanRequestProxy;->mAppOps:Landroid/app/AppOpsManager;

    invoke-virtual {v0, p1, p2}, Landroid/app/AppOpsManager;->checkPackage(ILjava/lang/String;)V

    .line 475
    iget-object p0, p0, Lcom/android/server/wifi/ScanRequestProxy;->mActivityManager:Landroid/app/ActivityManager;

    invoke-virtual {p0, p2}, Landroid/app/ActivityManager;->getPackageImportance(Ljava/lang/String;)I

    move-result p0
    :try_end_b
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_b} :catch_c

    return p0

    :catch_c
    move-exception p0

    .line 477
    const-string p1, "WifiScanRequestProxy"

    const-string p2, "Failed to check the app state"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/16 p0, 0x3e8

    return p0
.end method

.method private isPackageNameInExceptionList(Ljava/lang/String;Z)Z
    .registers 6

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 435
    :cond_4
    iget-object p0, p0, Lcom/android/server/wifi/ScanRequestProxy;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    if-eqz p2, :cond_10

    const p2, 0x7f010010

    goto :goto_13

    :cond_10
    const p2, 0x7f010003

    :goto_13
    invoke-virtual {p0, p2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_1a

    return v0

    .line 441
    :cond_1a
    array-length p2, p0

    move v1, v0

    :goto_1c
    if-ge v1, p2, :cond_2b

    aget-object v2, p0, v1

    .line 442
    invoke-static {p1, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_28

    const/4 p0, 0x1

    return p0

    :cond_28
    add-int/lit8 v1, v1, 0x1

    goto :goto_1c

    :cond_2b
    return v0
.end method

.method private retrieveWifiScannerIfNecessary()Z
    .registers 5

    .line 279
    iget-object v0, p0, Lcom/android/server/wifi/ScanRequestProxy;->mWifiScanner:Lcom/android/server/wifi/scanner/WifiScannerInternal;

    if-nez v0, :cond_25

    .line 280
    const-class v0, Lcom/android/server/wifi/scanner/WifiScannerInternal;

    invoke-static {v0}, Lcom/android/server/wifi/WifiLocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/scanner/WifiScannerInternal;

    iput-object v0, p0, Lcom/android/server/wifi/ScanRequestProxy;->mWifiScanner:Lcom/android/server/wifi/scanner/WifiScannerInternal;

    .line 281
    invoke-direct {p0}, Lcom/android/server/wifi/ScanRequestProxy;->updateThrottleEnabled()V

    .line 283
    iget-object v0, p0, Lcom/android/server/wifi/ScanRequestProxy;->mWifiScanner:Lcom/android/server/wifi/scanner/WifiScannerInternal;

    if-eqz v0, :cond_25

    .line 284
    new-instance v1, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;

    new-instance v2, Lcom/android/server/wifi/ScanRequestProxy$GlobalScanListener;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lcom/android/server/wifi/ScanRequestProxy$GlobalScanListener;-><init>(Lcom/android/server/wifi/ScanRequestProxy;Lcom/android/server/wifi/ScanRequestProxy-IA;)V

    iget-object v3, p0, Lcom/android/server/wifi/ScanRequestProxy;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    invoke-direct {v1, v2, v3}, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;-><init>(Landroid/net/wifi/WifiScanner$ScanListener;Lcom/android/server/wifi/WifiThreadRunner;)V

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/scanner/WifiScannerInternal;->registerScanListener(Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;)V

    .line 289
    :cond_25
    iget-object p0, p0, Lcom/android/server/wifi/ScanRequestProxy;->mWifiScanner:Lcom/android/server/wifi/scanner/WifiScannerInternal;

    if-eqz p0, :cond_2b

    const/4 p0, 0x1

    return p0

    :cond_2b
    const/4 p0, 0x0

    return p0
.end method

.method private sendScanAvailableBroadcast(Landroid/content/Context;Z)V
    .registers 4

    .line 299
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Sending scan available broadcast: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "WifiScanRequestProxy"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 300
    new-instance p0, Landroid/content/Intent;

    const-string v0, "android.net.wifi.action.WIFI_SCAN_AVAILABILITY_CHANGED"

    invoke-direct {p0, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v0, 0x4000000

    .line 301
    invoke-virtual {p0, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 302
    const-string v0, "android.net.wifi.extra.SCAN_AVAILABLE"

    invoke-virtual {p0, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 303
    sget-object p2, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-virtual {p1, p0, p2}, Landroid/content/Context;->sendStickyBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    return-void
.end method

.method private sendScanResultBroadcast(Z)V
    .registers 5

    .line 344
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.net.wifi.SCAN_RESULTS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v1, 0x4000000

    .line 345
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 346
    const-string v1, "resultsUpdated"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 347
    iget-object p0, p0, Lcom/android/server/wifi/ScanRequestProxy;->mContext:Landroid/content/Context;

    sget-object v1, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    const/4 v2, 0x0

    .line 348
    invoke-static {p1}, Lcom/android/server/wifi/ScanRequestProxy;->createBroadcastOptionsForScanResultsAvailable(Z)Landroid/os/Bundle;

    move-result-object p1

    .line 347
    invoke-virtual {p0, v0, v1, v2, p1}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;Ljava/lang/String;Landroid/os/Bundle;)V

    return-void
.end method

.method private sendScanResultFailureBroadcastToPackage(Ljava/lang/String;)V
    .registers 5

    .line 356
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.net.wifi.SCAN_RESULTS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v1, 0x4000000

    .line 357
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 358
    const-string v1, "resultsUpdated"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 359
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 360
    iget-object p0, p0, Lcom/android/server/wifi/ScanRequestProxy;->mContext:Landroid/content/Context;

    sget-object p1, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    const/4 v1, 0x0

    .line 361
    invoke-static {v2}, Lcom/android/server/wifi/ScanRequestProxy;->createBroadcastOptionsForScanResultsAvailable(Z)Landroid/os/Bundle;

    move-result-object v2

    .line 360
    invoke-virtual {p0, v0, p1, v1, v2}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;Ljava/lang/String;Landroid/os/Bundle;)V

    return-void
.end method

.method private sendScanResultsAvailableToCallbacks()V
    .registers 6

    .line 631
    iget-object v0, p0, Lcom/android/server/wifi/ScanRequestProxy;->mRegisteredScanResultsCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    const/4 v1, 0x0

    .line 639
    :goto_7
    iget-object v2, p0, Lcom/android/server/wifi/ScanRequestProxy;->mRegisteredScanResultsCallbacks:Landroid/os/RemoteCallbackList;

    if-ge v1, v0, :cond_2c

    .line 634
    :try_start_b
    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/IScanResultsCallback;

    invoke-interface {v2}, Landroid/net/wifi/IScanResultsCallback;->onScanResultsAvailable()V
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_14} :catch_15

    goto :goto_29

    :catch_15
    move-exception v2

    .line 636
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "onScanResultsAvailable: remote exception -- "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "WifiScanRequestProxy"

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_29
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 639
    :cond_2c
    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    return-void
.end method

.method private shouldScanRequestBeThrottledForApp(ILjava/lang/String;I)Z
    .registers 9

    const/16 v0, 0x7d

    .line 489
    const-string v1, "]"

    const-string v2, ", "

    const-string v3, "WifiScanRequestProxy"

    if-le p3, v0, :cond_34

    .line 491
    invoke-direct {p0, p2}, Lcom/android/server/wifi/ScanRequestProxy;->shouldScanRequestBeThrottledForBackgroundApp(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_5d

    .line 493
    iget-boolean v0, p0, Lcom/android/server/wifi/ScanRequestProxy;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_2e

    .line 494
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "Background scan app request ["

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 497
    :cond_2e
    iget-object p1, p0, Lcom/android/server/wifi/ScanRequestProxy;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiMetrics;->incrementExternalBackgroundAppOneshotScanRequestsThrottledCount()V

    goto :goto_5d

    .line 500
    :cond_34
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/ScanRequestProxy;->shouldScanRequestBeThrottledForForegroundApp(ILjava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_5d

    .line 502
    iget-boolean v0, p0, Lcom/android/server/wifi/ScanRequestProxy;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_58

    .line 503
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "Foreground scan app request ["

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 506
    :cond_58
    iget-object p1, p0, Lcom/android/server/wifi/ScanRequestProxy;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiMetrics;->incrementExternalForegroundAppOneshotScanRequestsThrottledCount()V

    .line 509
    :cond_5d
    :goto_5d
    iget-object p0, p0, Lcom/android/server/wifi/ScanRequestProxy;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiMetrics;->incrementExternalAppOneshotScanRequestsCount()V

    return p3
.end method

.method private shouldScanRequestBeThrottledForBackgroundApp(Ljava/lang/String;)Z
    .registers 9

    const/4 v0, 0x0

    .line 453
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/ScanRequestProxy;->isPackageNameInExceptionList(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_8

    return v0

    .line 456
    :cond_8
    iget-object p1, p0, Lcom/android/server/wifi/ScanRequestProxy;->mThrottleEnabledLock:Ljava/lang/Object;

    monitor-enter p1

    .line 457
    :try_start_b
    iget-wide v1, p0, Lcom/android/server/wifi/ScanRequestProxy;->mLastScanTimestampForBgApps:J

    .line 458
    iget-object v3, p0, Lcom/android/server/wifi/ScanRequestProxy;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v3}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v5, v1, v5

    if-eqz v5, :cond_27

    sub-long v1, v3, v1

    const-wide/32 v5, 0x1b7740

    cmp-long v1, v1, v5

    if-gez v1, :cond_27

    const/4 p0, 0x1

    .line 461
    monitor-exit p1

    return p0

    :catchall_25
    move-exception p0

    goto :goto_2b

    .line 464
    :cond_27
    iput-wide v3, p0, Lcom/android/server/wifi/ScanRequestProxy;->mLastScanTimestampForBgApps:J

    .line 465
    monitor-exit p1

    return v0

    .line 466
    :goto_2b
    monitor-exit p1
    :try_end_2c
    .catchall {:try_start_b .. :try_end_2c} :catchall_25

    throw p0
.end method

.method private shouldScanRequestBeThrottledForForegroundApp(ILjava/lang/String;)Z
    .registers 8

    const/4 v0, 0x1

    .line 415
    invoke-direct {p0, p2, v0}, Lcom/android/server/wifi/ScanRequestProxy;->isPackageNameInExceptionList(Ljava/lang/String;Z)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_9

    return v2

    .line 419
    :cond_9
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/ScanRequestProxy;->getOrCreateScanRequestTimestampsForForegroundApp(ILjava/lang/String;)Ljava/util/LinkedList;

    move-result-object p1

    .line 420
    iget-object p2, p0, Lcom/android/server/wifi/ScanRequestProxy;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {p2}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v3

    .line 422
    invoke-direct {p0, p1, v3, v4}, Lcom/android/server/wifi/ScanRequestProxy;->trimPastScanRequestTimesForForegroundApp(Ljava/util/List;J)V

    .line 423
    invoke-virtual {p1}, Ljava/util/LinkedList;->size()I

    move-result p0

    const/4 p2, 0x4

    if-lt p0, p2, :cond_1e

    return v0

    .line 427
    :cond_1e
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/util/LinkedList;->addLast(Ljava/lang/Object;)V

    return v2
.end method

.method private trimPastScanRequestTimesForForegroundApp(Ljava/util/List;J)V
    .registers 8

    .line 380
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 381
    :goto_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_21

    .line 382
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    .line 383
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    sub-long v0, p2, v0

    const-wide/32 v2, 0x1d4c0

    cmp-long p1, v0, v2

    if-lez p1, :cond_21

    .line 385
    invoke-interface {p0}, Ljava/util/Iterator;->remove()V

    goto :goto_4

    :cond_21
    return-void
.end method

.method private updateThrottleEnabled()V
    .registers 5

    .line 265
    const-string v0, "Scan throttle enabled "

    iget-object v1, p0, Lcom/android/server/wifi/ScanRequestProxy;->mThrottleEnabledLock:Ljava/lang/Object;

    monitor-enter v1

    .line 267
    :try_start_5
    iget-object v2, p0, Lcom/android/server/wifi/ScanRequestProxy;->mSettingsConfigStore:Lcom/android/server/wifi/WifiSettingsConfigStore;

    sget-object v3, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_SCAN_THROTTLE_ENABLED:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    invoke-virtual {v2, v3}, Lcom/android/server/wifi/WifiSettingsConfigStore;->get(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/server/wifi/ScanRequestProxy;->mThrottleEnabled:Z

    .line 268
    iget-boolean v2, p0, Lcom/android/server/wifi/ScanRequestProxy;->mVerboseLoggingEnabled:Z

    if-eqz v2, :cond_2f

    .line 269
    const-string v2, "WifiScanRequestProxy"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean p0, p0, Lcom/android/server/wifi/ScanRequestProxy;->mThrottleEnabled:Z

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2f

    :catchall_2d
    move-exception p0

    goto :goto_31

    .line 271
    :cond_2f
    :goto_2f
    monitor-exit v1

    return-void

    :goto_31
    monitor-exit v1
    :try_end_32
    .catchall {:try_start_5 .. :try_end_32} :catchall_2d

    throw p0
.end method


# virtual methods
.method public clearScanRequestTimestampsForApp(Ljava/lang/String;I)V
    .registers 7

    .line 621
    const-string v0, "Clearing scan request timestamps for uid="

    iget-object v1, p0, Lcom/android/server/wifi/ScanRequestProxy;->mThrottleEnabledLock:Ljava/lang/Object;

    monitor-enter v1

    .line 622
    :try_start_5
    iget-boolean v2, p0, Lcom/android/server/wifi/ScanRequestProxy;->mVerboseLoggingEnabled:Z

    if-eqz v2, :cond_25

    .line 623
    const-string v2, "WifiScanRequestProxy"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", packageName="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_25

    :catchall_23
    move-exception p0

    goto :goto_34

    .line 626
    :cond_25
    :goto_25
    iget-object p0, p0, Lcom/android/server/wifi/ScanRequestProxy;->mLastScanTimestampsForFgApps:Landroid/util/ArrayMap;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p2, p1}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 627
    monitor-exit v1

    return-void

    :goto_34
    monitor-exit v1
    :try_end_35
    .catchall {:try_start_5 .. :try_end_35} :catchall_23

    throw p0
.end method

.method public enableScanning(ZZ)V
    .registers 5

    const/4 v0, 0x1

    if-eqz p1, :cond_1b

    .line 325
    invoke-direct {p0, v0}, Lcom/android/server/wifi/ScanRequestProxy;->enableScanningInternal(Z)V

    .line 326
    iput-boolean p2, p0, Lcom/android/server/wifi/ScanRequestProxy;->mScanningForHiddenNetworksEnabled:Z

    if-eqz p2, :cond_d

    .line 328
    const-string p2, "enabled"

    goto :goto_f

    :cond_d
    const-string p2, "disabled"

    :goto_f
    const-string v1, "Scanning for hidden networks is "

    invoke-virtual {v1, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 327
    const-string v1, "WifiScanRequestProxy"

    invoke-static {v1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1f

    :cond_1b
    const/4 p2, 0x0

    .line 330
    invoke-direct {p0, p2}, Lcom/android/server/wifi/ScanRequestProxy;->enableScanningInternal(Z)V

    .line 332
    :goto_1f
    iget-boolean p2, p0, Lcom/android/server/wifi/ScanRequestProxy;->mIsFirstScanStateChangedBroadcastSent:Z

    if-eqz p2, :cond_27

    iget-boolean p2, p0, Lcom/android/server/wifi/ScanRequestProxy;->mScanningEnabled:Z

    if-eq p2, p1, :cond_2e

    .line 333
    :cond_27
    iput-boolean v0, p0, Lcom/android/server/wifi/ScanRequestProxy;->mIsFirstScanStateChangedBroadcastSent:Z

    .line 334
    iget-object p2, p0, Lcom/android/server/wifi/ScanRequestProxy;->mContext:Landroid/content/Context;

    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/ScanRequestProxy;->sendScanAvailableBroadcast(Landroid/content/Context;Z)V

    .line 336
    :cond_2e
    iput-boolean p1, p0, Lcom/android/server/wifi/ScanRequestProxy;->mScanningEnabled:Z

    return-void
.end method

.method public enableVerboseLogging(Z)V
    .registers 2

    .line 261
    iput-boolean p1, p0, Lcom/android/server/wifi/ScanRequestProxy;->mVerboseLoggingEnabled:Z

    return-void
.end method

.method public getScanResult(Ljava/lang/String;)Landroid/net/wifi/ScanResult;
    .registers 4

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return-object v0

    .line 592
    :cond_4
    iget-object v1, p0, Lcom/android/server/wifi/ScanRequestProxy;->mFullScanCache:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/ScanResult;

    if-nez v1, :cond_1a

    .line 594
    iget-object p0, p0, Lcom/android/server/wifi/ScanRequestProxy;->mPartialScanCache:Landroid/util/LruCache;

    invoke-virtual {p0, p1}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    move-object v1, p0

    check-cast v1, Landroid/net/wifi/ScanResult;

    if-nez v1, :cond_1a

    return-object v0

    .line 598
    :cond_1a
    new-instance p0, Landroid/net/wifi/ScanResult;

    invoke-direct {p0, v1}, Landroid/net/wifi/ScanResult;-><init>(Landroid/net/wifi/ScanResult;)V

    return-object p0
.end method

.method public getScanResults()Ljava/util/List;
    .registers 2

    .line 581
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {p0}, Lcom/android/server/wifi/ScanRequestProxy;->combineScanResultsCache()Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public isOpenOnlyNetworkInRange(Ljava/lang/String;)Z
    .registers 3

    .line 716
    invoke-direct {p0}, Lcom/android/server/wifi/ScanRequestProxy;->combineScanResultsCache()Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/wifi/ScanRequestProxy$$ExternalSyntheticLambda1;

    invoke-direct {v0, p1}, Lcom/android/server/wifi/ScanRequestProxy$$ExternalSyntheticLambda1;-><init>(Ljava/lang/String;)V

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public isOweOnlyNetworkInRange(Ljava/lang/String;)Z
    .registers 3

    .line 723
    invoke-direct {p0}, Lcom/android/server/wifi/ScanRequestProxy;->combineScanResultsCache()Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/wifi/ScanRequestProxy$$ExternalSyntheticLambda2;

    invoke-direct {v0, p1}, Lcom/android/server/wifi/ScanRequestProxy$$ExternalSyntheticLambda2;-><init>(Ljava/lang/String;)V

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public isScanThrottleEnabled()Z
    .registers 2

    .line 688
    iget-object v0, p0, Lcom/android/server/wifi/ScanRequestProxy;->mThrottleEnabledLock:Ljava/lang/Object;

    monitor-enter v0

    .line 689
    :try_start_3
    iget-boolean p0, p0, Lcom/android/server/wifi/ScanRequestProxy;->mThrottleEnabled:Z

    monitor-exit v0

    return p0

    :catchall_7
    move-exception p0

    .line 690
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method public isWpa2EnterpriseOnlyNetworkInRange(Ljava/lang/String;)Z
    .registers 3

    .line 730
    invoke-direct {p0}, Lcom/android/server/wifi/ScanRequestProxy;->combineScanResultsCache()Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/wifi/ScanRequestProxy$$ExternalSyntheticLambda5;

    invoke-direct {v0, p1}, Lcom/android/server/wifi/ScanRequestProxy$$ExternalSyntheticLambda5;-><init>(Ljava/lang/String;)V

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public isWpa2PersonalOnlyNetworkInRange(Ljava/lang/String;)Z
    .registers 3

    .line 695
    invoke-direct {p0}, Lcom/android/server/wifi/ScanRequestProxy;->combineScanResultsCache()Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/wifi/ScanRequestProxy$$ExternalSyntheticLambda3;

    invoke-direct {v0, p1}, Lcom/android/server/wifi/ScanRequestProxy$$ExternalSyntheticLambda3;-><init>(Ljava/lang/String;)V

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public isWpa2Wpa3PersonalTransitionNetworkInRange(Ljava/lang/String;)Z
    .registers 3

    .line 709
    invoke-direct {p0}, Lcom/android/server/wifi/ScanRequestProxy;->combineScanResultsCache()Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/wifi/ScanRequestProxy$$ExternalSyntheticLambda6;

    invoke-direct {v0, p1}, Lcom/android/server/wifi/ScanRequestProxy$$ExternalSyntheticLambda6;-><init>(Ljava/lang/String;)V

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public isWpa3EnterpriseOnlyNetworkInRange(Ljava/lang/String;)Z
    .registers 3

    .line 737
    invoke-direct {p0}, Lcom/android/server/wifi/ScanRequestProxy;->combineScanResultsCache()Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/wifi/ScanRequestProxy$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lcom/android/server/wifi/ScanRequestProxy$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;)V

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public isWpa3PersonalOnlyNetworkInRange(Ljava/lang/String;)Z
    .registers 3

    .line 702
    invoke-direct {p0}, Lcom/android/server/wifi/ScanRequestProxy;->combineScanResultsCache()Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/wifi/ScanRequestProxy$$ExternalSyntheticLambda4;

    invoke-direct {v0, p1}, Lcom/android/server/wifi/ScanRequestProxy$$ExternalSyntheticLambda4;-><init>(Ljava/lang/String;)V

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public registerScanResultsCallback(Landroid/net/wifi/IScanResultsCallback;)Z
    .registers 2

    .line 656
    iget-object p0, p0, Lcom/android/server/wifi/ScanRequestProxy;->mRegisteredScanResultsCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {p0, p1}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z

    move-result p0

    return p0
.end method

.method public setScanThrottleEnabled(Z)V
    .registers 6

    .line 671
    const-string v0, "Scan throttle enabled "

    iget-object v1, p0, Lcom/android/server/wifi/ScanRequestProxy;->mThrottleEnabledLock:Ljava/lang/Object;

    monitor-enter v1

    .line 672
    :try_start_5
    iput-boolean p1, p0, Lcom/android/server/wifi/ScanRequestProxy;->mThrottleEnabled:Z

    .line 673
    iget-object v2, p0, Lcom/android/server/wifi/ScanRequestProxy;->mSettingsConfigStore:Lcom/android/server/wifi/WifiSettingsConfigStore;

    sget-object v3, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_SCAN_THROTTLE_ENABLED:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v2, v3, p1}, Lcom/android/server/wifi/WifiSettingsConfigStore;->put(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;Ljava/lang/Object;)V

    .line 674
    iget-boolean p1, p0, Lcom/android/server/wifi/ScanRequestProxy;->mVerboseLoggingEnabled:Z

    if-eqz p1, :cond_2c

    .line 675
    const-string p1, "WifiScanRequestProxy"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/android/server/wifi/ScanRequestProxy;->mThrottleEnabled:Z

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2c

    :catchall_2a
    move-exception p0

    goto :goto_37

    .line 678
    :cond_2c
    :goto_2c
    iget-object p1, p0, Lcom/android/server/wifi/ScanRequestProxy;->mLastScanTimestampsForFgApps:Landroid/util/ArrayMap;

    invoke-virtual {p1}, Landroid/util/ArrayMap;->clear()V

    const-wide/16 v2, 0x0

    .line 679
    iput-wide v2, p0, Lcom/android/server/wifi/ScanRequestProxy;->mLastScanTimestampForBgApps:J

    .line 680
    monitor-exit v1

    return-void

    :goto_37
    monitor-exit v1
    :try_end_38
    .catchall {:try_start_5 .. :try_end_38} :catchall_2a

    throw p0
.end method

.method public startScan(ILjava/lang/String;)Z
    .registers 9

    .line 520
    iget-boolean v0, p0, Lcom/android/server/wifi/ScanRequestProxy;->mScanningEnabled:Z

    const-string v1, "WifiScanRequestProxy"

    const/4 v2, 0x0

    if-eqz v0, :cond_b8

    invoke-direct {p0}, Lcom/android/server/wifi/ScanRequestProxy;->retrieveWifiScannerIfNecessary()Z

    move-result v0

    if-nez v0, :cond_f

    goto/16 :goto_b8

    .line 525
    :cond_f
    iget-object v0, p0, Lcom/android/server/wifi/ScanRequestProxy;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 526
    invoke-virtual {v0, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkSettingsPermission(I)Z

    move-result v0

    const/4 v3, 0x1

    if-nez v0, :cond_23

    iget-object v0, p0, Lcom/android/server/wifi/ScanRequestProxy;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 527
    invoke-virtual {v0, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkSetupWizardPermission(I)Z

    move-result v0

    if-eqz v0, :cond_21

    goto :goto_23

    :cond_21
    move v0, v2

    goto :goto_24

    :cond_23
    :goto_23
    move v0, v3

    .line 531
    :goto_24
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/ScanRequestProxy;->getPackageImportance(ILjava/lang/String;)I

    move-result v4

    if-nez v0, :cond_50

    .line 532
    invoke-virtual {p0}, Lcom/android/server/wifi/ScanRequestProxy;->isScanThrottleEnabled()Z

    move-result v5

    if-eqz v5, :cond_50

    .line 533
    invoke-direct {p0, p1, p2, v4}, Lcom/android/server/wifi/ScanRequestProxy;->shouldScanRequestBeThrottledForApp(ILjava/lang/String;I)Z

    move-result v5

    if-eqz v5, :cond_50

    .line 535
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Scan request from "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " throttled"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 536
    invoke-direct {p0, p2}, Lcom/android/server/wifi/ScanRequestProxy;->sendScanResultFailureBroadcastToPackage(Ljava/lang/String;)V

    return v2

    .line 540
    :cond_50
    new-instance v1, Landroid/os/WorkSource;

    invoke-direct {v1, p1, p2}, Landroid/os/WorkSource;-><init>(ILjava/lang/String;)V

    .line 541
    iget-object p1, p0, Lcom/android/server/wifi/ScanRequestProxy;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiMetrics;->getScanMetrics()Lcom/android/server/wifi/WifiMetrics$ScanMetrics;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/android/server/wifi/WifiMetrics$ScanMetrics;->setWorkSource(Landroid/os/WorkSource;)V

    .line 542
    iget-object p1, p0, Lcom/android/server/wifi/ScanRequestProxy;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiMetrics;->getScanMetrics()Lcom/android/server/wifi/WifiMetrics$ScanMetrics;

    move-result-object p1

    invoke-virtual {p1, v4}, Lcom/android/server/wifi/WifiMetrics$ScanMetrics;->setImportance(I)V

    .line 545
    new-instance p1, Landroid/net/wifi/WifiScanner$ScanSettings;

    invoke-direct {p1}, Landroid/net/wifi/WifiScanner$ScanSettings;-><init>()V

    if-eqz v0, :cond_72

    const/4 p2, 0x2

    .line 548
    iput p2, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->type:I

    goto :goto_7b

    .line 550
    :cond_72
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result p2

    if-eqz p2, :cond_7b

    .line 552
    invoke-virtual {p1, v3}, Landroid/net/wifi/WifiScanner$ScanSettings;->set6GhzPscOnlyEnabled(Z)V

    :cond_7b
    :goto_7b
    const/16 p2, 0x1f

    .line 555
    iput p2, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->band:I

    const/4 p2, 0x3

    .line 556
    iput p2, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->reportEvents:I

    .line 558
    iget-boolean p2, p0, Lcom/android/server/wifi/ScanRequestProxy;->mScanningForHiddenNetworksEnabled:Z

    if-eqz p2, :cond_a5

    .line 559
    iget-object p2, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->hiddenNetworks:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->clear()V

    .line 561
    iget-object p2, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->hiddenNetworks:Ljava/util/List;

    iget-object v0, p0, Lcom/android/server/wifi/ScanRequestProxy;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {v0, v2}, Lcom/android/server/wifi/WifiConfigManager;->retrieveHiddenNetworkList(Z)Ljava/util/List;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 563
    iget-object p2, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->hiddenNetworks:Ljava/util/List;

    iget-object v0, p0, Lcom/android/server/wifi/ScanRequestProxy;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getWifiNetworkSuggestionsManager()Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    move-result-object v0

    .line 564
    invoke-virtual {v0, v2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->retrieveHiddenNetworkList(Z)Ljava/util/List;

    move-result-object v0

    .line 563
    invoke-interface {p2, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 566
    :cond_a5
    iget-object p2, p0, Lcom/android/server/wifi/ScanRequestProxy;->mWifiScanner:Lcom/android/server/wifi/scanner/WifiScannerInternal;

    new-instance v0, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;

    new-instance v2, Lcom/android/server/wifi/ScanRequestProxy$ScanRequestProxyScanListener;

    const/4 v4, 0x0

    invoke-direct {v2, p0, v4}, Lcom/android/server/wifi/ScanRequestProxy$ScanRequestProxyScanListener;-><init>(Lcom/android/server/wifi/ScanRequestProxy;Lcom/android/server/wifi/ScanRequestProxy-IA;)V

    iget-object p0, p0, Lcom/android/server/wifi/ScanRequestProxy;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    invoke-direct {v0, v2, p0}, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;-><init>(Landroid/net/wifi/WifiScanner$ScanListener;Lcom/android/server/wifi/WifiThreadRunner;)V

    invoke-virtual {p2, p1, v0, v1}, Lcom/android/server/wifi/scanner/WifiScannerInternal;->startScan(Landroid/net/wifi/WifiScanner$ScanSettings;Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;Landroid/os/WorkSource;)V

    return v3

    .line 521
    :cond_b8
    :goto_b8
    const-string p1, "Failed to retrieve wifiscanner"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 522
    invoke-direct {p0, p2}, Lcom/android/server/wifi/ScanRequestProxy;->sendScanResultFailureBroadcastToPackage(Ljava/lang/String;)V

    return v2
.end method

.method public unregisterScanResultsCallback(Landroid/net/wifi/IScanResultsCallback;)V
    .registers 2

    .line 664
    iget-object p0, p0, Lcom/android/server/wifi/ScanRequestProxy;->mRegisteredScanResultsCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {p0, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    return-void
.end method
