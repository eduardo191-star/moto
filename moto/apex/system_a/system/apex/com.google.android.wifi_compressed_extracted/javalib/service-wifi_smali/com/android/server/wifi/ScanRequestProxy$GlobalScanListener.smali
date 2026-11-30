.class Lcom/android/server/wifi/ScanRequestProxy$GlobalScanListener;
.super Ljava/lang/Object;
.source "ScanRequestProxy.java"

# interfaces
.implements Landroid/net/wifi/WifiScanner$ScanListener;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/ScanRequestProxy;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/ScanRequestProxy;)V
    .registers 2

    .line 134
    iput-object p1, p0, Lcom/android/server/wifi/ScanRequestProxy$GlobalScanListener;->this$0:Lcom/android/server/wifi/ScanRequestProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/ScanRequestProxy;Lcom/android/server/wifi/ScanRequestProxy-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ScanRequestProxy$GlobalScanListener;-><init>(Lcom/android/server/wifi/ScanRequestProxy;)V

    return-void
.end method


# virtual methods
.method public onFailure(ILjava/lang/String;)V
    .registers 3

    .line 0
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
    .registers 9

    .line 147
    iget-object v0, p0, Lcom/android/server/wifi/ScanRequestProxy$GlobalScanListener;->this$0:Lcom/android/server/wifi/ScanRequestProxy;

    invoke-static {v0}, Lcom/android/server/wifi/ScanRequestProxy;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/ScanRequestProxy;)Z

    move-result v0

    const-string v1, "WifiScanRequestProxy"

    if-eqz v0, :cond_f

    .line 148
    const-string v0, "Scan results received"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 151
    :cond_f
    array-length v0, p1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eq v0, v2, :cond_1f

    .line 152
    const-string p1, "Found more than 1 batch of scan results, Failing..."

    invoke-static {v1, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 153
    iget-object p0, p0, Lcom/android/server/wifi/ScanRequestProxy$GlobalScanListener;->this$0:Lcom/android/server/wifi/ScanRequestProxy;

    invoke-static {p0, v3}, Lcom/android/server/wifi/ScanRequestProxy;->-$$Nest$msendScanResultBroadcast(Lcom/android/server/wifi/ScanRequestProxy;Z)V

    return-void

    .line 156
    :cond_1f
    aget-object p1, p1, v3

    .line 157
    invoke-virtual {p1}, Landroid/net/wifi/WifiScanner$ScanData;->getResults()[Landroid/net/wifi/ScanResult;

    move-result-object v0

    .line 158
    iget-object v4, p0, Lcom/android/server/wifi/ScanRequestProxy$GlobalScanListener;->this$0:Lcom/android/server/wifi/ScanRequestProxy;

    invoke-static {v4}, Lcom/android/server/wifi/ScanRequestProxy;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/ScanRequestProxy;)Z

    move-result v4

    if-eqz v4, :cond_44

    .line 159
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Received "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length v5, v0

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " scan results"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 163
    :cond_44
    invoke-virtual {p1}, Landroid/net/wifi/WifiScanner$ScanData;->getScannedBandsInternal()I

    move-result p1

    .line 162
    invoke-static {p1, v3}, Landroid/net/wifi/WifiScanner;->isFullBandScan(IZ)Z

    move-result p1

    if-eqz p1, :cond_60

    .line 166
    iget-object v1, p0, Lcom/android/server/wifi/ScanRequestProxy$GlobalScanListener;->this$0:Lcom/android/server/wifi/ScanRequestProxy;

    invoke-static {v1}, Lcom/android/server/wifi/ScanRequestProxy;->-$$Nest$fgetmFullScanCache(Lcom/android/server/wifi/ScanRequestProxy;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 167
    iget-object v1, p0, Lcom/android/server/wifi/ScanRequestProxy$GlobalScanListener;->this$0:Lcom/android/server/wifi/ScanRequestProxy;

    invoke-static {v1}, Lcom/android/server/wifi/ScanRequestProxy;->-$$Nest$fgetmPartialScanCache(Lcom/android/server/wifi/ScanRequestProxy;)Landroid/util/LruCache;

    move-result-object v1

    invoke-virtual {v1}, Landroid/util/LruCache;->evictAll()V

    .line 169
    :cond_60
    array-length v1, v0

    :goto_61
    if-ge v3, v1, :cond_cf

    aget-object v4, v0, v3

    .line 170
    iget-object v5, p0, Lcom/android/server/wifi/ScanRequestProxy$GlobalScanListener;->this$0:Lcom/android/server/wifi/ScanRequestProxy;

    invoke-static {v5}, Lcom/android/server/wifi/ScanRequestProxy;->-$$Nest$fgetmFullScanCache(Lcom/android/server/wifi/ScanRequestProxy;)Ljava/util/Map;

    move-result-object v5

    iget-object v6, v4, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/net/wifi/ScanResult;

    if-eqz p1, :cond_83

    if-nez v5, :cond_83

    .line 172
    iget-object v5, p0, Lcom/android/server/wifi/ScanRequestProxy$GlobalScanListener;->this$0:Lcom/android/server/wifi/ScanRequestProxy;

    invoke-static {v5}, Lcom/android/server/wifi/ScanRequestProxy;->-$$Nest$fgetmFullScanCache(Lcom/android/server/wifi/ScanRequestProxy;)Ljava/util/Map;

    move-result-object v5

    iget-object v6, v4, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    invoke-interface {v5, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_cc

    :cond_83
    if-eqz v5, :cond_a1

    .line 179
    iget-object v5, v5, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_95

    iget-object v5, v4, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_cc

    .line 180
    :cond_95
    iget-object v5, p0, Lcom/android/server/wifi/ScanRequestProxy$GlobalScanListener;->this$0:Lcom/android/server/wifi/ScanRequestProxy;

    invoke-static {v5}, Lcom/android/server/wifi/ScanRequestProxy;->-$$Nest$fgetmFullScanCache(Lcom/android/server/wifi/ScanRequestProxy;)Ljava/util/Map;

    move-result-object v5

    iget-object v6, v4, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    invoke-interface {v5, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_cc

    .line 184
    :cond_a1
    iget-object v5, p0, Lcom/android/server/wifi/ScanRequestProxy$GlobalScanListener;->this$0:Lcom/android/server/wifi/ScanRequestProxy;

    invoke-static {v5}, Lcom/android/server/wifi/ScanRequestProxy;->-$$Nest$fgetmPartialScanCache(Lcom/android/server/wifi/ScanRequestProxy;)Landroid/util/LruCache;

    move-result-object v5

    iget-object v6, v4, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    invoke-virtual {v5, v6}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/net/wifi/ScanResult;

    if-eqz v5, :cond_c1

    .line 185
    iget-object v5, v5, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    .line 186
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_c1

    iget-object v5, v4, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_cc

    .line 187
    :cond_c1
    iget-object v5, p0, Lcom/android/server/wifi/ScanRequestProxy$GlobalScanListener;->this$0:Lcom/android/server/wifi/ScanRequestProxy;

    invoke-static {v5}, Lcom/android/server/wifi/ScanRequestProxy;->-$$Nest$fgetmPartialScanCache(Lcom/android/server/wifi/ScanRequestProxy;)Landroid/util/LruCache;

    move-result-object v5

    iget-object v6, v4, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    invoke-virtual {v5, v6, v4}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_cc
    :goto_cc
    add-int/lit8 v3, v3, 0x1

    goto :goto_61

    :cond_cf
    if-eqz p1, :cond_db

    .line 192
    iget-object p1, p0, Lcom/android/server/wifi/ScanRequestProxy$GlobalScanListener;->this$0:Lcom/android/server/wifi/ScanRequestProxy;

    invoke-static {p1, v2}, Lcom/android/server/wifi/ScanRequestProxy;->-$$Nest$msendScanResultBroadcast(Lcom/android/server/wifi/ScanRequestProxy;Z)V

    .line 193
    iget-object p0, p0, Lcom/android/server/wifi/ScanRequestProxy$GlobalScanListener;->this$0:Lcom/android/server/wifi/ScanRequestProxy;

    invoke-static {p0}, Lcom/android/server/wifi/ScanRequestProxy;->-$$Nest$msendScanResultsAvailableToCallbacks(Lcom/android/server/wifi/ScanRequestProxy;)V

    :cond_db
    return-void
.end method

.method public onSuccess()V
    .registers 1

    .line 0
    return-void
.end method
