.class Lcom/android/server/wifi/rtt/RttServiceImpl$3;
.super Ljava/lang/Object;
.source "RttServiceImpl.java"

# interfaces
.implements Lcom/android/server/wifi/HalDeviceManager$InterfaceRttControllerLifecycleCallback;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/rtt/RttServiceImpl;)V
    .registers 2

    .line 217
    iput-object p1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$3;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNewRttController(Lcom/android/server/wifi/hal/WifiRttController;)V
    .registers 4

    .line 220
    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$3;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/rtt/RttServiceImpl;)Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 221
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onNewRttController: controller="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RttServiceImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 223
    :cond_1b
    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$3;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmWifiRttController(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/hal/WifiRttController;

    move-result-object v0

    if-nez v0, :cond_25

    const/4 v0, 0x1

    goto :goto_26

    :cond_25
    const/4 v0, 0x0

    .line 224
    :goto_26
    iget-object v1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$3;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {v1, p1}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fputmWifiRttController(Lcom/android/server/wifi/rtt/RttServiceImpl;Lcom/android/server/wifi/hal/WifiRttController;)V

    .line 225
    iget-object p1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$3;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {p1}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmWifiRttController(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/hal/WifiRttController;

    move-result-object p1

    iget-object v1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$3;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {v1}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmRangingResultsCallback(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/hal/WifiRttController$RttControllerRangingResultsCallback;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/android/server/wifi/hal/WifiRttController;->registerRangingResultsCallback(Lcom/android/server/wifi/hal/WifiRttController$RttControllerRangingResultsCallback;)V

    if-eqz v0, :cond_41

    .line 227
    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$3;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->enableIfPossible()V

    :cond_41
    return-void
.end method

.method public onRttControllerDestroyed()V
    .registers 3

    .line 233
    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$3;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/rtt/RttServiceImpl;)Z

    move-result v0

    if-eqz v0, :cond_f

    const-string v0, "RttServiceImpl"

    const-string v1, "onRttControllerDestroyed"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 234
    :cond_f
    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$3;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fputmWifiRttController(Lcom/android/server/wifi/rtt/RttServiceImpl;Lcom/android/server/wifi/hal/WifiRttController;)V

    .line 235
    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$3;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->disable()V

    return-void
.end method
