.class public Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;
.super Ljava/lang/Object;
.source "WifiCandidates.java"


# static fields
.field public static final NONE:Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;


# instance fields
.field public final candidateKey:Lcom/android/server/wifi/WifiCandidates$Key;

.field public final err:D

.field public final userConnectChoiceOverride:Z

.field public final value:D


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 543
    new-instance v0, Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-wide/high16 v1, -0x10000000000000L    # Double.NEGATIVE_INFINITY

    const-wide/high16 v3, 0x7ff0000000000000L    # Double.POSITIVE_INFINITY

    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;-><init>(DDZLcom/android/server/wifi/WifiCandidates$Candidate;)V

    sput-object v0, Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;->NONE:Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;

    return-void
.end method

.method public constructor <init>(DDZLcom/android/server/wifi/WifiCandidates$Candidate;)V
    .registers 7

    .line 534
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 535
    iput-wide p1, p0, Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;->value:D

    .line 536
    iput-wide p3, p0, Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;->err:D

    if-nez p6, :cond_b

    const/4 p1, 0x0

    goto :goto_f

    .line 537
    :cond_b
    invoke-interface {p6}, Lcom/android/server/wifi/WifiCandidates$Candidate;->getKey()Lcom/android/server/wifi/WifiCandidates$Key;

    move-result-object p1

    :goto_f
    iput-object p1, p0, Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;->candidateKey:Lcom/android/server/wifi/WifiCandidates$Key;

    .line 538
    iput-boolean p5, p0, Lcom/android/server/wifi/WifiCandidates$ScoredCandidate;->userConnectChoiceOverride:Z

    return-void
.end method
