.class Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;
.super Lcom/android/wifi/x/com/android/internal/util/StateMachine;
.source "WifiScanningServiceImpl.java"


# instance fields
.field private final mActivePnoScans:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;

.field private final mDefaultState:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$DefaultState;

.field private final mHwPnoScanState:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$HwPnoScanState;

.field private mInternalClientInfo:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$InternalClientInfo;

.field private final mScannerImplsTracker:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$ScannerImplsTracker;

.field private final mSingleScanState:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SingleScanState;

.field private final mStartedState:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$StartedState;

.field private final mSwPnoScanState:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState;

.field final synthetic this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;


# direct methods
.method public static synthetic $r8$lambda$QXzCbc-dYfggC2oTokCub3fLI-c(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;ILjava/lang/String;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;Landroid/net/wifi/IWifiScannerListener;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->lambda$sendPnoScanFailedToAllAndClear$1(ILjava/lang/String;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;Landroid/net/wifi/IWifiScannerListener;)V

    return-void
.end method

.method public static synthetic $r8$lambda$o2PFCsJXrXhLnfzFQnu06q1TLx4(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;[Landroid/net/wifi/ScanResult;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;Landroid/net/wifi/IWifiScannerListener;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->lambda$reportPnoNetworkFound$0([Landroid/net/wifi/ScanResult;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;Landroid/net/wifi/IWifiScannerListener;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmActivePnoScans(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;)Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->mActivePnoScans:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDefaultState(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;)Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$DefaultState;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->mDefaultState:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$DefaultState;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHwPnoScanState(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;)Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$HwPnoScanState;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->mHwPnoScanState:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$HwPnoScanState;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmInternalClientInfo(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;)Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$InternalClientInfo;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->mInternalClientInfo:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$InternalClientInfo;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmScannerImplsTracker(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;)Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$ScannerImplsTracker;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->mScannerImplsTracker:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$ScannerImplsTracker;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSingleScanState(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;)Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SingleScanState;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->mSingleScanState:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SingleScanState;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmStartedState(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;)Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$StartedState;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->mStartedState:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$StartedState;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSwPnoScanState(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;)Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->mSwPnoScanState:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$maddHwPnoScanRequest(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;Landroid/net/wifi/WifiScanner$ScanSettings;Landroid/net/wifi/WifiScanner$PnoSettings;)Z
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->addHwPnoScanRequest(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;Landroid/net/wifi/WifiScanner$ScanSettings;Landroid/net/wifi/WifiScanner$PnoSettings;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$maddInternalClient(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->addInternalClient(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$maddPnoScanRequest(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;Landroid/net/wifi/WifiScanner$ScanSettings;Landroid/net/wifi/WifiScanner$PnoSettings;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->addPnoScanRequest(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;Landroid/net/wifi/WifiScanner$ScanSettings;Landroid/net/wifi/WifiScanner$PnoSettings;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$maddSingleScanRequest(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;Landroid/net/wifi/WifiScanner$ScanSettings;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->addSingleScanRequest(Landroid/net/wifi/WifiScanner$ScanSettings;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetScanSettings(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;)Landroid/net/wifi/WifiScanner$ScanSettings;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->getScanSettings()Landroid/net/wifi/WifiScanner$ScanSettings;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$misSingleScanNeeded(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;[Landroid/net/wifi/ScanResult;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->isSingleScanNeeded([Landroid/net/wifi/ScanResult;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mremoveHwPnoScanRequest(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->removeHwPnoScanRequest(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mremoveInternalClient(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->removeInternalClient()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mremovePnoScanRequest(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;)Landroid/util/Pair;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->removePnoScanRequest(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;)Landroid/util/Pair;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mreportPnoNetworkFound(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;[Landroid/net/wifi/ScanResult;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->reportPnoNetworkFound([Landroid/net/wifi/ScanResult;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msendPnoScanFailedToAllAndClear(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;ILjava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->sendPnoScanFailedToAllAndClear(ILjava/lang/String;)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;Landroid/os/Looper;)V
    .registers 9

    .line 2435
    iput-object p1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    .line 2436
    const-string v0, "WifiPnoScanStateMachine"

    invoke-direct {p0, v0, p2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;-><init>(Ljava/lang/String;Landroid/os/Looper;)V

    .line 2423
    new-instance p2, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$DefaultState;

    invoke-direct {p2, p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$DefaultState;-><init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;)V

    iput-object p2, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->mDefaultState:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$DefaultState;

    .line 2424
    new-instance v0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$StartedState;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$StartedState;-><init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;)V

    iput-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->mStartedState:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$StartedState;

    .line 2425
    new-instance v1, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$HwPnoScanState;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$HwPnoScanState;-><init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;)V

    iput-object v1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->mHwPnoScanState:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$HwPnoScanState;

    .line 2426
    new-instance v2, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState;

    invoke-direct {v2, p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState;-><init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;)V

    iput-object v2, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->mSwPnoScanState:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState;

    .line 2427
    new-instance v3, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SingleScanState;

    invoke-direct {v3, p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SingleScanState;-><init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;)V

    iput-object v3, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->mSingleScanState:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SingleScanState;

    .line 2430
    new-instance v4, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;

    const/4 v5, 0x0

    invoke-direct {v4, p1, v5}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;-><init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl-IA;)V

    iput-object v4, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->mActivePnoScans:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;

    .line 2438
    new-instance p1, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$ScannerImplsTracker;

    invoke-direct {p1, p0, v5}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$ScannerImplsTracker;-><init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl-IA;)V

    iput-object p1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->mScannerImplsTracker:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$ScannerImplsTracker;

    const/16 p1, 0x100

    .line 2440
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->setLogRecSize(I)V

    const/4 p1, 0x0

    .line 2441
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->setLogOnlyTransitions(Z)V

    .line 2444
    invoke-virtual {p0, p2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;)V

    .line 2445
    invoke-virtual {p0, v0, p2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;Lcom/android/wifi/x/com/android/internal/util/State;)V

    .line 2446
    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;Lcom/android/wifi/x/com/android/internal/util/State;)V

    .line 2447
    invoke-virtual {p0, v3, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;Lcom/android/wifi/x/com/android/internal/util/State;)V

    .line 2448
    invoke-virtual {p0, v2, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;Lcom/android/wifi/x/com/android/internal/util/State;)V

    .line 2451
    invoke-virtual {p0, p2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->setInitialState(Lcom/android/wifi/x/com/android/internal/util/State;)V

    return-void
.end method

.method static synthetic access$1000(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;Ljava/lang/String;)V
    .registers 2

    .line 2421
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->loge(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1100(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;Ljava/lang/String;)V
    .registers 2

    .line 2421
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->loge(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$700(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;Ljava/lang/String;)V
    .registers 2

    .line 2421
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->loge(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$800(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;Ljava/lang/String;)V
    .registers 2

    .line 2421
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->loge(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$900(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;Ljava/lang/String;)V
    .registers 2

    .line 2421
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->loge(Ljava/lang/String;)V

    return-void
.end method

.method private addHwPnoScanRequest(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;Landroid/net/wifi/WifiScanner$ScanSettings;Landroid/net/wifi/WifiScanner$PnoSettings;)Z
    .registers 12

    const/4 v0, 0x0

    if-nez p1, :cond_b

    .line 3219
    const-string p0, "WifiScanningService"

    const-string p1, "Failing scan request ClientInfo not found "

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 3222
    :cond_b
    iget-object v1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->mActivePnoScans:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_19

    .line 3223
    const-string p1, "Failing scan request because there is already an active scan"

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->loge(Ljava/lang/String;)V

    return v0

    .line 3227
    :cond_19
    invoke-direct {p0, p2, p3}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->convertToWifiNativePnoSettings(Landroid/net/wifi/WifiScanner$ScanSettings;Landroid/net/wifi/WifiScanner$PnoSettings;)Lcom/android/server/wifi/WifiNative$PnoSettings;

    move-result-object v1

    .line 3228
    iget-object v2, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->mScannerImplsTracker:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$ScannerImplsTracker;

    invoke-virtual {v2, v1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$ScannerImplsTracker;->setHwPnoList(Lcom/android/server/wifi/WifiNative$PnoSettings;)Z

    move-result v1

    if-nez v1, :cond_26

    return v0

    .line 3231
    :cond_26
    iget-object v2, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    const-string v3, "addHwPnoScanRequest"

    const/4 v5, 0x0

    move-object v4, p1

    move-object v6, p2

    move-object v7, p3

    invoke-virtual/range {v2 .. v7}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->logScanRequest(Ljava/lang/String;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;Landroid/os/WorkSource;Landroid/net/wifi/WifiScanner$ScanSettings;Landroid/net/wifi/WifiScanner$PnoSettings;)V

    .line 3232
    invoke-direct {p0, v4, v6, v7}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->addPnoScanRequest(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;Landroid/net/wifi/WifiScanner$ScanSettings;Landroid/net/wifi/WifiScanner$PnoSettings;)V

    const/4 p0, 0x1

    return p0
.end method

.method private addInternalClient(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;)V
    .registers 9

    .line 3195
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->mInternalClientInfo:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$InternalClientInfo;

    if-nez v0, :cond_21

    .line 3196
    new-instance v1, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$InternalClientInfo;

    iget-object v2, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    invoke-virtual {p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;->getUid()I

    move-result v3

    new-instance v5, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$InternalListener;

    const/4 v0, 0x0

    invoke-direct {v5, v0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$InternalListener;-><init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl-IA;)V

    invoke-static {p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;->-$$Nest$fgetmAttributionTag(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;)Ljava/lang/String;

    move-result-object v6

    const-string v4, "internal"

    invoke-direct/range {v1 .. v6}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$InternalClientInfo;-><init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;ILjava/lang/String;Landroid/net/wifi/IWifiScannerListener;Ljava/lang/String;)V

    iput-object v1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->mInternalClientInfo:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$InternalClientInfo;

    .line 3198
    invoke-virtual {v1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;->register()V

    return-void

    .line 3200
    :cond_21
    const-string p0, "WifiScanningService"

    const-string p1, "Internal client for PNO already exists"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private addPnoScanRequest(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;Landroid/net/wifi/WifiScanner$ScanSettings;Landroid/net/wifi/WifiScanner$PnoSettings;)V
    .registers 6

    .line 3206
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->mActivePnoScans:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;

    sget-object v1, Lcom/android/server/wifi/ClientModeImpl;->WIFI_WORK_SOURCE:Landroid/os/WorkSource;

    .line 3207
    invoke-static {p3, p2}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p2

    .line 3206
    invoke-virtual {v0, p1, v1, p2}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;->addRequest(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;Landroid/os/WorkSource;Ljava/lang/Object;)V

    .line 3208
    invoke-direct {p0, p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->addInternalClient(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;)V

    return-void
.end method

.method private addSingleScanRequest(Landroid/net/wifi/WifiScanner$ScanSettings;)V
    .registers 7

    .line 3278
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->mInternalClientInfo:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$InternalClientInfo;

    if-eqz v0, :cond_25

    .line 3279
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    const v1, 0x27015

    .line 3280
    iput v1, v0, Landroid/os/Message;->what:I

    .line 3281
    new-instance v1, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ScanParams;

    iget-object v2, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->mInternalClientInfo:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$InternalClientInfo;

    iget-object v2, v2, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;->mListener:Landroid/net/wifi/IWifiScannerListener;

    sget-object v3, Lcom/android/server/wifi/ClientModeImpl;->WIFI_WORK_SOURCE:Landroid/os/WorkSource;

    const-string v4, "WIFI_INTERNAL"

    invoke-direct {v1, v2, p1, v3, v4}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ScanParams;-><init>(Landroid/net/wifi/IWifiScannerListener;Landroid/net/wifi/WifiScanner$ScanSettings;Landroid/os/WorkSource;Ljava/lang/String;)V

    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 3283
    iget-object p1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    invoke-static {p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->-$$Nest$fgetmSingleScanStateMachine(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    .line 3285
    :cond_25
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiMetrics;->getScanMetrics()Lcom/android/server/wifi/WifiMetrics$ScanMetrics;

    move-result-object p0

    sget-object p1, Lcom/android/server/wifi/ClientModeImpl;->WIFI_WORK_SOURCE:Landroid/os/WorkSource;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiMetrics$ScanMetrics;->setWorkSource(Landroid/os/WorkSource;)V

    return-void
.end method

.method private convertToWifiNativePnoSettings(Landroid/net/wifi/WifiScanner$ScanSettings;Landroid/net/wifi/WifiScanner$PnoSettings;)Lcom/android/server/wifi/WifiNative$PnoSettings;
    .registers 6

    .line 3155
    new-instance p0, Lcom/android/server/wifi/WifiNative$PnoSettings;

    invoke-direct {p0}, Lcom/android/server/wifi/WifiNative$PnoSettings;-><init>()V

    .line 3156
    iget p1, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->periodInMs:I

    iput p1, p0, Lcom/android/server/wifi/WifiNative$PnoSettings;->periodInMs:I

    .line 3157
    iget p1, p2, Landroid/net/wifi/WifiScanner$PnoSettings;->min5GHzRssi:I

    iput p1, p0, Lcom/android/server/wifi/WifiNative$PnoSettings;->min5GHzRssi:I

    .line 3158
    iget p1, p2, Landroid/net/wifi/WifiScanner$PnoSettings;->min24GHzRssi:I

    iput p1, p0, Lcom/android/server/wifi/WifiNative$PnoSettings;->min24GHzRssi:I

    .line 3159
    iget p1, p2, Landroid/net/wifi/WifiScanner$PnoSettings;->min6GHzRssi:I

    iput p1, p0, Lcom/android/server/wifi/WifiNative$PnoSettings;->min6GHzRssi:I

    .line 3160
    iget p1, p2, Landroid/net/wifi/WifiScanner$PnoSettings;->scanIterations:I

    iput p1, p0, Lcom/android/server/wifi/WifiNative$PnoSettings;->scanIterations:I

    .line 3161
    iget p1, p2, Landroid/net/wifi/WifiScanner$PnoSettings;->scanIntervalMultiplier:I

    iput p1, p0, Lcom/android/server/wifi/WifiNative$PnoSettings;->scanIntervalMultiplier:I

    .line 3162
    iget-boolean p1, p2, Landroid/net/wifi/WifiScanner$PnoSettings;->isConnected:Z

    iput-boolean p1, p0, Lcom/android/server/wifi/WifiNative$PnoSettings;->isConnected:Z

    .line 3163
    iget-object p1, p2, Landroid/net/wifi/WifiScanner$PnoSettings;->networkList:[Landroid/net/wifi/WifiScanner$PnoSettings$PnoNetwork;

    array-length p1, p1

    new-array p1, p1, [Lcom/android/server/wifi/WifiNative$PnoNetwork;

    iput-object p1, p0, Lcom/android/server/wifi/WifiNative$PnoSettings;->networkList:[Lcom/android/server/wifi/WifiNative$PnoNetwork;

    const/4 p1, 0x0

    .line 3165
    :goto_29
    iget-object v0, p2, Landroid/net/wifi/WifiScanner$PnoSettings;->networkList:[Landroid/net/wifi/WifiScanner$PnoSettings$PnoNetwork;

    array-length v0, v0

    if-ge p1, v0, :cond_52

    .line 3166
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative$PnoSettings;->networkList:[Lcom/android/server/wifi/WifiNative$PnoNetwork;

    new-instance v1, Lcom/android/server/wifi/WifiNative$PnoNetwork;

    invoke-direct {v1}, Lcom/android/server/wifi/WifiNative$PnoNetwork;-><init>()V

    aput-object v1, v0, p1

    .line 3167
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative$PnoSettings;->networkList:[Lcom/android/server/wifi/WifiNative$PnoNetwork;

    aget-object v0, v0, p1

    iget-object v1, p2, Landroid/net/wifi/WifiScanner$PnoSettings;->networkList:[Landroid/net/wifi/WifiScanner$PnoSettings$PnoNetwork;

    aget-object v1, v1, p1

    iget-object v2, v1, Landroid/net/wifi/WifiScanner$PnoSettings$PnoNetwork;->ssid:Ljava/lang/String;

    iput-object v2, v0, Lcom/android/server/wifi/WifiNative$PnoNetwork;->ssid:Ljava/lang/String;

    .line 3168
    iget-byte v2, v1, Landroid/net/wifi/WifiScanner$PnoSettings$PnoNetwork;->flags:B

    iput-byte v2, v0, Lcom/android/server/wifi/WifiNative$PnoNetwork;->flags:B

    .line 3169
    iget-byte v2, v1, Landroid/net/wifi/WifiScanner$PnoSettings$PnoNetwork;->authBitField:B

    iput-byte v2, v0, Lcom/android/server/wifi/WifiNative$PnoNetwork;->auth_bit_field:B

    .line 3171
    iget-object v1, v1, Landroid/net/wifi/WifiScanner$PnoSettings$PnoNetwork;->frequencies:[I

    iput-object v1, v0, Lcom/android/server/wifi/WifiNative$PnoNetwork;->frequencies:[I

    add-int/lit8 p1, p1, 0x1

    goto :goto_29

    :cond_52
    return-object p0
.end method

.method private getScanSettings()Landroid/net/wifi/WifiScanner$ScanSettings;
    .registers 2

    .line 3179
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->mActivePnoScans:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;

    invoke-virtual {p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;->getAllSettings()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/util/Pair;

    .line 3180
    iget-object p0, p0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p0, Landroid/net/wifi/WifiScanner$ScanSettings;

    return-object p0

    :cond_1b
    const/4 p0, 0x0

    return-object p0
.end method

.method private isSingleScanNeeded([Landroid/net/wifi/ScanResult;)Z
    .registers 6

    .line 3293
    array-length p0, p1

    const/4 v0, 0x0

    move v1, v0

    :goto_3
    if-ge v1, p0, :cond_14

    aget-object v2, p1, v1

    .line 3294
    iget-object v3, v2, Landroid/net/wifi/ScanResult;->informationElements:[Landroid/net/wifi/ScanResult$InformationElement;

    if-eqz v3, :cond_11

    iget-object v2, v2, Landroid/net/wifi/ScanResult;->informationElements:[Landroid/net/wifi/ScanResult$InformationElement;

    array-length v2, v2

    if-lez v2, :cond_11

    return v0

    :cond_11
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_14
    const/4 p0, 0x1

    return p0
.end method

.method private synthetic lambda$reportPnoNetworkFound$0([Landroid/net/wifi/ScanResult;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;Landroid/net/wifi/IWifiScannerListener;)V
    .registers 4

    .line 3254
    :try_start_0
    invoke-interface {p3, p1}, Landroid/net/wifi/IWifiScannerListener;->onPnoNetworkFound([Landroid/net/wifi/ScanResult;)V
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_3} :catch_4

    return-void

    .line 3256
    :catch_4
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "Failed to call onPnoNetworkFound: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->loge(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$sendPnoScanFailedToAllAndClear$1(ILjava/lang/String;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;Landroid/net/wifi/IWifiScannerListener;)V
    .registers 5

    .line 3267
    :try_start_0
    invoke-interface {p4, p1, p2}, Landroid/net/wifi/IWifiScannerListener;->onFailure(ILjava/lang/String;)V
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_3} :catch_4

    return-void

    .line 3269
    :catch_4
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Failed to call onFailure: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->loge(Ljava/lang/String;)V

    return-void
.end method

.method private removeHwPnoScanRequest(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;)V
    .registers 9

    if-eqz p1, :cond_1e

    .line 3239
    invoke-direct {p0, p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->removePnoScanRequest(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;)Landroid/util/Pair;

    move-result-object v0

    .line 3240
    invoke-virtual {p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;->cleanup()V

    if-eqz v0, :cond_1e

    .line 3242
    iget-object v1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    iget-object p0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    move-object v5, p0

    check-cast v5, Landroid/net/wifi/WifiScanner$ScanSettings;

    iget-object p0, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    move-object v6, p0

    check-cast v6, Landroid/net/wifi/WifiScanner$PnoSettings;

    const-string v2, "removeHwPnoScanRequest"

    const/4 v4, 0x0

    move-object v3, p1

    invoke-virtual/range {v1 .. v6}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->logScanRequest(Ljava/lang/String;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;Landroid/os/WorkSource;Landroid/net/wifi/WifiScanner$ScanSettings;Landroid/net/wifi/WifiScanner$PnoSettings;)V

    :cond_1e
    return-void
.end method

.method private removeInternalClient()V
    .registers 2

    .line 3186
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->mInternalClientInfo:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$InternalClientInfo;

    if-eqz v0, :cond_b

    .line 3187
    invoke-virtual {v0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;->cleanup()V

    const/4 v0, 0x0

    .line 3188
    iput-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->mInternalClientInfo:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$InternalClientInfo;

    return-void

    .line 3190
    :cond_b
    const-string p0, "WifiScanningService"

    const-string v0, "No Internal client for PNO"

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private removePnoScanRequest(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;)Landroid/util/Pair;
    .registers 2

    .line 3212
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->mActivePnoScans:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;->removeRequest(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/util/Pair;

    return-object p0
.end method

.method private reportPnoNetworkFound([Landroid/net/wifi/ScanResult;)V
    .registers 9

    .line 3249
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->mActivePnoScans:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v1, :cond_27

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;

    .line 3250
    iget-object v3, v3, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;->clientInfo:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;

    .line 3251
    iget-object v4, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    const-string v5, "pnoNetworkFound"

    invoke-static {p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->describeForLog([Landroid/net/wifi/ScanResult;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v5, v3, v6}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->logCallback(Ljava/lang/String;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;Ljava/lang/String;)V

    .line 3252
    new-instance v4, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$$ExternalSyntheticLambda0;

    invoke-direct {v4, p0, p1, v3}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;[Landroid/net/wifi/ScanResult;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;)V

    invoke-virtual {v3, v4}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;->reportEvent(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ListenerCallback;)V

    goto :goto_7

    :cond_27
    return-void
.end method

.method private sendPnoScanFailedToAllAndClear(ILjava/lang/String;)V
    .registers 8

    .line 3263
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->mActivePnoScans:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v1, :cond_1c

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;

    .line 3264
    iget-object v3, v3, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;->clientInfo:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;

    .line 3265
    new-instance v4, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$$ExternalSyntheticLambda1;

    invoke-direct {v4, p0, p1, p2, v3}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;ILjava/lang/String;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;)V

    invoke-virtual {v3, v4}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;->reportEvent(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ListenerCallback;)V

    goto :goto_7

    .line 3273
    :cond_1c
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->mActivePnoScans:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->clear()V

    return-void
.end method


# virtual methods
.method protected getLogRecString(Landroid/os/Message;)Ljava/lang/String;
    .registers 4

    .line 2470
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 2472
    iget v1, p1, Landroid/os/Message;->arg1:I

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2473
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2474
    iget p1, p1, Landroid/os/Message;->arg2:I

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2475
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected getWhatToString(I)Ljava/lang/String;
    .registers 2

    .line 2459
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    invoke-static {p0, p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->-$$Nest$mgetWhatToStringInternal(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public removePnoSettings(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;)V
    .registers 2

    .line 2479
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->mActivePnoScans:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestList;->removeAllForClient(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;)V

    return-void
.end method
