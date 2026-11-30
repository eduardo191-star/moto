.class public Landroid/net/http/internal/org/chromium/base/task/SequencedTaskRunnerImpl;
.super Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;
.source "SequencedTaskRunnerImpl.java"

# interfaces
.implements Landroid/net/http/internal/org/chromium/base/task/SequencedTaskRunner;


# instance fields
.field private final blacklist mPendingTasks:Ljava/util/concurrent/atomic/AtomicInteger;

.field private volatile blacklist mReadyToCreateNativeTaskRunner:Z


# direct methods
.method constructor blacklist <init>(I)V
    .registers 4
    .param p1, "traits"    # I

    .line 25
    const-string v0, "SequencedTaskRunnerImpl"

    const/4 v1, 0x1

    invoke-direct {p0, p1, v0, v1}, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;-><init>(ILjava/lang/String;I)V

    .line 17
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/base/task/SequencedTaskRunnerImpl;->mPendingTasks:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 26
    return-void
.end method


# virtual methods
.method blacklist initNativeTaskRunner()V
    .registers 2

    .line 51
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/net/http/internal/org/chromium/base/task/SequencedTaskRunnerImpl;->mReadyToCreateNativeTaskRunner:Z

    .line 58
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/task/SequencedTaskRunnerImpl;->mPendingTasks:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    move-result v0

    if-nez v0, :cond_e

    .line 59
    invoke-super {p0}, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->initNativeTaskRunner()V

    .line 61
    :cond_e
    return-void
.end method

.method protected blacklist runPreNativeTask()V
    .registers 2

    .line 37
    invoke-super {p0}, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->runPreNativeTask()V

    .line 38
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/task/SequencedTaskRunnerImpl;->mPendingTasks:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    move-result v0

    if-lez v0, :cond_16

    .line 39
    iget-boolean v0, p0, Landroid/net/http/internal/org/chromium/base/task/SequencedTaskRunnerImpl;->mReadyToCreateNativeTaskRunner:Z

    if-nez v0, :cond_13

    .line 41
    invoke-super {p0}, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->schedulePreNativeTask()V

    goto :goto_16

    .line 44
    :cond_13
    invoke-super {p0}, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->initNativeTaskRunner()V

    .line 47
    :cond_16
    :goto_16
    return-void
.end method

.method protected blacklist schedulePreNativeTask()V
    .registers 2

    .line 30
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/task/SequencedTaskRunnerImpl;->mPendingTasks:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    move-result v0

    if-nez v0, :cond_b

    .line 31
    invoke-super {p0}, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->schedulePreNativeTask()V

    .line 33
    :cond_b
    return-void
.end method
