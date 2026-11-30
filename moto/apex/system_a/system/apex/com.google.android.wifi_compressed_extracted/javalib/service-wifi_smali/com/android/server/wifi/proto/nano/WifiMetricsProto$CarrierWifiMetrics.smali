.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$CarrierWifiMetrics;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# instance fields
.field public numConnectionAuthFailure:I

.field public numConnectionNonAuthFailure:I

.field public numConnectionSuccess:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 23115
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 23116
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$CarrierWifiMetrics;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$CarrierWifiMetrics;

    return-void
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$CarrierWifiMetrics;
    .registers 2

    const/4 v0, 0x0

    .line 23120
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$CarrierWifiMetrics;->numConnectionSuccess:I

    .line 23121
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$CarrierWifiMetrics;->numConnectionAuthFailure:I

    .line 23122
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$CarrierWifiMetrics;->numConnectionNonAuthFailure:I

    const/4 v0, -0x1

    .line 23123
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 4

    .line 23144
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 23145
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$CarrierWifiMetrics;->numConnectionSuccess:I

    if-eqz v1, :cond_e

    const/4 v2, 0x1

    .line 23147
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 23149
    :cond_e
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$CarrierWifiMetrics;->numConnectionAuthFailure:I

    if-eqz v1, :cond_18

    const/4 v2, 0x2

    .line 23151
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 23153
    :cond_18
    iget p0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$CarrierWifiMetrics;->numConnectionNonAuthFailure:I

    if-eqz p0, :cond_22

    const/4 v1, 0x3

    .line 23155
    invoke-static {v1, p0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result p0

    add-int/2addr v0, p0

    :cond_22
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 4

    .line 23130
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$CarrierWifiMetrics;->numConnectionSuccess:I

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    .line 23131
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 23133
    :cond_8
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$CarrierWifiMetrics;->numConnectionAuthFailure:I

    if-eqz v0, :cond_10

    const/4 v1, 0x2

    .line 23134
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 23136
    :cond_10
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$CarrierWifiMetrics;->numConnectionNonAuthFailure:I

    if-eqz v0, :cond_18

    const/4 v1, 0x3

    .line 23137
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 23139
    :cond_18
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
