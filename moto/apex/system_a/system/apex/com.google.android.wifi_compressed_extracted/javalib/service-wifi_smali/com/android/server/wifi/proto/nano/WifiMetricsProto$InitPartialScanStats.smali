.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$InitPartialScanStats;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# instance fields
.field public failedScanChannelCountHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

.field public numFailureScans:I

.field public numScans:I

.field public numSuccessScans:I

.field public successfulScanChannelCountHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 22661
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 22662
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$InitPartialScanStats;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$InitPartialScanStats;

    return-void
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$InitPartialScanStats;
    .registers 2

    const/4 v0, 0x0

    .line 22666
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$InitPartialScanStats;->numScans:I

    .line 22667
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$InitPartialScanStats;->numSuccessScans:I

    .line 22668
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$InitPartialScanStats;->numFailureScans:I

    .line 22669
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$InitPartialScanStats;->successfulScanChannelCountHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    .line 22670
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$InitPartialScanStats;->failedScanChannelCountHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    const/4 v0, -0x1

    .line 22671
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 6

    .line 22708
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 22709
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$InitPartialScanStats;->numScans:I

    if-eqz v1, :cond_e

    const/4 v2, 0x1

    .line 22711
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 22713
    :cond_e
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$InitPartialScanStats;->numSuccessScans:I

    if-eqz v1, :cond_18

    const/4 v2, 0x2

    .line 22715
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 22717
    :cond_18
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$InitPartialScanStats;->numFailureScans:I

    if-eqz v1, :cond_22

    const/4 v2, 0x3

    .line 22719
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 22721
    :cond_22
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$InitPartialScanStats;->successfulScanChannelCountHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    const/4 v2, 0x0

    if-eqz v1, :cond_3d

    array-length v1, v1

    if-lez v1, :cond_3d

    move v1, v2

    .line 22722
    :goto_2b
    iget-object v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$InitPartialScanStats;->successfulScanChannelCountHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    array-length v4, v3

    if-ge v1, v4, :cond_3d

    .line 22723
    aget-object v3, v3, v1

    if-eqz v3, :cond_3a

    const/4 v4, 0x4

    .line 22726
    invoke-static {v4, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v3

    add-int/2addr v0, v3

    :cond_3a
    add-int/lit8 v1, v1, 0x1

    goto :goto_2b

    .line 22730
    :cond_3d
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$InitPartialScanStats;->failedScanChannelCountHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    if-eqz v1, :cond_56

    array-length v1, v1

    if-lez v1, :cond_56

    .line 22731
    :goto_44
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$InitPartialScanStats;->failedScanChannelCountHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    array-length v3, v1

    if-ge v2, v3, :cond_56

    .line 22732
    aget-object v1, v1, v2

    if-eqz v1, :cond_53

    const/4 v3, 0x5

    .line 22735
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v1

    add-int/2addr v0, v1

    :cond_53
    add-int/lit8 v2, v2, 0x1

    goto :goto_44

    :cond_56
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 6

    .line 22678
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$InitPartialScanStats;->numScans:I

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    .line 22679
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 22681
    :cond_8
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$InitPartialScanStats;->numSuccessScans:I

    if-eqz v0, :cond_10

    const/4 v1, 0x2

    .line 22682
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 22684
    :cond_10
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$InitPartialScanStats;->numFailureScans:I

    if-eqz v0, :cond_18

    const/4 v1, 0x3

    .line 22685
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 22687
    :cond_18
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$InitPartialScanStats;->successfulScanChannelCountHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    const/4 v1, 0x0

    if-eqz v0, :cond_31

    array-length v0, v0

    if-lez v0, :cond_31

    move v0, v1

    .line 22688
    :goto_21
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$InitPartialScanStats;->successfulScanChannelCountHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    array-length v3, v2

    if-ge v0, v3, :cond_31

    .line 22689
    aget-object v2, v2, v0

    if-eqz v2, :cond_2e

    const/4 v3, 0x4

    .line 22691
    invoke-virtual {p1, v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_2e
    add-int/lit8 v0, v0, 0x1

    goto :goto_21

    .line 22695
    :cond_31
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$InitPartialScanStats;->failedScanChannelCountHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    if-eqz v0, :cond_48

    array-length v0, v0

    if-lez v0, :cond_48

    .line 22696
    :goto_38
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$InitPartialScanStats;->failedScanChannelCountHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    array-length v2, v0

    if-ge v1, v2, :cond_48

    .line 22697
    aget-object v0, v0, v1

    if-eqz v0, :cond_45

    const/4 v2, 0x5

    .line 22699
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_45
    add-int/lit8 v1, v1, 0x1

    goto :goto_38

    .line 22703
    :cond_48
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
