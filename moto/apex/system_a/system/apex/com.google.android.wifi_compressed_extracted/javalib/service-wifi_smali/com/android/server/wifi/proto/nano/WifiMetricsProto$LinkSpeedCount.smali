.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkSpeedCount;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# static fields
.field private static volatile _emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkSpeedCount;


# instance fields
.field public count:I

.field public linkSpeedMbps:I

.field public rssiSumDbm:I

.field public rssiSumOfSquaresDbmSq:J


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 6753
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 6754
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkSpeedCount;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkSpeedCount;

    return-void
.end method

.method public static emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkSpeedCount;
    .registers 2

    .line 6730
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkSpeedCount;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkSpeedCount;

    if-nez v0, :cond_17

    .line 6731
    sget-object v0, Lcom/android/wifi/x/com/google/protobuf/nano/InternalNano;->LAZY_INIT_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 6733
    :try_start_7
    sget-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkSpeedCount;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkSpeedCount;

    if-nez v1, :cond_13

    const/4 v1, 0x0

    .line 6734
    new-array v1, v1, [Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkSpeedCount;

    sput-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkSpeedCount;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkSpeedCount;

    goto :goto_13

    :catchall_11
    move-exception v1

    goto :goto_15

    .line 6736
    :cond_13
    :goto_13
    monitor-exit v0

    goto :goto_17

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_11

    throw v1

    .line 6738
    :cond_17
    :goto_17
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkSpeedCount;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkSpeedCount;

    return-object v0
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkSpeedCount;
    .registers 3

    const/4 v0, 0x0

    .line 6758
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkSpeedCount;->linkSpeedMbps:I

    .line 6759
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkSpeedCount;->count:I

    .line 6760
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkSpeedCount;->rssiSumDbm:I

    const-wide/16 v0, 0x0

    .line 6761
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkSpeedCount;->rssiSumOfSquaresDbmSq:J

    const/4 v0, -0x1

    .line 6762
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 6

    .line 6786
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 6787
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkSpeedCount;->linkSpeedMbps:I

    if-eqz v1, :cond_e

    const/4 v2, 0x1

    .line 6789
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 6791
    :cond_e
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkSpeedCount;->count:I

    if-eqz v1, :cond_18

    const/4 v2, 0x2

    .line 6793
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 6795
    :cond_18
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkSpeedCount;->rssiSumDbm:I

    if-eqz v1, :cond_22

    const/4 v2, 0x3

    .line 6797
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 6799
    :cond_22
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkSpeedCount;->rssiSumOfSquaresDbmSq:J

    const-wide/16 v3, 0x0

    cmp-long p0, v1, v3

    if-eqz p0, :cond_30

    const/4 p0, 0x4

    .line 6801
    invoke-static {p0, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result p0

    add-int/2addr v0, p0

    :cond_30
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 6

    .line 6769
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkSpeedCount;->linkSpeedMbps:I

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    .line 6770
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 6772
    :cond_8
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkSpeedCount;->count:I

    if-eqz v0, :cond_10

    const/4 v1, 0x2

    .line 6773
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 6775
    :cond_10
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkSpeedCount;->rssiSumDbm:I

    if-eqz v0, :cond_18

    const/4 v1, 0x3

    .line 6776
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 6778
    :cond_18
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkSpeedCount;->rssiSumOfSquaresDbmSq:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-eqz v2, :cond_24

    const/4 v2, 0x4

    .line 6779
    invoke-virtual {p1, v2, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 6781
    :cond_24
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
