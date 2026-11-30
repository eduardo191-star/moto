.class Lcom/android/server/wifi/WifiConnectivityManager$SingleScanListener;
.super Ljava/lang/Object;
.source "WifiConnectivityManager.java"

# interfaces
.implements Landroid/net/wifi/WifiScanner$ScanListener;


# instance fields
.field private final mIsFullBandScan:Z

.field final synthetic this$0:Lcom/android/server/wifi/WifiConnectivityManager;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiConnectivityManager;Z)V
    .registers 3

    .line 1277
    iput-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager$SingleScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1278
    iput-boolean p2, p0, Lcom/android/server/wifi/WifiConnectivityManager$SingleScanListener;->mIsFullBandScan:Z

    return-void
.end method


# virtual methods
.method public onFailure(ILjava/lang/String;)V
    .registers 6

    .line 1287
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager$SingleScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "SingleScanListener onFailure: reason: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " description: "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$mlocalLog(Lcom/android/server/wifi/WifiConnectivityManager;Ljava/lang/String;)V

    .line 1291
    iget-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager$SingleScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-static {p1}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$fgetmSingleScanRestartCount(Lcom/android/server/wifi/WifiConnectivityManager;)I

    move-result p2

    add-int/lit8 v0, p2, 0x1

    invoke-static {p1, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$fputmSingleScanRestartCount(Lcom/android/server/wifi/WifiConnectivityManager;I)V

    const/4 p1, 0x5

    if-ge p2, p1, :cond_39

    iget-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager$SingleScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-static {p1}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$fgetmScreenOn(Lcom/android/server/wifi/WifiConnectivityManager;)Z

    move-result p1

    if-eqz p1, :cond_39

    .line 1292
    iget-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager$SingleScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    iget-boolean p0, p0, Lcom/android/server/wifi/WifiConnectivityManager$SingleScanListener;->mIsFullBandScan:Z

    invoke-static {p1, p0}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$mscheduleDelayedSingleScan(Lcom/android/server/wifi/WifiConnectivityManager;Z)V

    return-void

    .line 1294
    :cond_39
    iget-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager$SingleScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Failed to successfully start single scan for "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager$SingleScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$fgetmSingleScanRestartCount(Lcom/android/server/wifi/WifiConnectivityManager;)I

    move-result v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " times, mScreenOn="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager$SingleScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$fgetmScreenOn(Lcom/android/server/wifi/WifiConnectivityManager;)Z

    move-result v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$mlocalLog(Lcom/android/server/wifi/WifiConnectivityManager;Ljava/lang/String;)V

    .line 1296
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager$SingleScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$fputmSingleScanRestartCount(Lcom/android/server/wifi/WifiConnectivityManager;I)V

    return-void
.end method

.method public onFullResult(Landroid/net/wifi/ScanResult;)V
    .registers 2

    .line 0
    return-void
.end method

.method public onPeriodChanged(I)V
    .registers 4

    .line 1302
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager$SingleScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SingleScanListener onPeriodChanged: actual scan period "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "ms"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$mlocalLog(Lcom/android/server/wifi/WifiConnectivityManager;Ljava/lang/String;)V

    return-void
.end method

.method public onResults([Landroid/net/wifi/WifiScanner$ScanData;)V
    .registers 2

    .line 1308
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager$SingleScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$fputmSingleScanRestartCount(Lcom/android/server/wifi/WifiConnectivityManager;I)V

    return-void
.end method

.method public onSuccess()V
    .registers 1

    .line 0
    return-void
.end method
