.class public final Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;
.super Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;
.source "WifiMetricsProto.java"


# static fields
.field private static volatile _emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;


# instance fields
.field public attributionTag:Ljava/lang/String;

.field public band:I

.field public connectionType:I

.field public connectivityLevelFailureCode:I

.field public durationTakenToConnectMillis:I

.field public fallbackToNegotiationOnInviteStatusInfoUnavailable:Z

.field public frequencyMhz:I

.field public groupRole:I

.field public isCountryCodeWorldMode:Z

.field public staFrequencyMhz:I

.field public startTimeMillis:J

.field public tryCount:I

.field public uid:I

.field public wpsMethod:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 16874
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;-><init>()V

    .line 16875
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;

    return-void
.end method

.method public static emptyArray()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;
    .registers 2

    .line 16821
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;

    if-nez v0, :cond_17

    .line 16822
    sget-object v0, Lcom/android/wifi/x/com/google/protobuf/nano/InternalNano;->LAZY_INIT_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 16824
    :try_start_7
    sget-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;

    if-nez v1, :cond_13

    const/4 v1, 0x0

    .line 16825
    new-array v1, v1, [Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;

    sput-object v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;

    goto :goto_13

    :catchall_11
    move-exception v1

    goto :goto_15

    .line 16827
    :cond_13
    :goto_13
    monitor-exit v0

    goto :goto_17

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_11

    throw v1

    .line 16829
    :cond_17
    :goto_17
    sget-object v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->_emptyArray:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;

    return-object v0
.end method


# virtual methods
.method public clear()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;
    .registers 3

    const-wide/16 v0, 0x0

    .line 16879
    iput-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->startTimeMillis:J

    const/4 v0, 0x0

    .line 16880
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->connectionType:I

    const/4 v1, -0x1

    .line 16881
    iput v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->wpsMethod:I

    .line 16882
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->durationTakenToConnectMillis:I

    .line 16883
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->connectivityLevelFailureCode:I

    .line 16884
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->groupRole:I

    .line 16885
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->band:I

    .line 16886
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->frequencyMhz:I

    .line 16887
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->staFrequencyMhz:I

    .line 16888
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->uid:I

    .line 16889
    iput-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->isCountryCodeWorldMode:Z

    .line 16890
    iput-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->fallbackToNegotiationOnInviteStatusInfoUnavailable:Z

    .line 16891
    iput v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->tryCount:I

    .line 16892
    const-string v0, ""

    iput-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->attributionTag:Ljava/lang/String;

    .line 16893
    iput v1, p0, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->cachedSize:I

    return-object p0
.end method

.method protected computeSerializedSize()I
    .registers 6

    .line 16947
    invoke-super {p0}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->computeSerializedSize()I

    move-result v0

    .line 16948
    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->startTimeMillis:J

    const-wide/16 v3, 0x0

    cmp-long v3, v1, v3

    if-eqz v3, :cond_12

    const/4 v3, 0x1

    .line 16950
    invoke-static {v3, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt64Size(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 16952
    :cond_12
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->connectionType:I

    if-eqz v1, :cond_1c

    const/4 v2, 0x2

    .line 16954
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 16956
    :cond_1c
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->wpsMethod:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_27

    const/4 v2, 0x3

    .line 16958
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 16960
    :cond_27
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->durationTakenToConnectMillis:I

    if-eqz v1, :cond_31

    const/4 v2, 0x4

    .line 16962
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 16964
    :cond_31
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->connectivityLevelFailureCode:I

    if-eqz v1, :cond_3b

    const/4 v2, 0x5

    .line 16966
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 16968
    :cond_3b
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->groupRole:I

    if-eqz v1, :cond_45

    const/4 v2, 0x6

    .line 16970
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 16972
    :cond_45
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->band:I

    if-eqz v1, :cond_4f

    const/4 v2, 0x7

    .line 16974
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 16976
    :cond_4f
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->frequencyMhz:I

    if-eqz v1, :cond_5a

    const/16 v2, 0x8

    .line 16978
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 16980
    :cond_5a
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->staFrequencyMhz:I

    if-eqz v1, :cond_65

    const/16 v2, 0x9

    .line 16982
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 16984
    :cond_65
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->uid:I

    if-eqz v1, :cond_70

    const/16 v2, 0xa

    .line 16986
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 16988
    :cond_70
    iget-boolean v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->isCountryCodeWorldMode:Z

    if-eqz v1, :cond_7b

    const/16 v2, 0xb

    .line 16990
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeBoolSize(IZ)I

    move-result v1

    add-int/2addr v0, v1

    .line 16992
    :cond_7b
    iget-boolean v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->fallbackToNegotiationOnInviteStatusInfoUnavailable:Z

    if-eqz v1, :cond_86

    const/16 v2, 0xc

    .line 16994
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeBoolSize(IZ)I

    move-result v1

    add-int/2addr v0, v1

    .line 16996
    :cond_86
    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->tryCount:I

    if-eqz v1, :cond_91

    const/16 v2, 0xd

    .line 16998
    invoke-static {v2, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 17000
    :cond_91
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->attributionTag:Ljava/lang/String;

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a4

    const/16 v1, 0xe

    .line 17001
    iget-object p0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->attributionTag:Ljava/lang/String;

    .line 17002
    invoke-static {v1, p0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->computeStringSize(ILjava/lang/String;)I

    move-result p0

    add-int/2addr v0, p0

    :cond_a4
    return v0
.end method

.method public writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V
    .registers 6

    .line 16900
    iget-wide v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->startTimeMillis:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-eqz v2, :cond_c

    const/4 v2, 0x1

    .line 16901
    invoke-virtual {p1, v2, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt64(IJ)V

    .line 16903
    :cond_c
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->connectionType:I

    if-eqz v0, :cond_14

    const/4 v1, 0x2

    .line 16904
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 16906
    :cond_14
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->wpsMethod:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1d

    const/4 v1, 0x3

    .line 16907
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 16909
    :cond_1d
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->durationTakenToConnectMillis:I

    if-eqz v0, :cond_25

    const/4 v1, 0x4

    .line 16910
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 16912
    :cond_25
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->connectivityLevelFailureCode:I

    if-eqz v0, :cond_2d

    const/4 v1, 0x5

    .line 16913
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 16915
    :cond_2d
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->groupRole:I

    if-eqz v0, :cond_35

    const/4 v1, 0x6

    .line 16916
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 16918
    :cond_35
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->band:I

    if-eqz v0, :cond_3d

    const/4 v1, 0x7

    .line 16919
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 16921
    :cond_3d
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->frequencyMhz:I

    if-eqz v0, :cond_46

    const/16 v1, 0x8

    .line 16922
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 16924
    :cond_46
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->staFrequencyMhz:I

    if-eqz v0, :cond_4f

    const/16 v1, 0x9

    .line 16925
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 16927
    :cond_4f
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->uid:I

    if-eqz v0, :cond_58

    const/16 v1, 0xa

    .line 16928
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 16930
    :cond_58
    iget-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->isCountryCodeWorldMode:Z

    if-eqz v0, :cond_61

    const/16 v1, 0xb

    .line 16931
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeBool(IZ)V

    .line 16933
    :cond_61
    iget-boolean v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->fallbackToNegotiationOnInviteStatusInfoUnavailable:Z

    if-eqz v0, :cond_6a

    const/16 v1, 0xc

    .line 16934
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeBool(IZ)V

    .line 16936
    :cond_6a
    iget v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->tryCount:I

    if-eqz v0, :cond_73

    const/16 v1, 0xd

    .line 16937
    invoke-virtual {p1, v1, v0}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeInt32(II)V

    .line 16939
    :cond_73
    iget-object v0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->attributionTag:Ljava/lang/String;

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_84

    const/16 v0, 0xe

    .line 16940
    iget-object v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$P2pConnectionEvent;->attributionTag:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;->writeString(ILjava/lang/String;)V

    .line 16942
    :cond_84
    invoke-super {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/nano/MessageNano;->writeTo(Lcom/android/wifi/x/com/google/protobuf/nano/CodedOutputByteBufferNano;)V

    return-void
.end method
