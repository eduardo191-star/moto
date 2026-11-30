.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# static fields
.field private static volatile _emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;


# instance fields
.field public count:I

.field public end:I

.field public start:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 18192
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 18193
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    return-void
.end method

.method public static emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;
    .registers 2

    .line 18172
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    if-nez v0, :cond_17

    .line 18173
    sget-object v0, Lcom/android/wifi/x/com/google/protobuf/nano/InternalNano;->LAZY_INIT_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 18175
    :try_start_7
    sget-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    if-nez v1, :cond_13

    const/4 v1, 0x0

    .line 18176
    new-array v1, v1, [Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    sput-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    goto :goto_13

    :catchall_11
    move-exception v1

    goto :goto_15

    .line 18178
    :cond_13
    :goto_13
    monitor-exit v0

    goto :goto_17

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_11

    throw v1

    .line 18180
    :cond_17
    :goto_17
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    return-object v0
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;
    .registers 2

    const/4 v0, 0x0

    .line 18197
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;->start:I

    .line 18198
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;->end:I

    .line 18199
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;->count:I

    const/4 v0, -0x1

    .line 18200
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 4

    .line 18221
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 18222
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;->start:I

    if-eqz v1, :cond_e

    const/4 v2, 0x1

    .line 18224
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 18226
    :cond_e
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;->end:I

    if-eqz v1, :cond_18

    const/4 v2, 0x2

    .line 18228
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 18230
    :cond_18
    iget p0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;->count:I

    if-eqz p0, :cond_22

    const/4 v1, 0x3

    .line 18232
    invoke-static {v1, p0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result p0

    add-int/2addr v0, p0

    :cond_22
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 4

    .line 18207
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;->start:I

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    .line 18208
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 18210
    :cond_8
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;->end:I

    if-eqz v0, :cond_10

    const/4 v1, 0x2

    .line 18211
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 18213
    :cond_10
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;->count:I

    if-eqz v0, :cond_18

    const/4 v1, 0x3

    .line 18214
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 18216
    :cond_18
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
