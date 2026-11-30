.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# instance fields
.field public histogramDistance:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

.field public histogramIndividualStatus:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttIndividualStatusHistogramBucket;

.field public histogramNumPeersPerRequest:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

.field public histogramNumRequestsPerApp:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

.field public histogramRequestIntervalMs:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

.field public numApps:I

.field public numIndividualRequests:I

.field public numRequests:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 11042
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 11043
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;

    return-void
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;
    .registers 2

    const/4 v0, 0x0

    .line 11047
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;->numRequests:I

    .line 11048
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;->numIndividualRequests:I

    .line 11049
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;->numApps:I

    .line 11050
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;->histogramNumRequestsPerApp:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    .line 11051
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;->histogramNumPeersPerRequest:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    .line 11052
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttIndividualStatusHistogramBucket;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttIndividualStatusHistogramBucket;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;->histogramIndividualStatus:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttIndividualStatusHistogramBucket;

    .line 11053
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;->histogramDistance:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    .line 11054
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;->histogramRequestIntervalMs:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    const/4 v0, -0x1

    .line 11055
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 6

    .line 11116
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 11117
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;->numRequests:I

    if-eqz v1, :cond_e

    const/4 v2, 0x1

    .line 11119
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 11121
    :cond_e
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;->numIndividualRequests:I

    if-eqz v1, :cond_18

    const/4 v2, 0x2

    .line 11123
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 11125
    :cond_18
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;->numApps:I

    if-eqz v1, :cond_22

    const/4 v2, 0x3

    .line 11127
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 11129
    :cond_22
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;->histogramNumRequestsPerApp:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    const/4 v2, 0x0

    if-eqz v1, :cond_3d

    array-length v1, v1

    if-lez v1, :cond_3d

    move v1, v2

    .line 11130
    :goto_2b
    iget-object v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;->histogramNumRequestsPerApp:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    array-length v4, v3

    if-ge v1, v4, :cond_3d

    .line 11131
    aget-object v3, v3, v1

    if-eqz v3, :cond_3a

    const/4 v4, 0x4

    .line 11134
    invoke-static {v4, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v3

    add-int/2addr v0, v3

    :cond_3a
    add-int/lit8 v1, v1, 0x1

    goto :goto_2b

    .line 11138
    :cond_3d
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;->histogramNumPeersPerRequest:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    if-eqz v1, :cond_57

    array-length v1, v1

    if-lez v1, :cond_57

    move v1, v2

    .line 11139
    :goto_45
    iget-object v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;->histogramNumPeersPerRequest:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    array-length v4, v3

    if-ge v1, v4, :cond_57

    .line 11140
    aget-object v3, v3, v1

    if-eqz v3, :cond_54

    const/4 v4, 0x5

    .line 11143
    invoke-static {v4, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v3

    add-int/2addr v0, v3

    :cond_54
    add-int/lit8 v1, v1, 0x1

    goto :goto_45

    .line 11147
    :cond_57
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;->histogramIndividualStatus:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttIndividualStatusHistogramBucket;

    if-eqz v1, :cond_71

    array-length v1, v1

    if-lez v1, :cond_71

    move v1, v2

    .line 11148
    :goto_5f
    iget-object v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;->histogramIndividualStatus:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttIndividualStatusHistogramBucket;

    array-length v4, v3

    if-ge v1, v4, :cond_71

    .line 11149
    aget-object v3, v3, v1

    if-eqz v3, :cond_6e

    const/4 v4, 0x6

    .line 11152
    invoke-static {v4, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v3

    add-int/2addr v0, v3

    :cond_6e
    add-int/lit8 v1, v1, 0x1

    goto :goto_5f

    .line 11156
    :cond_71
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;->histogramDistance:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    if-eqz v1, :cond_8b

    array-length v1, v1

    if-lez v1, :cond_8b

    move v1, v2

    .line 11157
    :goto_79
    iget-object v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;->histogramDistance:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    array-length v4, v3

    if-ge v1, v4, :cond_8b

    .line 11158
    aget-object v3, v3, v1

    if-eqz v3, :cond_88

    const/4 v4, 0x7

    .line 11161
    invoke-static {v4, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v3

    add-int/2addr v0, v3

    :cond_88
    add-int/lit8 v1, v1, 0x1

    goto :goto_79

    .line 11165
    :cond_8b
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;->histogramRequestIntervalMs:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    if-eqz v1, :cond_a5

    array-length v1, v1

    if-lez v1, :cond_a5

    .line 11166
    :goto_92
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;->histogramRequestIntervalMs:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    array-length v3, v1

    if-ge v2, v3, :cond_a5

    .line 11167
    aget-object v1, v1, v2

    if-eqz v1, :cond_a2

    const/16 v3, 0x8

    .line 11170
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v1

    add-int/2addr v0, v1

    :cond_a2
    add-int/lit8 v2, v2, 0x1

    goto :goto_92

    :cond_a5
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 6

    .line 11062
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;->numRequests:I

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    .line 11063
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 11065
    :cond_8
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;->numIndividualRequests:I

    if-eqz v0, :cond_10

    const/4 v1, 0x2

    .line 11066
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 11068
    :cond_10
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;->numApps:I

    if-eqz v0, :cond_18

    const/4 v1, 0x3

    .line 11069
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 11071
    :cond_18
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;->histogramNumRequestsPerApp:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    const/4 v1, 0x0

    if-eqz v0, :cond_31

    array-length v0, v0

    if-lez v0, :cond_31

    move v0, v1

    .line 11072
    :goto_21
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;->histogramNumRequestsPerApp:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    array-length v3, v2

    if-ge v0, v3, :cond_31

    .line 11073
    aget-object v2, v2, v0

    if-eqz v2, :cond_2e

    const/4 v3, 0x4

    .line 11075
    invoke-virtual {p1, v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_2e
    add-int/lit8 v0, v0, 0x1

    goto :goto_21

    .line 11079
    :cond_31
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;->histogramNumPeersPerRequest:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    if-eqz v0, :cond_49

    array-length v0, v0

    if-lez v0, :cond_49

    move v0, v1

    .line 11080
    :goto_39
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;->histogramNumPeersPerRequest:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    array-length v3, v2

    if-ge v0, v3, :cond_49

    .line 11081
    aget-object v2, v2, v0

    if-eqz v2, :cond_46

    const/4 v3, 0x5

    .line 11083
    invoke-virtual {p1, v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_46
    add-int/lit8 v0, v0, 0x1

    goto :goto_39

    .line 11087
    :cond_49
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;->histogramIndividualStatus:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttIndividualStatusHistogramBucket;

    if-eqz v0, :cond_61

    array-length v0, v0

    if-lez v0, :cond_61

    move v0, v1

    .line 11088
    :goto_51
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;->histogramIndividualStatus:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttIndividualStatusHistogramBucket;

    array-length v3, v2

    if-ge v0, v3, :cond_61

    .line 11089
    aget-object v2, v2, v0

    if-eqz v2, :cond_5e

    const/4 v3, 0x6

    .line 11091
    invoke-virtual {p1, v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_5e
    add-int/lit8 v0, v0, 0x1

    goto :goto_51

    .line 11095
    :cond_61
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;->histogramDistance:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    if-eqz v0, :cond_79

    array-length v0, v0

    if-lez v0, :cond_79

    move v0, v1

    .line 11096
    :goto_69
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;->histogramDistance:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    array-length v3, v2

    if-ge v0, v3, :cond_79

    .line 11097
    aget-object v2, v2, v0

    if-eqz v2, :cond_76

    const/4 v3, 0x7

    .line 11099
    invoke-virtual {p1, v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_76
    add-int/lit8 v0, v0, 0x1

    goto :goto_69

    .line 11103
    :cond_79
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;->histogramRequestIntervalMs:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    if-eqz v0, :cond_91

    array-length v0, v0

    if-lez v0, :cond_91

    .line 11104
    :goto_80
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;->histogramRequestIntervalMs:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    array-length v2, v0

    if-ge v1, v2, :cond_91

    .line 11105
    aget-object v0, v0, v1

    if-eqz v0, :cond_8e

    const/16 v2, 0x8

    .line 11107
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_8e
    add-int/lit8 v1, v1, 0x1

    goto :goto_80

    .line 11111
    :cond_91
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
