.class public Landroid/net/http/internal/org/chromium/base/task/ChainedTasks;
.super Ljava/lang/Object;
.source "ChainedTasks.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/base/task/ChainedTasks$ChainedTask;
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z


# instance fields
.field private volatile blacklist mCanceled:Z

.field private blacklist mFinalized:Z

.field private final blacklist mIterationIdForTesting:I

.field private final blacklist mTasks:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Landroid/net/http/internal/org/chromium/base/task/ChainedTasks$ChainedTask;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic blacklist $r8$lambda$660SQ_cLI3iZZxOoyttzl72kJFY(Landroid/net/http/internal/org/chromium/base/task/ChainedTasks;)V
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/task/ChainedTasks;->runAndPost()V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$9rt5I5Q7WQqX9yHxc63GaKuhXpY(Landroid/net/http/internal/org/chromium/base/task/ChainedTasks;)V
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/task/ChainedTasks;->lambda$start$0()V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 0

    .line 27
    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 2

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/base/task/ChainedTasks;->mTasks:Ljava/util/ArrayDeque;

    .line 35
    sget v0, Landroid/net/http/internal/org/chromium/base/task/PostTask;->sTestIterationForTesting:I

    iput v0, p0, Landroid/net/http/internal/org/chromium/base/task/ChainedTasks;->mIterationIdForTesting:I

    return-void
.end method

.method private synthetic blacklist lambda$start$0()V
    .registers 4

    .line 124
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/task/ChainedTasks;->mTasks:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/http/internal/org/chromium/base/task/ChainedTasks$ChainedTask;

    .line 125
    .local v1, "task":Landroid/net/http/internal/org/chromium/base/task/ChainedTasks$ChainedTask;
    nop

    .line 126
    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/base/task/ChainedTasks$ChainedTask;->run()V

    .line 127
    iget-boolean v2, p0, Landroid/net/http/internal/org/chromium/base/task/ChainedTasks;->mCanceled:Z

    if-eqz v2, :cond_1b

    return-void

    .line 128
    .end local v1    # "task":Landroid/net/http/internal/org/chromium/base/task/ChainedTasks$ChainedTask;
    :cond_1b
    goto :goto_6

    .line 129
    :cond_1c
    return-void
.end method

.method private blacklist runAndPost()V
    .registers 6

    .line 38
    iget v0, p0, Landroid/net/http/internal/org/chromium/base/task/ChainedTasks;->mIterationIdForTesting:I

    sget v1, Landroid/net/http/internal/org/chromium/base/task/PostTask;->sTestIterationForTesting:I

    if-eq v0, v1, :cond_9

    .line 39
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/base/task/ChainedTasks;->cancel()V

    .line 41
    :cond_9
    iget-boolean v0, p0, Landroid/net/http/internal/org/chromium/base/task/ChainedTasks;->mCanceled:Z

    if-eqz v0, :cond_e

    return-void

    .line 43
    :cond_e
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/task/ChainedTasks;->mTasks:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/base/task/ChainedTasks$ChainedTask;

    .line 44
    .local v0, "task":Landroid/net/http/internal/org/chromium/base/task/ChainedTasks$ChainedTask;
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/task/ChainedTasks$ChainedTask;->run()V

    .line 45
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/base/task/ChainedTasks;->mTasks:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_39

    .line 46
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/base/task/ChainedTasks;->mTasks:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/http/internal/org/chromium/base/task/ChainedTasks$ChainedTask;

    .line 47
    .local v1, "nextTask":Landroid/net/http/internal/org/chromium/base/task/ChainedTasks$ChainedTask;
    invoke-static {v1}, Landroid/net/http/internal/org/chromium/base/task/ChainedTasks$ChainedTask;->-$$Nest$fgetmTaskTraits(Landroid/net/http/internal/org/chromium/base/task/ChainedTasks$ChainedTask;)I

    move-result v2

    new-instance v3, Landroid/net/http/internal/org/chromium/base/task/ChainedTasks$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0}, Landroid/net/http/internal/org/chromium/base/task/ChainedTasks$$ExternalSyntheticLambda1;-><init>(Landroid/net/http/internal/org/chromium/base/task/ChainedTasks;)V

    invoke-static {v1}, Landroid/net/http/internal/org/chromium/base/task/ChainedTasks$ChainedTask;->-$$Nest$fgetmLocation(Landroid/net/http/internal/org/chromium/base/task/ChainedTasks$ChainedTask;)Landroid/net/http/internal/org/chromium/base/task/Location;

    move-result-object v4

    invoke-static {v2, v3, v4}, Landroid/net/http/internal/org/chromium/base/task/PostTask;->postTask(ILjava/lang/Runnable;Landroid/net/http/internal/org/chromium/base/task/Location;)V

    .line 49
    .end local v1    # "nextTask":Landroid/net/http/internal/org/chromium/base/task/ChainedTasks$ChainedTask;
    :cond_39
    return-void
.end method


# virtual methods
.method public blacklist add(ILjava/lang/Runnable;)V
    .registers 4
    .param p1, "traits"    # I
    .param p2, "task"    # Ljava/lang/Runnable;

    .line 78
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Landroid/net/http/internal/org/chromium/base/task/ChainedTasks;->add(ILjava/lang/Runnable;Landroid/net/http/internal/org/chromium/base/task/Location;)V

    .line 79
    return-void
.end method

.method public blacklist add(ILjava/lang/Runnable;Landroid/net/http/internal/org/chromium/base/task/Location;)V
    .registers 7
    .param p1, "traits"    # I
    .param p2, "task"    # Ljava/lang/Runnable;
    .param p3, "location"    # Landroid/net/http/internal/org/chromium/base/task/Location;

    .line 88
    nop

    .line 89
    sget-boolean v0, Landroid/net/http/internal/org/chromium/base/task/PostTask;->ENABLE_TASK_ORIGINS:Z

    if-eqz v0, :cond_e

    .line 90
    new-instance v0, Landroid/net/http/internal/org/chromium/base/task/TaskOriginException;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/base/task/TaskOriginException;-><init>()V

    invoke-static {v0, p2}, Landroid/net/http/internal/org/chromium/base/task/PostTask;->populateTaskOrigin(Landroid/net/http/internal/org/chromium/base/task/TaskOriginException;Ljava/lang/Runnable;)Ljava/lang/Runnable;

    move-result-object p2

    .line 92
    :cond_e
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/task/ChainedTasks;->mTasks:Ljava/util/ArrayDeque;

    monitor-enter v0

    .line 93
    nop

    .line 94
    :try_start_12
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/base/task/ChainedTasks;->mTasks:Ljava/util/ArrayDeque;

    new-instance v2, Landroid/net/http/internal/org/chromium/base/task/ChainedTasks$ChainedTask;

    invoke-direct {v2, p1, p2, p3}, Landroid/net/http/internal/org/chromium/base/task/ChainedTasks$ChainedTask;-><init>(ILjava/lang/Runnable;Landroid/net/http/internal/org/chromium/base/task/Location;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 95
    monitor-exit v0

    .line 96
    return-void

    .line 95
    :goto_1e
    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_12 .. :try_end_1f} :catchall_20

    throw v1

    :catchall_20
    move-exception v1

    goto :goto_1e
.end method

.method public blacklist cancel()V
    .registers 3

    .line 100
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/task/ChainedTasks;->mTasks:Ljava/util/ArrayDeque;

    monitor-enter v0

    .line 101
    const/4 v1, 0x1

    :try_start_4
    iput-boolean v1, p0, Landroid/net/http/internal/org/chromium/base/task/ChainedTasks;->mFinalized:Z

    .line 102
    iput-boolean v1, p0, Landroid/net/http/internal/org/chromium/base/task/ChainedTasks;->mCanceled:Z

    .line 103
    monitor-exit v0

    .line 104
    return-void

    .line 103
    :catchall_a
    move-exception v1

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_4 .. :try_end_c} :catchall_a

    throw v1
.end method

.method public blacklist start(Z)V
    .registers 6
    .param p1, "coalesceTasks"    # Z

    .line 113
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/task/ChainedTasks;->mTasks:Ljava/util/ArrayDeque;

    monitor-enter v0

    .line 114
    nop

    .line 115
    const/4 v1, 0x1

    :try_start_5
    iput-boolean v1, p0, Landroid/net/http/internal/org/chromium/base/task/ChainedTasks;->mFinalized:Z

    .line 116
    monitor-exit v0
    :try_end_8
    .catchall {:try_start_5 .. :try_end_8} :catchall_3b

    .line 117
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/task/ChainedTasks;->mTasks:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_11

    return-void

    .line 119
    :cond_11
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/task/ChainedTasks;->mTasks:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/base/task/ChainedTasks$ChainedTask;

    .line 120
    .local v0, "nextTask":Landroid/net/http/internal/org/chromium/base/task/ChainedTasks$ChainedTask;
    if-eqz p1, :cond_28

    .line 121
    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/task/ChainedTasks$ChainedTask;->-$$Nest$fgetmTaskTraits(Landroid/net/http/internal/org/chromium/base/task/ChainedTasks$ChainedTask;)I

    move-result v1

    new-instance v2, Landroid/net/http/internal/org/chromium/base/task/ChainedTasks$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Landroid/net/http/internal/org/chromium/base/task/ChainedTasks$$ExternalSyntheticLambda0;-><init>(Landroid/net/http/internal/org/chromium/base/task/ChainedTasks;)V

    invoke-static {v1, v2}, Landroid/net/http/internal/org/chromium/base/task/PostTask;->runOrPostTask(ILjava/lang/Runnable;)V

    goto :goto_38

    .line 131
    :cond_28
    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/task/ChainedTasks$ChainedTask;->-$$Nest$fgetmTaskTraits(Landroid/net/http/internal/org/chromium/base/task/ChainedTasks$ChainedTask;)I

    move-result v1

    new-instance v2, Landroid/net/http/internal/org/chromium/base/task/ChainedTasks$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Landroid/net/http/internal/org/chromium/base/task/ChainedTasks$$ExternalSyntheticLambda1;-><init>(Landroid/net/http/internal/org/chromium/base/task/ChainedTasks;)V

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/task/ChainedTasks$ChainedTask;->-$$Nest$fgetmLocation(Landroid/net/http/internal/org/chromium/base/task/ChainedTasks$ChainedTask;)Landroid/net/http/internal/org/chromium/base/task/Location;

    move-result-object v3

    invoke-static {v1, v2, v3}, Landroid/net/http/internal/org/chromium/base/task/PostTask;->postTask(ILjava/lang/Runnable;Landroid/net/http/internal/org/chromium/base/task/Location;)V

    .line 133
    :goto_38
    return-void

    .line 116
    .end local v0    # "nextTask":Landroid/net/http/internal/org/chromium/base/task/ChainedTasks$ChainedTask;
    :goto_39
    :try_start_39
    monitor-exit v0
    :try_end_3a
    .catchall {:try_start_39 .. :try_end_3a} :catchall_3b

    throw v1

    :catchall_3b
    move-exception v1

    goto :goto_39
.end method
