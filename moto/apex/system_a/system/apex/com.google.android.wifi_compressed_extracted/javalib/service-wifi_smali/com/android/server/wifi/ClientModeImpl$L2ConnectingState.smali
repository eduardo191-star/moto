.class Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;
.super Lcom/android/server/wifi/RunnerState;
.source "ClientModeImpl.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/ClientModeImpl;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/ClientModeImpl;I)V
    .registers 3

    .line 6449
    iput-object p1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    .line 6450
    invoke-static {p1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiInjector;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getWifiHandlerLocalLog()Lcom/android/wifi/x/android/util/LocalLog;

    move-result-object p1

    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/RunnerState;-><init>(ILcom/android/wifi/x/android/util/LocalLog;)V

    return-void
.end method


# virtual methods
.method public enterImpl()V
    .registers 6

    .line 6455
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v0

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetTag(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Entering L2ConnectingState"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 6460
    :cond_13
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmClock(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/Clock;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmL2ConnectingStateTimestamp(Lcom/android/server/wifi/ClientModeImpl;J)V

    .line 6461
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmConnectingWatchdogCount(Lcom/android/server/wifi/ClientModeImpl;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-static {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmConnectingWatchdogCount(Lcom/android/server/wifi/ClientModeImpl;I)V

    .line 6462
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Start Connecting Watchdog "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmConnectingWatchdogCount(Lcom/android/server/wifi/ClientModeImpl;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->logd(Ljava/lang/String;)V

    .line 6463
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetConnectingWifiConfigurationInternal(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-eqz v0, :cond_58

    .line 6465
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    .line 6466
    invoke-static {v1, v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetClientRoleForMetrics(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/wifi/WifiConfiguration;)I

    move-result v0

    const/4 v1, 0x5

    if-ne v0, v1, :cond_58

    const-wide/16 v0, 0x1f40

    goto :goto_5a

    :cond_58
    const-wide/16 v0, 0x7530

    .line 6471
    :goto_5a
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {p0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmConnectingWatchdogCount(Lcom/android/server/wifi/ClientModeImpl;)I

    move-result v2

    const/4 v3, 0x0

    const v4, 0x20060

    invoke-virtual {p0, v4, v2, v3}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(III)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {p0, v2, v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessageDelayed(Landroid/os/Message;J)V

    return-void
.end method

.method public exitImpl()V
    .registers 3

    .line 6477
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v0

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetTag(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Exiting L2ConnectingState"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 6480
    :cond_13
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const v0, 0x20060

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->removeMessages(I)V
    invoke-static {p0, v0}, Lcom/android/server/wifi/ClientModeImpl;->access$1700(Lcom/android/server/wifi/ClientModeImpl;I)V

    return-void
.end method

.method public getMessageLogRec(I)Ljava/lang/String;
    .registers 5

    .line 6485
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-class v1, Lcom/android/server/wifi/ClientModeImpl;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class v2, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;

    .line 6486
    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->getWhatToString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public processMessageImpl(Landroid/os/Message;)Z
    .registers 14

    .line 6492
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0x3f3

    const/16 v2, 0xb

    const v3, 0x20049

    const-string v4, "WifiClientModeImpl"

    const/4 v5, 0x5

    const/4 v6, 0x2

    const/4 v7, 0x0

    const/4 v8, 0x1

    sparse-switch v0, :sswitch_data_5e2

    goto/16 :goto_5d9

    .line 6810
    :sswitch_14
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmTargetWifiConfiguration(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-nez v0, :cond_1e

    goto/16 :goto_5d8

    .line 6811
    :cond_1e
    iget v0, p1, Landroid/os/Message;->arg1:I

    .line 6812
    iget v1, p1, Landroid/os/Message;->arg2:I

    .line 6813
    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/android/server/wifi/CertificateEventInfo;

    .line 6814
    iget-object v5, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget-object v5, v5, Lcom/android/server/wifi/ClientModeImpl;->mInsecureEapNetworkHandler:Lcom/android/server/wifi/InsecureEapNetworkHandler;

    invoke-virtual {v5, v0, v1, v2}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->addPendingCertificate(IILcom/android/server/wifi/CertificateEventInfo;)Z

    move-result v0

    if-nez v0, :cond_35

    .line 6816
    const-string v0, "Cannot set pending cert."

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_35
    if-nez v1, :cond_5d8

    .line 6819
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget-boolean v1, v0, Lcom/android/server/wifi/ClientModeImpl;->mLeafCertSent:Z

    if-nez v1, :cond_5d8

    iget-object v1, v0, Lcom/android/server/wifi/ClientModeImpl;->mInsecureEapNetworkHandler:Lcom/android/server/wifi/InsecureEapNetworkHandler;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmIsUserSelected(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v0

    .line 6820
    invoke-virtual {v1, v0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->startUserApprovalIfNecessary(Z)Z

    move-result v0

    if-eqz v0, :cond_5d8

    .line 6823
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const/16 v1, 0x271f

    invoke-static {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmFrameworkDisconnectReasonOverride(Lcom/android/server/wifi/ClientModeImpl;I)V

    .line 6824
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const/16 v1, 0x10

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessageAtFrontOfQueue(II)V
    invoke-static {v0, v3, v1}, Lcom/android/server/wifi/ClientModeImpl;->access$2000(Lcom/android/server/wifi/ClientModeImpl;II)V

    .line 6826
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iput-boolean v8, v0, Lcom/android/server/wifi/ClientModeImpl;->mLeafCertSent:Z

    goto/16 :goto_5d8

    .line 6494
    :sswitch_5d
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmNetworkNotFoundEventCount(Lcom/android/server/wifi/ClientModeImpl;)I

    move-result v3

    add-int/2addr v3, v8

    invoke-static {v0, v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmNetworkNotFoundEventCount(Lcom/android/server/wifi/ClientModeImpl;I)V

    .line 6495
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_9c

    .line 6496
    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetConnectingSsidInternal(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_9c

    .line 6497
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Network not found event received, network: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " which is not the target network: "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    .line 6499
    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetConnectingSsidInternal(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 6497
    invoke-virtual {v1, v0}, Lcom/android/server/wifi/ClientModeImpl;->loge(Ljava/lang/String;)V

    goto/16 :goto_5d8

    .line 6502
    :cond_9c
    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetTag(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Network not found event received: network: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6503
    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmNetworkNotFoundEventCount(Lcom/android/server/wifi/ClientModeImpl;)I

    move-result v3

    iget-object v4, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v4}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiGlobals(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiGlobals;

    move-result-object v4

    .line 6504
    invoke-virtual {v4}, Lcom/android/server/wifi/WifiGlobals;->getNetworkNotFoundEventThreshold()I

    move-result v4

    if-lt v3, v4, :cond_5d8

    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmTargetWifiConfiguration(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v3

    if-eqz v3, :cond_5d8

    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmTargetWifiConfiguration(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v3

    iget-object v3, v3, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    if-eqz v3, :cond_5d8

    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmTargetWifiConfiguration(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v3

    iget-object v3, v3, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 6507
    invoke-virtual {v3, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5d8

    .line 6508
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mstopIpClient(Lcom/android/server/wifi/ClientModeImpl;)V

    .line 6509
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiConfigManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiConfigManager;

    move-result-object v0

    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmTargetWifiConfiguration(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v3

    iget v3, v3, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v0, v3, v2}, Lcom/android/server/wifi/WifiConfigManager;->updateNetworkSelectionStatus(II)Z

    .line 6513
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_112

    .line 6514
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiConfigManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiConfigManager;

    move-result-object v0

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmTargetWifiConfiguration(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v2

    iget v2, v2, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v0, v2, v1}, Lcom/android/server/wifi/WifiConfigManager;->setRecentFailureAssociationStatus(II)V

    .line 6518
    :cond_112
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const/16 v1, 0xc

    invoke-static {v0, v1, v8, v7, v7}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mreportConnectionAttemptEnd(Lcom/android/server/wifi/ClientModeImpl;IIII)V

    .line 6522
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, v7, v8}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mhandleNetworkDisconnect(Lcom/android/server/wifi/ClientModeImpl;ZI)V

    .line 6525
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmDeviceConfigFacade(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/DeviceConfigFacade;->isAbnormalDisconnectionBugreportEnabled()Z

    move-result v0

    if-eqz v0, :cond_163

    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmTargetWifiConfiguration(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    iget-object v0, v0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    if-eqz v0, :cond_163

    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmTargetWifiConfiguration(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    iget-object v0, v0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    .line 6528
    invoke-virtual {v0}, Landroid/net/wifi/WifiEnterpriseConfig;->isAuthenticationSimBased()Z

    move-result v0

    if-eqz v0, :cond_163

    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiCarrierInfoManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiCarrierInfoManager;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmTargetWifiConfiguration(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v1

    iget v1, v1, Landroid/net/wifi/WifiConfiguration;->carrierId:I

    .line 6529
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->isOobPseudonymFeatureEnabled(I)Z

    move-result v0

    if-eqz v0, :cond_163

    .line 6533
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiDiagnostics(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiDiagnostics;

    move-result-object v0

    const-string v1, "Wi-Fi BugReport: suspicious NETWORK_NOT_FOUND"

    const-string v2, "Detect abnormal NETWORK_NOT_FOUND error"

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/WifiDiagnostics;->takeBugReport(Ljava/lang/String;Ljava/lang/String;)V

    .line 6535
    :cond_163
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmDisconnectedState(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/wifi/x/com/android/internal/util/State;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/wifi/x/com/android/internal/util/IState;)V

    goto/16 :goto_5d8

    .line 6539
    :sswitch_16e
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/server/wifi/AssocRejectEventInfo;

    .line 6540
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "L2ConnectingState: Association rejection "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/android/server/wifi/ClientModeImpl;->log(Ljava/lang/String;)V

    .line 6541
    iget-object v1, v0, Lcom/android/server/wifi/AssocRejectEventInfo;->ssid:Ljava/lang/String;

    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetConnectingSsidInternal(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 6545
    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    if-nez v1, :cond_19c

    .line 6542
    const-string v0, "Association rejection event received on not target network"

    invoke-virtual {v3, v0}, Lcom/android/server/wifi/ClientModeImpl;->loge(Ljava/lang/String;)V

    goto/16 :goto_5d8

    .line 6545
    :cond_19c
    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mstopIpClient(Lcom/android/server/wifi/ClientModeImpl;)V

    .line 6546
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiDiagnostics(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiDiagnostics;

    move-result-object v1

    invoke-virtual {v1, v8}, Lcom/android/server/wifi/WifiDiagnostics;->triggerBugReportDataCapture(I)V

    .line 6548
    iget-object v1, v0, Lcom/android/server/wifi/AssocRejectEventInfo;->bssid:Ljava/lang/String;

    .line 6549
    iget-boolean v3, v0, Lcom/android/server/wifi/AssocRejectEventInfo;->timedOut:Z

    .line 6550
    iget v4, v0, Lcom/android/server/wifi/AssocRejectEventInfo;->statusCode:I

    .line 6551
    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$smisValidBssid(Ljava/lang/String;)Z

    move-result v9

    .line 6554
    iget-object v10, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    if-nez v9, :cond_1bb

    .line 6553
    invoke-static {v10}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmTargetBssid(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v1

    goto :goto_1cc

    .line 6554
    :cond_1bb
    const-string v9, "any"

    invoke-static {v10}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmTargetBssid(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1cc

    .line 6558
    iget-object v9, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v9, v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmTargetBssid(Lcom/android/server/wifi/ClientModeImpl;Ljava/lang/String;)V

    .line 6560
    :cond_1cc
    :goto_1cc
    iget-object v9, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v9}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$misSecondaryInternet(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v9

    if-nez v9, :cond_1e3

    .line 6561
    iget-object v9, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v9}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiConfigManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiConfigManager;

    move-result-object v9

    iget-object v10, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v10}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmTargetNetworkId(Lcom/android/server/wifi/ClientModeImpl;)I

    move-result v10

    invoke-virtual {v9, v10, v8}, Lcom/android/server/wifi/WifiConfigManager;->updateNetworkSelectionStatus(II)Z

    .line 6565
    :cond_1e3
    iget-object v9, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v9}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmTargetNetworkId(Lcom/android/server/wifi/ClientModeImpl;)I

    move-result v10

    invoke-static {v9, v10, v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$msetAssociationRejectionStatusInConfig(Lcom/android/server/wifi/ClientModeImpl;ILcom/android/server/wifi/AssocRejectEventInfo;)V

    const/16 v0, 0x11

    if-eq v4, v0, :cond_1fb

    const/16 v0, 0x1e

    if-eq v4, v0, :cond_1fb

    const/16 v0, 0x21

    if-ne v4, v0, :cond_1f9

    goto :goto_1fb

    :cond_1f9
    move v0, v7

    goto :goto_1fc

    :cond_1fb
    :goto_1fb
    move v0, v5

    .line 6576
    :goto_1fc
    iget-object v9, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    if-eqz v3, :cond_201

    goto :goto_202

    :cond_201
    move v2, v6

    :goto_202
    if-eqz v3, :cond_205

    move v4, v7

    :cond_205
    invoke-static {v9, v2, v8, v0, v4}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mreportConnectionAttemptEnd(Lcom/android/server/wifi/ClientModeImpl;IIII)V

    if-eq v0, v5, :cond_227

    .line 6583
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    .line 6585
    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$misSecondaryInternet(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v0

    if-nez v0, :cond_227

    .line 6586
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiLastResortWatchdog(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiLastResortWatchdog;

    move-result-object v0

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    .line 6587
    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetConnectingSsidInternal(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    .line 6589
    invoke-virtual {v3}, Lcom/android/server/wifi/ClientModeImpl;->isConnected()Z

    move-result v3

    .line 6586
    invoke-virtual {v0, v2, v1, v8, v3}, Lcom/android/server/wifi/WifiLastResortWatchdog;->noteConnectionFailureAndTriggerIfNeeded(Ljava/lang/String;Ljava/lang/String;IZ)Z

    .line 6591
    :cond_227
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, v7, v8}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mhandleNetworkDisconnect(Lcom/android/server/wifi/ClientModeImpl;ZI)V

    .line 6593
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmDisconnectedState(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/wifi/x/com/android/internal/util/State;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/wifi/x/com/android/internal/util/IState;)V

    goto/16 :goto_5d8

    .line 6731
    :sswitch_237
    iget v0, p1, Landroid/os/Message;->arg2:I

    .line 6734
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmTargetWifiConfiguration(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v1

    if-eqz v1, :cond_2ef

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmTargetWifiConfiguration(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v1

    iget v1, v1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    if-ne v1, v0, :cond_2ef

    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmTargetWifiConfiguration(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    iget-object v0, v0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    if-eqz v0, :cond_2ef

    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmTargetWifiConfiguration(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    iget-object v0, v0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    .line 6738
    invoke-virtual {v0}, Landroid/net/wifi/WifiEnterpriseConfig;->isAuthenticationSimBased()Z

    move-result v0

    if-eqz v0, :cond_2ef

    .line 6740
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiCarrierInfoManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiCarrierInfoManager;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmTargetWifiConfiguration(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v1

    .line 6741
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getSimIdentity(Landroid/net/wifi/WifiConfiguration;)Landroid/util/Pair;

    move-result-object v0

    if-eqz v0, :cond_2e4

    .line 6742
    iget-object v1, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    if-eqz v1, :cond_2e4

    .line 6743
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetTag(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "SUP_REQUEST_IDENTITY: identityPair=["

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6744
    iget-object v3, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    .line 6747
    iget-object v4, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    const/4 v5, 0x7

    if-lt v3, v5, :cond_2a0

    .line 6746
    check-cast v4, Ljava/lang/String;

    .line 6745
    invoke-virtual {v4, v7, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    const-string v4, "****"

    invoke-virtual {v3, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_2a3

    .line 6747
    :cond_2a0
    move-object v3, v4

    check-cast v3, Ljava/lang/String;

    :goto_2a3
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 6748
    iget-object v3, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_2ba

    iget-object v3, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    goto :goto_2bc

    .line 6749
    :cond_2ba
    const-string v3, "<NONE>"

    :goto_2bc
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 6743
    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 6750
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiNative;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v1, v2, v3, v0}, Lcom/android/server/wifi/WifiNative;->simIdentityResponse(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    goto/16 :goto_5d8

    .line 6754
    :cond_2e4
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetTag(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Unable to retrieve identity from Telephony"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 6760
    :cond_2ef
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    .line 6761
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmTargetWifiConfiguration(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v1

    if-eqz v1, :cond_337

    if-eqz v0, :cond_337

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmTargetWifiConfiguration(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v1

    iget-object v1, v1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    if-eqz v1, :cond_337

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmTargetWifiConfiguration(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v1

    iget-object v1, v1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "\""

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 6763
    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_337

    .line 6764
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiConfigManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiConfigManager;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmTargetWifiConfiguration(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v1

    iget v1, v1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v0, v1, v5}, Lcom/android/server/wifi/WifiConfigManager;->updateNetworkSelectionStatus(II)Z

    .line 6769
    :cond_337
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const/16 v1, 0x14

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessageAtFrontOfQueue(II)V
    invoke-static {v0, v3, v1}, Lcom/android/server/wifi/ClientModeImpl;->access$1900(Lcom/android/server/wifi/ClientModeImpl;II)V

    goto/16 :goto_5d8

    .line 6597
    :sswitch_340
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/server/wifi/AuthenticationFailureEventInfo;

    .line 6599
    iget-object v1, v0, Lcom/android/server/wifi/AuthenticationFailureEventInfo;->ssid:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    .line 6600
    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetConnectingSsidInternal(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v2

    .line 6599
    invoke-static {v1, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    .line 6604
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    if-nez v1, :cond_35b

    .line 6601
    const-string v0, "Authentication failure event received on not target network"

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->logw(Ljava/lang/String;)V
    invoke-static {v2, v0}, Lcom/android/server/wifi/ClientModeImpl;->access$1800(Lcom/android/server/wifi/ClientModeImpl;Ljava/lang/String;)V

    goto/16 :goto_5d8

    .line 6604
    :cond_35b
    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mstopIpClient(Lcom/android/server/wifi/ClientModeImpl;)V

    .line 6605
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiDiagnostics(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiDiagnostics;

    move-result-object v1

    invoke-virtual {v1, v6}, Lcom/android/server/wifi/WifiDiagnostics;->triggerBugReportDataCapture(I)V

    .line 6609
    iget v1, v0, Lcom/android/server/wifi/AuthenticationFailureEventInfo;->reasonCode:I

    .line 6610
    iget v2, v0, Lcom/android/server/wifi/AuthenticationFailureEventInfo;->errorCode:I

    .line 6611
    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v9, "L2ConnectingState: Authentication failure  reason="

    invoke-direct {v4, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, " error="

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/android/server/wifi/ClientModeImpl;->log(Ljava/lang/String;)V

    .line 6613
    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiConfigManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiConfigManager;

    move-result-object v3

    iget-object v4, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v4}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmTargetNetworkId(Lcom/android/server/wifi/ClientModeImpl;)I

    move-result v4

    .line 6614
    invoke-virtual {v3, v4}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object v3

    .line 6616
    iget-object v4, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v4}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmTargetNetworkId(Lcom/android/server/wifi/ClientModeImpl;)I

    move-result v9

    invoke-static {v4, v9, v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$misPermanentWrongPasswordFailure(Lcom/android/server/wifi/ClientModeImpl;II)Z

    move-result v4

    const/4 v9, 0x3

    if-eqz v4, :cond_3df

    .line 6621
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmTargetBssid(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Lcom/android/server/wifi/ClientModeImpl;->isRequestedForLocalOnly(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3ba

    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    .line 6622
    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$misLocalOnly(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v0

    if-eqz v0, :cond_3b8

    goto :goto_3ba

    :cond_3b8
    move v0, v7

    goto :goto_3bb

    :cond_3ba
    :goto_3ba
    move v0, v8

    .line 6623
    :goto_3bb
    iget-object v4, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v4}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$misPrimary(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v4

    if-eqz v4, :cond_3c9

    if-nez v0, :cond_3c7

    move v0, v8

    goto :goto_3cf

    :cond_3c7
    move v0, v7

    goto :goto_3cf

    .line 6624
    :cond_3c9
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$misSecondaryInternet(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v0

    :goto_3cf
    if-eqz v3, :cond_3dc

    if-eqz v0, :cond_3dc

    .line 6626
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWrongPasswordNotifier(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WrongPasswordNotifier;

    move-result-object v0

    invoke-virtual {v0, v3}, Lcom/android/server/wifi/WrongPasswordNotifier;->onWrongPasswordError(Landroid/net/wifi/WifiConfiguration;)V

    :cond_3dc
    const/16 v0, 0x8

    goto :goto_43f

    :cond_3df
    if-ne v1, v9, :cond_43e

    .line 6629
    iget-object v4, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget-object v0, v0, Lcom/android/server/wifi/AuthenticationFailureEventInfo;->bssid:Landroid/net/MacAddress;

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "error="

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v4, v3, v5, v0, v10}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mlogEventIfManagedNetwork(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/wifi/WifiConfiguration;ILandroid/net/MacAddress;Ljava/lang/String;)V

    if-eqz v3, :cond_420

    .line 6632
    iget-object v0, v3, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    if-eqz v0, :cond_420

    .line 6633
    invoke-virtual {v0}, Landroid/net/wifi/WifiEnterpriseConfig;->isAuthenticationSimBased()Z

    move-result v0

    if-eqz v0, :cond_420

    .line 6635
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmEapFailureNotifier(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/EapFailureNotifier;

    move-result-object v0

    iget-object v4, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    .line 6637
    invoke-static {v4}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$misPrimary(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v4

    .line 6636
    invoke-virtual {v0, v2, v3, v4}, Lcom/android/server/wifi/EapFailureNotifier;->onEapFailure(ILandroid/net/wifi/WifiConfiguration;Z)Lcom/android/server/wifi/WifiBlocklistMonitor$CarrierSpecificEapFailureConfig;

    move-result-object v0

    if-eqz v0, :cond_420

    .line 6641
    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiBlocklistMonitor(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiBlocklistMonitor;

    move-result-object v3

    invoke-virtual {v3, v0}, Lcom/android/server/wifi/WifiBlocklistMonitor;->loadCarrierConfigsForDisableReasonInfos(Lcom/android/server/wifi/WifiBlocklistMonitor$CarrierSpecificEapFailureConfig;)V

    const/16 v0, 0xa

    goto :goto_421

    :cond_420
    move v0, v6

    .line 6645
    :goto_421
    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmTargetNetworkId(Lcom/android/server/wifi/ClientModeImpl;)I

    move-result v4

    invoke-static {v3, v4, v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mhandleEapAuthFailure(Lcom/android/server/wifi/ClientModeImpl;II)V

    const/16 v3, 0x407

    if-ne v2, v3, :cond_430

    const/16 v0, 0x9

    .line 6650
    :cond_430
    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmCurrentConnectionReportedCertificateExpired(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v3

    if-eqz v3, :cond_43f

    if-gtz v2, :cond_43f

    const v2, 0x8000

    goto :goto_43f

    :cond_43e
    move v0, v6

    .line 6654
    :cond_43f
    :goto_43f
    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiConfigManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiConfigManager;

    move-result-object v3

    iget-object v4, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v4}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmTargetNetworkId(Lcom/android/server/wifi/ClientModeImpl;)I

    move-result v4

    invoke-virtual {v3, v4, v0}, Lcom/android/server/wifi/WifiConfigManager;->updateNetworkSelectionStatus(II)Z

    .line 6656
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiConfigManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiConfigManager;

    move-result-object v0

    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmTargetNetworkId(Lcom/android/server/wifi/ClientModeImpl;)I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/android/server/wifi/WifiConfigManager;->clearRecentFailureReason(I)V

    if-eqz v1, :cond_46d

    if-eq v1, v8, :cond_46b

    if-eq v1, v6, :cond_469

    if-eq v1, v9, :cond_467

    move v0, v7

    goto :goto_46e

    :cond_467
    const/4 v0, 0x4

    goto :goto_46e

    :cond_469
    move v0, v9

    goto :goto_46e

    :cond_46b
    move v0, v6

    goto :goto_46e

    :cond_46d
    move v0, v8

    .line 6682
    :goto_46e
    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3, v9, v8, v0, v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mreportConnectionAttemptEnd(Lcom/android/server/wifi/ClientModeImpl;IIII)V

    if-eq v1, v6, :cond_49f

    if-eq v1, v9, :cond_49f

    .line 6688
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiLastResortWatchdog(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiLastResortWatchdog;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    .line 6689
    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetConnectingSsidInternal(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v1

    .line 6690
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmLastBssid(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    if-nez v2, :cond_492

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmTargetBssid(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v2

    goto :goto_496

    :cond_492
    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmLastBssid(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v2

    :goto_496
    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    .line 6692
    invoke-virtual {v3}, Lcom/android/server/wifi/ClientModeImpl;->isConnected()Z

    move-result v3

    .line 6688
    invoke-virtual {v0, v1, v2, v6, v3}, Lcom/android/server/wifi/WifiLastResortWatchdog;->noteConnectionFailureAndTriggerIfNeeded(Ljava/lang/String;Ljava/lang/String;IZ)Z

    .line 6694
    :cond_49f
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, v7, v8}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mhandleNetworkDisconnect(Lcom/android/server/wifi/ClientModeImpl;ZI)V

    .line 6696
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmDisconnectedState(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/wifi/x/com/android/internal/util/State;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/wifi/x/com/android/internal/util/IState;)V

    goto/16 :goto_5d8

    .line 6700
    :sswitch_4af
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/server/wifi/StateChangeResult;

    .line 6701
    iget-object v1, v0, Lcom/android/server/wifi/StateChangeResult;->state:Landroid/net/wifi/SupplicantState;

    invoke-static {v1}, Landroid/net/wifi/SupplicantState;->isConnecting(Landroid/net/wifi/SupplicantState;)Z

    move-result v1

    if-eqz v1, :cond_545

    .line 6702
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiConfigManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiConfigManager;

    move-result-object v1

    iget v2, v0, Lcom/android/server/wifi/StateChangeResult;->networkId:I

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object v1

    .line 6706
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/android/server/wifi/ExtendedWifiInfo;->setFQDN(Ljava/lang/String;)V

    .line 6707
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v2

    invoke-virtual {v2, v3}, Lcom/android/server/wifi/ExtendedWifiInfo;->setPasspointUniqueId(Ljava/lang/String;)V

    .line 6708
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v2

    invoke-virtual {v2, v7}, Lcom/android/server/wifi/ExtendedWifiInfo;->setOsuAp(Z)V

    .line 6709
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v2

    invoke-virtual {v2, v3}, Lcom/android/server/wifi/ExtendedWifiInfo;->setProviderFriendlyName(Ljava/lang/String;)V

    if-eqz v1, :cond_540

    .line 6710
    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result v2

    if-nez v2, :cond_4f8

    iget-boolean v2, v1, Landroid/net/wifi/WifiConfiguration;->osu:Z

    if-eqz v2, :cond_540

    .line 6711
    :cond_4f8
    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result v2

    .line 6715
    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    if-eqz v2, :cond_517

    .line 6712
    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v2

    iget-object v3, v1, Landroid/net/wifi/WifiConfiguration;->FQDN:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/android/server/wifi/ExtendedWifiInfo;->setFQDN(Ljava/lang/String;)V

    .line 6713
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v2

    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration;->getPasspointUniqueId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/server/wifi/ExtendedWifiInfo;->setPasspointUniqueId(Ljava/lang/String;)V

    goto :goto_51e

    .line 6715
    :cond_517
    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v2

    invoke-virtual {v2, v8}, Lcom/android/server/wifi/ExtendedWifiInfo;->setOsuAp(Z)V

    .line 6717
    :goto_51e
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v2

    iget-object v3, v1, Landroid/net/wifi/WifiConfiguration;->providerFriendlyName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/android/server/wifi/ExtendedWifiInfo;->setProviderFriendlyName(Ljava/lang/String;)V

    .line 6718
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v3

    .line 6720
    invoke-virtual {v3}, Landroid/net/wifi/WifiInfo;->getCurrentSecurityType()I

    move-result v3

    .line 6719
    invoke-virtual {v1, v3}, Landroid/net/wifi/WifiConfiguration;->getNetworkKeyFromSecurityType(I)Ljava/lang/String;

    move-result-object v1

    .line 6718
    invoke-virtual {v2, v1}, Lcom/android/server/wifi/ExtendedWifiInfo;->setNetworkKey(Ljava/lang/String;)V

    .line 6722
    :cond_540
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mupdateCurrentConnectionInfo(Lcom/android/server/wifi/ClientModeImpl;)V

    .line 6724
    :cond_545
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget-object v0, v0, Lcom/android/server/wifi/StateChangeResult;->state:Landroid/net/wifi/SupplicantState;

    .line 6725
    invoke-static {v0}, Landroid/net/wifi/WifiInfo;->getDetailedStateOf(Landroid/net/wifi/SupplicantState;)Landroid/net/NetworkInfo$DetailedState;

    move-result-object v0

    .line 6724
    invoke-static {v1, v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$msendNetworkChangeBroadcast(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/NetworkInfo$DetailedState;)V

    goto/16 :goto_5d9

    .line 6793
    :sswitch_552
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/server/wifi/NetworkConnectionEventInfo;

    .line 6795
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetConnectingSsidInternal(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v1

    .line 6796
    iget-object v0, v0, Lcom/android/server/wifi/NetworkConnectionEventInfo;->wifiSsid:Landroid/net/wifi/WifiSsid;

    invoke-virtual {v0}, Landroid/net/wifi/WifiSsid;->toString()Ljava/lang/String;

    move-result-object v0

    if-eqz v1, :cond_5d9

    .line 6798
    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5d9

    .line 6801
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Connecting to ssid="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", but got NETWORK_CONNECTION_EVENT for ssid="

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", ignoring"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5d8

    .line 6775
    :sswitch_589
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmConnectingWatchdogCount(Lcom/android/server/wifi/ClientModeImpl;)I

    move-result v0

    iget v2, p1, Landroid/os/Message;->arg1:I

    if-ne v0, v2, :cond_5d8

    .line 6776
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v0

    if-eqz v0, :cond_5a2

    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const-string v2, "Connecting watchdog! -> disconnect"

    invoke-virtual {v0, v2}, Lcom/android/server/wifi/ClientModeImpl;->log(Ljava/lang/String;)V

    .line 6777
    :cond_5a2
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const/16 v2, 0xd

    invoke-static {v0, v2, v8, v7, v7}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mreportConnectionAttemptEnd(Lcom/android/server/wifi/ClientModeImpl;IIII)V

    .line 6781
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const/16 v2, 0x2713

    invoke-static {v0, v7, v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mhandleNetworkDisconnect(Lcom/android/server/wifi/ClientModeImpl;ZI)V

    .line 6783
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmDisconnectedState(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/wifi/x/com/android/internal/util/State;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/wifi/x/com/android/internal/util/IState;)V

    .line 6784
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_5d8

    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmTargetWifiConfiguration(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-eqz v0, :cond_5d8

    .line 6785
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiConfigManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiConfigManager;

    move-result-object v0

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmTargetWifiConfiguration(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v2

    iget v2, v2, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v0, v2, v1}, Lcom/android/server/wifi/WifiConfigManager;->setRecentFailureAssociationStatus(II)V

    :cond_5d8
    :goto_5d8
    move v7, v8

    :cond_5d9
    :goto_5d9
    if-ne v7, v8, :cond_5e0

    .line 6836
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectingState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, p1, p0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mlogStateAndMessage(Lcom/android/server/wifi/ClientModeImpl;Landroid/os/Message;Lcom/android/wifi/x/com/android/internal/util/State;)V

    :cond_5e0
    return v7

    nop

    :sswitch_data_5e2
    .sparse-switch
        0x20060 -> :sswitch_589
        0x24003 -> :sswitch_552
        0x24006 -> :sswitch_4af
        0x24007 -> :sswitch_340
        0x2400f -> :sswitch_237
        0x2402b -> :sswitch_16e
        0x2402f -> :sswitch_5d
        0x24049 -> :sswitch_14
    .end sparse-switch
.end method
