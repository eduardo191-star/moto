.class public abstract Lcom/android/x/ranging/com/google/common/util/concurrent/MoreExecutors;
.super Ljava/lang/Object;
.source "MoreExecutors.java"


# direct methods
.method public static directExecutor()Ljava/util/concurrent/Executor;
    .registers 1

    .line 333
    sget-object v0, Lcom/android/x/ranging/com/google/common/util/concurrent/DirectExecutor;->INSTANCE:Lcom/android/x/ranging/com/google/common/util/concurrent/DirectExecutor;

    return-object v0
.end method

.method public static listeningDecorator(Ljava/util/concurrent/ExecutorService;)Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;
    .registers 2

    .line 403
    instance-of v0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;

    if-eqz v0, :cond_7

    .line 404
    check-cast p0, Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;

    return-object p0

    .line 405
    :cond_7
    instance-of v0, p0, Ljava/util/concurrent/ScheduledExecutorService;

    if-eqz v0, :cond_13

    .line 406
    new-instance v0, Lcom/android/x/ranging/com/google/common/util/concurrent/MoreExecutors$ScheduledListeningDecorator;

    check-cast p0, Ljava/util/concurrent/ScheduledExecutorService;

    invoke-direct {v0, p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/MoreExecutors$ScheduledListeningDecorator;-><init>(Ljava/util/concurrent/ScheduledExecutorService;)V

    return-object v0

    .line 407
    :cond_13
    new-instance v0, Lcom/android/x/ranging/com/google/common/util/concurrent/MoreExecutors$ListeningDecorator;

    invoke-direct {v0, p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/MoreExecutors$ListeningDecorator;-><init>(Ljava/util/concurrent/ExecutorService;)V

    return-object v0
.end method

.method static rejectionPropagatingExecutor(Ljava/util/concurrent/Executor;Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;)Ljava/util/concurrent/Executor;
    .registers 3

    .line 932
    invoke-static {p0}, Lcom/android/x/ranging/com/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 933
    invoke-static {p1}, Lcom/android/x/ranging/com/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 934
    invoke-static {}, Lcom/android/x/ranging/com/google/common/util/concurrent/MoreExecutors;->directExecutor()Ljava/util/concurrent/Executor;

    move-result-object v0

    if-ne p0, v0, :cond_d

    return-object p0

    .line 938
    :cond_d
    new-instance v0, Lcom/android/x/ranging/com/google/common/util/concurrent/MoreExecutors$5;

    invoke-direct {v0, p0, p1}, Lcom/android/x/ranging/com/google/common/util/concurrent/MoreExecutors$5;-><init>(Ljava/util/concurrent/Executor;Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;)V

    return-object v0
.end method
