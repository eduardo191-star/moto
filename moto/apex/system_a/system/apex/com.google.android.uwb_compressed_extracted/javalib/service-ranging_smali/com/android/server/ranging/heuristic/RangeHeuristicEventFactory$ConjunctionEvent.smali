.class public Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ConjunctionEvent;
.super Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;
.source "RangeHeuristicEventFactory.java"


# instance fields
.field private final mNumEventsRemaining:Ljava/util/concurrent/atomic/AtomicInteger;


# direct methods
.method static bridge synthetic -$$Nest$fgetmNumEventsRemaining(Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ConjunctionEvent;)Ljava/util/concurrent/atomic/AtomicInteger;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ConjunctionEvent;->mNumEventsRemaining:Ljava/util/concurrent/atomic/AtomicInteger;

    return-object p0
.end method

.method private varargs constructor <init>(Ljava/util/concurrent/Executor;[Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;)V
    .registers 7

    const/4 v0, 0x0

    .line 89
    invoke-direct {p0, p1, v0}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;-><init>(Ljava/util/concurrent/Executor;Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory-IA;)V

    .line 90
    new-instance p1, Ljava/util/concurrent/atomic/AtomicInteger;

    array-length v0, p2

    invoke-direct {p1, v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object p1, p0, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ConjunctionEvent;->mNumEventsRemaining:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 91
    array-length p1, p2

    const/4 v0, 0x0

    :goto_e
    if-ge v0, p1, :cond_25

    aget-object v1, p2, v0

    .line 92
    invoke-virtual {v1}, Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;->getHeuristic()Lcom/android/server/ranging/heuristic/RangeHeuristic;

    move-result-object v2

    new-instance v3, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ConjunctionEvent$Listener;

    invoke-virtual {v1}, Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;->getCondition()Ljava/util/function/DoublePredicate;

    move-result-object v1

    invoke-direct {v3, p0, v1}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ConjunctionEvent$Listener;-><init>(Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ConjunctionEvent;Ljava/util/function/DoublePredicate;)V

    invoke-virtual {v2, v3}, Lcom/android/server/ranging/heuristic/RangeHeuristic;->registerListener(Lcom/android/server/ranging/heuristic/RangeHeuristic$Listener;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_e

    :cond_25
    return-void
.end method

.method synthetic constructor <init>(Ljava/util/concurrent/Executor;[Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory-IA;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ConjunctionEvent;-><init>(Ljava/util/concurrent/Executor;[Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;)V

    return-void
.end method
