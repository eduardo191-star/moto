.class public Lcom/android/server/uwb/rftest/UwbTestLoopbackResult;
.super Ljava/lang/Object;
.source "UwbTestLoopbackResult.java"

# interfaces
.implements Lcom/android/server/uwb/rftest/RfNotificationEvent;


# instance fields
.field private mAoaAzimuth:I

.field private mAoaElevation:I

.field private mPhr:I

.field private mPsduData:[B

.field private mRawNotificationData:[B

.field private mRxTsFrac:I

.field private mRxTsInt:J

.field private mStatus:I

.field private mTxTsFrac:I

.field private mTxTsInt:J


# direct methods
.method public constructor <init>(IJIJIIII[B[B)V
    .registers 13

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    iput p1, p0, Lcom/android/server/uwb/rftest/UwbTestLoopbackResult;->mStatus:I

    .line 41
    iput-wide p2, p0, Lcom/android/server/uwb/rftest/UwbTestLoopbackResult;->mTxTsInt:J

    .line 42
    iput p4, p0, Lcom/android/server/uwb/rftest/UwbTestLoopbackResult;->mTxTsFrac:I

    .line 43
    iput-wide p5, p0, Lcom/android/server/uwb/rftest/UwbTestLoopbackResult;->mRxTsInt:J

    .line 44
    iput p7, p0, Lcom/android/server/uwb/rftest/UwbTestLoopbackResult;->mRxTsFrac:I

    .line 45
    iput p8, p0, Lcom/android/server/uwb/rftest/UwbTestLoopbackResult;->mAoaAzimuth:I

    .line 46
    iput p9, p0, Lcom/android/server/uwb/rftest/UwbTestLoopbackResult;->mAoaElevation:I

    .line 47
    iput p10, p0, Lcom/android/server/uwb/rftest/UwbTestLoopbackResult;->mPhr:I

    .line 48
    iput-object p11, p0, Lcom/android/server/uwb/rftest/UwbTestLoopbackResult;->mPsduData:[B

    .line 49
    iput-object p12, p0, Lcom/android/server/uwb/rftest/UwbTestLoopbackResult;->mRawNotificationData:[B

    return-void
.end method


# virtual methods
.method public getAoaAzimuth()I
    .registers 1

    .line 74
    iget p0, p0, Lcom/android/server/uwb/rftest/UwbTestLoopbackResult;->mAoaAzimuth:I

    return p0
.end method

.method public getAoaElevation()I
    .registers 1

    .line 78
    iget p0, p0, Lcom/android/server/uwb/rftest/UwbTestLoopbackResult;->mAoaElevation:I

    return p0
.end method

.method public getOperationType()I
    .registers 1

    .line 0
    const/4 p0, 0x3

    return p0
.end method

.method public getPhr()I
    .registers 1

    .line 82
    iget p0, p0, Lcom/android/server/uwb/rftest/UwbTestLoopbackResult;->mPhr:I

    return p0
.end method

.method public getPsduData()[B
    .registers 1

    .line 86
    iget-object p0, p0, Lcom/android/server/uwb/rftest/UwbTestLoopbackResult;->mPsduData:[B

    return-object p0
.end method

.method public getRawNotificationData()[B
    .registers 1

    .line 91
    iget-object p0, p0, Lcom/android/server/uwb/rftest/UwbTestLoopbackResult;->mRawNotificationData:[B

    return-object p0
.end method

.method public getRxTsFrac()I
    .registers 1

    .line 70
    iget p0, p0, Lcom/android/server/uwb/rftest/UwbTestLoopbackResult;->mRxTsFrac:I

    return p0
.end method

.method public getRxTsInt()J
    .registers 3

    .line 66
    iget-wide v0, p0, Lcom/android/server/uwb/rftest/UwbTestLoopbackResult;->mRxTsInt:J

    return-wide v0
.end method

.method public getStatus()I
    .registers 1

    .line 54
    iget p0, p0, Lcom/android/server/uwb/rftest/UwbTestLoopbackResult;->mStatus:I

    return p0
.end method

.method public getTxTsFrac()I
    .registers 1

    .line 62
    iget p0, p0, Lcom/android/server/uwb/rftest/UwbTestLoopbackResult;->mTxTsFrac:I

    return p0
.end method

.method public getTxTsInt()J
    .registers 3

    .line 58
    iget-wide v0, p0, Lcom/android/server/uwb/rftest/UwbTestLoopbackResult;->mTxTsInt:J

    return-wide v0
.end method

.method public toBundle()Landroid/os/PersistableBundle;
    .registers 4

    .line 101
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;-><init>()V

    .line 102
    invoke-virtual {p0}, Lcom/android/server/uwb/rftest/UwbTestLoopbackResult;->getOperationType()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;->setOperationType(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;

    move-result-object v0

    iget v1, p0, Lcom/android/server/uwb/rftest/UwbTestLoopbackResult;->mStatus:I

    .line 103
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;->setStatus(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;

    move-result-object v0

    iget-wide v1, p0, Lcom/android/server/uwb/rftest/UwbTestLoopbackResult;->mTxTsInt:J

    .line 104
    invoke-virtual {v0, v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;->setTxTsInt(J)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;

    move-result-object v0

    iget v1, p0, Lcom/android/server/uwb/rftest/UwbTestLoopbackResult;->mTxTsFrac:I

    .line 105
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;->setTxTsFrac(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;

    move-result-object v0

    iget-wide v1, p0, Lcom/android/server/uwb/rftest/UwbTestLoopbackResult;->mRxTsInt:J

    .line 106
    invoke-virtual {v0, v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;->setRxTsInt(J)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;

    move-result-object v0

    iget v1, p0, Lcom/android/server/uwb/rftest/UwbTestLoopbackResult;->mRxTsFrac:I

    .line 107
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;->setRxTsFrac(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;

    move-result-object v0

    iget v1, p0, Lcom/android/server/uwb/rftest/UwbTestLoopbackResult;->mAoaAzimuth:I

    .line 108
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;->setAoaAzimuth(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;

    move-result-object v0

    iget v1, p0, Lcom/android/server/uwb/rftest/UwbTestLoopbackResult;->mAoaElevation:I

    .line 109
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;->setAoaElevation(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;

    move-result-object v0

    iget v1, p0, Lcom/android/server/uwb/rftest/UwbTestLoopbackResult;->mPhr:I

    .line 110
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;->setPhr(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/uwb/rftest/UwbTestLoopbackResult;->mPsduData:[B

    .line 111
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;->setPsduData([B)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/uwb/rftest/UwbTestLoopbackResult;->mRawNotificationData:[B

    .line 112
    invoke-virtual {v0, p0}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;->setRawNtfData([B)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;

    move-result-object p0

    .line 113
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestLoopbackResult;->toBundle()Landroid/os/PersistableBundle;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 118
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "UwbTestLoopbackResult {  Status = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/uwb/rftest/UwbTestLoopbackResult;->mStatus:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", TxTsInt = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/uwb/rftest/UwbTestLoopbackResult;->mTxTsInt:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", TxTsFrac = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/rftest/UwbTestLoopbackResult;->mTxTsFrac:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", RxTsInt = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/uwb/rftest/UwbTestLoopbackResult;->mRxTsInt:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", RxTsFrac = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/rftest/UwbTestLoopbackResult;->mRxTsFrac:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", AoaAzimuth = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/rftest/UwbTestLoopbackResult;->mAoaAzimuth:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", AoaElevation = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/rftest/UwbTestLoopbackResult;->mAoaElevation:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", Phr = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/rftest/UwbTestLoopbackResult;->mPhr:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", PsduData = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/uwb/rftest/UwbTestLoopbackResult;->mPsduData:[B

    .line 127
    invoke-static {v1}, Lcom/android/server/uwb/util/UwbUtil;->toHexString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", RfOperationType = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 128
    invoke-virtual {p0}, Lcom/android/server/uwb/rftest/UwbTestLoopbackResult;->getOperationType()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", RawNotificationData = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/uwb/rftest/UwbTestLoopbackResult;->mRawNotificationData:[B

    .line 129
    invoke-static {p0}, Lcom/android/server/uwb/util/UwbUtil;->toHexString([B)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
