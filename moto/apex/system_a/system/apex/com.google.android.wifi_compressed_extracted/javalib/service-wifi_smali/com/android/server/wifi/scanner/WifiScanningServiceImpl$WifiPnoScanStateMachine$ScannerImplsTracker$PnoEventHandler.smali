.class final Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$ScannerImplsTracker$PnoEventHandler;
.super Ljava/lang/Object;
.source "WifiScanningServiceImpl.java"

# interfaces
.implements Lcom/android/server/wifi/WifiNative$PnoEventHandler;


# instance fields
.field private final mImplIfaceName:Ljava/lang/String;

.field final synthetic this$2:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$ScannerImplsTracker;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$ScannerImplsTracker;Ljava/lang/String;)V
    .registers 3

    .line 2493
    iput-object p1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$ScannerImplsTracker$PnoEventHandler;->this$2:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$ScannerImplsTracker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2494
    iput-object p2, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$ScannerImplsTracker$PnoEventHandler;->mImplIfaceName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public onPnoNetworkFound([Landroid/net/wifi/ScanResult;)V
    .registers 3

    .line 2500
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$ScannerImplsTracker$PnoEventHandler;->this$2:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$ScannerImplsTracker;

    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$ScannerImplsTracker$PnoEventHandler;->mImplIfaceName:Ljava/lang/String;

    invoke-static {v0, p0, p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$ScannerImplsTracker;->-$$Nest$mreportPnoNetworkFoundForImpl(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$ScannerImplsTracker;Ljava/lang/String;[Landroid/net/wifi/ScanResult;)V

    return-void
.end method

.method public onPnoScanFailed()V
    .registers 2

    .line 2506
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$ScannerImplsTracker$PnoEventHandler;->this$2:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$ScannerImplsTracker;

    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$ScannerImplsTracker$PnoEventHandler;->mImplIfaceName:Ljava/lang/String;

    invoke-static {v0, p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$ScannerImplsTracker;->-$$Nest$mreportPnoScanFailedForImpl(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$ScannerImplsTracker;Ljava/lang/String;)V

    return-void
.end method
