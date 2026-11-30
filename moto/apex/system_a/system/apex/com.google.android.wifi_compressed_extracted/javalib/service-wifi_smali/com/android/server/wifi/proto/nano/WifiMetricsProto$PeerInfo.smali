.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PeerInfo;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# static fields
.field private static volatile _emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PeerInfo;


# instance fields
.field public chanUtil:I

.field public rateStats:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;

.field public staCount:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 15773
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 15774
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PeerInfo;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PeerInfo;

    return-void
.end method

.method public static emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PeerInfo;
    .registers 2

    .line 15753
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PeerInfo;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PeerInfo;

    if-nez v0, :cond_17

    .line 15754
    sget-object v0, Lcom/android/wifi/x/com/google/protobuf/nano/InternalNano;->LAZY_INIT_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 15756
    :try_start_7
    sget-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PeerInfo;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PeerInfo;

    if-nez v1, :cond_13

    const/4 v1, 0x0

    .line 15757
    new-array v1, v1, [Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PeerInfo;

    sput-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PeerInfo;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PeerInfo;

    goto :goto_13

    :catchall_11
    move-exception v1

    goto :goto_15

    .line 15759
    :cond_13
    :goto_13
    monitor-exit v0

    goto :goto_17

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_11

    throw v1

    .line 15761
    :cond_17
    :goto_17
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PeerInfo;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PeerInfo;

    return-object v0
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PeerInfo;
    .registers 2

    const/4 v0, 0x0

    .line 15778
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PeerInfo;->staCount:I

    .line 15779
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PeerInfo;->chanUtil:I

    .line 15780
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PeerInfo;->rateStats:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;

    const/4 v0, -0x1

    .line 15781
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 5

    .line 15807
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 15808
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PeerInfo;->staCount:I

    if-eqz v1, :cond_e

    const/4 v2, 0x1

    .line 15810
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 15812
    :cond_e
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PeerInfo;->chanUtil:I

    if-eqz v1, :cond_18

    const/4 v2, 0x2

    .line 15814
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 15816
    :cond_18
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PeerInfo;->rateStats:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;

    if-eqz v1, :cond_32

    array-length v1, v1

    if-lez v1, :cond_32

    const/4 v1, 0x0

    .line 15817
    :goto_20
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PeerInfo;->rateStats:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;

    array-length v3, v2

    if-ge v1, v3, :cond_32

    .line 15818
    aget-object v2, v2, v1

    if-eqz v2, :cond_2f

    const/4 v3, 0x3

    .line 15821
    invoke-static {v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v2

    add-int/2addr v0, v2

    :cond_2f
    add-int/lit8 v1, v1, 0x1

    goto :goto_20

    :cond_32
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 5

    .line 15788
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PeerInfo;->staCount:I

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    .line 15789
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 15791
    :cond_8
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PeerInfo;->chanUtil:I

    if-eqz v0, :cond_10

    const/4 v1, 0x2

    .line 15792
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 15794
    :cond_10
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PeerInfo;->rateStats:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;

    if-eqz v0, :cond_28

    array-length v0, v0

    if-lez v0, :cond_28

    const/4 v0, 0x0

    .line 15795
    :goto_18
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$PeerInfo;->rateStats:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RateStats;

    array-length v2, v1

    if-ge v0, v2, :cond_28

    .line 15796
    aget-object v1, v1, v0

    if-eqz v1, :cond_25

    const/4 v2, 0x3

    .line 15798
    invoke-virtual {p1, v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_25
    add-int/lit8 v0, v0, 0x1

    goto :goto_18

    .line 15802
    :cond_28
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
