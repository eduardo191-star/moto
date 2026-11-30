.class public Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RaceEvent;
.super Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;
.source "RangeHeuristicEventFactory.java"


# instance fields
.field private final mFinishLine:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method public static synthetic $r8$lambda$QBOrqffpEBtp1Kp2gcsVwDFZfgg(Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RaceEvent;Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RaceEvent;->lambda$new$0(Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;)V

    return-void
.end method

.method public static synthetic $r8$lambda$pVtOGECOKbc2cM_ywKZbOOumjv4(Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RaceEvent;Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RaceEvent;->lambda$new$1(Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;)V

    return-void
.end method

.method private constructor <init>(Ljava/util/concurrent/Executor;[Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;)V
    .registers 4

    const/4 v0, 0x0

    .line 127
    invoke-direct {p0, p1, v0}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;-><init>(Ljava/util/concurrent/Executor;Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory-IA;)V

    .line 124
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object p1, p0, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RaceEvent;->mFinishLine:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 128
    invoke-static {p2}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance p2, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RaceEvent$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RaceEvent$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RaceEvent;)V

    invoke-interface {p1, p2}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    return-void
.end method

.method synthetic constructor <init>(Ljava/util/concurrent/Executor;[Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory-IA;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RaceEvent;-><init>(Ljava/util/concurrent/Executor;[Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;)V

    return-void
.end method

.method private synthetic lambda$new$0(Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;)V
    .registers 5

    .line 130
    iget-object p2, p0, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RaceEvent;->mFinishLine:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p2, v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result p2

    if-eqz p2, :cond_d

    invoke-virtual {p0, p1}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;->complete(Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;)V

    :cond_d
    return-void
.end method

.method private synthetic lambda$new$1(Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;)V
    .registers 3

    .line 128
    new-instance v0, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RaceEvent$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RaceEvent$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RaceEvent;Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;)V

    invoke-virtual {p1, v0}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;->onNextOccurrence(Ljava/util/function/Consumer;)V

    return-void
.end method
