.class Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;
.super Lcom/android/wifi/x/com/android/internal/util/StateMachine;
.source "WifiScanningServiceImpl.java"


# static fields
.field public static final CACHED_SCAN_RESULTS_MAX_AGE_IN_MILLIS:I = 0x2bf20

.field public static final EMERGENCY_SCAN_END_INDICATION_ALARM_TAG:Ljava/lang/String; = "WifiScanningServiceEmergencyScanEnd"


# instance fields
.field private mActiveScanSettings:Lcom/android/server/wifi/WifiNative$ScanSettings;

.field private mActiveScans:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;

.field private final mCachedScanResults:Ljava/util/List;

.field private final mDefaultState:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$DefaultState;

.field private final mDriverStartedState:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$DriverStartedState;

.field private final mEmergencyScanEndIndicationListener:Landroid/app/AlarmManager$OnAlarmListener;

.field private final mIdleState:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$IdleState;

.field private mPendingScans:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;

.field private final mScannerImplsTracker:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$ScannerImplsTracker;

.field private final mScanningState:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$ScanningState;

.field final synthetic this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;


# direct methods
.method public static synthetic $r8$lambda$61h-dbg4pxgRlVYx9J-7Ng-SBmA(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;[Landroid/net/wifi/WifiScanner$ScanData;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;Landroid/net/wifi/IWifiScannerListener;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->lambda$reportScanResults$6([Landroid/net/wifi/WifiScanner$ScanData;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;Landroid/net/wifi/IWifiScannerListener;)V

    return-void
.end method

.method public static synthetic $r8$lambda$7uUj3z1RZvhkCp61hdaQx93snmM(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;)Z
    .registers 1

    .line 1832
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;->settings:Ljava/lang/Object;

    check-cast p0, Landroid/net/wifi/WifiScanner$ScanSettings;

    iget-boolean p0, p0, Landroid/net/wifi/WifiScanner$ScanSettings;->ignoreLocationSettings:Z

    return p0
.end method

.method public static synthetic $r8$lambda$JuVCc1DRXxopmRHjTidaTA7wHT0(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->lambda$new$0()V

    return-void
.end method

.method public static synthetic $r8$lambda$LXDbgWU564fY1LeEClB35VV0swc(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;Ljava/util/List;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;Landroid/net/wifi/IWifiScannerListener;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->lambda$reportFullScanAllResults$4(Ljava/util/List;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;Landroid/net/wifi/IWifiScannerListener;)V

    return-void
.end method

.method public static synthetic $r8$lambda$_3C3jmc2hpC1Ib41kl4BkY5aODc(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;Landroid/net/wifi/ScanResult;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;Landroid/net/wifi/IWifiScannerListener;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->lambda$reportFullScanSingleResult$2(Landroid/net/wifi/ScanResult;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;Landroid/net/wifi/IWifiScannerListener;)V

    return-void
.end method

.method public static synthetic $r8$lambda$d-JqQu3PnCXdhbMQEcri4-_dISI(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;[Landroid/net/wifi/WifiScanner$ScanData;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;Landroid/net/wifi/IWifiScannerListener;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->lambda$reportScanResults$5([Landroid/net/wifi/WifiScanner$ScanData;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;Landroid/net/wifi/IWifiScannerListener;)V

    return-void
.end method

.method public static synthetic $r8$lambda$eQW1g88qc9GaZiMFb6UNK4XH3iA(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;Landroid/net/wifi/ScanResult;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;Landroid/net/wifi/IWifiScannerListener;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->lambda$reportFullScanSingleResult$1(Landroid/net/wifi/ScanResult;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;Landroid/net/wifi/IWifiScannerListener;)V

    return-void
.end method

.method public static synthetic $r8$lambda$vUNaP3xrSTW9pOaEtdoPxk8UwV8(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;Ljava/util/List;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;Landroid/net/wifi/IWifiScannerListener;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->lambda$reportFullScanAllResults$3(Ljava/util/List;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;Landroid/net/wifi/IWifiScannerListener;)V

    return-void
.end method

.method public static synthetic $r8$lambda$x1klIVoNKeULC3qQtX_iYO7iYW8(JLandroid/net/wifi/ScanResult;)Z
    .registers 7

    .line 1866
    iget-wide v0, p2, Landroid/net/wifi/ScanResult;->timestamp:J

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    sub-long/2addr p0, v0

    const-wide/32 v0, 0x2bf20

    cmp-long p0, p0, v0

    if-gez p0, :cond_f

    const/4 p0, 0x1

    return p0

    :cond_f
    const/4 p0, 0x0

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmActiveScans(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;)Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mActiveScans:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCachedScanResults(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;)Ljava/util/List;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mCachedScanResults:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDefaultState(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;)Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$DefaultState;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mDefaultState:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$DefaultState;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIdleState(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;)Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$IdleState;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mIdleState:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$IdleState;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPendingScans(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;)Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mPendingScans:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmScannerImplsTracker(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;)Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$ScannerImplsTracker;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mScannerImplsTracker:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$ScannerImplsTracker;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmActiveScanSettings(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;Lcom/android/server/wifi/WifiNative$ScanSettings;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mActiveScanSettings:Lcom/android/server/wifi/WifiNative$ScanSettings;

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleScanStartMessage(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ScanParams;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->handleScanStartMessage(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ScanParams;)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;Landroid/os/Looper;)V
    .registers 8

    .line 1004
    iput-object p1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    .line 1005
    const-string v0, "WifiSingleScanStateMachine"

    invoke-direct {p0, v0, p2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;-><init>(Ljava/lang/String;Landroid/os/Looper;)V

    .line 986
    new-instance p2, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;)V

    iput-object p2, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mEmergencyScanEndIndicationListener:Landroid/app/AlarmManager$OnAlarmListener;

    .line 989
    new-instance p2, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$DefaultState;

    invoke-direct {p2, p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$DefaultState;-><init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;)V

    iput-object p2, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mDefaultState:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$DefaultState;

    .line 990
    new-instance v0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$DriverStartedState;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$DriverStartedState;-><init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;)V

    iput-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mDriverStartedState:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$DriverStartedState;

    .line 991
    new-instance v1, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$IdleState;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$IdleState;-><init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;)V

    iput-object v1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mIdleState:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$IdleState;

    .line 992
    new-instance v2, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$ScanningState;

    invoke-direct {v2, p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$ScanningState;-><init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;)V

    iput-object v2, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mScanningState:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$ScanningState;

    const/4 v3, 0x0

    .line 994
    iput-object v3, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mActiveScanSettings:Lcom/android/server/wifi/WifiNative$ScanSettings;

    .line 995
    new-instance v4, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;

    invoke-direct {v4, p1, v3}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;-><init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl-IA;)V

    iput-object v4, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mActiveScans:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;

    .line 996
    new-instance v4, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;

    invoke-direct {v4, p1, v3}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;-><init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl-IA;)V

    iput-object v4, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mPendingScans:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;

    .line 999
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mCachedScanResults:Ljava/util/List;

    .line 1007
    new-instance p1, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$ScannerImplsTracker;

    invoke-direct {p1, p0, v3}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$ScannerImplsTracker;-><init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl-IA;)V

    iput-object p1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mScannerImplsTracker:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$ScannerImplsTracker;

    const/16 p1, 0x80

    .line 1009
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->setLogRecSize(I)V

    const/4 p1, 0x0

    .line 1010
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->setLogOnlyTransitions(Z)V

    .line 1013
    invoke-virtual {p0, p2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;)V

    .line 1014
    invoke-virtual {p0, v0, p2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;Lcom/android/wifi/x/com/android/internal/util/State;)V

    .line 1015
    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;Lcom/android/wifi/x/com/android/internal/util/State;)V

    .line 1016
    invoke-virtual {p0, v2, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;Lcom/android/wifi/x/com/android/internal/util/State;)V

    .line 1019
    invoke-virtual {p0, p2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->setInitialState(Lcom/android/wifi/x/com/android/internal/util/State;)V

    return-void
.end method

.method static synthetic access$000(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;Ljava/lang/String;)V
    .registers 2

    .line 964
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->loge(Ljava/lang/String;)V

    return-void
.end method

.method private handleScanStartMessage(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ScanParams;)V
    .registers 11

    .line 1234
    const-string v0, "singleScanInvalidRequest"

    if-nez p1, :cond_c

    .line 1235
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    const-string p2, "null params"

    invoke-virtual {p0, v0, p1, p2}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->logCallback(Ljava/lang/String;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;Ljava/lang/String;)V

    return-void

    .line 1238
    :cond_c
    iget-object v5, p2, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ScanParams;->settings:Landroid/net/wifi/WifiScanner$ScanSettings;

    .line 1239
    iget-object v4, p2, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ScanParams;->workSource:Landroid/os/WorkSource;

    .line 1240
    invoke-virtual {p0, p1, v5}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->validateScanRequest(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;Landroid/net/wifi/WifiScanner$ScanSettings;)Z

    move-result p2

    const/4 v7, 0x1

    if-eqz p2, :cond_97

    .line 1241
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getCurrentState()Lcom/android/wifi/x/com/android/internal/util/IState;

    move-result-object p2

    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mDefaultState:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$DefaultState;

    if-ne p2, v0, :cond_2d

    iget-boolean p2, v5, Landroid/net/wifi/WifiScanner$ScanSettings;->ignoreLocationSettings:Z

    if-nez p2, :cond_2d

    const/4 p0, -0x1

    .line 1243
    const-string p2, "not available"

    invoke-virtual {p1, p0, p2}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;->replyFailed(ILjava/lang/String;)V

    .line 1244
    invoke-virtual {p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;->cleanup()V

    return-void

    .line 1247
    :cond_2d
    iget-object p2, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    invoke-static {p2}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/server/wifi/WifiMetrics;->incrementOneshotScanCount()V

    .line 1248
    iget p2, v5, Landroid/net/wifi/WifiScanner$ScanSettings;->band:I

    and-int/lit8 p2, p2, 0x4

    if-eqz p2, :cond_45

    .line 1249
    iget-object p2, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    invoke-static {p2}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/server/wifi/WifiMetrics;->incrementOneshotScanWithDfsCount()V

    .line 1251
    :cond_45
    iget-object v1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    const-string v2, "addSingleScanRequest"

    const/4 v6, 0x0

    move-object v3, p1

    invoke-virtual/range {v1 .. v6}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->logScanRequest(Ljava/lang/String;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;Landroid/os/WorkSource;Landroid/net/wifi/WifiScanner$ScanSettings;Landroid/net/wifi/WifiScanner$PnoSettings;)V

    .line 1253
    invoke-virtual {v3}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;->replySucceeded()V

    .line 1255
    iget-boolean p1, v5, Landroid/net/wifi/WifiScanner$ScanSettings;->ignoreLocationSettings:Z

    if-eqz p1, :cond_5e

    .line 1259
    iget-object p1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    invoke-static {p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->-$$Nest$fgetmWifiManager(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Landroid/net/wifi/WifiManager;

    move-result-object p1

    invoke-virtual {p1, v7}, Landroid/net/wifi/WifiManager;->setEmergencyScanRequestInProgress(Z)V

    .line 1262
    :cond_5e
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getCurrentState()Lcom/android/wifi/x/com/android/internal/util/IState;

    move-result-object p1

    iget-object p2, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mScanningState:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$ScanningState;

    if-ne p1, p2, :cond_78

    .line 1265
    invoke-virtual {p0, v5}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->activeScanSatisfies(Landroid/net/wifi/WifiScanner$ScanSettings;)Z

    move-result p1

    if-eqz p1, :cond_72

    .line 1266
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mActiveScans:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;

    invoke-virtual {p0, v3, v4, v5}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;->addRequest(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;Landroid/os/WorkSource;Ljava/lang/Object;)V

    return-void

    .line 1268
    :cond_72
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mPendingScans:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;

    invoke-virtual {p0, v3, v4, v5}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;->addRequest(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;Landroid/os/WorkSource;Ljava/lang/Object;)V

    return-void

    .line 1270
    :cond_78
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getCurrentState()Lcom/android/wifi/x/com/android/internal/util/IState;

    move-result-object p1

    iget-object p2, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mIdleState:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$IdleState;

    if-ne p1, p2, :cond_89

    .line 1274
    iget-object p1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mPendingScans:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;

    invoke-virtual {p1, v3, v4, v5}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;->addRequest(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;Landroid/os/WorkSource;Ljava/lang/Object;)V

    .line 1275
    invoke-virtual {p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->tryToStartNewScan()V

    return-void

    .line 1276
    :cond_89
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getCurrentState()Lcom/android/wifi/x/com/android/internal/util/IState;

    move-result-object p1

    iget-object p2, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mDefaultState:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$DefaultState;

    if-ne p1, p2, :cond_96

    .line 1281
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mPendingScans:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;

    invoke-virtual {p0, v3, v4, v5}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;->addRequest(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;Landroid/os/WorkSource;Ljava/lang/Object;)V

    :cond_96
    return-void

    :cond_97
    move-object v3, p1

    .line 1284
    iget-object p1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    const-string p2, "bad request"

    invoke-virtual {p1, v0, v3, p2}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->logCallback(Ljava/lang/String;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;Ljava/lang/String;)V

    const/4 p1, -0x3

    .line 1285
    invoke-virtual {v3, p1, p2}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;->replyFailed(ILjava/lang/String;)V

    .line 1286
    invoke-virtual {v3}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;->cleanup()V

    .line 1287
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object p0

    const/4 p1, 0x3

    invoke-virtual {p0, p1, v7}, Lcom/android/server/wifi/WifiMetrics;->incrementScanReturnEntry(II)V

    return-void
.end method

.method private synthetic lambda$new$0()V
    .registers 2

    .line 987
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->-$$Nest$fgetmWifiManager(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Landroid/net/wifi/WifiManager;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/net/wifi/WifiManager;->setEmergencyScanRequestInProgress(Z)V

    return-void
.end method

.method private synthetic lambda$reportFullScanAllResults$3(Ljava/util/List;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;Landroid/net/wifi/IWifiScannerListener;)V
    .registers 6

    .line 1763
    :try_start_0
    new-instance v0, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-direct {v0, v1}, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;-><init>(Ljava/util/List;)V

    invoke-interface {p3, v0}, Landroid/net/wifi/IWifiScannerListener;->onFullResults(Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;)V
    :try_end_d
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_d} :catch_e

    return-void

    .line 1766
    :catch_e
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "Failed to call onFullResults: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p2, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;->clientInfo:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->loge(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$reportFullScanAllResults$4(Ljava/util/List;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;Landroid/net/wifi/IWifiScannerListener;)V
    .registers 5

    .line 1775
    :try_start_0
    new-instance v0, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;

    invoke-direct {v0, p1}, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;-><init>(Ljava/util/List;)V

    invoke-interface {p3, v0}, Landroid/net/wifi/IWifiScannerListener;->onFullResults(Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;)V
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_8} :catch_9

    return-void

    .line 1777
    :catch_9
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "Failed to call onFullResults: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p2, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;->clientInfo:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->loge(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$reportFullScanSingleResult$1(Landroid/net/wifi/ScanResult;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;Landroid/net/wifi/IWifiScannerListener;)V
    .registers 4

    .line 1733
    :try_start_0
    invoke-interface {p3, p1}, Landroid/net/wifi/IWifiScannerListener;->onFullResult(Landroid/net/wifi/ScanResult;)V
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_3} :catch_4

    return-void

    .line 1735
    :catch_4
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "Failed to call onFullResult: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p2, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;->clientInfo:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->loge(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$reportFullScanSingleResult$2(Landroid/net/wifi/ScanResult;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;Landroid/net/wifi/IWifiScannerListener;)V
    .registers 4

    .line 1744
    :try_start_0
    invoke-interface {p3, p1}, Landroid/net/wifi/IWifiScannerListener;->onFullResult(Landroid/net/wifi/ScanResult;)V
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_3} :catch_4

    return-void

    .line 1746
    :catch_4
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "Failed to call onFullResult: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p2, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;->clientInfo:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->loge(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$reportScanResults$5([Landroid/net/wifi/WifiScanner$ScanData;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;Landroid/net/wifi/IWifiScannerListener;)V
    .registers 4

    .line 1799
    :try_start_0
    invoke-interface {p3, p1}, Landroid/net/wifi/IWifiScannerListener;->onResults([Landroid/net/wifi/WifiScanner$ScanData;)V

    .line 1801
    invoke-interface {p3}, Landroid/net/wifi/IWifiScannerListener;->onSingleScanCompleted()V
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-void

    .line 1803
    :catch_7
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "Failed to call onResults: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p2, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;->clientInfo:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->loge(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$reportScanResults$6([Landroid/net/wifi/WifiScanner$ScanData;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;Landroid/net/wifi/IWifiScannerListener;)V
    .registers 4

    .line 1813
    :try_start_0
    invoke-interface {p3, p1}, Landroid/net/wifi/IWifiScannerListener;->onResults([Landroid/net/wifi/WifiScanner$ScanData;)V
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_3} :catch_4

    return-void

    .line 1815
    :catch_4
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "Failed to call onResults: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p2, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;->clientInfo:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->loge(Ljava/lang/String;)V

    return-void
.end method

.method private mergeRnrSetting(ZLandroid/net/wifi/WifiScanner$ScanSettings;)Z
    .registers 4

    .line 1528
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result p0

    const/4 v0, 0x0

    if-nez p0, :cond_8

    return v0

    :cond_8
    const/4 p0, 0x1

    if-eqz p1, :cond_c

    return p0

    .line 1534
    :cond_c
    invoke-virtual {p2}, Landroid/net/wifi/WifiScanner$ScanSettings;->getRnrSetting()I

    move-result p1

    if-ne p1, p0, :cond_13

    return p0

    :cond_13
    if-nez p1, :cond_1c

    .line 1539
    iget p0, p2, Landroid/net/wifi/WifiScanner$ScanSettings;->band:I

    invoke-static {p0}, Lcom/android/server/wifi/scanner/ChannelHelper;->is6GhzBandIncluded(I)Z

    move-result p0

    return p0

    :cond_1c
    return v0
.end method

.method private mergeVendorIes(Ljava/util/List;Landroid/net/wifi/WifiScanner$ScanSettings;)V
    .registers 4

    .line 1546
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result p0

    if-nez p0, :cond_7

    goto :goto_25

    .line 1549
    :cond_7
    invoke-virtual {p2}, Landroid/net/wifi/WifiScanner$ScanSettings;->getVendorIes()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_f
    :goto_f
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_25

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/net/wifi/ScanResult$InformationElement;

    .line 1550
    invoke-interface {p1, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f

    .line 1551
    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_f

    :cond_25
    :goto_25
    return-void
.end method


# virtual methods
.method activeScanSatisfies(Landroid/net/wifi/WifiScanner$ScanSettings;)Z
    .registers 7

    .line 1557
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mActiveScanSettings:Lcom/android/server/wifi/WifiNative$ScanSettings;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 1561
    :cond_6
    iget v0, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->type:I

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->activeScanTypeSatisfies(I)Z

    move-result v0

    if-nez v0, :cond_f

    return v1

    .line 1566
    :cond_f
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mActiveScanSettings:Lcom/android/server/wifi/WifiNative$ScanSettings;

    iget-object v0, v0, Lcom/android/server/wifi/WifiNative$ScanSettings;->buckets:[Lcom/android/server/wifi/WifiNative$BucketSettings;

    aget-object v0, v0, v1

    .line 1569
    iget-object v2, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    invoke-static {v2}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->-$$Nest$fgetmChannelHelper(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Lcom/android/server/wifi/scanner/ChannelHelper;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/server/wifi/scanner/ChannelHelper;->createChannelCollection()Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;

    move-result-object v2

    .line 1570
    invoke-virtual {v2, v0}, Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;->addChannels(Lcom/android/server/wifi/WifiNative$BucketSettings;)V

    .line 1571
    invoke-virtual {v2, p1}, Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;->containsSettings(Landroid/net/wifi/WifiScanner$ScanSettings;)Z

    move-result v2

    if-nez v2, :cond_29

    return v1

    .line 1576
    :cond_29
    iget v2, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->reportEvents:I

    and-int/lit8 v2, v2, 0x2

    if-eqz v2, :cond_36

    iget v0, v0, Lcom/android/server/wifi/WifiNative$BucketSettings;->report_events:I

    and-int/lit8 v0, v0, 0x2

    if-nez v0, :cond_36

    return v1

    .line 1582
    :cond_36
    iget-object v0, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->hiddenNetworks:Ljava/util/List;

    invoke-static {v0}, Lcom/android/server/wifi/util/ArrayUtils;->isEmpty(Ljava/util/Collection;)Z

    move-result v0

    if-nez v0, :cond_80

    .line 1583
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mActiveScanSettings:Lcom/android/server/wifi/WifiNative$ScanSettings;

    iget-object v0, v0, Lcom/android/server/wifi/WifiNative$ScanSettings;->hiddenNetworks:[Lcom/android/server/wifi/WifiNative$HiddenNetwork;

    invoke-static {v0}, Lcom/android/server/wifi/util/ArrayUtils;->isEmpty([Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_49

    return v1

    .line 1586
    :cond_49
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1587
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mActiveScanSettings:Lcom/android/server/wifi/WifiNative$ScanSettings;

    iget-object p0, p0, Lcom/android/server/wifi/WifiNative$ScanSettings;->hiddenNetworks:[Lcom/android/server/wifi/WifiNative$HiddenNetwork;

    array-length v2, p0

    move v3, v1

    :goto_54
    if-ge v3, v2, :cond_5e

    aget-object v4, p0, v3

    .line 1588
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_54

    .line 1590
    :cond_5e
    iget-object p0, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->hiddenNetworks:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_64
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_80

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/wifi/WifiScanner$ScanSettings$HiddenNetwork;

    .line 1591
    new-instance v2, Lcom/android/server/wifi/WifiNative$HiddenNetwork;

    invoke-direct {v2}, Lcom/android/server/wifi/WifiNative$HiddenNetwork;-><init>()V

    .line 1592
    iget-object p1, p1, Landroid/net/wifi/WifiScanner$ScanSettings$HiddenNetwork;->ssid:Ljava/lang/String;

    iput-object p1, v2, Lcom/android/server/wifi/WifiNative$HiddenNetwork;->ssid:Ljava/lang/String;

    .line 1593
    invoke-interface {v0, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_64

    return v1

    :cond_80
    const/4 p0, 0x1

    return p0
.end method

.method activeScanTypeSatisfies(I)Z
    .registers 5

    .line 1497
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mActiveScanSettings:Lcom/android/server/wifi/WifiNative$ScanSettings;

    iget v0, v0, Lcom/android/server/wifi/WifiNative$ScanSettings;->scanType:I

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eqz v0, :cond_18

    if-eq v0, v2, :cond_18

    if-ne v0, v1, :cond_d

    return v2

    .line 1506
    :cond_d
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mActiveScanSettings:Lcom/android/server/wifi/WifiNative$ScanSettings;

    iget p0, p0, Lcom/android/server/wifi/WifiNative$ScanSettings;->scanType:I

    const-string p1, "Invalid scan type "

    invoke-static {p1, p0}, Lcom/android/server/wifi/util/NativeUtil$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return p0

    :cond_18
    if-eq p1, v1, :cond_1b

    return v2

    :cond_1b
    const/4 p0, 0x0

    return p0
.end method

.method public filterCachedScanResultsByAge()Ljava/util/List;
    .registers 4

    .line 1863
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->-$$Nest$fgetmClock(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Lcom/android/server/wifi/Clock;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v0

    .line 1864
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mCachedScanResults:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v2, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0, v1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$$ExternalSyntheticLambda0;-><init>(J)V

    .line 1865
    invoke-interface {p0, v2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 1867
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method getCachedScanResultsAsList()Ljava/util/List;
    .registers 1

    .line 1851
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mCachedScanResults:Ljava/util/List;

    return-object p0
.end method

.method protected getLogRecString(Landroid/os/Message;)Ljava/lang/String;
    .registers 4

    .line 1038
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1040
    iget v1, p1, Landroid/os/Message;->arg1:I

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1041
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1042
    iget p1, p1, Landroid/os/Message;->arg2:I

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1043
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected getWhatToString(I)Ljava/lang/String;
    .registers 2

    .line 1027
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    invoke-static {p0, p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->-$$Nest$mgetWhatToStringInternal(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method handleScanResults(Landroid/net/wifi/WifiScanner$ScanData;)V
    .registers 12

    .line 1822
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiMetrics;->getScanMetrics()Lcom/android/server/wifi/WifiMetrics$ScanMetrics;

    move-result-object v0

    .line 1823
    invoke-virtual {p1}, Landroid/net/wifi/WifiScanner$ScanData;->getResults()[Landroid/net/wifi/ScanResult;

    move-result-object v1

    array-length v1, v1

    const/4 v2, 0x0

    .line 1822
    invoke-virtual {v0, v2, v1}, Lcom/android/server/wifi/WifiMetrics$ScanMetrics;->logScanSucceeded(II)V

    .line 1824
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mActiveScans:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;

    .line 1825
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v3, 0x1

    .line 1824
    invoke-virtual {v0, v3, v1}, Lcom/android/server/wifi/WifiMetrics;->incrementScanReturnEntry(II)V

    .line 1826
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->reportScanResults(Landroid/net/wifi/WifiScanner$ScanData;)V

    .line 1828
    invoke-virtual {p1}, Landroid/net/wifi/WifiScanner$ScanData;->getScannedBandsInternal()I

    move-result v0

    invoke-static {v0, v3}, Landroid/net/wifi/WifiScanner;->isFullBandScan(IZ)Z

    move-result v0

    if-eqz v0, :cond_42

    .line 1829
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mCachedScanResults:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 1830
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mCachedScanResults:Ljava/util/List;

    invoke-virtual {p1}, Landroid/net/wifi/WifiScanner$ScanData;->getResults()[Landroid/net/wifi/ScanResult;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1832
    :cond_42
    iget-object p1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mActiveScans:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$$ExternalSyntheticLambda6;

    invoke-direct {v0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$$ExternalSyntheticLambda6;-><init>()V

    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p1

    if-eqz p1, :cond_73

    .line 1838
    iget-object p1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    invoke-static {p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->-$$Nest$fgetmAlarmManager(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Landroid/app/AlarmManager;

    move-result-object v3

    iget-object p1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    invoke-static {p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->-$$Nest$fgetmClock(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Lcom/android/server/wifi/Clock;

    move-result-object p1

    .line 1839
    invoke-virtual {p1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v0

    const-wide/16 v4, 0x3a98

    add-long v5, v0, v4

    iget-object v8, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mEmergencyScanEndIndicationListener:Landroid/app/AlarmManager$OnAlarmListener;

    .line 1842
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v9

    const/4 v4, 0x2

    .line 1838
    const-string v7, "WifiScanningServiceEmergencyScanEnd"

    invoke-virtual/range {v3 .. v9}, Landroid/app/AlarmManager;->set(IJLjava/lang/String;Landroid/app/AlarmManager$OnAlarmListener;Landroid/os/Handler;)V

    .line 1844
    :cond_73
    iget-object p1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mActiveScans:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    :goto_79
    if-ge v2, v0, :cond_89

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 v2, v2, 0x1

    check-cast v1, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;

    .line 1845
    iget-object v1, v1, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;->clientInfo:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;

    invoke-static {v1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;->-$$Nest$munregister(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;)V

    goto :goto_79

    .line 1847
    :cond_89
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mActiveScans:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->clear()V

    return-void
.end method

.method mergeScanTypes(II)I
    .registers 3

    if-eqz p1, :cond_10

    const/4 p0, 0x1

    if-eq p1, p0, :cond_10

    const/4 p0, 0x2

    if-ne p1, p0, :cond_9

    return p1

    .line 1523
    :cond_9
    const-string p0, "Invalid scan type "

    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline6;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return p0

    :cond_10
    return p2
.end method

.method removeSingleScanRequests(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;)V
    .registers 8

    if-eqz p1, :cond_17

    .line 1604
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const-string v1, "removeSingleScanRequests"

    const/4 v3, 0x0

    move-object v2, p1

    invoke-virtual/range {v0 .. v5}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->logScanRequest(Ljava/lang/String;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;Landroid/os/WorkSource;Landroid/net/wifi/WifiScanner$ScanSettings;Landroid/net/wifi/WifiScanner$PnoSettings;)V

    .line 1605
    iget-object p1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mPendingScans:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;

    invoke-virtual {p1, v2}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;->removeAllForClient(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;)V

    .line 1606
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mActiveScans:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;

    invoke-virtual {p0, v2}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;->removeAllForClient(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;)V

    :cond_17
    return-void
.end method

.method reportFullScanAllResults(Ljava/util/List;I)V
    .registers 14

    .line 1753
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 1754
    iget-object v1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mActiveScans:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    move v4, v3

    :goto_11
    if-ge v4, v2, :cond_4e

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;

    .line 1755
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_1f
    :goto_1f
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_40

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/net/wifi/ScanResult;

    .line 1756
    iget-object v8, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    invoke-static {v8}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->-$$Nest$fgetmChannelHelper(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Lcom/android/server/wifi/scanner/ChannelHelper;

    move-result-object v8

    iget-object v9, v5, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;->settings:Ljava/lang/Object;

    check-cast v9, Landroid/net/wifi/WifiScanner$ScanSettings;

    const/4 v10, -0x1

    invoke-static {v8, v7, p2, v9, v10}, Lcom/android/server/wifi/scanner/ScanScheduleUtil;->shouldReportFullScanResultForSettings(Lcom/android/server/wifi/scanner/ChannelHelper;Landroid/net/wifi/ScanResult;ILandroid/net/wifi/WifiScanner$ScanSettings;I)Z

    move-result v8

    if-eqz v8, :cond_1f

    .line 1758
    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1f

    .line 1761
    :cond_40
    iget-object v6, v5, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;->clientInfo:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;

    new-instance v7, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$$ExternalSyntheticLambda2;

    invoke-direct {v7, p0, v0, v5}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;Ljava/util/List;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;)V

    invoke-virtual {v6, v7}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;->reportEvent(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ListenerCallback;)V

    .line 1769
    invoke-interface {v0}, Ljava/util/List;->clear()V

    goto :goto_11

    .line 1772
    :cond_4e
    iget-object p2, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    invoke-static {p2}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->-$$Nest$fgetmSingleScanListeners(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    :goto_58
    if-ge v3, v0, :cond_6d

    invoke-virtual {p2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 v3, v3, 0x1

    check-cast v1, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;

    .line 1773
    iget-object v2, v1, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;->clientInfo:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;

    new-instance v4, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$$ExternalSyntheticLambda3;

    invoke-direct {v4, p0, p1, v1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;Ljava/util/List;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;)V

    invoke-virtual {v2, v4}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;->reportEvent(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ListenerCallback;)V

    goto :goto_58

    :cond_6d
    return-void
.end method

.method reportFullScanSingleResult(Landroid/net/wifi/ScanResult;I)V
    .registers 11

    .line 1728
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mActiveScans:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :cond_8
    :goto_8
    if-ge v3, v1, :cond_2e

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;

    .line 1729
    iget-object v5, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    invoke-static {v5}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->-$$Nest$fgetmChannelHelper(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Lcom/android/server/wifi/scanner/ChannelHelper;

    move-result-object v5

    iget-object v6, v4, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;->settings:Ljava/lang/Object;

    check-cast v6, Landroid/net/wifi/WifiScanner$ScanSettings;

    const/4 v7, -0x1

    invoke-static {v5, p1, p2, v6, v7}, Lcom/android/server/wifi/scanner/ScanScheduleUtil;->shouldReportFullScanResultForSettings(Lcom/android/server/wifi/scanner/ChannelHelper;Landroid/net/wifi/ScanResult;ILandroid/net/wifi/WifiScanner$ScanSettings;I)Z

    move-result v5

    if-eqz v5, :cond_8

    .line 1731
    iget-object v5, v4, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;->clientInfo:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;

    new-instance v6, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$$ExternalSyntheticLambda4;

    invoke-direct {v6, p0, p1, v4}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;Landroid/net/wifi/ScanResult;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;)V

    invoke-virtual {v5, v6}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;->reportEvent(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ListenerCallback;)V

    goto :goto_8

    .line 1741
    :cond_2e
    iget-object p2, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    invoke-static {p2}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->-$$Nest$fgetmSingleScanListeners(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    :goto_38
    if-ge v2, v0, :cond_4d

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 v2, v2, 0x1

    check-cast v1, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;

    .line 1742
    iget-object v3, v1, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;->clientInfo:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;

    new-instance v4, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$$ExternalSyntheticLambda5;

    invoke-direct {v4, p0, p1, v1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;Landroid/net/wifi/ScanResult;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;)V

    invoke-virtual {v3, v4}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;->reportEvent(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ListenerCallback;)V

    goto :goto_38

    :cond_4d
    return-void
.end method

.method reportScanResults(Landroid/net/wifi/WifiScanner$ScanData;)V
    .registers 12

    if-eqz p1, :cond_20

    .line 1784
    invoke-virtual {p1}, Landroid/net/wifi/WifiScanner$ScanData;->getResults()[Landroid/net/wifi/ScanResult;

    move-result-object v0

    if-eqz v0, :cond_20

    .line 1785
    invoke-virtual {p1}, Landroid/net/wifi/WifiScanner$ScanData;->getResults()[Landroid/net/wifi/ScanResult;

    move-result-object v0

    array-length v0, v0

    .line 1788
    iget-object v1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    if-lez v0, :cond_19

    .line 1786
    invoke-static {v1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiMetrics;->incrementNonEmptyScanResultCount()V

    goto :goto_20

    .line 1788
    :cond_19
    invoke-static {v1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiMetrics;->incrementEmptyScanResultCount()V

    :cond_20
    :goto_20
    const/4 v0, 0x1

    .line 1791
    new-array v0, v0, [Landroid/net/wifi/WifiScanner$ScanData;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    .line 1792
    iget-object p1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mActiveScans:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v2

    move v3, v1

    :goto_2d
    if-ge v3, v2, :cond_5e

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;

    .line 1793
    iget-object v5, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    invoke-static {v5}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->-$$Nest$fgetmChannelHelper(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Lcom/android/server/wifi/scanner/ChannelHelper;

    move-result-object v5

    iget-object v6, v4, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;->settings:Ljava/lang/Object;

    check-cast v6, Landroid/net/wifi/WifiScanner$ScanSettings;

    const/4 v7, -0x1

    invoke-static {v5, v0, v6, v7}, Lcom/android/server/wifi/scanner/ScanScheduleUtil;->filterResultsForSettings(Lcom/android/server/wifi/scanner/ChannelHelper;[Landroid/net/wifi/WifiScanner$ScanData;Landroid/net/wifi/WifiScanner$ScanSettings;I)[Landroid/net/wifi/WifiScanner$ScanData;

    move-result-object v5

    .line 1795
    iget-object v6, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    iget-object v7, v4, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;->clientInfo:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;

    .line 1796
    invoke-static {v5}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->describeForLog([Landroid/net/wifi/WifiScanner$ScanData;)Ljava/lang/String;

    move-result-object v8

    .line 1795
    const-string v9, "singleScanResults"

    invoke-virtual {v6, v9, v7, v8}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->logCallback(Ljava/lang/String;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;Ljava/lang/String;)V

    .line 1797
    iget-object v6, v4, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;->clientInfo:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;

    new-instance v7, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$$ExternalSyntheticLambda7;

    invoke-direct {v7, p0, v5, v4}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$$ExternalSyntheticLambda7;-><init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;[Landroid/net/wifi/WifiScanner$ScanData;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;)V

    invoke-virtual {v6, v7}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;->reportEvent(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ListenerCallback;)V

    goto :goto_2d

    .line 1808
    :cond_5e
    iget-object p1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    invoke-static {p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->-$$Nest$fgetmSingleScanListeners(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v2

    :goto_68
    if-ge v1, v2, :cond_8a

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v1, v1, 0x1

    check-cast v3, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;

    .line 1809
    iget-object v4, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    iget-object v5, v3, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;->clientInfo:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;

    .line 1810
    invoke-static {v0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->describeForLog([Landroid/net/wifi/WifiScanner$ScanData;)Ljava/lang/String;

    move-result-object v6

    .line 1809
    const-string v7, "singleScanResults listener"

    invoke-virtual {v4, v7, v5, v6}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->logCallback(Ljava/lang/String;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;Ljava/lang/String;)V

    .line 1811
    iget-object v4, v3, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;->clientInfo:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;

    new-instance v5, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$$ExternalSyntheticLambda8;

    invoke-direct {v5, p0, v0, v3}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$$ExternalSyntheticLambda8;-><init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;[Landroid/net/wifi/WifiScanner$ScanData;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;)V

    invoke-virtual {v4, v5}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;->reportEvent(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ListenerCallback;)V

    goto :goto_68

    :cond_8a
    return-void
.end method

.method sendOpFailedToAllAndClear(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;ILjava/lang/String;)V
    .registers 12

    .line 1696
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :cond_6
    :goto_6
    if-ge v2, v0, :cond_5f

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;

    .line 1697
    iget-object v4, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    iget-object v5, v3, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;->clientInfo:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "reason="

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ", "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "singleScanFailed"

    invoke-virtual {v4, v7, v5, v6}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->logCallback(Ljava/lang/String;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;Ljava/lang/String;)V

    .line 1700
    :try_start_2f
    iget-object v4, v3, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;->clientInfo:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;

    iget-object v4, v4, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;->mListener:Landroid/net/wifi/IWifiScannerListener;

    invoke-interface {v4, p2, p3}, Landroid/net/wifi/IWifiScannerListener;->onFailure(ILjava/lang/String;)V
    :try_end_36
    .catch Ljava/lang/Exception; {:try_start_2f .. :try_end_36} :catch_37

    goto :goto_4a

    .line 1702
    :catch_37
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Failed to call onFailure: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, v3, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;->clientInfo:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->loge(Ljava/lang/String;)V

    .line 1704
    :goto_4a
    iget-object v4, v3, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;->clientInfo:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;

    invoke-static {v4}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;->-$$Nest$munregister(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;)V

    .line 1705
    iget-object v3, v3, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;->settings:Ljava/lang/Object;

    if-eqz v3, :cond_6

    .line 1706
    instance-of v4, v3, Landroid/net/wifi/WifiScanner$ScanSettings;

    if-eqz v4, :cond_6

    .line 1707
    check-cast v3, Landroid/net/wifi/WifiScanner$ScanSettings;

    iget-boolean v3, v3, Landroid/net/wifi/WifiScanner$ScanSettings;->ignoreLocationSettings:Z

    if-eqz v3, :cond_6

    const/4 v1, 0x1

    goto :goto_6

    :cond_5f
    if-eqz v1, :cond_81

    .line 1718
    iget-object p2, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    invoke-static {p2}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->-$$Nest$fgetmAlarmManager(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Landroid/app/AlarmManager;

    move-result-object v0

    iget-object p2, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    invoke-static {p2}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->-$$Nest$fgetmClock(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Lcom/android/server/wifi/Clock;

    move-result-object p2

    .line 1719
    invoke-virtual {p2}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide p2

    const-wide/16 v1, 0x3a98

    add-long v2, p2, v1

    iget-object v5, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mEmergencyScanEndIndicationListener:Landroid/app/AlarmManager$OnAlarmListener;

    .line 1722
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v6

    const/4 v1, 0x2

    .line 1718
    const-string v4, "WifiScanningServiceEmergencyScanEnd"

    invoke-virtual/range {v0 .. v6}, Landroid/app/AlarmManager;->set(IJLjava/lang/String;Landroid/app/AlarmManager$OnAlarmListener;Landroid/os/Handler;)V

    .line 1724
    :cond_81
    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    return-void
.end method

.method tryToStartNewScan()V
    .registers 15

    .line 1611
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mPendingScans:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 1614
    :cond_9
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->-$$Nest$fgetmChannelHelper(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Lcom/android/server/wifi/scanner/ChannelHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/scanner/ChannelHelper;->updateChannels()V

    .line 1616
    new-instance v0, Lcom/android/server/wifi/WifiNative$ScanSettings;

    invoke-direct {v0}, Lcom/android/server/wifi/WifiNative$ScanSettings;-><init>()V

    const/4 v1, 0x1

    .line 1617
    iput v1, v0, Lcom/android/server/wifi/WifiNative$ScanSettings;->num_buckets:I

    .line 1618
    new-instance v2, Lcom/android/server/wifi/WifiNative$BucketSettings;

    invoke-direct {v2}, Lcom/android/server/wifi/WifiNative$BucketSettings;-><init>()V

    const/4 v3, 0x0

    .line 1619
    iput v3, v2, Lcom/android/server/wifi/WifiNative$BucketSettings;->bucket:I

    .line 1620
    iput v3, v2, Lcom/android/server/wifi/WifiNative$BucketSettings;->period_ms:I

    .line 1621
    iput v1, v2, Lcom/android/server/wifi/WifiNative$BucketSettings;->report_events:I

    .line 1623
    iget-object v4, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    invoke-static {v4}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->-$$Nest$fgetmChannelHelper(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Lcom/android/server/wifi/scanner/ChannelHelper;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/server/wifi/scanner/ChannelHelper;->createChannelCollection()Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;

    move-result-object v4

    .line 1624
    iget-object v5, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    invoke-static {v5}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->-$$Nest$fgetmChannelHelper(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Lcom/android/server/wifi/scanner/ChannelHelper;

    move-result-object v5

    const/16 v6, 0x8

    .line 1625
    invoke-virtual {v5, v6}, Lcom/android/server/wifi/scanner/ChannelHelper;->getAvailableScanChannels(I)[[Landroid/net/wifi/WifiScanner$ChannelSpec;

    move-result-object v5

    .line 1626
    array-length v6, v5

    if-lez v6, :cond_45

    aget-object v5, v5, v3

    array-length v5, v5

    if-lez v5, :cond_45

    goto :goto_46

    :cond_45
    move v1, v3

    .line 1628
    :goto_46
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 1629
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 1630
    iget-object v7, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mPendingScans:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v8

    move v9, v3

    :goto_57
    if-ge v9, v8, :cond_e9

    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v9, v9, 0x1

    check-cast v10, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;

    .line 1631
    iget v11, v0, Lcom/android/server/wifi/WifiNative$ScanSettings;->scanType:I

    iget-object v12, v10, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;->settings:Ljava/lang/Object;

    check-cast v12, Landroid/net/wifi/WifiScanner$ScanSettings;

    iget v12, v12, Landroid/net/wifi/WifiScanner$ScanSettings;->type:I

    invoke-virtual {p0, v11, v12}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mergeScanTypes(II)I

    move-result v11

    iput v11, v0, Lcom/android/server/wifi/WifiNative$ScanSettings;->scanType:I

    if-eqz v1, :cond_7e

    .line 1633
    iget-boolean v11, v0, Lcom/android/server/wifi/WifiNative$ScanSettings;->enable6GhzRnr:Z

    iget-object v12, v10, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;->settings:Ljava/lang/Object;

    check-cast v12, Landroid/net/wifi/WifiScanner$ScanSettings;

    invoke-direct {p0, v11, v12}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mergeRnrSetting(ZLandroid/net/wifi/WifiScanner$ScanSettings;)Z

    move-result v11

    iput-boolean v11, v0, Lcom/android/server/wifi/WifiNative$ScanSettings;->enable6GhzRnr:Z

    goto :goto_80

    .line 1636
    :cond_7e
    iput-boolean v3, v0, Lcom/android/server/wifi/WifiNative$ScanSettings;->enable6GhzRnr:Z

    .line 1638
    :goto_80
    iget-object v11, v10, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;->settings:Ljava/lang/Object;

    check-cast v11, Landroid/net/wifi/WifiScanner$ScanSettings;

    invoke-virtual {v4, v11}, Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;->addChannels(Landroid/net/wifi/WifiScanner$ScanSettings;)V

    .line 1639
    iget-object v11, v10, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;->settings:Ljava/lang/Object;

    check-cast v11, Landroid/net/wifi/WifiScanner$ScanSettings;

    iget-object v11, v11, Landroid/net/wifi/WifiScanner$ScanSettings;->hiddenNetworks:Ljava/util/List;

    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_91
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_aa

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/net/wifi/WifiScanner$ScanSettings$HiddenNetwork;

    .line 1640
    new-instance v13, Lcom/android/server/wifi/WifiNative$HiddenNetwork;

    invoke-direct {v13}, Lcom/android/server/wifi/WifiNative$HiddenNetwork;-><init>()V

    .line 1641
    iget-object v12, v12, Landroid/net/wifi/WifiScanner$ScanSettings$HiddenNetwork;->ssid:Ljava/lang/String;

    iput-object v12, v13, Lcom/android/server/wifi/WifiNative$HiddenNetwork;->ssid:Ljava/lang/String;

    .line 1642
    invoke-interface {v5, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_91

    .line 1644
    :cond_aa
    iget-object v11, v10, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;->settings:Ljava/lang/Object;

    check-cast v11, Landroid/net/wifi/WifiScanner$ScanSettings;

    invoke-direct {p0, v6, v11}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mergeVendorIes(Ljava/util/List;Landroid/net/wifi/WifiScanner$ScanSettings;)V

    .line 1645
    iget-object v11, v10, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;->settings:Ljava/lang/Object;

    check-cast v11, Landroid/net/wifi/WifiScanner$ScanSettings;

    iget v11, v11, Landroid/net/wifi/WifiScanner$ScanSettings;->reportEvents:I

    and-int/lit8 v11, v11, 0x2

    if-eqz v11, :cond_c1

    .line 1647
    iget v11, v2, Lcom/android/server/wifi/WifiNative$BucketSettings;->report_events:I

    or-int/lit8 v11, v11, 0x2

    iput v11, v2, Lcom/android/server/wifi/WifiNative$BucketSettings;->report_events:I

    .line 1650
    :cond_c1
    iget-object v11, v10, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;->clientInfo:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;

    if-eqz v11, :cond_d8

    .line 1651
    iget-object v11, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    invoke-static {v11}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object v11

    invoke-virtual {v11}, Lcom/android/server/wifi/WifiMetrics;->getScanMetrics()Lcom/android/server/wifi/WifiMetrics$ScanMetrics;

    move-result-object v11

    iget-object v12, v10, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;->clientInfo:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;

    invoke-static {v12}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;->-$$Nest$fgetmUid(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;)I

    move-result v12

    invoke-virtual {v11, v12}, Lcom/android/server/wifi/WifiMetrics$ScanMetrics;->setClientUid(I)V

    .line 1653
    :cond_d8
    iget-object v11, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    invoke-static {v11}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object v11

    invoke-virtual {v11}, Lcom/android/server/wifi/WifiMetrics;->getScanMetrics()Lcom/android/server/wifi/WifiMetrics$ScanMetrics;

    move-result-object v11

    iget-object v10, v10, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;->workSource:Landroid/os/WorkSource;

    invoke-virtual {v11, v10}, Lcom/android/server/wifi/WifiMetrics$ScanMetrics;->setWorkSource(Landroid/os/WorkSource;)V

    goto/16 :goto_57

    .line 1656
    :cond_e9
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_10f

    .line 1657
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [Lcom/android/server/wifi/WifiNative$HiddenNetwork;

    iput-object v1, v0, Lcom/android/server/wifi/WifiNative$ScanSettings;->hiddenNetworks:[Lcom/android/server/wifi/WifiNative$HiddenNetwork;

    .line 1659
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v1

    move v7, v3

    move v8, v7

    :goto_fd
    if-ge v8, v1, :cond_10f

    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    add-int/lit8 v8, v8, 0x1

    check-cast v9, Lcom/android/server/wifi/WifiNative$HiddenNetwork;

    .line 1660
    iget-object v10, v0, Lcom/android/server/wifi/WifiNative$ScanSettings;->hiddenNetworks:[Lcom/android/server/wifi/WifiNative$HiddenNetwork;

    add-int/lit8 v11, v7, 0x1

    aput-object v9, v10, v7

    move v7, v11

    goto :goto_fd

    .line 1663
    :cond_10f
    invoke-static {v6}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->getVendorIesBytesFromVendorIesList(Ljava/util/List;)[B

    move-result-object v1

    iput-object v1, v0, Lcom/android/server/wifi/WifiNative$ScanSettings;->vendorIes:[B

    const v1, 0x7fffffff

    .line 1665
    invoke-virtual {v4, v2, v1}, Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;->fillBucketSettings(Lcom/android/server/wifi/WifiNative$BucketSettings;I)V

    .line 1666
    filled-new-array {v2}, [Lcom/android/server/wifi/WifiNative$BucketSettings;

    move-result-object v1

    iput-object v1, v0, Lcom/android/server/wifi/WifiNative$ScanSettings;->buckets:[Lcom/android/server/wifi/WifiNative$BucketSettings;

    .line 1668
    iget-object v1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mScannerImplsTracker:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$ScannerImplsTracker;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$ScannerImplsTracker;->startSingleScan(Lcom/android/server/wifi/WifiNative$ScanSettings;)Z

    move-result v1

    .line 1682
    iget-object v2, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    if-eqz v1, :cond_149

    .line 1669
    invoke-static {v2}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiMetrics;->getScanMetrics()Lcom/android/server/wifi/WifiMetrics$ScanMetrics;

    move-result-object v1

    invoke-virtual {v1, v3}, Lcom/android/server/wifi/WifiMetrics$ScanMetrics;->logScanStarted(I)V

    .line 1673
    iput-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mActiveScanSettings:Lcom/android/server/wifi/WifiNative$ScanSettings;

    .line 1675
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mActiveScans:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;

    .line 1676
    iget-object v1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mPendingScans:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;

    iput-object v1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mActiveScans:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;

    .line 1677
    iput-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mPendingScans:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;

    .line 1679
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 1680
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mScanningState:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$ScanningState;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/wifi/x/com/android/internal/util/IState;)V

    return-void

    .line 1682
    :cond_149
    invoke-static {v2}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mPendingScans:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;

    .line 1683
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    .line 1682
    invoke-virtual {v0, v3, v1}, Lcom/android/server/wifi/WifiMetrics;->incrementScanReturnEntry(II)V

    .line 1684
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiMetrics;->getScanMetrics()Lcom/android/server/wifi/WifiMetrics$ScanMetrics;

    move-result-object v0

    invoke-virtual {v0, v3}, Lcom/android/server/wifi/WifiMetrics$ScanMetrics;->logScanFailedToStart(I)V

    .line 1688
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->mPendingScans:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;

    const/4 v1, -0x1

    const-string v2, "Failed to start single scan"

    invoke-virtual {p0, v0, v1, v2}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->sendOpFailedToAllAndClear(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;ILjava/lang/String;)V

    return-void
.end method

.method validateScanRequest(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;Landroid/net/wifi/WifiScanner$ScanSettings;)Z
    .registers 8

    const/4 v0, 0x0

    .line 1462
    const-string v1, "WifiScanningService"

    if-nez p1, :cond_17

    .line 1463
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Failing single scan request ClientInfo not found "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 1466
    :cond_17
    iget v2, p2, Landroid/net/wifi/WifiScanner$ScanSettings;->band:I

    if-nez v2, :cond_28

    .line 1467
    iget-object v2, p2, Landroid/net/wifi/WifiScanner$ScanSettings;->channels:[Landroid/net/wifi/WifiScanner$ChannelSpec;

    if-eqz v2, :cond_22

    array-length v2, v2

    if-nez v2, :cond_28

    .line 1468
    :cond_22
    const-string p0, "Failing single scan because channel list was empty"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 1472
    :cond_28
    iget v2, p2, Landroid/net/wifi/WifiScanner$ScanSettings;->type:I

    invoke-virtual {p0, v2}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->validateScanType(I)Z

    move-result v2

    if-nez v2, :cond_44

    .line 1473
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Invalid scan type "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p2, Landroid/net/wifi/WifiScanner$ScanSettings;->type:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 1476
    :cond_44
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Landroid/content/Context;

    move-result-object p0

    const-string v2, "android.permission.NETWORK_STACK"

    .line 1477
    invoke-virtual {p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;->getUid()I

    move-result v3

    const/4 v4, -0x1

    .line 1476
    invoke-virtual {p0, v2, v4, v3}, Landroid/content/Context;->checkPermission(Ljava/lang/String;II)I

    move-result p0

    if-ne p0, v4, :cond_97

    .line 1479
    iget-object p0, p2, Landroid/net/wifi/WifiScanner$ScanSettings;->hiddenNetworks:Ljava/util/List;

    invoke-static {p0}, Lcom/android/server/wifi/util/ArrayUtils;->isEmpty(Ljava/util/Collection;)Z

    move-result p0

    const-string v2, "Failing single scan because app "

    if-nez p0, :cond_7a

    .line 1480
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;->getUid()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " does not have permission to set hidden networks"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 1484
    :cond_7a
    iget p0, p2, Landroid/net/wifi/WifiScanner$ScanSettings;->type:I

    if-eqz p0, :cond_97

    .line 1485
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;->getUid()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " does not have permission to set type"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    :cond_97
    const/4 p0, 0x1

    return p0
.end method

.method validateScanType(I)Z
    .registers 3

    .line 0
    const/4 p0, 0x1

    if-eqz p1, :cond_a

    if-eq p1, p0, :cond_a

    const/4 v0, 0x2

    if-ne p1, v0, :cond_9

    goto :goto_a

    :cond_9
    const/4 p0, 0x0

    :cond_a
    :goto_a
    return p0
.end method
