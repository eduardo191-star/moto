.class final Lcom/android/x/ranging/com/google/common/util/concurrent/ForwardingFluentFuture;
.super Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;
.source "ForwardingFluentFuture.java"


# instance fields
.field private final delegate:Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;


# direct methods
.method constructor <init>(Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;)V
    .registers 2

    .line 41
    invoke-direct {p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;-><init>()V

    .line 42
    invoke-static {p1}, Lcom/android/x/ranging/com/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    iput-object p1, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/ForwardingFluentFuture;->delegate:Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    return-void
.end method


# virtual methods
.method public addListener(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V
    .registers 3

    .line 47
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/ForwardingFluentFuture;->delegate:Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    invoke-interface {p0, p1, p2}, Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;->addListener(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    return-void
.end method

.method public cancel(Z)Z
    .registers 2

    .line 52
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/ForwardingFluentFuture;->delegate:Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    invoke-interface {p0, p1}, Ljava/util/concurrent/Future;->cancel(Z)Z

    move-result p0

    return p0
.end method

.method public get()Ljava/lang/Object;
    .registers 1

    .line 68
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/ForwardingFluentFuture;->delegate:Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    invoke-interface {p0}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;
    .registers 4

    .line 75
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/ForwardingFluentFuture;->delegate:Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    invoke-interface {p0, p1, p2, p3}, Ljava/util/concurrent/Future;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public isCancelled()Z
    .registers 1

    .line 57
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/ForwardingFluentFuture;->delegate:Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    invoke-interface {p0}, Ljava/util/concurrent/Future;->isCancelled()Z

    move-result p0

    return p0
.end method

.method public isDone()Z
    .registers 1

    .line 62
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/ForwardingFluentFuture;->delegate:Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    invoke-interface {p0}, Ljava/util/concurrent/Future;->isDone()Z

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 1

    .line 80
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/ForwardingFluentFuture;->delegate:Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
