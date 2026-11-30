.class Lcom/android/server/wifi/WifiHealthMonitor$ScanListener;
.super Ljava/lang/Object;
.source "WifiHealthMonitor.java"

# interfaces
.implements Landroid/net/wifi/WifiScanner$ScanListener;


# instance fields
.field private mScanDetails:Ljava/util/List;

.field final synthetic this$0:Lcom/android/server/wifi/WifiHealthMonitor;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/WifiHealthMonitor;)V
    .registers 2

    .line 1061
    iput-object p1, p0, Lcom/android/server/wifi/WifiHealthMonitor$ScanListener;->this$0:Lcom/android/server/wifi/WifiHealthMonitor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1062
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiHealthMonitor$ScanListener;->mScanDetails:Ljava/util/List;

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/WifiHealthMonitor;Lcom/android/server/wifi/WifiHealthMonitor-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiHealthMonitor$ScanListener;-><init>(Lcom/android/server/wifi/WifiHealthMonitor;)V

    return-void
.end method


# virtual methods
.method public clearScanDetails()V
    .registers 1

    .line 1065
    iget-object p0, p0, Lcom/android/server/wifi/WifiHealthMonitor$ScanListener;->mScanDetails:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public onFailure(ILjava/lang/String;)V
    .registers 5

    .line 1074
    iget-object p0, p0, Lcom/android/server/wifi/WifiHealthMonitor$ScanListener;->this$0:Lcom/android/server/wifi/WifiHealthMonitor;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "registerScanListener onFailure: reason: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " description: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiHealthMonitor;->-$$Nest$mlogd(Lcom/android/server/wifi/WifiHealthMonitor;Ljava/lang/String;)V

    return-void
.end method

.method public onFullResult(Landroid/net/wifi/ScanResult;)V
    .registers 3

    .line 1097
    iget-object v0, p0, Lcom/android/server/wifi/WifiHealthMonitor$ScanListener;->this$0:Lcom/android/server/wifi/WifiHealthMonitor;

    invoke-static {v0}, Lcom/android/server/wifi/WifiHealthMonitor;->-$$Nest$fgetmWifiEnabled(Lcom/android/server/wifi/WifiHealthMonitor;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 1100
    :cond_9
    iget-object p0, p0, Lcom/android/server/wifi/WifiHealthMonitor$ScanListener;->mScanDetails:Ljava/util/List;

    new-instance v0, Lcom/android/server/wifi/ScanDetail;

    invoke-direct {v0, p1}, Lcom/android/server/wifi/ScanDetail;-><init>(Landroid/net/wifi/ScanResult;)V

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public onPeriodChanged(I)V
    .registers 2

    .line 0
    return-void
.end method

.method public onResults([Landroid/net/wifi/WifiScanner$ScanData;)V
    .registers 3

    .line 1084
    iget-object v0, p0, Lcom/android/server/wifi/WifiHealthMonitor$ScanListener;->this$0:Lcom/android/server/wifi/WifiHealthMonitor;

    invoke-static {v0}, Lcom/android/server/wifi/WifiHealthMonitor;->-$$Nest$fgetmWifiEnabled(Lcom/android/server/wifi/WifiHealthMonitor;)Z

    move-result v0

    if-eqz v0, :cond_27

    if-eqz p1, :cond_27

    array-length v0, p1

    if-nez v0, :cond_e

    goto :goto_27

    :cond_e
    const/4 v0, 0x0

    .line 1089
    aget-object p1, p1, v0

    invoke-virtual {p1}, Landroid/net/wifi/WifiScanner$ScanData;->getScannedBandsInternal()I

    move-result p1

    const/4 v0, 0x1

    invoke-static {p1, v0}, Landroid/net/wifi/WifiScanner;->isFullBandScan(IZ)Z

    move-result p1

    if-eqz p1, :cond_23

    .line 1090
    iget-object p1, p0, Lcom/android/server/wifi/WifiHealthMonitor$ScanListener;->this$0:Lcom/android/server/wifi/WifiHealthMonitor;

    iget-object v0, p0, Lcom/android/server/wifi/WifiHealthMonitor$ScanListener;->mScanDetails:Ljava/util/List;

    invoke-static {p1, v0}, Lcom/android/server/wifi/WifiHealthMonitor;->-$$Nest$mhandleScanResults(Lcom/android/server/wifi/WifiHealthMonitor;Ljava/util/List;)V

    .line 1092
    :cond_23
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiHealthMonitor$ScanListener;->clearScanDetails()V

    return-void

    .line 1085
    :cond_27
    :goto_27
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiHealthMonitor$ScanListener;->clearScanDetails()V

    return-void
.end method

.method public onSuccess()V
    .registers 1

    .line 0
    return-void
.end method
