.class Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl$WifiRttControllerEventCallback16;
.super Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiRttControllerEventCallback$Stub;
.source "WifiRttControllerHidlImpl.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;)V
    .registers 2

    .line 341
    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl$WifiRttControllerEventCallback16;->this$0:Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiRttControllerEventCallback$Stub;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl$WifiRttControllerEventCallback16;-><init>(Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;)V

    return-void
.end method


# virtual methods
.method public onResults(ILjava/util/ArrayList;)V
    .registers 3

    .line 0
    return-void
.end method

.method public onResults_1_4(ILjava/util/ArrayList;)V
    .registers 3

    .line 0
    return-void
.end method

.method public onResults_1_6(ILjava/util/ArrayList;)V
    .registers 6

    .line 359
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl$WifiRttControllerEventCallback16;->this$0:Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;

    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;)Z

    move-result v0

    if-eqz v0, :cond_2b

    if-eqz p2, :cond_f

    .line 360
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    goto :goto_10

    :cond_f
    const/4 v0, -0x1

    .line 361
    :goto_10
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onResults_1_6: cmdId="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", # of results="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiRttControllerHidl"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2b
    if-nez p2, :cond_32

    .line 364
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 366
    :cond_32
    new-instance v0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl$WifiRttControllerEventCallback16$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl$WifiRttControllerEventCallback16$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->removeIf(Ljava/util/function/Predicate;)Z

    .line 367
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl$WifiRttControllerEventCallback16;->this$0:Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;

    invoke-static {v0, p2}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->-$$Nest$mconvertHalResultsRangingResults16(Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object p2

    .line 368
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl$WifiRttControllerEventCallback16;->this$0:Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;

    invoke-static {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;->-$$Nest$mdispatchOnRangingResults(Lcom/android/server/wifi/hal/WifiRttControllerHidlImpl;ILjava/util/List;)V

    return-void
.end method
