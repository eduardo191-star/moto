.class Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;
.super Ljava/lang/Object;
.source "WifiScoreReport.java"

# interfaces
.implements Landroid/net/wifi/WifiManager$ScoreUpdateObserver;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiScoreReport;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/WifiScoreReport;)V
    .registers 2

    .line 163
    iput-object p1, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/WifiScoreReport;Lcom/android/server/wifi/WifiScoreReport-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;-><init>(Lcom/android/server/wifi/WifiScoreReport;)V

    return-void
.end method


# virtual methods
.method public blocklistCurrentBssid(I)V
    .registers 5

    .line 343
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {v0}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmWifiConnectedNetworkScorerHolder(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;

    move-result-object v0

    const-string v1, "WifiScoreReport"

    if-eqz v0, :cond_78

    const/4 v0, -0x1

    if-eq p1, v0, :cond_78

    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {v0}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmSessionIdNoReset(Lcom/android/server/wifi/WifiScoreReport;)I

    move-result v0

    if-eq p1, v0, :cond_16

    goto :goto_78

    .line 351
    :cond_16
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p1}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmIsExternalScorerDryRun(Lcom/android/server/wifi/WifiScoreReport;)Z

    move-result p1

    if-eqz p1, :cond_1f

    goto :goto_77

    .line 354
    :cond_1f
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p1}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmAdaptiveConnectivityEnabledSettingObserver(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;->get()Z

    move-result p1

    if-eqz p1, :cond_6a

    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p1}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmWifiSettingsStore(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/WifiSettingsStore;

    move-result-object p1

    .line 355
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiSettingsStore;->isWifiScoringEnabled()Z

    move-result p1

    if-nez p1, :cond_38

    goto :goto_6a

    .line 361
    :cond_38
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p1}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmWifiInfoNoReset(Lcom/android/server/wifi/WifiScoreReport;)Landroid/net/wifi/WifiInfo;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_77

    .line 362
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p1}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmWifiBlocklistMonitor(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/WifiBlocklistMonitor;

    move-result-object p1

    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {v0}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmWifiInfoNoReset(Lcom/android/server/wifi/WifiScoreReport;)Landroid/net/wifi/WifiInfo;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {v1}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmCurrentWifiConfiguration(Lcom/android/server/wifi/WifiScoreReport;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v1

    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p0}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmWifiInfoNoReset(Lcom/android/server/wifi/WifiScoreReport;)Landroid/net/wifi/WifiInfo;

    move-result-object p0

    .line 365
    invoke-virtual {p0}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result p0

    const/16 v2, 0xb

    .line 362
    invoke-virtual {p1, v0, v1, v2, p0}, Lcom/android/server/wifi/WifiBlocklistMonitor;->handleBssidConnectionFailure(Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;II)Z

    return-void

    .line 356
    :cond_6a
    :goto_6a
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p0}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/WifiScoreReport;)Z

    move-result p0

    if-eqz p0, :cond_77

    .line 357
    const-string p0, "Wifi scoring disabled - Cannot blocklist current BSSID"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_77
    :goto_77
    return-void

    .line 346
    :cond_78
    :goto_78
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Ignoring stale/invalid external input for blocklisting sessionId="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " mSessionIdNoReset="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p0}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmSessionIdNoReset(Lcom/android/server/wifi/WifiScoreReport;)I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public notifyScoreUpdate(II)V
    .registers 11

    .line 166
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {v0}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmWifiConnectedNetworkScorerHolder(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;

    move-result-object v0

    if-eqz v0, :cond_13

    const/4 v0, -0x1

    if-eq p1, v0, :cond_13

    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    .line 168
    invoke-static {v0}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$mgetCurrentSessionId(Lcom/android/server/wifi/WifiScoreReport;)I

    move-result v0

    if-eq p1, v0, :cond_15

    :cond_13
    move v7, p2

    goto :goto_3c

    .line 175
    :cond_15
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p1}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmIsExternalScorerDryRun(Lcom/android/server/wifi/WifiScoreReport;)Z

    move-result p1

    if-eqz p1, :cond_1e

    goto :goto_3b

    .line 178
    :cond_1e
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p1}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmClock(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/Clock;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide v1

    .line 179
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result p1

    if-eqz p1, :cond_3b

    .line 180
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    iput p2, v0, Lcom/android/server/wifi/WifiScoreReport;->mLegacyIntScore:I

    const/4 v5, -0x1

    .line 182
    const-string v6, "NA"

    const/4 v3, -0x1

    const/4 v4, -0x1

    move v7, p2

    invoke-static/range {v0 .. v7}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$mupdateWifiMetrics(Lcom/android/server/wifi/WifiScoreReport;JIIILjava/lang/String;I)V

    :cond_3b
    :goto_3b
    return-void

    .line 169
    :goto_3c
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Ignoring stale/invalid external score sessionId="

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " currentSessionId="

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    .line 171
    invoke-static {p0}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$mgetCurrentSessionId(Lcom/android/server/wifi/WifiScoreReport;)I

    move-result p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " score="

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 169
    const-string p1, "WifiScoreReport"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public notifyStatusUpdate(IZ)V
    .registers 6

    .line 258
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {v0}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmWifiConnectedNetworkScorerHolder(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;

    move-result-object v0

    const-string v1, "WifiScoreReport"

    if-eqz v0, :cond_123

    const/4 v0, -0x1

    if-eq p1, v0, :cond_123

    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    .line 260
    invoke-static {v0}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$mgetCurrentSessionId(Lcom/android/server/wifi/WifiScoreReport;)I

    move-result v0

    if-eq p1, v0, :cond_17

    goto/16 :goto_123

    .line 267
    :cond_17
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    .line 268
    invoke-static {p1, p2}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$mconvertToPredictionStatusForEvaluation(Lcom/android/server/wifi/WifiScoreReport;Z)I

    move-result v0

    invoke-static {p1, v0}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fputmExternalScorerPredictionStatusForEvaluation(Lcom/android/server/wifi/WifiScoreReport;I)V

    .line 269
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p1}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmIsUsable(Lcom/android/server/wifi/WifiScoreReport;)Z

    move-result p1

    if-eq p1, p2, :cond_47

    .line 270
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "notifyStatusUpdate: isUsable changed from "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {v0}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmIsUsable(Lcom/android/server/wifi/WifiScoreReport;)Z

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " to "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 273
    :cond_47
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p1}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmIsExternalScorerDryRun(Lcom/android/server/wifi/WifiScoreReport;)Z

    move-result p1

    if-eqz p1, :cond_50

    goto :goto_61

    .line 276
    :cond_50
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p1}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmNetworkAgent(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/WifiNetworkAgent;

    move-result-object p1

    if-nez p1, :cond_59

    goto :goto_61

    .line 279
    :cond_59
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p1}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmShouldReduceNetworkScore(Lcom/android/server/wifi/WifiScoreReport;)Z

    move-result p1

    if-eqz p1, :cond_62

    :goto_61
    return-void

    .line 282
    :cond_62
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p1}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmIsUsable(Lcom/android/server/wifi/WifiScoreReport;)Z

    move-result p1

    if-nez p1, :cond_86

    if-eqz p2, :cond_86

    .line 284
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p1}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmContext(Lcom/android/server/wifi/WifiScoreReport;)Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f05006e

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    .line 286
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {v0}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmWifiConnectivityManager(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/WifiConnectivityManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->disableNetworkSwitchDialog(I)V

    .line 288
    :cond_86
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p1, p2}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fputmIsUsable(Lcom/android/server/wifi/WifiScoreReport;Z)V

    .line 290
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p1}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmAdaptiveConnectivityEnabledSettingObserver(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;->get()Z

    move-result p1

    if-eqz p1, :cond_a3

    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p1}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmWifiSettingsStore(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/WifiSettingsStore;

    move-result-object p1

    .line 291
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiSettingsStore;->isWifiScoringEnabled()Z

    move-result p1

    if-nez p1, :cond_b6

    .line 292
    :cond_a3
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fputmIsUsable(Lcom/android/server/wifi/WifiScoreReport;Z)V

    .line 293
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p1}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/WifiScoreReport;)Z

    move-result p1

    if-eqz p1, :cond_b6

    .line 294
    const-string p1, "Wifi scoring disabled - Notify that Wifi is usable"

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 300
    :cond_b6
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result p1

    if-eqz p1, :cond_de

    .line 301
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p1}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmNetworkAgent(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/WifiNetworkAgent;

    move-result-object p1

    iget-object p2, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    iget v0, p2, Lcom/android/server/wifi/WifiScoreReport;->mLegacyIntScore:I

    invoke-static {p2}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmIsUsable(Lcom/android/server/wifi/WifiScoreReport;)Z

    move-result v2

    invoke-static {p2, v0, v2}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$mgetNetworkScore(Lcom/android/server/wifi/WifiScoreReport;IZ)Landroid/net/NetworkScore;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/net/NetworkAgent;->sendNetworkScore(Landroid/net/NetworkScore;)V

    .line 302
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p1}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmIsUsable(Lcom/android/server/wifi/WifiScoreReport;)Z

    move-result p1

    if-nez p1, :cond_de

    .line 303
    const-string p1, "Wifi is set to exiting by the external scorer"

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 306
    :cond_de
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p1}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object p1

    iget-object p2, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p2}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmIsUsable(Lcom/android/server/wifi/WifiScoreReport;)Z

    move-result p2

    invoke-virtual {p1, p2}, Lcom/android/server/wifi/ExtendedWifiInfo;->setUsable(Z)V

    .line 307
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p1}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmNetworkPreEvaluationManager(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/NetworkPreEvaluationManager;

    move-result-object p1

    iget-object p2, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p2}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmCurrentWifiConfiguration(Lcom/android/server/wifi/WifiScoreReport;)Landroid/net/wifi/WifiConfiguration;

    move-result-object p2

    .line 308
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {v0}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmIsUsable(Lcom/android/server/wifi/WifiScoreReport;)Z

    move-result v0

    .line 307
    invoke-virtual {p1, p2, v0}, Lcom/android/server/wifi/NetworkPreEvaluationManager;->stopPreEvaluation(Ljava/lang/String;Z)V

    .line 309
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p1}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object p1

    iget-object p2, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p2}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/WifiScoreReport;)Ljava/lang/String;

    move-result-object p2

    .line 310
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p0}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmIsUsable(Lcom/android/server/wifi/WifiScoreReport;)Z

    move-result p0

    if-eqz p0, :cond_11d

    sget-object p0, Lcom/android/server/wifi/WifiMetrics$WifiUsabilityState;->USABLE:Lcom/android/server/wifi/WifiMetrics$WifiUsabilityState;

    goto :goto_11f

    .line 311
    :cond_11d
    sget-object p0, Lcom/android/server/wifi/WifiMetrics$WifiUsabilityState;->UNUSABLE:Lcom/android/server/wifi/WifiMetrics$WifiUsabilityState;

    .line 309
    :goto_11f
    invoke-virtual {p1, p2, p0}, Lcom/android/server/wifi/WifiMetrics;->setScorerPredictedWifiUsabilityState(Ljava/lang/String;Lcom/android/server/wifi/WifiMetrics$WifiUsabilityState;)V

    return-void

    .line 261
    :cond_123
    :goto_123
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Ignoring stale/invalid external status sessionId="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " currentSessionId="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    .line 263
    invoke-static {p0}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$mgetCurrentSessionId(Lcom/android/server/wifi/WifiScoreReport;)I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " isUsable="

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 261
    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public requestNudOperation(I)V
    .registers 8

    .line 316
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {v0}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmWifiConnectedNetworkScorerHolder(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;

    move-result-object v0

    const-string v1, "WifiScoreReport"

    if-eqz v0, :cond_75

    const/4 v0, -0x1

    if-eq p1, v0, :cond_75

    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    .line 318
    invoke-static {v0}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$mgetCurrentSessionId(Lcom/android/server/wifi/WifiScoreReport;)I

    move-result v0

    if-eq p1, v0, :cond_16

    goto :goto_75

    .line 324
    :cond_16
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p1}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmIsExternalScorerDryRun(Lcom/android/server/wifi/WifiScoreReport;)Z

    move-result p1

    if-eqz p1, :cond_1f

    goto :goto_74

    .line 327
    :cond_1f
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p1}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmAdaptiveConnectivityEnabledSettingObserver(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;->get()Z

    move-result p1

    if-eqz p1, :cond_67

    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p1}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmWifiSettingsStore(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/WifiSettingsStore;

    move-result-object p1

    .line 328
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiSettingsStore;->isWifiScoringEnabled()Z

    move-result p1

    if-nez p1, :cond_38

    goto :goto_67

    .line 334
    :cond_38
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p1}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmNudYes(Lcom/android/server/wifi/WifiScoreReport;)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-static {p1, v0}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fputmNudYes(Lcom/android/server/wifi/WifiScoreReport;I)V

    .line 335
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p1}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmConnectedScorerHelper(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/ConnectedScorerHelper;

    move-result-object v0

    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p1}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmIpClientManager(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/wifi/x/android/net/ip/IpClientManager;

    move-result-object v1

    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    iget-wide v2, p1, Lcom/android/server/wifi/WifiScoreReport;->mLastNudCheckTimeMs:J

    invoke-static {p1}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmClock(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/Clock;

    move-result-object p1

    .line 336
    invoke-virtual {p1}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide v4

    .line 335
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/wifi/ConnectedScorerHelper;->checkNudIfNeeded(Lcom/android/wifi/x/android/net/ip/IpClientManager;JJ)Z

    move-result p1

    if-eqz p1, :cond_74

    .line 337
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiScoreReport;->noteNudCheck()V

    return-void

    .line 329
    :cond_67
    :goto_67
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p0}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/WifiScoreReport;)Z

    move-result p0

    if-eqz p0, :cond_74

    .line 330
    const-string p0, "Wifi scoring disabled - Cannot request a NUD operation"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_74
    :goto_74
    return-void

    .line 319
    :cond_75
    :goto_75
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Ignoring stale/invalid external input for NUD triggering sessionId="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " currentSessionId="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    .line 321
    invoke-static {p0}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$mgetCurrentSessionId(Lcom/android/server/wifi/WifiScoreReport;)I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 319
    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public setPreEvaluationEnabled(Z)V
    .registers 4

    .line 395
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {v0}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmWifiConnectedNetworkScorerHolder(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;

    move-result-object v0

    const-string v1, "WifiScoreReport"

    if-nez v0, :cond_10

    .line 396
    const-string p0, "Ignoring stale/invalid external input for setPreEvaluationEnabled"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 399
    :cond_10
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {v0}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmIsExternalScorerDryRun(Lcom/android/server/wifi/WifiScoreReport;)Z

    move-result v0

    if-eqz v0, :cond_19

    goto :goto_53

    .line 402
    :cond_19
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {v0}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmAdaptiveConnectivityEnabledSettingObserver(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;->get()Z

    move-result v0

    if-eqz v0, :cond_46

    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {v0}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmWifiSettingsStore(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/WifiSettingsStore;

    move-result-object v0

    .line 403
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiSettingsStore;->isWifiScoringEnabled()Z

    move-result v0

    if-nez v0, :cond_32

    goto :goto_46

    .line 409
    :cond_32
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {v0}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmNetworkPreEvaluationManager(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/NetworkPreEvaluationManager;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p0}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmCurrentWifiConfiguration(Lcom/android/server/wifi/WifiScoreReport;)Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    .line 410
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, p1}, Lcom/android/server/wifi/NetworkPreEvaluationManager;->setPreEvaluationEnabled(Ljava/lang/String;Z)V

    return-void

    .line 404
    :cond_46
    :goto_46
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p0}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/WifiScoreReport;)Z

    move-result p0

    if-eqz p0, :cond_53

    .line 405
    const-string p0, "Wifi scoring disabled - Cannot set preEvaluationEnabled"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_53
    :goto_53
    return-void
.end method

.method public triggerUpdateOfWifiUsabilityStats(I)V
    .registers 11

    .line 189
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {v0}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmWifiConnectedNetworkScorerHolder(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;

    move-result-object v0

    if-eqz v0, :cond_118

    const/4 v0, -0x1

    if-eq p1, v0, :cond_118

    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    .line 191
    invoke-static {v0}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$mgetCurrentSessionId(Lcom/android/server/wifi/WifiScoreReport;)I

    move-result v0

    if-ne p1, v0, :cond_118

    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {v0}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/WifiScoreReport;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1d

    goto/16 :goto_118

    .line 199
    :cond_1d
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p1}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmIsExternalScorerDryRun(Lcom/android/server/wifi/WifiScoreReport;)Z

    move-result p1

    if-eqz p1, :cond_26

    return-void

    .line 202
    :cond_26
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p1}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/WifiNative;

    move-result-object p1

    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {v0}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/WifiScoreReport;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/server/wifi/WifiNative;->getWifiLinkLayerStats(Ljava/lang/String;)Lcom/android/server/wifi/WifiLinkLayerStats;

    move-result-object v4

    .line 207
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p1}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/WifiNative;

    move-result-object p1

    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {v0}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/WifiScoreReport;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/server/wifi/WifiNative;->signalPoll(Ljava/lang/String;)Lcom/android/server/wifi/WifiSignalPollResults;

    move-result-object p1

    if-eqz p1, :cond_dd

    .line 209
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiSignalPollResults;->getRssi()I

    move-result v0

    invoke-static {v0}, Lcom/android/server/wifi/util/RssiUtil;->calculateAdjustedRssi(I)I

    move-result v0

    .line 210
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiSignalPollResults;->getTxLinkSpeed()I

    move-result v1

    .line 211
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiSignalPollResults;->getFrequency()I

    move-result v2

    .line 212
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiSignalPollResults;->getRxLinkSpeed()I

    move-result v3

    .line 215
    iget-object v5, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {v5}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v5

    invoke-virtual {v5}, Landroid/net/wifi/WifiInfo;->getAffiliatedMloLinks()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_6a
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_a6

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/net/wifi/MloLink;

    .line 216
    invoke-virtual {v6}, Landroid/net/wifi/MloLink;->getLinkId()I

    move-result v7

    .line 217
    invoke-virtual {p1, v7}, Lcom/android/server/wifi/WifiSignalPollResults;->getRssi(I)I

    move-result v8

    invoke-virtual {v6, v8}, Landroid/net/wifi/MloLink;->setRssi(I)V

    .line 218
    invoke-virtual {p1, v7}, Lcom/android/server/wifi/WifiSignalPollResults;->getTxLinkSpeed(I)I

    move-result v8

    invoke-virtual {v6, v8}, Landroid/net/wifi/MloLink;->setTxLinkSpeedMbps(I)V

    .line 219
    invoke-virtual {p1, v7}, Lcom/android/server/wifi/WifiSignalPollResults;->getRxLinkSpeed(I)I

    move-result v8

    invoke-virtual {v6, v8}, Landroid/net/wifi/MloLink;->setRxLinkSpeedMbps(I)V

    .line 221
    invoke-virtual {p1, v7}, Lcom/android/server/wifi/WifiSignalPollResults;->getFrequency(I)I

    move-result v8

    .line 220
    invoke-static {v8}, Landroid/net/wifi/ScanResult;->convertFrequencyMhzToChannelIfSupported(I)I

    move-result v8

    invoke-virtual {v6, v8}, Landroid/net/wifi/MloLink;->setChannel(I)V

    .line 222
    invoke-virtual {p1, v7}, Lcom/android/server/wifi/WifiSignalPollResults;->getFrequency(I)I

    move-result v7

    invoke-static {v7}, Landroid/net/wifi/ScanResult;->toBand(I)I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/net/wifi/MloLink;->setBand(I)V

    goto :goto_6a

    :cond_a6
    const/16 p1, -0x7f

    if-le v0, p1, :cond_b3

    .line 226
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p1}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/android/server/wifi/ExtendedWifiInfo;->setRssi(I)V

    :cond_b3
    if-lez v1, :cond_c7

    .line 232
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p1}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/android/server/wifi/ExtendedWifiInfo;->setLinkSpeed(I)V

    .line 233
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p1}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/android/server/wifi/ExtendedWifiInfo;->setTxLinkSpeedMbps(I)V

    :cond_c7
    if-lez v3, :cond_d2

    .line 239
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p1}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object p1

    invoke-virtual {p1, v3}, Lcom/android/server/wifi/ExtendedWifiInfo;->setRxLinkSpeedMbps(I)V

    :cond_d2
    if-lez v2, :cond_dd

    .line 242
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p1}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object p1

    invoke-virtual {p1, v2}, Lcom/android/server/wifi/ExtendedWifiInfo;->setFrequency(I)V

    .line 247
    :cond_dd
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p1}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object v1

    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p1}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/WifiScoreReport;)Ljava/lang/String;

    move-result-object v2

    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p1}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v3

    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 248
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/wifi/WifiMetrics;->buildStatsEntry(Ljava/lang/String;Landroid/net/wifi/WifiInfo;Lcom/android/server/wifi/WifiLinkLayerStats;ZI)Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;

    move-result-object p1

    .line 249
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {v0}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {v1}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v1

    .line 250
    invoke-virtual {v0, p1, v4, v1}, Lcom/android/server/wifi/WifiMetrics;->createNewWifiUsabilityStatsEntryParcelable(Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;Lcom/android/server/wifi/WifiLinkLayerStats;Landroid/net/wifi/WifiInfo;)Landroid/net/wifi/WifiUsabilityStatsEntry;

    move-result-object v0

    .line 252
    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {v1}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object v1

    invoke-virtual {v1, p1, v0}, Lcom/android/server/wifi/WifiMetrics;->sendWifiUsabilityStats(Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;Landroid/net/wifi/WifiUsabilityStatsEntry;)V

    .line 253
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p0}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiMetrics;->addWifiUsabilityStatsEntries(Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;)V

    return-void

    .line 193
    :cond_118
    :goto_118
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Ignoring triggerUpdateOfWifiUsabilityStats sessionId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " currentSessionId="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    .line 195
    invoke-static {p1}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$mgetCurrentSessionId(Lcom/android/server/wifi/WifiScoreReport;)I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " interfaceName="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p0}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/WifiScoreReport;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 193
    const-string p1, "WifiScoreReport"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public unblockAllBssids()V
    .registers 3

    .line 371
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {v0}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmWifiConnectedNetworkScorerHolder(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;

    move-result-object v0

    const-string v1, "WifiScoreReport"

    if-nez v0, :cond_10

    .line 372
    const-string p0, "Ignoring stale/invalid external input for unblocking all BSSIDs"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 375
    :cond_10
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {v0}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmIsExternalScorerDryRun(Lcom/android/server/wifi/WifiScoreReport;)Z

    move-result v0

    if-eqz v0, :cond_19

    goto :goto_63

    .line 378
    :cond_19
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {v0}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmAdaptiveConnectivityEnabledSettingObserver(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;->get()Z

    move-result v0

    if-eqz v0, :cond_56

    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {v0}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmWifiSettingsStore(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/WifiSettingsStore;

    move-result-object v0

    .line 379
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiSettingsStore;->isWifiScoringEnabled()Z

    move-result v0

    if-nez v0, :cond_32

    goto :goto_56

    .line 385
    :cond_32
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {v0}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmWifiBlocklistMonitor(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/WifiBlocklistMonitor;

    move-result-object v0

    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiBlocklistMonitor;->clearBssidBlocklistForReason(I)V

    .line 387
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {v0}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getNetworkId()I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_63

    .line 389
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p0}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmWifiConnectivityManager(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/WifiConnectivityManager;

    move-result-object p0

    sget-object v0, Lcom/android/server/wifi/ClientModeImpl;->WIFI_WORK_SOURCE:Landroid/os/WorkSource;

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->forceConnectivityScan(Landroid/os/WorkSource;)V

    return-void

    .line 380
    :cond_56
    :goto_56
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;->this$0:Lcom/android/server/wifi/WifiScoreReport;

    invoke-static {p0}, Lcom/android/server/wifi/WifiScoreReport;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/WifiScoreReport;)Z

    move-result p0

    if-eqz p0, :cond_63

    .line 381
    const-string p0, "Wifi scoring disabled - Cannot blocklist current BSSID"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_63
    :goto_63
    return-void
.end method
