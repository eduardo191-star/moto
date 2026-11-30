.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# instance fields
.field public experimentProbeCounts:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$ExperimentProbeCounts;

.field public failureLinkSpeedCounts:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

.field public failureReasonCounts:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$LinkProbeFailureReasonCount;

.field public failureRssiCounts:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

.field public failureSecondsSinceLastTxSuccessHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

.field public successElapsedTimeMsHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

.field public successLinkSpeedCounts:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

.field public successRssiCounts:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

.field public successSecondsSinceLastTxSuccessHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 18637
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 18638
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats;

    return-void
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats;
    .registers 2

    .line 18642
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats;->successRssiCounts:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    .line 18643
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats;->failureRssiCounts:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    .line 18644
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats;->successLinkSpeedCounts:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    .line 18645
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats;->failureLinkSpeedCounts:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    .line 18646
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats;->successSecondsSinceLastTxSuccessHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    .line 18647
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats;->failureSecondsSinceLastTxSuccessHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    .line 18648
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats;->successElapsedTimeMsHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    .line 18649
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$LinkProbeFailureReasonCount;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$LinkProbeFailureReasonCount;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats;->failureReasonCounts:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$LinkProbeFailureReasonCount;

    .line 18650
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$ExperimentProbeCounts;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$ExperimentProbeCounts;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats;->experimentProbeCounts:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$ExperimentProbeCounts;

    const/4 v0, -0x1

    .line 18651
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 6

    .line 18735
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 18736
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats;->successRssiCounts:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    const/4 v2, 0x0

    if-eqz v1, :cond_1f

    array-length v1, v1

    if-lez v1, :cond_1f

    move v1, v2

    .line 18737
    :goto_d
    iget-object v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats;->successRssiCounts:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    array-length v4, v3

    if-ge v1, v4, :cond_1f

    .line 18738
    aget-object v3, v3, v1

    if-eqz v3, :cond_1c

    const/4 v4, 0x1

    .line 18741
    invoke-static {v4, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v3

    add-int/2addr v0, v3

    :cond_1c
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    .line 18745
    :cond_1f
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats;->failureRssiCounts:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    if-eqz v1, :cond_39

    array-length v1, v1

    if-lez v1, :cond_39

    move v1, v2

    .line 18746
    :goto_27
    iget-object v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats;->failureRssiCounts:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    array-length v4, v3

    if-ge v1, v4, :cond_39

    .line 18747
    aget-object v3, v3, v1

    if-eqz v3, :cond_36

    const/4 v4, 0x2

    .line 18750
    invoke-static {v4, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v3

    add-int/2addr v0, v3

    :cond_36
    add-int/lit8 v1, v1, 0x1

    goto :goto_27

    .line 18754
    :cond_39
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats;->successLinkSpeedCounts:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    if-eqz v1, :cond_53

    array-length v1, v1

    if-lez v1, :cond_53

    move v1, v2

    .line 18755
    :goto_41
    iget-object v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats;->successLinkSpeedCounts:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    array-length v4, v3

    if-ge v1, v4, :cond_53

    .line 18756
    aget-object v3, v3, v1

    if-eqz v3, :cond_50

    const/4 v4, 0x3

    .line 18759
    invoke-static {v4, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v3

    add-int/2addr v0, v3

    :cond_50
    add-int/lit8 v1, v1, 0x1

    goto :goto_41

    .line 18763
    :cond_53
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats;->failureLinkSpeedCounts:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    if-eqz v1, :cond_6d

    array-length v1, v1

    if-lez v1, :cond_6d

    move v1, v2

    .line 18764
    :goto_5b
    iget-object v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats;->failureLinkSpeedCounts:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    array-length v4, v3

    if-ge v1, v4, :cond_6d

    .line 18765
    aget-object v3, v3, v1

    if-eqz v3, :cond_6a

    const/4 v4, 0x4

    .line 18768
    invoke-static {v4, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v3

    add-int/2addr v0, v3

    :cond_6a
    add-int/lit8 v1, v1, 0x1

    goto :goto_5b

    .line 18772
    :cond_6d
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats;->successSecondsSinceLastTxSuccessHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    if-eqz v1, :cond_87

    array-length v1, v1

    if-lez v1, :cond_87

    move v1, v2

    .line 18773
    :goto_75
    iget-object v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats;->successSecondsSinceLastTxSuccessHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    array-length v4, v3

    if-ge v1, v4, :cond_87

    .line 18774
    aget-object v3, v3, v1

    if-eqz v3, :cond_84

    const/4 v4, 0x5

    .line 18777
    invoke-static {v4, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v3

    add-int/2addr v0, v3

    :cond_84
    add-int/lit8 v1, v1, 0x1

    goto :goto_75

    .line 18781
    :cond_87
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats;->failureSecondsSinceLastTxSuccessHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    if-eqz v1, :cond_a1

    array-length v1, v1

    if-lez v1, :cond_a1

    move v1, v2

    .line 18782
    :goto_8f
    iget-object v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats;->failureSecondsSinceLastTxSuccessHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    array-length v4, v3

    if-ge v1, v4, :cond_a1

    .line 18783
    aget-object v3, v3, v1

    if-eqz v3, :cond_9e

    const/4 v4, 0x6

    .line 18786
    invoke-static {v4, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v3

    add-int/2addr v0, v3

    :cond_9e
    add-int/lit8 v1, v1, 0x1

    goto :goto_8f

    .line 18790
    :cond_a1
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats;->successElapsedTimeMsHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    if-eqz v1, :cond_bb

    array-length v1, v1

    if-lez v1, :cond_bb

    move v1, v2

    .line 18791
    :goto_a9
    iget-object v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats;->successElapsedTimeMsHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    array-length v4, v3

    if-ge v1, v4, :cond_bb

    .line 18792
    aget-object v3, v3, v1

    if-eqz v3, :cond_b8

    const/4 v4, 0x7

    .line 18795
    invoke-static {v4, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v3

    add-int/2addr v0, v3

    :cond_b8
    add-int/lit8 v1, v1, 0x1

    goto :goto_a9

    .line 18799
    :cond_bb
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats;->failureReasonCounts:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$LinkProbeFailureReasonCount;

    if-eqz v1, :cond_d6

    array-length v1, v1

    if-lez v1, :cond_d6

    move v1, v2

    .line 18800
    :goto_c3
    iget-object v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats;->failureReasonCounts:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$LinkProbeFailureReasonCount;

    array-length v4, v3

    if-ge v1, v4, :cond_d6

    .line 18801
    aget-object v3, v3, v1

    if-eqz v3, :cond_d3

    const/16 v4, 0x8

    .line 18804
    invoke-static {v4, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v3

    add-int/2addr v0, v3

    :cond_d3
    add-int/lit8 v1, v1, 0x1

    goto :goto_c3

    .line 18808
    :cond_d6
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats;->experimentProbeCounts:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$ExperimentProbeCounts;

    if-eqz v1, :cond_f0

    array-length v1, v1

    if-lez v1, :cond_f0

    .line 18809
    :goto_dd
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats;->experimentProbeCounts:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$ExperimentProbeCounts;

    array-length v3, v1

    if-ge v2, v3, :cond_f0

    .line 18810
    aget-object v1, v1, v2

    if-eqz v1, :cond_ed

    const/16 v3, 0x9

    .line 18813
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v1

    add-int/2addr v0, v1

    :cond_ed
    add-int/lit8 v2, v2, 0x1

    goto :goto_dd

    :cond_f0
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 6

    .line 18658
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats;->successRssiCounts:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    const/4 v1, 0x0

    if-eqz v0, :cond_19

    array-length v0, v0

    if-lez v0, :cond_19

    move v0, v1

    .line 18659
    :goto_9
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats;->successRssiCounts:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    array-length v3, v2

    if-ge v0, v3, :cond_19

    .line 18660
    aget-object v2, v2, v0

    if-eqz v2, :cond_16

    const/4 v3, 0x1

    .line 18662
    invoke-virtual {p1, v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_16
    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    .line 18666
    :cond_19
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats;->failureRssiCounts:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    if-eqz v0, :cond_31

    array-length v0, v0

    if-lez v0, :cond_31

    move v0, v1

    .line 18667
    :goto_21
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats;->failureRssiCounts:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    array-length v3, v2

    if-ge v0, v3, :cond_31

    .line 18668
    aget-object v2, v2, v0

    if-eqz v2, :cond_2e

    const/4 v3, 0x2

    .line 18670
    invoke-virtual {p1, v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_2e
    add-int/lit8 v0, v0, 0x1

    goto :goto_21

    .line 18674
    :cond_31
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats;->successLinkSpeedCounts:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    if-eqz v0, :cond_49

    array-length v0, v0

    if-lez v0, :cond_49

    move v0, v1

    .line 18675
    :goto_39
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats;->successLinkSpeedCounts:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    array-length v3, v2

    if-ge v0, v3, :cond_49

    .line 18676
    aget-object v2, v2, v0

    if-eqz v2, :cond_46

    const/4 v3, 0x3

    .line 18678
    invoke-virtual {p1, v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_46
    add-int/lit8 v0, v0, 0x1

    goto :goto_39

    .line 18682
    :cond_49
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats;->failureLinkSpeedCounts:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    if-eqz v0, :cond_61

    array-length v0, v0

    if-lez v0, :cond_61

    move v0, v1

    .line 18683
    :goto_51
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats;->failureLinkSpeedCounts:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    array-length v3, v2

    if-ge v0, v3, :cond_61

    .line 18684
    aget-object v2, v2, v0

    if-eqz v2, :cond_5e

    const/4 v3, 0x4

    .line 18686
    invoke-virtual {p1, v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_5e
    add-int/lit8 v0, v0, 0x1

    goto :goto_51

    .line 18690
    :cond_61
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats;->successSecondsSinceLastTxSuccessHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    if-eqz v0, :cond_79

    array-length v0, v0

    if-lez v0, :cond_79

    move v0, v1

    .line 18691
    :goto_69
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats;->successSecondsSinceLastTxSuccessHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    array-length v3, v2

    if-ge v0, v3, :cond_79

    .line 18692
    aget-object v2, v2, v0

    if-eqz v2, :cond_76

    const/4 v3, 0x5

    .line 18694
    invoke-virtual {p1, v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_76
    add-int/lit8 v0, v0, 0x1

    goto :goto_69

    .line 18698
    :cond_79
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats;->failureSecondsSinceLastTxSuccessHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    if-eqz v0, :cond_91

    array-length v0, v0

    if-lez v0, :cond_91

    move v0, v1

    .line 18699
    :goto_81
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats;->failureSecondsSinceLastTxSuccessHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    array-length v3, v2

    if-ge v0, v3, :cond_91

    .line 18700
    aget-object v2, v2, v0

    if-eqz v2, :cond_8e

    const/4 v3, 0x6

    .line 18702
    invoke-virtual {p1, v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_8e
    add-int/lit8 v0, v0, 0x1

    goto :goto_81

    .line 18706
    :cond_91
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats;->successElapsedTimeMsHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    if-eqz v0, :cond_a9

    array-length v0, v0

    if-lez v0, :cond_a9

    move v0, v1

    .line 18707
    :goto_99
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats;->successElapsedTimeMsHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    array-length v3, v2

    if-ge v0, v3, :cond_a9

    .line 18708
    aget-object v2, v2, v0

    if-eqz v2, :cond_a6

    const/4 v3, 0x7

    .line 18710
    invoke-virtual {p1, v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_a6
    add-int/lit8 v0, v0, 0x1

    goto :goto_99

    .line 18714
    :cond_a9
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats;->failureReasonCounts:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$LinkProbeFailureReasonCount;

    if-eqz v0, :cond_c2

    array-length v0, v0

    if-lez v0, :cond_c2

    move v0, v1

    .line 18715
    :goto_b1
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats;->failureReasonCounts:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$LinkProbeFailureReasonCount;

    array-length v3, v2

    if-ge v0, v3, :cond_c2

    .line 18716
    aget-object v2, v2, v0

    if-eqz v2, :cond_bf

    const/16 v3, 0x8

    .line 18718
    invoke-virtual {p1, v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_bf
    add-int/lit8 v0, v0, 0x1

    goto :goto_b1

    .line 18722
    :cond_c2
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats;->experimentProbeCounts:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$ExperimentProbeCounts;

    if-eqz v0, :cond_da

    array-length v0, v0

    if-lez v0, :cond_da

    .line 18723
    :goto_c9
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats;->experimentProbeCounts:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$ExperimentProbeCounts;

    array-length v2, v0

    if-ge v1, v2, :cond_da

    .line 18724
    aget-object v0, v0, v1

    if-eqz v0, :cond_d7

    const/16 v2, 0x9

    .line 18726
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_d7
    add-int/lit8 v1, v1, 0x1

    goto :goto_c9

    .line 18730
    :cond_da
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
