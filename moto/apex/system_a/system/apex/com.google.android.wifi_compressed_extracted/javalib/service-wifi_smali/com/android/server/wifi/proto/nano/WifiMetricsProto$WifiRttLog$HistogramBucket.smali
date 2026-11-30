.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# static fields
.field private static volatile _emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;


# instance fields
.field public count:I

.field public end:J

.field public start:J


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 11346
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 11347
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    return-void
.end method

.method public static emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;
    .registers 2

    .line 11326
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    if-nez v0, :cond_17

    .line 11327
    sget-object v0, Lcom/android/wifi/x/com/google/protobuf/nano/InternalNano;->LAZY_INIT_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 11329
    :try_start_7
    sget-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    if-nez v1, :cond_13

    const/4 v1, 0x0

    .line 11330
    new-array v1, v1, [Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    sput-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    goto :goto_13

    :catchall_11
    move-exception v1

    goto :goto_15

    .line 11332
    :cond_13
    :goto_13
    monitor-exit v0

    goto :goto_17

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_11

    throw v1

    .line 11334
    :cond_17
    :goto_17
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    return-object v0
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;
    .registers 3

    const-wide/16 v0, 0x0

    .line 11351
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;->start:J

    .line 11352
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;->end:J

    const/4 v0, 0x0

    .line 11353
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;->count:I

    const/4 v0, -0x1

    .line 11354
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 7

    .line 11375
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 11376
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;->start:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_12

    const/4 v5, 0x1

    .line 11378
    invoke-static {v5, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 11380
    :cond_12
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;->end:J

    cmp-long v3, v1, v3

    if-eqz v3, :cond_1e

    const/4 v3, 0x2

    .line 11382
    invoke-static {v3, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 11384
    :cond_1e
    iget p0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;->count:I

    if-eqz p0, :cond_28

    const/4 v1, 0x3

    .line 11386
    invoke-static {v1, p0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result p0

    add-int/2addr v0, p0

    :cond_28
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 7

    .line 11361
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;->start:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_c

    const/4 v4, 0x1

    .line 11362
    invoke-virtual {p1, v4, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 11364
    :cond_c
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;->end:J

    cmp-long v2, v0, v2

    if-eqz v2, :cond_16

    const/4 v2, 0x2

    .line 11365
    invoke-virtual {p1, v2, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 11367
    :cond_16
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;->count:I

    if-eqz v0, :cond_1e

    const/4 v1, 0x3

    .line 11368
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 11370
    :cond_1e
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
