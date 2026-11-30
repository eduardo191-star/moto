.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiConfigStoreIO$DurationBucket;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# static fields
.field private static volatile _emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiConfigStoreIO$DurationBucket;


# instance fields
.field public count:I

.field public rangeEndMs:I

.field public rangeStartMs:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 17930
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 17931
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiConfigStoreIO$DurationBucket;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiConfigStoreIO$DurationBucket;

    return-void
.end method

.method public static emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiConfigStoreIO$DurationBucket;
    .registers 2

    .line 17910
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiConfigStoreIO$DurationBucket;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiConfigStoreIO$DurationBucket;

    if-nez v0, :cond_17

    .line 17911
    sget-object v0, Lcom/android/wifi/x/com/google/protobuf/nano/InternalNano;->LAZY_INIT_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 17913
    :try_start_7
    sget-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiConfigStoreIO$DurationBucket;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiConfigStoreIO$DurationBucket;

    if-nez v1, :cond_13

    const/4 v1, 0x0

    .line 17914
    new-array v1, v1, [Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiConfigStoreIO$DurationBucket;

    sput-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiConfigStoreIO$DurationBucket;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiConfigStoreIO$DurationBucket;

    goto :goto_13

    :catchall_11
    move-exception v1

    goto :goto_15

    .line 17916
    :cond_13
    :goto_13
    monitor-exit v0

    goto :goto_17

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_11

    throw v1

    .line 17918
    :cond_17
    :goto_17
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiConfigStoreIO$DurationBucket;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiConfigStoreIO$DurationBucket;

    return-object v0
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiConfigStoreIO$DurationBucket;
    .registers 2

    const/4 v0, 0x0

    .line 17935
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiConfigStoreIO$DurationBucket;->rangeStartMs:I

    .line 17936
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiConfigStoreIO$DurationBucket;->rangeEndMs:I

    .line 17937
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiConfigStoreIO$DurationBucket;->count:I

    const/4 v0, -0x1

    .line 17938
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 4

    .line 17959
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 17960
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiConfigStoreIO$DurationBucket;->rangeStartMs:I

    if-eqz v1, :cond_e

    const/4 v2, 0x1

    .line 17962
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 17964
    :cond_e
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiConfigStoreIO$DurationBucket;->rangeEndMs:I

    if-eqz v1, :cond_18

    const/4 v2, 0x2

    .line 17966
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 17968
    :cond_18
    iget p0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiConfigStoreIO$DurationBucket;->count:I

    if-eqz p0, :cond_22

    const/4 v1, 0x3

    .line 17970
    invoke-static {v1, p0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result p0

    add-int/2addr v0, p0

    :cond_22
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 4

    .line 17945
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiConfigStoreIO$DurationBucket;->rangeStartMs:I

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    .line 17946
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 17948
    :cond_8
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiConfigStoreIO$DurationBucket;->rangeEndMs:I

    if-eqz v0, :cond_10

    const/4 v1, 0x2

    .line 17949
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 17951
    :cond_10
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiConfigStoreIO$DurationBucket;->count:I

    if-eqz v0, :cond_18

    const/4 v1, 0x3

    .line 17952
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 17954
    :cond_18
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
