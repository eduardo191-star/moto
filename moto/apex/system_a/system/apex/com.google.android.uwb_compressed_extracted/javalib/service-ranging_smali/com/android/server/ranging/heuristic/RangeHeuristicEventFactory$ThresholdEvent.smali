.class public Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ThresholdEvent;
.super Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;
.source "RangeHeuristicEventFactory.java"


# direct methods
.method public static synthetic $r8$lambda$FMrsQLbmPfZUPU7KoJJ7pI8CKgM(Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ThresholdEvent;Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;D)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ThresholdEvent;->lambda$new$0(Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;D)V

    return-void
.end method

.method private constructor <init>(Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;Ljava/util/concurrent/Executor;)V
    .registers 4

    const/4 v0, 0x0

    .line 70
    invoke-direct {p0, p2, v0}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;-><init>(Ljava/util/concurrent/Executor;Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory-IA;)V

    .line 71
    invoke-virtual {p1}, Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;->getHeuristic()Lcom/android/server/ranging/heuristic/RangeHeuristic;

    move-result-object p2

    new-instance v0, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ThresholdEvent$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ThresholdEvent$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ThresholdEvent;Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;)V

    invoke-virtual {p2, v0}, Lcom/android/server/ranging/heuristic/RangeHeuristic;->registerListener(Lcom/android/server/ranging/heuristic/RangeHeuristic$Listener;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;Ljava/util/concurrent/Executor;Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory-IA;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ThresholdEvent;-><init>(Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;Ljava/util/concurrent/Executor;)V

    return-void
.end method

.method private synthetic lambda$new$0(Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;D)V
    .registers 4

    .line 72
    invoke-virtual {p1}, Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;->getCondition()Ljava/util/function/DoublePredicate;

    move-result-object p1

    invoke-interface {p1, p2, p3}, Ljava/util/function/DoublePredicate;->test(D)Z

    move-result p1

    if-eqz p1, :cond_d

    invoke-virtual {p0, p0}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;->complete(Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;)V

    :cond_d
    return-void
.end method
