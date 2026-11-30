.class public Lcom/android/server/wifi/scanner/WificondScannerImpl;
.super Lcom/android/server/wifi/scanner/WifiScannerImpl;
.source "WificondScannerImpl.java"

# interfaces
.implements Landroid/os/Handler$Callback;


# instance fields
.field private final mAlarmManager:Landroid/app/AlarmManager;

.field private final mChannelHelper:Lcom/android/server/wifi/scanner/ChannelHelper;

.field private final mClock:Lcom/android/server/wifi/Clock;

.field private final mContext:Landroid/content/Context;

.field private final mEventHandler:Landroid/os/Handler;

.field private mLastPnoScanSettings:Lcom/android/server/wifi/scanner/WificondScannerImpl$LastPnoScanSettings;

.field private mLastScanSettings:Lcom/android/server/wifi/scanner/WificondScannerImpl$LastScanSettings;

.field private mLatestSingleScanResult:Landroid/net/wifi/WifiScanner$ScanData;

.field private mMaxNumScanSsids:I

.field private mNativePnoScanResults:Ljava/util/ArrayList;

.field private mNativeScanResults:Ljava/util/ArrayList;

.field private mNextHiddenNetworkScanId:I

.field private mScanTimeoutListener:Landroid/app/AlarmManager$OnAlarmListener;

.field private final mSettingsLock:Ljava/lang/Object;

.field private final mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

.field private final mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

.field private final mWifiNative:Lcom/android/server/wifi/WifiNative;


# direct methods
.method public static synthetic $r8$lambda$1IS7idHYDQky1IKbSInEnalGmh8(Lcom/android/server/wifi/ScanDetail;)Landroid/net/wifi/ScanResult;
    .registers 1

    .line 524
    invoke-virtual {p0}, Lcom/android/server/wifi/ScanDetail;->getScanResult()Landroid/net/wifi/ScanResult;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$9tOwbQz7saBdeF5BMGcck4m2ki0(Lcom/android/server/wifi/scanner/WificondScannerImpl;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/scanner/WificondScannerImpl;->lambda$startSingleScan$0(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$zM8w2Ewj-i76UPWvt0qAdHE4tAo(Lcom/android/server/wifi/ScanDetail;)Landroid/net/wifi/ScanResult;
    .registers 1

    .line 517
    invoke-virtual {p0}, Lcom/android/server/wifi/ScanDetail;->getScanResult()Landroid/net/wifi/ScanResult;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mhandleScanTimeout(Lcom/android/server/wifi/scanner/WificondScannerImpl;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/scanner/WificondScannerImpl;->handleScanTimeout()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Lcom/android/server/wifi/WifiGlobals;Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/WifiMonitor;Lcom/android/server/wifi/scanner/ChannelHelper;Landroid/os/Looper;Lcom/android/server/wifi/Clock;)V
    .registers 11

    .line 101
    invoke-direct {p0, p2}, Lcom/android/server/wifi/scanner/WifiScannerImpl;-><init>(Ljava/lang/String;)V

    .line 73
    new-instance p2, Ljava/lang/Object;

    invoke-direct {p2}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mSettingsLock:Ljava/lang/Object;

    .line 77
    new-instance p2, Landroid/net/wifi/WifiScanner$ScanData;

    const/4 v0, 0x0

    new-array v1, v0, [Landroid/net/wifi/ScanResult;

    invoke-direct {p2, v0, v0, v1}, Landroid/net/wifi/WifiScanner$ScanData;-><init>(II[Landroid/net/wifi/ScanResult;)V

    iput-object p2, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mLatestSingleScanResult:Landroid/net/wifi/WifiScanner$ScanData;

    const/4 p2, -0x1

    .line 79
    iput p2, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mMaxNumScanSsids:I

    .line 80
    iput v0, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mNextHiddenNetworkScanId:I

    const/4 p2, 0x0

    .line 83
    iput-object p2, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mLastScanSettings:Lcom/android/server/wifi/scanner/WificondScannerImpl$LastScanSettings;

    .line 85
    iput-object p2, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mLastPnoScanSettings:Lcom/android/server/wifi/scanner/WificondScannerImpl$LastPnoScanSettings;

    .line 102
    iput-object p1, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mContext:Landroid/content/Context;

    .line 103
    iput-object p3, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 104
    iput-object p4, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    .line 105
    iput-object p5, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    .line 106
    iput-object p6, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mChannelHelper:Lcom/android/server/wifi/scanner/ChannelHelper;

    .line 107
    const-string p2, "alarm"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/AlarmManager;

    iput-object p1, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mAlarmManager:Landroid/app/AlarmManager;

    .line 108
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1, p7, p0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    iput-object p1, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mEventHandler:Landroid/os/Handler;

    .line 109
    iput-object p8, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mClock:Lcom/android/server/wifi/Clock;

    .line 111
    invoke-virtual {p0}, Lcom/android/server/wifi/scanner/WifiScannerImpl;->getIfaceName()Ljava/lang/String;

    move-result-object p2

    const p3, 0x24011

    invoke-virtual {p5, p2, p3, p1}, Lcom/android/server/wifi/WifiMonitor;->registerHandler(Ljava/lang/String;ILandroid/os/Handler;)V

    .line 113
    invoke-virtual {p0}, Lcom/android/server/wifi/scanner/WifiScannerImpl;->getIfaceName()Ljava/lang/String;

    move-result-object p2

    const p3, 0x24012

    invoke-virtual {p5, p2, p3, p1}, Lcom/android/server/wifi/WifiMonitor;->registerHandler(Ljava/lang/String;ILandroid/os/Handler;)V

    .line 115
    invoke-virtual {p0}, Lcom/android/server/wifi/scanner/WifiScannerImpl;->getIfaceName()Ljava/lang/String;

    move-result-object p0

    const p2, 0x24005

    invoke-virtual {p5, p0, p2, p1}, Lcom/android/server/wifi/WifiMonitor;->registerHandler(Ljava/lang/String;ILandroid/os/Handler;)V

    return-void
.end method

.method private cancelScanTimeout()V
    .registers 4

    .line 316
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mSettingsLock:Ljava/lang/Object;

    monitor-enter v0

    .line 317
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mScanTimeoutListener:Landroid/app/AlarmManager$OnAlarmListener;

    if-eqz v1, :cond_12

    .line 318
    iget-object v2, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mAlarmManager:Landroid/app/AlarmManager;

    invoke-virtual {v2, v1}, Landroid/app/AlarmManager;->cancel(Landroid/app/AlarmManager$OnAlarmListener;)V

    const/4 v1, 0x0

    .line 319
    iput-object v1, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mScanTimeoutListener:Landroid/app/AlarmManager$OnAlarmListener;

    goto :goto_12

    :catchall_10
    move-exception p0

    goto :goto_14

    .line 321
    :cond_12
    :goto_12
    monitor-exit v0

    return-void

    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_10

    throw p0
.end method

.method private static getScannedBandsInternal(Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;)I
    .registers 5

    const/4 v0, 0x0

    move v1, v0

    :goto_2
    const/4 v2, 0x5

    if-ge v0, v2, :cond_11

    const/4 v2, 0x1

    shl-int/2addr v2, v0

    .line 386
    invoke-virtual {p0, v2}, Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;->containsBand(I)Z

    move-result v3

    if-eqz v3, :cond_e

    or-int/2addr v1, v2

    :cond_e
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_11
    return v1
.end method

.method private handleScanTimeout()V
    .registers 4

    .line 287
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mSettingsLock:Ljava/lang/Object;

    monitor-enter v0

    .line 288
    :try_start_3
    const-string v1, "WificondScannerImpl"

    const-string v2, "Timed out waiting for scan result from wificond"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v1, -0xa

    .line 289
    invoke-direct {p0, v1}, Lcom/android/server/wifi/scanner/WificondScannerImpl;->reportScanFailure(I)V

    const/4 v1, 0x0

    .line 290
    iput-object v1, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mScanTimeoutListener:Landroid/app/AlarmManager$OnAlarmListener;

    .line 291
    monitor-exit v0

    return-void

    :catchall_14
    move-exception p0

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_14

    throw p0
.end method

.method private isHwPnoScanRequired(Z)Z
    .registers 2

    if-nez p1, :cond_c

    .line 461
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 462
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiGlobals;->isBackgroundScanSupported()Z

    move-result p0

    if-eqz p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method private synthetic lambda$startSingleScan$0(I)V
    .registers 2

    .line 252
    invoke-direct {p0, p1}, Lcom/android/server/wifi/scanner/WificondScannerImpl;->reportScanFailure(I)V

    return-void
.end method

.method private pollLatestScanData()V
    .registers 14

    .line 394
    iget-object v1, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mSettingsLock:Ljava/lang/Object;

    monitor-enter v1

    .line 395
    :try_start_3
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mLastScanSettings:Lcom/android/server/wifi/scanner/WificondScannerImpl$LastScanSettings;

    if-nez v0, :cond_d

    .line 397
    monitor-exit v1

    return-void

    :catchall_9
    move-exception v0

    move-object p0, v0

    goto/16 :goto_b8

    .line 400
    :cond_d
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {p0}, Lcom/android/server/wifi/scanner/WifiScannerImpl;->getIfaceName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/server/wifi/WifiNative;->getScanResults(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mNativeScanResults:Ljava/util/ArrayList;

    .line 401
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    .line 403
    :goto_21
    iget-object v5, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mNativeScanResults:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v3, v5, :cond_5e

    .line 404
    iget-object v5, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mNativeScanResults:Ljava/util/ArrayList;

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/wifi/ScanDetail;

    invoke-virtual {v5}, Lcom/android/server/wifi/ScanDetail;->getScanResult()Landroid/net/wifi/ScanResult;

    move-result-object v5

    .line 406
    iget-wide v6, v5, Landroid/net/wifi/ScanResult;->timestamp:J

    iget-object v8, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mLastScanSettings:Lcom/android/server/wifi/scanner/WificondScannerImpl$LastScanSettings;

    iget-wide v9, v8, Lcom/android/server/wifi/scanner/WificondScannerImpl$LastScanSettings;->startTimeNanos:J

    const-wide/16 v11, 0x3e8

    div-long/2addr v9, v11

    cmp-long v6, v6, v9

    if-ltz v6, :cond_55

    .line 409
    iget-object v6, v8, Lcom/android/server/wifi/scanner/WificondScannerImpl$LastScanSettings;->singleScanFreqs:Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;

    iget v7, v5, Landroid/net/wifi/ScanResult;->frequency:I

    invoke-virtual {v6, v7}, Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;->containsChannel(I)Z

    move-result v6

    if-nez v6, :cond_58

    iget v6, v5, Landroid/net/wifi/ScanResult;->frequency:I

    .line 410
    invoke-static {v6}, Landroid/net/wifi/ScanResult;->is6GHz(I)Z

    move-result v6

    if-eqz v6, :cond_55

    goto :goto_58

    :cond_55
    add-int/lit8 v4, v4, 0x1

    goto :goto_5b

    .line 411
    :cond_58
    :goto_58
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_5b
    add-int/lit8 v3, v3, 0x1

    goto :goto_21

    :cond_5e
    if-eqz v4, :cond_7b

    .line 420
    const-string v3, "WificondScannerImpl"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Filtering out "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " scan results."

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 423
    :cond_7b
    iget-object v3, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mLastScanSettings:Lcom/android/server/wifi/scanner/WificondScannerImpl$LastScanSettings;

    iget-object v4, v3, Lcom/android/server/wifi/scanner/WificondScannerImpl$LastScanSettings;->singleScanEventHandler:Lcom/android/server/wifi/WifiNative$ScanEventHandler;

    if-eqz v4, :cond_b3

    .line 424
    iget-boolean v3, v3, Lcom/android/server/wifi/scanner/WificondScannerImpl$LastScanSettings;->reportSingleScanFullResults:Z

    if-eqz v3, :cond_88

    .line 426
    invoke-interface {v4, v0, v2}, Lcom/android/server/wifi/WifiNative$ScanEventHandler;->onFullScanResults(Ljava/util/List;I)V

    .line 429
    :cond_88
    sget-object v3, Lcom/android/server/wifi/scanner/WifiScannerImpl;->SCAN_RESULT_SORT_COMPARATOR:Ljava/util/Comparator;

    invoke-static {v0, v3}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 430
    new-instance v4, Landroid/net/wifi/WifiScanner$ScanData;

    iget-object v3, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mLastScanSettings:Lcom/android/server/wifi/scanner/WificondScannerImpl$LastScanSettings;

    iget-object v3, v3, Lcom/android/server/wifi/scanner/WificondScannerImpl$LastScanSettings;->singleScanFreqs:Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;

    .line 431
    invoke-static {v3}, Lcom/android/server/wifi/scanner/WificondScannerImpl;->getScannedBandsInternal(Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;)I

    move-result v8

    .line 432
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    new-array v3, v3, [Landroid/net/wifi/ScanResult;

    invoke-interface {v0, v3}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, [Landroid/net/wifi/ScanResult;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-direct/range {v4 .. v9}, Landroid/net/wifi/WifiScanner$ScanData;-><init>(IIII[Landroid/net/wifi/ScanResult;)V

    iput-object v4, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mLatestSingleScanResult:Landroid/net/wifi/WifiScanner$ScanData;

    .line 433
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mLastScanSettings:Lcom/android/server/wifi/scanner/WificondScannerImpl$LastScanSettings;

    iget-object v0, v0, Lcom/android/server/wifi/scanner/WificondScannerImpl$LastScanSettings;->singleScanEventHandler:Lcom/android/server/wifi/WifiNative$ScanEventHandler;

    .line 434
    invoke-interface {v0, v2}, Lcom/android/server/wifi/WifiNative$ScanEventHandler;->onScanStatus(I)V

    :cond_b3
    const/4 v0, 0x0

    .line 437
    iput-object v0, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mLastScanSettings:Lcom/android/server/wifi/scanner/WificondScannerImpl$LastScanSettings;

    .line 438
    monitor-exit v1

    return-void

    :goto_b8
    monitor-exit v1
    :try_end_b9
    .catchall {:try_start_3 .. :try_end_b9} :catchall_9

    throw p0
.end method

.method private pollLatestScanDataForPno()V
    .registers 12

    .line 349
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mSettingsLock:Ljava/lang/Object;

    monitor-enter v0

    .line 350
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mLastPnoScanSettings:Lcom/android/server/wifi/scanner/WificondScannerImpl$LastPnoScanSettings;

    if-nez v1, :cond_c

    .line 352
    monitor-exit v0

    return-void

    :catchall_9
    move-exception p0

    goto/16 :goto_81

    .line 354
    :cond_c
    iget-object v1, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {p0}, Lcom/android/server/wifi/scanner/WifiScannerImpl;->getIfaceName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiNative;->getPnoScanResults(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mNativePnoScanResults:Ljava/util/ArrayList;

    .line 355
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    move v3, v2

    .line 357
    :goto_1f
    iget-object v4, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mNativePnoScanResults:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v2, v4, :cond_49

    .line 358
    iget-object v4, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mNativePnoScanResults:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/wifi/ScanDetail;

    invoke-virtual {v4}, Lcom/android/server/wifi/ScanDetail;->getScanResult()Landroid/net/wifi/ScanResult;

    move-result-object v4

    .line 360
    iget-wide v5, v4, Landroid/net/wifi/ScanResult;->timestamp:J

    iget-object v7, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mLastPnoScanSettings:Lcom/android/server/wifi/scanner/WificondScannerImpl$LastPnoScanSettings;

    iget-wide v7, v7, Lcom/android/server/wifi/scanner/WificondScannerImpl$LastPnoScanSettings;->startTimeNanos:J

    const-wide/16 v9, 0x3e8

    div-long/2addr v7, v9

    cmp-long v5, v5, v7

    if-ltz v5, :cond_44

    .line 361
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_46

    :cond_44
    add-int/lit8 v3, v3, 0x1

    :goto_46
    add-int/lit8 v2, v2, 0x1

    goto :goto_1f

    :cond_49
    if-eqz v3, :cond_66

    .line 368
    const-string v2, "WificondScannerImpl"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Filtering out "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " pno scan results."

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 371
    :cond_66
    iget-object v2, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mLastPnoScanSettings:Lcom/android/server/wifi/scanner/WificondScannerImpl$LastPnoScanSettings;

    iget-object v2, v2, Lcom/android/server/wifi/scanner/WificondScannerImpl$LastPnoScanSettings;->pnoScanEventHandler:Lcom/android/server/wifi/WifiNative$PnoEventHandler;

    if-eqz v2, :cond_7f

    .line 373
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    new-array v2, v2, [Landroid/net/wifi/ScanResult;

    invoke-interface {v1, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Landroid/net/wifi/ScanResult;

    .line 374
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mLastPnoScanSettings:Lcom/android/server/wifi/scanner/WificondScannerImpl$LastPnoScanSettings;

    iget-object p0, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl$LastPnoScanSettings;->pnoScanEventHandler:Lcom/android/server/wifi/WifiNative$PnoEventHandler;

    invoke-interface {p0, v1}, Lcom/android/server/wifi/WifiNative$PnoEventHandler;->onPnoNetworkFound([Landroid/net/wifi/ScanResult;)V

    .line 376
    :cond_7f
    monitor-exit v0

    return-void

    :goto_81
    monitor-exit v0
    :try_end_82
    .catchall {:try_start_3 .. :try_end_82} :catchall_9

    throw p0
.end method

.method private reportPnoScanFailure()V
    .registers 3

    .line 337
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mSettingsLock:Ljava/lang/Object;

    monitor-enter v0

    .line 338
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mLastPnoScanSettings:Lcom/android/server/wifi/scanner/WificondScannerImpl$LastPnoScanSettings;

    if-eqz v1, :cond_14

    .line 339
    iget-object v1, v1, Lcom/android/server/wifi/scanner/WificondScannerImpl$LastPnoScanSettings;->pnoScanEventHandler:Lcom/android/server/wifi/WifiNative$PnoEventHandler;

    if-eqz v1, :cond_11

    .line 340
    invoke-interface {v1}, Lcom/android/server/wifi/WifiNative$PnoEventHandler;->onPnoScanFailed()V

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_16

    :cond_11
    :goto_11
    const/4 v1, 0x0

    .line 343
    iput-object v1, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mLastPnoScanSettings:Lcom/android/server/wifi/scanner/WificondScannerImpl$LastPnoScanSettings;

    .line 345
    :cond_14
    monitor-exit v0

    return-void

    :goto_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_f

    throw p0
.end method

.method private reportScanFailure(I)V
    .registers 4

    .line 325
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mSettingsLock:Ljava/lang/Object;

    monitor-enter v0

    .line 326
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mLastScanSettings:Lcom/android/server/wifi/scanner/WificondScannerImpl$LastScanSettings;

    if-eqz v1, :cond_14

    .line 327
    iget-object v1, v1, Lcom/android/server/wifi/scanner/WificondScannerImpl$LastScanSettings;->singleScanEventHandler:Lcom/android/server/wifi/WifiNative$ScanEventHandler;

    if-eqz v1, :cond_11

    .line 329
    invoke-interface {v1, p1}, Lcom/android/server/wifi/WifiNative$ScanEventHandler;->onScanRequestFailed(I)V

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_16

    :cond_11
    :goto_11
    const/4 p1, 0x0

    .line 331
    iput-object p1, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mLastScanSettings:Lcom/android/server/wifi/scanner/WificondScannerImpl$LastScanSettings;

    .line 333
    :cond_14
    monitor-exit v0

    return-void

    :goto_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_f

    throw p0
.end method

.method private startHwPnoScan(Lcom/android/server/wifi/WifiNative$PnoSettings;)Z
    .registers 3

    .line 448
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {p0}, Lcom/android/server/wifi/scanner/WifiScannerImpl;->getIfaceName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, p1}, Lcom/android/server/wifi/WifiNative;->startPnoScan(Ljava/lang/String;Lcom/android/server/wifi/WifiNative$PnoSettings;)Z

    move-result p0

    return p0
.end method

.method private stopHwPnoScan()V
    .registers 2

    .line 452
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {p0}, Lcom/android/server/wifi/scanner/WifiScannerImpl;->getIfaceName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/android/server/wifi/WifiNative;->stopPnoScan(Ljava/lang/String;)Z

    return-void
.end method


# virtual methods
.method public cleanup()V
    .registers 6

    .line 121
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mSettingsLock:Ljava/lang/Object;

    monitor-enter v0

    .line 122
    :try_start_3
    invoke-direct {p0}, Lcom/android/server/wifi/scanner/WificondScannerImpl;->cancelScanTimeout()V

    const/4 v1, -0x1

    .line 123
    invoke-direct {p0, v1}, Lcom/android/server/wifi/scanner/WificondScannerImpl;->reportScanFailure(I)V

    .line 124
    invoke-direct {p0}, Lcom/android/server/wifi/scanner/WificondScannerImpl;->stopHwPnoScan()V

    .line 125
    iput v1, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mMaxNumScanSsids:I

    const/4 v1, 0x0

    .line 126
    iput v1, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mNextHiddenNetworkScanId:I

    const/4 v1, 0x0

    .line 127
    iput-object v1, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mLastScanSettings:Lcom/android/server/wifi/scanner/WificondScannerImpl$LastScanSettings;

    .line 128
    iput-object v1, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mLastPnoScanSettings:Lcom/android/server/wifi/scanner/WificondScannerImpl$LastPnoScanSettings;

    .line 129
    iget-object v1, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    invoke-virtual {p0}, Lcom/android/server/wifi/scanner/WifiScannerImpl;->getIfaceName()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mEventHandler:Landroid/os/Handler;

    const v4, 0x24011

    invoke-virtual {v1, v2, v4, v3}, Lcom/android/server/wifi/WifiMonitor;->deregisterHandler(Ljava/lang/String;ILandroid/os/Handler;)V

    .line 131
    iget-object v1, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    invoke-virtual {p0}, Lcom/android/server/wifi/scanner/WifiScannerImpl;->getIfaceName()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mEventHandler:Landroid/os/Handler;

    const v4, 0x24012

    invoke-virtual {v1, v2, v4, v3}, Lcom/android/server/wifi/WifiMonitor;->deregisterHandler(Ljava/lang/String;ILandroid/os/Handler;)V

    .line 133
    iget-object v1, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    invoke-virtual {p0}, Lcom/android/server/wifi/scanner/WifiScannerImpl;->getIfaceName()Ljava/lang/String;

    move-result-object v2

    iget-object p0, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mEventHandler:Landroid/os/Handler;

    const v3, 0x24005

    invoke-virtual {v1, v2, v3, p0}, Lcom/android/server/wifi/WifiMonitor;->deregisterHandler(Ljava/lang/String;ILandroid/os/Handler;)V

    .line 135
    monitor-exit v0

    return-void

    :catchall_43
    move-exception p0

    monitor-exit v0
    :try_end_45
    .catchall {:try_start_3 .. :try_end_45} :catchall_43

    throw p0
.end method

.method protected dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 8

    .line 511
    const-string p1, "Latest native scan results nowMs = "

    iget-object p3, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mSettingsLock:Ljava/lang/Object;

    monitor-enter p3

    .line 512
    :try_start_5
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v0

    .line 513
    const-string v2, "WificondScannerImpl"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 514
    const-string p1, "Latest native scan results:"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 515
    iget-object p1, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mNativeScanResults:Ljava/util/ArrayList;

    if-eqz p1, :cond_42

    .line 516
    invoke-virtual {p1}, Ljava/util/ArrayList;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v2, Lcom/android/server/wifi/scanner/WificondScannerImpl$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lcom/android/server/wifi/scanner/WificondScannerImpl$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {p1, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p1

    .line 518
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 519
    invoke-static {p2, p1, v0, v1}, Landroid/net/wifi/util/ScanResultUtil;->dumpScanResults(Ljava/io/PrintWriter;Ljava/util/List;J)V

    goto :goto_42

    :catchall_40
    move-exception p0

    goto :goto_96

    .line 521
    :cond_42
    :goto_42
    const-string p1, "Latest native pno scan results:"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 522
    iget-object p1, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mNativePnoScanResults:Ljava/util/ArrayList;

    if-eqz p1, :cond_65

    .line 523
    invoke-virtual {p1}, Ljava/util/ArrayList;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v2, Lcom/android/server/wifi/scanner/WificondScannerImpl$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Lcom/android/server/wifi/scanner/WificondScannerImpl$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {p1, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p1

    .line 525
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 526
    invoke-static {p2, p1, v0, v1}, Landroid/net/wifi/util/ScanResultUtil;->dumpScanResults(Ljava/io/PrintWriter;Ljava/util/List;J)V

    .line 528
    :cond_65
    const-string p1, "Latest native scan results IEs:"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 529
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mNativeScanResults:Ljava/util/ArrayList;

    if-eqz p0, :cond_8f

    .line 530
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/4 v0, 0x0

    :cond_73
    :goto_73
    if-ge v0, p1, :cond_8f

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 v0, v0, 0x1

    check-cast v1, Lcom/android/server/wifi/ScanDetail;

    .line 531
    invoke-virtual {v1}, Lcom/android/server/wifi/ScanDetail;->getInformationElementRawData()[B

    move-result-object v2

    if-eqz v2, :cond_73

    .line 533
    invoke-virtual {v1}, Lcom/android/server/wifi/ScanDetail;->getInformationElementRawData()[B

    move-result-object v1

    .line 532
    invoke-static {v1}, Lcom/android/server/wifi/util/NativeUtil;->hexStringFromByteArray([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_73

    .line 537
    :cond_8f
    const-string p0, ""

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 538
    monitor-exit p3

    return-void

    :goto_96
    monitor-exit p3
    :try_end_97
    .catchall {:try_start_5 .. :try_end_97} :catchall_40

    throw p0
.end method

.method public getChannelHelper()Lcom/android/server/wifi/scanner/ChannelHelper;
    .registers 1

    .line 150
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mChannelHelper:Lcom/android/server/wifi/scanner/ChannelHelper;

    return-object p0
.end method

.method public getLatestBatchedScanResults(Z)[Landroid/net/wifi/WifiScanner$ScanData;
    .registers 2

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getLatestSingleScanResults()Landroid/net/wifi/WifiScanner$ScanData;
    .registers 1

    .line 261
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mLatestSingleScanResult:Landroid/net/wifi/WifiScanner$ScanData;

    return-object p0
.end method

.method public getScanCapabilities(Lcom/android/server/wifi/WifiNative$ScanCapabilities;)Z
    .registers 2

    const p0, 0x7fffffff

    .line 140
    iput p0, p1, Lcom/android/server/wifi/WifiNative$ScanCapabilities;->max_scan_cache_size:I

    const/16 p0, 0x10

    .line 141
    iput p0, p1, Lcom/android/server/wifi/WifiNative$ScanCapabilities;->max_scan_buckets:I

    const/16 p0, 0x20

    .line 142
    iput p0, p1, Lcom/android/server/wifi/WifiNative$ScanCapabilities;->max_ap_cache_per_scan:I

    const/16 p0, 0x8

    .line 143
    iput p0, p1, Lcom/android/server/wifi/WifiNative$ScanCapabilities;->max_rssi_sample_size:I

    const/16 p0, 0xa

    .line 144
    iput p0, p1, Lcom/android/server/wifi/WifiNative$ScanCapabilities;->max_scan_reporting_threshold:I

    const/4 p0, 0x1

    return p0
.end method

.method public handleMessage(Landroid/os/Message;)Z
    .registers 4

    .line 296
    iget v0, p1, Landroid/os/Message;->what:I

    sparse-switch v0, :sswitch_data_30

    goto :goto_2e

    .line 303
    :sswitch_6
    invoke-direct {p0}, Lcom/android/server/wifi/scanner/WificondScannerImpl;->pollLatestScanDataForPno()V

    goto :goto_2e

    .line 298
    :sswitch_a
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Scan failed: error code: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WificondScannerImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 299
    invoke-direct {p0}, Lcom/android/server/wifi/scanner/WificondScannerImpl;->cancelScanTimeout()V

    .line 300
    iget p1, p1, Landroid/os/Message;->arg1:I

    invoke-direct {p0, p1}, Lcom/android/server/wifi/scanner/WificondScannerImpl;->reportScanFailure(I)V

    goto :goto_2e

    .line 306
    :sswitch_28
    invoke-direct {p0}, Lcom/android/server/wifi/scanner/WificondScannerImpl;->cancelScanTimeout()V

    .line 307
    invoke-direct {p0}, Lcom/android/server/wifi/scanner/WificondScannerImpl;->pollLatestScanData()V

    :goto_2e
    const/4 p0, 0x1

    return p0

    :sswitch_data_30
    .sparse-switch
        0x24005 -> :sswitch_28
        0x24011 -> :sswitch_a
        0x24012 -> :sswitch_6
    .end sparse-switch
.end method

.method public isHwPnoSupported(Z)Z
    .registers 2

    .line 506
    invoke-direct {p0, p1}, Lcom/android/server/wifi/scanner/WificondScannerImpl;->isHwPnoScanRequired(Z)Z

    move-result p0

    return p0
.end method

.method public resetHwPnoList()Z
    .registers 3

    .line 491
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mSettingsLock:Ljava/lang/Object;

    monitor-enter v0

    .line 492
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mLastPnoScanSettings:Lcom/android/server/wifi/scanner/WificondScannerImpl$LastPnoScanSettings;

    if-nez v1, :cond_13

    .line 493
    const-string p0, "WificondScannerImpl"

    const-string v1, "No PNO scan running"

    invoke-static {p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    .line 494
    monitor-exit v0

    return p0

    :catchall_11
    move-exception p0

    goto :goto_1c

    :cond_13
    const/4 v1, 0x0

    .line 496
    iput-object v1, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mLastPnoScanSettings:Lcom/android/server/wifi/scanner/WificondScannerImpl$LastPnoScanSettings;

    .line 498
    invoke-direct {p0}, Lcom/android/server/wifi/scanner/WificondScannerImpl;->stopHwPnoScan()V

    const/4 p0, 0x1

    .line 499
    monitor-exit v0

    return p0

    .line 500
    :goto_1c
    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_3 .. :try_end_1d} :catchall_11

    throw p0
.end method

.method public setHwPnoList(Lcom/android/server/wifi/WifiNative$PnoSettings;Lcom/android/server/wifi/WifiNative$PnoEventHandler;)Z
    .registers 8

    .line 468
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mSettingsLock:Ljava/lang/Object;

    monitor-enter v0

    .line 469
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mLastPnoScanSettings:Lcom/android/server/wifi/scanner/WificondScannerImpl$LastPnoScanSettings;

    const/4 v2, 0x0

    if-eqz v1, :cond_13

    .line 470
    const-string p0, "WificondScannerImpl"

    const-string p1, "Already running a PNO scan"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 471
    monitor-exit v0

    return v2

    :catchall_11
    move-exception p0

    goto :goto_3f

    .line 473
    :cond_13
    iget-boolean v1, p1, Lcom/android/server/wifi/WifiNative$PnoSettings;->isConnected:Z

    invoke-direct {p0, v1}, Lcom/android/server/wifi/scanner/WificondScannerImpl;->isHwPnoScanRequired(Z)Z

    move-result v1

    if-nez v1, :cond_1d

    .line 474
    monitor-exit v0

    return v2

    .line 477
    :cond_1d
    new-instance v1, Lcom/android/server/wifi/scanner/WificondScannerImpl$LastPnoScanSettings;

    iget-object v2, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mClock:Lcom/android/server/wifi/Clock;

    .line 478
    invoke-virtual {v2}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootNanos()J

    move-result-wide v2

    iget-object v4, p1, Lcom/android/server/wifi/WifiNative$PnoSettings;->networkList:[Lcom/android/server/wifi/WifiNative$PnoNetwork;

    invoke-direct {v1, v2, v3, v4, p2}, Lcom/android/server/wifi/scanner/WificondScannerImpl$LastPnoScanSettings;-><init>(J[Lcom/android/server/wifi/WifiNative$PnoNetwork;Lcom/android/server/wifi/WifiNative$PnoEventHandler;)V

    iput-object v1, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mLastPnoScanSettings:Lcom/android/server/wifi/scanner/WificondScannerImpl$LastPnoScanSettings;

    .line 481
    invoke-direct {p0, p1}, Lcom/android/server/wifi/scanner/WificondScannerImpl;->startHwPnoScan(Lcom/android/server/wifi/WifiNative$PnoSettings;)Z

    move-result p1

    if-nez p1, :cond_3c

    .line 482
    const-string p1, "WificondScannerImpl"

    const-string p2, "Failed to start PNO scan"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 483
    invoke-direct {p0}, Lcom/android/server/wifi/scanner/WificondScannerImpl;->reportPnoScanFailure()V

    :cond_3c
    const/4 p0, 0x1

    .line 485
    monitor-exit v0

    return p0

    .line 486
    :goto_3f
    monitor-exit v0
    :try_end_40
    .catchall {:try_start_3 .. :try_end_40} :catchall_11

    throw p0
.end method

.method public startBatchedScan(Lcom/android/server/wifi/WifiNative$ScanSettings;Lcom/android/server/wifi/WifiNative$ScanEventHandler;)Z
    .registers 3

    .line 267
    const-string p0, "WificondScannerImpl"

    const-string p1, "startBatchedScan() is not supported"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0
.end method

.method public startSingleScan(Lcom/android/server/wifi/WifiNative$ScanSettings;Lcom/android/server/wifi/WifiNative$ScanEventHandler;)Z
    .registers 13

    const/4 v0, 0x0

    if-eqz p2, :cond_5

    if-nez p1, :cond_8

    :cond_5
    move-object v8, p2

    goto/16 :goto_109

    .line 161
    :cond_8
    iget-object v1, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mSettingsLock:Ljava/lang/Object;

    monitor-enter v1

    .line 162
    :try_start_b
    iget-object v2, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mLastScanSettings:Lcom/android/server/wifi/scanner/WificondScannerImpl$LastScanSettings;

    if-eqz v2, :cond_1c

    .line 163
    const-string p0, "WificondScannerImpl"

    const-string p1, "A single scan is already running"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 164
    monitor-exit v1

    return v0

    :catchall_18
    move-exception v0

    move-object p0, v0

    goto/16 :goto_107

    .line 167
    :cond_1c
    iget-object v2, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mChannelHelper:Lcom/android/server/wifi/scanner/ChannelHelper;

    invoke-virtual {v2}, Lcom/android/server/wifi/scanner/ChannelHelper;->createChannelCollection()Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;

    move-result-object v7

    move v2, v0

    move v6, v2

    .line 170
    :goto_24
    iget v3, p1, Lcom/android/server/wifi/WifiNative$ScanSettings;->num_buckets:I

    const/4 v9, 0x1

    if-ge v2, v3, :cond_3a

    .line 171
    iget-object v3, p1, Lcom/android/server/wifi/WifiNative$ScanSettings;->buckets:[Lcom/android/server/wifi/WifiNative$BucketSettings;

    aget-object v3, v3, v2

    .line 172
    iget v4, v3, Lcom/android/server/wifi/WifiNative$BucketSettings;->report_events:I

    and-int/lit8 v4, v4, 0x2

    if-eqz v4, :cond_34

    move v6, v9

    .line 176
    :cond_34
    invoke-virtual {v7, v3}, Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;->addChannels(Lcom/android/server/wifi/WifiNative$BucketSettings;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_24

    .line 179
    :cond_3a
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 180
    iget-object v3, p1, Lcom/android/server/wifi/WifiNative$ScanSettings;->hiddenNetworks:[Lcom/android/server/wifi/WifiNative$HiddenNetwork;

    if-eqz v3, :cond_89

    .line 182
    iget v3, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mMaxNumScanSsids:I

    if-gtz v3, :cond_56

    .line 186
    iget-object v3, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {p0}, Lcom/android/server/wifi/scanner/WifiScannerImpl;->getIfaceName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/android/server/wifi/WifiNative;->getMaxSsidsPerScan(Ljava/lang/String;)I

    move-result v3

    sub-int/2addr v3, v9

    iput v3, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mMaxNumScanSsids:I

    if-lez v3, :cond_58

    :cond_56
    move v4, v9

    goto :goto_5b

    :cond_58
    const/16 v3, 0x10

    move v4, v0

    .line 194
    :goto_5b
    iget-object v5, p1, Lcom/android/server/wifi/WifiNative$ScanSettings;->hiddenNetworks:[Lcom/android/server/wifi/WifiNative$HiddenNetwork;

    array-length v5, v5

    .line 195
    invoke-static {v5, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 196
    iget-object v5, p1, Lcom/android/server/wifi/WifiNative$ScanSettings;->hiddenNetworks:[Lcom/android/server/wifi/WifiNative$HiddenNetwork;

    array-length v8, v5

    if-eq v3, v8, :cond_6e

    iget v8, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mNextHiddenNetworkScanId:I

    array-length v5, v5

    if-ge v8, v5, :cond_6e

    if-nez v4, :cond_70

    .line 199
    :cond_6e
    iput v0, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mNextHiddenNetworkScanId:I

    .line 207
    :cond_70
    iget v4, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mNextHiddenNetworkScanId:I
    :try_end_72
    .catchall {:try_start_b .. :try_end_72} :catchall_18

    .line 212
    :goto_72
    iget-object v5, p1, Lcom/android/server/wifi/WifiNative$ScanSettings;->hiddenNetworks:[Lcom/android/server/wifi/WifiNative$HiddenNetwork;

    if-ge v0, v3, :cond_85

    .line 209
    :try_start_76
    array-length v8, v5

    rem-int v8, v4, v8

    aget-object v5, v5, v8

    iget-object v5, v5, Lcom/android/server/wifi/WifiNative$HiddenNetwork;->ssid:Ljava/lang/String;

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    add-int/lit8 v4, v4, 0x1

    goto :goto_72

    .line 212
    :cond_85
    array-length v0, v5

    rem-int/2addr v4, v0

    iput v4, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mNextHiddenNetworkScanId:I

    .line 214
    :cond_89
    new-instance v3, Lcom/android/server/wifi/scanner/WificondScannerImpl$LastScanSettings;

    iget-object v0, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mClock:Lcom/android/server/wifi/Clock;

    .line 215
    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootNanos()J

    move-result-wide v4

    move-object v8, p2

    invoke-direct/range {v3 .. v8}, Lcom/android/server/wifi/scanner/WificondScannerImpl$LastScanSettings;-><init>(JZLcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;Lcom/android/server/wifi/WifiNative$ScanEventHandler;)V

    iput-object v3, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mLastScanSettings:Lcom/android/server/wifi/scanner/WificondScannerImpl$LastScanSettings;

    .line 220
    invoke-virtual {v7}, Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_d3

    .line 221
    invoke-virtual {v7}, Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;->getScanFreqs()Ljava/util/Set;

    move-result-object v5

    move-object v6, v2

    .line 222
    iget-object v2, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    .line 223
    invoke-virtual {p0}, Lcom/android/server/wifi/scanner/WifiScannerImpl;->getIfaceName()Ljava/lang/String;

    move-result-object v3

    iget v4, p1, Lcom/android/server/wifi/WifiNative$ScanSettings;->scanType:I

    iget-boolean v7, p1, Lcom/android/server/wifi/WifiNative$ScanSettings;->enable6GhzRnr:Z

    iget-object v8, p1, Lcom/android/server/wifi/WifiNative$ScanSettings;->vendorIes:[B

    .line 222
    invoke-virtual/range {v2 .. v8}, Lcom/android/server/wifi/WifiNative;->scan(Ljava/lang/String;ILjava/util/Set;Ljava/util/List;Z[B)I

    move-result p1

    if-eqz p1, :cond_db

    .line 226
    const-string p2, "WificondScannerImpl"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Failed to start scan, freqs="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " status: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_db

    .line 232
    :cond_d3
    const-string p1, "WificondScannerImpl"

    const-string p2, "Failed to start scan because there is no available channel to scan"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, -0x1

    :cond_db
    :goto_db
    if-nez p1, :cond_fb

    .line 240
    new-instance p1, Lcom/android/server/wifi/scanner/WificondScannerImpl$1;

    invoke-direct {p1, p0}, Lcom/android/server/wifi/scanner/WificondScannerImpl$1;-><init>(Lcom/android/server/wifi/scanner/WificondScannerImpl;)V

    iput-object p1, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mScanTimeoutListener:Landroid/app/AlarmManager$OnAlarmListener;

    .line 246
    iget-object v2, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mAlarmManager:Landroid/app/AlarmManager;

    iget-object p1, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mClock:Lcom/android/server/wifi/Clock;

    .line 247
    invoke-virtual {p1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide p1

    const-wide/16 v3, 0x3a98

    add-long v4, p1, v3

    const-string v6, "WificondScannerImpl Scan Timeout"

    iget-object v7, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mScanTimeoutListener:Landroid/app/AlarmManager$OnAlarmListener;

    iget-object v8, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mEventHandler:Landroid/os/Handler;

    const/4 v3, 0x2

    .line 246
    invoke-virtual/range {v2 .. v8}, Landroid/app/AlarmManager;->set(IJLjava/lang/String;Landroid/app/AlarmManager$OnAlarmListener;Landroid/os/Handler;)V

    goto :goto_105

    .line 252
    :cond_fb
    iget-object p2, p0, Lcom/android/server/wifi/scanner/WificondScannerImpl;->mEventHandler:Landroid/os/Handler;

    new-instance v0, Lcom/android/server/wifi/scanner/WificondScannerImpl$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1}, Lcom/android/server/wifi/scanner/WificondScannerImpl$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/wifi/scanner/WificondScannerImpl;I)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 255
    :goto_105
    monitor-exit v1

    return v9

    .line 256
    :goto_107
    monitor-exit v1
    :try_end_108
    .catchall {:try_start_76 .. :try_end_108} :catchall_18

    throw p0

    .line 157
    :goto_109
    const-string p0, "WificondScannerImpl"

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "Invalid arguments for startSingleScan: settings="

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ",eventHandler="

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v0
.end method

.method public stopBatchedScan()V
    .registers 2

    .line 273
    const-string p0, "WificondScannerImpl"

    const-string v0, "stopBatchedScan() is not supported"

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
