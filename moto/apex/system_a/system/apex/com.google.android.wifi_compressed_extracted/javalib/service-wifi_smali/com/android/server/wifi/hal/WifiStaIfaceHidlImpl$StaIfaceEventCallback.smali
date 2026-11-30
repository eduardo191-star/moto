.class Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$StaIfaceEventCallback;
.super Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIfaceEventCallback$Stub;
.source "WifiStaIfaceHidlImpl.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;)V
    .registers 2

    .line 1584
    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$StaIfaceEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIfaceEventCallback$Stub;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$StaIfaceEventCallback;-><init>(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;)V

    return-void
.end method


# virtual methods
.method public onBackgroundFullScanResult(IILcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;)V
    .registers 5

    .line 1594
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$StaIfaceEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;

    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;)Lcom/android/server/wifi/hal/WifiStaIface$Callback;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 1595
    :cond_9
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$StaIfaceEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;

    invoke-static {v0, p3}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->-$$Nest$mhidlToFrameworkScanResult(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;)Landroid/net/wifi/ScanResult;

    move-result-object p3

    if-nez p3, :cond_19

    .line 1597
    const-string p0, "WifiStaIfaceHidlImpl"

    const-string p1, "Unable to convert scan result from HAL to framework"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1600
    :cond_19
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$StaIfaceEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;)Lcom/android/server/wifi/hal/WifiStaIface$Callback;

    move-result-object p0

    invoke-interface {p0, p1, p2, p3}, Lcom/android/server/wifi/hal/WifiStaIface$Callback;->onBackgroundFullScanResult(IILandroid/net/wifi/ScanResult;)V

    return-void
.end method

.method public onBackgroundScanFailure(I)V
    .registers 3

    .line 1587
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$StaIfaceEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;

    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;)Lcom/android/server/wifi/hal/WifiStaIface$Callback;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 1588
    :cond_9
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$StaIfaceEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;)Lcom/android/server/wifi/hal/WifiStaIface$Callback;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/WifiStaIface$Callback;->onBackgroundScanFailure(I)V

    return-void
.end method

.method public onBackgroundScanResults(ILjava/util/ArrayList;)V
    .registers 4

    .line 1606
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$StaIfaceEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;

    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;)Lcom/android/server/wifi/hal/WifiStaIface$Callback;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 1607
    :cond_9
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$StaIfaceEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;

    invoke-static {v0, p1, p2}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->-$$Nest$mhidlToFrameworkScanDatas(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;ILjava/util/ArrayList;)[Landroid/net/wifi/WifiScanner$ScanData;

    move-result-object p2

    .line 1608
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$StaIfaceEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;)Lcom/android/server/wifi/hal/WifiStaIface$Callback;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiStaIface$Callback;->onBackgroundScanResults(I[Landroid/net/wifi/WifiScanner$ScanData;)V

    return-void
.end method

.method public onRssiThresholdBreached(I[BI)V
    .registers 5

    .line 1613
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$StaIfaceEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;

    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;)Lcom/android/server/wifi/hal/WifiStaIface$Callback;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 1614
    :cond_9
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$StaIfaceEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;)Lcom/android/server/wifi/hal/WifiStaIface$Callback;

    move-result-object p0

    invoke-interface {p0, p1, p2, p3}, Lcom/android/server/wifi/hal/WifiStaIface$Callback;->onRssiThresholdBreached(I[BI)V

    return-void
.end method
