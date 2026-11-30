.class public final Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;
.super Ljava/lang/Object;
.source "RfTestPerRxResult.java"


# instance fields
.field private mAcqDetect:J

.field private mAcqReject:J

.field private mAttempts:J

.field private mEof:J

.field private mPhrBitError:J

.field private mPhrDecError:J

.field private mPsduBitError:J

.field private mPsduDecError:J

.field private mRawNtfData:[B

.field private mRfTestOperationType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mRxFail:J

.field private mSfdFail:J

.field private mSfdFound:J

.field private mStatus:I

.field private mStsFound:J

.field private mSyncCirReady:J


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 213
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 214
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;->mRfTestOperationType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    return-void
.end method


# virtual methods
.method public build()Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult;
    .registers 36

    move-object/from16 v0, p0

    .line 315
    new-instance v1, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult;

    move-object v2, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;->mStatus:I

    move-object v4, v2

    iget-wide v2, v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;->mAttempts:J

    move-object v6, v4

    iget-wide v4, v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;->mAcqDetect:J

    move-object v8, v6

    iget-wide v6, v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;->mAcqReject:J

    move-object v10, v8

    iget-wide v8, v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;->mRxFail:J

    move-object v12, v10

    iget-wide v10, v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;->mSyncCirReady:J

    move-object v14, v12

    iget-wide v12, v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;->mSfdFail:J

    move-object/from16 v16, v14

    iget-wide v14, v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;->mSfdFound:J

    move/from16 v17, v1

    move-wide/from16 v18, v2

    iget-wide v1, v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;->mPhrDecError:J

    move-wide/from16 v20, v1

    iget-wide v1, v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;->mPhrBitError:J

    move-wide/from16 v22, v1

    iget-wide v1, v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;->mPsduDecError:J

    move-wide/from16 v24, v1

    iget-wide v1, v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;->mPsduBitError:J

    move-wide/from16 v26, v1

    iget-wide v1, v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;->mStsFound:J

    move-wide/from16 v28, v1

    iget-wide v1, v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;->mEof:J

    iget-object v3, v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;->mRawNtfData:[B

    iget-object v0, v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;->mRfTestOperationType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 317
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v30, 0x0

    move-wide/from16 v31, v28

    move/from16 v29, v0

    move-object/from16 v28, v3

    move-object/from16 v0, v16

    move-wide/from16 v33, v1

    move/from16 v1, v17

    move-wide/from16 v2, v18

    move-wide/from16 v16, v20

    move-wide/from16 v18, v22

    move-wide/from16 v20, v24

    move-wide/from16 v22, v26

    move-wide/from16 v24, v31

    move-wide/from16 v26, v33

    invoke-direct/range {v0 .. v30}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult;-><init>(IJJJJJJJJJJJJJ[BILcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$1;)V

    move-object/from16 v16, v0

    return-object v16
.end method

.method public setAcqDetect(J)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;
    .registers 3

    .line 242
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;->mAcqDetect:J

    return-object p0
.end method

.method public setAcqReject(J)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;
    .registers 3

    .line 247
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;->mAcqReject:J

    return-object p0
.end method

.method public setAttempts(J)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;
    .registers 3

    .line 237
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;->mAttempts:J

    return-object p0
.end method

.method public setEof(J)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;
    .registers 3

    .line 297
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;->mEof:J

    return-object p0
.end method

.method public setOperationType(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;
    .registers 3

    .line 307
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;->mRfTestOperationType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setPhrBitError(J)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;
    .registers 3

    .line 277
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;->mPhrBitError:J

    return-object p0
.end method

.method public setPhrDecError(J)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;
    .registers 3

    .line 272
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;->mPhrDecError:J

    return-object p0
.end method

.method public setPsduBitError(J)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;
    .registers 3

    .line 287
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;->mPsduBitError:J

    return-object p0
.end method

.method public setPsduDecError(J)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;
    .registers 3

    .line 282
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;->mPsduDecError:J

    return-object p0
.end method

.method public setRawNtfData([B)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;
    .registers 2

    .line 302
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;->mRawNtfData:[B

    return-object p0
.end method

.method public setRxFail(J)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;
    .registers 3

    .line 252
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;->mRxFail:J

    return-object p0
.end method

.method public setSfdFail(J)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;
    .registers 3

    .line 262
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;->mSfdFail:J

    return-object p0
.end method

.method public setSfdFound(J)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;
    .registers 3

    .line 267
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;->mSfdFound:J

    return-object p0
.end method

.method public setStatus(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;
    .registers 2

    .line 232
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;->mStatus:I

    return-object p0
.end method

.method public setStsFound(J)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;
    .registers 3

    .line 292
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;->mStsFound:J

    return-object p0
.end method

.method public setSyncCirReady(J)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;
    .registers 3

    .line 257
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPerRxResult$Builder;->mSyncCirReady:J

    return-object p0
.end method
