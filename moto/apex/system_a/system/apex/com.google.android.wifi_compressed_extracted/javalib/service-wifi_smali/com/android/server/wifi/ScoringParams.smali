.class public Lcom/android/server/wifi/ScoringParams;
.super Ljava/lang/Object;
.source "ScoringParams.java"


# static fields
.field public static final FREQUENCY_WEIGHT_DEFAULT:I = 0x0

.field public static final FREQUENCY_WEIGHT_HIGH:I = 0x28

.field public static final FREQUENCY_WEIGHT_LOW:I = -0x28


# instance fields
.field private final mContext:Landroid/content/Context;

.field mFrequencyWeights:Landroid/util/SparseArray;

.field private mVal:Lcom/android/server/wifi/ScoringParams$Values;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 256
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/ScoringParams;->mFrequencyWeights:Landroid/util/SparseArray;

    const/4 v0, 0x0

    .line 253
    iput-object v0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    .line 257
    iput-object v0, p0, Lcom/android/server/wifi/ScoringParams;->mContext:Landroid/content/Context;

    .line 258
    new-instance v0, Lcom/android/server/wifi/ScoringParams$Values;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/ScoringParams$Values;-><init>(Lcom/android/server/wifi/ScoringParams;)V

    iput-object v0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 261
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/ScoringParams;->mFrequencyWeights:Landroid/util/SparseArray;

    const/4 v0, 0x0

    .line 253
    iput-object v0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    .line 262
    iput-object p1, p0, Lcom/android/server/wifi/ScoringParams;->mContext:Landroid/content/Context;

    .line 263
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ScoringParams;->loadResources(Landroid/content/Context;)V

    return-void
.end method

.method private loadResources(Landroid/content/Context;)V
    .registers 9

    .line 267
    iget-object v0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    if-eqz v0, :cond_5

    return-void

    .line 268
    :cond_5
    new-instance v0, Lcom/android/server/wifi/ScoringParams$Values;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/ScoringParams$Values;-><init>(Lcom/android/server/wifi/ScoringParams;)V

    iput-object v0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    .line 269
    iget-object v0, v0, Lcom/android/server/wifi/ScoringParams$Values;->rssi2:[I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f05008d

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    const/4 v2, 0x0

    aput v1, v0, v2

    .line 271
    iget-object v0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    iget-object v0, v0, Lcom/android/server/wifi/ScoringParams$Values;->rssi2:[I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f05008f

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    const/4 v3, 0x1

    aput v1, v0, v3

    .line 273
    iget-object v0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    iget-object v0, v0, Lcom/android/server/wifi/ScoringParams$Values;->rssi2:[I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v4, 0x7f050093

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    const/4 v4, 0x2

    aput v1, v0, v4

    .line 275
    iget-object v0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    iget-object v0, v0, Lcom/android/server/wifi/ScoringParams$Values;->rssi2:[I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v5, 0x7f050091

    invoke-virtual {v1, v5}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    const/4 v5, 0x3

    aput v1, v0, v5

    .line 277
    iget-object v0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    iget-object v0, v0, Lcom/android/server/wifi/ScoringParams$Values;->rssi5:[I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v6, 0x7f05008e

    invoke-virtual {v1, v6}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    aput v1, v0, v2

    .line 279
    iget-object v0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    iget-object v0, v0, Lcom/android/server/wifi/ScoringParams$Values;->rssi5:[I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v6, 0x7f050090

    invoke-virtual {v1, v6}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    aput v1, v0, v3

    .line 281
    iget-object v0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    iget-object v0, v0, Lcom/android/server/wifi/ScoringParams$Values;->rssi5:[I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v6, 0x7f050094

    invoke-virtual {v1, v6}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    aput v1, v0, v4

    .line 283
    iget-object v0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    iget-object v0, v0, Lcom/android/server/wifi/ScoringParams$Values;->rssi5:[I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v6, 0x7f050092

    invoke-virtual {v1, v6}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    aput v1, v0, v5

    .line 285
    iget-object v0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    iget-object v0, v0, Lcom/android/server/wifi/ScoringParams$Values;->rssi6:[I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v6, 0x7f050050

    invoke-virtual {v1, v6}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    aput v1, v0, v2

    .line 287
    iget-object v0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    iget-object v0, v0, Lcom/android/server/wifi/ScoringParams$Values;->rssi6:[I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f050051

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    aput v1, v0, v3

    .line 289
    iget-object v0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    iget-object v0, v0, Lcom/android/server/wifi/ScoringParams$Values;->rssi6:[I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f050053

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    aput v1, v0, v4

    .line 291
    iget-object v0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    iget-object v0, v0, Lcom/android/server/wifi/ScoringParams$Values;->rssi6:[I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f050052

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    aput v1, v0, v5

    .line 293
    iget-object v0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f05005a

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    iput v1, v0, Lcom/android/server/wifi/ScoringParams$Values;->throughputBonusNumerator:I

    .line 295
    iget-object v0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f050057

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    iput v1, v0, Lcom/android/server/wifi/ScoringParams$Values;->throughputBonusDenominator:I

    .line 297
    iget-object v0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f05005b

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    iput v1, v0, Lcom/android/server/wifi/ScoringParams$Values;->throughputBonusNumeratorAfter800Mbps:I

    .line 299
    iget-object v0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f050058

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    iput v1, v0, Lcom/android/server/wifi/ScoringParams$Values;->throughputBonusDenominatorAfter800Mbps:I

    .line 301
    iget-object v0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f020026

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v1

    iput-boolean v1, v0, Lcom/android/server/wifi/ScoringParams$Values;->enable6GhzBeaconRssiBoost:Z

    .line 303
    iget-object v0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f050059

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    iput v1, v0, Lcom/android/server/wifi/ScoringParams$Values;->throughputBonusLimit:I

    .line 305
    iget-object v0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f05004f

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    iput v1, v0, Lcom/android/server/wifi/ScoringParams$Values;->savedNetworkBonus:I

    .line 307
    iget-object v0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f05005c

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    iput v1, v0, Lcom/android/server/wifi/ScoringParams$Values;->unmeteredNetworkBonus:I

    .line 309
    iget-object v0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f050048

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    iput v1, v0, Lcom/android/server/wifi/ScoringParams$Values;->currentNetworkBonusMin:I

    .line 311
    iget-object v0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f050049

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    iput v1, v0, Lcom/android/server/wifi/ScoringParams$Values;->currentNetworkBonusPercent:I

    .line 313
    iget-object v0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f050054

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    iput v1, v0, Lcom/android/server/wifi/ScoringParams$Values;->secureNetworkBonus:I

    .line 315
    iget-object v0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f050008

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    iput v1, v0, Lcom/android/server/wifi/ScoringParams$Values;->band6GhzBonus:I

    .line 316
    iget-object v0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f05007d

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    iput v1, v0, Lcom/android/server/wifi/ScoringParams$Values;->scoringBucketStepSize:I

    .line 318
    iget-object v0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f05004b

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    iput v1, v0, Lcom/android/server/wifi/ScoringParams$Values;->lastUnmeteredSelectionMinutes:I

    .line 320
    iget-object v0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f05004a

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    iput v1, v0, Lcom/android/server/wifi/ScoringParams$Values;->lastMeteredSelectionMinutes:I

    .line 322
    iget-object v0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f050047

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    iput v1, v0, Lcom/android/server/wifi/ScoringParams$Values;->estimateRssiErrorMargin:I

    .line 324
    iget-object v0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    iget-object v0, v0, Lcom/android/server/wifi/ScoringParams$Values;->pps:[I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f05004d

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    aput v1, v0, v3

    .line 326
    iget-object v0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    iget-object v0, v0, Lcom/android/server/wifi/ScoringParams$Values;->pps:[I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v1, 0x7f05004e

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    aput p1, v0, v4

    .line 329
    :try_start_1ec
    iget-object p1, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    invoke-virtual {p1}, Lcom/android/server/wifi/ScoringParams$Values;->validate()V
    :try_end_1f1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1ec .. :try_end_1f1} :catch_1f2

    return-void

    :catch_1f2
    move-exception p1

    .line 331
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Inconsistent config_wifi_framework_ resources: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "WifiScoringParams"

    invoke-static {v0, p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method


# virtual methods
.method public getActiveTrafficPacketsPerSecond()I
    .registers 2

    .line 518
    iget-object p0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    iget-object p0, p0, Lcom/android/server/wifi/ScoringParams$Values;->pps:[I

    const/4 v0, 0x1

    aget p0, p0, v0

    return p0
.end method

.method public getBand6GhzBonus()I
    .registers 1

    .line 635
    iget-object p0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    iget p0, p0, Lcom/android/server/wifi/ScoringParams$Values;->band6GhzBonus:I

    return p0
.end method

.method public getCurrentNetworkBonusMin()I
    .registers 1

    .line 611
    iget-object p0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    iget p0, p0, Lcom/android/server/wifi/ScoringParams$Values;->currentNetworkBonusMin:I

    return p0
.end method

.method public getCurrentNetworkBonusPercent()I
    .registers 1

    .line 620
    iget-object p0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    iget p0, p0, Lcom/android/server/wifi/ScoringParams$Values;->currentNetworkBonusPercent:I

    return p0
.end method

.method public getEntryRssi(I)I
    .registers 2

    .line 388
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ScoringParams;->getRssiArray(I)[I

    move-result-object p0

    const/4 p1, 0x1

    aget p0, p0, p1

    return p0
.end method

.method public getEstimateRssiErrorMargin()I
    .registers 1

    .line 542
    iget-object p0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    iget p0, p0, Lcom/android/server/wifi/ScoringParams$Values;->estimateRssiErrorMargin:I

    return p0
.end method

.method public getExitRssi(I)I
    .registers 2

    .line 381
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ScoringParams;->getRssiArray(I)[I

    move-result-object p0

    const/4 p1, 0x0

    aget p0, p0, p1

    return p0
.end method

.method public getExperimentIdentifier()I
    .registers 1

    .line 670
    iget-object p0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    iget p0, p0, Lcom/android/server/wifi/ScoringParams$Values;->expid:I

    return p0
.end method

.method public getFrequencyScore(I)I
    .registers 4

    .line 483
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    if-eqz v0, :cond_3f

    iget-object v0, p0, Lcom/android/server/wifi/ScoringParams;->mFrequencyWeights:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->contains(I)Z

    move-result v0

    if-eqz v0, :cond_3f

    .line 484
    iget-object v0, p0, Lcom/android/server/wifi/ScoringParams;->mFrequencyWeights:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eqz v0, :cond_3c

    const/4 v1, 0x1

    if-eq v0, v1, :cond_39

    .line 492
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid frequency weight type "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/ScoringParams;->mFrequencyWeights:Landroid/util/SparseArray;

    .line 493
    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 492
    const-string p1, "WifiScoringParams"

    invoke-static {p1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3f

    :cond_39
    const/16 p0, 0x28

    return p0

    :cond_3c
    const/16 p0, -0x28

    return p0

    :cond_3f
    :goto_3f
    const/4 p0, 0x0

    return p0
.end method

.method public getGoodRssi(I)I
    .registers 2

    .line 403
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ScoringParams;->getRssiArray(I)[I

    move-result-object p0

    const/4 p1, 0x3

    aget p0, p0, p1

    return p0
.end method

.method public getHorizonSeconds()I
    .registers 1

    .line 503
    iget-object p0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    iget p0, p0, Lcom/android/server/wifi/ScoringParams$Values;->horizon:I

    return p0
.end method

.method public getLastMeteredSelectionMinutes()I
    .registers 1

    .line 661
    iget-object p0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    iget p0, p0, Lcom/android/server/wifi/ScoringParams$Values;->lastMeteredSelectionMinutes:I

    return p0
.end method

.method public getLastUnmeteredSelectionMinutes()I
    .registers 1

    .line 653
    iget-object p0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    iget p0, p0, Lcom/android/server/wifi/ScoringParams$Values;->lastUnmeteredSelectionMinutes:I

    return p0
.end method

.method public getNudKnob()I
    .registers 1

    .line 533
    iget-object p0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    iget p0, p0, Lcom/android/server/wifi/ScoringParams$Values;->nud:I

    return p0
.end method

.method public getRssiArray(I)[I
    .registers 4

    .line 677
    invoke-static {p1}, Landroid/net/wifi/ScanResult;->is24GHz(I)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 678
    iget-object p0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    iget-object p0, p0, Lcom/android/server/wifi/ScoringParams$Values;->rssi2:[I

    return-object p0

    .line 679
    :cond_b
    invoke-static {p1}, Landroid/net/wifi/ScanResult;->is5GHz(I)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 680
    iget-object p0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    iget-object p0, p0, Lcom/android/server/wifi/ScoringParams$Values;->rssi5:[I

    return-object p0

    .line 681
    :cond_16
    invoke-static {p1}, Landroid/net/wifi/ScanResult;->is6GHz(I)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 682
    iget-object p0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    iget-object p0, p0, Lcom/android/server/wifi/ScoringParams$Values;->rssi6:[I

    return-object p0

    .line 685
    :cond_21
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid frequency("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "), using 5G as default rssi array"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "WifiScoringParams"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 686
    iget-object p0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    iget-object p0, p0, Lcom/android/server/wifi/ScoringParams$Values;->rssi5:[I

    return-object p0
.end method

.method public getSavedNetworkBonus()I
    .registers 1

    .line 591
    iget-object p0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    iget p0, p0, Lcom/android/server/wifi/ScoringParams$Values;->savedNetworkBonus:I

    return p0
.end method

.method public getScoringBucketStepSize()I
    .registers 1

    .line 645
    iget-object p0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    iget p0, p0, Lcom/android/server/wifi/ScoringParams$Values;->scoringBucketStepSize:I

    return p0
.end method

.method public getSecureNetworkBonus()I
    .registers 1

    .line 628
    iget-object p0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    iget p0, p0, Lcom/android/server/wifi/ScoringParams$Values;->secureNetworkBonus:I

    return p0
.end method

.method public getSufficientRssi(I)I
    .registers 2

    .line 396
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ScoringParams;->getRssiArray(I)[I

    move-result-object p0

    const/4 p1, 0x2

    aget p0, p0, p1

    return p0
.end method

.method public getThroughputBonusDenominator()I
    .registers 1

    .line 554
    iget-object p0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    iget p0, p0, Lcom/android/server/wifi/ScoringParams$Values;->throughputBonusDenominator:I

    return p0
.end method

.method public getThroughputBonusDenominatorAfter800Mbps()I
    .registers 1

    .line 568
    iget-object p0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    iget p0, p0, Lcom/android/server/wifi/ScoringParams$Values;->throughputBonusDenominatorAfter800Mbps:I

    return p0
.end method

.method public getThroughputBonusLimit()I
    .registers 1

    .line 583
    iget-object p0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    iget p0, p0, Lcom/android/server/wifi/ScoringParams$Values;->throughputBonusLimit:I

    return p0
.end method

.method public getThroughputBonusNumerator()I
    .registers 1

    .line 548
    iget-object p0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    iget p0, p0, Lcom/android/server/wifi/ScoringParams$Values;->throughputBonusNumerator:I

    return p0
.end method

.method public getThroughputBonusNumeratorAfter800Mbps()I
    .registers 1

    .line 561
    iget-object p0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    iget p0, p0, Lcom/android/server/wifi/ScoringParams$Values;->throughputBonusNumeratorAfter800Mbps:I

    return p0
.end method

.method public getUnmeteredNetworkBonus()I
    .registers 1

    .line 603
    iget-object p0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    iget p0, p0, Lcom/android/server/wifi/ScoringParams$Values;->unmeteredNetworkBonus:I

    return p0
.end method

.method public getYippeeSkippyPacketsPerSecond()I
    .registers 2

    .line 511
    iget-object p0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    iget-object p0, p0, Lcom/android/server/wifi/ScoringParams$Values;->pps:[I

    const/4 v0, 0x2

    aget p0, p0, v0

    return p0
.end method

.method public is6GhzBeaconRssiBoostEnabled()Z
    .registers 1

    .line 575
    iget-object p0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    iget-boolean p0, p0, Lcom/android/server/wifi/ScoringParams$Values;->enable6GhzBeaconRssiBoost:Z

    return p0
.end method

.method public setFrequencyWeights(Landroid/util/SparseArray;)V
    .registers 2

    .line 476
    iput-object p1, p0, Lcom/android/server/wifi/ScoringParams;->mFrequencyWeights:Landroid/util/SparseArray;

    return-void
.end method

.method public setRssi2Thresholds([I)V
    .registers 8

    .line 411
    invoke-static {p1}, Landroid/net/wifi/WifiNetworkSelectionConfig;->isRssiThresholdResetArray([I)Z

    move-result v0

    .line 421
    iget-object v1, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v0, :cond_57

    .line 412
    iget-object p1, v1, Lcom/android/server/wifi/ScoringParams$Values;->rssi2:[I

    iget-object v0, p0, Lcom/android/server/wifi/ScoringParams;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f05008d

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    aput v0, p1, v5

    .line 414
    iget-object p1, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    iget-object p1, p1, Lcom/android/server/wifi/ScoringParams$Values;->rssi2:[I

    iget-object v0, p0, Lcom/android/server/wifi/ScoringParams;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f05008f

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    aput v0, p1, v4

    .line 416
    iget-object p1, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    iget-object p1, p1, Lcom/android/server/wifi/ScoringParams$Values;->rssi2:[I

    iget-object v0, p0, Lcom/android/server/wifi/ScoringParams;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f050093

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    aput v0, p1, v3

    .line 418
    iget-object p1, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    iget-object p1, p1, Lcom/android/server/wifi/ScoringParams$Values;->rssi2:[I

    iget-object p0, p0, Lcom/android/server/wifi/ScoringParams;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f050091

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    aput p0, p1, v2

    return-void

    .line 421
    :cond_57
    iget-object p0, v1, Lcom/android/server/wifi/ScoringParams$Values;->rssi2:[I

    aget v0, p1, v5

    aput v0, p0, v5

    .line 422
    aget v0, p1, v4

    aput v0, p0, v4

    .line 423
    aget v0, p1, v3

    aput v0, p0, v3

    .line 424
    aget p1, p1, v2

    aput p1, p0, v2

    return-void
.end method

.method public setRssi5Thresholds([I)V
    .registers 8

    .line 433
    invoke-static {p1}, Landroid/net/wifi/WifiNetworkSelectionConfig;->isRssiThresholdResetArray([I)Z

    move-result v0

    .line 443
    iget-object v1, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v0, :cond_57

    .line 434
    iget-object p1, v1, Lcom/android/server/wifi/ScoringParams$Values;->rssi5:[I

    iget-object v0, p0, Lcom/android/server/wifi/ScoringParams;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f05008e

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    aput v0, p1, v5

    .line 436
    iget-object p1, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    iget-object p1, p1, Lcom/android/server/wifi/ScoringParams$Values;->rssi5:[I

    iget-object v0, p0, Lcom/android/server/wifi/ScoringParams;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f050090

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    aput v0, p1, v4

    .line 438
    iget-object p1, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    iget-object p1, p1, Lcom/android/server/wifi/ScoringParams$Values;->rssi5:[I

    iget-object v0, p0, Lcom/android/server/wifi/ScoringParams;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f050094

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    aput v0, p1, v3

    .line 440
    iget-object p1, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    iget-object p1, p1, Lcom/android/server/wifi/ScoringParams$Values;->rssi5:[I

    iget-object p0, p0, Lcom/android/server/wifi/ScoringParams;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f050092

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    aput p0, p1, v2

    return-void

    .line 443
    :cond_57
    iget-object p0, v1, Lcom/android/server/wifi/ScoringParams$Values;->rssi5:[I

    aget v0, p1, v5

    aput v0, p0, v5

    .line 444
    aget v0, p1, v4

    aput v0, p0, v4

    .line 445
    aget v0, p1, v3

    aput v0, p0, v3

    .line 446
    aget p1, p1, v2

    aput p1, p0, v2

    return-void
.end method

.method public setRssi6Thresholds([I)V
    .registers 8

    .line 455
    invoke-static {p1}, Landroid/net/wifi/WifiNetworkSelectionConfig;->isRssiThresholdResetArray([I)Z

    move-result v0

    .line 465
    iget-object v1, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v0, :cond_57

    .line 456
    iget-object p1, v1, Lcom/android/server/wifi/ScoringParams$Values;->rssi6:[I

    iget-object v0, p0, Lcom/android/server/wifi/ScoringParams;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f050050

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    aput v0, p1, v5

    .line 458
    iget-object p1, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    iget-object p1, p1, Lcom/android/server/wifi/ScoringParams$Values;->rssi6:[I

    iget-object v0, p0, Lcom/android/server/wifi/ScoringParams;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f050051

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    aput v0, p1, v4

    .line 460
    iget-object p1, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    iget-object p1, p1, Lcom/android/server/wifi/ScoringParams$Values;->rssi6:[I

    iget-object v0, p0, Lcom/android/server/wifi/ScoringParams;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f050053

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    aput v0, p1, v3

    .line 462
    iget-object p1, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    iget-object p1, p1, Lcom/android/server/wifi/ScoringParams$Values;->rssi6:[I

    iget-object p0, p0, Lcom/android/server/wifi/ScoringParams;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f050052

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    aput p0, p1, v2

    return-void

    .line 465
    :cond_57
    iget-object p0, v1, Lcom/android/server/wifi/ScoringParams$Values;->rssi6:[I

    aget v0, p1, v5

    aput v0, p0, v5

    .line 466
    aget v0, p1, v4

    aput v0, p0, v4

    .line 467
    aget v0, p1, v3

    aput v0, p0, v3

    .line 468
    aget p1, p1, v2

    aput p1, p0, v2

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 1

    .line 691
    iget-object p0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    invoke-virtual {p0}, Lcom/android/server/wifi/ScoringParams$Values;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public update(Ljava/lang/String;)Z
    .registers 6

    .line 345
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    return v1

    .line 348
    :cond_8
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "^(,[A-Za-z_][A-Za-z0-9_]*=[0-9.:+-]+)*$"

    invoke-virtual {v0, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_20

    return v2

    .line 351
    :cond_20
    new-instance v0, Lcom/android/server/wifi/ScoringParams$Values;

    iget-object v3, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;

    invoke-direct {v0, p0, v3}, Lcom/android/server/wifi/ScoringParams$Values;-><init>(Lcom/android/server/wifi/ScoringParams;Lcom/android/server/wifi/ScoringParams$Values;)V

    .line 353
    :try_start_27
    invoke-virtual {v0, p1}, Lcom/android/server/wifi/ScoringParams$Values;->parseString(Ljava/lang/String;)V

    .line 354
    invoke-virtual {v0}, Lcom/android/server/wifi/ScoringParams$Values;->validate()V

    .line 355
    iput-object v0, p0, Lcom/android/server/wifi/ScoringParams;->mVal:Lcom/android/server/wifi/ScoringParams$Values;
    :try_end_2f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_27 .. :try_end_2f} :catch_30

    return v1

    :catch_30
    return v2
.end method
