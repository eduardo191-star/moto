.class final Lcom/android/server/wifi/BubbleFunScorer;
.super Ljava/lang/Object;
.source "BubbleFunScorer.java"

# interfaces
.implements Lcom/android/server/wifi/WifiCandidates$CandidateScorer;


# static fields
.field private static final RESCALE_FACTOR:D


# instance fields
.field private final mScoringParams:Lcom/android/server/wifi/ScoringParams;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    const-wide/16 v0, 0x0

    .line 115
    invoke-static {v0, v1}, Lcom/android/server/wifi/BubbleFunScorer;->unscaledShapeFunction(D)D

    move-result-wide v0

    const-wide v2, -0x3faac00000000000L    # -85.0

    invoke-static {v2, v3}, Lcom/android/server/wifi/BubbleFunScorer;->unscaledShapeFunction(D)D

    move-result-wide v2

    sub-double/2addr v0, v2

    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    div-double/2addr v2, v0

    sput-wide v2, Lcom/android/server/wifi/BubbleFunScorer;->RESCALE_FACTOR:D

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/ScoringParams;)V
    .registers 2

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    iput-object p1, p0, Lcom/android/server/wifi/BubbleFunScorer;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    return-void
.end method

.method private scoreCandidate(Lcom/android/server/wifi/WifiCandidates$Candidate;)Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;
    .registers 17

    .line 63
    invoke-interface/range {p1 .. p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getScanRssi()I

    move-result v0

    .line 64
    iget-object p0, p0, Lcom/android/server/wifi/BubbleFunScorer;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    invoke-interface/range {p1 .. p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getFrequency()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/android/server/wifi/ScoringParams;->getEntryRssi(I)I

    move-result p0

    int-to-double v0, v0

    .line 66
    invoke-static {v0, v1}, Lcom/android/server/wifi/BubbleFunScorer;->shapeFunction(D)D

    move-result-wide v2

    int-to-double v4, p0

    invoke-static {v4, v5}, Lcom/android/server/wifi/BubbleFunScorer;->shapeFunction(D)D

    move-result-wide v4

    sub-double/2addr v2, v4

    const-wide/16 v4, 0x0

    cmpg-double p0, v2, v4

    if-gez p0, :cond_22

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    mul-double/2addr v2, v4

    :cond_22
    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    add-double v6, v0, v4

    .line 73
    invoke-static {v6, v7}, Lcom/android/server/wifi/BubbleFunScorer;->shapeFunction(D)D

    move-result-wide v6

    sub-double/2addr v0, v4

    .line 74
    invoke-static {v0, v1}, Lcom/android/server/wifi/BubbleFunScorer;->shapeFunction(D)D

    move-result-wide v0

    sub-double/2addr v6, v0

    .line 78
    invoke-interface/range {p1 .. p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getFrequency()I

    move-result p0

    invoke-static {p0}, Landroid/net/wifi/ScanResult;->is24GHz(I)Z

    move-result p0

    if-eqz p0, :cond_3e

    const-wide/high16 v0, 0x3fd0000000000000L    # 0.25

    mul-double/2addr v2, v0

    mul-double/2addr v6, v0

    .line 84
    :cond_3e
    invoke-interface/range {p1 .. p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getLastSelectionWeight()D

    move-result-wide v0

    const-wide v4, 0x406f400000000000L    # 250.0

    mul-double/2addr v0, v4

    add-double/2addr v2, v0

    .line 87
    invoke-interface/range {p1 .. p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->isCurrentNetwork()Z

    move-result p0

    if-eqz p0, :cond_52

    const-wide/high16 v0, 0x4036000000000000L    # 22.0

    add-double/2addr v2, v0

    .line 91
    :cond_52
    invoke-interface/range {p1 .. p1}, Lcom/android/server/wifi/WifiCandidates$Candidate;->isOpenNetwork()Z

    move-result p0

    if-nez p0, :cond_5b

    const-wide/high16 v0, 0x4046000000000000L    # 44.0

    add-double/2addr v2, v0

    :cond_5b
    move-wide v9, v2

    .line 95
    new-instance v8, Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;

    const-wide/high16 v0, 0x4010000000000000L    # 4.0

    mul-double v11, v6, v0

    const/4 v13, 0x1

    move-object/from16 v14, p1

    invoke-direct/range {v8 .. v14}, Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;-><init>(DDZLcom/android/server/wifi/WifiCandidates$Candidate;)V

    return-object v8
.end method

.method private static shapeFunction(D)D
    .registers 4

    .line 117
    invoke-static {p0, p1}, Lcom/android/server/wifi/BubbleFunScorer;->unscaledShapeFunction(D)D

    move-result-wide p0

    sget-wide v0, Lcom/android/server/wifi/BubbleFunScorer;->RESCALE_FACTOR:D

    mul-double/2addr p0, v0

    return-wide p0
.end method

.method private static unscaledShapeFunction(D)D
    .registers 4

    neg-double p0, p0

    const-wide v0, 0x3fb999999999999aL    # 0.1

    mul-double/2addr p0, v0

    .line 110
    invoke-static {p0, p1}, Ljava/lang/Math;->exp(D)D

    move-result-wide p0

    neg-double p0, p0

    return-wide p0
.end method


# virtual methods
.method public getIdentifier()Ljava/lang/String;
    .registers 1

    .line 54
    const-string p0, "BubbleFunScorer_v2"

    return-object p0
.end method

.method public scoreCandidates(Ljava/util/Collection;)Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;
    .registers 8

    .line 122
    sget-object v0, Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;->NONE:Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;

    .line 123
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

    .line 124
    invoke-direct {p0, v1}, Lcom/android/server/wifi/BubbleFunScorer;->scoreCandidate(Lcom/android/server/wifi/WifiCandidates$Candidate;)Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;

    move-result-object v1

    .line 125
    iget-wide v2, v1, Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;->value:D

    iget-wide v4, v0, Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;->value:D

    cmpl-double v2, v2, v4

    if-lez v2, :cond_6

    move-object v0, v1

    goto :goto_6

    :cond_20
    return-object v0
.end method
