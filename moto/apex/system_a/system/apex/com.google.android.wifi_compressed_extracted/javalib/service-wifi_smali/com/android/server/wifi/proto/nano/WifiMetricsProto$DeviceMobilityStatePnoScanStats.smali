.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$DeviceMobilityStatePnoScanStats;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# static fields
.field private static volatile _emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$DeviceMobilityStatePnoScanStats;


# instance fields
.field public deviceMobilityState:I

.field public numTimesEnteredState:I

.field public pnoDurationMs:J

.field public totalDurationMs:J


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 16478
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 16479
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$DeviceMobilityStatePnoScanStats;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$DeviceMobilityStatePnoScanStats;

    return-void
.end method

.method public static emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$DeviceMobilityStatePnoScanStats;
    .registers 2

    .line 16455
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$DeviceMobilityStatePnoScanStats;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$DeviceMobilityStatePnoScanStats;

    if-nez v0, :cond_17

    .line 16456
    sget-object v0, Lcom/android/wifi/x/com/google/protobuf/nano/InternalNano;->LAZY_INIT_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 16458
    :try_start_7
    sget-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$DeviceMobilityStatePnoScanStats;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$DeviceMobilityStatePnoScanStats;

    if-nez v1, :cond_13

    const/4 v1, 0x0

    .line 16459
    new-array v1, v1, [Lcom/android/server/wifi/proto/nano/WifiMetricsProto$DeviceMobilityStatePnoScanStats;

    sput-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$DeviceMobilityStatePnoScanStats;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$DeviceMobilityStatePnoScanStats;

    goto :goto_13

    :catchall_11
    move-exception v1

    goto :goto_15

    .line 16461
    :cond_13
    :goto_13
    monitor-exit v0

    goto :goto_17

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_11

    throw v1

    .line 16463
    :cond_17
    :goto_17
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$DeviceMobilityStatePnoScanStats;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$DeviceMobilityStatePnoScanStats;

    return-object v0
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$DeviceMobilityStatePnoScanStats;
    .registers 3

    const/4 v0, 0x0

    .line 16483
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$DeviceMobilityStatePnoScanStats;->deviceMobilityState:I

    .line 16484
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$DeviceMobilityStatePnoScanStats;->numTimesEnteredState:I

    const-wide/16 v0, 0x0

    .line 16485
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$DeviceMobilityStatePnoScanStats;->totalDurationMs:J

    .line 16486
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$DeviceMobilityStatePnoScanStats;->pnoDurationMs:J

    const/4 v0, -0x1

    .line 16487
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 7

    .line 16511
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 16512
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$DeviceMobilityStatePnoScanStats;->deviceMobilityState:I

    if-eqz v1, :cond_e

    const/4 v2, 0x1

    .line 16514
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 16516
    :cond_e
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$DeviceMobilityStatePnoScanStats;->numTimesEnteredState:I

    if-eqz v1, :cond_18

    const/4 v2, 0x2

    .line 16518
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 16520
    :cond_18
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$DeviceMobilityStatePnoScanStats;->totalDurationMs:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_26

    const/4 v5, 0x3

    .line 16522
    invoke-static {v5, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 16524
    :cond_26
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$DeviceMobilityStatePnoScanStats;->pnoDurationMs:J

    cmp-long p0, v1, v3

    if-eqz p0, :cond_32

    const/4 p0, 0x4

    .line 16526
    invoke-static {p0, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result p0

    add-int/2addr v0, p0

    :cond_32
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 7

    .line 16494
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$DeviceMobilityStatePnoScanStats;->deviceMobilityState:I

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    .line 16495
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 16497
    :cond_8
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$DeviceMobilityStatePnoScanStats;->numTimesEnteredState:I

    if-eqz v0, :cond_10

    const/4 v1, 0x2

    .line 16498
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 16500
    :cond_10
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$DeviceMobilityStatePnoScanStats;->totalDurationMs:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_1c

    const/4 v4, 0x3

    .line 16501
    invoke-virtual {p1, v4, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 16503
    :cond_1c
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$DeviceMobilityStatePnoScanStats;->pnoDurationMs:J

    cmp-long v2, v0, v2

    if-eqz v2, :cond_26

    const/4 v2, 0x4

    .line 16504
    invoke-virtual {p1, v2, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 16506
    :cond_26
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
