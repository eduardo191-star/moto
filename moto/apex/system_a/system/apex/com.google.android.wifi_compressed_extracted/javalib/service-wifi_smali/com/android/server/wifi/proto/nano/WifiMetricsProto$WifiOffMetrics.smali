.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiOffMetrics;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# instance fields
.field public numWifiOff:I

.field public numWifiOffDeferring:I

.field public numWifiOffDeferringTimeout:I

.field public wifiOffDeferringTimeHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 21964
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 21965
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiOffMetrics;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiOffMetrics;

    return-void
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiOffMetrics;
    .registers 2

    const/4 v0, 0x0

    .line 21969
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiOffMetrics;->numWifiOff:I

    .line 21970
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiOffMetrics;->numWifiOffDeferring:I

    .line 21971
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiOffMetrics;->numWifiOffDeferringTimeout:I

    .line 21972
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiOffMetrics;->wifiOffDeferringTimeHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    const/4 v0, -0x1

    .line 21973
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 5

    .line 22002
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 22003
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiOffMetrics;->numWifiOff:I

    if-eqz v1, :cond_e

    const/4 v2, 0x1

    .line 22005
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 22007
    :cond_e
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiOffMetrics;->numWifiOffDeferring:I

    if-eqz v1, :cond_18

    const/4 v2, 0x2

    .line 22009
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 22011
    :cond_18
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiOffMetrics;->numWifiOffDeferringTimeout:I

    if-eqz v1, :cond_22

    const/4 v2, 0x3

    .line 22013
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 22015
    :cond_22
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiOffMetrics;->wifiOffDeferringTimeHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    if-eqz v1, :cond_3c

    array-length v1, v1

    if-lez v1, :cond_3c

    const/4 v1, 0x0

    .line 22016
    :goto_2a
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiOffMetrics;->wifiOffDeferringTimeHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    array-length v3, v2

    if-ge v1, v3, :cond_3c

    .line 22017
    aget-object v2, v2, v1

    if-eqz v2, :cond_39

    const/4 v3, 0x4

    .line 22020
    invoke-static {v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v2

    add-int/2addr v0, v2

    :cond_39
    add-int/lit8 v1, v1, 0x1

    goto :goto_2a

    :cond_3c
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 5

    .line 21980
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiOffMetrics;->numWifiOff:I

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    .line 21981
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 21983
    :cond_8
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiOffMetrics;->numWifiOffDeferring:I

    if-eqz v0, :cond_10

    const/4 v1, 0x2

    .line 21984
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 21986
    :cond_10
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiOffMetrics;->numWifiOffDeferringTimeout:I

    if-eqz v0, :cond_18

    const/4 v1, 0x3

    .line 21987
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 21989
    :cond_18
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiOffMetrics;->wifiOffDeferringTimeHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    if-eqz v0, :cond_30

    array-length v0, v0

    if-lez v0, :cond_30

    const/4 v0, 0x0

    .line 21990
    :goto_20
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiOffMetrics;->wifiOffDeferringTimeHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    array-length v2, v1

    if-ge v0, v2, :cond_30

    .line 21991
    aget-object v1, v1, v0

    if-eqz v1, :cond_2d

    const/4 v2, 0x4

    .line 21993
    invoke-virtual {p1, v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_2d
    add-int/lit8 v0, v0, 0x1

    goto :goto_20

    .line 21997
    :cond_30
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
