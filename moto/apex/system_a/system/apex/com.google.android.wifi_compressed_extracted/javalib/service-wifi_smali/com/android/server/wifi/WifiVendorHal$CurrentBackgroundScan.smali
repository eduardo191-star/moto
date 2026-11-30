.class Lcom/android/server/wifi/WifiVendorHal$CurrentBackgroundScan;
.super Ljava/lang/Object;
.source "WifiVendorHal.java"


# instance fields
.field public cmdId:I

.field public eventHandler:Lcom/android/server/wifi/WifiNative$ScanEventHandler;

.field public latestScanResults:[Landroid/net/wifi/WifiScanner$ScanData;

.field public param:Lcom/android/server/wifi/hal/WifiStaIface$StaBackgroundScanParameters;

.field public paused:Z


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiVendorHal;ILcom/android/server/wifi/WifiNative$ScanSettings;)V
    .registers 10

    .line 609
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 605
    iput-object p1, p0, Lcom/android/server/wifi/WifiVendorHal$CurrentBackgroundScan;->eventHandler:Lcom/android/server/wifi/WifiNative$ScanEventHandler;

    const/4 v0, 0x0

    .line 606
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiVendorHal$CurrentBackgroundScan;->paused:Z

    .line 607
    iput-object p1, p0, Lcom/android/server/wifi/WifiVendorHal$CurrentBackgroundScan;->latestScanResults:[Landroid/net/wifi/WifiScanner$ScanData;

    .line 610
    iput p2, p0, Lcom/android/server/wifi/WifiVendorHal$CurrentBackgroundScan;->cmdId:I

    .line 611
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 612
    iget-object p2, p3, Lcom/android/server/wifi/WifiNative$ScanSettings;->buckets:[Lcom/android/server/wifi/WifiNative$BucketSettings;

    if-eqz p2, :cond_1a

    .line 613
    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    :cond_1a
    move-object v5, p1

    .line 615
    new-instance v0, Lcom/android/server/wifi/hal/WifiStaIface$StaBackgroundScanParameters;

    iget v1, p3, Lcom/android/server/wifi/WifiNative$ScanSettings;->base_period_ms:I

    iget v2, p3, Lcom/android/server/wifi/WifiNative$ScanSettings;->max_ap_per_scan:I

    iget v3, p3, Lcom/android/server/wifi/WifiNative$ScanSettings;->report_threshold_percent:I

    iget v4, p3, Lcom/android/server/wifi/WifiNative$ScanSettings;->report_threshold_num_scans:I

    invoke-direct/range {v0 .. v5}, Lcom/android/server/wifi/hal/WifiStaIface$StaBackgroundScanParameters;-><init>(IIIILjava/util/List;)V

    iput-object v0, p0, Lcom/android/server/wifi/WifiVendorHal$CurrentBackgroundScan;->param:Lcom/android/server/wifi/hal/WifiStaIface$StaBackgroundScanParameters;

    return-void
.end method
