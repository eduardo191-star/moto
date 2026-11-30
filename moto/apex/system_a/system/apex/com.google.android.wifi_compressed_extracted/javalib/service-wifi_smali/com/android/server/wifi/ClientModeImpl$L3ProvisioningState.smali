.class Lcom/android/server/wifi/ClientModeImpl$L3ProvisioningState;
.super Lcom/android/server/wifi/RunnerState;
.source "ClientModeImpl.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/ClientModeImpl;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/ClientModeImpl;I)V
    .registers 3

    .line 7472
    iput-object p1, p0, Lcom/android/server/wifi/ClientModeImpl$L3ProvisioningState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    .line 7473
    invoke-static {p1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiInjector;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getWifiHandlerLocalLog()Lcom/android/wifi/x/android/util/LocalLog;

    move-result-object p1

    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/RunnerState;-><init>(ILcom/android/wifi/x/android/util/LocalLog;)V

    return-void
.end method

.method private onL3ProvisioningTimeout()V
    .registers 4

    .line 7463
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ProvisioningState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const-string v1, "l3Provisioning Timeout, Configuring the network as local-only"

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->logi(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->access$2900(Lcom/android/server/wifi/ClientModeImpl;Ljava/lang/String;)V

    .line 7464
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ProvisioningState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmIpProvisioningTimedOut(Lcom/android/server/wifi/ClientModeImpl;Z)V

    .line 7465
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ProvisioningState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiConnectivityManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiConnectivityManager;

    move-result-object v0

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L3ProvisioningState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmClientModeManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Lcom/android/server/wifi/WifiConnectivityManager;->handleConnectionStateChanged(Lcom/android/server/wifi/ConcreteClientModeManager;I)V

    .line 7468
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ProvisioningState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiConfigManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiConfigManager;

    move-result-object v0

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L3ProvisioningState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmLastNetworkId(Lcom/android/server/wifi/ClientModeImpl;)I

    move-result v2

    invoke-virtual {v0, v2, v1}, Lcom/android/server/wifi/WifiConfigManager;->setIpProvisioningTimedOut(IZ)Z

    .line 7469
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ProvisioningState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    sget-object v0, Landroid/net/NetworkInfo$DetailedState;->CONNECTED:Landroid/net/NetworkInfo$DetailedState;

    invoke-static {p0, v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$msendNetworkChangeBroadcast(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/NetworkInfo$DetailedState;)V

    return-void
.end method

.method private startL3Provisioning()V
    .registers 4

    .line 7533
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ProvisioningState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetConnectedWifiConfigurationInternal(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    .line 7534
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L3ProvisioningState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmIpClientWithPreConnection(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_31

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L3ProvisioningState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmIpClient(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/wifi/x/android/net/ip/IpClientManager;

    move-result-object v1

    if-eqz v1, :cond_31

    .line 7535
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ProvisioningState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmIpClient(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/wifi/x/android/net/ip/IpClientManager;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L3ProvisioningState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmSentHLPs(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/android/net/ip/IpClientManager;->notifyPreconnectionComplete(Z)Z

    .line 7536
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ProvisioningState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmIpClientWithPreConnection(Lcom/android/server/wifi/ClientModeImpl;Z)V

    .line 7537
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ProvisioningState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmSentHLPs(Lcom/android/server/wifi/ClientModeImpl;Z)V

    goto :goto_36

    .line 7539
    :cond_31
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L3ProvisioningState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1, v0, v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mstartIpClient(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/wifi/WifiConfiguration;Z)Z

    .line 7542
    :goto_36
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ProvisioningState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/ClientModeImpl;->getWifiLinkLayerStats()Lcom/android/server/wifi/WifiLinkLayerStats;

    return-void
.end method


# virtual methods
.method public enterImpl()V
    .registers 4

    .line 7478
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ProvisioningState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmClock(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/Clock;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmL3ProvisioningStateTimestamp(Lcom/android/server/wifi/ClientModeImpl;J)V

    .line 7479
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl$L3ProvisioningState;->startL3Provisioning()V

    .line 7480
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ProvisioningState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/wifi/WifiContext;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f020048

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_31

    .line 7482
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ProvisioningState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const v0, 0x20057

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const-wide/16 v1, 0x4650

    invoke-virtual {p0, v0, v1, v2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessageDelayed(Landroid/os/Message;J)V

    :cond_31
    return-void
.end method

.method public exitImpl()V
    .registers 4

    .line 7489
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ProvisioningState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmIpProvisioningTimedOut(Lcom/android/server/wifi/ClientModeImpl;Z)V

    .line 7490
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ProvisioningState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const v2, 0x20057

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->removeMessages(I)V
    invoke-static {v0, v2}, Lcom/android/server/wifi/ClientModeImpl;->access$3000(Lcom/android/server/wifi/ClientModeImpl;I)V

    .line 7491
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ProvisioningState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiConfigManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiConfigManager;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ProvisioningState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {p0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmLastNetworkId(Lcom/android/server/wifi/ClientModeImpl;)I

    move-result p0

    invoke-virtual {v0, p0, v1}, Lcom/android/server/wifi/WifiConfigManager;->setIpProvisioningTimedOut(IZ)Z

    return-void
.end method

.method public getMessageLogRec(I)Ljava/lang/String;
    .registers 5

    .line 7496
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-class v1, Lcom/android/server/wifi/ClientModeImpl;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class v2, Lcom/android/server/wifi/ClientModeImpl$L3ProvisioningState;

    .line 7497
    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ProvisioningState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->getWhatToString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public processMessageImpl(Landroid/os/Message;)Z
    .registers 9

    .line 7504
    iget v0, p1, Landroid/os/Message;->what:I

    const v1, 0x20057

    const/4 v2, 0x1

    if-eq v0, v1, :cond_3b

    const v1, 0x24004

    const/4 v3, 0x0

    if-eq v0, v1, :cond_f

    goto :goto_3f

    .line 7506
    :cond_f
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/server/wifi/DisconnectEventInfo;

    .line 7507
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L3ProvisioningState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiLastResortWatchdog(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiLastResortWatchdog;

    move-result-object v1

    iget-object v4, p0, Lcom/android/server/wifi/ClientModeImpl$L3ProvisioningState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    .line 7508
    invoke-static {v4}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetConnectingSsidInternal(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v4

    .line 7509
    iget-object v5, v0, Lcom/android/server/wifi/DisconnectEventInfo;->bssid:Ljava/lang/String;

    invoke-static {v5}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$smisValidBssid(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_2e

    .line 7510
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ProvisioningState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmTargetBssid(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v0

    goto :goto_30

    :cond_2e
    iget-object v0, v0, Lcom/android/server/wifi/DisconnectEventInfo;->bssid:Ljava/lang/String;

    :goto_30
    iget-object v5, p0, Lcom/android/server/wifi/ClientModeImpl$L3ProvisioningState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    .line 7512
    invoke-virtual {v5}, Lcom/android/server/wifi/ClientModeImpl;->isConnected()Z

    move-result v5

    const/4 v6, 0x3

    .line 7507
    invoke-virtual {v1, v4, v0, v6, v5}, Lcom/android/server/wifi/WifiLastResortWatchdog;->noteConnectionFailureAndTriggerIfNeeded(Ljava/lang/String;Ljava/lang/String;IZ)Z

    goto :goto_3f

    .line 7517
    :cond_3b
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl$L3ProvisioningState;->onL3ProvisioningTimeout()V

    move v3, v2

    :goto_3f
    if-ne v3, v2, :cond_46

    .line 7527
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ProvisioningState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, p1, p0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mlogStateAndMessage(Lcom/android/server/wifi/ClientModeImpl;Landroid/os/Message;Lcom/android/wifi/x/com/android/internal/util/State;)V

    :cond_46
    return v3
.end method
