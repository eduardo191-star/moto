.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# instance fields
.field public histogramMeasurementDurationApOnly:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

.field public histogramMeasurementDurationWithAware:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

.field public histogramOverallStatus:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttOverallStatusHistogramBucket;

.field public numRequests:I

.field public rttToAp:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;

.field public rttToAware:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 11699
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 11700
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog;

    return-void
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog;
    .registers 2

    const/4 v0, 0x0

    .line 11704
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog;->numRequests:I

    .line 11705
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttOverallStatusHistogramBucket;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttOverallStatusHistogramBucket;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog;->histogramOverallStatus:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttOverallStatusHistogramBucket;

    const/4 v0, 0x0

    .line 11706
    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog;->rttToAp:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;

    .line 11707
    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog;->rttToAware:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;

    .line 11708
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog;->histogramMeasurementDurationApOnly:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    .line 11709
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog;->histogramMeasurementDurationWithAware:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    const/4 v0, -0x1

    .line 11710
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 6

    .line 11755
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 11756
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog;->numRequests:I

    if-eqz v1, :cond_e

    const/4 v2, 0x1

    .line 11758
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 11760
    :cond_e
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog;->histogramOverallStatus:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttOverallStatusHistogramBucket;

    const/4 v2, 0x0

    if-eqz v1, :cond_29

    array-length v1, v1

    if-lez v1, :cond_29

    move v1, v2

    .line 11761
    :goto_17
    iget-object v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog;->histogramOverallStatus:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttOverallStatusHistogramBucket;

    array-length v4, v3

    if-ge v1, v4, :cond_29

    .line 11762
    aget-object v3, v3, v1

    if-eqz v3, :cond_26

    const/4 v4, 0x2

    .line 11765
    invoke-static {v4, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v3

    add-int/2addr v0, v3

    :cond_26
    add-int/lit8 v1, v1, 0x1

    goto :goto_17

    .line 11769
    :cond_29
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog;->rttToAp:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;

    if-eqz v1, :cond_33

    const/4 v3, 0x3

    .line 11771
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v1

    add-int/2addr v0, v1

    .line 11773
    :cond_33
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog;->rttToAware:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;

    if-eqz v1, :cond_3d

    const/4 v3, 0x4

    .line 11775
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v1

    add-int/2addr v0, v1

    .line 11777
    :cond_3d
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog;->histogramMeasurementDurationApOnly:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    if-eqz v1, :cond_57

    array-length v1, v1

    if-lez v1, :cond_57

    move v1, v2

    .line 11778
    :goto_45
    iget-object v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog;->histogramMeasurementDurationApOnly:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    array-length v4, v3

    if-ge v1, v4, :cond_57

    .line 11779
    aget-object v3, v3, v1

    if-eqz v3, :cond_54

    const/4 v4, 0x5

    .line 11782
    invoke-static {v4, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v3

    add-int/2addr v0, v3

    :cond_54
    add-int/lit8 v1, v1, 0x1

    goto :goto_45

    .line 11786
    :cond_57
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog;->histogramMeasurementDurationWithAware:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    if-eqz v1, :cond_70

    array-length v1, v1

    if-lez v1, :cond_70

    .line 11787
    :goto_5e
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog;->histogramMeasurementDurationWithAware:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    array-length v3, v1

    if-ge v2, v3, :cond_70

    .line 11788
    aget-object v1, v1, v2

    if-eqz v1, :cond_6d

    const/4 v3, 0x6

    .line 11791
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v1

    add-int/2addr v0, v1

    :cond_6d
    add-int/lit8 v2, v2, 0x1

    goto :goto_5e

    :cond_70
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 6

    .line 11717
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog;->numRequests:I

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    .line 11718
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 11720
    :cond_8
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog;->histogramOverallStatus:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttOverallStatusHistogramBucket;

    const/4 v1, 0x0

    if-eqz v0, :cond_21

    array-length v0, v0

    if-lez v0, :cond_21

    move v0, v1

    .line 11721
    :goto_11
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog;->histogramOverallStatus:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttOverallStatusHistogramBucket;

    array-length v3, v2

    if-ge v0, v3, :cond_21

    .line 11722
    aget-object v2, v2, v0

    if-eqz v2, :cond_1e

    const/4 v3, 0x2

    .line 11724
    invoke-virtual {p1, v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_1e
    add-int/lit8 v0, v0, 0x1

    goto :goto_11

    .line 11728
    :cond_21
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog;->rttToAp:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;

    if-eqz v0, :cond_29

    const/4 v2, 0x3

    .line 11729
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    .line 11731
    :cond_29
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog;->rttToAware:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;

    if-eqz v0, :cond_31

    const/4 v2, 0x4

    .line 11732
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    .line 11734
    :cond_31
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog;->histogramMeasurementDurationApOnly:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    if-eqz v0, :cond_49

    array-length v0, v0

    if-lez v0, :cond_49

    move v0, v1

    .line 11735
    :goto_39
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog;->histogramMeasurementDurationApOnly:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    array-length v3, v2

    if-ge v0, v3, :cond_49

    .line 11736
    aget-object v2, v2, v0

    if-eqz v2, :cond_46

    const/4 v3, 0x5

    .line 11738
    invoke-virtual {p1, v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_46
    add-int/lit8 v0, v0, 0x1

    goto :goto_39

    .line 11742
    :cond_49
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog;->histogramMeasurementDurationWithAware:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    if-eqz v0, :cond_60

    array-length v0, v0

    if-lez v0, :cond_60

    .line 11743
    :goto_50
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog;->histogramMeasurementDurationWithAware:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    array-length v2, v0

    if-ge v1, v2, :cond_60

    .line 11744
    aget-object v0, v0, v1

    if-eqz v0, :cond_5d

    const/4 v2, 0x6

    .line 11746
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_5d
    add-int/lit8 v1, v1, 0x1

    goto :goto_50

    .line 11750
    :cond_60
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
