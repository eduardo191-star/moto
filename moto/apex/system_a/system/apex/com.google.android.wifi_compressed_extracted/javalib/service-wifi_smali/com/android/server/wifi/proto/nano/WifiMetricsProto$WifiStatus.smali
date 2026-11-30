.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiStatus;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# instance fields
.field public estimatedRxKbps:I

.field public estimatedTxKbps:I

.field public isConnected:Z

.field public isStuckDueToUserConnectChoice:Z

.field public isValidated:Z

.field public lastRssi:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 20976
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 20977
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiStatus;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiStatus;

    return-void
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiStatus;
    .registers 2

    const/4 v0, 0x0

    .line 20981
    iput-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiStatus;->isConnected:Z

    .line 20982
    iput-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiStatus;->isValidated:Z

    .line 20983
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiStatus;->lastRssi:I

    .line 20984
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiStatus;->estimatedTxKbps:I

    .line 20985
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiStatus;->estimatedRxKbps:I

    .line 20986
    iput-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiStatus;->isStuckDueToUserConnectChoice:Z

    const/4 v0, -0x1

    .line 20987
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 4

    .line 21017
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 21018
    iget-boolean v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiStatus;->isConnected:Z

    if-eqz v1, :cond_e

    const/4 v2, 0x1

    .line 21020
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeBoolSize(IZ)I

    move-result v1

    add-int/2addr v0, v1

    .line 21022
    :cond_e
    iget-boolean v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiStatus;->isValidated:Z

    if-eqz v1, :cond_18

    const/4 v2, 0x2

    .line 21024
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeBoolSize(IZ)I

    move-result v1

    add-int/2addr v0, v1

    .line 21026
    :cond_18
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiStatus;->lastRssi:I

    if-eqz v1, :cond_22

    const/4 v2, 0x3

    .line 21028
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeSInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 21030
    :cond_22
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiStatus;->estimatedTxKbps:I

    if-eqz v1, :cond_2c

    const/4 v2, 0x4

    .line 21032
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 21034
    :cond_2c
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiStatus;->estimatedRxKbps:I

    if-eqz v1, :cond_36

    const/4 v2, 0x5

    .line 21036
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 21038
    :cond_36
    iget-boolean p0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiStatus;->isStuckDueToUserConnectChoice:Z

    if-eqz p0, :cond_40

    const/4 v1, 0x6

    .line 21040
    invoke-static {v1, p0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeBoolSize(IZ)I

    move-result p0

    add-int/2addr v0, p0

    :cond_40
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 4

    .line 20994
    iget-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiStatus;->isConnected:Z

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    .line 20995
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeBool(IZ)V

    .line 20997
    :cond_8
    iget-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiStatus;->isValidated:Z

    if-eqz v0, :cond_10

    const/4 v1, 0x2

    .line 20998
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeBool(IZ)V

    .line 21000
    :cond_10
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiStatus;->lastRssi:I

    if-eqz v0, :cond_18

    const/4 v1, 0x3

    .line 21001
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeSInt32(II)V

    .line 21003
    :cond_18
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiStatus;->estimatedTxKbps:I

    if-eqz v0, :cond_20

    const/4 v1, 0x4

    .line 21004
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 21006
    :cond_20
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiStatus;->estimatedRxKbps:I

    if-eqz v0, :cond_28

    const/4 v1, 0x5

    .line 21007
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 21009
    :cond_28
    iget-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiStatus;->isStuckDueToUserConnectChoice:Z

    if-eqz v0, :cond_30

    const/4 v1, 0x6

    .line 21010
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeBool(IZ)V

    .line 21012
    :cond_30
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
