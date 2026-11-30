.class public final synthetic Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

.field public final synthetic f$1:Landroid/net/wifi/IWifiScannerListener;

.field public final synthetic f$2:I

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Ljava/lang/String;

.field public final synthetic f$5:Landroid/net/wifi/WifiScanner$ScanSettings;

.field public final synthetic f$6:Landroid/os/WorkSource;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;Landroid/net/wifi/IWifiScannerListener;ILjava/lang/String;Ljava/lang/String;Landroid/net/wifi/WifiScanner$ScanSettings;Landroid/os/WorkSource;)V
    .registers 8

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda6;->f$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    iput-object p2, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda6;->f$1:Landroid/net/wifi/IWifiScannerListener;

    iput p3, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda6;->f$2:I

    iput-object p4, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda6;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda6;->f$4:Ljava/lang/String;

    iput-object p6, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda6;->f$5:Landroid/net/wifi/WifiScanner$ScanSettings;

    iput-object p7, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda6;->f$6:Landroid/os/WorkSource;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 8

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda6;->f$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    iget-object v1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda6;->f$1:Landroid/net/wifi/IWifiScannerListener;

    iget v2, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda6;->f$2:I

    iget-object v3, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda6;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda6;->f$4:Ljava/lang/String;

    iget-object v5, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda6;->f$5:Landroid/net/wifi/WifiScanner$ScanSettings;

    iget-object v6, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$$ExternalSyntheticLambda6;->f$6:Landroid/os/WorkSource;

    invoke-static/range {v0 .. v6}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->$r8$lambda$ncuY04BWZWFOX_CMqqif3xIWQtM(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;Landroid/net/wifi/IWifiScannerListener;ILjava/lang/String;Ljava/lang/String;Landroid/net/wifi/WifiScanner$ScanSettings;Landroid/os/WorkSource;)V

    return-void
.end method
