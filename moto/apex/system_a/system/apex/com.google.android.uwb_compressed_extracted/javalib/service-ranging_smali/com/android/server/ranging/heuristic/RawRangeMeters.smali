.class public Lcom/android/server/ranging/heuristic/RawRangeMeters;
.super Lcom/android/server/ranging/heuristic/RangeHeuristic;
.source "RawRangeMeters.java"


# direct methods
.method public constructor <init>(Ljava/util/concurrent/Executor;)V
    .registers 2

    .line 29
    invoke-direct {p0, p1}, Lcom/android/server/ranging/heuristic/RangeHeuristic;-><init>(Ljava/util/concurrent/Executor;)V

    return-void
.end method


# virtual methods
.method public onData(Landroid/ranging/RangingData;)V
    .registers 4

    .line 34
    invoke-virtual {p1}, Landroid/ranging/RangingData;->getDistance()Landroid/ranging/RangingMeasurement;

    move-result-object p1

    invoke-virtual {p1}, Landroid/ranging/RangingMeasurement;->getMeasurement()D

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/android/server/ranging/heuristic/RangeHeuristic;->onHeuristicUpdated(D)V

    return-void
.end method
