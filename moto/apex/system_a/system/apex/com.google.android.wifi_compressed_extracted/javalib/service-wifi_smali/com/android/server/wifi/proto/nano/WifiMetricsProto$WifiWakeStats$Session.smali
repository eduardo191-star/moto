.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# static fields
.field private static volatile _emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;


# instance fields
.field public initializeEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session$Event;

.field public lockedNetworksAtInitialize:I

.field public lockedNetworksAtStart:I

.field public resetEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session$Event;

.field public startTimeMillis:J

.field public unlockEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session$Event;

.field public wakeupEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session$Event;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 10667
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 10668
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;

    return-void
.end method

.method public static emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;
    .registers 2

    .line 10635
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;

    if-nez v0, :cond_17

    .line 10636
    sget-object v0, Lcom/android/wifi/x/com/google/protobuf/nano/InternalNano;->LAZY_INIT_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 10638
    :try_start_7
    sget-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;

    if-nez v1, :cond_13

    const/4 v1, 0x0

    .line 10639
    new-array v1, v1, [Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;

    sput-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;

    goto :goto_13

    :catchall_11
    move-exception v1

    goto :goto_15

    .line 10641
    :cond_13
    :goto_13
    monitor-exit v0

    goto :goto_17

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_11

    throw v1

    .line 10643
    :cond_17
    :goto_17
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;

    return-object v0
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;
    .registers 3

    const-wide/16 v0, 0x0

    .line 10672
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;->startTimeMillis:J

    const/4 v0, 0x0

    .line 10673
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;->lockedNetworksAtStart:I

    .line 10674
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;->lockedNetworksAtInitialize:I

    const/4 v0, 0x0

    .line 10675
    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;->initializeEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session$Event;

    .line 10676
    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;->unlockEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session$Event;

    .line 10677
    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;->wakeupEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session$Event;

    .line 10678
    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;->resetEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session$Event;

    const/4 v0, -0x1

    .line 10679
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 6

    .line 10712
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 10713
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;->startTimeMillis:J

    const-wide/16 v3, 0x0

    cmp-long v3, v1, v3

    if-eqz v3, :cond_12

    const/4 v3, 0x1

    .line 10715
    invoke-static {v3, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 10717
    :cond_12
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;->lockedNetworksAtStart:I

    if-eqz v1, :cond_1c

    const/4 v2, 0x2

    .line 10719
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 10721
    :cond_1c
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;->unlockEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session$Event;

    if-eqz v1, :cond_26

    const/4 v2, 0x3

    .line 10723
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v1

    add-int/2addr v0, v1

    .line 10725
    :cond_26
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;->wakeupEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session$Event;

    if-eqz v1, :cond_30

    const/4 v2, 0x4

    .line 10727
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v1

    add-int/2addr v0, v1

    .line 10729
    :cond_30
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;->resetEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session$Event;

    if-eqz v1, :cond_3a

    const/4 v2, 0x5

    .line 10731
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v1

    add-int/2addr v0, v1

    .line 10733
    :cond_3a
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;->lockedNetworksAtInitialize:I

    if-eqz v1, :cond_44

    const/4 v2, 0x6

    .line 10735
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 10737
    :cond_44
    iget-object p0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;->initializeEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session$Event;

    if-eqz p0, :cond_4e

    const/4 v1, 0x7

    .line 10739
    invoke-static {v1, p0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result p0

    add-int/2addr v0, p0

    :cond_4e
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 6

    .line 10686
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;->startTimeMillis:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-eqz v2, :cond_c

    const/4 v2, 0x1

    .line 10687
    invoke-virtual {p1, v2, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 10689
    :cond_c
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;->lockedNetworksAtStart:I

    if-eqz v0, :cond_14

    const/4 v1, 0x2

    .line 10690
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 10692
    :cond_14
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;->unlockEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session$Event;

    if-eqz v0, :cond_1c

    const/4 v1, 0x3

    .line 10693
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    .line 10695
    :cond_1c
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;->wakeupEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session$Event;

    if-eqz v0, :cond_24

    const/4 v1, 0x4

    .line 10696
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    .line 10698
    :cond_24
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;->resetEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session$Event;

    if-eqz v0, :cond_2c

    const/4 v1, 0x5

    .line 10699
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    .line 10701
    :cond_2c
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;->lockedNetworksAtInitialize:I

    if-eqz v0, :cond_34

    const/4 v1, 0x6

    .line 10702
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 10704
    :cond_34
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;->initializeEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session$Event;

    if-eqz v0, :cond_3c

    const/4 v1, 0x7

    .line 10705
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    .line 10707
    :cond_3c
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
