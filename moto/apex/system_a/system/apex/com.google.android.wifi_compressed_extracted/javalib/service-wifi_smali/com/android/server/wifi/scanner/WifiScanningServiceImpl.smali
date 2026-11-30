.class public Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;
.super Landroid/net/wifi/IWifiScanner$Stub;
.source "WifiScanningServiceImpl.java"


# instance fields
.field private final mAlarmManager:Landroid/app/AlarmManager;

.field private mBackgroundScanStateMachine:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiBackgroundScanStateMachine;

.field private mBackgroundScheduler:Lcom/android/server/wifi/scanner/BackgroundScanScheduler;

.field private final mBatteryStats:Landroid/os/BatteryStatsManager;

.field private mChannelHelper:Lcom/android/server/wifi/scanner/ChannelHelper;

.field private final mClients:Landroid/util/ArrayMap;

.field private final mClock:Lcom/android/server/wifi/Clock;

.field private final mContext:Landroid/content/Context;

.field private final mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

.field private mIsScanning:Z

.field private final mLastCallerInfoManager:Lcom/android/server/wifi/util/LastCallerInfoManager;

.field private final mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

.field private mLog:Lcom/android/server/wifi/WifiLog;

.field private final mLooper:Landroid/os/Looper;

.field private mPnoScanStateMachine:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;

.field private mPreviousSchedule:Lcom/android/server/wifi/WifiNative$ScanSettings;

.field private final mScannerImplFactory:Lcom/android/server/wifi/scanner/WifiScannerImpl$WifiScannerImplFactory;

.field private final mScannerImpls:Ljava/util/Map;

.field private final mSingleScanListeners:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;

.field private mSingleScanStateMachine:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;

.field private mVerboseLoggingEnabled:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

.field private final mWifiManager:Landroid/net/wifi/WifiManager;

.field private final mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

.field private final mWifiNative:Lcom/android/server/wifi/WifiNative;

.field private final mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

.field private final mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;


# direct methods
.method public static synthetic $r8$lambda$2Mn7VcjOXT41ImZsm1lb2WNastM(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Ljava/util/List;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->lambda$getSingleScanResults$7()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$9e0zKKp4-Ey1aheug-0LlyOLkM4(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;Landroid/net/wifi/IScanDataListener;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->lambda$getCachedScanData$8(Landroid/net/wifi/IScanDataListener;)V

    return-void
.end method

.method public static synthetic $r8$lambda$D7Tbc9HtyFeQOA_o_OGB4hs_DeE(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;Ljava/lang/String;Ljava/lang/String;Landroid/net/wifi/IWifiScannerListener;I)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->lambda$stopPnoScan$10(Ljava/lang/String;Ljava/lang/String;Landroid/net/wifi/IWifiScannerListener;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$EEIqx0aoG67iAz3d7Le6CU3DiK0(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;Landroid/net/wifi/IWifiScannerListener;ILjava/lang/String;Ljava/lang/String;Landroid/net/wifi/WifiScanner$ScanSettings;Landroid/os/WorkSource;)V
    .registers 7

    .line 0
    invoke-direct/range {p0 .. p6}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->lambda$startScan$5(Landroid/net/wifi/IWifiScannerListener;ILjava/lang/String;Ljava/lang/String;Landroid/net/wifi/WifiScanner$ScanSettings;Landroid/os/WorkSource;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Nt_OUm_V65KI8eUcdCcPZdTlzjA(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->lambda$startService$11()V

    return-void
.end method

.method public static synthetic $r8$lambda$UAAt0ib5BF9o2Dr0342x3DvREmk(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;Landroid/net/wifi/IWifiScannerListener;ILjava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->lambda$unregisterScanListener$3(Landroid/net/wifi/IWifiScannerListener;ILjava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Vg1BFyMzM1Ze5Dpmyt5qOXNTqJc(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;I)[[Landroid/net/wifi/WifiScanner$ChannelSpec;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->lambda$getAvailableChannels$0(I)[[Landroid/net/wifi/WifiScanner$ChannelSpec;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$WeX4oCZsfQcOwsDy1Z2VxYVNf3Q(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;ILjava/lang/String;Landroid/net/wifi/IWifiScannerListener;Ljava/lang/String;Landroid/net/wifi/WifiScanner$ScanSettings;Landroid/net/wifi/WifiScanner$PnoSettings;)V
    .registers 7

    .line 0
    invoke-direct/range {p0 .. p6}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->lambda$startPnoScan$9(ILjava/lang/String;Landroid/net/wifi/IWifiScannerListener;Ljava/lang/String;Landroid/net/wifi/WifiScanner$ScanSettings;Landroid/net/wifi/WifiScanner$PnoSettings;)V

    return-void
.end method

.method public static synthetic $r8$lambda$kb-dBhVHnaoXnOJxwHHcwzSfV3M(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;ZIIILjava/lang/String;)V
    .registers 6

    .line 0
    invoke-direct/range {p0 .. p5}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->lambda$setScanningEnabled$1(ZIIILjava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$l75KO-iduzmBEglcEXnodYG_wqQ(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;Landroid/net/wifi/IWifiScannerListener;Ljava/lang/String;I)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->lambda$stopScan$6(Landroid/net/wifi/IWifiScannerListener;Ljava/lang/String;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$lN_ROSr1MheWhB7QGZ2oXnBqk-4(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;Landroid/net/wifi/IWifiScannerListener;ILjava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->lambda$registerScanListener$2(Landroid/net/wifi/IWifiScannerListener;ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ncuY04BWZWFOX_CMqqif3xIWQtM(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;Landroid/net/wifi/IWifiScannerListener;ILjava/lang/String;Ljava/lang/String;Landroid/net/wifi/WifiScanner$ScanSettings;Landroid/os/WorkSource;)V
    .registers 7

    .line 0
    invoke-direct/range {p0 .. p6}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->lambda$startBackgroundScan$4(Landroid/net/wifi/IWifiScannerListener;ILjava/lang/String;Ljava/lang/String;Landroid/net/wifi/WifiScanner$ScanSettings;Landroid/os/WorkSource;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmAlarmManager(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Landroid/app/AlarmManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mAlarmManager:Landroid/app/AlarmManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmBackgroundScanStateMachine(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiBackgroundScanStateMachine;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mBackgroundScanStateMachine:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiBackgroundScanStateMachine;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmBackgroundScheduler(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Lcom/android/server/wifi/scanner/BackgroundScanScheduler;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mBackgroundScheduler:Lcom/android/server/wifi/scanner/BackgroundScanScheduler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmBatteryStats(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Landroid/os/BatteryStatsManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mBatteryStats:Landroid/os/BatteryStatsManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmChannelHelper(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Lcom/android/server/wifi/scanner/ChannelHelper;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mChannelHelper:Lcom/android/server/wifi/scanner/ChannelHelper;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmClients(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Landroid/util/ArrayMap;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mClients:Landroid/util/ArrayMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmClock(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Lcom/android/server/wifi/Clock;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mClock:Lcom/android/server/wifi/Clock;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmContext(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Landroid/content/Context;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDeviceConfigFacade(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Lcom/android/server/wifi/DeviceConfigFacade;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLog(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Lcom/android/server/wifi/WifiLog;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mLog:Lcom/android/server/wifi/WifiLog;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPnoScanStateMachine(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mPnoScanStateMachine:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPreviousSchedule(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Lcom/android/server/wifi/WifiNative$ScanSettings;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mPreviousSchedule:Lcom/android/server/wifi/WifiNative$ScanSettings;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmScannerImpls(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Ljava/util/Map;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mScannerImpls:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSingleScanListeners(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mSingleScanListeners:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSingleScanStateMachine(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mSingleScanStateMachine:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiGlobals(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Lcom/android/server/wifi/WifiGlobals;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiManager(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Landroid/net/wifi/WifiManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mWifiManager:Landroid/net/wifi/WifiManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Lcom/android/server/wifi/WifiMetrics;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiThreadRunner(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Lcom/android/server/wifi/WifiThreadRunner;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmBackgroundScheduler(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;Lcom/android/server/wifi/scanner/BackgroundScanScheduler;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mBackgroundScheduler:Lcom/android/server/wifi/scanner/BackgroundScanScheduler;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmChannelHelper(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;Lcom/android/server/wifi/scanner/ChannelHelper;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mChannelHelper:Lcom/android/server/wifi/scanner/ChannelHelper;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIsScanning(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mIsScanning:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmPreviousSchedule(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;Lcom/android/server/wifi/WifiNative$ScanSettings;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mPreviousSchedule:Lcom/android/server/wifi/WifiNative$ScanSettings;

    return-void
.end method

.method static bridge synthetic -$$Nest$mcomputeWorkSource(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;Landroid/os/WorkSource;)Landroid/os/WorkSource;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->computeWorkSource(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;Landroid/os/WorkSource;)Landroid/os/WorkSource;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetWhatToStringInternal(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;I)Ljava/lang/String;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->getWhatToStringInternal(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$misVerboseLoggingEnabled(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->isVerboseLoggingEnabled()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mlocalLog(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->localLog(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smscanErrorCodeToDescriptionString(I)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->scanErrorCodeToDescriptionString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Landroid/content/Context;Landroid/os/Looper;Lcom/android/server/wifi/scanner/WifiScannerImpl$WifiScannerImplFactory;Landroid/os/BatteryStatsManager;Lcom/android/server/wifi/WifiInjector;)V
    .registers 9

    .line 696
    invoke-direct {p0}, Landroid/net/wifi/IWifiScanner$Stub;-><init>()V

    .line 105
    new-instance v0, Lcom/android/wifi/x/android/util/LocalLog;

    const/16 v1, 0x200

    invoke-direct {v0, v1}, Lcom/android/wifi/x/android/util/LocalLog;-><init>(I)V

    iput-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    .line 671
    new-instance v0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;-><init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl-IA;)V

    iput-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mSingleScanListeners:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;

    const/4 v0, 0x0

    .line 676
    iput-boolean v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mIsScanning:Z

    .line 692
    new-instance v2, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v2, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v2, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mVerboseLoggingEnabled:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 697
    iput-object p1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mContext:Landroid/content/Context;

    .line 698
    iput-object p2, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mLooper:Landroid/os/Looper;

    .line 699
    new-instance v0, Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v2, Landroid/os/Handler;

    invoke-direct {v2, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-direct {v0, v2}, Lcom/android/server/wifi/WifiThreadRunner;-><init>(Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    .line 700
    iput-object p3, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mScannerImplFactory:Lcom/android/server/wifi/scanner/WifiScannerImpl$WifiScannerImplFactory;

    .line 701
    iput-object p4, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mBatteryStats:Landroid/os/BatteryStatsManager;

    .line 702
    new-instance p2, Landroid/util/ArrayMap;

    invoke-direct {p2}, Landroid/util/ArrayMap;-><init>()V

    iput-object p2, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mClients:Landroid/util/ArrayMap;

    .line 703
    new-instance p2, Landroid/util/ArrayMap;

    invoke-direct {p2}, Landroid/util/ArrayMap;-><init>()V

    iput-object p2, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mScannerImpls:Ljava/util/Map;

    .line 704
    const-string p2, "alarm"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/app/AlarmManager;

    iput-object p2, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mAlarmManager:Landroid/app/AlarmManager;

    .line 705
    invoke-virtual {p5}, Lcom/android/server/wifi/WifiInjector;->getWifiMetrics()Lcom/android/server/wifi/WifiMetrics;

    move-result-object p2

    iput-object p2, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    .line 706
    invoke-virtual {p5}, Lcom/android/server/wifi/WifiInjector;->getClock()Lcom/android/server/wifi/Clock;

    move-result-object p2

    iput-object p2, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mClock:Lcom/android/server/wifi/Clock;

    .line 707
    const-string p2, "WifiScanningService"

    invoke-virtual {p5, p2}, Lcom/android/server/wifi/WifiInjector;->makeLog(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog;

    move-result-object p2

    iput-object p2, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mLog:Lcom/android/server/wifi/WifiLog;

    .line 708
    invoke-virtual {p5}, Lcom/android/server/wifi/WifiInjector;->getWifiPermissionsUtil()Lcom/android/server/wifi/util/WifiPermissionsUtil;

    move-result-object p2

    iput-object p2, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 709
    invoke-virtual {p5}, Lcom/android/server/wifi/WifiInjector;->getWifiNative()Lcom/android/server/wifi/WifiNative;

    move-result-object p2

    iput-object p2, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    .line 710
    invoke-virtual {p5}, Lcom/android/server/wifi/WifiInjector;->getDeviceConfigFacade()Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object p2

    iput-object p2, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    .line 711
    invoke-virtual {p5}, Lcom/android/server/wifi/WifiInjector;->getWifiGlobals()Lcom/android/server/wifi/WifiGlobals;

    move-result-object p2

    iput-object p2, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 714
    const-class p2, Landroid/net/wifi/WifiManager;

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/wifi/WifiManager;

    iput-object p1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mWifiManager:Landroid/net/wifi/WifiManager;

    .line 715
    iput-object v1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mPreviousSchedule:Lcom/android/server/wifi/WifiNative$ScanSettings;

    .line 716
    invoke-virtual {p5}, Lcom/android/server/wifi/WifiInjector;->getLastCallerInfoManager()Lcom/android/server/wifi/util/LastCallerInfoManager;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mLastCallerInfoManager:Lcom/android/server/wifi/util/LastCallerInfoManager;

    return-void
.end method

.method private computeWorkSource(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;Landroid/os/WorkSource;)Landroid/os/WorkSource;
    .registers 5

    if-eqz p2, :cond_d

    .line 808
    invoke-virtual {p2}, Landroid/os/WorkSource;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_d

    .line 809
    invoke-virtual {p2}, Landroid/os/WorkSource;->withoutNames()Landroid/os/WorkSource;

    move-result-object p0

    return-object p0

    .line 812
    :cond_d
    invoke-virtual {p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;->getUid()I

    move-result v0

    if-lez v0, :cond_1d

    .line 813
    new-instance p0, Landroid/os/WorkSource;

    invoke-virtual {p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;->getUid()I

    move-result p1

    invoke-direct {p0, p1}, Landroid/os/WorkSource;-><init>(I)V

    return-object p0

    .line 818
    :cond_1d
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unable to compute workSource for client: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", requested: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->loge(Ljava/lang/String;)V

    .line 820
    new-instance p0, Landroid/os/WorkSource;

    invoke-direct {p0}, Landroid/os/WorkSource;-><init>()V

    return-object p0
.end method

.method static describeForLog([Landroid/net/wifi/ScanResult;)Ljava/lang/String;
    .registers 3

    .line 3700
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "results="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length p0, p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static describeForLog([Landroid/net/wifi/WifiScanner$ScanData;)Ljava/lang/String;
    .registers 4

    .line 3690
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "results="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 3692
    :goto_8
    array-length v2, p0

    if-ge v1, v2, :cond_1f

    if-lez v1, :cond_12

    .line 3693
    const-string v2, ";"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3694
    :cond_12
    aget-object v2, p0, v1

    invoke-virtual {v2}, Landroid/net/wifi/WifiScanner$ScanData;->getResults()[Landroid/net/wifi/ScanResult;

    move-result-object v2

    array-length v2, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    .line 3696
    :cond_1f
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static describeTo(Ljava/lang/StringBuilder;Landroid/net/wifi/WifiScanner$PnoSettings;)Ljava/lang/String;
    .registers 5

    .line 3764
    const-string v0, "PnoSettings { "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " min5GhzRssi:"

    .line 3765
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p1, Landroid/net/wifi/WifiScanner$PnoSettings;->min5GHzRssi:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " min24GhzRssi:"

    .line 3766
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p1, Landroid/net/wifi/WifiScanner$PnoSettings;->min24GHzRssi:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " min6GhzRssi:"

    .line 3767
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p1, Landroid/net/wifi/WifiScanner$PnoSettings;->min6GHzRssi:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " scanIterations:"

    .line 3768
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p1, Landroid/net/wifi/WifiScanner$PnoSettings;->scanIterations:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " scanIntervalMultiplier:"

    .line 3769
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p1, Landroid/net/wifi/WifiScanner$PnoSettings;->scanIntervalMultiplier:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " isConnected:"

    .line 3770
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v0, p1, Landroid/net/wifi/WifiScanner$PnoSettings;->isConnected:Z

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " networks:[ "

    .line 3771
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3772
    iget-object v0, p1, Landroid/net/wifi/WifiScanner$PnoSettings;->networkList:[Landroid/net/wifi/WifiScanner$PnoSettings$PnoNetwork;

    if-eqz v0, :cond_5f

    const/4 v0, 0x0

    .line 3773
    :goto_4b
    iget-object v1, p1, Landroid/net/wifi/WifiScanner$PnoSettings;->networkList:[Landroid/net/wifi/WifiScanner$PnoSettings$PnoNetwork;

    array-length v2, v1

    if-ge v0, v2, :cond_5f

    .line 3774
    aget-object v1, v1, v0

    iget-object v1, v1, Landroid/net/wifi/WifiScanner$PnoSettings$PnoNetwork;->ssid:Ljava/lang/String;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1

    goto :goto_4b

    .line 3777
    :cond_5f
    const-string p1, " ] "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " } "

    .line 3778
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3779
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static describeTo(Ljava/lang/StringBuilder;Landroid/net/wifi/WifiScanner$ScanSettings;)Ljava/lang/String;
    .registers 5

    .line 3740
    const-string v0, "ScanSettings { "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " type:"

    .line 3741
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->type:I

    invoke-static {v0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->getScanTypeString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " band:"

    .line 3742
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->band:I

    invoke-static {v0}, Lcom/android/server/wifi/scanner/ChannelHelper;->bandToString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " ignoreLocationSettings:"

    .line 3743
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v0, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->ignoreLocationSettings:Z

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " period:"

    .line 3744
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->periodInMs:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " reportEvents:"

    .line 3745
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->reportEvents:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " numBssidsPerScan:"

    .line 3746
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->numBssidsPerScan:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " maxScansToCache:"

    .line 3747
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->maxScansToCache:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " rnrSetting:"

    .line 3748
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3749
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    const-string v1, "Not supported"

    if-eqz v0, :cond_69

    invoke-virtual {p1}, Landroid/net/wifi/WifiScanner$ScanSettings;->getRnrSetting()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_6a

    :cond_69
    move-object v0, v1

    .line 3748
    :goto_6a
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " 6GhzPscOnlyEnabled:"

    .line 3750
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3751
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_80

    invoke-virtual {p1}, Landroid/net/wifi/WifiScanner$ScanSettings;->is6GhzPscOnlyEnabled()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    .line 3750
    :cond_80
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " channels:[ "

    .line 3753
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3754
    iget-object v0, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->channels:[Landroid/net/wifi/WifiScanner$ChannelSpec;

    if-eqz v0, :cond_a1

    const/4 v0, 0x0

    .line 3755
    :goto_8d
    iget-object v1, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->channels:[Landroid/net/wifi/WifiScanner$ChannelSpec;

    array-length v2, v1

    if-ge v0, v2, :cond_a1

    .line 3756
    aget-object v1, v1, v0

    iget v1, v1, Landroid/net/wifi/WifiScanner$ChannelSpec;->frequency:I

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1

    goto :goto_8d

    .line 3759
    :cond_a1
    const-string p1, " ] "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " } "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3760
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private doesAnyExistingImplSatisfy(Lcom/android/server/wifi/scanner/WifiScannerImpl;)Z
    .registers 4

    .line 744
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mScannerImpls:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_26

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/scanner/WifiScannerImpl;

    .line 745
    invoke-virtual {v0}, Lcom/android/server/wifi/scanner/WifiScannerImpl;->getChannelHelper()Lcom/android/server/wifi/scanner/ChannelHelper;

    move-result-object v0

    invoke-virtual {p1}, Lcom/android/server/wifi/scanner/WifiScannerImpl;->getChannelHelper()Lcom/android/server/wifi/scanner/ChannelHelper;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/scanner/ChannelHelper;->satisfies(Lcom/android/server/wifi/scanner/ChannelHelper;)Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_26
    const/4 p0, 0x0

    return p0
.end method

.method private enforceNetworkStack(I)V
    .registers 5

    .line 556
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mContext:Landroid/content/Context;

    const/4 v0, -0x1

    const-string v1, "NetworkStack"

    const-string v2, "android.permission.NETWORK_STACK"

    invoke-virtual {p0, v2, v0, p1, v1}, Landroid/content/Context;->enforcePermission(Ljava/lang/String;IILjava/lang/String;)V

    return-void
.end method

.method private enforcePermission(ILjava/lang/String;Ljava/lang/String;ZZZ)V
    .registers 8

    .line 638
    :try_start_0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->enforceNetworkStack(I)V
    :try_end_3
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_3} :catch_4

    return-void

    :catch_4
    move-exception v0

    if-nez p4, :cond_13

    .line 645
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    move-object p4, p3

    move p3, p1

    move-object p1, p2

    move-object p2, p4

    move p4, p5

    move p5, p6

    invoke-virtual/range {p0 .. p5}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->enforceCanAccessScanResultsForWifiScanner(Ljava/lang/String;Ljava/lang/String;IZZ)V

    return-void

    .line 643
    :cond_13
    throw v0
.end method

.method static getScanTypeString(I)Ljava/lang/String;
    .registers 2

    if-eqz p0, :cond_15

    const/4 v0, 0x1

    if-eq p0, v0, :cond_12

    const/4 v0, 0x2

    if-ne p0, v0, :cond_b

    .line 3710
    const-string p0, "HIGH ACCURACY"

    return-object p0

    .line 3714
    :cond_b
    const-string v0, "Invalid scan type "

    invoke-static {v0, p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline6;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return-object p0

    .line 3708
    :cond_12
    const-string p0, "LOW POWER"

    return-object p0

    .line 3706
    :cond_15
    const-string p0, "LOW LATENCY"

    return-object p0
.end method

.method public static getVendorIesBytesFromVendorIesList(Ljava/util/List;)[B
    .registers 9

    .line 591
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return-object p0

    .line 594
    :cond_8
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/16 v4, 0x200

    if-eqz v3, :cond_3f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/wifi/ScanResult$InformationElement;

    add-int/lit8 v5, v2, 0x2

    .line 595
    iget-object v6, v3, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    array-length v6, v6

    add-int/2addr v5, v6

    if-le v5, v4, :cond_38

    .line 597
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "Total vendor IE len is larger than max len. Current len:"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "WifiScanningService"

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3f

    .line 600
    :cond_38
    iget-object v3, v3, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    array-length v3, v3

    add-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    goto :goto_e

    .line 603
    :cond_3f
    :goto_3f
    new-array v0, v2, [B

    .line 605
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    move v2, v1

    :goto_46
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_77

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/wifi/ScanResult$InformationElement;

    add-int/lit8 v5, v2, 0x2

    .line 606
    iget-object v6, v3, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    array-length v6, v6

    add-int/2addr v6, v5

    if-le v6, v4, :cond_5b

    goto :goto_77

    .line 610
    :cond_5b
    iget v6, v3, Landroid/net/wifi/ScanResult$InformationElement;->id:I

    int-to-byte v6, v6

    aput-byte v6, v0, v2

    add-int/lit8 v6, v2, 0x1

    .line 611
    iget-object v7, v3, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    array-length v7, v7

    int-to-byte v7, v7

    aput-byte v7, v0, v6

    .line 612
    iget-object v6, v3, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    iget-object v7, v3, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    array-length v7, v7

    invoke-static {v6, v1, v0, v5, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 614
    iget-object v3, v3, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    array-length v3, v3

    add-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    goto :goto_46

    :cond_77
    :goto_77
    return-object v0
.end method

.method private getWhatToStringInternal(I)Ljava/lang/String;
    .registers 3

    const p0, 0x2710e

    if-eq p1, p0, :cond_74

    packed-switch p1, :pswitch_data_78

    packed-switch p1, :pswitch_data_86

    packed-switch p1, :pswitch_data_8e

    packed-switch p1, :pswitch_data_aa

    packed-switch p1, :pswitch_data_b4

    .line 953
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "what:"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 949
    :pswitch_23
    const-string p0, "CMD_PNO_SCAN_FAILED"

    return-object p0

    .line 947
    :pswitch_26
    const-string p0, "CMD_PNO_NETWORK_FOUND"

    return-object p0

    .line 945
    :pswitch_29
    const-string p0, "CMD_SCAN_FAILED"

    return-object p0

    .line 943
    :pswitch_2c
    const-string p0, "CMD_SCAN_RESTARTED"

    return-object p0

    .line 941
    :pswitch_2f
    const-string p0, "CMD_SCAN_PAUSED"

    return-object p0

    .line 939
    :pswitch_32
    const-string p0, "CMD_FULL_SCAN_ALL_RESULTS"

    return-object p0

    .line 937
    :pswitch_35
    const-string p0, "CMD_FULL_SCAN_SINGLE_RESULT"

    return-object p0

    .line 935
    :pswitch_38
    const-string p0, "CMD_SCAN_RESULTS_AVAILABLE"

    return-object p0

    .line 933
    :pswitch_3b
    const-string p0, "WifiScanner.CMD_DISABLE"

    return-object p0

    .line 931
    :pswitch_3e
    const-string p0, "WifiScanner.CMD_ENABLE"

    return-object p0

    .line 929
    :pswitch_41
    const-string p0, "WifiScanner.CMD_GET_SINGLE_SCAN_RESULTS"

    return-object p0

    .line 927
    :pswitch_44
    const-string p0, "WifiScanner.CMD_DEREGISTER_SCAN_LISTENER"

    return-object p0

    .line 925
    :pswitch_47
    const-string p0, "WifiScanner.CMD_REGISTER_SCAN_LISTENER"

    return-object p0

    .line 923
    :pswitch_4a
    const-string p0, "WifiScanner.CMD_PNO_NETWORK_FOUND"

    return-object p0

    .line 921
    :pswitch_4d
    const-string p0, "WifiScanner.CMD_STOP_PNO_SCAN"

    return-object p0

    .line 919
    :pswitch_50
    const-string p0, "WifiScanner.CMD_START_PNO_SCAN"

    return-object p0

    .line 917
    :pswitch_53
    const-string p0, "WifiScanner.CMD_SINGLE_SCAN_COMPLETED"

    return-object p0

    .line 915
    :pswitch_56
    const-string p0, "WifiScanner.CMD_STOP_SINGLE_SCAN"

    return-object p0

    .line 913
    :pswitch_59
    const-string p0, "WifiScanner.CMD_START_SINGLE_SCAN"

    return-object p0

    .line 911
    :pswitch_5c
    const-string p0, "WifiScanner.CMD_FULL_SCAN_RESULT"

    return-object p0

    .line 909
    :pswitch_5f
    const-string p0, "WifiScanner.CMD_OP_FAILED"

    return-object p0

    .line 907
    :pswitch_62
    const-string p0, "WifiScanner.CMD_OP_SUCCEEDED"

    return-object p0

    .line 905
    :pswitch_65
    const-string p0, "WifiScanner.CMD_CACHED_SCAN_DATA"

    return-object p0

    .line 903
    :pswitch_68
    const-string p0, "WifiScanner.CMD_SCAN_RESULT"

    return-object p0

    .line 901
    :pswitch_6b
    const-string p0, "WifiScanner.CMD_GET_SCAN_RESULTS"

    return-object p0

    .line 899
    :pswitch_6e
    const-string p0, "WifiScanner.CMD_STOP_BACKGROUND_SCAN"

    return-object p0

    .line 897
    :pswitch_71
    const-string p0, "WifiScanner.CMD_START_BACKGROUND_SCAN"

    return-object p0

    .line 951
    :cond_74
    const-string p0, "CMD_SW_PNO_SCAN"

    return-object p0

    nop

    :pswitch_data_78
    .packed-switch 0x27002
        :pswitch_71
        :pswitch_6e
        :pswitch_6b
        :pswitch_68
        :pswitch_65
    .end packed-switch

    :pswitch_data_86
    .packed-switch 0x27011
        :pswitch_62
        :pswitch_5f
    .end packed-switch

    :pswitch_data_8e
    .packed-switch 0x27014
        :pswitch_5c
        :pswitch_59
        :pswitch_56
        :pswitch_53
        :pswitch_50
        :pswitch_4d
        :pswitch_4a
        :pswitch_47
        :pswitch_44
        :pswitch_41
        :pswitch_3e
        :pswitch_3b
    .end packed-switch

    :pswitch_data_aa
    .packed-switch 0x27100
        :pswitch_38
        :pswitch_35
        :pswitch_32
    .end packed-switch

    :pswitch_data_b4
    .packed-switch 0x27108
        :pswitch_2f
        :pswitch_2c
        :pswitch_29
        :pswitch_26
        :pswitch_23
    .end packed-switch
.end method

.method private isPlatformOrTargetSdkLessThanU(Ljava/lang/String;I)Z
    .registers 4

    .line 135
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x1

    return p0

    .line 138
    :cond_8
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    const/16 v0, 0x22

    invoke-virtual {p0, p1, v0, p2}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isTargetSdkLessThan(Ljava/lang/String;II)Z

    move-result p0

    return p0
.end method

.method private isPrivilegedMessage(I)Z
    .registers 5

    const p0, 0x2701e

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eq p1, p0, :cond_19

    const p0, 0x2701f

    if-eq p1, p0, :cond_19

    const p0, 0x27018

    if-eq p1, p0, :cond_19

    const p0, 0x27019

    if-ne p1, p0, :cond_17

    goto :goto_19

    :cond_17
    move p0, v1

    goto :goto_1a

    :cond_19
    :goto_19
    move p0, v0

    .line 568
    :goto_1a
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v2

    if-nez v2, :cond_2a

    if-nez p0, :cond_29

    const p0, 0x2701b

    if-ne p1, p0, :cond_28

    goto :goto_29

    :cond_28
    return v1

    :cond_29
    :goto_29
    return v0

    :cond_2a
    return p0
.end method

.method private isVerboseLoggingEnabled()Z
    .registers 1

    .line 552
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mVerboseLoggingEnabled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p0

    return p0
.end method

.method private synthetic lambda$getAvailableChannels$0(I)[[Landroid/net/wifi/WifiScanner$ChannelSpec;
    .registers 3

    .line 159
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mChannelHelper:Lcom/android/server/wifi/scanner/ChannelHelper;

    if-nez v0, :cond_16

    const/4 p0, 0x2

    new-array p0, p0, [I

    const/4 p1, 0x1

    const/4 v0, 0x0

    aput v0, p0, p1

    aput v0, p0, v0

    const-class p1, Landroid/net/wifi/WifiScanner$ChannelSpec;

    invoke-static {p1, p0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [[Landroid/net/wifi/WifiScanner$ChannelSpec;

    return-object p0

    .line 160
    :cond_16
    invoke-virtual {v0}, Lcom/android/server/wifi/scanner/ChannelHelper;->updateChannels()V

    .line 161
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mChannelHelper:Lcom/android/server/wifi/scanner/ChannelHelper;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/scanner/ChannelHelper;->getAvailableScanChannels(I)[[Landroid/net/wifi/WifiScanner$ChannelSpec;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getCachedScanData$8(Landroid/net/wifi/IScanDataListener;)V
    .registers 3

    .line 477
    :try_start_0
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiNative;->getCachedScanResultsFromAllClientIfaces()Landroid/net/wifi/WifiScanner$ScanData;

    move-result-object p0

    invoke-interface {p1, p0}, Landroid/net/wifi/IScanDataListener;->onResult(Landroid/net/wifi/WifiScanner$ScanData;)V
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_9} :catch_a

    return-void

    :catch_a
    move-exception p0

    .line 479
    const-string p1, "WifiScanningService"

    invoke-virtual {p0}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private synthetic lambda$getSingleScanResults$7()Ljava/util/List;
    .registers 1

    .line 458
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mSingleScanStateMachine:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;

    invoke-virtual {p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->filterCachedScanResultsByAge()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$registerScanListener$2(Landroid/net/wifi/IWifiScannerListener;ILjava/lang/String;Ljava/lang/String;)V
    .registers 13

    .line 242
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mClients:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, " AttributionTag "

    if-eqz v0, :cond_2a

    .line 243
    new-instance p4, Ljava/lang/StringBuilder;

    const-string v0, "duplicate client connection: "

    invoke-direct {p4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ", listener="

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->logw(Ljava/lang/String;)V

    return-void

    .line 247
    :cond_2a
    new-instance v2, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ExternalClientInfo;

    move-object v3, p0

    move-object v6, p1

    move v4, p2

    move-object v7, p3

    move-object v5, p4

    invoke-direct/range {v2 .. v7}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ExternalClientInfo;-><init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;ILjava/lang/String;Landroid/net/wifi/IWifiScannerListener;Ljava/lang/String;)V

    move-object v0, v3

    .line 249
    invoke-virtual {v2}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;->register()V

    .line 250
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "register scan listener: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->localLog(Ljava/lang/String;)V

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 251
    const-string v1, "registerScanListener"

    const/4 v3, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->logScanRequest(Ljava/lang/String;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;Landroid/os/WorkSource;Landroid/net/wifi/WifiScanner$ScanSettings;Landroid/net/wifi/WifiScanner$PnoSettings;)V

    .line 252
    iget-object p0, v0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mSingleScanListeners:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;

    const/4 p1, 0x0

    invoke-virtual {p0, v2, p1, p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;->addRequest(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;Landroid/os/WorkSource;Ljava/lang/Object;)V

    .line 253
    invoke-virtual {v2}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;->replySucceeded()V

    return-void
.end method

.method private synthetic lambda$setScanningEnabled$1(ZIIILjava/lang/String;)V
    .registers 13

    .line 208
    const-string v0, "WifiScanningService"

    if-eqz p1, :cond_1d

    .line 209
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "Received a request to enable scanning, UID = "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 210
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 209
    invoke-static {v0, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 211
    invoke-direct {p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->setupScannerImpls()V

    goto :goto_31

    .line 213
    :cond_1d
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Received a request to disable scanning, UID = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 214
    invoke-direct {p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->teardownScannerImpls()V

    .line 216
    :goto_31
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object p2

    .line 217
    iput p3, p2, Landroid/os/Message;->what:I

    .line 218
    iget-object p3, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mBackgroundScanStateMachine:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiBackgroundScanStateMachine;

    invoke-static {p2}, Landroid/os/Message;->obtain(Landroid/os/Message;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p3, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    .line 219
    iget-object p3, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mSingleScanStateMachine:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;

    invoke-static {p2}, Landroid/os/Message;->obtain(Landroid/os/Message;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p3, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    .line 220
    iget-object p3, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mPnoScanStateMachine:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;

    invoke-static {p2}, Landroid/os/Message;->obtain(Landroid/os/Message;)Landroid/os/Message;

    move-result-object p2

    invoke-virtual {p3, p2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    .line 221
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mLastCallerInfoManager:Lcom/android/server/wifi/util/LastCallerInfoManager;

    .line 222
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v3

    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v4

    const/4 v1, 0x1

    move v6, p1

    move v2, p4

    move-object v5, p5

    .line 221
    invoke-virtual/range {v0 .. v6}, Lcom/android/server/wifi/util/LastCallerInfoManager;->put(IIIILjava/lang/String;Z)V

    return-void
.end method

.method private synthetic lambda$startBackgroundScan$4(Landroid/net/wifi/IWifiScannerListener;ILjava/lang/String;Ljava/lang/String;Landroid/net/wifi/WifiScanner$ScanSettings;Landroid/os/WorkSource;)V
    .registers 14

    .line 300
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mClients:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ExternalClientInfo;

    if-nez v0, :cond_19

    .line 302
    new-instance v1, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ExternalClientInfo;

    move-object v2, p0

    move-object v5, p1

    move v3, p2

    move-object v4, p3

    move-object v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ExternalClientInfo;-><init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;ILjava/lang/String;Landroid/net/wifi/IWifiScannerListener;Ljava/lang/String;)V

    .line 303
    invoke-virtual {v1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;->register()V

    move-object v0, v1

    goto :goto_1e

    :cond_19
    move-object v2, p0

    move-object v5, p1

    move v3, p2

    move-object v4, p3

    move-object v6, p4

    .line 305
    :goto_1e
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "start background scan: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " package "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v2, p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->localLog(Ljava/lang/String;)V

    .line 306
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object p0

    const p1, 0x27002

    .line 307
    iput p1, p0, Landroid/os/Message;->what:I

    .line 308
    new-instance p1, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ScanParams;

    invoke-direct {p1, v5, p5, p6, v6}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ScanParams;-><init>(Landroid/net/wifi/IWifiScannerListener;Landroid/net/wifi/WifiScanner$ScanSettings;Landroid/os/WorkSource;Ljava/lang/String;)V

    iput-object p1, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 309
    iput v3, p0, Landroid/os/Message;->sendingUid:I

    .line 310
    iget-object p1, v2, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mBackgroundScanStateMachine:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiBackgroundScanStateMachine;

    invoke-virtual {p1, p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method private synthetic lambda$startPnoScan$9(ILjava/lang/String;Landroid/net/wifi/IWifiScannerListener;Ljava/lang/String;Landroid/net/wifi/WifiScanner$ScanSettings;Landroid/net/wifi/WifiScanner$PnoSettings;)V
    .registers 16

    .line 503
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ClientInfo[uid="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", package="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 505
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "start pno scan: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " AttributionTag "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->localLog(Ljava/lang/String;)V

    .line 506
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    const v1, 0x27018

    .line 507
    iput v1, v0, Landroid/os/Message;->what:I

    .line 508
    new-instance v2, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ScanParams;

    const/4 v6, 0x0

    move-object v7, p2

    move-object v3, p3

    move-object v8, p4

    move-object v4, p5

    move-object v5, p6

    invoke-direct/range {v2 .. v8}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ScanParams;-><init>(Landroid/net/wifi/IWifiScannerListener;Landroid/net/wifi/WifiScanner$ScanSettings;Landroid/net/wifi/WifiScanner$PnoSettings;Landroid/os/WorkSource;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v2, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 510
    iput p1, v0, Landroid/os/Message;->sendingUid:I

    .line 511
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mPnoScanStateMachine:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method private synthetic lambda$startScan$5(Landroid/net/wifi/IWifiScannerListener;ILjava/lang/String;Ljava/lang/String;Landroid/net/wifi/WifiScanner$ScanSettings;Landroid/os/WorkSource;)V
    .registers 14

    .line 401
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mClients:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ExternalClientInfo;

    if-nez v0, :cond_19

    .line 403
    new-instance v1, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ExternalClientInfo;

    move-object v2, p0

    move-object v5, p1

    move v3, p2

    move-object v4, p3

    move-object v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ExternalClientInfo;-><init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;ILjava/lang/String;Landroid/net/wifi/IWifiScannerListener;Ljava/lang/String;)V

    .line 404
    invoke-virtual {v1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;->register()V

    move-object v0, v1

    goto :goto_1e

    :cond_19
    move-object v2, p0

    move-object v5, p1

    move v3, p2

    move-object v4, p3

    move-object v6, p4

    .line 406
    :goto_1e
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "start scan: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " package "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " AttributionTag "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v2, p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->localLog(Ljava/lang/String;)V

    .line 408
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object p0

    const p1, 0x27015

    .line 409
    iput p1, p0, Landroid/os/Message;->what:I

    .line 410
    new-instance p1, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ScanParams;

    invoke-direct {p1, v5, p5, p6, v6}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ScanParams;-><init>(Landroid/net/wifi/IWifiScannerListener;Landroid/net/wifi/WifiScanner$ScanSettings;Landroid/os/WorkSource;Ljava/lang/String;)V

    iput-object p1, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 411
    iput v3, p0, Landroid/os/Message;->sendingUid:I

    .line 412
    iget-object p1, v2, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mSingleScanStateMachine:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;

    invoke-virtual {p1, p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method private synthetic lambda$startService$11()V
    .registers 3

    .line 721
    new-instance v0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$LocalService;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$LocalService;-><init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl-IA;)V

    const-class v1, Lcom/android/server/wifi/scanner/WifiScannerInternal;

    invoke-static {v1, v0}, Lcom/android/server/wifi/WifiLocalServices;->addService(Ljava/lang/Class;Ljava/lang/Object;)V

    .line 722
    new-instance v0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiBackgroundScanStateMachine;

    iget-object v1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mLooper:Landroid/os/Looper;

    invoke-direct {v0, p0, v1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiBackgroundScanStateMachine;-><init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mBackgroundScanStateMachine:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiBackgroundScanStateMachine;

    .line 723
    new-instance v0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;

    iget-object v1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mLooper:Landroid/os/Looper;

    invoke-direct {v0, p0, v1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;-><init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mSingleScanStateMachine:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;

    .line 724
    new-instance v0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;

    iget-object v1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mLooper:Landroid/os/Looper;

    invoke-direct {v0, p0, v1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;-><init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mPnoScanStateMachine:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;

    .line 726
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mBackgroundScanStateMachine:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiBackgroundScanStateMachine;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->start()V

    .line 727
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mSingleScanStateMachine:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->start()V

    .line 728
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mPnoScanStateMachine:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;

    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->start()V

    return-void
.end method

.method private synthetic lambda$stopPnoScan$10(Ljava/lang/String;Ljava/lang/String;Landroid/net/wifi/IWifiScannerListener;I)V
    .registers 7

    .line 533
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "stop pno scan: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " AttributionTag "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->localLog(Ljava/lang/String;)V

    .line 534
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object p1

    const v0, 0x27019

    .line 535
    iput v0, p1, Landroid/os/Message;->what:I

    .line 536
    new-instance v0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ScanParams;

    const/4 v1, 0x0

    invoke-direct {v0, p3, v1, v1, p2}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ScanParams;-><init>(Landroid/net/wifi/IWifiScannerListener;Landroid/net/wifi/WifiScanner$ScanSettings;Landroid/os/WorkSource;Ljava/lang/String;)V

    iput-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 537
    iput p4, p1, Landroid/os/Message;->sendingUid:I

    .line 538
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mPnoScanStateMachine:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method private synthetic lambda$stopScan$6(Landroid/net/wifi/IWifiScannerListener;Ljava/lang/String;I)V
    .registers 7

    .line 430
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mClients:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ExternalClientInfo;

    if-nez v0, :cond_1e

    .line 432
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "listener not found "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiScanningService"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 435
    :cond_1e
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "stop scan: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " AttributionTag "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->localLog(Ljava/lang/String;)V

    .line 436
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    const v1, 0x27016

    .line 437
    iput v1, v0, Landroid/os/Message;->what:I

    .line 438
    new-instance v1, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ScanParams;

    const/4 v2, 0x0

    invoke-direct {v1, p1, v2, v2, p2}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ScanParams;-><init>(Landroid/net/wifi/IWifiScannerListener;Landroid/net/wifi/WifiScanner$ScanSettings;Landroid/os/WorkSource;Ljava/lang/String;)V

    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 439
    iput p3, v0, Landroid/os/Message;->sendingUid:I

    .line 440
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mSingleScanStateMachine:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method

.method private synthetic lambda$unregisterScanListener$3(Landroid/net/wifi/IWifiScannerListener;ILjava/lang/String;)V
    .registers 11

    .line 272
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mClients:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ExternalClientInfo;

    if-nez v3, :cond_2d

    .line 274
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "no client registered: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ", listener="

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " AttributionTag "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->logw(Ljava/lang/String;)V

    return-void

    :cond_2d
    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 278
    const-string v2, "deregisterScanListener"

    const/4 v4, 0x0

    move-object v1, p0

    invoke-virtual/range {v1 .. v6}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->logScanRequest(Ljava/lang/String;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;Landroid/os/WorkSource;Landroid/net/wifi/WifiScanner$ScanSettings;Landroid/net/wifi/WifiScanner$PnoSettings;)V

    .line 279
    iget-object p0, v1, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mSingleScanListeners:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;

    invoke-virtual {p0, v3}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;->removeRequest(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;)Ljava/lang/Object;

    .line 280
    invoke-virtual {v3}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ExternalClientInfo;->cleanup()V

    return-void
.end method

.method private localLog(Ljava/lang/String;)V
    .registers 3

    .line 110
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    invoke-virtual {v0, p1}, Lcom/android/wifi/x/android/util/LocalLog;->log(Ljava/lang/String;)V

    .line 111
    invoke-direct {p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->isVerboseLoggingEnabled()Z

    move-result p0

    if-eqz p0, :cond_11

    .line 112
    const-string p0, "WifiScanningService"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_11
    return-void
.end method

.method private loge(Ljava/lang/String;)V
    .registers 4

    .line 122
    const-string v0, "WifiScanningService"

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 123
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/util/LocalLog;->log(Ljava/lang/String;)V

    return-void
.end method

.method private logw(Ljava/lang/String;)V
    .registers 4

    .line 117
    const-string v0, "WifiScanningService"

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 118
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/util/LocalLog;->log(Ljava/lang/String;)V

    return-void
.end method

.method private notifyFailure(Landroid/net/wifi/IWifiScannerListener;ILjava/lang/String;)V
    .registers 4

    .line 128
    :try_start_0
    invoke-interface {p1, p2, p3}, Landroid/net/wifi/IWifiScannerListener;->onFailure(ILjava/lang/String;)V
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_3} :catch_4

    return-void

    :catch_4
    move-exception p1

    .line 130
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, "failed to notify listener for failure"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->loge(Ljava/lang/String;)V

    return-void
.end method

.method private static scanErrorCodeToDescriptionString(I)Ljava/lang/String;
    .registers 1

    packed-switch p0, :pswitch_data_16

    .line 3735
    const-string p0, "Scan failed - unspecified reason"

    return-object p0

    .line 3724
    :pswitch_6
    const-string p0, "Scan failed - Device or resource busy"

    return-object p0

    .line 3726
    :pswitch_9
    const-string p0, "Scan aborted"

    return-object p0

    .line 3728
    :pswitch_c
    const-string p0, "Scan failed - No such device"

    return-object p0

    .line 3730
    :pswitch_f
    const-string p0, "Scan failed - invalid argument"

    return-object p0

    .line 3732
    :pswitch_12
    const-string p0, "Scan failed - Timeout"

    return-object p0

    nop

    :pswitch_data_16
    .packed-switch -0xa
        :pswitch_12
        :pswitch_f
        :pswitch_c
        :pswitch_9
        :pswitch_6
    .end packed-switch
.end method

.method private setupScannerImpls()V
    .registers 8

    .line 753
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiNative;->getClientInterfaceNames()Ljava/util/Set;

    move-result-object v0

    .line 754
    invoke-static {v0}, Lcom/android/server/wifi/util/ArrayUtils;->isEmpty(Ljava/util/Collection;)Z

    move-result v1

    if-eqz v1, :cond_12

    .line 755
    const-string v0, "Failed to retrieve client interface names"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->loge(Ljava/lang/String;)V

    return-void

    .line 758
    :cond_12
    iget-object v1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mScannerImpls:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    .line 759
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v3, "WifiScanningService"

    if-eqz v2, :cond_26

    .line 761
    const-string p0, "scanner impls already exists"

    invoke-static {v3, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 765
    :cond_26
    new-instance v2, Landroid/util/ArraySet;

    invoke-direct {v2, v1}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    .line 766
    invoke-interface {v2, v0}, Ljava/util/Set;->removeAll(Ljava/util/Collection;)Z

    .line 768
    new-instance v4, Landroid/util/ArraySet;

    invoke-direct {v4, v0}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    .line 769
    invoke-interface {v4, v1}, Ljava/util/Set;->removeAll(Ljava/util/Collection;)Z

    .line 771
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_66

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 772
    iget-object v2, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mScannerImpls:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/scanner/WifiScannerImpl;

    if-nez v2, :cond_51

    goto :goto_3a

    .line 774
    :cond_51
    invoke-virtual {v2}, Lcom/android/server/wifi/scanner/WifiScannerImpl;->cleanup()V

    .line 775
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "Removed an impl for "

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3a

    .line 777
    :cond_66
    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_cd

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 778
    iget-object v2, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mScannerImplFactory:Lcom/android/server/wifi/scanner/WifiScannerImpl$WifiScannerImplFactory;

    iget-object v4, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mContext:Landroid/content/Context;

    iget-object v5, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mLooper:Landroid/os/Looper;

    iget-object v6, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mClock:Lcom/android/server/wifi/Clock;

    invoke-interface {v2, v4, v5, v6, v1}, Lcom/android/server/wifi/scanner/WifiScannerImpl$WifiScannerImplFactory;->create(Landroid/content/Context;Landroid/os/Looper;Lcom/android/server/wifi/Clock;Ljava/lang/String;)Lcom/android/server/wifi/scanner/WifiScannerImpl;

    move-result-object v2

    if-nez v2, :cond_96

    .line 780
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "Failed to create scanner impl for "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->loge(Ljava/lang/String;)V

    goto :goto_6a

    .line 785
    :cond_96
    invoke-direct {p0, v2}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->doesAnyExistingImplSatisfy(Lcom/android/server/wifi/scanner/WifiScannerImpl;)Z

    move-result v4

    if-nez v4, :cond_b3

    .line 786
    iget-object v4, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mScannerImpls:Ljava/util/Map;

    invoke-interface {v4, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 787
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "Created a new impl for "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_6a

    .line 789
    :cond_b3
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "All the channels on the new impl for iface "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " are already satisfied by an existing impl. Skipping.."

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 791
    invoke-virtual {v2}, Lcom/android/server/wifi/scanner/WifiScannerImpl;->cleanup()V

    goto :goto_6a

    :cond_cd
    return-void
.end method

.method private shouldHideFromAppsForSingleScan(Landroid/net/wifi/WifiScanner$ScanSettings;)Z
    .registers 2

    if-nez p1, :cond_4

    const/4 p0, 0x0

    return p0

    .line 583
    :cond_4
    iget-boolean p0, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->hideFromAppOps:Z

    return p0
.end method

.method private shouldIgnoreLocationSettingsForSingleScan(Landroid/net/wifi/WifiScanner$ScanSettings;)Z
    .registers 2

    if-nez p1, :cond_4

    const/4 p0, 0x0

    return p0

    .line 577
    :cond_4
    iget-boolean p0, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->ignoreLocationSettings:Z

    return p0
.end method

.method private teardownScannerImpls()V
    .registers 5

    .line 797
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mScannerImpls:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 798
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/scanner/WifiScannerImpl;

    .line 799
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-nez v2, :cond_25

    goto :goto_a

    .line 801
    :cond_25
    invoke-virtual {v2}, Lcom/android/server/wifi/scanner/WifiScannerImpl;->cleanup()V

    .line 802
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Removed an impl for "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "WifiScanningService"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_a

    .line 804
    :cond_3c
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mScannerImpls:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method private static toString(ILandroid/net/wifi/WifiScanner$ScanSettings;)Ljava/lang/String;
    .registers 4

    .line 3574
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ScanSettings[uid="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 3575
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 3576
    const-string p0, ", period="

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->periodInMs:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 3577
    const-string p0, ", report="

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->reportEvents:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 3578
    iget p0, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->reportEvents:I

    if-nez p0, :cond_3f

    iget p0, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->numBssidsPerScan:I

    if-lez p0, :cond_3f

    iget p0, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->maxScansToCache:I

    const/4 v1, 0x1

    if-le p0, v1, :cond_3f

    .line 3581
    const-string p0, ", batch="

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->maxScansToCache:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 3582
    const-string p0, ", numAP="

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->numBssidsPerScan:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 3584
    :cond_3f
    const-string p0, ", "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/android/server/wifi/scanner/ChannelHelper;->toString(Landroid/net/wifi/WifiScanner$ScanSettings;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3585
    const-string p0, "]"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3587
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method protected dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 11

    .line 3592
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.DUMP"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_31

    .line 3594
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Permission Denial: can\'t dump WifiScanner from from pid="

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 3595
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", uid="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3596
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " without permission android.permission.DUMP"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 3594
    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void

    .line 3601
    :cond_31
    const-string v0, "WifiScanningService - Log Begin ----"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3602
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/wifi/x/android/util/LocalLog;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 3603
    const-string v0, "WifiScanningService - Log End ----"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3604
    invoke-virtual {p2}, Ljava/io/PrintWriter;->println()V

    .line 3605
    const-string v0, "clients:"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3606
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mClients:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_52
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const-string v2, "  "

    if-eqz v1, :cond_70

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;

    .line 3607
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_52

    .line 3609
    :cond_70
    const-string v0, "listeners:"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3610
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mClients:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_7f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_b9

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;

    .line 3611
    iget-object v3, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mBackgroundScanStateMachine:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiBackgroundScanStateMachine;

    .line 3612
    invoke-virtual {v3, v1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiBackgroundScanStateMachine;->getBackgroundScanSettings(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;)Ljava/util/Collection;

    move-result-object v3

    .line 3613
    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_95
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7f

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/wifi/WifiScanner$ScanSettings;

    .line 3614
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;->-$$Nest$fgetmUid(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;)I

    move-result v6

    invoke-static {v6, v4}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->toString(ILandroid/net/wifi/WifiScanner$ScanSettings;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_95

    .line 3617
    :cond_b9
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mBackgroundScheduler:Lcom/android/server/wifi/scanner/BackgroundScanScheduler;

    if-eqz v0, :cond_145

    .line 3618
    invoke-virtual {v0}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->getSchedule()Lcom/android/server/wifi/WifiNative$ScanSettings;

    move-result-object v0

    if-eqz v0, :cond_145

    .line 3620
    const-string v1, "schedule:"

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3621
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "  base period: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, v0, Lcom/android/server/wifi/WifiNative$ScanSettings;->base_period_ms:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3622
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "  max ap per scan: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, v0, Lcom/android/server/wifi/WifiNative$ScanSettings;->max_ap_per_scan:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3623
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "  batched scans: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, v0, Lcom/android/server/wifi/WifiNative$ScanSettings;->report_threshold_num_scans:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3624
    const-string v1, "  buckets:"

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 3625
    :goto_107
    iget v2, v0, Lcom/android/server/wifi/WifiNative$ScanSettings;->num_buckets:I

    if-ge v1, v2, :cond_145

    .line 3626
    iget-object v2, v0, Lcom/android/server/wifi/WifiNative$ScanSettings;->buckets:[Lcom/android/server/wifi/WifiNative$BucketSettings;

    aget-object v2, v2, v1

    .line 3627
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "    bucket "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v4, v2, Lcom/android/server/wifi/WifiNative$BucketSettings;->bucket:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v2, Lcom/android/server/wifi/WifiNative$BucketSettings;->period_ms:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "ms)["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v2, Lcom/android/server/wifi/WifiNative$BucketSettings;->report_events:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "]: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3629
    invoke-static {v2}, Lcom/android/server/wifi/scanner/ChannelHelper;->toString(Lcom/android/server/wifi/WifiNative$BucketSettings;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 3627
    invoke-virtual {p2, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_107

    .line 3633
    :cond_145
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mPnoScanStateMachine:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;

    if-eqz v0, :cond_14c

    .line 3634
    invoke-virtual {v0, p1, p2, p3}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 3636
    :cond_14c
    invoke-virtual {p2}, Ljava/io/PrintWriter;->println()V

    .line 3638
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mChannelHelper:Lcom/android/server/wifi/scanner/ChannelHelper;

    if-eqz v0, :cond_159

    .line 3639
    invoke-virtual {v0, p1, p2, p3}, Lcom/android/server/wifi/scanner/ChannelHelper;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 3640
    invoke-virtual {p2}, Ljava/io/PrintWriter;->println()V

    .line 3643
    :cond_159
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mSingleScanStateMachine:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;

    if-eqz v0, :cond_18d

    .line 3644
    invoke-virtual {v0, p1, p2, p3}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 3645
    invoke-virtual {p2}, Ljava/io/PrintWriter;->println()V

    .line 3646
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mSingleScanStateMachine:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;

    invoke-virtual {v0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->getCachedScanResultsAsList()Ljava/util/List;

    move-result-object v0

    .line 3647
    iget-object v1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v1

    .line 3648
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Latest scan results nowMs = "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "WifiScanningService"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3649
    const-string v3, "Latest scan results:"

    invoke-virtual {p2, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3650
    invoke-static {p2, v0, v1, v2}, Landroid/net/wifi/util/ScanResultUtil;->dumpScanResults(Ljava/io/PrintWriter;Ljava/util/List;J)V

    .line 3651
    invoke-virtual {p2}, Ljava/io/PrintWriter;->println()V

    .line 3653
    :cond_18d
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mScannerImpls:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_197
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1a7

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/scanner/WifiScannerImpl;

    .line 3654
    invoke-virtual {v0, p1, p2, p3}, Lcom/android/server/wifi/scanner/WifiScannerImpl;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    goto :goto_197

    :cond_1a7
    return-void
.end method

.method public enableVerboseLogging(Z)V
    .registers 4

    .line 544
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkSettingsPermission(I)Z

    move-result v0

    if-nez v0, :cond_d

    return-void

    .line 547
    :cond_d
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mVerboseLoggingEnabled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 548
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "enableVerboseLogging: uid="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " enabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->localLog(Ljava/lang/String;)V

    return-void
.end method

.method public getAvailableChannels(ILjava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    .registers 15

    .line 145
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    .line 146
    invoke-direct {p0, p2, v1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->isPlatformOrTargetSdkLessThanU(Ljava/lang/String;I)Z

    move-result v0

    const/4 v7, 0x1

    if-eqz v0, :cond_22

    .line 147
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v8

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    move-object v2, p2

    move-object v3, p3

    .line 149
    :try_start_15
    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->enforcePermission(ILjava/lang/String;Ljava/lang/String;ZZZ)V
    :try_end_18
    .catchall {:try_start_15 .. :try_end_18} :catchall_1c

    .line 151
    invoke-static {v8, v9}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    goto :goto_32

    :catchall_1c
    move-exception v0

    move-object p0, v0

    invoke-static {v8, v9}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 152
    throw p0

    :cond_22
    move-object v0, p0

    .line 154
    iget-object p0, v0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    const-string p2, "EXTRA_PARAM_KEY_ATTRIBUTION_SOURCE"

    .line 155
    invoke-virtual {p4, p2}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p2

    check-cast p2, Landroid/content/AttributionSource;

    const-string p3, "WifiScanningService getAvailableChannels"

    .line 154
    invoke-virtual {p0, p2, v7, p3}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->enforceNearbyDevicesPermission(Landroid/content/AttributionSource;ZLjava/lang/String;)V

    .line 158
    :goto_32
    iget-object p0, v0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance p2, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda9;

    invoke-direct {p2, v0, p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda9;-><init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;I)V

    const/4 p1, 0x2

    new-array p3, p1, [I

    const/4 p4, 0x0

    aput p4, p3, v7

    aput p4, p3, p4

    const-class v1, Landroid/net/wifi/WifiScanner$ChannelSpec;

    invoke-static {v1, p3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, [[Landroid/net/wifi/WifiScanner$ChannelSpec;

    const-string v1, "WifiScanningService#getAvailableChannels"

    invoke-virtual {p0, p2, p3, v1}, Lcom/android/server/wifi/WifiThreadRunner;->call(Ljava/util/function/Supplier;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [[Landroid/net/wifi/WifiScanner$ChannelSpec;

    if-nez p0, :cond_61

    .line 164
    new-array p0, p1, [I

    aput p4, p0, v7

    aput p4, p0, p4

    const-class p1, Landroid/net/wifi/WifiScanner$ChannelSpec;

    invoke-static {p1, p0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [[Landroid/net/wifi/WifiScanner$ChannelSpec;

    .line 167
    :cond_61
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    move p2, p4

    .line 168
    :goto_67
    array-length p3, p0

    if-ge p2, p3, :cond_81

    .line 169
    aget-object p3, p0, p2

    array-length v1, p3

    move v2, p4

    :goto_6e
    if-ge v2, v1, :cond_7e

    aget-object v3, p3, v2

    .line 170
    iget v3, v3, Landroid/net/wifi/WifiScanner$ChannelSpec;->frequency:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_6e

    :cond_7e
    add-int/lit8 p2, p2, 0x1

    goto :goto_67

    .line 173
    :cond_81
    new-instance p0, Landroid/os/Bundle;

    invoke-direct {p0}, Landroid/os/Bundle;-><init>()V

    .line 174
    const-string p2, "Channels"

    invoke-virtual {p0, p2, p1}, Landroid/os/Bundle;->putIntegerArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 175
    iget-object p1, v0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mLog:Lcom/android/server/wifi/WifiLog;

    const-string p2, "getAvailableChannels uid=%"

    invoke-interface {p1, p2}, Lcom/android/server/wifi/WifiLog;->trace(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object p1

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p2

    int-to-long p2, p2

    invoke-interface {p1, p2, p3}, Lcom/android/server/wifi/WifiLog$LogMessage;->c(J)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object p1

    invoke-interface {p1}, Lcom/android/server/wifi/WifiLog$LogMessage;->flush()V

    return-object p0
.end method

.method public getCachedScanData(Ljava/lang/String;Ljava/lang/String;Landroid/net/wifi/IScanDataListener;)V
    .registers 12

    .line 469
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "get single scan result: package "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " AttributionTag "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->localLog(Ljava/lang/String;)V

    .line 471
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v2

    .line 472
    const-string v0, "listener cannot be null"

    invoke-static {p3, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v5, 0x0

    move-object v1, p0

    move-object v3, p1

    move-object v4, p2

    .line 473
    invoke-direct/range {v1 .. v7}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->enforcePermission(ILjava/lang/String;Ljava/lang/String;ZZZ)V

    .line 475
    iget-object p0, v1, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance p1, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda1;

    invoke-direct {p1, v1, p3}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;Landroid/net/wifi/IScanDataListener;)V

    const-string p2, "WifiScanningService#getCachedScanData"

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    return-void
.end method

.method public getScanResults(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 12

    .line 343
    const-string v0, " AttributionTag "

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v2

    const v8, 0x27004

    .line 346
    :try_start_9
    invoke-direct {p0, v8}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->isPrivilegedMessage(I)Z

    move-result v5
    :try_end_d
    .catch Ljava/lang/SecurityException; {:try_start_9 .. :try_end_d} :catch_33

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v1, p0

    move-object v3, p1

    move-object v4, p2

    .line 345
    :try_start_12
    invoke-direct/range {v1 .. v7}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->enforcePermission(ILjava/lang/String;Ljava/lang/String;ZZZ)V
    :try_end_15
    .catch Ljava/lang/SecurityException; {:try_start_12 .. :try_end_15} :catch_36

    .line 353
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "get scan result: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->localLog(Ljava/lang/String;)V

    .line 354
    iget-object p0, v1, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mBackgroundScanStateMachine:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiBackgroundScanStateMachine;

    invoke-virtual {p0, v8}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(I)V

    const/4 p0, 0x1

    return p0

    :catch_33
    move-object v1, p0

    move-object v3, p1

    move-object v4, p2

    .line 349
    :catch_36
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "getScanResults: failed to authorize app: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " uid "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->localLog(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method public getSingleScanResults(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .registers 12

    .line 446
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "get single scan result: package "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " AttributionTag "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->localLog(Ljava/lang/String;)V

    .line 448
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v3

    const v0, 0x27004

    .line 451
    :try_start_20
    invoke-direct {p0, v0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->isPrivilegedMessage(I)Z

    move-result v6
    :try_end_24
    .catch Ljava/lang/SecurityException; {:try_start_20 .. :try_end_24} :catch_41

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v2, p0

    move-object v4, p1

    move-object v5, p2

    .line 450
    :try_start_29
    invoke-direct/range {v2 .. v8}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->enforcePermission(ILjava/lang/String;Ljava/lang/String;ZZZ)V
    :try_end_2c
    .catch Ljava/lang/SecurityException; {:try_start_29 .. :try_end_2c} :catch_44

    .line 458
    iget-object p0, v2, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance p1, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda0;

    invoke-direct {p1, v2}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)V

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    const-string v0, "WifiScanningService#getSingleScanResults"

    invoke-virtual {p0, p1, p2, v0}, Lcom/android/server/wifi/WifiThreadRunner;->call(Ljava/util/function/Supplier;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0

    :catch_41
    move-object v2, p0

    move-object v4, p1

    move-object v5, p2

    .line 454
    :catch_44
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "getSingleScanResults: failed to authorize app: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " uid "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v2, p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->localLog(Ljava/lang/String;)V

    .line 456
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method public isScanning()Z
    .registers 3

    .line 186
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 187
    iget-object v1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkCallersHardwareLocationPermission(I)Z

    move-result v1

    if-eqz v1, :cond_f

    .line 191
    iget-boolean p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mIsScanning:Z

    return p0

    .line 188
    :cond_f
    const-string p0, "UID "

    const-string v1, " does not have hardware Location permission"

    invoke-static {p0, v0, v1}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;ILjava/lang/Object;)V

    const/4 p0, 0x0

    return p0
.end method

.method logCallback(Ljava/lang/String;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;Ljava/lang/String;)V
    .registers 5

    .line 3679
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 3680
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": "

    .line 3681
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez p2, :cond_12

    .line 3682
    const-string p1, "ClientInfo[unknown]"

    goto :goto_16

    :cond_12
    invoke-virtual {p2}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_16
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p3, :cond_23

    .line 3684
    const-string p1, ","

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3686
    :cond_23
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->localLog(Ljava/lang/String;)V

    return-void
.end method

.method logScanRequest(Ljava/lang/String;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;Landroid/os/WorkSource;Landroid/net/wifi/WifiScanner$ScanSettings;Landroid/net/wifi/WifiScanner$PnoSettings;)V
    .registers 7

    .line 3660
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 3661
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": "

    .line 3662
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez p2, :cond_12

    .line 3663
    const-string p1, "ClientInfo[unknown]"

    goto :goto_16

    :cond_12
    invoke-virtual {p2}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_16
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p3, :cond_23

    .line 3665
    const-string p1, ","

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 3667
    :cond_23
    const-string p1, ", "

    if-eqz p4, :cond_2d

    .line 3668
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3669
    invoke-static {v0, p4}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->describeTo(Ljava/lang/StringBuilder;Landroid/net/wifi/WifiScanner$ScanSettings;)Ljava/lang/String;

    :cond_2d
    if-eqz p5, :cond_35

    .line 3672
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3673
    invoke-static {v0, p5}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->describeTo(Ljava/lang/StringBuilder;Landroid/net/wifi/WifiScanner$PnoSettings;)Ljava/lang/String;

    .line 3675
    :cond_35
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->localLog(Ljava/lang/String;)V

    return-void
.end method

.method public registerScanListener(Landroid/net/wifi/IWifiScannerListener;Ljava/lang/String;Ljava/lang/String;)V
    .registers 11

    .line 230
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    const v0, 0x2701b

    .line 233
    :try_start_7
    invoke-direct {p0, v0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->isPrivilegedMessage(I)Z

    move-result v4
    :try_end_b
    .catch Ljava/lang/SecurityException; {:try_start_7 .. :try_end_b} :catch_28

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    move-object v2, p2

    move-object v3, p3

    .line 232
    :try_start_10
    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->enforcePermission(ILjava/lang/String;Ljava/lang/String;ZZZ)V
    :try_end_13
    .catch Ljava/lang/SecurityException; {:try_start_10 .. :try_end_13} :catch_25

    .line 241
    iget-object p0, v0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    move-object v4, v3

    move v3, v1

    move-object v1, v0

    new-instance v0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda11;

    move-object v5, v2

    move-object v2, p1

    invoke-direct/range {v0 .. v5}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda11;-><init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;Landroid/net/wifi/IWifiScannerListener;ILjava/lang/String;Ljava/lang/String;)V

    const-string p1, "WifiScanningService#registerScanListener"

    invoke-virtual {p0, v0, p1}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    return-void

    :catch_25
    move-object v5, v2

    :goto_26
    move-object v2, p1

    goto :goto_2c

    :catch_28
    move-object v0, p0

    move-object v5, p2

    move-object v3, p3

    goto :goto_26

    .line 236
    :goto_2c
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "registerScanListener: failed to authorize app: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " uid "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " AttributionTag "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->localLog(Ljava/lang/String;)V

    const/4 p0, -0x4

    .line 238
    const-string p1, "Not authorized"

    invoke-direct {v0, v2, p0, p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->notifyFailure(Landroid/net/wifi/IWifiScannerListener;ILjava/lang/String;)V

    return-void
.end method

.method public setScanningEnabled(ZILjava/lang/String;)Z
    .registers 12

    .line 196
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    if-eqz p1, :cond_b

    const v0, 0x2701e

    :goto_9
    move v7, v0

    goto :goto_f

    :cond_b
    const v0, 0x2701f

    goto :goto_9

    .line 199
    :goto_f
    :try_start_f
    invoke-direct {p0, v7}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->isPrivilegedMessage(I)Z

    move-result v4
    :try_end_13
    .catch Ljava/lang/SecurityException; {:try_start_f .. :try_end_13} :catch_50

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move-object v2, p3

    :try_start_18
    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->enforcePermission(ILjava/lang/String;Ljava/lang/String;ZZZ)V
    :try_end_1b
    .catch Ljava/lang/SecurityException; {:try_start_18 .. :try_end_1b} :catch_52

    .line 206
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p3, "enable scan: package "

    invoke-direct {p0, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, " tid "

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, " enable "

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->localLog(Ljava/lang/String;)V

    .line 207
    iget-object p0, v0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    move v3, v1

    move-object v1, v0

    new-instance v0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda8;

    move v5, p2

    move-object v6, v2

    move v4, v7

    move v2, p1

    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda8;-><init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;ZIIILjava/lang/String;)V

    const-string p1, "WifiScanningService#setScanningEnabled"

    invoke-virtual {p0, v0, p1}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    const/4 p0, 0x1

    return p0

    :catch_50
    move-object v0, p0

    move-object v2, p3

    .line 202
    :catch_52
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "setScanningEnabled: failed to authorize app: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " uid "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->localLog(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method public startBackgroundScan(Landroid/net/wifi/IWifiScannerListener;Landroid/net/wifi/WifiScanner$ScanSettings;Landroid/os/WorkSource;Ljava/lang/String;Ljava/lang/String;)V
    .registers 14

    .line 288
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    const v0, 0x27002

    .line 291
    :try_start_7
    invoke-direct {p0, v0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->isPrivilegedMessage(I)Z

    move-result v4
    :try_end_b
    .catch Ljava/lang/SecurityException; {:try_start_7 .. :try_end_b} :catch_2a

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    move-object v2, p4

    move-object v3, p5

    .line 290
    :try_start_10
    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->enforcePermission(ILjava/lang/String;Ljava/lang/String;ZZZ)V
    :try_end_13
    .catch Ljava/lang/SecurityException; {:try_start_10 .. :try_end_13} :catch_27

    .line 299
    iget-object p0, v0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    move-object v5, v3

    move v3, v1

    move-object v1, v0

    new-instance v0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda6;

    move-object v6, p2

    move-object v7, p3

    move-object v4, v2

    move-object v2, p1

    invoke-direct/range {v0 .. v7}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda6;-><init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;Landroid/net/wifi/IWifiScannerListener;ILjava/lang/String;Ljava/lang/String;Landroid/net/wifi/WifiScanner$ScanSettings;Landroid/os/WorkSource;)V

    const-string p1, "WifiScanningService#startBackgroundScan"

    invoke-virtual {p0, v0, p1}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    return-void

    :catch_27
    move-object v4, v2

    :goto_28
    move-object v2, p1

    goto :goto_2d

    :catch_2a
    move-object v0, p0

    move-object v4, p4

    goto :goto_28

    .line 294
    :goto_2d
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "startBackgroundScan: failed to authorize app: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " uid "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->localLog(Ljava/lang/String;)V

    const/4 p0, -0x4

    .line 296
    const-string p1, "Not authorized"

    invoke-direct {v0, v2, p0, p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->notifyFailure(Landroid/net/wifi/IWifiScannerListener;ILjava/lang/String;)V

    return-void
.end method

.method public startPnoScan(Landroid/net/wifi/IWifiScannerListener;Landroid/net/wifi/WifiScanner$ScanSettings;Landroid/net/wifi/WifiScanner$PnoSettings;Ljava/lang/String;Ljava/lang/String;)V
    .registers 14

    .line 487
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    if-nez p1, :cond_e

    .line 489
    const-string p0, "WifiScanningService"

    const-string p1, "listener is null"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_e
    const v0, 0x27018

    .line 494
    :try_start_11
    invoke-direct {p0, v0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->isPrivilegedMessage(I)Z

    move-result v4
    :try_end_15
    .catch Ljava/lang/SecurityException; {:try_start_11 .. :try_end_15} :catch_33

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    move-object v2, p4

    move-object v3, p5

    .line 493
    :try_start_1a
    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->enforcePermission(ILjava/lang/String;Ljava/lang/String;ZZZ)V
    :try_end_1d
    .catch Ljava/lang/SecurityException; {:try_start_1a .. :try_end_1d} :catch_31

    .line 502
    iget-object p0, v0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    move-object v5, v3

    move-object v3, v2

    move v2, v1

    move-object v1, v0

    new-instance v0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda10;

    move-object v4, p1

    move-object v6, p2

    move-object v7, p3

    invoke-direct/range {v0 .. v7}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda10;-><init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;ILjava/lang/String;Landroid/net/wifi/IWifiScannerListener;Ljava/lang/String;Landroid/net/wifi/WifiScanner$ScanSettings;Landroid/net/wifi/WifiScanner$PnoSettings;)V

    const-string p1, "WifiScanningService#startPnoScan"

    invoke-virtual {p0, v0, p1}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    return-void

    :catch_31
    :goto_31
    move-object v4, p1

    goto :goto_37

    :catch_33
    move-object v0, p0

    move-object v2, p4

    move-object v3, p5

    goto :goto_31

    .line 497
    :goto_37
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "startPnoScan: failed to authorize app: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " uid "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " AttributionTag "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->localLog(Ljava/lang/String;)V

    const/4 p0, -0x4

    .line 499
    const-string p1, "Not authorized"

    invoke-direct {v0, v4, p0, p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->notifyFailure(Landroid/net/wifi/IWifiScannerListener;ILjava/lang/String;)V

    return-void
.end method

.method public startScan(Landroid/net/wifi/IWifiScannerListener;Landroid/net/wifi/WifiScanner$ScanSettings;Landroid/os/WorkSource;Ljava/lang/String;Ljava/lang/String;)V
    .registers 14

    .line 386
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v3

    const v0, 0x27015

    .line 389
    :try_start_7
    invoke-direct {p0, v0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->isPrivilegedMessage(I)Z

    move-result v4

    .line 390
    invoke-direct {p0, p2}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->shouldIgnoreLocationSettingsForSingleScan(Landroid/net/wifi/WifiScanner$ScanSettings;)Z

    move-result v5

    .line 391
    invoke-direct {p0, p2}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->shouldHideFromAppsForSingleScan(Landroid/net/wifi/WifiScanner$ScanSettings;)Z

    move-result v6
    :try_end_13
    .catch Ljava/lang/SecurityException; {:try_start_7 .. :try_end_13} :catch_49

    move-object v0, p0

    move-object v2, p4

    move v1, v3

    move-object v3, p5

    .line 388
    :try_start_17
    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->enforcePermission(ILjava/lang/String;Ljava/lang/String;ZZZ)V
    :try_end_1a
    .catch Ljava/lang/SecurityException; {:try_start_17 .. :try_end_1a} :catch_43

    move-object p0, v0

    move-object p4, v3

    move v3, v1

    .line 398
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mLastCallerInfoManager:Lcom/android/server/wifi/util/LastCallerInfoManager;

    move-object v4, v2

    invoke-static {}, Landroid/os/Process;->myTid()I

    move-result v2

    move-object v5, v4

    .line 399
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v4

    const/4 v6, 0x1

    const/16 v1, 0x21

    .line 398
    invoke-virtual/range {v0 .. v6}, Lcom/android/server/wifi/util/LastCallerInfoManager;->put(IIIILjava/lang/String;Z)V

    move-object v2, v5

    .line 400
    iget-object p5, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda5;

    move-object v1, p0

    move-object v6, p2

    move-object v7, p3

    move-object v5, p4

    move-object v4, v2

    move-object v2, p1

    invoke-direct/range {v0 .. v7}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;Landroid/net/wifi/IWifiScannerListener;ILjava/lang/String;Ljava/lang/String;Landroid/net/wifi/WifiScanner$ScanSettings;Landroid/os/WorkSource;)V

    const-string p0, "WifiScanningService#startScan"

    invoke-virtual {p5, v0, p0}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    return-void

    :catch_43
    move-object p0, v0

    move-object v4, v2

    move-object p4, v3

    move-object v2, p1

    move v3, v1

    goto :goto_4c

    :catch_49
    move-object v2, p1

    move-object v4, p4

    move-object p4, p5

    .line 393
    :goto_4c
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "startScan: failed to authorize app: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " uid "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " AttributionTag "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->localLog(Ljava/lang/String;)V

    const/4 p1, -0x4

    .line 395
    const-string p2, "Not authorized"

    invoke-direct {p0, v2, p1, p2}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->notifyFailure(Landroid/net/wifi/IWifiScannerListener;ILjava/lang/String;)V

    return-void
.end method

.method public startService()V
    .registers 3

    .line 720
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v1, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)V

    const-string p0, "WifiScanningService#startService"

    invoke-virtual {v0, v1, p0}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    return-void
.end method

.method public stopBackgroundScan(Landroid/net/wifi/IWifiScannerListener;Ljava/lang/String;Ljava/lang/String;)V
    .registers 12

    .line 317
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    const v7, 0x27003

    .line 320
    :try_start_7
    invoke-direct {p0, v7}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->isPrivilegedMessage(I)Z

    move-result v4
    :try_end_b
    .catch Ljava/lang/SecurityException; {:try_start_7 .. :try_end_b} :catch_58

    const/4 v5, 0x1

    const/4 v6, 0x0

    move-object v0, p0

    move-object v2, p2

    move-object v3, p3

    .line 319
    :try_start_10
    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->enforcePermission(ILjava/lang/String;Ljava/lang/String;ZZZ)V
    :try_end_13
    .catch Ljava/lang/SecurityException; {:try_start_10 .. :try_end_13} :catch_5a

    .line 328
    iget-object p0, v0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mClients:Landroid/util/ArrayMap;

    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ExternalClientInfo;

    if-nez p0, :cond_31

    .line 330
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "listener not found "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiScanningService"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 333
    :cond_31
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "stop background scan: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->localLog(Ljava/lang/String;)V

    .line 334
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object p0

    .line 335
    iput v7, p0, Landroid/os/Message;->what:I

    .line 336
    new-instance p2, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ScanParams;

    const/4 p3, 0x0

    invoke-direct {p2, p1, p3, p3, v3}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ScanParams;-><init>(Landroid/net/wifi/IWifiScannerListener;Landroid/net/wifi/WifiScanner$ScanSettings;Landroid/os/WorkSource;Ljava/lang/String;)V

    iput-object p2, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 337
    iput v1, p0, Landroid/os/Message;->sendingUid:I

    .line 338
    iget-object p1, v0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mBackgroundScanStateMachine:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiBackgroundScanStateMachine;

    invoke-virtual {p1, p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void

    :catch_58
    move-object v0, p0

    move-object v2, p2

    .line 323
    :catch_5a
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "stopBackgroundScan: failed to authorize app: "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " uid "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->localLog(Ljava/lang/String;)V

    const/4 p0, -0x4

    .line 325
    const-string p2, "Not authorized"

    invoke-direct {v0, p1, p0, p2}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->notifyFailure(Landroid/net/wifi/IWifiScannerListener;ILjava/lang/String;)V

    return-void
.end method

.method public stopPnoScan(Landroid/net/wifi/IWifiScannerListener;Ljava/lang/String;Ljava/lang/String;)V
    .registers 11

    .line 517
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    if-nez p1, :cond_e

    .line 519
    const-string p0, "WifiScanningService"

    const-string p1, "listener is null"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_e
    const v0, 0x27019

    .line 524
    :try_start_11
    invoke-direct {p0, v0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->isPrivilegedMessage(I)Z

    move-result v4
    :try_end_15
    .catch Ljava/lang/SecurityException; {:try_start_11 .. :try_end_15} :catch_2f

    const/4 v5, 0x1

    const/4 v6, 0x0

    move-object v0, p0

    move-object v2, p2

    move-object v3, p3

    .line 523
    :try_start_1a
    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->enforcePermission(ILjava/lang/String;Ljava/lang/String;ZZZ)V
    :try_end_1d
    .catch Ljava/lang/SecurityException; {:try_start_1a .. :try_end_1d} :catch_2d

    .line 532
    iget-object p0, v0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    move v5, v1

    move-object v1, v0

    new-instance v0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda2;

    move-object v4, p1

    invoke-direct/range {v0 .. v5}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;Ljava/lang/String;Ljava/lang/String;Landroid/net/wifi/IWifiScannerListener;I)V

    const-string p1, "WifiScanningService#stopPnoScan"

    invoke-virtual {p0, v0, p1}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    return-void

    :catch_2d
    :goto_2d
    move-object v4, p1

    goto :goto_33

    :catch_2f
    move-object v0, p0

    move-object v2, p2

    move-object v3, p3

    goto :goto_2d

    .line 527
    :goto_33
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "stopPnoScan: failed to authorize app: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " uid "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " AttributionTag "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->localLog(Ljava/lang/String;)V

    const/4 p0, -0x4

    .line 529
    const-string p1, "Not authorized"

    invoke-direct {v0, v4, p0, p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->notifyFailure(Landroid/net/wifi/IWifiScannerListener;ILjava/lang/String;)V

    return-void
.end method

.method public stopScan(Landroid/net/wifi/IWifiScannerListener;Ljava/lang/String;Ljava/lang/String;)V
    .registers 11

    .line 418
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    const v0, 0x27016

    .line 421
    :try_start_7
    invoke-direct {p0, v0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->isPrivilegedMessage(I)Z

    move-result v4
    :try_end_b
    .catch Ljava/lang/SecurityException; {:try_start_7 .. :try_end_b} :catch_20

    const/4 v5, 0x1

    const/4 v6, 0x0

    move-object v0, p0

    move-object v2, p2

    move-object v3, p3

    .line 420
    :try_start_10
    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->enforcePermission(ILjava/lang/String;Ljava/lang/String;ZZZ)V
    :try_end_13
    .catch Ljava/lang/SecurityException; {:try_start_10 .. :try_end_13} :catch_23

    .line 429
    iget-object p0, v0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance p2, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda7;

    invoke-direct {p2, v0, p1, v3, v1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda7;-><init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;Landroid/net/wifi/IWifiScannerListener;Ljava/lang/String;I)V

    const-string p1, "WifiScanningService#stopScan"

    invoke-virtual {p0, p2, p1}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    return-void

    :catch_20
    move-object v0, p0

    move-object v2, p2

    move-object v3, p3

    .line 424
    :catch_23
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "stopScan: failed to authorize app: "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " uid "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " AttributionTag "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->localLog(Ljava/lang/String;)V

    const/4 p0, -0x4

    .line 426
    const-string p2, "Not authorized"

    invoke-direct {v0, p1, p0, p2}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->notifyFailure(Landroid/net/wifi/IWifiScannerListener;ILjava/lang/String;)V

    return-void
.end method

.method public unregisterScanListener(Landroid/net/wifi/IWifiScannerListener;Ljava/lang/String;Ljava/lang/String;)V
    .registers 11

    .line 260
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    const v0, 0x2701c

    .line 263
    :try_start_7
    invoke-direct {p0, v0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->isPrivilegedMessage(I)Z

    move-result v4
    :try_end_b
    .catch Ljava/lang/SecurityException; {:try_start_7 .. :try_end_b} :catch_20

    const/4 v5, 0x1

    const/4 v6, 0x0

    move-object v0, p0

    move-object v2, p2

    move-object v3, p3

    .line 262
    :try_start_10
    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->enforcePermission(ILjava/lang/String;Ljava/lang/String;ZZZ)V
    :try_end_13
    .catch Ljava/lang/SecurityException; {:try_start_10 .. :try_end_13} :catch_23

    .line 271
    iget-object p0, v0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance p2, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda4;

    invoke-direct {p2, v0, p1, v1, v3}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;Landroid/net/wifi/IWifiScannerListener;ILjava/lang/String;)V

    const-string p1, "WifiScanningService#unregisterScanListener"

    invoke-virtual {p0, p2, p1}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    return-void

    :catch_20
    move-object v0, p0

    move-object v2, p2

    move-object v3, p3

    .line 266
    :catch_23
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "unregisterScanListener: failed to authorize app: "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " uid "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " AttributionTag "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->localLog(Ljava/lang/String;)V

    const/4 p0, -0x4

    .line 268
    const-string p2, "Not authorized"

    invoke-direct {v0, p1, p0, p2}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->notifyFailure(Landroid/net/wifi/IWifiScannerListener;ILjava/lang/String;)V

    return-void
.end method
