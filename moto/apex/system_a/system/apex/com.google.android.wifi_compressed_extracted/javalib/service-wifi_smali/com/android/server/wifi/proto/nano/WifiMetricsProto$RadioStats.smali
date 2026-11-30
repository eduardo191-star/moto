.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# static fields
.field private static volatile _emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;


# instance fields
.field public radioId:I

.field public totalBackgroundScanTimeMs:J

.field public totalHotspot2ScanTimeMs:J

.field public totalNanScanTimeMs:J

.field public totalPnoScanTimeMs:J

.field public totalRadioOnTimeMs:J

.field public totalRadioRxTimeMs:J

.field public totalRadioTxTimeMs:J

.field public totalRoamScanTimeMs:J

.field public totalScanTimeMs:J

.field public txTimeMsPerLevel:[I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 15025
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 15026
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;

    return-void
.end method

.method public static emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;
    .registers 2

    .line 14981
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;

    if-nez v0, :cond_17

    .line 14982
    sget-object v0, Lcom/android/wifi/x/com/google/protobuf/nano/InternalNano;->LAZY_INIT_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 14984
    :try_start_7
    sget-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;

    if-nez v1, :cond_13

    const/4 v1, 0x0

    .line 14985
    new-array v1, v1, [Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;

    sput-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;

    goto :goto_13

    :catchall_11
    move-exception v1

    goto :goto_15

    .line 14987
    :cond_13
    :goto_13
    monitor-exit v0

    goto :goto_17

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_11

    throw v1

    .line 14989
    :cond_17
    :goto_17
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;

    return-object v0
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;
    .registers 3

    const/4 v0, 0x0

    .line 15030
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;->radioId:I

    const-wide/16 v0, 0x0

    .line 15031
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;->totalRadioOnTimeMs:J

    .line 15032
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;->totalRadioTxTimeMs:J

    .line 15033
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;->totalRadioRxTimeMs:J

    .line 15034
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;->totalScanTimeMs:J

    .line 15035
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;->totalNanScanTimeMs:J

    .line 15036
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;->totalBackgroundScanTimeMs:J

    .line 15037
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;->totalRoamScanTimeMs:J

    .line 15038
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;->totalPnoScanTimeMs:J

    .line 15039
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;->totalHotspot2ScanTimeMs:J

    .line 15040
    sget-object v0, Lcom/android/wifi/x/com/google/protobuf/nano/WireFormatNano;->EMPTY_INT_ARRAY:[I

    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;->txTimeMsPerLevel:[I

    const/4 v0, -0x1

    .line 15041
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 7

    .line 15088
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 15089
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;->radioId:I

    if-eqz v1, :cond_e

    const/4 v2, 0x1

    .line 15091
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 15093
    :cond_e
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;->totalRadioOnTimeMs:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_1c

    const/4 v5, 0x2

    .line 15095
    invoke-static {v5, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 15097
    :cond_1c
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;->totalRadioTxTimeMs:J

    cmp-long v5, v1, v3

    if-eqz v5, :cond_28

    const/4 v5, 0x3

    .line 15099
    invoke-static {v5, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 15101
    :cond_28
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;->totalRadioRxTimeMs:J

    cmp-long v5, v1, v3

    if-eqz v5, :cond_34

    const/4 v5, 0x4

    .line 15103
    invoke-static {v5, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 15105
    :cond_34
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;->totalScanTimeMs:J

    cmp-long v5, v1, v3

    if-eqz v5, :cond_40

    const/4 v5, 0x5

    .line 15107
    invoke-static {v5, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 15109
    :cond_40
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;->totalNanScanTimeMs:J

    cmp-long v5, v1, v3

    if-eqz v5, :cond_4c

    const/4 v5, 0x6

    .line 15111
    invoke-static {v5, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 15113
    :cond_4c
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;->totalBackgroundScanTimeMs:J

    cmp-long v5, v1, v3

    if-eqz v5, :cond_58

    const/4 v5, 0x7

    .line 15115
    invoke-static {v5, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 15117
    :cond_58
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;->totalRoamScanTimeMs:J

    cmp-long v5, v1, v3

    if-eqz v5, :cond_65

    const/16 v5, 0x8

    .line 15119
    invoke-static {v5, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 15121
    :cond_65
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;->totalPnoScanTimeMs:J

    cmp-long v5, v1, v3

    if-eqz v5, :cond_72

    const/16 v5, 0x9

    .line 15123
    invoke-static {v5, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 15125
    :cond_72
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;->totalHotspot2ScanTimeMs:J

    cmp-long v3, v1, v3

    if-eqz v3, :cond_7f

    const/16 v3, 0xa

    .line 15127
    invoke-static {v3, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 15129
    :cond_7f
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;->txTimeMsPerLevel:[I

    if-eqz v1, :cond_9a

    array-length v1, v1

    if-lez v1, :cond_9a

    const/4 v1, 0x0

    move v2, v1

    .line 15131
    :goto_88
    iget-object v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;->txTimeMsPerLevel:[I

    array-length v4, v3

    if-ge v1, v4, :cond_97

    .line 15132
    aget v3, v3, v1

    .line 15134
    invoke-static {v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32SizeNoTag(I)I

    move-result v3

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_88

    :cond_97
    add-int/2addr v0, v2

    .line 15137
    array-length p0, v3

    add-int/2addr v0, p0

    :cond_9a
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 7

    .line 15048
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;->radioId:I

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    .line 15049
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 15051
    :cond_8
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;->totalRadioOnTimeMs:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_14

    const/4 v4, 0x2

    .line 15052
    invoke-virtual {p1, v4, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 15054
    :cond_14
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;->totalRadioTxTimeMs:J

    cmp-long v4, v0, v2

    if-eqz v4, :cond_1e

    const/4 v4, 0x3

    .line 15055
    invoke-virtual {p1, v4, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 15057
    :cond_1e
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;->totalRadioRxTimeMs:J

    cmp-long v4, v0, v2

    if-eqz v4, :cond_28

    const/4 v4, 0x4

    .line 15058
    invoke-virtual {p1, v4, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 15060
    :cond_28
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;->totalScanTimeMs:J

    cmp-long v4, v0, v2

    if-eqz v4, :cond_32

    const/4 v4, 0x5

    .line 15061
    invoke-virtual {p1, v4, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 15063
    :cond_32
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;->totalNanScanTimeMs:J

    cmp-long v4, v0, v2

    if-eqz v4, :cond_3c

    const/4 v4, 0x6

    .line 15064
    invoke-virtual {p1, v4, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 15066
    :cond_3c
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;->totalBackgroundScanTimeMs:J

    cmp-long v4, v0, v2

    if-eqz v4, :cond_46

    const/4 v4, 0x7

    .line 15067
    invoke-virtual {p1, v4, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 15069
    :cond_46
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;->totalRoamScanTimeMs:J

    cmp-long v4, v0, v2

    if-eqz v4, :cond_51

    const/16 v4, 0x8

    .line 15070
    invoke-virtual {p1, v4, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 15072
    :cond_51
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;->totalPnoScanTimeMs:J

    cmp-long v4, v0, v2

    if-eqz v4, :cond_5c

    const/16 v4, 0x9

    .line 15073
    invoke-virtual {p1, v4, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 15075
    :cond_5c
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;->totalHotspot2ScanTimeMs:J

    cmp-long v2, v0, v2

    if-eqz v2, :cond_67

    const/16 v2, 0xa

    .line 15076
    invoke-virtual {p1, v2, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 15078
    :cond_67
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;->txTimeMsPerLevel:[I

    if-eqz v0, :cond_7e

    array-length v0, v0

    if-lez v0, :cond_7e

    const/4 v0, 0x0

    .line 15079
    :goto_6f
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RadioStats;->txTimeMsPerLevel:[I

    array-length v2, v1

    if-ge v0, v2, :cond_7e

    const/16 v2, 0xb

    .line 15080
    aget v1, v1, v0

    invoke-virtual {p1, v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_6f

    .line 15083
    :cond_7e
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
