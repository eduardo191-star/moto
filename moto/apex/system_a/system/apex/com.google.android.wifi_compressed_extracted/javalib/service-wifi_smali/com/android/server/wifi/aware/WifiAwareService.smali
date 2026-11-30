.class public final Lcom/android/server/wifi/aware/WifiAwareService;
.super Lcom/android/server/SystemService;
.source "WifiAwareService.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "WifiAwareService"


# instance fields
.field final mImpl:Lcom/android/server/wifi/aware/WifiAwareServiceImpl;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 39
    new-instance v0, Landroid/net/wifi/WifiContext;

    invoke-direct {v0, p1}, Landroid/net/wifi/WifiContext;-><init>(Landroid/content/Context;)V

    invoke-direct {p0, v0}, Lcom/android/server/SystemService;-><init>(Landroid/content/Context;)V

    .line 40
    new-instance p1, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;

    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareService;->mImpl:Lcom/android/server/wifi/aware/WifiAwareServiceImpl;

    return-void
.end method


# virtual methods
.method public onBootPhase(I)V
    .registers 26

    move-object/from16 v0, p0

    move/from16 v1, p1

    const/16 v2, 0x1f4

    if-ne v1, v2, :cond_8a

    .line 52
    invoke-static {}, Lcom/android/server/wifi/WifiInjector;->getInstance()Lcom/android/server/wifi/WifiInjector;

    move-result-object v9

    if-nez v9, :cond_16

    .line 54
    const-string v0, "WifiAwareService"

    const-string v1, "onBootPhase(PHASE_SYSTEM_SERVICES_READY): NULL injector!"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 58
    :cond_16
    invoke-virtual {v9}, Lcom/android/server/wifi/WifiInjector;->getHalDeviceManager()Lcom/android/server/wifi/HalDeviceManager;

    move-result-object v5

    .line 59
    invoke-virtual {v9}, Lcom/android/server/wifi/WifiInjector;->getWifiNative()Lcom/android/server/wifi/WifiNative;

    move-result-object v7

    .line 60
    invoke-virtual {v9}, Lcom/android/server/wifi/WifiInjector;->getDeviceConfigFacade()Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/wifi/DeviceConfigFacade;->getFeatureFlags()Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

    move-result-object v8

    .line 62
    new-instance v4, Lcom/android/server/wifi/aware/WifiAwareStateManager;

    .line 63
    invoke-virtual {v9}, Lcom/android/server/wifi/WifiInjector;->getPairingConfigManager()Lcom/android/server/wifi/aware/PairingConfigManager;

    move-result-object v1

    invoke-direct {v4, v9, v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;-><init>(Lcom/android/server/wifi/WifiInjector;Lcom/android/server/wifi/aware/PairingConfigManager;)V

    .line 64
    new-instance v6, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;

    invoke-direct {v6, v4}, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;-><init>(Lcom/android/server/wifi/aware/WifiAwareStateManager;)V

    .line 66
    new-instance v18, Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    move-object/from16 v3, v18

    invoke-direct/range {v3 .. v9}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;-><init>(Lcom/android/server/wifi/aware/WifiAwareStateManager;Lcom/android/server/wifi/HalDeviceManager;Lcom/android/server/wifi/aware/WifiAwareNativeCallback;Lcom/android/server/wifi/WifiNative;Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;Lcom/android/server/wifi/WifiInjector;)V

    .line 69
    new-instance v1, Lcom/android/server/wifi/aware/WifiAwareNativeApi;

    .line 70
    invoke-virtual {v9}, Lcom/android/server/wifi/WifiInjector;->getContext()Landroid/net/wifi/WifiContext;

    move-result-object v2

    invoke-direct {v1, v3, v2}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;-><init>(Lcom/android/server/wifi/aware/WifiAwareNativeManager;Landroid/net/wifi/WifiContext;)V

    .line 71
    invoke-virtual {v4, v3, v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->setNative(Lcom/android/server/wifi/aware/WifiAwareNativeManager;Lcom/android/server/wifi/aware/WifiAwareNativeApi;)V

    .line 72
    new-instance v13, Lcom/android/server/wifi/aware/WifiAwareShellCommand;

    invoke-direct {v13}, Lcom/android/server/wifi/aware/WifiAwareShellCommand;-><init>()V

    .line 73
    const-string v2, "native_api"

    invoke-virtual {v13, v2, v1}, Lcom/android/server/wifi/aware/WifiAwareShellCommand;->register(Ljava/lang/String;Lcom/android/server/wifi/aware/WifiAwareShellCommand$DelegatedShellCommand;)V

    .line 74
    const-string v2, "native_cb"

    invoke-virtual {v13, v2, v6}, Lcom/android/server/wifi/aware/WifiAwareShellCommand;->register(Ljava/lang/String;Lcom/android/server/wifi/aware/WifiAwareShellCommand$DelegatedShellCommand;)V

    .line 75
    const-string v2, "state_mgr"

    invoke-virtual {v13, v2, v4}, Lcom/android/server/wifi/aware/WifiAwareShellCommand;->register(Ljava/lang/String;Lcom/android/server/wifi/aware/WifiAwareShellCommand$DelegatedShellCommand;)V

    .line 77
    invoke-virtual {v9}, Lcom/android/server/wifi/WifiInjector;->getWifiHandlerThread()Landroid/os/HandlerThread;

    move-result-object v11

    .line 78
    iget-object v10, v0, Lcom/android/server/wifi/aware/WifiAwareService;->mImpl:Lcom/android/server/wifi/aware/WifiAwareServiceImpl;

    .line 79
    invoke-virtual {v9}, Lcom/android/server/wifi/WifiInjector;->getWifiMetrics()Lcom/android/server/wifi/WifiMetrics;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiMetrics;->getWifiAwareMetrics()Lcom/android/server/wifi/aware/WifiAwareMetrics;

    move-result-object v14

    .line 80
    invoke-virtual {v9}, Lcom/android/server/wifi/WifiInjector;->getWifiPermissionsUtil()Lcom/android/server/wifi/util/WifiPermissionsUtil;

    move-result-object v15

    .line 81
    invoke-virtual {v9}, Lcom/android/server/wifi/WifiInjector;->getWifiPermissionsWrapper()Lcom/android/server/wifi/util/WifiPermissionsWrapper;

    move-result-object v16

    invoke-virtual {v9}, Lcom/android/server/wifi/WifiInjector;->getSettingsConfigStore()Lcom/android/server/wifi/WifiSettingsConfigStore;

    move-result-object v17

    .line 83
    invoke-virtual {v9}, Lcom/android/server/wifi/WifiInjector;->makeNetdWrapper()Lcom/android/server/wifi/util/NetdWrapper;

    move-result-object v21

    invoke-virtual {v9}, Lcom/android/server/wifi/WifiInjector;->getInterfaceConflictManager()Lcom/android/server/wifi/InterfaceConflictManager;

    move-result-object v22

    .line 84
    invoke-virtual {v9}, Lcom/android/server/wifi/WifiInjector;->getWifiLockManager()Lcom/android/server/wifi/WifiLockManager;

    move-result-object v23

    move-object/from16 v19, v1

    move-object v12, v4

    move-object/from16 v20, v6

    .line 78
    invoke-virtual/range {v10 .. v23}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->start(Landroid/os/HandlerThread;Lcom/android/server/wifi/aware/WifiAwareStateManager;Lcom/android/server/wifi/aware/WifiAwareShellCommand;Lcom/android/server/wifi/aware/WifiAwareMetrics;Lcom/android/server/wifi/util/WifiPermissionsUtil;Lcom/android/server/wifi/util/WifiPermissionsWrapper;Lcom/android/server/wifi/WifiSettingsConfigStore;Lcom/android/server/wifi/aware/WifiAwareNativeManager;Lcom/android/server/wifi/aware/WifiAwareNativeApi;Lcom/android/server/wifi/aware/WifiAwareNativeCallback;Lcom/android/server/wifi/util/NetdWrapper;Lcom/android/server/wifi/InterfaceConflictManager;Lcom/android/server/wifi/WifiLockManager;)V

    return-void

    :cond_8a
    const/16 v2, 0x3e8

    if-ne v1, v2, :cond_93

    .line 86
    iget-object v0, v0, Lcom/android/server/wifi/aware/WifiAwareService;->mImpl:Lcom/android/server/wifi/aware/WifiAwareServiceImpl;

    invoke-virtual {v0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->startLate()V

    :cond_93
    return-void
.end method

.method public onStart()V
    .registers 3

    .line 45
    const-string v0, "WifiAwareService"

    const-string v1, "Registering wifiaware"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 46
    const-string v0, "wifiaware"

    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareService;->mImpl:Lcom/android/server/wifi/aware/WifiAwareServiceImpl;

    invoke-virtual {p0, v0, v1}, Lcom/android/server/SystemService;->publishBinderService(Ljava/lang/String;Landroid/os/IBinder;)V

    return-void
.end method

.method public onUserStopping(Lcom/android/server/SystemService$TargetUser;)V
    .registers 2

    .line 102
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareService;->mImpl:Lcom/android/server/wifi/aware/WifiAwareServiceImpl;

    invoke-virtual {p1}, Lcom/android/server/SystemService$TargetUser;->getUserHandle()Landroid/os/UserHandle;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->handleUserStop(I)V

    return-void
.end method

.method public onUserSwitching(Lcom/android/server/SystemService$TargetUser;Lcom/android/server/SystemService$TargetUser;)V
    .registers 3

    .line 92
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareService;->mImpl:Lcom/android/server/wifi/aware/WifiAwareServiceImpl;

    invoke-virtual {p2}, Lcom/android/server/SystemService$TargetUser;->getUserHandle()Landroid/os/UserHandle;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->handleUserSwitch(I)V

    return-void
.end method

.method public onUserUnlocking(Lcom/android/server/SystemService$TargetUser;)V
    .registers 2

    .line 97
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareService;->mImpl:Lcom/android/server/wifi/aware/WifiAwareServiceImpl;

    invoke-virtual {p1}, Lcom/android/server/SystemService$TargetUser;->getUserHandle()Landroid/os/UserHandle;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->handleUserUnlock(I)V

    return-void
.end method
