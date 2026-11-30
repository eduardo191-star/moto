.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiP2pStats;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# instance fields
.field public connectionEvent:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;

.field public groupEvent:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;

.field public numPersistentGroup:I

.field public numTotalPeerScans:I

.field public numTotalServiceScans:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 16618
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 16619
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiP2pStats;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiP2pStats;

    return-void
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiP2pStats;
    .registers 2

    .line 16623
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiP2pStats;->groupEvent:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;

    .line 16624
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiP2pStats;->connectionEvent:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;

    const/4 v0, 0x0

    .line 16625
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiP2pStats;->numPersistentGroup:I

    .line 16626
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiP2pStats;->numTotalPeerScans:I

    .line 16627
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiP2pStats;->numTotalServiceScans:I

    const/4 v0, -0x1

    .line 16628
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 6

    .line 16665
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 16666
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiP2pStats;->groupEvent:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;

    const/4 v2, 0x0

    if-eqz v1, :cond_1f

    array-length v1, v1

    if-lez v1, :cond_1f

    move v1, v2

    .line 16667
    :goto_d
    iget-object v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiP2pStats;->groupEvent:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;

    array-length v4, v3

    if-ge v1, v4, :cond_1f

    .line 16668
    aget-object v3, v3, v1

    if-eqz v3, :cond_1c

    const/4 v4, 0x1

    .line 16671
    invoke-static {v4, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v3

    add-int/2addr v0, v3

    :cond_1c
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    .line 16675
    :cond_1f
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiP2pStats;->connectionEvent:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;

    if-eqz v1, :cond_38

    array-length v1, v1

    if-lez v1, :cond_38

    .line 16676
    :goto_26
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiP2pStats;->connectionEvent:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;

    array-length v3, v1

    if-ge v2, v3, :cond_38

    .line 16677
    aget-object v1, v1, v2

    if-eqz v1, :cond_35

    const/4 v3, 0x2

    .line 16680
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v1

    add-int/2addr v0, v1

    :cond_35
    add-int/lit8 v2, v2, 0x1

    goto :goto_26

    .line 16684
    :cond_38
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiP2pStats;->numPersistentGroup:I

    if-eqz v1, :cond_42

    const/4 v2, 0x3

    .line 16686
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 16688
    :cond_42
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiP2pStats;->numTotalPeerScans:I

    if-eqz v1, :cond_4c

    const/4 v2, 0x4

    .line 16690
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 16692
    :cond_4c
    iget p0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiP2pStats;->numTotalServiceScans:I

    if-eqz p0, :cond_56

    const/4 v1, 0x5

    .line 16694
    invoke-static {v1, p0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result p0

    add-int/2addr v0, p0

    :cond_56
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 6

    .line 16635
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiP2pStats;->groupEvent:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;

    const/4 v1, 0x0

    if-eqz v0, :cond_19

    array-length v0, v0

    if-lez v0, :cond_19

    move v0, v1

    .line 16636
    :goto_9
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiP2pStats;->groupEvent:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$GroupEvent;

    array-length v3, v2

    if-ge v0, v3, :cond_19

    .line 16637
    aget-object v2, v2, v0

    if-eqz v2, :cond_16

    const/4 v3, 0x1

    .line 16639
    invoke-virtual {p1, v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_16
    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    .line 16643
    :cond_19
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiP2pStats;->connectionEvent:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;

    if-eqz v0, :cond_30

    array-length v0, v0

    if-lez v0, :cond_30

    .line 16644
    :goto_20
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiP2pStats;->connectionEvent:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;

    array-length v2, v0

    if-ge v1, v2, :cond_30

    .line 16645
    aget-object v0, v0, v1

    if-eqz v0, :cond_2d

    const/4 v2, 0x2

    .line 16647
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_2d
    add-int/lit8 v1, v1, 0x1

    goto :goto_20

    .line 16651
    :cond_30
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiP2pStats;->numPersistentGroup:I

    if-eqz v0, :cond_38

    const/4 v1, 0x3

    .line 16652
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 16654
    :cond_38
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiP2pStats;->numTotalPeerScans:I

    if-eqz v0, :cond_40

    const/4 v1, 0x4

    .line 16655
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 16657
    :cond_40
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiP2pStats;->numTotalServiceScans:I

    if-eqz v0, :cond_48

    const/4 v1, 0x5

    .line 16658
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 16660
    :cond_48
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
