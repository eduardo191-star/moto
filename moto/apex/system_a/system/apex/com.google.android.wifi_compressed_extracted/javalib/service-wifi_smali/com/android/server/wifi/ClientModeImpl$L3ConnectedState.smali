.class Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;
.super Lcom/android/server/wifi/RunnerState;
.source "ClientModeImpl.java"


# instance fields
.field private final mPreEvaluationResultCallback:Lcom/android/server/wifi/NetworkPreEvaluationManager$PreEvaluationResultCallback;

.field final synthetic this$0:Lcom/android/server/wifi/ClientModeImpl;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/ClientModeImpl;I)V
    .registers 3

    .line 7763
    iput-object p1, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    .line 7764
    invoke-static {p1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiInjector;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getWifiHandlerLocalLog()Lcom/android/wifi/x/android/util/LocalLog;

    move-result-object p1

    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/RunnerState;-><init>(ILcom/android/wifi/x/android/util/LocalLog;)V

    .line 7739
    new-instance p1, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState$1;

    invoke-direct {p1, p0}, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState$1;-><init>(Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;)V

    iput-object p1, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->mPreEvaluationResultCallback:Lcom/android/server/wifi/NetworkPreEvaluationManager$PreEvaluationResultCallback;

    return-void
.end method


# virtual methods
.method public enterImpl()V
    .registers 6

    .line 7769
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 7770
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Enter ConnectedState mScreenOn="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmScreenOn(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->log(Ljava/lang/String;)V

    .line 7772
    :cond_21
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmClock(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/Clock;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmL3ConnectedStateTimestamp(Lcom/android/server/wifi/ClientModeImpl;J)V

    .line 7773
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {v0, v1, v1, v2, v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mreportConnectionAttemptEnd(Lcom/android/server/wifi/ClientModeImpl;IIII)V

    .line 7777
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiConnectivityManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiConnectivityManager;

    move-result-object v0

    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmClientModeManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object v3

    invoke-virtual {v0, v3, v1}, Lcom/android/server/wifi/WifiConnectivityManager;->handleConnectionStateChanged(Lcom/android/server/wifi/ConcreteClientModeManager;I)V

    .line 7780
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-virtual {v0}, Lcom/android/server/wifi/ClientModeImpl;->registerConnected()V

    .line 7781
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const/4 v3, 0x0

    invoke-static {v0, v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmTargetWifiConfiguration(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/wifi/WifiConfiguration;)V

    .line 7782
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiScoreReport(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiScoreReport;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiScoreReport;->reset()V

    .line 7783
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const/4 v3, -0x1

    invoke-static {v0, v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmLastSignalLevel(Lcom/android/server/wifi/ClientModeImpl;I)V

    .line 7786
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmIsAutoRoaming(Lcom/android/server/wifi/ClientModeImpl;Z)V

    .line 7788
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmTargetNetworkId(Lcom/android/server/wifi/ClientModeImpl;I)V

    .line 7789
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiLastResortWatchdog(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiLastResortWatchdog;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiLastResortWatchdog;->connectedStateTransition(Z)V

    .line 7790
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiStateTracker(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiStateTracker;

    move-result-object v0

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x3

    invoke-virtual {v0, v2, v3}, Lcom/android/server/wifi/WifiStateTracker;->updateState(Ljava/lang/String;I)V

    .line 7792
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiLockManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiLockManager;

    move-result-object v0

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmClientModeManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Lcom/android/server/wifi/WifiLockManager;->updateWifiClientConnected(Lcom/android/server/wifi/ClientModeManager;Z)V

    .line 7793
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetConnectedWifiConfigurationInternal(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    .line 7794
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiScoreReport(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiScoreReport;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget-object v3, v3, Lcom/android/server/wifi/ClientModeImpl;->mNetworkAgent:Lcom/android/server/wifi/WifiNetworkAgent;

    .line 7795
    invoke-virtual {v3}, Landroid/net/NetworkAgent;->getNetwork()Landroid/net/Network;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/Network;->getNetId()I

    move-result v3

    iget-object v4, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-virtual {v4, v0}, Lcom/android/server/wifi/ClientModeImpl;->isRecentlySelectedByTheUser(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v4

    .line 7794
    invoke-virtual {v2, v3, v4}, Lcom/android/server/wifi/WifiScoreReport;->startConnectedNetworkScorer(IZ)Z

    .line 7803
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiScoreCard(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiScoreCard;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/server/wifi/WifiScoreCard;->noteIpConfiguration(Lcom/android/server/wifi/ExtendedWifiInfo;)V

    .line 7806
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/android/server/wifi/WifiMetrics;->noteFirstL3ConnectionAfterBoot(Z)V

    .line 7807
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mupdateCurrentConnectionInfo(Lcom/android/server/wifi/ClientModeImpl;)V

    .line 7808
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$msendConnectedState(Lcom/android/server/wifi/ClientModeImpl;)V

    .line 7810
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2, v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetClientRoleForMetrics(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/wifi/WifiConfiguration;)I

    move-result v0

    const/4 v2, 0x5

    if-eq v0, v2, :cond_12f

    .line 7812
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$misPrimary(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v0

    if-eqz v0, :cond_104

    .line 7813
    invoke-virtual {p0}, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->registerConnectivityDiagnosticsCallbackIfNeeded()V

    .line 7814
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiInjector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getWifiRoamingModeManager()Lcom/android/server/wifi/b2b/WifiRoamingModeManager;

    move-result-object v0

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v3

    .line 7815
    invoke-virtual {v3}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v3

    .line 7814
    invoke-virtual {v0, v2, v3}, Lcom/android/server/wifi/b2b/WifiRoamingModeManager;->applyWifiRoamingMode(Ljava/lang/String;Ljava/lang/String;)V

    .line 7817
    :cond_104
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v0

    if-eqz v0, :cond_12f

    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiInjector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getWifiVoipDetector()Lcom/android/server/wifi/WifiVoipDetector;

    move-result-object v0

    if-eqz v0, :cond_12f

    .line 7818
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiInjector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getWifiVoipDetector()Lcom/android/server/wifi/WifiVoipDetector;

    move-result-object v0

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    .line 7819
    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$misPrimary(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v2

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {p0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object p0

    .line 7818
    invoke-virtual {v0, v1, v2, p0}, Lcom/android/server/wifi/WifiVoipDetector;->notifyWifiConnected(ZZLjava/lang/String;)V

    :cond_12f
    return-void
.end method

.method public exitImpl()V
    .registers 4

    .line 8097
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const-string v1, "ClientModeImpl: Leaving Connected state"

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->logd(Ljava/lang/String;)V

    .line 8098
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiConnectivityManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiConnectivityManager;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmClientModeManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object v1

    const/4 v2, 0x3

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/WifiConnectivityManager;->handleConnectionStateChanged(Lcom/android/server/wifi/ConcreteClientModeManager;I)V

    .line 8102
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiLastResortWatchdog(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiLastResortWatchdog;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiLastResortWatchdog;->connectedStateTransition(Z)V

    .line 8104
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v0

    if-eqz v0, :cond_4c

    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiInjector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getWifiVoipDetector()Lcom/android/server/wifi/WifiVoipDetector;

    move-result-object v0

    if-eqz v0, :cond_4c

    .line 8105
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiInjector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getWifiVoipDetector()Lcom/android/server/wifi/WifiVoipDetector;

    move-result-object v0

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    .line 8106
    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$misPrimary(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v2

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {p0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object p0

    .line 8105
    invoke-virtual {v0, v1, v2, p0}, Lcom/android/server/wifi/WifiVoipDetector;->notifyWifiConnected(ZZLjava/lang/String;)V

    :cond_4c
    return-void
.end method

.method public getMessageLogRec(I)Ljava/lang/String;
    .registers 5

    .line 7852
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-class v1, Lcom/android/server/wifi/ClientModeImpl;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class v2, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;

    .line 7853
    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->getWhatToString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public processMessageImpl(Landroid/os/Message;)Z
    .registers 13

    .line 7860
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x3

    const v2, 0x20049

    const/4 v3, 0x5

    const/4 v4, 0x0

    const/4 v5, 0x1

    sparse-switch v0, :sswitch_data_4c0

    goto/16 :goto_4b8

    .line 8004
    :sswitch_e
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/server/wifi/DisconnectEventInfo;

    .line 8005
    iget v1, v0, Lcom/android/server/wifi/DisconnectEventInfo;->reasonCode:I

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->unexpectedDisconnectedReason(I)Z

    move-result v1

    if-eqz v1, :cond_23

    .line 8006
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiDiagnostics(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiDiagnostics;

    move-result-object v1

    invoke-virtual {v1, v3}, Lcom/android/server/wifi/WifiDiagnostics;->triggerBugReportDataCapture(I)V

    .line 8010
    :cond_23
    iget-boolean v1, v0, Lcom/android/server/wifi/DisconnectEventInfo;->locallyGenerated:Z

    if-nez v1, :cond_5d

    .line 8012
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiScoreCard(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiScoreCard;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v2

    iget v3, v0, Lcom/android/server/wifi/DisconnectEventInfo;->reasonCode:I

    invoke-virtual {v1, v2, v3}, Lcom/android/server/wifi/WifiScoreCard;->noteNonlocalDisconnect(Ljava/lang/String;I)V

    .line 8013
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v1

    .line 8014
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiBlocklistMonitor(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiBlocklistMonitor;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;

    move-result-object v3

    iget-object v6, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    .line 8015
    invoke-virtual {v6}, Lcom/android/server/wifi/ClientModeImpl;->getConnectedWifiConfiguration()Landroid/net/wifi/WifiConfiguration;

    move-result-object v6

    const/16 v7, 0x8

    .line 8014
    invoke-virtual {v2, v3, v6, v7, v1}, Lcom/android/server/wifi/WifiBlocklistMonitor;->handleBssidConnectionFailure(Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;II)Z

    .line 8018
    :cond_5d
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetConnectedWifiConfigurationInternal(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v1

    .line 8020
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v2

    if-eqz v2, :cond_cb

    .line 8021
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v6, "NETWORK_DISCONNECTION_EVENT in connected state BSSID="

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v6}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v6

    .line 8022
    invoke-virtual {v6}, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " RSSI="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v6}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v6

    .line 8023
    invoke-virtual {v6}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " freq="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v6}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v6

    .line 8024
    invoke-virtual {v6}, Landroid/net/wifi/WifiInfo;->getFrequency()I

    move-result v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " reason="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v0, Lcom/android/server/wifi/DisconnectEventInfo;->reasonCode:I

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " Network Selection Status="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez v1, :cond_b9

    .line 8026
    const-string v1, "Unavailable"

    goto :goto_c1

    .line 8027
    :cond_b9
    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getNetworkStatusString()Ljava/lang/String;

    move-result-object v1

    :goto_c1
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 8021
    invoke-virtual {v2, v1}, Lcom/android/server/wifi/ClientModeImpl;->log(Ljava/lang/String;)V

    .line 8029
    :cond_cb
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget v0, v0, Lcom/android/server/wifi/DisconnectEventInfo;->reasonCode:I

    invoke-static {v1, v4, v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mhandleNetworkDisconnect(Lcom/android/server/wifi/ClientModeImpl;ZI)V

    .line 8030
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmDisconnectedState(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/wifi/x/com/android/internal/util/State;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/wifi/x/com/android/internal/util/IState;)V

    goto/16 :goto_4ad

    .line 7997
    :sswitch_dd
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, v4}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmPreEvaluationActive(Lcom/android/server/wifi/ClientModeImpl;Z)V

    .line 7998
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-virtual {v0}, Lcom/android/server/wifi/ClientModeImpl;->updateCapabilities()V

    .line 7999
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const/16 v1, 0x272b

    invoke-static {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmFrameworkDisconnectReasonOverride(Lcom/android/server/wifi/ClientModeImpl;I)V

    .line 8001
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const/16 v1, 0x16

    invoke-virtual {v0, v2, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(II)V

    goto/16 :goto_4ad

    .line 7993
    :sswitch_f7
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, v4}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmPreEvaluationActive(Lcom/android/server/wifi/ClientModeImpl;Z)V

    .line 7994
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-virtual {v0}, Lcom/android/server/wifi/ClientModeImpl;->updateCapabilities()V

    goto/16 :goto_4ad

    .line 7988
    :sswitch_103
    iget v0, p1, Landroid/os/Message;->arg1:I

    if-eqz v0, :cond_108

    move v4, v5

    .line 7989
    :cond_108
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiConfigManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiConfigManager;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmLastNetworkId(Lcom/android/server/wifi/ClientModeImpl;)I

    move-result v1

    invoke-virtual {v0, v1, v4}, Lcom/android/server/wifi/WifiConfigManager;->setNetworkNoInternetAccessExpected(IZ)Z

    goto/16 :goto_4ad

    .line 7951
    :sswitch_119
    iget v0, p1, Landroid/os/Message;->arg1:I

    if-ne v0, v5, :cond_4ad

    .line 7953
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiDiagnostics(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiDiagnostics;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmClientModeManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object v1

    invoke-virtual {v0, v5, v1}, Lcom/android/server/wifi/WifiDiagnostics;->reportConnectionEvent(BLcom/android/server/wifi/ClientModeManager;)V

    .line 7955
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiScoreCard(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiScoreCard;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiScoreCard;->noteValidationSuccess(Lcom/android/server/wifi/ExtendedWifiInfo;)V

    .line 7956
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiBlocklistMonitor(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiBlocklistMonitor;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmLastBssid(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v2

    .line 7957
    invoke-virtual {v2}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v2

    .line 7956
    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/WifiBlocklistMonitor;->handleNetworkValidationSuccess(Ljava/lang/String;Ljava/lang/String;)V

    .line 7958
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetConnectedWifiConfigurationInternal(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-eqz v0, :cond_1bc

    .line 7961
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiConfigManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiConfigManager;

    move-result-object v1

    iget v2, v0, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v1, v2, v4}, Lcom/android/server/wifi/WifiConfigManager;->updateNetworkSelectionStatus(II)Z

    .line 7965
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiConfigManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiConfigManager;

    move-result-object v1

    iget v2, v0, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v1, v2, v5}, Lcom/android/server/wifi/WifiConfigManager;->setNetworkValidatedInternetAccess(IZ)Z

    .line 7967
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result v1

    if-eqz v1, :cond_1af

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmTermsAndConditionsUrl(Lcom/android/server/wifi/ClientModeImpl;)Ljava/net/URL;

    move-result-object v1

    if-eqz v1, :cond_1af

    .line 7971
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmTermsAndConditionsUrl(Lcom/android/server/wifi/ClientModeImpl;Ljava/net/URL;)V

    .line 7972
    new-instance v1, Landroid/net/LinkProperties;

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmLinkProperties(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/LinkProperties;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/net/LinkProperties;-><init>(Landroid/net/LinkProperties;)V

    .line 7973
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2, v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$maddPasspointInfoToLinkProperties(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/LinkProperties;)V

    .line 7974
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmIpClientCallbacks(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;

    move-result-object v3

    .line 7975
    invoke-virtual {v3}, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;->getCallbackIndex()I

    move-result v3

    const v6, 0x2008c

    .line 7974
    invoke-virtual {v2, v6, v3, v4, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(IIILjava/lang/Object;)V

    .line 7976
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object v1

    .line 7977
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiMetrics;->incrementTotalNumberOfPasspointAcceptanceOfTermsAndConditions()V

    .line 7979
    :cond_1af
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mretrieveConnectedNetworkDefaultGateway(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v1

    if-eqz v1, :cond_1bc

    .line 7980
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1, v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mupdateLinkedNetworks(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/wifi/WifiConfiguration;)V

    .line 7983
    :cond_1bc
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmCmiMonitor(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ClientModeImplMonitor;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmClientModeManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ClientModeImplMonitor;->onInternetValidated(Lcom/android/server/wifi/ConcreteClientModeManager;)V

    goto/16 :goto_4ad

    .line 8035
    :sswitch_1cd
    iget v0, p1, Landroid/os/Message;->arg1:I

    .line 8036
    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    if-nez v2, :cond_1d7

    .line 8038
    const-string v2, "any"

    .line 8040
    :cond_1d7
    iget-object v6, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v6}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiConfigManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiConfigManager;

    move-result-object v6

    .line 8041
    invoke-virtual {v6, v0}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetworkWithoutMasking(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object v6

    .line 8046
    iget-object v7, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    if-nez v6, :cond_1ec

    .line 8043
    const-string v0, "CMD_START_ROAM and no config, bail out..."

    invoke-virtual {v7, v0}, Lcom/android/server/wifi/ClientModeImpl;->loge(Ljava/lang/String;)V

    goto/16 :goto_4ad

    .line 8046
    :cond_1ec
    invoke-static {v7}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiConfigManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiConfigManager;

    move-result-object v8

    iget-object v9, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v9}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiHealthMonitor(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiHealthMonitor;

    move-result-object v9

    .line 8047
    invoke-virtual {v9}, Lcom/android/server/wifi/WifiHealthMonitor;->getScanRssiValidTimeMs()I

    move-result v9

    .line 8046
    invoke-virtual {v8, v0, v9}, Lcom/android/server/wifi/WifiConfigManager;->findScanRssi(II)I

    move-result v8

    invoke-static {v7, v8}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmLastScanRssi(Lcom/android/server/wifi/ClientModeImpl;I)V

    .line 8048
    iget-object v7, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v7}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiScoreCard(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiScoreCard;

    move-result-object v7

    iget-object v8, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v8}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v8

    iget-object v9, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v9}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmLastScanRssi(Lcom/android/server/wifi/ClientModeImpl;)I

    move-result v9

    iget-object v10, v6, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v7, v8, v9, v10}, Lcom/android/server/wifi/WifiScoreCard;->noteConnectionAttempt(Lcom/android/server/wifi/ExtendedWifiInfo;ILjava/lang/String;)V

    .line 8049
    iget-object v7, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v7, v6, v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$msetTargetBssid(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)Z

    .line 8050
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2, v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmTargetNetworkId(Lcom/android/server/wifi/ClientModeImpl;I)V

    .line 8051
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiPseudonymManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiPseudonymManager;

    move-result-object v2

    invoke-virtual {v2, v6}, Lcom/android/server/wifi/WifiPseudonymManager;->enableStrictConservativePeerModeIfSupported(Landroid/net/wifi/WifiConfiguration;)V

    .line 8052
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "CMD_START_ROAM sup state  my state "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v8, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    .line 8053
    invoke-virtual {v8}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getCurrentState()Lcom/android/wifi/x/com/android/internal/util/IState;

    move-result-object v8

    invoke-interface {v8}, Lcom/android/wifi/x/com/android/internal/util/IState;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " nid="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 8054
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " config "

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 8055
    invoke-virtual {v6}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " targetRoamBSSID "

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmTargetBssid(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 8052
    invoke-virtual {v2, v0}, Lcom/android/server/wifi/ClientModeImpl;->logd(Ljava/lang/String;)V

    .line 8058
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmTargetBssid(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v2

    const/16 v7, 0x3f2

    invoke-static {v0, v6, v2, v1, v7}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mreportConnectionAttemptStart(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;II)V

    .line 8060
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiNative;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, v6}, Lcom/android/server/wifi/WifiNative;->roamToNetwork(Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;)Z

    move-result v0

    .line 8067
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    if-eqz v0, :cond_2b1

    .line 8061
    invoke-static {v1, v6}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmTargetWifiConfiguration(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/wifi/WifiConfiguration;)V

    .line 8062
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, v5}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmIsAutoRoaming(Lcom/android/server/wifi/ClientModeImpl;Z)V

    .line 8063
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xc

    invoke-virtual {v0, v1, v2, v6}, Lcom/android/server/wifi/WifiMetrics;->logStaEvent(Ljava/lang/String;ILandroid/net/wifi/WifiConfiguration;)V

    .line 8065
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmRoamingState(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/wifi/x/com/android/internal/util/State;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/wifi/x/com/android/internal/util/IState;)V

    goto/16 :goto_4ad

    .line 8067
    :cond_2b1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "CMD_START_ROAM Failed to start roaming to network "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/ClientModeImpl;->loge(Ljava/lang/String;)V

    .line 8068
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, v3, v5, v4, v4}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mreportConnectionAttemptEnd(Lcom/android/server/wifi/ClientModeImpl;IIII)V

    .line 8072
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const/4 v1, -0x2

    invoke-static {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmMessageHandlingStatus(Lcom/android/server/wifi/ClientModeImpl;I)V

    goto/16 :goto_4ad

    .line 7862
    :sswitch_2cf
    iget v0, p1, Landroid/os/Message;->arg1:I

    if-nez v0, :cond_3b7

    .line 7863
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmClientModeManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v0

    sget-object v3, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_TRANSIENT:Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;

    if-ne v0, v3, :cond_30d

    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmClientModeManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object v0

    .line 7864
    invoke-virtual {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getPreviousRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v0

    sget-object v3, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_PRIMARY:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    if-ne v0, v3, :cond_30d

    .line 7865
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object v0

    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmClock(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/Clock;

    move-result-object v3

    .line 7866
    invoke-virtual {v3}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v3

    iget-object v6, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v6}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmClientModeManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object v6

    .line 7867
    invoke-virtual {v6}, Lcom/android/server/wifi/ConcreteClientModeManager;->getLastRoleChangeSinceBootMs()J

    move-result-wide v6

    sub-long/2addr v3, v6

    .line 7865
    invoke-virtual {v0, v3, v4}, Lcom/android/server/wifi/WifiMetrics;->incrementMakeBeforeBreakLingerCompletedCount(J)V

    .line 7869
    :cond_30d
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetConnectedWifiConfigurationInternal(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    .line 7870
    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiGlobals(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiGlobals;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/server/wifi/WifiGlobals;->disableUnwantedNetworkOnLowRssi()Z

    move-result v3

    if-eqz v3, :cond_3a9

    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$misPrimary(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v3

    if-eqz v3, :cond_3a9

    if-eqz v0, :cond_3a9

    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    .line 7871
    invoke-virtual {v3, v0}, Lcom/android/server/wifi/ClientModeImpl;->isRecentlySelectedByTheUser(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v3

    if-nez v3, :cond_3a9

    .line 7872
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v3

    .line 7873
    invoke-virtual {v3}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getNetworkSelectionDisableReason()I

    move-result v3

    if-nez v3, :cond_3a9

    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v3

    .line 7874
    invoke-virtual {v3}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v3

    const/16 v4, -0x7f

    if-eq v3, v4, :cond_3a9

    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v3

    .line 7875
    invoke-virtual {v3}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v3

    iget-object v4, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v4}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmScoringParams(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ScoringParams;

    move-result-object v4

    iget-object v6, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v6}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v6

    .line 7876
    invoke-virtual {v6}, Landroid/net/wifi/WifiInfo;->getFrequency()I

    move-result v6

    .line 7875
    invoke-virtual {v4, v6}, Lcom/android/server/wifi/ScoringParams;->getSufficientRssi(I)I

    move-result v4

    if-ge v3, v4, :cond_3a9

    .line 7877
    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v3

    if-eqz v3, :cond_39c

    .line 7878
    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetTag(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "CMD_UNWANTED_NETWORK update network "

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v6, v0, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " with DISABLED_UNWANTED_LOW_RSSI under rssi:"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v6}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v6

    .line 7880
    invoke-virtual {v6}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 7878
    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 7882
    :cond_39c
    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiConfigManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiConfigManager;

    move-result-object v3

    iget v0, v0, Landroid/net/wifi/WifiConfiguration;->networkId:I

    const/16 v4, 0xe

    invoke-virtual {v3, v0, v4}, Lcom/android/server/wifi/WifiConfigManager;->updateNetworkSelectionStatus(II)Z

    .line 7886
    :cond_3a9
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const/16 v3, 0x271a

    invoke-static {v0, v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmFrameworkDisconnectReasonOverride(Lcom/android/server/wifi/ClientModeImpl;I)V

    .line 7887
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessageAtFrontOfQueue(II)V
    invoke-static {v0, v2, v1}, Lcom/android/server/wifi/ClientModeImpl;->access$3200(Lcom/android/server/wifi/ClientModeImpl;II)V

    goto/16 :goto_4ad

    :cond_3b7
    const/4 v1, 0x2

    if-eq v0, v1, :cond_3bc

    if-ne v0, v5, :cond_4ad

    .line 7890
    :cond_3bc
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetTag(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v0

    iget v2, p1, Landroid/os/Message;->arg1:I

    if-ne v2, v1, :cond_3c9

    .line 7891
    const-string v2, "NETWORK_STATUS_UNWANTED_DISABLE_AUTOJOIN"

    goto :goto_3cb

    .line 7892
    :cond_3c9
    const-string v2, "NETWORK_STATUS_UNWANTED_VALIDATION_FAILED"

    .line 7890
    :goto_3cb
    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7893
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetConnectedWifiConfigurationInternal(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-eqz v0, :cond_4ad

    .line 7896
    iget v2, p1, Landroid/os/Message;->arg1:I

    .line 7912
    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const/4 v6, 0x4

    const/4 v7, 0x6

    if-ne v2, v1, :cond_40d

    .line 7897
    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiConfigManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiConfigManager;

    move-result-object v1

    iget v2, v0, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v1, v2, v4}, Lcom/android/server/wifi/WifiConfigManager;->setNetworkValidatedInternetAccess(IZ)Z

    .line 7899
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->isNetworkEnabled()Z

    move-result v1

    if-eqz v1, :cond_4ad

    .line 7901
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v1

    .line 7902
    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->hasEverValidatedInternetAccess()Z

    move-result v1

    if-nez v1, :cond_400

    iget-boolean v1, v0, Landroid/net/wifi/WifiConfiguration;->noInternetAccessExpected:Z

    if-nez v1, :cond_400

    move v6, v7

    .line 7906
    :cond_400
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiConfigManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiConfigManager;

    move-result-object v1

    iget v0, v0, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v1, v0, v6}, Lcom/android/server/wifi/WifiConfigManager;->updateNetworkSelectionStatus(II)Z

    goto/16 :goto_4ad

    .line 7912
    :cond_40d
    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiDiagnostics(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiDiagnostics;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmClientModeManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Lcom/android/server/wifi/WifiDiagnostics;->reportConnectionEvent(BLcom/android/server/wifi/ClientModeManager;)V

    .line 7915
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiConfigManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiConfigManager;

    move-result-object v1

    iget v2, v0, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiConfigManager;->incrementNetworkNoInternetAccessReports(I)Z

    .line 7917
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v1

    .line 7918
    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->hasEverValidatedInternetAccess()Z

    move-result v1

    if-nez v1, :cond_43f

    iget-boolean v1, v0, Landroid/net/wifi/WifiConfiguration;->noInternetAccessExpected:Z

    if-nez v1, :cond_43f

    .line 7920
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiConfigManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiConfigManager;

    move-result-object v1

    iget v0, v0, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v1, v0, v7}, Lcom/android/server/wifi/WifiConfigManager;->updateNetworkSelectionStatus(II)Z

    goto :goto_489

    .line 7923
    :cond_43f
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/ClientModeImpl;->isRecentlySelectedByTheUser(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v1

    if-nez v1, :cond_489

    iget-boolean v1, v0, Landroid/net/wifi/WifiConfiguration;->noInternetAccessExpected:Z

    if-nez v1, :cond_489

    .line 7927
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v1

    .line 7928
    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getNetworkSelectionDisableReason()I

    move-result v1

    if-eq v1, v7, :cond_46b

    .line 7930
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetTag(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "Temporarily disabling network because of no-internet access"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 7932
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiConfigManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiConfigManager;

    move-result-object v1

    iget v2, v0, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v1, v2, v6}, Lcom/android/server/wifi/WifiConfigManager;->updateNetworkSelectionStatus(II)Z

    .line 7936
    :cond_46b
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mpollForFreshRssiIfStale(Lcom/android/server/wifi/ClientModeImpl;)V

    .line 7937
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiBlocklistMonitor(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiBlocklistMonitor;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmLastBssid(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v3

    .line 7940
    invoke-virtual {v3}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v3

    .line 7937
    invoke-virtual {v1, v2, v0, v5, v3}, Lcom/android/server/wifi/WifiBlocklistMonitor;->handleBssidConnectionFailure(Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;II)Z

    .line 7942
    :cond_489
    :goto_489
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiScoreCard(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiScoreCard;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiScoreCard;->noteValidationFailure(Lcom/android/server/wifi/ExtendedWifiInfo;)V

    .line 7943
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmCmiMonitor(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ClientModeImplMonitor;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmClientModeManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmCurrentConnectionDetectedCaptivePortal(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v2

    invoke-interface {v0, v1, v2}, Lcom/android/server/wifi/ClientModeImplListener;->onInternetValidationFailed(Lcom/android/server/wifi/ConcreteClientModeManager;Z)V

    :cond_4ad
    :goto_4ad
    move v4, v5

    goto :goto_4b8

    .line 8078
    :sswitch_4af
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiMetrics;->incrementIpRenewalFailure()V

    :goto_4b8
    if-ne v4, v5, :cond_4bf

    .line 8089
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L3ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, p1, p0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mlogStateAndMessage(Lcom/android/server/wifi/ClientModeImpl;Landroid/os/Message;Lcom/android/wifi/x/com/android/internal/util/State;)V

    :cond_4bf
    return v4

    :sswitch_data_4c0
    .sparse-switch
        0x2008b -> :sswitch_4af
        0x20090 -> :sswitch_2cf
        0x20091 -> :sswitch_1cd
        0x20094 -> :sswitch_119
        0x20099 -> :sswitch_103
        0x200a6 -> :sswitch_f7
        0x200a7 -> :sswitch_dd
        0x24004 -> :sswitch_e
    .end sparse-switch
.end method

.method registerConnectivityDiagnosticsCallbackIfNeeded()V
    .registers 1

    .line 0
    return-void
.end method
