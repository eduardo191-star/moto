.class Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;
.super Lcom/android/server/wifi/RunnerState;
.source "ClientModeImpl.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/ClientModeImpl;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/ClientModeImpl;I)V
    .registers 3

    .line 6843
    iput-object p1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    .line 6844
    invoke-static {p1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiInjector;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getWifiHandlerLocalLog()Lcom/android/wifi/x/android/util/LocalLog;

    move-result-object p1

    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/RunnerState;-><init>(ILcom/android/wifi/x/android/util/LocalLog;)V

    return-void
.end method

.method private updateLinkLayerStatsRssiDataStallScoreReport(Z)Lcom/android/server/wifi/WifiLinkLayerStats;
    .registers 19

    move-object/from16 v0, p0

    .line 7304
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v1

    .line 7308
    iget-object v2, v0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    if-eqz v1, :cond_2b

    .line 7305
    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmFacade(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/FrameworkFacade;

    move-result-object v1

    iget-object v2, v0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/FrameworkFacade;->getTxBytes(Ljava/lang/String;)J

    move-result-wide v1

    .line 7306
    iget-object v3, v0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmFacade(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/FrameworkFacade;

    move-result-object v3

    iget-object v4, v0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v4}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/android/server/wifi/FrameworkFacade;->getRxBytes(Ljava/lang/String;)J

    move-result-wide v3

    :goto_28
    move-wide v11, v1

    move-wide v13, v3

    goto :goto_54

    .line 7308
    :cond_2b
    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmFacade(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/FrameworkFacade;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/wifi/FrameworkFacade;->getTotalTxBytes()J

    move-result-wide v1

    iget-object v3, v0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmFacade(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/FrameworkFacade;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/server/wifi/FrameworkFacade;->getMobileTxBytes()J

    move-result-wide v3

    sub-long/2addr v1, v3

    .line 7309
    iget-object v3, v0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmFacade(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/FrameworkFacade;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/server/wifi/FrameworkFacade;->getTotalRxBytes()J

    move-result-wide v3

    iget-object v5, v0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v5}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmFacade(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/FrameworkFacade;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/server/wifi/FrameworkFacade;->getMobileRxBytes()J

    move-result-wide v5

    sub-long/2addr v3, v5

    goto :goto_28

    .line 7311
    :goto_54
    iget-object v1, v0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1, v11, v12, v13, v14}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mupdateLinkLayerStatsRssiSpeedFrequencyCapabilities(Lcom/android/server/wifi/ClientModeImpl;JJ)Lcom/android/server/wifi/WifiLinkLayerStats;

    move-result-object v5

    .line 7315
    iget-object v1, v0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiDataStall(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiDataStall;

    move-result-object v1

    iget-object v2, v0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v6

    iget-object v2, v0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmLastConnectionCapabilities(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;

    move-result-object v7

    iget-object v2, v0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmLastLinkLayerStats(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiLinkLayerStats;

    move-result-object v8

    iget-object v2, v0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v10

    move-object v9, v5

    move-object v5, v1

    invoke-virtual/range {v5 .. v14}, Lcom/android/server/wifi/WifiDataStall;->checkDataStallAndThroughputSufficiency(Ljava/lang/String;Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;Lcom/android/server/wifi/WifiLinkLayerStats;Lcom/android/server/wifi/WifiLinkLayerStats;Landroid/net/wifi/WifiInfo;JJ)I

    move-result v7

    move-object v5, v9

    .line 7322
    iget-object v1, v0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object v1

    iget-object v2, v0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiScoreReport(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiScoreReport;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/server/wifi/WifiScoreReport;->getLingering()Z

    move-result v2

    iget-object v3, v0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v3

    iget-object v4, v0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v4}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmLastConnectionCapabilities(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;

    move-result-object v4

    invoke-virtual {v1, v2, v3, v4}, Lcom/android/server/wifi/WifiMetrics;->updateWiFiEvaluationAndScorerStats(ZLandroid/net/wifi/WifiInfo;Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;)V

    .line 7325
    iget-object v1, v0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-virtual {v1}, Lcom/android/server/wifi/ClientModeImpl;->getConnectedWifiConfiguration()Landroid/net/wifi/WifiConfiguration;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetClientRoleForMetrics(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/wifi/WifiConfiguration;)I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_10d

    .line 7327
    iget-object v1, v0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object v8

    iget-object v1, v0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiInjector;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiInjector;->hasActiveModem()Z

    move-result v9

    iget-object v1, v0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiCarrierInfoManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiCarrierInfoManager;

    move-result-object v1

    .line 7328
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->hasActiveSubInfo()Z

    move-result v10

    iget-object v1, v0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiCarrierInfoManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiCarrierInfoManager;

    move-result-object v1

    .line 7329
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->isMobileDataEnabled()Z

    move-result v11

    iget-object v1, v0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiGlobals(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiGlobals;

    move-result-object v1

    .line 7330
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiGlobals;->getPollRssiIntervalMillis()I

    move-result v12

    iget-object v1, v0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiScoreReport(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiScoreReport;

    move-result-object v1

    .line 7331
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiScoreReport;->getAospScorerPredictionStatusForEvaluation()I

    move-result v13

    iget-object v1, v0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiScoreReport(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiScoreReport;

    move-result-object v1

    .line 7332
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiScoreReport;->getExternalScorerPredictionStatusForEvaluation()I

    move-result v14

    iget-object v1, v0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiScoreReport(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiScoreReport;

    move-result-object v1

    .line 7333
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiScoreReport;->isExternalScorerActive()Z

    move-result v15

    iget-object v1, v0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiScoreReport(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiScoreReport;

    move-result-object v1

    .line 7334
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiScoreReport;->getLastInternalScorerType()I

    move-result v16

    .line 7327
    invoke-virtual/range {v8 .. v16}, Lcom/android/server/wifi/WifiMetrics;->logScorerPredictionResult(ZZZIIIZI)V

    .line 7335
    iget-object v1, v0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiScoreReport(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiScoreReport;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiScoreReport;->clearScorerPredictionStatusForEvaluation()V

    .line 7338
    :cond_10d
    iget-object v1, v0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object v2

    iget-object v1, v0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v3

    iget-object v1, v0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v4

    move/from16 v6, p1

    invoke-virtual/range {v2 .. v7}, Lcom/android/server/wifi/WifiMetrics;->buildStatsEntry(Ljava/lang/String;Landroid/net/wifi/WifiInfo;Lcom/android/server/wifi/WifiLinkLayerStats;ZI)Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;

    move-result-object v1

    .line 7340
    iget-object v2, v0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object v2

    iget-object v3, v0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v3

    .line 7341
    invoke-virtual {v2, v1, v5, v3}, Lcom/android/server/wifi/WifiMetrics;->createNewWifiUsabilityStatsEntryParcelable(Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;Lcom/android/server/wifi/WifiLinkLayerStats;Landroid/net/wifi/WifiInfo;)Landroid/net/wifi/WifiUsabilityStatsEntry;

    move-result-object v2

    .line 7345
    iget-object v3, v0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiScoreReport(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiScoreReport;

    move-result-object v3

    invoke-virtual {v3, v2}, Lcom/android/server/wifi/WifiScoreReport;->calculateAndReportScore(Landroid/net/wifi/WifiUsabilityStatsEntry;)V

    .line 7349
    iget-object v3, v0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$misPrimary(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v3

    if-eqz v3, :cond_158

    .line 7350
    iget-object v3, v0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object v3

    invoke-virtual {v3, v1, v2}, Lcom/android/server/wifi/WifiMetrics;->sendWifiUsabilityStats(Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;Landroid/net/wifi/WifiUsabilityStatsEntry;)V

    .line 7351
    iget-object v2, v0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/android/server/wifi/WifiMetrics;->addWifiUsabilityStatsEntries(Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;)V

    .line 7353
    :cond_158
    iget-object v0, v0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, v5}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmLastLinkLayerStats(Lcom/android/server/wifi/ClientModeImpl;Lcom/android/server/wifi/WifiLinkLayerStats;)V

    return-object v5
.end method


# virtual methods
.method public enterImpl()V
    .registers 12

    .line 6849
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmClock(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/Clock;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmL2ConnectedStateTimestamp(Lcom/android/server/wifi/ClientModeImpl;J)V

    .line 6850
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetConnectedWifiConfigurationInternal(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    .line 6858
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    if-nez v0, :cond_3e

    .line 6852
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Connected to a network that\'s already been removed "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmLastNetworkId(Lcom/android/server/wifi/ClientModeImpl;)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", disconnecting..."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->logw(Ljava/lang/String;)V
    invoke-static {v1, v0}, Lcom/android/server/wifi/ClientModeImpl;->access$2100(Lcom/android/server/wifi/ClientModeImpl;Ljava/lang/String;)V

    .line 6854
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const v0, 0x20049

    const/16 v1, 0xf

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessageAtFrontOfQueue(II)V
    invoke-static {p0, v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->access$2200(Lcom/android/server/wifi/ClientModeImpl;II)V

    return-void

    .line 6858
    :cond_3e
    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmRssiPollToken(Lcom/android/server/wifi/ClientModeImpl;)I

    move-result v2

    const/4 v3, 0x1

    add-int/2addr v2, v3

    invoke-static {v1, v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmRssiPollToken(Lcom/android/server/wifi/ClientModeImpl;I)V

    .line 6859
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmEnableRssiPolling(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v1

    .line 6864
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const/4 v4, 0x0

    if-eqz v1, :cond_6d

    const v1, 0x20053

    .line 6860
    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmRssiPollToken(Lcom/android/server/wifi/ClientModeImpl;)I

    move-result v5

    invoke-virtual {v2, v1, v5, v4}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(III)V

    .line 6861
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x2

    invoke-virtual {v1, v2, v5}, Lcom/android/server/wifi/WifiMetrics;->logAsynchronousEvent(Ljava/lang/String;I)V

    goto :goto_70

    .line 6864
    :cond_6d
    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mupdateLinkLayerStatsRssiAndScoreReport(Lcom/android/server/wifi/ClientModeImpl;)V

    .line 6866
    :goto_70
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    sget-object v2, Landroid/net/NetworkInfo$DetailedState;->CONNECTING:Landroid/net/NetworkInfo$DetailedState;

    invoke-static {v1, v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$msendNetworkChangeBroadcast(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/NetworkInfo$DetailedState;)V

    .line 6869
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1, v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetNetworkAgentConfigInternal(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/wifi/WifiConfiguration;)Landroid/net/NetworkAgentConfig;

    move-result-object v8

    .line 6870
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    .line 6871
    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetConnectedWifiConfigurationInternal(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetConnectedBssidInternal(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v2

    .line 6870
    invoke-static {v0, v1, v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetCapabilities(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)Landroid/net/NetworkCapabilities;

    move-result-object v6

    .line 6873
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget-object v1, v0, Lcom/android/server/wifi/ClientModeImpl;->mNetworkAgent:Lcom/android/server/wifi/WifiNetworkAgent;

    if-eqz v1, :cond_b3

    .line 6874
    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetTag(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "mNetworkAgent is not null: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget-object v2, v2, Lcom/android/server/wifi/ClientModeImpl;->mNetworkAgent:Lcom/android/server/wifi/WifiNetworkAgent;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 6875
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget-object v0, v0, Lcom/android/server/wifi/ClientModeImpl;->mNetworkAgent:Lcom/android/server/wifi/WifiNetworkAgent;

    invoke-virtual {v0}, Landroid/net/NetworkAgent;->unregister()V

    .line 6877
    :cond_b3
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiInjector;

    move-result-object v5

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmLinkProperties(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/LinkProperties;

    move-result-object v7

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmNetworkFactory(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiNetworkFactory;

    move-result-object v1

    .line 6878
    invoke-virtual {v1}, Lcom/android/wifi/x/android/net/NetworkFactory;->getProvider()Landroid/net/NetworkProvider;

    move-result-object v9

    new-instance v10, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const/4 v2, 0x0

    invoke-direct {v10, v1, v2}, Lcom/android/server/wifi/ClientModeImpl$WifiNetworkAgentCallback;-><init>(Lcom/android/server/wifi/ClientModeImpl;Lcom/android/server/wifi/ClientModeImpl-IA;)V

    .line 6877
    invoke-virtual/range {v5 .. v10}, Lcom/android/server/wifi/WifiInjector;->makeWifiNetworkAgent(Landroid/net/NetworkCapabilities;Landroid/net/LinkProperties;Landroid/net/NetworkAgentConfig;Landroid/net/NetworkProvider;Lcom/android/server/wifi/WifiNetworkAgent$Callback;)Lcom/android/server/wifi/WifiNetworkAgent;

    move-result-object v1

    iput-object v1, v0, Lcom/android/server/wifi/ClientModeImpl;->mNetworkAgent:Lcom/android/server/wifi/WifiNetworkAgent;

    .line 6879
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiScoreReport(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiScoreReport;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget-object v1, v1, Lcom/android/server/wifi/ClientModeImpl;->mNetworkAgent:Lcom/android/server/wifi/WifiNetworkAgent;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiScoreReport;->setNetworkAgent(Lcom/android/server/wifi/WifiNetworkAgent;)V

    .line 6880
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    if-eqz v0, :cond_f7

    .line 6881
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmQosPolicyRequestHandler(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/QosPolicyRequestHandler;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget-object v1, v1, Lcom/android/server/wifi/ClientModeImpl;->mNetworkAgent:Lcom/android/server/wifi/WifiNetworkAgent;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/QosPolicyRequestHandler;->setNetworkAgent(Lcom/android/server/wifi/WifiNetworkAgent;)V

    .line 6887
    :cond_f7
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const-string v1, "L2ConnectedState"

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->clearTargetBssid(Ljava/lang/String;)Z

    .line 6888
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x3

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/WifiMetrics;->setWifiState(Ljava/lang/String;I)V

    .line 6889
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiScoreCard(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiScoreCard;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget-object v2, v2, Lcom/android/server/wifi/ClientModeImpl;->mNetworkAgent:Lcom/android/server/wifi/WifiNetworkAgent;

    .line 6890
    invoke-virtual {v2}, Landroid/net/NetworkAgent;->getNetwork()Landroid/net/Network;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/Network;->getNetId()I

    move-result v2

    .line 6889
    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/WifiScoreCard;->noteNetworkAgentCreated(Lcom/android/server/wifi/ExtendedWifiInfo;I)V

    .line 6891
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiBlocklistMonitor(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiBlocklistMonitor;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmLastBssid(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/WifiBlocklistMonitor;->handleBssidConnectionSuccess(Ljava/lang/String;Ljava/lang/String;)V

    .line 6894
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object v0

    invoke-virtual {v0, v3}, Lcom/android/server/wifi/WifiMetrics;->noteFirstL2ConnectionAfterBoot(Z)V

    .line 6895
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmCmiMonitor(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ClientModeImplMonitor;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmClientModeManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ClientModeImplMonitor;->onL2Connected(Lcom/android/server/wifi/ConcreteClientModeManager;)V

    .line 6896
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {p0, v4}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmIsLinkedNetworkRoaming(Lcom/android/server/wifi/ClientModeImpl;Z)V

    return-void
.end method

.method public exitImpl()V
    .registers 4

    .line 6906
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v0

    if-eqz v0, :cond_29

    .line 6908
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "leaving L2ConnectedState state nid="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmLastNetworkId(Lcom/android/server/wifi/ClientModeImpl;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 6909
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmLastBssid(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_29

    .line 6910
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmLastBssid(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    .line 6913
    :cond_29
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/WifiMetrics;->setWifiState(Ljava/lang/String;I)V

    .line 6914
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiStateTracker(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiStateTracker;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/WifiStateTracker;->updateState(Ljava/lang/String;I)V

    .line 6916
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiLockManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiLockManager;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmClientModeManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/WifiLockManager;->updateWifiClientConnected(Lcom/android/server/wifi/ClientModeManager;Z)V

    .line 6917
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmLastConnectionCapabilities(Lcom/android/server/wifi/ClientModeImpl;Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;)V

    return-void
.end method

.method public getMessageLogRec(I)Ljava/lang/String;
    .registers 5

    .line 6922
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-class v1, Lcom/android/server/wifi/ClientModeImpl;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class v2, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;

    .line 6923
    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->getWhatToString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public processMessageImpl(Landroid/os/Message;)Z
    .registers 15

    .line 6930
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x2

    const/16 v2, 0xf

    const/4 v3, 0x6

    const v4, 0x20049

    const v5, 0x20053

    const/4 v6, 0x3

    const/4 v7, 0x5

    const/4 v8, -0x1

    const/4 v9, 0x0

    const/4 v10, 0x1

    sparse-switch v0, :sswitch_data_606

    goto/16 :goto_5fe

    .line 7063
    :sswitch_16
    iget v0, p1, Landroid/os/Message;->arg1:I

    if-lez v0, :cond_5fd

    .line 7066
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-virtual {v1}, Lcom/android/server/wifi/ClientModeImpl;->isMlo()Z

    move-result v1

    .line 7071
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    if-eqz v1, :cond_2b

    .line 7067
    invoke-static {v2, v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mupdateAssociatedMloLinksFromLinksInfoWhenBssFreqChanged(Lcom/android/server/wifi/ClientModeImpl;I)Z

    move-result v0

    if-eqz v0, :cond_5fd

    goto :goto_3e

    .line 7071
    :cond_2b
    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getFrequency()I

    move-result v1

    if-eq v1, v0, :cond_5fd

    .line 7072
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/ExtendedWifiInfo;->setFrequency(I)V

    .line 7076
    :goto_3e
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mupdateCurrentConnectionInfo(Lcom/android/server/wifi/ClientModeImpl;)V

    .line 7077
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-virtual {v0}, Lcom/android/server/wifi/ClientModeImpl;->updateCapabilities()V

    goto/16 :goto_5fd

    .line 7252
    :sswitch_4a
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;

    .line 7254
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiNative;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v2

    .line 7255
    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiNative;->getConnectionMloLinksInfo(Ljava/lang/String;)Lcom/android/server/wifi/WifiNative$ConnectionMloLinksInfo;

    move-result-object v1

    .line 7256
    sget-object v2, Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;->TID_TO_LINK_MAP:Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;

    if-ne v0, v2, :cond_6e

    .line 7258
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mupdateMloLinkStates(Lcom/android/server/wifi/ClientModeImpl;Lcom/android/server/wifi/WifiNative$ConnectionMloLinksInfo;)V

    .line 7261
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-virtual {v0}, Lcom/android/server/wifi/ClientModeImpl;->updateCapabilities()V

    goto/16 :goto_5fd

    .line 7262
    :cond_6e
    sget-object v2, Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;->MULTI_LINK_RECONFIG_AP_REMOVAL:Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;

    if-eq v0, v2, :cond_80

    sget-object v2, Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;->MULTI_LINK_DYNAMIC_RECONFIG:Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;

    if-ne v0, v2, :cond_77

    goto :goto_80

    .line 7279
    :cond_77
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const-string v1, "MLO_LINKS_INFO_CHANGED with UNKNOWN reason"

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->logw(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->access$2700(Lcom/android/server/wifi/ClientModeImpl;Ljava/lang/String;)V

    goto/16 :goto_5fd

    .line 7272
    :cond_80
    :goto_80
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mclearMloLinkStates(Lcom/android/server/wifi/ClientModeImpl;)V

    .line 7273
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mupdateMloLinkStates(Lcom/android/server/wifi/ClientModeImpl;Lcom/android/server/wifi/WifiNative$ConnectionMloLinksInfo;)V

    .line 7274
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mupdateBlockListAffiliatedBssids(Lcom/android/server/wifi/ClientModeImpl;)V

    .line 7277
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-virtual {v0}, Lcom/android/server/wifi/ClientModeImpl;->updateCapabilities()V

    goto/16 :goto_5fd

    .line 7140
    :sswitch_96
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, Ljava/lang/String;

    .line 7144
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    if-nez v1, :cond_a6

    .line 7141
    const-string v0, "Associated command w/o BSSID"

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->logw(Ljava/lang/String;)V
    invoke-static {v2, v0}, Lcom/android/server/wifi/ClientModeImpl;->access$2600(Lcom/android/server/wifi/ClientModeImpl;Ljava/lang/String;)V

    goto/16 :goto_5fd

    .line 7144
    :cond_a6
    check-cast v0, Ljava/lang/String;

    invoke-static {v2, v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmLastBssid(Lcom/android/server/wifi/ClientModeImpl;Ljava/lang/String;)V

    .line 7145
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmLastBssid(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mcheckAndHandleLinkedNetworkRoaming(Lcom/android/server/wifi/ClientModeImpl;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_c0

    .line 7146
    const-string v0, "WifiClientModeImpl"

    const-string v1, "Driver initiated allowlist SSID roaming"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_5fd

    .line 7149
    :cond_c0
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmLastBssid(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_5fd

    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_ea

    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmLastBssid(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v1

    .line 7150
    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5fd

    .line 7151
    :cond_ea
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmLastBssid(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ExtendedWifiInfo;->setBSSID(Ljava/lang/String;)V

    .line 7152
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetConnectedWifiConfigurationInternal(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-eqz v0, :cond_144

    .line 7154
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiConfigManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiConfigManager;

    move-result-object v1

    iget v0, v0, Landroid/net/wifi/WifiConfiguration;->networkId:I

    .line 7155
    invoke-virtual {v1, v0}, Lcom/android/server/wifi/WifiConfigManager;->getScanDetailCacheForNetwork(I)Lcom/android/server/wifi/ScanDetailCache;

    move-result-object v0

    if-eqz v0, :cond_144

    .line 7157
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmLastBssid(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ScanDetailCache;->getScanResult(Ljava/lang/String;)Landroid/net/wifi/ScanResult;

    move-result-object v0

    if-eqz v0, :cond_144

    .line 7159
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v1

    iget v2, v0, Landroid/net/wifi/ScanResult;->frequency:I

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/ExtendedWifiInfo;->setFrequency(I)V

    .line 7161
    invoke-virtual {v0}, Landroid/net/wifi/ScanResult;->getWifiSsid()Landroid/net/wifi/WifiSsid;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/WifiSsid;->getBytes()[B

    move-result-object v0

    array-length v1, v0

    move v2, v9

    :goto_130
    if-ge v2, v1, :cond_13a

    aget-byte v3, v0, v2

    if-eqz v3, :cond_137

    goto :goto_13b

    :cond_137
    add-int/lit8 v2, v2, 0x1

    goto :goto_130

    :cond_13a
    move v9, v10

    .line 7167
    :goto_13b
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v0

    invoke-virtual {v0, v9}, Lcom/android/server/wifi/ExtendedWifiInfo;->setHiddenSSID(Z)V

    .line 7171
    :cond_144
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$msendNetworkChangeBroadcastWithCurrentState(Lcom/android/server/wifi/ClientModeImpl;)V

    .line 7172
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmMultiInternetManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/MultiInternetManager;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmClientModeManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/MultiInternetManager;->notifyBssidAssociatedEvent(Lcom/android/server/wifi/ConcreteClientModeManager;)V

    .line 7173
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mupdateCurrentConnectionInfo(Lcom/android/server/wifi/ClientModeImpl;)V

    goto/16 :goto_5fd

    .line 7035
    :sswitch_15f
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/server/wifi/NetworkConnectionEventInfo;

    .line 7037
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget v2, v0, Lcom/android/server/wifi/NetworkConnectionEventInfo;->networkId:I

    invoke-static {v1, v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmLastNetworkId(Lcom/android/server/wifi/ClientModeImpl;I)V

    .line 7038
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiMetrics;->onRoamComplete(Ljava/lang/String;)V

    .line 7039
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    .line 7040
    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetConnectedWifiConfigurationInternal(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v2

    .line 7039
    invoke-static {v1, v2, v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mhandleNetworkConnectionEventInfo(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/wifi/WifiConfiguration;Lcom/android/server/wifi/NetworkConnectionEventInfo;)V

    .line 7041
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiNative;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/server/wifi/WifiNative;->getMacAddress(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/ExtendedWifiInfo;->setMacAddress(Ljava/lang/String;)V

    .line 7042
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mupdateLayer2Information(Lcom/android/server/wifi/ClientModeImpl;)V

    .line 7043
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mupdateCurrentConnectionInfo(Lcom/android/server/wifi/ClientModeImpl;)V

    .line 7044
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$msendNetworkChangeBroadcastWithCurrentState(Lcom/android/server/wifi/ClientModeImpl;)V

    .line 7045
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmLastBssid(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, v0, Lcom/android/server/wifi/NetworkConnectionEventInfo;->bssid:Ljava/lang/String;

    invoke-static {v1, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1bf

    .line 7046
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget-object v0, v0, Lcom/android/server/wifi/NetworkConnectionEventInfo;->bssid:Ljava/lang/String;

    invoke-static {v1, v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmLastBssid(Lcom/android/server/wifi/ClientModeImpl;Ljava/lang/String;)V

    .line 7048
    :cond_1bf
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmIsLinkedNetworkRoaming(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v0

    if-eqz v0, :cond_1e5

    .line 7049
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, v9}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmIsLinkedNetworkRoaming(Lcom/android/server/wifi/ClientModeImpl;Z)V

    .line 7050
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, v8}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmTargetNetworkId(Lcom/android/server/wifi/ClientModeImpl;I)V

    .line 7051
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmTargetWifiConfiguration(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/wifi/WifiConfiguration;)V

    .line 7052
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const-string v1, "AllowlistRoamingCompleted"

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->clearTargetBssid(Ljava/lang/String;)Z

    .line 7053
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    sget-object v1, Landroid/net/NetworkInfo$DetailedState;->CONNECTED:Landroid/net/NetworkInfo$DetailedState;

    invoke-static {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$msendNetworkChangeBroadcast(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/NetworkInfo$DetailedState;)V

    .line 7055
    :cond_1e5
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mcheckIfNeedDisconnectSecondaryWifi(Lcom/android/server/wifi/ClientModeImpl;)V

    .line 7056
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmApplicationQosPolicyRequestHandler(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->isFeatureEnabled()Z

    move-result v0

    if-eqz v0, :cond_5fd

    .line 7057
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmApplicationQosPolicyRequestHandler(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    .line 7058
    invoke-virtual {v2}, Lcom/android/server/wifi/ClientModeImpl;->mostRecentConnectionSupports11ax()Z

    move-result v2

    .line 7057
    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->queueAllPoliciesOnIface(Ljava/lang/String;Z)V

    goto/16 :goto_5fd

    .line 7027
    :sswitch_20d
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiP2pConnection(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiP2pConnection;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiP2pConnection;->shouldTemporarilyDisconnectWifi()Z

    move-result v0

    if-eqz v0, :cond_5fd

    .line 7028
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const/16 v1, 0x271d

    invoke-static {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmFrameworkDisconnectReasonOverride(Lcom/android/server/wifi/ClientModeImpl;I)V

    .line 7029
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessageAtFrontOfQueue(II)V
    invoke-static {v0, v4, v7}, Lcom/android/server/wifi/ClientModeImpl;->access$2400(Lcom/android/server/wifi/ClientModeImpl;II)V

    goto/16 :goto_5fd

    .line 6943
    :sswitch_227
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, p1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$misFromCurrentIpClientCallbacks(Lcom/android/server/wifi/ClientModeImpl;Landroid/os/Message;)Z

    move-result v0

    if-nez v0, :cond_231

    goto/16 :goto_5fd

    .line 6944
    :cond_231
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-virtual {v0}, Lcom/android/server/wifi/ClientModeImpl;->handlePostDhcpSetup()V

    goto/16 :goto_5fd

    .line 6937
    :sswitch_238
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmIpClient(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/wifi/x/android/net/ip/IpClientManager;

    move-result-object v0

    if-eqz v0, :cond_5fd

    .line 6938
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmIpClient(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/wifi/x/android/net/ip/IpClientManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/wifi/x/android/net/ip/IpClientManager;->completedPreDhcpAction()Z

    goto/16 :goto_5fd

    .line 6932
    :sswitch_24b
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, p1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$misFromCurrentIpClientCallbacks(Lcom/android/server/wifi/ClientModeImpl;Landroid/os/Message;)Z

    move-result v0

    if-nez v0, :cond_255

    goto/16 :goto_5fd

    .line 6933
    :cond_255
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-virtual {v0}, Lcom/android/server/wifi/ClientModeImpl;->handlePreDhcpSetup()V

    goto/16 :goto_5fd

    .line 7246
    :sswitch_25c
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmIpClient(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/wifi/x/android/net/ip/IpClientManager;

    move-result-object v0

    if-eqz v0, :cond_5fd

    .line 7247
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmIpClient(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/wifi/x/android/net/ip/IpClientManager;

    move-result-object v0

    iget v1, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/android/net/ip/IpClientManager;->removeKeepalivePacketFilter(I)Z

    goto/16 :goto_5fd

    .line 7218
    :sswitch_271
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmIpClient(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/wifi/x/android/net/ip/IpClientManager;

    move-result-object v0

    if-eqz v0, :cond_5fd

    .line 7219
    iget v0, p1, Landroid/os/Message;->arg1:I

    .line 7220
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    instance-of v2, v1, Landroid/net/NattKeepalivePacketData;

    if-eqz v2, :cond_28e

    .line 7221
    check-cast v1, Landroid/net/NattKeepalivePacketData;

    .line 7223
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmIpClient(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/wifi/x/android/net/ip/IpClientManager;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Lcom/android/wifi/x/android/net/ip/IpClientManager;->addKeepalivePacketFilter(ILandroid/net/NattKeepalivePacketData;)Z

    goto/16 :goto_5fd

    .line 7224
    :cond_28e
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v1

    .line 7236
    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz v1, :cond_2a7

    .line 7225
    instance-of v1, v2, Landroid/net/TcpKeepalivePacketData;

    if-eqz v1, :cond_5fd

    .line 7226
    check-cast v2, Landroid/net/TcpKeepalivePacketData;

    .line 7228
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmIpClient(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/wifi/x/android/net/ip/IpClientManager;

    move-result-object v1

    invoke-virtual {v1, v0, v2}, Lcom/android/wifi/x/android/net/ip/IpClientManager;->addKeepalivePacketFilter(ILandroid/net/TcpKeepalivePacketData;)Z

    goto/16 :goto_5fd

    .line 7236
    :cond_2a7
    check-cast v2, Landroid/net/KeepalivePacketData;

    .line 7237
    invoke-static {v2}, Lcom/android/wifi/x/android/net/util/KeepalivePacketDataUtil;->parseTcpKeepalivePacketData(Landroid/net/KeepalivePacketData;)Lcom/android/wifi/x/android/net/TcpKeepalivePacketDataParcelable;

    move-result-object v1

    if-eqz v1, :cond_5fd

    .line 7239
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmIpClient(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/wifi/x/android/net/ip/IpClientManager;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Lcom/android/wifi/x/android/net/ip/IpClientManager;->addKeepalivePacketFilter(ILcom/android/wifi/x/android/net/TcpKeepalivePacketDataParcelable;)Z

    goto/16 :goto_5fd

    .line 6958
    :sswitch_2ba
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, p1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$misFromCurrentIpClientCallbacks(Lcom/android/server/wifi/ClientModeImpl;Landroid/os/Message;)Z

    move-result v0

    if-nez v0, :cond_2c4

    goto/16 :goto_5fd

    .line 6959
    :cond_2c4
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mhandleIPv4Failure(Lcom/android/server/wifi/ClientModeImpl;)V

    .line 6960
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiLastResortWatchdog(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiLastResortWatchdog;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    .line 6961
    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetConnectingSsidInternal(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v1

    .line 6962
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmLastBssid(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    if-nez v2, :cond_2e4

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmTargetBssid(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v2

    goto :goto_2e8

    :cond_2e4
    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmLastBssid(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v2

    :goto_2e8
    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    .line 6964
    invoke-virtual {v3}, Lcom/android/server/wifi/ClientModeImpl;->isConnected()Z

    move-result v3

    .line 6960
    invoke-virtual {v0, v1, v2, v6, v3}, Lcom/android/server/wifi/WifiLastResortWatchdog;->noteConnectionFailureAndTriggerIfNeeded(Ljava/lang/String;Ljava/lang/String;IZ)Z

    goto/16 :goto_5fd

    .line 6952
    :sswitch_2f3
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, p1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$misFromCurrentIpClientCallbacks(Lcom/android/server/wifi/ClientModeImpl;Landroid/os/Message;)Z

    move-result v0

    if-nez v0, :cond_2fd

    goto/16 :goto_5fd

    .line 6953
    :cond_2fd
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/android/wifi/x/android/net/DhcpResultsParcelable;

    invoke-static {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mhandleIPv4Success(Lcom/android/server/wifi/ClientModeImpl;Lcom/android/wifi/x/android/net/DhcpResultsParcelable;)V

    .line 6954
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$msendNetworkChangeBroadcastWithCurrentState(Lcom/android/server/wifi/ClientModeImpl;)V

    goto/16 :goto_5fd

    .line 7208
    :sswitch_30d
    iget v0, p1, Landroid/os/Message;->arg1:I

    .line 7209
    iget v1, p1, Landroid/os/Message;->arg2:I

    .line 7210
    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Landroid/net/KeepalivePacketData;

    .line 7211
    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3, v0, v2, v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mstartWifiIPPacketOffload(Lcom/android/server/wifi/ClientModeImpl;ILandroid/net/KeepalivePacketData;I)I

    move-result v1

    .line 7212
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget-object v2, v2, Lcom/android/server/wifi/ClientModeImpl;->mNetworkAgent:Lcom/android/server/wifi/WifiNetworkAgent;

    if-eqz v2, :cond_5fd

    .line 7213
    invoke-virtual {v2, v0, v1}, Landroid/net/NetworkAgent;->sendSocketKeepaliveEvent(II)V

    goto/16 :goto_5fd

    .line 7017
    :sswitch_326
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, p1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$misFromCurrentIpClientCallbacks(Lcom/android/server/wifi/ClientModeImpl;Landroid/os/Message;)Z

    move-result v0

    if-nez v0, :cond_330

    goto/16 :goto_5fd

    .line 7018
    :cond_330
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiDiagnostics(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiDiagnostics;

    move-result-object v0

    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiDiagnostics;->triggerBugReportDataCapture(I)V

    .line 7020
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/android/wifi/x/android/net/networkstack/aidl/ip/ReachabilityLossInfoParcelable;

    iget v2, v2, Lcom/android/wifi/x/android/net/networkstack/aidl/ip/ReachabilityLossInfoParcelable;->reason:I

    invoke-virtual {v0, v1, v3, v2}, Lcom/android/server/wifi/WifiMetrics;->logAsynchronousEvent(Ljava/lang/String;II)V

    .line 7023
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/android/wifi/x/android/net/networkstack/aidl/ip/ReachabilityLossInfoParcelable;

    invoke-static {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mhandleIpReachabilityFailure(Lcom/android/server/wifi/ClientModeImpl;Lcom/android/wifi/x/android/net/networkstack/aidl/ip/ReachabilityLossInfoParcelable;)V

    goto/16 :goto_5fd

    .line 7001
    :sswitch_35b
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, p1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$misFromCurrentIpClientCallbacks(Lcom/android/server/wifi/ClientModeImpl;Landroid/os/Message;)Z

    move-result v0

    if-nez v0, :cond_365

    goto/16 :goto_5fd

    .line 7002
    :cond_365
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v0

    if-eqz v0, :cond_378

    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz v0, :cond_378

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/ClientModeImpl;->log(Ljava/lang/String;)V

    .line 7003
    :cond_378
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiDiagnostics(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiDiagnostics;

    move-result-object v0

    const/16 v1, 0x9

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiDiagnostics;->triggerBugReportDataCapture(I)V

    .line 7005
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, v7}, Lcom/android/server/wifi/WifiMetrics;->logWifiIsUnusableEvent(Ljava/lang/String;I)V

    .line 7007
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, v7, v8}, Lcom/android/server/wifi/WifiMetrics;->logAsynchronousEvent(Ljava/lang/String;II)V

    .line 7009
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiGlobals(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiGlobals;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiGlobals;->getIpReachabilityDisconnectEnabled()Z

    move-result v0

    .line 7012
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    if-eqz v0, :cond_3b4

    .line 7010
    invoke-static {v1, v8}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mhandleIpReachabilityLost(Lcom/android/server/wifi/ClientModeImpl;I)V

    goto/16 :goto_5fd

    .line 7012
    :cond_3b4
    const-string v0, "CMD_IP_REACHABILITY_LOST but disconnect disabled -- ignore"

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/ClientModeImpl;->logd(Ljava/lang/String;)V

    goto/16 :goto_5fd

    .line 6982
    :sswitch_3bb
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, p1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$misFromCurrentIpClientCallbacks(Lcom/android/server/wifi/ClientModeImpl;Landroid/os/Message;)Z

    move-result v0

    if-nez v0, :cond_3c5

    goto/16 :goto_5fd

    .line 6984
    :cond_3c5
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-virtual {v0}, Lcom/android/server/wifi/ClientModeImpl;->getWifiLinkLayerStats()Lcom/android/server/wifi/WifiLinkLayerStats;

    .line 6985
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mhandleIpConfigurationLost(Lcom/android/server/wifi/ClientModeImpl;)V

    .line 6986
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const/16 v1, 0xa

    invoke-static {v0, v1, v10, v9, v9}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mreportConnectionAttemptEnd(Lcom/android/server/wifi/ClientModeImpl;IIII)V

    .line 6990
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiLastResortWatchdog(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiLastResortWatchdog;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    .line 6991
    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetConnectingSsidInternal(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v1

    .line 6992
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmLastBssid(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    if-nez v2, :cond_3f1

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmTargetBssid(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v2

    goto :goto_3f5

    :cond_3f1
    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmLastBssid(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v2

    :goto_3f5
    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    .line 6994
    invoke-virtual {v3}, Lcom/android/server/wifi/ClientModeImpl;->isConnected()Z

    move-result v3

    .line 6990
    invoke-virtual {v0, v1, v2, v6, v3}, Lcom/android/server/wifi/WifiLastResortWatchdog;->noteConnectionFailureAndTriggerIfNeeded(Ljava/lang/String;Ljava/lang/String;IZ)Z

    .line 6995
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, v9, v10}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mhandleNetworkDisconnect(Lcom/android/server/wifi/ClientModeImpl;ZI)V

    .line 6997
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmDisconnectedState(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/wifi/x/com/android/internal/util/State;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/wifi/x/com/android/internal/util/IState;)V

    goto/16 :goto_5fd

    .line 6968
    :sswitch_40e
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, p1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$misFromCurrentIpClientCallbacks(Lcom/android/server/wifi/ClientModeImpl;Landroid/os/Message;)Z

    move-result v0

    if-nez v0, :cond_418

    goto/16 :goto_5fd

    .line 6969
    :cond_418
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetConnectedWifiConfigurationInternal(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-eqz v0, :cond_435

    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget-object v1, v0, Lcom/android/server/wifi/ClientModeImpl;->mNetworkAgent:Lcom/android/server/wifi/WifiNetworkAgent;

    if-nez v1, :cond_427

    goto :goto_435

    .line 6976
    :cond_427
    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mhandleSuccessfulIpConfiguration(Lcom/android/server/wifi/ClientModeImpl;)V

    .line 6977
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmL3ConnectedState(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/wifi/x/com/android/internal/util/State;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/wifi/x/com/android/internal/util/IState;)V

    goto/16 :goto_5fd

    .line 6972
    :cond_435
    :goto_435
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const/16 v1, 0x271e

    invoke-static {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmFrameworkDisconnectReasonOverride(Lcom/android/server/wifi/ClientModeImpl;I)V

    .line 6973
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessageAtFrontOfQueue(II)V
    invoke-static {v0, v4, v2}, Lcom/android/server/wifi/ClientModeImpl;->access$2300(Lcom/android/server/wifi/ClientModeImpl;II)V

    goto/16 :goto_5fd

    .line 7182
    :sswitch_443
    iget v0, p1, Landroid/os/Message;->arg1:I

    if-eq v0, v10, :cond_5fd

    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmLastNetworkId(Lcom/android/server/wifi/ClientModeImpl;)I

    move-result v0

    if-eq v0, v8, :cond_5fd

    .line 7184
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiConfigManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiConfigManager;

    move-result-object v0

    iget-object v4, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v4}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmLastNetworkId(Lcom/android/server/wifi/ClientModeImpl;)I

    move-result v4

    .line 7185
    invoke-virtual {v0, v4}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-nez v0, :cond_463

    goto/16 :goto_5fd

    .line 7189
    :cond_463
    iget-object v4, v0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    if-eqz v4, :cond_46e

    .line 7190
    invoke-virtual {v4}, Landroid/net/wifi/WifiEnterpriseConfig;->isAuthenticationSimBased()Z

    move-result v4

    if-eqz v4, :cond_46e

    move v9, v10

    .line 7191
    :cond_46e
    iget-object v4, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v4}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiCarrierInfoManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiCarrierInfoManager;

    move-result-object v4

    iget-object v5, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v5}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmLastSubId(Lcom/android/server/wifi/ClientModeImpl;)I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/android/server/wifi/WifiCarrierInfoManager;->isSimReady(I)Z

    move-result v4

    .line 7192
    iget v5, p1, Landroid/os/Message;->arg1:I

    if-ne v5, v1, :cond_486

    iget v1, v0, Landroid/net/wifi/WifiConfiguration;->carrierId:I

    if-ne v1, v8, :cond_48a

    :cond_486
    if-eqz v9, :cond_5fd

    if-nez v4, :cond_5fd

    .line 7195
    :cond_48a
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object v1

    iget-object v5, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v5}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5, v2, v3}, Lcom/android/server/wifi/WifiMetrics;->logStaEvent(Ljava/lang/String;II)V

    .line 7198
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmLastNetworkId(Lcom/android/server/wifi/ClientModeImpl;)I

    move-result v2

    invoke-static {v1, v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mremoveCurrentNetworkAndNativeData(Lcom/android/server/wifi/ClientModeImpl;I)V

    .line 7199
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$misPrimary(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v1

    if-eqz v1, :cond_5fd

    if-eqz v9, :cond_5fd

    if-nez v4, :cond_5fd

    .line 7200
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmSimRequiredNotifier(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/SimRequiredNotifier;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmLastSimBasedConnectionCarrierName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lcom/android/server/wifi/SimRequiredNotifier;->showSimRequiredNotification(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)V

    goto/16 :goto_5fd

    .line 7083
    :sswitch_4bf
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmEnableRssiPolling(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v0

    if-nez v0, :cond_5fd

    .line 7084
    invoke-direct {p0, v10}, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->updateLinkLayerStatsRssiDataStallScoreReport(Z)Lcom/android/server/wifi/WifiLinkLayerStats;

    goto/16 :goto_5fd

    .line 7091
    :sswitch_4cc
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_4e5

    .line 7092
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetTag(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiInfo.getBSSID() is null in L2ConnectedState!"

    invoke-static {v0, v1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_5fd

    .line 7095
    :cond_4e5
    iget v0, p1, Landroid/os/Message;->arg1:I

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmRssiPollToken(Lcom/android/server/wifi/ClientModeImpl;)I

    move-result v1

    if-ne v0, v1, :cond_5fd

    .line 7096
    invoke-direct {p0, v9}, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->updateLinkLayerStatsRssiDataStallScoreReport(Z)Lcom/android/server/wifi/WifiLinkLayerStats;

    .line 7097
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiScoreCard(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiScoreCard;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiScoreCard;->noteSignalPoll(Lcom/android/server/wifi/ExtendedWifiInfo;)V

    .line 7100
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$misPrimary(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v0

    if-eqz v0, :cond_520

    .line 7101
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiInjector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getActiveModeWarden()Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object v0

    .line 7102
    invoke-virtual {v0}, Lcom/android/server/wifi/ActiveModeWarden;->getDeviceMobilityState()I

    move-result v0

    .line 7103
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmRssiMonitor(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/RssiMonitor;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/RssiMonitor;->updatePollRssiInterval(I)V

    .line 7105
    :cond_520
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmRssiPollToken(Lcom/android/server/wifi/ClientModeImpl;)I

    move-result v1

    invoke-virtual {v0, v5, v1, v9}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(III)Landroid/os/Message;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiGlobals(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiGlobals;

    move-result-object v2

    .line 7106
    invoke-virtual {v2}, Lcom/android/server/wifi/WifiGlobals;->getPollRssiIntervalMillis()I

    move-result v2

    int-to-long v2, v2

    .line 7105
    invoke-virtual {v0, v1, v2, v3}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessageDelayed(Landroid/os/Message;J)V

    .line 7107
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$misPrimary(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v0

    if-eqz v0, :cond_5fd

    .line 7108
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiTrafficPoller(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiTrafficPoller;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v1

    iget-wide v1, v1, Lcom/android/server/wifi/ExtendedWifiInfo;->txSuccess:J

    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v3

    iget-wide v3, v3, Lcom/android/server/wifi/ExtendedWifiInfo;->rxSuccess:J

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/android/server/wifi/WifiTrafficPoller;->notifyOnDataActivity(JJ)V

    goto/16 :goto_5fd

    .line 7117
    :sswitch_55b
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mcleanWifiScore(Lcom/android/server/wifi/ClientModeImpl;)V

    .line 7118
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget v2, p1, Landroid/os/Message;->arg1:I

    if-ne v2, v10, :cond_568

    move v2, v10

    goto :goto_569

    :cond_568
    move v2, v9

    :goto_569
    invoke-static {v0, v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmEnableRssiPolling(Lcom/android/server/wifi/ClientModeImpl;Z)V

    .line 7119
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmRssiPollToken(Lcom/android/server/wifi/ClientModeImpl;)I

    move-result v2

    add-int/2addr v2, v10

    invoke-static {v0, v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmRssiPollToken(Lcom/android/server/wifi/ClientModeImpl;I)V

    .line 7120
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmEnableRssiPolling(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v0

    .line 7132
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    if-eqz v0, :cond_5da

    .line 7122
    invoke-static {v2, v8}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmLastSignalLevel(Lcom/android/server/wifi/ClientModeImpl;I)V

    .line 7123
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmFacade(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/FrameworkFacade;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/FrameworkFacade;->getTotalTxBytes()J

    move-result-wide v2

    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmFacade(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/FrameworkFacade;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/FrameworkFacade;->getMobileTxBytes()J

    move-result-wide v6

    sub-long/2addr v2, v6

    .line 7124
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmFacade(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/FrameworkFacade;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/FrameworkFacade;->getTotalRxBytes()J

    move-result-wide v6

    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmFacade(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/FrameworkFacade;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/FrameworkFacade;->getMobileRxBytes()J

    move-result-wide v11

    sub-long/2addr v6, v11

    .line 7125
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, v2, v3, v6, v7}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mupdateLinkLayerStatsRssiSpeedFrequencyCapabilities(Lcom/android/server/wifi/ClientModeImpl;JJ)Lcom/android/server/wifi/WifiLinkLayerStats;

    .line 7126
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmRssiPollToken(Lcom/android/server/wifi/ClientModeImpl;)I

    move-result v2

    invoke-virtual {v0, v5, v2, v9}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(III)Landroid/os/Message;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiGlobals(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiGlobals;

    move-result-object v3

    .line 7127
    invoke-virtual {v3}, Lcom/android/server/wifi/WifiGlobals;->getPollRssiIntervalMillis()I

    move-result v3

    int-to-long v3, v3

    .line 7126
    invoke-virtual {v0, v2, v3, v4}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessageDelayed(Landroid/os/Message;J)V

    .line 7128
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object v0

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Lcom/android/server/wifi/WifiMetrics;->logAsynchronousEvent(Ljava/lang/String;I)V

    goto :goto_5fd

    .line 7132
    :cond_5da
    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmRssiMonitor(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/RssiMonitor;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/RssiMonitor;->setShortPollRssiInterval()V

    .line 7133
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->removeMessages(I)V
    invoke-static {v0, v5}, Lcom/android/server/wifi/ClientModeImpl;->access$2500(Lcom/android/server/wifi/ClientModeImpl;I)V

    .line 7134
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, v6}, Lcom/android/server/wifi/WifiMetrics;->logAsynchronousEvent(Ljava/lang/String;I)V

    goto :goto_5fd

    .line 7178
    :sswitch_5f6
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const-string v1, " Ignore CMD_RECONNECT request because wifi is already connected"

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->log(Ljava/lang/String;)V

    :cond_5fd
    :goto_5fd
    move v9, v10

    :goto_5fe
    if-ne v9, v10, :cond_605

    .line 7289
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$L2ConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, p1, p0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mlogStateAndMessage(Lcom/android/server/wifi/ClientModeImpl;Landroid/os/Message;Lcom/android/wifi/x/com/android/internal/util/State;)V

    :cond_605
    return v9

    :sswitch_data_606
    .sparse-switch
        0x2004a -> :sswitch_5f6
        0x20052 -> :sswitch_55b
        0x20053 -> :sswitch_4cc
        0x20054 -> :sswitch_4bf
        0x20065 -> :sswitch_443
        0x2008a -> :sswitch_40e
        0x2008b -> :sswitch_3bb
        0x20095 -> :sswitch_35b
        0x20096 -> :sswitch_326
        0x200a0 -> :sswitch_30d
        0x200c8 -> :sswitch_2f3
        0x200c9 -> :sswitch_2ba
        0x200d1 -> :sswitch_271
        0x200d2 -> :sswitch_25c
        0x200ff -> :sswitch_24b
        0x20100 -> :sswitch_238
        0x20101 -> :sswitch_227
        0x2300c -> :sswitch_20d
        0x24003 -> :sswitch_15f
        0x2402d -> :sswitch_96
        0x2404d -> :sswitch_4a
        0x2404f -> :sswitch_16
    .end sparse-switch
.end method
