.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ScanResultWithSameFreq;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# static fields
.field private static volatile _emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ScanResultWithSameFreq;


# instance fields
.field public frequencyMhz:I

.field public rssi:I

.field public scanResultTimestampMicros:J


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 15913
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 15914
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ScanResultWithSameFreq;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ScanResultWithSameFreq;

    return-void
.end method

.method public static emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ScanResultWithSameFreq;
    .registers 2

    .line 15893
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ScanResultWithSameFreq;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ScanResultWithSameFreq;

    if-nez v0, :cond_17

    .line 15894
    sget-object v0, Lcom/android/wifi/x/com/google/protobuf/nano/InternalNano;->LAZY_INIT_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 15896
    :try_start_7
    sget-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ScanResultWithSameFreq;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ScanResultWithSameFreq;

    if-nez v1, :cond_13

    const/4 v1, 0x0

    .line 15897
    new-array v1, v1, [Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ScanResultWithSameFreq;

    sput-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ScanResultWithSameFreq;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ScanResultWithSameFreq;

    goto :goto_13

    :catchall_11
    move-exception v1

    goto :goto_15

    .line 15899
    :cond_13
    :goto_13
    monitor-exit v0

    goto :goto_17

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_11

    throw v1

    .line 15901
    :cond_17
    :goto_17
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ScanResultWithSameFreq;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ScanResultWithSameFreq;

    return-object v0
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ScanResultWithSameFreq;
    .registers 3

    const-wide/16 v0, 0x0

    .line 15918
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ScanResultWithSameFreq;->scanResultTimestampMicros:J

    const/4 v0, 0x0

    .line 15919
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ScanResultWithSameFreq;->rssi:I

    .line 15920
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ScanResultWithSameFreq;->frequencyMhz:I

    const/4 v0, -0x1

    .line 15921
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 6

    .line 15942
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 15943
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ScanResultWithSameFreq;->scanResultTimestampMicros:J

    const-wide/16 v3, 0x0

    cmp-long v3, v1, v3

    if-eqz v3, :cond_12

    const/4 v3, 0x1

    .line 15945
    invoke-static {v3, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 15947
    :cond_12
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ScanResultWithSameFreq;->rssi:I

    if-eqz v1, :cond_1c

    const/4 v2, 0x2

    .line 15949
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 15951
    :cond_1c
    iget p0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ScanResultWithSameFreq;->frequencyMhz:I

    if-eqz p0, :cond_26

    const/4 v1, 0x3

    .line 15953
    invoke-static {v1, p0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result p0

    add-int/2addr v0, p0

    :cond_26
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 6

    .line 15928
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ScanResultWithSameFreq;->scanResultTimestampMicros:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-eqz v2, :cond_c

    const/4 v2, 0x1

    .line 15929
    invoke-virtual {p1, v2, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 15931
    :cond_c
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ScanResultWithSameFreq;->rssi:I

    if-eqz v0, :cond_14

    const/4 v1, 0x2

    .line 15932
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 15934
    :cond_14
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ScanResultWithSameFreq;->frequencyMhz:I

    if-eqz v0, :cond_1c

    const/4 v1, 0x3

    .line 15935
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 15937
    :cond_1c
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
