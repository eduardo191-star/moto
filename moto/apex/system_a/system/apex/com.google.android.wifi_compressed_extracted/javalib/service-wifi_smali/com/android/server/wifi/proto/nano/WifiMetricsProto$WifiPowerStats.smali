.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# instance fields
.field public energyConsumedMah:D

.field public idleTimeMs:J

.field public loggingDurationMs:J

.field public monitoredRailEnergyConsumedMah:D

.field public numBytesRx:J

.field public numBytesTx:J

.field public numPacketsRx:J

.field public numPacketsTx:J

.field public rxTimeMs:J

.field public scanTimeMs:J

.field public sleepTimeMs:J

.field public txTimeMs:J

.field public wifiKernelActiveTimeMs:J


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 10315
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 10316
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;

    return-void
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;
    .registers 5

    const-wide/16 v0, 0x0

    .line 10320
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;->loggingDurationMs:J

    const-wide/16 v2, 0x0

    .line 10321
    iput-wide v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;->energyConsumedMah:D

    .line 10322
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;->idleTimeMs:J

    .line 10323
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;->rxTimeMs:J

    .line 10324
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;->txTimeMs:J

    .line 10325
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;->wifiKernelActiveTimeMs:J

    .line 10326
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;->numPacketsTx:J

    .line 10327
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;->numBytesTx:J

    .line 10328
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;->numPacketsRx:J

    .line 10329
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;->numBytesRx:J

    .line 10330
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;->sleepTimeMs:J

    .line 10331
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;->scanTimeMs:J

    .line 10332
    iput-wide v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;->monitoredRailEnergyConsumedMah:D

    const/4 v0, -0x1

    .line 10333
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 10

    .line 10386
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 10387
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;->loggingDurationMs:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_12

    const/4 v5, 0x1

    .line 10389
    invoke-static {v5, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 10391
    :cond_12
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;->energyConsumedMah:D

    invoke-static {v1, v2}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v1

    const-wide/16 v5, 0x0

    .line 10392
    invoke-static {v5, v6}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v7

    cmp-long v1, v1, v7

    if-eqz v1, :cond_2a

    const/4 v1, 0x2

    .line 10393
    iget-wide v7, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;->energyConsumedMah:D

    .line 10394
    invoke-static {v1, v7, v8}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeDoubleSize(ID)I

    move-result v1

    add-int/2addr v0, v1

    .line 10396
    :cond_2a
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;->idleTimeMs:J

    cmp-long v7, v1, v3

    if-eqz v7, :cond_36

    const/4 v7, 0x3

    .line 10398
    invoke-static {v7, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 10400
    :cond_36
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;->rxTimeMs:J

    cmp-long v7, v1, v3

    if-eqz v7, :cond_42

    const/4 v7, 0x4

    .line 10402
    invoke-static {v7, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 10404
    :cond_42
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;->txTimeMs:J

    cmp-long v7, v1, v3

    if-eqz v7, :cond_4e

    const/4 v7, 0x5

    .line 10406
    invoke-static {v7, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 10408
    :cond_4e
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;->wifiKernelActiveTimeMs:J

    cmp-long v7, v1, v3

    if-eqz v7, :cond_5a

    const/4 v7, 0x6

    .line 10410
    invoke-static {v7, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 10412
    :cond_5a
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;->numPacketsTx:J

    cmp-long v7, v1, v3

    if-eqz v7, :cond_66

    const/4 v7, 0x7

    .line 10414
    invoke-static {v7, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 10416
    :cond_66
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;->numBytesTx:J

    cmp-long v7, v1, v3

    if-eqz v7, :cond_73

    const/16 v7, 0x8

    .line 10418
    invoke-static {v7, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 10420
    :cond_73
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;->numPacketsRx:J

    cmp-long v7, v1, v3

    if-eqz v7, :cond_80

    const/16 v7, 0x9

    .line 10422
    invoke-static {v7, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 10424
    :cond_80
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;->numBytesRx:J

    cmp-long v7, v1, v3

    if-eqz v7, :cond_8d

    const/16 v7, 0xa

    .line 10426
    invoke-static {v7, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 10428
    :cond_8d
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;->sleepTimeMs:J

    cmp-long v7, v1, v3

    if-eqz v7, :cond_9a

    const/16 v7, 0xb

    .line 10430
    invoke-static {v7, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 10432
    :cond_9a
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;->scanTimeMs:J

    cmp-long v3, v1, v3

    if-eqz v3, :cond_a7

    const/16 v3, 0xc

    .line 10434
    invoke-static {v3, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 10436
    :cond_a7
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;->monitoredRailEnergyConsumedMah:D

    invoke-static {v1, v2}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v1

    .line 10437
    invoke-static {v5, v6}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v3

    cmp-long v1, v1, v3

    if-eqz v1, :cond_be

    const/16 v1, 0xd

    .line 10438
    iget-wide v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;->monitoredRailEnergyConsumedMah:D

    .line 10439
    invoke-static {v1, v2, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeDoubleSize(ID)I

    move-result p0

    add-int/2addr v0, p0

    :cond_be
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 10

    .line 10340
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;->loggingDurationMs:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_c

    const/4 v4, 0x1

    .line 10341
    invoke-virtual {p1, v4, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 10343
    :cond_c
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;->energyConsumedMah:D

    invoke-static {v0, v1}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v0

    const-wide/16 v4, 0x0

    .line 10344
    invoke-static {v4, v5}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v6

    cmp-long v0, v0, v6

    if-eqz v0, :cond_22

    const/4 v0, 0x2

    .line 10345
    iget-wide v6, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;->energyConsumedMah:D

    invoke-virtual {p1, v0, v6, v7}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeDouble(ID)V

    .line 10347
    :cond_22
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;->idleTimeMs:J

    cmp-long v6, v0, v2

    if-eqz v6, :cond_2c

    const/4 v6, 0x3

    .line 10348
    invoke-virtual {p1, v6, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 10350
    :cond_2c
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;->rxTimeMs:J

    cmp-long v6, v0, v2

    if-eqz v6, :cond_36

    const/4 v6, 0x4

    .line 10351
    invoke-virtual {p1, v6, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 10353
    :cond_36
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;->txTimeMs:J

    cmp-long v6, v0, v2

    if-eqz v6, :cond_40

    const/4 v6, 0x5

    .line 10354
    invoke-virtual {p1, v6, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 10356
    :cond_40
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;->wifiKernelActiveTimeMs:J

    cmp-long v6, v0, v2

    if-eqz v6, :cond_4a

    const/4 v6, 0x6

    .line 10357
    invoke-virtual {p1, v6, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 10359
    :cond_4a
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;->numPacketsTx:J

    cmp-long v6, v0, v2

    if-eqz v6, :cond_54

    const/4 v6, 0x7

    .line 10360
    invoke-virtual {p1, v6, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 10362
    :cond_54
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;->numBytesTx:J

    cmp-long v6, v0, v2

    if-eqz v6, :cond_5f

    const/16 v6, 0x8

    .line 10363
    invoke-virtual {p1, v6, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 10365
    :cond_5f
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;->numPacketsRx:J

    cmp-long v6, v0, v2

    if-eqz v6, :cond_6a

    const/16 v6, 0x9

    .line 10366
    invoke-virtual {p1, v6, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 10368
    :cond_6a
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;->numBytesRx:J

    cmp-long v6, v0, v2

    if-eqz v6, :cond_75

    const/16 v6, 0xa

    .line 10369
    invoke-virtual {p1, v6, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 10371
    :cond_75
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;->sleepTimeMs:J

    cmp-long v6, v0, v2

    if-eqz v6, :cond_80

    const/16 v6, 0xb

    .line 10372
    invoke-virtual {p1, v6, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 10374
    :cond_80
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;->scanTimeMs:J

    cmp-long v2, v0, v2

    if-eqz v2, :cond_8b

    const/16 v2, 0xc

    .line 10375
    invoke-virtual {p1, v2, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 10377
    :cond_8b
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;->monitoredRailEnergyConsumedMah:D

    invoke-static {v0, v1}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v0

    .line 10378
    invoke-static {v4, v5}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-eqz v0, :cond_a0

    const/16 v0, 0xd

    .line 10379
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiPowerStats;->monitoredRailEnergyConsumedMah:D

    invoke-virtual {p1, v0, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeDouble(ID)V

    .line 10381
    :cond_a0
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
