.class public Lcom/android/server/uwb/rftest/UwbTestSrRxResult;
.super Ljava/lang/Object;
.source "UwbTestSrRxResult.java"

# interfaces
.implements Lcom/android/server/uwb/rftest/RfNotificationEvent;


# instance fields
.field private mAcqDetect:J

.field private mAcqReject:J

.field private mAttempts:J

.field private mEof:J

.field private mRawNotificationData:[B

.field private mRxFail:J

.field private mSfdFail:J

.field private mSfdFound:J

.field private mStatus:I

.field private mStsDetectBitmap:[B

.field private mStsFound:J

.field private mSyncCirReady:J


# direct methods
.method public constructor <init>(IJJJJJJJJJ[B[B)V
    .registers 22

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    iput p1, p0, Lcom/android/server/uwb/rftest/UwbTestSrRxResult;->mStatus:I

    .line 49
    iput-wide p2, p0, Lcom/android/server/uwb/rftest/UwbTestSrRxResult;->mAttempts:J

    .line 50
    iput-wide p4, p0, Lcom/android/server/uwb/rftest/UwbTestSrRxResult;->mAcqDetect:J

    .line 51
    iput-wide p6, p0, Lcom/android/server/uwb/rftest/UwbTestSrRxResult;->mAcqReject:J

    .line 52
    iput-wide p8, p0, Lcom/android/server/uwb/rftest/UwbTestSrRxResult;->mRxFail:J

    .line 53
    iput-wide p10, p0, Lcom/android/server/uwb/rftest/UwbTestSrRxResult;->mSyncCirReady:J

    .line 54
    iput-wide p12, p0, Lcom/android/server/uwb/rftest/UwbTestSrRxResult;->mSfdFail:J

    .line 55
    iput-wide p14, p0, Lcom/android/server/uwb/rftest/UwbTestSrRxResult;->mSfdFound:J

    move-wide/from16 p1, p16

    .line 56
    iput-wide p1, p0, Lcom/android/server/uwb/rftest/UwbTestSrRxResult;->mStsFound:J

    move-wide/from16 p1, p18

    .line 57
    iput-wide p1, p0, Lcom/android/server/uwb/rftest/UwbTestSrRxResult;->mEof:J

    move-object/from16 p1, p20

    .line 58
    iput-object p1, p0, Lcom/android/server/uwb/rftest/UwbTestSrRxResult;->mStsDetectBitmap:[B

    move-object/from16 p1, p21

    .line 59
    iput-object p1, p0, Lcom/android/server/uwb/rftest/UwbTestSrRxResult;->mRawNotificationData:[B

    return-void
.end method


# virtual methods
.method public getOperationType()I
    .registers 1

    .line 0
    const/4 p0, 0x5

    return p0
.end method

.method public getRawNotificationData()[B
    .registers 1

    .line 69
    iget-object p0, p0, Lcom/android/server/uwb/rftest/UwbTestSrRxResult;->mRawNotificationData:[B

    return-object p0
.end method

.method public getStatus()I
    .registers 1

    .line 64
    iget p0, p0, Lcom/android/server/uwb/rftest/UwbTestSrRxResult;->mStatus:I

    return p0
.end method

.method public toBundle()Landroid/os/PersistableBundle;
    .registers 29

    move-object/from16 v0, p0

    .line 79
    new-instance v1, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;

    move-object v2, v1

    invoke-virtual {v0}, Lcom/android/server/uwb/rftest/UwbTestSrRxResult;->getOperationType()I

    move-result v1

    move-object v3, v2

    iget v2, v0, Lcom/android/server/uwb/rftest/UwbTestSrRxResult;->mStatus:I

    move-object v5, v3

    iget-wide v3, v0, Lcom/android/server/uwb/rftest/UwbTestSrRxResult;->mAttempts:J

    move-object v7, v5

    iget-wide v5, v0, Lcom/android/server/uwb/rftest/UwbTestSrRxResult;->mAcqDetect:J

    move-object v9, v7

    iget-wide v7, v0, Lcom/android/server/uwb/rftest/UwbTestSrRxResult;->mAcqReject:J

    move-object v11, v9

    iget-wide v9, v0, Lcom/android/server/uwb/rftest/UwbTestSrRxResult;->mRxFail:J

    move-object v13, v11

    iget-wide v11, v0, Lcom/android/server/uwb/rftest/UwbTestSrRxResult;->mSyncCirReady:J

    move-object v15, v13

    iget-wide v13, v0, Lcom/android/server/uwb/rftest/UwbTestSrRxResult;->mSfdFail:J

    move/from16 v16, v1

    move/from16 v17, v2

    iget-wide v1, v0, Lcom/android/server/uwb/rftest/UwbTestSrRxResult;->mSfdFound:J

    move-wide/from16 v18, v1

    iget-wide v1, v0, Lcom/android/server/uwb/rftest/UwbTestSrRxResult;->mStsFound:J

    move-wide/from16 v20, v1

    iget-wide v1, v0, Lcom/android/server/uwb/rftest/UwbTestSrRxResult;->mEof:J

    move-wide/from16 v22, v1

    iget-object v1, v0, Lcom/android/server/uwb/rftest/UwbTestSrRxResult;->mStsDetectBitmap:[B

    iget-object v0, v0, Lcom/android/server/uwb/rftest/UwbTestSrRxResult;->mRawNotificationData:[B

    move/from16 v2, v17

    move-wide/from16 v24, v22

    move-object/from16 v22, v0

    move-object v0, v15

    move-wide/from16 v26, v20

    move-object/from16 v21, v1

    move/from16 v1, v16

    move-wide/from16 v15, v18

    move-wide/from16 v17, v26

    move-wide/from16 v19, v24

    invoke-direct/range {v0 .. v22}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;-><init>(IIJJJJJJJJJ[B[B)V

    move-object v15, v0

    .line 82
    invoke-virtual {v15}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v0

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 87
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " UwbTestSrRxResult {  Status = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/uwb/rftest/UwbTestSrRxResult;->mStatus:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", Attempts = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/uwb/rftest/UwbTestSrRxResult;->mAttempts:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", AcqDetect = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/uwb/rftest/UwbTestSrRxResult;->mAcqDetect:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", AcqReject = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/uwb/rftest/UwbTestSrRxResult;->mAcqReject:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", RxFail = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/uwb/rftest/UwbTestSrRxResult;->mRxFail:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", SyncCirReady = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/uwb/rftest/UwbTestSrRxResult;->mSyncCirReady:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", SfdFail = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/uwb/rftest/UwbTestSrRxResult;->mSfdFail:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", SfdFound = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/uwb/rftest/UwbTestSrRxResult;->mSfdFound:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", StsFound = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/uwb/rftest/UwbTestSrRxResult;->mStsFound:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", Eof = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/uwb/rftest/UwbTestSrRxResult;->mEof:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", Sts bitmap = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/uwb/rftest/UwbTestSrRxResult;->mStsDetectBitmap:[B

    .line 98
    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", RawNotificationData = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/uwb/rftest/UwbTestSrRxResult;->mRawNotificationData:[B

    .line 99
    invoke-static {p0}, Lcom/android/server/uwb/util/UwbUtil;->toHexString([B)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
