.class public Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;
.super Ljava/lang/Object;
.source "UwbDlTDoAMeasurement.java"


# instance fields
.field public mActiveRangingRounds:[B

.field public mAnchorCfo:F

.field public mAnchorLocation:[B

.field public mAoaAzimuth:F

.field public mAoaAzimuthFom:I

.field public mAoaElevation:F

.field public mAoaElevationFom:I

.field public mBlockIndex:I

.field public mCfo:F

.field public mInitiatorReplyTime:J

.field public mInitiatorResponderTof:I

.field public mMacAddress:[B

.field public mMessageControl:I

.field public mMessageType:I

.field public mNLoS:I

.field public mResponderReplyTime:J

.field public mRoundIndex:I

.field public mRssi:I

.field public mRxTimestamp:J

.field public mStatus:I

.field public mTxTimestamp:J


# direct methods
.method public constructor <init>([BIIIIIIIIIIIJJIIJJI[B[B)V
    .registers 26

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    iput-object p1, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mMacAddress:[B

    .line 52
    iput p2, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mStatus:I

    .line 53
    iput p3, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mMessageType:I

    .line 54
    iput p4, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mMessageControl:I

    .line 55
    iput p5, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mBlockIndex:I

    .line 56
    iput p6, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mRoundIndex:I

    .line 57
    iput p7, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mNLoS:I

    .line 58
    invoke-direct {p0, p8}, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->toFloatFromQ9_7_Format(I)F

    move-result p1

    iput p1, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mAoaAzimuth:F

    .line 59
    iput p9, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mAoaAzimuthFom:I

    .line 60
    invoke-direct {p0, p10}, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->toFloatFromQ9_7_Format(I)F

    move-result p1

    iput p1, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mAoaElevation:F

    .line 61
    iput p11, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mAoaElevationFom:I

    .line 62
    div-int/lit8 p12, p12, 0x2

    neg-int p1, p12

    iput p1, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mRssi:I

    .line 63
    iput-wide p13, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mTxTimestamp:J

    move-wide p1, p15

    .line 64
    iput-wide p1, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mRxTimestamp:J

    move/from16 p1, p17

    .line 65
    invoke-direct {p0, p1}, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->toFloatFromQ6_10_Format(I)F

    move-result p1

    iput p1, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mAnchorCfo:F

    move/from16 p1, p18

    .line 66
    invoke-direct {p0, p1}, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->toFloatFromQ6_10_Format(I)F

    move-result p1

    iput p1, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mCfo:F

    move-wide/from16 p1, p19

    .line 67
    iput-wide p1, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mInitiatorReplyTime:J

    move-wide/from16 p1, p21

    .line 68
    iput-wide p1, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mResponderReplyTime:J

    move/from16 p1, p23

    .line 69
    iput p1, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mInitiatorResponderTof:I

    move-object/from16 p1, p24

    .line 70
    iput-object p1, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mAnchorLocation:[B

    move-object/from16 p1, p25

    .line 71
    iput-object p1, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mActiveRangingRounds:[B

    return-void
.end method

.method private toFloatFromQ6_10_Format(I)F
    .registers 3

    const/16 p0, 0x10

    .line 164
    invoke-static {p1, p0}, Lcom/android/server/uwb/util/UwbUtil;->twos_compliment(II)I

    move-result p0

    const/4 p1, 0x6

    const/16 v0, 0xa

    invoke-static {p0, p1, v0}, Lcom/android/server/uwb/util/UwbUtil;->convertQFormatToFloat(III)F

    move-result p0

    return p0
.end method

.method private toFloatFromQ9_7_Format(I)F
    .registers 3

    const/16 p0, 0x10

    .line 159
    invoke-static {p1, p0}, Lcom/android/server/uwb/util/UwbUtil;->twos_compliment(II)I

    move-result p0

    const/16 p1, 0x9

    const/4 v0, 0x7

    invoke-static {p0, p1, v0}, Lcom/android/server/uwb/util/UwbUtil;->convertQFormatToFloat(III)F

    move-result p0

    return p0
.end method


# virtual methods
.method public getActiveRangingRounds()[B
    .registers 1

    .line 155
    iget-object p0, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mActiveRangingRounds:[B

    return-object p0
.end method

.method public getAnchorCfo()F
    .registers 1

    .line 131
    iget p0, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mAnchorCfo:F

    return p0
.end method

.method public getAnchorLocation()[B
    .registers 1

    .line 151
    iget-object p0, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mAnchorLocation:[B

    return-object p0
.end method

.method public getAoaAzimuth()F
    .registers 1

    .line 103
    iget p0, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mAoaAzimuth:F

    return p0
.end method

.method public getAoaAzimuthFom()I
    .registers 1

    .line 107
    iget p0, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mAoaAzimuthFom:I

    return p0
.end method

.method public getAoaElevation()F
    .registers 1

    .line 111
    iget p0, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mAoaElevation:F

    return p0
.end method

.method public getAoaElevationFom()I
    .registers 1

    .line 115
    iget p0, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mAoaElevationFom:I

    return p0
.end method

.method public getBlockIndex()I
    .registers 1

    .line 91
    iget p0, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mBlockIndex:I

    return p0
.end method

.method public getCfo()F
    .registers 1

    .line 135
    iget p0, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mCfo:F

    return p0
.end method

.method public getInitiatorReplyTime()J
    .registers 3

    .line 139
    iget-wide v0, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mInitiatorReplyTime:J

    return-wide v0
.end method

.method public getInitiatorResponderTof()I
    .registers 1

    .line 147
    iget p0, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mInitiatorResponderTof:I

    return p0
.end method

.method public getMacAddress()[B
    .registers 1

    .line 75
    iget-object p0, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mMacAddress:[B

    return-object p0
.end method

.method public getMessageControl()I
    .registers 1

    .line 87
    iget p0, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mMessageControl:I

    return p0
.end method

.method public getMessageType()I
    .registers 1

    .line 83
    iget p0, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mMessageType:I

    return p0
.end method

.method public getNLoS()I
    .registers 1

    .line 99
    iget p0, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mNLoS:I

    return p0
.end method

.method public getResponderReplyTime()J
    .registers 3

    .line 143
    iget-wide v0, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mResponderReplyTime:J

    return-wide v0
.end method

.method public getRoundIndex()I
    .registers 1

    .line 95
    iget p0, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mRoundIndex:I

    return p0
.end method

.method public getRssi()I
    .registers 1

    .line 119
    iget p0, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mRssi:I

    return p0
.end method

.method public getRxTimestamp()J
    .registers 3

    .line 127
    iget-wide v0, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mRxTimestamp:J

    return-wide v0
.end method

.method public getStatus()I
    .registers 1

    .line 79
    iget p0, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mStatus:I

    return p0
.end method

.method public getTxTimestamp()J
    .registers 3

    .line 123
    iget-wide v0, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mTxTimestamp:J

    return-wide v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 170
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "UwbDLTDoAMeasurement{MacAddress="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mMacAddress:[B

    .line 171
    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", Status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mStatus:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", MessageType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mMessageType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", MessageControl="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mMessageControl:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", BlockIndex="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mBlockIndex:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", RoundIndex="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mRoundIndex:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", NLos="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mNLoS:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", AoaAzimuth="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mAoaAzimuth:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", AoaAzimuthFom="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mAoaAzimuthFom:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", AoaElevation="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mAoaElevation:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", AoaElevationFom="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mAoaElevationFom:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", Rssi="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mRssi:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", TxTimestamp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mTxTimestamp:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", RxTimestamp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mRxTimestamp:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", AnchorCfo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mAnchorCfo:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", Cfo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mCfo:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", InitiatorReplyTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mInitiatorReplyTime:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", ResponderReplyTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mResponderReplyTime:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", InitiatorResponderTof="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mInitiatorResponderTof:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", AnchorLocation="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mAnchorLocation:[B

    .line 190
    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", ActiveRangingRounds="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->mActiveRangingRounds:[B

    .line 191
    invoke-static {p0}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
