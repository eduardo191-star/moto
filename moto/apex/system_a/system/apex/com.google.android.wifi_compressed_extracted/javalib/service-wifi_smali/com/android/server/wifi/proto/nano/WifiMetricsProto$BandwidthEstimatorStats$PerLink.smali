.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLink;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# instance fields
.field public level:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLevel;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 23840
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 23841
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLink;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLink;

    return-void
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLink;
    .registers 2

    .line 23845
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLevel;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLevel;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLink;->level:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLevel;

    const/4 v0, -0x1

    .line 23846
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 5

    .line 23866
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 23867
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLink;->level:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLevel;

    if-eqz v1, :cond_1e

    array-length v1, v1

    if-lez v1, :cond_1e

    const/4 v1, 0x0

    .line 23868
    :goto_c
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLink;->level:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLevel;

    array-length v3, v2

    if-ge v1, v3, :cond_1e

    .line 23869
    aget-object v2, v2, v1

    if-eqz v2, :cond_1b

    const/4 v3, 0x1

    .line 23872
    invoke-static {v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v2

    add-int/2addr v0, v2

    :cond_1b
    add-int/lit8 v1, v1, 0x1

    goto :goto_c

    :cond_1e
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 5

    .line 23853
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLink;->level:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLevel;

    if-eqz v0, :cond_18

    array-length v0, v0

    if-lez v0, :cond_18

    const/4 v0, 0x0

    .line 23854
    :goto_8
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLink;->level:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLevel;

    array-length v2, v1

    if-ge v0, v2, :cond_18

    .line 23855
    aget-object v1, v1, v0

    if-eqz v1, :cond_15

    const/4 v2, 0x1

    .line 23857
    invoke-virtual {p1, v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_15
    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    .line 23861
    :cond_18
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
