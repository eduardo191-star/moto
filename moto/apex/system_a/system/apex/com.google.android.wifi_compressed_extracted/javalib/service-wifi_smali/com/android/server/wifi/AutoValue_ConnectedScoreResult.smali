.class final Lcom/android/server/wifi/AutoValue_ConnectedScoreResult;
.super Lcom/android/server/wifi/ConnectedScoreResult;
.source "AutoValue_ConnectedScoreResult.java"


# instance fields
.field private final adjustedScore:I

.field private final isWifiUsable:Z

.field private final score:I

.field private final shouldBlockBssid:Z

.field private final shouldCheckNud:Z

.field private final shouldTriggerScan:Z


# direct methods
.method private constructor <init>(IIZZZZ)V
    .registers 7

    .line 26
    invoke-direct {p0}, Lcom/android/server/wifi/ConnectedScoreResult;-><init>()V

    .line 27
    iput p1, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult;->score:I

    .line 28
    iput p2, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult;->adjustedScore:I

    .line 29
    iput-boolean p3, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult;->isWifiUsable:Z

    .line 30
    iput-boolean p4, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult;->shouldCheckNud:Z

    .line 31
    iput-boolean p5, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult;->shouldBlockBssid:Z

    .line 32
    iput-boolean p6, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult;->shouldTriggerScan:Z

    return-void
.end method

.method synthetic constructor <init>(IIZZZZLcom/android/server/wifi/AutoValue_ConnectedScoreResult-IA;)V
    .registers 8

    .line 0
    invoke-direct/range {p0 .. p6}, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult;-><init>(IIZZZZ)V

    return-void
.end method


# virtual methods
.method public adjustedScore()I
    .registers 1

    .line 42
    iget p0, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult;->adjustedScore:I

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    .line 82
    :cond_4
    instance-of v1, p1, Lcom/android/server/wifi/ConnectedScoreResult;

    const/4 v2, 0x0

    if-eqz v1, :cond_3c

    .line 83
    check-cast p1, Lcom/android/server/wifi/ConnectedScoreResult;

    .line 84
    iget v1, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult;->score:I

    invoke-virtual {p1}, Lcom/android/server/wifi/ConnectedScoreResult;->score()I

    move-result v3

    if-ne v1, v3, :cond_3c

    iget v1, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult;->adjustedScore:I

    .line 85
    invoke-virtual {p1}, Lcom/android/server/wifi/ConnectedScoreResult;->adjustedScore()I

    move-result v3

    if-ne v1, v3, :cond_3c

    iget-boolean v1, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult;->isWifiUsable:Z

    .line 86
    invoke-virtual {p1}, Lcom/android/server/wifi/ConnectedScoreResult;->isWifiUsable()Z

    move-result v3

    if-ne v1, v3, :cond_3c

    iget-boolean v1, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult;->shouldCheckNud:Z

    .line 87
    invoke-virtual {p1}, Lcom/android/server/wifi/ConnectedScoreResult;->shouldCheckNud()Z

    move-result v3

    if-ne v1, v3, :cond_3c

    iget-boolean v1, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult;->shouldBlockBssid:Z

    .line 88
    invoke-virtual {p1}, Lcom/android/server/wifi/ConnectedScoreResult;->shouldBlockBssid()Z

    move-result v3

    if-ne v1, v3, :cond_3c

    iget-boolean p0, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult;->shouldTriggerScan:Z

    .line 89
    invoke-virtual {p1}, Lcom/android/server/wifi/ConnectedScoreResult;->shouldTriggerScan()Z

    move-result p1

    if-ne p0, p1, :cond_3c

    return v0

    :cond_3c
    return v2
.end method

.method public hashCode()I
    .registers 6

    .line 98
    iget v0, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult;->score:I

    const v1, 0xf4243

    xor-int/2addr v0, v1

    mul-int/2addr v0, v1

    .line 100
    iget v2, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult;->adjustedScore:I

    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 102
    iget-boolean v2, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult;->isWifiUsable:Z

    const/16 v3, 0x4d5

    const/16 v4, 0x4cf

    if-eqz v2, :cond_15

    move v2, v4

    goto :goto_16

    :cond_15
    move v2, v3

    :goto_16
    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 104
    iget-boolean v2, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult;->shouldCheckNud:Z

    if-eqz v2, :cond_1e

    move v2, v4

    goto :goto_1f

    :cond_1e
    move v2, v3

    :goto_1f
    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 106
    iget-boolean v2, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult;->shouldBlockBssid:Z

    if-eqz v2, :cond_27

    move v2, v4

    goto :goto_28

    :cond_27
    move v2, v3

    :goto_28
    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 108
    iget-boolean p0, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult;->shouldTriggerScan:Z

    if-eqz p0, :cond_2f

    move v3, v4

    :cond_2f
    xor-int p0, v0, v3

    return p0
.end method

.method public isWifiUsable()Z
    .registers 1

    .line 47
    iget-boolean p0, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult;->isWifiUsable:Z

    return p0
.end method

.method public score()I
    .registers 1

    .line 37
    iget p0, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult;->score:I

    return p0
.end method

.method public shouldBlockBssid()Z
    .registers 1

    .line 57
    iget-boolean p0, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult;->shouldBlockBssid:Z

    return p0
.end method

.method public shouldCheckNud()Z
    .registers 1

    .line 52
    iget-boolean p0, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult;->shouldCheckNud:Z

    return p0
.end method

.method public shouldTriggerScan()Z
    .registers 1

    .line 62
    iget-boolean p0, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult;->shouldTriggerScan:Z

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 67
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ConnectedScoreResult{score="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult;->score:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", adjustedScore="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult;->adjustedScore:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", isWifiUsable="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult;->isWifiUsable:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", shouldCheckNud="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult;->shouldCheckNud:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", shouldBlockBssid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult;->shouldBlockBssid:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", shouldTriggerScan="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p0, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult;->shouldTriggerScan:Z

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
