.class Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl$StaIfaceEventCallback;
.super Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIfaceEventCallback$Stub;
.source "WifiStaIfaceAidlImpl.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;)V
    .registers 2

    .line 910
    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl$StaIfaceEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIfaceEventCallback$Stub;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl$StaIfaceEventCallback;-><init>(Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;)V

    return-void
.end method


# virtual methods
.method public getInterfaceHash()Ljava/lang/String;
    .registers 1

    .line 945
    const-string p0, "3b3e31a62743eb034a5332d3bea9839eef301be1"

    return-object p0
.end method

.method public getInterfaceVersion()I
    .registers 1

    .line 0
    const/4 p0, 0x3

    return p0
.end method

.method public onBackgroundFullScanResult(IILcom/android/wifi/x/android/hardware/wifi/StaScanResult;)V
    .registers 5

    .line 920
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl$StaIfaceEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;

    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;)Lcom/android/server/wifi/hal/WifiStaIface$Callback;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 921
    :cond_9
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl$StaIfaceEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;

    invoke-static {v0, p3}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->-$$Nest$mhalToFrameworkScanResult(Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;Lcom/android/wifi/x/android/hardware/wifi/StaScanResult;)Landroid/net/wifi/ScanResult;

    move-result-object p3

    if-nez p3, :cond_19

    .line 923
    const-string p0, "WifiStaIfaceAidlImpl"

    const-string p1, "Unable to convert scan result from HAL to framework"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 926
    :cond_19
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl$StaIfaceEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;)Lcom/android/server/wifi/hal/WifiStaIface$Callback;

    move-result-object p0

    invoke-interface {p0, p1, p2, p3}, Lcom/android/server/wifi/hal/WifiStaIface$Callback;->onBackgroundFullScanResult(IILandroid/net/wifi/ScanResult;)V

    return-void
.end method

.method public onBackgroundScanFailure(I)V
    .registers 3

    .line 913
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl$StaIfaceEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;

    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;)Lcom/android/server/wifi/hal/WifiStaIface$Callback;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 914
    :cond_9
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl$StaIfaceEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;)Lcom/android/server/wifi/hal/WifiStaIface$Callback;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/WifiStaIface$Callback;->onBackgroundScanFailure(I)V

    return-void
.end method

.method public onBackgroundScanResults(I[Lcom/android/wifi/x/android/hardware/wifi/StaScanData;)V
    .registers 4

    .line 932
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl$StaIfaceEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;

    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;)Lcom/android/server/wifi/hal/WifiStaIface$Callback;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 933
    :cond_9
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl$StaIfaceEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;

    invoke-static {v0, p1, p2}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->-$$Nest$mhalToFrameworkScanDatas(Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;I[Lcom/android/wifi/x/android/hardware/wifi/StaScanData;)[Landroid/net/wifi/WifiScanner$ScanData;

    move-result-object p2

    .line 934
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl$StaIfaceEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;)Lcom/android/server/wifi/hal/WifiStaIface$Callback;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiStaIface$Callback;->onBackgroundScanResults(I[Landroid/net/wifi/WifiScanner$ScanData;)V

    return-void
.end method

.method public onRssiThresholdBreached(I[BI)V
    .registers 5

    .line 939
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl$StaIfaceEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;

    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;)Lcom/android/server/wifi/hal/WifiStaIface$Callback;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 940
    :cond_9
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl$StaIfaceEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;)Lcom/android/server/wifi/hal/WifiStaIface$Callback;

    move-result-object p0

    invoke-interface {p0, p1, p2, p3}, Lcom/android/server/wifi/hal/WifiStaIface$Callback;->onRssiThresholdBreached(I[BI)V

    return-void
.end method

.method public onTwtFailure(IB)V
    .registers 4

    .line 955
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl$StaIfaceEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;

    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;)Lcom/android/server/wifi/hal/WifiStaIface$Callback;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    :cond_9
    packed-switch p2, :pswitch_data_26

    const/4 p2, 0x0

    goto :goto_1c

    :pswitch_e
    const/16 p2, 0x8

    goto :goto_1c

    :pswitch_11
    const/4 p2, 0x3

    goto :goto_1c

    :pswitch_13
    const/4 p2, 0x1

    goto :goto_1c

    :pswitch_15
    const/4 p2, 0x7

    goto :goto_1c

    :pswitch_17
    const/4 p2, 0x6

    goto :goto_1c

    :pswitch_19
    const/4 p2, 0x5

    goto :goto_1c

    :pswitch_1b
    const/4 p2, 0x4

    .line 985
    :goto_1c
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl$StaIfaceEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;)Lcom/android/server/wifi/hal/WifiStaIface$Callback;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiStaIface$Callback;->onTwtFailure(II)V

    return-void

    :pswitch_data_26
    .packed-switch 0x3
        :pswitch_1b
        :pswitch_19
        :pswitch_17
        :pswitch_15
        :pswitch_13
        :pswitch_11
        :pswitch_e
    .end packed-switch
.end method

.method public onTwtSessionCreate(ILcom/android/wifi/x/android/hardware/wifi/TwtSession;)V
    .registers 10

    .line 990
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl$StaIfaceEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;

    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;)Lcom/android/server/wifi/hal/WifiStaIface$Callback;

    move-result-object v0

    if-eqz v0, :cond_1c

    if-nez p2, :cond_b

    goto :goto_1c

    .line 991
    :cond_b
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl$StaIfaceEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;)Lcom/android/server/wifi/hal/WifiStaIface$Callback;

    move-result-object v0

    iget v2, p2, Lcom/android/wifi/x/android/hardware/wifi/TwtSession;->wakeDurationUs:I

    int-to-long v3, v2

    iget v5, p2, Lcom/android/wifi/x/android/hardware/wifi/TwtSession;->mloLinkId:I

    iget v6, p2, Lcom/android/wifi/x/android/hardware/wifi/TwtSession;->sessionId:I

    move v1, p1

    invoke-interface/range {v0 .. v6}, Lcom/android/server/wifi/hal/WifiStaIface$Callback;->onTwtSessionCreate(IIJII)V

    :cond_1c
    :goto_1c
    return-void
.end method

.method public onTwtSessionResume(II)V
    .registers 3

    .line 0
    return-void
.end method

.method public onTwtSessionStats(IILcom/android/wifi/x/android/hardware/wifi/TwtSessionStats;)V
    .registers 7

    .line 1034
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl$StaIfaceEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;

    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;)Lcom/android/server/wifi/hal/WifiStaIface$Callback;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 1035
    :cond_9
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 1036
    const-string v1, "key_avg_tx_pkt_count"

    iget v2, p3, Lcom/android/wifi/x/android/hardware/wifi/TwtSessionStats;->avgTxPktCount:I

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1039
    const-string v1, "key_avg_tx_pkt_size"

    iget v2, p3, Lcom/android/wifi/x/android/hardware/wifi/TwtSessionStats;->avgTxPktSize:I

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1042
    const-string v1, "key_avg_rx_pkt_count"

    iget v2, p3, Lcom/android/wifi/x/android/hardware/wifi/TwtSessionStats;->avgRxPktCount:I

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1045
    const-string v1, "key_avg_rx_pkt_size"

    iget v2, p3, Lcom/android/wifi/x/android/hardware/wifi/TwtSessionStats;->avgRxPktSize:I

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1048
    iget v1, p3, Lcom/android/wifi/x/android/hardware/wifi/TwtSessionStats;->avgEospDurationUs:I

    const-string v2, "key_avg_eosp_dur"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1051
    iget p3, p3, Lcom/android/wifi/x/android/hardware/wifi/TwtSessionStats;->eospCount:I

    invoke-virtual {v0, v2, p3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1054
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl$StaIfaceEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;)Lcom/android/server/wifi/hal/WifiStaIface$Callback;

    move-result-object p0

    invoke-interface {p0, p1, p2, v0}, Lcom/android/server/wifi/hal/WifiStaIface$Callback;->onTwtSessionStats(IILandroid/os/Bundle;)V

    return-void
.end method

.method public onTwtSessionSuspend(II)V
    .registers 3

    .line 0
    return-void
.end method

.method public onTwtSessionTeardown(IIB)V
    .registers 5

    .line 1012
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl$StaIfaceEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;

    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;)Lcom/android/server/wifi/hal/WifiStaIface$Callback;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    :cond_9
    const/4 v0, 0x1

    if-eq p3, v0, :cond_13

    const/4 v0, 0x2

    if-eq p3, v0, :cond_13

    const/4 v0, 0x3

    if-eq p3, v0, :cond_13

    const/4 v0, 0x0

    .line 1028
    :cond_13
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl$StaIfaceEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;)Lcom/android/server/wifi/hal/WifiStaIface$Callback;

    move-result-object p0

    invoke-interface {p0, p1, p2, v0}, Lcom/android/server/wifi/hal/WifiStaIface$Callback;->onTwtSessionTeardown(III)V

    return-void
.end method

.method public onTwtSessionUpdate(ILcom/android/wifi/x/android/hardware/wifi/TwtSession;)V
    .registers 3

    .line 0
    return-void
.end method
