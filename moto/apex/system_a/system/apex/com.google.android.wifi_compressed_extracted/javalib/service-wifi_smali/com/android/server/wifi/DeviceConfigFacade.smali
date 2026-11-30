.class public Lcom/android/server/wifi/DeviceConfigFacade;
.super Ljava/lang/Object;
.source "DeviceConfigFacade.java"


# static fields
.field protected static final DEFAULT_ABNORMAL_CONNECTION_DURATION_MS:I


# instance fields
.field private mAbnormalConnectionDurationMs:I

.field private mAbnormalDisconnectionReasonCodeMask:J

.field private mAdjustPollRssiIntervalEnabled:Z

.field private mApmEnhancementEnabled:Z

.field private mApplicationQosPolicyApiEnabled:Z

.field private mAssocRejectionCountMin:I

.field private mAssocRejectionHighThrPercent:I

.field private mAssocTimeoutCountMin:I

.field private mAssocTimeoutHighThrPercent:I

.field private mAuthFailureCountMin:I

.field private mAuthFailureHighThrPercent:I

.field private mBandwidthEstimatorLargeTimeConstantSec:I

.field private mBugReportMinWindowMs:I

.field private mBugReportThresholdExtraRatio:I

.field private mConnectionFailureCountMin:I

.field private mConnectionFailureDisconnectionCountMin:I

.field private mConnectionFailureDisconnectionHighThrPercent:I

.field private mConnectionFailureHighThrPercent:I

.field private final mContext:Landroid/content/Context;

.field private mDataStallCcaLevelThr:I

.field private mDataStallDurationMs:I

.field private mDataStallRxTputThrKbps:I

.field private mDataStallTxPerThr:I

.field private mDataStallTxTputThrKbps:I

.field private mDisabledAutoBugreports:Ljava/util/Set;

.field private mDisconnectionNonlocalCountMin:I

.field private mDisconnectionNonlocalHighThrPercent:I

.field private mDryRunScorerPkgName:Ljava/lang/String;

.field private mDryRunScorerPkgNameChangedListener:Ljava/util/function/Consumer;

.field private final mFeatureFlags:Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

.field private mHandleRssiOrganicKernelFailuresEnabled:Z

.field private mHealthMonitorFwAlertValidTimeMs:I

.field private mHealthMonitorMinNumConnectionAttempt:I

.field private mHealthMonitorMinRssiThrDbm:I

.field private mHealthMonitorRatioThrNumerator:I

.field private mHealthMonitorRssiPollValidTimeMs:I

.field private mHealthMonitorShortConnectionDurationThrMs:I

.field private mHighPerfLockDeprecated:Z

.field private mIncludePasspointSsidsInPnoScans:Z

.field private mInterfaceFailureBugreportEnabled:Z

.field private mIsAbnormalConnectionBugreportEnabled:Z

.field private mIsAbnormalConnectionFailureBugreportEnabled:Z

.field private mIsAbnormalDisconnectionBugreportEnabled:Z

.field private mIsOverlappingConnectionBugreportEnabled:Z

.field private mMinConfirmationDurationSendLowScoreMs:I

.field private mNonPersistentMacRandomizationSsidAllowlist:Ljava/util/Set;

.field private mNonPersistentMacRandomizationSsidBlocklist:Ljava/util/Set;

.field private mNonstationaryScanRssiValidTimeMs:I

.field private mOobPseudonymEnabled:Ljava/util/Optional;

.field private mOobPseudonymFeatureFlagChangedListener:Ljava/util/function/Consumer;

.field private mOverlappingConnectionDurationThresholdMs:I

.field private mP2pFailureBugreportEnabled:Z

.field private mRandomizationFlakySsidHotlist:Ljava/util/Set;

.field private mRssiThresholdNotSendLowScoreToCsDbm:I

.field private mRxLinkSpeedLowThresholdMbps:I

.field private mRxPktPerSecondThr:I

.field private mRxTputSufficientHighThrKbps:I

.field private mRxTputSufficientLowThrKbps:I

.field private mShortConnectionNonlocalCountMin:I

.field private mShortConnectionNonlocalHighThrPercent:I

.field private mSoftwarePnoEnabled:Z

.field private mStationaryScanRssiValidTimeMs:I

.field private mTputSufficientRatioThrDen:I

.field private mTputSufficientRatioThrNum:I

.field private mTrafficStatsThresholdMaxKbyte:I

.field private mTxLinkSpeedLowThresholdMbps:I

.field private mTxPktPerSecondThr:I

.field private mTxTputSufficientHighThrKbps:I

.field private mTxTputSufficientLowThrKbps:I

.field private mWifiBatterySaverEnabled:Z

.field private final mWifiHandler:Landroid/os/Handler;

.field private final mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;


# direct methods
.method public static synthetic $r8$lambda$2r-b2nFIgQCIqpaJBHoshGgnOCg(Lcom/android/server/wifi/DeviceConfigFacade;Landroid/provider/DeviceConfig$Properties;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/DeviceConfigFacade;->lambda$new$1(Landroid/provider/DeviceConfig$Properties;)V

    return-void
.end method

.method public static synthetic $r8$lambda$GAHAERfjBeNCr-N9SabVKM_EWjQ(Lcom/android/server/wifi/DeviceConfigFacade;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/DeviceConfigFacade;->lambda$updateDeviceConfigFlags$2(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$kE3c-0NWZHNxLK-gaoLADbuiMUM(Landroid/os/Handler;Ljava/lang/Runnable;)V
    .registers 2

    .line 231
    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public static synthetic $r8$lambda$koD4wH4UGNMZBfK3KO4CdaONvFo(Lcom/android/server/wifi/DeviceConfigFacade;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/DeviceConfigFacade;->lambda$updateDeviceConfigFlags$3(Ljava/lang/String;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    const/16 v0, 0x7530

    .line 49
    sput v0, Lcom/android/server/wifi/DeviceConfigFacade;->DEFAULT_ABNORMAL_CONNECTION_DURATION_MS:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;Lcom/android/server/wifi/WifiMetrics;)V
    .registers 5

    .line 223
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 210
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mOobPseudonymEnabled:Ljava/util/Optional;

    const/4 v0, 0x0

    .line 211
    iput-object v0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mOobPseudonymFeatureFlagChangedListener:Ljava/util/function/Consumer;

    .line 213
    iput-object v0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mDryRunScorerPkgNameChangedListener:Ljava/util/function/Consumer;

    .line 219
    sget-object v0, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    iput-object v0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mDisabledAutoBugreports:Ljava/util/Set;

    .line 224
    iput-object p1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mContext:Landroid/content/Context;

    .line 225
    iput-object p3, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    .line 226
    iput-object p2, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mWifiHandler:Landroid/os/Handler;

    .line 227
    new-instance p1, Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlagsImpl;

    invoke-direct {p1}, Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlagsImpl;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mFeatureFlags:Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

    .line 228
    invoke-direct {p0}, Lcom/android/server/wifi/DeviceConfigFacade;->updateDeviceConfigFlags()V

    .line 229
    new-instance p1, Lcom/android/server/wifi/DeviceConfigFacade$$ExternalSyntheticLambda0;

    invoke-direct {p1, p2}, Lcom/android/server/wifi/DeviceConfigFacade$$ExternalSyntheticLambda0;-><init>(Landroid/os/Handler;)V

    new-instance p2, Lcom/android/server/wifi/DeviceConfigFacade$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0}, Lcom/android/server/wifi/DeviceConfigFacade$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/DeviceConfigFacade;)V

    const-string p0, "wifi"

    invoke-static {p0, p1, p2}, Landroid/provider/DeviceConfig;->addOnPropertiesChangedListener(Ljava/lang/String;Ljava/util/concurrent/Executor;Landroid/provider/DeviceConfig$OnPropertiesChangedListener;)V

    return-void
.end method

.method private getDisabledAutoBugreports()Ljava/util/Set;
    .registers 6

    .line 430
    const-string p0, "disabled_auto_bugreport_title_and_description"

    const/4 v0, 0x0

    const-string v1, "wifi"

    invoke-static {v1, p0, v0}, Landroid/provider/DeviceConfig;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_35

    .line 432
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_12

    goto :goto_35

    .line 435
    :cond_12
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    .line 436
    const-string v1, ","

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 437
    array-length v1, p0

    const/4 v2, 0x0

    :goto_1f
    if-ge v2, v1, :cond_30

    aget-object v3, p0, v2

    .line 438
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_2a

    goto :goto_2d

    .line 441
    :cond_2a
    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :goto_2d
    add-int/lit8 v2, v2, 0x1

    goto :goto_1f

    .line 443
    :cond_30
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p0

    return-object p0

    .line 433
    :cond_35
    :goto_35
    sget-object p0, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    return-object p0
.end method

.method private getUnmodifiableSetQuoted(Ljava/lang/String;)Ljava/util/Set;
    .registers 7

    .line 447
    const-string p0, "wifi"

    const-string v0, ""

    invoke-static {p0, p1, v0}, Landroid/provider/DeviceConfig;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 448
    new-instance p1, Landroid/util/ArraySet;

    invoke-direct {p1}, Landroid/util/ArraySet;-><init>()V

    .line 449
    const-string v0, ","

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 450
    array-length v0, p0

    const/4 v1, 0x0

    :goto_15
    if-ge v1, v0, :cond_37

    aget-object v2, p0, v1

    .line 451
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_20

    goto :goto_34

    .line 454
    :cond_20
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\""

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :goto_34
    add-int/lit8 v1, v1, 0x1

    goto :goto_15

    .line 456
    :cond_37
    invoke-static {p1}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$new$1(Landroid/provider/DeviceConfig$Properties;)V
    .registers 2

    .line 233
    invoke-direct {p0}, Lcom/android/server/wifi/DeviceConfigFacade;->updateDeviceConfigFlags()V

    return-void
.end method

.method private synthetic lambda$updateDeviceConfigFlags$2(Z)V
    .registers 2

    .line 403
    iget-object p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mOobPseudonymFeatureFlagChangedListener:Ljava/util/function/Consumer;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method private synthetic lambda$updateDeviceConfigFlags$3(Ljava/lang/String;)V
    .registers 2

    .line 412
    iget-object p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mDryRunScorerPkgNameChangedListener:Ljava/util/function/Consumer;

    invoke-interface {p0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method private updateDeviceConfigFlags()V
    .registers 10

    .line 238
    const-string v0, "wifi"

    const-string v1, "abnormal_connection_bugreport_enabled"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mIsAbnormalConnectionBugreportEnabled:Z

    .line 240
    const-string v1, "abnormal_connection_duration_ms"

    sget v3, Lcom/android/server/wifi/DeviceConfigFacade;->DEFAULT_ABNORMAL_CONNECTION_DURATION_MS:I

    invoke-static {v0, v1, v3}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mAbnormalConnectionDurationMs:I

    .line 244
    const-string v1, "data_stall_duration_ms"

    const/16 v3, 0x5dc

    invoke-static {v0, v1, v3}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mDataStallDurationMs:I

    .line 246
    const-string v1, "data_stall_tx_tput_thr_kbps"

    const/16 v3, 0x7d0

    invoke-static {v0, v1, v3}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mDataStallTxTputThrKbps:I

    .line 248
    const-string v1, "data_stall_rx_tput_thr_kbps"

    invoke-static {v0, v1, v3}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mDataStallRxTputThrKbps:I

    .line 250
    const-string v1, "data_stall_tx_per_thr"

    const/16 v4, 0x5a

    invoke-static {v0, v1, v4}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mDataStallTxPerThr:I

    .line 252
    const-string v1, "data_stall_cca_level_thr"

    const/16 v4, 0x100

    invoke-static {v0, v1, v4}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mDataStallCcaLevelThr:I

    .line 254
    iget-object v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget v4, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mDataStallDurationMs:I

    invoke-virtual {v1, v4}, Lcom/android/server/wifi/WifiMetrics;->setDataStallDurationMs(I)V

    .line 255
    iget-object v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget v4, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mDataStallTxTputThrKbps:I

    invoke-virtual {v1, v4}, Lcom/android/server/wifi/WifiMetrics;->setDataStallTxTputThrKbps(I)V

    .line 256
    iget-object v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget v4, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mDataStallRxTputThrKbps:I

    invoke-virtual {v1, v4}, Lcom/android/server/wifi/WifiMetrics;->setDataStallRxTputThrKbps(I)V

    .line 257
    iget-object v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget v4, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mDataStallTxPerThr:I

    invoke-virtual {v1, v4}, Lcom/android/server/wifi/WifiMetrics;->setDataStallTxPerThr(I)V

    .line 258
    iget-object v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget v4, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mDataStallCcaLevelThr:I

    invoke-virtual {v1, v4}, Lcom/android/server/wifi/WifiMetrics;->setDataStallCcaLevelThr(I)V

    .line 260
    const-string v1, "tput_sufficient_low_thr_kbps"

    invoke-static {v0, v1, v3}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mTxTputSufficientLowThrKbps:I

    .line 262
    const-string v1, "tput_sufficient_high_thr_kbps"

    const/16 v4, 0x1f40

    invoke-static {v0, v1, v4}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mTxTputSufficientHighThrKbps:I

    .line 264
    const-string v1, "rx_tput_sufficient_low_thr_kbps"

    invoke-static {v0, v1, v3}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mRxTputSufficientLowThrKbps:I

    .line 266
    const-string v1, "rx_tput_sufficient_high_thr_kbps"

    invoke-static {v0, v1, v4}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mRxTputSufficientHighThrKbps:I

    .line 268
    const-string v1, "tput_sufficient_ratio_thr_num"

    const/4 v3, 0x2

    invoke-static {v0, v1, v3}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mTputSufficientRatioThrNum:I

    .line 270
    const-string v1, "tput_sufficient_ratio_thr_den"

    const/4 v5, 0x1

    invoke-static {v0, v1, v5}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mTputSufficientRatioThrDen:I

    .line 272
    const-string v1, "tx_pkt_per_second_thr"

    invoke-static {v0, v1, v3}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mTxPktPerSecondThr:I

    .line 274
    const-string v1, "rx_pkt_per_second_thr"

    invoke-static {v0, v1, v3}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mRxPktPerSecondThr:I

    .line 277
    const-string v1, "connection_failure_high_thr_percent"

    const/16 v6, 0x28

    invoke-static {v0, v1, v6}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mConnectionFailureHighThrPercent:I

    .line 280
    const-string v1, "connection_failure_count_min"

    const/4 v6, 0x6

    invoke-static {v0, v1, v6}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mConnectionFailureCountMin:I

    .line 283
    const-string v1, "connection_failure_disconnection_high_thr_percent"

    const/16 v7, 0x1e

    invoke-static {v0, v1, v7}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mConnectionFailureDisconnectionHighThrPercent:I

    .line 286
    const-string v1, "connection_failure_disconnection_count_min"

    const/4 v8, 0x5

    invoke-static {v0, v1, v8}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mConnectionFailureDisconnectionCountMin:I

    .line 289
    const-string v1, "assoc_rejection_high_thr_percent"

    invoke-static {v0, v1, v7}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mAssocRejectionHighThrPercent:I

    .line 292
    const-string v1, "assoc_rejection_count_min"

    const/4 v8, 0x3

    invoke-static {v0, v1, v8}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mAssocRejectionCountMin:I

    .line 295
    const-string v1, "assoc_timeout_high_thr_percent"

    invoke-static {v0, v1, v7}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mAssocTimeoutHighThrPercent:I

    .line 298
    const-string v1, "assoc_timeout_count_min"

    invoke-static {v0, v1, v8}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mAssocTimeoutCountMin:I

    .line 301
    const-string v1, "auth_failure_high_thr_percent"

    invoke-static {v0, v1, v7}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mAuthFailureHighThrPercent:I

    .line 304
    const-string v1, "auth_failure_count_min"

    invoke-static {v0, v1, v8}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mAuthFailureCountMin:I

    .line 307
    const-string v1, "short_connection_nonlocal_high_thr_percent"

    const/16 v7, 0x14

    invoke-static {v0, v1, v7}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mShortConnectionNonlocalHighThrPercent:I

    .line 310
    const-string v1, "short_connection_nonlocal_count_min"

    invoke-static {v0, v1, v8}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mShortConnectionNonlocalCountMin:I

    .line 313
    const-string v1, "disconnection_nonlocal_high_thr_percent"

    const/16 v7, 0x19

    invoke-static {v0, v1, v7}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mDisconnectionNonlocalHighThrPercent:I

    .line 316
    const-string v1, "disconnection_nonlocal_count_min"

    invoke-static {v0, v1, v8}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mDisconnectionNonlocalCountMin:I

    .line 319
    const-string v1, "health_monitor_ratio_thr_numerator"

    const/4 v7, 0x4

    invoke-static {v0, v1, v7}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mHealthMonitorRatioThrNumerator:I

    .line 322
    const-string v1, "health_monitor_min_rssi_thr_dbm"

    const/16 v7, -0x44

    invoke-static {v0, v1, v7}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mHealthMonitorMinRssiThrDbm:I

    .line 326
    const-string v1, "randomization_flaky_ssid_hotlist"

    .line 327
    invoke-direct {p0, v1}, Lcom/android/server/wifi/DeviceConfigFacade;->getUnmodifiableSetQuoted(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mRandomizationFlakySsidHotlist:Ljava/util/Set;

    .line 328
    const-string v1, "aggressive_randomization_ssid_allowlist"

    .line 329
    invoke-direct {p0, v1}, Lcom/android/server/wifi/DeviceConfigFacade;->getUnmodifiableSetQuoted(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mNonPersistentMacRandomizationSsidAllowlist:Ljava/util/Set;

    .line 330
    const-string v1, "aggressive_randomization_ssid_blocklist"

    .line 331
    invoke-direct {p0, v1}, Lcom/android/server/wifi/DeviceConfigFacade;->getUnmodifiableSetQuoted(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mNonPersistentMacRandomizationSsidBlocklist:Ljava/util/Set;

    .line 333
    const-string v1, "abnormal_connection_failure_bugreport_enabled"

    invoke-static {v0, v1, v2}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mIsAbnormalConnectionFailureBugreportEnabled:Z

    .line 335
    const-string v1, "abnormal_disconnection_bugreport_enabled"

    invoke-static {v0, v1, v2}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mIsAbnormalDisconnectionBugreportEnabled:Z

    .line 337
    const-string v1, "health_monitor_min_num_connection_attempt"

    const/16 v7, 0xa

    invoke-static {v0, v1, v7}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mHealthMonitorMinNumConnectionAttempt:I

    .line 340
    const-string v1, "bug_report_min_window_ms"

    const v7, 0x36ee80

    invoke-static {v0, v1, v7}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mBugReportMinWindowMs:I

    .line 343
    const-string v1, "report_bug_report_threshold_extra_ratio"

    invoke-static {v0, v1, v3}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mBugReportThresholdExtraRatio:I

    .line 346
    const-string v1, "overlapping_connection_bugreport_enabled"

    invoke-static {v0, v1, v2}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mIsOverlappingConnectionBugreportEnabled:Z

    .line 348
    const-string v1, "overlapping_connection_duration_threshold_ms"

    const v3, 0x124f8

    invoke-static {v0, v1, v3}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mOverlappingConnectionDurationThresholdMs:I

    .line 351
    const-string v1, "tx_link_speed_low_threshold_mbps"

    const/16 v3, 0x9

    invoke-static {v0, v1, v3}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mTxLinkSpeedLowThresholdMbps:I

    .line 354
    const-string v1, "rx_link_speed_low_threshold_mbps"

    invoke-static {v0, v1, v3}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mRxLinkSpeedLowThresholdMbps:I

    .line 357
    const-string v1, "battery_saver_enabled"

    invoke-static {v0, v1, v2}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mWifiBatterySaverEnabled:Z

    .line 359
    const-string v1, "health_monitor_short_connection_duration_thr_ms"

    const/16 v3, 0x4e20

    invoke-static {v0, v1, v3}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mHealthMonitorShortConnectionDurationThrMs:I

    .line 362
    const-string v1, "abnormal_disconnection_reason_code_mask"

    const-wide v7, 0x4000000d5L

    invoke-static {v0, v1, v7, v8}, Landroid/provider/DeviceConfig;->getLong(Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide v7

    iput-wide v7, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mAbnormalDisconnectionReasonCodeMask:J

    .line 365
    const-string v1, "health_monitor_rssi_poll_valid_time_ms"

    const/16 v3, 0x834

    invoke-static {v0, v1, v3}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mHealthMonitorRssiPollValidTimeMs:I

    .line 368
    const-string v1, "nonstationary_scan_rssi_valid_time_ms"

    const/16 v3, 0x1388

    invoke-static {v0, v1, v3}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mNonstationaryScanRssiValidTimeMs:I

    .line 371
    const-string v1, "stationary_scan_rssi_valid_time_ms"

    invoke-static {v0, v1, v4}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mStationaryScanRssiValidTimeMs:I

    .line 374
    const-string v1, "health_monitor_fw_alert_valid_time_ms"

    const/4 v7, -0x1

    invoke-static {v0, v1, v7}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mHealthMonitorFwAlertValidTimeMs:I

    .line 377
    iget-object v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget v7, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mHealthMonitorRssiPollValidTimeMs:I

    invoke-virtual {v1, v7}, Lcom/android/server/wifi/WifiMetrics;->setHealthMonitorRssiPollValidTimeMs(I)V

    .line 378
    const-string v1, "min_confirmation_duration_send_low_score_ms"

    invoke-static {v0, v1, v3}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mMinConfirmationDurationSendLowScoreMs:I

    .line 381
    const-string v1, "rssi_threshold_not_send_low_score_to_cs_dbm"

    const/16 v3, -0x43

    invoke-static {v0, v1, v3}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mRssiThresholdNotSendLowScoreToCsDbm:I

    .line 384
    const-string v1, "traffic_stats_threshold_max_kbyte"

    invoke-static {v0, v1, v4}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mTrafficStatsThresholdMaxKbyte:I

    .line 386
    const-string v1, "bandwidth_estimator_time_constant_large_sec"

    invoke-static {v0, v1, v6}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mBandwidthEstimatorLargeTimeConstantSec:I

    .line 389
    const-string v1, "interface_failure_bugreport_enabled"

    invoke-static {v0, v1, v2}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mInterfaceFailureBugreportEnabled:Z

    .line 391
    const-string v1, "p2p_failure_bugreport_enabled"

    invoke-static {v0, v1, v2}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mP2pFailureBugreportEnabled:Z

    .line 393
    const-string v1, "apm_enhancement_enabled"

    invoke-static {v0, v1, v2}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mApmEnhancementEnabled:Z

    .line 395
    const-string v1, "high_perf_lock_deprecated"

    invoke-static {v0, v1, v5}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mHighPerfLockDeprecated:Z

    .line 397
    const-string v1, "oob_pseudonym_enabled"

    invoke-static {v0, v1, v5}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    .line 399
    iget-object v3, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mOobPseudonymEnabled:Ljava/util/Optional;

    invoke-virtual {v3}, Ljava/util/Optional;->isPresent()Z

    move-result v3

    if-eqz v3, :cond_25b

    iget-object v3, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mOobPseudonymEnabled:Ljava/util/Optional;

    .line 400
    invoke-virtual {v3}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eq v3, v1, :cond_25b

    iget-object v3, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mOobPseudonymFeatureFlagChangedListener:Ljava/util/function/Consumer;

    if-eqz v3, :cond_25b

    .line 402
    iget-object v3, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mWifiHandler:Landroid/os/Handler;

    new-instance v4, Lcom/android/server/wifi/DeviceConfigFacade$$ExternalSyntheticLambda2;

    invoke-direct {v4, p0, v1}, Lcom/android/server/wifi/DeviceConfigFacade$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/wifi/DeviceConfigFacade;Z)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 405
    :cond_25b
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mOobPseudonymEnabled:Ljava/util/Optional;

    .line 407
    const-string v1, "dry_run_scorer_pkg_name"

    const-string v3, ""

    invoke-static {v0, v1, v3}, Landroid/provider/DeviceConfig;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 409
    iget-object v3, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mDryRunScorerPkgNameChangedListener:Ljava/util/function/Consumer;

    if-eqz v3, :cond_283

    iget-object v3, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mDryRunScorerPkgName:Ljava/lang/String;

    .line 410
    invoke-virtual {v1, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_283

    .line 411
    iget-object v3, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mWifiHandler:Landroid/os/Handler;

    new-instance v4, Lcom/android/server/wifi/DeviceConfigFacade$$ExternalSyntheticLambda3;

    invoke-direct {v4, p0, v1}, Lcom/android/server/wifi/DeviceConfigFacade$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/wifi/DeviceConfigFacade;Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 414
    :cond_283
    iput-object v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mDryRunScorerPkgName:Ljava/lang/String;

    .line 416
    const-string v1, "application_qos_policy_api_enabled"

    invoke-static {v0, v1, v5}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mApplicationQosPolicyApiEnabled:Z

    .line 418
    const-string v1, "adjust_poll_rssi_interval_enabled"

    .line 419
    invoke-static {v0, v1, v2}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mAdjustPollRssiIntervalEnabled:Z

    .line 420
    const-string v1, "software_pno_enabled"

    invoke-static {v0, v1, v2}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mSoftwarePnoEnabled:Z

    .line 422
    const-string v1, "include_passpoint_ssids_in_pno_scans"

    invoke-static {v0, v1, v5}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mIncludePasspointSsidsInPnoScans:Z

    .line 424
    const-string v1, "handle_rssi_organic_kernel_failures_enabled"

    invoke-static {v0, v1, v5}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mHandleRssiOrganicKernelFailuresEnabled:Z

    .line 426
    invoke-direct {p0}, Lcom/android/server/wifi/DeviceConfigFacade;->getDisabledAutoBugreports()Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mDisabledAutoBugreports:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public getAbnormalConnectionDurationMs()I
    .registers 1

    .line 470
    iget p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mAbnormalConnectionDurationMs:I

    return p0
.end method

.method public getAbnormalDisconnectionReasonCodeMask()J
    .registers 3

    .line 782
    iget-wide v0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mAbnormalDisconnectionReasonCodeMask:J

    return-wide v0
.end method

.method public getAssocRejectionCountMin()I
    .registers 1

    .line 607
    iget p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mAssocRejectionCountMin:I

    return p0
.end method

.method public getAssocRejectionHighThrPercent()I
    .registers 1

    .line 600
    iget p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mAssocRejectionHighThrPercent:I

    return p0
.end method

.method public getAssocTimeoutCountMin()I
    .registers 1

    .line 621
    iget p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mAssocTimeoutCountMin:I

    return p0
.end method

.method public getAssocTimeoutHighThrPercent()I
    .registers 1

    .line 614
    iget p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mAssocTimeoutHighThrPercent:I

    return p0
.end method

.method public getAuthFailureCountMin()I
    .registers 1

    .line 636
    iget p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mAuthFailureCountMin:I

    return p0
.end method

.method public getAuthFailureHighThrPercent()I
    .registers 1

    .line 629
    iget p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mAuthFailureHighThrPercent:I

    return p0
.end method

.method public getBandwidthEstimatorLargeTimeConstantSec()I
    .registers 1

    .line 841
    iget p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mBandwidthEstimatorLargeTimeConstantSec:I

    return p0
.end method

.method public getBugReportMinWindowMs()I
    .registers 1

    .line 726
    iget p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mBugReportMinWindowMs:I

    return p0
.end method

.method public getBugReportThresholdExtraRatio()I
    .registers 1

    .line 733
    iget p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mBugReportThresholdExtraRatio:I

    return p0
.end method

.method public getConnectionFailureCountMin()I
    .registers 1

    .line 593
    iget p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mConnectionFailureCountMin:I

    return p0
.end method

.method public getConnectionFailureDisconnectionCountMin()I
    .registers 1

    .line 579
    iget p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mConnectionFailureDisconnectionCountMin:I

    return p0
.end method

.method public getConnectionFailureDisconnectionHighThrPercent()I
    .registers 1

    .line 586
    iget p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mConnectionFailureDisconnectionHighThrPercent:I

    return p0
.end method

.method public getConnectionFailureHighThrPercent()I
    .registers 1

    .line 572
    iget p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mConnectionFailureHighThrPercent:I

    return p0
.end method

.method public getDataStallCcaLevelThr()I
    .registers 1

    .line 505
    iget p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mDataStallCcaLevelThr:I

    return p0
.end method

.method public getDataStallDurationMs()I
    .registers 1

    .line 477
    iget p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mDataStallDurationMs:I

    return p0
.end method

.method public getDataStallRxTputThrKbps()I
    .registers 1

    .line 491
    iget p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mDataStallRxTputThrKbps:I

    return p0
.end method

.method public getDataStallTxPerThr()I
    .registers 1

    .line 498
    iget p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mDataStallTxPerThr:I

    return p0
.end method

.method public getDataStallTxTputThrKbps()I
    .registers 1

    .line 484
    iget p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mDataStallTxTputThrKbps:I

    return p0
.end method

.method public getDisabledAutoBugreportTitleAndDetails()Ljava/util/Set;
    .registers 1

    .line 943
    iget-object p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mDisabledAutoBugreports:Ljava/util/Set;

    return-object p0
.end method

.method public getDisconnectionNonlocalCountMin()I
    .registers 1

    .line 664
    iget p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mDisconnectionNonlocalCountMin:I

    return p0
.end method

.method public getDisconnectionNonlocalHighThrPercent()I
    .registers 1

    .line 657
    iget p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mDisconnectionNonlocalHighThrPercent:I

    return p0
.end method

.method public getDryRunScorerPkgName()Ljava/lang/String;
    .registers 1

    .line 935
    iget-object p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mDryRunScorerPkgName:Ljava/lang/String;

    return-object p0
.end method

.method public getFeatureFlags()Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;
    .registers 1

    .line 947
    iget-object p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mFeatureFlags:Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

    return-object p0
.end method

.method public getHealthMonitorFwAlertValidTimeMs()I
    .registers 1

    .line 811
    iget p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mHealthMonitorFwAlertValidTimeMs:I

    return p0
.end method

.method public getHealthMonitorMinNumConnectionAttempt()I
    .registers 1

    .line 719
    iget p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mHealthMonitorMinNumConnectionAttempt:I

    return p0
.end method

.method public getHealthMonitorMinRssiThrDbm()I
    .registers 1

    .line 678
    iget p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mHealthMonitorMinRssiThrDbm:I

    return p0
.end method

.method public getHealthMonitorRatioThrNumerator()I
    .registers 1

    .line 671
    iget p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mHealthMonitorRatioThrNumerator:I

    return p0
.end method

.method public getHealthMonitorRssiPollValidTimeMs()I
    .registers 1

    .line 789
    iget p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mHealthMonitorRssiPollValidTimeMs:I

    return p0
.end method

.method public getHealthMonitorShortConnectionDurationThrMs()I
    .registers 1

    .line 775
    iget p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mHealthMonitorShortConnectionDurationThrMs:I

    return p0
.end method

.method public getNonPersistentMacRandomizationSsidAllowlist()Ljava/util/Set;
    .registers 1

    .line 692
    iget-object p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mNonPersistentMacRandomizationSsidAllowlist:Ljava/util/Set;

    return-object p0
.end method

.method public getNonPersistentMacRandomizationSsidBlocklist()Ljava/util/Set;
    .registers 1

    .line 699
    iget-object p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mNonPersistentMacRandomizationSsidBlocklist:Ljava/util/Set;

    return-object p0
.end method

.method public getNonstationaryScanRssiValidTimeMs()I
    .registers 1

    .line 796
    iget p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mNonstationaryScanRssiValidTimeMs:I

    return p0
.end method

.method public getOverlappingConnectionDurationThresholdMs()I
    .registers 1

    .line 747
    iget p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mOverlappingConnectionDurationThresholdMs:I

    return p0
.end method

.method public getRandomizationFlakySsidHotlist()Ljava/util/Set;
    .registers 1

    .line 685
    iget-object p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mRandomizationFlakySsidHotlist:Ljava/util/Set;

    return-object p0
.end method

.method public getRxLinkSpeedLowThresholdMbps()I
    .registers 1

    .line 761
    iget p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mRxLinkSpeedLowThresholdMbps:I

    return p0
.end method

.method public getRxPktPerSecondThr()I
    .registers 1

    .line 565
    iget p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mRxPktPerSecondThr:I

    return p0
.end method

.method public getRxTputSufficientHighThrKbps()I
    .registers 1

    .line 533
    iget p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mRxTputSufficientHighThrKbps:I

    return p0
.end method

.method public getRxTputSufficientLowThrKbps()I
    .registers 1

    .line 526
    iget p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mRxTputSufficientLowThrKbps:I

    return p0
.end method

.method public getShortConnectionNonlocalCountMin()I
    .registers 1

    .line 650
    iget p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mShortConnectionNonlocalCountMin:I

    return p0
.end method

.method public getShortConnectionNonlocalHighThrPercent()I
    .registers 1

    .line 643
    iget p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mShortConnectionNonlocalHighThrPercent:I

    return p0
.end method

.method public getStationaryScanRssiValidTimeMs()I
    .registers 1

    .line 803
    iget p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mStationaryScanRssiValidTimeMs:I

    return p0
.end method

.method public getTputSufficientRatioThrDen()I
    .registers 1

    .line 549
    iget p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mTputSufficientRatioThrDen:I

    return p0
.end method

.method public getTputSufficientRatioThrNum()I
    .registers 1

    .line 541
    iget p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mTputSufficientRatioThrNum:I

    return p0
.end method

.method public getTrafficStatsThresholdMaxKbyte()I
    .registers 1

    .line 834
    iget p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mTrafficStatsThresholdMaxKbyte:I

    return p0
.end method

.method public getTxLinkSpeedLowThresholdMbps()I
    .registers 1

    .line 754
    iget p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mTxLinkSpeedLowThresholdMbps:I

    return p0
.end method

.method public getTxPktPerSecondThr()I
    .registers 1

    .line 557
    iget p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mTxPktPerSecondThr:I

    return p0
.end method

.method public getTxTputSufficientHighThrKbps()I
    .registers 1

    .line 519
    iget p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mTxTputSufficientHighThrKbps:I

    return p0
.end method

.method public getTxTputSufficientLowThrKbps()I
    .registers 1

    .line 512
    iget p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mTxTputSufficientLowThrKbps:I

    return p0
.end method

.method public includePasspointSsidsInPnoScans()Z
    .registers 1

    .line 906
    iget-boolean p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mIncludePasspointSsidsInPnoScans:Z

    return p0
.end method

.method public isAbnormalConnectionBugreportEnabled()Z
    .registers 1

    .line 463
    iget-boolean p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mIsAbnormalConnectionBugreportEnabled:Z

    return p0
.end method

.method public isAbnormalConnectionFailureBugreportEnabled()Z
    .registers 1

    .line 705
    iget-boolean p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mIsAbnormalConnectionFailureBugreportEnabled:Z

    return p0
.end method

.method public isAbnormalDisconnectionBugreportEnabled()Z
    .registers 1

    .line 712
    iget-boolean p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mIsAbnormalDisconnectionBugreportEnabled:Z

    return p0
.end method

.method public isAdjustPollRssiIntervalEnabled()Z
    .registers 1

    .line 892
    iget-boolean p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mAdjustPollRssiIntervalEnabled:Z

    return p0
.end method

.method public isApmEnhancementEnabled()Z
    .registers 3

    .line 863
    iget-object p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mContext:Landroid/content/Context;

    .line 864
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    .line 863
    const-string v0, "apm_enhancement_enabled"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_11

    return v0

    :cond_11
    return v1
.end method

.method public isHandleRssiOrganicKernelFailuresEnabled()Z
    .registers 1

    .line 914
    iget-boolean p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mHandleRssiOrganicKernelFailuresEnabled:Z

    return p0
.end method

.method public isHighPerfLockDeprecated()Z
    .registers 1

    .line 871
    iget-boolean p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mHighPerfLockDeprecated:Z

    return p0
.end method

.method public isInterfaceFailureBugreportEnabled()Z
    .registers 1

    .line 848
    iget-boolean p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mInterfaceFailureBugreportEnabled:Z

    return p0
.end method

.method public isOobPseudonymEnabled()Z
    .registers 2

    .line 878
    iget-object v0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mOobPseudonymEnabled:Ljava/util/Optional;

    invoke-virtual {v0}, Ljava/util/Optional;->isPresent()Z

    move-result v0

    if-eqz v0, :cond_18

    iget-object p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mOobPseudonymEnabled:Ljava/util/Optional;

    invoke-virtual {p0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_18

    const/4 p0, 0x1

    return p0

    :cond_18
    const/4 p0, 0x0

    return p0
.end method

.method public isOverlappingConnectionBugreportEnabled()Z
    .registers 1

    .line 740
    iget-boolean p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mIsOverlappingConnectionBugreportEnabled:Z

    return p0
.end method

.method public isP2pFailureBugreportEnabled()Z
    .registers 1

    .line 855
    iget-boolean p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mP2pFailureBugreportEnabled:Z

    return p0
.end method

.method public isSoftwarePnoEnabled()Z
    .registers 1

    .line 899
    iget-boolean p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mSoftwarePnoEnabled:Z

    return p0
.end method

.method public isWifiBatterySaverEnabled()Z
    .registers 1

    .line 768
    iget-boolean p0, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mWifiBatterySaverEnabled:Z

    return p0
.end method

.method public setDryRunScorerPkgNameChangedListener(Ljava/util/function/Consumer;)V
    .registers 2

    .line 931
    iput-object p1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mDryRunScorerPkgNameChangedListener:Ljava/util/function/Consumer;

    return-void
.end method

.method public setOobPseudonymFeatureFlagChangedListener(Ljava/util/function/Consumer;)V
    .registers 2

    .line 923
    iput-object p1, p0, Lcom/android/server/wifi/DeviceConfigFacade;->mOobPseudonymFeatureFlagChangedListener:Ljava/util/function/Consumer;

    return-void
.end method
