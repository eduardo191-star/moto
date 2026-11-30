.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ContentionTimeStats;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# static fields
.field private static volatile _emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ContentionTimeStats;


# instance fields
.field public accessCategory:I

.field public contentionNumSamples:J

.field public contentionTimeAvgMicros:J

.field public contentionTimeMaxMicros:J

.field public contentionTimeMinMicros:J


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 14433
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 14434
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ContentionTimeStats;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ContentionTimeStats;

    return-void
.end method

.method public static emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ContentionTimeStats;
    .registers 2

    .line 14407
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ContentionTimeStats;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ContentionTimeStats;

    if-nez v0, :cond_17

    .line 14408
    sget-object v0, Lcom/android/wifi/x/com/google/protobuf/nano/InternalNano;->LAZY_INIT_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 14410
    :try_start_7
    sget-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ContentionTimeStats;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ContentionTimeStats;

    if-nez v1, :cond_13

    const/4 v1, 0x0

    .line 14411
    new-array v1, v1, [Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ContentionTimeStats;

    sput-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ContentionTimeStats;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ContentionTimeStats;

    goto :goto_13

    :catchall_11
    move-exception v1

    goto :goto_15

    .line 14413
    :cond_13
    :goto_13
    monitor-exit v0

    goto :goto_17

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_11

    throw v1

    .line 14415
    :cond_17
    :goto_17
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ContentionTimeStats;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ContentionTimeStats;

    return-object v0
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ContentionTimeStats;
    .registers 3

    const/4 v0, 0x0

    .line 14438
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ContentionTimeStats;->accessCategory:I

    const-wide/16 v0, 0x0

    .line 14439
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ContentionTimeStats;->contentionTimeMinMicros:J

    .line 14440
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ContentionTimeStats;->contentionTimeMaxMicros:J

    .line 14441
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ContentionTimeStats;->contentionTimeAvgMicros:J

    .line 14442
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ContentionTimeStats;->contentionNumSamples:J

    const/4 v0, -0x1

    .line 14443
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 7

    .line 14470
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 14471
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ContentionTimeStats;->accessCategory:I

    if-eqz v1, :cond_e

    const/4 v2, 0x1

    .line 14473
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 14475
    :cond_e
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ContentionTimeStats;->contentionTimeMinMicros:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_1c

    const/4 v5, 0x2

    .line 14477
    invoke-static {v5, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 14479
    :cond_1c
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ContentionTimeStats;->contentionTimeMaxMicros:J

    cmp-long v5, v1, v3

    if-eqz v5, :cond_28

    const/4 v5, 0x3

    .line 14481
    invoke-static {v5, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 14483
    :cond_28
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ContentionTimeStats;->contentionTimeAvgMicros:J

    cmp-long v5, v1, v3

    if-eqz v5, :cond_34

    const/4 v5, 0x4

    .line 14485
    invoke-static {v5, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 14487
    :cond_34
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ContentionTimeStats;->contentionNumSamples:J

    cmp-long p0, v1, v3

    if-eqz p0, :cond_40

    const/4 p0, 0x5

    .line 14489
    invoke-static {p0, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result p0

    add-int/2addr v0, p0

    :cond_40
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 7

    .line 14450
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ContentionTimeStats;->accessCategory:I

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    .line 14451
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 14453
    :cond_8
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ContentionTimeStats;->contentionTimeMinMicros:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_14

    const/4 v4, 0x2

    .line 14454
    invoke-virtual {p1, v4, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 14456
    :cond_14
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ContentionTimeStats;->contentionTimeMaxMicros:J

    cmp-long v4, v0, v2

    if-eqz v4, :cond_1e

    const/4 v4, 0x3

    .line 14457
    invoke-virtual {p1, v4, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 14459
    :cond_1e
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ContentionTimeStats;->contentionTimeAvgMicros:J

    cmp-long v4, v0, v2

    if-eqz v4, :cond_28

    const/4 v4, 0x4

    .line 14460
    invoke-virtual {p1, v4, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 14462
    :cond_28
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ContentionTimeStats;->contentionNumSamples:J

    cmp-long v2, v0, v2

    if-eqz v2, :cond_32

    const/4 v2, 0x5

    .line 14463
    invoke-virtual {p1, v2, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 14465
    :cond_32
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
