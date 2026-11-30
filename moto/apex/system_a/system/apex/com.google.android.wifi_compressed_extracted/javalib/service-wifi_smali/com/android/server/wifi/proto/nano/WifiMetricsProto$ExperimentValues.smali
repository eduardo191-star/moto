.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ExperimentValues;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# instance fields
.field public dataStallCcaLevelThr:I

.field public dataStallDurationMs:I

.field public dataStallRxTputThrKbps:I

.field public dataStallTxPerThr:I

.field public dataStallTxTputThrKbps:I

.field public healthMonitorRssiPollValidTimeMs:I

.field public linkSpeedCountsLoggingEnabled:Z

.field public wifiDataStallMinTxBad:I

.field public wifiDataStallMinTxSuccessWithoutRx:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 12050
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 12051
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ExperimentValues;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ExperimentValues;

    return-void
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ExperimentValues;
    .registers 2

    const/4 v0, 0x0

    .line 12055
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ExperimentValues;->wifiDataStallMinTxBad:I

    .line 12056
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ExperimentValues;->wifiDataStallMinTxSuccessWithoutRx:I

    .line 12057
    iput-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ExperimentValues;->linkSpeedCountsLoggingEnabled:Z

    .line 12058
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ExperimentValues;->dataStallDurationMs:I

    .line 12059
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ExperimentValues;->dataStallTxTputThrKbps:I

    .line 12060
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ExperimentValues;->dataStallRxTputThrKbps:I

    .line 12061
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ExperimentValues;->dataStallTxPerThr:I

    .line 12062
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ExperimentValues;->dataStallCcaLevelThr:I

    .line 12063
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ExperimentValues;->healthMonitorRssiPollValidTimeMs:I

    const/4 v0, -0x1

    .line 12064
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 4

    .line 12103
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 12104
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ExperimentValues;->wifiDataStallMinTxBad:I

    if-eqz v1, :cond_e

    const/4 v2, 0x2

    .line 12106
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 12108
    :cond_e
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ExperimentValues;->wifiDataStallMinTxSuccessWithoutRx:I

    if-eqz v1, :cond_18

    const/4 v2, 0x3

    .line 12110
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 12112
    :cond_18
    iget-boolean v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ExperimentValues;->linkSpeedCountsLoggingEnabled:Z

    if-eqz v1, :cond_22

    const/4 v2, 0x4

    .line 12114
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeBoolSize(IZ)I

    move-result v1

    add-int/2addr v0, v1

    .line 12116
    :cond_22
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ExperimentValues;->dataStallDurationMs:I

    if-eqz v1, :cond_2c

    const/4 v2, 0x5

    .line 12118
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 12120
    :cond_2c
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ExperimentValues;->dataStallTxTputThrKbps:I

    if-eqz v1, :cond_36

    const/4 v2, 0x6

    .line 12122
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 12124
    :cond_36
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ExperimentValues;->dataStallRxTputThrKbps:I

    if-eqz v1, :cond_40

    const/4 v2, 0x7

    .line 12126
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 12128
    :cond_40
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ExperimentValues;->dataStallTxPerThr:I

    if-eqz v1, :cond_4b

    const/16 v2, 0x8

    .line 12130
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 12132
    :cond_4b
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ExperimentValues;->dataStallCcaLevelThr:I

    if-eqz v1, :cond_56

    const/16 v2, 0x9

    .line 12134
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 12136
    :cond_56
    iget p0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ExperimentValues;->healthMonitorRssiPollValidTimeMs:I

    if-eqz p0, :cond_61

    const/16 v1, 0xa

    .line 12138
    invoke-static {v1, p0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result p0

    add-int/2addr v0, p0

    :cond_61
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 4

    .line 12071
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ExperimentValues;->wifiDataStallMinTxBad:I

    if-eqz v0, :cond_8

    const/4 v1, 0x2

    .line 12072
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 12074
    :cond_8
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ExperimentValues;->wifiDataStallMinTxSuccessWithoutRx:I

    if-eqz v0, :cond_10

    const/4 v1, 0x3

    .line 12075
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 12077
    :cond_10
    iget-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ExperimentValues;->linkSpeedCountsLoggingEnabled:Z

    if-eqz v0, :cond_18

    const/4 v1, 0x4

    .line 12078
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeBool(IZ)V

    .line 12080
    :cond_18
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ExperimentValues;->dataStallDurationMs:I

    if-eqz v0, :cond_20

    const/4 v1, 0x5

    .line 12081
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 12083
    :cond_20
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ExperimentValues;->dataStallTxTputThrKbps:I

    if-eqz v0, :cond_28

    const/4 v1, 0x6

    .line 12084
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 12086
    :cond_28
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ExperimentValues;->dataStallRxTputThrKbps:I

    if-eqz v0, :cond_30

    const/4 v1, 0x7

    .line 12087
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 12089
    :cond_30
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ExperimentValues;->dataStallTxPerThr:I

    if-eqz v0, :cond_39

    const/16 v1, 0x8

    .line 12090
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 12092
    :cond_39
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ExperimentValues;->dataStallCcaLevelThr:I

    if-eqz v0, :cond_42

    const/16 v1, 0x9

    .line 12093
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 12095
    :cond_42
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ExperimentValues;->healthMonitorRssiPollValidTimeMs:I

    if-eqz v0, :cond_4b

    const/16 v1, 0xa

    .line 12096
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 12098
    :cond_4b
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
