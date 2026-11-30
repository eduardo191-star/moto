.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$MeteredNetworkStats;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# instance fields
.field public numMetered:I

.field public numOverrideMetered:I

.field public numOverrideUnmetered:I

.field public numUnmetered:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 20648
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 20649
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$MeteredNetworkStats;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$MeteredNetworkStats;

    return-void
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$MeteredNetworkStats;
    .registers 2

    const/4 v0, 0x0

    .line 20653
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$MeteredNetworkStats;->numMetered:I

    .line 20654
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$MeteredNetworkStats;->numUnmetered:I

    .line 20655
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$MeteredNetworkStats;->numOverrideMetered:I

    .line 20656
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$MeteredNetworkStats;->numOverrideUnmetered:I

    const/4 v0, -0x1

    .line 20657
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 4

    .line 20681
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 20682
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$MeteredNetworkStats;->numMetered:I

    if-eqz v1, :cond_e

    const/4 v2, 0x1

    .line 20684
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 20686
    :cond_e
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$MeteredNetworkStats;->numUnmetered:I

    if-eqz v1, :cond_18

    const/4 v2, 0x2

    .line 20688
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 20690
    :cond_18
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$MeteredNetworkStats;->numOverrideMetered:I

    if-eqz v1, :cond_22

    const/4 v2, 0x3

    .line 20692
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 20694
    :cond_22
    iget p0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$MeteredNetworkStats;->numOverrideUnmetered:I

    if-eqz p0, :cond_2c

    const/4 v1, 0x4

    .line 20696
    invoke-static {v1, p0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result p0

    add-int/2addr v0, p0

    :cond_2c
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 4

    .line 20664
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$MeteredNetworkStats;->numMetered:I

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    .line 20665
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 20667
    :cond_8
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$MeteredNetworkStats;->numUnmetered:I

    if-eqz v0, :cond_10

    const/4 v1, 0x2

    .line 20668
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 20670
    :cond_10
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$MeteredNetworkStats;->numOverrideMetered:I

    if-eqz v0, :cond_18

    const/4 v1, 0x3

    .line 20671
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 20673
    :cond_18
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$MeteredNetworkStats;->numOverrideUnmetered:I

    if-eqz v0, :cond_20

    const/4 v1, 0x4

    .line 20674
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 20676
    :cond_20
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
