.class public Lcom/android/server/uwb/data/DtTagUpdateRangingRoundsStatus;
.super Ljava/lang/Object;
.source "DtTagUpdateRangingRoundsStatus.java"


# instance fields
.field private final mNoOfRangingRounds:I

.field private final mRangingRoundIndexes:[B

.field private final mStatus:I


# direct methods
.method public constructor <init>(II[B)V
    .registers 4

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput p1, p0, Lcom/android/server/uwb/data/DtTagUpdateRangingRoundsStatus;->mStatus:I

    .line 29
    iput p2, p0, Lcom/android/server/uwb/data/DtTagUpdateRangingRoundsStatus;->mNoOfRangingRounds:I

    .line 30
    iput-object p3, p0, Lcom/android/server/uwb/data/DtTagUpdateRangingRoundsStatus;->mRangingRoundIndexes:[B

    return-void
.end method


# virtual methods
.method public getNoOfRangingRounds()I
    .registers 1

    .line 38
    iget p0, p0, Lcom/android/server/uwb/data/DtTagUpdateRangingRoundsStatus;->mNoOfRangingRounds:I

    return p0
.end method

.method public getRangingRoundIndexes()[B
    .registers 1

    .line 42
    iget-object p0, p0, Lcom/android/server/uwb/data/DtTagUpdateRangingRoundsStatus;->mRangingRoundIndexes:[B

    return-object p0
.end method

.method public getStatus()I
    .registers 1

    .line 34
    iget p0, p0, Lcom/android/server/uwb/data/DtTagUpdateRangingRoundsStatus;->mStatus:I

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 47
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DtTagActiveRoundsStatus { Status = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/uwb/data/DtTagUpdateRangingRoundsStatus;->mStatus:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", NoOfRangingRounds ="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/DtTagUpdateRangingRoundsStatus;->mNoOfRangingRounds:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", RangingRoundIndexes = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/uwb/data/DtTagUpdateRangingRoundsStatus;->mRangingRoundIndexes:[B

    .line 50
    invoke-static {p0}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
