.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$AlertReasonCount;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# static fields
.field private static volatile _emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$AlertReasonCount;


# instance fields
.field public count:I

.field public reason:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 6450
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 6451
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$AlertReasonCount;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$AlertReasonCount;

    return-void
.end method

.method public static emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$AlertReasonCount;
    .registers 2

    .line 6433
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$AlertReasonCount;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$AlertReasonCount;

    if-nez v0, :cond_17

    .line 6434
    sget-object v0, Lcom/android/wifi/x/com/google/protobuf/nano/InternalNano;->LAZY_INIT_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 6436
    :try_start_7
    sget-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$AlertReasonCount;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$AlertReasonCount;

    if-nez v1, :cond_13

    const/4 v1, 0x0

    .line 6437
    new-array v1, v1, [Lcom/android/server/wifi/proto/nano/WifiMetricsProto$AlertReasonCount;

    sput-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$AlertReasonCount;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$AlertReasonCount;

    goto :goto_13

    :catchall_11
    move-exception v1

    goto :goto_15

    .line 6439
    :cond_13
    :goto_13
    monitor-exit v0

    goto :goto_17

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_11

    throw v1

    .line 6441
    :cond_17
    :goto_17
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$AlertReasonCount;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$AlertReasonCount;

    return-object v0
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$AlertReasonCount;
    .registers 2

    const/4 v0, 0x0

    .line 6455
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$AlertReasonCount;->reason:I

    .line 6456
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$AlertReasonCount;->count:I

    const/4 v0, -0x1

    .line 6457
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 4

    .line 6475
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 6476
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$AlertReasonCount;->reason:I

    if-eqz v1, :cond_e

    const/4 v2, 0x1

    .line 6478
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 6480
    :cond_e
    iget p0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$AlertReasonCount;->count:I

    if-eqz p0, :cond_18

    const/4 v1, 0x2

    .line 6482
    invoke-static {v1, p0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result p0

    add-int/2addr v0, p0

    :cond_18
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 4

    .line 6464
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$AlertReasonCount;->reason:I

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    .line 6465
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 6467
    :cond_8
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$AlertReasonCount;->count:I

    if-eqz v0, :cond_10

    const/4 v1, 0x2

    .line 6468
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 6470
    :cond_10
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
