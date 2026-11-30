.class Lcom/android/server/wifi/WifiConnectivityManager$AllSingleScanListener;
.super Ljava/lang/Object;
.source "WifiConnectivityManager.java"

# interfaces
.implements Landroid/net/wifi/WifiScanner$ScanListener;


# instance fields
.field private mNumScanResultsIgnoredDueToSingleRadioChain:I

.field private mScanDetails:Ljava/util/List;

.field final synthetic this$0:Lcom/android/server/wifi/WifiConnectivityManager;


# direct methods
.method public static synthetic $r8$lambda$MimUo6N6Mr5zlcM6wMavJQyXZXs(Lcom/android/server/wifi/WifiConnectivityManager$AllSingleScanListener;ZZ)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiConnectivityManager$AllSingleScanListener;->lambda$onResults$0(ZZ)V

    return-void
.end method

.method private constructor <init>(Lcom/android/server/wifi/WifiConnectivityManager;)V
    .registers 2

    .line 1133
    iput-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager$AllSingleScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1134
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager$AllSingleScanListener;->mScanDetails:Ljava/util/List;

    const/4 p1, 0x0

    .line 1135
    iput p1, p0, Lcom/android/server/wifi/WifiConnectivityManager$AllSingleScanListener;->mNumScanResultsIgnoredDueToSingleRadioChain:I

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/WifiConnectivityManager;Lcom/android/server/wifi/WifiConnectivityManager-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager$AllSingleScanListener;-><init>(Lcom/android/server/wifi/WifiConnectivityManager;)V

    return-void
.end method

.method private synthetic lambda$onResults$0(ZZ)V
    .registers 7

    .line 1203
    iget-object p2, p0, Lcom/android/server/wifi/WifiConnectivityManager$AllSingleScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-static {p2}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$fgetmPnoScanStarted(Lcom/android/server/wifi/WifiConnectivityManager;)Z

    move-result p2

    if-eqz p2, :cond_1b

    .line 1207
    iget-object p2, p0, Lcom/android/server/wifi/WifiConnectivityManager$AllSingleScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    if-eqz p1, :cond_14

    .line 1205
    invoke-static {p2}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/WifiConnectivityManager;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/server/wifi/WifiMetrics;->incrementNumConnectivityWatchdogPnoBad()V

    goto :goto_1b

    .line 1207
    :cond_14
    invoke-static {p2}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/WifiConnectivityManager;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/server/wifi/WifiMetrics;->incrementNumConnectivityWatchdogPnoGood()V

    .line 1212
    :cond_1b
    :goto_1b
    iget-object p2, p0, Lcom/android/server/wifi/WifiConnectivityManager$AllSingleScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-static {p2}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$fgetmInitialScanState(Lcom/android/server/wifi/WifiConnectivityManager;)I

    move-result p2

    .line 1226
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager$AllSingleScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne p2, v3, :cond_59

    .line 1214
    invoke-static {v0, v1}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$msetInitialScanState(Lcom/android/server/wifi/WifiConnectivityManager;I)V

    .line 1216
    const-string p2, "WifiConnectivityManager"

    if-eqz p1, :cond_49

    .line 1217
    const-string p1, "Connection attempted with the reduced initial scans"

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1218
    iget-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager$AllSingleScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-static {p1}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/WifiConnectivityManager;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object p1

    iget-object p2, p0, Lcom/android/server/wifi/WifiConnectivityManager$AllSingleScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-static {p2}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$fgetmInitialPartialScanChannelCount(Lcom/android/server/wifi/WifiConnectivityManager;)I

    move-result p2

    invoke-virtual {p1, p2, v3}, Lcom/android/server/wifi/WifiMetrics;->reportInitialPartialScan(IZ)V

    .line 1220
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager$AllSingleScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-static {p0, v2}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$fputmInitialPartialScanChannelCount(Lcom/android/server/wifi/WifiConnectivityManager;I)V

    return-void

    .line 1222
    :cond_49
    const-string p1, "Connection was not attempted, issuing a full scan"

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1223
    iget-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager$AllSingleScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-static {p1, v3}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$mstartConnectivityScan(Lcom/android/server/wifi/WifiConnectivityManager;Z)V

    .line 1224
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager$AllSingleScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-static {p0, v3}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$fputmFailedInitialPartialScan(Lcom/android/server/wifi/WifiConnectivityManager;Z)V

    return-void

    .line 1226
    :cond_59
    invoke-static {v0}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$fgetmInitialScanState(Lcom/android/server/wifi/WifiConnectivityManager;)I

    move-result p2

    if-ne p2, v1, :cond_82

    .line 1227
    iget-object p2, p0, Lcom/android/server/wifi/WifiConnectivityManager$AllSingleScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-static {p2}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$fgetmFailedInitialPartialScan(Lcom/android/server/wifi/WifiConnectivityManager;)Z

    move-result p2

    if-eqz p2, :cond_78

    if-eqz p1, :cond_78

    .line 1229
    iget-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager$AllSingleScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-static {p1}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/WifiConnectivityManager;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object p1

    iget-object p2, p0, Lcom/android/server/wifi/WifiConnectivityManager$AllSingleScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-static {p2}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$fgetmInitialPartialScanChannelCount(Lcom/android/server/wifi/WifiConnectivityManager;)I

    move-result p2

    invoke-virtual {p1, p2, v2}, Lcom/android/server/wifi/WifiMetrics;->reportInitialPartialScan(IZ)V

    .line 1232
    :cond_78
    iget-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager$AllSingleScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-static {p1, v2}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$fputmFailedInitialPartialScan(Lcom/android/server/wifi/WifiConnectivityManager;Z)V

    .line 1233
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager$AllSingleScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-static {p0, v2}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$fputmInitialPartialScanChannelCount(Lcom/android/server/wifi/WifiConnectivityManager;I)V

    :cond_82
    return-void
.end method


# virtual methods
.method public clearScanDetails()V
    .registers 2

    .line 1138
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager$AllSingleScanListener;->mScanDetails:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x0

    .line 1139
    iput v0, p0, Lcom/android/server/wifi/WifiConnectivityManager$AllSingleScanListener;->mNumScanResultsIgnoredDueToSingleRadioChain:I

    return-void
.end method

.method public onFailure(ILjava/lang/String;)V
    .registers 5

    .line 1148
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager$AllSingleScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "registerScanListener onFailure: reason: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " description: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$mlocalLog(Lcom/android/server/wifi/WifiConnectivityManager;Ljava/lang/String;)V

    return-void
.end method

.method public onFullResult(Landroid/net/wifi/ScanResult;)V
    .registers 5

    .line 1240
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager$AllSingleScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$fgetmWifiEnabled(Lcom/android/server/wifi/WifiConnectivityManager;)Z

    move-result v0

    if-eqz v0, :cond_65

    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager$AllSingleScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$fgetmAutoJoinEnabled(Lcom/android/server/wifi/WifiConnectivityManager;)Z

    move-result v0

    if-nez v0, :cond_11

    goto :goto_65

    .line 1244
    :cond_11
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager$AllSingleScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$fgetmDbg(Lcom/android/server/wifi/WifiConnectivityManager;)Z

    move-result v0

    if-eqz v0, :cond_38

    .line 1245
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager$AllSingleScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "AllSingleScanListener onFullResult: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p1, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " capabilities "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p1, Landroid/net/wifi/ScanResult;->capabilities:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$mlocalLog(Lcom/android/server/wifi/WifiConnectivityManager;Ljava/lang/String;)V

    .line 1251
    :cond_38
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager$AllSingleScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$fgetmContext(Lcom/android/server/wifi/WifiConnectivityManager;)Landroid/net/wifi/WifiContext;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f020085

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-nez v0, :cond_5b

    iget-object v0, p1, Landroid/net/wifi/ScanResult;->radioChainInfos:[Landroid/net/wifi/ScanResult$RadioChainInfo;

    if-eqz v0, :cond_5b

    iget-object v0, p1, Landroid/net/wifi/ScanResult;->radioChainInfos:[Landroid/net/wifi/ScanResult$RadioChainInfo;

    array-length v0, v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_5b

    .line 1256
    iget p1, p0, Lcom/android/server/wifi/WifiConnectivityManager$AllSingleScanListener;->mNumScanResultsIgnoredDueToSingleRadioChain:I

    add-int/2addr p1, v1

    iput p1, p0, Lcom/android/server/wifi/WifiConnectivityManager$AllSingleScanListener;->mNumScanResultsIgnoredDueToSingleRadioChain:I

    return-void

    .line 1260
    :cond_5b
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager$AllSingleScanListener;->mScanDetails:Ljava/util/List;

    new-instance v0, Lcom/android/server/wifi/ScanDetail;

    invoke-direct {v0, p1}, Lcom/android/server/wifi/ScanDetail;-><init>(Landroid/net/wifi/ScanResult;)V

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_65
    :goto_65
    return-void
.end method

.method public onPeriodChanged(I)V
    .registers 2

    .line 0
    return-void
.end method

.method public onResults([Landroid/net/wifi/WifiScanner$ScanData;)V
    .registers 5

    .line 1158
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager$AllSingleScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$fgetmIsLocationModeEnabled(Lcom/android/server/wifi/WifiConnectivityManager;)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 1159
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager$AllSingleScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$fgetmExternalPnoScanRequestManager(Lcom/android/server/wifi/WifiConnectivityManager;)Lcom/android/server/wifi/ExternalPnoScanRequestManager;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/WifiConnectivityManager$AllSingleScanListener;->mScanDetails:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ExternalPnoScanRequestManager;->onScanResultsAvailable(Ljava/util/List;)V

    .line 1161
    :cond_13
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager$AllSingleScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$fgetmWifiEnabled(Lcom/android/server/wifi/WifiConnectivityManager;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8d

    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager$AllSingleScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$fgetmAutoJoinEnabled(Lcom/android/server/wifi/WifiConnectivityManager;)Z

    move-result v0

    if-nez v0, :cond_25

    goto :goto_8d

    :cond_25
    if-eqz p1, :cond_36

    .line 1169
    array-length v0, p1

    if-lez v0, :cond_36

    .line 1170
    aget-object v0, p1, v1

    .line 1171
    invoke-virtual {v0}, Landroid/net/wifi/WifiScanner$ScanData;->getScannedBandsInternal()I

    move-result v0

    const/4 v2, 0x1

    invoke-static {v0, v2}, Landroid/net/wifi/WifiScanner;->isFullBandScan(IZ)Z

    move-result v0

    goto :goto_37

    :cond_36
    move v0, v1

    .line 1174
    :goto_37
    iget-object v2, p0, Lcom/android/server/wifi/WifiConnectivityManager$AllSingleScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-static {v2}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$fgetmWaitForFullBandScanResults(Lcom/android/server/wifi/WifiConnectivityManager;)Z

    move-result v2

    if-eqz v2, :cond_4f

    .line 1180
    iget-object v2, p0, Lcom/android/server/wifi/WifiConnectivityManager$AllSingleScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    if-nez v0, :cond_4c

    .line 1176
    const-string p1, "AllSingleScanListener waiting for full band scan results."

    invoke-static {v2, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$mlocalLog(Lcom/android/server/wifi/WifiConnectivityManager;Ljava/lang/String;)V

    .line 1177
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConnectivityManager$AllSingleScanListener;->clearScanDetails()V

    return-void

    .line 1180
    :cond_4c
    invoke-static {v2, v1}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$fputmWaitForFullBandScanResults(Lcom/android/server/wifi/WifiConnectivityManager;Z)V

    .line 1185
    :cond_4f
    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/android/server/wifi/WifiConnectivityManager$AllSingleScanListener;->mScanDetails:Ljava/util/List;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1186
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConnectivityManager$AllSingleScanListener;->clearScanDetails()V

    if-eqz p1, :cond_67

    .line 1188
    array-length p1, p1

    if-lez p1, :cond_67

    .line 1189
    iget-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager$AllSingleScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-static {p1}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/WifiConnectivityManager;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object p1

    invoke-virtual {p1, v1, v0}, Lcom/android/server/wifi/WifiMetrics;->incrementAvailableNetworksHistograms(Ljava/util/List;Z)V

    .line 1192
    :cond_67
    iget p1, p0, Lcom/android/server/wifi/WifiConnectivityManager$AllSingleScanListener;->mNumScanResultsIgnoredDueToSingleRadioChain:I

    if-lez p1, :cond_80

    .line 1193
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "Number of scan results ignored due to single radio chain scan: "

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/android/server/wifi/WifiConnectivityManager$AllSingleScanListener;->mNumScanResultsIgnoredDueToSingleRadioChain:I

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v2, "WifiConnectivityManager"

    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1196
    :cond_80
    iget-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager$AllSingleScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    new-instance v2, Lcom/android/server/wifi/WifiConnectivityManager$AllSingleScanListener$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lcom/android/server/wifi/WifiConnectivityManager$AllSingleScanListener$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/WifiConnectivityManager$AllSingleScanListener;)V

    const-string p0, "AllSingleScanListener"

    invoke-static {p1, v1, p0, v0, v2}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$mhandleScanResults(Lcom/android/server/wifi/WifiConnectivityManager;Ljava/util/List;Ljava/lang/String;ZLcom/android/server/wifi/WifiConnectivityManager$HandleScanResultsListener;)V

    return-void

    .line 1162
    :cond_8d
    :goto_8d
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConnectivityManager$AllSingleScanListener;->clearScanDetails()V

    .line 1163
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager$AllSingleScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-static {p0, v1}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$fputmWaitForFullBandScanResults(Lcom/android/server/wifi/WifiConnectivityManager;Z)V

    return-void
.end method

.method public onSuccess()V
    .registers 1

    .line 0
    return-void
.end method
