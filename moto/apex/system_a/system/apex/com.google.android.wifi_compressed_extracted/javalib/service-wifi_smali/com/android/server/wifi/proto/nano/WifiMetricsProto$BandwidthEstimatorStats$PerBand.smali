.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerBand;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# instance fields
.field public rx:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLink;

.field public tx:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLink;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 23953
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 23954
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerBand;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerBand;

    return-void
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerBand;
    .registers 2

    const/4 v0, 0x0

    .line 23958
    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerBand;->tx:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLink;

    .line 23959
    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerBand;->rx:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLink;

    const/4 v0, -0x1

    .line 23960
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 4

    .line 23978
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 23979
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerBand;->tx:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLink;

    if-eqz v1, :cond_e

    const/4 v2, 0x1

    .line 23981
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v1

    add-int/2addr v0, v1

    .line 23983
    :cond_e
    iget-object p0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerBand;->rx:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLink;

    if-eqz p0, :cond_18

    const/4 v1, 0x2

    .line 23985
    invoke-static {v1, p0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result p0

    add-int/2addr v0, p0

    :cond_18
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 4

    .line 23967
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerBand;->tx:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLink;

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    .line 23968
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    .line 23970
    :cond_8
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerBand;->rx:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLink;

    if-eqz v0, :cond_10

    const/4 v1, 0x2

    .line 23971
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    .line 23973
    :cond_10
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
