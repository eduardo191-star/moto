.class public final synthetic Lcom/android/server/ranging/heuristic/StreakCounter$Streak$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/server/ranging/heuristic/RangeHeuristic$Listener;


# instance fields
.field public final synthetic f$0:Lcom/android/server/ranging/heuristic/StreakCounter$Streak;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/ranging/heuristic/StreakCounter$Streak;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/ranging/heuristic/StreakCounter$Streak$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/ranging/heuristic/StreakCounter$Streak;

    return-void
.end method


# virtual methods
.method public final onHeuristicUpdated(D)V
    .registers 3

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/heuristic/StreakCounter$Streak$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/ranging/heuristic/StreakCounter$Streak;

    invoke-static {p0, p1, p2}, Lcom/android/server/ranging/heuristic/StreakCounter$Streak;->$r8$lambda$k0nxf4zem5m2L1-MLPe1CrYpmvI(Lcom/android/server/ranging/heuristic/StreakCounter$Streak;D)V

    return-void
.end method
