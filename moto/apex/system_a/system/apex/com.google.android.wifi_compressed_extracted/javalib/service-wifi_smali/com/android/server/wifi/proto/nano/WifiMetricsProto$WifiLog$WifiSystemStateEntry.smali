.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLog$WifiSystemStateEntry;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# static fields
.field private static volatile _emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLog$WifiSystemStateEntry;


# instance fields
.field public isScreenOn:Z

.field public wifiState:I

.field public wifiStateCount:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 166
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 167
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLog$WifiSystemStateEntry;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLog$WifiSystemStateEntry;

    return-void
.end method

.method public static emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLog$WifiSystemStateEntry;
    .registers 2

    .line 146
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLog$WifiSystemStateEntry;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLog$WifiSystemStateEntry;

    if-nez v0, :cond_17

    .line 147
    sget-object v0, Lcom/android/wifi/x/com/google/protobuf/nano/InternalNano;->LAZY_INIT_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 149
    :try_start_7
    sget-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLog$WifiSystemStateEntry;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLog$WifiSystemStateEntry;

    if-nez v1, :cond_13

    const/4 v1, 0x0

    .line 150
    new-array v1, v1, [Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLog$WifiSystemStateEntry;

    sput-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLog$WifiSystemStateEntry;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLog$WifiSystemStateEntry;

    goto :goto_13

    :catchall_11
    move-exception v1

    goto :goto_15

    .line 152
    :cond_13
    :goto_13
    monitor-exit v0

    goto :goto_17

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_11

    throw v1

    .line 154
    :cond_17
    :goto_17
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLog$WifiSystemStateEntry;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLog$WifiSystemStateEntry;

    return-object v0
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLog$WifiSystemStateEntry;
    .registers 2

    const/4 v0, 0x0

    .line 171
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLog$WifiSystemStateEntry;->wifiState:I

    .line 172
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLog$WifiSystemStateEntry;->wifiStateCount:I

    .line 173
    iput-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLog$WifiSystemStateEntry;->isScreenOn:Z

    const/4 v0, -0x1

    .line 174
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 4

    .line 195
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 196
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLog$WifiSystemStateEntry;->wifiState:I

    if-eqz v1, :cond_e

    const/4 v2, 0x1

    .line 198
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 200
    :cond_e
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLog$WifiSystemStateEntry;->wifiStateCount:I

    if-eqz v1, :cond_18

    const/4 v2, 0x2

    .line 202
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 204
    :cond_18
    iget-boolean p0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLog$WifiSystemStateEntry;->isScreenOn:Z

    if-eqz p0, :cond_22

    const/4 v1, 0x3

    .line 206
    invoke-static {v1, p0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeBoolSize(IZ)I

    move-result p0

    add-int/2addr v0, p0

    :cond_22
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 4

    .line 181
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLog$WifiSystemStateEntry;->wifiState:I

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    .line 182
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 184
    :cond_8
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLog$WifiSystemStateEntry;->wifiStateCount:I

    if-eqz v0, :cond_10

    const/4 v1, 0x2

    .line 185
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 187
    :cond_10
    iget-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiLog$WifiSystemStateEntry;->isScreenOn:Z

    if-eqz v0, :cond_18

    const/4 v1, 0x3

    .line 188
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeBool(IZ)V

    .line 190
    :cond_18
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
