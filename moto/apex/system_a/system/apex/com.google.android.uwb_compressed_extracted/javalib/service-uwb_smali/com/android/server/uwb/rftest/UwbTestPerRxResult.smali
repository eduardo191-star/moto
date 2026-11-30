.class public Lcom/android/server/uwb/rftest/UwbTestPerRxResult;
.super Ljava/lang/Object;
.source "UwbTestPerRxResult.java"

# interfaces
.implements Lcom/android/server/uwb/rftest/RfNotificationEvent;


# instance fields
.field private mAcqDetect:J

.field private mAcqReject:J

.field private mAttempts:J

.field private mEof:J

.field private mPhrBitError:J

.field private mPhrDecError:J

.field private mPsduBitError:J

.field private mPsduDecError:J

.field private mRawNotificationData:[B

.field private mRxFail:J

.field private mSfdFail:J

.field private mSfdFound:J

.field private mStatus:I

.field private mStsFound:J

.field private mSyncCirReady:J


# direct methods
.method public constructor <init>(IJJJJJJJJJJJJJ[B)V
    .registers 29

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    iput p1, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mStatus:I

    .line 48
    iput-wide p2, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mAttempts:J

    .line 49
    iput-wide p4, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mAcqDetect:J

    .line 50
    iput-wide p6, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mAcqReject:J

    .line 51
    iput-wide p8, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mRxFail:J

    .line 52
    iput-wide p10, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mSyncCirReady:J

    .line 53
    iput-wide p12, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mSfdFail:J

    .line 54
    iput-wide p14, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mSfdFound:J

    move-wide/from16 p1, p16

    .line 55
    iput-wide p1, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mPhrDecError:J

    move-wide/from16 p1, p18

    .line 56
    iput-wide p1, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mPhrBitError:J

    move-wide/from16 p1, p20

    .line 57
    iput-wide p1, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mPsduDecError:J

    move-wide/from16 p1, p22

    .line 58
    iput-wide p1, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mPsduBitError:J

    move-wide/from16 p1, p24

    .line 59
    iput-wide p1, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mStsFound:J

    move-wide/from16 p1, p26

    .line 60
    iput-wide p1, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mEof:J

    move-object/from16 p1, p28

    .line 61
    iput-object p1, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mRawNotificationData:[B

    return-void
.end method


# virtual methods
.method public getAcqDetect()J
    .registers 3

    .line 74
    iget-wide v0, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mAcqDetect:J

    return-wide v0
.end method

.method public getAcqReject()J
    .registers 3

    .line 78
    iget-wide v0, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mAcqReject:J

    return-wide v0
.end method

.method public getAttempts()J
    .registers 3

    .line 70
    iget-wide v0, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mAttempts:J

    return-wide v0
.end method

.method public getEof()J
    .registers 3

    .line 118
    iget-wide v0, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mEof:J

    return-wide v0
.end method

.method public getOperationType()I
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public getPhrBitError()J
    .registers 3

    .line 102
    iget-wide v0, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mPhrBitError:J

    return-wide v0
.end method

.method public getPhrDecError()J
    .registers 3

    .line 98
    iget-wide v0, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mPhrDecError:J

    return-wide v0
.end method

.method public getPsduBitError()J
    .registers 3

    .line 110
    iget-wide v0, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mPsduBitError:J

    return-wide v0
.end method

.method public getPsduDecError()J
    .registers 3

    .line 106
    iget-wide v0, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mPsduDecError:J

    return-wide v0
.end method

.method public getRawNotificationData()[B
    .registers 1

    .line 123
    iget-object p0, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mRawNotificationData:[B

    return-object p0
.end method

.method public getRxFail()J
    .registers 3

    .line 82
    iget-wide v0, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mRxFail:J

    return-wide v0
.end method

.method public getSfdFail()J
    .registers 3

    .line 90
    iget-wide v0, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mSfdFail:J

    return-wide v0
.end method

.method public getSfdFound()J
    .registers 3

    .line 94
    iget-wide v0, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mSfdFound:J

    return-wide v0
.end method

.method public getStatus()I
    .registers 1

    .line 66
    iget p0, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mStatus:I

    return p0
.end method

.method public getStsFound()J
    .registers 3

    .line 114
    iget-wide v0, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mStsFound:J

    return-wide v0
.end method

.method public getSyncCirReady()J
    .registers 3

    .line 86
    iget-wide v0, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mSyncCirReady:J

    return-wide v0
.end method

.method public toBundle()Landroid/os/PersistableBundle;
    .registers 4

    .line 133
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;-><init>()V

    .line 134
    invoke-virtual {p0}, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->getOperationType()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;->setOperationType(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;

    move-result-object v0

    iget v1, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mStatus:I

    .line 135
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;->setStatus(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;

    move-result-object v0

    iget-wide v1, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mAttempts:J

    .line 136
    invoke-virtual {v0, v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;->setAttempts(J)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;

    move-result-object v0

    iget-wide v1, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mAcqDetect:J

    .line 137
    invoke-virtual {v0, v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;->setAcqDetect(J)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;

    move-result-object v0

    iget-wide v1, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mAcqReject:J

    .line 138
    invoke-virtual {v0, v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;->setAcqReject(J)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;

    move-result-object v0

    iget-wide v1, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mRxFail:J

    .line 139
    invoke-virtual {v0, v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;->setRxFail(J)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;

    move-result-object v0

    iget-wide v1, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mSyncCirReady:J

    .line 140
    invoke-virtual {v0, v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;->setSyncCirReady(J)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;

    move-result-object v0

    iget-wide v1, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mSfdFail:J

    .line 141
    invoke-virtual {v0, v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;->setSfdFail(J)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;

    move-result-object v0

    iget-wide v1, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mSfdFound:J

    .line 142
    invoke-virtual {v0, v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;->setSfdFound(J)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;

    move-result-object v0

    iget-wide v1, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mPhrDecError:J

    .line 143
    invoke-virtual {v0, v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;->setPhrDecError(J)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;

    move-result-object v0

    iget-wide v1, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mPhrBitError:J

    .line 144
    invoke-virtual {v0, v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;->setPhrBitError(J)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;

    move-result-object v0

    iget-wide v1, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mPsduDecError:J

    .line 145
    invoke-virtual {v0, v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;->setPsduDecError(J)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;

    move-result-object v0

    iget-wide v1, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mPsduBitError:J

    .line 146
    invoke-virtual {v0, v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;->setPsduBitError(J)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;

    move-result-object v0

    iget-wide v1, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mStsFound:J

    .line 147
    invoke-virtual {v0, v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;->setStsFound(J)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;

    move-result-object v0

    iget-wide v1, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mEof:J

    .line 148
    invoke-virtual {v0, v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;->setEof(J)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mRawNotificationData:[B

    .line 149
    invoke-virtual {v0, p0}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;->setRawNtfData([B)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;

    move-result-object p0

    .line 150
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult;->toBundle()Landroid/os/PersistableBundle;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 155
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "UwbTestPerRxResult {  Status = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mStatus:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", Attempts = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mAttempts:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", AcqDetect = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mAcqDetect:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", AcqReject = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mAcqReject:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", RxFail = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mRxFail:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", SyncCirReady = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mSyncCirReady:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", SfdFail = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mSfdFail:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", SfdFound = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mSfdFound:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", PhrDecError = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mPhrDecError:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", PhrBitError = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mPhrBitError:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", PsduDecError = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mPsduDecError:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", PsduBitError = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mPsduBitError:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", StsFound = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mStsFound:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", Eof = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mEof:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", RfOperationType = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 170
    invoke-virtual {p0}, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->getOperationType()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", RawNotificationData = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/uwb/rftest/UwbTestPerRxResult;->mRawNotificationData:[B

    .line 171
    invoke-static {p0}, Lcom/android/server/uwb/util/UwbUtil;->toHexString([B)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
