.class Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;
.super Ljava/lang/Object;
.source "ClientModeImpl.java"

# interfaces
.implements Lcom/android/server/wifi/WifiNetworkAgent$Callback;


# instance fields
.field private mLastNetworkStatus:I

.field final synthetic this$0:Lcom/android/server/wifi/ClientModeImpl;


# direct methods
.method public static synthetic $r8$lambda$roBNGYIprzJtNr5LH657gsHGmhQ(Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;[I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;->lambda$onSignalStrengthThresholdsUpdated$0([I)V

    return-void
.end method

.method private constructor <init>(Lcom/android/server/wifi/ClientModeImpl;)V
    .registers 2

    .line 5815
    iput-object p1, p0, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, -0x1

    .line 5816
    iput p1, p0, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;->mLastNetworkStatus:I

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/ClientModeImpl;Lcom/android/server/wifi/ClientModeImpl-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;-><init>(Lcom/android/server/wifi/ClientModeImpl;)V

    return-void
.end method

.method private isThisCallbackActive()Z
    .registers 2

    .line 5819
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget-object v0, v0, Lcom/android/server/wifi/ClientModeImpl;->mNetworkAgent:Lcom/android/server/wifi/WifiNetworkAgent;

    if-eqz v0, :cond_e

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiNetworkAgent;->getCallback()Lcom/android/server/wifi/WifiNetworkAgent$Callback;

    move-result-object v0

    if-ne v0, p0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method private synthetic lambda$onSignalStrengthThresholdsUpdated$0([I)V
    .registers 2

    .line 5914
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {p0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmRssiMonitor(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/RssiMonitor;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/RssiMonitor;->updateAppThresholdsAndStartMonitor([I)V

    return-void
.end method


# virtual methods
.method public onAddKeepalivePacketFilter(ILandroid/net/KeepalivePacketData;)V
    .registers 5

    .line 5895
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;->isThisCallbackActive()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 5896
    :cond_7
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const v0, 0x200d1

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1, p2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(IIILjava/lang/Object;)V

    return-void
.end method

.method public onAutomaticReconnectDisabled()V
    .registers 2

    .line 5920
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;->isThisCallbackActive()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 5921
    :cond_7
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const/4 v0, 0x2

    invoke-static {p0, v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$munwantedNetwork(Lcom/android/server/wifi/ClientModeImpl;I)V

    return-void
.end method

.method public onDscpPolicyStatusUpdated(II)V
    .registers 3

    .line 5926
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {p0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmQosPolicyRequestHandler(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/QosPolicyRequestHandler;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/QosPolicyRequestHandler;->setQosPolicyStatus(II)V

    return-void
.end method

.method public onNetworkUnwanted()V
    .registers 4

    .line 5825
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;->isThisCallbackActive()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 5826
    :cond_7
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 5827
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "WifiNetworkAgent -> Wifi unwanted score "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/wifi/WifiInfo;->getScore()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->logd(Ljava/lang/String;)V

    .line 5829
    :cond_2c
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$munwantedNetwork(Lcom/android/server/wifi/ClientModeImpl;I)V

    return-void
.end method

.method public onRemoveKeepalivePacketFilter(I)V
    .registers 3

    .line 5902
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;->isThisCallbackActive()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 5903
    :cond_7
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const v0, 0x200d2

    invoke-virtual {p0, v0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(II)V

    return-void
.end method

.method public onSaveAcceptUnvalidated(Z)V
    .registers 3

    .line 5875
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;->isThisCallbackActive()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 5876
    :cond_7
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const v0, 0x20099

    invoke-virtual {p0, v0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(II)V

    return-void
.end method

.method public onSignalStrengthThresholdsUpdated([I)V
    .registers 4

    .line 5908
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;->isThisCallbackActive()Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_f

    .line 5910
    :cond_7
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$misPrimary(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v0

    if-nez v0, :cond_10

    :goto_f
    return-void

    .line 5913
    :cond_10
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiThreadRunner(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiThreadRunner;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;[I)V

    const-string p0, "WifiClientModeImpl#onSignalStrengthThresholdsUpdated"

    invoke-virtual {v0, v1, p0}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    return-void
.end method

.method public onStartSocketKeepalive(ILjava/time/Duration;Landroid/net/KeepalivePacketData;)V
    .registers 6

    .line 5882
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;->isThisCallbackActive()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 5883
    :cond_7
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    .line 5884
    invoke-virtual {p2}, Ljava/time/Duration;->getSeconds()J

    move-result-wide v0

    long-to-int p2, v0

    const v0, 0x200a0

    .line 5883
    invoke-virtual {p0, v0, p1, p2, p3}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(IIILjava/lang/Object;)V

    return-void
.end method

.method public onStopSocketKeepalive(I)V
    .registers 3

    .line 5889
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;->isThisCallbackActive()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 5890
    :cond_7
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const v0, 0x200a1

    invoke-virtual {p0, v0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(II)V

    return-void
.end method

.method public onValidationStatus(ILandroid/net/Uri;)V
    .registers 14

    .line 5834
    invoke-direct {p0}, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;->isThisCallbackActive()Z

    move-result v0

    if-nez v0, :cond_8

    goto/16 :goto_115

    .line 5835
    :cond_8
    iget v0, p0, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;->mLastNetworkStatus:I

    if-ne p1, v0, :cond_e

    goto/16 :goto_115

    .line 5837
    :cond_e
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmClock(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/Clock;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v6

    .line 5838
    iput p1, p0, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;->mLastNetworkStatus:I

    const/4 v0, 0x2

    const/4 v10, 0x1

    if-ne p1, v0, :cond_49

    .line 5840
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v0

    if-eqz v0, :cond_43

    .line 5841
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "WifiNetworkAgent -> Wifi networkStatus invalid, score="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v2

    .line 5842
    invoke-virtual {v2}, Landroid/net/wifi/WifiInfo;->getScore()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 5841
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->logd(Ljava/lang/String;)V

    .line 5844
    :cond_43
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, v10}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$munwantedNetwork(Lcom/android/server/wifi/ClientModeImpl;I)V

    goto :goto_86

    :cond_49
    if-ne p1, v10, :cond_86

    .line 5846
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v0

    if-eqz v0, :cond_70

    .line 5847
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "WifiNetworkAgent -> Wifi networkStatus valid, score= "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v2

    .line 5848
    invoke-virtual {v2}, Landroid/net/wifi/WifiInfo;->getScore()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 5847
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->logd(Ljava/lang/String;)V

    .line 5850
    :cond_70
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xe

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/WifiMetrics;->logStaEvent(Ljava/lang/String;I)V

    .line 5851
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, p1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mdoNetworkStatus(Lcom/android/server/wifi/ClientModeImpl;I)V

    :cond_86
    :goto_86
    if-eqz p2, :cond_9a

    .line 5854
    invoke-virtual {p2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_9a

    .line 5855
    invoke-virtual {p2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_9a

    move v8, v10

    goto :goto_9c

    :cond_9a
    const/4 v0, 0x0

    move v8, v0

    :goto_9c
    if-eqz v8, :cond_e4

    .line 5857
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetTag(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Captive Portal detected, status="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", redirectUri="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 5859
    iget-object p2, p0, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {p2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiConfigManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiConfigManager;

    move-result-object p2

    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getNetworkId()I

    move-result v0

    invoke-virtual {p2, v0}, Lcom/android/server/wifi/WifiConfigManager;->noteCaptivePortalDetected(I)V

    .line 5860
    iget-object p2, p0, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {p2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmCmiMonitor(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ClientModeImplMonitor;

    move-result-object p2

    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmClientModeManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/android/server/wifi/ClientModeImplMonitor;->onCaptivePortalDetected(Lcom/android/server/wifi/ConcreteClientModeManager;)V

    .line 5861
    iget-object p2, p0, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {p2, v10}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmCurrentConnectionDetectedCaptivePortal(Lcom/android/server/wifi/ClientModeImpl;Z)V

    .line 5864
    :cond_e4
    iget-object p2, p0, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {p2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object v1

    iget-object p2, p0, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {p2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v2

    iget-object p2, p0, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {p2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmL3ConnectedStateTimestamp(Lcom/android/server/wifi/ClientModeImpl;)J

    move-result-wide v4

    iget-object p2, p0, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {p2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object p2

    .line 5866
    invoke-virtual {p2}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v9

    move v3, p1

    .line 5864
    invoke-virtual/range {v1 .. v9}, Lcom/android/server/wifi/WifiMetrics;->setLastValidationInfo(Ljava/lang/String;IJJZI)V

    if-ne v3, v10, :cond_115

    .line 5869
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {p1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object p1

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {p0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0, v3}, Lcom/android/server/wifi/WifiMetrics;->reportWifiValidationResult(Ljava/lang/String;I)V

    :cond_115
    :goto_115
    return-void
.end method
