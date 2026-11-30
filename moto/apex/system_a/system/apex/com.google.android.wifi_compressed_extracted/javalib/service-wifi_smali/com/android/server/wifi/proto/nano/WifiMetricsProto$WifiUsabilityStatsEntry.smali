.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# static fields
.field private static volatile _emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;


# instance fields
.field public captureEventType:I

.field public captureEventTypeSubcode:I

.field public cellularDataNetworkType:I

.field public cellularSignalStrengthDb:I

.field public cellularSignalStrengthDbm:I

.field public channelUtilization:I

.field public channelUtilizationRatio:I

.field public contentionTimeStats:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ContentionTimeStats;

.field public deviceMobilityState:I

.field public isBluetoothConnected:Z

.field public isCellularDataAvailable:Z

.field public isLowLatencyActivated:Z

.field public isNetworkCapabilitiesDownstreamSufficient:I

.field public isNetworkCapabilitiesUpstreamSufficient:I

.field public isSameBssidAndFreq:Z

.field public isSameRegisteredCell:Z

.field public isThroughputPredictorDownstreamSufficient:I

.field public isThroughputPredictorUpstreamSufficient:I

.field public isThroughputSufficient:Z

.field public isWifiScoringEnabled:Z

.field public labelBadEventCount:I

.field public linkSpeedMbps:I

.field public linkStats:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;

.field public maxSupportedRxLinkspeed:I

.field public maxSupportedTxLinkspeed:I

.field public mloMode:I

.field public predictionHorizonSec:I

.field public probeElapsedTimeSinceLastUpdateMs:I

.field public probeMcsRateSinceLastUpdate:I

.field public probeStatusSinceLastUpdate:I

.field public radioStats:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;

.field public rateStats:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;

.field public rssi:I

.field public rxLinkSpeedMbps:I

.field public rxTransmittedBytes:J

.field public seqNumInsideFramework:I

.field public seqNumToFramework:I

.field public staCount:I

.field public statusDataStall:I

.field public threadDeviceRole:I

.field public timeSliceDutyCycleInPercent:I

.field public timeStampMs:J

.field public timestampOffsetMs:J

.field public totalBackgroundScanTimeMs:J

.field public totalBeaconRx:J

.field public totalCcaBusyFreqTimeMs:J

.field public totalHotspot2ScanTimeMs:J

.field public totalNanScanTimeMs:J

.field public totalPnoScanTimeMs:J

.field public totalRadioOnFreqTimeMs:J

.field public totalRadioOnTimeMs:J

.field public totalRadioRxTimeMs:J

.field public totalRadioTxTimeMs:J

.field public totalRoamScanTimeMs:J

.field public totalRxSuccess:J

.field public totalScanTimeMs:J

.field public totalTxBad:J

.field public totalTxRetries:J

.field public totalTxSuccess:J

.field public txTransmittedBytes:J

.field public uwbAdapterState:I

.field public voipMode:I

.field public wifiFrameworkState:I

.field public wifiLinkCount:I

.field public wifiScore:I

.field public wifiUsabilityScore:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 13407
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 13408
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;

    return-void
.end method

.method public static emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;
    .registers 2

    .line 13198
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;

    if-nez v0, :cond_17

    .line 13199
    sget-object v0, Lcom/android/wifi/x/com/google/protobuf/nano/InternalNano;->LAZY_INIT_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 13201
    :try_start_7
    sget-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;

    if-nez v1, :cond_13

    const/4 v1, 0x0

    .line 13202
    new-array v1, v1, [Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;

    sput-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;

    goto :goto_13

    :catchall_11
    move-exception v1

    goto :goto_15

    .line 13204
    :cond_13
    :goto_13
    monitor-exit v0

    goto :goto_17

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_11

    throw v1

    .line 13206
    :cond_17
    :goto_17
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;

    return-object v0
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;
    .registers 5

    const-wide/16 v0, 0x0

    .line 13412
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->timeStampMs:J

    const/4 v2, 0x0

    .line 13413
    iput v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->rssi:I

    .line 13414
    iput v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->linkSpeedMbps:I

    .line 13415
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->totalTxSuccess:J

    .line 13416
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->totalTxRetries:J

    .line 13417
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->totalTxBad:J

    .line 13418
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->totalRxSuccess:J

    .line 13419
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->totalRadioOnTimeMs:J

    .line 13420
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->totalRadioTxTimeMs:J

    .line 13421
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->totalRadioRxTimeMs:J

    .line 13422
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->totalScanTimeMs:J

    .line 13423
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->totalNanScanTimeMs:J

    .line 13424
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->totalBackgroundScanTimeMs:J

    .line 13425
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->totalRoamScanTimeMs:J

    .line 13426
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->totalPnoScanTimeMs:J

    .line 13427
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->totalHotspot2ScanTimeMs:J

    .line 13428
    iput v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->wifiScore:I

    .line 13429
    iput v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->wifiUsabilityScore:I

    .line 13430
    iput v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->seqNumToFramework:I

    .line 13431
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->totalCcaBusyFreqTimeMs:J

    .line 13432
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->totalRadioOnFreqTimeMs:J

    .line 13433
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->totalBeaconRx:J

    .line 13434
    iput v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->predictionHorizonSec:I

    .line 13435
    iput v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->probeStatusSinceLastUpdate:I

    .line 13436
    iput v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->probeElapsedTimeSinceLastUpdateMs:I

    .line 13437
    iput v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->probeMcsRateSinceLastUpdate:I

    .line 13438
    iput v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->rxLinkSpeedMbps:I

    .line 13439
    iput v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->seqNumInsideFramework:I

    .line 13440
    iput-boolean v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->isSameBssidAndFreq:Z

    .line 13441
    iput v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->cellularDataNetworkType:I

    .line 13442
    iput v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->cellularSignalStrengthDbm:I

    .line 13443
    iput v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->cellularSignalStrengthDb:I

    .line 13444
    iput-boolean v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->isSameRegisteredCell:Z

    .line 13445
    iput v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->deviceMobilityState:I

    .line 13446
    iput v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->timeSliceDutyCycleInPercent:I

    .line 13447
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ContentionTimeStats;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ContentionTimeStats;

    move-result-object v3

    iput-object v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->contentionTimeStats:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ContentionTimeStats;

    .line 13448
    iput v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->channelUtilizationRatio:I

    .line 13449
    iput-boolean v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->isThroughputSufficient:Z

    .line 13450
    iput-boolean v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->isWifiScoringEnabled:Z

    .line 13451
    iput-boolean v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->isCellularDataAvailable:Z

    .line 13452
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;

    move-result-object v3

    iput-object v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->rateStats:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;

    .line 13453
    iput v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->staCount:I

    .line 13454
    iput v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->channelUtilization:I

    .line 13455
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;

    move-result-object v3

    iput-object v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->radioStats:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;

    .line 13456
    iput v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->wifiLinkCount:I

    .line 13457
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;

    move-result-object v3

    iput-object v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->linkStats:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;

    .line 13458
    iput v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->mloMode:I

    .line 13459
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->txTransmittedBytes:J

    .line 13460
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->rxTransmittedBytes:J

    .line 13461
    iput v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->labelBadEventCount:I

    .line 13462
    iput v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->wifiFrameworkState:I

    .line 13463
    iput v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->isNetworkCapabilitiesDownstreamSufficient:I

    .line 13464
    iput v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->isNetworkCapabilitiesUpstreamSufficient:I

    .line 13465
    iput v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->isThroughputPredictorDownstreamSufficient:I

    .line 13466
    iput v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->isThroughputPredictorUpstreamSufficient:I

    .line 13467
    iput-boolean v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->isBluetoothConnected:Z

    .line 13468
    iput v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->uwbAdapterState:I

    .line 13469
    iput-boolean v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->isLowLatencyActivated:Z

    .line 13470
    iput v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->maxSupportedTxLinkspeed:I

    .line 13471
    iput v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->maxSupportedRxLinkspeed:I

    .line 13472
    iput v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->voipMode:I

    .line 13473
    iput v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->threadDeviceRole:I

    .line 13474
    iput v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->captureEventType:I

    .line 13475
    iput v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->captureEventTypeSubcode:I

    .line 13476
    iput v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->statusDataStall:I

    .line 13477
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->timestampOffsetMs:J

    const/4 v0, -0x1

    .line 13478
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 8

    .line 13708
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 13709
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->timeStampMs:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_12

    const/4 v5, 0x1

    .line 13711
    invoke-static {v5, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 13713
    :cond_12
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->rssi:I

    if-eqz v1, :cond_1c

    const/4 v2, 0x2

    .line 13715
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 13717
    :cond_1c
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->linkSpeedMbps:I

    if-eqz v1, :cond_26

    const/4 v2, 0x3

    .line 13719
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 13721
    :cond_26
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->totalTxSuccess:J

    cmp-long v5, v1, v3

    if-eqz v5, :cond_32

    const/4 v5, 0x4

    .line 13723
    invoke-static {v5, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 13725
    :cond_32
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->totalTxRetries:J

    cmp-long v5, v1, v3

    if-eqz v5, :cond_3e

    const/4 v5, 0x5

    .line 13727
    invoke-static {v5, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 13729
    :cond_3e
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->totalTxBad:J

    cmp-long v5, v1, v3

    if-eqz v5, :cond_4a

    const/4 v5, 0x6

    .line 13731
    invoke-static {v5, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 13733
    :cond_4a
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->totalRxSuccess:J

    cmp-long v5, v1, v3

    if-eqz v5, :cond_56

    const/4 v5, 0x7

    .line 13735
    invoke-static {v5, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 13737
    :cond_56
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->totalRadioOnTimeMs:J

    cmp-long v5, v1, v3

    if-eqz v5, :cond_63

    const/16 v5, 0x8

    .line 13739
    invoke-static {v5, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 13741
    :cond_63
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->totalRadioTxTimeMs:J

    cmp-long v5, v1, v3

    if-eqz v5, :cond_70

    const/16 v5, 0x9

    .line 13743
    invoke-static {v5, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 13745
    :cond_70
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->totalRadioRxTimeMs:J

    cmp-long v5, v1, v3

    if-eqz v5, :cond_7d

    const/16 v5, 0xa

    .line 13747
    invoke-static {v5, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 13749
    :cond_7d
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->totalScanTimeMs:J

    cmp-long v5, v1, v3

    if-eqz v5, :cond_8a

    const/16 v5, 0xb

    .line 13751
    invoke-static {v5, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 13753
    :cond_8a
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->totalNanScanTimeMs:J

    cmp-long v5, v1, v3

    if-eqz v5, :cond_97

    const/16 v5, 0xc

    .line 13755
    invoke-static {v5, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 13757
    :cond_97
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->totalBackgroundScanTimeMs:J

    cmp-long v5, v1, v3

    if-eqz v5, :cond_a4

    const/16 v5, 0xd

    .line 13759
    invoke-static {v5, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 13761
    :cond_a4
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->totalRoamScanTimeMs:J

    cmp-long v5, v1, v3

    if-eqz v5, :cond_b1

    const/16 v5, 0xe

    .line 13763
    invoke-static {v5, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 13765
    :cond_b1
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->totalPnoScanTimeMs:J

    cmp-long v5, v1, v3

    if-eqz v5, :cond_be

    const/16 v5, 0xf

    .line 13767
    invoke-static {v5, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 13769
    :cond_be
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->totalHotspot2ScanTimeMs:J

    cmp-long v5, v1, v3

    if-eqz v5, :cond_cb

    const/16 v5, 0x10

    .line 13771
    invoke-static {v5, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 13773
    :cond_cb
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->wifiScore:I

    if-eqz v1, :cond_d6

    const/16 v2, 0x11

    .line 13775
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 13777
    :cond_d6
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->wifiUsabilityScore:I

    if-eqz v1, :cond_e1

    const/16 v2, 0x12

    .line 13779
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 13781
    :cond_e1
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->seqNumToFramework:I

    if-eqz v1, :cond_ec

    const/16 v2, 0x13

    .line 13783
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 13785
    :cond_ec
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->totalCcaBusyFreqTimeMs:J

    cmp-long v5, v1, v3

    if-eqz v5, :cond_f9

    const/16 v5, 0x14

    .line 13787
    invoke-static {v5, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 13789
    :cond_f9
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->totalRadioOnFreqTimeMs:J

    cmp-long v5, v1, v3

    if-eqz v5, :cond_106

    const/16 v5, 0x15

    .line 13791
    invoke-static {v5, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 13793
    :cond_106
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->totalBeaconRx:J

    cmp-long v5, v1, v3

    if-eqz v5, :cond_113

    const/16 v5, 0x16

    .line 13795
    invoke-static {v5, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 13797
    :cond_113
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->predictionHorizonSec:I

    if-eqz v1, :cond_11e

    const/16 v2, 0x17

    .line 13799
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 13801
    :cond_11e
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->probeStatusSinceLastUpdate:I

    if-eqz v1, :cond_129

    const/16 v2, 0x18

    .line 13803
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 13805
    :cond_129
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->probeElapsedTimeSinceLastUpdateMs:I

    if-eqz v1, :cond_134

    const/16 v2, 0x19

    .line 13807
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 13809
    :cond_134
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->probeMcsRateSinceLastUpdate:I

    if-eqz v1, :cond_13f

    const/16 v2, 0x1a

    .line 13811
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 13813
    :cond_13f
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->rxLinkSpeedMbps:I

    if-eqz v1, :cond_14a

    const/16 v2, 0x1b

    .line 13815
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 13817
    :cond_14a
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->seqNumInsideFramework:I

    if-eqz v1, :cond_155

    const/16 v2, 0x1c

    .line 13819
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 13821
    :cond_155
    iget-boolean v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->isSameBssidAndFreq:Z

    if-eqz v1, :cond_160

    const/16 v2, 0x1d

    .line 13823
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeBoolSize(IZ)I

    move-result v1

    add-int/2addr v0, v1

    .line 13825
    :cond_160
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->cellularDataNetworkType:I

    if-eqz v1, :cond_16b

    const/16 v2, 0x1e

    .line 13827
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 13829
    :cond_16b
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->cellularSignalStrengthDbm:I

    if-eqz v1, :cond_176

    const/16 v2, 0x1f

    .line 13831
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 13833
    :cond_176
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->cellularSignalStrengthDb:I

    if-eqz v1, :cond_181

    const/16 v2, 0x20

    .line 13835
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 13837
    :cond_181
    iget-boolean v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->isSameRegisteredCell:Z

    if-eqz v1, :cond_18c

    const/16 v2, 0x21

    .line 13839
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeBoolSize(IZ)I

    move-result v1

    add-int/2addr v0, v1

    .line 13841
    :cond_18c
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->deviceMobilityState:I

    if-eqz v1, :cond_197

    const/16 v2, 0x22

    .line 13843
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 13845
    :cond_197
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->timeSliceDutyCycleInPercent:I

    if-eqz v1, :cond_1a2

    const/16 v2, 0x23

    .line 13847
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 13849
    :cond_1a2
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->contentionTimeStats:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ContentionTimeStats;

    const/4 v2, 0x0

    if-eqz v1, :cond_1be

    array-length v1, v1

    if-lez v1, :cond_1be

    move v1, v2

    .line 13850
    :goto_1ab
    iget-object v5, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->contentionTimeStats:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ContentionTimeStats;

    array-length v6, v5

    if-ge v1, v6, :cond_1be

    .line 13851
    aget-object v5, v5, v1

    if-eqz v5, :cond_1bb

    const/16 v6, 0x24

    .line 13854
    invoke-static {v6, v5}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v5

    add-int/2addr v0, v5

    :cond_1bb
    add-int/lit8 v1, v1, 0x1

    goto :goto_1ab

    .line 13858
    :cond_1be
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->channelUtilizationRatio:I

    if-eqz v1, :cond_1c9

    const/16 v5, 0x25

    .line 13860
    invoke-static {v5, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 13862
    :cond_1c9
    iget-boolean v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->isThroughputSufficient:Z

    if-eqz v1, :cond_1d4

    const/16 v5, 0x26

    .line 13864
    invoke-static {v5, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeBoolSize(IZ)I

    move-result v1

    add-int/2addr v0, v1

    .line 13866
    :cond_1d4
    iget-boolean v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->isWifiScoringEnabled:Z

    if-eqz v1, :cond_1df

    const/16 v5, 0x27

    .line 13868
    invoke-static {v5, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeBoolSize(IZ)I

    move-result v1

    add-int/2addr v0, v1

    .line 13870
    :cond_1df
    iget-boolean v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->isCellularDataAvailable:Z

    if-eqz v1, :cond_1ea

    const/16 v5, 0x28

    .line 13872
    invoke-static {v5, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeBoolSize(IZ)I

    move-result v1

    add-int/2addr v0, v1

    .line 13874
    :cond_1ea
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->rateStats:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;

    if-eqz v1, :cond_205

    array-length v1, v1

    if-lez v1, :cond_205

    move v1, v2

    .line 13875
    :goto_1f2
    iget-object v5, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->rateStats:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;

    array-length v6, v5

    if-ge v1, v6, :cond_205

    .line 13876
    aget-object v5, v5, v1

    if-eqz v5, :cond_202

    const/16 v6, 0x29

    .line 13879
    invoke-static {v6, v5}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v5

    add-int/2addr v0, v5

    :cond_202
    add-int/lit8 v1, v1, 0x1

    goto :goto_1f2

    .line 13883
    :cond_205
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->staCount:I

    if-eqz v1, :cond_210

    const/16 v5, 0x2a

    .line 13885
    invoke-static {v5, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 13887
    :cond_210
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->channelUtilization:I

    if-eqz v1, :cond_21b

    const/16 v5, 0x2b

    .line 13889
    invoke-static {v5, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 13891
    :cond_21b
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->radioStats:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;

    if-eqz v1, :cond_236

    array-length v1, v1

    if-lez v1, :cond_236

    move v1, v2

    .line 13892
    :goto_223
    iget-object v5, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->radioStats:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;

    array-length v6, v5

    if-ge v1, v6, :cond_236

    .line 13893
    aget-object v5, v5, v1

    if-eqz v5, :cond_233

    const/16 v6, 0x2c

    .line 13896
    invoke-static {v6, v5}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v5

    add-int/2addr v0, v5

    :cond_233
    add-int/lit8 v1, v1, 0x1

    goto :goto_223

    .line 13900
    :cond_236
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->wifiLinkCount:I

    if-eqz v1, :cond_241

    const/16 v5, 0x2d

    .line 13902
    invoke-static {v5, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 13904
    :cond_241
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->linkStats:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;

    if-eqz v1, :cond_25b

    array-length v1, v1

    if-lez v1, :cond_25b

    .line 13905
    :goto_248
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->linkStats:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;

    array-length v5, v1

    if-ge v2, v5, :cond_25b

    .line 13906
    aget-object v1, v1, v2

    if-eqz v1, :cond_258

    const/16 v5, 0x2e

    .line 13909
    invoke-static {v5, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v1

    add-int/2addr v0, v1

    :cond_258
    add-int/lit8 v2, v2, 0x1

    goto :goto_248

    .line 13913
    :cond_25b
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->mloMode:I

    if-eqz v1, :cond_266

    const/16 v2, 0x2f

    .line 13915
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 13917
    :cond_266
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->txTransmittedBytes:J

    cmp-long v5, v1, v3

    if-eqz v5, :cond_273

    const/16 v5, 0x30

    .line 13919
    invoke-static {v5, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 13921
    :cond_273
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->rxTransmittedBytes:J

    cmp-long v5, v1, v3

    if-eqz v5, :cond_280

    const/16 v5, 0x31

    .line 13923
    invoke-static {v5, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 13925
    :cond_280
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->labelBadEventCount:I

    if-eqz v1, :cond_28b

    const/16 v2, 0x32

    .line 13927
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 13929
    :cond_28b
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->wifiFrameworkState:I

    if-eqz v1, :cond_296

    const/16 v2, 0x33

    .line 13931
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 13933
    :cond_296
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->isNetworkCapabilitiesDownstreamSufficient:I

    if-eqz v1, :cond_2a1

    const/16 v2, 0x34

    .line 13935
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 13937
    :cond_2a1
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->isNetworkCapabilitiesUpstreamSufficient:I

    if-eqz v1, :cond_2ac

    const/16 v2, 0x35

    .line 13939
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 13941
    :cond_2ac
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->isThroughputPredictorDownstreamSufficient:I

    if-eqz v1, :cond_2b7

    const/16 v2, 0x36

    .line 13943
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 13945
    :cond_2b7
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->isThroughputPredictorUpstreamSufficient:I

    if-eqz v1, :cond_2c2

    const/16 v2, 0x37

    .line 13947
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 13949
    :cond_2c2
    iget-boolean v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->isBluetoothConnected:Z

    if-eqz v1, :cond_2cd

    const/16 v2, 0x38

    .line 13951
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeBoolSize(IZ)I

    move-result v1

    add-int/2addr v0, v1

    .line 13953
    :cond_2cd
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->uwbAdapterState:I

    if-eqz v1, :cond_2d8

    const/16 v2, 0x39

    .line 13955
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 13957
    :cond_2d8
    iget-boolean v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->isLowLatencyActivated:Z

    if-eqz v1, :cond_2e3

    const/16 v2, 0x3a

    .line 13959
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeBoolSize(IZ)I

    move-result v1

    add-int/2addr v0, v1

    .line 13961
    :cond_2e3
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->maxSupportedTxLinkspeed:I

    if-eqz v1, :cond_2ee

    const/16 v2, 0x3b

    .line 13963
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 13965
    :cond_2ee
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->maxSupportedRxLinkspeed:I

    if-eqz v1, :cond_2f9

    const/16 v2, 0x3c

    .line 13967
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 13969
    :cond_2f9
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->voipMode:I

    if-eqz v1, :cond_304

    const/16 v2, 0x3d

    .line 13971
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 13973
    :cond_304
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->threadDeviceRole:I

    if-eqz v1, :cond_30f

    const/16 v2, 0x3e

    .line 13975
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 13977
    :cond_30f
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->captureEventType:I

    if-eqz v1, :cond_31a

    const/16 v2, 0x3f

    .line 13979
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 13981
    :cond_31a
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->captureEventTypeSubcode:I

    if-eqz v1, :cond_325

    const/16 v2, 0x40

    .line 13983
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 13985
    :cond_325
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->statusDataStall:I

    if-eqz v1, :cond_330

    const/16 v2, 0x41

    .line 13987
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 13989
    :cond_330
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->timestampOffsetMs:J

    cmp-long p0, v1, v3

    if-eqz p0, :cond_33d

    const/16 p0, 0x42

    .line 13991
    invoke-static {p0, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result p0

    add-int/2addr v0, p0

    :cond_33d
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 8

    .line 13485
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->timeStampMs:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_c

    const/4 v4, 0x1

    .line 13486
    invoke-virtual {p1, v4, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 13488
    :cond_c
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->rssi:I

    if-eqz v0, :cond_14

    const/4 v1, 0x2

    .line 13489
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 13491
    :cond_14
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->linkSpeedMbps:I

    if-eqz v0, :cond_1c

    const/4 v1, 0x3

    .line 13492
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 13494
    :cond_1c
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->totalTxSuccess:J

    cmp-long v4, v0, v2

    if-eqz v4, :cond_26

    const/4 v4, 0x4

    .line 13495
    invoke-virtual {p1, v4, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 13497
    :cond_26
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->totalTxRetries:J

    cmp-long v4, v0, v2

    if-eqz v4, :cond_30

    const/4 v4, 0x5

    .line 13498
    invoke-virtual {p1, v4, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 13500
    :cond_30
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->totalTxBad:J

    cmp-long v4, v0, v2

    if-eqz v4, :cond_3a

    const/4 v4, 0x6

    .line 13501
    invoke-virtual {p1, v4, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 13503
    :cond_3a
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->totalRxSuccess:J

    cmp-long v4, v0, v2

    if-eqz v4, :cond_44

    const/4 v4, 0x7

    .line 13504
    invoke-virtual {p1, v4, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 13506
    :cond_44
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->totalRadioOnTimeMs:J

    cmp-long v4, v0, v2

    if-eqz v4, :cond_4f

    const/16 v4, 0x8

    .line 13507
    invoke-virtual {p1, v4, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 13509
    :cond_4f
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->totalRadioTxTimeMs:J

    cmp-long v4, v0, v2

    if-eqz v4, :cond_5a

    const/16 v4, 0x9

    .line 13510
    invoke-virtual {p1, v4, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 13512
    :cond_5a
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->totalRadioRxTimeMs:J

    cmp-long v4, v0, v2

    if-eqz v4, :cond_65

    const/16 v4, 0xa

    .line 13513
    invoke-virtual {p1, v4, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 13515
    :cond_65
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->totalScanTimeMs:J

    cmp-long v4, v0, v2

    if-eqz v4, :cond_70

    const/16 v4, 0xb

    .line 13516
    invoke-virtual {p1, v4, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 13518
    :cond_70
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->totalNanScanTimeMs:J

    cmp-long v4, v0, v2

    if-eqz v4, :cond_7b

    const/16 v4, 0xc

    .line 13519
    invoke-virtual {p1, v4, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 13521
    :cond_7b
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->totalBackgroundScanTimeMs:J

    cmp-long v4, v0, v2

    if-eqz v4, :cond_86

    const/16 v4, 0xd

    .line 13522
    invoke-virtual {p1, v4, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 13524
    :cond_86
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->totalRoamScanTimeMs:J

    cmp-long v4, v0, v2

    if-eqz v4, :cond_91

    const/16 v4, 0xe

    .line 13525
    invoke-virtual {p1, v4, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 13527
    :cond_91
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->totalPnoScanTimeMs:J

    cmp-long v4, v0, v2

    if-eqz v4, :cond_9c

    const/16 v4, 0xf

    .line 13528
    invoke-virtual {p1, v4, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 13530
    :cond_9c
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->totalHotspot2ScanTimeMs:J

    cmp-long v4, v0, v2

    if-eqz v4, :cond_a7

    const/16 v4, 0x10

    .line 13531
    invoke-virtual {p1, v4, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 13533
    :cond_a7
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->wifiScore:I

    if-eqz v0, :cond_b0

    const/16 v1, 0x11

    .line 13534
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 13536
    :cond_b0
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->wifiUsabilityScore:I

    if-eqz v0, :cond_b9

    const/16 v1, 0x12

    .line 13537
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 13539
    :cond_b9
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->seqNumToFramework:I

    if-eqz v0, :cond_c2

    const/16 v1, 0x13

    .line 13540
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 13542
    :cond_c2
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->totalCcaBusyFreqTimeMs:J

    cmp-long v4, v0, v2

    if-eqz v4, :cond_cd

    const/16 v4, 0x14

    .line 13543
    invoke-virtual {p1, v4, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 13545
    :cond_cd
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->totalRadioOnFreqTimeMs:J

    cmp-long v4, v0, v2

    if-eqz v4, :cond_d8

    const/16 v4, 0x15

    .line 13546
    invoke-virtual {p1, v4, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 13548
    :cond_d8
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->totalBeaconRx:J

    cmp-long v4, v0, v2

    if-eqz v4, :cond_e3

    const/16 v4, 0x16

    .line 13549
    invoke-virtual {p1, v4, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 13551
    :cond_e3
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->predictionHorizonSec:I

    if-eqz v0, :cond_ec

    const/16 v1, 0x17

    .line 13552
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 13554
    :cond_ec
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->probeStatusSinceLastUpdate:I

    if-eqz v0, :cond_f5

    const/16 v1, 0x18

    .line 13555
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 13557
    :cond_f5
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->probeElapsedTimeSinceLastUpdateMs:I

    if-eqz v0, :cond_fe

    const/16 v1, 0x19

    .line 13558
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 13560
    :cond_fe
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->probeMcsRateSinceLastUpdate:I

    if-eqz v0, :cond_107

    const/16 v1, 0x1a

    .line 13561
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 13563
    :cond_107
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->rxLinkSpeedMbps:I

    if-eqz v0, :cond_110

    const/16 v1, 0x1b

    .line 13564
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 13566
    :cond_110
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->seqNumInsideFramework:I

    if-eqz v0, :cond_119

    const/16 v1, 0x1c

    .line 13567
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 13569
    :cond_119
    iget-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->isSameBssidAndFreq:Z

    if-eqz v0, :cond_122

    const/16 v1, 0x1d

    .line 13570
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeBool(IZ)V

    .line 13572
    :cond_122
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->cellularDataNetworkType:I

    if-eqz v0, :cond_12b

    const/16 v1, 0x1e

    .line 13573
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 13575
    :cond_12b
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->cellularSignalStrengthDbm:I

    if-eqz v0, :cond_134

    const/16 v1, 0x1f

    .line 13576
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 13578
    :cond_134
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->cellularSignalStrengthDb:I

    if-eqz v0, :cond_13d

    const/16 v1, 0x20

    .line 13579
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 13581
    :cond_13d
    iget-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->isSameRegisteredCell:Z

    if-eqz v0, :cond_146

    const/16 v1, 0x21

    .line 13582
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeBool(IZ)V

    .line 13584
    :cond_146
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->deviceMobilityState:I

    if-eqz v0, :cond_14f

    const/16 v1, 0x22

    .line 13585
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 13587
    :cond_14f
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->timeSliceDutyCycleInPercent:I

    if-eqz v0, :cond_158

    const/16 v1, 0x23

    .line 13588
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 13590
    :cond_158
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->contentionTimeStats:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ContentionTimeStats;

    const/4 v1, 0x0

    if-eqz v0, :cond_172

    array-length v0, v0

    if-lez v0, :cond_172

    move v0, v1

    .line 13591
    :goto_161
    iget-object v4, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->contentionTimeStats:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ContentionTimeStats;

    array-length v5, v4

    if-ge v0, v5, :cond_172

    .line 13592
    aget-object v4, v4, v0

    if-eqz v4, :cond_16f

    const/16 v5, 0x24

    .line 13594
    invoke-virtual {p1, v5, v4}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_16f
    add-int/lit8 v0, v0, 0x1

    goto :goto_161

    .line 13598
    :cond_172
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->channelUtilizationRatio:I

    if-eqz v0, :cond_17b

    const/16 v4, 0x25

    .line 13599
    invoke-virtual {p1, v4, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 13601
    :cond_17b
    iget-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->isThroughputSufficient:Z

    if-eqz v0, :cond_184

    const/16 v4, 0x26

    .line 13602
    invoke-virtual {p1, v4, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeBool(IZ)V

    .line 13604
    :cond_184
    iget-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->isWifiScoringEnabled:Z

    if-eqz v0, :cond_18d

    const/16 v4, 0x27

    .line 13605
    invoke-virtual {p1, v4, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeBool(IZ)V

    .line 13607
    :cond_18d
    iget-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->isCellularDataAvailable:Z

    if-eqz v0, :cond_196

    const/16 v4, 0x28

    .line 13608
    invoke-virtual {p1, v4, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeBool(IZ)V

    .line 13610
    :cond_196
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->rateStats:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;

    if-eqz v0, :cond_1af

    array-length v0, v0

    if-lez v0, :cond_1af

    move v0, v1

    .line 13611
    :goto_19e
    iget-object v4, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->rateStats:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;

    array-length v5, v4

    if-ge v0, v5, :cond_1af

    .line 13612
    aget-object v4, v4, v0

    if-eqz v4, :cond_1ac

    const/16 v5, 0x29

    .line 13614
    invoke-virtual {p1, v5, v4}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_1ac
    add-int/lit8 v0, v0, 0x1

    goto :goto_19e

    .line 13618
    :cond_1af
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->staCount:I

    if-eqz v0, :cond_1b8

    const/16 v4, 0x2a

    .line 13619
    invoke-virtual {p1, v4, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 13621
    :cond_1b8
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->channelUtilization:I

    if-eqz v0, :cond_1c1

    const/16 v4, 0x2b

    .line 13622
    invoke-virtual {p1, v4, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 13624
    :cond_1c1
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->radioStats:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;

    if-eqz v0, :cond_1da

    array-length v0, v0

    if-lez v0, :cond_1da

    move v0, v1

    .line 13625
    :goto_1c9
    iget-object v4, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->radioStats:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;

    array-length v5, v4

    if-ge v0, v5, :cond_1da

    .line 13626
    aget-object v4, v4, v0

    if-eqz v4, :cond_1d7

    const/16 v5, 0x2c

    .line 13628
    invoke-virtual {p1, v5, v4}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_1d7
    add-int/lit8 v0, v0, 0x1

    goto :goto_1c9

    .line 13632
    :cond_1da
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->wifiLinkCount:I

    if-eqz v0, :cond_1e3

    const/16 v4, 0x2d

    .line 13633
    invoke-virtual {p1, v4, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 13635
    :cond_1e3
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->linkStats:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;

    if-eqz v0, :cond_1fb

    array-length v0, v0

    if-lez v0, :cond_1fb

    .line 13636
    :goto_1ea
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->linkStats:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;

    array-length v4, v0

    if-ge v1, v4, :cond_1fb

    .line 13637
    aget-object v0, v0, v1

    if-eqz v0, :cond_1f8

    const/16 v4, 0x2e

    .line 13639
    invoke-virtual {p1, v4, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_1f8
    add-int/lit8 v1, v1, 0x1

    goto :goto_1ea

    .line 13643
    :cond_1fb
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->mloMode:I

    if-eqz v0, :cond_204

    const/16 v1, 0x2f

    .line 13644
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 13646
    :cond_204
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->txTransmittedBytes:J

    cmp-long v4, v0, v2

    if-eqz v4, :cond_20f

    const/16 v4, 0x30

    .line 13647
    invoke-virtual {p1, v4, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 13649
    :cond_20f
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->rxTransmittedBytes:J

    cmp-long v4, v0, v2

    if-eqz v4, :cond_21a

    const/16 v4, 0x31

    .line 13650
    invoke-virtual {p1, v4, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 13652
    :cond_21a
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->labelBadEventCount:I

    if-eqz v0, :cond_223

    const/16 v1, 0x32

    .line 13653
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 13655
    :cond_223
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->wifiFrameworkState:I

    if-eqz v0, :cond_22c

    const/16 v1, 0x33

    .line 13656
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 13658
    :cond_22c
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->isNetworkCapabilitiesDownstreamSufficient:I

    if-eqz v0, :cond_235

    const/16 v1, 0x34

    .line 13659
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 13661
    :cond_235
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->isNetworkCapabilitiesUpstreamSufficient:I

    if-eqz v0, :cond_23e

    const/16 v1, 0x35

    .line 13662
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 13664
    :cond_23e
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->isThroughputPredictorDownstreamSufficient:I

    if-eqz v0, :cond_247

    const/16 v1, 0x36

    .line 13665
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 13667
    :cond_247
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->isThroughputPredictorUpstreamSufficient:I

    if-eqz v0, :cond_250

    const/16 v1, 0x37

    .line 13668
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 13670
    :cond_250
    iget-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->isBluetoothConnected:Z

    if-eqz v0, :cond_259

    const/16 v1, 0x38

    .line 13671
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeBool(IZ)V

    .line 13673
    :cond_259
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->uwbAdapterState:I

    if-eqz v0, :cond_262

    const/16 v1, 0x39

    .line 13674
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 13676
    :cond_262
    iget-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->isLowLatencyActivated:Z

    if-eqz v0, :cond_26b

    const/16 v1, 0x3a

    .line 13677
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeBool(IZ)V

    .line 13679
    :cond_26b
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->maxSupportedTxLinkspeed:I

    if-eqz v0, :cond_274

    const/16 v1, 0x3b

    .line 13680
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 13682
    :cond_274
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->maxSupportedRxLinkspeed:I

    if-eqz v0, :cond_27d

    const/16 v1, 0x3c

    .line 13683
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 13685
    :cond_27d
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->voipMode:I

    if-eqz v0, :cond_286

    const/16 v1, 0x3d

    .line 13686
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 13688
    :cond_286
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->threadDeviceRole:I

    if-eqz v0, :cond_28f

    const/16 v1, 0x3e

    .line 13689
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 13691
    :cond_28f
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->captureEventType:I

    if-eqz v0, :cond_298

    const/16 v1, 0x3f

    .line 13692
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 13694
    :cond_298
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->captureEventTypeSubcode:I

    if-eqz v0, :cond_2a1

    const/16 v1, 0x40

    .line 13695
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 13697
    :cond_2a1
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->statusDataStall:I

    if-eqz v0, :cond_2aa

    const/16 v1, 0x41

    .line 13698
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 13700
    :cond_2aa
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsEntry;->timestampOffsetMs:J

    cmp-long v2, v0, v2

    if-eqz v2, :cond_2b5

    const/16 v2, 0x42

    .line 13701
    invoke-virtual {p1, v2, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 13703
    :cond_2b5
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
