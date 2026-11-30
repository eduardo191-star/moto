.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorFailureStats;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# instance fields
.field public cntAssocRejection:I

.field public cntAssocTimeout:I

.field public cntAuthFailure:I

.field public cntConnectionFailure:I

.field public cntDisconnectionNonlocal:I

.field public cntDisconnectionNonlocalConnecting:I

.field public cntShortConnectionNonlocal:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 21517
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 21518
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorFailureStats;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorFailureStats;

    return-void
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorFailureStats;
    .registers 2

    const/4 v0, 0x0

    .line 21522
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorFailureStats;->cntAssocRejection:I

    .line 21523
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorFailureStats;->cntAssocTimeout:I

    .line 21524
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorFailureStats;->cntAuthFailure:I

    .line 21525
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorFailureStats;->cntConnectionFailure:I

    .line 21526
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorFailureStats;->cntDisconnectionNonlocal:I

    .line 21527
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorFailureStats;->cntShortConnectionNonlocal:I

    .line 21528
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorFailureStats;->cntDisconnectionNonlocalConnecting:I

    const/4 v0, -0x1

    .line 21529
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 4

    .line 21562
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 21563
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorFailureStats;->cntAssocRejection:I

    if-eqz v1, :cond_e

    const/4 v2, 0x1

    .line 21565
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 21567
    :cond_e
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorFailureStats;->cntAssocTimeout:I

    if-eqz v1, :cond_18

    const/4 v2, 0x2

    .line 21569
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 21571
    :cond_18
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorFailureStats;->cntAuthFailure:I

    if-eqz v1, :cond_22

    const/4 v2, 0x3

    .line 21573
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 21575
    :cond_22
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorFailureStats;->cntConnectionFailure:I

    if-eqz v1, :cond_2c

    const/4 v2, 0x4

    .line 21577
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 21579
    :cond_2c
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorFailureStats;->cntDisconnectionNonlocal:I

    if-eqz v1, :cond_36

    const/4 v2, 0x5

    .line 21581
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 21583
    :cond_36
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorFailureStats;->cntShortConnectionNonlocal:I

    if-eqz v1, :cond_40

    const/4 v2, 0x6

    .line 21585
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 21587
    :cond_40
    iget p0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorFailureStats;->cntDisconnectionNonlocalConnecting:I

    if-eqz p0, :cond_4a

    const/4 v1, 0x7

    .line 21589
    invoke-static {v1, p0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result p0

    add-int/2addr v0, p0

    :cond_4a
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 4

    .line 21536
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorFailureStats;->cntAssocRejection:I

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    .line 21537
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 21539
    :cond_8
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorFailureStats;->cntAssocTimeout:I

    if-eqz v0, :cond_10

    const/4 v1, 0x2

    .line 21540
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 21542
    :cond_10
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorFailureStats;->cntAuthFailure:I

    if-eqz v0, :cond_18

    const/4 v1, 0x3

    .line 21543
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 21545
    :cond_18
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorFailureStats;->cntConnectionFailure:I

    if-eqz v0, :cond_20

    const/4 v1, 0x4

    .line 21546
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 21548
    :cond_20
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorFailureStats;->cntDisconnectionNonlocal:I

    if-eqz v0, :cond_28

    const/4 v1, 0x5

    .line 21549
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 21551
    :cond_28
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorFailureStats;->cntShortConnectionNonlocal:I

    if-eqz v0, :cond_30

    const/4 v1, 0x6

    .line 21552
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 21554
    :cond_30
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorFailureStats;->cntDisconnectionNonlocalConnecting:I

    if-eqz v0, :cond_38

    const/4 v1, 0x7

    .line 21555
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 21557
    :cond_38
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
