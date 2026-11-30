.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorMetrics;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# instance fields
.field public failureStatsDecrease:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorFailureStats;

.field public failureStatsHigh:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorFailureStats;

.field public failureStatsIncrease:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorFailureStats;

.field public numNetworkSufficientRecentPrevStats:I

.field public numNetworkSufficientRecentStatsOnly:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 21685
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 21686
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorMetrics;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorMetrics;

    return-void
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorMetrics;
    .registers 2

    const/4 v0, 0x0

    .line 21690
    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorMetrics;->failureStatsIncrease:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorFailureStats;

    .line 21691
    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorMetrics;->failureStatsDecrease:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorFailureStats;

    .line 21692
    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorMetrics;->failureStatsHigh:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorFailureStats;

    const/4 v0, 0x0

    .line 21693
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorMetrics;->numNetworkSufficientRecentStatsOnly:I

    .line 21694
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorMetrics;->numNetworkSufficientRecentPrevStats:I

    const/4 v0, -0x1

    .line 21695
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 4

    .line 21722
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 21723
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorMetrics;->failureStatsIncrease:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorFailureStats;

    if-eqz v1, :cond_e

    const/4 v2, 0x1

    .line 21725
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v1

    add-int/2addr v0, v1

    .line 21727
    :cond_e
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorMetrics;->failureStatsDecrease:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorFailureStats;

    if-eqz v1, :cond_18

    const/4 v2, 0x2

    .line 21729
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v1

    add-int/2addr v0, v1

    .line 21731
    :cond_18
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorMetrics;->failureStatsHigh:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorFailureStats;

    if-eqz v1, :cond_22

    const/4 v2, 0x3

    .line 21733
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v1

    add-int/2addr v0, v1

    .line 21735
    :cond_22
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorMetrics;->numNetworkSufficientRecentStatsOnly:I

    if-eqz v1, :cond_2c

    const/4 v2, 0x4

    .line 21737
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 21739
    :cond_2c
    iget p0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorMetrics;->numNetworkSufficientRecentPrevStats:I

    if-eqz p0, :cond_36

    const/4 v1, 0x5

    .line 21741
    invoke-static {v1, p0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result p0

    add-int/2addr v0, p0

    :cond_36
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 4

    .line 21702
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorMetrics;->failureStatsIncrease:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorFailureStats;

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    .line 21703
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    .line 21705
    :cond_8
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorMetrics;->failureStatsDecrease:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorFailureStats;

    if-eqz v0, :cond_10

    const/4 v1, 0x2

    .line 21706
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    .line 21708
    :cond_10
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorMetrics;->failureStatsHigh:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorFailureStats;

    if-eqz v0, :cond_18

    const/4 v1, 0x3

    .line 21709
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    .line 21711
    :cond_18
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorMetrics;->numNetworkSufficientRecentStatsOnly:I

    if-eqz v0, :cond_20

    const/4 v1, 0x4

    .line 21712
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 21714
    :cond_20
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HealthMonitorMetrics;->numNetworkSufficientRecentPrevStats:I

    if-eqz v0, :cond_28

    const/4 v1, 0x5

    .line 21715
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 21717
    :cond_28
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
