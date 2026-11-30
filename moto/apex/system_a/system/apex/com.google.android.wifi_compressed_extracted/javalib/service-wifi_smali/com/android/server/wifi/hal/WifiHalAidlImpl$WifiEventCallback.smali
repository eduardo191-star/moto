.class Lcom/android/server/wifi/hal/WifiHalAidlImpl$WifiEventCallback;
.super Lcom/android/wifi/x/android/hardware/wifi/IWifiEventCallback$Stub;
.source "WifiHalAidlImpl.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/hal/WifiHalAidlImpl;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/hal/WifiHalAidlImpl;)V
    .registers 2

    .line 285
    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiHalAidlImpl$WifiEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiHalAidlImpl;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/IWifiEventCallback$Stub;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/hal/WifiHalAidlImpl;Lcom/android/server/wifi/hal/WifiHalAidlImpl-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiHalAidlImpl$WifiEventCallback;-><init>(Lcom/android/server/wifi/hal/WifiHalAidlImpl;)V

    return-void
.end method


# virtual methods
.method public getInterfaceHash()Ljava/lang/String;
    .registers 1

    .line 315
    const-string p0, "3b3e31a62743eb034a5332d3bea9839eef301be1"

    return-object p0
.end method

.method public getInterfaceVersion()I
    .registers 1

    .line 0
    const/4 p0, 0x3

    return p0
.end method

.method public onFailure(I)V
    .registers 5

    .line 300
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiHalAidlImpl$WifiEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiHalAidlImpl;

    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->-$$Nest$fgetmLock(Lcom/android/server/wifi/hal/WifiHalAidlImpl;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 301
    :try_start_7
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiHalAidlImpl$WifiEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiHalAidlImpl;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->-$$Nest$fputmWifi(Lcom/android/server/wifi/hal/WifiHalAidlImpl;Lcom/android/wifi/x/android/hardware/wifi/IWifi;)V

    .line 302
    monitor-exit v0
    :try_end_e
    .catchall {:try_start_7 .. :try_end_e} :catchall_25

    .line 303
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiHalAidlImpl$WifiEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiHalAidlImpl;

    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiHalAidlImpl;)Lcom/android/server/wifi/hal/WifiHal$Callback;

    move-result-object v0

    if-nez v0, :cond_17

    return-void

    .line 304
    :cond_17
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiHalAidlImpl$WifiEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiHalAidlImpl;

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiHalAidlImpl;)Lcom/android/server/wifi/hal/WifiHal$Callback;

    move-result-object p0

    invoke-static {p1}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->halToFrameworkWifiStatusCode(I)I

    move-result p1

    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/WifiHal$Callback;->onFailure(I)V

    return-void

    :catchall_25
    move-exception p0

    .line 302
    :try_start_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_26 .. :try_end_27} :catchall_25

    throw p0
.end method

.method public onStart()V
    .registers 2

    .line 288
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiHalAidlImpl$WifiEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiHalAidlImpl;

    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiHalAidlImpl;)Lcom/android/server/wifi/hal/WifiHal$Callback;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 289
    :cond_9
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiHalAidlImpl$WifiEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiHalAidlImpl;

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiHalAidlImpl;)Lcom/android/server/wifi/hal/WifiHal$Callback;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/hal/WifiHal$Callback;->onStart()V

    return-void
.end method

.method public onStop()V
    .registers 2

    .line 294
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiHalAidlImpl$WifiEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiHalAidlImpl;

    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiHalAidlImpl;)Lcom/android/server/wifi/hal/WifiHal$Callback;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 295
    :cond_9
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiHalAidlImpl$WifiEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiHalAidlImpl;

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiHalAidlImpl;)Lcom/android/server/wifi/hal/WifiHal$Callback;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/hal/WifiHal$Callback;->onStop()V

    return-void
.end method

.method public onSubsystemRestart(I)V
    .registers 3

    .line 309
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiHalAidlImpl$WifiEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiHalAidlImpl;

    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiHalAidlImpl;)Lcom/android/server/wifi/hal/WifiHal$Callback;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 310
    :cond_9
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiHalAidlImpl$WifiEventCallback;->this$0:Lcom/android/server/wifi/hal/WifiHalAidlImpl;

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->-$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiHalAidlImpl;)Lcom/android/server/wifi/hal/WifiHal$Callback;

    move-result-object p0

    invoke-static {p1}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->halToFrameworkWifiStatusCode(I)I

    move-result p1

    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/WifiHal$Callback;->onSubsystemRestart(I)V

    return-void
.end method
