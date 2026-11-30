.class public abstract Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;
.super Lcom/android/x/ranging/com/google/common/util/concurrent/GwtFluentFutureCatchingSpecialization;
.source "FluentFuture.java"


# direct methods
.method constructor <init>()V
    .registers 1

    .line 122
    invoke-direct {p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/GwtFluentFutureCatchingSpecialization;-><init>()V

    return-void
.end method

.method public static from(Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;)Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;
    .registers 2

    .line 132
    instance-of v0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;

    if-eqz v0, :cond_7

    .line 133
    check-cast p0, Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;

    return-object p0

    .line 134
    :cond_7
    new-instance v0, Lcom/android/x/ranging/com/google/common/util/concurrent/ForwardingFluentFuture;

    invoke-direct {v0, p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/ForwardingFluentFuture;-><init>(Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;)V

    return-object v0
.end method


# virtual methods
.method public final addCallback(Lcom/android/x/ranging/com/google/common/util/concurrent/FutureCallback;Ljava/util/concurrent/Executor;)V
    .registers 3

    .line 394
    invoke-static {p0, p1, p2}, Lcom/android/x/ranging/com/google/common/util/concurrent/Futures;->addCallback(Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;Lcom/android/x/ranging/com/google/common/util/concurrent/FutureCallback;Ljava/util/concurrent/Executor;)V

    return-void
.end method

.method public final transform(Lcom/android/x/ranging/com/google/common/base/Function;Ljava/util/concurrent/Executor;)Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;
    .registers 3

    .line 353
    invoke-static {p0, p1, p2}, Lcom/android/x/ranging/com/google/common/util/concurrent/Futures;->transform(Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;Lcom/android/x/ranging/com/google/common/base/Function;Ljava/util/concurrent/Executor;)Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    move-result-object p0

    check-cast p0, Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;

    return-object p0
.end method

.method public final transformAsync(Lcom/android/x/ranging/com/google/common/util/concurrent/AsyncFunction;Ljava/util/concurrent/Executor;)Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;
    .registers 3

    .line 316
    invoke-static {p0, p1, p2}, Lcom/android/x/ranging/com/google/common/util/concurrent/Futures;->transformAsync(Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;Lcom/android/x/ranging/com/google/common/util/concurrent/AsyncFunction;Ljava/util/concurrent/Executor;)Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    move-result-object p0

    check-cast p0, Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;

    return-object p0
.end method

.method public final withTimeout(JLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/ScheduledExecutorService;)Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;
    .registers 5

    .line 272
    invoke-static {p0, p1, p2, p3, p4}, Lcom/android/x/ranging/com/google/common/util/concurrent/Futures;->withTimeout(Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;JLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/ScheduledExecutorService;)Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    move-result-object p0

    check-cast p0, Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;

    return-object p0
.end method
