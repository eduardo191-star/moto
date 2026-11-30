.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# static fields
.field private static volatile _emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;


# instance fields
.field public associationTimedOut:Z

.field public authFailureReason:I

.field public configInfo:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent$ConfigInfo;

.field public frameworkDisconnectReason:I

.field public interfaceName:Ljava/lang/String;

.field public interfaceRole:I

.field public isAdaptiveConnectivityEnabled:Z

.field public isCellularDataAvailable:Z

.field public lastFreq:I

.field public lastLinkSpeed:I

.field public lastPredictionHorizonSec:I

.field public lastRssi:I

.field public lastScore:I

.field public lastWifiUsabilityScore:I

.field public linkProbeFailureReason:I

.field public linkProbeSuccessElapsedTimeMs:I

.field public linkProbeWasSuccess:Z

.field public localGen:Z

.field public mobileRxBytes:J

.field public mobileTxBytes:J

.field public reason:I

.field public screenOn:Z

.field public startTimeMillis:J

.field public status:I

.field public supplicantStateChangesBitmask:I

.field public totalRxBytes:J

.field public totalTxBytes:J

.field public type:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 7503
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 7504
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;

    return-void
.end method

.method public static emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;
    .registers 2

    .line 7408
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;

    if-nez v0, :cond_17

    .line 7409
    sget-object v0, Lcom/android/wifi/x/com/google/protobuf/nano/InternalNano;->LAZY_INIT_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 7411
    :try_start_7
    sget-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;

    if-nez v1, :cond_13

    const/4 v1, 0x0

    .line 7412
    new-array v1, v1, [Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;

    sput-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;

    goto :goto_13

    :catchall_11
    move-exception v1

    goto :goto_15

    .line 7414
    :cond_13
    :goto_13
    monitor-exit v0

    goto :goto_17

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_11

    throw v1

    .line 7416
    :cond_17
    :goto_17
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;

    return-object v0
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;
    .registers 5

    const/4 v0, 0x0

    .line 7508
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->type:I

    const/4 v1, -0x1

    .line 7509
    iput v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->reason:I

    .line 7510
    iput v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->status:I

    .line 7511
    iput-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->localGen:Z

    const/4 v2, 0x0

    .line 7512
    iput-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->configInfo:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent$ConfigInfo;

    const/16 v2, -0x7f

    .line 7513
    iput v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->lastRssi:I

    .line 7514
    iput v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->lastLinkSpeed:I

    .line 7515
    iput v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->lastFreq:I

    .line 7516
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->supplicantStateChangesBitmask:I

    const-wide/16 v2, 0x0

    .line 7517
    iput-wide v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->startTimeMillis:J

    .line 7518
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->frameworkDisconnectReason:I

    .line 7519
    iput-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->associationTimedOut:Z

    .line 7520
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->authFailureReason:I

    .line 7521
    iput v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->lastScore:I

    .line 7522
    iput v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->lastWifiUsabilityScore:I

    .line 7523
    iput v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->lastPredictionHorizonSec:I

    .line 7524
    iput-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->linkProbeWasSuccess:Z

    .line 7525
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->linkProbeSuccessElapsedTimeMs:I

    .line 7526
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->linkProbeFailureReason:I

    const-wide/16 v2, -0x1

    .line 7527
    iput-wide v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->mobileTxBytes:J

    .line 7528
    iput-wide v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->mobileRxBytes:J

    .line 7529
    iput-wide v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->totalTxBytes:J

    .line 7530
    iput-wide v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->totalRxBytes:J

    .line 7531
    iput-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->screenOn:Z

    .line 7532
    iput-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->isCellularDataAvailable:Z

    .line 7533
    iput-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->isAdaptiveConnectivityEnabled:Z

    .line 7534
    const-string v2, ""

    iput-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->interfaceName:Ljava/lang/String;

    .line 7535
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->interfaceRole:I

    .line 7536
    iput v1, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 8

    .line 7632
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 7633
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->type:I

    if-eqz v1, :cond_e

    const/4 v2, 0x1

    .line 7635
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 7637
    :cond_e
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->reason:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_19

    const/4 v3, 0x2

    .line 7639
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 7641
    :cond_19
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->status:I

    if-eq v1, v2, :cond_23

    const/4 v3, 0x3

    .line 7643
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 7645
    :cond_23
    iget-boolean v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->localGen:Z

    if-eqz v1, :cond_2d

    const/4 v3, 0x4

    .line 7647
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeBoolSize(IZ)I

    move-result v1

    add-int/2addr v0, v1

    .line 7649
    :cond_2d
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->configInfo:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent$ConfigInfo;

    if-eqz v1, :cond_37

    const/4 v3, 0x5

    .line 7651
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v1

    add-int/2addr v0, v1

    .line 7653
    :cond_37
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->lastRssi:I

    const/16 v3, -0x7f

    if-eq v1, v3, :cond_43

    const/4 v3, 0x6

    .line 7655
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 7657
    :cond_43
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->lastLinkSpeed:I

    if-eq v1, v2, :cond_4d

    const/4 v3, 0x7

    .line 7659
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 7661
    :cond_4d
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->lastFreq:I

    if-eq v1, v2, :cond_58

    const/16 v3, 0x8

    .line 7663
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 7665
    :cond_58
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->supplicantStateChangesBitmask:I

    if-eqz v1, :cond_63

    const/16 v3, 0x9

    .line 7667
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeUInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 7669
    :cond_63
    iget-wide v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->startTimeMillis:J

    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    if-eqz v1, :cond_72

    const/16 v1, 0xa

    .line 7671
    invoke-static {v1, v3, v4}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 7673
    :cond_72
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->frameworkDisconnectReason:I

    if-eqz v1, :cond_7d

    const/16 v3, 0xb

    .line 7675
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 7677
    :cond_7d
    iget-boolean v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->associationTimedOut:Z

    if-eqz v1, :cond_88

    const/16 v3, 0xc

    .line 7679
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeBoolSize(IZ)I

    move-result v1

    add-int/2addr v0, v1

    .line 7681
    :cond_88
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->authFailureReason:I

    if-eqz v1, :cond_93

    const/16 v3, 0xd

    .line 7683
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 7685
    :cond_93
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->lastScore:I

    if-eq v1, v2, :cond_9e

    const/16 v3, 0xe

    .line 7687
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 7689
    :cond_9e
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->lastWifiUsabilityScore:I

    if-eq v1, v2, :cond_a9

    const/16 v3, 0xf

    .line 7691
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 7693
    :cond_a9
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->lastPredictionHorizonSec:I

    if-eq v1, v2, :cond_b4

    const/16 v2, 0x10

    .line 7695
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 7697
    :cond_b4
    iget-boolean v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->linkProbeWasSuccess:Z

    if-eqz v1, :cond_bf

    const/16 v2, 0x11

    .line 7699
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeBoolSize(IZ)I

    move-result v1

    add-int/2addr v0, v1

    .line 7701
    :cond_bf
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->linkProbeSuccessElapsedTimeMs:I

    if-eqz v1, :cond_ca

    const/16 v2, 0x12

    .line 7703
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 7705
    :cond_ca
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->linkProbeFailureReason:I

    if-eqz v1, :cond_d5

    const/16 v2, 0x13

    .line 7707
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 7709
    :cond_d5
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->mobileTxBytes:J

    const-wide/16 v3, -0x1

    cmp-long v5, v1, v3

    if-eqz v5, :cond_e4

    const/16 v5, 0x14

    .line 7711
    invoke-static {v5, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 7713
    :cond_e4
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->mobileRxBytes:J

    cmp-long v5, v1, v3

    if-eqz v5, :cond_f1

    const/16 v5, 0x15

    .line 7715
    invoke-static {v5, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 7717
    :cond_f1
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->totalTxBytes:J

    cmp-long v5, v1, v3

    if-eqz v5, :cond_fe

    const/16 v5, 0x16

    .line 7719
    invoke-static {v5, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 7721
    :cond_fe
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->totalRxBytes:J

    cmp-long v3, v1, v3

    if-eqz v3, :cond_10b

    const/16 v3, 0x17

    .line 7723
    invoke-static {v3, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 7725
    :cond_10b
    iget-boolean v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->screenOn:Z

    if-eqz v1, :cond_116

    const/16 v2, 0x18

    .line 7727
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeBoolSize(IZ)I

    move-result v1

    add-int/2addr v0, v1

    .line 7729
    :cond_116
    iget-boolean v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->isCellularDataAvailable:Z

    if-eqz v1, :cond_121

    const/16 v2, 0x19

    .line 7731
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeBoolSize(IZ)I

    move-result v1

    add-int/2addr v0, v1

    .line 7733
    :cond_121
    iget-boolean v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->isAdaptiveConnectivityEnabled:Z

    if-eqz v1, :cond_12c

    const/16 v2, 0x1a

    .line 7735
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeBoolSize(IZ)I

    move-result v1

    add-int/2addr v0, v1

    .line 7737
    :cond_12c
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->interfaceName:Ljava/lang/String;

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_13f

    const/16 v1, 0x1b

    .line 7738
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->interfaceName:Ljava/lang/String;

    .line 7739
    invoke-static {v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeStringSize(ILjava/lang/String;)I

    move-result v1

    add-int/2addr v0, v1

    .line 7741
    :cond_13f
    iget p0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->interfaceRole:I

    if-eqz p0, :cond_14a

    const/16 v1, 0x1c

    .line 7743
    invoke-static {v1, p0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result p0

    add-int/2addr v0, p0

    :cond_14a
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 8

    .line 7543
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->type:I

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    .line 7544
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 7546
    :cond_8
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->reason:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_11

    const/4 v2, 0x2

    .line 7547
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 7549
    :cond_11
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->status:I

    if-eq v0, v1, :cond_19

    const/4 v2, 0x3

    .line 7550
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 7552
    :cond_19
    iget-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->localGen:Z

    if-eqz v0, :cond_21

    const/4 v2, 0x4

    .line 7553
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeBool(IZ)V

    .line 7555
    :cond_21
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->configInfo:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent$ConfigInfo;

    if-eqz v0, :cond_29

    const/4 v2, 0x5

    .line 7556
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    .line 7558
    :cond_29
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->lastRssi:I

    const/16 v2, -0x7f

    if-eq v0, v2, :cond_33

    const/4 v2, 0x6

    .line 7559
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 7561
    :cond_33
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->lastLinkSpeed:I

    if-eq v0, v1, :cond_3b

    const/4 v2, 0x7

    .line 7562
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 7564
    :cond_3b
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->lastFreq:I

    if-eq v0, v1, :cond_44

    const/16 v2, 0x8

    .line 7565
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 7567
    :cond_44
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->supplicantStateChangesBitmask:I

    if-eqz v0, :cond_4d

    const/16 v2, 0x9

    .line 7568
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeUInt32(II)V

    .line 7570
    :cond_4d
    iget-wide v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->startTimeMillis:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-eqz v0, :cond_5a

    const/16 v0, 0xa

    .line 7571
    invoke-virtual {p1, v0, v2, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 7573
    :cond_5a
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->frameworkDisconnectReason:I

    if-eqz v0, :cond_63

    const/16 v2, 0xb

    .line 7574
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 7576
    :cond_63
    iget-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->associationTimedOut:Z

    if-eqz v0, :cond_6c

    const/16 v2, 0xc

    .line 7577
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeBool(IZ)V

    .line 7579
    :cond_6c
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->authFailureReason:I

    if-eqz v0, :cond_75

    const/16 v2, 0xd

    .line 7580
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 7582
    :cond_75
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->lastScore:I

    if-eq v0, v1, :cond_7e

    const/16 v2, 0xe

    .line 7583
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 7585
    :cond_7e
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->lastWifiUsabilityScore:I

    if-eq v0, v1, :cond_87

    const/16 v2, 0xf

    .line 7586
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 7588
    :cond_87
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->lastPredictionHorizonSec:I

    if-eq v0, v1, :cond_90

    const/16 v1, 0x10

    .line 7589
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 7591
    :cond_90
    iget-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->linkProbeWasSuccess:Z

    if-eqz v0, :cond_99

    const/16 v1, 0x11

    .line 7592
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeBool(IZ)V

    .line 7594
    :cond_99
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->linkProbeSuccessElapsedTimeMs:I

    if-eqz v0, :cond_a2

    const/16 v1, 0x12

    .line 7595
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 7597
    :cond_a2
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->linkProbeFailureReason:I

    if-eqz v0, :cond_ab

    const/16 v1, 0x13

    .line 7598
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 7600
    :cond_ab
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->mobileTxBytes:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-eqz v4, :cond_b8

    const/16 v4, 0x14

    .line 7601
    invoke-virtual {p1, v4, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 7603
    :cond_b8
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->mobileRxBytes:J

    cmp-long v4, v0, v2

    if-eqz v4, :cond_c3

    const/16 v4, 0x15

    .line 7604
    invoke-virtual {p1, v4, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 7606
    :cond_c3
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->totalTxBytes:J

    cmp-long v4, v0, v2

    if-eqz v4, :cond_ce

    const/16 v4, 0x16

    .line 7607
    invoke-virtual {p1, v4, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 7609
    :cond_ce
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->totalRxBytes:J

    cmp-long v2, v0, v2

    if-eqz v2, :cond_d9

    const/16 v2, 0x17

    .line 7610
    invoke-virtual {p1, v2, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 7612
    :cond_d9
    iget-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->screenOn:Z

    if-eqz v0, :cond_e2

    const/16 v1, 0x18

    .line 7613
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeBool(IZ)V

    .line 7615
    :cond_e2
    iget-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->isCellularDataAvailable:Z

    if-eqz v0, :cond_eb

    const/16 v1, 0x19

    .line 7616
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeBool(IZ)V

    .line 7618
    :cond_eb
    iget-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->isAdaptiveConnectivityEnabled:Z

    if-eqz v0, :cond_f4

    const/16 v1, 0x1a

    .line 7619
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeBool(IZ)V

    .line 7621
    :cond_f4
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->interfaceName:Ljava/lang/String;

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_105

    const/16 v0, 0x1b

    .line 7622
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->interfaceName:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeString(ILjava/lang/String;)V

    .line 7624
    :cond_105
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;->interfaceRole:I

    if-eqz v0, :cond_10e

    const/16 v1, 0x1c

    .line 7625
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 7627
    :cond_10e
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
