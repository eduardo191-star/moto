.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog$DppFailureStatusHistogramBucket;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# static fields
.field private static volatile _emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog$DppFailureStatusHistogramBucket;


# instance fields
.field public count:I

.field public dppStatusType:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 17497
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 17498
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog$DppFailureStatusHistogramBucket;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog$DppFailureStatusHistogramBucket;

    return-void
.end method

.method public static emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog$DppFailureStatusHistogramBucket;
    .registers 2

    .line 17480
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog$DppFailureStatusHistogramBucket;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog$DppFailureStatusHistogramBucket;

    if-nez v0, :cond_17

    .line 17481
    sget-object v0, Lcom/android/wifi/x/com/google/protobuf/nano/InternalNano;->LAZY_INIT_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 17483
    :try_start_7
    sget-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog$DppFailureStatusHistogramBucket;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog$DppFailureStatusHistogramBucket;

    if-nez v1, :cond_13

    const/4 v1, 0x0

    .line 17484
    new-array v1, v1, [Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog$DppFailureStatusHistogramBucket;

    sput-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog$DppFailureStatusHistogramBucket;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog$DppFailureStatusHistogramBucket;

    goto :goto_13

    :catchall_11
    move-exception v1

    goto :goto_15

    .line 17486
    :cond_13
    :goto_13
    monitor-exit v0

    goto :goto_17

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_11

    throw v1

    .line 17488
    :cond_17
    :goto_17
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog$DppFailureStatusHistogramBucket;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog$DppFailureStatusHistogramBucket;

    return-object v0
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog$DppFailureStatusHistogramBucket;
    .registers 2

    const/4 v0, 0x0

    .line 17502
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog$DppFailureStatusHistogramBucket;->dppStatusType:I

    .line 17503
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog$DppFailureStatusHistogramBucket;->count:I

    const/4 v0, -0x1

    .line 17504
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 4

    .line 17522
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 17523
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog$DppFailureStatusHistogramBucket;->dppStatusType:I

    if-eqz v1, :cond_e

    const/4 v2, 0x1

    .line 17525
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 17527
    :cond_e
    iget p0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog$DppFailureStatusHistogramBucket;->count:I

    if-eqz p0, :cond_18

    const/4 v1, 0x2

    .line 17529
    invoke-static {v1, p0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result p0

    add-int/2addr v0, p0

    :cond_18
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 4

    .line 17511
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog$DppFailureStatusHistogramBucket;->dppStatusType:I

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    .line 17512
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 17514
    :cond_8
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog$DppFailureStatusHistogramBucket;->count:I

    if-eqz v0, :cond_10

    const/4 v1, 0x2

    .line 17515
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 17517
    :cond_10
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
