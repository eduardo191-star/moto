.class public Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;
.super Ljava/lang/Object;
.source "DataStallRecoveryStats.java"


# static fields
.field private static final blacklist INLINE_EXECUTOR:Ljava/util/concurrent/Executor;

.field private static final blacklist REFRESH_DURATION_IN_MILLIS:J


# instance fields
.field private blacklist mBand:I

.field private blacklist mCarrierId:I

.field private blacklist mConnectivityDiagnosticsCallback:Landroid/net/ConnectivityDiagnosticsManager$ConnectivityDiagnosticsCallback;

.field private blacklist mConnectivityDiagnosticsManager:Landroid/net/ConnectivityDiagnosticsManager;

.field private blacklist mConvertedMccMnc:I

.field private blacklist mDnsConsecutiveTimeouts:I

.field private final blacklist mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mHandler:Landroid/os/Handler;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mIfaceName:Ljava/lang/String;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private blacklist mInternetLinkStatus:I

.field private final blacklist mIsDsrsDiagnosticsEnabled:Z

.field private blacklist mIsMultiSim:Z

.field private blacklist mIsOpportunistic:Z

.field private blacklist mLinkDownBandwidthKbps:I

.field private blacklist mLinkUpBandwidthKbps:I

.field private blacklist mMetricsReflashTime:J

.field private blacklist mNetworkProbesResult:I

.field private blacklist mNetworkProbesType:I

.field private blacklist mNetworkRegState:I

.field private blacklist mNetworkValidationResult:I

.field private blacklist mOtherNetworkRegState:I

.field private blacklist mOtherSignalStrength:I

.field private final blacklist mPhone:Lcom/android/internal/telephony/Phone;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mPhoneId:I

.field private blacklist mRat:I

.field private blacklist mSignalStrength:I

.field private final blacklist mTag:Ljava/lang/String;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mTcpMetricsCollectionPeriodMillis:I

.field private blacklist mTcpPacketFailRate:I

.field private final blacklist mTelephonyManager:Landroid/telephony/TelephonyManager;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field


# direct methods
.method public static synthetic blacklist $r8$lambda$aoGCXJeyDX1zB04MCobYr77fYZ8(Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;IZIIZI)V
    .registers 7

    .line 0
    invoke-direct/range {p0 .. p6}, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->lambda$uploadMetrics$1(IZIIZI)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$nLTFX4c0EwxODovRRzhHn5_Exew(Ljava/lang/Runnable;)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->lambda$static$0(Ljava/lang/Runnable;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmDnsConsecutiveTimeouts(Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mDnsConsecutiveTimeouts:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmIfaceName(Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;Ljava/lang/String;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mIfaceName:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmInternetLinkStatus(Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mInternetLinkStatus:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmNetworkProbesResult(Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mNetworkProbesResult:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmNetworkProbesType(Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mNetworkProbesType:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmNetworkValidationResult(Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mNetworkValidationResult:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmTcpMetricsCollectionPeriodMillis(Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mTcpMetricsCollectionPeriodMillis:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmTcpPacketFailRate(Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mTcpPacketFailRate:I

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 3

    .line 81
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MINUTES:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x3

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v0

    sput-wide v0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->REFRESH_DURATION_IN_MILLIS:J

    .line 133
    new-instance v0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->INLINE_EXECUTOR:Ljava/util/concurrent/Executor;

    return-void
.end method

.method public constructor blacklist <init>(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/flags/FeatureFlags;Lcom/android/internal/telephony/data/DataNetworkController;)V
    .registers 9
    .param p1    # Lcom/android/internal/telephony/Phone;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/android/internal/telephony/flags/FeatureFlags;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Lcom/android/internal/telephony/data/DataNetworkController;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 141
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 95
    iput-object v0, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mIfaceName:Ljava/lang/String;

    const-wide/16 v1, 0x0

    .line 99
    iput-wide v1, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mMetricsReflashTime:J

    const/4 v1, 0x0

    .line 101
    iput v1, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mPhoneId:I

    const/4 v2, -0x1

    .line 102
    iput v2, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mCarrierId:I

    .line 103
    iput v2, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mConvertedMccMnc:I

    .line 104
    iput v1, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mSignalStrength:I

    .line 105
    iput v1, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mBand:I

    .line 107
    iput v1, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mRat:I

    .line 108
    iput-boolean v1, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mIsOpportunistic:Z

    .line 109
    iput-boolean v1, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mIsMultiSim:Z

    .line 110
    iput v1, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mNetworkRegState:I

    .line 113
    iput v1, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mOtherSignalStrength:I

    .line 114
    iput v1, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mOtherNetworkRegState:I

    .line 117
    iput v2, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mInternetLinkStatus:I

    .line 120
    iput v1, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mLinkDownBandwidthKbps:I

    .line 121
    iput v1, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mLinkUpBandwidthKbps:I

    .line 124
    iput v2, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mNetworkProbesResult:I

    .line 125
    iput v2, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mNetworkProbesType:I

    .line 126
    iput v2, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mNetworkValidationResult:I

    .line 127
    iput v2, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mTcpMetricsCollectionPeriodMillis:I

    .line 128
    iput v2, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mTcpPacketFailRate:I

    .line 129
    iput v2, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mDnsConsecutiveTimeouts:I

    .line 131
    iput-object v0, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mConnectivityDiagnosticsManager:Landroid/net/ConnectivityDiagnosticsManager;

    .line 132
    iput-object v0, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mConnectivityDiagnosticsCallback:Landroid/net/ConnectivityDiagnosticsManager$ConnectivityDiagnosticsCallback;

    .line 142
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "DSRS-"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mTag:Ljava/lang/String;

    .line 143
    iput-object p1, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 144
    iput-object p2, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 146
    new-instance v3, Landroid/os/HandlerThread;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "-thread"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 147
    invoke-virtual {v3}, Landroid/os/HandlerThread;->start()V

    .line 148
    new-instance v2, Landroid/os/Handler;

    invoke-virtual {v3}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v2, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mHandler:Landroid/os/Handler;

    .line 149
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v3

    const-class v4, Landroid/telephony/TelephonyManager;

    invoke-virtual {v3, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/telephony/TelephonyManager;

    iput-object v3, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    .line 151
    new-instance v3, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats$1;

    .line 152
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lcom/android/internal/telephony/NetworkTypeController$$ExternalSyntheticLambda0;

    invoke-direct {v4, v2}, Lcom/android/internal/telephony/NetworkTypeController$$ExternalSyntheticLambda0;-><init>(Landroid/os/Handler;)V

    invoke-direct {v3, p0, v4}, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats$1;-><init>(Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;Ljava/util/concurrent/Executor;)V

    .line 151
    invoke-virtual {p3, v3}, Lcom/android/internal/telephony/data/DataNetworkController;->registerDataNetworkControllerCallback(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V

    .line 169
    invoke-interface {p2}, Lcom/android/internal/telephony/flags/FeatureFlags;->dsrsDiagnosticsEnabled()Z

    move-result p2

    iput-boolean p2, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mIsDsrsDiagnosticsEnabled:Z

    if-eqz p2, :cond_d7

    .line 174
    :try_start_9d
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object p1

    const-class p2, Landroid/net/ConnectivityDiagnosticsManager;

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/ConnectivityDiagnosticsManager;

    iput-object p1, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mConnectivityDiagnosticsManager:Landroid/net/ConnectivityDiagnosticsManager;

    .line 175
    new-instance p1, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats$2;

    invoke-direct {p1, p0}, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats$2;-><init>(Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;)V

    iput-object p1, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mConnectivityDiagnosticsCallback:Landroid/net/ConnectivityDiagnosticsManager$ConnectivityDiagnosticsCallback;

    .line 193
    iget-object p1, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mConnectivityDiagnosticsManager:Landroid/net/ConnectivityDiagnosticsManager;

    new-instance p2, Landroid/net/NetworkRequest$Builder;

    invoke-direct {p2}, Landroid/net/NetworkRequest$Builder;-><init>()V

    .line 195
    invoke-virtual {p2}, Landroid/net/NetworkRequest$Builder;->clearCapabilities()Landroid/net/NetworkRequest$Builder;

    move-result-object p2

    const/16 p3, 0xc

    .line 196
    invoke-virtual {p2, p3}, Landroid/net/NetworkRequest$Builder;->addCapability(I)Landroid/net/NetworkRequest$Builder;

    move-result-object p2

    .line 197
    invoke-virtual {p2, v1}, Landroid/net/NetworkRequest$Builder;->addTransportType(I)Landroid/net/NetworkRequest$Builder;

    move-result-object p2

    .line 198
    invoke-virtual {p2}, Landroid/net/NetworkRequest$Builder;->build()Landroid/net/NetworkRequest;

    move-result-object p2

    sget-object p3, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->INLINE_EXECUTOR:Ljava/util/concurrent/Executor;

    iget-object v1, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mConnectivityDiagnosticsCallback:Landroid/net/ConnectivityDiagnosticsManager$ConnectivityDiagnosticsCallback;

    .line 193
    invoke-virtual {p1, p2, p3, v1}, Landroid/net/ConnectivityDiagnosticsManager;->registerConnectivityDiagnosticsCallback(Landroid/net/NetworkRequest;Ljava/util/concurrent/Executor;Landroid/net/ConnectivityDiagnosticsManager$ConnectivityDiagnosticsCallback;)V
    :try_end_d2
    .catch Ljava/lang/Exception; {:try_start_9d .. :try_end_d2} :catch_d3

    goto :goto_d7

    .line 203
    :catch_d3
    iput-object v0, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mConnectivityDiagnosticsManager:Landroid/net/ConnectivityDiagnosticsManager;

    .line 204
    iput-object v0, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mConnectivityDiagnosticsCallback:Landroid/net/ConnectivityDiagnosticsManager$ConnectivityDiagnosticsCallback;

    :cond_d7
    :goto_d7
    return-void
.end method

.method private static blacklist getIsOpportunistic(Lcom/android/internal/telephony/Phone;)Z
    .registers 2
    .param p0    # Lcom/android/internal/telephony/Phone;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 371
    invoke-static {}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getInstance()Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    move-result-object v0

    .line 372
    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getSubscriptionInfoInternal(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object p0

    if-eqz p0, :cond_16

    .line 373
    invoke-virtual {p0}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->isOpportunistic()Z

    move-result p0

    if-eqz p0, :cond_16

    const/4 p0, 0x1

    goto :goto_17

    :cond_16
    const/4 p0, 0x0

    :goto_17
    return p0
.end method

.method private static synthetic blacklist lambda$static$0(Ljava/lang/Runnable;)V
    .registers 1

    .line 133
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method private synthetic blacklist lambda$uploadMetrics$1(IZIIZI)V
    .registers 29

    move-object/from16 v1, p0

    move/from16 v0, p1

    .line 229
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Set recovery action to "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->log(Ljava/lang/String;)V

    .line 233
    :try_start_18
    invoke-direct/range {p0 .. p0}, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->refreshMetricsData()V
    :try_end_1b
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_1b} :catch_9d

    .line 239
    iget v3, v1, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mCarrierId:I

    iget v4, v1, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mRat:I

    iget v5, v1, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mSignalStrength:I

    iget-boolean v7, v1, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mIsOpportunistic:Z

    iget-boolean v8, v1, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mIsMultiSim:Z

    iget v9, v1, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mBand:I

    iget v13, v1, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mOtherSignalStrength:I

    iget v14, v1, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mOtherNetworkRegState:I

    iget v15, v1, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mNetworkRegState:I

    iget v2, v1, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mPhoneId:I

    move/from16 v17, v2

    iget v2, v1, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mInternetLinkStatus:I

    move/from16 v19, v2

    iget v2, v1, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mLinkUpBandwidthKbps:I

    move/from16 v20, v2

    iget v2, v1, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mLinkDownBandwidthKbps:I

    move/from16 v21, v2

    const/16 v2, 0x13b

    move/from16 v6, p1

    move/from16 v10, p2

    move/from16 v11, p3

    move/from16 v12, p4

    move/from16 v16, p5

    move/from16 v18, p6

    invoke-static/range {v2 .. v21}, Lcom/android/internal/telephony/TelephonyStatsLog;->write(IIIIIZZIZIIIIIZIIIII)V

    .line 261
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Upload stats: Action:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", Recovered:"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v0, p2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", Duration:"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v0, p3

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", Reason:"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v0, p4

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", First validation:"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v0, p5

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", Duration of action:"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v0, p6

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->log(Ljava/lang/String;)V

    return-void

    :catch_9d
    move-exception v0

    move-object v2, v0

    .line 235
    const-string v0, "The metrics data cannot be refreshed."

    invoke-direct {v1, v0, v2}, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->loge(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method private blacklist log(Ljava/lang/String;)V
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 496
    iget-object p0, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mTag:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private blacklist logd(Ljava/lang/String;)V
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 500
    iget-object p0, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mTag:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private blacklist loge(Ljava/lang/String;)V
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 504
    iget-object p0, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mTag:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private blacklist loge(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 3
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 508
    iget-object p0, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mTag:Ljava/lang/String;

    invoke-static {p0, p1, p2}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private blacklist refreshMetricsData()V
    .registers 6

    .line 283
    const-string v0, "Refreshes the metrics data."

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->logd(Ljava/lang/String;)V

    .line 285
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mMetricsReflashTime:J

    .line 287
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v0

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mPhoneId:I

    .line 288
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getCarrierId()I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mCarrierId:I

    .line 289
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getSignalStrength()Landroid/telephony/SignalStrength;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/SignalStrength;->getLevel()I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mSignalStrength:I

    .line 290
    iget-boolean v0, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mIsDsrsDiagnosticsEnabled:Z

    if-eqz v0, :cond_5a

    .line 292
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getNetworkOperator()Ljava/lang/String;

    move-result-object v0

    .line 293
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v3, -0x1

    if-nez v2, :cond_58

    .line 295
    :try_start_3a
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mConvertedMccMnc:I
    :try_end_40
    .catch Ljava/lang/NumberFormatException; {:try_start_3a .. :try_end_40} :catch_41

    goto :goto_5a

    .line 297
    :catch_41
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Invalid MCCMNC format: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->loge(Ljava/lang/String;)V

    .line 298
    iput v3, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mConvertedMccMnc:I

    goto :goto_5a

    .line 301
    :cond_58
    iput v3, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mConvertedMccMnc:I

    .line 306
    :cond_5a
    :goto_5a
    invoke-direct {p0}, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->updateBandwidths()V

    .line 309
    invoke-direct {p0}, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->updateRatAndBand()V

    .line 312
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-static {v0}, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->getIsOpportunistic(Lcom/android/internal/telephony/Phone;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mIsOpportunistic:Z

    .line 315
    invoke-static {}, Lcom/android/internal/telephony/metrics/SimSlotState;->getCurrentState()Lcom/android/internal/telephony/metrics/SimSlotState;

    move-result-object v0

    iget v0, v0, Lcom/android/internal/telephony/metrics/SimSlotState;->numActiveSims:I

    if-le v0, v1, :cond_71

    goto :goto_72

    :cond_71
    const/4 v1, 0x0

    :goto_72
    iput-boolean v1, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mIsMultiSim:Z

    .line 318
    invoke-direct {p0}, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->updateNetworkRegState()V

    .line 321
    invoke-direct {p0}, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->updateDsdsInfo()V

    return-void
.end method

.method private blacklist updateBandwidths()V
    .registers 3

    const/4 v0, 0x0

    .line 328
    iput v0, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mLinkUpBandwidthKbps:I

    iput v0, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mLinkDownBandwidthKbps:I

    .line 330
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mIfaceName:Ljava/lang/String;

    if-nez v0, :cond_f

    .line 331
    const-string v0, "Interface name is null"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->loge(Ljava/lang/String;)V

    return-void

    .line 335
    :cond_f
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getDataNetworkController()Lcom/android/internal/telephony/data/DataNetworkController;

    move-result-object v0

    if-nez v0, :cond_1d

    .line 337
    const-string v0, "DataNetworkController is null"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->loge(Ljava/lang/String;)V

    return-void

    .line 341
    :cond_1d
    iget-object v1, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mIfaceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/data/DataNetworkController;->getDataNetworkByInterface(Ljava/lang/String;)Lcom/android/internal/telephony/data/DataNetwork;

    move-result-object v0

    if-nez v0, :cond_2b

    .line 343
    const-string v0, "DataNetwork is null"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->loge(Ljava/lang/String;)V

    return-void

    .line 346
    :cond_2b
    invoke-virtual {v0}, Lcom/android/internal/telephony/data/DataNetwork;->getNetworkCapabilities()Landroid/net/NetworkCapabilities;

    move-result-object v0

    if-nez v0, :cond_37

    .line 348
    const-string v0, "NetworkCapabilities is null"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->loge(Ljava/lang/String;)V

    return-void

    .line 352
    :cond_37
    invoke-virtual {v0}, Landroid/net/NetworkCapabilities;->getLinkDownstreamBandwidthKbps()I

    move-result v1

    iput v1, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mLinkDownBandwidthKbps:I

    .line 353
    invoke-virtual {v0}, Landroid/net/NetworkCapabilities;->getLinkUpstreamBandwidthKbps()I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mLinkUpBandwidthKbps:I

    return-void
.end method

.method private blacklist updateDsdsInfo()V
    .registers 7

    const/4 v0, 0x0

    .line 389
    iput v0, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mOtherSignalStrength:I

    .line 390
    iput v0, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mOtherNetworkRegState:I

    .line 392
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getPhones()[Lcom/android/internal/telephony/Phone;

    move-result-object v1

    array-length v2, v1

    :goto_a
    if-ge v0, v2, :cond_41

    aget-object v3, v1, v0

    .line 393
    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v4

    iget-object v5, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v5}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v5

    if-ne v4, v5, :cond_1b

    goto :goto_3e

    .line 394
    :cond_1b
    invoke-static {v3}, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->getIsOpportunistic(Lcom/android/internal/telephony/Phone;)Z

    move-result v4

    if-nez v4, :cond_3e

    .line 395
    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getSignalStrength()Landroid/telephony/SignalStrength;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/SignalStrength;->getLevel()I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mOtherSignalStrength:I

    .line 396
    invoke-interface {v3}, Lcom/android/internal/telephony/PhoneInternalInterface;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v0

    const/4 v1, 0x2

    const/4 v2, 0x1

    .line 397
    invoke-virtual {v0, v1, v2}, Landroid/telephony/ServiceState;->getNetworkRegistrationInfo(II)Landroid/telephony/NetworkRegistrationInfo;

    move-result-object v0

    if-eqz v0, :cond_41

    .line 400
    invoke-virtual {v0}, Landroid/telephony/NetworkRegistrationInfo;->getRegistrationState()I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mOtherNetworkRegState:I

    goto :goto_41

    :cond_3e
    :goto_3e
    add-int/lit8 v0, v0, 0x1

    goto :goto_a

    :cond_41
    :goto_41
    return-void
.end method

.method private blacklist updateNetworkRegState()V
    .registers 4

    const/4 v0, 0x0

    .line 377
    iput v0, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mNetworkRegState:I

    .line 380
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-interface {v0}, Lcom/android/internal/telephony/PhoneInternalInterface;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v0

    const/4 v1, 0x2

    const/4 v2, 0x1

    .line 381
    invoke-virtual {v0, v1, v2}, Landroid/telephony/ServiceState;->getNetworkRegistrationInfo(II)Landroid/telephony/NetworkRegistrationInfo;

    move-result-object v0

    if-eqz v0, :cond_17

    .line 384
    invoke-virtual {v0}, Landroid/telephony/NetworkRegistrationInfo;->getRegistrationState()I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mNetworkRegState:I

    :cond_17
    return-void
.end method

.method private blacklist updateRatAndBand()V
    .registers 4

    const/4 v0, 0x0

    .line 357
    iput v0, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mRat:I

    .line 358
    iput v0, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mBand:I

    .line 359
    iget-object v1, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-interface {v1}, Lcom/android/internal/telephony/PhoneInternalInterface;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v1

    if-nez v1, :cond_13

    .line 361
    const-string v0, "ServiceState is null"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->loge(Ljava/lang/String;)V

    return-void

    .line 365
    :cond_13
    invoke-virtual {v1}, Landroid/telephony/ServiceState;->getDataNetworkType()I

    move-result v1

    iput v1, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mRat:I

    const/16 v2, 0x12

    if-ne v1, v2, :cond_1e

    goto :goto_24

    .line 367
    :cond_1e
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-static {v0}, Lcom/android/internal/telephony/metrics/ServiceStateStats;->getBand(Lcom/android/internal/telephony/Phone;)I

    move-result v0

    :goto_24
    iput v0, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mBand:I

    return-void
.end method


# virtual methods
.method public blacklist getDataStallRecoveryMetricsData(IZIIIII)Landroid/os/Bundle;
    .registers 45

    move-object/from16 v1, p0

    move/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p7

    .line 427
    iget-boolean v0, v1, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mIsDsrsDiagnosticsEnabled:Z

    if-eqz v0, :cond_2a

    .line 429
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v8

    iget-wide v10, v1, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mMetricsReflashTime:J

    sub-long/2addr v8, v10

    .line 430
    sget-wide v10, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->REFRESH_DURATION_IN_MILLIS:J

    cmp-long v0, v8, v10

    if-lez v0, :cond_2a

    .line 433
    :try_start_1f
    invoke-direct/range {p0 .. p0}, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->refreshMetricsData()V
    :try_end_22
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_22} :catch_23

    goto :goto_2a

    :catch_23
    move-exception v0

    move-object v8, v0

    .line 435
    const-string v0, "The metrics data cannot be refreshed."

    invoke-direct {v1, v0, v8}, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->loge(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 440
    :cond_2a
    :goto_2a
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 442
    iget-boolean v8, v1, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mIsDsrsDiagnosticsEnabled:Z

    const-string v9, "LinkUpBandwidthKbps"

    const-string v10, "LinkDownBandwidthKbps"

    const-string v11, "InternetLinkStatus"

    const-string v12, "OtherNetworkRegState"

    const-string v13, "OtherSignalStrength"

    const-string v14, "NetworkRegState"

    const-string v15, "IsMultiSim"

    move-object/from16 v16, v9

    const-string v9, "IsOpportunistic"

    move-object/from16 v17, v10

    const-string v10, "Rat"

    move-object/from16 v18, v11

    const-string v11, "Band"

    move-object/from16 v19, v12

    const-string v12, "SignalStrength"

    move-object/from16 v20, v13

    const-string v13, "CarrierId"

    move-object/from16 v21, v14

    const-string v14, "PhoneId"

    move-object/from16 v22, v15

    const-string v15, "DurationOfAction"

    move-object/from16 v23, v9

    const-string v9, "Reason"

    move-object/from16 v24, v10

    const-string v10, "Duration"

    move-object/from16 v25, v11

    const-string v11, "IsRecovered"

    move-object/from16 v26, v12

    const-string v12, "Action"

    if-eqz v8, :cond_112

    .line 443
    invoke-virtual {v0, v12, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 444
    invoke-virtual {v0, v11, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 445
    invoke-virtual {v0, v10, v4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 446
    invoke-virtual {v0, v9, v5}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 447
    invoke-virtual {v0, v15, v7}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 448
    const-string v2, "ValidationCount"

    invoke-virtual {v0, v2, v6}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 449
    const-string v2, "ActionValidationCount"

    move/from16 v3, p6

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 450
    iget v2, v1, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mPhoneId:I

    invoke-virtual {v0, v14, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 451
    iget v2, v1, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mCarrierId:I

    invoke-virtual {v0, v13, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 452
    const-string v2, "MccMnc"

    iget v3, v1, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mConvertedMccMnc:I

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 453
    iget v2, v1, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mSignalStrength:I

    move-object/from16 v8, v26

    invoke-virtual {v0, v8, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 454
    iget v2, v1, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mBand:I

    move-object/from16 v3, v25

    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 455
    iget v2, v1, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mRat:I

    move-object/from16 v3, v24

    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 456
    iget-boolean v2, v1, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mIsOpportunistic:Z

    move-object/from16 v3, v23

    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 457
    iget-boolean v2, v1, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mIsMultiSim:Z

    move-object/from16 v3, v22

    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 458
    iget v2, v1, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mNetworkRegState:I

    move-object/from16 v3, v21

    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 459
    iget v2, v1, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mOtherSignalStrength:I

    move-object/from16 v3, v20

    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 460
    iget v2, v1, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mOtherNetworkRegState:I

    move-object/from16 v3, v19

    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 461
    iget v2, v1, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mInternetLinkStatus:I

    move-object/from16 v3, v18

    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 462
    iget v2, v1, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mLinkDownBandwidthKbps:I

    move-object/from16 v3, v17

    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 463
    iget v2, v1, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mLinkUpBandwidthKbps:I

    move-object/from16 v3, v16

    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 464
    const-string v2, "NetworkProbesResult"

    iget v3, v1, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mNetworkProbesResult:I

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 465
    const-string v2, "NetworkProbesType"

    iget v3, v1, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mNetworkProbesType:I

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 466
    const-string v2, "NetworkValidationResult"

    iget v3, v1, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mNetworkValidationResult:I

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 467
    const-string v2, "TcpMetricsCollectionPeriodMillis"

    iget v3, v1, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mTcpMetricsCollectionPeriodMillis:I

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 468
    const-string v2, "TcpPacketFailRate"

    iget v3, v1, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mTcpPacketFailRate:I

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 469
    const-string v2, "DnsConsecutiveTimeouts"

    iget v1, v1, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mDnsConsecutiveTimeouts:I

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    goto/16 :goto_196

    :cond_112
    move-object/from16 v27, v16

    move-object/from16 v28, v17

    move-object/from16 v29, v18

    move-object/from16 v30, v19

    move-object/from16 v31, v20

    move-object/from16 v32, v21

    move-object/from16 v33, v22

    move-object/from16 v34, v23

    move-object/from16 v35, v24

    move-object/from16 v36, v25

    move-object/from16 v8, v26

    .line 471
    invoke-virtual {v0, v12, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 472
    invoke-virtual {v0, v11, v3}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 473
    invoke-virtual {v0, v10, v4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 474
    invoke-virtual {v0, v9, v5}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const/4 v2, 0x1

    if-ne v6, v2, :cond_138

    goto :goto_139

    :cond_138
    const/4 v2, 0x0

    .line 475
    :goto_139
    const-string v3, "IsFirstValidation"

    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 476
    invoke-virtual {v0, v15, v7}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 477
    iget v2, v1, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mPhoneId:I

    invoke-virtual {v0, v14, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 478
    iget v2, v1, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mCarrierId:I

    invoke-virtual {v0, v13, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 479
    iget v2, v1, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mSignalStrength:I

    invoke-virtual {v0, v8, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 480
    iget v2, v1, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mBand:I

    move-object/from16 v3, v36

    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 481
    iget v2, v1, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mRat:I

    move-object/from16 v3, v35

    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 482
    iget-boolean v2, v1, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mIsOpportunistic:Z

    move-object/from16 v3, v34

    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 483
    iget-boolean v2, v1, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mIsMultiSim:Z

    move-object/from16 v3, v33

    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 484
    iget v2, v1, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mNetworkRegState:I

    move-object/from16 v3, v32

    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 485
    iget v2, v1, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mOtherSignalStrength:I

    move-object/from16 v3, v31

    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 486
    iget v2, v1, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mOtherNetworkRegState:I

    move-object/from16 v3, v30

    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 487
    iget v2, v1, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mInternetLinkStatus:I

    move-object/from16 v3, v29

    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 488
    iget v2, v1, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mLinkDownBandwidthKbps:I

    move-object/from16 v3, v28

    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 489
    iget v1, v1, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mLinkUpBandwidthKbps:I

    move-object/from16 v2, v27

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    :goto_196
    return-object v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 3

    .line 513
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DataStallRecoveryStats {Phone id:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", Signal strength:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mSignalStrength:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", Band:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mBand:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", RAT:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mRat:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", Opportunistic:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mIsOpportunistic:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", Multi-SIM:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mIsMultiSim:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", Network reg state:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mNetworkRegState:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", Other signal strength:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mOtherSignalStrength:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", Other network reg state:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mOtherNetworkRegState:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", Link status:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mInternetLinkStatus:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", Link down bandwidth:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mLinkDownBandwidthKbps:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", Link up bandwidth:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mLinkUpBandwidthKbps:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public blacklist uploadMetrics(IZIIZI)V
    .registers 17

    move-object v1, p0

    .line 227
    iget-object v8, v1, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;->mHandler:Landroid/os/Handler;

    new-instance v9, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats$$ExternalSyntheticLambda1;

    move-object v0, v9

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move/from16 v7, p6

    invoke-direct/range {v0 .. v7}, Lcom/android/internal/telephony/metrics/DataStallRecoveryStats$$ExternalSyntheticLambda1;-><init>(Lcom/android/internal/telephony/metrics/DataStallRecoveryStats;IZIIZI)V

    invoke-virtual {v8, v9}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
