.class public Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;
.super Ljava/lang/Object;
.source "DlTDoAMeasurement.java"


# instance fields
.field private mActiveRangingRounds:[B

.field private mAnchorCfo:F

.field private mAnchorLocation:[B

.field private mBlockIndex:I

.field private mCfo:F

.field private mInitiatorReplyTime:J

.field private mInitiatorResponderTof:I

.field private mMessageControl:I

.field private mMessageType:I

.field private mNLoS:I

.field private mResponderReplyTime:J

.field private mRoundIndex:I

.field private mRxTimestamp:J

.field private mTxTimestamp:J


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 225
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement;
    .registers 21

    move-object/from16 v0, p0

    .line 312
    new-instance v1, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement;

    move-object v2, v1

    iget v1, v0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->mMessageType:I

    move-object v3, v2

    iget v2, v0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->mMessageControl:I

    move-object v4, v3

    iget v3, v0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->mBlockIndex:I

    move-object v5, v4

    iget v4, v0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->mRoundIndex:I

    move-object v6, v5

    iget v5, v0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->mNLoS:I

    move-object v8, v6

    iget-wide v6, v0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->mTxTimestamp:J

    move-object v10, v8

    iget-wide v8, v0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->mRxTimestamp:J

    move-object v11, v10

    iget v10, v0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->mAnchorCfo:F

    move-object v12, v11

    iget v11, v0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->mCfo:F

    move-object v14, v12

    iget-wide v12, v0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->mInitiatorReplyTime:J

    move-object/from16 v16, v14

    iget-wide v14, v0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->mResponderReplyTime:J

    move/from16 v17, v1

    iget v1, v0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->mInitiatorResponderTof:I

    move/from16 v18, v1

    iget-object v1, v0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->mAnchorLocation:[B

    iget-object v0, v0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->mActiveRangingRounds:[B

    move/from16 v19, v18

    move-object/from16 v18, v0

    move-object/from16 v0, v16

    move/from16 v16, v19

    move/from16 v19, v17

    move-object/from16 v17, v1

    move/from16 v1, v19

    invoke-direct/range {v0 .. v18}, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement;-><init>(IIIIIJJFFJJI[B[B)V

    move-object/from16 v16, v0

    return-object v16
.end method

.method public setActiveRangingRounds([B)Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;
    .registers 2

    .line 307
    iput-object p1, p0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->mActiveRangingRounds:[B

    return-object p0
.end method

.method public setAnchorCfo(F)Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;
    .registers 2

    .line 277
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->mAnchorCfo:F

    return-object p0
.end method

.method public setAnchorLocation([B)Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;
    .registers 2

    .line 302
    iput-object p1, p0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->mAnchorLocation:[B

    return-object p0
.end method

.method public setBlockIndex(I)Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;
    .registers 2

    .line 252
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->mBlockIndex:I

    return-object p0
.end method

.method public setCfo(F)Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;
    .registers 2

    .line 282
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->mCfo:F

    return-object p0
.end method

.method public setInitiatorReplyTime(J)Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;
    .registers 3

    .line 287
    iput-wide p1, p0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->mInitiatorReplyTime:J

    return-object p0
.end method

.method public setInitiatorResponderTof(I)Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;
    .registers 2

    .line 297
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->mInitiatorResponderTof:I

    return-object p0
.end method

.method public setMessageControl(I)Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;
    .registers 2

    .line 247
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->mMessageControl:I

    return-object p0
.end method

.method public setMessageType(I)Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;
    .registers 2

    .line 242
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->mMessageType:I

    return-object p0
.end method

.method public setNLoS(I)Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;
    .registers 2

    .line 262
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->mNLoS:I

    return-object p0
.end method

.method public setResponderReplyTime(J)Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;
    .registers 3

    .line 292
    iput-wide p1, p0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->mResponderReplyTime:J

    return-object p0
.end method

.method public setRoundIndex(I)Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;
    .registers 2

    .line 257
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->mRoundIndex:I

    return-object p0
.end method

.method public setRxTimestamp(J)Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;
    .registers 3

    .line 272
    iput-wide p1, p0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->mRxTimestamp:J

    return-object p0
.end method

.method public setTxTimestamp(J)Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;
    .registers 3

    .line 267
    iput-wide p1, p0, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->mTxTimestamp:J

    return-object p0
.end method
