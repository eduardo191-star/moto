.class final Lcom/android/server/wifi/AutoValue_ConnectedScoreResult$Builder;
.super Lcom/android/server/wifi/ConnectedScoreResult$Builder;
.source "AutoValue_ConnectedScoreResult.java"


# instance fields
.field private adjustedScore:I

.field private isWifiUsable:Z

.field private score:I

.field private set$0:B

.field private shouldBlockBssid:Z

.field private shouldCheckNud:Z

.field private shouldTriggerScan:Z


# direct methods
.method constructor <init>()V
    .registers 1

    .line 120
    invoke-direct {p0}, Lcom/android/server/wifi/ConnectedScoreResult$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Lcom/android/server/wifi/ConnectedScoreResult;
    .registers 10

    .line 160
    iget-byte v0, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult$Builder;->set$0:B

    const/16 v1, 0x3f

    if-eq v0, v1, :cond_61

    .line 161
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 162
    iget-byte v1, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult$Builder;->set$0:B

    and-int/lit8 v1, v1, 0x1

    if-nez v1, :cond_16

    .line 163
    const-string v1, " score"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 165
    :cond_16
    iget-byte v1, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult$Builder;->set$0:B

    and-int/lit8 v1, v1, 0x2

    if-nez v1, :cond_21

    .line 166
    const-string v1, " adjustedScore"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 168
    :cond_21
    iget-byte v1, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult$Builder;->set$0:B

    and-int/lit8 v1, v1, 0x4

    if-nez v1, :cond_2c

    .line 169
    const-string v1, " isWifiUsable"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 171
    :cond_2c
    iget-byte v1, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult$Builder;->set$0:B

    and-int/lit8 v1, v1, 0x8

    if-nez v1, :cond_37

    .line 172
    const-string v1, " shouldCheckNud"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 174
    :cond_37
    iget-byte v1, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult$Builder;->set$0:B

    and-int/lit8 v1, v1, 0x10

    if-nez v1, :cond_42

    .line 175
    const-string v1, " shouldBlockBssid"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 177
    :cond_42
    iget-byte p0, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult$Builder;->set$0:B

    and-int/lit8 p0, p0, 0x20

    if-nez p0, :cond_4d

    .line 178
    const-string p0, " shouldTriggerScan"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 180
    :cond_4d
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Missing required properties:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 182
    :cond_61
    new-instance v1, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult;

    iget v2, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult$Builder;->score:I

    iget v3, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult$Builder;->adjustedScore:I

    iget-boolean v4, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult$Builder;->isWifiUsable:Z

    iget-boolean v5, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult$Builder;->shouldCheckNud:Z

    iget-boolean v6, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult$Builder;->shouldBlockBssid:Z

    iget-boolean v7, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult$Builder;->shouldTriggerScan:Z

    const/4 v8, 0x0

    invoke-direct/range {v1 .. v8}, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult;-><init>(IIZZZZLcom/android/server/wifi/AutoValue_ConnectedScoreResult-IA;)V

    return-object v1
.end method

.method public setAdjustedScore(I)Lcom/android/server/wifi/ConnectedScoreResult$Builder;
    .registers 2

    .line 130
    iput p1, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult$Builder;->adjustedScore:I

    .line 131
    iget-byte p1, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult$Builder;->set$0:B

    or-int/lit8 p1, p1, 0x2

    int-to-byte p1, p1

    iput-byte p1, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult$Builder;->set$0:B

    return-object p0
.end method

.method public setIsWifiUsable(Z)Lcom/android/server/wifi/ConnectedScoreResult$Builder;
    .registers 2

    .line 136
    iput-boolean p1, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult$Builder;->isWifiUsable:Z

    .line 137
    iget-byte p1, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult$Builder;->set$0:B

    or-int/lit8 p1, p1, 0x4

    int-to-byte p1, p1

    iput-byte p1, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult$Builder;->set$0:B

    return-object p0
.end method

.method public setScore(I)Lcom/android/server/wifi/ConnectedScoreResult$Builder;
    .registers 2

    .line 124
    iput p1, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult$Builder;->score:I

    .line 125
    iget-byte p1, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult$Builder;->set$0:B

    or-int/lit8 p1, p1, 0x1

    int-to-byte p1, p1

    iput-byte p1, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult$Builder;->set$0:B

    return-object p0
.end method

.method public setShouldBlockBssid(Z)Lcom/android/server/wifi/ConnectedScoreResult$Builder;
    .registers 2

    .line 148
    iput-boolean p1, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult$Builder;->shouldBlockBssid:Z

    .line 149
    iget-byte p1, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult$Builder;->set$0:B

    or-int/lit8 p1, p1, 0x10

    int-to-byte p1, p1

    iput-byte p1, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult$Builder;->set$0:B

    return-object p0
.end method

.method public setShouldCheckNud(Z)Lcom/android/server/wifi/ConnectedScoreResult$Builder;
    .registers 2

    .line 142
    iput-boolean p1, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult$Builder;->shouldCheckNud:Z

    .line 143
    iget-byte p1, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult$Builder;->set$0:B

    or-int/lit8 p1, p1, 0x8

    int-to-byte p1, p1

    iput-byte p1, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult$Builder;->set$0:B

    return-object p0
.end method

.method public setShouldTriggerScan(Z)Lcom/android/server/wifi/ConnectedScoreResult$Builder;
    .registers 2

    .line 154
    iput-boolean p1, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult$Builder;->shouldTriggerScan:Z

    .line 155
    iget-byte p1, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult$Builder;->set$0:B

    or-int/lit8 p1, p1, 0x20

    int-to-byte p1, p1

    iput-byte p1, p0, Lcom/android/server/wifi/AutoValue_ConnectedScoreResult$Builder;->set$0:B

    return-object p0
.end method
