.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConnectedClientsEvent;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# static fields
.field private static volatile _emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConnectedClientsEvent;


# instance fields
.field public autoShutdownIsEnabled:Z

.field public channelBandwidth:I

.field public channelFrequency:I

.field public clientControlIsEnabled:Z

.field public defaultShutdownTimeoutSetting:J

.field public eventType:I

.field public generation:I

.field public maxNumClientsSettingInSoftapCapability:I

.field public maxNumClientsSettingInSoftapConfiguration:I

.field public numConnectedClients:I

.field public numConnectedClientsOnCurrentFrequency:I

.field public shutdownTimeoutSettingInSoftapConfiguration:J

.field public timeStampMillis:J


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 10022
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 10023
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConnectedClientsEvent;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConnectedClientsEvent;

    return-void
.end method

.method public static emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConnectedClientsEvent;
    .registers 2

    .line 9972
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConnectedClientsEvent;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConnectedClientsEvent;

    if-nez v0, :cond_17

    .line 9973
    sget-object v0, Lcom/android/wifi/x/com/google/protobuf/nano/InternalNano;->LAZY_INIT_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 9975
    :try_start_7
    sget-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConnectedClientsEvent;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConnectedClientsEvent;

    if-nez v1, :cond_13

    const/4 v1, 0x0

    .line 9976
    new-array v1, v1, [Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConnectedClientsEvent;

    sput-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConnectedClientsEvent;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConnectedClientsEvent;

    goto :goto_13

    :catchall_11
    move-exception v1

    goto :goto_15

    .line 9978
    :cond_13
    :goto_13
    monitor-exit v0

    goto :goto_17

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_11

    throw v1

    .line 9980
    :cond_17
    :goto_17
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConnectedClientsEvent;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConnectedClientsEvent;

    return-object v0
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConnectedClientsEvent;
    .registers 4

    const/4 v0, 0x0

    .line 10027
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConnectedClientsEvent;->eventType:I

    const-wide/16 v1, 0x0

    .line 10028
    iput-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConnectedClientsEvent;->timeStampMillis:J

    .line 10029
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConnectedClientsEvent;->numConnectedClients:I

    .line 10030
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConnectedClientsEvent;->channelFrequency:I

    .line 10031
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConnectedClientsEvent;->channelBandwidth:I

    .line 10032
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConnectedClientsEvent;->maxNumClientsSettingInSoftapConfiguration:I

    .line 10033
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConnectedClientsEvent;->maxNumClientsSettingInSoftapCapability:I

    .line 10034
    iput-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConnectedClientsEvent;->shutdownTimeoutSettingInSoftapConfiguration:J

    .line 10035
    iput-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConnectedClientsEvent;->defaultShutdownTimeoutSetting:J

    .line 10036
    iput-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConnectedClientsEvent;->clientControlIsEnabled:Z

    .line 10037
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConnectedClientsEvent;->generation:I

    .line 10038
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConnectedClientsEvent;->numConnectedClientsOnCurrentFrequency:I

    .line 10039
    iput-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConnectedClientsEvent;->autoShutdownIsEnabled:Z

    const/4 v0, -0x1

    .line 10040
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 7

    .line 10091
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 10092
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConnectedClientsEvent;->eventType:I

    if-eqz v1, :cond_e

    const/4 v2, 0x1

    .line 10094
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 10096
    :cond_e
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConnectedClientsEvent;->timeStampMillis:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_1c

    const/4 v5, 0x2

    .line 10098
    invoke-static {v5, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 10100
    :cond_1c
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConnectedClientsEvent;->numConnectedClients:I

    if-eqz v1, :cond_26

    const/4 v2, 0x3

    .line 10102
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 10104
    :cond_26
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConnectedClientsEvent;->channelFrequency:I

    if-eqz v1, :cond_30

    const/4 v2, 0x4

    .line 10106
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 10108
    :cond_30
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConnectedClientsEvent;->channelBandwidth:I

    if-eqz v1, :cond_3a

    const/4 v2, 0x5

    .line 10110
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 10112
    :cond_3a
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConnectedClientsEvent;->maxNumClientsSettingInSoftapConfiguration:I

    if-eqz v1, :cond_44

    const/4 v2, 0x6

    .line 10114
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 10116
    :cond_44
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConnectedClientsEvent;->maxNumClientsSettingInSoftapCapability:I

    if-eqz v1, :cond_4e

    const/4 v2, 0x7

    .line 10118
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 10120
    :cond_4e
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConnectedClientsEvent;->shutdownTimeoutSettingInSoftapConfiguration:J

    cmp-long v5, v1, v3

    if-eqz v5, :cond_5b

    const/16 v5, 0x8

    .line 10122
    invoke-static {v5, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 10124
    :cond_5b
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConnectedClientsEvent;->defaultShutdownTimeoutSetting:J

    cmp-long v3, v1, v3

    if-eqz v3, :cond_68

    const/16 v3, 0x9

    .line 10126
    invoke-static {v3, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 10128
    :cond_68
    iget-boolean v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConnectedClientsEvent;->clientControlIsEnabled:Z

    if-eqz v1, :cond_73

    const/16 v2, 0xa

    .line 10130
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeBoolSize(IZ)I

    move-result v1

    add-int/2addr v0, v1

    .line 10132
    :cond_73
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConnectedClientsEvent;->generation:I

    if-eqz v1, :cond_7e

    const/16 v2, 0xb

    .line 10134
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 10136
    :cond_7e
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConnectedClientsEvent;->numConnectedClientsOnCurrentFrequency:I

    if-eqz v1, :cond_89

    const/16 v2, 0xc

    .line 10138
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 10140
    :cond_89
    iget-boolean p0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConnectedClientsEvent;->autoShutdownIsEnabled:Z

    if-eqz p0, :cond_94

    const/16 v1, 0xd

    .line 10142
    invoke-static {v1, p0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeBoolSize(IZ)I

    move-result p0

    add-int/2addr v0, p0

    :cond_94
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 7

    .line 10047
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConnectedClientsEvent;->eventType:I

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    .line 10048
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 10050
    :cond_8
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConnectedClientsEvent;->timeStampMillis:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_14

    const/4 v4, 0x2

    .line 10051
    invoke-virtual {p1, v4, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 10053
    :cond_14
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConnectedClientsEvent;->numConnectedClients:I

    if-eqz v0, :cond_1c

    const/4 v1, 0x3

    .line 10054
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 10056
    :cond_1c
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConnectedClientsEvent;->channelFrequency:I

    if-eqz v0, :cond_24

    const/4 v1, 0x4

    .line 10057
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 10059
    :cond_24
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConnectedClientsEvent;->channelBandwidth:I

    if-eqz v0, :cond_2c

    const/4 v1, 0x5

    .line 10060
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 10062
    :cond_2c
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConnectedClientsEvent;->maxNumClientsSettingInSoftapConfiguration:I

    if-eqz v0, :cond_34

    const/4 v1, 0x6

    .line 10063
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 10065
    :cond_34
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConnectedClientsEvent;->maxNumClientsSettingInSoftapCapability:I

    if-eqz v0, :cond_3c

    const/4 v1, 0x7

    .line 10066
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 10068
    :cond_3c
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConnectedClientsEvent;->shutdownTimeoutSettingInSoftapConfiguration:J

    cmp-long v4, v0, v2

    if-eqz v4, :cond_47

    const/16 v4, 0x8

    .line 10069
    invoke-virtual {p1, v4, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 10071
    :cond_47
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConnectedClientsEvent;->defaultShutdownTimeoutSetting:J

    cmp-long v2, v0, v2

    if-eqz v2, :cond_52

    const/16 v2, 0x9

    .line 10072
    invoke-virtual {p1, v2, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 10074
    :cond_52
    iget-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConnectedClientsEvent;->clientControlIsEnabled:Z

    if-eqz v0, :cond_5b

    const/16 v1, 0xa

    .line 10075
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeBool(IZ)V

    .line 10077
    :cond_5b
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConnectedClientsEvent;->generation:I

    if-eqz v0, :cond_64

    const/16 v1, 0xb

    .line 10078
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 10080
    :cond_64
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConnectedClientsEvent;->numConnectedClientsOnCurrentFrequency:I

    if-eqz v0, :cond_6d

    const/16 v1, 0xc

    .line 10081
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 10083
    :cond_6d
    iget-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConnectedClientsEvent;->autoShutdownIsEnabled:Z

    if-eqz v0, :cond_76

    const/16 v1, 0xd

    .line 10084
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeBool(IZ)V

    .line 10086
    :cond_76
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
