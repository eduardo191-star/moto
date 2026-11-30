.class final Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$ScannerImplsTracker$ScanEventHandler;
.super Ljava/lang/Object;
.source "WifiScanningServiceImpl.java"

# interfaces
.implements Lcom/android/server/wifi/WifiNative$ScanEventHandler;


# instance fields
.field private final mImplIfaceName:Ljava/lang/String;

.field final synthetic this$2:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$ScannerImplsTracker;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$ScannerImplsTracker;Ljava/lang/String;)V
    .registers 3

    .line 1059
    iput-object p1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$ScannerImplsTracker$ScanEventHandler;->this$2:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$ScannerImplsTracker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1060
    iput-object p2, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$ScannerImplsTracker$ScanEventHandler;->mImplIfaceName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public onFullScanResult(Landroid/net/wifi/ScanResult;I)V
    .registers 4

    .line 1096
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$ScannerImplsTracker$ScanEventHandler;->this$2:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$ScannerImplsTracker;

    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$ScannerImplsTracker$ScanEventHandler;->mImplIfaceName:Ljava/lang/String;

    invoke-static {v0, p0, p1, p2}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$ScannerImplsTracker;->-$$Nest$mreportFullScanResultForImpl(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$ScannerImplsTracker;Ljava/lang/String;Landroid/net/wifi/ScanResult;I)V

    return-void
.end method

.method public onFullScanResults(Ljava/util/List;I)V
    .registers 4

    if-eqz p1, :cond_10

    .line 1123
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_10

    .line 1126
    :cond_9
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$ScannerImplsTracker$ScanEventHandler;->this$2:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$ScannerImplsTracker;

    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$ScannerImplsTracker$ScanEventHandler;->mImplIfaceName:Ljava/lang/String;

    invoke-static {v0, p0, p1, p2}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$ScannerImplsTracker;->-$$Nest$mreportFullScanResultsForImpl(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$ScannerImplsTracker;Ljava/lang/String;Ljava/util/List;I)V

    :cond_10
    :goto_10
    return-void
.end method

.method public onScanRequestFailed(I)V
    .registers 4

    .line 1116
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$ScannerImplsTracker$ScanEventHandler;->this$2:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$ScannerImplsTracker;

    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$ScannerImplsTracker$ScanEventHandler;->mImplIfaceName:Ljava/lang/String;

    const/4 v1, 0x2

    invoke-static {v0, p0, v1, p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$ScannerImplsTracker;->-$$Nest$mreportScanStatusForImpl(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$ScannerImplsTracker;Ljava/lang/String;II)V

    return-void
.end method

.method public onScanStatus(I)V
    .registers 4

    const/4 v0, 0x1

    if-eqz p1, :cond_28

    if-eq p1, v0, :cond_28

    const/4 v1, 0x2

    if-eq p1, v1, :cond_28

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1f

    .line 1085
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Unknown scan status event: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiScanningService"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1081
    :cond_1f
    iget-object p1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$ScannerImplsTracker$ScanEventHandler;->this$2:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$ScannerImplsTracker;

    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$ScannerImplsTracker$ScanEventHandler;->mImplIfaceName:Ljava/lang/String;

    const/4 v0, -0x1

    invoke-static {p1, p0, v1, v0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$ScannerImplsTracker;->-$$Nest$mreportScanStatusForImpl(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$ScannerImplsTracker;Ljava/lang/String;II)V

    return-void

    .line 1077
    :cond_28
    iget-object p1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$ScannerImplsTracker$ScanEventHandler;->this$2:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$ScannerImplsTracker;

    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$ScannerImplsTracker$ScanEventHandler;->mImplIfaceName:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-static {p1, p0, v0, v1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$ScannerImplsTracker;->-$$Nest$mreportScanStatusForImpl(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$ScannerImplsTracker;Ljava/lang/String;II)V

    return-void
.end method
