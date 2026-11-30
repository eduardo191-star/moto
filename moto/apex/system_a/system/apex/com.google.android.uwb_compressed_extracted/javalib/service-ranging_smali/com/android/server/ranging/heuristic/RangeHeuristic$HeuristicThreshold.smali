.class public Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;
.super Ljava/lang/Object;
.source "RangeHeuristic.java"


# instance fields
.field public final mCondition:Ljava/util/function/DoublePredicate;

.field public final mHeuristic:Lcom/android/server/ranging/heuristic/RangeHeuristic;


# direct methods
.method protected constructor <init>(Lcom/android/server/ranging/heuristic/RangeHeuristic;Ljava/util/function/DoublePredicate;)V
    .registers 3

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    iput-object p1, p0, Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;->mHeuristic:Lcom/android/server/ranging/heuristic/RangeHeuristic;

    .line 46
    iput-object p2, p0, Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;->mCondition:Ljava/util/function/DoublePredicate;

    return-void
.end method


# virtual methods
.method public getCondition()Ljava/util/function/DoublePredicate;
    .registers 1

    .line 54
    iget-object p0, p0, Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;->mCondition:Ljava/util/function/DoublePredicate;

    return-object p0
.end method

.method public getHeuristic()Lcom/android/server/ranging/heuristic/RangeHeuristic;
    .registers 1

    .line 50
    iget-object p0, p0, Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;->mHeuristic:Lcom/android/server/ranging/heuristic/RangeHeuristic;

    return-object p0
.end method
