.class public Lcom/android/server/ranging/heuristic/StreakCounter;
.super Ljava/lang/Object;
.source "StreakCounter.java"


# instance fields
.field private final mAlarmManager:Landroid/app/AlarmManager;

.field private final mConfig:Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;

.field private final mExecutor:Ljava/util/concurrent/Executor;

.field private final mFailureTimeoutMs:J

.field private final mInjector:Lcom/android/server/ranging/RangingInjector;

.field private final mIsListeningForFailure:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final mStreaks:Ljava/util/concurrent/CopyOnWriteArrayList;


# direct methods
.method public static synthetic $r8$lambda$1dgI0IBAjcArqp3dKvnGwLVphwA(Landroid/ranging/RangingData;Lcom/android/server/ranging/heuristic/StreakCounter$Streak;)V
    .registers 2

    .line 154
    invoke-virtual {p1, p0}, Lcom/android/server/ranging/heuristic/StreakCounter$Streak;->onData(Landroid/ranging/RangingData;)V

    return-void
.end method

.method public static synthetic $r8$lambda$4LtmYOdIsZp5DVW-ikKEtwc-J5M(D)D
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/ranging/heuristic/StreakCounter$Streak;->-$$Nest$smfailure(D)D

    move-result-wide p0

    return-wide p0
.end method

.method public static synthetic $r8$lambda$hOle5RDGUtonf3yXrj5ZszJAaNM(Lcom/android/server/ranging/heuristic/StreakCounter;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/ranging/heuristic/StreakCounter;->handleFailure()V

    return-void
.end method

.method public static synthetic $r8$lambda$xXTKRsAcYsFleFatuKMify4HWl4(Lcom/android/server/ranging/heuristic/StreakCounter$Streak;)V
    .registers 3

    .line 174
    new-instance v0, Lcom/android/server/ranging/heuristic/StreakCounter$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/server/ranging/heuristic/StreakCounter$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p0, v0}, Lcom/android/server/ranging/heuristic/StreakCounter$Streak;->-$$Nest$mnextStreak(Lcom/android/server/ranging/heuristic/StreakCounter$Streak;Ljava/util/function/DoubleUnaryOperator;)D

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/android/server/ranging/heuristic/RangeHeuristic;->onHeuristicUpdated(D)V

    return-void
.end method

.method public constructor <init>(Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;Ljava/util/concurrent/Executor;Lcom/android/server/ranging/RangingInjector;)V
    .registers 6

    .line 112
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 106
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/android/server/ranging/heuristic/StreakCounter;->mIsListeningForFailure:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 113
    invoke-interface {p1}, Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;->getRangingInterval()Ljava/time/Duration;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/Duration;->toMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/ranging/heuristic/StreakCounter;->mFailureTimeoutMs:J

    .line 114
    iput-object p1, p0, Lcom/android/server/ranging/heuristic/StreakCounter;->mConfig:Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;

    .line 115
    invoke-virtual {p3}, Lcom/android/server/ranging/RangingInjector;->getContext()Landroid/content/Context;

    move-result-object p1

    const-class v0, Landroid/app/AlarmManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/AlarmManager;

    iput-object p1, p0, Lcom/android/server/ranging/heuristic/StreakCounter;->mAlarmManager:Landroid/app/AlarmManager;

    .line 116
    iput-object p2, p0, Lcom/android/server/ranging/heuristic/StreakCounter;->mExecutor:Ljava/util/concurrent/Executor;

    .line 117
    iput-object p3, p0, Lcom/android/server/ranging/heuristic/StreakCounter;->mInjector:Lcom/android/server/ranging/RangingInjector;

    .line 118
    new-instance p1, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {p1}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object p1, p0, Lcom/android/server/ranging/heuristic/StreakCounter;->mStreaks:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-void
.end method

.method private handleFailure()V
    .registers 2

    .line 173
    iget-object p0, p0, Lcom/android/server/ranging/heuristic/StreakCounter;->mStreaks:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v0, Lcom/android/server/ranging/heuristic/StreakCounter$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lcom/android/server/ranging/heuristic/StreakCounter$$ExternalSyntheticLambda3;-><init>()V

    invoke-virtual {p0, v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->forEach(Ljava/util/function/Consumer;)V

    return-void
.end method

.method private startFailureListener()V
    .registers 9

    .line 165
    iget-object v0, p0, Lcom/android/server/ranging/heuristic/StreakCounter;->mIsListeningForFailure:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_24

    .line 166
    iget-object v1, p0, Lcom/android/server/ranging/heuristic/StreakCounter;->mAlarmManager:Landroid/app/AlarmManager;

    .line 167
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/android/server/ranging/heuristic/StreakCounter;->mFailureTimeoutMs:J

    add-long v3, v2, v4

    new-instance v6, Lcom/android/server/ranging/heuristic/StreakCounter$$ExternalSyntheticLambda2;

    invoke-direct {v6, p0}, Lcom/android/server/ranging/heuristic/StreakCounter$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/ranging/heuristic/StreakCounter;)V

    iget-object p0, p0, Lcom/android/server/ranging/heuristic/StreakCounter;->mInjector:Lcom/android/server/ranging/RangingInjector;

    .line 168
    invoke-virtual {p0}, Lcom/android/server/ranging/RangingInjector;->getAlarmHandler()Landroid/os/Handler;

    move-result-object v7

    const/4 v2, 0x2

    const/4 v5, 0x0

    .line 166
    invoke-virtual/range {v1 .. v7}, Landroid/app/AlarmManager;->setExact(IJLjava/lang/String;Landroid/app/AlarmManager$OnAlarmListener;Landroid/os/Handler;)V

    :cond_24
    return-void
.end method

.method private stopFailureListener()V
    .registers 4

    .line 159
    iget-object v0, p0, Lcom/android/server/ranging/heuristic/StreakCounter;->mIsListeningForFailure:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 160
    iget-object v0, p0, Lcom/android/server/ranging/heuristic/StreakCounter;->mAlarmManager:Landroid/app/AlarmManager;

    new-instance v1, Lcom/android/server/ranging/heuristic/StreakCounter$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/android/server/ranging/heuristic/StreakCounter$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/ranging/heuristic/StreakCounter;)V

    invoke-virtual {v0, v1}, Landroid/app/AlarmManager;->cancel(Landroid/app/AlarmManager$OnAlarmListener;)V

    :cond_14
    return-void
.end method


# virtual methods
.method public count()Lcom/android/server/ranging/heuristic/StreakCounter$Streak;
    .registers 5

    .line 123
    new-instance v0, Lcom/android/server/ranging/heuristic/StreakCounter$Streak;

    new-instance v1, Lcom/android/server/ranging/heuristic/RawRangeMeters;

    iget-object v2, p0, Lcom/android/server/ranging/heuristic/StreakCounter;->mExecutor:Ljava/util/concurrent/Executor;

    invoke-direct {v1, v2}, Lcom/android/server/ranging/heuristic/RawRangeMeters;-><init>(Ljava/util/concurrent/Executor;)V

    iget-object v2, p0, Lcom/android/server/ranging/heuristic/StreakCounter;->mExecutor:Ljava/util/concurrent/Executor;

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, Lcom/android/server/ranging/heuristic/StreakCounter$Streak;-><init>(Lcom/android/server/ranging/heuristic/RangeHeuristic;Ljava/util/concurrent/Executor;Lcom/android/server/ranging/heuristic/StreakCounter-IA;)V

    .line 124
    iget-object p0, p0, Lcom/android/server/ranging/heuristic/StreakCounter;->mStreaks:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0, v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public count(Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;)Lcom/android/server/ranging/heuristic/StreakCounter$Streak;
    .registers 5

    .line 144
    new-instance v0, Lcom/android/server/ranging/heuristic/StreakCounter$Streak;

    iget-object v1, p0, Lcom/android/server/ranging/heuristic/StreakCounter;->mExecutor:Ljava/util/concurrent/Executor;

    const/4 v2, 0x0

    invoke-direct {v0, p1, v1, v2}, Lcom/android/server/ranging/heuristic/StreakCounter$Streak;-><init>(Lcom/android/server/ranging/heuristic/RangeHeuristic$HeuristicThreshold;Ljava/util/concurrent/Executor;Lcom/android/server/ranging/heuristic/StreakCounter-IA;)V

    .line 145
    iget-object p0, p0, Lcom/android/server/ranging/heuristic/StreakCounter;->mStreaks:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0, v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public count(Lcom/android/server/ranging/heuristic/RangeHeuristic;)Lcom/android/server/ranging/heuristic/StreakCounter$Streak;
    .registers 5

    .line 134
    new-instance v0, Lcom/android/server/ranging/heuristic/StreakCounter$Streak;

    iget-object v1, p0, Lcom/android/server/ranging/heuristic/StreakCounter;->mExecutor:Ljava/util/concurrent/Executor;

    const/4 v2, 0x0

    invoke-direct {v0, p1, v1, v2}, Lcom/android/server/ranging/heuristic/StreakCounter$Streak;-><init>(Lcom/android/server/ranging/heuristic/RangeHeuristic;Ljava/util/concurrent/Executor;Lcom/android/server/ranging/heuristic/StreakCounter-IA;)V

    .line 135
    iget-object p0, p0, Lcom/android/server/ranging/heuristic/StreakCounter;->mStreaks:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0, v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public onData(Landroid/ranging/RangingData;)V
    .registers 4

    .line 151
    invoke-virtual {p1}, Landroid/ranging/RangingData;->getRangingTechnology()I

    move-result v0

    iget-object v1, p0, Lcom/android/server/ranging/heuristic/StreakCounter;->mConfig:Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;

    invoke-interface {v1}, Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;->getTechnology()Lcom/android/server/ranging/RangingTechnology;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/ranging/RangingTechnology;->getValue()I

    move-result v1

    if-eq v0, v1, :cond_11

    return-void

    .line 153
    :cond_11
    invoke-direct {p0}, Lcom/android/server/ranging/heuristic/StreakCounter;->stopFailureListener()V

    .line 154
    iget-object v0, p0, Lcom/android/server/ranging/heuristic/StreakCounter;->mStreaks:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v1, Lcom/android/server/ranging/heuristic/StreakCounter$$ExternalSyntheticLambda1;

    invoke-direct {v1, p1}, Lcom/android/server/ranging/heuristic/StreakCounter$$ExternalSyntheticLambda1;-><init>(Landroid/ranging/RangingData;)V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->forEach(Ljava/util/function/Consumer;)V

    .line 155
    invoke-direct {p0}, Lcom/android/server/ranging/heuristic/StreakCounter;->startFailureListener()V

    return-void
.end method
