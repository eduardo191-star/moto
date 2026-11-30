.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$ExperimentProbeCounts;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# static fields
.field private static volatile _emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$ExperimentProbeCounts;


# instance fields
.field public experimentId:Ljava/lang/String;

.field public probeCount:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 18520
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 18521
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$ExperimentProbeCounts;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$ExperimentProbeCounts;

    return-void
.end method

.method public static emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$ExperimentProbeCounts;
    .registers 2

    .line 18503
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$ExperimentProbeCounts;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$ExperimentProbeCounts;

    if-nez v0, :cond_17

    .line 18504
    sget-object v0, Lcom/android/wifi/x/com/google/protobuf/nano/InternalNano;->LAZY_INIT_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 18506
    :try_start_7
    sget-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$ExperimentProbeCounts;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$ExperimentProbeCounts;

    if-nez v1, :cond_13

    const/4 v1, 0x0

    .line 18507
    new-array v1, v1, [Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$ExperimentProbeCounts;

    sput-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$ExperimentProbeCounts;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$ExperimentProbeCounts;

    goto :goto_13

    :catchall_11
    move-exception v1

    goto :goto_15

    .line 18509
    :cond_13
    :goto_13
    monitor-exit v0

    goto :goto_17

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_11

    throw v1

    .line 18511
    :cond_17
    :goto_17
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$ExperimentProbeCounts;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$ExperimentProbeCounts;

    return-object v0
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$ExperimentProbeCounts;
    .registers 2

    .line 18525
    const-string v0, ""

    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$ExperimentProbeCounts;->experimentId:Ljava/lang/String;

    const/4 v0, 0x0

    .line 18526
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$ExperimentProbeCounts;->probeCount:I

    const/4 v0, -0x1

    .line 18527
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 4

    .line 18545
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 18546
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$ExperimentProbeCounts;->experimentId:Ljava/lang/String;

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_16

    const/4 v1, 0x1

    .line 18547
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$ExperimentProbeCounts;->experimentId:Ljava/lang/String;

    .line 18548
    invoke-static {v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeStringSize(ILjava/lang/String;)I

    move-result v1

    add-int/2addr v0, v1

    .line 18550
    :cond_16
    iget p0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$ExperimentProbeCounts;->probeCount:I

    if-eqz p0, :cond_20

    const/4 v1, 0x2

    .line 18552
    invoke-static {v1, p0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result p0

    add-int/2addr v0, p0

    :cond_20
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 4

    .line 18534
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$ExperimentProbeCounts;->experimentId:Ljava/lang/String;

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10

    const/4 v0, 0x1

    .line 18535
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$ExperimentProbeCounts;->experimentId:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeString(ILjava/lang/String;)V

    .line 18537
    :cond_10
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$LinkProbeStats$ExperimentProbeCounts;->probeCount:I

    if-eqz v0, :cond_18

    const/4 v1, 0x2

    .line 18538
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 18540
    :cond_18
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
