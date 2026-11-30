.class Lcom/android/server/wifi/hal/WifiChipAidlImpl$ChipEventCallback;
.super Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback$Stub;
.source "WifiChipAidlImpl.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/hal/WifiChipAidlImpl;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/hal/WifiChipAidlImpl;)V
    .registers 2

    .line 1209
    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl$ChipEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiChipAidlImpl;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback$Stub;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/hal/WifiChipAidlImpl;Lcom/android/server/wifi/hal/WifiChipAidlImpl-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChipAidlImpl$ChipEventCallback;-><init>(Lcom/android/server/wifi/hal/WifiChipAidlImpl;)V

    return-void
.end method


# virtual methods
.method public getInterfaceHash()Ljava/lang/String;
    .registers 1

    .line 1271
    const-string p0, "3b3e31a62743eb034a5332d3bea9839eef301be1"

    return-object p0
.end method

.method public getInterfaceVersion()I
    .registers 1

    .line 0
    const/4 p0, 0x3

    return p0
.end method

.method public onChipReconfigureFailure(I)V
    .registers 3

    .line 1218
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl$ChipEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiChipAidlImpl;

    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiChipAidlImpl;)Lcom/android/server/wifi/hal/WifiChip$Callback;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 1220
    :cond_9
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl$ChipEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiChipAidlImpl;

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiChipAidlImpl;)Lcom/android/server/wifi/hal/WifiChip$Callback;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/WifiChip$Callback;->onChipReconfigureFailure(I)V

    return-void
.end method

.method public onChipReconfigured(I)V
    .registers 3

    .line 1212
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl$ChipEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiChipAidlImpl;

    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiChipAidlImpl;)Lcom/android/server/wifi/hal/WifiChip$Callback;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 1213
    :cond_9
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl$ChipEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiChipAidlImpl;

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiChipAidlImpl;)Lcom/android/server/wifi/hal/WifiChip$Callback;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/WifiChip$Callback;->onChipReconfigured(I)V

    return-void
.end method

.method public onDebugErrorAlert(I[B)V
    .registers 4

    .line 1248
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl$ChipEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiChipAidlImpl;

    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiChipAidlImpl;)Lcom/android/server/wifi/hal/WifiChip$Callback;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 1249
    :cond_9
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl$ChipEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiChipAidlImpl;

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiChipAidlImpl;)Lcom/android/server/wifi/hal/WifiChip$Callback;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChip$Callback;->onDebugErrorAlert(I[B)V

    return-void
.end method

.method public onDebugRingBufferDataAvailable(Lcom/android/wifi/x/android/hardware/wifi/WifiDebugRingBufferStatus;[B)V
    .registers 4

    .line 1237
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl$ChipEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiChipAidlImpl;

    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiChipAidlImpl;)Lcom/android/server/wifi/hal/WifiChip$Callback;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 1239
    :cond_9
    :try_start_9
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl$ChipEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiChipAidlImpl;

    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiChipAidlImpl;)Lcom/android/server/wifi/hal/WifiChip$Callback;

    move-result-object v0

    .line 1240
    invoke-static {p1}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->-$$Nest$smhalToFrameworkRingBufferStatus(Lcom/android/wifi/x/android/hardware/wifi/WifiDebugRingBufferStatus;)Lcom/android/server/wifi/WifiNative$RingBufferStatus;

    move-result-object p1

    .line 1239
    invoke-interface {v0, p1, p2}, Lcom/android/server/wifi/hal/WifiChip$Callback;->onDebugRingBufferDataAvailable(Lcom/android/server/wifi/WifiNative$RingBufferStatus;[B)V
    :try_end_16
    .catch Ljava/lang/IllegalArgumentException; {:try_start_9 .. :try_end_16} :catch_17

    return-void

    :catch_17
    move-exception p1

    .line 1242
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl$ChipEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiChipAidlImpl;

    const-string p2, "onDebugRingBufferDataAvailable"

    invoke-static {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->-$$Nest$mhandleIllegalArgumentException(Lcom/android/server/wifi/hal/WifiChipAidlImpl;Ljava/lang/IllegalArgumentException;Ljava/lang/String;)V

    return-void
.end method

.method public onIfaceAdded(ILjava/lang/String;)V
    .registers 4

    .line 1225
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl$ChipEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiChipAidlImpl;

    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiChipAidlImpl;)Lcom/android/server/wifi/hal/WifiChip$Callback;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 1226
    :cond_9
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl$ChipEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiChipAidlImpl;

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiChipAidlImpl;)Lcom/android/server/wifi/hal/WifiChip$Callback;

    move-result-object p0

    invoke-static {p1}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->-$$Nest$smhalToFrameworkIfaceType(I)I

    move-result p1

    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChip$Callback;->onIfaceAdded(ILjava/lang/String;)V

    return-void
.end method

.method public onIfaceRemoved(ILjava/lang/String;)V
    .registers 4

    .line 1231
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl$ChipEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiChipAidlImpl;

    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiChipAidlImpl;)Lcom/android/server/wifi/hal/WifiChip$Callback;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 1232
    :cond_9
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl$ChipEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiChipAidlImpl;

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiChipAidlImpl;)Lcom/android/server/wifi/hal/WifiChip$Callback;

    move-result-object p0

    invoke-static {p1}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->-$$Nest$smhalToFrameworkIfaceType(I)I

    move-result p1

    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChip$Callback;->onIfaceRemoved(ILjava/lang/String;)V

    return-void
.end method

.method public onRadioModeChange([Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback$RadioModeInfo;)V
    .registers 14

    .line 1254
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl$ChipEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiChipAidlImpl;

    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiChipAidlImpl;)Lcom/android/server/wifi/hal/WifiChip$Callback;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 1255
    :cond_9
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1256
    array-length v1, p1

    const/4 v2, 0x0

    move v3, v2

    :goto_11
    if-ge v3, v1, :cond_40

    aget-object v4, p1, v3

    .line 1257
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 1258
    iget-object v6, v4, Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback$RadioModeInfo;->ifaceInfos:[Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback$IfaceInfo;

    array-length v7, v6

    move v8, v2

    :goto_1e
    if-ge v8, v7, :cond_31

    aget-object v9, v6, v8

    .line 1259
    new-instance v10, Lcom/android/server/wifi/hal/WifiChip$IfaceInfo;

    iget-object v11, v9, Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback$IfaceInfo;->name:Ljava/lang/String;

    iget v9, v9, Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback$IfaceInfo;->channel:I

    invoke-direct {v10, v11, v9}, Lcom/android/server/wifi/hal/WifiChip$IfaceInfo;-><init>(Ljava/lang/String;I)V

    invoke-interface {v5, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v8, v8, 0x1

    goto :goto_1e

    .line 1262
    :cond_31
    new-instance v6, Lcom/android/server/wifi/hal/WifiChip$RadioModeInfo;

    iget v7, v4, Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback$RadioModeInfo;->radioId:I

    iget v4, v4, Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback$RadioModeInfo;->bandInfo:I

    invoke-direct {v6, v7, v4, v5}, Lcom/android/server/wifi/hal/WifiChip$RadioModeInfo;-><init>(IILjava/util/List;)V

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_11

    .line 1266
    :cond_40
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl$ChipEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiChipAidlImpl;

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiChipAidlImpl;)Lcom/android/server/wifi/hal/WifiChip$Callback;

    move-result-object p0

    invoke-interface {p0, v0}, Lcom/android/server/wifi/hal/WifiChip$Callback;->onRadioModeChange(Ljava/util/List;)V

    return-void
.end method
