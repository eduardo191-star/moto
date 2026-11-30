.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ThroughputMbpsHistogram;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# instance fields
.field public rx2G:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

.field public rxAbove2G:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

.field public tx2G:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

.field public txAbove2G:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 22425
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 22426
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ThroughputMbpsHistogram;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ThroughputMbpsHistogram;

    return-void
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ThroughputMbpsHistogram;
    .registers 2

    .line 22430
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ThroughputMbpsHistogram;->tx2G:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    .line 22431
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ThroughputMbpsHistogram;->txAbove2G:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    .line 22432
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ThroughputMbpsHistogram;->rx2G:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    .line 22433
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ThroughputMbpsHistogram;->rxAbove2G:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    const/4 v0, -0x1

    .line 22434
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 6

    .line 22478
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 22479
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ThroughputMbpsHistogram;->tx2G:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    const/4 v2, 0x0

    if-eqz v1, :cond_1f

    array-length v1, v1

    if-lez v1, :cond_1f

    move v1, v2

    .line 22480
    :goto_d
    iget-object v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ThroughputMbpsHistogram;->tx2G:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    array-length v4, v3

    if-ge v1, v4, :cond_1f

    .line 22481
    aget-object v3, v3, v1

    if-eqz v3, :cond_1c

    const/4 v4, 0x1

    .line 22484
    invoke-static {v4, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v3

    add-int/2addr v0, v3

    :cond_1c
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    .line 22488
    :cond_1f
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ThroughputMbpsHistogram;->txAbove2G:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    if-eqz v1, :cond_39

    array-length v1, v1

    if-lez v1, :cond_39

    move v1, v2

    .line 22489
    :goto_27
    iget-object v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ThroughputMbpsHistogram;->txAbove2G:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    array-length v4, v3

    if-ge v1, v4, :cond_39

    .line 22490
    aget-object v3, v3, v1

    if-eqz v3, :cond_36

    const/4 v4, 0x2

    .line 22493
    invoke-static {v4, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v3

    add-int/2addr v0, v3

    :cond_36
    add-int/lit8 v1, v1, 0x1

    goto :goto_27

    .line 22497
    :cond_39
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ThroughputMbpsHistogram;->rx2G:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    if-eqz v1, :cond_53

    array-length v1, v1

    if-lez v1, :cond_53

    move v1, v2

    .line 22498
    :goto_41
    iget-object v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ThroughputMbpsHistogram;->rx2G:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    array-length v4, v3

    if-ge v1, v4, :cond_53

    .line 22499
    aget-object v3, v3, v1

    if-eqz v3, :cond_50

    const/4 v4, 0x3

    .line 22502
    invoke-static {v4, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v3

    add-int/2addr v0, v3

    :cond_50
    add-int/lit8 v1, v1, 0x1

    goto :goto_41

    .line 22506
    :cond_53
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ThroughputMbpsHistogram;->rxAbove2G:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    if-eqz v1, :cond_6c

    array-length v1, v1

    if-lez v1, :cond_6c

    .line 22507
    :goto_5a
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ThroughputMbpsHistogram;->rxAbove2G:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    array-length v3, v1

    if-ge v2, v3, :cond_6c

    .line 22508
    aget-object v1, v1, v2

    if-eqz v1, :cond_69

    const/4 v3, 0x4

    .line 22511
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v1

    add-int/2addr v0, v1

    :cond_69
    add-int/lit8 v2, v2, 0x1

    goto :goto_5a

    :cond_6c
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 6

    .line 22441
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ThroughputMbpsHistogram;->tx2G:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    const/4 v1, 0x0

    if-eqz v0, :cond_19

    array-length v0, v0

    if-lez v0, :cond_19

    move v0, v1

    .line 22442
    :goto_9
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ThroughputMbpsHistogram;->tx2G:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    array-length v3, v2

    if-ge v0, v3, :cond_19

    .line 22443
    aget-object v2, v2, v0

    if-eqz v2, :cond_16

    const/4 v3, 0x1

    .line 22445
    invoke-virtual {p1, v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_16
    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    .line 22449
    :cond_19
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ThroughputMbpsHistogram;->txAbove2G:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    if-eqz v0, :cond_31

    array-length v0, v0

    if-lez v0, :cond_31

    move v0, v1

    .line 22450
    :goto_21
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ThroughputMbpsHistogram;->txAbove2G:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    array-length v3, v2

    if-ge v0, v3, :cond_31

    .line 22451
    aget-object v2, v2, v0

    if-eqz v2, :cond_2e

    const/4 v3, 0x2

    .line 22453
    invoke-virtual {p1, v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_2e
    add-int/lit8 v0, v0, 0x1

    goto :goto_21

    .line 22457
    :cond_31
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ThroughputMbpsHistogram;->rx2G:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    if-eqz v0, :cond_49

    array-length v0, v0

    if-lez v0, :cond_49

    move v0, v1

    .line 22458
    :goto_39
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ThroughputMbpsHistogram;->rx2G:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    array-length v3, v2

    if-ge v0, v3, :cond_49

    .line 22459
    aget-object v2, v2, v0

    if-eqz v2, :cond_46

    const/4 v3, 0x3

    .line 22461
    invoke-virtual {p1, v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_46
    add-int/lit8 v0, v0, 0x1

    goto :goto_39

    .line 22465
    :cond_49
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ThroughputMbpsHistogram;->rxAbove2G:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    if-eqz v0, :cond_60

    array-length v0, v0

    if-lez v0, :cond_60

    .line 22466
    :goto_50
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ThroughputMbpsHistogram;->rxAbove2G:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    array-length v2, v0

    if-ge v1, v2, :cond_60

    .line 22467
    aget-object v0, v0, v1

    if-eqz v0, :cond_5d

    const/4 v2, 0x4

    .line 22469
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_5d
    add-int/lit8 v1, v1, 0x1

    goto :goto_50

    .line 22473
    :cond_60
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
