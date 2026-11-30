.class Lcom/android/server/wifi/hal/WifiHalHidlImpl$WifiEventCallbackV15;
.super Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiEventCallback$Stub;
.source "WifiHalHidlImpl.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/hal/WifiHalHidlImpl;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/hal/WifiHalHidlImpl;)V
    .registers 2

    .line 306
    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl$WifiEventCallbackV15;->this$0:Lcom/android/server/wifi/hal/WifiHalHidlImpl;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiEventCallback$Stub;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/hal/WifiHalHidlImpl;Lcom/android/server/wifi/hal/WifiHalHidlImpl-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiHalHidlImpl$WifiEventCallbackV15;-><init>(Lcom/android/server/wifi/hal/WifiHalHidlImpl;)V

    return-void
.end method


# virtual methods
.method public onFailure(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;)V
    .registers 3

    .line 321
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl$WifiEventCallbackV15;->this$0:Lcom/android/server/wifi/hal/WifiHalHidlImpl;

    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiHalHidlImpl;)Lcom/android/server/wifi/hal/WifiHal$Callback;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 322
    :cond_9
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl$WifiEventCallbackV15;->this$0:Lcom/android/server/wifi/hal/WifiHalHidlImpl;

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->-$$Nest$fgetmHalCallback10(Lcom/android/server/wifi/hal/WifiHalHidlImpl;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiEventCallback;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiEventCallback;->onFailure(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;)V

    return-void
.end method

.method public onStart()V
    .registers 2

    .line 309
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl$WifiEventCallbackV15;->this$0:Lcom/android/server/wifi/hal/WifiHalHidlImpl;

    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiHalHidlImpl;)Lcom/android/server/wifi/hal/WifiHal$Callback;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 310
    :cond_9
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl$WifiEventCallbackV15;->this$0:Lcom/android/server/wifi/hal/WifiHalHidlImpl;

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->-$$Nest$fgetmHalCallback10(Lcom/android/server/wifi/hal/WifiHalHidlImpl;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiEventCallback;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiEventCallback;->onStart()V

    return-void
.end method

.method public onStop()V
    .registers 2

    .line 315
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl$WifiEventCallbackV15;->this$0:Lcom/android/server/wifi/hal/WifiHalHidlImpl;

    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiHalHidlImpl;)Lcom/android/server/wifi/hal/WifiHal$Callback;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 316
    :cond_9
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl$WifiEventCallbackV15;->this$0:Lcom/android/server/wifi/hal/WifiHalHidlImpl;

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->-$$Nest$fgetmHalCallback10(Lcom/android/server/wifi/hal/WifiHalHidlImpl;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiEventCallback;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiEventCallback;->onStop()V

    return-void
.end method

.method public onSubsystemRestart(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;)V
    .registers 3

    .line 327
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl$WifiEventCallbackV15;->this$0:Lcom/android/server/wifi/hal/WifiHalHidlImpl;

    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiHalHidlImpl;)Lcom/android/server/wifi/hal/WifiHal$Callback;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 328
    :cond_9
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl$WifiEventCallbackV15;->this$0:Lcom/android/server/wifi/hal/WifiHalHidlImpl;

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiHalHidlImpl;)Lcom/android/server/wifi/hal/WifiHal$Callback;

    move-result-object p0

    iget p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->code:I

    invoke-static {p1}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->halToFrameworkWifiStatusCode(I)I

    move-result p1

    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/WifiHal$Callback;->onSubsystemRestart(I)V

    return-void
.end method
