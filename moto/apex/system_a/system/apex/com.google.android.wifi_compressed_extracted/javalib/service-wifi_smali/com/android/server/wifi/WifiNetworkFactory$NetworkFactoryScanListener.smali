.class Lcom/android/server/wifi/WifiNetworkFactory$NetworkFactoryScanListener;
.super Ljava/lang/Object;
.source "WifiNetworkFactory.java"

# interfaces
.implements Landroid/net/wifi/WifiScanner$ScanListener;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiNetworkFactory;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/WifiNetworkFactory;)V
    .registers 2

    .line 261
    iput-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory$NetworkFactoryScanListener;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/WifiNetworkFactory;Lcom/android/server/wifi/WifiNetworkFactory-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkFactory$NetworkFactoryScanListener;-><init>(Lcom/android/server/wifi/WifiNetworkFactory;)V

    return-void
.end method


# virtual methods
.method public onFailure(ILjava/lang/String;)V
    .registers 5

    .line 272
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Scan failure received. reason: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", description: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "WifiNetworkFactory"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 275
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory$NetworkFactoryScanListener;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-static {p0}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$mscheduleNextPeriodicScan(Lcom/android/server/wifi/WifiNetworkFactory;)V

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

    .line 280
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory$NetworkFactoryScanListener;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-static {v0}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/WifiNetworkFactory;)Z

    move-result v0

    const-string v1, "WifiNetworkFactory"

    if-eqz v0, :cond_f

    .line 281
    const-string v0, "Scan results received"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 284
    :cond_f
    array-length v0, p1

    const/4 v2, 0x1

    if-eq v0, v2, :cond_19

    .line 285
    const-string p0, "Found more than 1 batch of scan results, Ignoring..."

    invoke-static {v1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_19
    const/4 v0, 0x0

    .line 288
    aget-object p1, p1, v0

    .line 289
    invoke-virtual {p1}, Landroid/net/wifi/WifiScanner$ScanData;->getResults()[Landroid/net/wifi/ScanResult;

    move-result-object p1

    .line 290
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory$NetworkFactoryScanListener;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-static {v0}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/WifiNetworkFactory;)Z

    move-result v0

    if-eqz v0, :cond_3f

    .line 291
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Received "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length v2, p1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " scan results"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 293
    :cond_3f
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory$NetworkFactoryScanListener;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-static {v0, p1}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$mhandleScanResults(Lcom/android/server/wifi/WifiNetworkFactory;[Landroid/net/wifi/ScanResult;)V

    .line 294
    iget-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory$NetworkFactoryScanListener;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-static {p1}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$fgetmActiveMatchedScanResults(Lcom/android/server/wifi/WifiNetworkFactory;)Ljava/util/Map;

    move-result-object p1

    if-eqz p1, :cond_6c

    .line 295
    iget-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory$NetworkFactoryScanListener;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-static {p1}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$fgetmSkipUserDialogue(Lcom/android/server/wifi/WifiNetworkFactory;)Z

    move-result p1

    .line 301
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory$NetworkFactoryScanListener;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    if-eqz p1, :cond_61

    .line 296
    invoke-static {v0}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$fgetmActiveMatchedScanResults(Lcom/android/server/wifi/WifiNetworkFactory;)Ljava/util/Map;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_6c

    return-void

    .line 301
    :cond_61
    invoke-static {v0}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$fgetmActiveMatchedScanResults(Lcom/android/server/wifi/WifiNetworkFactory;)Ljava/util/Map;

    move-result-object p1

    .line 302
    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    .line 301
    invoke-static {v0, p1}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$msendNetworkRequestMatchCallbacksForActiveRequest(Lcom/android/server/wifi/WifiNetworkFactory;Ljava/util/Collection;)V

    .line 305
    :cond_6c
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory$NetworkFactoryScanListener;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-static {p0}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$mscheduleNextPeriodicScan(Lcom/android/server/wifi/WifiNetworkFactory;)V

    return-void
.end method

.method public onSuccess()V
    .registers 2

    .line 265
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory$NetworkFactoryScanListener;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-static {p0}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/WifiNetworkFactory;)Z

    move-result p0

    if-eqz p0, :cond_f

    .line 266
    const-string p0, "WifiNetworkFactory"

    const-string v0, "Scan request succeeded"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_f
    return-void
.end method
