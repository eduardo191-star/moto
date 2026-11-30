.class public Lcom/android/server/uwb/rftest/UwbTestRxResult;
.super Ljava/lang/Object;
.source "UwbTestRxResult.java"

# interfaces
.implements Lcom/android/server/uwb/rftest/RfNotificationEvent;


# instance fields
.field private mAoaAzimuth:D

.field private mAoaElevation:D

.field private mPhr:I

.field private mPsduData:[B

.field private mRawNotificationData:[B

.field private mRxDoneTsFrac:I

.field private mRxDoneTsInt:J

.field private mStatus:I

.field private mToaGap:I


# direct methods
.method public constructor <init>(IJIIIII[B[B)V
    .registers 13

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    iput p1, p0, Lcom/android/server/uwb/rftest/UwbTestRxResult;->mStatus:I

    .line 43
    iput-wide p2, p0, Lcom/android/server/uwb/rftest/UwbTestRxResult;->mRxDoneTsInt:J

    .line 44
    iput p4, p0, Lcom/android/server/uwb/rftest/UwbTestRxResult;->mRxDoneTsFrac:I

    const/16 p1, 0x10

    .line 46
    invoke-static {p5, p1}, Lcom/android/server/uwb/util/UwbUtil;->twos_compliment(II)I

    move-result p2

    const/16 p3, 0x9

    const/4 p4, 0x7

    .line 45
    invoke-static {p2, p3, p4}, Lcom/android/server/uwb/util/UwbUtil;->convertQFormatToFloat(III)F

    move-result p2

    float-to-double v0, p2

    iput-wide v0, p0, Lcom/android/server/uwb/rftest/UwbTestRxResult;->mAoaAzimuth:D

    .line 48
    invoke-static {p6, p1}, Lcom/android/server/uwb/util/UwbUtil;->twos_compliment(II)I

    move-result p1

    .line 47
    invoke-static {p1, p3, p4}, Lcom/android/server/uwb/util/UwbUtil;->convertQFormatToFloat(III)F

    move-result p1

    float-to-double p1, p1

    iput-wide p1, p0, Lcom/android/server/uwb/rftest/UwbTestRxResult;->mAoaElevation:D

    .line 49
    iput p7, p0, Lcom/android/server/uwb/rftest/UwbTestRxResult;->mToaGap:I

    .line 50
    iput p8, p0, Lcom/android/server/uwb/rftest/UwbTestRxResult;->mPhr:I

    .line 51
    iput-object p9, p0, Lcom/android/server/uwb/rftest/UwbTestRxResult;->mPsduData:[B

    .line 52
    iput-object p10, p0, Lcom/android/server/uwb/rftest/UwbTestRxResult;->mRawNotificationData:[B

    return-void
.end method


# virtual methods
.method public getOperationType()I
    .registers 1

    .line 0
    const/4 p0, 0x2

    return p0
.end method

.method public getRawNotificationData()[B
    .registers 1

    .line 62
    iget-object p0, p0, Lcom/android/server/uwb/rftest/UwbTestRxResult;->mRawNotificationData:[B

    return-object p0
.end method

.method public getStatus()I
    .registers 1

    .line 57
    iget p0, p0, Lcom/android/server/uwb/rftest/UwbTestRxResult;->mStatus:I

    return p0
.end method

.method public toBundle()Landroid/os/PersistableBundle;
    .registers 15

    .line 72
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;

    invoke-virtual {p0}, Lcom/android/server/uwb/rftest/UwbTestRxResult;->getOperationType()I

    move-result v1

    iget v2, p0, Lcom/android/server/uwb/rftest/UwbTestRxResult;->mStatus:I

    iget-wide v3, p0, Lcom/android/server/uwb/rftest/UwbTestRxResult;->mRxDoneTsInt:J

    iget v5, p0, Lcom/android/server/uwb/rftest/UwbTestRxResult;->mRxDoneTsFrac:I

    iget-wide v6, p0, Lcom/android/server/uwb/rftest/UwbTestRxResult;->mAoaAzimuth:D

    iget-wide v8, p0, Lcom/android/server/uwb/rftest/UwbTestRxResult;->mAoaElevation:D

    iget v10, p0, Lcom/android/server/uwb/rftest/UwbTestRxResult;->mToaGap:I

    iget v11, p0, Lcom/android/server/uwb/rftest/UwbTestRxResult;->mPhr:I

    iget-object v12, p0, Lcom/android/server/uwb/rftest/UwbTestRxResult;->mPsduData:[B

    iget-object v13, p0, Lcom/android/server/uwb/rftest/UwbTestRxResult;->mRawNotificationData:[B

    invoke-direct/range {v0 .. v13}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;-><init>(IIJIDDII[B[B)V

    .line 75
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult;->toBundle()Landroid/os/PersistableBundle;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 80
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " UwbTestRxResult {  Status = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/uwb/rftest/UwbTestRxResult;->mStatus:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", RxDoneTsInteger = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/uwb/rftest/UwbTestRxResult;->mRxDoneTsInt:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", RxDoneTsFractional = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/rftest/UwbTestRxResult;->mRxDoneTsFrac:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", AoaAzimuth = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/uwb/rftest/UwbTestRxResult;->mAoaAzimuth:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", AoaElevation = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/uwb/rftest/UwbTestRxResult;->mAoaElevation:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", ToaGap = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/rftest/UwbTestRxResult;->mToaGap:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", Phr = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/rftest/UwbTestRxResult;->mPhr:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", PsduData = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/uwb/rftest/UwbTestRxResult;->mPsduData:[B

    .line 88
    invoke-static {v1}, Lcom/android/server/uwb/util/UwbUtil;->toHexString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", RfOperationType = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 89
    invoke-virtual {p0}, Lcom/android/server/uwb/rftest/UwbTestRxResult;->getOperationType()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", RawNotificationData = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/uwb/rftest/UwbTestRxResult;->mRawNotificationData:[B

    .line 90
    invoke-static {p0}, Lcom/android/server/uwb/util/UwbUtil;->toHexString([B)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
