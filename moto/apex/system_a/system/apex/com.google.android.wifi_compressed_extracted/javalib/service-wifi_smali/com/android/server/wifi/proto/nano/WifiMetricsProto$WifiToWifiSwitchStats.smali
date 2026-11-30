.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiToWifiSwitchStats;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# instance fields
.field public isMakeBeforeBreakSupported:Z

.field public makeBeforeBreakInternetValidatedCount:I

.field public makeBeforeBreakLingerCompletedCount:I

.field public makeBeforeBreakLingerDurationSeconds:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

.field public makeBeforeBreakNoInternetCount:I

.field public makeBeforeBreakRecoverPrimaryCount:I

.field public makeBeforeBreakSuccessCount:I

.field public makeBeforeBreakTriggerCount:I

.field public wifiToWifiSwitchTriggerCount:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 23487
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 23488
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiToWifiSwitchStats;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiToWifiSwitchStats;

    return-void
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiToWifiSwitchStats;
    .registers 2

    const/4 v0, 0x0

    .line 23492
    iput-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiToWifiSwitchStats;->isMakeBeforeBreakSupported:Z

    .line 23493
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiToWifiSwitchStats;->wifiToWifiSwitchTriggerCount:I

    .line 23494
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiToWifiSwitchStats;->makeBeforeBreakTriggerCount:I

    .line 23495
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiToWifiSwitchStats;->makeBeforeBreakNoInternetCount:I

    .line 23496
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiToWifiSwitchStats;->makeBeforeBreakRecoverPrimaryCount:I

    .line 23497
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiToWifiSwitchStats;->makeBeforeBreakInternetValidatedCount:I

    .line 23498
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiToWifiSwitchStats;->makeBeforeBreakSuccessCount:I

    .line 23499
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiToWifiSwitchStats;->makeBeforeBreakLingerCompletedCount:I

    .line 23500
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiToWifiSwitchStats;->makeBeforeBreakLingerDurationSeconds:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    const/4 v0, -0x1

    .line 23501
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 5

    .line 23545
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 23546
    iget-boolean v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiToWifiSwitchStats;->isMakeBeforeBreakSupported:Z

    if-eqz v1, :cond_e

    const/4 v2, 0x1

    .line 23548
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeBoolSize(IZ)I

    move-result v1

    add-int/2addr v0, v1

    .line 23550
    :cond_e
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiToWifiSwitchStats;->wifiToWifiSwitchTriggerCount:I

    if-eqz v1, :cond_18

    const/4 v2, 0x2

    .line 23552
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 23554
    :cond_18
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiToWifiSwitchStats;->makeBeforeBreakTriggerCount:I

    if-eqz v1, :cond_22

    const/4 v2, 0x3

    .line 23556
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 23558
    :cond_22
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiToWifiSwitchStats;->makeBeforeBreakNoInternetCount:I

    if-eqz v1, :cond_2c

    const/4 v2, 0x4

    .line 23560
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 23562
    :cond_2c
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiToWifiSwitchStats;->makeBeforeBreakRecoverPrimaryCount:I

    if-eqz v1, :cond_36

    const/4 v2, 0x5

    .line 23564
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 23566
    :cond_36
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiToWifiSwitchStats;->makeBeforeBreakInternetValidatedCount:I

    if-eqz v1, :cond_40

    const/4 v2, 0x6

    .line 23568
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 23570
    :cond_40
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiToWifiSwitchStats;->makeBeforeBreakSuccessCount:I

    if-eqz v1, :cond_4a

    const/4 v2, 0x7

    .line 23572
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 23574
    :cond_4a
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiToWifiSwitchStats;->makeBeforeBreakLingerCompletedCount:I

    if-eqz v1, :cond_55

    const/16 v2, 0x8

    .line 23576
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 23578
    :cond_55
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiToWifiSwitchStats;->makeBeforeBreakLingerDurationSeconds:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    if-eqz v1, :cond_70

    array-length v1, v1

    if-lez v1, :cond_70

    const/4 v1, 0x0

    .line 23579
    :goto_5d
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiToWifiSwitchStats;->makeBeforeBreakLingerDurationSeconds:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    array-length v3, v2

    if-ge v1, v3, :cond_70

    .line 23580
    aget-object v2, v2, v1

    if-eqz v2, :cond_6d

    const/16 v3, 0x9

    .line 23583
    invoke-static {v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v2

    add-int/2addr v0, v2

    :cond_6d
    add-int/lit8 v1, v1, 0x1

    goto :goto_5d

    :cond_70
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 5

    .line 23508
    iget-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiToWifiSwitchStats;->isMakeBeforeBreakSupported:Z

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    .line 23509
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeBool(IZ)V

    .line 23511
    :cond_8
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiToWifiSwitchStats;->wifiToWifiSwitchTriggerCount:I

    if-eqz v0, :cond_10

    const/4 v1, 0x2

    .line 23512
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 23514
    :cond_10
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiToWifiSwitchStats;->makeBeforeBreakTriggerCount:I

    if-eqz v0, :cond_18

    const/4 v1, 0x3

    .line 23515
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 23517
    :cond_18
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiToWifiSwitchStats;->makeBeforeBreakNoInternetCount:I

    if-eqz v0, :cond_20

    const/4 v1, 0x4

    .line 23518
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 23520
    :cond_20
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiToWifiSwitchStats;->makeBeforeBreakRecoverPrimaryCount:I

    if-eqz v0, :cond_28

    const/4 v1, 0x5

    .line 23521
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 23523
    :cond_28
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiToWifiSwitchStats;->makeBeforeBreakInternetValidatedCount:I

    if-eqz v0, :cond_30

    const/4 v1, 0x6

    .line 23524
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 23526
    :cond_30
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiToWifiSwitchStats;->makeBeforeBreakSuccessCount:I

    if-eqz v0, :cond_38

    const/4 v1, 0x7

    .line 23527
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 23529
    :cond_38
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiToWifiSwitchStats;->makeBeforeBreakLingerCompletedCount:I

    if-eqz v0, :cond_41

    const/16 v1, 0x8

    .line 23530
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 23532
    :cond_41
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiToWifiSwitchStats;->makeBeforeBreakLingerDurationSeconds:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    if-eqz v0, :cond_5a

    array-length v0, v0

    if-lez v0, :cond_5a

    const/4 v0, 0x0

    .line 23533
    :goto_49
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiToWifiSwitchStats;->makeBeforeBreakLingerDurationSeconds:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    array-length v2, v1

    if-ge v0, v2, :cond_5a

    .line 23534
    aget-object v1, v1, v0

    if-eqz v1, :cond_57

    const/16 v2, 0x9

    .line 23536
    invoke-virtual {p1, v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_57
    add-int/lit8 v0, v0, 0x1

    goto :goto_49

    .line 23540
    :cond_5a
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
