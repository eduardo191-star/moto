.class Lcom/android/server/wifi/hal/WifiChipHidlImpl$ChipEventCallbackV14;
.super Lcom/android/wifi/x/android/hardware/wifi/V1_4/IWifiChipEventCallback$Stub;
.source "WifiChipHidlImpl.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/hal/WifiChipHidlImpl;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;)V
    .registers 2

    .line 1523
    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$ChipEventCallbackV14;->this$0:Lcom/android/server/wifi/hal/WifiChipHidlImpl;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_4/IWifiChipEventCallback$Stub;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Lcom/android/server/wifi/hal/WifiChipHidlImpl-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$ChipEventCallbackV14;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;)V

    return-void
.end method


# virtual methods
.method public onChipReconfigureFailure(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;)V
    .registers 2

    .line 1532
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$ChipEventCallbackV14;->this$0:Lcom/android/server/wifi/hal/WifiChipHidlImpl;

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->-$$Nest$fgetmHalCallback10(Lcom/android/server/wifi/hal/WifiChipHidlImpl;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChipEventCallback;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChipEventCallback;->onChipReconfigureFailure(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;)V

    return-void
.end method

.method public onChipReconfigured(I)V
    .registers 2

    .line 1527
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$ChipEventCallbackV14;->this$0:Lcom/android/server/wifi/hal/WifiChipHidlImpl;

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->-$$Nest$fgetmHalCallback10(Lcom/android/server/wifi/hal/WifiChipHidlImpl;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChipEventCallback;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChipEventCallback;->onChipReconfigured(I)V

    return-void
.end method

.method public onDebugErrorAlert(ILjava/util/ArrayList;)V
    .registers 3

    .line 1554
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$ChipEventCallbackV14;->this$0:Lcom/android/server/wifi/hal/WifiChipHidlImpl;

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->-$$Nest$fgetmHalCallback10(Lcom/android/server/wifi/hal/WifiChipHidlImpl;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChipEventCallback;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChipEventCallback;->onDebugErrorAlert(ILjava/util/ArrayList;)V

    return-void
.end method

.method public onDebugRingBufferDataAvailable(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugRingBufferStatus;Ljava/util/ArrayList;)V
    .registers 3

    .line 1548
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$ChipEventCallbackV14;->this$0:Lcom/android/server/wifi/hal/WifiChipHidlImpl;

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->-$$Nest$fgetmHalCallback10(Lcom/android/server/wifi/hal/WifiChipHidlImpl;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChipEventCallback;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChipEventCallback;->onDebugRingBufferDataAvailable(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugRingBufferStatus;Ljava/util/ArrayList;)V

    return-void
.end method

.method public onIfaceAdded(ILjava/lang/String;)V
    .registers 3

    .line 1536
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$ChipEventCallbackV14;->this$0:Lcom/android/server/wifi/hal/WifiChipHidlImpl;

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->-$$Nest$fgetmHalCallback10(Lcom/android/server/wifi/hal/WifiChipHidlImpl;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChipEventCallback;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChipEventCallback;->onIfaceAdded(ILjava/lang/String;)V

    return-void
.end method

.method public onIfaceRemoved(ILjava/lang/String;)V
    .registers 3

    .line 1541
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$ChipEventCallbackV14;->this$0:Lcom/android/server/wifi/hal/WifiChipHidlImpl;

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->-$$Nest$fgetmHalCallback10(Lcom/android/server/wifi/hal/WifiChipHidlImpl;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChipEventCallback;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChipEventCallback;->onIfaceRemoved(ILjava/lang/String;)V

    return-void
.end method

.method public onRadioModeChange(Ljava/util/ArrayList;)V
    .registers 2

    .line 1561
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$ChipEventCallbackV14;->this$0:Lcom/android/server/wifi/hal/WifiChipHidlImpl;

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->-$$Nest$fgetmHalCallback12(Lcom/android/server/wifi/hal/WifiChipHidlImpl;)Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChipEventCallback;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChipEventCallback;->onRadioModeChange(Ljava/util/ArrayList;)V

    return-void
.end method

.method public onRadioModeChange_1_4(Ljava/util/ArrayList;)V
    .registers 14

    .line 1566
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$ChipEventCallbackV14;->this$0:Lcom/android/server/wifi/hal/WifiChipHidlImpl;

    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiChipHidlImpl;)Lcom/android/server/wifi/hal/WifiChip$Callback;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 1567
    :cond_9
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1568
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_14
    if-ge v3, v1, :cond_4e

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Lcom/android/wifi/x/android/hardware/wifi/V1_4/IWifiChipEventCallback$RadioModeInfo;

    .line 1569
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 1570
    iget-object v6, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_4/IWifiChipEventCallback$RadioModeInfo;->ifaceInfos:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v7

    move v8, v2

    :goto_2a
    if-ge v8, v7, :cond_41

    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    add-int/lit8 v8, v8, 0x1

    check-cast v9, Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChipEventCallback$IfaceInfo;

    .line 1571
    new-instance v10, Lcom/android/server/wifi/hal/WifiChip$IfaceInfo;

    iget-object v11, v9, Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChipEventCallback$IfaceInfo;->name:Ljava/lang/String;

    iget v9, v9, Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChipEventCallback$IfaceInfo;->channel:I

    invoke-direct {v10, v11, v9}, Lcom/android/server/wifi/hal/WifiChip$IfaceInfo;-><init>(Ljava/lang/String;I)V

    invoke-interface {v5, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2a

    .line 1574
    :cond_41
    new-instance v6, Lcom/android/server/wifi/hal/WifiChip$RadioModeInfo;

    iget v7, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_4/IWifiChipEventCallback$RadioModeInfo;->radioId:I

    iget v4, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_4/IWifiChipEventCallback$RadioModeInfo;->bandInfo:I

    invoke-direct {v6, v7, v4, v5}, Lcom/android/server/wifi/hal/WifiChip$RadioModeInfo;-><init>(IILjava/util/List;)V

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_14

    .line 1578
    :cond_4e
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$ChipEventCallbackV14;->this$0:Lcom/android/server/wifi/hal/WifiChipHidlImpl;

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiChipHidlImpl;)Lcom/android/server/wifi/hal/WifiChip$Callback;

    move-result-object p0

    invoke-interface {p0, v0}, Lcom/android/server/wifi/hal/WifiChip$Callback;->onRadioModeChange(Ljava/util/List;)V

    return-void
.end method
