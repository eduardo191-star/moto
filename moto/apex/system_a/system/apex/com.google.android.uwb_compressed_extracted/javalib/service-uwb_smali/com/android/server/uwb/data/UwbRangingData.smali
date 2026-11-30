.class public Lcom/android/server/uwb/data/UwbRangingData;
.super Ljava/lang/Object;
.source "UwbRangingData.java"


# instance fields
.field public mCurrRangingInterval:J

.field public mHusPrimarySessionId:J

.field public mMacAddressMode:I

.field public mNoOfRangingMeasures:I

.field public mRangingMeasuresType:I

.field public mRangingOwrAoaMeasure:Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;

.field public mRangingTwoWayMeasures:[Lcom/android/server/uwb/data/UwbTwoWayMeasurement;

.field public mRawNtfData:[B

.field public mRcrIndication:I

.field public mSeqCounter:J

.field public mSessionId:J

.field public mUwbDlTDoAMeasurements:[Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;


# direct methods
.method public constructor <init>(JJIJIJIILcom/android/server/uwb/data/UwbOwrAoaMeasurement;[B)V
    .registers 15

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    iput-wide p1, p0, Lcom/android/server/uwb/data/UwbRangingData;->mSeqCounter:J

    .line 55
    iput-wide p3, p0, Lcom/android/server/uwb/data/UwbRangingData;->mSessionId:J

    .line 56
    iput p5, p0, Lcom/android/server/uwb/data/UwbRangingData;->mRcrIndication:I

    .line 57
    iput-wide p6, p0, Lcom/android/server/uwb/data/UwbRangingData;->mCurrRangingInterval:J

    .line 58
    iput p8, p0, Lcom/android/server/uwb/data/UwbRangingData;->mRangingMeasuresType:I

    .line 59
    iput-wide p9, p0, Lcom/android/server/uwb/data/UwbRangingData;->mHusPrimarySessionId:J

    .line 60
    iput p11, p0, Lcom/android/server/uwb/data/UwbRangingData;->mMacAddressMode:I

    .line 61
    iput p12, p0, Lcom/android/server/uwb/data/UwbRangingData;->mNoOfRangingMeasures:I

    .line 62
    iput-object p13, p0, Lcom/android/server/uwb/data/UwbRangingData;->mRangingOwrAoaMeasure:Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;

    .line 63
    iput-object p14, p0, Lcom/android/server/uwb/data/UwbRangingData;->mRawNtfData:[B

    return-void
.end method

.method public constructor <init>(JJIJIJII[Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;[B)V
    .registers 15

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 70
    iput-wide p1, p0, Lcom/android/server/uwb/data/UwbRangingData;->mSeqCounter:J

    .line 71
    iput-wide p3, p0, Lcom/android/server/uwb/data/UwbRangingData;->mSessionId:J

    .line 72
    iput p5, p0, Lcom/android/server/uwb/data/UwbRangingData;->mRcrIndication:I

    .line 73
    iput-wide p6, p0, Lcom/android/server/uwb/data/UwbRangingData;->mCurrRangingInterval:J

    .line 74
    iput p8, p0, Lcom/android/server/uwb/data/UwbRangingData;->mRangingMeasuresType:I

    .line 75
    iput-wide p9, p0, Lcom/android/server/uwb/data/UwbRangingData;->mHusPrimarySessionId:J

    .line 76
    iput p11, p0, Lcom/android/server/uwb/data/UwbRangingData;->mMacAddressMode:I

    .line 77
    iput p12, p0, Lcom/android/server/uwb/data/UwbRangingData;->mNoOfRangingMeasures:I

    .line 78
    iput-object p13, p0, Lcom/android/server/uwb/data/UwbRangingData;->mUwbDlTDoAMeasurements:[Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;

    .line 79
    iput-object p14, p0, Lcom/android/server/uwb/data/UwbRangingData;->mRawNtfData:[B

    return-void
.end method

.method public constructor <init>(JJIJIJII[Lcom/android/server/uwb/data/UwbTwoWayMeasurement;[B)V
    .registers 15

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-wide p1, p0, Lcom/android/server/uwb/data/UwbRangingData;->mSeqCounter:J

    .line 39
    iput-wide p3, p0, Lcom/android/server/uwb/data/UwbRangingData;->mSessionId:J

    .line 40
    iput p5, p0, Lcom/android/server/uwb/data/UwbRangingData;->mRcrIndication:I

    .line 41
    iput-wide p6, p0, Lcom/android/server/uwb/data/UwbRangingData;->mCurrRangingInterval:J

    .line 42
    iput p8, p0, Lcom/android/server/uwb/data/UwbRangingData;->mRangingMeasuresType:I

    .line 43
    iput-wide p9, p0, Lcom/android/server/uwb/data/UwbRangingData;->mHusPrimarySessionId:J

    .line 44
    iput p11, p0, Lcom/android/server/uwb/data/UwbRangingData;->mMacAddressMode:I

    .line 45
    iput p12, p0, Lcom/android/server/uwb/data/UwbRangingData;->mNoOfRangingMeasures:I

    .line 46
    iput-object p13, p0, Lcom/android/server/uwb/data/UwbRangingData;->mRangingTwoWayMeasures:[Lcom/android/server/uwb/data/UwbTwoWayMeasurement;

    .line 47
    iput-object p14, p0, Lcom/android/server/uwb/data/UwbRangingData;->mRawNtfData:[B

    return-void
.end method


# virtual methods
.method public getCurrRangingInterval()J
    .registers 3

    .line 95
    iget-wide v0, p0, Lcom/android/server/uwb/data/UwbRangingData;->mCurrRangingInterval:J

    return-wide v0
.end method

.method public getHusPrimarySessionId()J
    .registers 3

    .line 103
    iget-wide v0, p0, Lcom/android/server/uwb/data/UwbRangingData;->mHusPrimarySessionId:J

    return-wide v0
.end method

.method public getMacAddressMode()I
    .registers 1

    .line 107
    iget p0, p0, Lcom/android/server/uwb/data/UwbRangingData;->mMacAddressMode:I

    return p0
.end method

.method public getNoOfRangingMeasures()I
    .registers 1

    .line 111
    iget p0, p0, Lcom/android/server/uwb/data/UwbRangingData;->mNoOfRangingMeasures:I

    return p0
.end method

.method public getRangingMeasuresType()I
    .registers 1

    .line 99
    iget p0, p0, Lcom/android/server/uwb/data/UwbRangingData;->mRangingMeasuresType:I

    return p0
.end method

.method public getRangingOwrAoaMeasure()Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;
    .registers 1

    .line 123
    iget-object p0, p0, Lcom/android/server/uwb/data/UwbRangingData;->mRangingOwrAoaMeasure:Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;

    return-object p0
.end method

.method public getRangingTwoWayMeasures()[Lcom/android/server/uwb/data/UwbTwoWayMeasurement;
    .registers 1

    .line 115
    iget-object p0, p0, Lcom/android/server/uwb/data/UwbRangingData;->mRangingTwoWayMeasures:[Lcom/android/server/uwb/data/UwbTwoWayMeasurement;

    return-object p0
.end method

.method public getRawNtfData()[B
    .registers 1

    .line 119
    iget-object p0, p0, Lcom/android/server/uwb/data/UwbRangingData;->mRawNtfData:[B

    return-object p0
.end method

.method public getRcrIndication()I
    .registers 1

    .line 91
    iget p0, p0, Lcom/android/server/uwb/data/UwbRangingData;->mRcrIndication:I

    return p0
.end method

.method public getSequenceCounter()J
    .registers 3

    .line 83
    iget-wide v0, p0, Lcom/android/server/uwb/data/UwbRangingData;->mSeqCounter:J

    return-wide v0
.end method

.method public getSessionId()J
    .registers 3

    .line 87
    iget-wide v0, p0, Lcom/android/server/uwb/data/UwbRangingData;->mSessionId:J

    return-wide v0
.end method

.method public getUwbDlTDoAMeasurements()[Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;
    .registers 1

    .line 127
    iget-object p0, p0, Lcom/android/server/uwb/data/UwbRangingData;->mUwbDlTDoAMeasurements:[Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 14

    .line 131
    iget v0, p0, Lcom/android/server/uwb/data/UwbRangingData;->mRangingMeasuresType:I

    const/4 v1, 0x1

    const/16 v2, 0x7d

    const-string v3, ", RawNotificationData = "

    const-string v4, ", NoOfRangingMeasures = "

    const-string v5, ", MacAddressMode = "

    const-string v6, ", HusPrimarySessionId = "

    const-string v7, ", RangingMeasuresType = "

    const-string v8, ", CurrRangingInterval = "

    const-string v9, ", RcrIndication = "

    const-string v10, ", SessionId = "

    const-string v11, "UwbRangingData {  SeqCounter = "

    if-ne v0, v1, :cond_7d

    .line 132
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v11, p0, Lcom/android/server/uwb/data/UwbRangingData;->mSeqCounter:J

    invoke-virtual {v0, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v10, p0, Lcom/android/server/uwb/data/UwbRangingData;->mSessionId:J

    invoke-virtual {v0, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbRangingData;->mRcrIndication:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v8, p0, Lcom/android/server/uwb/data/UwbRangingData;->mCurrRangingInterval:J

    invoke-virtual {v0, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbRangingData;->mRangingMeasuresType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v6, p0, Lcom/android/server/uwb/data/UwbRangingData;->mHusPrimarySessionId:J

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbRangingData;->mMacAddressMode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbRangingData;->mNoOfRangingMeasures:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", RangingTwoWayMeasures = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/uwb/data/UwbRangingData;->mRangingTwoWayMeasures:[Lcom/android/server/uwb/data/UwbTwoWayMeasurement;

    .line 141
    invoke-static {v1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/uwb/data/UwbRangingData;->mRawNtfData:[B

    .line 142
    invoke-static {p0}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_7d
    const/4 v1, 0x3

    if-ne v0, v1, :cond_e4

    .line 145
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v11, p0, Lcom/android/server/uwb/data/UwbRangingData;->mSeqCounter:J

    invoke-virtual {v0, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v10, p0, Lcom/android/server/uwb/data/UwbRangingData;->mSessionId:J

    invoke-virtual {v0, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbRangingData;->mRcrIndication:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v8, p0, Lcom/android/server/uwb/data/UwbRangingData;->mCurrRangingInterval:J

    invoke-virtual {v0, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbRangingData;->mRangingMeasuresType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v6, p0, Lcom/android/server/uwb/data/UwbRangingData;->mHusPrimarySessionId:J

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbRangingData;->mMacAddressMode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbRangingData;->mNoOfRangingMeasures:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", RangingOwrAoaMeasure = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/uwb/data/UwbRangingData;->mRangingOwrAoaMeasure:Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;

    .line 154
    invoke-virtual {v1}, Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/uwb/data/UwbRangingData;->mRawNtfData:[B

    .line 155
    invoke-static {p0}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_e4
    const/4 v1, 0x2

    if-ne v0, v1, :cond_14b

    .line 158
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v11, p0, Lcom/android/server/uwb/data/UwbRangingData;->mSeqCounter:J

    invoke-virtual {v0, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v10, p0, Lcom/android/server/uwb/data/UwbRangingData;->mSessionId:J

    invoke-virtual {v0, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbRangingData;->mRcrIndication:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v8, p0, Lcom/android/server/uwb/data/UwbRangingData;->mCurrRangingInterval:J

    invoke-virtual {v0, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbRangingData;->mRangingMeasuresType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v6, p0, Lcom/android/server/uwb/data/UwbRangingData;->mHusPrimarySessionId:J

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbRangingData;->mMacAddressMode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbRangingData;->mNoOfRangingMeasures:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", RangingDlTDoAMeasure = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/uwb/data/UwbRangingData;->mUwbDlTDoAMeasurements:[Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;

    .line 167
    invoke-static {v1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/uwb/data/UwbRangingData;->mRawNtfData:[B

    .line 168
    invoke-static {p0}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_14b
    const/4 p0, 0x0

    return-object p0
.end method
