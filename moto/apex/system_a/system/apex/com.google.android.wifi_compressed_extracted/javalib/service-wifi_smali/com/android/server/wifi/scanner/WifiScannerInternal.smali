.class public abstract Lcom/android/server/wifi/scanner/WifiScannerInternal;
.super Ljava/lang/Object;
.source "WifiScannerInternal.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract registerScanListener(Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;)V
.end method

.method public abstract setScanningEnabled(Z)V
.end method

.method public abstract startPnoScan(Landroid/net/wifi/WifiScanner$ScanSettings;Landroid/net/wifi/WifiScanner$PnoSettings;Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;)V
.end method

.method public startScan(Landroid/net/wifi/WifiScanner$ScanSettings;Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;)V
    .registers 5

    .line 142
    new-instance v0, Landroid/os/WorkSource;

    const/16 v1, 0x3f2

    invoke-direct {v0, v1}, Landroid/os/WorkSource;-><init>(I)V

    invoke-virtual {p0, p1, p2, v0}, Lcom/android/server/wifi/scanner/WifiScannerInternal;->startScan(Landroid/net/wifi/WifiScanner$ScanSettings;Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;Landroid/os/WorkSource;)V

    return-void
.end method

.method public abstract startScan(Landroid/net/wifi/WifiScanner$ScanSettings;Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;Landroid/os/WorkSource;)V
.end method

.method public abstract stopPnoScan(Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;)V
.end method
