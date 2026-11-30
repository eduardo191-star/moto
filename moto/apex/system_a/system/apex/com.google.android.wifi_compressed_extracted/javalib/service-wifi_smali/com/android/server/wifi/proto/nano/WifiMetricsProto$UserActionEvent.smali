.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserActionEvent;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# static fields
.field private static volatile _emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserActionEvent;


# instance fields
.field public eventType:I

.field public networkDisableReason:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkDisableReason;

.field public startTimeMillis:J

.field public targetNetworkInfo:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$TargetNetworkInfo;

.field public wifiStatus:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiStatus;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 20799
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 20800
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserActionEvent;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserActionEvent;

    return-void
.end method

.method public static emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserActionEvent;
    .registers 2

    .line 20773
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserActionEvent;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserActionEvent;

    if-nez v0, :cond_17

    .line 20774
    sget-object v0, Lcom/android/wifi/x/com/google/protobuf/nano/InternalNano;->LAZY_INIT_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 20776
    :try_start_7
    sget-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserActionEvent;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserActionEvent;

    if-nez v1, :cond_13

    const/4 v1, 0x0

    .line 20777
    new-array v1, v1, [Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserActionEvent;

    sput-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserActionEvent;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserActionEvent;

    goto :goto_13

    :catchall_11
    move-exception v1

    goto :goto_15

    .line 20779
    :cond_13
    :goto_13
    monitor-exit v0

    goto :goto_17

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_11

    throw v1

    .line 20781
    :cond_17
    :goto_17
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserActionEvent;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserActionEvent;

    return-object v0
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserActionEvent;
    .registers 3

    const/4 v0, 0x0

    .line 20804
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserActionEvent;->eventType:I

    const-wide/16 v0, 0x0

    .line 20805
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserActionEvent;->startTimeMillis:J

    const/4 v0, 0x0

    .line 20806
    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserActionEvent;->targetNetworkInfo:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$TargetNetworkInfo;

    .line 20807
    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserActionEvent;->wifiStatus:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiStatus;

    .line 20808
    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserActionEvent;->networkDisableReason:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkDisableReason;

    const/4 v0, -0x1

    .line 20809
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 6

    .line 20836
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 20837
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserActionEvent;->eventType:I

    if-eqz v1, :cond_e

    const/4 v2, 0x1

    .line 20839
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 20841
    :cond_e
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserActionEvent;->startTimeMillis:J

    const-wide/16 v3, 0x0

    cmp-long v3, v1, v3

    if-eqz v3, :cond_1c

    const/4 v3, 0x2

    .line 20843
    invoke-static {v3, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 20845
    :cond_1c
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserActionEvent;->targetNetworkInfo:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$TargetNetworkInfo;

    if-eqz v1, :cond_26

    const/4 v2, 0x3

    .line 20847
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v1

    add-int/2addr v0, v1

    .line 20849
    :cond_26
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserActionEvent;->wifiStatus:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiStatus;

    if-eqz v1, :cond_30

    const/4 v2, 0x4

    .line 20851
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v1

    add-int/2addr v0, v1

    .line 20853
    :cond_30
    iget-object p0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserActionEvent;->networkDisableReason:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkDisableReason;

    if-eqz p0, :cond_3a

    const/4 v1, 0x5

    .line 20855
    invoke-static {v1, p0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result p0

    add-int/2addr v0, p0

    :cond_3a
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 6

    .line 20816
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserActionEvent;->eventType:I

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    .line 20817
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 20819
    :cond_8
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserActionEvent;->startTimeMillis:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-eqz v2, :cond_14

    const/4 v2, 0x2

    .line 20820
    invoke-virtual {p1, v2, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 20822
    :cond_14
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserActionEvent;->targetNetworkInfo:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$TargetNetworkInfo;

    if-eqz v0, :cond_1c

    const/4 v1, 0x3

    .line 20823
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    .line 20825
    :cond_1c
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserActionEvent;->wifiStatus:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiStatus;

    if-eqz v0, :cond_24

    const/4 v1, 0x4

    .line 20826
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    .line 20828
    :cond_24
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserActionEvent;->networkDisableReason:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkDisableReason;

    if-eqz v0, :cond_2c

    const/4 v1, 0x5

    .line 20829
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    .line 20831
    :cond_2c
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
