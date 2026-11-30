.class Lcom/android/server/wifi/hal/WifiChipHidlImpl$ChipEventCallback;
.super Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChipEventCallback$Stub;
.source "WifiChipHidlImpl.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/hal/WifiChipHidlImpl;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;)V
    .registers 2

    .line 1422
    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$ChipEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiChipHidlImpl;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChipEventCallback$Stub;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Lcom/android/server/wifi/hal/WifiChipHidlImpl-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$ChipEventCallback;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;)V

    return-void
.end method


# virtual methods
.method public onChipReconfigureFailure(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;)V
    .registers 3

    .line 1431
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$ChipEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiChipHidlImpl;

    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiChipHidlImpl;)Lcom/android/server/wifi/hal/WifiChip$Callback;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 1432
    :cond_9
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$ChipEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiChipHidlImpl;

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiChipHidlImpl;)Lcom/android/server/wifi/hal/WifiChip$Callback;

    move-result-object p0

    iget p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->code:I

    .line 1433
    invoke-static {p1}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->halToFrameworkWifiStatusCode(I)I

    move-result p1

    .line 1432
    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/WifiChip$Callback;->onChipReconfigureFailure(I)V

    return-void
.end method

.method public onChipReconfigured(I)V
    .registers 3

    .line 1425
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$ChipEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiChipHidlImpl;

    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiChipHidlImpl;)Lcom/android/server/wifi/hal/WifiChip$Callback;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 1426
    :cond_9
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$ChipEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiChipHidlImpl;

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiChipHidlImpl;)Lcom/android/server/wifi/hal/WifiChip$Callback;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/WifiChip$Callback;->onChipReconfigured(I)V

    return-void
.end method

.method public onDebugErrorAlert(ILjava/util/ArrayList;)V
    .registers 4

    .line 1459
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$ChipEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiChipHidlImpl;

    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiChipHidlImpl;)Lcom/android/server/wifi/hal/WifiChip$Callback;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 1460
    :cond_9
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$ChipEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiChipHidlImpl;

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiChipHidlImpl;)Lcom/android/server/wifi/hal/WifiChip$Callback;

    move-result-object p0

    .line 1461
    invoke-static {p2}, Lcom/android/server/wifi/util/NativeUtil;->byteArrayFromArrayList(Ljava/util/ArrayList;)[B

    move-result-object p2

    .line 1460
    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChip$Callback;->onDebugErrorAlert(I[B)V

    return-void
.end method

.method public onDebugRingBufferDataAvailable(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugRingBufferStatus;Ljava/util/ArrayList;)V
    .registers 4

    .line 1451
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$ChipEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiChipHidlImpl;

    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiChipHidlImpl;)Lcom/android/server/wifi/hal/WifiChip$Callback;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 1452
    :cond_9
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$ChipEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiChipHidlImpl;

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiChipHidlImpl;)Lcom/android/server/wifi/hal/WifiChip$Callback;

    move-result-object p0

    .line 1453
    invoke-static {p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->-$$Nest$smhalToFrameworkRingBufferStatus(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugRingBufferStatus;)Lcom/android/server/wifi/WifiNative$RingBufferStatus;

    move-result-object p1

    .line 1454
    invoke-static {p2}, Lcom/android/server/wifi/util/NativeUtil;->byteArrayFromArrayList(Ljava/util/ArrayList;)[B

    move-result-object p2

    .line 1452
    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChip$Callback;->onDebugRingBufferDataAvailable(Lcom/android/server/wifi/WifiNative$RingBufferStatus;[B)V

    return-void
.end method

.method public onIfaceAdded(ILjava/lang/String;)V
    .registers 4

    .line 1438
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$ChipEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiChipHidlImpl;

    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiChipHidlImpl;)Lcom/android/server/wifi/hal/WifiChip$Callback;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 1439
    :cond_9
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$ChipEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiChipHidlImpl;

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiChipHidlImpl;)Lcom/android/server/wifi/hal/WifiChip$Callback;

    move-result-object p0

    invoke-static {p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->-$$Nest$smhalToFrameworkIfaceType(I)I

    move-result p1

    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChip$Callback;->onIfaceAdded(ILjava/lang/String;)V

    return-void
.end method

.method public onIfaceRemoved(ILjava/lang/String;)V
    .registers 4

    .line 1444
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$ChipEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiChipHidlImpl;

    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiChipHidlImpl;)Lcom/android/server/wifi/hal/WifiChip$Callback;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 1445
    :cond_9
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$ChipEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiChipHidlImpl;

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiChipHidlImpl;)Lcom/android/server/wifi/hal/WifiChip$Callback;

    move-result-object p0

    invoke-static {p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->-$$Nest$smhalToFrameworkIfaceType(I)I

    move-result p1

    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChip$Callback;->onIfaceRemoved(ILjava/lang/String;)V

    return-void
.end method
