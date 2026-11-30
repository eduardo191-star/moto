.class Lcom/android/server/wifi/ClientModeImpl$RoamingState;
.super Lcom/android/server/wifi/RunnerState;
.source "ClientModeImpl.java"


# instance fields
.field mAssociated:Z

.field final synthetic this$0:Lcom/android/server/wifi/ClientModeImpl;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/ClientModeImpl;I)V
    .registers 3

    .line 7566
    iput-object p1, p0, Lcom/android/server/wifi/ClientModeImpl$RoamingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    .line 7567
    invoke-static {p1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiInjector;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getWifiHandlerLocalLog()Lcom/android/wifi/x/android/util/LocalLog;

    move-result-object p1

    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/RunnerState;-><init>(ILcom/android/wifi/x/android/util/LocalLog;)V

    return-void
.end method


# virtual methods
.method public enterImpl()V
    .registers 7

    .line 7572
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$RoamingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 7573
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$RoamingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "RoamingState Enter mScreenOn="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$RoamingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmScreenOn(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->log(Ljava/lang/String;)V

    .line 7577
    :cond_21
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$RoamingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget v1, v0, Lcom/android/server/wifi/ClientModeImpl;->mRoamWatchdogCount:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Lcom/android/server/wifi/ClientModeImpl;->mRoamWatchdogCount:I

    .line 7578
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Start Roam Watchdog "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$RoamingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget v2, v2, Lcom/android/server/wifi/ClientModeImpl;->mRoamWatchdogCount:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->logd(Ljava/lang/String;)V

    .line 7579
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$RoamingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const v1, 0x2005e

    iget v2, v0, Lcom/android/server/wifi/ClientModeImpl;->mRoamWatchdogCount:I

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(III)Landroid/os/Message;

    move-result-object v1

    const-wide/16 v4, 0x3a98

    invoke-virtual {v0, v1, v4, v5}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessageDelayed(Landroid/os/Message;J)V

    .line 7581
    iput-boolean v3, p0, Lcom/android/server/wifi/ClientModeImpl$RoamingState;->mAssociated:Z

    return-void
.end method

.method public exit()V
    .registers 2

    .line 7734
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$RoamingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const-string v0, "ClientModeImpl: Leaving Roaming state"

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/ClientModeImpl;->logd(Ljava/lang/String;)V

    return-void
.end method

.method public exitImpl()V
    .registers 1

    .line 0
    return-void
.end method

.method public getMessageLogRec(I)Ljava/lang/String;
    .registers 5

    .line 7590
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-class v1, Lcom/android/server/wifi/ClientModeImpl;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class v2, Lcom/android/server/wifi/ClientModeImpl$RoamingState;

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$RoamingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    .line 7591
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->getWhatToString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public processMessageImpl(Landroid/os/Message;)Z
    .registers 12

    .line 7598
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    sparse-switch v0, :sswitch_data_1ae

    goto/16 :goto_1a5

    .line 7622
    :sswitch_9
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/server/wifi/StateChangeResult;

    .line 7623
    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$RoamingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3, v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mhandleSupplicantStateChange(Lcom/android/server/wifi/ClientModeImpl;Lcom/android/server/wifi/StateChangeResult;)Landroid/net/wifi/SupplicantState;

    move-result-object v3

    .line 7624
    sget-object v4, Landroid/net/wifi/SupplicantState;->DISCONNECTED:Landroid/net/wifi/SupplicantState;

    if-eq v3, v4, :cond_1f

    sget-object v4, Landroid/net/wifi/SupplicantState;->INACTIVE:Landroid/net/wifi/SupplicantState;

    if-eq v3, v4, :cond_1f

    sget-object v4, Landroid/net/wifi/SupplicantState;->INTERFACE_DISABLED:Landroid/net/wifi/SupplicantState;

    if-ne v3, v4, :cond_4a

    .line 7627
    :cond_1f
    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$RoamingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v3

    if-eqz v3, :cond_3a

    .line 7628
    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$RoamingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "RoamingState: Supplicant State change "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/android/server/wifi/ClientModeImpl;->log(Ljava/lang/String;)V

    .line 7630
    :cond_3a
    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$RoamingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const/16 v4, 0x2712

    invoke-static {v3, v1, v4}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mhandleNetworkDisconnect(Lcom/android/server/wifi/ClientModeImpl;ZI)V

    .line 7632
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$RoamingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmDisconnectedState(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/wifi/x/com/android/internal/util/State;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/wifi/x/com/android/internal/util/IState;)V

    .line 7634
    :cond_4a
    iget-object v1, v0, Lcom/android/server/wifi/StateChangeResult;->state:Landroid/net/wifi/SupplicantState;

    sget-object v3, Landroid/net/wifi/SupplicantState;->ASSOCIATED:Landroid/net/wifi/SupplicantState;

    if-ne v1, v3, :cond_1a4

    .line 7636
    iput-boolean v2, p0, Lcom/android/server/wifi/ClientModeImpl$RoamingState;->mAssociated:Z

    .line 7637
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$RoamingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget-object v0, v0, Lcom/android/server/wifi/StateChangeResult;->bssid:Ljava/lang/String;

    invoke-static {v1, v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmTargetBssid(Lcom/android/server/wifi/ClientModeImpl;Ljava/lang/String;)V

    goto/16 :goto_1a4

    .line 7704
    :sswitch_5b
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/server/wifi/DisconnectEventInfo;

    .line 7707
    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$RoamingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmTargetBssid(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_6e

    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$RoamingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmTargetBssid(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v3

    goto :goto_70

    :cond_6e
    const-string v3, ""

    .line 7708
    :goto_70
    iget-object v4, p0, Lcom/android/server/wifi/ClientModeImpl$RoamingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "NETWORK_DISCONNECTION_EVENT in roaming state BSSID="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, v0, Lcom/android/server/wifi/DisconnectEventInfo;->bssid:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " target="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Lcom/android/server/wifi/ClientModeImpl;->log(Ljava/lang/String;)V

    .line 7712
    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$RoamingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    .line 7713
    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetConnectingWifiConfigurationInternal(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v4

    iget v5, v0, Lcom/android/server/wifi/DisconnectEventInfo;->reasonCode:I

    .line 7712
    invoke-virtual {v3, v4, v5}, Lcom/android/server/wifi/ClientModeImpl;->clearNetworkCachedDataIfNeeded(Landroid/net/wifi/WifiConfiguration;I)V

    .line 7714
    iget-object v3, v0, Lcom/android/server/wifi/DisconnectEventInfo;->bssid:Ljava/lang/String;

    iget-object v4, p0, Lcom/android/server/wifi/ClientModeImpl$RoamingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v4}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmTargetBssid(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1a4

    .line 7715
    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$RoamingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget v0, v0, Lcom/android/server/wifi/DisconnectEventInfo;->reasonCode:I

    invoke-static {v3, v1, v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mhandleNetworkDisconnect(Lcom/android/server/wifi/ClientModeImpl;ZI)V

    .line 7716
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$RoamingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmDisconnectedState(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/wifi/x/com/android/internal/util/State;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/wifi/x/com/android/internal/util/IState;)V

    goto/16 :goto_1a4

    .line 7660
    :sswitch_b8
    iget-boolean v0, p0, Lcom/android/server/wifi/ClientModeImpl$RoamingState;->mAssociated:Z

    .line 7698
    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$RoamingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    if-eqz v0, :cond_125

    .line 7661
    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v0

    if-eqz v0, :cond_cb

    .line 7662
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$RoamingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const-string v3, "roaming and Network connection established"

    invoke-virtual {v0, v3}, Lcom/android/server/wifi/ClientModeImpl;->log(Ljava/lang/String;)V

    .line 7664
    :cond_cb
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/server/wifi/NetworkConnectionEventInfo;

    .line 7666
    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$RoamingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget v4, v0, Lcom/android/server/wifi/NetworkConnectionEventInfo;->networkId:I

    invoke-static {v3, v4}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmLastNetworkId(Lcom/android/server/wifi/ClientModeImpl;I)V

    .line 7667
    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$RoamingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget-object v4, v0, Lcom/android/server/wifi/NetworkConnectionEventInfo;->bssid:Ljava/lang/String;

    invoke-static {v3, v4}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmLastBssid(Lcom/android/server/wifi/ClientModeImpl;Ljava/lang/String;)V

    .line 7668
    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$RoamingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    .line 7669
    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetConnectedWifiConfigurationInternal(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v4

    .line 7668
    invoke-static {v3, v4, v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mhandleNetworkConnectionEventInfo(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/wifi/WifiConfiguration;Lcom/android/server/wifi/NetworkConnectionEventInfo;)V

    .line 7670
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$RoamingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mupdateLayer2Information(Lcom/android/server/wifi/ClientModeImpl;)V

    .line 7671
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$RoamingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$msendNetworkChangeBroadcastWithCurrentState(Lcom/android/server/wifi/ClientModeImpl;)V

    .line 7672
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$RoamingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mupdateCurrentConnectionInfo(Lcom/android/server/wifi/ClientModeImpl;)V

    .line 7674
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$RoamingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiBlocklistMonitor(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiBlocklistMonitor;

    move-result-object v0

    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$RoamingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmLastBssid(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/android/server/wifi/ClientModeImpl$RoamingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v4}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v4

    .line 7675
    invoke-virtual {v4}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v4

    .line 7674
    invoke-virtual {v0, v3, v4}, Lcom/android/server/wifi/WifiBlocklistMonitor;->handleBssidConnectionSuccess(Ljava/lang/String;Ljava/lang/String;)V

    .line 7676
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$RoamingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, v2, v2, v1, v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mreportConnectionAttemptEnd(Lcom/android/server/wifi/ClientModeImpl;IIII)V

    .line 7686
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$RoamingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const-string v1, "RoamingCompleted"

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->clearTargetBssid(Ljava/lang/String;)Z

    .line 7696
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$RoamingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmL3ConnectedState(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/wifi/x/com/android/internal/util/State;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/wifi/x/com/android/internal/util/IState;)V

    goto/16 :goto_1a4

    :cond_125
    const/4 v0, -0x5

    .line 7698
    invoke-static {v3, v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmMessageHandlingStatus(Lcom/android/server/wifi/ClientModeImpl;I)V

    goto/16 :goto_1a4

    .line 7609
    :sswitch_12b
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$RoamingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v0

    if-eqz v0, :cond_1a4

    .line 7610
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$RoamingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const-string v1, "Roaming and CS doesn\'t want the network -> ignore"

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->log(Ljava/lang/String;)V

    goto :goto_1a4

    .line 7600
    :sswitch_13b
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$RoamingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetConnectedWifiConfigurationInternal(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-eqz v0, :cond_1a5

    .line 7602
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$RoamingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiDiagnostics(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiDiagnostics;

    move-result-object v0

    const/4 v3, 0x3

    invoke-virtual {v0, v3}, Lcom/android/server/wifi/WifiDiagnostics;->triggerBugReportDataCapture(I)V

    goto :goto_1a5

    .line 7642
    :sswitch_14e
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$RoamingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget v3, v0, Lcom/android/server/wifi/ClientModeImpl;->mRoamWatchdogCount:I

    iget v4, p1, Landroid/os/Message;->arg1:I

    if-ne v3, v4, :cond_1a4

    .line 7643
    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v0

    if-eqz v0, :cond_163

    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$RoamingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const-string v3, "roaming watchdog! -> disconnect"

    invoke-virtual {v0, v3}, Lcom/android/server/wifi/ClientModeImpl;->log(Ljava/lang/String;)V

    .line 7644
    :cond_163
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$RoamingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object v3

    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$RoamingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v4

    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$RoamingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v0

    .line 7649
    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getFrequency()I

    move-result v8

    const/4 v9, 0x0

    const/16 v5, 0x9

    const/4 v6, 0x1

    const/4 v7, 0x0

    .line 7644
    invoke-virtual/range {v3 .. v9}, Lcom/android/server/wifi/WifiMetrics;->endConnectionEvent(Ljava/lang/String;IIIII)V

    .line 7650
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$RoamingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmRoamFailCount(Lcom/android/server/wifi/ClientModeImpl;)I

    move-result v3

    add-int/2addr v3, v2

    invoke-static {v0, v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmRoamFailCount(Lcom/android/server/wifi/ClientModeImpl;I)V

    .line 7651
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$RoamingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const/16 v3, 0x2714

    invoke-static {v0, v1, v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mhandleNetworkDisconnect(Lcom/android/server/wifi/ClientModeImpl;ZI)V

    .line 7653
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$RoamingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const v1, 0x20049

    const/4 v3, 0x4

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessageAtFrontOfQueue(II)V
    invoke-static {v0, v1, v3}, Lcom/android/server/wifi/ClientModeImpl;->access$3100(Lcom/android/server/wifi/ClientModeImpl;II)V

    .line 7655
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$RoamingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmDisconnectedState(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/wifi/x/com/android/internal/util/State;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/wifi/x/com/android/internal/util/IState;)V

    :cond_1a4
    :goto_1a4
    move v1, v2

    :cond_1a5
    :goto_1a5
    if-ne v1, v2, :cond_1ac

    .line 7727
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$RoamingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, p1, p0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mlogStateAndMessage(Lcom/android/server/wifi/ClientModeImpl;Landroid/os/Message;Lcom/android/wifi/x/com/android/internal/util/State;)V

    :cond_1ac
    return v1

    nop

    :sswitch_data_1ae
    .sparse-switch
        0x2005e -> :sswitch_14e
        0x2008b -> :sswitch_13b
        0x20090 -> :sswitch_12b
        0x24003 -> :sswitch_b8
        0x24004 -> :sswitch_5b
        0x24006 -> :sswitch_9
    .end sparse-switch
.end method
