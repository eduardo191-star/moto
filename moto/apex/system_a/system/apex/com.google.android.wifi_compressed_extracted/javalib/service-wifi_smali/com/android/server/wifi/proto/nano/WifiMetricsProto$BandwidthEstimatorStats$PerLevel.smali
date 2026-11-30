.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLevel;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# static fields
.field private static volatile _emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLevel;


# instance fields
.field public avgBandwidthKbps:I

.field public bandwidthEstErrorPercent:I

.field public count:I

.field public l2ErrorPercent:I

.field public signalLevel:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 23708
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 23709
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLevel;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLevel;

    return-void
.end method

.method public static emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLevel;
    .registers 2

    .line 23682
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLevel;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLevel;

    if-nez v0, :cond_17

    .line 23683
    sget-object v0, Lcom/android/wifi/x/com/google/protobuf/nano/InternalNano;->LAZY_INIT_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 23685
    :try_start_7
    sget-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLevel;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLevel;

    if-nez v1, :cond_13

    const/4 v1, 0x0

    .line 23686
    new-array v1, v1, [Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLevel;

    sput-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLevel;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLevel;

    goto :goto_13

    :catchall_11
    move-exception v1

    goto :goto_15

    .line 23688
    :cond_13
    :goto_13
    monitor-exit v0

    goto :goto_17

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_11

    throw v1

    .line 23690
    :cond_17
    :goto_17
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLevel;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLevel;

    return-object v0
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLevel;
    .registers 2

    const/4 v0, 0x0

    .line 23713
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLevel;->signalLevel:I

    .line 23714
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLevel;->count:I

    .line 23715
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLevel;->avgBandwidthKbps:I

    .line 23716
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLevel;->l2ErrorPercent:I

    .line 23717
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLevel;->bandwidthEstErrorPercent:I

    const/4 v0, -0x1

    .line 23718
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 4

    .line 23745
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 23746
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLevel;->signalLevel:I

    if-eqz v1, :cond_e

    const/4 v2, 0x1

    .line 23748
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeUInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 23750
    :cond_e
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLevel;->count:I

    if-eqz v1, :cond_18

    const/4 v2, 0x2

    .line 23752
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeUInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 23754
    :cond_18
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLevel;->avgBandwidthKbps:I

    if-eqz v1, :cond_22

    const/4 v2, 0x3

    .line 23756
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeUInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 23758
    :cond_22
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLevel;->l2ErrorPercent:I

    if-eqz v1, :cond_2c

    const/4 v2, 0x4

    .line 23760
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeUInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 23762
    :cond_2c
    iget p0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLevel;->bandwidthEstErrorPercent:I

    if-eqz p0, :cond_36

    const/4 v1, 0x5

    .line 23764
    invoke-static {v1, p0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeUInt32Size(II)I

    move-result p0

    add-int/2addr v0, p0

    :cond_36
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 4

    .line 23725
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLevel;->signalLevel:I

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    .line 23726
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeUInt32(II)V

    .line 23728
    :cond_8
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLevel;->count:I

    if-eqz v0, :cond_10

    const/4 v1, 0x2

    .line 23729
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeUInt32(II)V

    .line 23731
    :cond_10
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLevel;->avgBandwidthKbps:I

    if-eqz v0, :cond_18

    const/4 v1, 0x3

    .line 23732
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeUInt32(II)V

    .line 23734
    :cond_18
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLevel;->l2ErrorPercent:I

    if-eqz v0, :cond_20

    const/4 v1, 0x4

    .line 23735
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeUInt32(II)V

    .line 23737
    :cond_20
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLevel;->bandwidthEstErrorPercent:I

    if-eqz v0, :cond_28

    const/4 v1, 0x5

    .line 23738
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeUInt32(II)V

    .line 23740
    :cond_28
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
