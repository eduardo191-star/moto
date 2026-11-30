.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# instance fields
.field public numIgnoredStarts:I

.field public numSessions:I

.field public numWakeups:I

.field public sessions:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 10841
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 10842
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats;

    return-void
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats;
    .registers 3

    const/4 v0, 0x0

    .line 10846
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats;->numSessions:I

    .line 10847
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats;->sessions:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;

    .line 10848
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats;->numIgnoredStarts:I

    .line 10849
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats;->numWakeups:I

    const/4 v0, -0x1

    .line 10850
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 5

    .line 10879
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 10880
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats;->numSessions:I

    if-eqz v1, :cond_e

    const/4 v2, 0x1

    .line 10882
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 10884
    :cond_e
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats;->sessions:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;

    if-eqz v1, :cond_28

    array-length v1, v1

    if-lez v1, :cond_28

    const/4 v1, 0x0

    .line 10885
    :goto_16
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats;->sessions:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;

    array-length v3, v2

    if-ge v1, v3, :cond_28

    .line 10886
    aget-object v2, v2, v1

    if-eqz v2, :cond_25

    const/4 v3, 0x2

    .line 10889
    invoke-static {v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v2

    add-int/2addr v0, v2

    :cond_25
    add-int/lit8 v1, v1, 0x1

    goto :goto_16

    .line 10893
    :cond_28
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats;->numIgnoredStarts:I

    if-eqz v1, :cond_32

    const/4 v2, 0x3

    .line 10895
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 10897
    :cond_32
    iget p0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats;->numWakeups:I

    if-eqz p0, :cond_3c

    const/4 v1, 0x4

    .line 10899
    invoke-static {v1, p0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result p0

    add-int/2addr v0, p0

    :cond_3c
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 5

    .line 10857
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats;->numSessions:I

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    .line 10858
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 10860
    :cond_8
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats;->sessions:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;

    if-eqz v0, :cond_20

    array-length v0, v0

    if-lez v0, :cond_20

    const/4 v0, 0x0

    .line 10861
    :goto_10
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats;->sessions:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;

    array-length v2, v1

    if-ge v0, v2, :cond_20

    .line 10862
    aget-object v1, v1, v0

    if-eqz v1, :cond_1d

    const/4 v2, 0x2

    .line 10864
    invoke-virtual {p1, v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_1d
    add-int/lit8 v0, v0, 0x1

    goto :goto_10

    .line 10868
    :cond_20
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats;->numIgnoredStarts:I

    if-eqz v0, :cond_28

    const/4 v1, 0x3

    .line 10869
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 10871
    :cond_28
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats;->numWakeups:I

    if-eqz v0, :cond_30

    const/4 v1, 0x4

    .line 10872
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 10874
    :cond_30
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
