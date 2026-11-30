.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# static fields
.field private static volatile _emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;


# instance fields
.field public count:I

.field public end:J

.field public start:J


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 8028
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 8029
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    return-void
.end method

.method public static emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;
    .registers 2

    .line 8008
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    if-nez v0, :cond_17

    .line 8009
    sget-object v0, Lcom/android/wifi/x/com/google/protobuf/nano/InternalNano;->LAZY_INIT_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 8011
    :try_start_7
    sget-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    if-nez v1, :cond_13

    const/4 v1, 0x0

    .line 8012
    new-array v1, v1, [Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    sput-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    goto :goto_13

    :catchall_11
    move-exception v1

    goto :goto_15

    .line 8014
    :cond_13
    :goto_13
    monitor-exit v0

    goto :goto_17

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_11

    throw v1

    .line 8016
    :cond_17
    :goto_17
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    return-object v0
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;
    .registers 3

    const-wide/16 v0, 0x0

    .line 8033
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;->start:J

    .line 8034
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;->end:J

    const/4 v0, 0x0

    .line 8035
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;->count:I

    const/4 v0, -0x1

    .line 8036
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 7

    .line 8057
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 8058
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;->start:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_12

    const/4 v5, 0x1

    .line 8060
    invoke-static {v5, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 8062
    :cond_12
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;->end:J

    cmp-long v3, v1, v3

    if-eqz v3, :cond_1e

    const/4 v3, 0x2

    .line 8064
    invoke-static {v3, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 8066
    :cond_1e
    iget p0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;->count:I

    if-eqz p0, :cond_28

    const/4 v1, 0x3

    .line 8068
    invoke-static {v1, p0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result p0

    add-int/2addr v0, p0

    :cond_28
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 7

    .line 8043
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;->start:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_c

    const/4 v4, 0x1

    .line 8044
    invoke-virtual {p1, v4, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 8046
    :cond_c
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;->end:J

    cmp-long v2, v0, v2

    if-eqz v2, :cond_16

    const/4 v2, 0x2

    .line 8047
    invoke-virtual {p1, v2, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 8049
    :cond_16
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;->count:I

    if-eqz v0, :cond_1e

    const/4 v1, 0x3

    .line 8050
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 8052
    :cond_1e
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
