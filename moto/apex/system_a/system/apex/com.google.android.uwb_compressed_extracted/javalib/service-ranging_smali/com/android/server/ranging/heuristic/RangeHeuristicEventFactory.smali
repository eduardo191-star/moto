.class public Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory;
.super Ljava/lang/Object;
.source "RangeHeuristicEventFactory.java"


# instance fields
.field private final mExecutor:Ljava/util/concurrent/Executor;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Ljava/util/concurrent/Executor;)V
    .registers 2

    .line 137
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 138
    iput-object p1, p0, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory;->mExecutor:Ljava/util/concurrent/Executor;

    return-void
.end method


# virtual methods
.method public when(Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;)Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ThresholdEvent;
    .registers 4

    .line 146
    new-instance v0, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ThresholdEvent;

    iget-object p0, p0, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory;->mExecutor:Ljava/util/concurrent/Executor;

    const/4 v1, 0x0

    invoke-direct {v0, p1, p0, v1}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ThresholdEvent;-><init>(Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;Ljava/util/concurrent/Executor;Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory-IA;)V

    return-object v0
.end method

.method public varargs whenAll(Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;[Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;)Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ConjunctionEvent;
    .registers 5

    .line 156
    new-instance v0, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ConjunctionEvent;

    iget-object p0, p0, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory;->mExecutor:Ljava/util/concurrent/Executor;

    .line 157
    invoke-static {p2, p3}, Lcom/android/x/ranging/com/google/common/collect/ObjectArrays;->concat(Ljava/lang/Object;[Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;

    invoke-static {p1, p2}, Lcom/android/x/ranging/com/google/common/collect/ObjectArrays;->concat(Ljava/lang/Object;[Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;

    const/4 p2, 0x0

    invoke-direct {v0, p0, p1, p2}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ConjunctionEvent;-><init>(Ljava/util/concurrent/Executor;[Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory-IA;)V

    return-object v0
.end method

.method public varargs whenAny(Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;[Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;)Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RaceEvent;
    .registers 5

    .line 168
    new-instance v0, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RaceEvent;

    iget-object p0, p0, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory;->mExecutor:Ljava/util/concurrent/Executor;

    .line 169
    invoke-static {p2, p3}, Lcom/android/x/ranging/com/google/common/collect/ObjectArrays;->concat(Ljava/lang/Object;[Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    invoke-static {p1, p2}, Lcom/android/x/ranging/com/google/common/collect/ObjectArrays;->concat(Ljava/lang/Object;[Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    const/4 p2, 0x0

    invoke-direct {v0, p0, p1, p2}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RaceEvent;-><init>(Ljava/util/concurrent/Executor;[Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory-IA;)V

    return-object v0
.end method
