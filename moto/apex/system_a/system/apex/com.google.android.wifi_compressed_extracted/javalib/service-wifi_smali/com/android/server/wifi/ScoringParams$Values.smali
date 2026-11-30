.class Lcom/android/server/wifi/ScoringParams$Values;
.super Ljava/lang/Object;
.source "ScoringParams.java"


# instance fields
.field public band6GhzBonus:I

.field public currentNetworkBonusMin:I

.field public currentNetworkBonusPercent:I

.field public enable6GhzBeaconRssiBoost:Z

.field public estimateRssiErrorMargin:I

.field public expid:I

.field public horizon:I

.field public lastMeteredSelectionMinutes:I

.field public lastUnmeteredSelectionMinutes:I

.field private mPrivateConfigBonus:I

.field public nud:I

.field public final pps:[I

.field public final rssi2:[I

.field public final rssi5:[I

.field public final rssi6:[I

.field public savedNetworkBonus:I

.field public scoringBucketStepSize:I

.field public secureNetworkBonus:I

.field public throughputBonusDenominator:I

.field public throughputBonusDenominatorAfter800Mbps:I

.field public throughputBonusLimit:I

.field public throughputBonusNumerator:I

.field public throughputBonusNumeratorAfter800Mbps:I

.field public unmeteredNetworkBonus:I


# direct methods
.method constructor <init>(Lcom/android/server/wifi/ScoringParams;)V
    .registers 7

    .line 124
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 p1, -0x49

    const/16 v0, -0x3c

    const/16 v1, -0x53

    const/16 v2, -0x50

    .line 71
    filled-new-array {v1, v2, p1, v0}, [I

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/ScoringParams$Values;->rssi2:[I

    const/16 p1, -0x4d

    const/16 v0, -0x46

    const/16 v1, -0x39

    .line 75
    filled-new-array {v2, p1, v0, v1}, [I

    move-result-object v3

    iput-object v3, p0, Lcom/android/server/wifi/ScoringParams$Values;->rssi5:[I

    .line 79
    filled-new-array {v2, p1, v0, v1}, [I

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/ScoringParams$Values;->rssi6:[I

    const/16 p1, 0x64

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 83
    filled-new-array {v0, v1, p1}, [I

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/ScoringParams$Values;->pps:[I

    const/16 p1, 0xf

    .line 89
    iput p1, p0, Lcom/android/server/wifi/ScoringParams$Values;->horizon:I

    const/16 p1, 0x8

    .line 95
    iput p1, p0, Lcom/android/server/wifi/ScoringParams$Values;->nud:I

    .line 101
    iput v0, p0, Lcom/android/server/wifi/ScoringParams$Values;->expid:I

    const/16 p1, 0x78

    .line 104
    iput p1, p0, Lcom/android/server/wifi/ScoringParams$Values;->throughputBonusNumerator:I

    const/16 v2, 0x1b1

    .line 105
    iput v2, p0, Lcom/android/server/wifi/ScoringParams$Values;->throughputBonusDenominator:I

    .line 106
    iput v1, p0, Lcom/android/server/wifi/ScoringParams$Values;->throughputBonusNumeratorAfter800Mbps:I

    const/16 v2, 0x10

    .line 107
    iput v2, p0, Lcom/android/server/wifi/ScoringParams$Values;->throughputBonusDenominatorAfter800Mbps:I

    .line 108
    iput-boolean v1, p0, Lcom/android/server/wifi/ScoringParams$Values;->enable6GhzBeaconRssiBoost:Z

    const/16 v3, 0x140

    .line 109
    iput v3, p0, Lcom/android/server/wifi/ScoringParams$Values;->throughputBonusLimit:I

    const/16 v3, 0x1f4

    .line 110
    iput v3, p0, Lcom/android/server/wifi/ScoringParams$Values;->savedNetworkBonus:I

    const/16 v4, 0x3e8

    .line 111
    iput v4, p0, Lcom/android/server/wifi/ScoringParams$Values;->unmeteredNetworkBonus:I

    .line 112
    iput v2, p0, Lcom/android/server/wifi/ScoringParams$Values;->currentNetworkBonusMin:I

    const/16 v2, 0x14

    .line 113
    iput v2, p0, Lcom/android/server/wifi/ScoringParams$Values;->currentNetworkBonusPercent:I

    const/16 v2, 0x28

    .line 114
    iput v2, p0, Lcom/android/server/wifi/ScoringParams$Values;->secureNetworkBonus:I

    .line 115
    iput v0, p0, Lcom/android/server/wifi/ScoringParams$Values;->band6GhzBonus:I

    .line 116
    iput v3, p0, Lcom/android/server/wifi/ScoringParams$Values;->scoringBucketStepSize:I

    const/16 v0, 0x1e0

    .line 117
    iput v0, p0, Lcom/android/server/wifi/ScoringParams$Values;->lastUnmeteredSelectionMinutes:I

    .line 118
    iput p1, p0, Lcom/android/server/wifi/ScoringParams$Values;->lastMeteredSelectionMinutes:I

    const/4 p1, 0x5

    .line 119
    iput p1, p0, Lcom/android/server/wifi/ScoringParams$Values;->estimateRssiErrorMargin:I

    .line 120
    iput v1, p0, Lcom/android/server/wifi/ScoringParams$Values;->mPrivateConfigBonus:I

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/ScoringParams;Lcom/android/server/wifi/ScoringParams$Values;)V
    .registers 8

    .line 127
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 p1, -0x49

    const/16 v0, -0x3c

    const/16 v1, -0x53

    const/16 v2, -0x50

    .line 71
    filled-new-array {v1, v2, p1, v0}, [I

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/ScoringParams$Values;->rssi2:[I

    const/16 p1, -0x4d

    const/16 v0, -0x46

    const/16 v1, -0x39

    .line 75
    filled-new-array {v2, p1, v0, v1}, [I

    move-result-object v3

    iput-object v3, p0, Lcom/android/server/wifi/ScoringParams$Values;->rssi5:[I

    .line 79
    filled-new-array {v2, p1, v0, v1}, [I

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/ScoringParams$Values;->rssi6:[I

    const/16 p1, 0x64

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 83
    filled-new-array {v0, v1, p1}, [I

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/ScoringParams$Values;->pps:[I

    const/16 p1, 0xf

    .line 89
    iput p1, p0, Lcom/android/server/wifi/ScoringParams$Values;->horizon:I

    const/16 p1, 0x8

    .line 95
    iput p1, p0, Lcom/android/server/wifi/ScoringParams$Values;->nud:I

    .line 101
    iput v0, p0, Lcom/android/server/wifi/ScoringParams$Values;->expid:I

    const/16 p1, 0x78

    .line 104
    iput p1, p0, Lcom/android/server/wifi/ScoringParams$Values;->throughputBonusNumerator:I

    const/16 v2, 0x1b1

    .line 105
    iput v2, p0, Lcom/android/server/wifi/ScoringParams$Values;->throughputBonusDenominator:I

    .line 106
    iput v1, p0, Lcom/android/server/wifi/ScoringParams$Values;->throughputBonusNumeratorAfter800Mbps:I

    const/16 v2, 0x10

    .line 107
    iput v2, p0, Lcom/android/server/wifi/ScoringParams$Values;->throughputBonusDenominatorAfter800Mbps:I

    .line 108
    iput-boolean v1, p0, Lcom/android/server/wifi/ScoringParams$Values;->enable6GhzBeaconRssiBoost:Z

    const/16 v3, 0x140

    .line 109
    iput v3, p0, Lcom/android/server/wifi/ScoringParams$Values;->throughputBonusLimit:I

    const/16 v3, 0x1f4

    .line 110
    iput v3, p0, Lcom/android/server/wifi/ScoringParams$Values;->savedNetworkBonus:I

    const/16 v4, 0x3e8

    .line 111
    iput v4, p0, Lcom/android/server/wifi/ScoringParams$Values;->unmeteredNetworkBonus:I

    .line 112
    iput v2, p0, Lcom/android/server/wifi/ScoringParams$Values;->currentNetworkBonusMin:I

    const/16 v2, 0x14

    .line 113
    iput v2, p0, Lcom/android/server/wifi/ScoringParams$Values;->currentNetworkBonusPercent:I

    const/16 v2, 0x28

    .line 114
    iput v2, p0, Lcom/android/server/wifi/ScoringParams$Values;->secureNetworkBonus:I

    .line 115
    iput v0, p0, Lcom/android/server/wifi/ScoringParams$Values;->band6GhzBonus:I

    .line 116
    iput v3, p0, Lcom/android/server/wifi/ScoringParams$Values;->scoringBucketStepSize:I

    const/16 v2, 0x1e0

    .line 117
    iput v2, p0, Lcom/android/server/wifi/ScoringParams$Values;->lastUnmeteredSelectionMinutes:I

    .line 118
    iput p1, p0, Lcom/android/server/wifi/ScoringParams$Values;->lastMeteredSelectionMinutes:I

    const/4 p1, 0x5

    .line 119
    iput p1, p0, Lcom/android/server/wifi/ScoringParams$Values;->estimateRssiErrorMargin:I

    .line 120
    iput v1, p0, Lcom/android/server/wifi/ScoringParams$Values;->mPrivateConfigBonus:I

    move p1, v0

    .line 128
    :goto_6d
    iget-object v1, p0, Lcom/android/server/wifi/ScoringParams$Values;->rssi2:[I

    array-length v2, v1

    if-ge p1, v2, :cond_7b

    .line 129
    iget-object v2, p2, Lcom/android/server/wifi/ScoringParams$Values;->rssi2:[I

    aget v2, v2, p1

    aput v2, v1, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_6d

    :cond_7b
    move p1, v0

    .line 131
    :goto_7c
    iget-object v1, p0, Lcom/android/server/wifi/ScoringParams$Values;->rssi5:[I

    array-length v2, v1

    if-ge p1, v2, :cond_8a

    .line 132
    iget-object v2, p2, Lcom/android/server/wifi/ScoringParams$Values;->rssi5:[I

    aget v2, v2, p1

    aput v2, v1, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_7c

    :cond_8a
    move p1, v0

    .line 134
    :goto_8b
    iget-object v1, p0, Lcom/android/server/wifi/ScoringParams$Values;->rssi6:[I

    array-length v2, v1

    if-ge p1, v2, :cond_99

    .line 135
    iget-object v2, p2, Lcom/android/server/wifi/ScoringParams$Values;->rssi6:[I

    aget v2, v2, p1

    aput v2, v1, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_8b

    .line 137
    :cond_99
    :goto_99
    iget-object p1, p0, Lcom/android/server/wifi/ScoringParams$Values;->pps:[I

    array-length v1, p1

    if-ge v0, v1, :cond_a7

    .line 138
    iget-object v1, p2, Lcom/android/server/wifi/ScoringParams$Values;->pps:[I

    aget v1, v1, v0

    aput v1, p1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_99

    .line 140
    :cond_a7
    iget p1, p2, Lcom/android/server/wifi/ScoringParams$Values;->horizon:I

    iput p1, p0, Lcom/android/server/wifi/ScoringParams$Values;->horizon:I

    .line 141
    iget p1, p2, Lcom/android/server/wifi/ScoringParams$Values;->nud:I

    iput p1, p0, Lcom/android/server/wifi/ScoringParams$Values;->nud:I

    .line 142
    iget p1, p2, Lcom/android/server/wifi/ScoringParams$Values;->expid:I

    iput p1, p0, Lcom/android/server/wifi/ScoringParams$Values;->expid:I

    return-void
.end method

.method private appendInts(Ljava/lang/StringBuilder;[I)V
    .registers 5

    .line 245
    array-length p0, p2

    const/4 v0, 0x0

    :goto_2
    if-ge v0, p0, :cond_13

    if-lez v0, :cond_b

    .line 247
    const-string v1, ":"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 248
    :cond_b
    aget v1, p2, v0

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_13
    return-void
.end method

.method private appendKey(Ljava/lang/StringBuilder;Ljava/lang/String;)V
    .registers 3

    .line 240
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-eqz p0, :cond_b

    const-string p0, ","

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 241
    :cond_b
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "="

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method

.method private updateInt(Lcom/android/server/wifi/util/KeyValueListParser;Ljava/lang/String;I)I
    .registers 4

    const/4 p0, 0x0

    .line 199
    invoke-virtual {p1, p2, p0}, Lcom/android/server/wifi/util/KeyValueListParser;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_8

    return p3

    .line 202
    :cond_8
    :try_start_8
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_c
    .catch Ljava/lang/NumberFormatException; {:try_start_8 .. :try_end_c} :catch_d

    return p0

    .line 204
    :catch_d
    invoke-static {}, Lcom/android/server/wifi/util/Matrix$$ExternalSyntheticBUOutline0;->m()V

    const/4 p0, 0x0

    return p0
.end method

.method private updateIntArray([ILcom/android/server/wifi/util/KeyValueListParser;Ljava/lang/String;)V
    .registers 5

    const/4 p0, 0x0

    .line 210
    invoke-virtual {p2, p3, p0}, Lcom/android/server/wifi/util/KeyValueListParser;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_8

    goto :goto_1d

    .line 211
    :cond_8
    invoke-virtual {p2, p3, p0}, Lcom/android/server/wifi/util/KeyValueListParser;->getIntArray(Ljava/lang/String;[I)[I

    move-result-object p0

    if-eqz p0, :cond_22

    .line 213
    array-length p2, p0

    array-length p3, p1

    if-ne p2, p3, :cond_1e

    const/4 p2, 0x0

    .line 214
    :goto_13
    array-length p3, p1

    if-ge p2, p3, :cond_1d

    .line 215
    aget p3, p0, p2

    aput p3, p1, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_13

    :cond_1d
    :goto_1d
    return-void

    .line 213
    :cond_1e
    invoke-static {}, Lcom/android/server/wifi/util/Matrix$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 212
    :cond_22
    invoke-static {}, Lcom/android/server/wifi/util/Matrix$$ExternalSyntheticBUOutline0;->m()V

    return-void
.end method

.method private validateOrderedNonNegativeArray([I)V
    .registers 4

    const/4 p0, 0x0

    move v0, p0

    .line 174
    :goto_2
    array-length v1, p1

    if-ge p0, v1, :cond_10

    .line 175
    aget v1, p1, p0

    if-lt v1, v0, :cond_d

    add-int/lit8 p0, p0, 0x1

    move v0, v1

    goto :goto_2

    .line 176
    :cond_d
    invoke-static {}, Lcom/android/server/wifi/util/Matrix$$ExternalSyntheticBUOutline0;->m()V

    :cond_10
    return-void
.end method

.method private validateRange(III)V
    .registers 4

    if-lt p1, p2, :cond_5

    if-gt p1, p3, :cond_5

    return-void

    .line 168
    :cond_5
    invoke-static {}, Lcom/android/server/wifi/util/Matrix$$ExternalSyntheticBUOutline0;->m()V

    return-void
.end method

.method private validateRssiArray([I)V
    .registers 6

    const/16 v0, 0xc8

    const/4 v1, -0x1

    .line 159
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/16 v1, -0x7e

    const/4 v2, 0x0

    .line 160
    :goto_a
    array-length v3, p1

    if-ge v2, v3, :cond_17

    .line 161
    aget v3, p1, v2

    invoke-direct {p0, v3, v1, v0}, Lcom/android/server/wifi/ScoringParams$Values;->validateRange(III)V

    .line 162
    aget v1, p1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_17
    return-void
.end method


# virtual methods
.method public parseString(Ljava/lang/String;)V
    .registers 6

    .line 183
    new-instance v0, Lcom/android/server/wifi/util/KeyValueListParser;

    const/16 v1, 0x2c

    invoke-direct {v0, v1}, Lcom/android/server/wifi/util/KeyValueListParser;-><init>(C)V

    .line 184
    invoke-virtual {v0, p1}, Lcom/android/server/wifi/util/KeyValueListParser;->setString(Ljava/lang/String;)V

    .line 185
    invoke-virtual {v0}, Lcom/android/server/wifi/util/KeyValueListParser;->size()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, ""

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v2, ","

    invoke-virtual {p1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length p1, p1

    if-ne v1, p1, :cond_60

    .line 188
    iget-object p1, p0, Lcom/android/server/wifi/ScoringParams$Values;->rssi2:[I

    const-string v1, "rssi2"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/ScoringParams$Values;->updateIntArray([ILcom/android/server/wifi/util/KeyValueListParser;Ljava/lang/String;)V

    .line 189
    iget-object p1, p0, Lcom/android/server/wifi/ScoringParams$Values;->rssi5:[I

    const-string v1, "rssi5"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/ScoringParams$Values;->updateIntArray([ILcom/android/server/wifi/util/KeyValueListParser;Ljava/lang/String;)V

    .line 190
    iget-object p1, p0, Lcom/android/server/wifi/ScoringParams$Values;->rssi6:[I

    const-string v1, "rssi6"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/ScoringParams$Values;->updateIntArray([ILcom/android/server/wifi/util/KeyValueListParser;Ljava/lang/String;)V

    .line 191
    iget-object p1, p0, Lcom/android/server/wifi/ScoringParams$Values;->pps:[I

    const-string v1, "pps"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/ScoringParams$Values;->updateIntArray([ILcom/android/server/wifi/util/KeyValueListParser;Ljava/lang/String;)V

    .line 192
    const-string p1, "horizon"

    iget v1, p0, Lcom/android/server/wifi/ScoringParams$Values;->horizon:I

    invoke-direct {p0, v0, p1, v1}, Lcom/android/server/wifi/ScoringParams$Values;->updateInt(Lcom/android/server/wifi/util/KeyValueListParser;Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/android/server/wifi/ScoringParams$Values;->horizon:I

    .line 193
    const-string p1, "nud"

    iget v1, p0, Lcom/android/server/wifi/ScoringParams$Values;->nud:I

    invoke-direct {p0, v0, p1, v1}, Lcom/android/server/wifi/ScoringParams$Values;->updateInt(Lcom/android/server/wifi/util/KeyValueListParser;Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/android/server/wifi/ScoringParams$Values;->nud:I

    .line 194
    const-string p1, "expid"

    iget v1, p0, Lcom/android/server/wifi/ScoringParams$Values;->expid:I

    invoke-direct {p0, v0, p1, v1}, Lcom/android/server/wifi/ScoringParams$Values;->updateInt(Lcom/android/server/wifi/util/KeyValueListParser;Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/android/server/wifi/ScoringParams$Values;->expid:I

    return-void

    .line 186
    :cond_60
    const-string p0, "dup keys"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 221
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 222
    const-string v1, "rssi2"

    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/ScoringParams$Values;->appendKey(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 223
    iget-object v1, p0, Lcom/android/server/wifi/ScoringParams$Values;->rssi2:[I

    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/ScoringParams$Values;->appendInts(Ljava/lang/StringBuilder;[I)V

    .line 224
    const-string v1, "rssi5"

    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/ScoringParams$Values;->appendKey(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 225
    iget-object v1, p0, Lcom/android/server/wifi/ScoringParams$Values;->rssi5:[I

    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/ScoringParams$Values;->appendInts(Ljava/lang/StringBuilder;[I)V

    .line 226
    const-string v1, "rssi6"

    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/ScoringParams$Values;->appendKey(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 227
    iget-object v1, p0, Lcom/android/server/wifi/ScoringParams$Values;->rssi6:[I

    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/ScoringParams$Values;->appendInts(Ljava/lang/StringBuilder;[I)V

    .line 228
    const-string v1, "pps"

    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/ScoringParams$Values;->appendKey(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 229
    iget-object v1, p0, Lcom/android/server/wifi/ScoringParams$Values;->pps:[I

    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/ScoringParams$Values;->appendInts(Ljava/lang/StringBuilder;[I)V

    .line 230
    const-string v1, "horizon"

    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/ScoringParams$Values;->appendKey(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 231
    iget v1, p0, Lcom/android/server/wifi/ScoringParams$Values;->horizon:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 232
    const-string v1, "nud"

    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/ScoringParams$Values;->appendKey(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 233
    iget v1, p0, Lcom/android/server/wifi/ScoringParams$Values;->nud:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 234
    const-string v1, "expid"

    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/ScoringParams$Values;->appendKey(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 235
    iget p0, p0, Lcom/android/server/wifi/ScoringParams$Values;->expid:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 236
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public validate()V
    .registers 4

    .line 146
    iget-object v0, p0, Lcom/android/server/wifi/ScoringParams$Values;->rssi2:[I

    invoke-direct {p0, v0}, Lcom/android/server/wifi/ScoringParams$Values;->validateRssiArray([I)V

    .line 147
    iget-object v0, p0, Lcom/android/server/wifi/ScoringParams$Values;->rssi5:[I

    invoke-direct {p0, v0}, Lcom/android/server/wifi/ScoringParams$Values;->validateRssiArray([I)V

    .line 148
    iget-object v0, p0, Lcom/android/server/wifi/ScoringParams$Values;->rssi6:[I

    invoke-direct {p0, v0}, Lcom/android/server/wifi/ScoringParams$Values;->validateRssiArray([I)V

    .line 149
    iget-object v0, p0, Lcom/android/server/wifi/ScoringParams$Values;->pps:[I

    invoke-direct {p0, v0}, Lcom/android/server/wifi/ScoringParams$Values;->validateOrderedNonNegativeArray([I)V

    .line 150
    iget v0, p0, Lcom/android/server/wifi/ScoringParams$Values;->horizon:I

    const/16 v1, -0x9

    const/16 v2, 0x3c

    invoke-direct {p0, v0, v1, v2}, Lcom/android/server/wifi/ScoringParams$Values;->validateRange(III)V

    .line 151
    iget v0, p0, Lcom/android/server/wifi/ScoringParams$Values;->nud:I

    const/16 v1, 0xa

    const/4 v2, 0x0

    invoke-direct {p0, v0, v2, v1}, Lcom/android/server/wifi/ScoringParams$Values;->validateRange(III)V

    .line 152
    iget v0, p0, Lcom/android/server/wifi/ScoringParams$Values;->expid:I

    const v1, 0x7fffffff

    invoke-direct {p0, v0, v2, v1}, Lcom/android/server/wifi/ScoringParams$Values;->validateRange(III)V

    .line 153
    iget v0, p0, Lcom/android/server/wifi/ScoringParams$Values;->lastUnmeteredSelectionMinutes:I

    const/4 v1, 0x1

    const v2, 0x8bcf

    invoke-direct {p0, v0, v1, v2}, Lcom/android/server/wifi/ScoringParams$Values;->validateRange(III)V

    .line 154
    iget v0, p0, Lcom/android/server/wifi/ScoringParams$Values;->lastMeteredSelectionMinutes:I

    invoke-direct {p0, v0, v1, v2}, Lcom/android/server/wifi/ScoringParams$Values;->validateRange(III)V

    return-void
.end method
