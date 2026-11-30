.class abstract Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;
.super Lcom/android/server/wifi/RunnerState;
.source "ActiveModeWarden.java"


# instance fields
.field final synthetic this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/ActiveModeWarden$WifiController;ILcom/android/wifi/x/android/util/LocalLog;)V
    .registers 4

    .line 2174
    iput-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    .line 2175
    invoke-direct {p0, p2, p3}, Lcom/android/server/wifi/RunnerState;-><init>(ILcom/android/wifi/x/android/util/LocalLog;)V

    return-void
.end method

.method private enterEmergencyMode()V
    .registers 5

    .line 2197
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object v0, v0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    const/4 v1, -0x1

    invoke-static {v0, v1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mstopSoftApModeManagers(Lcom/android/server/wifi/ActiveModeWarden;I)V

    .line 2198
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object v0, v0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmFacade(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/FrameworkFacade;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object v1, v1, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmContext(Lcom/android/server/wifi/ActiveModeWarden;)Landroid/net/wifi/WifiContext;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/FrameworkFacade;->getConfigWiFiDisableInECBM(Landroid/content/Context;)Z

    move-result v0

    .line 2199
    iget-object v1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Entering emergency callback mode, CarrierConfigManager.KEY_CONFIG_WIFI_DISABLE_IN_ECBM: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V
    invoke-static {v1, v2}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->access$000(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V

    .line 2202
    iget-object v1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    invoke-static {v1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->-$$Nest$fgetmIsEmergencyScanInProgress(Lcom/android/server/wifi/ActiveModeWarden$WifiController;)Z

    move-result v1

    if-nez v1, :cond_41

    if-eqz v0, :cond_5a

    .line 2204
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mshutdownWifi(Lcom/android/server/wifi/ActiveModeWarden;)V

    return-void

    :cond_41
    if-eqz v0, :cond_5a

    .line 2208
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object v0, v0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmFacade(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/FrameworkFacade;

    move-result-object v1

    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmContext(Lcom/android/server/wifi/ActiveModeWarden;)Landroid/net/wifi/WifiContext;

    move-result-object p0

    .line 2209
    invoke-virtual {v1, p0}, Lcom/android/server/wifi/FrameworkFacade;->getSettingsWorkSource(Landroid/content/Context;)Landroid/os/WorkSource;

    move-result-object p0

    .line 2208
    invoke-static {v0, p0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mswitchAllPrimaryClientModeManagersToScanOnlyMode(Lcom/android/server/wifi/ActiveModeWarden;Landroid/os/WorkSource;)V

    :cond_5a
    return-void
.end method

.method private exitEmergencyMode()V
    .registers 3

    .line 2215
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    const-string v1, "Exiting emergency callback mode"

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->access$100(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V

    .line 2222
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object v0, v0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmFacade(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/FrameworkFacade;

    move-result-object v1

    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmContext(Lcom/android/server/wifi/ActiveModeWarden;)Landroid/net/wifi/WifiContext;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/android/server/wifi/FrameworkFacade;->getSettingsWorkSource(Landroid/content/Context;)Landroid/os/WorkSource;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/android/server/wifi/ActiveModeWarden;->wifiToggled(Landroid/os/WorkSource;)V

    return-void
.end method

.method private handleEmergencyModeStateChange(Landroid/os/Message;)V
    .registers 3

    .line 2267
    invoke-virtual {p0}, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;->isInEmergencyMode()Z

    move-result v0

    .line 2268
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;->updateEmergencyMode(Landroid/os/Message;)V

    .line 2269
    invoke-virtual {p0}, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;->isInEmergencyMode()Z

    move-result p1

    if-nez v0, :cond_13

    if-eqz p1, :cond_13

    .line 2271
    invoke-direct {p0}, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;->enterEmergencyMode()V

    return-void

    :cond_13
    if-eqz v0, :cond_1a

    if-nez p1, :cond_1a

    .line 2273
    invoke-direct {p0}, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;->exitEmergencyMode()V

    :cond_1a
    return-void
.end method

.method private handleEmergencyScanStateChange(Landroid/os/Message;)V
    .registers 6

    .line 2278
    iget v0, p1, Landroid/os/Message;->arg1:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_6

    goto :goto_7

    :cond_6
    const/4 v1, 0x0

    .line 2279
    :goto_7
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/WorkSource;

    .line 2280
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Processing scan state change: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V
    invoke-static {v0, v2}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->access$600(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V

    .line 2281
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    invoke-static {v0, v1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->-$$Nest$fputmIsEmergencyScanInProgress(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Z)V

    .line 2282
    invoke-direct {p0}, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;->isInEmergencyModeWhichRequiresWifiDisable()Z

    move-result v0

    .line 2296
    iget-object v2, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    if-eqz v0, :cond_62

    .line 2287
    invoke-virtual {v2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getCurrentState()Lcom/android/wifi/x/com/android/internal/util/IState;

    move-result-object v0

    iget-object v2, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    invoke-static {v2}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->-$$Nest$fgetmDisabledState(Lcom/android/server/wifi/ActiveModeWarden$WifiController;)Lcom/android/server/wifi/ActiveModeWarden$WifiController$DisabledState;

    move-result-object v2

    if-ne v0, v2, :cond_4a

    if-eqz v1, :cond_4a

    .line 2289
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object v0, v0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0, p1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mstartScanOnlyClientModeManager(Lcom/android/server/wifi/ActiveModeWarden;Landroid/os/WorkSource;)Z

    .line 2290
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    invoke-static {p0}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->-$$Nest$fgetmEnabledState(Lcom/android/server/wifi/ActiveModeWarden$WifiController;)Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/wifi/x/com/android/internal/util/IState;)V

    return-void

    .line 2291
    :cond_4a
    iget-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getCurrentState()Lcom/android/wifi/x/com/android/internal/util/IState;

    move-result-object p1

    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->-$$Nest$fgetmEnabledState(Lcom/android/server/wifi/ActiveModeWarden$WifiController;)Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;

    move-result-object v0

    if-ne p1, v0, :cond_85

    if-nez v1, :cond_85

    .line 2293
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mstopAllClientModeManagers(Lcom/android/server/wifi/ActiveModeWarden;)V

    return-void

    .line 2296
    :cond_62
    invoke-virtual {v2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getCurrentState()Lcom/android/wifi/x/com/android/internal/util/IState;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    invoke-static {v1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->-$$Nest$fgetmDisabledState(Lcom/android/server/wifi/ActiveModeWarden$WifiController;)Lcom/android/server/wifi/ActiveModeWarden$WifiController$DisabledState;

    move-result-object v1

    .line 2298
    iget-object v2, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    if-ne v0, v1, :cond_74

    .line 2297
    invoke-static {v2, p1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->-$$Nest$mhandleStaToggleChangeInDisabledState(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Landroid/os/WorkSource;)V

    return-void

    .line 2298
    :cond_74
    invoke-virtual {v2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getCurrentState()Lcom/android/wifi/x/com/android/internal/util/IState;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    invoke-static {v1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->-$$Nest$fgetmEnabledState(Lcom/android/server/wifi/ActiveModeWarden$WifiController;)Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;

    move-result-object v1

    if-ne v0, v1, :cond_85

    .line 2299
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    invoke-static {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->-$$Nest$mhandleStaToggleChangeInEnabledState(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Landroid/os/WorkSource;)V

    :cond_85
    return-void
.end method

.method private isInEmergencyModeWhichRequiresWifiDisable()Z
    .registers 2

    .line 2185
    invoke-virtual {p0}, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;->isInEmergencyMode()Z

    move-result v0

    if-eqz v0, :cond_1e

    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object v0, v0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmFacade(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/FrameworkFacade;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmContext(Lcom/android/server/wifi/ActiveModeWarden;)Landroid/net/wifi/WifiContext;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/android/server/wifi/FrameworkFacade;->getConfigWiFiDisableInECBM(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_1e

    const/4 p0, 0x1

    return p0

    :cond_1e
    const/4 p0, 0x0

    return p0
.end method

.method private processMessageInEmergencyMode(Landroid/os/Message;)Z
    .registers 9

    .line 2228
    iget v0, p1, Landroid/os/Message;->what:I

    const v1, 0x2600a

    const/4 v2, 0x1

    if-eq v0, v1, :cond_55

    const v1, 0x2600f

    if-eq v0, v1, :cond_27

    const v1, 0x26014

    if-eq v0, v1, :cond_27

    .line 2259
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Dropping message in emergency callback mode: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V
    invoke-static {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->access$500(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V

    goto/16 :goto_a1

    .line 2231
    :cond_27
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Processing message in Emergency Callback Mode: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V
    invoke-static {v0, p1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->access$200(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V

    .line 2232
    iget-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p1, p1, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mhasAnyModeManager(Lcom/android/server/wifi/ActiveModeWarden;)Z

    move-result p1

    if-nez p1, :cond_a1

    .line 2233
    iget-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    const-string v0, "No active mode managers, return to DisabledState."

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V
    invoke-static {p1, v0}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->access$300(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V

    .line 2234
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    invoke-static {p0}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->-$$Nest$fgetmDisabledState(Lcom/android/server/wifi/ActiveModeWarden$WifiController;)Lcom/android/server/wifi/ActiveModeWarden$WifiController$DisabledState;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/wifi/x/com/android/internal/util/IState;)V

    goto :goto_a1

    .line 2239
    :cond_55
    iget v0, p1, Landroid/os/Message;->arg1:I

    if-ne v0, v2, :cond_a1

    .line 2240
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "AP cannot be started in Emergency Callback Mode: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->access$400(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V

    .line 2244
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/util/Pair;

    .line 2246
    iget-object p1, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p1, Lcom/android/server/wifi/SoftApModeConfiguration;

    .line 2247
    invoke-virtual {p1}, Lcom/android/server/wifi/SoftApModeConfiguration;->getTargetMode()I

    move-result v0

    .line 2250
    iget-object v1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    const/4 v3, 0x2

    if-ne v0, v3, :cond_84

    iget-object v1, v1, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmLohsCallback(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/WifiServiceImpl$SoftApCallbackInternal;

    move-result-object v1

    goto :goto_8a

    :cond_84
    iget-object v1, v1, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmSoftApCallback(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/WifiServiceImpl$SoftApCallbackInternal;

    move-result-object v1

    .line 2252
    :goto_8a
    new-instance v3, Landroid/net/wifi/SoftApState;

    .line 2254
    invoke-virtual {p1}, Lcom/android/server/wifi/SoftApModeConfiguration;->getTetheringRequest()Landroid/net/TetheringManager$TetheringRequest;

    move-result-object p1

    const/4 v4, 0x0

    const/16 v5, 0xe

    const/4 v6, 0x0

    invoke-direct {v3, v5, v6, p1, v4}, Landroid/net/wifi/SoftApState;-><init>(IILandroid/net/TetheringManager$TetheringRequest;Ljava/lang/String;)V

    .line 2252
    invoke-virtual {v1, v3}, Lcom/android/server/wifi/WifiServiceImpl$SoftApCallbackInternal;->onStateChanged(Landroid/net/wifi/SoftApState;)V

    .line 2255
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p0, v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mclearSoftApRestartingForCcChangeFlag(Lcom/android/server/wifi/ActiveModeWarden;I)V

    :cond_a1
    :goto_a1
    return v2
.end method

.method private updateEmergencyMode(Landroid/os/Message;)V
    .registers 6

    .line 2189
    iget v0, p1, Landroid/os/Message;->what:I

    const v1, 0x2600e

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v1, :cond_14

    .line 2190
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget p1, p1, Landroid/os/Message;->arg1:I

    if-ne p1, v3, :cond_10

    move v2, v3

    :cond_10
    invoke-static {p0, v2}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->-$$Nest$fputmIsInEmergencyCall(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Z)V

    return-void

    :cond_14
    const v1, 0x26001

    if-ne v0, v1, :cond_23

    .line 2192
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget p1, p1, Landroid/os/Message;->arg1:I

    if-ne p1, v3, :cond_20

    move v2, v3

    :cond_20
    invoke-static {p0, v2}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->-$$Nest$fputmIsInEmergencyCallbackMode(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Z)V

    :cond_23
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

    .line 2314
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-class v1, Lcom/android/server/wifi/ActiveModeWarden;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class v2, Lcom/android/server/wifi/ActiveModeWarden$WifiController$DefaultState;

    .line 2315
    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->getWhatToString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method isInEmergencyMode()Z
    .registers 2

    .line 2180
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->-$$Nest$fgetmIsInEmergencyCall(Lcom/android/server/wifi/ActiveModeWarden$WifiController;)Z

    move-result v0

    if-nez v0, :cond_13

    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    invoke-static {p0}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->-$$Nest$fgetmIsInEmergencyCallbackMode(Lcom/android/server/wifi/ActiveModeWarden$WifiController;)Z

    move-result p0

    if-eqz p0, :cond_11

    goto :goto_13

    :cond_11
    const/4 p0, 0x0

    return p0

    :cond_13
    :goto_13
    const/4 p0, 0x1

    return p0
.end method

.method protected abstract processMessageFiltered(Landroid/os/Message;)Z
.end method

.method public final processMessageImpl(Landroid/os/Message;)Z
    .registers 5

    .line 2321
    iget v0, p1, Landroid/os/Message;->what:I

    const v1, 0x2600e

    const/4 v2, 0x1

    if-eq v0, v1, :cond_27

    const v1, 0x26001

    if-ne v0, v1, :cond_e

    goto :goto_27

    :cond_e
    const v1, 0x26002

    if-ne v0, v1, :cond_17

    .line 2327
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;->handleEmergencyScanStateChange(Landroid/os/Message;)V

    return v2

    .line 2329
    :cond_17
    invoke-virtual {p0}, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;->isInEmergencyMode()Z

    move-result v0

    if-eqz v0, :cond_22

    .line 2330
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;->processMessageInEmergencyMode(Landroid/os/Message;)Z

    move-result p0

    return p0

    .line 2333
    :cond_22
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;->processMessageFiltered(Landroid/os/Message;)Z

    move-result p0

    return p0

    .line 2323
    :cond_27
    :goto_27
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;->handleEmergencyModeStateChange(Landroid/os/Message;)V

    return v2
.end method
