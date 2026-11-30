.class Lcom/android/server/ranging/heuristic/DerivativeEstimator$ExpWeightedMovingAvg;
.super Ljava/lang/Object;
.source "DerivativeEstimator.java"


# instance fields
.field private mPrev:D

.field private final mRecencyBias:D


# direct methods
.method constructor <init>(D)V
    .registers 5

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    .line 51
    iput-wide v0, p0, Lcom/android/server/ranging/heuristic/DerivativeEstimator$ExpWeightedMovingAvg;->mPrev:D

    .line 54
    iput-wide p1, p0, Lcom/android/server/ranging/heuristic/DerivativeEstimator$ExpWeightedMovingAvg;->mRecencyBias:D

    return-void
.end method


# virtual methods
.method next(D)D
    .registers 7

    .line 58
    iget-wide v0, p0, Lcom/android/server/ranging/heuristic/DerivativeEstimator$ExpWeightedMovingAvg;->mPrev:D

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 59
    iput-wide p1, p0, Lcom/android/server/ranging/heuristic/DerivativeEstimator$ExpWeightedMovingAvg;->mPrev:D

    goto :goto_17

    .line 61
    :cond_b
    iget-wide v0, p0, Lcom/android/server/ranging/heuristic/DerivativeEstimator$ExpWeightedMovingAvg;->mRecencyBias:D

    mul-double/2addr p1, v0

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v2, v0

    iget-wide v0, p0, Lcom/android/server/ranging/heuristic/DerivativeEstimator$ExpWeightedMovingAvg;->mPrev:D

    mul-double/2addr v2, v0

    add-double/2addr p1, v2

    iput-wide p1, p0, Lcom/android/server/ranging/heuristic/DerivativeEstimator$ExpWeightedMovingAvg;->mPrev:D

    .line 63
    :goto_17
    iget-wide p0, p0, Lcom/android/server/ranging/heuristic/DerivativeEstimator$ExpWeightedMovingAvg;->mPrev:D

    return-wide p0
.end method
