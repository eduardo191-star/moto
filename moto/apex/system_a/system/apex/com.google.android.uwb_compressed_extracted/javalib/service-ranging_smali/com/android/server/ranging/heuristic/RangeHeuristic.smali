.class public abstract Lcom/android/server/ranging/heuristic/RangeHeuristic;
.super Ljava/lang/Object;
.source "RangeHeuristic.java"


# instance fields
.field protected final mExecutor:Ljava/util/concurrent/Executor;

.field protected final mListeners:Ljava/util/concurrent/CopyOnWriteArraySet;


# direct methods
.method public static synthetic $r8$lambda$5aklZWOAQuDOpWoBPsAGVy7ghbQ(Lcom/android/server/ranging/heuristic/RangeHeuristic;DLcom/android/server/ranging/heuristic/RangeHeuristic$Listener;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/ranging/heuristic/RangeHeuristic;->lambda$onHeuristicUpdated$1(DLcom/android/server/ranging/heuristic/RangeHeuristic$Listener;)V

    return-void
.end method

.method public static synthetic $r8$lambda$zhTw9OvN1YV4hWr_R1kqRjeEDPk(Lcom/android/server/ranging/heuristic/RangeHeuristic$Listener;D)V
    .registers 3

    .line 82
    invoke-interface {p0, p1, p2}, Lcom/android/server/ranging/heuristic/RangeHeuristic$Listener;->onHeuristicUpdated(D)V

    return-void
.end method

.method public constructor <init>(Ljava/util/concurrent/Executor;)V
    .registers 3

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lcom/android/server/ranging/heuristic/RangeHeuristic;->mListeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    .line 63
    iput-object p1, p0, Lcom/android/server/ranging/heuristic/RangeHeuristic;->mExecutor:Ljava/util/concurrent/Executor;

    return-void
.end method

.method private synthetic lambda$onHeuristicUpdated$1(DLcom/android/server/ranging/heuristic/RangeHeuristic$Listener;)V
    .registers 5

    .line 82
    iget-object p0, p0, Lcom/android/server/ranging/heuristic/RangeHeuristic;->mExecutor:Ljava/util/concurrent/Executor;

    new-instance v0, Lcom/android/server/ranging/heuristic/RangeHeuristic$$ExternalSyntheticLambda1;

    invoke-direct {v0, p3, p1, p2}, Lcom/android/server/ranging/heuristic/RangeHeuristic$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/ranging/heuristic/RangeHeuristic$Listener;D)V

    invoke-interface {p0, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public abstract onData(Landroid/ranging/RangingData;)V
.end method

.method protected onHeuristicUpdated(D)V
    .registers 5

    .line 82
    iget-object v0, p0, Lcom/android/server/ranging/heuristic/RangeHeuristic;->mListeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    new-instance v1, Lcom/android/server/ranging/heuristic/RangeHeuristic$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/ranging/heuristic/RangeHeuristic$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/ranging/heuristic/RangeHeuristic;D)V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->forEach(Ljava/util/function/Consumer;)V

    return-void
.end method

.method public registerListener(Lcom/android/server/ranging/heuristic/RangeHeuristic$Listener;)V
    .registers 2

    .line 77
    iget-object p0, p0, Lcom/android/server/ranging/heuristic/RangeHeuristic;->mListeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public threshold(Ljava/util/function/DoublePredicate;)Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;
    .registers 3

    .line 72
    new-instance v0, Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;

    invoke-direct {v0, p0, p1}, Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;-><init>(Lcom/android/server/ranging/heuristic/RangeHeuristic;Ljava/util/function/DoublePredicate;)V

    return-object v0
.end method
