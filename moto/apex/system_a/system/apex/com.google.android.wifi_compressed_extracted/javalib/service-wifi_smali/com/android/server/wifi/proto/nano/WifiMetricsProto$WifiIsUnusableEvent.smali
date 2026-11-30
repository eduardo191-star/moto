.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# static fields
.field private static volatile _emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;


# instance fields
.field public firmwareAlertCode:I

.field public lastLinkLayerStatsUpdateTime:J

.field public lastPredictionHorizonSec:I

.field public lastScore:I

.field public lastWifiUsabilityScore:I

.field public mobileRxBytes:J

.field public mobileTxBytes:J

.field public packetUpdateTimeDelta:J

.field public rxSuccessDelta:J

.field public screenOn:Z

.field public startTimeMillis:J

.field public totalRxBytes:J

.field public totalTxBytes:J

.field public txBadDelta:J

.field public txRetriesDelta:J

.field public txSuccessDelta:J

.field public type:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 12523
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 12524
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;

    return-void
.end method

.method public static emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;
    .registers 2

    .line 12461
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;

    if-nez v0, :cond_17

    .line 12462
    sget-object v0, Lcom/android/wifi/x/com/google/protobuf/nano/InternalNano;->LAZY_INIT_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 12464
    :try_start_7
    sget-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;

    if-nez v1, :cond_13

    const/4 v1, 0x0

    .line 12465
    new-array v1, v1, [Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;

    sput-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;

    goto :goto_13

    :catchall_11
    move-exception v1

    goto :goto_15

    .line 12467
    :cond_13
    :goto_13
    monitor-exit v0

    goto :goto_17

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_11

    throw v1

    .line 12469
    :cond_17
    :goto_17
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;

    return-object v0
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;
    .registers 5

    const/4 v0, 0x0

    .line 12528
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->type:I

    const-wide/16 v1, 0x0

    .line 12529
    iput-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->startTimeMillis:J

    const/4 v3, -0x1

    .line 12530
    iput v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->lastScore:I

    .line 12531
    iput-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->txSuccessDelta:J

    .line 12532
    iput-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->txRetriesDelta:J

    .line 12533
    iput-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->txBadDelta:J

    .line 12534
    iput-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->rxSuccessDelta:J

    .line 12535
    iput-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->packetUpdateTimeDelta:J

    .line 12536
    iput-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->lastLinkLayerStatsUpdateTime:J

    .line 12537
    iput v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->firmwareAlertCode:I

    .line 12538
    iput v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->lastWifiUsabilityScore:I

    .line 12539
    iput v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->lastPredictionHorizonSec:I

    .line 12540
    iput-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->screenOn:Z

    const-wide/16 v0, -0x1

    .line 12541
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->mobileTxBytes:J

    .line 12542
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->mobileRxBytes:J

    .line 12543
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->totalTxBytes:J

    .line 12544
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->totalRxBytes:J

    .line 12545
    iput v3, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 8

    .line 12608
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 12609
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->type:I

    if-eqz v1, :cond_e

    const/4 v2, 0x1

    .line 12611
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 12613
    :cond_e
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->startTimeMillis:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_1c

    const/4 v5, 0x2

    .line 12615
    invoke-static {v5, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 12617
    :cond_1c
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->lastScore:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_27

    const/4 v5, 0x3

    .line 12619
    invoke-static {v5, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 12621
    :cond_27
    iget-wide v5, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->txSuccessDelta:J

    cmp-long v1, v5, v3

    if-eqz v1, :cond_33

    const/4 v1, 0x4

    .line 12623
    invoke-static {v1, v5, v6}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 12625
    :cond_33
    iget-wide v5, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->txRetriesDelta:J

    cmp-long v1, v5, v3

    if-eqz v1, :cond_3f

    const/4 v1, 0x5

    .line 12627
    invoke-static {v1, v5, v6}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 12629
    :cond_3f
    iget-wide v5, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->txBadDelta:J

    cmp-long v1, v5, v3

    if-eqz v1, :cond_4b

    const/4 v1, 0x6

    .line 12631
    invoke-static {v1, v5, v6}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 12633
    :cond_4b
    iget-wide v5, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->rxSuccessDelta:J

    cmp-long v1, v5, v3

    if-eqz v1, :cond_57

    const/4 v1, 0x7

    .line 12635
    invoke-static {v1, v5, v6}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 12637
    :cond_57
    iget-wide v5, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->packetUpdateTimeDelta:J

    cmp-long v1, v5, v3

    if-eqz v1, :cond_64

    const/16 v1, 0x8

    .line 12639
    invoke-static {v1, v5, v6}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 12641
    :cond_64
    iget-wide v5, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->lastLinkLayerStatsUpdateTime:J

    cmp-long v1, v5, v3

    if-eqz v1, :cond_71

    const/16 v1, 0x9

    .line 12643
    invoke-static {v1, v5, v6}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 12645
    :cond_71
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->firmwareAlertCode:I

    if-eq v1, v2, :cond_7c

    const/16 v3, 0xa

    .line 12647
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 12649
    :cond_7c
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->lastWifiUsabilityScore:I

    if-eq v1, v2, :cond_87

    const/16 v3, 0xb

    .line 12651
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 12653
    :cond_87
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->lastPredictionHorizonSec:I

    if-eq v1, v2, :cond_92

    const/16 v2, 0xc

    .line 12655
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 12657
    :cond_92
    iget-boolean v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->screenOn:Z

    if-eqz v1, :cond_9d

    const/16 v2, 0xd

    .line 12659
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeBoolSize(IZ)I

    move-result v1

    add-int/2addr v0, v1

    .line 12661
    :cond_9d
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->mobileTxBytes:J

    const-wide/16 v3, -0x1

    cmp-long v5, v1, v3

    if-eqz v5, :cond_ac

    const/16 v5, 0xe

    .line 12663
    invoke-static {v5, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 12665
    :cond_ac
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->mobileRxBytes:J

    cmp-long v5, v1, v3

    if-eqz v5, :cond_b9

    const/16 v5, 0xf

    .line 12667
    invoke-static {v5, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 12669
    :cond_b9
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->totalTxBytes:J

    cmp-long v5, v1, v3

    if-eqz v5, :cond_c6

    const/16 v5, 0x10

    .line 12671
    invoke-static {v5, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 12673
    :cond_c6
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->totalRxBytes:J

    cmp-long p0, v1, v3

    if-eqz p0, :cond_d3

    const/16 p0, 0x11

    .line 12675
    invoke-static {p0, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result p0

    add-int/2addr v0, p0

    :cond_d3
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 8

    .line 12552
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->type:I

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    .line 12553
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 12555
    :cond_8
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->startTimeMillis:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_14

    const/4 v4, 0x2

    .line 12556
    invoke-virtual {p1, v4, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 12558
    :cond_14
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->lastScore:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1d

    const/4 v4, 0x3

    .line 12559
    invoke-virtual {p1, v4, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 12561
    :cond_1d
    iget-wide v4, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->txSuccessDelta:J

    cmp-long v0, v4, v2

    if-eqz v0, :cond_27

    const/4 v0, 0x4

    .line 12562
    invoke-virtual {p1, v0, v4, v5}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 12564
    :cond_27
    iget-wide v4, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->txRetriesDelta:J

    cmp-long v0, v4, v2

    if-eqz v0, :cond_31

    const/4 v0, 0x5

    .line 12565
    invoke-virtual {p1, v0, v4, v5}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 12567
    :cond_31
    iget-wide v4, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->txBadDelta:J

    cmp-long v0, v4, v2

    if-eqz v0, :cond_3b

    const/4 v0, 0x6

    .line 12568
    invoke-virtual {p1, v0, v4, v5}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 12570
    :cond_3b
    iget-wide v4, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->rxSuccessDelta:J

    cmp-long v0, v4, v2

    if-eqz v0, :cond_45

    const/4 v0, 0x7

    .line 12571
    invoke-virtual {p1, v0, v4, v5}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 12573
    :cond_45
    iget-wide v4, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->packetUpdateTimeDelta:J

    cmp-long v0, v4, v2

    if-eqz v0, :cond_50

    const/16 v0, 0x8

    .line 12574
    invoke-virtual {p1, v0, v4, v5}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 12576
    :cond_50
    iget-wide v4, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->lastLinkLayerStatsUpdateTime:J

    cmp-long v0, v4, v2

    if-eqz v0, :cond_5b

    const/16 v0, 0x9

    .line 12577
    invoke-virtual {p1, v0, v4, v5}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 12579
    :cond_5b
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->firmwareAlertCode:I

    if-eq v0, v1, :cond_64

    const/16 v2, 0xa

    .line 12580
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 12582
    :cond_64
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->lastWifiUsabilityScore:I

    if-eq v0, v1, :cond_6d

    const/16 v2, 0xb

    .line 12583
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 12585
    :cond_6d
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->lastPredictionHorizonSec:I

    if-eq v0, v1, :cond_76

    const/16 v1, 0xc

    .line 12586
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 12588
    :cond_76
    iget-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->screenOn:Z

    if-eqz v0, :cond_7f

    const/16 v1, 0xd

    .line 12589
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeBool(IZ)V

    .line 12591
    :cond_7f
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->mobileTxBytes:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-eqz v4, :cond_8c

    const/16 v4, 0xe

    .line 12592
    invoke-virtual {p1, v4, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 12594
    :cond_8c
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->mobileRxBytes:J

    cmp-long v4, v0, v2

    if-eqz v4, :cond_97

    const/16 v4, 0xf

    .line 12595
    invoke-virtual {p1, v4, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 12597
    :cond_97
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->totalTxBytes:J

    cmp-long v4, v0, v2

    if-eqz v4, :cond_a2

    const/16 v4, 0x10

    .line 12598
    invoke-virtual {p1, v4, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 12600
    :cond_a2
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->totalRxBytes:J

    cmp-long v2, v0, v2

    if-eqz v2, :cond_ad

    const/16 v2, 0x11

    .line 12601
    invoke-virtual {p1, v2, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 12603
    :cond_ad
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
