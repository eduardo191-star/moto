.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectToNetworkNotificationAndActionCount;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# static fields
.field private static volatile _emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectToNetworkNotificationAndActionCount;


# instance fields
.field public action:I

.field public count:I

.field public notification:I

.field public recommender:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 9819
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 9820
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectToNetworkNotificationAndActionCount;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectToNetworkNotificationAndActionCount;

    return-void
.end method

.method public static emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectToNetworkNotificationAndActionCount;
    .registers 2

    .line 9796
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectToNetworkNotificationAndActionCount;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectToNetworkNotificationAndActionCount;

    if-nez v0, :cond_17

    .line 9797
    sget-object v0, Lcom/android/wifi/x/com/google/protobuf/nano/InternalNano;->LAZY_INIT_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 9799
    :try_start_7
    sget-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectToNetworkNotificationAndActionCount;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectToNetworkNotificationAndActionCount;

    if-nez v1, :cond_13

    const/4 v1, 0x0

    .line 9800
    new-array v1, v1, [Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectToNetworkNotificationAndActionCount;

    sput-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectToNetworkNotificationAndActionCount;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectToNetworkNotificationAndActionCount;

    goto :goto_13

    :catchall_11
    move-exception v1

    goto :goto_15

    .line 9802
    :cond_13
    :goto_13
    monitor-exit v0

    goto :goto_17

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_11

    throw v1

    .line 9804
    :cond_17
    :goto_17
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectToNetworkNotificationAndActionCount;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectToNetworkNotificationAndActionCount;

    return-object v0
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectToNetworkNotificationAndActionCount;
    .registers 2

    const/4 v0, 0x0

    .line 9824
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectToNetworkNotificationAndActionCount;->notification:I

    .line 9825
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectToNetworkNotificationAndActionCount;->action:I

    .line 9826
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectToNetworkNotificationAndActionCount;->recommender:I

    .line 9827
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectToNetworkNotificationAndActionCount;->count:I

    const/4 v0, -0x1

    .line 9828
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 4

    .line 9852
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 9853
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectToNetworkNotificationAndActionCount;->notification:I

    if-eqz v1, :cond_e

    const/4 v2, 0x1

    .line 9855
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 9857
    :cond_e
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectToNetworkNotificationAndActionCount;->action:I

    if-eqz v1, :cond_18

    const/4 v2, 0x2

    .line 9859
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 9861
    :cond_18
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectToNetworkNotificationAndActionCount;->recommender:I

    if-eqz v1, :cond_22

    const/4 v2, 0x3

    .line 9863
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 9865
    :cond_22
    iget p0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectToNetworkNotificationAndActionCount;->count:I

    if-eqz p0, :cond_2c

    const/4 v1, 0x4

    .line 9867
    invoke-static {v1, p0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result p0

    add-int/2addr v0, p0

    :cond_2c
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 4

    .line 9835
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectToNetworkNotificationAndActionCount;->notification:I

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    .line 9836
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 9838
    :cond_8
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectToNetworkNotificationAndActionCount;->action:I

    if-eqz v0, :cond_10

    const/4 v1, 0x2

    .line 9839
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 9841
    :cond_10
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectToNetworkNotificationAndActionCount;->recommender:I

    if-eqz v0, :cond_18

    const/4 v1, 0x3

    .line 9842
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 9844
    :cond_18
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectToNetworkNotificationAndActionCount;->count:I

    if-eqz v0, :cond_20

    const/4 v1, 0x4

    .line 9845
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 9847
    :cond_20
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
