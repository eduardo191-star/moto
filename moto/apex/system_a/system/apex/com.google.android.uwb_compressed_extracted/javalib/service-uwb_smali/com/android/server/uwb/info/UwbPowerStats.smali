.class public Lcom/android/server/uwb/info/UwbPowerStats;
.super Ljava/lang/Object;
.source "UwbPowerStats.java"


# instance fields
.field private mIdleTimeMs:I

.field private mRxTimeMs:I

.field private mTotalWakeCount:I

.field private mTxTimeMs:I


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(IIII)V
    .registers 5

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    iput p1, p0, Lcom/android/server/uwb/info/UwbPowerStats;->mIdleTimeMs:I

    .line 51
    iput p2, p0, Lcom/android/server/uwb/info/UwbPowerStats;->mTxTimeMs:I

    .line 52
    iput p3, p0, Lcom/android/server/uwb/info/UwbPowerStats;->mRxTimeMs:I

    .line 53
    iput p4, p0, Lcom/android/server/uwb/info/UwbPowerStats;->mTotalWakeCount:I

    return-void
.end method


# virtual methods
.method public getIdleTimeMs()I
    .registers 1

    .line 60
    iget p0, p0, Lcom/android/server/uwb/info/UwbPowerStats;->mIdleTimeMs:I

    return p0
.end method

.method public getRxTimeMs()I
    .registers 1

    .line 74
    iget p0, p0, Lcom/android/server/uwb/info/UwbPowerStats;->mRxTimeMs:I

    return p0
.end method

.method public getTotalWakeCount()I
    .registers 1

    .line 81
    iget p0, p0, Lcom/android/server/uwb/info/UwbPowerStats;->mTotalWakeCount:I

    return p0
.end method

.method public getTxTimeMs()I
    .registers 1

    .line 67
    iget p0, p0, Lcom/android/server/uwb/info/UwbPowerStats;->mTxTimeMs:I

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 86
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "UwbPowerStats: idle_time_ms="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 87
    iget v1, p0, Lcom/android/server/uwb/info/UwbPowerStats;->mIdleTimeMs:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " tx_time_ms="

    .line 88
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/info/UwbPowerStats;->mTxTimeMs:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " rx_time_ms="

    .line 89
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/info/UwbPowerStats;->mRxTimeMs:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " total_wake_count="

    .line 90
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/server/uwb/info/UwbPowerStats;->mTotalWakeCount:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 91
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
