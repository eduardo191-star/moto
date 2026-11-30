.class public final synthetic Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ThresholdEvent$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/server/ranging/heuristic/RangeHeuristic$Listener;


# instance fields
.field public final synthetic f$0:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ThresholdEvent;

.field public final synthetic f$1:Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ThresholdEvent;Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ThresholdEvent$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ThresholdEvent;

    iput-object p2, p0, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ThresholdEvent$$ExternalSyntheticLambda0;->f$1:Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;

    return-void
.end method


# virtual methods
.method public final onHeuristicUpdated(D)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ThresholdEvent$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ThresholdEvent;

    iget-object p0, p0, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ThresholdEvent$$ExternalSyntheticLambda0;->f$1:Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;

    invoke-static {v0, p0, p1, p2}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ThresholdEvent;->$r8$lambda$FMrsQLbmPfZUPU7KoJJ7pI8CKgM(Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$ThresholdEvent;Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;D)V

    return-void
.end method
