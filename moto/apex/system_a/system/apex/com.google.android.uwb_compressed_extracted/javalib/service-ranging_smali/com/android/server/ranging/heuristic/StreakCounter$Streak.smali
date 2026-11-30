.class public Lcom/android/server/ranging/heuristic/StreakCounter$Streak;
.super Lcom/android/server/ranging/heuristic/RangeHeuristic;
.source "StreakCounter.java"


# instance fields
.field private final mHeuristic:Lcom/android/server/ranging/heuristic/RangeHeuristic;

.field private final mStreak:Lcom/android/x/ranging/com/google/common/util/concurrent/AtomicDouble;


# direct methods
.method public static synthetic $r8$lambda$4LtmYOdIsZp5DVW-ikKEtwc-J5M(D)D
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/ranging/heuristic/StreakCounter$Streak;->failure(D)D

    move-result-wide p0

    return-wide p0
.end method

.method public static synthetic $r8$lambda$5BxmmP8VxreR2sbzkxj_86I5jik(D)D
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/ranging/heuristic/StreakCounter$Streak;->success(D)D

    move-result-wide p0

    return-wide p0
.end method

.method public static synthetic $r8$lambda$f_5CeOq7xAiLp9UMKwjnOMoQ1Zo(Lcom/android/server/ranging/heuristic/StreakCounter$Streak;Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;D)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/ranging/heuristic/StreakCounter$Streak;->lambda$new$0(Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;D)V

    return-void
.end method

.method public static synthetic $r8$lambda$k0nxf4zem5m2L1-MLPe1CrYpmvI(Lcom/android/server/ranging/heuristic/StreakCounter$Streak;D)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/ranging/heuristic/StreakCounter$Streak;->lambda$new$1(D)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mnextStreak(Lcom/android/server/ranging/heuristic/StreakCounter$Streak;Ljava/util/function/DoubleUnaryOperator;)D
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/heuristic/StreakCounter$Streak;->nextStreak(Ljava/util/function/DoubleUnaryOperator;)D

    move-result-wide p0

    return-wide p0
.end method

.method static bridge synthetic -$$Nest$smfailure(D)D
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/ranging/heuristic/StreakCounter$Streak;->failure(D)D

    move-result-wide p0

    return-wide p0
.end method

.method private constructor <init>(Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;Ljava/util/concurrent/Executor;)V
    .registers 5

    .line 57
    invoke-direct {p0, p2}, Lcom/android/server/ranging/heuristic/RangeHeuristic;-><init>(Ljava/util/concurrent/Executor;)V

    .line 54
    new-instance p2, Lcom/android/x/ranging/com/google/common/util/concurrent/AtomicDouble;

    const-wide/16 v0, 0x0

    invoke-direct {p2, v0, v1}, Lcom/android/x/ranging/com/google/common/util/concurrent/AtomicDouble;-><init>(D)V

    iput-object p2, p0, Lcom/android/server/ranging/heuristic/StreakCounter$Streak;->mStreak:Lcom/android/x/ranging/com/google/common/util/concurrent/AtomicDouble;

    .line 58
    invoke-virtual {p1}, Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;->getHeuristic()Lcom/android/server/ranging/heuristic/RangeHeuristic;

    move-result-object p2

    iput-object p2, p0, Lcom/android/server/ranging/heuristic/StreakCounter$Streak;->mHeuristic:Lcom/android/server/ranging/heuristic/RangeHeuristic;

    .line 60
    new-instance v0, Lcom/android/server/ranging/heuristic/StreakCounter$Streak$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1}, Lcom/android/server/ranging/heuristic/StreakCounter$Streak$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/ranging/heuristic/StreakCounter$Streak;Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;)V

    invoke-virtual {p2, v0}, Lcom/android/server/ranging/heuristic/RangeHeuristic;->registerListener(Lcom/android/server/ranging/heuristic/RangeHeuristic$Listener;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;Ljava/util/concurrent/Executor;Lcom/android/server/ranging/heuristic/StreakCounter-IA;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/ranging/heuristic/StreakCounter$Streak;-><init>(Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;Ljava/util/concurrent/Executor;)V

    return-void
.end method

.method private constructor <init>(Lcom/android/server/ranging/heuristic/RangeHeuristic;Ljava/util/concurrent/Executor;)V
    .registers 5

    .line 70
    invoke-direct {p0, p2}, Lcom/android/server/ranging/heuristic/RangeHeuristic;-><init>(Ljava/util/concurrent/Executor;)V

    .line 54
    new-instance p2, Lcom/android/x/ranging/com/google/common/util/concurrent/AtomicDouble;

    const-wide/16 v0, 0x0

    invoke-direct {p2, v0, v1}, Lcom/android/x/ranging/com/google/common/util/concurrent/AtomicDouble;-><init>(D)V

    iput-object p2, p0, Lcom/android/server/ranging/heuristic/StreakCounter$Streak;->mStreak:Lcom/android/x/ranging/com/google/common/util/concurrent/AtomicDouble;

    .line 71
    iput-object p1, p0, Lcom/android/server/ranging/heuristic/StreakCounter$Streak;->mHeuristic:Lcom/android/server/ranging/heuristic/RangeHeuristic;

    .line 72
    new-instance p2, Lcom/android/server/ranging/heuristic/StreakCounter$Streak$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lcom/android/server/ranging/heuristic/StreakCounter$Streak$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/ranging/heuristic/StreakCounter$Streak;)V

    invoke-virtual {p1, p2}, Lcom/android/server/ranging/heuristic/RangeHeuristic;->registerListener(Lcom/android/server/ranging/heuristic/RangeHeuristic$Listener;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/ranging/heuristic/RangeHeuristic;Ljava/util/concurrent/Executor;Lcom/android/server/ranging/heuristic/StreakCounter-IA;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/ranging/heuristic/StreakCounter$Streak;-><init>(Lcom/android/server/ranging/heuristic/RangeHeuristic;Ljava/util/concurrent/Executor;)V

    return-void
.end method

.method private static failure(D)D
    .registers 4

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    sub-double/2addr p0, v0

    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    .line 100
    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->min(DD)D

    move-result-wide p0

    return-wide p0
.end method

.method private synthetic lambda$new$0(Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;D)V
    .registers 4

    .line 61
    invoke-virtual {p1}, Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;->getCondition()Ljava/util/function/DoublePredicate;

    move-result-object p1

    invoke-interface {p1, p2, p3}, Ljava/util/function/DoublePredicate;->test(D)Z

    move-result p1

    if-eqz p1, :cond_17

    .line 62
    new-instance p1, Lcom/android/server/ranging/heuristic/StreakCounter$Streak$$ExternalSyntheticLambda2;

    invoke-direct {p1}, Lcom/android/server/ranging/heuristic/StreakCounter$Streak$$ExternalSyntheticLambda2;-><init>()V

    invoke-direct {p0, p1}, Lcom/android/server/ranging/heuristic/StreakCounter$Streak;->nextStreak(Ljava/util/function/DoubleUnaryOperator;)D

    move-result-wide p1

    invoke-virtual {p0, p1, p2}, Lcom/android/server/ranging/heuristic/RangeHeuristic;->onHeuristicUpdated(D)V

    return-void

    .line 64
    :cond_17
    new-instance p1, Lcom/android/server/ranging/heuristic/StreakCounter$Streak$$ExternalSyntheticLambda3;

    invoke-direct {p1}, Lcom/android/server/ranging/heuristic/StreakCounter$Streak$$ExternalSyntheticLambda3;-><init>()V

    invoke-direct {p0, p1}, Lcom/android/server/ranging/heuristic/StreakCounter$Streak;->nextStreak(Ljava/util/function/DoubleUnaryOperator;)D

    move-result-wide p1

    invoke-virtual {p0, p1, p2}, Lcom/android/server/ranging/heuristic/RangeHeuristic;->onHeuristicUpdated(D)V

    return-void
.end method

.method private synthetic lambda$new$1(D)V
    .registers 3

    .line 72
    new-instance p1, Lcom/android/server/ranging/heuristic/StreakCounter$Streak$$ExternalSyntheticLambda2;

    invoke-direct {p1}, Lcom/android/server/ranging/heuristic/StreakCounter$Streak$$ExternalSyntheticLambda2;-><init>()V

    invoke-direct {p0, p1}, Lcom/android/server/ranging/heuristic/StreakCounter$Streak;->nextStreak(Ljava/util/function/DoubleUnaryOperator;)D

    move-result-wide p1

    invoke-virtual {p0, p1, p2}, Lcom/android/server/ranging/heuristic/RangeHeuristic;->onHeuristicUpdated(D)V

    return-void
.end method

.method private nextStreak(Ljava/util/function/DoubleUnaryOperator;)D
    .registers 7

    .line 89
    :cond_0
    iget-object v0, p0, Lcom/android/server/ranging/heuristic/StreakCounter$Streak;->mStreak:Lcom/android/x/ranging/com/google/common/util/concurrent/AtomicDouble;

    invoke-virtual {v0}, Lcom/android/x/ranging/com/google/common/util/concurrent/AtomicDouble;->get()D

    move-result-wide v0

    .line 90
    invoke-interface {p1, v0, v1}, Ljava/util/function/DoubleUnaryOperator;->applyAsDouble(D)D

    move-result-wide v2

    .line 91
    iget-object v4, p0, Lcom/android/server/ranging/heuristic/StreakCounter$Streak;->mStreak:Lcom/android/x/ranging/com/google/common/util/concurrent/AtomicDouble;

    invoke-virtual {v4, v0, v1, v2, v3}, Lcom/android/x/ranging/com/google/common/util/concurrent/AtomicDouble;->compareAndSet(DD)Z

    move-result v0

    if-eqz v0, :cond_0

    return-wide v2
.end method

.method private static success(D)D
    .registers 4

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    add-double/2addr p0, v0

    .line 96
    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->max(DD)D

    move-result-wide p0

    return-wide p0
.end method


# virtual methods
.method public onData(Landroid/ranging/RangingData;)V
    .registers 2

    .line 77
    iget-object p0, p0, Lcom/android/server/ranging/heuristic/StreakCounter$Streak;->mHeuristic:Lcom/android/server/ranging/heuristic/RangeHeuristic;

    invoke-virtual {p0, p1}, Lcom/android/server/ranging/heuristic/RangeHeuristic;->onData(Landroid/ranging/RangingData;)V

    return-void
.end method
