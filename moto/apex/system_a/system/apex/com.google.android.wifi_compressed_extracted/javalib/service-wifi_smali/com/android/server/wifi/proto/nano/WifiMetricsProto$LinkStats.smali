.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# static fields
.field private static volatile _emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;


# instance fields
.field public beaconRx:I

.field public ccaBusyTimeInMs:J

.field public centerFreqFirstSeg:I

.field public centerFreqSecondSeg:I

.field public channelWidth:I

.field public contentionTimeStats:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ContentionTimeStats;

.field public frequencyMhz:I

.field public linkId:I

.field public onTimeInMs:J

.field public packetStats:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PacketStats;

.field public peerInfo:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PeerInfo;

.field public radioId:I

.field public rssi:I

.field public rssiMgmt:I

.field public rxLinkspeed:I

.field public scanResultWithSameFreq:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ScanResultWithSameFreq;

.field public state:I

.field public timeSliceDutyCycleInPercent:I

.field public txLinkspeed:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 15343
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 15344
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;

    return-void
.end method

.method public static emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;
    .registers 2

    .line 15275
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;

    if-nez v0, :cond_17

    .line 15276
    sget-object v0, Lcom/android/wifi/x/com/google/protobuf/nano/InternalNano;->LAZY_INIT_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 15278
    :try_start_7
    sget-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;

    if-nez v1, :cond_13

    const/4 v1, 0x0

    .line 15279
    new-array v1, v1, [Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;

    sput-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;

    goto :goto_13

    :catchall_11
    move-exception v1

    goto :goto_15

    .line 15281
    :cond_13
    :goto_13
    monitor-exit v0

    goto :goto_17

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_11

    throw v1

    .line 15283
    :cond_17
    :goto_17
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;

    return-object v0
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;
    .registers 4

    const/4 v0, 0x0

    .line 15348
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->linkId:I

    .line 15349
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->state:I

    .line 15350
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->radioId:I

    .line 15351
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->frequencyMhz:I

    .line 15352
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->beaconRx:I

    .line 15353
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->rssiMgmt:I

    .line 15354
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->timeSliceDutyCycleInPercent:I

    .line 15355
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->rssi:I

    .line 15356
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->channelWidth:I

    .line 15357
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->centerFreqFirstSeg:I

    .line 15358
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->centerFreqSecondSeg:I

    const-wide/16 v1, 0x0

    .line 15359
    iput-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->onTimeInMs:J

    .line 15360
    iput-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->ccaBusyTimeInMs:J

    .line 15361
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ContentionTimeStats;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ContentionTimeStats;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->contentionTimeStats:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ContentionTimeStats;

    .line 15362
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PacketStats;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PacketStats;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->packetStats:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PacketStats;

    .line 15363
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PeerInfo;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PeerInfo;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->peerInfo:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PeerInfo;

    .line 15364
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ScanResultWithSameFreq;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ScanResultWithSameFreq;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->scanResultWithSameFreq:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ScanResultWithSameFreq;

    .line 15365
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->txLinkspeed:I

    .line 15366
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->rxLinkspeed:I

    const/4 v0, -0x1

    .line 15367
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 7

    .line 15456
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 15457
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->linkId:I

    if-eqz v1, :cond_e

    const/4 v2, 0x1

    .line 15459
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 15461
    :cond_e
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->state:I

    if-eqz v1, :cond_18

    const/4 v2, 0x2

    .line 15463
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 15465
    :cond_18
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->radioId:I

    if-eqz v1, :cond_22

    const/4 v2, 0x3

    .line 15467
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 15469
    :cond_22
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->frequencyMhz:I

    if-eqz v1, :cond_2c

    const/4 v2, 0x4

    .line 15471
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 15473
    :cond_2c
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->beaconRx:I

    if-eqz v1, :cond_36

    const/4 v2, 0x5

    .line 15475
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 15477
    :cond_36
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->rssiMgmt:I

    if-eqz v1, :cond_40

    const/4 v2, 0x6

    .line 15479
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 15481
    :cond_40
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->timeSliceDutyCycleInPercent:I

    if-eqz v1, :cond_4a

    const/4 v2, 0x7

    .line 15483
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 15485
    :cond_4a
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->rssi:I

    if-eqz v1, :cond_55

    const/16 v2, 0x8

    .line 15487
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 15489
    :cond_55
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->channelWidth:I

    if-eqz v1, :cond_60

    const/16 v2, 0x9

    .line 15491
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 15493
    :cond_60
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->centerFreqFirstSeg:I

    if-eqz v1, :cond_6b

    const/16 v2, 0xa

    .line 15495
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 15497
    :cond_6b
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->centerFreqSecondSeg:I

    if-eqz v1, :cond_76

    const/16 v2, 0xb

    .line 15499
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 15501
    :cond_76
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->onTimeInMs:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_85

    const/16 v5, 0xc

    .line 15503
    invoke-static {v5, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 15505
    :cond_85
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->ccaBusyTimeInMs:J

    cmp-long v3, v1, v3

    if-eqz v3, :cond_92

    const/16 v3, 0xd

    .line 15507
    invoke-static {v3, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 15509
    :cond_92
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->contentionTimeStats:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ContentionTimeStats;

    const/4 v2, 0x0

    if-eqz v1, :cond_ae

    array-length v1, v1

    if-lez v1, :cond_ae

    move v1, v2

    .line 15510
    :goto_9b
    iget-object v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->contentionTimeStats:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ContentionTimeStats;

    array-length v4, v3

    if-ge v1, v4, :cond_ae

    .line 15511
    aget-object v3, v3, v1

    if-eqz v3, :cond_ab

    const/16 v4, 0xe

    .line 15514
    invoke-static {v4, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v3

    add-int/2addr v0, v3

    :cond_ab
    add-int/lit8 v1, v1, 0x1

    goto :goto_9b

    .line 15518
    :cond_ae
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->packetStats:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PacketStats;

    if-eqz v1, :cond_c9

    array-length v1, v1

    if-lez v1, :cond_c9

    move v1, v2

    .line 15519
    :goto_b6
    iget-object v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->packetStats:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PacketStats;

    array-length v4, v3

    if-ge v1, v4, :cond_c9

    .line 15520
    aget-object v3, v3, v1

    if-eqz v3, :cond_c6

    const/16 v4, 0xf

    .line 15523
    invoke-static {v4, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v3

    add-int/2addr v0, v3

    :cond_c6
    add-int/lit8 v1, v1, 0x1

    goto :goto_b6

    .line 15527
    :cond_c9
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->peerInfo:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PeerInfo;

    if-eqz v1, :cond_e4

    array-length v1, v1

    if-lez v1, :cond_e4

    move v1, v2

    .line 15528
    :goto_d1
    iget-object v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->peerInfo:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PeerInfo;

    array-length v4, v3

    if-ge v1, v4, :cond_e4

    .line 15529
    aget-object v3, v3, v1

    if-eqz v3, :cond_e1

    const/16 v4, 0x10

    .line 15532
    invoke-static {v4, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v3

    add-int/2addr v0, v3

    :cond_e1
    add-int/lit8 v1, v1, 0x1

    goto :goto_d1

    .line 15536
    :cond_e4
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->scanResultWithSameFreq:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ScanResultWithSameFreq;

    if-eqz v1, :cond_fe

    array-length v1, v1

    if-lez v1, :cond_fe

    .line 15537
    :goto_eb
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->scanResultWithSameFreq:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ScanResultWithSameFreq;

    array-length v3, v1

    if-ge v2, v3, :cond_fe

    .line 15538
    aget-object v1, v1, v2

    if-eqz v1, :cond_fb

    const/16 v3, 0x11

    .line 15541
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v1

    add-int/2addr v0, v1

    :cond_fb
    add-int/lit8 v2, v2, 0x1

    goto :goto_eb

    .line 15545
    :cond_fe
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->txLinkspeed:I

    if-eqz v1, :cond_109

    const/16 v2, 0x12

    .line 15547
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 15549
    :cond_109
    iget p0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->rxLinkspeed:I

    if-eqz p0, :cond_114

    const/16 v1, 0x13

    .line 15551
    invoke-static {v1, p0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result p0

    add-int/2addr v0, p0

    :cond_114
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 7

    .line 15374
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->linkId:I

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    .line 15375
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 15377
    :cond_8
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->state:I

    if-eqz v0, :cond_10

    const/4 v1, 0x2

    .line 15378
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 15380
    :cond_10
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->radioId:I

    if-eqz v0, :cond_18

    const/4 v1, 0x3

    .line 15381
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 15383
    :cond_18
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->frequencyMhz:I

    if-eqz v0, :cond_20

    const/4 v1, 0x4

    .line 15384
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 15386
    :cond_20
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->beaconRx:I

    if-eqz v0, :cond_28

    const/4 v1, 0x5

    .line 15387
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 15389
    :cond_28
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->rssiMgmt:I

    if-eqz v0, :cond_30

    const/4 v1, 0x6

    .line 15390
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 15392
    :cond_30
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->timeSliceDutyCycleInPercent:I

    if-eqz v0, :cond_38

    const/4 v1, 0x7

    .line 15393
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 15395
    :cond_38
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->rssi:I

    if-eqz v0, :cond_41

    const/16 v1, 0x8

    .line 15396
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 15398
    :cond_41
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->channelWidth:I

    if-eqz v0, :cond_4a

    const/16 v1, 0x9

    .line 15399
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 15401
    :cond_4a
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->centerFreqFirstSeg:I

    if-eqz v0, :cond_53

    const/16 v1, 0xa

    .line 15402
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 15404
    :cond_53
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->centerFreqSecondSeg:I

    if-eqz v0, :cond_5c

    const/16 v1, 0xb

    .line 15405
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 15407
    :cond_5c
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->onTimeInMs:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_69

    const/16 v4, 0xc

    .line 15408
    invoke-virtual {p1, v4, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 15410
    :cond_69
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->ccaBusyTimeInMs:J

    cmp-long v2, v0, v2

    if-eqz v2, :cond_74

    const/16 v2, 0xd

    .line 15411
    invoke-virtual {p1, v2, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 15413
    :cond_74
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->contentionTimeStats:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ContentionTimeStats;

    const/4 v1, 0x0

    if-eqz v0, :cond_8e

    array-length v0, v0

    if-lez v0, :cond_8e

    move v0, v1

    .line 15414
    :goto_7d
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->contentionTimeStats:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ContentionTimeStats;

    array-length v3, v2

    if-ge v0, v3, :cond_8e

    .line 15415
    aget-object v2, v2, v0

    if-eqz v2, :cond_8b

    const/16 v3, 0xe

    .line 15417
    invoke-virtual {p1, v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_8b
    add-int/lit8 v0, v0, 0x1

    goto :goto_7d

    .line 15421
    :cond_8e
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->packetStats:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PacketStats;

    if-eqz v0, :cond_a7

    array-length v0, v0

    if-lez v0, :cond_a7

    move v0, v1

    .line 15422
    :goto_96
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->packetStats:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PacketStats;

    array-length v3, v2

    if-ge v0, v3, :cond_a7

    .line 15423
    aget-object v2, v2, v0

    if-eqz v2, :cond_a4

    const/16 v3, 0xf

    .line 15425
    invoke-virtual {p1, v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_a4
    add-int/lit8 v0, v0, 0x1

    goto :goto_96

    .line 15429
    :cond_a7
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->peerInfo:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PeerInfo;

    if-eqz v0, :cond_c0

    array-length v0, v0

    if-lez v0, :cond_c0

    move v0, v1

    .line 15430
    :goto_af
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->peerInfo:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PeerInfo;

    array-length v3, v2

    if-ge v0, v3, :cond_c0

    .line 15431
    aget-object v2, v2, v0

    if-eqz v2, :cond_bd

    const/16 v3, 0x10

    .line 15433
    invoke-virtual {p1, v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_bd
    add-int/lit8 v0, v0, 0x1

    goto :goto_af

    .line 15437
    :cond_c0
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->scanResultWithSameFreq:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ScanResultWithSameFreq;

    if-eqz v0, :cond_d8

    array-length v0, v0

    if-lez v0, :cond_d8

    .line 15438
    :goto_c7
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->scanResultWithSameFreq:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ScanResultWithSameFreq;

    array-length v2, v0

    if-ge v1, v2, :cond_d8

    .line 15439
    aget-object v0, v0, v1

    if-eqz v0, :cond_d5

    const/16 v2, 0x11

    .line 15441
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_d5
    add-int/lit8 v1, v1, 0x1

    goto :goto_c7

    .line 15445
    :cond_d8
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->txLinkspeed:I

    if-eqz v0, :cond_e1

    const/16 v1, 0x12

    .line 15446
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 15448
    :cond_e1
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkStats;->rxLinkspeed:I

    if-eqz v0, :cond_ea

    const/16 v1, 0x13

    .line 15449
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 15451
    :cond_ea
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
