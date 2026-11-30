.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkSelectionExperimentDecisions;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# static fields
.field private static volatile _emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkSelectionExperimentDecisions;


# instance fields
.field public differentSelectionNumChoicesCounter:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

.field public experiment1Id:I

.field public experiment2Id:I

.field public sameSelectionNumChoicesCounter:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 19060
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 19061
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkSelectionExperimentDecisions;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkSelectionExperimentDecisions;

    return-void
.end method

.method public static emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkSelectionExperimentDecisions;
    .registers 2

    .line 19037
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkSelectionExperimentDecisions;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkSelectionExperimentDecisions;

    if-nez v0, :cond_17

    .line 19038
    sget-object v0, Lcom/android/wifi/x/com/google/protobuf/nano/InternalNano;->LAZY_INIT_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 19040
    :try_start_7
    sget-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkSelectionExperimentDecisions;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkSelectionExperimentDecisions;

    if-nez v1, :cond_13

    const/4 v1, 0x0

    .line 19041
    new-array v1, v1, [Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkSelectionExperimentDecisions;

    sput-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkSelectionExperimentDecisions;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkSelectionExperimentDecisions;

    goto :goto_13

    :catchall_11
    move-exception v1

    goto :goto_15

    .line 19043
    :cond_13
    :goto_13
    monitor-exit v0

    goto :goto_17

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_11

    throw v1

    .line 19045
    :cond_17
    :goto_17
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkSelectionExperimentDecisions;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkSelectionExperimentDecisions;

    return-object v0
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkSelectionExperimentDecisions;
    .registers 2

    const/4 v0, 0x0

    .line 19065
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkSelectionExperimentDecisions;->experiment1Id:I

    .line 19066
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkSelectionExperimentDecisions;->experiment2Id:I

    .line 19067
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkSelectionExperimentDecisions;->sameSelectionNumChoicesCounter:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    .line 19068
    invoke-static {}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;->emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkSelectionExperimentDecisions;->differentSelectionNumChoicesCounter:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    const/4 v0, -0x1

    .line 19069
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 6

    .line 19103
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 19104
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkSelectionExperimentDecisions;->experiment1Id:I

    if-eqz v1, :cond_e

    const/4 v2, 0x1

    .line 19106
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 19108
    :cond_e
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkSelectionExperimentDecisions;->experiment2Id:I

    if-eqz v1, :cond_18

    const/4 v2, 0x2

    .line 19110
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 19112
    :cond_18
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkSelectionExperimentDecisions;->sameSelectionNumChoicesCounter:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    const/4 v2, 0x0

    if-eqz v1, :cond_33

    array-length v1, v1

    if-lez v1, :cond_33

    move v1, v2

    .line 19113
    :goto_21
    iget-object v3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkSelectionExperimentDecisions;->sameSelectionNumChoicesCounter:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    array-length v4, v3

    if-ge v1, v4, :cond_33

    .line 19114
    aget-object v3, v3, v1

    if-eqz v3, :cond_30

    const/4 v4, 0x3

    .line 19117
    invoke-static {v4, v3}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v3

    add-int/2addr v0, v3

    :cond_30
    add-int/lit8 v1, v1, 0x1

    goto :goto_21

    .line 19121
    :cond_33
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkSelectionExperimentDecisions;->differentSelectionNumChoicesCounter:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    if-eqz v1, :cond_4c

    array-length v1, v1

    if-lez v1, :cond_4c

    .line 19122
    :goto_3a
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkSelectionExperimentDecisions;->differentSelectionNumChoicesCounter:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    array-length v3, v1

    if-ge v2, v3, :cond_4c

    .line 19123
    aget-object v1, v1, v2

    if-eqz v1, :cond_49

    const/4 v3, 0x4

    .line 19126
    invoke-static {v3, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v1

    add-int/2addr v0, v1

    :cond_49
    add-int/lit8 v2, v2, 0x1

    goto :goto_3a

    :cond_4c
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 6

    .line 19076
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkSelectionExperimentDecisions;->experiment1Id:I

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    .line 19077
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 19079
    :cond_8
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkSelectionExperimentDecisions;->experiment2Id:I

    if-eqz v0, :cond_10

    const/4 v1, 0x2

    .line 19080
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 19082
    :cond_10
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkSelectionExperimentDecisions;->sameSelectionNumChoicesCounter:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    const/4 v1, 0x0

    if-eqz v0, :cond_29

    array-length v0, v0

    if-lez v0, :cond_29

    move v0, v1

    .line 19083
    :goto_19
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkSelectionExperimentDecisions;->sameSelectionNumChoicesCounter:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    array-length v3, v2

    if-ge v0, v3, :cond_29

    .line 19084
    aget-object v2, v2, v0

    if-eqz v2, :cond_26

    const/4 v3, 0x3

    .line 19086
    invoke-virtual {p1, v3, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_26
    add-int/lit8 v0, v0, 0x1

    goto :goto_19

    .line 19090
    :cond_29
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkSelectionExperimentDecisions;->differentSelectionNumChoicesCounter:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    if-eqz v0, :cond_40

    array-length v0, v0

    if-lez v0, :cond_40

    .line 19091
    :goto_30
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkSelectionExperimentDecisions;->differentSelectionNumChoicesCounter:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    array-length v2, v0

    if-ge v1, v2, :cond_40

    .line 19092
    aget-object v0, v0, v1

    if-eqz v0, :cond_3d

    const/4 v2, 0x4

    .line 19094
    invoke-virtual {p1, v2, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    :cond_3d
    add-int/lit8 v1, v1, 0x1

    goto :goto_30

    .line 19098
    :cond_40
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
