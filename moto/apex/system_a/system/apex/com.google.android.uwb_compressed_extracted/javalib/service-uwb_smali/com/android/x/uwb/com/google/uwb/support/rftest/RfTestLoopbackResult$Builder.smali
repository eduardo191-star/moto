.class public final Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;
.super Ljava/lang/Object;
.source "RfTestLoopbackResult.java"


# instance fields
.field private mAoaAzimuth:I

.field private mAoaElevation:I

.field private mPhr:I

.field private mPsduData:[B

.field private mRawNtfData:[B

.field private mRfTestOperationType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mRxTsFrac:I

.field private mRxTsInt:J

.field private mStatus:I

.field private mTxTsFrac:I

.field private mTxTsInt:J


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 166
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 167
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;->mRfTestOperationType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    return-void
.end method


# virtual methods
.method public build()Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult;
    .registers 15

    .line 238
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult;

    iget v1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;->mStatus:I

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;->mTxTsInt:J

    iget v4, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;->mTxTsFrac:I

    iget-wide v5, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;->mRxTsInt:J

    iget v7, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;->mRxTsFrac:I

    iget v8, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;->mAoaAzimuth:I

    iget v9, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;->mAoaElevation:I

    iget v10, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;->mPhr:I

    iget-object v11, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;->mPsduData:[B

    iget-object v12, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;->mRawNtfData:[B

    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;->mRfTestOperationType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 240
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v13

    invoke-direct/range {v0 .. v13}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult;-><init>(IJIJIIII[B[BI)V

    return-object v0
.end method

.method public setAoaAzimuth(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;
    .registers 2

    .line 205
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;->mAoaAzimuth:I

    return-object p0
.end method

.method public setAoaElevation(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;
    .registers 2

    .line 210
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;->mAoaElevation:I

    return-object p0
.end method

.method public setOperationType(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;
    .registers 3

    .line 230
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;->mRfTestOperationType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setPhr(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;
    .registers 2

    .line 215
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;->mPhr:I

    return-object p0
.end method

.method public setPsduData([B)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;
    .registers 2

    .line 220
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;->mPsduData:[B

    return-object p0
.end method

.method public setRawNtfData([B)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;
    .registers 2

    .line 225
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;->mRawNtfData:[B

    return-object p0
.end method

.method public setRxTsFrac(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;
    .registers 2

    .line 200
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;->mRxTsFrac:I

    return-object p0
.end method

.method public setRxTsInt(J)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;
    .registers 3

    .line 195
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;->mRxTsInt:J

    return-object p0
.end method

.method public setStatus(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;
    .registers 2

    .line 180
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;->mStatus:I

    return-object p0
.end method

.method public setTxTsFrac(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;
    .registers 2

    .line 190
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;->mTxTsFrac:I

    return-object p0
.end method

.method public setTxTsInt(J)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;
    .registers 3

    .line 185
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;->mTxTsInt:J

    return-object p0
.end method
