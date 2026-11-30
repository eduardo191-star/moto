.class public Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;
.super Ljava/lang/Object;
.source "VoiceCallSessionStats.java"


# static fields
.field private static final blacklist CALL_DURATION_MAP:Landroid/util/SparseIntArray;

.field private static final blacklist CONCURRENT_CALL_ANOMALY_UUID:Ljava/util/UUID;

.field private static final blacklist CS_CODEC_MAP:Landroid/util/SparseIntArray;

.field private static final blacklist IMS_CODEC_MAP:Landroid/util/SparseIntArray;

.field private static final blacklist TAG:Ljava/lang/String; = "VoiceCallSessionStats"


# instance fields
.field private final blacklist mAtomsStorage:Lcom/android/internal/telephony/metrics/PersistAtomsStorage;

.field private final blacklist mCallProtos:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mCodecUsage:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/util/LongSparseArray<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field

.field private final blacklist mDeviceStateHelper:Lcom/android/internal/telephony/metrics/DeviceStateHelper;

.field private final blacklist mFlags:Lcom/android/internal/telephony/flags/FeatureFlags;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mPhone:Lcom/android/internal/telephony/Phone;

.field private final blacklist mPhoneId:I

.field private final blacklist mRatUsage:Lcom/android/internal/telephony/metrics/VoiceCallRatTracker;

.field private final blacklist mSatelliteController:Lcom/android/internal/telephony/satellite/SatelliteController;

.field private final blacklist mUiccController:Lcom/android/internal/telephony/uicc/UiccController;

.field private final blacklist mVonrHelper:Lcom/android/internal/telephony/metrics/VonrHelper;


# direct methods
.method public static synthetic blacklist $r8$lambda$4tDijKUl-WOslq2fJCCgBnps8FQ(Lcom/android/internal/telephony/Connection;)I
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->getConnectionId(Lcom/android/internal/telephony/Connection;)I

    move-result p0

    return p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 128
    invoke-static {}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->buildGsmCdmaCodecMap()Landroid/util/SparseIntArray;

    move-result-object v0

    sput-object v0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->CS_CODEC_MAP:Landroid/util/SparseIntArray;

    .line 131
    invoke-static {}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->buildImsCodecMap()Landroid/util/SparseIntArray;

    move-result-object v0

    sput-object v0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->IMS_CODEC_MAP:Landroid/util/SparseIntArray;

    .line 134
    invoke-static {}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->buildCallDurationMap()Landroid/util/SparseIntArray;

    move-result-object v0

    sput-object v0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->CALL_DURATION_MAP:Landroid/util/SparseIntArray;

    .line 137
    const-string v0, "76780b5a-623e-48a4-be3f-925e05177c9c"

    .line 138
    invoke-static {v0}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v0

    sput-object v0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->CONCURRENT_CALL_ANOMALY_UUID:Ljava/util/UUID;

    return-void
.end method

.method public constructor blacklist <init>(ILcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/flags/FeatureFlags;)V
    .registers 5
    .param p3    # Lcom/android/internal/telephony/flags/FeatureFlags;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 178
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 147
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mCallProtos:Landroid/util/SparseArray;

    .line 155
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mCodecUsage:Landroid/util/SparseArray;

    .line 163
    new-instance v0, Lcom/android/internal/telephony/metrics/VoiceCallRatTracker;

    invoke-direct {v0}, Lcom/android/internal/telephony/metrics/VoiceCallRatTracker;-><init>()V

    iput-object v0, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mRatUsage:Lcom/android/internal/telephony/metrics/VoiceCallRatTracker;

    .line 170
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getMetricsCollector()Lcom/android/internal/telephony/metrics/MetricsCollector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/metrics/MetricsCollector;->getAtomsStorage()Lcom/android/internal/telephony/metrics/PersistAtomsStorage;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mAtomsStorage:Lcom/android/internal/telephony/metrics/PersistAtomsStorage;

    .line 171
    invoke-static {}, Lcom/android/internal/telephony/uicc/UiccController;->getInstance()Lcom/android/internal/telephony/uicc/UiccController;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mUiccController:Lcom/android/internal/telephony/uicc/UiccController;

    .line 173
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getMetricsCollector()Lcom/android/internal/telephony/metrics/MetricsCollector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/metrics/MetricsCollector;->getDeviceStateHelper()Lcom/android/internal/telephony/metrics/DeviceStateHelper;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mDeviceStateHelper:Lcom/android/internal/telephony/metrics/DeviceStateHelper;

    .line 175
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getMetricsCollector()Lcom/android/internal/telephony/metrics/MetricsCollector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/metrics/MetricsCollector;->getVonrHelper()Lcom/android/internal/telephony/metrics/VonrHelper;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mVonrHelper:Lcom/android/internal/telephony/metrics/VonrHelper;

    .line 179
    iput p1, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mPhoneId:I

    .line 180
    iput-object p2, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 181
    iput-object p3, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 182
    invoke-static {p1}, Lcom/android/internal/telephony/metrics/DataConnectionStateTracker;->getInstance(I)Lcom/android/internal/telephony/metrics/DataConnectionStateTracker;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/android/internal/telephony/metrics/DataConnectionStateTracker;->start(Lcom/android/internal/telephony/Phone;)V

    .line 183
    invoke-static {}, Lcom/android/internal/telephony/satellite/SatelliteController;->getInstance()Lcom/android/internal/telephony/satellite/SatelliteController;

    move-result-object p1

    iput-object p1, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mSatelliteController:Lcom/android/internal/telephony/satellite/SatelliteController;

    return-void
.end method

.method private blacklist acceptCall(Lcom/android/internal/telephony/Connection;)V
    .registers 4

    .line 441
    invoke-static {p1}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->getConnectionId(Lcom/android/internal/telephony/Connection;)I

    move-result p1

    .line 442
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mCallProtos:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->contains(I)Z

    move-result v0

    if-eqz v0, :cond_28

    .line 443
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "acceptCall: resetting setup info, connectionId=%d"

    invoke-static {v1, v0}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->logd(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 444
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mCallProtos:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;

    .line 445
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->getTimeMillis()J

    move-result-wide v0

    iput-wide v0, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->setupBeginMillis:J

    goto :goto_35

    .line 447
    :cond_28
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "acceptCall: untracked connection, connectionId=%d"

    invoke-static {p1, p0}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->loge(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_35
    return-void
.end method

.method private blacklist addCall(Lcom/android/internal/telephony/Connection;)V
    .registers 13

    .line 458
    invoke-static {p1}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->getConnectionId(Lcom/android/internal/telephony/Connection;)I

    move-result v0

    .line 459
    iget-object v1, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mCallProtos:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->contains(I)Z

    move-result v1

    if-eqz v1, :cond_1a

    .line 462
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    .line 460
    const-string p1, "addCall: already tracked connection, connectionId=%d, connectionInfo=%s"

    invoke-static {p1, p0}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->loge(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 465
    :cond_1a
    invoke-static {p1}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->getBearer(Lcom/android/internal/telephony/Connection;)I

    move-result v1

    .line 466
    invoke-direct {p0}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v2

    .line 467
    iget-object v3, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-static {v3, v2, v1}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->getVoiceRatWithVoNRFix(Lcom/android/internal/telephony/Phone;Landroid/telephony/ServiceState;I)I

    move-result v3

    .line 468
    invoke-virtual {p1}, Lcom/android/internal/telephony/Connection;->getVideoState()I

    move-result v4

    .line 469
    new-instance v5, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;

    invoke-direct {v5}, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;-><init>()V

    .line 471
    iget-object v6, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v6}, Lcom/android/internal/telephony/flags/FeatureFlags;->vonrEnabledMetric()Z

    move-result v6

    if-eqz v6, :cond_3e

    .line 472
    iget-object v6, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mVonrHelper:Lcom/android/internal/telephony/metrics/VonrHelper;

    invoke-virtual {v6}, Lcom/android/internal/telephony/metrics/VonrHelper;->updateVonrEnabledState()V

    .line 475
    :cond_3e
    iput v1, v5, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->bearerAtStart:I

    .line 476
    iput v1, v5, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->bearerAtEnd:I

    .line 477
    invoke-static {p1}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->getDirection(Lcom/android/internal/telephony/Connection;)I

    move-result v6

    iput v6, v5, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->direction:I

    const/4 v6, 0x1

    .line 478
    iput-boolean v6, v5, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->setupFailed:Z

    .line 479
    invoke-virtual {p1}, Lcom/android/internal/telephony/Connection;->getDisconnectCause()I

    move-result v7

    iput v7, v5, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->disconnectReasonCode:I

    .line 480
    invoke-virtual {p1}, Lcom/android/internal/telephony/Connection;->getPreciseDisconnectCause()I

    move-result v7

    iput v7, v5, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->disconnectExtraCode:I

    .line 481
    invoke-virtual {p1}, Lcom/android/internal/telephony/Connection;->getVendorDisconnectCause()Ljava/lang/String;

    move-result-object v7

    iput-object v7, v5, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->disconnectExtraMessage:Ljava/lang/String;

    .line 482
    iput v3, v5, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->ratAtStart:I

    const/4 v7, 0x0

    .line 483
    iput v7, v5, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->ratAtConnected:I

    .line 484
    iput v3, v5, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->ratAtEnd:I

    const-wide/16 v8, 0x0

    .line 485
    iput-wide v8, v5, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->ratSwitchCount:J

    .line 486
    iput-wide v8, v5, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->ratSwitchCountAfterConnected:J

    .line 487
    iput-wide v8, v5, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->codecBitmask:J

    .line 488
    iget v10, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mPhoneId:I

    iput v10, v5, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->simSlotIndex:I

    .line 489
    invoke-static {}, Lcom/android/internal/telephony/metrics/SimSlotState;->isMultiSim()Z

    move-result v10

    iput-boolean v10, v5, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->isMultiSim:Z

    .line 490
    iget v10, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mPhoneId:I

    invoke-static {v10}, Lcom/android/internal/telephony/metrics/SimSlotState;->isEsim(I)Z

    move-result v10

    iput-boolean v10, v5, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->isEsim:Z

    .line 491
    iget-object v10, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v10}, Lcom/android/internal/telephony/Phone;->getCarrierId()I

    move-result v10

    iput v10, v5, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->carrierId:I

    .line 492
    iput-boolean v7, v5, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->srvccCompleted:Z

    .line 493
    iput-wide v8, v5, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->srvccFailureCount:J

    .line 494
    iput-wide v8, v5, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->srvccCancellationCount:J

    .line 495
    iput-boolean v7, v5, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->rttEnabled:Z

    .line 496
    invoke-virtual {p1}, Lcom/android/internal/telephony/Connection;->isEmergencyCall()Z

    move-result v10

    if-nez v10, :cond_9d

    invoke-virtual {p1}, Lcom/android/internal/telephony/Connection;->isNetworkIdentifiedEmergencyCall()Z

    move-result v10

    if-eqz v10, :cond_9b

    goto :goto_9d

    :cond_9b
    move v10, v7

    goto :goto_9e

    :cond_9d
    :goto_9d
    move v10, v6

    :goto_9e
    iput-boolean v10, v5, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->isEmergency:Z

    .line 497
    invoke-static {v2}, Lcom/android/internal/telephony/metrics/ServiceStateStats;->isNetworkRoaming(Landroid/telephony/ServiceState;)Z

    move-result v10

    iput-boolean v10, v5, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->isRoaming:Z

    .line 498
    invoke-virtual {p1}, Lcom/android/internal/telephony/Connection;->isMultiparty()Z

    move-result v10

    iput-boolean v10, v5, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->isMultiparty:Z

    .line 499
    iput v3, v5, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->lastKnownRat:I

    if-eqz v4, :cond_b1

    goto :goto_b2

    :cond_b1
    move v6, v7

    .line 500
    :goto_b2
    iput-boolean v6, v5, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->videoEnabled:Z

    .line 501
    iget-boolean v3, v5, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->isEmergency:Z

    invoke-direct {p0, v1, v3}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->isHandoverInProgress(IZ)Z

    move-result v3

    iput-boolean v3, v5, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->handoverInProgress:Z

    .line 503
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->isCrossSimCall(Lcom/android/internal/telephony/Connection;)Z

    move-result v3

    .line 504
    iput-boolean v3, v5, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->isIwlanCrossSimAtStart:Z

    .line 505
    iput-boolean v3, v5, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->isIwlanCrossSimAtEnd:Z

    .line 506
    iput-boolean v3, v5, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->isIwlanCrossSimAtConnected:Z

    .line 509
    invoke-static {p1}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->getDirection(Lcom/android/internal/telephony/Connection;)I

    move-result v3

    const/4 v4, 0x2

    if-ne v3, v4, :cond_d0

    .line 511
    iput-wide v8, v5, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->setupBeginMillis:J

    goto :goto_d6

    .line 513
    :cond_d0
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->getTimeMillis()J

    move-result-wide v3

    iput-wide v3, v5, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->setupBeginMillis:J

    .line 517
    :goto_d6
    invoke-virtual {p1}, Lcom/android/internal/telephony/Connection;->getAudioCodec()I

    move-result p1

    invoke-static {v1, p1}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->audioQualityToCodec(II)I

    move-result p1

    if-eqz p1, :cond_e5

    const-wide/16 v3, 0x1

    shl-long/2addr v3, p1

    .line 519
    iput-wide v3, v5, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->codecBitmask:J

    .line 522
    :cond_e5
    iget-object p1, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mCallProtos:Landroid/util/SparseArray;

    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result p1

    iput p1, v5, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->concurrentCallCountAtStart:I

    const/4 v1, 0x3

    if-le p1, v1, :cond_f7

    .line 524
    sget-object p1, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->CONCURRENT_CALL_ANOMALY_UUID:Ljava/util/UUID;

    const-string v1, "Anomalous number of concurrent calls"

    invoke-static {p1, v1}, Landroid/telephony/AnomalyReporter;->reportAnomaly(Ljava/util/UUID;Ljava/lang/String;)V

    .line 527
    :cond_f7
    iget-object p1, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mCallProtos:Landroid/util/SparseArray;

    invoke-virtual {p1, v0, v5}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 530
    invoke-direct {p0, v2}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->updateRatTracker(Landroid/telephony/ServiceState;)V

    return-void
.end method

.method private static blacklist audioQualityToCodec(II)I
    .registers 4

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eq p0, v0, :cond_1c

    const/4 v0, 0x2

    if-eq p0, v0, :cond_15

    .line 909
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "audioQualityToCodec: unknown bearer %d"

    invoke-static {p1, p0}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->loge(Ljava/lang/String;[Ljava/lang/Object;)V

    return v1

    .line 907
    :cond_15
    sget-object p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->IMS_CODEC_MAP:Landroid/util/SparseIntArray;

    invoke-virtual {p0, p1, v1}, Landroid/util/SparseIntArray;->get(II)I

    move-result p0

    return p0

    .line 905
    :cond_1c
    sget-object p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->CS_CODEC_MAP:Landroid/util/SparseIntArray;

    invoke-virtual {p0, p1, v1}, Landroid/util/SparseIntArray;->get(II)I

    move-result p0

    return p0
.end method

.method private static blacklist buildCallDurationMap()Landroid/util/SparseIntArray;
    .registers 3

    .line 1038
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    const v1, 0xea60

    const/4 v2, 0x1

    .line 1040
    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    const v1, 0x493e0

    const/4 v2, 0x2

    .line 1043
    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    const v1, 0x927c0

    const/4 v2, 0x3

    .line 1046
    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    const v1, 0x1b7740

    const/4 v2, 0x4

    .line 1049
    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    const v1, 0x36ee80

    const/4 v2, 0x5

    .line 1052
    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    return-object v0
.end method

.method private static blacklist buildGsmCdmaCodecMap()Landroid/util/SparseIntArray;
    .registers 6

    .line 999
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    const/4 v1, 0x1

    .line 1000
    invoke-virtual {v0, v1, v1}, Landroid/util/SparseIntArray;->put(II)V

    const/4 v1, 0x2

    .line 1001
    invoke-virtual {v0, v1, v1}, Landroid/util/SparseIntArray;->put(II)V

    const/4 v1, 0x3

    const/16 v2, 0x8

    .line 1002
    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    const/4 v1, 0x4

    const/16 v3, 0x9

    .line 1003
    invoke-virtual {v0, v1, v3}, Landroid/util/SparseIntArray;->put(II)V

    const/16 v4, 0xa

    const/4 v5, 0x5

    .line 1004
    invoke-virtual {v0, v5, v4}, Landroid/util/SparseIntArray;->put(II)V

    const/4 v4, 0x6

    .line 1005
    invoke-virtual {v0, v4, v1}, Landroid/util/SparseIntArray;->put(II)V

    const/4 v1, 0x7

    .line 1006
    invoke-virtual {v0, v1, v5}, Landroid/util/SparseIntArray;->put(II)V

    .line 1007
    invoke-virtual {v0, v2, v4}, Landroid/util/SparseIntArray;->put(II)V

    .line 1008
    invoke-virtual {v0, v3, v1}, Landroid/util/SparseIntArray;->put(II)V

    return-object v0
.end method

.method private static blacklist buildImsCodecMap()Landroid/util/SparseIntArray;
    .registers 2

    .line 1013
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    const/4 v1, 0x1

    .line 1014
    invoke-virtual {v0, v1, v1}, Landroid/util/SparseIntArray;->put(II)V

    const/4 v1, 0x2

    .line 1015
    invoke-virtual {v0, v1, v1}, Landroid/util/SparseIntArray;->put(II)V

    const/4 v1, 0x3

    .line 1016
    invoke-virtual {v0, v1, v1}, Landroid/util/SparseIntArray;->put(II)V

    const/4 v1, 0x4

    .line 1017
    invoke-virtual {v0, v1, v1}, Landroid/util/SparseIntArray;->put(II)V

    const/4 v1, 0x5

    .line 1018
    invoke-virtual {v0, v1, v1}, Landroid/util/SparseIntArray;->put(II)V

    const/4 v1, 0x6

    .line 1019
    invoke-virtual {v0, v1, v1}, Landroid/util/SparseIntArray;->put(II)V

    const/4 v1, 0x7

    .line 1020
    invoke-virtual {v0, v1, v1}, Landroid/util/SparseIntArray;->put(II)V

    const/16 v1, 0x8

    .line 1021
    invoke-virtual {v0, v1, v1}, Landroid/util/SparseIntArray;->put(II)V

    const/16 v1, 0x9

    .line 1022
    invoke-virtual {v0, v1, v1}, Landroid/util/SparseIntArray;->put(II)V

    const/16 v1, 0xa

    .line 1023
    invoke-virtual {v0, v1, v1}, Landroid/util/SparseIntArray;->put(II)V

    const/16 v1, 0xb

    .line 1024
    invoke-virtual {v0, v1, v1}, Landroid/util/SparseIntArray;->put(II)V

    const/16 v1, 0xc

    .line 1025
    invoke-virtual {v0, v1, v1}, Landroid/util/SparseIntArray;->put(II)V

    const/16 v1, 0xd

    .line 1026
    invoke-virtual {v0, v1, v1}, Landroid/util/SparseIntArray;->put(II)V

    const/16 v1, 0xe

    .line 1027
    invoke-virtual {v0, v1, v1}, Landroid/util/SparseIntArray;->put(II)V

    const/16 v1, 0xf

    .line 1028
    invoke-virtual {v0, v1, v1}, Landroid/util/SparseIntArray;->put(II)V

    const/16 v1, 0x10

    .line 1029
    invoke-virtual {v0, v1, v1}, Landroid/util/SparseIntArray;->put(II)V

    const/16 v1, 0x11

    .line 1030
    invoke-virtual {v0, v1, v1}, Landroid/util/SparseIntArray;->put(II)V

    const/16 v1, 0x12

    .line 1031
    invoke-virtual {v0, v1, v1}, Landroid/util/SparseIntArray;->put(II)V

    const/16 v1, 0x13

    .line 1032
    invoke-virtual {v0, v1, v1}, Landroid/util/SparseIntArray;->put(II)V

    const/16 v1, 0x14

    .line 1033
    invoke-virtual {v0, v1, v1}, Landroid/util/SparseIntArray;->put(II)V

    return-object v0
.end method

.method private blacklist checkCallSetup(Lcom/android/internal/telephony/Connection;Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;)V
    .registers 9

    .line 634
    iget-wide v0, p2, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->setupBeginMillis:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1e

    invoke-virtual {p1}, Lcom/android/internal/telephony/Connection;->getCall()Lcom/android/internal/telephony/Call;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->isSetupFinished(Lcom/android/internal/telephony/Call;)Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 635
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->getTimeMillis()J

    move-result-wide v0

    iget-wide v4, p2, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->setupBeginMillis:J

    sub-long/2addr v0, v4

    long-to-int v0, v0

    iput v0, p2, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->setupDurationMillis:I

    .line 636
    iput-wide v2, p2, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->setupBeginMillis:J

    .line 640
    :cond_1e
    iget-boolean v0, p2, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->setupFailed:Z

    if-eqz v0, :cond_44

    invoke-virtual {p1}, Lcom/android/internal/telephony/Connection;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v0

    sget-object v1, Lcom/android/internal/telephony/Call$State;->ACTIVE:Lcom/android/internal/telephony/Call$State;

    if-ne v0, v1, :cond_44

    const/4 v0, 0x0

    .line 641
    iput-boolean v0, p2, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->setupFailed:Z

    .line 643
    invoke-direct {p0}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v0

    .line 644
    iget-object v1, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mPhone:Lcom/android/internal/telephony/Phone;

    iget v2, p2, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->bearerAtEnd:I

    invoke-static {v1, v0, v2}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->getVoiceRatWithVoNRFix(Lcom/android/internal/telephony/Phone;Landroid/telephony/ServiceState;I)I

    move-result v0

    .line 645
    iput v0, p2, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->ratAtConnected:I

    .line 646
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->isCrossSimCall(Lcom/android/internal/telephony/Connection;)Z

    move-result v0

    iput-boolean v0, p2, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->isIwlanCrossSimAtConnected:Z

    .line 649
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->resetCodecList(Lcom/android/internal/telephony/Connection;)V

    :cond_44
    return-void
.end method

.method private static blacklist classifyCallDuration(J)I
    .registers 6

    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 919
    :cond_8
    :goto_8
    sget-object v0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->CALL_DURATION_MAP:Landroid/util/SparseIntArray;

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_21

    .line 920
    invoke-virtual {v0, v1}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v2

    int-to-long v2, v2

    cmp-long v2, p0, v2

    if-gez v2, :cond_1e

    .line 921
    invoke-virtual {v0, v1}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result p0

    return p0

    :cond_1e
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_21
    const/4 p0, 0x6

    return p0
.end method

.method private blacklist finalizeMainCodecQuality(I)I
    .registers 11

    .line 824
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mCodecUsage:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->contains(I)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return v1

    .line 827
    :cond_a
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mCodecUsage:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/LongSparseArray;

    .line 828
    iget-object v2, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mCodecUsage:Landroid/util/SparseArray;

    invoke-virtual {v2, p1}, Landroid/util/SparseArray;->delete(I)V

    .line 831
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->getTimeMillis()J

    move-result-wide v2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, v2, v3, p1}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    const/4 p1, 0x5

    .line 835
    new-array p1, p1, [J

    move v2, v1

    move v3, v2

    .line 836
    :goto_27
    invoke-virtual {v0}, Landroid/util/LongSparseArray;->size()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    if-ge v2, v4, :cond_52

    add-int/lit8 v4, v2, 0x1

    .line 837
    invoke-virtual {v0, v4}, Landroid/util/LongSparseArray;->keyAt(I)J

    move-result-wide v5

    invoke-virtual {v0, v2}, Landroid/util/LongSparseArray;->keyAt(I)J

    move-result-wide v7

    sub-long/2addr v5, v7

    .line 838
    invoke-virtual {v0, v2}, Landroid/util/LongSparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-direct {p0, v2}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->getCodecQuality(I)I

    move-result v2

    .line 839
    aget-wide v7, p1, v2

    add-long/2addr v7, v5

    aput-wide v7, p1, v2

    int-to-long v2, v3

    add-long/2addr v2, v5

    long-to-int v3, v2

    move v2, v4

    goto :goto_27

    .line 842
    :cond_52
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Time per codec quality = "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/util/Arrays;->toString([J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-array v0, v1, [Ljava/lang/Object;

    invoke-static {p0, v0}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->logd(Ljava/lang/String;[Ljava/lang/Object;)V

    mul-int/lit8 v3, v3, 0x46

    .line 848
    div-int/lit8 v3, v3, 0x64

    int-to-long v2, v3

    const-wide/16 v4, 0x0

    const/4 p0, 0x4

    :goto_74
    if-ltz p0, :cond_81

    .line 850
    aget-wide v6, p1, p0

    add-long/2addr v4, v6

    cmp-long v0, v4, v2

    if-ltz v0, :cond_7e

    return p0

    :cond_7e
    add-int/lit8 p0, p0, -0x1

    goto :goto_74

    :cond_81
    return v1
.end method

.method private blacklist finishCall(I)V
    .registers 10

    .line 535
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mCallProtos:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;

    if-nez v0, :cond_18

    .line 537
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "finishCall: could not find call to be removed, connectionId=%d"

    invoke-static {p1, p0}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->loge(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 542
    :cond_18
    iget-boolean v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->setupFailed:Z

    const-wide/16 v2, 0x0

    if-eqz v1, :cond_32

    iget-wide v4, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->setupBeginMillis:J

    cmp-long v1, v4, v2

    if-eqz v1, :cond_32

    iget v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->setupDurationMillis:I

    if-nez v1, :cond_32

    .line 543
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->getTimeMillis()J

    move-result-wide v4

    iget-wide v6, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->setupBeginMillis:J

    sub-long/2addr v4, v6

    long-to-int v1, v4

    iput v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->setupDurationMillis:I

    .line 546
    :cond_32
    iget-object v1, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mCallProtos:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->delete(I)V

    .line 547
    iget-object v1, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mCallProtos:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    iput v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->concurrentCallCountAtEnd:I

    .line 550
    iget v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->ratAtEnd:I

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->getSignalStrength(I)I

    move-result v1

    iput v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->signalStrengthAtEnd:I

    .line 553
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->finalizeMainCodecQuality(I)I

    move-result p1

    iput p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->mainCodecQuality:I

    .line 556
    iput-wide v2, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->setupBeginMillis:J

    .line 559
    iget-object p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->disconnectExtraMessage:Ljava/lang/String;

    if-nez p1, :cond_57

    .line 560
    const-string p1, ""

    iput-object p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->disconnectExtraMessage:Ljava/lang/String;

    .line 564
    :cond_57
    iget p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->carrierId:I

    if-gtz p1, :cond_63

    .line 565
    iget-object p1, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getCarrierId()I

    move-result p1

    iput p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->carrierId:I

    .line 569
    :cond_63
    iget-object p1, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-direct {p0}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v1

    iget v2, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->bearerAtEnd:I

    invoke-static {p1, v1, v2}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->getVoiceRatWithVoNRFix(Lcom/android/internal/telephony/Phone;Landroid/telephony/ServiceState;I)I

    move-result p1

    invoke-direct {p0, v0, p1}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->updateRatAtEnd(Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;I)V

    .line 572
    iget-object p1, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mDeviceStateHelper:Lcom/android/internal/telephony/metrics/DeviceStateHelper;

    invoke-virtual {p1}, Lcom/android/internal/telephony/metrics/DeviceStateHelper;->getFoldState()I

    move-result p1

    iput p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->foldState:I

    .line 574
    iget-object p1, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {p1}, Lcom/android/internal/telephony/flags/FeatureFlags;->vonrEnabledMetric()Z

    move-result p1

    if-eqz p1, :cond_90

    .line 575
    iget-object p1, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mVonrHelper:Lcom/android/internal/telephony/metrics/VonrHelper;

    iget-object v1, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/android/internal/telephony/metrics/VonrHelper;->getVonrEnabled(I)Z

    move-result p1

    iput-boolean p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->vonrEnabled:Z

    .line 578
    :cond_90
    invoke-direct {p0}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->isBusinessCallSupported()Z

    move-result p1

    iput-boolean p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->supportsBusinessCallComposer:Z

    .line 580
    invoke-direct {p0}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->getCallComposerStatusForPhone()I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    iput p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->callComposerStatus:I

    .line 582
    iget-object p1, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mSatelliteController:Lcom/android/internal/telephony/satellite/SatelliteController;

    if-eqz p1, :cond_a9

    .line 583
    iget-object v1, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p1, v1}, Lcom/android/internal/telephony/satellite/SatelliteController;->isInSatelliteModeForCarrierRoaming(Lcom/android/internal/telephony/Phone;)Z

    move-result p1

    goto :goto_aa

    :cond_a9
    const/4 p1, 0x0

    :goto_aa
    iput-boolean p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->isNtn:Z

    .line 585
    iget-object p1, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mAtomsStorage:Lcom/android/internal/telephony/metrics/PersistAtomsStorage;

    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->addVoiceCallSession(Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;)V

    .line 588
    invoke-direct {p0}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->hasCalls()Z

    move-result p1

    if-nez p1, :cond_cc

    .line 589
    iget-object p1, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mRatUsage:Lcom/android/internal/telephony/metrics/VoiceCallRatTracker;

    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->getTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/android/internal/telephony/metrics/VoiceCallRatTracker;->conclude(J)V

    .line 590
    iget-object p1, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mAtomsStorage:Lcom/android/internal/telephony/metrics/PersistAtomsStorage;

    iget-object v0, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mRatUsage:Lcom/android/internal/telephony/metrics/VoiceCallRatTracker;

    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->addVoiceCallRatUsage(Lcom/android/internal/telephony/metrics/VoiceCallRatTracker;)V

    .line 591
    iget-object p0, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mRatUsage:Lcom/android/internal/telephony/metrics/VoiceCallRatTracker;

    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/VoiceCallRatTracker;->clear()V

    :cond_cc
    return-void
.end method

.method private blacklist finishImsCall(ILandroid/telephony/ims/ImsReasonInfo;J)V
    .registers 12

    .line 687
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mCallProtos:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;

    const/4 v1, 0x2

    .line 688
    iput v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->bearerAtEnd:I

    .line 689
    iget v1, p2, Landroid/telephony/ims/ImsReasonInfo;->mCode:I

    iput v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->disconnectReasonCode:I

    .line 690
    iget v1, p2, Landroid/telephony/ims/ImsReasonInfo;->mExtraCode:I

    iput v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->disconnectExtraCode:I

    .line 691
    iget-object p2, p2, Landroid/telephony/ims/ImsReasonInfo;->mExtraMessage:Ljava/lang/String;

    invoke-static {p2}, Lcom/android/internal/telephony/metrics/ImsStats;->filterExtraMessage(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->disconnectExtraMessage:Ljava/lang/String;

    .line 692
    invoke-static {p3, p4}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->classifyCallDuration(J)I

    move-result p2

    iput p2, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->callDuration:I

    .line 693
    iget-object p2, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mPhone:Lcom/android/internal/telephony/Phone;

    if-eqz p2, :cond_47

    .line 694
    invoke-virtual {p2}, Lcom/android/internal/telephony/Phone;->getTelephonyAnalytics()Lcom/android/internal/telephony/analytics/TelephonyAnalytics;

    move-result-object p2

    if-eqz p2, :cond_47

    .line 696
    invoke-virtual {p2}, Lcom/android/internal/telephony/analytics/TelephonyAnalytics;->getCallAnalytics()Lcom/android/internal/telephony/analytics/TelephonyAnalytics$CallAnalytics;

    move-result-object v1

    if-eqz v1, :cond_47

    .line 698
    iget-boolean v2, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->isEmergency:Z

    iget-object p2, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 700
    invoke-interface {p2}, Lcom/android/internal/telephony/PhoneInternalInterface;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object p3

    iget p4, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->bearerAtEnd:I

    .line 699
    invoke-static {p2, p3, p4}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->getVoiceRatWithVoNRFix(Lcom/android/internal/telephony/Phone;Landroid/telephony/ServiceState;I)I

    move-result v4

    iget v5, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->simSlotIndex:I

    iget v6, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->disconnectReasonCode:I

    const/4 v3, 0x1

    .line 698
    invoke-virtual/range {v1 .. v6}, Lcom/android/internal/telephony/analytics/TelephonyAnalytics$CallAnalytics;->onCallTerminated(ZZIII)V

    .line 705
    :cond_47
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->finishCall(I)V

    return-void
.end method

.method private static blacklist getBearer(Lcom/android/internal/telephony/Connection;)I
    .registers 3

    .line 720
    invoke-virtual {p0}, Lcom/android/internal/telephony/Connection;->getPhoneType()I

    move-result p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_1d

    const/4 v1, 0x2

    if-eq p0, v1, :cond_1d

    const/4 v0, 0x5

    if-eq p0, v0, :cond_1c

    .line 728
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "getBearer: unknown phoneType=%d"

    invoke-static {v0, p0}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->loge(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 p0, 0x0

    return p0

    :cond_1c
    return v1

    :cond_1d
    return v0
.end method

.method private blacklist getCallComposerStatusForPhone()I
    .registers 3

    .line 956
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/telephony/TelephonyManager;

    .line 957
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    if-nez v0, :cond_12

    const/4 p0, 0x0

    return p0

    .line 961
    :cond_12
    iget-object p0, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object p0

    .line 962
    invoke-virtual {p0}, Landroid/telephony/TelephonyManager;->getCallComposerStatus()I

    move-result p0

    return p0
.end method

.method private blacklist getCodecQuality(I)I
    .registers 2

    .line 0
    packed-switch p1, :pswitch_data_e

    const/4 p0, 0x0

    return p0

    :pswitch_5
    const/4 p0, 0x4

    return p0

    :pswitch_7
    const/4 p0, 0x3

    return p0

    :pswitch_9
    const/4 p0, 0x2

    return p0

    :pswitch_b
    const/4 p0, 0x1

    return p0

    nop

    :pswitch_data_e
    .packed-switch 0x1
        :pswitch_b
        :pswitch_9
        :pswitch_b
        :pswitch_b
        :pswitch_b
        :pswitch_9
        :pswitch_b
        :pswitch_b
        :pswitch_b
        :pswitch_b
        :pswitch_b
        :pswitch_b
        :pswitch_b
        :pswitch_b
        :pswitch_b
        :pswitch_b
        :pswitch_b
        :pswitch_9
        :pswitch_7
        :pswitch_5
    .end packed-switch
.end method

.method private static blacklist getConnectionId(Lcom/android/internal/telephony/Connection;)I
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    goto :goto_9

    .line 937
    :cond_4
    invoke-virtual {p0}, Lcom/android/internal/telephony/Connection;->getCreateTime()J

    move-result-wide v0

    long-to-int p0, v0

    :goto_9
    return p0
.end method

.method private blacklist getConnectionIds()Ljava/util/Set;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 611
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    const/4 v1, 0x0

    .line 612
    :goto_6
    iget-object v2, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mCallProtos:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_1e

    .line 613
    iget-object v2, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mCallProtos:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_1e
    return-object v0
.end method

.method private static blacklist getDirection(Lcom/android/internal/telephony/Connection;)I
    .registers 1

    .line 714
    invoke-virtual {p0}, Lcom/android/internal/telephony/Connection;->isIncoming()Z

    move-result p0

    if-eqz p0, :cond_8

    const/4 p0, 0x2

    goto :goto_9

    :cond_8
    const/4 p0, 0x1

    :goto_9
    return p0
.end method

.method private blacklist getImsConnectionIds()Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 619
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mCallProtos:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v1, 0x0

    .line 620
    :goto_c
    iget-object v2, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mCallProtos:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_31

    .line 621
    iget-object v2, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mCallProtos:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;

    iget v2, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->bearerAtEnd:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_2e

    .line 623
    iget-object v2, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mCallProtos:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2e
    add-int/lit8 v1, v1, 0x1

    goto :goto_c

    :cond_31
    return-object v0
.end method

.method private blacklist getServiceState()Landroid/telephony/ServiceState;
    .registers 1
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 709
    iget-object p0, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getServiceStateTracker()Lcom/android/internal/telephony/ServiceStateTracker;

    move-result-object p0

    if-eqz p0, :cond_d

    .line 710
    invoke-virtual {p0}, Lcom/android/internal/telephony/ServiceStateTracker;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object p0

    goto :goto_e

    :cond_d
    const/4 p0, 0x0

    :goto_e
    return-object p0
.end method

.method private blacklist getSignalStrength(I)I
    .registers 3

    const/16 v0, 0x12

    if-ne p1, v0, :cond_9

    .line 736
    invoke-direct {p0}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->getSignalStrengthWifi()I

    move-result p0

    return p0

    .line 738
    :cond_9
    invoke-direct {p0}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->getSignalStrengthCellular()I

    move-result p0

    return p0
.end method

.method private blacklist getSignalStrengthCellular()I
    .registers 1

    .line 761
    iget-object p0, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getSignalStrength()Landroid/telephony/SignalStrength;

    move-result-object p0

    invoke-virtual {p0}, Landroid/telephony/SignalStrength;->getLevel()I

    move-result p0

    return p0
.end method

.method private blacklist getSignalStrengthWifi()I
    .registers 6

    .line 744
    iget-object p0, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 745
    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "wifi"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/wifi/WifiManager;

    .line 746
    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_50

    .line 749
    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/net/wifi/WifiManager;->calculateSignalLevel(I)I

    move-result v0

    .line 750
    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->getMaxSignalLevel()I

    move-result p0

    mul-int/lit8 v2, v0, 0x4

    .line 752
    div-int/2addr v2, p0

    .line 754
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "WiFi level: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-array v0, v1, [Ljava/lang/Object;

    invoke-static {p0, v0}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->logd(Ljava/lang/String;[Ljava/lang/Object;)V

    move v1, v2

    :cond_50
    return v1
.end method

.method private static blacklist getVoiceRatWithVoNRFix(Lcom/android/internal/telephony/Phone;Landroid/telephony/ServiceState;I)I
    .registers 7
    .param p1    # Landroid/telephony/ServiceState;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    if-nez p1, :cond_4

    const/4 p0, 0x0

    return p0

    .line 784
    :cond_4
    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getImsPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/imsphone/ImsPhone;

    const/4 v1, 0x1

    if-eq p2, v1, :cond_3e

    if-eqz v0, :cond_3e

    .line 786
    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getImsStats()Lcom/android/internal/telephony/metrics/ImsStats;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/metrics/ImsStats;->getImsVoiceRadioTech()I

    move-result v0

    const/4 v2, 0x2

    .line 788
    invoke-static {p1, v2}, Lcom/android/internal/telephony/metrics/ServiceStateStats;->getRat(Landroid/telephony/ServiceState;I)I

    move-result v2

    if-eqz v0, :cond_3e

    const/16 v3, 0x12

    if-eq v0, v3, :cond_24

    if-eqz v2, :cond_3e

    .line 797
    :cond_24
    invoke-static {p0, p1, p2}, Lcom/android/internal/telephony/metrics/ServiceStateStats;->getVoiceRat(Lcom/android/internal/telephony/Phone;Landroid/telephony/ServiceState;I)I

    move-result p0

    if-ne v0, v3, :cond_2b

    goto :goto_2c

    :cond_2b
    move v0, v2

    .line 800
    :goto_2c
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "getVoiceRatWithVoNRFix: oldRat=%d, newRat=%d"

    invoke-static {p1, p0}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->logd(Ljava/lang/String;[Ljava/lang/Object;)V

    return v0

    .line 806
    :cond_3e
    invoke-static {p1, v1}, Lcom/android/internal/telephony/metrics/ServiceStateStats;->getRat(Landroid/telephony/ServiceState;I)I

    move-result p0

    return p0
.end method

.method private blacklist hasCalls()Z
    .registers 1

    .line 630
    iget-object p0, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mCallProtos:Landroid/util/SparseArray;

    invoke-virtual {p0}, Landroid/util/SparseArray;->size()I

    move-result p0

    if-lez p0, :cond_a

    const/4 p0, 0x1

    goto :goto_b

    :cond_a
    const/4 p0, 0x0

    :goto_b
    return p0
.end method

.method private blacklist isBusinessCallSupported()Z
    .registers 5

    .line 966
    const-string v0, "supports_business_call_composer_bool"

    iget-object v1, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 967
    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "carrier_config"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/CarrierConfigManager;

    const/4 v2, 0x0

    if-nez v1, :cond_14

    return v2

    .line 971
    :cond_14
    iget-object p0, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result p0

    .line 974
    :try_start_1a
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, p0, v3}, Landroid/telephony/CarrierConfigManager;->getConfigForSubId(I[Ljava/lang/String;)Landroid/os/PersistableBundle;

    move-result-object p0
    :try_end_22
    .catch Ljava/lang/RuntimeException; {:try_start_1a .. :try_end_22} :catch_23

    goto :goto_2b

    .line 977
    :catch_23
    const-string p0, "CarrierConfigLoader is not available."

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {p0, v1}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->loge(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 p0, 0x0

    :goto_2b
    if-eqz p0, :cond_39

    .line 979
    invoke-virtual {p0}, Landroid/os/PersistableBundle;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_34

    goto :goto_39

    .line 982
    :cond_34
    invoke-virtual {p0, v0}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_39
    :goto_39
    return v2
.end method

.method private blacklist isCrossSimCall(Lcom/android/internal/telephony/Connection;)Z
    .registers 2

    .line 941
    instance-of p0, p1, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;

    if-eqz p0, :cond_b

    .line 942
    check-cast p1, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;

    invoke-virtual {p1}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->isCrossSimCall()Z

    move-result p0

    return p0

    :cond_b
    const/4 p0, 0x0

    return p0
.end method

.method private blacklist isCrossSimCall(Lcom/android/internal/telephony/Phone;)Z
    .registers 3

    .line 948
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getImsPhone()Lcom/android/internal/telephony/Phone;

    move-result-object p0

    const/4 v0, 0x0

    if-eqz p0, :cond_13

    .line 949
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getImsPhone()Lcom/android/internal/telephony/Phone;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getImsRegistrationTech()I

    move-result p0

    const/4 p1, 0x2

    if-ne p0, p1, :cond_13

    const/4 v0, 0x1

    :cond_13
    return v0
.end method

.method private blacklist isHandoverInProgress(IZ)Z
    .registers 5

    const/4 v0, 0x2

    const/4 v1, 0x0

    if-eq p1, v0, :cond_5

    return v1

    :cond_5
    if-eqz p2, :cond_a

    const/16 p1, 0x200

    goto :goto_c

    :cond_a
    const/16 p1, 0x40

    .line 771
    :goto_c
    iget p0, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mPhoneId:I

    invoke-static {p0}, Lcom/android/internal/telephony/metrics/DataConnectionStateTracker;->getInstance(I)Lcom/android/internal/telephony/metrics/DataConnectionStateTracker;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/metrics/DataConnectionStateTracker;->getDataState(I)I

    move-result p0

    const/4 p1, 0x5

    if-ne p0, p1, :cond_1a

    const/4 v1, 0x1

    :cond_1a
    return v1
.end method

.method private static blacklist isSetupFinished(Lcom/android/internal/telephony/Call;)Z
    .registers 3
    .param p0    # Lcom/android/internal/telephony/Call;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    if-eqz p0, :cond_16

    .line 892
    sget-object v0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats$1;->$SwitchMap$com$android$internal$telephony$Call$State:[I

    invoke-virtual {p0}, Lcom/android/internal/telephony/Call;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result p0

    aget p0, v0, p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_15

    const/4 v1, 0x2

    if-eq p0, v1, :cond_15

    goto :goto_16

    :cond_15
    return v0

    :cond_16
    :goto_16
    const/4 p0, 0x0

    return p0
.end method

.method private static varargs blacklist logd(Ljava/lang/String;[Ljava/lang/Object;)V
    .registers 3

    .line 991
    sget-object v0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->TAG:Ljava/lang/String;

    invoke-static {p0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static varargs blacklist loge(Ljava/lang/String;[Ljava/lang/Object;)V
    .registers 3

    .line 995
    sget-object v0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->TAG:Ljava/lang/String;

    invoke-static {p0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private blacklist resetCodecList(Lcom/android/internal/telephony/Connection;)V
    .registers 6

    .line 811
    invoke-static {p1}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->getConnectionId(Lcom/android/internal/telephony/Connection;)I

    move-result p1

    .line 812
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mCodecUsage:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/LongSparseArray;

    if-eqz v0, :cond_2e

    .line 814
    invoke-virtual {v0}, Landroid/util/LongSparseArray;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Landroid/util/LongSparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 815
    new-instance v1, Landroid/util/LongSparseArray;

    invoke-direct {v1}, Landroid/util/LongSparseArray;-><init>()V

    .line 816
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->getTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3, v0}, Landroid/util/LongSparseArray;->append(JLjava/lang/Object;)V

    .line 817
    iget-object p0, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mCodecUsage:Landroid/util/SparseArray;

    invoke-virtual {p0, p1, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_2e
    return-void
.end method

.method private blacklist setRttStarted(Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;)V
    .registers 5

    .line 596
    invoke-static {p1}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->getConnectionId(Lcom/android/internal/telephony/Connection;)I

    move-result v0

    .line 597
    iget-object p0, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mCallProtos:Landroid/util/SparseArray;

    invoke-virtual {p0, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;

    if-nez p0, :cond_1c

    .line 599
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "onRttStarted: untracked connection, connectionId=%d"

    invoke-static {p1, p0}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->loge(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 603
    :cond_1c
    iget v1, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->bearerAtStart:I

    invoke-static {p1}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->getBearer(Lcom/android/internal/telephony/Connection;)I

    move-result v2

    if-ne v1, v2, :cond_2c

    iget v1, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->bearerAtEnd:I

    invoke-static {p1}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->getBearer(Lcom/android/internal/telephony/Connection;)I

    move-result p1

    if-eq v1, p1, :cond_39

    .line 604
    :cond_2c
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "onRttStarted: connection bearer mismatch but proceeding, connectionId=%d"

    invoke-static {v0, p1}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->loge(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_39
    const/4 p1, 0x1

    .line 606
    iput-boolean p1, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->rttEnabled:Z

    return-void
.end method

.method private blacklist updateHandoverState(Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;I)V
    .registers 3

    const/4 p0, 0x5

    if-eq p2, p0, :cond_7

    const/4 p0, 0x0

    .line 1092
    iput-boolean p0, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->handoverInProgress:Z

    goto :goto_a

    :cond_7
    const/4 p0, 0x1

    .line 1088
    iput-boolean p0, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->handoverInProgress:Z

    :goto_a
    return-void
.end method

.method private blacklist updateRatAtEnd(Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;I)V
    .registers 7

    .line 673
    iget v0, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->ratAtEnd:I

    if-eq v0, p2, :cond_1a

    .line 674
    iget-wide v0, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->ratSwitchCount:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->ratSwitchCount:J

    .line 675
    iget-boolean v0, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->setupFailed:Z

    if-nez v0, :cond_14

    .line 676
    iget-wide v0, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->ratSwitchCountAfterConnected:J

    add-long/2addr v0, v2

    iput-wide v0, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->ratSwitchCountAfterConnected:J

    .line 678
    :cond_14
    iput p2, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->ratAtEnd:I

    if-eqz p2, :cond_1a

    .line 680
    iput p2, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->lastKnownRat:I

    .line 683
    :cond_1a
    iget-object p2, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-direct {p0, p2}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->isCrossSimCall(Lcom/android/internal/telephony/Phone;)Z

    move-result p0

    iput-boolean p0, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->isIwlanCrossSimAtEnd:Z

    return-void
.end method

.method private blacklist updateRatTracker(Landroid/telephony/ServiceState;)V
    .registers 10

    .line 657
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mPhone:Lcom/android/internal/telephony/Phone;

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->getVoiceRatWithVoNRFix(Lcom/android/internal/telephony/Phone;Landroid/telephony/ServiceState;I)I

    move-result v4

    .line 659
    iget-object v2, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mRatUsage:Lcom/android/internal/telephony/metrics/VoiceCallRatTracker;

    iget-object v0, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getCarrierId()I

    move-result v3

    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->getTimeMillis()J

    move-result-wide v5

    invoke-direct {p0}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->getConnectionIds()Ljava/util/Set;

    move-result-object v7

    invoke-virtual/range {v2 .. v7}, Lcom/android/internal/telephony/metrics/VoiceCallRatTracker;->add(IIJLjava/util/Set;)V

    move v0, v1

    .line 661
    :goto_1b
    iget-object v2, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mCallProtos:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v0, v2, :cond_45

    .line 662
    iget-object v2, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mCallProtos:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;

    .line 663
    iget-object v3, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mPhone:Lcom/android/internal/telephony/Phone;

    iget v4, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->bearerAtEnd:I

    invoke-static {v3, p1, v4}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->getVoiceRatWithVoNRFix(Lcom/android/internal/telephony/Phone;Landroid/telephony/ServiceState;I)I

    move-result v3

    .line 664
    invoke-direct {p0, v2, v3}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->updateRatAtEnd(Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;I)V

    const/16 v4, 0x12

    if-ne v3, v4, :cond_3c

    move v3, v1

    goto :goto_40

    .line 667
    :cond_3c
    invoke-static {p1}, Lcom/android/internal/telephony/metrics/ServiceStateStats;->getBand(Landroid/telephony/ServiceState;)I

    move-result v3

    :goto_40
    iput v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->bandAtEnd:I

    add-int/lit8 v0, v0, 0x1

    goto :goto_1b

    :cond_45
    return-void
.end method

.method private blacklist updateVoiceCallSessionBearerState(Landroid/telephony/PreciseDataConnectionState;)V
    .registers 8

    .line 1061
    invoke-virtual {p1}, Landroid/telephony/PreciseDataConnectionState;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v0

    if-nez v0, :cond_7

    return-void

    .line 1066
    :cond_7
    invoke-virtual {v0}, Landroid/telephony/data/ApnSetting;->getApnTypeBitmask()I

    move-result v0

    and-int/lit8 v1, v0, 0x40

    if-nez v1, :cond_14

    and-int/lit16 v2, v0, 0x200

    if-nez v2, :cond_14

    return-void

    :cond_14
    const/4 v2, 0x0

    .line 1072
    :goto_15
    iget-object v3, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mCallProtos:Landroid/util/SparseArray;

    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-ge v2, v3, :cond_49

    .line 1073
    iget-object v3, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mCallProtos:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;

    .line 1074
    iget v4, v3, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->bearerAtEnd:I

    const/4 v5, 0x2

    if-ne v4, v5, :cond_46

    .line 1075
    iget-boolean v4, v3, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->isEmergency:Z

    if-nez v4, :cond_37

    if-eqz v1, :cond_37

    .line 1076
    invoke-virtual {p1}, Landroid/telephony/PreciseDataConnectionState;->getState()I

    move-result v4

    invoke-direct {p0, v3, v4}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->updateHandoverState(Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;I)V

    .line 1078
    :cond_37
    iget-boolean v4, v3, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->isEmergency:Z

    if-eqz v4, :cond_46

    and-int/lit16 v4, v0, 0x200

    if-eqz v4, :cond_46

    .line 1079
    invoke-virtual {p1}, Landroid/telephony/PreciseDataConnectionState;->getState()I

    move-result v4

    invoke-direct {p0, v3, v4}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->updateHandoverState(Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;I)V

    :cond_46
    add-int/lit8 v2, v2, 0x1

    goto :goto_15

    :cond_49
    return-void
.end method


# virtual methods
.method protected blacklist getTimeMillis()J
    .registers 3
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 987
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    return-wide v0
.end method

.method public declared-synchronized blacklist onAudioCodecChanged(Lcom/android/internal/telephony/Connection;I)V
    .registers 8

    monitor-enter p0

    .line 313
    :try_start_1
    invoke-static {p1}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->getConnectionId(Lcom/android/internal/telephony/Connection;)I

    move-result p1

    .line 314
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mCallProtos:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;

    if-nez v0, :cond_20

    .line 316
    const-string p2, "onAudioCodecChanged: untracked connection, connectionId=%d"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->loge(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_1c
    .catchall {:try_start_1 .. :try_end_1c} :catchall_1e

    .line 317
    monitor-exit p0

    return-void

    :catchall_1e
    move-exception p1

    goto :goto_61

    .line 319
    :cond_20
    :try_start_20
    iget v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->bearerAtEnd:I

    invoke-static {v1, p2}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->audioQualityToCodec(II)I

    move-result p2

    .line 320
    iget-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->codecBitmask:J

    const-wide/16 v3, 0x1

    shl-long/2addr v3, p2

    or-long/2addr v1, v3

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->codecBitmask:J

    .line 322
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mCodecUsage:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->contains(I)Z

    move-result v0

    if-eqz v0, :cond_4a

    .line 323
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mCodecUsage:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/util/LongSparseArray;

    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->getTimeMillis()J

    move-result-wide v0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, v0, v1, p2}, Landroid/util/LongSparseArray;->append(JLjava/lang/Object;)V

    goto :goto_5f

    .line 325
    :cond_4a
    new-instance v0, Landroid/util/LongSparseArray;

    invoke-direct {v0}, Landroid/util/LongSparseArray;-><init>()V

    .line 326
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->getTimeMillis()J

    move-result-wide v1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {v0, v1, v2, p2}, Landroid/util/LongSparseArray;->append(JLjava/lang/Object;)V

    .line 327
    iget-object p2, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mCodecUsage:Landroid/util/SparseArray;

    invoke-virtual {p2, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V
    :try_end_5f
    .catchall {:try_start_20 .. :try_end_5f} :catchall_1e

    .line 329
    :goto_5f
    monitor-exit p0

    return-void

    :goto_61
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist onCallStateChanged(Lcom/android/internal/telephony/Call;)V
    .registers 5

    monitor-enter p0

    .line 367
    :try_start_1
    invoke-virtual {p1}, Lcom/android/internal/telephony/Call;->getConnections()Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_37

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/Connection;

    .line 368
    invoke-static {v0}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->getConnectionId(Lcom/android/internal/telephony/Connection;)I

    move-result v1

    .line 369
    iget-object v2, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mCallProtos:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;

    if-eqz v2, :cond_29

    .line 371
    invoke-direct {p0, v0, v2}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->checkCallSetup(Lcom/android/internal/telephony/Connection;Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;)V

    goto :goto_9

    :catchall_27
    move-exception p1

    goto :goto_39

    .line 373
    :cond_29
    const-string v0, "onCallStateChanged: untracked connection, connectionId=%d"

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->loge(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_36
    .catchall {:try_start_1 .. :try_end_36} :catchall_27

    goto :goto_9

    .line 376
    :cond_37
    monitor-exit p0

    return-void

    :goto_39
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist onImsAcceptCall(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/internal/telephony/Connection;",
            ">;)V"
        }
    .end annotation

    monitor-enter p0

    .line 269
    :try_start_1
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_17

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/Connection;

    .line 270
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->acceptCall(Lcom/android/internal/telephony/Connection;)V
    :try_end_14
    .catchall {:try_start_1 .. :try_end_14} :catchall_15

    goto :goto_5

    :catchall_15
    move-exception p1

    goto :goto_19

    .line 272
    :cond_17
    monitor-exit p0

    return-void

    :goto_19
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist onImsCallReceived(Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;)V
    .registers 3

    monitor-enter p0

    .line 261
    :try_start_1
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->addCall(Lcom/android/internal/telephony/Connection;)V

    .line 262
    invoke-virtual {p1}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->hasRttTextStream()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 263
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->setRttStarted(Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;)V
    :try_end_d
    .catchall {:try_start_1 .. :try_end_d} :catchall_e

    goto :goto_10

    :catchall_e
    move-exception p1

    goto :goto_12

    .line 265
    :cond_10
    :goto_10
    monitor-exit p0

    return-void

    :goto_12
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist onImsCallStartFailed(Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;Landroid/telephony/ims/ImsReasonInfo;)V
    .registers 3
    .param p1    # Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    monitor-enter p0

    .line 277
    :try_start_1
    invoke-virtual {p0, p1, p2}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->onImsCallTerminated(Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;Landroid/telephony/ims/ImsReasonInfo;)V
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_6

    .line 278
    monitor-exit p0

    return-void

    :catchall_6
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist onImsCallTerminated(Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;Landroid/telephony/ims/ImsReasonInfo;)V
    .registers 6
    .param p1    # Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    monitor-enter p0

    if-nez p1, :cond_3a

    .line 284
    :try_start_3
    invoke-direct {p0}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->getImsConnectionIds()Ljava/util/List;

    move-result-object p1

    .line 285
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_28

    .line 286
    const-string v0, "onImsCallTerminated: ending IMS call w/ conn=null"

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    invoke-static {v0, v2}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->loge(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 287
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const-wide/16 v0, 0x0

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->finishImsCall(ILandroid/telephony/ims/ImsReasonInfo;J)V

    goto :goto_65

    :catchall_26
    move-exception p1

    goto :goto_67

    .line 289
    :cond_28
    const-string p2, "onImsCallTerminated: %d IMS calls w/ conn=null"

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->loge(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_65

    .line 292
    :cond_3a
    invoke-static {p1}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->getConnectionId(Lcom/android/internal/telephony/Connection;)I

    move-result v0

    .line 293
    iget-object v1, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mCallProtos:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->contains(I)Z

    move-result v1

    if-eqz v1, :cond_4e

    .line 294
    invoke-virtual {p1}, Lcom/android/internal/telephony/Connection;->getDurationMillis()J

    move-result-wide v1

    invoke-direct {p0, v0, p2, v1, v2}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->finishImsCall(ILandroid/telephony/ims/ImsReasonInfo;J)V

    goto :goto_65

    .line 296
    :cond_4e
    const-string v1, "onImsCallTerminated: untracked connection, connectionId=%d"

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->loge(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 298
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->addCall(Lcom/android/internal/telephony/Connection;)V

    .line 299
    invoke-virtual {p1}, Lcom/android/internal/telephony/Connection;->getDurationMillis()J

    move-result-wide v1

    invoke-direct {p0, v0, p2, v1, v2}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->finishImsCall(ILandroid/telephony/ims/ImsReasonInfo;J)V
    :try_end_65
    .catchall {:try_start_3 .. :try_end_65} :catchall_26

    .line 302
    :goto_65
    monitor-exit p0

    return-void

    :goto_67
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist onImsDial(Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;)V
    .registers 3

    monitor-enter p0

    .line 253
    :try_start_1
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->addCall(Lcom/android/internal/telephony/Connection;)V

    .line 254
    invoke-virtual {p1}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->hasRttTextStream()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 255
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->setRttStarted(Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;)V
    :try_end_d
    .catchall {:try_start_1 .. :try_end_d} :catchall_e

    goto :goto_10

    :catchall_e
    move-exception p1

    goto :goto_12

    .line 257
    :cond_10
    :goto_10
    monitor-exit p0

    return-void

    :goto_12
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist onMultipartyChange(Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;Z)V
    .registers 6

    monitor-enter p0

    .line 348
    :try_start_1
    invoke-static {p1}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->getConnectionId(Lcom/android/internal/telephony/Connection;)I

    move-result p1

    .line 349
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mCallProtos:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;

    if-nez v0, :cond_20

    .line 351
    const-string p2, "onMultipartyChange: untracked connection, connectionId=%d"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->loge(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_1c
    .catchall {:try_start_1 .. :try_end_1c} :catchall_1e

    .line 352
    monitor-exit p0

    return-void

    :catchall_1e
    move-exception p1

    goto :goto_38

    .line 354
    :cond_20
    :try_start_20
    const-string v1, "onMultipartyChange: isMultiparty=%b, connectionId=%d"

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {v2, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->logd(Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz p2, :cond_36

    const/4 p1, 0x1

    .line 356
    iput-boolean p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->isMultiparty:Z
    :try_end_36
    .catchall {:try_start_20 .. :try_end_36} :catchall_1e

    .line 358
    :cond_36
    monitor-exit p0

    return-void

    :goto_38
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist onPreciseDataConnectionStateChanged(Landroid/telephony/PreciseDataConnectionState;)V
    .registers 3

    monitor-enter p0

    .line 432
    :try_start_1
    invoke-direct {p0}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->hasCalls()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 433
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->updateVoiceCallSessionBearerState(Landroid/telephony/PreciseDataConnectionState;)V
    :try_end_a
    .catchall {:try_start_1 .. :try_end_a} :catchall_b

    goto :goto_d

    :catchall_b
    move-exception p1

    goto :goto_f

    .line 435
    :cond_d
    :goto_d
    monitor-exit p0

    return-void

    :goto_f
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist onRilAcceptCall(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/internal/telephony/Connection;",
            ">;)V"
        }
    .end annotation

    monitor-enter p0

    .line 190
    :try_start_1
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_17

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/Connection;

    .line 191
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->acceptCall(Lcom/android/internal/telephony/Connection;)V
    :try_end_14
    .catchall {:try_start_1 .. :try_end_14} :catchall_15

    goto :goto_5

    :catchall_15
    move-exception p1

    goto :goto_19

    .line 193
    :cond_17
    monitor-exit p0

    return-void

    :goto_19
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist onRilCallListChanged(Ljava/util/List;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/internal/telephony/GsmCdmaConnection;",
            ">;)V"
        }
    .end annotation

    monitor-enter p0

    .line 204
    :try_start_1
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_5
    :goto_5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_a0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/Connection;

    .line 205
    invoke-static {v0}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->getConnectionId(Lcom/android/internal/telephony/Connection;)I

    move-result v1

    .line 206
    iget-object v2, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mCallProtos:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->contains(I)Z

    move-result v2

    if-nez v2, :cond_42

    .line 208
    invoke-virtual {v0}, Lcom/android/internal/telephony/Connection;->getDisconnectCause()I

    move-result v2

    if-nez v2, :cond_34

    .line 209
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->addCall(Lcom/android/internal/telephony/Connection;)V

    .line 210
    iget-object v2, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mCallProtos:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;

    invoke-direct {p0, v0, v1}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->checkCallSetup(Lcom/android/internal/telephony/Connection;Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;)V

    goto :goto_5

    :catchall_32
    move-exception p1

    goto :goto_a2

    .line 212
    :cond_34
    const-string v0, "onRilCallListChanged: skip adding disconnected connection, connectionId=%d"

    .line 215
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 212
    invoke-static {v0, v1}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->logd(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_5

    .line 218
    :cond_42
    iget-object v2, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mCallProtos:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;

    .line 220
    invoke-direct {p0, v0, v2}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->checkCallSetup(Lcom/android/internal/telephony/Connection;Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;)V

    .line 222
    invoke-virtual {v0}, Lcom/android/internal/telephony/Connection;->getDisconnectCause()I

    move-result v3

    if-eqz v3, :cond_5

    .line 223
    invoke-static {v0}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->getBearer(Lcom/android/internal/telephony/Connection;)I

    move-result v3

    iput v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->bearerAtEnd:I

    .line 224
    invoke-virtual {v0}, Lcom/android/internal/telephony/Connection;->getDisconnectCause()I

    move-result v3

    iput v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->disconnectReasonCode:I

    .line 225
    invoke-virtual {v0}, Lcom/android/internal/telephony/Connection;->getPreciseDisconnectCause()I

    move-result v3

    iput v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->disconnectExtraCode:I

    .line 226
    invoke-virtual {v0}, Lcom/android/internal/telephony/Connection;->getVendorDisconnectCause()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->disconnectExtraMessage:Ljava/lang/String;

    .line 227
    invoke-virtual {v0}, Lcom/android/internal/telephony/Connection;->getDurationMillis()J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->classifyCallDuration(J)I

    move-result v0

    iput v0, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->callDuration:I

    .line 228
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mPhone:Lcom/android/internal/telephony/Phone;

    if-eqz v0, :cond_9b

    .line 229
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getTelephonyAnalytics()Lcom/android/internal/telephony/analytics/TelephonyAnalytics;

    move-result-object v0

    if-eqz v0, :cond_9b

    .line 231
    invoke-virtual {v0}, Lcom/android/internal/telephony/analytics/TelephonyAnalytics;->getCallAnalytics()Lcom/android/internal/telephony/analytics/TelephonyAnalytics$CallAnalytics;

    move-result-object v3

    if-eqz v3, :cond_9b

    .line 233
    iget-boolean v4, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->isEmergency:Z

    iget-object v0, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 235
    invoke-interface {v0}, Lcom/android/internal/telephony/PhoneInternalInterface;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v5

    iget v6, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->bearerAtEnd:I

    invoke-static {v0, v5, v6}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->getVoiceRatWithVoNRFix(Lcom/android/internal/telephony/Phone;Landroid/telephony/ServiceState;I)I

    move-result v6

    iget v7, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->simSlotIndex:I

    iget v8, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->disconnectReasonCode:I

    const/4 v5, 0x0

    .line 233
    invoke-virtual/range {v3 .. v8}, Lcom/android/internal/telephony/analytics/TelephonyAnalytics$CallAnalytics;->onCallTerminated(ZZIII)V

    .line 241
    :cond_9b
    invoke-direct {p0, v1}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->finishCall(I)V
    :try_end_9e
    .catchall {:try_start_1 .. :try_end_9e} :catchall_32

    goto/16 :goto_5

    .line 247
    :cond_a0
    monitor-exit p0

    return-void

    :goto_a2
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist onRilDial(Lcom/android/internal/telephony/Connection;)V
    .registers 2

    monitor-enter p0

    .line 197
    :try_start_1
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->addCall(Lcom/android/internal/telephony/Connection;)V
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_6

    .line 198
    monitor-exit p0

    return-void

    :catchall_6
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist onRilSrvccStateChanged(I)V
    .registers 8

    monitor-enter p0

    .line 381
    :try_start_1
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getImsPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    if-eqz v0, :cond_17

    .line 382
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getImsPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getHandoverConnection()Ljava/util/ArrayList;

    move-result-object v0

    goto :goto_20

    :catchall_14
    move-exception p1

    goto/16 :goto_d2

    .line 384
    :cond_17
    const-string v0, "onRilSrvccStateChanged: ImsPhone is null"

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->loge(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v0, 0x0

    :goto_20
    if-nez v0, :cond_38

    .line 388
    invoke-direct {p0}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->getImsConnectionIds()Ljava/util/List;

    move-result-object v0

    .line 389
    const-string v1, "onRilSrvccStateChanged: ImsPhone has no handover, we have %d"

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->loge(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_4f

    .line 392
    :cond_38
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats$$ExternalSyntheticLambda0;-><init>()V

    .line 393
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 394
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    :goto_4f
    const/4 v1, 0x1

    if-eq p1, v1, :cond_a0

    const/4 v1, 0x2

    const-wide/16 v2, 0x1

    if-eq p1, v1, :cond_7e

    const/4 v1, 0x3

    if-eq p1, v1, :cond_5c

    goto/16 :goto_d0

    .line 414
    :cond_5c
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_60
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_d0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 415
    iget-object v1, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mCallProtos:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;

    iget-wide v4, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->srvccCancellationCount:J

    add-long/2addr v4, v2

    iput-wide v4, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->srvccCancellationCount:J

    goto :goto_60

    .line 409
    :cond_7e
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_82
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_d0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 410
    iget-object v1, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mCallProtos:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;

    iget-wide v4, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->srvccFailureCount:J

    add-long/2addr v4, v2

    iput-wide v4, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->srvccFailureCount:J

    goto :goto_82

    .line 399
    :cond_a0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_a4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_d0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 400
    iget-object v2, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mCallProtos:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;

    .line 401
    iput-boolean v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->srvccCompleted:Z

    .line 402
    iput v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->bearerAtEnd:I

    .line 404
    iget-object v2, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 405
    invoke-interface {v2}, Lcom/android/internal/telephony/PhoneInternalInterface;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v3

    iget v4, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->bearerAtEnd:I

    .line 404
    invoke-static {v2, v3, v4}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->getVoiceRatWithVoNRFix(Lcom/android/internal/telephony/Phone;Landroid/telephony/ServiceState;I)I

    move-result v2

    invoke-direct {p0, v0, v2}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->updateRatAtEnd(Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;I)V
    :try_end_cf
    .catchall {:try_start_1 .. :try_end_cf} :catchall_14

    goto :goto_a4

    .line 420
    :cond_d0
    :goto_d0
    monitor-exit p0

    return-void

    :goto_d2
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist onRttStarted(Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;)V
    .registers 2

    monitor-enter p0

    .line 306
    :try_start_1
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->setRttStarted(Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;)V
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_6

    .line 307
    monitor-exit p0

    return-void

    :catchall_6
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist onServiceStateChanged(Landroid/telephony/ServiceState;)V
    .registers 3

    monitor-enter p0

    .line 424
    :try_start_1
    invoke-direct {p0}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->hasCalls()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 425
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->updateRatTracker(Landroid/telephony/ServiceState;)V
    :try_end_a
    .catchall {:try_start_1 .. :try_end_a} :catchall_b

    goto :goto_d

    :catchall_b
    move-exception p1

    goto :goto_f

    .line 427
    :cond_d
    :goto_d
    monitor-exit p0

    return-void

    :goto_f
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist onVideoStateChange(Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;I)V
    .registers 6

    monitor-enter p0

    .line 334
    :try_start_1
    invoke-static {p1}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->getConnectionId(Lcom/android/internal/telephony/Connection;)I

    move-result p1

    .line 335
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->mCallProtos:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;

    if-nez v0, :cond_20

    .line 337
    const-string p2, "onVideoStateChange: untracked connection, connectionId=%d"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->loge(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_1c
    .catchall {:try_start_1 .. :try_end_1c} :catchall_1e

    .line 338
    monitor-exit p0

    return-void

    :catchall_1e
    move-exception p1

    goto :goto_38

    .line 340
    :cond_20
    :try_start_20
    const-string v1, "onVideoStateChange: video state=%d, connectionId=%d"

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {v2, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->logd(Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz p2, :cond_36

    const/4 p1, 0x1

    .line 342
    iput-boolean p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->videoEnabled:Z
    :try_end_36
    .catchall {:try_start_20 .. :try_end_36} :catchall_1e

    .line 344
    :cond_36
    monitor-exit p0

    return-void

    :goto_38
    monitor-exit p0

    throw p1
.end method
