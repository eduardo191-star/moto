.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$LinkProbeFailureReasonCount;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# static fields
.field private static volatile _emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$LinkProbeFailureReasonCount;


# instance fields
.field public count:I

.field public failureReason:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 18412
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 18413
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$LinkProbeFailureReasonCount;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$LinkProbeFailureReasonCount;

    return-void
.end method

.method public static emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$LinkProbeFailureReasonCount;
    .registers 2

    .line 18395
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$LinkProbeFailureReasonCount;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$LinkProbeFailureReasonCount;

    if-nez v0, :cond_17

    .line 18396
    sget-object v0, Lcom/android/wifi/x/com/google/protobuf/nano/InternalNano;->LAZY_INIT_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 18398
    :try_start_7
    sget-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$LinkProbeFailureReasonCount;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$LinkProbeFailureReasonCount;

    if-nez v1, :cond_13

    const/4 v1, 0x0

    .line 18399
    new-array v1, v1, [Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$LinkProbeFailureReasonCount;

    sput-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$LinkProbeFailureReasonCount;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$LinkProbeFailureReasonCount;

    goto :goto_13

    :catchall_11
    move-exception v1

    goto :goto_15

    .line 18401
    :cond_13
    :goto_13
    monitor-exit v0

    goto :goto_17

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_11

    throw v1

    .line 18403
    :cond_17
    :goto_17
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$LinkProbeFailureReasonCount;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$LinkProbeFailureReasonCount;

    return-object v0
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$LinkProbeFailureReasonCount;
    .registers 2

    const/4 v0, 0x0

    .line 18417
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$LinkProbeFailureReasonCount;->failureReason:I

    .line 18418
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$LinkProbeFailureReasonCount;->count:I

    const/4 v0, -0x1

    .line 18419
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 4

    .line 18437
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 18438
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$LinkProbeFailureReasonCount;->failureReason:I

    if-eqz v1, :cond_e

    const/4 v2, 0x1

    .line 18440
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 18442
    :cond_e
    iget p0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$LinkProbeFailureReasonCount;->count:I

    if-eqz p0, :cond_18

    const/4 v1, 0x2

    .line 18444
    invoke-static {v1, p0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result p0

    add-int/2addr v0, p0

    :cond_18
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 4

    .line 18426
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$LinkProbeFailureReasonCount;->failureReason:I

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    .line 18427
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 18429
    :cond_8
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$LinkProbeFailureReasonCount;->count:I

    if-eqz v0, :cond_10

    const/4 v1, 0x2

    .line 18430
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 18432
    :cond_10
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
