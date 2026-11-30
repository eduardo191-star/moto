.class public final Lcom/android/server/appsearch/util/RateLimitedExecutor;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/util/concurrent/ExecutorService;
.implements Ljava/lang/AutoCloseable;


# instance fields
.field public mExecutor:Ljava/util/concurrent/ExecutorService;

.field public mLock:Ljava/lang/Object;

.field public mPerPackageTaskCostsLocked:Landroid/util/ArrayMap;

.field public mRateLimitConfigLocked:Lcom/android/server/appsearch/AppSearchRateLimitConfig;

.field public mTaskQueueSizeLocked:I

.field public mTaskQueueTotalCostLocked:I


# virtual methods
.method public addTaskToQueue(Ljava/lang/String;I)Z
    .registers 9

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/util/RateLimitedExecutor;->mLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    iget-object v1, p0, Lcom/android/server/appsearch/util/RateLimitedExecutor;->mPerPackageTaskCostsLocked:Landroid/util/ArrayMap;

    .line 8
    .line 9
    invoke-virtual {v1, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    check-cast v1, Lcom/android/server/appsearch/util/RateLimitedExecutor$TaskCostInfo;

    .line 14
    .line 15
    const/4 v2, 0x0

    .line 16
    if-nez v1, :cond_13

    .line 17
    .line 18
    move v1, v2

    .line 19
    goto :goto_15

    .line 20
    :cond_13
    iget v1, v1, Lcom/android/server/appsearch/util/RateLimitedExecutor$TaskCostInfo;->mTotalTaskCost:I

    .line 21
    .line 22
    :goto_15
    iget-object v3, p0, Lcom/android/server/appsearch/util/RateLimitedExecutor;->mRateLimitConfigLocked:Lcom/android/server/appsearch/AppSearchRateLimitConfig;

    .line 23
    .line 24
    iget-object v3, v3, Lcom/android/server/appsearch/AppSearchRateLimitConfig;->mTaskQueueApiCosts:Ljava/util/Map;

    .line 25
    .line 26
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 27
    .line 28
    .line 29
    move-result-object p2

    .line 30
    const/4 v4, 0x1

    .line 31
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 32
    .line 33
    .line 34
    move-result-object v5

    .line 35
    invoke-interface {v3, p2, v5}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 36
    .line 37
    .line 38
    move-result-object p2

    .line 39
    check-cast p2, Ljava/lang/Integer;

    .line 40
    .line 41
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    .line 42
    .line 43
    .line 44
    move-result p2

    .line 45
    add-int/2addr v1, p2

    .line 46
    iget-object v3, p0, Lcom/android/server/appsearch/util/RateLimitedExecutor;->mRateLimitConfigLocked:Lcom/android/server/appsearch/AppSearchRateLimitConfig;

    .line 47
    .line 48
    iget v5, v3, Lcom/android/server/appsearch/AppSearchRateLimitConfig;->mTaskQueuePerPackageCapacity:I

    .line 49
    .line 50
    if-gt v1, v5, :cond_68

    .line 51
    .line 52
    iget v1, p0, Lcom/android/server/appsearch/util/RateLimitedExecutor;->mTaskQueueTotalCostLocked:I

    .line 53
    .line 54
    add-int/2addr v1, p2

    .line 55
    iget v3, v3, Lcom/android/server/appsearch/AppSearchRateLimitConfig;->mTaskQueueTotalCapacity:I

    .line 56
    .line 57
    if-le v1, v3, :cond_3b

    .line 58
    .line 59
    goto :goto_68

    .line 60
    :cond_3b
    iget v3, p0, Lcom/android/server/appsearch/util/RateLimitedExecutor;->mTaskQueueSizeLocked:I

    .line 61
    .line 62
    add-int/2addr v3, v4

    .line 63
    iput v3, p0, Lcom/android/server/appsearch/util/RateLimitedExecutor;->mTaskQueueSizeLocked:I

    .line 64
    .line 65
    iput v1, p0, Lcom/android/server/appsearch/util/RateLimitedExecutor;->mTaskQueueTotalCostLocked:I

    .line 66
    .line 67
    iget-object v1, p0, Lcom/android/server/appsearch/util/RateLimitedExecutor;->mPerPackageTaskCostsLocked:Landroid/util/ArrayMap;

    .line 68
    .line 69
    invoke-virtual {v1, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 70
    .line 71
    .line 72
    move-result-object v1

    .line 73
    check-cast v1, Lcom/android/server/appsearch/util/RateLimitedExecutor$TaskCostInfo;

    .line 74
    .line 75
    if-nez v1, :cond_5a

    .line 76
    .line 77
    new-instance v1, Lcom/android/server/appsearch/util/RateLimitedExecutor$TaskCostInfo;

    .line 78
    .line 79
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 80
    .line 81
    .line 82
    iput v2, v1, Lcom/android/server/appsearch/util/RateLimitedExecutor$TaskCostInfo;->mTaskCount:I

    .line 83
    .line 84
    iput v2, v1, Lcom/android/server/appsearch/util/RateLimitedExecutor$TaskCostInfo;->mTotalTaskCost:I

    .line 85
    .line 86
    iget-object p0, p0, Lcom/android/server/appsearch/util/RateLimitedExecutor;->mPerPackageTaskCostsLocked:Landroid/util/ArrayMap;

    .line 87
    .line 88
    invoke-virtual {p0, p1, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 89
    .line 90
    .line 91
    :cond_5a
    iget p0, v1, Lcom/android/server/appsearch/util/RateLimitedExecutor$TaskCostInfo;->mTaskCount:I

    .line 92
    .line 93
    add-int/2addr p0, v4

    .line 94
    iput p0, v1, Lcom/android/server/appsearch/util/RateLimitedExecutor$TaskCostInfo;->mTaskCount:I

    .line 95
    .line 96
    iget p0, v1, Lcom/android/server/appsearch/util/RateLimitedExecutor$TaskCostInfo;->mTotalTaskCost:I

    .line 97
    .line 98
    add-int/2addr p0, p2

    .line 99
    iput p0, v1, Lcom/android/server/appsearch/util/RateLimitedExecutor$TaskCostInfo;->mTotalTaskCost:I

    .line 100
    .line 101
    monitor-exit v0

    .line 102
    return v4

    .line 103
    :catchall_66
    move-exception p0

    .line 104
    goto :goto_6a

    .line 105
    :cond_68
    :goto_68
    monitor-exit v0

    .line 106
    return v2

    .line 107
    :goto_6a
    monitor-exit v0
    :try_end_6b
    .catchall {:try_start_3 .. :try_end_6b} :catchall_66

    .line 108
    throw p0
.end method

.method public final awaitTermination(JLjava/util/concurrent/TimeUnit;)Z
    .registers 4

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/util/RateLimitedExecutor;->mExecutor:Ljava/util/concurrent/ExecutorService;

    .line 2
    .line 3
    invoke-interface {p0, p1, p2, p3}, Ljava/util/concurrent/ExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public final synthetic close()V
    .registers 6

    .line 1
    invoke-static {}, Ljava/util/concurrent/ForkJoinPool;->commonPool()Ljava/util/concurrent/ForkJoinPool;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    if-ne p0, v0, :cond_7

    .line 6
    .line 7
    goto :goto_2c

    .line 8
    :cond_7
    invoke-virtual {p0}, Lcom/android/server/appsearch/util/RateLimitedExecutor;->isTerminated()Z

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    if-nez v0, :cond_2c

    .line 13
    .line 14
    invoke-virtual {p0}, Lcom/android/server/appsearch/util/RateLimitedExecutor;->shutdown()V

    .line 15
    .line 16
    .line 17
    const/4 v1, 0x0

    .line 18
    :cond_11
    :goto_11
    if-nez v0, :cond_23

    .line 19
    .line 20
    :try_start_13
    sget-object v2, Ljava/util/concurrent/TimeUnit;->DAYS:Ljava/util/concurrent/TimeUnit;

    .line 21
    .line 22
    const-wide/16 v3, 0x1

    .line 23
    .line 24
    invoke-virtual {p0, v3, v4, v2}, Lcom/android/server/appsearch/util/RateLimitedExecutor;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z

    .line 25
    .line 26
    .line 27
    move-result v0
    :try_end_1b
    .catch Ljava/lang/InterruptedException; {:try_start_13 .. :try_end_1b} :catch_1c

    .line 28
    goto :goto_11

    .line 29
    :catch_1c
    if-nez v1, :cond_11

    .line 30
    .line 31
    invoke-virtual {p0}, Lcom/android/server/appsearch/util/RateLimitedExecutor;->shutdownNow()Ljava/util/List;

    .line 32
    .line 33
    .line 34
    const/4 v1, 0x1

    .line 35
    goto :goto_11

    .line 36
    :cond_23
    if-eqz v1, :cond_2c

    .line 37
    .line 38
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 39
    .line 40
    .line 41
    move-result-object p0

    .line 42
    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    .line 43
    .line 44
    .line 45
    :cond_2c
    :goto_2c
    return-void
.end method

.method public final execute(Ljava/lang/Runnable;)V
    .registers 2

    .line 35
    iget-object p0, p0, Lcom/android/server/appsearch/util/RateLimitedExecutor;->mExecutor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {p0, p1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final execute(Ljava/lang/Runnable;Ljava/lang/String;I)Z
    .registers 6

    .line 1
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0, p2, p3}, Lcom/android/server/appsearch/util/RateLimitedExecutor;->addTaskToQueue(Ljava/lang/String;I)Z

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    if-nez v0, :cond_b

    .line 9
    .line 10
    const/4 p0, 0x0

    .line 11
    return p0

    .line 12
    :cond_b
    iget-object v0, p0, Lcom/android/server/appsearch/util/RateLimitedExecutor;->mExecutor:Ljava/util/concurrent/ExecutorService;

    .line 13
    .line 14
    new-instance v1, Lcom/android/server/appsearch/util/RateLimitedExecutor$$ExternalSyntheticLambda0;

    .line 15
    .line 16
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 17
    .line 18
    .line 19
    iput-object p0, v1, Lcom/android/server/appsearch/util/RateLimitedExecutor$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/appsearch/util/RateLimitedExecutor;

    .line 20
    .line 21
    iput-object p1, v1, Lcom/android/server/appsearch/util/RateLimitedExecutor$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Runnable;

    .line 22
    .line 23
    iput-object p2, v1, Lcom/android/server/appsearch/util/RateLimitedExecutor$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    .line 24
    .line 25
    iput p3, v1, Lcom/android/server/appsearch/util/RateLimitedExecutor$$ExternalSyntheticLambda0;->f$3:I

    .line 26
    .line 27
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 28
    .line 29
    .line 30
    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 31
    .line 32
    .line 33
    const/4 p0, 0x1

    .line 34
    return p0
.end method

.method public getPerPackageTaskCosts()Landroid/util/ArrayMap;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Lcom/android/server/appsearch/util/RateLimitedExecutor$TaskCostInfo;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/util/RateLimitedExecutor;->mLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    new-instance v1, Landroid/util/ArrayMap;

    .line 5
    .line 6
    iget-object p0, p0, Lcom/android/server/appsearch/util/RateLimitedExecutor;->mPerPackageTaskCostsLocked:Landroid/util/ArrayMap;

    .line 7
    .line 8
    invoke-direct {v1, p0}, Landroid/util/ArrayMap;-><init>(Landroid/util/ArrayMap;)V

    .line 9
    .line 10
    .line 11
    monitor-exit v0

    .line 12
    return-object v1

    .line 13
    :catchall_c
    move-exception p0

    .line 14
    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    .line 15
    throw p0
.end method

.method public getTaskQueueSize()I
    .registers 2

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/util/RateLimitedExecutor;->mLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    iget p0, p0, Lcom/android/server/appsearch/util/RateLimitedExecutor;->mTaskQueueSizeLocked:I

    .line 5
    .line 6
    monitor-exit v0

    .line 7
    return p0

    .line 8
    :catchall_7
    move-exception p0

    .line 9
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    .line 10
    throw p0
.end method

.method public final invokeAll(Ljava/util/Collection;)Ljava/util/List;
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/util/RateLimitedExecutor;->mExecutor:Ljava/util/concurrent/ExecutorService;

    .line 2
    .line 3
    invoke-interface {p0, p1}, Ljava/util/concurrent/ExecutorService;->invokeAll(Ljava/util/Collection;)Ljava/util/List;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public final invokeAll(Ljava/util/Collection;JLjava/util/concurrent/TimeUnit;)Ljava/util/List;
    .registers 5

    .line 8
    iget-object p0, p0, Lcom/android/server/appsearch/util/RateLimitedExecutor;->mExecutor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {p0, p1, p2, p3, p4}, Ljava/util/concurrent/ExecutorService;->invokeAll(Ljava/util/Collection;JLjava/util/concurrent/TimeUnit;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public final invokeAny(Ljava/util/Collection;)Ljava/lang/Object;
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/util/RateLimitedExecutor;->mExecutor:Ljava/util/concurrent/ExecutorService;

    .line 2
    .line 3
    invoke-interface {p0, p1}, Ljava/util/concurrent/ExecutorService;->invokeAny(Ljava/util/Collection;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public final invokeAny(Ljava/util/Collection;JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;
    .registers 5

    .line 8
    iget-object p0, p0, Lcom/android/server/appsearch/util/RateLimitedExecutor;->mExecutor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {p0, p1, p2, p3, p4}, Ljava/util/concurrent/ExecutorService;->invokeAny(Ljava/util/Collection;JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final isShutdown()Z
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/util/RateLimitedExecutor;->mExecutor:Ljava/util/concurrent/ExecutorService;

    .line 2
    .line 3
    invoke-interface {p0}, Ljava/util/concurrent/ExecutorService;->isShutdown()Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public final isTerminated()Z
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/util/RateLimitedExecutor;->mExecutor:Ljava/util/concurrent/ExecutorService;

    .line 2
    .line 3
    invoke-interface {p0}, Ljava/util/concurrent/ExecutorService;->isTerminated()Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public removeTaskFromQueue(Ljava/lang/String;I)V
    .registers 7

    .line 1
    const-string v0, "There are no tasks to remove from the queue for package: "

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/appsearch/util/RateLimitedExecutor;->mLock:Ljava/lang/Object;

    .line 4
    .line 5
    monitor-enter v1

    .line 6
    :try_start_5
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 7
    .line 8
    .line 9
    iget-object v2, p0, Lcom/android/server/appsearch/util/RateLimitedExecutor;->mPerPackageTaskCostsLocked:Landroid/util/ArrayMap;

    .line 10
    .line 11
    invoke-virtual {v2, p1}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    .line 12
    .line 13
    .line 14
    move-result v2

    .line 15
    if-nez v2, :cond_1d

    .line 16
    .line 17
    const-string p0, "AppSearchRateLimitExec"

    .line 18
    .line 19
    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object p1

    .line 23
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 24
    .line 25
    .line 26
    monitor-exit v1

    .line 27
    return-void

    .line 28
    :catchall_1b
    move-exception p0

    .line 29
    goto :goto_69

    .line 30
    :cond_1d
    iget-object v0, p0, Lcom/android/server/appsearch/util/RateLimitedExecutor;->mRateLimitConfigLocked:Lcom/android/server/appsearch/AppSearchRateLimitConfig;

    .line 31
    .line 32
    iget-object v0, v0, Lcom/android/server/appsearch/AppSearchRateLimitConfig;->mTaskQueueApiCosts:Ljava/util/Map;

    .line 33
    .line 34
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 35
    .line 36
    .line 37
    move-result-object p2

    .line 38
    const/4 v2, 0x1

    .line 39
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 40
    .line 41
    .line 42
    move-result-object v3

    .line 43
    invoke-interface {v0, p2, v3}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    move-result-object p2

    .line 47
    check-cast p2, Ljava/lang/Integer;

    .line 48
    .line 49
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    .line 50
    .line 51
    .line 52
    move-result p2

    .line 53
    iget v0, p0, Lcom/android/server/appsearch/util/RateLimitedExecutor;->mTaskQueueSizeLocked:I

    .line 54
    .line 55
    sub-int/2addr v0, v2

    .line 56
    iput v0, p0, Lcom/android/server/appsearch/util/RateLimitedExecutor;->mTaskQueueSizeLocked:I

    .line 57
    .line 58
    iget v0, p0, Lcom/android/server/appsearch/util/RateLimitedExecutor;->mTaskQueueTotalCostLocked:I

    .line 59
    .line 60
    sub-int/2addr v0, p2

    .line 61
    iput v0, p0, Lcom/android/server/appsearch/util/RateLimitedExecutor;->mTaskQueueTotalCostLocked:I

    .line 62
    .line 63
    iget-object v0, p0, Lcom/android/server/appsearch/util/RateLimitedExecutor;->mPerPackageTaskCostsLocked:Landroid/util/ArrayMap;

    .line 64
    .line 65
    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    move-result-object v0

    .line 69
    check-cast v0, Lcom/android/server/appsearch/util/RateLimitedExecutor$TaskCostInfo;

    .line 70
    .line 71
    if-nez v0, :cond_54

    .line 72
    .line 73
    const-string p0, "AppSearchRateLimitExec"

    .line 74
    .line 75
    const-string p2, "There are no tasks to remove from the queue for package: "

    .line 76
    .line 77
    invoke-virtual {p2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object p1

    .line 81
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 82
    .line 83
    .line 84
    goto :goto_67

    .line 85
    :cond_54
    iget v3, v0, Lcom/android/server/appsearch/util/RateLimitedExecutor$TaskCostInfo;->mTaskCount:I

    .line 86
    .line 87
    sub-int/2addr v3, v2

    .line 88
    iput v3, v0, Lcom/android/server/appsearch/util/RateLimitedExecutor$TaskCostInfo;->mTaskCount:I

    .line 89
    .line 90
    iget v2, v0, Lcom/android/server/appsearch/util/RateLimitedExecutor$TaskCostInfo;->mTotalTaskCost:I

    .line 91
    .line 92
    sub-int/2addr v2, p2

    .line 93
    iput v2, v0, Lcom/android/server/appsearch/util/RateLimitedExecutor$TaskCostInfo;->mTotalTaskCost:I

    .line 94
    .line 95
    if-lez v3, :cond_62

    .line 96
    .line 97
    if-gtz v2, :cond_67

    .line 98
    .line 99
    :cond_62
    iget-object p0, p0, Lcom/android/server/appsearch/util/RateLimitedExecutor;->mPerPackageTaskCostsLocked:Landroid/util/ArrayMap;

    .line 100
    .line 101
    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 102
    .line 103
    .line 104
    :cond_67
    :goto_67
    monitor-exit v1

    .line 105
    return-void

    .line 106
    :goto_69
    monitor-exit v1
    :try_end_6a
    .catchall {:try_start_5 .. :try_end_6a} :catchall_1b

    .line 107
    throw p0
.end method

.method public final shutdown()V
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/util/RateLimitedExecutor;->mExecutor:Ljava/util/concurrent/ExecutorService;

    .line 2
    .line 3
    invoke-interface {p0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final shutdownNow()Ljava/util/List;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/util/RateLimitedExecutor;->mExecutor:Ljava/util/concurrent/ExecutorService;

    .line 2
    .line 3
    invoke-interface {p0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public final submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;
    .registers 2

    .line 9
    iget-object p0, p0, Lcom/android/server/appsearch/util/RateLimitedExecutor;->mExecutor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {p0, p1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object p0

    return-object p0
.end method

.method public final submit(Ljava/lang/Runnable;Ljava/lang/Object;)Ljava/util/concurrent/Future;
    .registers 3

    .line 8
    iget-object p0, p0, Lcom/android/server/appsearch/util/RateLimitedExecutor;->mExecutor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {p0, p1, p2}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;Ljava/lang/Object;)Ljava/util/concurrent/Future;

    move-result-object p0

    return-object p0
.end method

.method public final submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/util/RateLimitedExecutor;->mExecutor:Ljava/util/concurrent/ExecutorService;

    .line 2
    .line 3
    invoke-interface {p0, p1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method
