.class final Lcom/android/server/wifi/ScoreCardBasedScorer;
.super Ljava/lang/Object;
.source "ScoreCardBasedScorer.java"

# interfaces
.implements Lcom/android/server/wifi/WifiCandidates$CandidateScorer;


# instance fields
.field private final mScoringParams:Lcom/android/server/wifi/ScoringParams;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/ScoringParams;)V
    .registers 2

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 75
    iput-object p1, p0, Lcom/android/server/wifi/ScoreCardBasedScorer;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    return-void
.end method

.method private estimatedCutoff(Lcom/android/server/wifi/WifiCandidates$Candidate;)I
    .registers 6

    .line 119
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->SIGNAL_POLL:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    invoke-interface {p1, p0}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getEventStatistics(Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;)Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;

    move-result-object p0

    if-nez p0, :cond_9

    goto :goto_5e

    .line 121
    :cond_9
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->hasRssi()Z

    move-result p1

    if-nez p1, :cond_10

    goto :goto_5e

    .line 122
    :cond_10
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->getRssi()Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->getCount()J

    move-result-wide v0

    const-wide/16 v2, 0x1e

    cmp-long p1, v0, v2

    if-lez p1, :cond_5e

    .line 123
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->getRssi()Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->getSum()D

    move-result-wide v0

    invoke-virtual {p0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->getRssi()Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->getCount()J

    move-result-wide v2

    long-to-double v2, v2

    div-double/2addr v0, v2

    .line 124
    invoke-virtual {p0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->getRssi()Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->getSumOfSquares()D

    move-result-wide v2

    invoke-virtual {p0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->getRssi()Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->getCount()J

    move-result-wide p0

    long-to-double p0, p0

    div-double/2addr v2, p0

    mul-double p0, v0, v0

    sub-double/2addr v2, p0

    .line 126
    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p0

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    mul-double/2addr p0, v2

    sub-double/2addr v0, p0

    const-wide p0, -0x3fa9800000000000L    # -90.0

    .line 128
    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->max(DD)D

    move-result-wide p0

    const-wide/high16 v0, -0x3fac000000000000L    # -80.0

    invoke-static {p0, p1, v0, v1}, Ljava/lang/Math;->min(DD)D

    move-result-wide p0

    double-to-int p0, p0

    return p0

    :cond_5e
    :goto_5e
    const/16 p0, -0x55

    return p0
.end method

.method private scoreCandidate(Lcom/android/server/wifi/WifiCandidates$Candidate;)Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;
    .registers 10

    .line 87
    iget-object v0, p0, Lcom/android/server/wifi/ScoreCardBasedScorer;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    invoke-interface {p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getFrequency()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ScoringParams;->getGoodRssi(I)I

    move-result v0

    .line 88
    invoke-interface {p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getScanRssi()I

    move-result v1

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 89
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ScoreCardBasedScorer;->estimatedCutoff(Lcom/android/server/wifi/WifiCandidates$Candidate;)I

    move-result p0

    sub-int/2addr v0, p0

    mul-int/lit8 v0, v0, 0x4

    .line 92
    invoke-interface {p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getFrequency()I

    move-result p0

    invoke-static {p0}, Landroid/net/wifi/ScanResult;->is6GHz(I)Z

    move-result p0

    if-eqz p0, :cond_26

    :goto_23
    add-int/lit8 v0, v0, 0x28

    goto :goto_31

    .line 94
    :cond_26
    invoke-interface {p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getFrequency()I

    move-result p0

    invoke-static {p0}, Landroid/net/wifi/ScanResult;->is5GHz(I)Z

    move-result p0

    if-eqz p0, :cond_31

    goto :goto_23

    .line 97
    :cond_31
    :goto_31
    invoke-interface {p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getLastSelectionWeight()D

    move-result-wide v1

    const-wide/high16 v3, 0x407e000000000000L    # 480.0

    mul-double/2addr v1, v3

    double-to-int p0, v1

    add-int/2addr v0, p0

    .line 99
    invoke-interface {p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->isCurrentNetwork()Z

    move-result p0

    if-eqz p0, :cond_42

    add-int/lit8 v0, v0, 0x28

    .line 103
    :cond_42
    invoke-interface {p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->isOpenNetwork()Z

    move-result p0

    if-nez p0, :cond_4a

    add-int/lit8 v0, v0, 0x50

    .line 109
    :cond_4a
    invoke-interface {p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getNominatorId()I

    move-result p0

    mul-int/lit16 p0, p0, 0x3e8

    sub-int/2addr v0, p0

    .line 111
    new-instance v1, Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;

    int-to-double v2, v0

    const-wide/high16 v4, 0x4024000000000000L    # 10.0

    const/4 v6, 0x1

    move-object v7, p1

    invoke-direct/range {v1 .. v7}, Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;-><init>(DDZLcom/android/server/wifi/WifiCandidates$Candidate;)V

    return-object v1
.end method


# virtual methods
.method public getIdentifier()Ljava/lang/String;
    .registers 1

    .line 80
    const-string p0, "ScoreCardBasedScorer"

    return-object p0
.end method

.method public scoreCandidates(Ljava/util/Collection;)Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;
    .registers 8

    .line 135
    sget-object v0, Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;->NONE:Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;

    .line 136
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

    .line 137
    invoke-direct {p0, v1}, Lcom/android/server/wifi/ScoreCardBasedScorer;->scoreCandidate(Lcom/android/server/wifi/WifiCandidates$Candidate;)Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;

    move-result-object v1

    .line 138
    iget-wide v2, v1, Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;->value:D

    iget-wide v4, v0, Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;->value:D

    cmpl-double v2, v2, v4

    if-lez v2, :cond_6

    move-object v0, v1

    goto :goto_6

    :cond_20
    return-object v0
.end method
