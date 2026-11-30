.class Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$LocalService;
.super Lcom/android/server/wifi/scanner/WifiScannerInternal;
.source "WifiScanningServiceImpl.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)V
    .registers 2

    .line 3525
    iput-object p1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$LocalService;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    invoke-direct {p0}, Lcom/android/server/wifi/scanner/WifiScannerInternal;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;Lcom/android/server/wifi/scanner/WifiScanningServiceImpl-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$LocalService;-><init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)V

    return-void
.end method


# virtual methods
.method public registerScanListener(Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;)V
    .registers 4

    .line 3534
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$LocalService;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Landroid/content/Context;

    move-result-object v1

    .line 3535
    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$LocalService;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object p0

    .line 3534
    invoke-virtual {v0, p1, v1, p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->registerScanListener(Landroid/net/wifi/IWifiScannerListener;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setScanningEnabled(Z)V
    .registers 4

    .line 3528
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$LocalService;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    invoke-static {}, Landroid/os/Process;->myTid()I

    move-result v1

    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$LocalService;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Landroid/content/Context;

    move-result-object p0

    .line 3529
    invoke-virtual {p0}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object p0

    .line 3528
    invoke-virtual {v0, p1, v1, p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->setScanningEnabled(ZILjava/lang/String;)Z

    return-void
.end method

.method public startPnoScan(Landroid/net/wifi/WifiScanner$ScanSettings;Landroid/net/wifi/WifiScanner$PnoSettings;Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;)V
    .registers 10

    .line 3556
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$LocalService;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Landroid/content/Context;

    move-result-object v1

    .line 3557
    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v4

    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$LocalService;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Landroid/content/Context;

    move-result-object p0

    .line 3558
    invoke-virtual {p0}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object v5

    move-object v2, p1

    move-object v3, p2

    move-object v1, p3

    .line 3556
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->startPnoScan(Landroid/net/wifi/IWifiScannerListener;Landroid/net/wifi/WifiScanner$ScanSettings;Landroid/net/wifi/WifiScanner$PnoSettings;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public startScan(Landroid/net/wifi/WifiScanner$ScanSettings;Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;Landroid/os/WorkSource;)V
    .registers 10

    .line 3542
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$LocalService;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    const/4 v1, 0x0

    .line 3543
    invoke-virtual {p3, v1}, Landroid/os/WorkSource;->getPackageName(I)Ljava/lang/String;

    move-result-object v4

    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$LocalService;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object v5

    move-object v2, p1

    move-object v1, p2

    move-object v3, p3

    .line 3542
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->startScan(Landroid/net/wifi/IWifiScannerListener;Landroid/net/wifi/WifiScanner$ScanSettings;Landroid/os/WorkSource;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public stopPnoScan(Lcom/android/server/wifi/scanner/WifiScannerInternal$ScanListener;)V
    .registers 4

    .line 3563
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$LocalService;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$LocalService;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Landroid/content/Context;

    move-result-object p0

    .line 3564
    invoke-virtual {p0}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object p0

    .line 3563
    invoke-virtual {v0, p1, v1, p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->stopPnoScan(Landroid/net/wifi/IWifiScannerListener;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
