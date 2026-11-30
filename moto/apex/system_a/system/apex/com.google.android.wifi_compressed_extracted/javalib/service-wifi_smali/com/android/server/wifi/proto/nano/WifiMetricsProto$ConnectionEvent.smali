.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# static fields
.field private static volatile _emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;


# instance fields
.field public automaticBugReportTaken:Z

.field public connectionNominator:I

.field public connectionResult:I

.field public connectivityLevelFailureCode:I

.field public durationTakenToConnectMillis:I

.field public interfaceName:Ljava/lang/String;

.field public interfaceRole:I

.field public isCarrierMerged:Z

.field public isFirstConnectionAfterBoot:Z

.field public isOsuProvisioned:Z

.field public level2FailureCode:I

.field public level2FailureReason:I

.field public networkCreator:I

.field public networkSelectorExperimentId:I

.field public networkType:I

.field public numBssidInBlocklist:I

.field public numConsecutiveConnectionFailure:I

.field public roamType:I

.field public routerFingerprint:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;

.field public screenOn:Z

.field public signalStrength:I

.field public startTimeMillis:J

.field public startTimeSinceBootMillis:J

.field public useAggressiveMac:Z

.field public useRandomizedMac:Z


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 5883
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 5884
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;

    return-void
.end method

.method public static emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;
    .registers 2

    .line 5797
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;

    if-nez v0, :cond_17

    .line 5798
    sget-object v0, Lcom/android/wifi/x/com/google/protobuf/nano/InternalNano;->LAZY_INIT_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 5800
    :try_start_7
    sget-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;

    if-nez v1, :cond_13

    const/4 v1, 0x0

    .line 5801
    new-array v1, v1, [Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;

    sput-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;

    goto :goto_13

    :catchall_11
    move-exception v1

    goto :goto_15

    .line 5803
    :cond_13
    :goto_13
    monitor-exit v0

    goto :goto_17

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_11

    throw v1

    .line 5805
    :cond_17
    :goto_17
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;

    return-object v0
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;
    .registers 4

    const-wide/16 v0, 0x0

    .line 5888
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->startTimeMillis:J

    .line 5889
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->startTimeSinceBootMillis:J

    const/4 v0, 0x0

    .line 5890
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->durationTakenToConnectMillis:I

    const/4 v1, 0x0

    .line 5891
    iput-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->routerFingerprint:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;

    .line 5892
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->signalStrength:I

    .line 5893
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->roamType:I

    .line 5894
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->connectionResult:I

    .line 5895
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->level2FailureCode:I

    .line 5896
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->connectivityLevelFailureCode:I

    .line 5897
    iput-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->automaticBugReportTaken:Z

    .line 5898
    iput-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->useRandomizedMac:Z

    .line 5899
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->connectionNominator:I

    .line 5900
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->networkSelectorExperimentId:I

    .line 5901
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->level2FailureReason:I

    .line 5902
    iput-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->useAggressiveMac:Z

    .line 5903
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->numBssidInBlocklist:I

    .line 5904
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->networkType:I

    .line 5905
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->networkCreator:I

    .line 5906
    iput-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->screenOn:Z

    const/4 v1, -0x1

    .line 5907
    iput v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->numConsecutiveConnectionFailure:I

    .line 5908
    iput-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->isOsuProvisioned:Z

    .line 5909
    const-string v2, ""

    iput-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->interfaceName:Ljava/lang/String;

    .line 5910
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->interfaceRole:I

    .line 5911
    iput-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->isCarrierMerged:Z

    .line 5912
    iput-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->isFirstConnectionAfterBoot:Z

    .line 5913
    iput v1, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 7

    .line 6000
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 6001
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->startTimeMillis:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_12

    const/4 v5, 0x1

    .line 6003
    invoke-static {v5, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 6005
    :cond_12
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->durationTakenToConnectMillis:I

    if-eqz v1, :cond_1c

    const/4 v2, 0x2

    .line 6007
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 6009
    :cond_1c
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->routerFingerprint:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;

    if-eqz v1, :cond_26

    const/4 v2, 0x3

    .line 6011
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeMessageSize(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)I

    move-result v1

    add-int/2addr v0, v1

    .line 6013
    :cond_26
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->signalStrength:I

    if-eqz v1, :cond_30

    const/4 v2, 0x4

    .line 6015
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 6017
    :cond_30
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->roamType:I

    if-eqz v1, :cond_3a

    const/4 v2, 0x5

    .line 6019
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 6021
    :cond_3a
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->connectionResult:I

    if-eqz v1, :cond_44

    const/4 v2, 0x6

    .line 6023
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 6025
    :cond_44
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->level2FailureCode:I

    if-eqz v1, :cond_4e

    const/4 v2, 0x7

    .line 6027
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 6029
    :cond_4e
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->connectivityLevelFailureCode:I

    if-eqz v1, :cond_59

    const/16 v2, 0x8

    .line 6031
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 6033
    :cond_59
    iget-boolean v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->automaticBugReportTaken:Z

    if-eqz v1, :cond_64

    const/16 v2, 0x9

    .line 6035
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeBoolSize(IZ)I

    move-result v1

    add-int/2addr v0, v1

    .line 6037
    :cond_64
    iget-boolean v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->useRandomizedMac:Z

    if-eqz v1, :cond_6f

    const/16 v2, 0xa

    .line 6039
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeBoolSize(IZ)I

    move-result v1

    add-int/2addr v0, v1

    .line 6041
    :cond_6f
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->connectionNominator:I

    if-eqz v1, :cond_7a

    const/16 v2, 0xb

    .line 6043
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 6045
    :cond_7a
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->networkSelectorExperimentId:I

    if-eqz v1, :cond_85

    const/16 v2, 0xc

    .line 6047
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 6049
    :cond_85
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->level2FailureReason:I

    if-eqz v1, :cond_90

    const/16 v2, 0xd

    .line 6051
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 6053
    :cond_90
    iget-boolean v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->useAggressiveMac:Z

    if-eqz v1, :cond_9b

    const/16 v2, 0xe

    .line 6055
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeBoolSize(IZ)I

    move-result v1

    add-int/2addr v0, v1

    .line 6057
    :cond_9b
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->numBssidInBlocklist:I

    if-eqz v1, :cond_a6

    const/16 v2, 0xf

    .line 6059
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 6061
    :cond_a6
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->networkType:I

    if-eqz v1, :cond_b1

    const/16 v2, 0x10

    .line 6063
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 6065
    :cond_b1
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->networkCreator:I

    if-eqz v1, :cond_bc

    const/16 v2, 0x11

    .line 6067
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 6069
    :cond_bc
    iget-boolean v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->screenOn:Z

    if-eqz v1, :cond_c7

    const/16 v2, 0x12

    .line 6071
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeBoolSize(IZ)I

    move-result v1

    add-int/2addr v0, v1

    .line 6073
    :cond_c7
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->numConsecutiveConnectionFailure:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_d3

    const/16 v2, 0x13

    .line 6075
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 6077
    :cond_d3
    iget-boolean v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->isOsuProvisioned:Z

    if-eqz v1, :cond_de

    const/16 v2, 0x14

    .line 6079
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeBoolSize(IZ)I

    move-result v1

    add-int/2addr v0, v1

    .line 6081
    :cond_de
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->interfaceName:Ljava/lang/String;

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f1

    const/16 v1, 0x1b

    .line 6082
    iget-object v2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->interfaceName:Ljava/lang/String;

    .line 6083
    invoke-static {v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeStringSize(ILjava/lang/String;)I

    move-result v1

    add-int/2addr v0, v1

    .line 6085
    :cond_f1
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->startTimeSinceBootMillis:J

    cmp-long v3, v1, v3

    if-eqz v3, :cond_fe

    const/16 v3, 0x1c

    .line 6087
    invoke-static {v3, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 6089
    :cond_fe
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->interfaceRole:I

    if-eqz v1, :cond_109

    const/16 v2, 0x1d

    .line 6091
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 6093
    :cond_109
    iget-boolean v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->isCarrierMerged:Z

    if-eqz v1, :cond_114

    const/16 v2, 0x1e

    .line 6095
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeBoolSize(IZ)I

    move-result v1

    add-int/2addr v0, v1

    .line 6097
    :cond_114
    iget-boolean p0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->isFirstConnectionAfterBoot:Z

    if-eqz p0, :cond_11f

    const/16 v1, 0x1f

    .line 6099
    invoke-static {v1, p0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeBoolSize(IZ)I

    move-result p0

    add-int/2addr v0, p0

    :cond_11f
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 7

    .line 5920
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->startTimeMillis:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_c

    const/4 v4, 0x1

    .line 5921
    invoke-virtual {p1, v4, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 5923
    :cond_c
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->durationTakenToConnectMillis:I

    if-eqz v0, :cond_14

    const/4 v1, 0x2

    .line 5924
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 5926
    :cond_14
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->routerFingerprint:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;

    if-eqz v0, :cond_1c

    const/4 v1, 0x3

    .line 5927
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeMessage(ILcom/android/wifi/x/com/google/protobuf/nano/MessageNano;)V

    .line 5929
    :cond_1c
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->signalStrength:I

    if-eqz v0, :cond_24

    const/4 v1, 0x4

    .line 5930
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 5932
    :cond_24
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->roamType:I

    if-eqz v0, :cond_2c

    const/4 v1, 0x5

    .line 5933
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 5935
    :cond_2c
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->connectionResult:I

    if-eqz v0, :cond_34

    const/4 v1, 0x6

    .line 5936
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 5938
    :cond_34
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->level2FailureCode:I

    if-eqz v0, :cond_3c

    const/4 v1, 0x7

    .line 5939
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 5941
    :cond_3c
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->connectivityLevelFailureCode:I

    if-eqz v0, :cond_45

    const/16 v1, 0x8

    .line 5942
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 5944
    :cond_45
    iget-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->automaticBugReportTaken:Z

    if-eqz v0, :cond_4e

    const/16 v1, 0x9

    .line 5945
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeBool(IZ)V

    .line 5947
    :cond_4e
    iget-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->useRandomizedMac:Z

    if-eqz v0, :cond_57

    const/16 v1, 0xa

    .line 5948
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeBool(IZ)V

    .line 5950
    :cond_57
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->connectionNominator:I

    if-eqz v0, :cond_60

    const/16 v1, 0xb

    .line 5951
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 5953
    :cond_60
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->networkSelectorExperimentId:I

    if-eqz v0, :cond_69

    const/16 v1, 0xc

    .line 5954
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 5956
    :cond_69
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->level2FailureReason:I

    if-eqz v0, :cond_72

    const/16 v1, 0xd

    .line 5957
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 5959
    :cond_72
    iget-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->useAggressiveMac:Z

    if-eqz v0, :cond_7b

    const/16 v1, 0xe

    .line 5960
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeBool(IZ)V

    .line 5962
    :cond_7b
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->numBssidInBlocklist:I

    if-eqz v0, :cond_84

    const/16 v1, 0xf

    .line 5963
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 5965
    :cond_84
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->networkType:I

    if-eqz v0, :cond_8d

    const/16 v1, 0x10

    .line 5966
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 5968
    :cond_8d
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->networkCreator:I

    if-eqz v0, :cond_96

    const/16 v1, 0x11

    .line 5969
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 5971
    :cond_96
    iget-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->screenOn:Z

    if-eqz v0, :cond_9f

    const/16 v1, 0x12

    .line 5972
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeBool(IZ)V

    .line 5974
    :cond_9f
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->numConsecutiveConnectionFailure:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_a9

    const/16 v1, 0x13

    .line 5975
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 5977
    :cond_a9
    iget-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->isOsuProvisioned:Z

    if-eqz v0, :cond_b2

    const/16 v1, 0x14

    .line 5978
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeBool(IZ)V

    .line 5980
    :cond_b2
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->interfaceName:Ljava/lang/String;

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c3

    const/16 v0, 0x1b

    .line 5981
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->interfaceName:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeString(ILjava/lang/String;)V

    .line 5983
    :cond_c3
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->startTimeSinceBootMillis:J

    cmp-long v2, v0, v2

    if-eqz v2, :cond_ce

    const/16 v2, 0x1c

    .line 5984
    invoke-virtual {p1, v2, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 5986
    :cond_ce
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->interfaceRole:I

    if-eqz v0, :cond_d7

    const/16 v1, 0x1d

    .line 5987
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 5989
    :cond_d7
    iget-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->isCarrierMerged:Z

    if-eqz v0, :cond_e0

    const/16 v1, 0x1e

    .line 5990
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeBool(IZ)V

    .line 5992
    :cond_e0
    iget-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->isFirstConnectionAfterBoot:Z

    if-eqz v0, :cond_e9

    const/16 v1, 0x1f

    .line 5993
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeBool(IZ)V

    .line 5995
    :cond_e9
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
