.class public Lcom/android/server/ranging/heuristic/DerivativeEstimator;
.super Lcom/android/server/ranging/heuristic/RangeHeuristic;
.source "DerivativeEstimator.java"


# instance fields
.field private final mAvg:Lcom/android/server/ranging/heuristic/DerivativeEstimator$ExpWeightedMovingAvg;

.field volatile mLastData:Landroid/ranging/RangingData;


# direct methods
.method public constructor <init>(DLjava/util/concurrent/Executor;)V
    .registers 4

    .line 32
    invoke-direct {p0, p3}, Lcom/android/server/ranging/heuristic/RangeHeuristic;-><init>(Ljava/util/concurrent/Executor;)V

    const/4 p3, 0x0

    .line 28
    iput-object p3, p0, Lcom/android/server/ranging/heuristic/DerivativeEstimator;->mLastData:Landroid/ranging/RangingData;

    .line 33
    new-instance p3, Lcom/android/server/ranging/heuristic/DerivativeEstimator$ExpWeightedMovingAvg;

    invoke-direct {p3, p1, p2}, Lcom/android/server/ranging/heuristic/DerivativeEstimator$ExpWeightedMovingAvg;-><init>(D)V

    iput-object p3, p0, Lcom/android/server/ranging/heuristic/DerivativeEstimator;->mAvg:Lcom/android/server/ranging/heuristic/DerivativeEstimator$ExpWeightedMovingAvg;

    return-void
.end method


# virtual methods
.method public onData(Landroid/ranging/RangingData;)V
    .registers 8

    .line 38
    iget-object v0, p0, Lcom/android/server/ranging/heuristic/DerivativeEstimator;->mLastData:Landroid/ranging/RangingData;

    if-eqz v0, :cond_40

    .line 40
    invoke-virtual {p1}, Landroid/ranging/RangingData;->getDistance()Landroid/ranging/RangingMeasurement;

    move-result-object v0

    invoke-virtual {v0}, Landroid/ranging/RangingMeasurement;->getMeasurement()D

    move-result-wide v0

    iget-object v2, p0, Lcom/android/server/ranging/heuristic/DerivativeEstimator;->mLastData:Landroid/ranging/RangingData;

    invoke-virtual {v2}, Landroid/ranging/RangingData;->getDistance()Landroid/ranging/RangingMeasurement;

    move-result-object v2

    invoke-virtual {v2}, Landroid/ranging/RangingMeasurement;->getMeasurement()D

    move-result-wide v2

    sub-double/2addr v0, v2

    .line 41
    invoke-virtual {p1}, Landroid/ranging/RangingData;->getTimestampMillis()J

    move-result-wide v2

    iget-object v4, p0, Lcom/android/server/ranging/heuristic/DerivativeEstimator;->mLastData:Landroid/ranging/RangingData;

    invoke-virtual {v4}, Landroid/ranging/RangingData;->getTimestampMillis()J

    move-result-wide v4

    sub-long/2addr v2, v4

    long-to-double v2, v2

    div-double/2addr v0, v2

    .line 42
    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v2

    if-nez v2, :cond_40

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v2

    const-wide v4, 0x3f1a36e2eb1c432dL    # 1.0E-4

    cmpl-double v2, v2, v4

    if-ltz v2, :cond_40

    .line 43
    iget-object v2, p0, Lcom/android/server/ranging/heuristic/DerivativeEstimator;->mAvg:Lcom/android/server/ranging/heuristic/DerivativeEstimator$ExpWeightedMovingAvg;

    invoke-virtual {v2, v0, v1}, Lcom/android/server/ranging/heuristic/DerivativeEstimator$ExpWeightedMovingAvg;->next(D)D

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/android/server/ranging/heuristic/RangeHeuristic;->onHeuristicUpdated(D)V

    .line 46
    :cond_40
    iput-object p1, p0, Lcom/android/server/ranging/heuristic/DerivativeEstimator;->mLastData:Landroid/ranging/RangingData;

    return-void
.end method
