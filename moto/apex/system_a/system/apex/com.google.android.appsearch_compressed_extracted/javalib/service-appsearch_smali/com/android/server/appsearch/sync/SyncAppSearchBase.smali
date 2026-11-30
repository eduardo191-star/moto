.class public abstract Lcom/android/server/appsearch/sync/SyncAppSearchBase;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public final mExecutor:Ljava/util/concurrent/Executor;

.field public final mSessionLock:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/util/concurrent/Executor;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/lang/Object;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lcom/android/server/appsearch/sync/SyncAppSearchBase;->mSessionLock:Ljava/lang/Object;

    .line 10
    .line 11
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    check-cast p1, Ljava/util/concurrent/Executor;

    .line 15
    .line 16
    iput-object p1, p0, Lcom/android/server/appsearch/sync/SyncAppSearchBase;->mExecutor:Ljava/util/concurrent/Executor;

    .line 17
    .line 18
    return-void
.end method


# virtual methods
.method public final executeAppSearchBatchResultOperation(Ljava/util/function/Consumer;)Landroid/app/appsearch/AppSearchBatchResult;
    .registers 5

    .line 1
    new-instance v0, Ljava/util/concurrent/CompletableFuture;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-object v1, p0, Lcom/android/server/appsearch/sync/SyncAppSearchBase;->mExecutor:Ljava/util/concurrent/Executor;

    .line 7
    .line 8
    new-instance v2, Lcom/android/server/appsearch/sync/SyncAppSearchBase$$ExternalSyntheticLambda1;

    .line 9
    .line 10
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 11
    .line 12
    .line 13
    iput-object p0, v2, Lcom/android/server/appsearch/sync/SyncAppSearchBase$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/appsearch/sync/SyncAppSearchBase;

    .line 14
    .line 15
    iput-object p1, v2, Lcom/android/server/appsearch/sync/SyncAppSearchBase$$ExternalSyntheticLambda1;->f$1:Ljava/util/function/Consumer;

    .line 16
    .line 17
    iput-object v0, v2, Lcom/android/server/appsearch/sync/SyncAppSearchBase$$ExternalSyntheticLambda1;->f$2:Ljava/util/concurrent/CompletableFuture;

    .line 18
    .line 19
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 20
    .line 21
    .line 22
    invoke-interface {v1, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 23
    .line 24
    .line 25
    :try_start_18
    invoke-virtual {v0}, Ljava/util/concurrent/CompletableFuture;->get()Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    move-result-object p0

    .line 29
    check-cast p0, Landroid/app/appsearch/AppSearchBatchResult;
    :try_end_1e
    .catch Ljava/lang/InterruptedException; {:try_start_18 .. :try_end_1e} :catch_2d
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_18 .. :try_end_1e} :catch_1f

    .line 30
    .line 31
    return-object p0

    .line 32
    :catch_1f
    move-exception p0

    .line 33
    new-instance p1, Landroid/app/appsearch/exceptions/AppSearchException;

    .line 34
    .line 35
    const-string v0, "Error executing operation."

    .line 36
    .line 37
    invoke-virtual {p0}, Ljava/util/concurrent/ExecutionException;->getCause()Ljava/lang/Throwable;

    .line 38
    .line 39
    .line 40
    move-result-object p0

    .line 41
    const/4 v1, 0x1

    .line 42
    invoke-direct {p1, v1, v0, p0}, Landroid/app/appsearch/exceptions/AppSearchException;-><init>(ILjava/lang/String;Ljava/lang/Throwable;)V

    .line 43
    .line 44
    .line 45
    throw p1

    .line 46
    :catch_2d
    move-exception p0

    .line 47
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 48
    .line 49
    .line 50
    move-result-object p1

    .line 51
    invoke-virtual {p1}, Ljava/lang/Thread;->interrupt()V

    .line 52
    .line 53
    .line 54
    new-instance p1, Landroid/app/appsearch/exceptions/AppSearchException;

    .line 55
    .line 56
    const/4 v0, 0x2

    .line 57
    const-string v1, "Operation was interrupted."

    .line 58
    .line 59
    invoke-direct {p1, v0, v1, p0}, Landroid/app/appsearch/exceptions/AppSearchException;-><init>(ILjava/lang/String;Ljava/lang/Throwable;)V

    .line 60
    .line 61
    .line 62
    throw p1
.end method

.method public final executeAppSearchResultOperation(Ljava/util/function/Consumer;)Ljava/lang/Object;
    .registers 4

    .line 1
    new-instance v0, Ljava/util/concurrent/CompletableFuture;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-object p0, p0, Lcom/android/server/appsearch/sync/SyncAppSearchBase;->mExecutor:Ljava/util/concurrent/Executor;

    .line 7
    .line 8
    new-instance v1, Lcom/android/server/appsearch/sync/SyncAppSearchBase$$ExternalSyntheticLambda0;

    .line 9
    .line 10
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 11
    .line 12
    .line 13
    iput-object p1, v1, Lcom/android/server/appsearch/sync/SyncAppSearchBase$$ExternalSyntheticLambda0;->f$0:Ljava/util/function/Consumer;

    .line 14
    .line 15
    iput-object v0, v1, Lcom/android/server/appsearch/sync/SyncAppSearchBase$$ExternalSyntheticLambda0;->f$1:Ljava/util/concurrent/CompletableFuture;

    .line 16
    .line 17
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 18
    .line 19
    .line 20
    invoke-interface {p0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 21
    .line 22
    .line 23
    :try_start_16
    invoke-virtual {v0}, Ljava/util/concurrent/CompletableFuture;->get()Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    check-cast p0, Landroid/app/appsearch/AppSearchResult;

    .line 28
    .line 29
    invoke-virtual {p0}, Landroid/app/appsearch/AppSearchResult;->isSuccess()Z

    .line 30
    .line 31
    .line 32
    move-result p1

    .line 33
    if-eqz p1, :cond_27

    .line 34
    .line 35
    invoke-virtual {p0}, Landroid/app/appsearch/AppSearchResult;->getResultValue()Ljava/lang/Object;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    return-object p0

    .line 40
    :cond_27
    new-instance p1, Landroid/app/appsearch/exceptions/AppSearchException;

    .line 41
    .line 42
    invoke-virtual {p0}, Landroid/app/appsearch/AppSearchResult;->getResultCode()I

    .line 43
    .line 44
    .line 45
    move-result v0

    .line 46
    invoke-virtual {p0}, Landroid/app/appsearch/AppSearchResult;->getErrorMessage()Ljava/lang/String;

    .line 47
    .line 48
    .line 49
    move-result-object p0

    .line 50
    invoke-direct {p1, v0, p0}, Landroid/app/appsearch/exceptions/AppSearchException;-><init>(ILjava/lang/String;)V

    .line 51
    .line 52
    .line 53
    throw p1
    :try_end_35
    .catch Ljava/lang/InterruptedException; {:try_start_16 .. :try_end_35} :catch_43
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_16 .. :try_end_35} :catch_35

    .line 54
    :catch_35
    move-exception p0

    .line 55
    new-instance p1, Landroid/app/appsearch/exceptions/AppSearchException;

    .line 56
    .line 57
    const-string v0, "Error executing operation."

    .line 58
    .line 59
    invoke-virtual {p0}, Ljava/util/concurrent/ExecutionException;->getCause()Ljava/lang/Throwable;

    .line 60
    .line 61
    .line 62
    move-result-object p0

    .line 63
    const/4 v1, 0x1

    .line 64
    invoke-direct {p1, v1, v0, p0}, Landroid/app/appsearch/exceptions/AppSearchException;-><init>(ILjava/lang/String;Ljava/lang/Throwable;)V

    .line 65
    .line 66
    .line 67
    throw p1

    .line 68
    :catch_43
    move-exception p0

    .line 69
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 70
    .line 71
    .line 72
    move-result-object p1

    .line 73
    invoke-virtual {p1}, Ljava/lang/Thread;->interrupt()V

    .line 74
    .line 75
    .line 76
    new-instance p1, Landroid/app/appsearch/exceptions/AppSearchException;

    .line 77
    .line 78
    const/4 v0, 0x2

    .line 79
    const-string v1, "Operation was interrupted."

    .line 80
    .line 81
    invoke-direct {p1, v0, v1, p0}, Landroid/app/appsearch/exceptions/AppSearchException;-><init>(ILjava/lang/String;Ljava/lang/Throwable;)V

    .line 82
    .line 83
    .line 84
    throw p1
.end method
