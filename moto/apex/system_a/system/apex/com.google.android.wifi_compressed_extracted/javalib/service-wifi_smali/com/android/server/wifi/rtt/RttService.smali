.class public Lcom/android/server/wifi/rtt/RttService;
.super Lcom/android/server/SystemService;
.source "RttService.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "RttService"


# instance fields
.field private mImpl:Lcom/android/server/wifi/rtt/RttServiceImpl;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 37
    new-instance v0, Landroid/net/wifi/WifiContext;

    invoke-direct {v0, p1}, Landroid/net/wifi/WifiContext;-><init>(Landroid/content/Context;)V

    invoke-direct {p0, v0}, Lcom/android/server/SystemService;-><init>(Landroid/content/Context;)V

    .line 38
    new-instance p1, Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/android/server/wifi/rtt/RttServiceImpl;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/android/server/wifi/rtt/RttService;->mImpl:Lcom/android/server/wifi/rtt/RttServiceImpl;

    return-void
.end method


# virtual methods
.method public onBootPhase(I)V
    .registers 15

    const/16 v0, 0x1f4

    if-ne p1, v0, :cond_5f

    .line 50
    const-string p1, "Starting wifirtt"

    const-string v0, "RttService"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 52
    invoke-static {}, Lcom/android/server/wifi/WifiInjector;->getInstance()Lcom/android/server/wifi/WifiInjector;

    move-result-object p1

    if-nez p1, :cond_17

    .line 54
    const-string p0, "onBootPhase(PHASE_SYSTEM_SERVICES_READY): NULL injector!"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 58
    :cond_17
    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttService;->mImpl:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-virtual {p1, v0}, Lcom/android/server/wifi/WifiInjector;->setRttServiceImpl(Lcom/android/server/wifi/rtt/RttServiceImpl;)V

    .line 59
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getWifiHandlerThread()Landroid/os/HandlerThread;

    move-result-object v0

    .line 60
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getWifiPermissionsUtil()Lcom/android/server/wifi/util/WifiPermissionsUtil;

    move-result-object v6

    .line 61
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getWifiMetrics()Lcom/android/server/wifi/WifiMetrics;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiMetrics;->getRttMetrics()Lcom/android/server/wifi/rtt/RttMetrics;

    move-result-object v5

    .line 62
    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v1

    const-class v2, Landroid/net/wifi/aware/WifiAwareManager;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Landroid/net/wifi/aware/WifiAwareManager;

    .line 64
    iget-object v1, p0, Lcom/android/server/wifi/rtt/RttService;->mImpl:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getClock()Lcom/android/server/wifi/Clock;

    move-result-object v3

    .line 65
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getSettingsConfigStore()Lcom/android/server/wifi/WifiSettingsConfigStore;

    move-result-object v7

    .line 66
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getHalDeviceManager()Lcom/android/server/wifi/HalDeviceManager;

    move-result-object v8

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getWifiConfigManager()Lcom/android/server/wifi/WifiConfigManager;

    move-result-object v9

    .line 67
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getSsidTranslator()Lcom/android/server/wifi/SsidTranslator;

    move-result-object v10

    .line 68
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getWifiNative()Lcom/android/server/wifi/WifiNative;

    move-result-object v11

    .line 69
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getActiveModeWarden()Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object v12

    .line 64
    invoke-virtual/range {v1 .. v12}, Lcom/android/server/wifi/rtt/RttServiceImpl;->start(Landroid/os/Looper;Lcom/android/server/wifi/Clock;Landroid/net/wifi/aware/WifiAwareManager;Lcom/android/server/wifi/rtt/RttMetrics;Lcom/android/server/wifi/util/WifiPermissionsUtil;Lcom/android/server/wifi/WifiSettingsConfigStore;Lcom/android/server/wifi/HalDeviceManager;Lcom/android/server/wifi/WifiConfigManager;Lcom/android/server/wifi/SsidTranslator;Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/ActiveModeWarden;)V

    return-void

    :cond_5f
    const/16 v0, 0x3e8

    if-ne p1, v0, :cond_68

    .line 71
    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttService;->mImpl:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->handleBootCompleted()V

    :cond_68
    return-void
.end method

.method public onStart()V
    .registers 3

    .line 43
    const-string v0, "RttService"

    const-string v1, "Registering wifirtt"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 44
    const-string v0, "wifirtt"

    iget-object v1, p0, Lcom/android/server/wifi/rtt/RttService;->mImpl:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-virtual {p0, v0, v1}, Lcom/android/server/SystemService;->publishBinderService(Ljava/lang/String;Landroid/os/IBinder;)V

    return-void
.end method
