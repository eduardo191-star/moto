.class public Lcom/android/server/wifi/WifiScoreReport;
.super Ljava/lang/Object;
.source "WifiScoreReport.java"


# static fields
.field static final LINGERING_SCORE:I = 0x1


# instance fields
.field private final mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

.field private final mAdaptiveConnectivityEnabledSettingObserver:Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;

.field private mAospScorerPredictionStatusForEvaluation:I

.field private final mClock:Lcom/android/server/wifi/Clock;

.field private final mConnectedScorerHelper:Lcom/android/server/wifi/ConnectedScorerHelper;

.field private final mContext:Landroid/content/Context;

.field private mCurrentRole:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

.field private mCurrentWifiConfiguration:Landroid/net/wifi/WifiConfiguration;

.field private final mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

.field private final mExternalScoreUpdateObserverProxy:Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;

.field private mExternalScorerPredictionStatusForEvaluation:I

.field private final mInterfaceName:Ljava/lang/String;

.field private mIpClientManager:Lcom/android/wifi/x/android/net/ip/IpClientManager;

.field private mIsExternalScorerDryRun:Z

.field private mIsUsable:Z

.field private mIsUserSelected:Z

.field private mLastInternalScorerType:I

.field mLastLowScoreScanTimestampMs:J

.field mLastNudCheckTimeMs:J

.field private mLastScoreBreachLowTimeMillis:J

.field mLegacyIntScore:I

.field private mLinkMetricsHistory:Ljava/util/LinkedList;

.field private mMlConnectedScorer:Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;

.field private mNetworkAgent:Lcom/android/server/wifi/WifiNetworkAgent;

.field private final mNetworkPreEvaluationManager:Lcom/android/server/wifi/NetworkPreEvaluationManager;

.field private mNudCount:I

.field private mNudYes:I

.field private final mScoreUpdateObserverCallback:Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;

.field private final mScoringParams:Lcom/android/server/wifi/ScoringParams;

.field private mSessionIdNoReset:I

.field private mSessionNumber:I

.field private mShouldReduceNetworkScore:Z

.field mVelocityBasedConnectedScorer:Lcom/android/server/wifi/VelocityBasedConnectedScorer;

.field private mVerboseLoggingEnabled:Z

.field private final mWifiBlocklistMonitor:Lcom/android/server/wifi/WifiBlocklistMonitor;

.field private final mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

.field private mWifiConnectedNetworkScorerHolder:Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;

.field private final mWifiConnectivityManager:Lcom/android/server/wifi/WifiConnectivityManager;

.field private final mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

.field private final mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

.field private final mWifiInfoNoReset:Landroid/net/wifi/WifiInfo;

.field private final mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

.field private final mWifiNative:Lcom/android/server/wifi/WifiNative;

.field private final mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

.field private final mWifiSettingsStore:Lcom/android/server/wifi/WifiSettingsStore;

.field private final mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;


# direct methods
.method public static synthetic $r8$lambda$6AwYR7rNGtZIfmUbMoOtxap41h4(Lcom/android/server/wifi/WifiScoreReport;ILjava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiScoreReport;->lambda$setWifiConnectedNetworkScorer$0(ILjava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmAdaptiveConnectivityEnabledSettingObserver(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreReport;->mAdaptiveConnectivityEnabledSettingObserver:Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmClock(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/Clock;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreReport;->mClock:Lcom/android/server/wifi/Clock;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmConnectedScorerHelper(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/ConnectedScorerHelper;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreReport;->mConnectedScorerHelper:Lcom/android/server/wifi/ConnectedScorerHelper;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmContext(Lcom/android/server/wifi/WifiScoreReport;)Landroid/content/Context;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreReport;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCurrentWifiConfiguration(Lcom/android/server/wifi/WifiScoreReport;)Landroid/net/wifi/WifiConfiguration;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreReport;->mCurrentWifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/WifiScoreReport;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreReport;->mInterfaceName:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIpClientManager(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/wifi/x/android/net/ip/IpClientManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreReport;->mIpClientManager:Lcom/android/wifi/x/android/net/ip/IpClientManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsExternalScorerDryRun(Lcom/android/server/wifi/WifiScoreReport;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiScoreReport;->mIsExternalScorerDryRun:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsUsable(Lcom/android/server/wifi/WifiScoreReport;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiScoreReport;->mIsUsable:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmNetworkAgent(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/WifiNetworkAgent;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreReport;->mNetworkAgent:Lcom/android/server/wifi/WifiNetworkAgent;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmNetworkPreEvaluationManager(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/NetworkPreEvaluationManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreReport;->mNetworkPreEvaluationManager:Lcom/android/server/wifi/NetworkPreEvaluationManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmNudYes(Lcom/android/server/wifi/WifiScoreReport;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/wifi/WifiScoreReport;->mNudYes:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmSessionIdNoReset(Lcom/android/server/wifi/WifiScoreReport;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/wifi/WifiScoreReport;->mSessionIdNoReset:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmShouldReduceNetworkScore(Lcom/android/server/wifi/WifiScoreReport;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiScoreReport;->mShouldReduceNetworkScore:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/WifiScoreReport;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiScoreReport;->mVerboseLoggingEnabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiBlocklistMonitor(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/WifiBlocklistMonitor;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiBlocklistMonitor:Lcom/android/server/wifi/WifiBlocklistMonitor;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiConnectedNetworkScorerHolder(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiConnectedNetworkScorerHolder:Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiConnectivityManager(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/WifiConnectivityManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiConnectivityManager:Lcom/android/server/wifi/WifiConnectivityManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/ExtendedWifiInfo;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiInfoNoReset(Lcom/android/server/wifi/WifiScoreReport;)Landroid/net/wifi/WifiInfo;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiInfoNoReset:Landroid/net/wifi/WifiInfo;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/WifiMetrics;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiNative(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/WifiNative;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiSettingsStore(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/WifiSettingsStore;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiSettingsStore:Lcom/android/server/wifi/WifiSettingsStore;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiThreadRunner(Lcom/android/server/wifi/WifiScoreReport;)Lcom/android/server/wifi/WifiThreadRunner;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmExternalScorerPredictionStatusForEvaluation(Lcom/android/server/wifi/WifiScoreReport;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/wifi/WifiScoreReport;->mExternalScorerPredictionStatusForEvaluation:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIsUsable(Lcom/android/server/wifi/WifiScoreReport;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiScoreReport;->mIsUsable:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmNudYes(Lcom/android/server/wifi/WifiScoreReport;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/wifi/WifiScoreReport;->mNudYes:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmSessionIdNoReset(Lcom/android/server/wifi/WifiScoreReport;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/wifi/WifiScoreReport;->mSessionIdNoReset:I

    return-void
.end method

.method static bridge synthetic -$$Nest$mconvertToPredictionStatusForEvaluation(Lcom/android/server/wifi/WifiScoreReport;Z)I
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiScoreReport;->convertToPredictionStatusForEvaluation(Z)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mgetCurrentSessionId(Lcom/android/server/wifi/WifiScoreReport;)I
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiScoreReport;->getCurrentSessionId()I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mgetNetworkScore(Lcom/android/server/wifi/WifiScoreReport;IZ)Landroid/net/NetworkScore;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiScoreReport;->getNetworkScore(IZ)Landroid/net/NetworkScore;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mrevertToDefaultConnectedScorer(Lcom/android/server/wifi/WifiScoreReport;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiScoreReport;->revertToDefaultConnectedScorer()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateWifiMetrics(Lcom/android/server/wifi/WifiScoreReport;JIIILjava/lang/String;I)V
    .registers 8

    .line 0
    invoke-direct/range {p0 .. p7}, Lcom/android/server/wifi/WifiScoreReport;->updateWifiMetrics(JIIILjava/lang/String;I)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/ScoringParams;Lcom/android/server/wifi/Clock;Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/ExtendedWifiInfo;Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/WifiBlocklistMonitor;Lcom/android/server/wifi/WifiThreadRunner;Lcom/android/server/wifi/WifiScoreCard;Lcom/android/server/wifi/DeviceConfigFacade;Landroid/content/Context;Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;Ljava/lang/String;Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;Lcom/android/server/wifi/WifiSettingsStore;Lcom/android/server/wifi/WifiGlobals;Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/WifiConnectivityManager;Lcom/android/server/wifi/WifiConfigManager;Lcom/android/server/wifi/ConnectedScorerHelper;Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;Lcom/android/server/wifi/NetworkPreEvaluationManager;)V
    .registers 30

    move-object/from16 v0, p12

    move-object/from16 v1, p15

    move-object/from16 v2, p19

    .line 611
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v3, 0x0

    .line 76
    iput-boolean v3, p0, Lcom/android/server/wifi/WifiScoreReport;->mVerboseLoggingEnabled:Z

    const/16 v4, 0x3c

    .line 92
    iput v4, p0, Lcom/android/server/wifi/WifiScoreReport;->mLegacyIntScore:I

    const/4 v4, 0x1

    .line 95
    iput-boolean v4, p0, Lcom/android/server/wifi/WifiScoreReport;->mIsUsable:Z

    const/4 v4, 0x3

    .line 96
    iput v4, p0, Lcom/android/server/wifi/WifiScoreReport;->mExternalScorerPredictionStatusForEvaluation:I

    .line 98
    iput v4, p0, Lcom/android/server/wifi/WifiScoreReport;->mAospScorerPredictionStatusForEvaluation:I

    const/4 v4, -0x1

    .line 100
    iput v4, p0, Lcom/android/server/wifi/WifiScoreReport;->mLastInternalScorerType:I

    .line 107
    iput-boolean v3, p0, Lcom/android/server/wifi/WifiScoreReport;->mShouldReduceNetworkScore:Z

    const/4 v5, 0x0

    .line 110
    iput-object v5, p0, Lcom/android/server/wifi/WifiScoreReport;->mCurrentRole:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    .line 114
    iput-object v5, p0, Lcom/android/server/wifi/WifiScoreReport;->mIpClientManager:Lcom/android/wifi/x/android/net/ip/IpClientManager;

    .line 120
    iput v3, p0, Lcom/android/server/wifi/WifiScoreReport;->mSessionNumber:I

    const-wide/16 v6, -0x1

    .line 125
    iput-wide v6, p0, Lcom/android/server/wifi/WifiScoreReport;->mLastScoreBreachLowTimeMillis:J

    .line 131
    iput v4, p0, Lcom/android/server/wifi/WifiScoreReport;->mSessionIdNoReset:I

    .line 133
    iput-boolean v3, p0, Lcom/android/server/wifi/WifiScoreReport;->mIsUserSelected:Z

    .line 148
    iput-wide v6, p0, Lcom/android/server/wifi/WifiScoreReport;->mLastLowScoreScanTimestampMs:J

    .line 150
    iput-wide v6, p0, Lcom/android/server/wifi/WifiScoreReport;->mLastNudCheckTimeMs:J

    .line 152
    iput v3, p0, Lcom/android/server/wifi/WifiScoreReport;->mNudYes:I

    .line 153
    iput v3, p0, Lcom/android/server/wifi/WifiScoreReport;->mNudCount:I

    .line 586
    new-instance v4, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;

    invoke-direct {v4, p0, v5}, Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;-><init>(Lcom/android/server/wifi/WifiScoreReport;Lcom/android/server/wifi/WifiScoreReport-IA;)V

    iput-object v4, p0, Lcom/android/server/wifi/WifiScoreReport;->mScoreUpdateObserverCallback:Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;

    .line 828
    new-instance v4, Ljava/util/LinkedList;

    invoke-direct {v4}, Ljava/util/LinkedList;-><init>()V

    iput-object v4, p0, Lcom/android/server/wifi/WifiScoreReport;->mLinkMetricsHistory:Ljava/util/LinkedList;

    .line 612
    iput-object p1, p0, Lcom/android/server/wifi/WifiScoreReport;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    .line 613
    iput-object p2, p0, Lcom/android/server/wifi/WifiScoreReport;->mClock:Lcom/android/server/wifi/Clock;

    move-object/from16 p2, p11

    .line 614
    iput-object p2, p0, Lcom/android/server/wifi/WifiScoreReport;->mAdaptiveConnectivityEnabledSettingObserver:Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;

    .line 615
    new-instance p2, Lcom/android/server/wifi/VelocityBasedConnectedScorer;

    invoke-direct {p2, p1, v1, v2}, Lcom/android/server/wifi/VelocityBasedConnectedScorer;-><init>(Lcom/android/server/wifi/ScoringParams;Lcom/android/server/wifi/WifiGlobals;Lcom/android/server/wifi/ConnectedScorerHelper;)V

    iput-object p2, p0, Lcom/android/server/wifi/WifiScoreReport;->mVelocityBasedConnectedScorer:Lcom/android/server/wifi/VelocityBasedConnectedScorer;

    move-object/from16 p1, p20

    .line 617
    iput-object p1, p0, Lcom/android/server/wifi/WifiScoreReport;->mMlConnectedScorer:Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;

    .line 618
    iput-object p3, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    .line 619
    iput-object p4, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    .line 620
    iput-object p5, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    .line 621
    iput-object p6, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiBlocklistMonitor:Lcom/android/server/wifi/WifiBlocklistMonitor;

    .line 622
    iput-object p7, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    move-object/from16 p1, p8

    .line 623
    iput-object p1, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    move-object/from16 p1, p9

    .line 624
    iput-object p1, p0, Lcom/android/server/wifi/WifiScoreReport;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    move-object/from16 p1, p10

    .line 625
    iput-object p1, p0, Lcom/android/server/wifi/WifiScoreReport;->mContext:Landroid/content/Context;

    .line 626
    iput-object v0, p0, Lcom/android/server/wifi/WifiScoreReport;->mInterfaceName:Ljava/lang/String;

    move-object/from16 p1, p13

    .line 627
    iput-object p1, p0, Lcom/android/server/wifi/WifiScoreReport;->mExternalScoreUpdateObserverProxy:Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;

    move-object/from16 p1, p14

    .line 628
    iput-object p1, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiSettingsStore:Lcom/android/server/wifi/WifiSettingsStore;

    .line 629
    new-instance p1, Landroid/net/wifi/WifiInfo;

    invoke-direct {p1, p4}, Landroid/net/wifi/WifiInfo;-><init>(Landroid/net/wifi/WifiInfo;)V

    iput-object p1, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiInfoNoReset:Landroid/net/wifi/WifiInfo;

    .line 630
    iput-object v1, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    move-object/from16 p1, p16

    .line 631
    iput-object p1, p0, Lcom/android/server/wifi/WifiScoreReport;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    move-object/from16 p1, p17

    .line 632
    iput-object p1, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiConnectivityManager:Lcom/android/server/wifi/WifiConnectivityManager;

    move-object/from16 p1, p18

    .line 633
    iput-object p1, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 634
    iput-object v2, p0, Lcom/android/server/wifi/WifiScoreReport;->mConnectedScorerHelper:Lcom/android/server/wifi/ConnectedScorerHelper;

    const/16 p1, 0x3f2

    .line 635
    invoke-virtual {p3, v3, p1}, Lcom/android/server/wifi/WifiMetrics;->setIsExternalWifiScorerOn(ZI)V

    .line 636
    sget-object p1, Lcom/android/server/wifi/WifiMetrics$WifiUsabilityState;->UNKNOWN:Lcom/android/server/wifi/WifiMetrics$WifiUsabilityState;

    invoke-virtual {p3, v0, p1}, Lcom/android/server/wifi/WifiMetrics;->setScorerPredictedWifiUsabilityState(Ljava/lang/String;Lcom/android/server/wifi/WifiMetrics$WifiUsabilityState;)V

    move-object/from16 p1, p21

    .line 638
    iput-object p1, p0, Lcom/android/server/wifi/WifiScoreReport;->mNetworkPreEvaluationManager:Lcom/android/server/wifi/NetworkPreEvaluationManager;

    return-void
.end method

.method private convertToPredictionStatusForEvaluation(Z)I
    .registers 2

    .line 0
    if-eqz p1, :cond_4

    const/4 p0, 0x1

    return p0

    :cond_4
    const/4 p0, 0x2

    return p0
.end method

.method private getCurrentNetCapabilities()Landroid/net/NetworkCapabilities;
    .registers 1

    .line 777
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreReport;->mNetworkAgent:Lcom/android/server/wifi/WifiNetworkAgent;

    if-nez p0, :cond_6

    const/4 p0, 0x0

    return-object p0

    :cond_6
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiNetworkAgent;->getCurrentNetworkCapabilities()Landroid/net/NetworkCapabilities;

    move-result-object p0

    return-object p0
.end method

.method private getCurrentNetId()I
    .registers 1

    .line 766
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreReport;->mNetworkAgent:Lcom/android/server/wifi/WifiNetworkAgent;

    if-eqz p0, :cond_f

    .line 767
    invoke-virtual {p0}, Landroid/net/NetworkAgent;->getNetwork()Landroid/net/Network;

    move-result-object p0

    if-eqz p0, :cond_f

    .line 769
    invoke-virtual {p0}, Landroid/net/Network;->getNetId()I

    move-result p0

    return p0

    :cond_f
    const/4 p0, 0x0

    return p0
.end method

.method private getCurrentSessionId()I
    .registers 1

    .line 781
    invoke-direct {p0}, Lcom/android/server/wifi/WifiScoreReport;->getCurrentNetId()I

    move-result p0

    invoke-static {p0}, Lcom/android/server/wifi/WifiScoreReport;->sessionIdFromNetId(I)I

    move-result p0

    return p0
.end method

.method private getNetworkScore(IZ)Landroid/net/NetworkScore;
    .registers 8

    .line 1161
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport;->mCurrentRole:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    sget-object v1, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_TRANSIENT:Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v1, :cond_e

    iget-boolean v0, p0, Lcom/android/server/wifi/WifiScoreReport;->mShouldReduceNetworkScore:Z

    if-nez v0, :cond_e

    move v0, v3

    goto :goto_f

    :cond_e
    move v0, v2

    .line 1168
    :goto_f
    new-instance v1, Landroid/net/NetworkScore$Builder;

    invoke-direct {v1}, Landroid/net/NetworkScore$Builder;-><init>()V

    .line 1169
    iget-boolean v4, p0, Lcom/android/server/wifi/WifiScoreReport;->mShouldReduceNetworkScore:Z

    if-eqz v4, :cond_19

    move p1, v3

    :cond_19
    invoke-virtual {v1, p1}, Landroid/net/NetworkScore$Builder;->setLegacyInt(I)Landroid/net/NetworkScore$Builder;

    move-result-object p1

    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreReport;->mCurrentRole:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    sget-object v4, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_PRIMARY:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    if-ne v1, v4, :cond_25

    move v1, v3

    goto :goto_26

    :cond_25
    move v1, v2

    .line 1170
    :goto_26
    invoke-virtual {p1, v1}, Landroid/net/NetworkScore$Builder;->setTransportPrimary(Z)Landroid/net/NetworkScore$Builder;

    move-result-object p1

    if-eqz p2, :cond_30

    iget-boolean p0, p0, Lcom/android/server/wifi/WifiScoreReport;->mShouldReduceNetworkScore:Z

    if-eqz p0, :cond_31

    :cond_30
    move v2, v3

    .line 1171
    :cond_31
    invoke-virtual {p1, v2}, Landroid/net/NetworkScore$Builder;->setExiting(Z)Landroid/net/NetworkScore$Builder;

    move-result-object p0

    .line 1172
    invoke-virtual {p0, v0}, Landroid/net/NetworkScore$Builder;->setKeepConnectedReason(I)Landroid/net/NetworkScore$Builder;

    move-result-object p0

    .line 1173
    invoke-virtual {p0}, Landroid/net/NetworkScore$Builder;->build()Landroid/net/NetworkScore;

    move-result-object p0

    return-object p0
.end method

.method private isExternalScorerDryRun(Ljava/lang/String;I)Z
    .registers 7

    .line 998
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "isExternalScorerDryRun("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiScoreReport"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 999
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreReport;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p0, p2}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object p0

    .line 1000
    array-length p2, p0

    const/4 v0, 0x0

    move v1, v0

    :goto_2d
    if-ge v1, p2, :cond_42

    aget-object v2, p0, v1

    .line 1001
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_3f

    .line 1002
    invoke-virtual {v2, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3f

    const/4 p0, 0x1

    return p0

    :cond_3f
    add-int/lit8 v1, v1, 0x1

    goto :goto_2d

    :cond_42
    return v0
.end method

.method private isLocalOnlyOrRestrictedConnection()Z
    .registers 5

    .line 1061
    invoke-direct {p0}, Lcom/android/server/wifi/WifiScoreReport;->getCurrentNetCapabilities()Landroid/net/NetworkCapabilities;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_8

    return v0

    .line 1063
    :cond_8
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v1

    const/4 v2, 0x1

    const-string v3, "WifiScoreReport"

    if-eqz v1, :cond_27

    const/16 v1, 0x16

    .line 1065
    invoke-virtual {p0, v1}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v1

    if-nez v1, :cond_21

    const/16 v1, 0x1a

    .line 1066
    invoke-virtual {p0, v1}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v1

    if-eqz v1, :cond_27

    .line 1068
    :cond_21
    const-string p0, "Restricted connection, ignore."

    invoke-static {v3, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_27
    const/16 v1, 0xc

    .line 1072
    invoke-virtual {p0, v1}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result p0

    if-nez p0, :cond_35

    .line 1074
    const-string p0, "Local only connection, ignore."

    invoke-static {v3, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_35
    return v0
.end method

.method private isPrimary()Z
    .registers 2

    .line 643
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreReport;->mCurrentRole:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    if-eqz p0, :cond_a

    sget-object v0, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_PRIMARY:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    if-ne p0, v0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method private synthetic lambda$setWifiConnectedNetworkScorer$0(ILjava/lang/String;)V
    .registers 3

    .line 978
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/WifiScoreReport;->isExternalScorerDryRun(Ljava/lang/String;I)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/server/wifi/WifiScoreReport;->mIsExternalScorerDryRun:Z

    .line 979
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    xor-int/lit8 p1, p1, 0x1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiGlobals;->setUsingExternalScorer(Z)V

    return-void
.end method

.method private logLinkMetrics(JIIIILjava/lang/String;I)V
    .registers 16

    const-wide v0, 0x15aeaebb400L

    cmp-long v0, p1, v0

    if-gez v0, :cond_a

    return-void

    .line 838
    :cond_a
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiConnectedNetworkScorerHolder:Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;

    if-nez v0, :cond_1b

    .line 839
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport;->mVelocityBasedConnectedScorer:Lcom/android/server/wifi/VelocityBasedConnectedScorer;

    invoke-virtual {v0}, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->getFilteredRssi()D

    move-result-wide v0

    .line 840
    iget-object v2, p0, Lcom/android/server/wifi/WifiScoreReport;->mVelocityBasedConnectedScorer:Lcom/android/server/wifi/VelocityBasedConnectedScorer;

    invoke-virtual {v2}, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->getAdjustedRssiThreshold()D

    move-result-wide v2

    goto :goto_1e

    :cond_1b
    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    move-wide v2, v0

    .line 842
    :goto_1e
    iget-object v4, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    iget-object v5, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v5}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/android/server/wifi/WifiScoreCard;->lookupNetwork(Ljava/lang/String;)Lcom/android/server/wifi/WifiScoreCard$PerNetwork;

    move-result-object v4

    .line 843
    new-instance v5, Ljava/util/StringJoiner;

    const-string v6, ","

    invoke-direct {v5, v6}, Ljava/util/StringJoiner;-><init>(Ljava/lang/CharSequence;)V

    .line 845
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v6

    .line 846
    invoke-virtual {v6, p1, p2}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 848
    invoke-static {v6}, Lcom/android/server/wifi/util/StringUtil;->calendarToString(Ljava/util/Calendar;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v5, p1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 849
    iget p1, p0, Lcom/android/server/wifi/WifiScoreReport;->mSessionNumber:I

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v5, p1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 850
    invoke-static {p3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v5, p1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 851
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v5, p1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    const/4 p1, 0x1

    .line 852
    invoke-static {v0, v1, p1}, Lcom/android/server/wifi/util/StringUtil;->doubleToString(DI)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v5, p2}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 853
    invoke-static {v2, v3}, Ljava/lang/Double;->toString(D)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v5, p2}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 854
    iget-object p2, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {p2}, Landroid/net/wifi/WifiInfo;->getFrequency()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v5, p2}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 855
    iget-object p2, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {p2}, Landroid/net/wifi/WifiInfo;->getLinkSpeed()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v5, p2}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 856
    iget-object p2, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {p2}, Landroid/net/wifi/WifiInfo;->getRxLinkSpeedMbps()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v5, p2}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 857
    invoke-virtual {v4}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->getTxLinkBandwidthKbps()I

    move-result p2

    div-int/lit16 p2, p2, 0x3e8

    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v5, p2}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 858
    invoke-virtual {v4}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->getRxLinkBandwidthKbps()I

    move-result p2

    div-int/lit16 p2, p2, 0x3e8

    int-to-long p2, p2

    invoke-static {p2, p3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v5, p2}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 859
    iget-object p2, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {p2}, Lcom/android/server/wifi/WifiMetrics;->getTotalBeaconRxCount()J

    move-result-wide p2

    invoke-static {p2, p3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v5, p2}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 860
    iget-object p2, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {p2}, Landroid/net/wifi/WifiInfo;->getSuccessfulTxPacketsPerSecond()D

    move-result-wide p2

    const/4 v0, 0x2

    invoke-static {p2, p3, v0}, Lcom/android/server/wifi/util/StringUtil;->doubleToString(DI)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v5, p2}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 861
    iget-object p2, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {p2}, Landroid/net/wifi/WifiInfo;->getRetriedTxPacketsPerSecond()D

    move-result-wide p2

    invoke-static {p2, p3, v0}, Lcom/android/server/wifi/util/StringUtil;->doubleToString(DI)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v5, p2}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 862
    iget-object p2, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {p2}, Landroid/net/wifi/WifiInfo;->getLostTxPacketsPerSecond()D

    move-result-wide p2

    invoke-static {p2, p3, v0}, Lcom/android/server/wifi/util/StringUtil;->doubleToString(DI)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v5, p2}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 863
    iget-object p2, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {p2}, Landroid/net/wifi/WifiInfo;->getSuccessfulRxPacketsPerSecond()D

    move-result-wide p2

    invoke-static {p2, p3, v0}, Lcom/android/server/wifi/util/StringUtil;->doubleToString(DI)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v5, p2}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 864
    iget p2, p0, Lcom/android/server/wifi/WifiScoreReport;->mNudYes:I

    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v5, p2}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 865
    iget p2, p0, Lcom/android/server/wifi/WifiScoreReport;->mNudCount:I

    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v5, p2}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    if-eqz p4, :cond_10b

    if-eq p4, p1, :cond_108

    .line 869
    const-string p2, "Invalid"

    goto :goto_10d

    .line 868
    :cond_108
    const-string p2, "ML"

    goto :goto_10d

    .line 867
    :cond_10b
    const-string p2, "Velocity"

    .line 871
    :goto_10d
    invoke-virtual {v5, p2}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 872
    invoke-static {p5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v5, p2}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 873
    invoke-static {p6}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v5, p2}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 874
    invoke-virtual {v5, p7}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 875
    invoke-static {p8}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v5, p2}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 877
    iget-object p2, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {p2}, Landroid/net/wifi/WifiInfo;->getAffiliatedMloLinks()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_132
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_1fb

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/net/wifi/MloLink;

    .line 878
    new-instance p4, Ljava/util/StringJoiner;

    const-string p5, ","

    const-string p6, "{"

    const-string p7, "}"

    invoke-direct {p4, p5, p6, p7}, Ljava/util/StringJoiner;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    .line 879
    invoke-virtual {p3}, Landroid/net/wifi/MloLink;->getLinkId()I

    move-result p5

    invoke-static {p5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p4, p5}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 880
    invoke-virtual {p3}, Landroid/net/wifi/MloLink;->getRssi()I

    move-result p5

    invoke-static {p5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p4, p5}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 882
    invoke-virtual {p3}, Landroid/net/wifi/MloLink;->getBand()I

    move-result p5

    if-eq p5, p1, :cond_173

    if-eq p5, v0, :cond_171

    const/16 p6, 0x8

    if-eq p5, p6, :cond_174

    const/16 p6, 0x10

    if-eq p5, p6, :cond_174

    const/4 p6, -0x1

    goto :goto_174

    :cond_171
    move p6, v0

    goto :goto_174

    :cond_173
    move p6, p1

    .line 900
    :cond_174
    :goto_174
    invoke-virtual {p3}, Landroid/net/wifi/MloLink;->getChannel()I

    move-result p5

    invoke-static {p5, p6}, Landroid/net/wifi/ScanResult;->convertChannelToFrequencyMhzIfSupported(II)I

    move-result p5

    .line 901
    invoke-static {p5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p4, p5}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 902
    invoke-virtual {p3}, Landroid/net/wifi/MloLink;->getTxLinkSpeedMbps()I

    move-result p5

    invoke-static {p5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p4, p5}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 903
    invoke-virtual {p3}, Landroid/net/wifi/MloLink;->getRxLinkSpeedMbps()I

    move-result p5

    invoke-static {p5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p4, p5}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 904
    iget-object p5, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {p3}, Landroid/net/wifi/MloLink;->getLinkId()I

    move-result p6

    invoke-virtual {p5, p6}, Lcom/android/server/wifi/WifiMetrics;->getTotalBeaconRxCount(I)J

    move-result-wide p5

    invoke-static {p5, p6}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p4, p5}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 905
    invoke-virtual {p3}, Landroid/net/wifi/MloLink;->getSuccessfulTxPacketsPerSecond()D

    move-result-wide p5

    invoke-static {p5, p6, v0}, Lcom/android/server/wifi/util/StringUtil;->doubleToString(DI)Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p4, p5}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 906
    invoke-virtual {p3}, Landroid/net/wifi/MloLink;->getRetriedTxPacketsPerSecond()D

    move-result-wide p5

    invoke-static {p5, p6, v0}, Lcom/android/server/wifi/util/StringUtil;->doubleToString(DI)Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p4, p5}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 907
    invoke-virtual {p3}, Landroid/net/wifi/MloLink;->getLostTxPacketsPerSecond()D

    move-result-wide p5

    invoke-static {p5, p6, v0}, Lcom/android/server/wifi/util/StringUtil;->doubleToString(DI)Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p4, p5}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 908
    invoke-virtual {p3}, Landroid/net/wifi/MloLink;->getSuccessfulRxPacketsPerSecond()D

    move-result-wide p5

    invoke-static {p5, p6, v0}, Lcom/android/server/wifi/util/StringUtil;->doubleToString(DI)Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p4, p5}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 909
    invoke-virtual {p3}, Landroid/net/wifi/MloLink;->getState()I

    move-result p5

    invoke-static {p5}, Landroid/net/wifi/MloLink;->getStateString(I)Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p4, p5}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 910
    iget-object p5, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    .line 912
    invoke-virtual {p3}, Landroid/net/wifi/MloLink;->getLinkId()I

    move-result p3

    invoke-virtual {p5, p3}, Lcom/android/server/wifi/WifiMetrics;->getLinkUsageState(I)I

    move-result p3

    .line 911
    invoke-static {p3}, Landroid/net/wifi/WifiUsabilityStatsEntry;->getLinkStateString(I)Ljava/lang/String;

    move-result-object p3

    .line 910
    invoke-virtual {p4, p3}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 913
    invoke-virtual {p4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v5, p3}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    goto/16 :goto_132

    .line 917
    :cond_1fb
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreReport;->mLinkMetricsHistory:Ljava/util/LinkedList;

    monitor-enter p1

    .line 918
    :try_start_1fe
    iget-object p2, p0, Lcom/android/server/wifi/WifiScoreReport;->mLinkMetricsHistory:Ljava/util/LinkedList;

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 919
    :goto_207
    iget-object p2, p0, Lcom/android/server/wifi/WifiScoreReport;->mLinkMetricsHistory:Ljava/util/LinkedList;

    invoke-virtual {p2}, Ljava/util/LinkedList;->size()I

    move-result p2

    const/16 p3, 0xe10

    if-le p2, p3, :cond_219

    .line 920
    iget-object p2, p0, Lcom/android/server/wifi/WifiScoreReport;->mLinkMetricsHistory:Ljava/util/LinkedList;

    invoke-virtual {p2}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    goto :goto_207

    :catchall_217
    move-exception p0

    goto :goto_21b

    .line 922
    :cond_219
    monitor-exit p1

    return-void

    :goto_21b
    monitor-exit p1
    :try_end_21c
    .catchall {:try_start_1fe .. :try_end_21c} :catchall_217

    throw p0
.end method

.method private reportNetworkScoreToConnectivityServiceIfNecessary(IZ)V
    .registers 5

    .line 436
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v0, p2}, Lcom/android/server/wifi/ExtendedWifiInfo;->setUsable(Z)V

    .line 437
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getScore()I

    move-result v0

    if-ne p1, v0, :cond_e

    goto :goto_2e

    .line 440
    :cond_e
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiScoreReport;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_25

    .line 441
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "report new wifi score "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiScoreReport"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 443
    :cond_25
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/ExtendedWifiInfo;->setScore(I)V

    .line 447
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiScoreReport;->mShouldReduceNetworkScore:Z

    if-eqz v0, :cond_2f

    :goto_2e
    return-void

    .line 450
    :cond_2f
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiScoreReport;->sendNetworkScore(IZ)V

    return-void
.end method

.method private revertToDefaultConnectedScorer()V
    .registers 4

    .line 1183
    const-string v0, "WifiScoreReport"

    const-string v1, "Using internal scorer"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 1184
    iput-object v0, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiConnectedNetworkScorerHolder:Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;

    .line 1185
    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreReport;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/DeviceConfigFacade;->setDryRunScorerPkgNameChangedListener(Ljava/util/function/Consumer;)V

    .line 1186
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiGlobals;->setUsingExternalScorer(Z)V

    .line 1187
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport;->mExternalScoreUpdateObserverProxy:Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;

    iget-object v2, p0, Lcom/android/server/wifi/WifiScoreReport;->mScoreUpdateObserverCallback:Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;

    invoke-virtual {v0, v2}, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;->unregisterCallback(Landroid/net/wifi/WifiManager$ScoreUpdateObserver;)V

    .line 1188
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    const/16 v0, 0x3f2

    invoke-virtual {p0, v1, v0}, Lcom/android/server/wifi/WifiMetrics;->setIsExternalWifiScorerOn(ZI)V

    return-void
.end method

.method private sendNetworkScore(IZ)V
    .registers 4

    .line 1196
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport;->mNetworkAgent:Lcom/android/server/wifi/WifiNetworkAgent;

    if-nez v0, :cond_5

    goto :goto_14

    .line 1199
    :cond_5
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 1201
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport;->mNetworkAgent:Lcom/android/server/wifi/WifiNetworkAgent;

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiScoreReport;->getNetworkScore(IZ)Landroid/net/NetworkScore;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/net/NetworkAgent;->sendNetworkScore(Landroid/net/NetworkScore;)V

    :cond_14
    :goto_14
    return-void
.end method

.method public static sessionIdFromNetId(I)I
    .registers 5

    if-gtz p0, :cond_4

    const/4 p0, -0x1

    return p0

    :cond_4
    int-to-long v0, p0

    const-wide/16 v2, 0xa

    mul-long/2addr v0, v2

    .line 794
    rem-int/lit8 p0, p0, 0x9

    rsub-int/lit8 p0, p0, 0x8

    int-to-long v2, p0

    add-long/2addr v0, v2

    const-wide/32 v2, 0x7fffffff

    rem-long/2addr v0, v2

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    long-to-int p0, v0

    return p0
.end method

.method private updateWifiMetrics(JIIILjava/lang/String;I)V
    .registers 17

    .line 799
    invoke-direct {p0}, Lcom/android/server/wifi/WifiScoreReport;->getCurrentNetId()I

    move-result v3

    move-object v0, p0

    move-wide v1, p1

    move v4, p3

    move v5, p4

    move v6, p5

    move-object v7, p6

    move/from16 v8, p7

    .line 801
    invoke-direct/range {v0 .. v8}, Lcom/android/server/wifi/WifiScoreReport;->logLinkMetrics(JIIIILjava/lang/String;I)V

    .line 803
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreReport;->mInterfaceName:Ljava/lang/String;

    const/4 p2, -0x1

    if-ne p3, p2, :cond_18

    move/from16 p5, p7

    :cond_18
    invoke-virtual {p1, p0, p5}, Lcom/android/server/wifi/WifiMetrics;->incrementWifiScoreCount(Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public calculateAndReportScore(Landroid/net/wifi/WifiUsabilityStatsEntry;)V
    .registers 20

    move-object/from16 v0, p0

    .line 685
    iget-object v1, v0, Lcom/android/server/wifi/WifiScoreReport;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v1

    const/16 v2, -0x7f

    if-ne v1, v2, :cond_14

    .line 686
    const-string v0, "WifiScoreReport"

    const-string v1, "Not reporting score because RSSI is invalid"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 690
    :cond_14
    iget-object v1, v0, Lcom/android/server/wifi/WifiScoreReport;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v1}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide v4

    .line 692
    iget-object v1, v0, Lcom/android/server/wifi/WifiScoreReport;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiGlobals;->getInternalScorerType()I

    move-result v7

    .line 694
    iget-object v1, v0, Lcom/android/server/wifi/WifiScoreReport;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 695
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiGlobals;->getPollRssiIntervalMillis()I

    move-result v1

    int-to-long v1, v1

    const-wide/16 v8, 0xbb8

    cmp-long v1, v8, v1

    const/4 v8, 0x0

    const/4 v9, 0x1

    if-nez v1, :cond_31

    move v1, v9

    goto :goto_32

    :cond_31
    move v1, v8

    :goto_32
    if-eqz v7, :cond_51

    if-ne v7, v9, :cond_39

    if-nez v1, :cond_39

    goto :goto_51

    :cond_39
    if-ne v7, v9, :cond_91

    .line 701
    invoke-direct {v0}, Lcom/android/server/wifi/WifiScoreReport;->isPrimary()Z

    move-result v1

    if-eqz v1, :cond_91

    .line 702
    iget-object v1, v0, Lcom/android/server/wifi/WifiScoreReport;->mMlConnectedScorer:Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;

    iget-object v2, v0, Lcom/android/server/wifi/WifiScoreReport;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    .line 703
    invoke-direct {v0}, Lcom/android/server/wifi/WifiScoreReport;->isPrimary()Z

    move-result v6

    move-object/from16 v3, p1

    .line 702
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->generateScoreResult(Landroid/net/wifi/WifiInfo;Landroid/net/wifi/WifiUsabilityStatsEntry;JZ)Lcom/android/server/wifi/ConnectedScoreResult;

    move-result-object v1

    :goto_4f
    move-wide v10, v4

    goto :goto_61

    .line 698
    :cond_51
    :goto_51
    iget-object v1, v0, Lcom/android/server/wifi/WifiScoreReport;->mVelocityBasedConnectedScorer:Lcom/android/server/wifi/VelocityBasedConnectedScorer;

    iget-object v2, v0, Lcom/android/server/wifi/WifiScoreReport;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    .line 699
    invoke-direct {v0}, Lcom/android/server/wifi/WifiScoreReport;->isPrimary()Z

    move-result v6

    move-object/from16 v3, p1

    .line 698
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->generateScoreResult(Landroid/net/wifi/WifiInfo;Landroid/net/wifi/WifiUsabilityStatsEntry;JZ)Lcom/android/server/wifi/ConnectedScoreResult;

    move-result-object v1

    move v7, v8

    goto :goto_4f

    .line 707
    :goto_61
    invoke-virtual {v1}, Lcom/android/server/wifi/ConnectedScoreResult;->adjustedScore()I

    move-result v5

    .line 708
    invoke-virtual {v3, v5}, Landroid/net/wifi/WifiUsabilityStatsEntry;->setInternalScore(I)V

    .line 709
    invoke-virtual {v3, v7}, Landroid/net/wifi/WifiUsabilityStatsEntry;->setInternalScorerType(I)V

    .line 711
    iput v7, v0, Lcom/android/server/wifi/WifiScoreReport;->mLastInternalScorerType:I

    .line 713
    invoke-virtual {v1}, Lcom/android/server/wifi/ConnectedScoreResult;->isWifiUsable()Z

    move-result v2

    invoke-direct {v0, v2}, Lcom/android/server/wifi/WifiScoreReport;->convertToPredictionStatusForEvaluation(Z)I

    move-result v2

    iput v2, v0, Lcom/android/server/wifi/WifiScoreReport;->mAospScorerPredictionStatusForEvaluation:I

    .line 714
    iget-object v2, v0, Lcom/android/server/wifi/WifiScoreReport;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v3, v0, Lcom/android/server/wifi/WifiScoreReport;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v1}, Lcom/android/server/wifi/ConnectedScoreResult;->isWifiUsable()Z

    move-result v4

    if-eqz v4, :cond_84

    .line 715
    sget-object v4, Lcom/android/server/wifi/WifiMetrics$WifiUsabilityState;->UNUSABLE:Lcom/android/server/wifi/WifiMetrics$WifiUsabilityState;

    goto :goto_86

    :cond_84
    sget-object v4, Lcom/android/server/wifi/WifiMetrics$WifiUsabilityState;->USABLE:Lcom/android/server/wifi/WifiMetrics$WifiUsabilityState;

    .line 714
    :goto_86
    invoke-virtual {v2, v3, v4}, Lcom/android/server/wifi/WifiMetrics;->setScorerPredictedWifiUsabilityState(Ljava/lang/String;Lcom/android/server/wifi/WifiMetrics$WifiUsabilityState;)V

    .line 718
    iget-object v2, v0, Lcom/android/server/wifi/WifiScoreReport;->mWifiConnectedNetworkScorerHolder:Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;

    if-eqz v2, :cond_92

    iget-boolean v2, v0, Lcom/android/server/wifi/WifiScoreReport;->mIsExternalScorerDryRun:Z

    if-nez v2, :cond_92

    :cond_91
    return-void

    .line 722
    :cond_92
    iget-object v2, v0, Lcom/android/server/wifi/WifiScoreReport;->mAdaptiveConnectivityEnabledSettingObserver:Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;

    invoke-virtual {v2}, Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;->get()Z

    move-result v2

    if-eqz v2, :cond_f6

    iget-object v2, v0, Lcom/android/server/wifi/WifiScoreReport;->mWifiSettingsStore:Lcom/android/server/wifi/WifiSettingsStore;

    .line 723
    invoke-virtual {v2}, Lcom/android/server/wifi/WifiSettingsStore;->isWifiScoringEnabled()Z

    move-result v2

    if-eqz v2, :cond_f6

    .line 725
    iget-object v2, v0, Lcom/android/server/wifi/WifiScoreReport;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-virtual {v2}, Lcom/android/server/wifi/ActiveModeWarden;->canRequestSecondaryTransientClientModeManager()Z

    move-result v2

    if-eqz v2, :cond_c6

    .line 726
    iget-object v12, v0, Lcom/android/server/wifi/WifiScoreReport;->mConnectedScorerHelper:Lcom/android/server/wifi/ConnectedScorerHelper;

    iget-wide v13, v0, Lcom/android/server/wifi/WifiScoreReport;->mLastLowScoreScanTimestampMs:J

    iget-object v2, v0, Lcom/android/server/wifi/WifiScoreReport;->mClock:Lcom/android/server/wifi/Clock;

    .line 727
    invoke-virtual {v2}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v15

    invoke-virtual {v1}, Lcom/android/server/wifi/ConnectedScoreResult;->shouldTriggerScan()Z

    move-result v17

    .line 726
    invoke-virtual/range {v12 .. v17}, Lcom/android/server/wifi/ConnectedScorerHelper;->triggerScanIfNeeded(JJZ)Z

    move-result v2

    if-eqz v2, :cond_c6

    .line 728
    iget-object v2, v0, Lcom/android/server/wifi/WifiScoreReport;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v2}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v2

    iput-wide v2, v0, Lcom/android/server/wifi/WifiScoreReport;->mLastLowScoreScanTimestampMs:J

    .line 732
    :cond_c6
    invoke-virtual {v1}, Lcom/android/server/wifi/ConnectedScoreResult;->shouldCheckNud()Z

    move-result v2

    if-eqz v2, :cond_e6

    .line 733
    iget v2, v0, Lcom/android/server/wifi/WifiScoreReport;->mNudYes:I

    add-int/2addr v2, v9

    iput v2, v0, Lcom/android/server/wifi/WifiScoreReport;->mNudYes:I

    .line 734
    iget-object v12, v0, Lcom/android/server/wifi/WifiScoreReport;->mConnectedScorerHelper:Lcom/android/server/wifi/ConnectedScorerHelper;

    iget-object v13, v0, Lcom/android/server/wifi/WifiScoreReport;->mIpClientManager:Lcom/android/wifi/x/android/net/ip/IpClientManager;

    iget-wide v14, v0, Lcom/android/server/wifi/WifiScoreReport;->mLastNudCheckTimeMs:J

    iget-object v2, v0, Lcom/android/server/wifi/WifiScoreReport;->mClock:Lcom/android/server/wifi/Clock;

    .line 735
    invoke-virtual {v2}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide v16

    .line 734
    invoke-virtual/range {v12 .. v17}, Lcom/android/server/wifi/ConnectedScorerHelper;->checkNudIfNeeded(Lcom/android/wifi/x/android/net/ip/IpClientManager;JJ)Z

    move-result v2

    if-eqz v2, :cond_e6

    .line 736
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiScoreReport;->noteNudCheck()V

    .line 741
    :cond_e6
    invoke-virtual {v1}, Lcom/android/server/wifi/ConnectedScoreResult;->isWifiUsable()Z

    move-result v2

    .line 740
    invoke-direct {v0, v5, v2}, Lcom/android/server/wifi/WifiScoreReport;->reportNetworkScoreToConnectivityServiceIfNecessary(IZ)V

    .line 744
    iput v5, v0, Lcom/android/server/wifi/WifiScoreReport;->mLegacyIntScore:I

    .line 745
    invoke-virtual {v1}, Lcom/android/server/wifi/ConnectedScoreResult;->isWifiUsable()Z

    move-result v2

    iput-boolean v2, v0, Lcom/android/server/wifi/WifiScoreReport;->mIsUsable:Z

    goto :goto_ff

    :cond_f6
    const/16 v2, 0x33

    .line 748
    invoke-direct {v0, v2, v9}, Lcom/android/server/wifi/WifiScoreReport;->reportNetworkScoreToConnectivityServiceIfNecessary(IZ)V

    .line 750
    iput v2, v0, Lcom/android/server/wifi/WifiScoreReport;->mLegacyIntScore:I

    .line 751
    iput-boolean v9, v0, Lcom/android/server/wifi/WifiScoreReport;->mIsUsable:Z

    .line 754
    :goto_ff
    invoke-virtual {v1}, Lcom/android/server/wifi/ConnectedScoreResult;->score()I

    move-result v4

    iget-boolean v1, v0, Lcom/android/server/wifi/WifiScoreReport;->mIsUsable:Z

    .line 755
    invoke-static {v1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v6

    move v3, v7

    const/4 v7, -0x1

    move-wide v1, v10

    .line 754
    invoke-direct/range {v0 .. v7}, Lcom/android/server/wifi/WifiScoreReport;->updateWifiMetrics(JIIILjava/lang/String;I)V

    return-void
.end method

.method public clearScorerPredictionStatusForEvaluation()V
    .registers 2

    const/4 v0, 0x3

    .line 1243
    iput v0, p0, Lcom/android/server/wifi/WifiScoreReport;->mExternalScorerPredictionStatusForEvaluation:I

    .line 1245
    iput v0, p0, Lcom/android/server/wifi/WifiScoreReport;->mAospScorerPredictionStatusForEvaluation:I

    return-void
.end method

.method public clearWifiConnectedNetworkScorer()V
    .registers 2

    .line 1013
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiConnectedNetworkScorerHolder:Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;

    if-nez v0, :cond_5

    return-void

    .line 1016
    :cond_5
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;->reset()V

    .line 1017
    invoke-direct {p0}, Lcom/android/server/wifi/WifiScoreReport;->revertToDefaultConnectedScorer()V

    return-void
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 5

    .line 938
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreReport;->mLinkMetricsHistory:Ljava/util/LinkedList;

    monitor-enter p1

    .line 939
    :try_start_3
    new-instance p3, Ljava/util/LinkedList;

    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport;->mLinkMetricsHistory:Ljava/util/LinkedList;

    invoke-direct {p3, v0}, Ljava/util/LinkedList;-><init>(Ljava/util/Collection;)V

    .line 940
    monitor-exit p1
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_53

    .line 944
    const-string p1, "time,session,netid,rssi,filtered_rssi,rssi_threshold,freq,txLinkSpeed,rxLinkSpeed,txTput,rxTput,bcnCnt,tx_good,tx_retry,tx_bad,rx_pps,nudrq,nuds,internalScorerType, internalScore, internalAdjustedScore, internalIsUsable, externalScore,{linkId,linkRssi,linkFreq,txLinkSpeed,rxLinkSpeed,linkBcnCnt,linkTxGood,linkTxRetry,linkTxBad,linkRxGood,linkMloState,linkUsageState}"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 951
    invoke-virtual {p3}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_14
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_24

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 952
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_14

    .line 954
    :cond_24
    invoke-virtual {p3}, Ljava/util/LinkedList;->clear()V

    .line 955
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "externalScorerActive="

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiConnectedNetworkScorerHolder:Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;

    if-eqz p3, :cond_34

    const/4 p3, 0x1

    goto :goto_35

    :cond_34
    const/4 p3, 0x0

    :goto_35
    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 956
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mShouldReduceNetworkScore="

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean p0, p0, Lcom/android/server/wifi/WifiScoreReport;->mShouldReduceNetworkScore:Z

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void

    :catchall_53
    move-exception p0

    .line 940
    :try_start_54
    monitor-exit p1
    :try_end_55
    .catchall {:try_start_54 .. :try_end_55} :catchall_53

    throw p0
.end method

.method public enableVerboseLogging(Z)V
    .registers 2

    .line 673
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiScoreReport;->mVerboseLoggingEnabled:Z

    return-void
.end method

.method public getAospScorerPredictionStatusForEvaluation()I
    .registers 1

    .line 1229
    iget p0, p0, Lcom/android/server/wifi/WifiScoreReport;->mAospScorerPredictionStatusForEvaluation:I

    return p0
.end method

.method public getExternalScorerPredictionStatusForEvaluation()I
    .registers 1

    .line 1222
    iget p0, p0, Lcom/android/server/wifi/WifiScoreReport;->mExternalScorerPredictionStatusForEvaluation:I

    return p0
.end method

.method public getLastInternalScorerType()I
    .registers 1

    .line 1236
    iget p0, p0, Lcom/android/server/wifi/WifiScoreReport;->mLastInternalScorerType:I

    return p0
.end method

.method public getLingering()Z
    .registers 4

    .line 1259
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_16

    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiConnectedNetworkScorerHolder:Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;

    if-eqz v0, :cond_16

    iget-boolean v0, p0, Lcom/android/server/wifi/WifiScoreReport;->mIsExternalScorerDryRun:Z

    if-nez v0, :cond_16

    .line 1261
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiScoreReport;->mIsUsable:Z

    if-nez p0, :cond_15

    return v2

    :cond_15
    return v1

    :cond_16
    iget p0, p0, Lcom/android/server/wifi/WifiScoreReport;->mLegacyIntScore:I

    const/16 v0, 0x32

    if-ge p0, v0, :cond_1d

    return v2

    :cond_1d
    return v1
.end method

.method public getNudYes()I
    .registers 1

    .line 1179
    iget p0, p0, Lcom/android/server/wifi/WifiScoreReport;->mNudYes:I

    return p0
.end method

.method public isExternalScorerActive()Z
    .registers 2

    .line 1215
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiConnectedNetworkScorerHolder:Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;

    if-eqz v0, :cond_a

    iget-boolean p0, p0, Lcom/android/server/wifi/WifiScoreReport;->mIsExternalScorerDryRun:Z

    if-nez p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method public noteNudCheck()V
    .registers 3

    .line 819
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/wifi/WifiScoreReport;->mLastNudCheckTimeMs:J

    .line 820
    iget v0, p0, Lcom/android/server/wifi/WifiScoreReport;->mNudCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/server/wifi/WifiScoreReport;->mNudCount:I

    return-void
.end method

.method public onNetworkSwitchAccepted(ILjava/lang/String;)V
    .registers 5

    .line 1024
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiConnectedNetworkScorerHolder:Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;

    if-eqz v0, :cond_10

    iget-boolean v1, p0, Lcom/android/server/wifi/WifiScoreReport;->mIsExternalScorerDryRun:Z

    if-eqz v1, :cond_9

    goto :goto_10

    .line 1028
    :cond_9
    invoke-direct {p0}, Lcom/android/server/wifi/WifiScoreReport;->getCurrentSessionId()I

    move-result p0

    .line 1027
    invoke-virtual {v0, p0, p1, p2}, Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;->onNetworkSwitchAccepted(IILjava/lang/String;)V

    :cond_10
    :goto_10
    return-void
.end method

.method public onNetworkSwitchRejected(ILjava/lang/String;)V
    .registers 5

    .line 1035
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiConnectedNetworkScorerHolder:Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;

    if-eqz v0, :cond_10

    iget-boolean v1, p0, Lcom/android/server/wifi/WifiScoreReport;->mIsExternalScorerDryRun:Z

    if-eqz v1, :cond_9

    goto :goto_10

    .line 1039
    :cond_9
    invoke-direct {p0}, Lcom/android/server/wifi/WifiScoreReport;->getCurrentSessionId()I

    move-result p0

    .line 1038
    invoke-virtual {v0, p0, p1, p2}, Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;->onNetworkSwitchRejected(IILjava/lang/String;)V

    :cond_10
    :goto_10
    return-void
.end method

.method public onRoleChanged(Lcom/android/server/wifi/ActiveModeManager$ClientRole;)V
    .registers 3

    .line 1251
    iput-object p1, p0, Lcom/android/server/wifi/WifiScoreReport;->mCurrentRole:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    .line 1252
    iget p1, p0, Lcom/android/server/wifi/WifiScoreReport;->mLegacyIntScore:I

    iget-boolean v0, p0, Lcom/android/server/wifi/WifiScoreReport;->mIsUsable:Z

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/WifiScoreReport;->sendNetworkScore(IZ)V

    return-void
.end method

.method public reset()V
    .registers 4

    .line 650
    iget v0, p0, Lcom/android/server/wifi/WifiScoreReport;->mSessionNumber:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/android/server/wifi/WifiScoreReport;->mSessionNumber:I

    .line 651
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiScoreReport;->clearScorerPredictionStatusForEvaluation()V

    .line 652
    invoke-direct {p0}, Lcom/android/server/wifi/WifiScoreReport;->isPrimary()Z

    move-result v0

    if-eqz v0, :cond_12

    const/16 v0, 0x3c

    goto :goto_14

    :cond_12
    const/16 v0, 0x34

    .line 653
    :goto_14
    iput v0, p0, Lcom/android/server/wifi/WifiScoreReport;->mLegacyIntScore:I

    .line 654
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiScoreReport;->mIsUsable:Z

    .line 655
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreReport;->mInterfaceName:Ljava/lang/String;

    sget-object v2, Lcom/android/server/wifi/WifiMetrics$WifiUsabilityState;->UNKNOWN:Lcom/android/server/wifi/WifiMetrics$WifiUsabilityState;

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/WifiMetrics;->setScorerPredictedWifiUsabilityState(Ljava/lang/String;Lcom/android/server/wifi/WifiMetrics$WifiUsabilityState;)V

    .line 657
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport;->mVelocityBasedConnectedScorer:Lcom/android/server/wifi/VelocityBasedConnectedScorer;

    if-eqz v0, :cond_28

    .line 658
    invoke-virtual {v0}, Lcom/android/server/wifi/VelocityBasedConnectedScorer;->reset()V

    .line 660
    :cond_28
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport;->mMlConnectedScorer:Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;

    if-eqz v0, :cond_2f

    .line 661
    invoke-virtual {v0}, Lcom/android/server/wifi/ml_connected_scorer/MlConnectedScorer;->reset()V

    :cond_2f
    const-wide/16 v0, -0x1

    .line 663
    iput-wide v0, p0, Lcom/android/server/wifi/WifiScoreReport;->mLastScoreBreachLowTimeMillis:J

    .line 664
    iput-wide v0, p0, Lcom/android/server/wifi/WifiScoreReport;->mLastLowScoreScanTimestampMs:J

    .line 665
    iput-wide v0, p0, Lcom/android/server/wifi/WifiScoreReport;->mLastNudCheckTimeMs:J

    .line 666
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiScoreReport;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_42

    const-string p0, "WifiScoreReport"

    const-string v0, "reset"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_42
    return-void
.end method

.method public setIpClientManager(Lcom/android/wifi/x/android/net/ip/IpClientManager;)V
    .registers 2

    .line 809
    iput-object p1, p0, Lcom/android/server/wifi/WifiScoreReport;->mIpClientManager:Lcom/android/wifi/x/android/net/ip/IpClientManager;

    return-void
.end method

.method public setNetworkAgent(Lcom/android/server/wifi/WifiNetworkAgent;)V
    .registers 3

    .line 1149
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport;->mNetworkAgent:Lcom/android/server/wifi/WifiNetworkAgent;

    .line 1150
    iput-object p1, p0, Lcom/android/server/wifi/WifiScoreReport;->mNetworkAgent:Lcom/android/server/wifi/WifiNetworkAgent;

    if-nez v0, :cond_f

    if-eqz p1, :cond_f

    .line 1154
    iget p1, p0, Lcom/android/server/wifi/WifiScoreReport;->mLegacyIntScore:I

    iget-boolean v0, p0, Lcom/android/server/wifi/WifiScoreReport;->mIsUsable:Z

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/WifiScoreReport;->sendNetworkScore(IZ)V

    :cond_f
    return-void
.end method

.method public setShouldReduceNetworkScore(Z)V
    .registers 4

    .line 419
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setShouldReduceNetworkScore="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " mNetworkAgent is null? "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreReport;->mNetworkAgent:Lcom/android/server/wifi/WifiNetworkAgent;

    if-nez v1, :cond_15

    const/4 v1, 0x1

    goto :goto_16

    :cond_15
    const/4 v1, 0x0

    :goto_16
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiScoreReport"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 421
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiScoreReport;->mShouldReduceNetworkScore:Z

    if-eqz p1, :cond_2d

    .line 424
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiConnectedNetworkScorerHolder:Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;

    if-eqz p1, :cond_2d

    .line 425
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;->stopSession()V

    .line 428
    :cond_2d
    iget p1, p0, Lcom/android/server/wifi/WifiScoreReport;->mLegacyIntScore:I

    iget-boolean v0, p0, Lcom/android/server/wifi/WifiScoreReport;->mIsUsable:Z

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/WifiScoreReport;->sendNetworkScore(IZ)V

    return-void
.end method

.method public setWifiConnectedNetworkScorer(Landroid/os/IBinder;Landroid/net/wifi/IWifiConnectedNetworkScorer;I)Z
    .registers 6

    const/4 v0, 0x0

    if-eqz p1, :cond_58

    if-nez p2, :cond_6

    goto :goto_58

    .line 966
    :cond_6
    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiConnectedNetworkScorerHolder:Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;

    if-eqz v1, :cond_12

    .line 967
    const-string p0, "WifiScoreReport"

    const-string p1, "Failed to set current scorer because one scorer is already set"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 970
    :cond_12
    new-instance v1, Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;-><init>(Lcom/android/server/wifi/WifiScoreReport;Landroid/os/IBinder;Landroid/net/wifi/IWifiConnectedNetworkScorer;)V

    .line 972
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;->linkScorerToDeath()Z

    move-result p1

    if-nez p1, :cond_1e

    return v0

    .line 975
    :cond_1e
    iput-object v1, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiConnectedNetworkScorerHolder:Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;

    .line 976
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreReport;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    new-instance p2, Lcom/android/server/wifi/WifiScoreReport$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0, p3}, Lcom/android/server/wifi/WifiScoreReport$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/WifiScoreReport;I)V

    invoke-virtual {p1, p2}, Lcom/android/server/wifi/DeviceConfigFacade;->setDryRunScorerPkgNameChangedListener(Ljava/util/function/Consumer;)V

    .line 981
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreReport;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    .line 982
    invoke-virtual {p1}, Lcom/android/server/wifi/DeviceConfigFacade;->getDryRunScorerPkgName()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, p3}, Lcom/android/server/wifi/WifiScoreReport;->isExternalScorerDryRun(Ljava/lang/String;I)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/server/wifi/WifiScoreReport;->mIsExternalScorerDryRun:Z

    .line 983
    iget-object p2, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    const/4 v0, 0x1

    xor-int/2addr p1, v0

    invoke-virtual {p2, p1}, Lcom/android/server/wifi/WifiGlobals;->setUsingExternalScorer(Z)V

    .line 986
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreReport;->mExternalScoreUpdateObserverProxy:Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;

    iget-object p2, p0, Lcom/android/server/wifi/WifiScoreReport;->mScoreUpdateObserverCallback:Lcom/android/server/wifi/WifiScoreReport$ScoreUpdateObserverProxy;

    invoke-virtual {p1, p2}, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;->registerCallback(Landroid/net/wifi/WifiManager$ScoreUpdateObserver;)V

    .line 988
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {p1, v0, p3}, Lcom/android/server/wifi/WifiMetrics;->setIsExternalWifiScorerOn(ZI)V

    .line 990
    invoke-direct {p0}, Lcom/android/server/wifi/WifiScoreReport;->getCurrentNetId()I

    move-result p1

    if-lez p1, :cond_58

    .line 991
    iget-boolean p2, p0, Lcom/android/server/wifi/WifiScoreReport;->mShouldReduceNetworkScore:Z

    if-nez p2, :cond_58

    .line 992
    iget-boolean p2, p0, Lcom/android/server/wifi/WifiScoreReport;->mIsUserSelected:Z

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/WifiScoreReport;->startConnectedNetworkScorer(IZ)Z

    :cond_58
    :goto_58
    return v0
.end method

.method public startConnectedNetworkScorer(IZ)Z
    .registers 8

    .line 1088
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "startConnectedNetworkScorer("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiScoreReport"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1089
    iput-boolean p2, p0, Lcom/android/server/wifi/WifiScoreReport;->mIsUserSelected:Z

    .line 1090
    invoke-direct {p0}, Lcom/android/server/wifi/WifiScoreReport;->getCurrentSessionId()I

    move-result v0

    .line 1091
    iget-object v2, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiConnectedNetworkScorerHolder:Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;

    const/4 v3, 0x0

    if-eqz v2, :cond_99

    .line 1092
    invoke-direct {p0}, Lcom/android/server/wifi/WifiScoreReport;->getCurrentNetId()I

    move-result v2

    if-ne p1, v2, :cond_99

    .line 1093
    invoke-direct {p0}, Lcom/android/server/wifi/WifiScoreReport;->isLocalOnlyOrRestrictedConnection()Z

    move-result v2

    if-nez v2, :cond_99

    const/4 v2, -0x1

    if-ne v0, v2, :cond_3b

    goto :goto_99

    .line 1105
    :cond_3b
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    .line 1106
    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getNetworkId()I

    move-result v1

    .line 1105
    invoke-virtual {p1, v1}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/WifiScoreReport;->mCurrentWifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    .line 1107
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-direct {p0}, Lcom/android/server/wifi/WifiScoreReport;->isPrimary()Z

    move-result v1

    if-eqz v1, :cond_54

    const/16 v1, 0x3c

    goto :goto_56

    :cond_54
    const/16 v1, 0x34

    :goto_56
    invoke-virtual {p1, v1}, Lcom/android/server/wifi/ExtendedWifiInfo;->setScore(I)V

    .line 1109
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreReport;->mNetworkPreEvaluationManager:Lcom/android/server/wifi/NetworkPreEvaluationManager;

    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreReport;->mCurrentWifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    .line 1110
    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v1

    .line 1109
    invoke-virtual {p1, v1, p2}, Lcom/android/server/wifi/NetworkPreEvaluationManager;->isPreEvaluationNeeded(Ljava/lang/String;Z)Z

    move-result p1

    .line 1111
    iget-object p2, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiConnectedNetworkScorerHolder:Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;

    iget-boolean v1, p0, Lcom/android/server/wifi/WifiScoreReport;->mIsUserSelected:Z

    iget-object v4, p0, Lcom/android/server/wifi/WifiScoreReport;->mCurrentWifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    iget v4, v4, Landroid/net/wifi/WifiConfiguration;->carrierId:I

    if-eq v4, v2, :cond_70

    const/4 v3, 0x1

    :cond_70
    invoke-virtual {p2, v0, v1, p1, v3}, Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;->startSession(IZZZ)V

    .line 1115
    iget-object p2, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiInfoNoReset:Landroid/net/wifi/WifiInfo;

    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/net/wifi/WifiInfo;->setBSSID(Ljava/lang/String;)V

    .line 1116
    iget-object p2, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiInfoNoReset:Landroid/net/wifi/WifiInfo;

    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v0}, Lcom/android/server/wifi/ExtendedWifiInfo;->getWifiSsid()Landroid/net/wifi/WifiSsid;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/net/wifi/WifiInfo;->setSSID(Landroid/net/wifi/WifiSsid;)V

    .line 1117
    iget-object p2, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiInfoNoReset:Landroid/net/wifi/WifiInfo;

    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/net/wifi/WifiInfo;->setRssi(I)V

    const-wide/16 v0, -0x1

    .line 1118
    iput-wide v0, p0, Lcom/android/server/wifi/WifiScoreReport;->mLastScoreBreachLowTimeMillis:J

    return p1

    .line 1095
    :cond_99
    :goto_99
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v2, "Cannot start external scoring netId="

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1096
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " currentNetId="

    .line 1097
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lcom/android/server/wifi/WifiScoreReport;->getCurrentNetId()I

    move-result p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1098
    iget-boolean p1, p0, Lcom/android/server/wifi/WifiScoreReport;->mVerboseLoggingEnabled:Z

    if-eqz p1, :cond_bf

    .line 1099
    const-string p1, " currentNetCapabilities="

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lcom/android/server/wifi/WifiScoreReport;->getCurrentNetCapabilities()Landroid/net/NetworkCapabilities;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 1101
    :cond_bf
    const-string p0, " sessionId="

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1102
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v3
.end method

.method public stopConnectedNetworkScorer()V
    .registers 8

    const/4 v0, 0x0

    .line 1126
    iput-object v0, p0, Lcom/android/server/wifi/WifiScoreReport;->mNetworkAgent:Lcom/android/server/wifi/WifiNetworkAgent;

    .line 1127
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiConnectedNetworkScorerHolder:Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;

    if-nez v0, :cond_8

    goto :goto_37

    .line 1130
    :cond_8
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiScoreReport$WifiConnectedNetworkScorerHolder;->stopSession()V

    .line 1132
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide v0

    .line 1134
    iget-wide v2, p0, Lcom/android/server/wifi/WifiScoreReport;->mLastScoreBreachLowTimeMillis:J

    const-wide/16 v4, -0x1

    cmp-long v6, v2, v4

    if-eqz v6, :cond_37

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x7148

    cmp-long v0, v0, v2

    if-ltz v0, :cond_37

    .line 1137
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiBlocklistMonitor:Lcom/android/server/wifi/WifiBlocklistMonitor;

    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wifi/WifiScoreReport;->mCurrentWifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    iget-object v3, p0, Lcom/android/server/wifi/WifiScoreReport;->mWifiInfo:Lcom/android/server/wifi/ExtendedWifiInfo;

    .line 1140
    invoke-virtual {v3}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v3

    const/16 v6, 0xb

    .line 1137
    invoke-virtual {v0, v1, v2, v6, v3}, Lcom/android/server/wifi/WifiBlocklistMonitor;->handleBssidConnectionFailure(Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;II)Z

    .line 1141
    iput-wide v4, p0, Lcom/android/server/wifi/WifiScoreReport;->mLastScoreBreachLowTimeMillis:J

    :cond_37
    :goto_37
    return-void
.end method
