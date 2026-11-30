.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# instance fields
.field public dppConfiguratorSuccessCode:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog$DppConfiguratorSuccessStatusHistogramBucket;

.field public dppFailureCode:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog$DppFailureStatusHistogramBucket;

.field public dppOperationTime:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

.field public numDppConfiguratorInitiatorRequests:I

.field public numDppEnrolleeInitiatorRequests:I

.field public numDppEnrolleeResponderRequests:I

.field public numDppEnrolleeResponderSuccess:I

.field public numDppEnrolleeSuccess:I

.field public numDppR1CapableEnrolleeResponderDevices:I

.field public numDppR2CapableEnrolleeResponderDevices:I

.field public numDppR2EnrolleeResponderIncompatibleConfiguration:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 17639
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 17640
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;

    return-void
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;
    .registers 3

    const/4 v0, 0x0

    .line 17644
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppConfiguratorInitiatorRequests:I

    .line 17645
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppEnrolleeInitiatorRequests:I

    .line 17646
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppEnrolleeSuccess:I

    .line 17647
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog$DppConfiguratorSuccessStatusHistogramBucket;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog$DppConfiguratorSuccessStatusHistogramBucket;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->dppConfiguratorSuccessCode:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog$DppConfiguratorSuccessStatusHistogramBucket;

    .line 17648
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog$DppFailureStatusHistogramBucket;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog$DppFailureStatusHistogramBucket;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->dppFailureCode:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog$DppFailureStatusHistogramBucket;

    .line 17649
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->dppOperationTime:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    .line 17650
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppR1CapableEnrolleeResponderDevices:I

    .line 17651
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppR2CapableEnrolleeResponderDevices:I

    .line 17652
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppR2EnrolleeResponderIncompatibleConfiguration:I

    .line 17653
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppEnrolleeResponderRequests:I

    .line 17654
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppEnrolleeResponderSuccess:I

    const/4 v0, -0x1

    .line 17655
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 6

    .line 17715
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 17716
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppConfiguratorInitiatorRequests:I

    if-eqz v1, :cond_e

    const/4 v2, 0x1

    .line 17718
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 17720
    :cond_e
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppEnrolleeInitiatorRequests:I

    if-eqz v1, :cond_18

    const/4 v2, 0x2

    .line 17722
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 17724
    :cond_18
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppEnrolleeSuccess:I

    if-eqz v1, :cond_22

    const/4 v2, 0x3

    .line 17726
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 17728
    :cond_22
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->dppConfiguratorSuccessCode:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog$DppConfiguratorSuccessStatusHistogramBucket;

    const/4 v2, 0x0

    if-eqz v1, :cond_3d

    array-length v1, v1

    if-lez v1, :cond_3d

    move v1, v2

    .line 17729
    :goto_2b
    iget-object v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->dppConfiguratorSuccessCode:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog$DppConfiguratorSuccessStatusHistogramBucket;

    array-length v4, v3

    if-ge v1, v4, :cond_3d

    .line 17730
    aget-object v3, v3, v1

    if-eqz v3, :cond_3a

    const/4 v4, 0x4

    .line 17733
    invoke-static {v4, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v3

    add-int/2addr v0, v3

    :cond_3a
    add-int/lit8 v1, v1, 0x1

    goto :goto_2b

    .line 17737
    :cond_3d
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->dppFailureCode:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog$DppFailureStatusHistogramBucket;

    if-eqz v1, :cond_57

    array-length v1, v1

    if-lez v1, :cond_57

    move v1, v2

    .line 17738
    :goto_45
    iget-object v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->dppFailureCode:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog$DppFailureStatusHistogramBucket;

    array-length v4, v3

    if-ge v1, v4, :cond_57

    .line 17739
    aget-object v3, v3, v1

    if-eqz v3, :cond_54

    const/4 v4, 0x5

    .line 17742
    invoke-static {v4, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v3

    add-int/2addr v0, v3

    :cond_54
    add-int/lit8 v1, v1, 0x1

    goto :goto_45

    .line 17746
    :cond_57
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->dppOperationTime:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    if-eqz v1, :cond_70

    array-length v1, v1

    if-lez v1, :cond_70

    .line 17747
    :goto_5e
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->dppOperationTime:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    array-length v3, v1

    if-ge v2, v3, :cond_70

    .line 17748
    aget-object v1, v1, v2

    if-eqz v1, :cond_6d

    const/4 v3, 0x7

    .line 17751
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v1

    add-int/2addr v0, v1

    :cond_6d
    add-int/lit8 v2, v2, 0x1

    goto :goto_5e

    .line 17755
    :cond_70
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppR1CapableEnrolleeResponderDevices:I

    if-eqz v1, :cond_7b

    const/16 v2, 0x8

    .line 17757
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 17759
    :cond_7b
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppR2CapableEnrolleeResponderDevices:I

    if-eqz v1, :cond_86

    const/16 v2, 0x9

    .line 17761
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 17763
    :cond_86
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppR2EnrolleeResponderIncompatibleConfiguration:I

    if-eqz v1, :cond_91

    const/16 v2, 0xa

    .line 17765
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 17767
    :cond_91
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppEnrolleeResponderRequests:I

    if-eqz v1, :cond_9c

    const/16 v2, 0xb

    .line 17769
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 17771
    :cond_9c
    iget p0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppEnrolleeResponderSuccess:I

    if-eqz p0, :cond_a7

    const/16 v1, 0xc

    .line 17773
    invoke-static {v1, p0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result p0

    add-int/2addr v0, p0

    :cond_a7
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 6

    .line 17662
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppConfiguratorInitiatorRequests:I

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    .line 17663
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 17665
    :cond_8
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppEnrolleeInitiatorRequests:I

    if-eqz v0, :cond_10

    const/4 v1, 0x2

    .line 17666
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 17668
    :cond_10
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppEnrolleeSuccess:I

    if-eqz v0, :cond_18

    const/4 v1, 0x3

    .line 17669
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 17671
    :cond_18
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->dppConfiguratorSuccessCode:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog$DppConfiguratorSuccessStatusHistogramBucket;

    const/4 v1, 0x0

    if-eqz v0, :cond_31

    array-length v0, v0

    if-lez v0, :cond_31

    move v0, v1

    .line 17672
    :goto_21
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->dppConfiguratorSuccessCode:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog$DppConfiguratorSuccessStatusHistogramBucket;

    array-length v3, v2

    if-ge v0, v3, :cond_31

    .line 17673
    aget-object v2, v2, v0

    if-eqz v2, :cond_2e

    const/4 v3, 0x4

    .line 17675
    invoke-virtual {p1, v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_2e
    add-int/lit8 v0, v0, 0x1

    goto :goto_21

    .line 17679
    :cond_31
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->dppFailureCode:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog$DppFailureStatusHistogramBucket;

    if-eqz v0, :cond_49

    array-length v0, v0

    if-lez v0, :cond_49

    move v0, v1

    .line 17680
    :goto_39
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->dppFailureCode:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog$DppFailureStatusHistogramBucket;

    array-length v3, v2

    if-ge v0, v3, :cond_49

    .line 17681
    aget-object v2, v2, v0

    if-eqz v2, :cond_46

    const/4 v3, 0x5

    .line 17683
    invoke-virtual {p1, v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_46
    add-int/lit8 v0, v0, 0x1

    goto :goto_39

    .line 17687
    :cond_49
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->dppOperationTime:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    if-eqz v0, :cond_60

    array-length v0, v0

    if-lez v0, :cond_60

    .line 17688
    :goto_50
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->dppOperationTime:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    array-length v2, v0

    if-ge v1, v2, :cond_60

    .line 17689
    aget-object v0, v0, v1

    if-eqz v0, :cond_5d

    const/4 v2, 0x7

    .line 17691
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_5d
    add-int/lit8 v1, v1, 0x1

    goto :goto_50

    .line 17695
    :cond_60
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppR1CapableEnrolleeResponderDevices:I

    if-eqz v0, :cond_69

    const/16 v1, 0x8

    .line 17696
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 17698
    :cond_69
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppR2CapableEnrolleeResponderDevices:I

    if-eqz v0, :cond_72

    const/16 v1, 0x9

    .line 17699
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 17701
    :cond_72
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppR2EnrolleeResponderIncompatibleConfiguration:I

    if-eqz v0, :cond_7b

    const/16 v1, 0xa

    .line 17702
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 17704
    :cond_7b
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppEnrolleeResponderRequests:I

    if-eqz v0, :cond_84

    const/16 v1, 0xb

    .line 17705
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 17707
    :cond_84
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppEnrolleeResponderSuccess:I

    if-eqz v0, :cond_8d

    const/16 v1, 0xc

    .line 17708
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 17710
    :cond_8d
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
