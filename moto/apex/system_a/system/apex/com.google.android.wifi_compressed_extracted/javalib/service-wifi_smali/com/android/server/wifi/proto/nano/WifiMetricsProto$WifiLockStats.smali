.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLockStats;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# instance fields
.field public highPerfActiveSessionDurationSecHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

.field public highPerfActiveTimeMs:J

.field public highPerfLockAcqDurationSecHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

.field public lowLatencyActiveSessionDurationSecHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

.field public lowLatencyActiveTimeMs:J

.field public lowLatencyLockAcqDurationSecHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 19984
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 19985
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLockStats;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLockStats;

    return-void
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLockStats;
    .registers 3

    const-wide/16 v0, 0x0

    .line 19989
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLockStats;->highPerfActiveTimeMs:J

    .line 19990
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLockStats;->lowLatencyActiveTimeMs:J

    .line 19991
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLockStats;->highPerfLockAcqDurationSecHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    .line 19992
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLockStats;->lowLatencyLockAcqDurationSecHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    .line 19993
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLockStats;->highPerfActiveSessionDurationSecHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    .line 19994
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLockStats;->lowLatencyActiveSessionDurationSecHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    const/4 v0, -0x1

    .line 19995
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 7

    .line 20045
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 20046
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLockStats;->highPerfActiveTimeMs:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_12

    const/4 v5, 0x1

    .line 20048
    invoke-static {v5, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 20050
    :cond_12
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLockStats;->lowLatencyActiveTimeMs:J

    cmp-long v3, v1, v3

    if-eqz v3, :cond_1e

    const/4 v3, 0x2

    .line 20052
    invoke-static {v3, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 20054
    :cond_1e
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLockStats;->highPerfLockAcqDurationSecHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    const/4 v2, 0x0

    if-eqz v1, :cond_39

    array-length v1, v1

    if-lez v1, :cond_39

    move v1, v2

    .line 20055
    :goto_27
    iget-object v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLockStats;->highPerfLockAcqDurationSecHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    array-length v4, v3

    if-ge v1, v4, :cond_39

    .line 20056
    aget-object v3, v3, v1

    if-eqz v3, :cond_36

    const/4 v4, 0x3

    .line 20059
    invoke-static {v4, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v3

    add-int/2addr v0, v3

    :cond_36
    add-int/lit8 v1, v1, 0x1

    goto :goto_27

    .line 20063
    :cond_39
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLockStats;->lowLatencyLockAcqDurationSecHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    if-eqz v1, :cond_53

    array-length v1, v1

    if-lez v1, :cond_53

    move v1, v2

    .line 20064
    :goto_41
    iget-object v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLockStats;->lowLatencyLockAcqDurationSecHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    array-length v4, v3

    if-ge v1, v4, :cond_53

    .line 20065
    aget-object v3, v3, v1

    if-eqz v3, :cond_50

    const/4 v4, 0x4

    .line 20068
    invoke-static {v4, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v3

    add-int/2addr v0, v3

    :cond_50
    add-int/lit8 v1, v1, 0x1

    goto :goto_41

    .line 20072
    :cond_53
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLockStats;->highPerfActiveSessionDurationSecHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    if-eqz v1, :cond_6d

    array-length v1, v1

    if-lez v1, :cond_6d

    move v1, v2

    .line 20073
    :goto_5b
    iget-object v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLockStats;->highPerfActiveSessionDurationSecHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    array-length v4, v3

    if-ge v1, v4, :cond_6d

    .line 20074
    aget-object v3, v3, v1

    if-eqz v3, :cond_6a

    const/4 v4, 0x5

    .line 20077
    invoke-static {v4, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v3

    add-int/2addr v0, v3

    :cond_6a
    add-int/lit8 v1, v1, 0x1

    goto :goto_5b

    .line 20081
    :cond_6d
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLockStats;->lowLatencyActiveSessionDurationSecHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    if-eqz v1, :cond_86

    array-length v1, v1

    if-lez v1, :cond_86

    .line 20082
    :goto_74
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLockStats;->lowLatencyActiveSessionDurationSecHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    array-length v3, v1

    if-ge v2, v3, :cond_86

    .line 20083
    aget-object v1, v1, v2

    if-eqz v1, :cond_83

    const/4 v3, 0x6

    .line 20086
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v1

    add-int/2addr v0, v1

    :cond_83
    add-int/lit8 v2, v2, 0x1

    goto :goto_74

    :cond_86
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 7

    .line 20002
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLockStats;->highPerfActiveTimeMs:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_c

    const/4 v4, 0x1

    .line 20003
    invoke-virtual {p1, v4, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 20005
    :cond_c
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLockStats;->lowLatencyActiveTimeMs:J

    cmp-long v2, v0, v2

    if-eqz v2, :cond_16

    const/4 v2, 0x2

    .line 20006
    invoke-virtual {p1, v2, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 20008
    :cond_16
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLockStats;->highPerfLockAcqDurationSecHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    const/4 v1, 0x0

    if-eqz v0, :cond_2f

    array-length v0, v0

    if-lez v0, :cond_2f

    move v0, v1

    .line 20009
    :goto_1f
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLockStats;->highPerfLockAcqDurationSecHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    array-length v3, v2

    if-ge v0, v3, :cond_2f

    .line 20010
    aget-object v2, v2, v0

    if-eqz v2, :cond_2c

    const/4 v3, 0x3

    .line 20012
    invoke-virtual {p1, v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_2c
    add-int/lit8 v0, v0, 0x1

    goto :goto_1f

    .line 20016
    :cond_2f
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLockStats;->lowLatencyLockAcqDurationSecHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    if-eqz v0, :cond_47

    array-length v0, v0

    if-lez v0, :cond_47

    move v0, v1

    .line 20017
    :goto_37
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLockStats;->lowLatencyLockAcqDurationSecHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    array-length v3, v2

    if-ge v0, v3, :cond_47

    .line 20018
    aget-object v2, v2, v0

    if-eqz v2, :cond_44

    const/4 v3, 0x4

    .line 20020
    invoke-virtual {p1, v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_44
    add-int/lit8 v0, v0, 0x1

    goto :goto_37

    .line 20024
    :cond_47
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLockStats;->highPerfActiveSessionDurationSecHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    if-eqz v0, :cond_5f

    array-length v0, v0

    if-lez v0, :cond_5f

    move v0, v1

    .line 20025
    :goto_4f
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLockStats;->highPerfActiveSessionDurationSecHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    array-length v3, v2

    if-ge v0, v3, :cond_5f

    .line 20026
    aget-object v2, v2, v0

    if-eqz v2, :cond_5c

    const/4 v3, 0x5

    .line 20028
    invoke-virtual {p1, v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_5c
    add-int/lit8 v0, v0, 0x1

    goto :goto_4f

    .line 20032
    :cond_5f
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLockStats;->lowLatencyActiveSessionDurationSecHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    if-eqz v0, :cond_76

    array-length v0, v0

    if-lez v0, :cond_76

    .line 20033
    :goto_66
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLockStats;->lowLatencyActiveSessionDurationSecHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    array-length v2, v0

    if-ge v1, v2, :cond_76

    .line 20034
    aget-object v0, v0, v1

    if-eqz v0, :cond_73

    const/4 v2, 0x6

    .line 20036
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_73
    add-int/lit8 v1, v1, 0x1

    goto :goto_66

    .line 20040
    :cond_76
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
