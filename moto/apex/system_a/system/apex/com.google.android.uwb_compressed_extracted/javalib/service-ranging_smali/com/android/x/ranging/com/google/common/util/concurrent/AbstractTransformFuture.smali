.class abstract Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractTransformFuture;
.super Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture$TrustedFuture;
.source "AbstractTransformFuture.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field function:Ljava/lang/Object;

.field inputFuture:Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;


# direct methods
.method constructor <init>(Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;Ljava/lang/Object;)V
    .registers 3

    .line 68
    invoke-direct {p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture$TrustedFuture;-><init>()V

    .line 69
    invoke-static {p1}, Lcom/android/x/ranging/com/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    iput-object p1, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractTransformFuture;->inputFuture:Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    .line 70
    invoke-static {p2}, Lcom/android/x/ranging/com/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractTransformFuture;->function:Ljava/lang/Object;

    return-void
.end method

.method static create(Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;Lcom/android/x/ranging/com/google/common/base/Function;Ljava/util/concurrent/Executor;)Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;
    .registers 4

    .line 55
    invoke-static {p1}, Lcom/android/x/ranging/com/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    new-instance v0, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractTransformFuture$TransformFuture;

    invoke-direct {v0, p0, p1}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractTransformFuture$TransformFuture;-><init>(Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;Lcom/android/x/ranging/com/google/common/base/Function;)V

    .line 57
    invoke-static {p2, v0}, Lcom/android/x/ranging/com/google/common/util/concurrent/MoreExecutors;->rejectionPropagatingExecutor(Ljava/util/concurrent/Executor;Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;)Ljava/util/concurrent/Executor;

    move-result-object p1

    invoke-interface {p0, v0, p1}, Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;->addListener(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    return-object v0
.end method

.method static createAsync(Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;Lcom/android/x/ranging/com/google/common/util/concurrent/AsyncFunction;Ljava/util/concurrent/Executor;)Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;
    .registers 4

    .line 47
    invoke-static {p2}, Lcom/android/x/ranging/com/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 48
    new-instance v0, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractTransformFuture$AsyncTransformFuture;

    invoke-direct {v0, p0, p1}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractTransformFuture$AsyncTransformFuture;-><init>(Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;Lcom/android/x/ranging/com/google/common/util/concurrent/AsyncFunction;)V

    .line 49
    invoke-static {p2, v0}, Lcom/android/x/ranging/com/google/common/util/concurrent/MoreExecutors;->rejectionPropagatingExecutor(Ljava/util/concurrent/Executor;Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;)Ljava/util/concurrent/Executor;

    move-result-object p1

    invoke-interface {p0, v0, p1}, Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;->addListener(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    return-object v0
.end method


# virtual methods
.method protected final afterDone()V
    .registers 2

    .line 189
    iget-object v0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractTransformFuture;->inputFuture:Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    invoke-virtual {p0, v0}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->maybePropagateCancellationTo(Ljava/util/concurrent/Future;)V

    const/4 v0, 0x0

    .line 190
    iput-object v0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractTransformFuture;->inputFuture:Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    .line 191
    iput-object v0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractTransformFuture;->function:Ljava/lang/Object;

    return-void
.end method

.method abstract doTransform(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
.end method

.method protected pendingToString()Ljava/lang/String;
    .registers 5

    .line 197
    iget-object v0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractTransformFuture;->inputFuture:Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    .line 198
    iget-object v1, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractTransformFuture;->function:Ljava/lang/Object;

    .line 199
    invoke-super {p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->pendingToString()Ljava/lang/String;

    move-result-object p0

    if-eqz v0, :cond_1e

    .line 202
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "inputFuture=["

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, "], "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_20

    .line 201
    :cond_1e
    const-string v0, ""

    :goto_20
    if-eqz v1, :cond_3c

    .line 205
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "function=["

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, "]"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3c
    if-eqz p0, :cond_43

    .line 207
    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_43
    const/4 p0, 0x0

    return-object p0
.end method

.method public final run()V
    .registers 7

    .line 76
    iget-object v0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractTransformFuture;->inputFuture:Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    .line 77
    iget-object v1, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractTransformFuture;->function:Ljava/lang/Object;

    .line 78
    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture$TrustedFuture;->isCancelled()Z

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-nez v0, :cond_e

    move v5, v3

    goto :goto_f

    :cond_e
    move v5, v4

    :goto_f
    or-int/2addr v2, v5

    if-nez v1, :cond_13

    goto :goto_14

    :cond_13
    move v3, v4

    :goto_14
    or-int/2addr v2, v3

    if-eqz v2, :cond_18

    return-void

    :cond_18
    const/4 v2, 0x0

    .line 81
    iput-object v2, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractTransformFuture;->inputFuture:Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    .line 83
    invoke-interface {v0}, Ljava/util/concurrent/Future;->isCancelled()Z

    move-result v3

    if-eqz v3, :cond_25

    .line 86
    invoke-virtual {p0, v0}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->setFuture(Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;)Z

    return-void

    .line 100
    :cond_25
    :try_start_25
    invoke-static {v0}, Lcom/android/x/ranging/com/google/common/util/concurrent/Futures;->getDone(Ljava/util/concurrent/Future;)Ljava/lang/Object;

    move-result-object v0
    :try_end_29
    .catch Ljava/util/concurrent/CancellationException; {:try_start_25 .. :try_end_29} :catch_54
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_25 .. :try_end_29} :catch_4b
    .catch Ljava/lang/Exception; {:try_start_25 .. :try_end_29} :catch_46
    .catch Ljava/lang/Error; {:try_start_25 .. :try_end_29} :catch_41

    .line 129
    :try_start_29
    invoke-virtual {p0, v1, v0}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractTransformFuture;->doTransform(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_2d
    .catchall {:try_start_29 .. :try_end_2d} :catchall_33

    .line 136
    iput-object v2, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractTransformFuture;->function:Ljava/lang/Object;

    .line 175
    invoke-virtual {p0, v0}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractTransformFuture;->setResult(Ljava/lang/Object;)V

    return-void

    :catchall_33
    move-exception v0

    .line 131
    :try_start_34
    invoke-static {v0}, Lcom/android/x/ranging/com/google/common/util/concurrent/Platform;->restoreInterruptIfIsInterruptedException(Ljava/lang/Throwable;)V

    .line 133
    invoke-virtual {p0, v0}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->setException(Ljava/lang/Throwable;)Z
    :try_end_3a
    .catchall {:try_start_34 .. :try_end_3a} :catchall_3d

    .line 136
    iput-object v2, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractTransformFuture;->function:Ljava/lang/Object;

    return-void

    :catchall_3d
    move-exception v0

    iput-object v2, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractTransformFuture;->function:Ljava/lang/Object;

    .line 137
    throw v0

    :catch_41
    move-exception v0

    .line 123
    invoke-virtual {p0, v0}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->setException(Ljava/lang/Throwable;)Z

    return-void

    :catch_46
    move-exception v0

    .line 115
    invoke-virtual {p0, v0}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->setException(Ljava/lang/Throwable;)Z

    return-void

    :catch_4b
    move-exception v0

    .line 111
    invoke-virtual {v0}, Ljava/util/concurrent/ExecutionException;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->setException(Ljava/lang/Throwable;)Z

    return-void

    .line 107
    :catch_54
    invoke-virtual {p0, v4}, Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture$TrustedFuture;->cancel(Z)Z

    return-void
.end method

.method abstract setResult(Ljava/lang/Object;)V
.end method
