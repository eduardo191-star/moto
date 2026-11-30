.class final Lcom/android/server/wifi/CompatibilityScorer;
.super Ljava/lang/Object;
.source "CompatibilityScorer.java"

# interfaces
.implements Lcom/android/server/wifi/WifiCandidates$CandidateScorer;


# instance fields
.field private final mScoringParams:Lcom/android/server/wifi/ScoringParams;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/ScoringParams;)V
    .registers 2

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    iput-object p1, p0, Lcom/android/server/wifi/CompatibilityScorer;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    return-void
.end method

.method private scoreCandidate(Lcom/android/server/wifi/WifiCandidates$Candidate;)Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;
    .registers 11

    .line 79
    iget-object p0, p0, Lcom/android/server/wifi/CompatibilityScorer;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    invoke-interface {p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getFrequency()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/ScoringParams;->getGoodRssi(I)I

    move-result p0

    .line 80
    invoke-interface {p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getScanRssi()I

    move-result v0

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    add-int/lit8 p0, p0, 0x55

    mul-int/lit8 p0, p0, 0x4

    .line 83
    invoke-interface {p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getFrequency()I

    move-result v0

    invoke-static {v0}, Landroid/net/wifi/ScanResult;->is6GHz(I)Z

    move-result v0

    if-eqz v0, :cond_23

    :goto_20
    add-int/lit8 p0, p0, 0x28

    goto :goto_2e

    .line 85
    :cond_23
    invoke-interface {p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getFrequency()I

    move-result v0

    invoke-static {v0}, Landroid/net/wifi/ScanResult;->is5GHz(I)Z

    move-result v0

    if-eqz v0, :cond_2e

    goto :goto_20

    .line 88
    :cond_2e
    :goto_2e
    invoke-interface {p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getLastSelectionWeight()D

    move-result-wide v0

    const-wide/high16 v2, 0x407e000000000000L    # 480.0

    mul-double/2addr v0, v2

    double-to-int v0, v0

    add-int/2addr p0, v0

    .line 90
    invoke-interface {p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->isCurrentNetwork()Z

    move-result v0

    if-eqz v0, :cond_3f

    add-int/lit8 p0, p0, 0x28

    .line 95
    :cond_3f
    invoke-interface {p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->isOpenNetwork()Z

    move-result v0

    if-nez v0, :cond_47

    add-int/lit8 p0, p0, 0x50

    .line 101
    :cond_47
    invoke-interface {p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getNominatorId()I

    move-result v0

    mul-int/lit16 v0, v0, 0x3e8

    sub-int/2addr p0, v0

    .line 105
    invoke-interface {p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getScanRssi()I

    move-result v0

    int-to-double v0, v0

    const-wide v2, 0x408f400000000000L    # 1000.0

    div-double/2addr v0, v2

    .line 106
    new-instance v2, Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;

    int-to-double v3, p0

    add-double/2addr v3, v0

    const-wide/high16 v5, 0x4024000000000000L    # 10.0

    const/4 v7, 0x1

    move-object v8, p1

    invoke-direct/range {v2 .. v8}, Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;-><init>(DDZLcom/android/server/wifi/WifiCandidates$Candidate;)V

    return-object v2
.end method


# virtual methods
.method public getIdentifier()Ljava/lang/String;
    .registers 1

    .line 72
    const-string p0, "CompatibilityScorer"

    return-object p0
.end method

.method public scoreCandidates(Ljava/util/Collection;)Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;
    .registers 8

    .line 112
    sget-object v0, Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;->NONE:Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;

    .line 113
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_6
    :goto_6
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_20

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/WifiCandidates$Candidate;

    .line 114
    invoke-direct {p0, v1}, Lcom/android/server/wifi/CompatibilityScorer;->scoreCandidate(Lcom/android/server/wifi/WifiCandidates$Candidate;)Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;

    move-result-object v1

    .line 115
    iget-wide v2, v1, Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;->value:D

    iget-wide v4, v0, Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;->value:D

    cmpl-double v2, v2, v4

    if-lez v2, :cond_6

    move-object v0, v1

    goto :goto_6

    :cond_20
    return-object v0
.end method
