.class final Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$SynchronizedHelper;
.super Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$AtomicHelper;
.source "AbstractFuture.java"


# direct methods
.method private constructor <init>()V
    .registers 2

    const/4 v0, 0x0

    .line 1518
    invoke-direct {p0, v0}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$AtomicHelper;-><init>(Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$1;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$1;)V
    .registers 2

    .line 1518
    invoke-direct {p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$SynchronizedHelper;-><init>()V

    return-void
.end method


# virtual methods
.method casListeners(Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Listener;Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Listener;)Z
    .registers 4

    .line 1543
    monitor-enter p1

    .line 1544
    :try_start_1
    # getter for: Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->listeners:Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Listener;
    invoke-static {p1}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->access$700(Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;)Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Listener;

    move-result-object p0

    if-ne p0, p2, :cond_f

    .line 1545
    # setter for: Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->listeners:Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Listener;
    invoke-static {p1, p3}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->access$702(Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Listener;)Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Listener;

    .line 1546
    monitor-exit p1

    const/4 p0, 0x1

    return p0

    :catchall_d
    move-exception p0

    goto :goto_12

    .line 1548
    :cond_f
    monitor-exit p1

    const/4 p0, 0x0

    return p0

    .line 1549
    :goto_12
    monitor-exit p1
    :try_end_13
    .catchall {:try_start_1 .. :try_end_13} :catchall_d

    throw p0
.end method

.method casValue(Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 4

    .line 1578
    monitor-enter p1

    .line 1579
    :try_start_1
    # getter for: Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->value:Ljava/lang/Object;
    invoke-static {p1}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->access$300(Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, p2, :cond_f

    .line 1580
    # setter for: Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->value:Ljava/lang/Object;
    invoke-static {p1, p3}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->access$302(Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1581
    monitor-exit p1

    const/4 p0, 0x1

    return p0

    :catchall_d
    move-exception p0

    goto :goto_12

    .line 1583
    :cond_f
    monitor-exit p1

    const/4 p0, 0x0

    return p0

    .line 1584
    :goto_12
    monitor-exit p1
    :try_end_13
    .catchall {:try_start_1 .. :try_end_13} :catchall_d

    throw p0
.end method

.method casWaiters(Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;)Z
    .registers 4

    .line 1532
    monitor-enter p1

    .line 1533
    :try_start_1
    # getter for: Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->waiters:Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;
    invoke-static {p1}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->access$800(Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;)Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;

    move-result-object p0

    if-ne p0, p2, :cond_f

    .line 1534
    # setter for: Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->waiters:Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;
    invoke-static {p1, p3}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->access$802(Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;)Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;

    .line 1535
    monitor-exit p1

    const/4 p0, 0x1

    return p0

    :catchall_d
    move-exception p0

    goto :goto_12

    .line 1537
    :cond_f
    monitor-exit p1

    const/4 p0, 0x0

    return p0

    .line 1538
    :goto_12
    monitor-exit p1
    :try_end_13
    .catchall {:try_start_1 .. :try_end_13} :catchall_d

    throw p0
.end method

.method gasListeners(Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Listener;)Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Listener;
    .registers 3

    .line 1555
    monitor-enter p1

    .line 1556
    :try_start_1
    # getter for: Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->listeners:Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Listener;
    invoke-static {p1}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->access$700(Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;)Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Listener;

    move-result-object p0

    if-eq p0, p2, :cond_d

    .line 1558
    # setter for: Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->listeners:Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Listener;
    invoke-static {p1, p2}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->access$702(Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Listener;)Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Listener;

    goto :goto_d

    :catchall_b
    move-exception p0

    goto :goto_f

    .line 1560
    :cond_d
    :goto_d
    monitor-exit p1

    return-object p0

    .line 1561
    :goto_f
    monitor-exit p1
    :try_end_10
    .catchall {:try_start_1 .. :try_end_10} :catchall_b

    throw p0
.end method

.method gasWaiters(Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;)Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;
    .registers 3

    .line 1567
    monitor-enter p1

    .line 1568
    :try_start_1
    # getter for: Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->waiters:Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;
    invoke-static {p1}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->access$800(Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;)Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;

    move-result-object p0

    if-eq p0, p2, :cond_d

    .line 1570
    # setter for: Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->waiters:Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;
    invoke-static {p1, p2}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->access$802(Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;)Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;

    goto :goto_d

    :catchall_b
    move-exception p0

    goto :goto_f

    .line 1572
    :cond_d
    :goto_d
    monitor-exit p1

    return-object p0

    .line 1573
    :goto_f
    monitor-exit p1
    :try_end_10
    .catchall {:try_start_1 .. :try_end_10} :catchall_b

    throw p0
.end method

.method putNext(Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;)V
    .registers 3

    .line 1526
    iput-object p2, p1, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;->next:Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;

    return-void
.end method

.method putThread(Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;Ljava/lang/Thread;)V
    .registers 3

    .line 1521
    iput-object p2, p1, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;->thread:Ljava/lang/Thread;

    return-void
.end method
