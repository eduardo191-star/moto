.class public final synthetic Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ListenerCallback;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;

.field public final synthetic f$1:Landroid/net/wifi/ScanResult;

.field public final synthetic f$2:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;Landroid/net/wifi/ScanResult;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;

    iput-object p2, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$$ExternalSyntheticLambda4;->f$1:Landroid/net/wifi/ScanResult;

    iput-object p3, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$$ExternalSyntheticLambda4;->f$2:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;

    return-void
.end method


# virtual methods
.method public final callListener(Landroid/net/wifi/IWifiScannerListener;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;

    iget-object v1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$$ExternalSyntheticLambda4;->f$1:Landroid/net/wifi/ScanResult;

    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine$$ExternalSyntheticLambda4;->f$2:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;

    invoke-static {v0, v1, p0, p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;->$r8$lambda$eQW1g88qc9GaZiMFb6UNK4XH3iA(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiSingleScanStateMachine;Landroid/net/wifi/ScanResult;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$RequestInfo;Landroid/net/wifi/IWifiScannerListener;)V

    return-void
.end method
