.class Lcom/android/server/wifi/WakeupController$1;
.super Ljava/lang/Object;
.source "WakeupController.java"

# interfaces
.implements Landroid/net/wifi/WifiScanner$ScanListener;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WakeupController;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WakeupController;)V
    .registers 2

    .line 83
    iput-object p1, p0, Lcom/android/server/wifi/WakeupController$1;->this$0:Lcom/android/server/wifi/WakeupController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(ILjava/lang/String;)V
    .registers 4

    .line 110
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "ScanListener onFailure: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ": "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WakeupController"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onFullResult(Landroid/net/wifi/ScanResult;)V
    .registers 2

    .line 0
    return-void
.end method

.method public onPeriodChanged(I)V
    .registers 2

    .line 0
    return-void
.end method

.method public onResults([Landroid/net/wifi/WifiScanner$ScanData;)V
    .registers 5

    .line 92
    array-length v0, p1

    const/4 v1, 0x1

    if-ne v0, v1, :cond_24

    const/4 v0, 0x0

    aget-object v2, p1, v0

    .line 93
    invoke-virtual {v2}, Landroid/net/wifi/WifiScanner$ScanData;->getScannedBandsInternal()I

    move-result v2

    invoke-static {v2, v1}, Landroid/net/wifi/WifiScanner;->isFullBandScan(IZ)Z

    move-result v1

    if-eqz v1, :cond_24

    .line 94
    iget-object p0, p0, Lcom/android/server/wifi/WakeupController$1;->this$0:Lcom/android/server/wifi/WakeupController;

    aget-object p1, p1, v0

    invoke-virtual {p1}, Landroid/net/wifi/WifiScanner$ScanData;->getResults()[Landroid/net/wifi/ScanResult;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/server/wifi/WakeupController;->-$$Nest$mfilterDfsScanResults(Lcom/android/server/wifi/WakeupController;Ljava/util/Collection;)Ljava/util/List;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/server/wifi/WakeupController;->-$$Nest$mhandleScanResults(Lcom/android/server/wifi/WakeupController;Ljava/util/Collection;)V

    :cond_24
    return-void
.end method

.method public onSuccess()V
    .registers 1

    .line 0
    return-void
.end method
