.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# instance fields
.field public availableTimeMs:J

.field public enabledTimeMs:J

.field public histogramAttachDurationMs:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

.field public histogramAttachSessionStatus:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NanStatusHistogramBucket;

.field public histogramAwareAvailableDurationMs:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

.field public histogramAwareEnabledDurationMs:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

.field public histogramNdpCreationTimeMs:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

.field public histogramNdpRequestType:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NdpRequestTypeHistogramBucket;

.field public histogramNdpSessionDataUsageMb:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

.field public histogramNdpSessionDurationMs:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

.field public histogramPublishSessionDurationMs:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

.field public histogramPublishStatus:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NanStatusHistogramBucket;

.field public histogramRequestNdpOobStatus:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NanStatusHistogramBucket;

.field public histogramRequestNdpStatus:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NanStatusHistogramBucket;

.field public histogramSubscribeGeofenceMax:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

.field public histogramSubscribeGeofenceMin:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

.field public histogramSubscribeSessionDurationMs:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

.field public histogramSubscribeStatus:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NanStatusHistogramBucket;

.field public maxConcurrentAttachSessionsInApp:I

.field public maxConcurrentDiscoverySessionsInApp:I

.field public maxConcurrentDiscoverySessionsInSystem:I

.field public maxConcurrentNdiInApp:I

.field public maxConcurrentNdiInSystem:I

.field public maxConcurrentNdpInApp:I

.field public maxConcurrentNdpInSystem:I

.field public maxConcurrentNdpPerNdi:I

.field public maxConcurrentPublishInApp:I

.field public maxConcurrentPublishInSystem:I

.field public maxConcurrentPublishWithRangingInApp:I

.field public maxConcurrentPublishWithRangingInSystem:I

.field public maxConcurrentSecureNdpInApp:I

.field public maxConcurrentSecureNdpInSystem:I

.field public maxConcurrentSubscribeInApp:I

.field public maxConcurrentSubscribeInSystem:I

.field public maxConcurrentSubscribeWithRangingInApp:I

.field public maxConcurrentSubscribeWithRangingInSystem:I

.field public ndpCreationTimeMsMax:J

.field public ndpCreationTimeMsMin:J

.field public ndpCreationTimeMsNumSamples:J

.field public ndpCreationTimeMsSum:J

.field public ndpCreationTimeMsSumOfSq:J

.field public numApps:I

.field public numAppsUsingIdentityCallback:I

.field public numAppsWithDiscoverySessionFailureOutOfResources:I

.field public numMatchesWithRanging:I

.field public numMatchesWithoutRangingForRangingEnabledSubscribes:I

.field public numSubscribesWithRanging:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 8497
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 8498
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;

    return-void
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;
    .registers 4

    const/4 v0, 0x0

    .line 8502
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->numApps:I

    .line 8503
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->numAppsUsingIdentityCallback:I

    .line 8504
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentAttachSessionsInApp:I

    .line 8505
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NanStatusHistogramBucket;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NanStatusHistogramBucket;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramAttachSessionStatus:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NanStatusHistogramBucket;

    .line 8506
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentPublishInApp:I

    .line 8507
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentSubscribeInApp:I

    .line 8508
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentDiscoverySessionsInApp:I

    .line 8509
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentPublishInSystem:I

    .line 8510
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentSubscribeInSystem:I

    .line 8511
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentDiscoverySessionsInSystem:I

    .line 8512
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NanStatusHistogramBucket;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NanStatusHistogramBucket;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramPublishStatus:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NanStatusHistogramBucket;

    .line 8513
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NanStatusHistogramBucket;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NanStatusHistogramBucket;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramSubscribeStatus:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NanStatusHistogramBucket;

    .line 8514
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->numAppsWithDiscoverySessionFailureOutOfResources:I

    .line 8515
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NanStatusHistogramBucket;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NanStatusHistogramBucket;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramRequestNdpStatus:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NanStatusHistogramBucket;

    .line 8516
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NanStatusHistogramBucket;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NanStatusHistogramBucket;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramRequestNdpOobStatus:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NanStatusHistogramBucket;

    .line 8517
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentNdiInApp:I

    .line 8518
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentNdiInSystem:I

    .line 8519
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentNdpInApp:I

    .line 8520
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentNdpInSystem:I

    .line 8521
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentSecureNdpInApp:I

    .line 8522
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentSecureNdpInSystem:I

    .line 8523
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentNdpPerNdi:I

    .line 8524
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramAwareAvailableDurationMs:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    .line 8525
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramAwareEnabledDurationMs:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    .line 8526
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramAttachDurationMs:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    .line 8527
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramPublishSessionDurationMs:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    .line 8528
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramSubscribeSessionDurationMs:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    .line 8529
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramNdpSessionDurationMs:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    .line 8530
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramNdpSessionDataUsageMb:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    .line 8531
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramNdpCreationTimeMs:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    const-wide/16 v1, 0x0

    .line 8532
    iput-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->ndpCreationTimeMsMin:J

    .line 8533
    iput-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->ndpCreationTimeMsMax:J

    .line 8534
    iput-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->ndpCreationTimeMsSum:J

    .line 8535
    iput-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->ndpCreationTimeMsSumOfSq:J

    .line 8536
    iput-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->ndpCreationTimeMsNumSamples:J

    .line 8537
    iput-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->availableTimeMs:J

    .line 8538
    iput-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->enabledTimeMs:J

    .line 8539
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentPublishWithRangingInApp:I

    .line 8540
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentSubscribeWithRangingInApp:I

    .line 8541
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentPublishWithRangingInSystem:I

    .line 8542
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentSubscribeWithRangingInSystem:I

    .line 8543
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramSubscribeGeofenceMin:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    .line 8544
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramSubscribeGeofenceMax:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    .line 8545
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->numSubscribesWithRanging:I

    .line 8546
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->numMatchesWithRanging:I

    .line 8547
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->numMatchesWithoutRangingForRangingEnabledSubscribes:I

    .line 8548
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NdpRequestTypeHistogramBucket;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NdpRequestTypeHistogramBucket;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramNdpRequestType:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NdpRequestTypeHistogramBucket;

    const/4 v0, -0x1

    .line 8549
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 8

    .line 8782
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 8783
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->numApps:I

    if-eqz v1, :cond_e

    const/4 v2, 0x1

    .line 8785
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 8787
    :cond_e
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->numAppsUsingIdentityCallback:I

    if-eqz v1, :cond_18

    const/4 v2, 0x2

    .line 8789
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 8791
    :cond_18
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentAttachSessionsInApp:I

    if-eqz v1, :cond_22

    const/4 v2, 0x3

    .line 8793
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 8795
    :cond_22
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramAttachSessionStatus:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NanStatusHistogramBucket;

    const/4 v2, 0x0

    if-eqz v1, :cond_3d

    array-length v1, v1

    if-lez v1, :cond_3d

    move v1, v2

    .line 8796
    :goto_2b
    iget-object v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramAttachSessionStatus:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NanStatusHistogramBucket;

    array-length v4, v3

    if-ge v1, v4, :cond_3d

    .line 8797
    aget-object v3, v3, v1

    if-eqz v3, :cond_3a

    const/4 v4, 0x4

    .line 8800
    invoke-static {v4, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v3

    add-int/2addr v0, v3

    :cond_3a
    add-int/lit8 v1, v1, 0x1

    goto :goto_2b

    .line 8804
    :cond_3d
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentPublishInApp:I

    if-eqz v1, :cond_47

    const/4 v3, 0x5

    .line 8806
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 8808
    :cond_47
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentSubscribeInApp:I

    if-eqz v1, :cond_51

    const/4 v3, 0x6

    .line 8810
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 8812
    :cond_51
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentDiscoverySessionsInApp:I

    if-eqz v1, :cond_5b

    const/4 v3, 0x7

    .line 8814
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 8816
    :cond_5b
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentPublishInSystem:I

    if-eqz v1, :cond_66

    const/16 v3, 0x8

    .line 8818
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 8820
    :cond_66
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentSubscribeInSystem:I

    if-eqz v1, :cond_71

    const/16 v3, 0x9

    .line 8822
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 8824
    :cond_71
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentDiscoverySessionsInSystem:I

    if-eqz v1, :cond_7c

    const/16 v3, 0xa

    .line 8826
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 8828
    :cond_7c
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramPublishStatus:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NanStatusHistogramBucket;

    if-eqz v1, :cond_97

    array-length v1, v1

    if-lez v1, :cond_97

    move v1, v2

    .line 8829
    :goto_84
    iget-object v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramPublishStatus:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NanStatusHistogramBucket;

    array-length v4, v3

    if-ge v1, v4, :cond_97

    .line 8830
    aget-object v3, v3, v1

    if-eqz v3, :cond_94

    const/16 v4, 0xb

    .line 8833
    invoke-static {v4, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v3

    add-int/2addr v0, v3

    :cond_94
    add-int/lit8 v1, v1, 0x1

    goto :goto_84

    .line 8837
    :cond_97
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramSubscribeStatus:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NanStatusHistogramBucket;

    if-eqz v1, :cond_b2

    array-length v1, v1

    if-lez v1, :cond_b2

    move v1, v2

    .line 8838
    :goto_9f
    iget-object v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramSubscribeStatus:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NanStatusHistogramBucket;

    array-length v4, v3

    if-ge v1, v4, :cond_b2

    .line 8839
    aget-object v3, v3, v1

    if-eqz v3, :cond_af

    const/16 v4, 0xc

    .line 8842
    invoke-static {v4, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v3

    add-int/2addr v0, v3

    :cond_af
    add-int/lit8 v1, v1, 0x1

    goto :goto_9f

    .line 8846
    :cond_b2
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->numAppsWithDiscoverySessionFailureOutOfResources:I

    if-eqz v1, :cond_bd

    const/16 v3, 0xd

    .line 8848
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 8850
    :cond_bd
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramRequestNdpStatus:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NanStatusHistogramBucket;

    if-eqz v1, :cond_d8

    array-length v1, v1

    if-lez v1, :cond_d8

    move v1, v2

    .line 8851
    :goto_c5
    iget-object v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramRequestNdpStatus:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NanStatusHistogramBucket;

    array-length v4, v3

    if-ge v1, v4, :cond_d8

    .line 8852
    aget-object v3, v3, v1

    if-eqz v3, :cond_d5

    const/16 v4, 0xe

    .line 8855
    invoke-static {v4, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v3

    add-int/2addr v0, v3

    :cond_d5
    add-int/lit8 v1, v1, 0x1

    goto :goto_c5

    .line 8859
    :cond_d8
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramRequestNdpOobStatus:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NanStatusHistogramBucket;

    if-eqz v1, :cond_f3

    array-length v1, v1

    if-lez v1, :cond_f3

    move v1, v2

    .line 8860
    :goto_e0
    iget-object v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramRequestNdpOobStatus:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NanStatusHistogramBucket;

    array-length v4, v3

    if-ge v1, v4, :cond_f3

    .line 8861
    aget-object v3, v3, v1

    if-eqz v3, :cond_f0

    const/16 v4, 0xf

    .line 8864
    invoke-static {v4, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v3

    add-int/2addr v0, v3

    :cond_f0
    add-int/lit8 v1, v1, 0x1

    goto :goto_e0

    .line 8868
    :cond_f3
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentNdiInApp:I

    if-eqz v1, :cond_fe

    const/16 v3, 0x13

    .line 8870
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 8872
    :cond_fe
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentNdiInSystem:I

    if-eqz v1, :cond_109

    const/16 v3, 0x14

    .line 8874
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 8876
    :cond_109
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentNdpInApp:I

    if-eqz v1, :cond_114

    const/16 v3, 0x15

    .line 8878
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 8880
    :cond_114
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentNdpInSystem:I

    if-eqz v1, :cond_11f

    const/16 v3, 0x16

    .line 8882
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 8884
    :cond_11f
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentSecureNdpInApp:I

    if-eqz v1, :cond_12a

    const/16 v3, 0x17

    .line 8886
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 8888
    :cond_12a
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentSecureNdpInSystem:I

    if-eqz v1, :cond_135

    const/16 v3, 0x18

    .line 8890
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 8892
    :cond_135
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentNdpPerNdi:I

    if-eqz v1, :cond_140

    const/16 v3, 0x19

    .line 8894
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 8896
    :cond_140
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramAwareAvailableDurationMs:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    if-eqz v1, :cond_15b

    array-length v1, v1

    if-lez v1, :cond_15b

    move v1, v2

    .line 8897
    :goto_148
    iget-object v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramAwareAvailableDurationMs:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    array-length v4, v3

    if-ge v1, v4, :cond_15b

    .line 8898
    aget-object v3, v3, v1

    if-eqz v3, :cond_158

    const/16 v4, 0x1a

    .line 8901
    invoke-static {v4, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v3

    add-int/2addr v0, v3

    :cond_158
    add-int/lit8 v1, v1, 0x1

    goto :goto_148

    .line 8905
    :cond_15b
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramAwareEnabledDurationMs:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    if-eqz v1, :cond_176

    array-length v1, v1

    if-lez v1, :cond_176

    move v1, v2

    .line 8906
    :goto_163
    iget-object v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramAwareEnabledDurationMs:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    array-length v4, v3

    if-ge v1, v4, :cond_176

    .line 8907
    aget-object v3, v3, v1

    if-eqz v3, :cond_173

    const/16 v4, 0x1b

    .line 8910
    invoke-static {v4, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v3

    add-int/2addr v0, v3

    :cond_173
    add-int/lit8 v1, v1, 0x1

    goto :goto_163

    .line 8914
    :cond_176
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramAttachDurationMs:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    if-eqz v1, :cond_191

    array-length v1, v1

    if-lez v1, :cond_191

    move v1, v2

    .line 8915
    :goto_17e
    iget-object v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramAttachDurationMs:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    array-length v4, v3

    if-ge v1, v4, :cond_191

    .line 8916
    aget-object v3, v3, v1

    if-eqz v3, :cond_18e

    const/16 v4, 0x1c

    .line 8919
    invoke-static {v4, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v3

    add-int/2addr v0, v3

    :cond_18e
    add-int/lit8 v1, v1, 0x1

    goto :goto_17e

    .line 8923
    :cond_191
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramPublishSessionDurationMs:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    if-eqz v1, :cond_1ac

    array-length v1, v1

    if-lez v1, :cond_1ac

    move v1, v2

    .line 8924
    :goto_199
    iget-object v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramPublishSessionDurationMs:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    array-length v4, v3

    if-ge v1, v4, :cond_1ac

    .line 8925
    aget-object v3, v3, v1

    if-eqz v3, :cond_1a9

    const/16 v4, 0x1d

    .line 8928
    invoke-static {v4, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v3

    add-int/2addr v0, v3

    :cond_1a9
    add-int/lit8 v1, v1, 0x1

    goto :goto_199

    .line 8932
    :cond_1ac
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramSubscribeSessionDurationMs:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    if-eqz v1, :cond_1c7

    array-length v1, v1

    if-lez v1, :cond_1c7

    move v1, v2

    .line 8933
    :goto_1b4
    iget-object v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramSubscribeSessionDurationMs:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    array-length v4, v3

    if-ge v1, v4, :cond_1c7

    .line 8934
    aget-object v3, v3, v1

    if-eqz v3, :cond_1c4

    const/16 v4, 0x1e

    .line 8937
    invoke-static {v4, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v3

    add-int/2addr v0, v3

    :cond_1c4
    add-int/lit8 v1, v1, 0x1

    goto :goto_1b4

    .line 8941
    :cond_1c7
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramNdpSessionDurationMs:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    if-eqz v1, :cond_1e2

    array-length v1, v1

    if-lez v1, :cond_1e2

    move v1, v2

    .line 8942
    :goto_1cf
    iget-object v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramNdpSessionDurationMs:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    array-length v4, v3

    if-ge v1, v4, :cond_1e2

    .line 8943
    aget-object v3, v3, v1

    if-eqz v3, :cond_1df

    const/16 v4, 0x1f

    .line 8946
    invoke-static {v4, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v3

    add-int/2addr v0, v3

    :cond_1df
    add-int/lit8 v1, v1, 0x1

    goto :goto_1cf

    .line 8950
    :cond_1e2
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramNdpSessionDataUsageMb:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    if-eqz v1, :cond_1fd

    array-length v1, v1

    if-lez v1, :cond_1fd

    move v1, v2

    .line 8951
    :goto_1ea
    iget-object v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramNdpSessionDataUsageMb:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    array-length v4, v3

    if-ge v1, v4, :cond_1fd

    .line 8952
    aget-object v3, v3, v1

    if-eqz v3, :cond_1fa

    const/16 v4, 0x20

    .line 8955
    invoke-static {v4, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v3

    add-int/2addr v0, v3

    :cond_1fa
    add-int/lit8 v1, v1, 0x1

    goto :goto_1ea

    .line 8959
    :cond_1fd
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramNdpCreationTimeMs:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    if-eqz v1, :cond_218

    array-length v1, v1

    if-lez v1, :cond_218

    move v1, v2

    .line 8960
    :goto_205
    iget-object v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramNdpCreationTimeMs:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    array-length v4, v3

    if-ge v1, v4, :cond_218

    .line 8961
    aget-object v3, v3, v1

    if-eqz v3, :cond_215

    const/16 v4, 0x21

    .line 8964
    invoke-static {v4, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v3

    add-int/2addr v0, v3

    :cond_215
    add-int/lit8 v1, v1, 0x1

    goto :goto_205

    .line 8968
    :cond_218
    iget-wide v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->ndpCreationTimeMsMin:J

    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    if-eqz v1, :cond_227

    const/16 v1, 0x22

    .line 8970
    invoke-static {v1, v3, v4}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 8972
    :cond_227
    iget-wide v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->ndpCreationTimeMsMax:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_234

    const/16 v1, 0x23

    .line 8974
    invoke-static {v1, v3, v4}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 8976
    :cond_234
    iget-wide v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->ndpCreationTimeMsSum:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_241

    const/16 v1, 0x24

    .line 8978
    invoke-static {v1, v3, v4}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 8980
    :cond_241
    iget-wide v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->ndpCreationTimeMsSumOfSq:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_24e

    const/16 v1, 0x25

    .line 8982
    invoke-static {v1, v3, v4}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 8984
    :cond_24e
    iget-wide v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->ndpCreationTimeMsNumSamples:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_25b

    const/16 v1, 0x26

    .line 8986
    invoke-static {v1, v3, v4}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 8988
    :cond_25b
    iget-wide v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->availableTimeMs:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_268

    const/16 v1, 0x27

    .line 8990
    invoke-static {v1, v3, v4}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 8992
    :cond_268
    iget-wide v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->enabledTimeMs:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_275

    const/16 v1, 0x28

    .line 8994
    invoke-static {v1, v3, v4}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 8996
    :cond_275
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentPublishWithRangingInApp:I

    if-eqz v1, :cond_280

    const/16 v3, 0x29

    .line 8998
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 9000
    :cond_280
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentSubscribeWithRangingInApp:I

    if-eqz v1, :cond_28b

    const/16 v3, 0x2a

    .line 9002
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 9004
    :cond_28b
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentPublishWithRangingInSystem:I

    if-eqz v1, :cond_296

    const/16 v3, 0x2b

    .line 9006
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 9008
    :cond_296
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentSubscribeWithRangingInSystem:I

    if-eqz v1, :cond_2a1

    const/16 v3, 0x2c

    .line 9010
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 9012
    :cond_2a1
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramSubscribeGeofenceMin:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    if-eqz v1, :cond_2bc

    array-length v1, v1

    if-lez v1, :cond_2bc

    move v1, v2

    .line 9013
    :goto_2a9
    iget-object v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramSubscribeGeofenceMin:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    array-length v4, v3

    if-ge v1, v4, :cond_2bc

    .line 9014
    aget-object v3, v3, v1

    if-eqz v3, :cond_2b9

    const/16 v4, 0x2d

    .line 9017
    invoke-static {v4, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v3

    add-int/2addr v0, v3

    :cond_2b9
    add-int/lit8 v1, v1, 0x1

    goto :goto_2a9

    .line 9021
    :cond_2bc
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramSubscribeGeofenceMax:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    if-eqz v1, :cond_2d7

    array-length v1, v1

    if-lez v1, :cond_2d7

    move v1, v2

    .line 9022
    :goto_2c4
    iget-object v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramSubscribeGeofenceMax:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    array-length v4, v3

    if-ge v1, v4, :cond_2d7

    .line 9023
    aget-object v3, v3, v1

    if-eqz v3, :cond_2d4

    const/16 v4, 0x2e

    .line 9026
    invoke-static {v4, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v3

    add-int/2addr v0, v3

    :cond_2d4
    add-int/lit8 v1, v1, 0x1

    goto :goto_2c4

    .line 9030
    :cond_2d7
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->numSubscribesWithRanging:I

    if-eqz v1, :cond_2e2

    const/16 v3, 0x2f

    .line 9032
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 9034
    :cond_2e2
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->numMatchesWithRanging:I

    if-eqz v1, :cond_2ed

    const/16 v3, 0x30

    .line 9036
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 9038
    :cond_2ed
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->numMatchesWithoutRangingForRangingEnabledSubscribes:I

    if-eqz v1, :cond_2f8

    const/16 v3, 0x31

    .line 9040
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 9042
    :cond_2f8
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramNdpRequestType:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NdpRequestTypeHistogramBucket;

    if-eqz v1, :cond_312

    array-length v1, v1

    if-lez v1, :cond_312

    .line 9043
    :goto_2ff
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramNdpRequestType:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NdpRequestTypeHistogramBucket;

    array-length v3, v1

    if-ge v2, v3, :cond_312

    .line 9044
    aget-object v1, v1, v2

    if-eqz v1, :cond_30f

    const/16 v3, 0x32

    .line 9047
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v1

    add-int/2addr v0, v1

    :cond_30f
    add-int/lit8 v2, v2, 0x1

    goto :goto_2ff

    :cond_312
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 8

    .line 8556
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->numApps:I

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    .line 8557
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 8559
    :cond_8
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->numAppsUsingIdentityCallback:I

    if-eqz v0, :cond_10

    const/4 v1, 0x2

    .line 8560
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 8562
    :cond_10
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentAttachSessionsInApp:I

    if-eqz v0, :cond_18

    const/4 v1, 0x3

    .line 8563
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 8565
    :cond_18
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramAttachSessionStatus:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NanStatusHistogramBucket;

    const/4 v1, 0x0

    if-eqz v0, :cond_31

    array-length v0, v0

    if-lez v0, :cond_31

    move v0, v1

    .line 8566
    :goto_21
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramAttachSessionStatus:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NanStatusHistogramBucket;

    array-length v3, v2

    if-ge v0, v3, :cond_31

    .line 8567
    aget-object v2, v2, v0

    if-eqz v2, :cond_2e

    const/4 v3, 0x4

    .line 8569
    invoke-virtual {p1, v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_2e
    add-int/lit8 v0, v0, 0x1

    goto :goto_21

    .line 8573
    :cond_31
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentPublishInApp:I

    if-eqz v0, :cond_39

    const/4 v2, 0x5

    .line 8574
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 8576
    :cond_39
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentSubscribeInApp:I

    if-eqz v0, :cond_41

    const/4 v2, 0x6

    .line 8577
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 8579
    :cond_41
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentDiscoverySessionsInApp:I

    if-eqz v0, :cond_49

    const/4 v2, 0x7

    .line 8580
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 8582
    :cond_49
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentPublishInSystem:I

    if-eqz v0, :cond_52

    const/16 v2, 0x8

    .line 8583
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 8585
    :cond_52
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentSubscribeInSystem:I

    if-eqz v0, :cond_5b

    const/16 v2, 0x9

    .line 8586
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 8588
    :cond_5b
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentDiscoverySessionsInSystem:I

    if-eqz v0, :cond_64

    const/16 v2, 0xa

    .line 8589
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 8591
    :cond_64
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramPublishStatus:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NanStatusHistogramBucket;

    if-eqz v0, :cond_7d

    array-length v0, v0

    if-lez v0, :cond_7d

    move v0, v1

    .line 8592
    :goto_6c
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramPublishStatus:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NanStatusHistogramBucket;

    array-length v3, v2

    if-ge v0, v3, :cond_7d

    .line 8593
    aget-object v2, v2, v0

    if-eqz v2, :cond_7a

    const/16 v3, 0xb

    .line 8595
    invoke-virtual {p1, v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_7a
    add-int/lit8 v0, v0, 0x1

    goto :goto_6c

    .line 8599
    :cond_7d
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramSubscribeStatus:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NanStatusHistogramBucket;

    if-eqz v0, :cond_96

    array-length v0, v0

    if-lez v0, :cond_96

    move v0, v1

    .line 8600
    :goto_85
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramSubscribeStatus:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NanStatusHistogramBucket;

    array-length v3, v2

    if-ge v0, v3, :cond_96

    .line 8601
    aget-object v2, v2, v0

    if-eqz v2, :cond_93

    const/16 v3, 0xc

    .line 8603
    invoke-virtual {p1, v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_93
    add-int/lit8 v0, v0, 0x1

    goto :goto_85

    .line 8607
    :cond_96
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->numAppsWithDiscoverySessionFailureOutOfResources:I

    if-eqz v0, :cond_9f

    const/16 v2, 0xd

    .line 8608
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 8610
    :cond_9f
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramRequestNdpStatus:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NanStatusHistogramBucket;

    if-eqz v0, :cond_b8

    array-length v0, v0

    if-lez v0, :cond_b8

    move v0, v1

    .line 8611
    :goto_a7
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramRequestNdpStatus:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NanStatusHistogramBucket;

    array-length v3, v2

    if-ge v0, v3, :cond_b8

    .line 8612
    aget-object v2, v2, v0

    if-eqz v2, :cond_b5

    const/16 v3, 0xe

    .line 8614
    invoke-virtual {p1, v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_b5
    add-int/lit8 v0, v0, 0x1

    goto :goto_a7

    .line 8618
    :cond_b8
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramRequestNdpOobStatus:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NanStatusHistogramBucket;

    if-eqz v0, :cond_d1

    array-length v0, v0

    if-lez v0, :cond_d1

    move v0, v1

    .line 8619
    :goto_c0
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramRequestNdpOobStatus:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NanStatusHistogramBucket;

    array-length v3, v2

    if-ge v0, v3, :cond_d1

    .line 8620
    aget-object v2, v2, v0

    if-eqz v2, :cond_ce

    const/16 v3, 0xf

    .line 8622
    invoke-virtual {p1, v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_ce
    add-int/lit8 v0, v0, 0x1

    goto :goto_c0

    .line 8626
    :cond_d1
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentNdiInApp:I

    if-eqz v0, :cond_da

    const/16 v2, 0x13

    .line 8627
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 8629
    :cond_da
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentNdiInSystem:I

    if-eqz v0, :cond_e3

    const/16 v2, 0x14

    .line 8630
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 8632
    :cond_e3
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentNdpInApp:I

    if-eqz v0, :cond_ec

    const/16 v2, 0x15

    .line 8633
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 8635
    :cond_ec
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentNdpInSystem:I

    if-eqz v0, :cond_f5

    const/16 v2, 0x16

    .line 8636
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 8638
    :cond_f5
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentSecureNdpInApp:I

    if-eqz v0, :cond_fe

    const/16 v2, 0x17

    .line 8639
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 8641
    :cond_fe
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentSecureNdpInSystem:I

    if-eqz v0, :cond_107

    const/16 v2, 0x18

    .line 8642
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 8644
    :cond_107
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentNdpPerNdi:I

    if-eqz v0, :cond_110

    const/16 v2, 0x19

    .line 8645
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 8647
    :cond_110
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramAwareAvailableDurationMs:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    if-eqz v0, :cond_129

    array-length v0, v0

    if-lez v0, :cond_129

    move v0, v1

    .line 8648
    :goto_118
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramAwareAvailableDurationMs:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    array-length v3, v2

    if-ge v0, v3, :cond_129

    .line 8649
    aget-object v2, v2, v0

    if-eqz v2, :cond_126

    const/16 v3, 0x1a

    .line 8651
    invoke-virtual {p1, v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_126
    add-int/lit8 v0, v0, 0x1

    goto :goto_118

    .line 8655
    :cond_129
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramAwareEnabledDurationMs:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    if-eqz v0, :cond_142

    array-length v0, v0

    if-lez v0, :cond_142

    move v0, v1

    .line 8656
    :goto_131
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramAwareEnabledDurationMs:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    array-length v3, v2

    if-ge v0, v3, :cond_142

    .line 8657
    aget-object v2, v2, v0

    if-eqz v2, :cond_13f

    const/16 v3, 0x1b

    .line 8659
    invoke-virtual {p1, v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_13f
    add-int/lit8 v0, v0, 0x1

    goto :goto_131

    .line 8663
    :cond_142
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramAttachDurationMs:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    if-eqz v0, :cond_15b

    array-length v0, v0

    if-lez v0, :cond_15b

    move v0, v1

    .line 8664
    :goto_14a
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramAttachDurationMs:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    array-length v3, v2

    if-ge v0, v3, :cond_15b

    .line 8665
    aget-object v2, v2, v0

    if-eqz v2, :cond_158

    const/16 v3, 0x1c

    .line 8667
    invoke-virtual {p1, v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_158
    add-int/lit8 v0, v0, 0x1

    goto :goto_14a

    .line 8671
    :cond_15b
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramPublishSessionDurationMs:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    if-eqz v0, :cond_174

    array-length v0, v0

    if-lez v0, :cond_174

    move v0, v1

    .line 8672
    :goto_163
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramPublishSessionDurationMs:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    array-length v3, v2

    if-ge v0, v3, :cond_174

    .line 8673
    aget-object v2, v2, v0

    if-eqz v2, :cond_171

    const/16 v3, 0x1d

    .line 8675
    invoke-virtual {p1, v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_171
    add-int/lit8 v0, v0, 0x1

    goto :goto_163

    .line 8679
    :cond_174
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramSubscribeSessionDurationMs:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    if-eqz v0, :cond_18d

    array-length v0, v0

    if-lez v0, :cond_18d

    move v0, v1

    .line 8680
    :goto_17c
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramSubscribeSessionDurationMs:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    array-length v3, v2

    if-ge v0, v3, :cond_18d

    .line 8681
    aget-object v2, v2, v0

    if-eqz v2, :cond_18a

    const/16 v3, 0x1e

    .line 8683
    invoke-virtual {p1, v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_18a
    add-int/lit8 v0, v0, 0x1

    goto :goto_17c

    .line 8687
    :cond_18d
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramNdpSessionDurationMs:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    if-eqz v0, :cond_1a6

    array-length v0, v0

    if-lez v0, :cond_1a6

    move v0, v1

    .line 8688
    :goto_195
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramNdpSessionDurationMs:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    array-length v3, v2

    if-ge v0, v3, :cond_1a6

    .line 8689
    aget-object v2, v2, v0

    if-eqz v2, :cond_1a3

    const/16 v3, 0x1f

    .line 8691
    invoke-virtual {p1, v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_1a3
    add-int/lit8 v0, v0, 0x1

    goto :goto_195

    .line 8695
    :cond_1a6
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramNdpSessionDataUsageMb:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    if-eqz v0, :cond_1bf

    array-length v0, v0

    if-lez v0, :cond_1bf

    move v0, v1

    .line 8696
    :goto_1ae
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramNdpSessionDataUsageMb:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    array-length v3, v2

    if-ge v0, v3, :cond_1bf

    .line 8697
    aget-object v2, v2, v0

    if-eqz v2, :cond_1bc

    const/16 v3, 0x20

    .line 8699
    invoke-virtual {p1, v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_1bc
    add-int/lit8 v0, v0, 0x1

    goto :goto_1ae

    .line 8703
    :cond_1bf
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramNdpCreationTimeMs:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    if-eqz v0, :cond_1d8

    array-length v0, v0

    if-lez v0, :cond_1d8

    move v0, v1

    .line 8704
    :goto_1c7
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramNdpCreationTimeMs:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    array-length v3, v2

    if-ge v0, v3, :cond_1d8

    .line 8705
    aget-object v2, v2, v0

    if-eqz v2, :cond_1d5

    const/16 v3, 0x21

    .line 8707
    invoke-virtual {p1, v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_1d5
    add-int/lit8 v0, v0, 0x1

    goto :goto_1c7

    .line 8711
    :cond_1d8
    iget-wide v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->ndpCreationTimeMsMin:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-eqz v0, :cond_1e5

    const/16 v0, 0x22

    .line 8712
    invoke-virtual {p1, v0, v2, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 8714
    :cond_1e5
    iget-wide v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->ndpCreationTimeMsMax:J

    cmp-long v0, v2, v4

    if-eqz v0, :cond_1f0

    const/16 v0, 0x23

    .line 8715
    invoke-virtual {p1, v0, v2, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 8717
    :cond_1f0
    iget-wide v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->ndpCreationTimeMsSum:J

    cmp-long v0, v2, v4

    if-eqz v0, :cond_1fb

    const/16 v0, 0x24

    .line 8718
    invoke-virtual {p1, v0, v2, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 8720
    :cond_1fb
    iget-wide v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->ndpCreationTimeMsSumOfSq:J

    cmp-long v0, v2, v4

    if-eqz v0, :cond_206

    const/16 v0, 0x25

    .line 8721
    invoke-virtual {p1, v0, v2, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 8723
    :cond_206
    iget-wide v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->ndpCreationTimeMsNumSamples:J

    cmp-long v0, v2, v4

    if-eqz v0, :cond_211

    const/16 v0, 0x26

    .line 8724
    invoke-virtual {p1, v0, v2, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 8726
    :cond_211
    iget-wide v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->availableTimeMs:J

    cmp-long v0, v2, v4

    if-eqz v0, :cond_21c

    const/16 v0, 0x27

    .line 8727
    invoke-virtual {p1, v0, v2, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 8729
    :cond_21c
    iget-wide v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->enabledTimeMs:J

    cmp-long v0, v2, v4

    if-eqz v0, :cond_227

    const/16 v0, 0x28

    .line 8730
    invoke-virtual {p1, v0, v2, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 8732
    :cond_227
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentPublishWithRangingInApp:I

    if-eqz v0, :cond_230

    const/16 v2, 0x29

    .line 8733
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 8735
    :cond_230
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentSubscribeWithRangingInApp:I

    if-eqz v0, :cond_239

    const/16 v2, 0x2a

    .line 8736
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 8738
    :cond_239
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentPublishWithRangingInSystem:I

    if-eqz v0, :cond_242

    const/16 v2, 0x2b

    .line 8739
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 8741
    :cond_242
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentSubscribeWithRangingInSystem:I

    if-eqz v0, :cond_24b

    const/16 v2, 0x2c

    .line 8742
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 8744
    :cond_24b
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramSubscribeGeofenceMin:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    if-eqz v0, :cond_264

    array-length v0, v0

    if-lez v0, :cond_264

    move v0, v1

    .line 8745
    :goto_253
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramSubscribeGeofenceMin:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    array-length v3, v2

    if-ge v0, v3, :cond_264

    .line 8746
    aget-object v2, v2, v0

    if-eqz v2, :cond_261

    const/16 v3, 0x2d

    .line 8748
    invoke-virtual {p1, v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_261
    add-int/lit8 v0, v0, 0x1

    goto :goto_253

    .line 8752
    :cond_264
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramSubscribeGeofenceMax:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    if-eqz v0, :cond_27d

    array-length v0, v0

    if-lez v0, :cond_27d

    move v0, v1

    .line 8753
    :goto_26c
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramSubscribeGeofenceMax:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    array-length v3, v2

    if-ge v0, v3, :cond_27d

    .line 8754
    aget-object v2, v2, v0

    if-eqz v2, :cond_27a

    const/16 v3, 0x2e

    .line 8756
    invoke-virtual {p1, v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_27a
    add-int/lit8 v0, v0, 0x1

    goto :goto_26c

    .line 8760
    :cond_27d
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->numSubscribesWithRanging:I

    if-eqz v0, :cond_286

    const/16 v2, 0x2f

    .line 8761
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 8763
    :cond_286
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->numMatchesWithRanging:I

    if-eqz v0, :cond_28f

    const/16 v2, 0x30

    .line 8764
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 8766
    :cond_28f
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->numMatchesWithoutRangingForRangingEnabledSubscribes:I

    if-eqz v0, :cond_298

    const/16 v2, 0x31

    .line 8767
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 8769
    :cond_298
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramNdpRequestType:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NdpRequestTypeHistogramBucket;

    if-eqz v0, :cond_2b0

    array-length v0, v0

    if-lez v0, :cond_2b0

    .line 8770
    :goto_29f
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramNdpRequestType:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NdpRequestTypeHistogramBucket;

    array-length v2, v0

    if-ge v1, v2, :cond_2b0

    .line 8771
    aget-object v0, v0, v1

    if-eqz v0, :cond_2ad

    const/16 v2, 0x32

    .line 8773
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_2ad
    add-int/lit8 v1, v1, 0x1

    goto :goto_29f

    .line 8777
    :cond_2b0
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
