.class public Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;
.super Landroid/net/wifi/IWifiScannerListener$Stub;
.source "WifiScannerInternal.java"


# instance fields
.field private final mScanListener:Landroid/net/wifi/WifiScanner$ScanListener;

.field private final mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;


# direct methods
.method public static synthetic $r8$lambda$FUGQrwNCMQmlZxL_WfIEx1fFS4w(Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;ILjava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;->lambda$onFailure$0(ILjava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$UzrDPWgDTHk_1ZjFx57YFnKakfA(Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;[Landroid/net/wifi/WifiScanner$ScanData;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;->lambda$onResults$1([Landroid/net/wifi/WifiScanner$ScanData;)V

    return-void
.end method

.method public static synthetic $r8$lambda$YrJLblsbOSOGvlEOY2bTL7AdHm4(Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;Landroid/net/wifi/ScanResult;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;->lambda$onFullResult$2(Landroid/net/wifi/ScanResult;)V

    return-void
.end method

.method public static synthetic $r8$lambda$cW0zlufNwB-TvbKAAG-9MR11jhI(Landroid/net/wifi/WifiScanner$PnoScanListener;[Landroid/net/wifi/ScanResult;)V
    .registers 2

    .line 116
    invoke-interface {p0, p1}, Landroid/net/wifi/WifiScanner$PnoScanListener;->onPnoNetworkFound([Landroid/net/wifi/ScanResult;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ek5rJ_bUtvPSREfMP1WjgqezyRw(Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;->lambda$onFullResults$3(Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;)V

    return-void
.end method

.method public constructor <init>(Landroid/net/wifi/WifiScanner$ScanListener;Lcom/android/server/wifi/WifiThreadRunner;)V
    .registers 3

    .line 55
    invoke-direct {p0}, Landroid/net/wifi/IWifiScannerListener$Stub;-><init>()V

    .line 56
    iput-object p1, p0, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;->mScanListener:Landroid/net/wifi/WifiScanner$ScanListener;

    .line 57
    iput-object p2, p0, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    return-void
.end method

.method private synthetic lambda$onFailure$0(ILjava/lang/String;)V
    .registers 3

    .line 78
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;->mScanListener:Landroid/net/wifi/WifiScanner$ScanListener;

    invoke-interface {p0, p1, p2}, Landroid/net/wifi/WifiScanner$ScanListener;->onFailure(ILjava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$onFullResult$2(Landroid/net/wifi/ScanResult;)V
    .registers 2

    .line 92
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;->mScanListener:Landroid/net/wifi/WifiScanner$ScanListener;

    invoke-interface {p0, p1}, Landroid/net/wifi/WifiScanner$ScanListener;->onFullResult(Landroid/net/wifi/ScanResult;)V

    return-void
.end method

.method private synthetic lambda$onFullResults$3(Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;)V
    .registers 3

    .line 98
    invoke-virtual {p1}, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;->getList()Ljava/util/List;

    move-result-object p1

    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;->mScanListener:Landroid/net/wifi/WifiScanner$ScanListener;

    .line 99
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener$$ExternalSyntheticLambda6;-><init>(Landroid/net/wifi/WifiScanner$ScanListener;)V

    invoke-interface {p1, v0}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    return-void
.end method

.method private synthetic lambda$onResults$1([Landroid/net/wifi/WifiScanner$ScanData;)V
    .registers 2

    .line 85
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;->mScanListener:Landroid/net/wifi/WifiScanner$ScanListener;

    invoke-interface {p0, p1}, Landroid/net/wifi/WifiScanner$ScanListener;->onResults([Landroid/net/wifi/WifiScanner$ScanData;)V

    return-void
.end method


# virtual methods
.method public getWifiScannerListener()Landroid/net/wifi/WifiScanner$ScanListener;
    .registers 1

    .line 66
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;->mScanListener:Landroid/net/wifi/WifiScanner$ScanListener;

    return-object p0
.end method

.method public onFailure(ILjava/lang/String;)V
    .registers 5

    .line 77
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v1, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;ILjava/lang/String;)V

    const-string p0, "WifiScannerInternal#onFailure"

    invoke-virtual {v0, v1, p0}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    return-void
.end method

.method public onFullResult(Landroid/net/wifi/ScanResult;)V
    .registers 4

    .line 91
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v1, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;Landroid/net/wifi/ScanResult;)V

    const-string p0, "WifiScannerInternal#onFullResult"

    invoke-virtual {v0, v1, p0}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    return-void
.end method

.method public onFullResults(Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;)V
    .registers 4

    .line 98
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v1, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;)V

    const-string p0, "WifiScannerInternal#onFullResults"

    invoke-virtual {v0, v1, p0}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    return-void
.end method

.method public onPnoNetworkFound([Landroid/net/wifi/ScanResult;)V
    .registers 4

    .line 109
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;->mScanListener:Landroid/net/wifi/WifiScanner$ScanListener;

    instance-of v1, v0, Landroid/net/wifi/WifiScanner$PnoScanListener;

    if-nez v1, :cond_e

    .line 110
    const-string p0, "WifiScannerInternal"

    const-string p1, "Listener is not a PnoScanListener!"

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 113
    :cond_e
    check-cast v0, Landroid/net/wifi/WifiScanner$PnoScanListener;

    .line 115
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v1, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0, p1}, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener$$ExternalSyntheticLambda0;-><init>(Landroid/net/wifi/WifiScanner$PnoScanListener;[Landroid/net/wifi/ScanResult;)V

    const-string p1, "WifiScannerInternal#onPnoNetworkFound"

    invoke-virtual {p0, v1, p1}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    return-void
.end method

.method public onResults([Landroid/net/wifi/WifiScanner$ScanData;)V
    .registers 4

    .line 84
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v1, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;[Landroid/net/wifi/WifiScanner$ScanData;)V

    const-string p0, "WifiScannerInternal#onResults"

    invoke-virtual {v0, v1, p0}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    return-void
.end method

.method public onSingleScanCompleted()V
    .registers 1

    .line 0
    return-void
.end method

.method public onSuccess()V
    .registers 3

    .line 71
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;->mScanListener:Landroid/net/wifi/WifiScanner$ScanListener;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener$$ExternalSyntheticLambda4;-><init>(Landroid/net/wifi/WifiScanner$ScanListener;)V

    const-string p0, "WifiScannerInternal#onSuccess"

    invoke-virtual {v0, v1, p0}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    return-void
.end method
