.class public Lcom/android/server/wifi/MboOceController$BtmFrameData;
.super Ljava/lang/Object;
.source "MboOceController.java"


# instance fields
.field public mBlockListDurationMs:J

.field public mBssTmDataFlagsMask:I

.field public mCellPreference:I

.field public mStatus:I

.field public mTransitionReason:I


# direct methods
.method public constructor <init>()V
    .registers 4

    .line 142
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 143
    iput v0, p0, Lcom/android/server/wifi/MboOceController$BtmFrameData;->mStatus:I

    const/4 v1, 0x0

    .line 145
    iput v1, p0, Lcom/android/server/wifi/MboOceController$BtmFrameData;->mBssTmDataFlagsMask:I

    const-wide/16 v1, 0x0

    .line 146
    iput-wide v1, p0, Lcom/android/server/wifi/MboOceController$BtmFrameData;->mBlockListDurationMs:J

    .line 147
    iput v0, p0, Lcom/android/server/wifi/MboOceController$BtmFrameData;->mTransitionReason:I

    .line 149
    iput v0, p0, Lcom/android/server/wifi/MboOceController$BtmFrameData;->mCellPreference:I

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 4

    .line 154
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "BtmFrameData status="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/MboOceController$BtmFrameData;->mStatus:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", flags="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/MboOceController$BtmFrameData;->mBssTmDataFlagsMask:I

    .line 155
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", assocRetryDelay="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/wifi/MboOceController$BtmFrameData;->mBlockListDurationMs:J

    .line 156
    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", transitionReason="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/MboOceController$BtmFrameData;->mTransitionReason:I

    .line 157
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", cellPref="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/server/wifi/MboOceController$BtmFrameData;->mCellPreference:I

    .line 158
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
