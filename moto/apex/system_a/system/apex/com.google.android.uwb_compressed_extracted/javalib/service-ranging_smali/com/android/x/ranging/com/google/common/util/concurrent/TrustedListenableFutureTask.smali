.class Lcom/android/x/ranging/com/google/common/util/concurrent/TrustedListenableFutureTask;
.super Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture$TrustedFuture;
.source "TrustedListenableFutureTask.java"

# interfaces
.implements Ljava/util/concurrent/RunnableFuture;


# instance fields
.field private volatile task:Lcom/android/x/ranging/com/google/common/util/concurrent/InterruptibleTask;


# direct methods
.method constructor <init>(Ljava/util/concurrent/Callable;)V
    .registers 3

    .line 70
    invoke-direct {p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture$TrustedFuture;-><init>()V

    .line 71
    new-instance v0, Lcom/android/x/ranging/com/google/common/util/concurrent/TrustedListenableFutureTask$TrustedFutureInterruptibleTask;

    invoke-direct {v0, p0, p1}, Lcom/android/x/ranging/com/google/common/util/concurrent/TrustedListenableFutureTask$TrustedFutureInterruptibleTask;-><init>(Lcom/android/x/ranging/com/google/common/util/concurrent/TrustedListenableFutureTask;Ljava/util/concurrent/Callable;)V

    iput-object v0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/TrustedListenableFutureTask;->task:Lcom/android/x/ranging/com/google/common/util/concurrent/InterruptibleTask;

    return-void
.end method

.method static create(Ljava/lang/Runnable;Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/util/concurrent/TrustedListenableFutureTask;
    .registers 3

    .line 58
    new-instance v0, Lcom/android/x/ranging/com/google/common/util/concurrent/TrustedListenableFutureTask;

    invoke-static {p0, p1}, Ljava/util/concurrent/Executors;->callable(Ljava/lang/Runnable;Ljava/lang/Object;)Ljava/util/concurrent/Callable;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/TrustedListenableFutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    return-object v0
.end method

.method static create(Ljava/util/concurrent/Callable;)Lcom/android/x/ranging/com/google/common/util/concurrent/TrustedListenableFutureTask;
    .registers 2

    .line 44
    new-instance v0, Lcom/android/x/ranging/com/google/common/util/concurrent/TrustedListenableFutureTask;

    invoke-direct {v0, p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/TrustedListenableFutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    return-object v0
.end method


# virtual methods
.method protected afterDone()V
    .registers 2

    .line 93
    invoke-super {p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->afterDone()V

    .line 95
    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->wasInterrupted()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 96
    iget-object v0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/TrustedListenableFutureTask;->task:Lcom/android/x/ranging/com/google/common/util/concurrent/InterruptibleTask;

    if-eqz v0, :cond_10

    .line 98
    invoke-virtual {v0}, Lcom/android/x/ranging/com/google/common/util/concurrent/InterruptibleTask;->interruptTask()V

    :cond_10
    const/4 v0, 0x0

    .line 102
    iput-object v0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/TrustedListenableFutureTask;->task:Lcom/android/x/ranging/com/google/common/util/concurrent/InterruptibleTask;

    return-void
.end method

.method protected pendingToString()Ljava/lang/String;
    .registers 3

    .line 108
    iget-object v0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/TrustedListenableFutureTask;->task:Lcom/android/x/ranging/com/google/common/util/concurrent/InterruptibleTask;

    if-eqz v0, :cond_18

    .line 110
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "task=["

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, "]"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 112
    :cond_18
    invoke-super {p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->pendingToString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public run()V
    .registers 2

    .line 80
    iget-object v0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/TrustedListenableFutureTask;->task:Lcom/android/x/ranging/com/google/common/util/concurrent/InterruptibleTask;

    if-eqz v0, :cond_7

    .line 82
    invoke-virtual {v0}, Lcom/android/x/ranging/com/google/common/util/concurrent/InterruptibleTask;->run()V

    :cond_7
    const/4 v0, 0x0

    .line 88
    iput-object v0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/TrustedListenableFutureTask;->task:Lcom/android/x/ranging/com/google/common/util/concurrent/InterruptibleTask;

    return-void
.end method
