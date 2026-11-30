.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionDurationStats;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# instance fields
.field public totalTimeCellularDataOffMs:I

.field public totalTimeInsufficientThroughputDefaultWifiMs:I

.field public totalTimeInsufficientThroughputMs:I

.field public totalTimeSufficientThroughputMs:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 21835
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 21836
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionDurationStats;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionDurationStats;

    return-void
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionDurationStats;
    .registers 2

    const/4 v0, 0x0

    .line 21840
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionDurationStats;->totalTimeSufficientThroughputMs:I

    .line 21841
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionDurationStats;->totalTimeInsufficientThroughputMs:I

    .line 21842
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionDurationStats;->totalTimeCellularDataOffMs:I

    .line 21843
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionDurationStats;->totalTimeInsufficientThroughputDefaultWifiMs:I

    const/4 v0, -0x1

    .line 21844
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 4

    .line 21868
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 21869
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionDurationStats;->totalTimeSufficientThroughputMs:I

    if-eqz v1, :cond_e

    const/4 v2, 0x1

    .line 21871
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 21873
    :cond_e
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionDurationStats;->totalTimeInsufficientThroughputMs:I

    if-eqz v1, :cond_18

    const/4 v2, 0x2

    .line 21875
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 21877
    :cond_18
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionDurationStats;->totalTimeCellularDataOffMs:I

    if-eqz v1, :cond_22

    const/4 v2, 0x3

    .line 21879
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 21881
    :cond_22
    iget p0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionDurationStats;->totalTimeInsufficientThroughputDefaultWifiMs:I

    if-eqz p0, :cond_2c

    const/4 v1, 0x4

    .line 21883
    invoke-static {v1, p0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result p0

    add-int/2addr v0, p0

    :cond_2c
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 4

    .line 21851
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionDurationStats;->totalTimeSufficientThroughputMs:I

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    .line 21852
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 21854
    :cond_8
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionDurationStats;->totalTimeInsufficientThroughputMs:I

    if-eqz v0, :cond_10

    const/4 v1, 0x2

    .line 21855
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 21857
    :cond_10
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionDurationStats;->totalTimeCellularDataOffMs:I

    if-eqz v0, :cond_18

    const/4 v1, 0x3

    .line 21858
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 21860
    :cond_18
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionDurationStats;->totalTimeInsufficientThroughputDefaultWifiMs:I

    if-eqz v0, :cond_20

    const/4 v1, 0x4

    .line 21861
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 21863
    :cond_20
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
