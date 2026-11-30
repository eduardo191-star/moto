.class final Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFutureState$SynchronizedAtomicHelper;
.super Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFutureState$AtomicHelper;
.source "AggregateFutureState.java"


# direct methods
.method private constructor <init>()V
    .registers 2

    const/4 v0, 0x0

    .line 188
    invoke-direct {p0, v0}, Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFutureState$AtomicHelper;-><init>(Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFutureState$1;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFutureState$1;)V
    .registers 2

    .line 188
    invoke-direct {p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFutureState$SynchronizedAtomicHelper;-><init>()V

    return-void
.end method


# virtual methods
.method compareAndSetSeenExceptions(Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFutureState;Ljava/util/Set;Ljava/util/Set;)V
    .registers 4

    .line 192
    monitor-enter p1

    .line 193
    :try_start_1
    # getter for: Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFutureState;->seenExceptions:Ljava/util/Set;
    invoke-static {p1}, Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFutureState;->access$200(Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFutureState;)Ljava/util/Set;

    move-result-object p0

    if-ne p0, p2, :cond_d

    .line 194
    # setter for: Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFutureState;->seenExceptions:Ljava/util/Set;
    invoke-static {p1, p3}, Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFutureState;->access$202(Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFutureState;Ljava/util/Set;)Ljava/util/Set;

    goto :goto_d

    :catchall_b
    move-exception p0

    goto :goto_f

    .line 196
    :cond_d
    :goto_d
    monitor-exit p1

    return-void

    :goto_f
    monitor-exit p1
    :try_end_10
    .catchall {:try_start_1 .. :try_end_10} :catchall_b

    throw p0
.end method

.method decrementAndGetRemainingCount(Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFutureState;)I
    .registers 2

    .line 201
    monitor-enter p1

    .line 202
    :try_start_1
    # --operator for: Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFutureState;->remaining:I
    invoke-static {p1}, Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFutureState;->access$306(Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFutureState;)I

    move-result p0

    monitor-exit p1

    return p0

    :catchall_7
    move-exception p0

    .line 203
    monitor-exit p1
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_7

    throw p0
.end method
