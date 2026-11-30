.class public abstract Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractListeningExecutorService;
.super Ljava/util/concurrent/AbstractExecutorService;
.source "AbstractListeningExecutorService.java"

# interfaces
.implements Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;
.implements Ljava/lang/AutoCloseable;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 41
    invoke-direct {p0}, Ljava/util/concurrent/AbstractExecutorService;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic close()V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractListeningExecutorService$$ExternalSyntheticAutoCloseableForwarder0;->m(Ljava/util/concurrent/ExecutorService;)V

    return-void
.end method

.method protected final newTaskFor(Ljava/lang/Runnable;Ljava/lang/Object;)Ljava/util/concurrent/RunnableFuture;
    .registers 3

    .line 51
    invoke-static {p1, p2}, Lcom/android/x/ranging/com/google/common/util/concurrent/TrustedListenableFutureTask;->create(Ljava/lang/Runnable;Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/util/concurrent/TrustedListenableFutureTask;

    move-result-object p0

    return-object p0
.end method

.method protected final newTaskFor(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/RunnableFuture;
    .registers 2

    .line 60
    invoke-static {p1}, Lcom/android/x/ranging/com/google/common/util/concurrent/TrustedListenableFutureTask;->create(Ljava/util/concurrent/Callable;)Lcom/android/x/ranging/com/google/common/util/concurrent/TrustedListenableFutureTask;

    move-result-object p0

    return-object p0
.end method

.method public submit(Ljava/lang/Runnable;)Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;
    .registers 2

    .line 66
    invoke-super {p0, p1}, Ljava/util/concurrent/AbstractExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object p0

    check-cast p0, Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    return-object p0
.end method

.method public submit(Ljava/lang/Runnable;Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;
    .registers 3

    .line 73
    invoke-super {p0, p1, p2}, Ljava/util/concurrent/AbstractExecutorService;->submit(Ljava/lang/Runnable;Ljava/lang/Object;)Ljava/util/concurrent/Future;

    move-result-object p0

    check-cast p0, Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    return-object p0
.end method

.method public submit(Ljava/util/concurrent/Callable;)Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;
    .registers 2

    .line 79
    invoke-super {p0, p1}, Ljava/util/concurrent/AbstractExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object p0

    check-cast p0, Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    return-object p0
.end method

.method public bridge synthetic submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;
    .registers 2

    .line 37
    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractListeningExecutorService;->submit(Ljava/lang/Runnable;)Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic submit(Ljava/lang/Runnable;Ljava/lang/Object;)Ljava/util/concurrent/Future;
    .registers 3

    .line 37
    invoke-virtual {p0, p1, p2}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractListeningExecutorService;->submit(Ljava/lang/Runnable;Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;
    .registers 2

    .line 37
    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractListeningExecutorService;->submit(Ljava/util/concurrent/Callable;)Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    move-result-object p0

    return-object p0
.end method
