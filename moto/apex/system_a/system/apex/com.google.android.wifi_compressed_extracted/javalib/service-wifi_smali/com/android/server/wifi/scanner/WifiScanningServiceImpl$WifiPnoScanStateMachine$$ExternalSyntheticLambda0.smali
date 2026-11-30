.class public final synthetic Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ListenerCallback;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;

.field public final synthetic f$1:[Landroid/net/wifi/ScanResult;

.field public final synthetic f$2:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;[Landroid/net/wifi/ScanResult;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;

    iput-object p2, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$$ExternalSyntheticLambda0;->f$1:[Landroid/net/wifi/ScanResult;

    iput-object p3, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$$ExternalSyntheticLambda0;->f$2:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;

    return-void
.end method


# virtual methods
.method public final callListener(Landroid/net/wifi/IWifiScannerListener;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;

    iget-object v1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$$ExternalSyntheticLambda0;->f$1:[Landroid/net/wifi/ScanResult;

    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$$ExternalSyntheticLambda0;->f$2:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;

    invoke-static {v0, v1, p0, p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->$r8$lambda$o2PFCsJXrXhLnfzFQnu06q1TLx4(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;[Landroid/net/wifi/ScanResult;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;Landroid/net/wifi/IWifiScannerListener;)V

    return-void
.end method
