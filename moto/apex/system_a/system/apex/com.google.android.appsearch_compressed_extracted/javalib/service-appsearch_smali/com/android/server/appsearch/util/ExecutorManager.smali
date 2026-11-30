.class public final Lcom/android/server/appsearch/util/ExecutorManager;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public mAppSearchConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

.field public mPerUserExecutorsLocked:Ljava/util/Map;

.field public mPerUserReadOnlyExecutorsLocked:Ljava/util/Map;

.field public mPerUserScheduledExecutorsLocked:Ljava/util/Map;


# direct methods
.method public static createDefaultExecutorService()Ljava/util/concurrent/ExecutorService;
    .registers 10

    .line 1
    const-string v0, "use_fixed_executor_service"

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const-string v2, "appsearch"

    .line 5
    .line 6
    invoke-static {v2, v0, v1}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    if-eqz v0, :cond_15

    .line 11
    .line 12
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    invoke-virtual {v1}, Ljava/lang/Runtime;->availableProcessors()I

    .line 17
    .line 18
    .line 19
    move-result v1

    .line 20
    :goto_13
    move v3, v1

    .line 21
    goto :goto_17

    .line 22
    :cond_15
    const/4 v1, 0x1

    .line 23
    goto :goto_13

    .line 24
    :goto_17
    if-eqz v0, :cond_1d

    .line 25
    .line 26
    const-wide/16 v0, 0x0

    .line 27
    .line 28
    :goto_1b
    move-wide v5, v0

    .line 29
    goto :goto_20

    .line 30
    :cond_1d
    const-wide/16 v0, 0x3c

    .line 31
    .line 32
    goto :goto_1b

    .line 33
    :goto_20
    invoke-static {}, Landroid/app/appsearch/AppSearchEnvironmentFactory;->getEnvironmentInstance()Landroid/app/appsearch/AppSearchEnvironment;

    .line 34
    .line 35
    .line 36
    move-result-object v2

    .line 37
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    .line 38
    .line 39
    .line 40
    move-result-object v0

    .line 41
    invoke-virtual {v0}, Ljava/lang/Runtime;->availableProcessors()I

    .line 42
    .line 43
    .line 44
    move-result v4

    .line 45
    new-instance v8, Ljava/util/concurrent/LinkedBlockingQueue;

    .line 46
    .line 47
    invoke-direct {v8}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    .line 48
    .line 49
    .line 50
    const/4 v9, 0x0

    .line 51
    sget-object v7, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 52
    .line 53
    invoke-interface/range {v2 .. v9}, Landroid/app/appsearch/AppSearchEnvironment;->createExecutorService(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;I)Ljava/util/concurrent/ExecutorService;

    .line 54
    .line 55
    .line 56
    move-result-object v0

    .line 57
    return-object v0
.end method

.method public static getOrCreateUserExecutorLocked(Landroid/os/UserHandle;Ljava/util/Map;Ljava/util/function/Supplier;)Ljava/util/concurrent/Executor;
    .registers 4

    .line 1
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    check-cast p1, Landroid/util/ArrayMap;

    .line 8
    .line 9
    invoke-virtual {p1, p0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    check-cast v0, Ljava/util/concurrent/ExecutorService;

    .line 14
    .line 15
    if-nez v0, :cond_1a

    .line 16
    .line 17
    invoke-interface {p2}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object p2

    .line 21
    check-cast p2, Ljava/util/concurrent/ExecutorService;

    .line 22
    .line 23
    invoke-virtual {p1, p0, p2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    return-object p2

    .line 27
    :cond_1a
    instance-of p0, v0, Lcom/android/server/appsearch/util/RateLimitedExecutor;

    .line 28
    .line 29
    if-eqz p0, :cond_23

    .line 30
    .line 31
    check-cast v0, Lcom/android/server/appsearch/util/RateLimitedExecutor;

    .line 32
    .line 33
    iget-object p0, v0, Lcom/android/server/appsearch/util/RateLimitedExecutor;->mExecutor:Ljava/util/concurrent/ExecutorService;

    .line 34
    .line 35
    return-object p0

    .line 36
    :cond_23
    return-object v0
.end method

.method public static getOrCreateUserRateLimitedExecutorLocked(Landroid/os/UserHandle;Ljava/util/Map;Ljava/util/function/Supplier;Lcom/android/server/appsearch/AppSearchRateLimitConfig;)Lcom/android/server/appsearch/util/RateLimitedExecutor;
    .registers 6

    .line 1
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    check-cast p1, Landroid/util/ArrayMap;

    .line 11
    .line 12
    invoke-virtual {p1, p0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    check-cast v0, Ljava/util/concurrent/ExecutorService;

    .line 17
    .line 18
    instance-of v1, v0, Lcom/android/server/appsearch/util/RateLimitedExecutor;

    .line 19
    .line 20
    if-eqz v1, :cond_24

    .line 21
    .line 22
    move-object p0, v0

    .line 23
    check-cast p0, Lcom/android/server/appsearch/util/RateLimitedExecutor;

    .line 24
    .line 25
    iget-object v1, p0, Lcom/android/server/appsearch/util/RateLimitedExecutor;->mLock:Ljava/lang/Object;

    .line 26
    .line 27
    monitor-enter v1

    .line 28
    :try_start_1b
    iput-object p3, p0, Lcom/android/server/appsearch/util/RateLimitedExecutor;->mRateLimitConfigLocked:Lcom/android/server/appsearch/AppSearchRateLimitConfig;

    .line 29
    .line 30
    monitor-exit v1

    .line 31
    check-cast v0, Lcom/android/server/appsearch/util/RateLimitedExecutor;

    .line 32
    .line 33
    return-object v0

    .line 34
    :catchall_21
    move-exception p0

    .line 35
    monitor-exit v1
    :try_end_23
    .catchall {:try_start_1b .. :try_end_23} :catchall_21

    .line 36
    throw p0

    .line 37
    :cond_24
    new-instance v0, Lcom/android/server/appsearch/util/RateLimitedExecutor;

    .line 38
    .line 39
    invoke-interface {p2}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    .line 40
    .line 41
    .line 42
    move-result-object p2

    .line 43
    check-cast p2, Ljava/util/concurrent/ExecutorService;

    .line 44
    .line 45
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 46
    .line 47
    .line 48
    new-instance v1, Ljava/lang/Object;

    .line 49
    .line 50
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 51
    .line 52
    .line 53
    iput-object v1, v0, Lcom/android/server/appsearch/util/RateLimitedExecutor;->mLock:Ljava/lang/Object;

    .line 54
    .line 55
    new-instance v1, Landroid/util/ArrayMap;

    .line 56
    .line 57
    invoke-direct {v1}, Landroid/util/ArrayMap;-><init>()V

    .line 58
    .line 59
    .line 60
    iput-object v1, v0, Lcom/android/server/appsearch/util/RateLimitedExecutor;->mPerPackageTaskCostsLocked:Landroid/util/ArrayMap;

    .line 61
    .line 62
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 63
    .line 64
    .line 65
    iput-object p2, v0, Lcom/android/server/appsearch/util/RateLimitedExecutor;->mExecutor:Ljava/util/concurrent/ExecutorService;

    .line 66
    .line 67
    iput-object p3, v0, Lcom/android/server/appsearch/util/RateLimitedExecutor;->mRateLimitConfigLocked:Lcom/android/server/appsearch/AppSearchRateLimitConfig;

    .line 68
    .line 69
    const/4 p2, 0x0

    .line 70
    iput p2, v0, Lcom/android/server/appsearch/util/RateLimitedExecutor;->mTaskQueueSizeLocked:I

    .line 71
    .line 72
    iput p2, v0, Lcom/android/server/appsearch/util/RateLimitedExecutor;->mTaskQueueTotalCostLocked:I

    .line 73
    .line 74
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 75
    .line 76
    .line 77
    invoke-virtual {p1, p0, v0}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 78
    .line 79
    .line 80
    return-object v0
.end method

.method public static isReadOnlyCall(I)Z
    .registers 3

    .line 1
    const/4 v0, 0x1

    .line 2
    if-eq p0, v0, :cond_29

    .line 3
    .line 4
    const/4 v1, 0x4

    .line 5
    if-eq p0, v1, :cond_29

    .line 6
    .line 7
    const/4 v1, 0x7

    .line 8
    if-eq p0, v1, :cond_29

    .line 9
    .line 10
    const/16 v1, 0x9

    .line 11
    .line 12
    if-eq p0, v1, :cond_29

    .line 13
    .line 14
    const/16 v1, 0xc

    .line 15
    .line 16
    if-eq p0, v1, :cond_29

    .line 17
    .line 18
    const/16 v1, 0xf

    .line 19
    .line 20
    if-eq p0, v1, :cond_29

    .line 21
    .line 22
    const/16 v1, 0x18

    .line 23
    .line 24
    if-eq p0, v1, :cond_29

    .line 25
    .line 26
    const/16 v1, 0x22

    .line 27
    .line 28
    if-eq p0, v1, :cond_29

    .line 29
    .line 30
    const/16 v1, 0x23

    .line 31
    .line 32
    if-eq p0, v1, :cond_29

    .line 33
    .line 34
    packed-switch p0, :pswitch_data_2a

    .line 35
    .line 36
    .line 37
    packed-switch p0, :pswitch_data_3a

    .line 38
    .line 39
    .line 40
    const/4 p0, 0x0

    .line 41
    return p0

    .line 42
    :cond_29
    :pswitch_29
    return v0

    .line 43
    :pswitch_data_2a
    .packed-switch 0x11
        :pswitch_29
        :pswitch_29
        :pswitch_29
        :pswitch_29
        :pswitch_29
        :pswitch_29
    .end packed-switch

    .line 44
    .line 45
    .line 46
    .line 47
    .line 48
    .line 49
    .line 50
    .line 51
    .line 52
    .line 53
    .line 54
    .line 55
    .line 56
    .line 57
    .line 58
    .line 59
    :pswitch_data_3a
    .packed-switch 0x1b
        :pswitch_29
        :pswitch_29
        :pswitch_29
        :pswitch_29
    .end packed-switch
.end method


# virtual methods
.method public final executeLambdaForUserAsync(Landroid/os/UserHandle;Landroid/app/appsearch/aidl/IAppSearchBatchResultCallback;Ljava/lang/String;ILjava/lang/Runnable;)Z
    .registers 7

    .line 60
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 61
    :try_start_3
    invoke-static {p4}, Lcom/android/server/appsearch/util/ExecutorManager;->isReadOnlyCall(I)Z

    move-result v0

    .line 62
    invoke-virtual {p0, p1, v0}, Lcom/android/server/appsearch/util/ExecutorManager;->getOrCreateUserExecutor(Landroid/os/UserHandle;Z)Ljava/util/concurrent/Executor;

    move-result-object p0

    .line 63
    instance-of p1, p0, Lcom/android/server/appsearch/util/RateLimitedExecutor;

    if-eqz p1, :cond_26

    .line 64
    check-cast p0, Lcom/android/server/appsearch/util/RateLimitedExecutor;

    .line 65
    invoke-virtual {p0, p5, p3, p4}, Lcom/android/server/appsearch/util/RateLimitedExecutor;->execute(Ljava/lang/Runnable;Ljava/lang/String;I)Z

    move-result p0

    if-nez p0, :cond_2d

    .line 66
    const-string p0, "AppSearch rate limit reached."

    const/16 p1, 0xa

    .line 67
    invoke-static {p1, p0}, Landroid/app/appsearch/AppSearchResult;->newFailedResult(ILjava/lang/String;)Landroid/app/appsearch/AppSearchResult;

    move-result-object p0

    .line 68
    invoke-static {p2, p0}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnError(Landroid/app/appsearch/aidl/IAppSearchBatchResultCallback;Landroid/app/appsearch/AppSearchResult;)V

    const/4 p0, 0x0

    return p0

    :catch_24
    move-exception p0

    goto :goto_2a

    .line 69
    :cond_26
    invoke-interface {p0, p5}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_29
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_29} :catch_24

    goto :goto_2d

    .line 70
    :goto_2a
    invoke-static {p2, p0}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnError(Landroid/app/appsearch/aidl/IAppSearchBatchResultCallback;Ljava/lang/Throwable;)V

    :cond_2d
    :goto_2d
    const/4 p0, 0x1

    return p0
.end method

.method public final executeLambdaForUserAsync(Landroid/os/UserHandle;Landroid/app/appsearch/aidl/IAppSearchResultCallback;Ljava/lang/String;ILjava/lang/Runnable;)Z
    .registers 7

    .line 1
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    :try_start_3
    invoke-static {p4}, Lcom/android/server/appsearch/util/ExecutorManager;->isReadOnlyCall(I)Z

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    invoke-virtual {p0, p1, v0}, Lcom/android/server/appsearch/util/ExecutorManager;->getOrCreateUserExecutor(Landroid/os/UserHandle;Z)Ljava/util/concurrent/Executor;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    instance-of p1, p0, Lcom/android/server/appsearch/util/RateLimitedExecutor;

    .line 13
    .line 14
    if-eqz p1, :cond_2a

    .line 15
    .line 16
    check-cast p0, Lcom/android/server/appsearch/util/RateLimitedExecutor;

    .line 17
    .line 18
    invoke-virtual {p0, p5, p3, p4}, Lcom/android/server/appsearch/util/RateLimitedExecutor;->execute(Ljava/lang/Runnable;Ljava/lang/String;I)Z

    .line 19
    .line 20
    .line 21
    move-result p0

    .line 22
    if-nez p0, :cond_39

    .line 23
    .line 24
    const-string p0, "AppSearch rate limit reached."

    .line 25
    .line 26
    const/16 p1, 0xa

    .line 27
    .line 28
    invoke-static {p1, p0}, Landroid/app/appsearch/AppSearchResult;->newFailedResult(ILjava/lang/String;)Landroid/app/appsearch/AppSearchResult;

    .line 29
    .line 30
    .line 31
    move-result-object p0

    .line 32
    invoke-static {p0}, Landroid/app/appsearch/aidl/AppSearchResultParcel;->fromFailedResult(Landroid/app/appsearch/AppSearchResult;)Landroid/app/appsearch/aidl/AppSearchResultParcel;

    .line 33
    .line 34
    .line 35
    move-result-object p0

    .line 36
    invoke-static {p2, p0}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnResult(Landroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/app/appsearch/aidl/AppSearchResultParcel;)V

    .line 37
    .line 38
    .line 39
    const/4 p0, 0x0

    .line 40
    return p0

    .line 41
    :catch_28
    move-exception p0

    .line 42
    goto :goto_2e

    .line 43
    :cond_2a
    invoke-interface {p0, p5}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_2d
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_2d} :catch_28

    .line 44
    .line 45
    .line 46
    goto :goto_39

    .line 47
    :goto_2e
    invoke-static {p0}, Landroid/app/appsearch/AppSearchResult;->throwableToFailedResult(Ljava/lang/Throwable;)Landroid/app/appsearch/AppSearchResult;

    .line 48
    .line 49
    .line 50
    move-result-object p0

    .line 51
    invoke-static {p0}, Landroid/app/appsearch/aidl/AppSearchResultParcel;->fromFailedResult(Landroid/app/appsearch/AppSearchResult;)Landroid/app/appsearch/aidl/AppSearchResultParcel;

    .line 52
    .line 53
    .line 54
    move-result-object p0

    .line 55
    invoke-static {p2, p0}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnResult(Landroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/app/appsearch/aidl/AppSearchResultParcel;)V

    .line 56
    .line 57
    .line 58
    :cond_39
    :goto_39
    const/4 p0, 0x1

    .line 59
    return p0
.end method

.method public final executeLambdaForUserNoCallbackAsync(Landroid/os/UserHandle;ZLjava/lang/Runnable;)V
    .registers 4

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    invoke-virtual {p0, p1, p2}, Lcom/android/server/appsearch/util/ExecutorManager;->getOrCreateUserExecutor(Landroid/os/UserHandle;Z)Ljava/util/concurrent/Executor;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    invoke-interface {p0, p3}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 12
    .line 13
    .line 14
    return-void
.end method

.method public final getOrCreateUserExecutor(Landroid/os/UserHandle;Z)Ljava/util/concurrent/Executor;
    .registers 6

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    if-eqz p2, :cond_40

    .line 5
    .line 6
    iget-object p2, p0, Lcom/android/server/appsearch/util/ExecutorManager;->mPerUserReadOnlyExecutorsLocked:Ljava/util/Map;

    .line 7
    .line 8
    monitor-enter p2

    .line 9
    :try_start_8
    iget-object v0, p0, Lcom/android/server/appsearch/util/ExecutorManager;->mAppSearchConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 10
    .line 11
    check-cast v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 12
    .line 13
    invoke-virtual {v0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getCachedRateLimitEnabled()Z

    .line 14
    .line 15
    .line 16
    move-result v0
    :try_end_10
    .catchall {:try_start_8 .. :try_end_10} :catchall_2d

    .line 17
    iget-object v1, p0, Lcom/android/server/appsearch/util/ExecutorManager;->mPerUserReadOnlyExecutorsLocked:Ljava/util/Map;

    .line 18
    .line 19
    if-eqz v0, :cond_32

    .line 20
    .line 21
    :try_start_14
    new-instance v0, Lcom/android/server/appsearch/util/ExecutorManager$$ExternalSyntheticLambda0;

    .line 22
    .line 23
    const/4 v2, 0x0

    .line 24
    invoke-direct {v0, v2}, Lcom/android/server/appsearch/util/ExecutorManager$$ExternalSyntheticLambda0;-><init>(I)V

    .line 25
    .line 26
    .line 27
    iget-object p0, p0, Lcom/android/server/appsearch/util/ExecutorManager;->mAppSearchConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 28
    .line 29
    check-cast p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 30
    .line 31
    iget-object v2, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 32
    .line 33
    monitor-enter v2
    :try_end_21
    .catchall {:try_start_14 .. :try_end_21} :catchall_2d

    .line 34
    :try_start_21
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->throwIfClosedLocked()V

    .line 35
    .line 36
    .line 37
    iget-object p0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mRateLimitConfigLocked:Lcom/android/server/appsearch/AppSearchRateLimitConfig;

    .line 38
    .line 39
    monitor-exit v2
    :try_end_27
    .catchall {:try_start_21 .. :try_end_27} :catchall_2f

    .line 40
    :try_start_27
    invoke-static {p1, v1, v0, p0}, Lcom/android/server/appsearch/util/ExecutorManager;->getOrCreateUserRateLimitedExecutorLocked(Landroid/os/UserHandle;Ljava/util/Map;Ljava/util/function/Supplier;Lcom/android/server/appsearch/AppSearchRateLimitConfig;)Lcom/android/server/appsearch/util/RateLimitedExecutor;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    monitor-exit p2
    :try_end_2c
    .catchall {:try_start_27 .. :try_end_2c} :catchall_2d

    .line 45
    return-object p0

    .line 46
    :catchall_2d
    move-exception p0

    .line 47
    goto :goto_3e

    .line 48
    :catchall_2f
    move-exception p0

    .line 49
    :try_start_30
    monitor-exit v2
    :try_end_31
    .catchall {:try_start_30 .. :try_end_31} :catchall_2f

    .line 50
    :try_start_31
    throw p0

    .line 51
    :cond_32
    new-instance p0, Lcom/android/server/appsearch/util/ExecutorManager$$ExternalSyntheticLambda0;

    .line 52
    .line 53
    const/4 v0, 0x0

    .line 54
    invoke-direct {p0, v0}, Lcom/android/server/appsearch/util/ExecutorManager$$ExternalSyntheticLambda0;-><init>(I)V

    .line 55
    .line 56
    .line 57
    invoke-static {p1, v1, p0}, Lcom/android/server/appsearch/util/ExecutorManager;->getOrCreateUserExecutorLocked(Landroid/os/UserHandle;Ljava/util/Map;Ljava/util/function/Supplier;)Ljava/util/concurrent/Executor;

    .line 58
    .line 59
    .line 60
    move-result-object p0

    .line 61
    monitor-exit p2

    .line 62
    return-object p0

    .line 63
    :goto_3e
    monitor-exit p2
    :try_end_3f
    .catchall {:try_start_31 .. :try_end_3f} :catchall_2d

    .line 64
    throw p0

    .line 65
    :cond_40
    iget-object p2, p0, Lcom/android/server/appsearch/util/ExecutorManager;->mPerUserExecutorsLocked:Ljava/util/Map;

    .line 66
    .line 67
    monitor-enter p2

    .line 68
    :try_start_43
    iget-object v0, p0, Lcom/android/server/appsearch/util/ExecutorManager;->mAppSearchConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 69
    .line 70
    check-cast v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 71
    .line 72
    invoke-virtual {v0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getCachedRateLimitEnabled()Z

    .line 73
    .line 74
    .line 75
    move-result v0
    :try_end_4b
    .catchall {:try_start_43 .. :try_end_4b} :catchall_68

    .line 76
    iget-object v1, p0, Lcom/android/server/appsearch/util/ExecutorManager;->mPerUserExecutorsLocked:Ljava/util/Map;

    .line 77
    .line 78
    if-eqz v0, :cond_6d

    .line 79
    .line 80
    :try_start_4f
    new-instance v0, Lcom/android/server/appsearch/util/ExecutorManager$$ExternalSyntheticLambda0;

    .line 81
    .line 82
    const/4 v2, 0x1

    .line 83
    invoke-direct {v0, v2}, Lcom/android/server/appsearch/util/ExecutorManager$$ExternalSyntheticLambda0;-><init>(I)V

    .line 84
    .line 85
    .line 86
    iget-object p0, p0, Lcom/android/server/appsearch/util/ExecutorManager;->mAppSearchConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 87
    .line 88
    check-cast p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 89
    .line 90
    iget-object v2, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 91
    .line 92
    monitor-enter v2
    :try_end_5c
    .catchall {:try_start_4f .. :try_end_5c} :catchall_68

    .line 93
    :try_start_5c
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->throwIfClosedLocked()V

    .line 94
    .line 95
    .line 96
    iget-object p0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mRateLimitConfigLocked:Lcom/android/server/appsearch/AppSearchRateLimitConfig;

    .line 97
    .line 98
    monitor-exit v2
    :try_end_62
    .catchall {:try_start_5c .. :try_end_62} :catchall_6a

    .line 99
    :try_start_62
    invoke-static {p1, v1, v0, p0}, Lcom/android/server/appsearch/util/ExecutorManager;->getOrCreateUserRateLimitedExecutorLocked(Landroid/os/UserHandle;Ljava/util/Map;Ljava/util/function/Supplier;Lcom/android/server/appsearch/AppSearchRateLimitConfig;)Lcom/android/server/appsearch/util/RateLimitedExecutor;

    .line 100
    .line 101
    .line 102
    move-result-object p0

    .line 103
    monitor-exit p2
    :try_end_67
    .catchall {:try_start_62 .. :try_end_67} :catchall_68

    .line 104
    return-object p0

    .line 105
    :catchall_68
    move-exception p0

    .line 106
    goto :goto_79

    .line 107
    :catchall_6a
    move-exception p0

    .line 108
    :try_start_6b
    monitor-exit v2
    :try_end_6c
    .catchall {:try_start_6b .. :try_end_6c} :catchall_6a

    .line 109
    :try_start_6c
    throw p0

    .line 110
    :cond_6d
    new-instance p0, Lcom/android/server/appsearch/util/ExecutorManager$$ExternalSyntheticLambda0;

    .line 111
    .line 112
    const/4 v0, 0x1

    .line 113
    invoke-direct {p0, v0}, Lcom/android/server/appsearch/util/ExecutorManager$$ExternalSyntheticLambda0;-><init>(I)V

    .line 114
    .line 115
    .line 116
    invoke-static {p1, v1, p0}, Lcom/android/server/appsearch/util/ExecutorManager;->getOrCreateUserExecutorLocked(Landroid/os/UserHandle;Ljava/util/Map;Ljava/util/function/Supplier;)Ljava/util/concurrent/Executor;

    .line 117
    .line 118
    .line 119
    move-result-object p0

    .line 120
    monitor-exit p2

    .line 121
    return-object p0

    .line 122
    :goto_79
    monitor-exit p2
    :try_end_7a
    .catchall {:try_start_6c .. :try_end_7a} :catchall_68

    .line 123
    throw p0
.end method

.method public final scheduleLambdaForUserNoCallbackAsync(Landroid/os/UserHandle;Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;
    .registers 9

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    iget-object v0, p0, Lcom/android/server/appsearch/util/ExecutorManager;->mPerUserScheduledExecutorsLocked:Ljava/util/Map;

    .line 8
    .line 9
    monitor-enter v0

    .line 10
    :try_start_9
    iget-object v1, p0, Lcom/android/server/appsearch/util/ExecutorManager;->mPerUserScheduledExecutorsLocked:Ljava/util/Map;

    .line 11
    .line 12
    monitor-enter v1
    :try_end_c
    .catchall {:try_start_9 .. :try_end_c} :catchall_2d

    .line 13
    :try_start_c
    iget-object v2, p0, Lcom/android/server/appsearch/util/ExecutorManager;->mPerUserScheduledExecutorsLocked:Ljava/util/Map;

    .line 14
    .line 15
    check-cast v2, Landroid/util/ArrayMap;

    .line 16
    .line 17
    invoke-virtual {v2, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v2

    .line 21
    check-cast v2, Ljava/util/concurrent/ScheduledExecutorService;

    .line 22
    .line 23
    if-nez v2, :cond_26

    .line 24
    .line 25
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    .line 26
    .line 27
    .line 28
    move-result-object v2

    .line 29
    iget-object p0, p0, Lcom/android/server/appsearch/util/ExecutorManager;->mPerUserScheduledExecutorsLocked:Ljava/util/Map;

    .line 30
    .line 31
    check-cast p0, Landroid/util/ArrayMap;

    .line 32
    .line 33
    invoke-virtual {p0, p1, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 34
    .line 35
    .line 36
    goto :goto_26

    .line 37
    :catchall_24
    move-exception p0

    .line 38
    goto :goto_2f

    .line 39
    :cond_26
    :goto_26
    monitor-exit v1
    :try_end_27
    .catchall {:try_start_c .. :try_end_27} :catchall_24

    .line 40
    :try_start_27
    invoke-interface {v2, p2, p3, p4, p5}, Ljava/util/concurrent/ScheduledExecutorService;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_27 .. :try_end_2c} :catchall_2d

    .line 45
    return-object p0

    .line 46
    :catchall_2d
    move-exception p0

    .line 47
    goto :goto_31

    .line 48
    :goto_2f
    :try_start_2f
    monitor-exit v1
    :try_end_30
    .catchall {:try_start_2f .. :try_end_30} :catchall_24

    .line 49
    :try_start_30
    throw p0

    .line 50
    :goto_31
    monitor-exit v0
    :try_end_32
    .catchall {:try_start_30 .. :try_end_32} :catchall_2d

    .line 51
    throw p0
.end method

.method public setReadOnlyUserExecutorForTest(Landroid/os/UserHandle;Ljava/util/concurrent/ExecutorService;)V
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/util/ExecutorManager;->mPerUserReadOnlyExecutorsLocked:Ljava/util/Map;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    iget-object p0, p0, Lcom/android/server/appsearch/util/ExecutorManager;->mPerUserReadOnlyExecutorsLocked:Ljava/util/Map;

    .line 5
    .line 6
    check-cast p0, Landroid/util/ArrayMap;

    .line 7
    .line 8
    invoke-virtual {p0, p1, p2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    monitor-exit v0

    .line 12
    return-void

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

.method public setUserExecutorForTest(Landroid/os/UserHandle;Ljava/util/concurrent/ExecutorService;)V
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/util/ExecutorManager;->mPerUserExecutorsLocked:Ljava/util/Map;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    iget-object p0, p0, Lcom/android/server/appsearch/util/ExecutorManager;->mPerUserExecutorsLocked:Ljava/util/Map;

    .line 5
    .line 6
    check-cast p0, Landroid/util/ArrayMap;

    .line 7
    .line 8
    invoke-virtual {p0, p1, p2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    monitor-exit v0

    .line 12
    return-void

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

.method public final shutDownAndRemoveUserExecutor(Landroid/os/UserHandle;)V
    .registers 12

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/util/ExecutorManager;->mPerUserExecutorsLocked:Ljava/util/Map;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    iget-object v1, p0, Lcom/android/server/appsearch/util/ExecutorManager;->mPerUserExecutorsLocked:Ljava/util/Map;

    .line 5
    .line 6
    check-cast v1, Landroid/util/ArrayMap;

    .line 7
    .line 8
    invoke-virtual {v1, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    check-cast v1, Ljava/util/concurrent/ExecutorService;

    .line 13
    .line 14
    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_72

    .line 15
    if-eqz v1, :cond_13

    .line 16
    .line 17
    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 18
    .line 19
    .line 20
    :cond_13
    iget-object v2, p0, Lcom/android/server/appsearch/util/ExecutorManager;->mPerUserReadOnlyExecutorsLocked:Ljava/util/Map;

    .line 21
    .line 22
    monitor-enter v2

    .line 23
    :try_start_16
    iget-object v0, p0, Lcom/android/server/appsearch/util/ExecutorManager;->mPerUserReadOnlyExecutorsLocked:Ljava/util/Map;

    .line 24
    .line 25
    check-cast v0, Landroid/util/ArrayMap;

    .line 26
    .line 27
    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    check-cast v0, Ljava/util/concurrent/ExecutorService;

    .line 32
    .line 33
    monitor-exit v2
    :try_end_21
    .catchall {:try_start_16 .. :try_end_21} :catchall_6f

    .line 34
    if-eqz v0, :cond_26

    .line 35
    .line 36
    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 37
    .line 38
    .line 39
    :cond_26
    iget-object v3, p0, Lcom/android/server/appsearch/util/ExecutorManager;->mPerUserScheduledExecutorsLocked:Ljava/util/Map;

    .line 40
    .line 41
    monitor-enter v3

    .line 42
    :try_start_29
    iget-object p0, p0, Lcom/android/server/appsearch/util/ExecutorManager;->mPerUserScheduledExecutorsLocked:Ljava/util/Map;

    .line 43
    .line 44
    check-cast p0, Landroid/util/ArrayMap;

    .line 45
    .line 46
    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 47
    .line 48
    .line 49
    move-result-object p0

    .line 50
    check-cast p0, Ljava/util/concurrent/ScheduledExecutorService;

    .line 51
    .line 52
    monitor-exit v3
    :try_end_34
    .catchall {:try_start_29 .. :try_end_34} :catchall_6c

    .line 53
    if-eqz p0, :cond_39

    .line 54
    .line 55
    invoke-interface {p0}, Ljava/util/concurrent/ScheduledExecutorService;->shutdown()V

    .line 56
    .line 57
    .line 58
    :cond_39
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 59
    .line 60
    .line 61
    move-result-wide v2

    .line 62
    const-wide/16 v4, 0x7530

    .line 63
    .line 64
    if-eqz v1, :cond_46

    .line 65
    .line 66
    sget-object p1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 67
    .line 68
    invoke-interface {v1, v4, v5, p1}, Ljava/util/concurrent/ExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z

    .line 69
    .line 70
    .line 71
    :cond_46
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 72
    .line 73
    .line 74
    move-result-wide v6

    .line 75
    sub-long/2addr v6, v2

    .line 76
    sub-long v6, v4, v6

    .line 77
    .line 78
    const-wide/16 v8, 0x0

    .line 79
    .line 80
    if-eqz v0, :cond_5a

    .line 81
    .line 82
    cmp-long p1, v6, v8

    .line 83
    .line 84
    if-lez p1, :cond_5a

    .line 85
    .line 86
    sget-object p1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 87
    .line 88
    invoke-interface {v0, v6, v7, p1}, Ljava/util/concurrent/ExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z

    .line 89
    .line 90
    .line 91
    :cond_5a
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 92
    .line 93
    .line 94
    move-result-wide v0

    .line 95
    sub-long/2addr v0, v2

    .line 96
    sub-long/2addr v4, v0

    .line 97
    if-eqz p0, :cond_6b

    .line 98
    .line 99
    cmp-long p1, v4, v8

    .line 100
    .line 101
    if-lez p1, :cond_6b

    .line 102
    .line 103
    sget-object p1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 104
    .line 105
    invoke-interface {p0, v4, v5, p1}, Ljava/util/concurrent/ScheduledExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z

    .line 106
    .line 107
    .line 108
    :cond_6b
    return-void

    .line 109
    :catchall_6c
    move-exception p0

    .line 110
    :try_start_6d
    monitor-exit v3
    :try_end_6e
    .catchall {:try_start_6d .. :try_end_6e} :catchall_6c

    .line 111
    throw p0

    .line 112
    :catchall_6f
    move-exception p0

    .line 113
    :try_start_70
    monitor-exit v2
    :try_end_71
    .catchall {:try_start_70 .. :try_end_71} :catchall_6f

    .line 114
    throw p0

    .line 115
    :catchall_72
    move-exception p0

    .line 116
    :try_start_73
    monitor-exit v0
    :try_end_74
    .catchall {:try_start_73 .. :try_end_74} :catchall_72

    .line 117
    throw p0
.end method
