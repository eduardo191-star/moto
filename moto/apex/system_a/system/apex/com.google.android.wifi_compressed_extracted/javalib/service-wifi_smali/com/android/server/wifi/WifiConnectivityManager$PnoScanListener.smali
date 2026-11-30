.class Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener;
.super Ljava/lang/Object;
.source "WifiConnectivityManager.java"

# interfaces
.implements Landroid/net/wifi/WifiScanner$PnoScanListener;


# instance fields
.field private mLowRssiNetworkRetryDelayMs:I

.field private mScanDetails:Ljava/util/List;

.field final synthetic this$0:Lcom/android/server/wifi/WifiConnectivityManager;


# direct methods
.method public static synthetic $r8$lambda$KDQbyx2obc_JPjVLVfX-MCy_K_o(Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener;Ljava/util/List;ZZ)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener;->lambda$onPnoNetworkFound$0(Ljava/util/List;ZZ)V

    return-void
.end method

.method private constructor <init>(Lcom/android/server/wifi/WifiConnectivityManager;)V
    .registers 2

    .line 1318
    iput-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1319
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener;->mScanDetails:Ljava/util/List;

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/WifiConnectivityManager;Lcom/android/server/wifi/WifiConnectivityManager-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener;-><init>(Lcom/android/server/wifi/WifiConnectivityManager;)V

    return-void
.end method

.method private synthetic lambda$onPnoNetworkFound$0(Ljava/util/List;ZZ)V
    .registers 12

    .line 1406
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$fgetmPnoScanPasspointSsids(Lcom/android/server/wifi/WifiConnectivityManager;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    xor-int/lit8 v3, v0, 0x1

    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    .line 1407
    invoke-static {v0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$mpnoPasspointResultFound(Lcom/android/server/wifi/WifiConnectivityManager;Ljava/util/List;)Z

    move-result v4

    const/4 v7, 0x1

    const/16 v0, 0x2d0

    const/4 v1, 0x2

    move v5, p2

    move v6, p3

    .line 1404
    invoke-static/range {v0 .. v7}, Lcom/android/server/wifi/proto/WifiStatsLog;->write(IIIZZZZI)V

    if-nez v5, :cond_39

    .line 1414
    iget p1, p0, Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener;->mLowRssiNetworkRetryDelayMs:I

    if-nez p1, :cond_28

    .line 1415
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener;->resetLowRssiNetworkRetryDelay()V

    .line 1417
    :cond_28
    iget-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    iget p2, p0, Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener;->mLowRssiNetworkRetryDelayMs:I

    invoke-static {p1, p2}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$mscheduleDelayedConnectivityScan(Lcom/android/server/wifi/WifiConnectivityManager;I)V

    .line 1420
    iget p1, p0, Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener;->mLowRssiNetworkRetryDelayMs:I

    mul-int/lit8 p1, p1, 0x2

    iput p1, p0, Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener;->mLowRssiNetworkRetryDelayMs:I

    .line 1421
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener;->limitLowRssiNetworkRetryDelay()V

    return-void

    .line 1423
    :cond_39
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener;->resetLowRssiNetworkRetryDelay()V

    return-void
.end method

.method private limitLowRssiNetworkRetryDelay()V
    .registers 4

    .line 1323
    iget v0, p0, Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener;->mLowRssiNetworkRetryDelayMs:I

    iget-object v1, p0, Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-static {v1}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$fgetmContext(Lcom/android/server/wifi/WifiConnectivityManager;)Landroid/net/wifi/WifiContext;

    move-result-object v1

    .line 1324
    invoke-virtual {v1}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f050076

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    mul-int/lit16 v1, v1, 0x3e8

    .line 1323
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener;->mLowRssiNetworkRetryDelayMs:I

    return-void
.end method


# virtual methods
.method public clearScanDetails()V
    .registers 1

    .line 1329
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener;->mScanDetails:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public getLowRssiNetworkRetryDelay()I
    .registers 1

    .line 1341
    iget p0, p0, Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener;->mLowRssiNetworkRetryDelayMs:I

    return p0
.end method

.method public onFailure(ILjava/lang/String;)V
    .registers 12

    .line 1350
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "PnoScanListener onFailure: reason: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " description: "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$mlocalLog(Lcom/android/server/wifi/WifiConnectivityManager;Ljava/lang/String;)V

    const/4 v7, 0x0

    const/4 v8, 0x4

    const/16 v1, 0x2d0

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 1352
    invoke-static/range {v1 .. v8}, Lcom/android/server/wifi/proto/WifiStatsLog;->write(IIIZZZZI)V

    .line 1358
    iget-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-static {p1}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$fgetmScanRestartCount(Lcom/android/server/wifi/WifiConnectivityManager;)I

    move-result p2

    add-int/lit8 v0, p2, 0x1

    invoke-static {p1, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$fputmScanRestartCount(Lcom/android/server/wifi/WifiConnectivityManager;I)V

    .line 1361
    iget-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    const/4 v0, 0x5

    if-ge p2, v0, :cond_3d

    const/16 p0, 0x7d0

    .line 1359
    invoke-static {p1, p0}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$mscheduleDelayedConnectivityScan(Lcom/android/server/wifi/WifiConnectivityManager;I)V

    return-void

    :cond_3d
    const/4 p2, 0x0

    .line 1361
    invoke-static {p1, p2}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$fputmScanRestartCount(Lcom/android/server/wifi/WifiConnectivityManager;I)V

    .line 1362
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    const-string p1, "Failed to successfully start PNO scan for 5 times"

    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$mlocalLog(Lcom/android/server/wifi/WifiConnectivityManager;Ljava/lang/String;)V

    return-void
.end method

.method public onFullResult(Landroid/net/wifi/ScanResult;)V
    .registers 2

    .line 0
    return-void
.end method

.method public onPeriodChanged(I)V
    .registers 4

    .line 1369
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "PnoScanListener onPeriodChanged: actual scan period "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "ms"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$mlocalLog(Lcom/android/server/wifi/WifiConnectivityManager;Ljava/lang/String;)V

    return-void
.end method

.method public onPnoNetworkFound([Landroid/net/wifi/ScanResult;)V
    .registers 8

    .line 1386
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_3
    if-ge v2, v0, :cond_20

    aget-object v3, p1, v2

    .line 1387
    iget-object v4, v3, Landroid/net/wifi/ScanResult;->informationElements:[Landroid/net/wifi/ScanResult$InformationElement;

    if-nez v4, :cond_13

    .line 1388
    iget-object v3, p0, Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    const-string v4, "Skipping scan result with null information elements"

    invoke-static {v3, v4}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$mlocalLog(Lcom/android/server/wifi/WifiConnectivityManager;Ljava/lang/String;)V

    goto :goto_1d

    .line 1391
    :cond_13
    iget-object v4, p0, Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener;->mScanDetails:Ljava/util/List;

    new-instance v5, Lcom/android/server/wifi/ScanDetail;

    invoke-direct {v5, v3}, Lcom/android/server/wifi/ScanDetail;-><init>(Landroid/net/wifi/ScanResult;)V

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1d
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 1393
    :cond_20
    iget-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-static {p1}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$fgetmIsLocationModeEnabled(Lcom/android/server/wifi/WifiConnectivityManager;)Z

    move-result p1

    if-eqz p1, :cond_33

    .line 1394
    iget-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-static {p1}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$fgetmExternalPnoScanRequestManager(Lcom/android/server/wifi/WifiConnectivityManager;)Lcom/android/server/wifi/ExternalPnoScanRequestManager;

    move-result-object p1

    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener;->mScanDetails:Ljava/util/List;

    invoke-virtual {p1, v0}, Lcom/android/server/wifi/ExternalPnoScanRequestManager;->onScanResultsAvailable(Ljava/util/List;)V

    .line 1398
    :cond_33
    new-instance p1, Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener;->mScanDetails:Ljava/util/List;

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1399
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener;->clearScanDetails()V

    .line 1400
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-static {v0, v1}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$fputmScanRestartCount(Lcom/android/server/wifi/WifiConnectivityManager;I)V

    .line 1402
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    new-instance v2, Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener;Ljava/util/List;)V

    const-string p0, "PnoScanListener"

    invoke-static {v0, p1, p0, v1, v2}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$mhandleScanResults(Lcom/android/server/wifi/WifiConnectivityManager;Ljava/util/List;Ljava/lang/String;ZLcom/android/server/wifi/WifiConnectivityManager$HandleScanResultsListener;)V

    return-void
.end method

.method public onResults([Landroid/net/wifi/WifiScanner$ScanData;)V
    .registers 2

    .line 0
    return-void
.end method

.method public onSuccess()V
    .registers 1

    .line 0
    return-void
.end method

.method public resetLowRssiNetworkRetryDelay()V
    .registers 3

    .line 1335
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$fgetmContext(Lcom/android/server/wifi/WifiConnectivityManager;)Landroid/net/wifi/WifiContext;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f050077

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    mul-int/lit16 v0, v0, 0x3e8

    iput v0, p0, Lcom/android/server/wifi/WifiConnectivityManager$PnoScanListener;->mLowRssiNetworkRetryDelayMs:I

    return-void
.end method
