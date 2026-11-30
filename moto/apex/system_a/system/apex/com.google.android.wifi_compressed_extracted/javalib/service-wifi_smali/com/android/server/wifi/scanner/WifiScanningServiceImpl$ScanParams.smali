.class Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ScanParams;
.super Ljava/lang/Object;
.source "WifiScanningServiceImpl.java"


# instance fields
.field public featureId:Ljava/lang/String;

.field public listener:Landroid/net/wifi/IWifiScannerListener;

.field public packageName:Ljava/lang/String;

.field public pnoSettings:Landroid/net/wifi/WifiScanner$PnoSettings;

.field public settings:Landroid/net/wifi/WifiScanner$ScanSettings;

.field public workSource:Landroid/os/WorkSource;


# direct methods
.method constructor <init>(Landroid/net/wifi/IWifiScannerListener;Landroid/net/wifi/WifiScanner$ScanSettings;Landroid/net/wifi/WifiScanner$PnoSettings;Landroid/os/WorkSource;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    .line 373
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 374
    iput-object p1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ScanParams;->listener:Landroid/net/wifi/IWifiScannerListener;

    .line 375
    iput-object p2, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ScanParams;->settings:Landroid/net/wifi/WifiScanner$ScanSettings;

    .line 376
    iput-object p3, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ScanParams;->pnoSettings:Landroid/net/wifi/WifiScanner$PnoSettings;

    .line 377
    iput-object p4, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ScanParams;->workSource:Landroid/os/WorkSource;

    .line 378
    iput-object p5, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ScanParams;->packageName:Ljava/lang/String;

    .line 379
    iput-object p6, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ScanParams;->featureId:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Landroid/net/wifi/IWifiScannerListener;Landroid/net/wifi/WifiScanner$ScanSettings;Landroid/os/WorkSource;Ljava/lang/String;)V
    .registers 12

    const/4 v3, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    move-object v6, p4

    .line 368
    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ScanParams;-><init>(Landroid/net/wifi/IWifiScannerListener;Landroid/net/wifi/WifiScanner$ScanSettings;Landroid/net/wifi/WifiScanner$PnoSettings;Landroid/os/WorkSource;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
