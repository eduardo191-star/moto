.class Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ConjunctionEvent$Listener;
.super Ljava/lang/Object;
.source "RangeHeuristicEventFactory.java"

# interfaces
.implements Lcom/android/server/ranging/heuristic/RangeHeuristic$Listener;


# instance fields
.field private final mCondition:Ljava/util/function/DoublePredicate;

.field private final mIsCondition:Ljava/util/concurrent/atomic/AtomicBoolean;

.field final synthetic this$0:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ConjunctionEvent;


# direct methods
.method constructor <init>(Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ConjunctionEvent;Ljava/util/function/DoublePredicate;)V
    .registers 4

    .line 100
    iput-object p1, p0, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ConjunctionEvent$Listener;->this$0:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ConjunctionEvent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 97
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p1, p0, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ConjunctionEvent$Listener;->mIsCondition:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 101
    iput-object p2, p0, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ConjunctionEvent$Listener;->mCondition:Ljava/util/function/DoublePredicate;

    return-void
.end method


# virtual methods
.method public onHeuristicUpdated(D)V
    .registers 5

    .line 106
    iget-object v0, p0, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ConjunctionEvent$Listener;->mCondition:Ljava/util/function/DoublePredicate;

    invoke-interface {v0, p1, p2}, Ljava/util/function/DoublePredicate;->test(D)Z

    move-result p1

    .line 112
    iget-object p2, p0, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ConjunctionEvent$Listener;->mIsCondition:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_24

    .line 107
    invoke-virtual {p2, v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result p1

    if-eqz p1, :cond_33

    iget-object p1, p0, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ConjunctionEvent$Listener;->this$0:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ConjunctionEvent;

    invoke-static {p1}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ConjunctionEvent;->-$$Nest$fgetmNumEventsRemaining(Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ConjunctionEvent;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object p1

    .line 108
    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    move-result p1

    if-nez p1, :cond_33

    .line 110
    iget-object p0, p0, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ConjunctionEvent$Listener;->this$0:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ConjunctionEvent;

    invoke-virtual {p0, p0}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;->complete(Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;)V

    return-void

    .line 112
    :cond_24
    invoke-virtual {p2, v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result p1

    if-eqz p1, :cond_33

    .line 113
    iget-object p0, p0, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ConjunctionEvent$Listener;->this$0:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ConjunctionEvent;

    invoke-static {p0}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ConjunctionEvent;->-$$Nest$fgetmNumEventsRemaining(Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ConjunctionEvent;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    :cond_33
    return-void
.end method
