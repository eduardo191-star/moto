.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# instance fields
.field public stats2G:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerBand;

.field public statsAbove2G:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerBand;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 24055
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 24056
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats;

    return-void
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats;
    .registers 2

    const/4 v0, 0x0

    .line 24060
    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats;->stats2G:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerBand;

    .line 24061
    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats;->statsAbove2G:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerBand;

    const/4 v0, -0x1

    .line 24062
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 4

    .line 24080
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 24081
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats;->stats2G:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerBand;

    if-eqz v1, :cond_e

    const/4 v2, 0x1

    .line 24083
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v1

    add-int/2addr v0, v1

    .line 24085
    :cond_e
    iget-object p0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats;->statsAbove2G:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerBand;

    if-eqz p0, :cond_18

    const/4 v1, 0x2

    .line 24087
    invoke-static {v1, p0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result p0

    add-int/2addr v0, p0

    :cond_18
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 4

    .line 24069
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats;->stats2G:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerBand;

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    .line 24070
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    .line 24072
    :cond_8
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats;->statsAbove2G:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerBand;

    if-eqz v0, :cond_10

    const/4 v1, 0x2

    .line 24073
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    .line 24075
    :cond_10
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
