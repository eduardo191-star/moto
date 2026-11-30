.class public Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;
.super Ljava/lang/Object;
.source "OpAsyncCallbackRunner.java"


# instance fields
.field private mActive:Z

.field private mOpCompleter:Lcom/android/x/ranging/androidx/concurrent/futures/CallbackToFutureAdapter$Completer;

.field private mOperationTimeoutMillis:I

.field private mResult:Ljava/lang/Object;


# direct methods
.method public static synthetic $r8$lambda$k1XVNZuFesIHTA9_KZSPmY7YIYE(Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;Ljava/lang/Runnable;Ljava/lang/String;Lcom/android/x/ranging/androidx/concurrent/futures/CallbackToFutureAdapter$Completer;)Ljava/lang/Object;
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->lambda$execOperation$0(Ljava/lang/Runnable;Ljava/lang/String;Lcom/android/x/ranging/androidx/concurrent/futures/CallbackToFutureAdapter$Completer;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>()V
    .registers 2

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0xbb8

    .line 48
    iput v0, p0, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->mOperationTimeoutMillis:I

    const/4 v0, 0x0

    .line 54
    iput-boolean v0, p0, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->mActive:Z

    return-void
.end method

.method private synthetic lambda$execOperation$0(Ljava/lang/Runnable;Ljava/lang/String;Lcom/android/x/ranging/androidx/concurrent/futures/CallbackToFutureAdapter$Completer;)Ljava/lang/Object;
    .registers 4

    .line 104
    iput-object p3, p0, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->mOpCompleter:Lcom/android/x/ranging/androidx/concurrent/futures/CallbackToFutureAdapter$Completer;

    .line 105
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 106
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Async "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public complete(Ljava/lang/Object;)V
    .registers 3

    .line 63
    iget-boolean v0, p0, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->mActive:Z

    if-eqz v0, :cond_e

    .line 66
    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->mOpCompleter:Lcom/android/x/ranging/androidx/concurrent/futures/CallbackToFutureAdapter$Completer;

    if-eqz v0, :cond_d

    .line 68
    invoke-virtual {v0, p1}, Lcom/android/x/ranging/androidx/concurrent/futures/CallbackToFutureAdapter$Completer;->set(Ljava/lang/Object;)Z

    .line 69
    iput-object p1, p0, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->mResult:Ljava/lang/Object;

    :cond_d
    return-void

    .line 64
    :cond_e
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Calling complete() without active operation."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public declared-synchronized completeIfActive(Ljava/lang/Object;)V
    .registers 3

    monitor-enter p0

    .line 75
    :try_start_1
    iget-boolean v0, p0, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->mActive:Z
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_11

    if-nez v0, :cond_7

    .line 76
    monitor-exit p0

    return-void

    .line 78
    :cond_7
    :try_start_7
    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->mOpCompleter:Lcom/android/x/ranging/androidx/concurrent/futures/CallbackToFutureAdapter$Completer;

    if-eqz v0, :cond_13

    .line 80
    invoke-virtual {v0, p1}, Lcom/android/x/ranging/androidx/concurrent/futures/CallbackToFutureAdapter$Completer;->set(Ljava/lang/Object;)Z

    .line 81
    iput-object p1, p0, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->mResult:Ljava/lang/Object;
    :try_end_10
    .catchall {:try_start_7 .. :try_end_10} :catchall_11

    goto :goto_13

    :catchall_11
    move-exception p1

    goto :goto_15

    .line 83
    :cond_13
    :goto_13
    monitor-exit p0

    return-void

    :goto_15
    :try_start_15
    monitor-exit p0
    :try_end_16
    .catchall {:try_start_15 .. :try_end_16} :catchall_11

    throw p1
.end method

.method public execOperation(Ljava/lang/Runnable;Ljava/lang/String;)Z
    .registers 10

    .line 96
    const-string v0, "UwbBackend"

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->mResult:Ljava/lang/Object;

    .line 97
    iget-boolean v2, p0, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->mActive:Z

    if-nez v2, :cond_5d

    const/4 v2, 0x1

    .line 100
    iput-boolean v2, p0, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->mActive:Z

    .line 101
    new-instance v3, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, p1, p2}, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner$$ExternalSyntheticLambda0;-><init>(Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 102
    invoke-static {v3}, Lcom/android/x/ranging/androidx/concurrent/futures/CallbackToFutureAdapter;->getFuture(Lcom/android/x/ranging/androidx/concurrent/futures/CallbackToFutureAdapter$Resolver;)Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    move-result-object p1

    const/4 v3, 0x0

    .line 109
    :try_start_16
    iget v4, p0, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->mOperationTimeoutMillis:I

    int-to-long v4, v4

    sget-object v6, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {p1, v4, v5, v6}, Ljava/util/concurrent/Future;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->mResult:Ljava/lang/Object;
    :try_end_21
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_16 .. :try_end_21} :catch_2e
    .catch Ljava/lang/InterruptedException; {:try_start_16 .. :try_end_21} :catch_42
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_16 .. :try_end_21} :catch_2c
    .catchall {:try_start_16 .. :try_end_21} :catchall_2a

    if-eqz p1, :cond_24

    goto :goto_25

    :cond_24
    move v2, v3

    .line 121
    :goto_25
    iput-object v1, p0, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->mOpCompleter:Lcom/android/x/ranging/androidx/concurrent/futures/CallbackToFutureAdapter$Completer;

    .line 122
    iput-boolean v3, p0, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->mActive:Z

    return v2

    :catchall_2a
    move-exception p1

    goto :goto_58

    :catch_2c
    move-exception p1

    goto :goto_30

    :catch_2e
    move-exception p1

    goto :goto_4a

    .line 118
    :goto_30
    :try_start_30
    const-string v2, "ExecutionException in Op %s"

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {v2, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3d
    .catchall {:try_start_30 .. :try_end_3d} :catchall_2a

    .line 121
    :goto_3d
    iput-object v1, p0, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->mOpCompleter:Lcom/android/x/ranging/androidx/concurrent/futures/CallbackToFutureAdapter$Completer;

    .line 122
    iput-boolean v3, p0, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->mActive:Z

    return v3

    .line 115
    :catch_42
    :try_start_42
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Thread;->interrupt()V

    goto :goto_3d

    .line 112
    :goto_4a
    const-string v2, "Callback timeout in Op %s"

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {v2, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_57
    .catchall {:try_start_42 .. :try_end_57} :catchall_2a

    goto :goto_3d

    .line 121
    :goto_58
    iput-object v1, p0, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->mOpCompleter:Lcom/android/x/ranging/androidx/concurrent/futures/CallbackToFutureAdapter$Completer;

    .line 122
    iput-boolean v3, p0, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->mActive:Z

    .line 123
    throw p1

    .line 98
    :cond_5d
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Calling execOperation() while operation is running."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public getResult()Ljava/lang/Object;
    .registers 1

    .line 87
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->mResult:Ljava/lang/Object;

    return-object p0
.end method

.method public isActive()Z
    .registers 1

    .line 127
    iget-boolean p0, p0, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->mActive:Z

    return p0
.end method

.method public setOperationTimeoutMillis(I)V
    .registers 2

    .line 58
    iput p1, p0, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->mOperationTimeoutMillis:I

    return-void
.end method
