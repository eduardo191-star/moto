.class Lcom/android/server/wifi/ActiveModeWarden$WifiController$DefaultState;
.super Lcom/android/server/wifi/RunnerState;
.source "ActiveModeWarden.java"


# instance fields
.field final synthetic this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/ActiveModeWarden$WifiController;I)V
    .registers 3

    .line 2341
    iput-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$DefaultState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    .line 2342
    iget-object p1, p1, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/WifiInjector;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getWifiHandlerLocalLog()Lcom/android/wifi/x/android/util/LocalLog;

    move-result-object p1

    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/RunnerState;-><init>(ILcom/android/wifi/x/android/util/LocalLog;)V

    return-void
.end method

.method private checkAndHandleAirplaneModeState(Ljava/lang/String;)V
    .registers 16

    .line 2360
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$DefaultState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object v0, v0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmSettingsStore(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/WifiSettingsStore;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiSettingsStore;->isAirplaneModeOn()Z

    move-result v0

    .line 2380
    iget-object v1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$DefaultState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    if-eqz v0, :cond_4e

    .line 2361
    const-string v0, "Airplane mode toggled"

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V
    invoke-static {v1, v0}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->access$700(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V

    .line 2362
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$DefaultState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object v0, v0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmSettingsStore(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/WifiSettingsStore;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiSettingsStore;->shouldWifiRemainEnabledWhenApmEnabled()Z

    move-result v0

    if-nez v0, :cond_91

    .line 2363
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$DefaultState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    const-string v1, "Wifi disabled on APM, disable wifi"

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->access$800(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V

    .line 2364
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$DefaultState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object v0, v0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmFeatureFlags(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

    .line 2374
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$DefaultState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object v0, v0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mshutdownWifi(Lcom/android/server/wifi/ActiveModeWarden;)V

    .line 2376
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$DefaultState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmLastCallerInfoManager(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/util/LastCallerInfoManager;

    move-result-object v0

    invoke-static {}, Landroid/os/Process;->myTid()I

    move-result v2

    const/4 v4, -0x1

    const/4 v6, 0x0

    const/4 v1, 0x2

    const/16 v3, 0x3f2

    move-object v5, p1

    invoke-virtual/range {v0 .. v6}, Lcom/android/server/wifi/util/LastCallerInfoManager;->put(IIIILjava/lang/String;Z)V

    return-void

    :cond_4e
    move-object v5, p1

    .line 2380
    const-string p1, "Airplane mode disabled, determine next state"

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V
    invoke-static {v1, p1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->access$900(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V

    .line 2381
    iget-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$DefaultState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    invoke-static {p1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->-$$Nest$mshouldEnableSta(Lcom/android/server/wifi/ActiveModeWarden$WifiController;)Z

    move-result p1

    if-eqz p1, :cond_91

    .line 2382
    iget-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$DefaultState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p1, p1, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmFacade(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/FrameworkFacade;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$DefaultState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object v1, v1, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmContext(Lcom/android/server/wifi/ActiveModeWarden;)Landroid/net/wifi/WifiContext;

    move-result-object v1

    .line 2384
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/FrameworkFacade;->getSettingsWorkSource(Landroid/content/Context;)Landroid/os/WorkSource;

    move-result-object v0

    .line 2382
    invoke-static {p1, v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mstartPrimaryOrScanOnlyClientModeManager(Lcom/android/server/wifi/ActiveModeWarden;Landroid/os/WorkSource;)Z

    .line 2385
    iget-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$DefaultState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    invoke-static {p1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->-$$Nest$fgetmEnabledState(Lcom/android/server/wifi/ActiveModeWarden$WifiController;)Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/wifi/x/com/android/internal/util/IState;)V

    .line 2386
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$DefaultState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmLastCallerInfoManager(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/util/LastCallerInfoManager;

    move-result-object v7

    invoke-static {}, Landroid/os/Process;->myTid()I

    move-result v9

    const/4 v11, -0x1

    const/4 v13, 0x1

    const/4 v8, 0x2

    const/16 v10, 0x3f2

    move-object v12, v5

    invoke-virtual/range {v7 .. v13}, Lcom/android/server/wifi/util/LastCallerInfoManager;->put(IIIILjava/lang/String;Z)V

    :cond_91
    return-void
.end method


# virtual methods
.method public enterImpl()V
    .registers 1

    .line 0
    return-void
.end method

.method public exitImpl()V
    .registers 1

    .line 0
    return-void
.end method

.method public getMessageLogRec(I)Ljava/lang/String;
    .registers 5

    .line 2347
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-class v1, Lcom/android/server/wifi/ActiveModeWarden;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class v2, Lcom/android/server/wifi/ActiveModeWarden$WifiController$DefaultState;

    .line 2348
    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$DefaultState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->getWhatToString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public processMessageImpl(Landroid/os/Message;)Z
    .registers 9

    .line 2395
    iget v0, p1, Landroid/os/Message;->what:I

    const v1, 0x26002

    if-eq v0, v1, :cond_b3

    packed-switch v0, :pswitch_data_b6

    packed-switch v0, :pswitch_data_c0

    packed-switch v0, :pswitch_data_d0

    .line 2447
    new-instance p0, Ljava/lang/RuntimeException;

    iget p1, p1, Landroid/os/Message;->what:I

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "WifiController.handleMessage "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 2435
    :pswitch_26
    iget-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$DefaultState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p1, p1, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmSettingsStore(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/WifiSettingsStore;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiSettingsStore;->isSatelliteModeOn()Z

    move-result p1

    .line 2442
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$DefaultState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    if-eqz p1, :cond_59

    .line 2436
    const-string p1, "Satellite mode is on, disable wifi"

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V
    invoke-static {v0, p1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->access$1200(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V

    .line 2437
    iget-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$DefaultState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p1, p1, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mshutdownWifi(Lcom/android/server/wifi/ActiveModeWarden;)V

    .line 2438
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$DefaultState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmLastCallerInfoManager(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/util/LastCallerInfoManager;

    move-result-object v0

    .line 2439
    invoke-static {}, Landroid/os/Process;->myTid()I

    move-result v2

    const-string v5, "satellite_mode"

    const/4 v6, 0x0

    const/4 v1, 0x2

    const/16 v3, 0x3f2

    const/4 v4, -0x1

    .line 2438
    invoke-virtual/range {v0 .. v6}, Lcom/android/server/wifi/util/LastCallerInfoManager;->put(IIIILjava/lang/String;Z)V

    goto :goto_b3

    .line 2442
    :cond_59
    const-string p1, "Satellite mode is off, determine next stage"

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V
    invoke-static {v0, p1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->access$1300(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V

    .line 2443
    const-string p1, "satellite_mode"

    invoke-direct {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController$DefaultState;->checkAndHandleAirplaneModeState(Ljava/lang/String;)V

    goto :goto_b3

    .line 2412
    :pswitch_64
    iget-object p0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p0, Lcom/android/server/wifi/ActiveModeWarden$AdditionalClientModeManagerRequestInfo;

    .line 2414
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$AdditionalClientModeManagerRequestInfo;->listener:Lcom/android/server/wifi/ActiveModeWarden$ExternalClientModeManagerRequestListener;

    const/4 p1, 0x0

    invoke-interface {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden$ExternalClientModeManagerRequestListener;->onAnswer(Lcom/android/server/wifi/ClientModeManager;)V

    goto :goto_b3

    .line 2432
    :pswitch_6f
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$DefaultState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/wifi/SoftApConfiguration;

    invoke-static {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mupdateConfigurationToSoftApModeManager(Lcom/android/server/wifi/ActiveModeWarden;Landroid/net/wifi/SoftApConfiguration;)V

    goto :goto_b3

    .line 2429
    :pswitch_7b
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$DefaultState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/net/wifi/SoftApCapability;

    iget p1, p1, Landroid/os/Message;->arg1:I

    invoke-static {p0, v0, p1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mupdateCapabilityToSoftApModeManager(Lcom/android/server/wifi/ActiveModeWarden;Landroid/net/wifi/SoftApCapability;I)V

    goto :goto_b3

    .line 2417
    :pswitch_89
    iget-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$DefaultState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    const-string v0, "Recovery has been throttled, disable wifi"

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V
    invoke-static {p1, v0}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->access$1000(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V

    .line 2418
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$DefaultState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mshutdownWifi(Lcom/android/server/wifi/ActiveModeWarden;)V

    goto :goto_b3

    .line 2422
    :pswitch_98
    iget-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$DefaultState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p1, p1, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmSettingsStore(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/WifiSettingsStore;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiSettingsStore;->isSatelliteModeOn()Z

    move-result p1

    if-eqz p1, :cond_ae

    .line 2423
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$DefaultState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    const-string p1, "Satellite mode is on - return"

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V
    invoke-static {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->access$1100(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V

    goto :goto_b3

    .line 2426
    :cond_ae
    const-string p1, "android_apm"

    invoke-direct {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController$DefaultState;->checkAndHandleAirplaneModeState(Ljava/lang/String;)V

    :cond_b3
    :goto_b3
    :pswitch_b3
    const/4 p0, 0x1

    return p0

    nop

    :pswitch_data_b6
    .packed-switch 0x26007
        :pswitch_b3
        :pswitch_b3
        :pswitch_98
    .end packed-switch

    :pswitch_data_c0
    .packed-switch 0x2600f
        :pswitch_b3
        :pswitch_b3
        :pswitch_b3
        :pswitch_b3
        :pswitch_89
        :pswitch_b3
    .end packed-switch

    :pswitch_data_d0
    .packed-switch 0x26016
        :pswitch_b3
        :pswitch_b3
        :pswitch_7b
        :pswitch_6f
        :pswitch_64
        :pswitch_b3
        :pswitch_26
        :pswitch_b3
        :pswitch_b3
        :pswitch_b3
    .end packed-switch
.end method
