.class Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$InternalClientInfo;
.super Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;
.source "WifiScanningServiceImpl.java"


# direct methods
.method constructor <init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;ILjava/lang/String;Landroid/net/wifi/IWifiScannerListener;Ljava/lang/String;)V
    .registers 6

    .line 3508
    invoke-direct/range {p0 .. p5}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;-><init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;ILjava/lang/String;Landroid/net/wifi/IWifiScannerListener;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public reportEvent(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ListenerCallback;)V
    .registers 2

    .line 3513
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;->mListener:Landroid/net/wifi/IWifiScannerListener;

    invoke-interface {p1, p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ListenerCallback;->callListener(Landroid/net/wifi/IWifiScannerListener;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 1

    .line 3518
    const-string p0, "InternalClientInfo[]"

    return-object p0
.end method
