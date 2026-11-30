.class final Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture;
.super Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFuture;
.source "CombinedFuture.java"


# instance fields
.field private task:Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture$CombinedFutureInterruptibleTask;


# direct methods
.method constructor <init>(Lcom/android/x/ranging/com/google/common/collect/ImmutableCollection;ZLjava/util/concurrent/Executor;Ljava/util/concurrent/Callable;)V
    .registers 6

    const/4 v0, 0x0

    .line 54
    invoke-direct {p0, p1, p2, v0}, Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFuture;-><init>(Lcom/android/x/ranging/com/google/common/collect/ImmutableCollection;ZZ)V

    .line 55
    new-instance p1, Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture$CallableInterruptibleTask;

    invoke-direct {p1, p0, p4, p3}, Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture$CallableInterruptibleTask;-><init>(Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture;Ljava/util/concurrent/Callable;Ljava/util/concurrent/Executor;)V

    iput-object p1, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture;->task:Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture$CombinedFutureInterruptibleTask;

    .line 56
    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFuture;->init()V

    return-void
.end method

.method static synthetic access$002(Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture;Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture$CombinedFutureInterruptibleTask;)Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture$CombinedFutureInterruptibleTask;
    .registers 2

    .line 35
    iput-object p1, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture;->task:Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture$CombinedFutureInterruptibleTask;

    return-object p1
.end method


# virtual methods
.method collectOneValue(ILjava/lang/Object;)V
    .registers 3

    .line 0
    return-void
.end method

.method handleAllCompleted()V
    .registers 1

    .line 64
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture;->task:Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture$CombinedFutureInterruptibleTask;

    if-eqz p0, :cond_7

    .line 66
    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture$CombinedFutureInterruptibleTask;->execute()V

    :cond_7
    return-void
.end method

.method protected interruptTask()V
    .registers 1

    .line 87
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture;->task:Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture$CombinedFutureInterruptibleTask;

    if-eqz p0, :cond_7

    .line 89
    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/InterruptibleTask;->interruptTask()V

    :cond_7
    return-void
.end method

.method releaseResources(Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFuture$ReleaseResourcesReason;)V
    .registers 3

    .line 72
    invoke-super {p0, p1}, Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFuture;->releaseResources(Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFuture$ReleaseResourcesReason;)V

    .line 80
    sget-object v0, Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFuture$ReleaseResourcesReason;->OUTPUT_FUTURE_DONE:Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFuture$ReleaseResourcesReason;

    if-ne p1, v0, :cond_a

    const/4 p1, 0x0

    .line 81
    iput-object p1, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture;->task:Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture$CombinedFutureInterruptibleTask;

    :cond_a
    return-void
.end method
