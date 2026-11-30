.class abstract Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture$CombinedFutureInterruptibleTask;
.super Lcom/android/x/ranging/com/google/common/util/concurrent/InterruptibleTask;
.source "CombinedFuture.java"


# instance fields
.field private final listenerExecutor:Ljava/util/concurrent/Executor;

.field final synthetic this$0:Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture;


# direct methods
.method constructor <init>(Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture;Ljava/util/concurrent/Executor;)V
    .registers 3

    .line 98
    iput-object p1, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture$CombinedFutureInterruptibleTask;->this$0:Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture;

    invoke-direct {p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/InterruptibleTask;-><init>()V

    .line 99
    invoke-static {p2}, Lcom/android/x/ranging/com/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/concurrent/Executor;

    iput-object p1, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture$CombinedFutureInterruptibleTask;->listenerExecutor:Ljava/util/concurrent/Executor;

    return-void
.end method


# virtual methods
.method final afterRanInterruptiblyFailure(Ljava/lang/Throwable;)V
    .registers 4

    .line 136
    iget-object v0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture$CombinedFutureInterruptibleTask;->this$0:Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture;

    const/4 v1, 0x0

    # setter for: Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture;->task:Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture$CombinedFutureInterruptibleTask;
    invoke-static {v0, v1}, Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture;->access$002(Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture;Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture$CombinedFutureInterruptibleTask;)Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture$CombinedFutureInterruptibleTask;

    .line 138
    instance-of v0, p1, Ljava/util/concurrent/ExecutionException;

    if-eqz v0, :cond_16

    .line 143
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture$CombinedFutureInterruptibleTask;->this$0:Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture;

    check-cast p1, Ljava/util/concurrent/ExecutionException;

    invoke-virtual {p1}, Ljava/util/concurrent/ExecutionException;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->setException(Ljava/lang/Throwable;)Z

    return-void

    .line 144
    :cond_16
    instance-of v0, p1, Ljava/util/concurrent/CancellationException;

    .line 147
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture$CombinedFutureInterruptibleTask;->this$0:Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture;

    if-eqz v0, :cond_21

    const/4 p1, 0x0

    .line 145
    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$TrustedFuture;->cancel(Z)Z

    return-void

    .line 147
    :cond_21
    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->setException(Ljava/lang/Throwable;)Z

    return-void
.end method

.method final afterRanInterruptiblySuccess(Ljava/lang/Object;)V
    .registers 4

    .line 128
    iget-object v0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture$CombinedFutureInterruptibleTask;->this$0:Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture;

    const/4 v1, 0x0

    # setter for: Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture;->task:Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture$CombinedFutureInterruptibleTask;
    invoke-static {v0, v1}, Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture;->access$002(Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture;Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture$CombinedFutureInterruptibleTask;)Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture$CombinedFutureInterruptibleTask;

    .line 130
    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture$CombinedFutureInterruptibleTask;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method final execute()V
    .registers 2

    .line 109
    :try_start_0
    iget-object v0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture$CombinedFutureInterruptibleTask;->listenerExecutor:Ljava/util/concurrent/Executor;

    invoke-interface {v0, p0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_5
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception v0

    .line 111
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture$CombinedFutureInterruptibleTask;->this$0:Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture;

    invoke-virtual {p0, v0}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->setException(Ljava/lang/Throwable;)Z

    return-void
.end method

.method final isDone()Z
    .registers 1

    .line 104
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture$CombinedFutureInterruptibleTask;->this$0:Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture;

    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$TrustedFuture;->isDone()Z

    move-result p0

    return p0
.end method

.method abstract setValue(Ljava/lang/Object;)V
.end method
