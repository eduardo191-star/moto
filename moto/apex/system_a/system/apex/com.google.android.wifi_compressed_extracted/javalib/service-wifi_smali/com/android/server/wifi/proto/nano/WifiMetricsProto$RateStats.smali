.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# static fields
.field private static volatile _emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;


# instance fields
.field public bitRateInKbps:I

.field public bw:I

.field public mpduLost:I

.field public nss:I

.field public preamble:I

.field public rateMcsIdx:I

.field public retries:I

.field public rxMpdu:I

.field public txMpdu:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 14782
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 14783
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;

    return-void
.end method

.method public static emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;
    .registers 2

    .line 14744
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;

    if-nez v0, :cond_17

    .line 14745
    sget-object v0, Lcom/android/wifi/x/com/google/protobuf/nano/InternalNano;->LAZY_INIT_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 14747
    :try_start_7
    sget-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;

    if-nez v1, :cond_13

    const/4 v1, 0x0

    .line 14748
    new-array v1, v1, [Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;

    sput-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;

    goto :goto_13

    :catchall_11
    move-exception v1

    goto :goto_15

    .line 14750
    :cond_13
    :goto_13
    monitor-exit v0

    goto :goto_17

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_11

    throw v1

    .line 14752
    :cond_17
    :goto_17
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;

    return-object v0
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;
    .registers 2

    const/4 v0, 0x0

    .line 14787
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;->preamble:I

    .line 14788
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;->nss:I

    .line 14789
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;->bw:I

    .line 14790
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;->rateMcsIdx:I

    .line 14791
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;->bitRateInKbps:I

    .line 14792
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;->txMpdu:I

    .line 14793
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;->rxMpdu:I

    .line 14794
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;->mpduLost:I

    .line 14795
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;->retries:I

    const/4 v0, -0x1

    .line 14796
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 4

    .line 14835
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 14836
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;->preamble:I

    if-eqz v1, :cond_e

    const/4 v2, 0x1

    .line 14838
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 14840
    :cond_e
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;->nss:I

    if-eqz v1, :cond_18

    const/4 v2, 0x2

    .line 14842
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 14844
    :cond_18
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;->bw:I

    if-eqz v1, :cond_22

    const/4 v2, 0x3

    .line 14846
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 14848
    :cond_22
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;->rateMcsIdx:I

    if-eqz v1, :cond_2c

    const/4 v2, 0x4

    .line 14850
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 14852
    :cond_2c
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;->bitRateInKbps:I

    if-eqz v1, :cond_36

    const/4 v2, 0x5

    .line 14854
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 14856
    :cond_36
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;->txMpdu:I

    if-eqz v1, :cond_40

    const/4 v2, 0x6

    .line 14858
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 14860
    :cond_40
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;->rxMpdu:I

    if-eqz v1, :cond_4a

    const/4 v2, 0x7

    .line 14862
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 14864
    :cond_4a
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;->mpduLost:I

    if-eqz v1, :cond_55

    const/16 v2, 0x8

    .line 14866
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 14868
    :cond_55
    iget p0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;->retries:I

    if-eqz p0, :cond_60

    const/16 v1, 0x9

    .line 14870
    invoke-static {v1, p0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result p0

    add-int/2addr v0, p0

    :cond_60
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 4

    .line 14803
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;->preamble:I

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    .line 14804
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 14806
    :cond_8
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;->nss:I

    if-eqz v0, :cond_10

    const/4 v1, 0x2

    .line 14807
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 14809
    :cond_10
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;->bw:I

    if-eqz v0, :cond_18

    const/4 v1, 0x3

    .line 14810
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 14812
    :cond_18
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;->rateMcsIdx:I

    if-eqz v0, :cond_20

    const/4 v1, 0x4

    .line 14813
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 14815
    :cond_20
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;->bitRateInKbps:I

    if-eqz v0, :cond_28

    const/4 v1, 0x5

    .line 14816
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 14818
    :cond_28
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;->txMpdu:I

    if-eqz v0, :cond_30

    const/4 v1, 0x6

    .line 14819
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 14821
    :cond_30
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;->rxMpdu:I

    if-eqz v0, :cond_38

    const/4 v1, 0x7

    .line 14822
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 14824
    :cond_38
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;->mpduLost:I

    if-eqz v0, :cond_41

    const/16 v1, 0x8

    .line 14825
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 14827
    :cond_41
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;->retries:I

    if-eqz v0, :cond_4a

    const/16 v1, 0x9

    .line 14828
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 14830
    :cond_4a
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
