.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PasspointProvisionStats;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# instance fields
.field public numProvisionSuccess:I

.field public provisionFailureCount:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PasspointProvisionStats$ProvisionFailureCount;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 20517
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 20518
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PasspointProvisionStats;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PasspointProvisionStats;

    return-void
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PasspointProvisionStats;
    .registers 2

    const/4 v0, 0x0

    .line 20522
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PasspointProvisionStats;->numProvisionSuccess:I

    .line 20523
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PasspointProvisionStats$ProvisionFailureCount;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PasspointProvisionStats$ProvisionFailureCount;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PasspointProvisionStats;->provisionFailureCount:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PasspointProvisionStats$ProvisionFailureCount;

    const/4 v0, -0x1

    .line 20524
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 5

    .line 20547
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 20548
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PasspointProvisionStats;->numProvisionSuccess:I

    if-eqz v1, :cond_e

    const/4 v2, 0x1

    .line 20550
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 20552
    :cond_e
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PasspointProvisionStats;->provisionFailureCount:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PasspointProvisionStats$ProvisionFailureCount;

    if-eqz v1, :cond_28

    array-length v1, v1

    if-lez v1, :cond_28

    const/4 v1, 0x0

    .line 20553
    :goto_16
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PasspointProvisionStats;->provisionFailureCount:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PasspointProvisionStats$ProvisionFailureCount;

    array-length v3, v2

    if-ge v1, v3, :cond_28

    .line 20554
    aget-object v2, v2, v1

    if-eqz v2, :cond_25

    const/4 v3, 0x2

    .line 20557
    invoke-static {v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v2

    add-int/2addr v0, v2

    :cond_25
    add-int/lit8 v1, v1, 0x1

    goto :goto_16

    :cond_28
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 5

    .line 20531
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PasspointProvisionStats;->numProvisionSuccess:I

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    .line 20532
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 20534
    :cond_8
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PasspointProvisionStats;->provisionFailureCount:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PasspointProvisionStats$ProvisionFailureCount;

    if-eqz v0, :cond_20

    array-length v0, v0

    if-lez v0, :cond_20

    const/4 v0, 0x0

    .line 20535
    :goto_10
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PasspointProvisionStats;->provisionFailureCount:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PasspointProvisionStats$ProvisionFailureCount;

    array-length v2, v1

    if-ge v0, v2, :cond_20

    .line 20536
    aget-object v1, v1, v0

    if-eqz v1, :cond_1d

    const/4 v2, 0x2

    .line 20538
    invoke-virtual {p1, v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_1d
    add-int/lit8 v0, v0, 0x1

    goto :goto_10

    .line 20542
    :cond_20
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
