.class Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl$WifiRttControllerEventCallback;
.super Lcom/android/wifi/x/android/hardware/wifi/IWifiRttControllerEventCallback$Stub;
.source "WifiRttControllerAidlImpl.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;)V
    .registers 2

    .line 234
    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl$WifiRttControllerEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/IWifiRttControllerEventCallback$Stub;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl$WifiRttControllerEventCallback;-><init>(Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;)V

    return-void
.end method


# virtual methods
.method public getInterfaceHash()Ljava/lang/String;
    .registers 1

    .line 250
    const-string p0, "3b3e31a62743eb034a5332d3bea9839eef301be1"

    return-object p0
.end method

.method public getInterfaceVersion()I
    .registers 1

    .line 0
    const/4 p0, 0x3

    return p0
.end method

.method public onResults(I[Lcom/android/wifi/x/android/hardware/wifi/RttResult;)V
    .registers 6

    .line 237
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl$WifiRttControllerEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;

    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;)Z

    move-result v0

    if-eqz v0, :cond_28

    if-eqz p2, :cond_c

    .line 238
    array-length v0, p2

    goto :goto_d

    :cond_c
    const/4 v0, -0x1

    .line 239
    :goto_d
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onResults: cmdId="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", # of results="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiRttControllerAidl"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_28
    if-nez p2, :cond_2d

    const/4 p2, 0x0

    .line 242
    new-array p2, p2, [Lcom/android/wifi/x/android/hardware/wifi/RttResult;

    .line 244
    :cond_2d
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl$WifiRttControllerEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;

    invoke-static {v0, p2}, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->-$$Nest$mhalToFrameworkRangingResults(Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;[Lcom/android/wifi/x/android/hardware/wifi/RttResult;)Ljava/util/ArrayList;

    move-result-object p2

    .line 245
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl$WifiRttControllerEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;

    invoke-static {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;->-$$Nest$mdispatchOnRangingResults(Lcom/android/server/wifi/hal/WifiRttControllerAidlImpl;ILjava/util/List;)V

    return-void
.end method
