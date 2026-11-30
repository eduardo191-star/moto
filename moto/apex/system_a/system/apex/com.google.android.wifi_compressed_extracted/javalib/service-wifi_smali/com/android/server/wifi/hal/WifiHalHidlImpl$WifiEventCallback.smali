.class Lcom/android/server/wifi/hal/WifiHalHidlImpl$WifiEventCallback;
.super Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiEventCallback$Stub;
.source "WifiHalHidlImpl.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/hal/WifiHalHidlImpl;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/hal/WifiHalHidlImpl;)V
    .registers 2

    .line 283
    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl$WifiEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiHalHidlImpl;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiEventCallback$Stub;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/hal/WifiHalHidlImpl;Lcom/android/server/wifi/hal/WifiHalHidlImpl-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiHalHidlImpl$WifiEventCallback;-><init>(Lcom/android/server/wifi/hal/WifiHalHidlImpl;)V

    return-void
.end method


# virtual methods
.method public onFailure(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;)V
    .registers 5

    .line 298
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl$WifiEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiHalHidlImpl;

    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->-$$Nest$fgetmLock(Lcom/android/server/wifi/hal/WifiHalHidlImpl;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 299
    :try_start_7
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl$WifiEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiHalHidlImpl;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->-$$Nest$fputmWifi(Lcom/android/server/wifi/hal/WifiHalHidlImpl;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifi;)V

    .line 300
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl$WifiEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiHalHidlImpl;

    invoke-static {v1}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiHalHidlImpl;)Lcom/android/server/wifi/hal/WifiHal$Callback;

    move-result-object v1

    if-nez v1, :cond_19

    monitor-exit v0

    return-void

    :catchall_17
    move-exception p0

    goto :goto_2a

    .line 301
    :cond_19
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl$WifiEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiHalHidlImpl;

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiHalHidlImpl;)Lcom/android/server/wifi/hal/WifiHal$Callback;

    move-result-object p0

    iget p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->code:I

    invoke-static {p1}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->halToFrameworkWifiStatusCode(I)I

    move-result p1

    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/WifiHal$Callback;->onFailure(I)V

    .line 302
    monitor-exit v0

    return-void

    :goto_2a
    monitor-exit v0
    :try_end_2b
    .catchall {:try_start_7 .. :try_end_2b} :catchall_17

    throw p0
.end method

.method public onStart()V
    .registers 2

    .line 286
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl$WifiEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiHalHidlImpl;

    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiHalHidlImpl;)Lcom/android/server/wifi/hal/WifiHal$Callback;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 287
    :cond_9
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl$WifiEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiHalHidlImpl;

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiHalHidlImpl;)Lcom/android/server/wifi/hal/WifiHal$Callback;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/hal/WifiHal$Callback;->onStart()V

    return-void
.end method

.method public onStop()V
    .registers 2

    .line 292
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl$WifiEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiHalHidlImpl;

    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiHalHidlImpl;)Lcom/android/server/wifi/hal/WifiHal$Callback;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 293
    :cond_9
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl$WifiEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiHalHidlImpl;

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiHalHidlImpl;)Lcom/android/server/wifi/hal/WifiHal$Callback;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/hal/WifiHal$Callback;->onStop()V

    return-void
.end method
