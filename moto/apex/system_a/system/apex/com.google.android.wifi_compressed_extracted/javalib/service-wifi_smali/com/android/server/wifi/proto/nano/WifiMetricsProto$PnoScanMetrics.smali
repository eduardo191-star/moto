.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PnoScanMetrics;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# instance fields
.field public numPnoFoundNetworkEvents:I

.field public numPnoScanAttempts:I

.field public numPnoScanFailed:I

.field public numPnoScanFailedOverOffload:I

.field public numPnoScanStartedOverOffload:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 9660
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 9661
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PnoScanMetrics;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PnoScanMetrics;

    return-void
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PnoScanMetrics;
    .registers 2

    const/4 v0, 0x0

    .line 9665
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PnoScanMetrics;->numPnoScanAttempts:I

    .line 9666
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PnoScanMetrics;->numPnoScanFailed:I

    .line 9667
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PnoScanMetrics;->numPnoScanStartedOverOffload:I

    .line 9668
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PnoScanMetrics;->numPnoScanFailedOverOffload:I

    .line 9669
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PnoScanMetrics;->numPnoFoundNetworkEvents:I

    const/4 v0, -0x1

    .line 9670
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 4

    .line 9697
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 9698
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PnoScanMetrics;->numPnoScanAttempts:I

    if-eqz v1, :cond_e

    const/4 v2, 0x1

    .line 9700
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 9702
    :cond_e
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PnoScanMetrics;->numPnoScanFailed:I

    if-eqz v1, :cond_18

    const/4 v2, 0x2

    .line 9704
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 9706
    :cond_18
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PnoScanMetrics;->numPnoScanStartedOverOffload:I

    if-eqz v1, :cond_22

    const/4 v2, 0x3

    .line 9708
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 9710
    :cond_22
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PnoScanMetrics;->numPnoScanFailedOverOffload:I

    if-eqz v1, :cond_2c

    const/4 v2, 0x4

    .line 9712
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 9714
    :cond_2c
    iget p0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PnoScanMetrics;->numPnoFoundNetworkEvents:I

    if-eqz p0, :cond_36

    const/4 v1, 0x5

    .line 9716
    invoke-static {v1, p0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result p0

    add-int/2addr v0, p0

    :cond_36
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 4

    .line 9677
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PnoScanMetrics;->numPnoScanAttempts:I

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    .line 9678
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 9680
    :cond_8
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PnoScanMetrics;->numPnoScanFailed:I

    if-eqz v0, :cond_10

    const/4 v1, 0x2

    .line 9681
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 9683
    :cond_10
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PnoScanMetrics;->numPnoScanStartedOverOffload:I

    if-eqz v0, :cond_18

    const/4 v1, 0x3

    .line 9684
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 9686
    :cond_18
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PnoScanMetrics;->numPnoScanFailedOverOffload:I

    if-eqz v0, :cond_20

    const/4 v1, 0x4

    .line 9687
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 9689
    :cond_20
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PnoScanMetrics;->numPnoFoundNetworkEvents:I

    if-eqz v0, :cond_28

    const/4 v1, 0x5

    .line 9690
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 9692
    :cond_28
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
