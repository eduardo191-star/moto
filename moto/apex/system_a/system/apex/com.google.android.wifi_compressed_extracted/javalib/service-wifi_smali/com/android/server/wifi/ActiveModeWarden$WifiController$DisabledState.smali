.class Lcom/android/server/wifi/ActiveModeWarden$WifiController$DisabledState;
.super Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;
.source "ActiveModeWarden.java"


# instance fields
.field final synthetic this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/ActiveModeWarden$WifiController;I)V
    .registers 4

    .line 2494
    iput-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$DisabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    .line 2495
    iget-object v0, p1, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/WifiInjector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getWifiHandlerLocalLog()Lcom/android/wifi/x/android/util/LocalLog;

    move-result-object v0

    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;-><init>(Lcom/android/server/wifi/ActiveModeWarden$WifiController;ILcom/android/wifi/x/android/util/LocalLog;)V

    return-void
.end method


# virtual methods
.method public enterImpl()V
    .registers 3

    .line 2500
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$DisabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    const-string v1, "DisabledState.enter()"

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->access$1400(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V

    .line 2501
    invoke-super {p0}, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;->enterImpl()V

    .line 2502
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$DisabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object v0, v0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mhasAnyModeManager(Lcom/android/server/wifi/ActiveModeWarden;)Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 2503
    const-string v0, "WifiController"

    const-string v1, "Entered DisabledState, but has active mode managers"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2505
    :cond_1b
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$DisabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fputmIsHandlingUserSwitchOrStop(Lcom/android/server/wifi/ActiveModeWarden;Z)V

    return-void
.end method

.method public exitImpl()V
    .registers 3

    .line 2510
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$DisabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    const-string v1, "DisabledState.exit()"

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->access$1500(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V

    .line 2511
    invoke-super {p0}, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;->exitImpl()V

    return-void
.end method

.method public processMessageFiltered(Landroid/os/Message;)Z
    .registers 8

    .line 2516
    iget v0, p1, Landroid/os/Message;->what:I

    const v1, 0x26012

    const/4 v2, 0x0

    const/4 v3, 0x1

    sparse-switch v0, :sswitch_data_140

    return v2

    .line 2522
    :sswitch_b
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$DisabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    new-instance p1, Landroid/os/WorkSource;

    const/16 v0, 0x3f2

    invoke-direct {p1, v0}, Landroid/os/WorkSource;-><init>(I)V

    invoke-static {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->-$$Nest$mhandleStaToggleChangeInDisabledState(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Landroid/os/WorkSource;)V

    goto/16 :goto_13e

    .line 2542
    :sswitch_19
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$DisabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 2543
    invoke-static {p0}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->-$$Nest$mreadWifiRecoveryDelay(Lcom/android/server/wifi/ActiveModeWarden$WifiController;)I

    move-result v0

    int-to-long v4, v0

    .line 2542
    invoke-virtual {p0, v1, p1, v4, v5}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessageDelayed(ILjava/lang/Object;J)V

    goto/16 :goto_13e

    .line 2546
    :sswitch_27
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$DisabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    const-string v1, "Recovery in progress, start wifi"

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->access$1700(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V

    .line 2547
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/util/List;

    .line 2550
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_71

    .line 2551
    iget-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$DisabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    invoke-static {p1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->-$$Nest$mshouldEnableSta(Lcom/android/server/wifi/ActiveModeWarden$WifiController;)Z

    move-result p1

    if-eqz p1, :cond_13e

    .line 2552
    iget-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$DisabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p1, p1, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmFacade(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/FrameworkFacade;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$DisabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object v1, v1, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmContext(Lcom/android/server/wifi/ActiveModeWarden;)Landroid/net/wifi/WifiContext;

    move-result-object v1

    .line 2554
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/FrameworkFacade;->getSettingsWorkSource(Landroid/content/Context;)Landroid/os/WorkSource;

    move-result-object v0

    .line 2552
    invoke-static {p1, v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mstartPrimaryOrScanOnlyClientModeManager(Lcom/android/server/wifi/ActiveModeWarden;Landroid/os/WorkSource;)Z

    .line 2555
    iget-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$DisabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    invoke-static {p1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->-$$Nest$fgetmEnabledState(Lcom/android/server/wifi/ActiveModeWarden$WifiController;)Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/wifi/x/com/android/internal/util/IState;)V

    .line 2556
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$DisabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/WifiInjector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiInjector;->getSelfRecovery()Lcom/android/server/wifi/SelfRecovery;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/SelfRecovery;->onRecoveryCompleted()V

    goto/16 :goto_13e

    .line 2560
    :cond_71
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_75
    :goto_75
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_a7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/ActiveModeManager;

    .line 2561
    instance-of v1, v0, Lcom/android/server/wifi/ConcreteClientModeManager;

    if-eqz v1, :cond_91

    .line 2562
    iget-object v1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$DisabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object v1, v1, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    .line 2563
    invoke-interface {v0}, Lcom/android/server/wifi/ActiveModeManager;->getRequestorWs()Landroid/os/WorkSource;

    move-result-object v0

    .line 2562
    invoke-static {v1, v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mstartPrimaryOrScanOnlyClientModeManager(Lcom/android/server/wifi/ActiveModeWarden;Landroid/os/WorkSource;)Z

    goto :goto_75

    .line 2564
    :cond_91
    instance-of v1, v0, Lcom/android/server/wifi/SoftApManager;

    if-eqz v1, :cond_75

    .line 2565
    check-cast v0, Lcom/android/server/wifi/SoftApManager;

    .line 2566
    iget-object v1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$DisabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object v1, v1, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    .line 2567
    invoke-virtual {v0}, Lcom/android/server/wifi/SoftApManager;->getSoftApModeConfiguration()Lcom/android/server/wifi/SoftApModeConfiguration;

    move-result-object v4

    .line 2568
    invoke-virtual {v0}, Lcom/android/server/wifi/SoftApManager;->getRequestorWs()Landroid/os/WorkSource;

    move-result-object v0

    .line 2566
    invoke-static {v1, v4, v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mstartSoftApModeManager(Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/SoftApModeConfiguration;Landroid/os/WorkSource;)V

    goto :goto_75

    .line 2571
    :cond_a7
    iget-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$DisabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    invoke-static {p1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->-$$Nest$fgetmEnabledState(Lcom/android/server/wifi/ActiveModeWarden$WifiController;)Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/wifi/x/com/android/internal/util/IState;)V

    .line 2572
    iget-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$DisabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p1, p1, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmRestartCallbacks(Lcom/android/server/wifi/ActiveModeWarden;)Landroid/os/RemoteCallbackList;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result p1

    .line 2580
    :goto_bc
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$DisabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    if-ge v2, p1, :cond_e7

    .line 2575
    :try_start_c0
    iget-object v0, v0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmRestartCallbacks(Lcom/android/server/wifi/ActiveModeWarden;)Landroid/os/RemoteCallbackList;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/ISubsystemRestartCallback;

    invoke-interface {v0}, Landroid/net/wifi/ISubsystemRestartCallback;->onSubsystemRestarted()V
    :try_end_cf
    .catch Landroid/os/RemoteException; {:try_start_c0 .. :try_end_cf} :catch_d0

    goto :goto_e4

    :catch_d0
    move-exception v0

    .line 2577
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "Failure calling onSubsystemRestarted"

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiController"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_e4
    add-int/lit8 v2, v2, 0x1

    goto :goto_bc

    .line 2580
    :cond_e7
    iget-object p1, v0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmRestartCallbacks(Lcom/android/server/wifi/ActiveModeWarden;)Landroid/os/RemoteCallbackList;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 2581
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$DisabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/WifiInjector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiInjector;->getSelfRecovery()Lcom/android/server/wifi/SelfRecovery;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/SelfRecovery;->onRecoveryCompleted()V

    goto :goto_13e

    .line 2536
    :sswitch_100
    iget-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$DisabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    const-string v0, "Recovery triggered, already in disabled state"

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V
    invoke-static {p1, v0}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->access$1600(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V

    .line 2537
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$DisabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    .line 2538
    sget-object p1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    invoke-static {p0}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->-$$Nest$mreadWifiRecoveryDelay(Lcom/android/server/wifi/ActiveModeWarden$WifiController;)I

    move-result v0

    int-to-long v4, v0

    .line 2537
    invoke-virtual {p0, v1, p1, v4, v5}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessageDelayed(ILjava/lang/Object;J)V

    goto :goto_13e

    .line 2527
    :sswitch_114
    iget v0, p1, Landroid/os/Message;->arg1:I

    if-ne v0, v3, :cond_13e

    .line 2528
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/util/Pair;

    .line 2530
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$DisabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object v0, v0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    iget-object v1, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Lcom/android/server/wifi/SoftApModeConfiguration;

    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Landroid/os/WorkSource;

    invoke-static {v0, v1, p1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mstartSoftApModeManager(Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/SoftApModeConfiguration;Landroid/os/WorkSource;)V

    .line 2532
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$DisabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    invoke-static {p0}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->-$$Nest$fgetmEnabledState(Lcom/android/server/wifi/ActiveModeWarden$WifiController;)Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/wifi/x/com/android/internal/util/IState;)V

    goto :goto_13e

    .line 2519
    :sswitch_135
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$DisabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/WorkSource;

    invoke-static {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->-$$Nest$mhandleStaToggleChangeInDisabledState(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Landroid/os/WorkSource;)V

    :cond_13e
    :goto_13e
    return v3

    nop

    :sswitch_data_140
    .sparse-switch
        0x26007 -> :sswitch_135
        0x26008 -> :sswitch_135
        0x2600a -> :sswitch_114
        0x26011 -> :sswitch_100
        0x26012 -> :sswitch_27
        0x26016 -> :sswitch_19
        0x2601f -> :sswitch_b
    .end sparse-switch
.end method
