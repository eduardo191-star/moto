.class public final synthetic Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiBackgroundScanStateMachine$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ListenerCallback;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiBackgroundScanStateMachine;

.field public final synthetic f$1:[Landroid/net/wifi/WifiScanner$ScanData;

.field public final synthetic f$2:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiBackgroundScanStateMachine;[Landroid/net/wifi/WifiScanner$ScanData;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiBackgroundScanStateMachine$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiBackgroundScanStateMachine;

    iput-object p2, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiBackgroundScanStateMachine$$ExternalSyntheticLambda0;->f$1:[Landroid/net/wifi/WifiScanner$ScanData;

    iput-object p3, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiBackgroundScanStateMachine$$ExternalSyntheticLambda0;->f$2:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;

    return-void
.end method


# virtual methods
.method public final callListener(Landroid/net/wifi/IWifiScannerListener;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiBackgroundScanStateMachine$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiBackgroundScanStateMachine;

    iget-object v1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiBackgroundScanStateMachine$$ExternalSyntheticLambda0;->f$1:[Landroid/net/wifi/WifiScanner$ScanData;

    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiBackgroundScanStateMachine$$ExternalSyntheticLambda0;->f$2:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;

    invoke-static {v0, v1, p0, p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiBackgroundScanStateMachine;->$r8$lambda$rZAIAXHynEzjJ5ipNcMSLGlOtKM(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiBackgroundScanStateMachine;[Landroid/net/wifi/WifiScanner$ScanData;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;Landroid/net/wifi/IWifiScannerListener;)V

    return-void
.end method
