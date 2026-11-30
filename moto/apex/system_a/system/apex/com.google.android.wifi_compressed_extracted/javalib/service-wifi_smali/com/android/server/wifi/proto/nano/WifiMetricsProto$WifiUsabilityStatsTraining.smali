.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsTraining;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# static fields
.field private static volatile _emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsTraining;


# instance fields
.field public captureStartTimestampSecs:J

.field public dataCaptureType:I

.field public storeTimeOffsetMs:J

.field public trainingData:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$TrainingData;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 16340
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 16341
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsTraining;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsTraining;

    return-void
.end method

.method public static emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsTraining;
    .registers 2

    .line 16317
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsTraining;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsTraining;

    if-nez v0, :cond_17

    .line 16318
    sget-object v0, Lcom/android/wifi/x/com/google/protobuf/nano/InternalNano;->LAZY_INIT_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 16320
    :try_start_7
    sget-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsTraining;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsTraining;

    if-nez v1, :cond_13

    const/4 v1, 0x0

    .line 16321
    new-array v1, v1, [Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsTraining;

    sput-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsTraining;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsTraining;

    goto :goto_13

    :catchall_11
    move-exception v1

    goto :goto_15

    .line 16323
    :cond_13
    :goto_13
    monitor-exit v0

    goto :goto_17

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_11

    throw v1

    .line 16325
    :cond_17
    :goto_17
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsTraining;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsTraining;

    return-object v0
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsTraining;
    .registers 4

    const/4 v0, 0x0

    .line 16345
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsTraining;->dataCaptureType:I

    const-wide/16 v0, 0x0

    .line 16346
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsTraining;->captureStartTimestampSecs:J

    const/4 v2, 0x0

    .line 16347
    iput-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsTraining;->trainingData:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$TrainingData;

    .line 16348
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsTraining;->storeTimeOffsetMs:J

    const/4 v0, -0x1

    .line 16349
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 7

    .line 16373
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 16374
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsTraining;->dataCaptureType:I

    if-eqz v1, :cond_e

    const/4 v2, 0x1

    .line 16376
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 16378
    :cond_e
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsTraining;->captureStartTimestampSecs:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_1c

    const/4 v5, 0x2

    .line 16380
    invoke-static {v5, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 16382
    :cond_1c
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsTraining;->trainingData:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$TrainingData;

    if-eqz v1, :cond_26

    const/4 v2, 0x3

    .line 16384
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v1

    add-int/2addr v0, v1

    .line 16386
    :cond_26
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsTraining;->storeTimeOffsetMs:J

    cmp-long p0, v1, v3

    if-eqz p0, :cond_32

    const/4 p0, 0x4

    .line 16388
    invoke-static {p0, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result p0

    add-int/2addr v0, p0

    :cond_32
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 7

    .line 16356
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsTraining;->dataCaptureType:I

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    .line 16357
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 16359
    :cond_8
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsTraining;->captureStartTimestampSecs:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_14

    const/4 v4, 0x2

    .line 16360
    invoke-virtual {p1, v4, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 16362
    :cond_14
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsTraining;->trainingData:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$TrainingData;

    if-eqz v0, :cond_1c

    const/4 v1, 0x3

    .line 16363
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    .line 16365
    :cond_1c
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiUsabilityStatsTraining;->storeTimeOffsetMs:J

    cmp-long v2, v0, v2

    if-eqz v2, :cond_26

    const/4 v2, 0x4

    .line 16366
    invoke-virtual {p1, v2, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 16368
    :cond_26
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
