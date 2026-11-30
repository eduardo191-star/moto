.class public final synthetic Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RaceEvent$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RaceEvent;

.field public final synthetic f$1:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RaceEvent;Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RaceEvent$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RaceEvent;

    iput-object p2, p0, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RaceEvent$$ExternalSyntheticLambda1;->f$1:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RaceEvent$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RaceEvent;

    iget-object p0, p0, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RaceEvent$$ExternalSyntheticLambda1;->f$1:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    check-cast p1, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    invoke-static {v0, p0, p1}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RaceEvent;->$r8$lambda$QBOrqffpEBtp1Kp2gcsVwDFZfgg(Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RaceEvent;Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;)V

    return-void
.end method
