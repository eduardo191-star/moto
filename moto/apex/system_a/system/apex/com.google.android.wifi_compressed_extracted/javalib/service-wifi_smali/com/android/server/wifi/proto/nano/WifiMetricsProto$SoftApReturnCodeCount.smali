.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApReturnCodeCount;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# static fields
.field private static volatile _emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApReturnCodeCount;


# instance fields
.field public count:I

.field public returnCode:I

.field public startResult:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 7000
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 7001
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApReturnCodeCount;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApReturnCodeCount;

    return-void
.end method

.method public static emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApReturnCodeCount;
    .registers 2

    .line 6980
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApReturnCodeCount;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApReturnCodeCount;

    if-nez v0, :cond_17

    .line 6981
    sget-object v0, Lcom/android/wifi/x/com/google/protobuf/nano/InternalNano;->LAZY_INIT_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 6983
    :try_start_7
    sget-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApReturnCodeCount;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApReturnCodeCount;

    if-nez v1, :cond_13

    const/4 v1, 0x0

    .line 6984
    new-array v1, v1, [Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApReturnCodeCount;

    sput-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApReturnCodeCount;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApReturnCodeCount;

    goto :goto_13

    :catchall_11
    move-exception v1

    goto :goto_15

    .line 6986
    :cond_13
    :goto_13
    monitor-exit v0

    goto :goto_17

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_11

    throw v1

    .line 6988
    :cond_17
    :goto_17
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApReturnCodeCount;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApReturnCodeCount;

    return-object v0
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApReturnCodeCount;
    .registers 2

    const/4 v0, 0x0

    .line 7005
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApReturnCodeCount;->returnCode:I

    .line 7006
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApReturnCodeCount;->count:I

    .line 7007
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApReturnCodeCount;->startResult:I

    const/4 v0, -0x1

    .line 7008
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 4

    .line 7029
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 7030
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApReturnCodeCount;->returnCode:I

    if-eqz v1, :cond_e

    const/4 v2, 0x1

    .line 7032
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 7034
    :cond_e
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApReturnCodeCount;->count:I

    if-eqz v1, :cond_18

    const/4 v2, 0x2

    .line 7036
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 7038
    :cond_18
    iget p0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApReturnCodeCount;->startResult:I

    if-eqz p0, :cond_22

    const/4 v1, 0x3

    .line 7040
    invoke-static {v1, p0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result p0

    add-int/2addr v0, p0

    :cond_22
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 4

    .line 7015
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApReturnCodeCount;->returnCode:I

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    .line 7016
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 7018
    :cond_8
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApReturnCodeCount;->count:I

    if-eqz v0, :cond_10

    const/4 v1, 0x2

    .line 7019
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 7021
    :cond_10
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApReturnCodeCount;->startResult:I

    if-eqz v0, :cond_18

    const/4 v1, 0x3

    .line 7022
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 7024
    :cond_18
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
