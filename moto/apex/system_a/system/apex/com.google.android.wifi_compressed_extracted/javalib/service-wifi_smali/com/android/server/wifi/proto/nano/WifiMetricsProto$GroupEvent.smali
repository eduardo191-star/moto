.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# static fields
.field private static volatile _emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;


# instance fields
.field public channelFrequency:I

.field public groupRole:I

.field public idleDurationMillis:I

.field public netId:I

.field public numConnectedClients:I

.field public numCumulativeClients:I

.field public sessionDurationMillis:I

.field public startTimeMillis:J


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 17188
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 17189
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;

    return-void
.end method

.method public static emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;
    .registers 2

    .line 17153
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;

    if-nez v0, :cond_17

    .line 17154
    sget-object v0, Lcom/android/wifi/x/com/google/protobuf/nano/InternalNano;->LAZY_INIT_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 17156
    :try_start_7
    sget-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;

    if-nez v1, :cond_13

    const/4 v1, 0x0

    .line 17157
    new-array v1, v1, [Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;

    sput-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;

    goto :goto_13

    :catchall_11
    move-exception v1

    goto :goto_15

    .line 17159
    :cond_13
    :goto_13
    monitor-exit v0

    goto :goto_17

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_11

    throw v1

    .line 17161
    :cond_17
    :goto_17
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;

    return-object v0
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;
    .registers 4

    const/4 v0, 0x0

    .line 17193
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;->netId:I

    const-wide/16 v1, 0x0

    .line 17194
    iput-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;->startTimeMillis:J

    .line 17195
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;->channelFrequency:I

    .line 17196
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;->groupRole:I

    .line 17197
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;->numConnectedClients:I

    .line 17198
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;->numCumulativeClients:I

    .line 17199
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;->sessionDurationMillis:I

    .line 17200
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;->idleDurationMillis:I

    const/4 v0, -0x1

    .line 17201
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 6

    .line 17237
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 17238
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;->netId:I

    if-eqz v1, :cond_e

    const/4 v2, 0x1

    .line 17240
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 17242
    :cond_e
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;->startTimeMillis:J

    const-wide/16 v3, 0x0

    cmp-long v3, v1, v3

    if-eqz v3, :cond_1c

    const/4 v3, 0x2

    .line 17244
    invoke-static {v3, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 17246
    :cond_1c
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;->channelFrequency:I

    if-eqz v1, :cond_26

    const/4 v2, 0x3

    .line 17248
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 17250
    :cond_26
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;->groupRole:I

    if-eqz v1, :cond_30

    const/4 v2, 0x5

    .line 17252
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 17254
    :cond_30
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;->numConnectedClients:I

    if-eqz v1, :cond_3a

    const/4 v2, 0x6

    .line 17256
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 17258
    :cond_3a
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;->numCumulativeClients:I

    if-eqz v1, :cond_44

    const/4 v2, 0x7

    .line 17260
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 17262
    :cond_44
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;->sessionDurationMillis:I

    if-eqz v1, :cond_4f

    const/16 v2, 0x8

    .line 17264
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 17266
    :cond_4f
    iget p0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;->idleDurationMillis:I

    if-eqz p0, :cond_5a

    const/16 v1, 0x9

    .line 17268
    invoke-static {v1, p0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result p0

    add-int/2addr v0, p0

    :cond_5a
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 6

    .line 17208
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;->netId:I

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    .line 17209
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 17211
    :cond_8
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;->startTimeMillis:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-eqz v2, :cond_14

    const/4 v2, 0x2

    .line 17212
    invoke-virtual {p1, v2, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 17214
    :cond_14
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;->channelFrequency:I

    if-eqz v0, :cond_1c

    const/4 v1, 0x3

    .line 17215
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 17217
    :cond_1c
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;->groupRole:I

    if-eqz v0, :cond_24

    const/4 v1, 0x5

    .line 17218
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 17220
    :cond_24
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;->numConnectedClients:I

    if-eqz v0, :cond_2c

    const/4 v1, 0x6

    .line 17221
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 17223
    :cond_2c
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;->numCumulativeClients:I

    if-eqz v0, :cond_34

    const/4 v1, 0x7

    .line 17224
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 17226
    :cond_34
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;->sessionDurationMillis:I

    if-eqz v0, :cond_3d

    const/16 v1, 0x8

    .line 17227
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 17229
    :cond_3d
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;->idleDurationMillis:I

    if-eqz v0, :cond_46

    const/16 v1, 0x9

    .line 17230
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 17232
    :cond_46
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
