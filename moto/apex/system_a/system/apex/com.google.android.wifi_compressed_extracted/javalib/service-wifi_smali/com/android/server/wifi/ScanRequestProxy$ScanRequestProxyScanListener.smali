.class Lcom/android/server/wifi/ScanRequestProxy$ScanRequestProxyScanListener;
.super Ljava/lang/Object;
.source "ScanRequestProxy.java"

# interfaces
.implements Landroid/net/wifi/WifiScanner$ScanListener;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/ScanRequestProxy;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/ScanRequestProxy;)V
    .registers 2

    .line 209
    iput-object p1, p0, Lcom/android/server/wifi/ScanRequestProxy$ScanRequestProxyScanListener;->this$0:Lcom/android/server/wifi/ScanRequestProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/ScanRequestProxy;Lcom/android/server/wifi/ScanRequestProxy-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ScanRequestProxy$ScanRequestProxyScanListener;-><init>(Lcom/android/server/wifi/ScanRequestProxy;)V

    return-void
.end method


# virtual methods
.method public onFailure(ILjava/lang/String;)V
    .registers 5

    .line 220
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Scan failure received. reason: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ",description: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "WifiScanRequestProxy"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 221
    iget-object p0, p0, Lcom/android/server/wifi/ScanRequestProxy$ScanRequestProxyScanListener;->this$0:Lcom/android/server/wifi/ScanRequestProxy;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/android/server/wifi/ScanRequestProxy;->-$$Nest$msendScanResultBroadcast(Lcom/android/server/wifi/ScanRequestProxy;Z)V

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
    .registers 2

    .line 0
    return-void
.end method

.method public onSuccess()V
    .registers 2

    .line 213
    iget-object p0, p0, Lcom/android/server/wifi/ScanRequestProxy$ScanRequestProxyScanListener;->this$0:Lcom/android/server/wifi/ScanRequestProxy;

    invoke-static {p0}, Lcom/android/server/wifi/ScanRequestProxy;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/ScanRequestProxy;)Z

    move-result p0

    if-eqz p0, :cond_f

    .line 214
    const-string p0, "WifiScanRequestProxy"

    const-string v0, "Scan request succeeded"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_f
    return-void
.end method
