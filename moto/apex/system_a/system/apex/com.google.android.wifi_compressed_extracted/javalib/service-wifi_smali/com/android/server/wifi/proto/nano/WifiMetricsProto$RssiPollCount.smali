.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RssiPollCount;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# static fields
.field private static volatile _emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RssiPollCount;


# instance fields
.field public count:I

.field public frequency:I

.field public rssi:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 6339
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 6340
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RssiPollCount;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RssiPollCount;

    return-void
.end method

.method public static emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RssiPollCount;
    .registers 2

    .line 6319
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RssiPollCount;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RssiPollCount;

    if-nez v0, :cond_17

    .line 6320
    sget-object v0, Lcom/android/wifi/x/com/google/protobuf/nano/InternalNano;->LAZY_INIT_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 6322
    :try_start_7
    sget-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RssiPollCount;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RssiPollCount;

    if-nez v1, :cond_13

    const/4 v1, 0x0

    .line 6323
    new-array v1, v1, [Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RssiPollCount;

    sput-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RssiPollCount;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RssiPollCount;

    goto :goto_13

    :catchall_11
    move-exception v1

    goto :goto_15

    .line 6325
    :cond_13
    :goto_13
    monitor-exit v0

    goto :goto_17

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_11

    throw v1

    .line 6327
    :cond_17
    :goto_17
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RssiPollCount;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RssiPollCount;

    return-object v0
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RssiPollCount;
    .registers 2

    const/4 v0, 0x0

    .line 6344
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RssiPollCount;->rssi:I

    .line 6345
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RssiPollCount;->count:I

    .line 6346
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RssiPollCount;->frequency:I

    const/4 v0, -0x1

    .line 6347
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 4

    .line 6368
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 6369
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RssiPollCount;->rssi:I

    if-eqz v1, :cond_e

    const/4 v2, 0x1

    .line 6371
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 6373
    :cond_e
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RssiPollCount;->count:I

    if-eqz v1, :cond_18

    const/4 v2, 0x2

    .line 6375
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 6377
    :cond_18
    iget p0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RssiPollCount;->frequency:I

    if-eqz p0, :cond_22

    const/4 v1, 0x3

    .line 6379
    invoke-static {v1, p0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result p0

    add-int/2addr v0, p0

    :cond_22
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 4

    .line 6354
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RssiPollCount;->rssi:I

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    .line 6355
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 6357
    :cond_8
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RssiPollCount;->count:I

    if-eqz v0, :cond_10

    const/4 v1, 0x2

    .line 6358
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 6360
    :cond_10
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RssiPollCount;->frequency:I

    if-eqz v0, :cond_18

    const/4 v1, 0x3

    .line 6361
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 6363
    :cond_18
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
