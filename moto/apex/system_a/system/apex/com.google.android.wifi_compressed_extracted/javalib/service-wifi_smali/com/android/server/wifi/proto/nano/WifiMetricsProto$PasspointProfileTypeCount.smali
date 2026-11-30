.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PasspointProfileTypeCount;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# static fields
.field private static volatile _emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PasspointProfileTypeCount;


# instance fields
.field public count:I

.field public eapMethodType:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 12820
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 12821
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PasspointProfileTypeCount;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PasspointProfileTypeCount;

    return-void
.end method

.method public static emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PasspointProfileTypeCount;
    .registers 2

    .line 12803
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PasspointProfileTypeCount;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PasspointProfileTypeCount;

    if-nez v0, :cond_17

    .line 12804
    sget-object v0, Lcom/android/wifi/x/com/google/protobuf/nano/InternalNano;->LAZY_INIT_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 12806
    :try_start_7
    sget-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PasspointProfileTypeCount;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PasspointProfileTypeCount;

    if-nez v1, :cond_13

    const/4 v1, 0x0

    .line 12807
    new-array v1, v1, [Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PasspointProfileTypeCount;

    sput-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PasspointProfileTypeCount;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PasspointProfileTypeCount;

    goto :goto_13

    :catchall_11
    move-exception v1

    goto :goto_15

    .line 12809
    :cond_13
    :goto_13
    monitor-exit v0

    goto :goto_17

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_11

    throw v1

    .line 12811
    :cond_17
    :goto_17
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PasspointProfileTypeCount;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PasspointProfileTypeCount;

    return-object v0
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PasspointProfileTypeCount;
    .registers 2

    const/4 v0, 0x0

    .line 12825
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PasspointProfileTypeCount;->eapMethodType:I

    .line 12826
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PasspointProfileTypeCount;->count:I

    const/4 v0, -0x1

    .line 12827
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 4

    .line 12845
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 12846
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PasspointProfileTypeCount;->eapMethodType:I

    if-eqz v1, :cond_e

    const/4 v2, 0x1

    .line 12848
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 12850
    :cond_e
    iget p0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PasspointProfileTypeCount;->count:I

    if-eqz p0, :cond_18

    const/4 v1, 0x2

    .line 12852
    invoke-static {v1, p0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result p0

    add-int/2addr v0, p0

    :cond_18
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 4

    .line 12834
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PasspointProfileTypeCount;->eapMethodType:I

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    .line 12835
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 12837
    :cond_8
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PasspointProfileTypeCount;->count:I

    if-eqz v0, :cond_10

    const/4 v1, 0x2

    .line 12838
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 12840
    :cond_10
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
