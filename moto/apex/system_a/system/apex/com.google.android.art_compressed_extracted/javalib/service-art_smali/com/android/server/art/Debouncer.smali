.class public Lcom/android/server/art/Debouncer;
.super Ljava/lang/Object;
.source "Debouncer.java"


# instance fields
.field private mCurrentTask:Ljava/util/concurrent/ScheduledFuture;

.field private mExecutor:Ljava/util/concurrent/ScheduledExecutorService;

.field private final mIntervalMs:J

.field private mScheduledExecutorFactory:Ljava/util/function/Supplier;


# direct methods
.method public static synthetic $r8$lambda$ipGXwh1AqM7BKBYKb6Zs8OAXogo(Lcom/android/server/art/Debouncer;Ljava/lang/Runnable;Ljava/util/concurrent/ScheduledExecutorService;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/art/Debouncer;->lambda$maybeRunAsync$0(Ljava/lang/Runnable;Ljava/util/concurrent/ScheduledExecutorService;)V

    return-void
.end method

.method public constructor <init>(JLjava/util/function/Supplier;)V
    .registers 5

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 37
    iput-object v0, p0, Lcom/android/server/art/Debouncer;->mCurrentTask:Ljava/util/concurrent/ScheduledFuture;

    .line 38
    iput-object v0, p0, Lcom/android/server/art/Debouncer;->mExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    .line 42
    iput-object p3, p0, Lcom/android/server/art/Debouncer;->mScheduledExecutorFactory:Ljava/util/function/Supplier;

    .line 43
    iput-wide p1, p0, Lcom/android/server/art/Debouncer;->mIntervalMs:J

    return-void
.end method

.method private synthetic lambda$maybeRunAsync$0(Ljava/lang/Runnable;Ljava/util/concurrent/ScheduledExecutorService;)V
    .registers 3

    .line 76
    invoke-direct {p0, p1, p2}, Lcom/android/server/art/Debouncer;->runTask(Ljava/lang/Runnable;Ljava/util/concurrent/ScheduledExecutorService;)V

    return-void
.end method

.method private runTask(Ljava/lang/Runnable;Ljava/util/concurrent/ScheduledExecutorService;)V
    .registers 4

    .line 47
    monitor-enter p0

    .line 55
    :try_start_1
    iget-object v0, p0, Lcom/android/server/art/Debouncer;->mExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    if-ne v0, p2, :cond_e

    .line 56
    invoke-interface {v0}, Ljava/util/concurrent/ScheduledExecutorService;->shutdown()V

    const/4 p2, 0x0

    .line 57
    iput-object p2, p0, Lcom/android/server/art/Debouncer;->mExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    goto :goto_e

    :catchall_c
    move-exception p1

    goto :goto_13

    .line 59
    :cond_e
    :goto_e
    monitor-exit p0
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_c

    .line 60
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void

    .line 59
    :goto_13
    :try_start_13
    monitor-exit p0
    :try_end_14
    .catchall {:try_start_13 .. :try_end_14} :catchall_c

    throw p1
.end method


# virtual methods
.method public declared-synchronized cancel()V
    .registers 3

    monitor-enter p0

    .line 80
    :try_start_1
    iget-object v0, p0, Lcom/android/server/art/Debouncer;->mCurrentTask:Ljava/util/concurrent/ScheduledFuture;

    if-eqz v0, :cond_c

    const/4 v1, 0x0

    .line 81
    invoke-interface {v0, v1}, Ljava/util/concurrent/ScheduledFuture;->cancel(Z)Z

    goto :goto_c

    :catchall_a
    move-exception v0

    goto :goto_18

    .line 83
    :cond_c
    :goto_c
    iget-object v0, p0, Lcom/android/server/art/Debouncer;->mExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    if-eqz v0, :cond_16

    .line 84
    invoke-interface {v0}, Ljava/util/concurrent/ScheduledExecutorService;->shutdown()V

    const/4 v0, 0x0

    .line 85
    iput-object v0, p0, Lcom/android/server/art/Debouncer;->mExecutor:Ljava/util/concurrent/ScheduledExecutorService;
    :try_end_16
    .catchall {:try_start_1 .. :try_end_16} :catchall_a

    .line 87
    :cond_16
    monitor-exit p0

    return-void

    :goto_18
    :try_start_18
    monitor-exit p0
    :try_end_19
    .catchall {:try_start_18 .. :try_end_19} :catchall_a

    throw v0
.end method

.method public declared-synchronized maybeRunAsync(Ljava/lang/Runnable;)V
    .registers 6

    monitor-enter p0

    .line 68
    :try_start_1
    iget-object v0, p0, Lcom/android/server/art/Debouncer;->mCurrentTask:Ljava/util/concurrent/ScheduledFuture;

    if-eqz v0, :cond_c

    const/4 v1, 0x0

    .line 69
    invoke-interface {v0, v1}, Ljava/util/concurrent/ScheduledFuture;->cancel(Z)Z

    goto :goto_c

    :catchall_a
    move-exception p1

    goto :goto_2d

    .line 71
    :cond_c
    :goto_c
    iget-object v0, p0, Lcom/android/server/art/Debouncer;->mExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    if-nez v0, :cond_1a

    .line 72
    iget-object v0, p0, Lcom/android/server/art/Debouncer;->mScheduledExecutorFactory:Ljava/util/function/Supplier;

    invoke-interface {v0}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/ScheduledExecutorService;

    iput-object v0, p0, Lcom/android/server/art/Debouncer;->mExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    .line 74
    :cond_1a
    iget-object v0, p0, Lcom/android/server/art/Debouncer;->mExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    .line 75
    new-instance v1, Lcom/android/server/art/Debouncer$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, v0}, Lcom/android/server/art/Debouncer$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/art/Debouncer;Ljava/lang/Runnable;Ljava/util/concurrent/ScheduledExecutorService;)V

    iget-wide v2, p0, Lcom/android/server/art/Debouncer;->mIntervalMs:J

    sget-object p1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v0, v1, v2, v3, p1}, Ljava/util/concurrent/ScheduledExecutorService;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/art/Debouncer;->mCurrentTask:Ljava/util/concurrent/ScheduledFuture;
    :try_end_2b
    .catchall {:try_start_1 .. :try_end_2b} :catchall_a

    .line 77
    monitor-exit p0

    return-void

    :goto_2d
    :try_start_2d
    monitor-exit p0
    :try_end_2e
    .catchall {:try_start_2d .. :try_end_2e} :catchall_a

    throw p1
.end method
