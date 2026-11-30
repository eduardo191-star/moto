.class public Ljava/util/concurrent/ThreadPoolExecutor;
.super Ljava/util/concurrent/AbstractExecutorService;
.source "ThreadPoolExecutor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljava/util/concurrent/ThreadPoolExecutor$Worker;,
        Ljava/util/concurrent/ThreadPoolExecutor$AbortPolicy;,
        Ljava/util/concurrent/ThreadPoolExecutor$DiscardOldestPolicy;,
        Ljava/util/concurrent/ThreadPoolExecutor$DiscardPolicy;,
        Ljava/util/concurrent/ThreadPoolExecutor$CallerRunsPolicy;
    }
.end annotation


# static fields
.field private static final greylist-max-o COUNT_BITS:I = 0x1d

.field private static final blacklist COUNT_MASK:I = 0x1fffffff

.field private static final greylist-max-o ONLY_ONE:Z = true

.field private static final greylist-max-o RUNNING:I = -0x20000000

.field private static final greylist-max-o SHUTDOWN:I = 0x0

.field private static final greylist-max-o STOP:I = 0x20000000

.field private static final greylist-max-o TERMINATED:I = 0x60000000

.field private static final greylist-max-o TIDYING:I = 0x40000000

.field private static final greylist-max-r defaultHandler:Ljava/util/concurrent/RejectedExecutionHandler;

.field private static final greylist-max-o shutdownPerm:Ljava/lang/RuntimePermission;


# instance fields
.field private volatile greylist-max-r allowCoreThreadTimeOut:Z

.field private greylist-max-o completedTaskCount:J

.field private final blacklist container:Ljdk/internal/vm/SharedThreadContainer;

.field private volatile greylist-max-o corePoolSize:I

.field private final greylist ctl:Ljava/util/concurrent/atomic/AtomicInteger;
    .annotation runtime Ldalvik/annotation/optimization/ReachabilitySensitive;
    .end annotation
.end field

.field private volatile greylist-max-o handler:Ljava/util/concurrent/RejectedExecutionHandler;

.field private volatile greylist-max-o keepAliveTime:J

.field private greylist-max-o largestPoolSize:I

.field private final greylist-max-r mainLock:Ljava/util/concurrent/locks/ReentrantLock;

.field private volatile greylist-max-o maximumPoolSize:I

.field private final greylist-max-o termination:Ljava/util/concurrent/locks/Condition;

.field private volatile greylist-max-o threadFactory:Ljava/util/concurrent/ThreadFactory;

.field private final greylist-max-o workQueue:Ljava/util/concurrent/BlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/BlockingQueue<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private final greylist-max-o workers:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/util/concurrent/ThreadPoolExecutor$Worker;",
            ">;"
        }
    .end annotation

    .annotation runtime Ldalvik/annotation/optimization/ReachabilitySensitive;
    .end annotation
.end field


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 576
    new-instance v0, Ljava/util/concurrent/ThreadPoolExecutor$AbortPolicy;

    invoke-direct {v0}, Ljava/util/concurrent/ThreadPoolExecutor$AbortPolicy;-><init>()V

    sput-object v0, Ljava/util/concurrent/ThreadPoolExecutor;->defaultHandler:Ljava/util/concurrent/RejectedExecutionHandler;

    .line 599
    new-instance v0, Ljava/lang/RuntimePermission;

    const-string v1, "modifyThread"

    invoke-direct {v0, v1}, Ljava/lang/RuntimePermission;-><init>(Ljava/lang/String;)V

    sput-object v0, Ljava/util/concurrent/ThreadPoolExecutor;->shutdownPerm:Ljava/lang/RuntimePermission;

    return-void
.end method

.method public constructor whitelist test-api <init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;)V
    .registers 16
    .param p1, "corePoolSize"    # I
    .param p2, "maximumPoolSize"    # I
    .param p3, "keepAliveTime"    # J
    .param p5, "unit"    # Ljava/util/concurrent/TimeUnit;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIJ",
            "Ljava/util/concurrent/TimeUnit;",
            "Ljava/util/concurrent/BlockingQueue<",
            "Ljava/lang/Runnable;",
            ">;)V"
        }
    .end annotation

    .line 1207
    .local p6, "workQueue":Ljava/util/concurrent/BlockingQueue;, "Ljava/util/concurrent/BlockingQueue<Ljava/lang/Runnable;>;"
    nop

    .line 1208
    invoke-static {}, Ljava/util/concurrent/Executors;->defaultThreadFactory()Ljava/util/concurrent/ThreadFactory;

    move-result-object v7

    sget-object v8, Ljava/util/concurrent/ThreadPoolExecutor;->defaultHandler:Ljava/util/concurrent/RejectedExecutionHandler;

    .line 1207
    move-object v0, p0

    move v1, p1

    move v2, p2

    move-wide v3, p3

    move-object v5, p5

    move-object v6, p6

    .end local p1    # "corePoolSize":I
    .end local p2    # "maximumPoolSize":I
    .end local p3    # "keepAliveTime":J
    .end local p5    # "unit":Ljava/util/concurrent/TimeUnit;
    .end local p6    # "workQueue":Ljava/util/concurrent/BlockingQueue;, "Ljava/util/concurrent/BlockingQueue<Ljava/lang/Runnable;>;"
    .local v1, "corePoolSize":I
    .local v2, "maximumPoolSize":I
    .local v3, "keepAliveTime":J
    .local v5, "unit":Ljava/util/concurrent/TimeUnit;
    .local v6, "workQueue":Ljava/util/concurrent/BlockingQueue;, "Ljava/util/concurrent/BlockingQueue<Ljava/lang/Runnable;>;"
    invoke-direct/range {v0 .. v8}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;Ljava/util/concurrent/RejectedExecutionHandler;)V

    .line 1209
    return-void
.end method

.method public constructor whitelist test-api <init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/RejectedExecutionHandler;)V
    .registers 17
    .param p1, "corePoolSize"    # I
    .param p2, "maximumPoolSize"    # I
    .param p3, "keepAliveTime"    # J
    .param p5, "unit"    # Ljava/util/concurrent/TimeUnit;
    .param p7, "handler"    # Ljava/util/concurrent/RejectedExecutionHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIJ",
            "Ljava/util/concurrent/TimeUnit;",
            "Ljava/util/concurrent/BlockingQueue<",
            "Ljava/lang/Runnable;",
            ">;",
            "Ljava/util/concurrent/RejectedExecutionHandler;",
            ")V"
        }
    .end annotation

    .line 1279
    .local p6, "workQueue":Ljava/util/concurrent/BlockingQueue;, "Ljava/util/concurrent/BlockingQueue<Ljava/lang/Runnable;>;"
    nop

    .line 1280
    invoke-static {}, Ljava/util/concurrent/Executors;->defaultThreadFactory()Ljava/util/concurrent/ThreadFactory;

    move-result-object v7

    .line 1279
    move-object v0, p0

    move v1, p1

    move v2, p2

    move-wide v3, p3

    move-object v5, p5

    move-object v6, p6

    move-object/from16 v8, p7

    invoke-direct/range {v0 .. v8}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;Ljava/util/concurrent/RejectedExecutionHandler;)V

    .line 1281
    return-void
.end method

.method public constructor whitelist test-api <init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V
    .registers 17
    .param p1, "corePoolSize"    # I
    .param p2, "maximumPoolSize"    # I
    .param p3, "keepAliveTime"    # J
    .param p5, "unit"    # Ljava/util/concurrent/TimeUnit;
    .param p7, "threadFactory"    # Ljava/util/concurrent/ThreadFactory;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIJ",
            "Ljava/util/concurrent/TimeUnit;",
            "Ljava/util/concurrent/BlockingQueue<",
            "Ljava/lang/Runnable;",
            ">;",
            "Ljava/util/concurrent/ThreadFactory;",
            ")V"
        }
    .end annotation

    .line 1243
    .local p6, "workQueue":Ljava/util/concurrent/BlockingQueue;, "Ljava/util/concurrent/BlockingQueue<Ljava/lang/Runnable;>;"
    sget-object v8, Ljava/util/concurrent/ThreadPoolExecutor;->defaultHandler:Ljava/util/concurrent/RejectedExecutionHandler;

    move-object v0, p0

    move v1, p1

    move v2, p2

    move-wide v3, p3

    move-object v5, p5

    move-object v6, p6

    move-object/from16 v7, p7

    invoke-direct/range {v0 .. v8}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;Ljava/util/concurrent/RejectedExecutionHandler;)V

    .line 1245
    return-void
.end method

.method public constructor whitelist test-api <init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;Ljava/util/concurrent/RejectedExecutionHandler;)V
    .registers 12
    .param p1, "corePoolSize"    # I
    .param p2, "maximumPoolSize"    # I
    .param p3, "keepAliveTime"    # J
    .param p5, "unit"    # Ljava/util/concurrent/TimeUnit;
    .param p7, "threadFactory"    # Ljava/util/concurrent/ThreadFactory;
    .param p8, "handler"    # Ljava/util/concurrent/RejectedExecutionHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIJ",
            "Ljava/util/concurrent/TimeUnit;",
            "Ljava/util/concurrent/BlockingQueue<",
            "Ljava/lang/Runnable;",
            ">;",
            "Ljava/util/concurrent/ThreadFactory;",
            "Ljava/util/concurrent/RejectedExecutionHandler;",
            ")V"
        }
    .end annotation

    .line 1316
    .local p6, "workQueue":Ljava/util/concurrent/BlockingQueue;, "Ljava/util/concurrent/BlockingQueue<Ljava/lang/Runnable;>;"
    invoke-direct {p0}, Ljava/util/concurrent/AbstractExecutorService;-><init>()V

    .line 394
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    .line 395
    const/high16 v1, -0x20000000

    const/4 v2, 0x0

    invoke-static {v1, v2}, Ljava/util/concurrent/ThreadPoolExecutor;->ctlOf(II)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v0, p0, Ljava/util/concurrent/ThreadPoolExecutor;->ctl:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 477
    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object v0, p0, Ljava/util/concurrent/ThreadPoolExecutor;->mainLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 484
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Ljava/util/concurrent/ThreadPoolExecutor;->workers:Ljava/util/HashSet;

    .line 490
    iget-object v0, p0, Ljava/util/concurrent/ThreadPoolExecutor;->mainLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->newCondition()Ljava/util/concurrent/locks/Condition;

    move-result-object v0

    iput-object v0, p0, Ljava/util/concurrent/ThreadPoolExecutor;->termination:Ljava/util/concurrent/locks/Condition;

    .line 1317
    if-ltz p1, :cond_5a

    if-lez p2, :cond_5a

    if-lt p2, p1, :cond_5a

    const-wide/16 v0, 0x0

    cmp-long v0, p3, v0

    if-ltz v0, :cond_5a

    .line 1322
    if-eqz p6, :cond_54

    if-eqz p7, :cond_54

    if-eqz p8, :cond_54

    .line 1324
    iput p1, p0, Ljava/util/concurrent/ThreadPoolExecutor;->corePoolSize:I

    .line 1325
    iput p2, p0, Ljava/util/concurrent/ThreadPoolExecutor;->maximumPoolSize:I

    .line 1326
    iput-object p6, p0, Ljava/util/concurrent/ThreadPoolExecutor;->workQueue:Ljava/util/concurrent/BlockingQueue;

    .line 1327
    invoke-virtual {p5, p3, p4}, Ljava/util/concurrent/TimeUnit;->toNanos(J)J

    move-result-wide v0

    iput-wide v0, p0, Ljava/util/concurrent/ThreadPoolExecutor;->keepAliveTime:J

    .line 1328
    iput-object p7, p0, Ljava/util/concurrent/ThreadPoolExecutor;->threadFactory:Ljava/util/concurrent/ThreadFactory;

    .line 1329
    iput-object p8, p0, Ljava/util/concurrent/ThreadPoolExecutor;->handler:Ljava/util/concurrent/RejectedExecutionHandler;

    .line 1331
    invoke-static {p0}, Ljava/util/concurrent/ThreadPoolExecutor$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 1332
    .local v0, "name":Ljava/lang/String;
    invoke-static {v0}, Ljdk/internal/vm/SharedThreadContainer;->create(Ljava/lang/String;)Ljdk/internal/vm/SharedThreadContainer;

    move-result-object v1

    iput-object v1, p0, Ljava/util/concurrent/ThreadPoolExecutor;->container:Ljdk/internal/vm/SharedThreadContainer;

    .line 1333
    return-void

    .line 1323
    .end local v0    # "name":Ljava/lang/String;
    :cond_54
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0}, Ljava/lang/NullPointerException;-><init>()V

    throw v0

    .line 1321
    :cond_5a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
.end method

.method private greylist-max-o addWorker(Ljava/lang/Runnable;Z)Z
    .registers 11
    .param p1, "firstTask"    # Ljava/lang/Runnable;
    .param p2, "core"    # Z

    .line 913
    iget-object v0, p0, Ljava/util/concurrent/ThreadPoolExecutor;->ctl:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    .line 915
    .local v0, "c":I
    :goto_6
    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->runStateAtLeast(II)Z

    move-result v2

    const/high16 v3, 0x20000000

    nop

    if-eqz v2, :cond_21

    .line 916
    invoke-static {v0, v3}, Ljava/util/concurrent/ThreadPoolExecutor;->runStateAtLeast(II)Z

    move-result v2

    if-nez v2, :cond_20

    if-nez p1, :cond_20

    iget-object v2, p0, Ljava/util/concurrent/ThreadPoolExecutor;->workQueue:Ljava/util/concurrent/BlockingQueue;

    .line 918
    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_21

    .line 919
    :cond_20
    return v1

    .line 922
    :cond_21
    invoke-static {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->workerCountOf(I)I

    move-result v2

    .line 923
    if-eqz p2, :cond_2a

    iget v4, p0, Ljava/util/concurrent/ThreadPoolExecutor;->corePoolSize:I

    goto :goto_2c

    :cond_2a
    iget v4, p0, Ljava/util/concurrent/ThreadPoolExecutor;->maximumPoolSize:I

    :goto_2c
    const v5, 0x1fffffff

    and-int/2addr v4, v5

    if-lt v2, v4, :cond_33

    .line 924
    return v1

    .line 925
    :cond_33
    invoke-direct {p0, v0}, Ljava/util/concurrent/ThreadPoolExecutor;->compareAndIncrementWorkerCount(I)Z

    move-result v2

    if-eqz v2, :cond_a3

    .line 926
    nop

    .line 934
    .end local v0    # "c":I
    const/4 v0, 0x0

    .line 935
    .local v0, "workerStarted":Z
    const/4 v1, 0x0

    .line 936
    .local v1, "workerAdded":Z
    const/4 v2, 0x0

    .line 938
    .local v2, "w":Ljava/util/concurrent/ThreadPoolExecutor$Worker;
    :try_start_3d
    new-instance v4, Ljava/util/concurrent/ThreadPoolExecutor$Worker;

    invoke-direct {v4, p0, p1}, Ljava/util/concurrent/ThreadPoolExecutor$Worker;-><init>(Ljava/util/concurrent/ThreadPoolExecutor;Ljava/lang/Runnable;)V

    move-object v2, v4

    .line 939
    iget-object v4, v2, Ljava/util/concurrent/ThreadPoolExecutor$Worker;->thread:Ljava/lang/Thread;

    .line 940
    .local v4, "t":Ljava/lang/Thread;
    if-eqz v4, :cond_97

    .line 941
    iget-object v5, p0, Ljava/util/concurrent/ThreadPoolExecutor;->mainLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 942
    .local v5, "mainLock":Ljava/util/concurrent/locks/ReentrantLock;
    invoke-virtual {v5}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V
    :try_end_4c
    .catchall {:try_start_3d .. :try_end_4c} :catchall_8a

    .line 947
    :try_start_4c
    iget-object v6, p0, Ljava/util/concurrent/ThreadPoolExecutor;->ctl:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v6}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v6

    .line 949
    .local v6, "c":I
    invoke-static {v6}, Ljava/util/concurrent/ThreadPoolExecutor;->isRunning(I)Z

    move-result v7

    if-nez v7, :cond_63

    .line 950
    invoke-static {v6, v3}, Ljava/util/concurrent/ThreadPoolExecutor;->runStateLessThan(II)Z

    move-result v3

    if-eqz v3, :cond_7d

    if-nez p1, :cond_7d

    goto :goto_63

    .line 960
    .end local v6    # "c":I
    :catchall_61
    move-exception v3

    goto :goto_92

    .line 951
    .restart local v6    # "c":I
    :cond_63
    :goto_63
    invoke-virtual {v4}, Ljava/lang/Thread;->getState()Ljava/lang/Thread$State;

    move-result-object v3

    sget-object v7, Ljava/lang/Thread$State;->NEW:Ljava/lang/Thread$State;

    if-ne v3, v7, :cond_8c

    .line 953
    iget-object v3, p0, Ljava/util/concurrent/ThreadPoolExecutor;->workers:Ljava/util/HashSet;

    invoke-virtual {v3, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 954
    const/4 v1, 0x1

    .line 955
    iget-object v3, p0, Ljava/util/concurrent/ThreadPoolExecutor;->workers:Ljava/util/HashSet;

    invoke-virtual {v3}, Ljava/util/HashSet;->size()I

    move-result v3

    .line 956
    .local v3, "s":I
    iget v7, p0, Ljava/util/concurrent/ThreadPoolExecutor;->largestPoolSize:I

    if-le v3, v7, :cond_7d

    .line 957
    iput v3, p0, Ljava/util/concurrent/ThreadPoolExecutor;->largestPoolSize:I
    :try_end_7d
    .catchall {:try_start_4c .. :try_end_7d} :catchall_61

    .line 960
    .end local v3    # "s":I
    .end local v6    # "c":I
    :cond_7d
    :try_start_7d
    invoke-virtual {v5}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 961
    nop

    .line 962
    if-eqz v1, :cond_97

    .line 963
    iget-object v3, p0, Ljava/util/concurrent/ThreadPoolExecutor;->container:Ljdk/internal/vm/SharedThreadContainer;

    invoke-virtual {v3, v4}, Ljdk/internal/vm/SharedThreadContainer;->start(Ljava/lang/Thread;)V
    :try_end_88
    .catchall {:try_start_7d .. :try_end_88} :catchall_8a

    .line 964
    const/4 v0, 0x1

    goto :goto_97

    .line 968
    .end local v4    # "t":Ljava/lang/Thread;
    .end local v5    # "mainLock":Ljava/util/concurrent/locks/ReentrantLock;
    :catchall_8a
    move-exception v3

    goto :goto_9d

    .line 952
    .restart local v4    # "t":Ljava/lang/Thread;
    .restart local v5    # "mainLock":Ljava/util/concurrent/locks/ReentrantLock;
    .restart local v6    # "c":I
    :cond_8c
    :try_start_8c
    new-instance v3, Ljava/lang/IllegalThreadStateException;

    invoke-direct {v3}, Ljava/lang/IllegalThreadStateException;-><init>()V

    .end local v0    # "workerStarted":Z
    .end local v1    # "workerAdded":Z
    .end local v2    # "w":Ljava/util/concurrent/ThreadPoolExecutor$Worker;
    .end local v4    # "t":Ljava/lang/Thread;
    .end local v5    # "mainLock":Ljava/util/concurrent/locks/ReentrantLock;
    .end local p0    # "this":Ljava/util/concurrent/ThreadPoolExecutor;
    .end local p1    # "firstTask":Ljava/lang/Runnable;
    .end local p2    # "core":Z
    throw v3
    :try_end_92
    .catchall {:try_start_8c .. :try_end_92} :catchall_61

    .line 960
    .end local v6    # "c":I
    .restart local v0    # "workerStarted":Z
    .restart local v1    # "workerAdded":Z
    .restart local v2    # "w":Ljava/util/concurrent/ThreadPoolExecutor$Worker;
    .restart local v4    # "t":Ljava/lang/Thread;
    .restart local v5    # "mainLock":Ljava/util/concurrent/locks/ReentrantLock;
    .restart local p0    # "this":Ljava/util/concurrent/ThreadPoolExecutor;
    .restart local p1    # "firstTask":Ljava/lang/Runnable;
    .restart local p2    # "core":Z
    :goto_92
    :try_start_92
    invoke-virtual {v5}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 961
    nop

    .end local v0    # "workerStarted":Z
    .end local v1    # "workerAdded":Z
    .end local v2    # "w":Ljava/util/concurrent/ThreadPoolExecutor$Worker;
    .end local p0    # "this":Ljava/util/concurrent/ThreadPoolExecutor;
    .end local p1    # "firstTask":Ljava/lang/Runnable;
    .end local p2    # "core":Z
    throw v3
    :try_end_97
    .catchall {:try_start_92 .. :try_end_97} :catchall_8a

    .line 968
    .end local v4    # "t":Ljava/lang/Thread;
    .end local v5    # "mainLock":Ljava/util/concurrent/locks/ReentrantLock;
    .restart local v0    # "workerStarted":Z
    .restart local v1    # "workerAdded":Z
    .restart local v2    # "w":Ljava/util/concurrent/ThreadPoolExecutor$Worker;
    .restart local p0    # "this":Ljava/util/concurrent/ThreadPoolExecutor;
    .restart local p1    # "firstTask":Ljava/lang/Runnable;
    .restart local p2    # "core":Z
    :cond_97
    :goto_97
    if-nez v0, :cond_9c

    .line 969
    invoke-direct {p0, v2}, Ljava/util/concurrent/ThreadPoolExecutor;->addWorkerFailed(Ljava/util/concurrent/ThreadPoolExecutor$Worker;)V

    .line 971
    :cond_9c
    return v0

    .line 968
    :goto_9d
    if-nez v0, :cond_a2

    .line 969
    invoke-direct {p0, v2}, Ljava/util/concurrent/ThreadPoolExecutor;->addWorkerFailed(Ljava/util/concurrent/ThreadPoolExecutor$Worker;)V

    .line 970
    :cond_a2
    throw v3

    .line 927
    .end local v1    # "workerAdded":Z
    .end local v2    # "w":Ljava/util/concurrent/ThreadPoolExecutor$Worker;
    .local v0, "c":I
    :cond_a3
    iget-object v2, p0, Ljava/util/concurrent/ThreadPoolExecutor;->ctl:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    .line 928
    invoke-static {v0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->runStateAtLeast(II)Z

    move-result v2

    if-eqz v2, :cond_21

    .line 929
    goto/16 :goto_6
.end method

.method private greylist-max-o addWorkerFailed(Ljava/util/concurrent/ThreadPoolExecutor$Worker;)V
    .registers 4
    .param p1, "w"    # Ljava/util/concurrent/ThreadPoolExecutor$Worker;

    .line 982
    iget-object v0, p0, Ljava/util/concurrent/ThreadPoolExecutor;->mainLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 983
    .local v0, "mainLock":Ljava/util/concurrent/locks/ReentrantLock;
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 985
    if-eqz p1, :cond_f

    .line 986
    :try_start_7
    iget-object v1, p0, Ljava/util/concurrent/ThreadPoolExecutor;->workers:Ljava/util/HashSet;

    invoke-virtual {v1, p1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    goto :goto_f

    .line 990
    :catchall_d
    move-exception v1

    goto :goto_1a

    .line 987
    :cond_f
    :goto_f
    invoke-direct {p0}, Ljava/util/concurrent/ThreadPoolExecutor;->decrementWorkerCount()V

    .line 988
    invoke-virtual {p0}, Ljava/util/concurrent/ThreadPoolExecutor;->tryTerminate()V
    :try_end_15
    .catchall {:try_start_7 .. :try_end_15} :catchall_d

    .line 990
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 991
    nop

    .line 992
    return-void

    .line 990
    :goto_1a
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 991
    throw v1
.end method

.method private greylist-max-o advanceRunState(I)V
    .registers 5
    .param p1, "targetState"    # I

    .line 708
    nop

    :goto_1
    iget-object v0, p0, Ljava/util/concurrent/ThreadPoolExecutor;->ctl:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    .line 709
    .local v0, "c":I
    invoke-static {v0, p1}, Ljava/util/concurrent/ThreadPoolExecutor;->runStateAtLeast(II)Z

    move-result v1

    nop

    if-nez v1, :cond_21

    iget-object v1, p0, Ljava/util/concurrent/ThreadPoolExecutor;->ctl:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 710
    invoke-static {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->workerCountOf(I)I

    move-result v2

    invoke-static {p1, v2}, Ljava/util/concurrent/ThreadPoolExecutor;->ctlOf(II)I

    move-result v2

    invoke-virtual {v1, v0, v2}, Ljava/util/concurrent/atomic/AtomicInteger;->compareAndSet(II)Z

    move-result v1

    if-eqz v1, :cond_1f

    .line 711
    goto :goto_21

    .line 710
    :cond_1f
    nop

    .line 712
    .end local v0    # "c":I
    goto :goto_1

    .line 713
    :cond_21
    :goto_21
    return-void
.end method

.method private greylist-max-o checkShutdownAccess()V
    .registers 5

    .line 772
    invoke-static {}, Ljava/lang/System;->getSecurityManager()Ljava/lang/SecurityManager;

    move-result-object v0

    .line 773
    .local v0, "security":Ljava/lang/SecurityManager;
    if-eqz v0, :cond_24

    .line 774
    sget-object v1, Ljava/util/concurrent/ThreadPoolExecutor;->shutdownPerm:Ljava/lang/RuntimePermission;

    invoke-virtual {v0, v1}, Ljava/lang/SecurityManager;->checkPermission(Ljava/security/Permission;)V

    .line 775
    iget-object v1, p0, Ljava/util/concurrent/ThreadPoolExecutor;->workers:Ljava/util/HashSet;

    invoke-virtual {v1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_11
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    nop

    if-eqz v2, :cond_24

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/concurrent/ThreadPoolExecutor$Worker;

    .line 776
    .local v2, "w":Ljava/util/concurrent/ThreadPoolExecutor$Worker;
    iget-object v3, v2, Ljava/util/concurrent/ThreadPoolExecutor$Worker;->thread:Ljava/lang/Thread;

    invoke-virtual {v0, v3}, Ljava/lang/SecurityManager;->checkAccess(Ljava/lang/Thread;)V

    .end local v2    # "w":Ljava/util/concurrent/ThreadPoolExecutor$Worker;
    goto :goto_11

    .line 778
    :cond_24
    return-void
.end method

.method private greylist-max-o compareAndDecrementWorkerCount(I)Z
    .registers 4
    .param p1, "expect"    # I

    .line 439
    iget-object v0, p0, Ljava/util/concurrent/ThreadPoolExecutor;->ctl:Ljava/util/concurrent/atomic/AtomicInteger;

    add-int/lit8 v1, p1, -0x1

    invoke-virtual {v0, p1, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->compareAndSet(II)Z

    move-result v0

    return v0
.end method

.method private greylist-max-o compareAndIncrementWorkerCount(I)Z
    .registers 4
    .param p1, "expect"    # I

    .line 432
    iget-object v0, p0, Ljava/util/concurrent/ThreadPoolExecutor;->ctl:Ljava/util/concurrent/atomic/AtomicInteger;

    add-int/lit8 v1, p1, 0x1

    invoke-virtual {v0, p1, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->compareAndSet(II)Z

    move-result v0

    return v0
.end method

.method private static greylist-max-o ctlOf(II)I
    .registers 3
    .param p0, "rs"    # I
    .param p1, "wc"    # I

    .line 409
    or-int v0, p0, p1

    return v0
.end method

.method private greylist-max-o decrementWorkerCount()V
    .registers 3

    .line 448
    iget-object v0, p0, Ljava/util/concurrent/ThreadPoolExecutor;->ctl:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->addAndGet(I)I

    .line 449
    return-void
.end method

.method private greylist-max-o drainQueue()Ljava/util/List;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation

    .line 869
    iget-object v0, p0, Ljava/util/concurrent/ThreadPoolExecutor;->workQueue:Ljava/util/concurrent/BlockingQueue;

    .line 870
    .local v0, "q":Ljava/util/concurrent/BlockingQueue;, "Ljava/util/concurrent/BlockingQueue<Ljava/lang/Runnable;>;"
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 871
    .local v1, "taskList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Runnable;>;"
    invoke-interface {v0, v1}, Ljava/util/concurrent/BlockingQueue;->drainTo(Ljava/util/Collection;)I

    .line 872
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2b

    .line 873
    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Runnable;

    invoke-interface {v0, v3}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/Runnable;

    array-length v4, v3

    :goto_1a
    nop

    if-ge v2, v4, :cond_2b

    aget-object v5, v3, v2

    .line 874
    .local v5, "r":Ljava/lang/Runnable;
    invoke-interface {v0, v5}, Ljava/util/concurrent/BlockingQueue;->remove(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_28

    .line 875
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 873
    .end local v5    # "r":Ljava/lang/Runnable;
    :cond_28
    add-int/lit8 v2, v2, 0x1

    goto :goto_1a

    .line 878
    :cond_2b
    return-object v1
.end method

.method private greylist-max-o getTask()Ljava/lang/Runnable;
    .registers 9

    .line 1053
    const/4 v0, 0x0

    .line 1056
    .local v0, "timedOut":Z
    :cond_1
    :goto_1
    iget-object v1, p0, Ljava/util/concurrent/ThreadPoolExecutor;->ctl:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v1

    .line 1059
    .local v1, "c":I
    const/4 v2, 0x0

    invoke-static {v1, v2}, Ljava/util/concurrent/ThreadPoolExecutor;->runStateAtLeast(II)Z

    move-result v3

    const/4 v4, 0x0

    nop

    if-eqz v3, :cond_24

    .line 1060
    const/high16 v3, 0x20000000

    invoke-static {v1, v3}, Ljava/util/concurrent/ThreadPoolExecutor;->runStateAtLeast(II)Z

    move-result v3

    if-nez v3, :cond_20

    iget-object v3, p0, Ljava/util/concurrent/ThreadPoolExecutor;->workQueue:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_24

    .line 1061
    :cond_20
    invoke-direct {p0}, Ljava/util/concurrent/ThreadPoolExecutor;->decrementWorkerCount()V

    .line 1062
    return-object v4

    .line 1065
    :cond_24
    invoke-static {v1}, Ljava/util/concurrent/ThreadPoolExecutor;->workerCountOf(I)I

    move-result v3

    .line 1068
    .local v3, "wc":I
    iget-boolean v5, p0, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut:Z

    const/4 v6, 0x1

    if-nez v5, :cond_31

    iget v5, p0, Ljava/util/concurrent/ThreadPoolExecutor;->corePoolSize:I

    if-le v3, v5, :cond_32

    :cond_31
    move v2, v6

    .line 1070
    .local v2, "timed":Z
    :cond_32
    iget v5, p0, Ljava/util/concurrent/ThreadPoolExecutor;->maximumPoolSize:I

    if-gt v3, v5, :cond_3a

    if-eqz v2, :cond_46

    if-eqz v0, :cond_46

    :cond_3a
    nop

    if-gt v3, v6, :cond_68

    iget-object v5, p0, Ljava/util/concurrent/ThreadPoolExecutor;->workQueue:Ljava/util/concurrent/BlockingQueue;

    .line 1071
    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_46

    goto :goto_68

    .line 1078
    :cond_46
    if-eqz v2, :cond_57

    .line 1079
    :try_start_48
    iget-object v4, p0, Ljava/util/concurrent/ThreadPoolExecutor;->workQueue:Ljava/util/concurrent/BlockingQueue;

    iget-wide v5, p0, Ljava/util/concurrent/ThreadPoolExecutor;->keepAliveTime:J

    sget-object v7, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v4, v5, v6, v7}, Ljava/util/concurrent/BlockingQueue;->poll(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Runnable;

    goto :goto_5f

    .line 1084
    :catch_55
    move-exception v4

    goto :goto_65

    .line 1080
    :cond_57
    iget-object v4, p0, Ljava/util/concurrent/ThreadPoolExecutor;->workQueue:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v4}, Ljava/util/concurrent/BlockingQueue;->take()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Runnable;
    :try_end_5f
    .catch Ljava/lang/InterruptedException; {:try_start_48 .. :try_end_5f} :catch_55

    :goto_5f
    nop

    .line 1081
    .local v4, "r":Ljava/lang/Runnable;
    if-eqz v4, :cond_63

    .line 1082
    return-object v4

    .line 1083
    :cond_63
    const/4 v0, 0x1

    .line 1086
    .end local v4    # "r":Ljava/lang/Runnable;
    goto :goto_67

    .line 1084
    :goto_65
    nop

    .line 1085
    .local v4, "retry":Ljava/lang/InterruptedException;
    const/4 v0, 0x0

    .line 1087
    .end local v1    # "c":I
    .end local v2    # "timed":Z
    .end local v3    # "wc":I
    .end local v4    # "retry":Ljava/lang/InterruptedException;
    :goto_67
    goto :goto_1

    .line 1072
    .restart local v1    # "c":I
    .restart local v2    # "timed":Z
    .restart local v3    # "wc":I
    :cond_68
    :goto_68
    invoke-direct {p0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->compareAndDecrementWorkerCount(I)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 1073
    return-object v4
.end method

.method private greylist-max-o interruptIdleWorkers()V
    .registers 2

    .line 836
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Ljava/util/concurrent/ThreadPoolExecutor;->interruptIdleWorkers(Z)V

    .line 837
    return-void
.end method

.method private greylist-max-o interruptIdleWorkers(Z)V
    .registers 7
    .param p1, "onlyOne"    # Z

    .line 810
    iget-object v0, p0, Ljava/util/concurrent/ThreadPoolExecutor;->mainLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 811
    .local v0, "mainLock":Ljava/util/concurrent/locks/ReentrantLock;
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 813
    :try_start_5
    iget-object v1, p0, Ljava/util/concurrent/ThreadPoolExecutor;->workers:Ljava/util/HashSet;

    invoke-virtual {v1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/concurrent/ThreadPoolExecutor$Worker;

    .line 814
    .local v2, "w":Ljava/util/concurrent/ThreadPoolExecutor$Worker;
    iget-object v3, v2, Ljava/util/concurrent/ThreadPoolExecutor$Worker;->thread:Ljava/lang/Thread;

    .line 815
    .local v3, "t":Ljava/lang/Thread;
    invoke-virtual {v3}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v4

    if-nez v4, :cond_36

    invoke-virtual {v2}, Ljava/util/concurrent/ThreadPoolExecutor$Worker;->tryLock()Z

    move-result v4
    :try_end_23
    .catchall {:try_start_5 .. :try_end_23} :catchall_2c

    if-eqz v4, :cond_36

    .line 817
    :try_start_25
    invoke-virtual {v3}, Ljava/lang/Thread;->interrupt()V
    :try_end_28
    .catch Ljava/lang/SecurityException; {:try_start_25 .. :try_end_28} :catch_34
    .catchall {:try_start_25 .. :try_end_28} :catchall_2e

    .line 820
    :goto_28
    :try_start_28
    invoke-virtual {v2}, Ljava/util/concurrent/ThreadPoolExecutor$Worker;->unlock()V

    .line 821
    goto :goto_36

    .line 827
    .end local v2    # "w":Ljava/util/concurrent/ThreadPoolExecutor$Worker;
    .end local v3    # "t":Ljava/lang/Thread;
    :catchall_2c
    move-exception v1

    goto :goto_40

    .line 820
    .restart local v2    # "w":Ljava/util/concurrent/ThreadPoolExecutor$Worker;
    .restart local v3    # "t":Ljava/lang/Thread;
    :catchall_2e
    move-exception v1

    invoke-virtual {v2}, Ljava/util/concurrent/ThreadPoolExecutor$Worker;->unlock()V

    .line 821
    nop

    .end local v0    # "mainLock":Ljava/util/concurrent/locks/ReentrantLock;
    .end local p0    # "this":Ljava/util/concurrent/ThreadPoolExecutor;
    .end local p1    # "onlyOne":Z
    throw v1
    :try_end_34
    .catchall {:try_start_28 .. :try_end_34} :catchall_2c

    .line 818
    .restart local v0    # "mainLock":Ljava/util/concurrent/locks/ReentrantLock;
    .restart local p0    # "this":Ljava/util/concurrent/ThreadPoolExecutor;
    .restart local p1    # "onlyOne":Z
    :catch_34
    move-exception v4

    goto :goto_28

    .line 823
    :cond_36
    :goto_36
    if-eqz p1, :cond_39

    .line 824
    goto :goto_3b

    .line 823
    :cond_39
    nop

    .line 825
    .end local v2    # "w":Ljava/util/concurrent/ThreadPoolExecutor$Worker;
    .end local v3    # "t":Ljava/lang/Thread;
    goto :goto_b

    .line 827
    :cond_3b
    :goto_3b
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 828
    nop

    .line 829
    return-void

    .line 827
    :goto_40
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 828
    throw v1
.end method

.method private greylist-max-o interruptWorkers()V
    .registers 3

    .line 786
    iget-object v0, p0, Ljava/util/concurrent/ThreadPoolExecutor;->workers:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/concurrent/ThreadPoolExecutor$Worker;

    .line 787
    .local v1, "w":Ljava/util/concurrent/ThreadPoolExecutor$Worker;
    invoke-virtual {v1}, Ljava/util/concurrent/ThreadPoolExecutor$Worker;->interruptIfStarted()V

    .end local v1    # "w":Ljava/util/concurrent/ThreadPoolExecutor$Worker;
    goto :goto_6

    .line 788
    :cond_16
    return-void
.end method

.method private static greylist-max-o isRunning(I)Z
    .registers 2
    .param p0, "c"    # I

    .line 425
    if-gez p0, :cond_4

    const/4 v0, 0x1

    goto :goto_5

    :cond_4
    const/4 v0, 0x0

    :goto_5
    return v0
.end method

.method private greylist-max-o processWorkerExit(Ljava/util/concurrent/ThreadPoolExecutor$Worker;Z)V
    .registers 8
    .param p1, "w"    # Ljava/util/concurrent/ThreadPoolExecutor$Worker;
    .param p2, "completedAbruptly"    # Z

    .line 1008
    if-eqz p2, :cond_5

    .line 1009
    invoke-direct {p0}, Ljava/util/concurrent/ThreadPoolExecutor;->decrementWorkerCount()V

    .line 1011
    :cond_5
    iget-object v0, p0, Ljava/util/concurrent/ThreadPoolExecutor;->mainLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 1012
    .local v0, "mainLock":Ljava/util/concurrent/locks/ReentrantLock;
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 1014
    :try_start_a
    iget-wide v1, p0, Ljava/util/concurrent/ThreadPoolExecutor;->completedTaskCount:J

    iget-wide v3, p1, Ljava/util/concurrent/ThreadPoolExecutor$Worker;->completedTasks:J

    add-long/2addr v1, v3

    iput-wide v1, p0, Ljava/util/concurrent/ThreadPoolExecutor;->completedTaskCount:J

    .line 1015
    iget-object v1, p0, Ljava/util/concurrent/ThreadPoolExecutor;->workers:Ljava/util/HashSet;

    invoke-virtual {v1, p1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z
    :try_end_16
    .catchall {:try_start_a .. :try_end_16} :catchall_4d

    .line 1017
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 1018
    nop

    .line 1020
    invoke-virtual {p0}, Ljava/util/concurrent/ThreadPoolExecutor;->tryTerminate()V

    .line 1022
    iget-object v1, p0, Ljava/util/concurrent/ThreadPoolExecutor;->ctl:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v1

    .line 1023
    .local v1, "c":I
    const/high16 v2, 0x20000000

    invoke-static {v1, v2}, Ljava/util/concurrent/ThreadPoolExecutor;->runStateLessThan(II)Z

    move-result v2

    if-eqz v2, :cond_4c

    .line 1024
    const/4 v2, 0x0

    if-nez p2, :cond_48

    .line 1025
    iget-boolean v3, p0, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut:Z

    if-eqz v3, :cond_34

    move v3, v2

    goto :goto_36

    :cond_34
    iget v3, p0, Ljava/util/concurrent/ThreadPoolExecutor;->corePoolSize:I

    .line 1026
    .local v3, "min":I
    :goto_36
    if-nez v3, :cond_41

    iget-object v4, p0, Ljava/util/concurrent/ThreadPoolExecutor;->workQueue:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_41

    .line 1027
    const/4 v3, 0x1

    .line 1028
    :cond_41
    invoke-static {v1}, Ljava/util/concurrent/ThreadPoolExecutor;->workerCountOf(I)I

    move-result v4

    if-lt v4, v3, :cond_48

    .line 1029
    return-void

    .line 1031
    .end local v3    # "min":I
    :cond_48
    const/4 v3, 0x0

    invoke-direct {p0, v3, v2}, Ljava/util/concurrent/ThreadPoolExecutor;->addWorker(Ljava/lang/Runnable;Z)Z

    .line 1033
    :cond_4c
    return-void

    .line 1017
    .end local v1    # "c":I
    :catchall_4d
    move-exception v1

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 1018
    throw v1
.end method

.method private static greylist-max-o runStateAtLeast(II)Z
    .registers 3
    .param p0, "c"    # I
    .param p1, "s"    # I

    .line 421
    if-lt p0, p1, :cond_4

    const/4 v0, 0x1

    goto :goto_5

    :cond_4
    const/4 v0, 0x0

    :goto_5
    return v0
.end method

.method private static greylist-max-o runStateLessThan(II)Z
    .registers 3
    .param p0, "c"    # I
    .param p1, "s"    # I

    .line 417
    if-ge p0, p1, :cond_4

    const/4 v0, 0x1

    goto :goto_5

    :cond_4
    const/4 v0, 0x0

    :goto_5
    return v0
.end method

.method private static greylist-max-o runStateOf(I)I
    .registers 2
    .param p0, "c"    # I

    .line 407
    const/high16 v0, -0x20000000

    and-int/2addr v0, p0

    return v0
.end method

.method private static greylist-max-o workerCountOf(I)I
    .registers 2
    .param p0, "c"    # I

    .line 408
    const v0, 0x1fffffff

    and-int/2addr v0, p0

    return v0
.end method


# virtual methods
.method protected whitelist test-api afterExecute(Ljava/lang/Runnable;Ljava/lang/Throwable;)V
    .registers 3
    .param p1, "r"    # Ljava/lang/Runnable;
    .param p2, "t"    # Ljava/lang/Throwable;

    .line 2036
    return-void
.end method

.method public whitelist test-api allowCoreThreadTimeOut(Z)V
    .registers 6
    .param p1, "value"    # Z

    .line 1679
    if-eqz p1, :cond_a

    iget-wide v0, p0, Ljava/util/concurrent/ThreadPoolExecutor;->keepAliveTime:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_b

    :cond_a
    goto :goto_13

    .line 1680
    :cond_b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Core threads must have nonzero keep alive times"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1681
    :goto_13
    iget-boolean v0, p0, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut:Z

    if-eq p1, v0, :cond_1e

    .line 1682
    iput-boolean p1, p0, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut:Z

    .line 1683
    if-eqz p1, :cond_1e

    .line 1684
    invoke-direct {p0}, Ljava/util/concurrent/ThreadPoolExecutor;->interruptIdleWorkers()V

    .line 1686
    :cond_1e
    return-void
.end method

.method public whitelist test-api allowsCoreThreadTimeOut()Z
    .registers 2

    .line 1658
    iget-boolean v0, p0, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut:Z

    return v0
.end method

.method public whitelist test-api awaitTermination(JLjava/util/concurrent/TimeUnit;)Z
    .registers 9
    .param p1, "timeout"    # J
    .param p3, "unit"    # Ljava/util/concurrent/TimeUnit;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 1476
    invoke-virtual {p3, p1, p2}, Ljava/util/concurrent/TimeUnit;->toNanos(J)J

    move-result-wide v0

    .line 1477
    .local v0, "nanos":J
    iget-object v2, p0, Ljava/util/concurrent/ThreadPoolExecutor;->mainLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 1478
    .local v2, "mainLock":Ljava/util/concurrent/locks/ReentrantLock;
    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 1480
    :goto_9
    :try_start_9
    iget-object v3, p0, Ljava/util/concurrent/ThreadPoolExecutor;->ctl:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v3

    const/high16 v4, 0x60000000

    invoke-static {v3, v4}, Ljava/util/concurrent/ThreadPoolExecutor;->runStateLessThan(II)Z

    move-result v3
    :try_end_15
    .catchall {:try_start_9 .. :try_end_15} :catchall_2b

    if-eqz v3, :cond_2d

    .line 1481
    const-wide/16 v3, 0x0

    cmp-long v3, v0, v3

    if-gtz v3, :cond_23

    .line 1482
    nop

    .line 1487
    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 1482
    const/4 v3, 0x0

    return v3

    .line 1483
    :cond_23
    :try_start_23
    iget-object v3, p0, Ljava/util/concurrent/ThreadPoolExecutor;->termination:Ljava/util/concurrent/locks/Condition;

    invoke-interface {v3, v0, v1}, Ljava/util/concurrent/locks/Condition;->awaitNanos(J)J

    move-result-wide v3
    :try_end_29
    .catchall {:try_start_23 .. :try_end_29} :catchall_2b

    move-wide v0, v3

    goto :goto_9

    .line 1487
    :catchall_2b
    move-exception v3

    goto :goto_33

    .line 1485
    :cond_2d
    nop

    .line 1487
    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 1485
    const/4 v3, 0x1

    return v3

    .line 1487
    :goto_33
    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 1488
    throw v3
.end method

.method protected whitelist test-api beforeExecute(Ljava/lang/Thread;Ljava/lang/Runnable;)V
    .registers 3
    .param p1, "t"    # Ljava/lang/Thread;
    .param p2, "r"    # Ljava/lang/Runnable;

    .line 1985
    return-void
.end method

.method greylist-max-o ensurePrestart()V
    .registers 4

    .line 1623
    iget-object v0, p0, Ljava/util/concurrent/ThreadPoolExecutor;->ctl:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    invoke-static {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->workerCountOf(I)I

    move-result v0

    .line 1624
    .local v0, "wc":I
    iget v1, p0, Ljava/util/concurrent/ThreadPoolExecutor;->corePoolSize:I

    const/4 v2, 0x0

    if-ge v0, v1, :cond_14

    .line 1625
    const/4 v1, 0x1

    invoke-direct {p0, v2, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->addWorker(Ljava/lang/Runnable;Z)Z

    goto :goto_1a

    .line 1626
    :cond_14
    if-nez v0, :cond_1a

    .line 1627
    const/4 v1, 0x0

    invoke-direct {p0, v2, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->addWorker(Ljava/lang/Runnable;Z)Z

    .line 1628
    :cond_1a
    :goto_1a
    return-void
.end method

.method public whitelist test-api execute(Ljava/lang/Runnable;)V
    .registers 6
    .param p1, "command"    # Ljava/lang/Runnable;

    .line 1350
    if-eqz p1, :cond_58

    .line 1372
    iget-object v0, p0, Ljava/util/concurrent/ThreadPoolExecutor;->ctl:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    .line 1373
    .local v0, "c":I
    invoke-static {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->workerCountOf(I)I

    move-result v1

    iget v2, p0, Ljava/util/concurrent/ThreadPoolExecutor;->corePoolSize:I

    if-ge v1, v2, :cond_1e

    .line 1374
    const/4 v1, 0x1

    invoke-direct {p0, p1, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->addWorker(Ljava/lang/Runnable;Z)Z

    move-result v1

    if-eqz v1, :cond_18

    .line 1375
    return-void

    .line 1376
    :cond_18
    iget-object v1, p0, Ljava/util/concurrent/ThreadPoolExecutor;->ctl:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    .line 1378
    :cond_1e
    invoke-static {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->isRunning(I)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_4e

    iget-object v1, p0, Ljava/util/concurrent/ThreadPoolExecutor;->workQueue:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v1, p1}, Ljava/util/concurrent/BlockingQueue;->offer(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4e

    .line 1379
    iget-object v1, p0, Ljava/util/concurrent/ThreadPoolExecutor;->ctl:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v1

    .line 1380
    .local v1, "recheck":I
    invoke-static {v1}, Ljava/util/concurrent/ThreadPoolExecutor;->isRunning(I)Z

    move-result v3

    if-nez v3, :cond_43

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ThreadPoolExecutor;->remove(Ljava/lang/Runnable;)Z

    move-result v3

    if-eqz v3, :cond_43

    .line 1381
    invoke-virtual {p0, p1}, Ljava/util/concurrent/ThreadPoolExecutor;->reject(Ljava/lang/Runnable;)V

    goto :goto_4d

    .line 1382
    :cond_43
    invoke-static {v1}, Ljava/util/concurrent/ThreadPoolExecutor;->workerCountOf(I)I

    move-result v3

    if-nez v3, :cond_4d

    .line 1383
    const/4 v3, 0x0

    invoke-direct {p0, v3, v2}, Ljava/util/concurrent/ThreadPoolExecutor;->addWorker(Ljava/lang/Runnable;Z)Z

    .line 1384
    .end local v1    # "recheck":I
    :cond_4d
    :goto_4d
    goto :goto_57

    .line 1385
    :cond_4e
    invoke-direct {p0, p1, v2}, Ljava/util/concurrent/ThreadPoolExecutor;->addWorker(Ljava/lang/Runnable;Z)Z

    move-result v1

    if-nez v1, :cond_57

    .line 1386
    invoke-virtual {p0, p1}, Ljava/util/concurrent/ThreadPoolExecutor;->reject(Ljava/lang/Runnable;)V

    .line 1387
    :cond_57
    :goto_57
    return-void

    .line 1351
    .end local v0    # "c":I
    :cond_58
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0}, Ljava/lang/NullPointerException;-><init>()V

    throw v0
.end method

.method protected whitelist test-api finalize()V
    .registers 1
    .annotation runtime Ljava/lang/Deprecated;
        since = "9"
    .end annotation

    .line 1508
    return-void
.end method

.method public whitelist test-api getActiveCount()I
    .registers 6

    .line 1856
    iget-object v0, p0, Ljava/util/concurrent/ThreadPoolExecutor;->mainLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 1857
    .local v0, "mainLock":Ljava/util/concurrent/locks/ReentrantLock;
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 1859
    const/4 v1, 0x0

    .line 1860
    .local v1, "n":I
    :try_start_6
    iget-object v2, p0, Ljava/util/concurrent/ThreadPoolExecutor;->workers:Ljava/util/HashSet;

    invoke-virtual {v2}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_23

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/concurrent/ThreadPoolExecutor$Worker;

    .line 1861
    .local v3, "w":Ljava/util/concurrent/ThreadPoolExecutor$Worker;
    invoke-virtual {v3}, Ljava/util/concurrent/ThreadPoolExecutor$Worker;->isLocked()Z

    move-result v4
    :try_end_1c
    .catchall {:try_start_6 .. :try_end_1c} :catchall_21

    if-eqz v4, :cond_20

    .line 1862
    add-int/lit8 v1, v1, 0x1

    .line 1861
    .end local v3    # "w":Ljava/util/concurrent/ThreadPoolExecutor$Worker;
    :cond_20
    goto :goto_c

    .line 1865
    .end local v1    # "n":I
    :catchall_21
    move-exception v1

    goto :goto_28

    .line 1863
    .restart local v1    # "n":I
    :cond_23
    nop

    .line 1865
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 1863
    return v1

    .line 1865
    .end local v1    # "n":I
    :goto_28
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 1866
    throw v1
.end method

.method public whitelist test-api getCompletedTaskCount()J
    .registers 8

    .line 1919
    iget-object v0, p0, Ljava/util/concurrent/ThreadPoolExecutor;->mainLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 1920
    .local v0, "mainLock":Ljava/util/concurrent/locks/ReentrantLock;
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 1922
    :try_start_5
    iget-wide v1, p0, Ljava/util/concurrent/ThreadPoolExecutor;->completedTaskCount:J

    .line 1923
    .local v1, "n":J
    iget-object v3, p0, Ljava/util/concurrent/ThreadPoolExecutor;->workers:Ljava/util/HashSet;

    invoke-virtual {v3}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_d
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1f

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/concurrent/ThreadPoolExecutor$Worker;

    .line 1924
    .local v4, "w":Ljava/util/concurrent/ThreadPoolExecutor$Worker;
    iget-wide v5, v4, Ljava/util/concurrent/ThreadPoolExecutor$Worker;->completedTasks:J
    :try_end_1b
    .catchall {:try_start_5 .. :try_end_1b} :catchall_1d

    add-long/2addr v1, v5

    .end local v4    # "w":Ljava/util/concurrent/ThreadPoolExecutor$Worker;
    goto :goto_d

    .line 1927
    .end local v1    # "n":J
    :catchall_1d
    move-exception v1

    goto :goto_24

    .line 1925
    .restart local v1    # "n":J
    :cond_1f
    nop

    .line 1927
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 1925
    return-wide v1

    .line 1927
    .end local v1    # "n":J
    :goto_24
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 1928
    throw v1
.end method

.method public whitelist test-api getCorePoolSize()I
    .registers 2

    .line 1602
    iget v0, p0, Ljava/util/concurrent/ThreadPoolExecutor;->corePoolSize:I

    return v0
.end method

.method public whitelist test-api getKeepAliveTime(Ljava/util/concurrent/TimeUnit;)J
    .registers 5
    .param p1, "unit"    # Ljava/util/concurrent/TimeUnit;

    .line 1759
    iget-wide v0, p0, Ljava/util/concurrent/ThreadPoolExecutor;->keepAliveTime:J

    sget-object v2, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p1, v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->convert(JLjava/util/concurrent/TimeUnit;)J

    move-result-wide v0

    return-wide v0
.end method

.method public whitelist test-api getLargestPoolSize()I
    .registers 3

    .line 1876
    iget-object v0, p0, Ljava/util/concurrent/ThreadPoolExecutor;->mainLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 1877
    .local v0, "mainLock":Ljava/util/concurrent/locks/ReentrantLock;
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 1879
    :try_start_5
    iget v1, p0, Ljava/util/concurrent/ThreadPoolExecutor;->largestPoolSize:I
    :try_end_7
    .catchall {:try_start_5 .. :try_end_7} :catchall_b

    .line 1881
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 1879
    return v1

    .line 1881
    :catchall_b
    move-exception v1

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 1882
    throw v1
.end method

.method public whitelist test-api getMaximumPoolSize()I
    .registers 2

    .line 1715
    iget v0, p0, Ljava/util/concurrent/ThreadPoolExecutor;->maximumPoolSize:I

    return v0
.end method

.method public whitelist test-api getPoolSize()I
    .registers 4

    .line 1837
    iget-object v0, p0, Ljava/util/concurrent/ThreadPoolExecutor;->mainLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 1838
    .local v0, "mainLock":Ljava/util/concurrent/locks/ReentrantLock;
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 1842
    :try_start_5
    iget-object v1, p0, Ljava/util/concurrent/ThreadPoolExecutor;->ctl:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {v1, v2}, Ljava/util/concurrent/ThreadPoolExecutor;->runStateAtLeast(II)Z

    move-result v1

    if-eqz v1, :cond_15

    const/4 v1, 0x0

    goto :goto_1b

    .line 1843
    :cond_15
    iget-object v1, p0, Ljava/util/concurrent/ThreadPoolExecutor;->workers:Ljava/util/HashSet;

    invoke-virtual {v1}, Ljava/util/HashSet;->size()I

    move-result v1
    :try_end_1b
    .catchall {:try_start_5 .. :try_end_1b} :catchall_1f

    .line 1845
    :goto_1b
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 1842
    return v1

    .line 1845
    :catchall_1f
    move-exception v1

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 1846
    throw v1
.end method

.method public whitelist test-api getQueue()Ljava/util/concurrent/BlockingQueue;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/concurrent/BlockingQueue<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation

    .line 1773
    iget-object v0, p0, Ljava/util/concurrent/ThreadPoolExecutor;->workQueue:Ljava/util/concurrent/BlockingQueue;

    return-object v0
.end method

.method public whitelist test-api getRejectedExecutionHandler()Ljava/util/concurrent/RejectedExecutionHandler;
    .registers 2

    .line 1553
    iget-object v0, p0, Ljava/util/concurrent/ThreadPoolExecutor;->handler:Ljava/util/concurrent/RejectedExecutionHandler;

    return-object v0
.end method

.method public whitelist test-api getTaskCount()J
    .registers 8

    .line 1894
    iget-object v0, p0, Ljava/util/concurrent/ThreadPoolExecutor;->mainLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 1895
    .local v0, "mainLock":Ljava/util/concurrent/locks/ReentrantLock;
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 1897
    :try_start_5
    iget-wide v1, p0, Ljava/util/concurrent/ThreadPoolExecutor;->completedTaskCount:J

    .line 1898
    .local v1, "n":J
    iget-object v3, p0, Ljava/util/concurrent/ThreadPoolExecutor;->workers:Ljava/util/HashSet;

    invoke-virtual {v3}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_d
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_28

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/concurrent/ThreadPoolExecutor$Worker;

    .line 1899
    .local v4, "w":Ljava/util/concurrent/ThreadPoolExecutor$Worker;
    iget-wide v5, v4, Ljava/util/concurrent/ThreadPoolExecutor$Worker;->completedTasks:J

    add-long/2addr v1, v5

    .line 1900
    invoke-virtual {v4}, Ljava/util/concurrent/ThreadPoolExecutor$Worker;->isLocked()Z

    move-result v5

    if-eqz v5, :cond_25

    .line 1901
    const-wide/16 v5, 0x1

    add-long/2addr v1, v5

    .line 1902
    .end local v4    # "w":Ljava/util/concurrent/ThreadPoolExecutor$Worker;
    :cond_25
    goto :goto_d

    .line 1905
    .end local v1    # "n":J
    :catchall_26
    move-exception v1

    goto :goto_34

    .line 1903
    .restart local v1    # "n":J
    :cond_28
    iget-object v3, p0, Ljava/util/concurrent/ThreadPoolExecutor;->workQueue:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v3}, Ljava/util/Collection;->size()I

    move-result v3
    :try_end_2e
    .catchall {:try_start_5 .. :try_end_2e} :catchall_26

    int-to-long v3, v3

    add-long/2addr v3, v1

    .line 1905
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 1903
    return-wide v3

    .line 1905
    .end local v1    # "n":J
    :goto_34
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 1906
    throw v1
.end method

.method public whitelist test-api getThreadFactory()Ljava/util/concurrent/ThreadFactory;
    .registers 2

    .line 1530
    iget-object v0, p0, Ljava/util/concurrent/ThreadPoolExecutor;->threadFactory:Ljava/util/concurrent/ThreadFactory;

    return-object v0
.end method

.method public whitelist test-api isShutdown()Z
    .registers 3

    .line 1446
    iget-object v0, p0, Ljava/util/concurrent/ThreadPoolExecutor;->ctl:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->runStateAtLeast(II)Z

    move-result v0

    return v0
.end method

.method blacklist isStopped()Z
    .registers 3

    .line 1451
    iget-object v0, p0, Ljava/util/concurrent/ThreadPoolExecutor;->ctl:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    const/high16 v1, 0x20000000

    invoke-static {v0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->runStateAtLeast(II)Z

    move-result v0

    return v0
.end method

.method public whitelist test-api isTerminated()Z
    .registers 3

    .line 1471
    iget-object v0, p0, Ljava/util/concurrent/ThreadPoolExecutor;->ctl:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    const/high16 v1, 0x60000000

    invoke-static {v0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->runStateAtLeast(II)Z

    move-result v0

    return v0
.end method

.method public whitelist test-api isTerminating()Z
    .registers 4

    .line 1466
    iget-object v0, p0, Ljava/util/concurrent/ThreadPoolExecutor;->ctl:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    .line 1467
    .local v0, "c":I
    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->runStateAtLeast(II)Z

    move-result v2

    if-eqz v2, :cond_16

    const/high16 v2, 0x60000000

    invoke-static {v0, v2}, Ljava/util/concurrent/ThreadPoolExecutor;->runStateLessThan(II)Z

    move-result v2

    if-eqz v2, :cond_16

    const/4 v1, 0x1

    :cond_16
    return v1
.end method

.method greylist-max-o onShutdown()V
    .registers 1

    .line 860
    return-void
.end method

.method public whitelist test-api prestartAllCoreThreads()I
    .registers 4

    .line 1638
    const/4 v0, 0x0

    .line 1639
    .local v0, "n":I
    :goto_1
    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-direct {p0, v1, v2}, Ljava/util/concurrent/ThreadPoolExecutor;->addWorker(Ljava/lang/Runnable;Z)Z

    move-result v1

    if-eqz v1, :cond_c

    .line 1640
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 1641
    :cond_c
    return v0
.end method

.method public whitelist test-api prestartCoreThread()Z
    .registers 3

    .line 1614
    iget-object v0, p0, Ljava/util/concurrent/ThreadPoolExecutor;->ctl:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    invoke-static {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->workerCountOf(I)I

    move-result v0

    iget v1, p0, Ljava/util/concurrent/ThreadPoolExecutor;->corePoolSize:I

    nop

    if-ge v0, v1, :cond_18

    .line 1615
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->addWorker(Ljava/lang/Runnable;Z)Z

    move-result v0

    if-eqz v0, :cond_18

    goto :goto_19

    :cond_18
    const/4 v1, 0x0

    .line 1614
    :goto_19
    return v1
.end method

.method public whitelist test-api purge()V
    .registers 8

    .line 1809
    iget-object v0, p0, Ljava/util/concurrent/ThreadPoolExecutor;->workQueue:Ljava/util/concurrent/BlockingQueue;

    .line 1811
    .local v0, "q":Ljava/util/concurrent/BlockingQueue;, "Ljava/util/concurrent/BlockingQueue<Ljava/lang/Runnable;>;"
    :try_start_2
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 1812
    .local v1, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/Runnable;>;"
    :goto_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_26

    .line 1813
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Runnable;

    .line 1814
    .local v2, "r":Ljava/lang/Runnable;
    instance-of v3, v2, Ljava/util/concurrent/Future;

    if-eqz v3, :cond_25

    move-object v3, v2

    check-cast v3, Ljava/util/concurrent/Future;

    invoke-interface {v3}, Ljava/util/concurrent/Future;->isCancelled()Z

    move-result v3

    if-eqz v3, :cond_25

    .line 1815
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V
    :try_end_22
    .catch Ljava/util/ConcurrentModificationException; {:try_start_2 .. :try_end_22} :catch_23

    goto :goto_25

    .line 1817
    .end local v1    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/Runnable;>;"
    .end local v2    # "r":Ljava/lang/Runnable;
    :catch_23
    move-exception v1

    goto :goto_28

    .line 1816
    .restart local v1    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/Runnable;>;"
    :cond_25
    :goto_25
    goto :goto_6

    .line 1812
    :cond_26
    nop

    .line 1824
    .end local v1    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/Runnable;>;"
    goto :goto_47

    .line 1817
    :goto_28
    nop

    .line 1821
    .local v1, "fallThrough":Ljava/util/ConcurrentModificationException;
    invoke-interface {v0}, Ljava/util/Collection;->toArray()[Ljava/lang/Object;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    :goto_2f
    nop

    if-ge v4, v3, :cond_47

    aget-object v5, v2, v4

    .line 1822
    .local v5, "r":Ljava/lang/Object;
    instance-of v6, v5, Ljava/util/concurrent/Future;

    if-eqz v6, :cond_44

    move-object v6, v5

    check-cast v6, Ljava/util/concurrent/Future;

    invoke-interface {v6}, Ljava/util/concurrent/Future;->isCancelled()Z

    move-result v6

    if-eqz v6, :cond_44

    .line 1823
    invoke-interface {v0, v5}, Ljava/util/concurrent/BlockingQueue;->remove(Ljava/lang/Object;)Z

    .line 1821
    .end local v5    # "r":Ljava/lang/Object;
    :cond_44
    add-int/lit8 v4, v4, 0x1

    goto :goto_2f

    .line 1826
    .end local v1    # "fallThrough":Ljava/util/ConcurrentModificationException;
    :cond_47
    :goto_47
    invoke-virtual {p0}, Ljava/util/concurrent/ThreadPoolExecutor;->tryTerminate()V

    .line 1827
    return-void
.end method

.method final greylist-max-o reject(Ljava/lang/Runnable;)V
    .registers 3
    .param p1, "command"    # Ljava/lang/Runnable;

    .line 851
    iget-object v0, p0, Ljava/util/concurrent/ThreadPoolExecutor;->handler:Ljava/util/concurrent/RejectedExecutionHandler;

    invoke-interface {v0, p1, p0}, Ljava/util/concurrent/RejectedExecutionHandler;->rejectedExecution(Ljava/lang/Runnable;Ljava/util/concurrent/ThreadPoolExecutor;)V

    .line 852
    return-void
.end method

.method public whitelist test-api remove(Ljava/lang/Runnable;)Z
    .registers 3
    .param p1, "task"    # Ljava/lang/Runnable;

    .line 1793
    iget-object v0, p0, Ljava/util/concurrent/ThreadPoolExecutor;->workQueue:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v0, p1}, Ljava/util/concurrent/BlockingQueue;->remove(Ljava/lang/Object;)Z

    move-result v0

    .line 1794
    .local v0, "removed":Z
    invoke-virtual {p0}, Ljava/util/concurrent/ThreadPoolExecutor;->tryTerminate()V

    .line 1795
    return v0
.end method

.method final greylist-max-o runWorker(Ljava/util/concurrent/ThreadPoolExecutor$Worker;)V
    .registers 10
    .param p1, "w"    # Ljava/util/concurrent/ThreadPoolExecutor$Worker;

    .line 1134
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    .line 1135
    .local v0, "wt":Ljava/lang/Thread;
    iget-object v1, p1, Ljava/util/concurrent/ThreadPoolExecutor$Worker;->firstTask:Ljava/lang/Runnable;

    .line 1136
    .local v1, "task":Ljava/lang/Runnable;
    const/4 v2, 0x0

    iput-object v2, p1, Ljava/util/concurrent/ThreadPoolExecutor$Worker;->firstTask:Ljava/lang/Runnable;

    .line 1137
    invoke-virtual {p1}, Ljava/util/concurrent/ThreadPoolExecutor$Worker;->unlock()V

    .line 1138
    const/4 v3, 0x1

    .line 1140
    .local v3, "completedAbruptly":Z
    :goto_d
    if-nez v1, :cond_16

    :try_start_f
    invoke-direct {p0}, Ljava/util/concurrent/ThreadPoolExecutor;->getTask()Ljava/lang/Runnable;

    move-result-object v4
    :try_end_13
    .catchall {:try_start_f .. :try_end_13} :catchall_1d

    move-object v1, v4

    if-eqz v4, :cond_17

    :cond_16
    goto :goto_1f

    .line 1166
    :cond_17
    const/4 v2, 0x0

    .line 1168
    .end local v3    # "completedAbruptly":Z
    .local v2, "completedAbruptly":Z
    invoke-direct {p0, p1, v2}, Ljava/util/concurrent/ThreadPoolExecutor;->processWorkerExit(Ljava/util/concurrent/ThreadPoolExecutor$Worker;Z)V

    .line 1169
    nop

    .line 1170
    return-void

    .line 1168
    .end local v2    # "completedAbruptly":Z
    .restart local v3    # "completedAbruptly":Z
    :catchall_1d
    move-exception v2

    goto :goto_73

    .line 1141
    :goto_1f
    :try_start_1f
    invoke-virtual {p1}, Ljava/util/concurrent/ThreadPoolExecutor$Worker;->lock()V

    .line 1146
    iget-object v4, p0, Ljava/util/concurrent/ThreadPoolExecutor;->ctl:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v4

    const/high16 v5, 0x20000000

    invoke-static {v4, v5}, Ljava/util/concurrent/ThreadPoolExecutor;->runStateAtLeast(II)Z

    move-result v4

    if-nez v4, :cond_42

    .line 1147
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v4

    if-eqz v4, :cond_4b

    iget-object v4, p0, Ljava/util/concurrent/ThreadPoolExecutor;->ctl:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 1148
    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v4

    invoke-static {v4, v5}, Ljava/util/concurrent/ThreadPoolExecutor;->runStateAtLeast(II)Z

    move-result v4

    if-eqz v4, :cond_4b

    .line 1149
    :cond_42
    invoke-virtual {v0}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v4

    if-nez v4, :cond_4b

    .line 1150
    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V
    :try_end_4b
    .catchall {:try_start_1f .. :try_end_4b} :catchall_1d

    .line 1152
    :cond_4b
    const-wide/16 v4, 0x1

    :try_start_4d
    invoke-virtual {p0, v0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->beforeExecute(Ljava/lang/Thread;Ljava/lang/Runnable;)V
    :try_end_50
    .catchall {:try_start_4d .. :try_end_50} :catchall_67

    .line 1154
    :try_start_50
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    .line 1155
    invoke-virtual {p0, v1, v2}, Ljava/util/concurrent/ThreadPoolExecutor;->afterExecute(Ljava/lang/Runnable;Ljava/lang/Throwable;)V
    :try_end_56
    .catchall {:try_start_50 .. :try_end_56} :catchall_61

    .line 1159
    nop

    .line 1161
    const/4 v1, 0x0

    .line 1162
    :try_start_58
    iget-wide v6, p1, Ljava/util/concurrent/ThreadPoolExecutor$Worker;->completedTasks:J

    add-long/2addr v6, v4

    iput-wide v6, p1, Ljava/util/concurrent/ThreadPoolExecutor$Worker;->completedTasks:J

    .line 1163
    invoke-virtual {p1}, Ljava/util/concurrent/ThreadPoolExecutor$Worker;->unlock()V
    :try_end_60
    .catchall {:try_start_58 .. :try_end_60} :catchall_1d

    .line 1164
    goto :goto_d

    .line 1156
    :catchall_61
    move-exception v2

    .line 1157
    .local v2, "ex":Ljava/lang/Throwable;
    :try_start_62
    invoke-virtual {p0, v1, v2}, Ljava/util/concurrent/ThreadPoolExecutor;->afterExecute(Ljava/lang/Runnable;Ljava/lang/Throwable;)V

    .line 1158
    nop

    .end local v0    # "wt":Ljava/lang/Thread;
    .end local v1    # "task":Ljava/lang/Runnable;
    .end local v3    # "completedAbruptly":Z
    .end local p0    # "this":Ljava/util/concurrent/ThreadPoolExecutor;
    .end local p1    # "w":Ljava/util/concurrent/ThreadPoolExecutor$Worker;
    throw v2
    :try_end_67
    .catchall {:try_start_62 .. :try_end_67} :catchall_67

    .line 1161
    .end local v2    # "ex":Ljava/lang/Throwable;
    .restart local v0    # "wt":Ljava/lang/Thread;
    .restart local v1    # "task":Ljava/lang/Runnable;
    .restart local v3    # "completedAbruptly":Z
    .restart local p0    # "this":Ljava/util/concurrent/ThreadPoolExecutor;
    .restart local p1    # "w":Ljava/util/concurrent/ThreadPoolExecutor$Worker;
    :catchall_67
    move-exception v2

    const/4 v1, 0x0

    .line 1162
    :try_start_69
    iget-wide v6, p1, Ljava/util/concurrent/ThreadPoolExecutor$Worker;->completedTasks:J

    add-long/2addr v6, v4

    iput-wide v6, p1, Ljava/util/concurrent/ThreadPoolExecutor$Worker;->completedTasks:J

    .line 1163
    invoke-virtual {p1}, Ljava/util/concurrent/ThreadPoolExecutor$Worker;->unlock()V

    .line 1164
    nop

    .end local v0    # "wt":Ljava/lang/Thread;
    .end local v1    # "task":Ljava/lang/Runnable;
    .end local v3    # "completedAbruptly":Z
    .end local p0    # "this":Ljava/util/concurrent/ThreadPoolExecutor;
    .end local p1    # "w":Ljava/util/concurrent/ThreadPoolExecutor$Worker;
    throw v2
    :try_end_73
    .catchall {:try_start_69 .. :try_end_73} :catchall_1d

    .line 1168
    .restart local v0    # "wt":Ljava/lang/Thread;
    .restart local v1    # "task":Ljava/lang/Runnable;
    .restart local v3    # "completedAbruptly":Z
    .restart local p0    # "this":Ljava/util/concurrent/ThreadPoolExecutor;
    .restart local p1    # "w":Ljava/util/concurrent/ThreadPoolExecutor$Worker;
    :goto_73
    invoke-direct {p0, p1, v3}, Ljava/util/concurrent/ThreadPoolExecutor;->processWorkerExit(Ljava/util/concurrent/ThreadPoolExecutor$Worker;Z)V

    .line 1169
    throw v2
.end method

.method public whitelist test-api setCorePoolSize(I)V
    .registers 6
    .param p1, "corePoolSize"    # I

    .line 1575
    if-ltz p1, :cond_3c

    .line 1578
    iget v0, p0, Ljava/util/concurrent/ThreadPoolExecutor;->corePoolSize:I

    sub-int v0, p1, v0

    .line 1579
    .local v0, "delta":I
    iput p1, p0, Ljava/util/concurrent/ThreadPoolExecutor;->corePoolSize:I

    .line 1580
    iget-object v1, p0, Ljava/util/concurrent/ThreadPoolExecutor;->ctl:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v1

    invoke-static {v1}, Ljava/util/concurrent/ThreadPoolExecutor;->workerCountOf(I)I

    move-result v1

    if-le v1, p1, :cond_18

    .line 1581
    invoke-direct {p0}, Ljava/util/concurrent/ThreadPoolExecutor;->interruptIdleWorkers()V

    goto :goto_3b

    .line 1582
    :cond_18
    if-lez v0, :cond_3b

    .line 1587
    iget-object v1, p0, Ljava/util/concurrent/ThreadPoolExecutor;->workQueue:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v1}, Ljava/util/Collection;->size()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 1588
    .local v1, "k":I
    :goto_24
    add-int/lit8 v2, v1, -0x1

    .end local v1    # "k":I
    .local v2, "k":I
    if-lez v1, :cond_3b

    const/4 v1, 0x0

    const/4 v3, 0x1

    invoke-direct {p0, v1, v3}, Ljava/util/concurrent/ThreadPoolExecutor;->addWorker(Ljava/lang/Runnable;Z)Z

    move-result v1

    if-eqz v1, :cond_3b

    .line 1589
    iget-object v1, p0, Ljava/util/concurrent/ThreadPoolExecutor;->workQueue:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_39

    .line 1590
    goto :goto_3b

    .line 1589
    :cond_39
    move v1, v2

    goto :goto_24

    .line 1593
    .end local v2    # "k":I
    :cond_3b
    :goto_3b
    return-void

    .line 1577
    .end local v0    # "delta":I
    :cond_3c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
.end method

.method public whitelist test-api setKeepAliveTime(JLjava/util/concurrent/TimeUnit;)V
    .registers 10
    .param p1, "time"    # J
    .param p3, "unit"    # Ljava/util/concurrent/TimeUnit;

    .line 1735
    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_2b

    .line 1737
    cmp-long v2, p1, v0

    if-nez v2, :cond_10

    invoke-virtual {p0}, Ljava/util/concurrent/ThreadPoolExecutor;->allowsCoreThreadTimeOut()Z

    move-result v2

    if-nez v2, :cond_11

    :cond_10
    goto :goto_19

    .line 1738
    :cond_11
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Core threads must have nonzero keep alive times"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1739
    :goto_19
    invoke-virtual {p3, p1, p2}, Ljava/util/concurrent/TimeUnit;->toNanos(J)J

    move-result-wide v2

    .line 1740
    .local v2, "keepAliveTime":J
    iget-wide v4, p0, Ljava/util/concurrent/ThreadPoolExecutor;->keepAliveTime:J

    sub-long v4, v2, v4

    .line 1741
    .local v4, "delta":J
    iput-wide v2, p0, Ljava/util/concurrent/ThreadPoolExecutor;->keepAliveTime:J

    .line 1742
    cmp-long v0, v4, v0

    if-gez v0, :cond_2a

    .line 1743
    invoke-direct {p0}, Ljava/util/concurrent/ThreadPoolExecutor;->interruptIdleWorkers()V

    .line 1744
    :cond_2a
    return-void

    .line 1736
    .end local v2    # "keepAliveTime":J
    .end local v4    # "delta":J
    :cond_2b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
.end method

.method public whitelist test-api setMaximumPoolSize(I)V
    .registers 3
    .param p1, "maximumPoolSize"    # I

    .line 1701
    if-lez p1, :cond_18

    iget v0, p0, Ljava/util/concurrent/ThreadPoolExecutor;->corePoolSize:I

    if-lt p1, v0, :cond_18

    .line 1703
    iput p1, p0, Ljava/util/concurrent/ThreadPoolExecutor;->maximumPoolSize:I

    .line 1704
    iget-object v0, p0, Ljava/util/concurrent/ThreadPoolExecutor;->ctl:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    invoke-static {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->workerCountOf(I)I

    move-result v0

    if-le v0, p1, :cond_17

    .line 1705
    invoke-direct {p0}, Ljava/util/concurrent/ThreadPoolExecutor;->interruptIdleWorkers()V

    .line 1706
    :cond_17
    return-void

    .line 1702
    :cond_18
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
.end method

.method public whitelist test-api setRejectedExecutionHandler(Ljava/util/concurrent/RejectedExecutionHandler;)V
    .registers 3
    .param p1, "handler"    # Ljava/util/concurrent/RejectedExecutionHandler;

    .line 1541
    if-eqz p1, :cond_5

    .line 1543
    iput-object p1, p0, Ljava/util/concurrent/ThreadPoolExecutor;->handler:Ljava/util/concurrent/RejectedExecutionHandler;

    .line 1544
    return-void

    .line 1542
    :cond_5
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0}, Ljava/lang/NullPointerException;-><init>()V

    throw v0
.end method

.method public whitelist test-api setThreadFactory(Ljava/util/concurrent/ThreadFactory;)V
    .registers 3
    .param p1, "threadFactory"    # Ljava/util/concurrent/ThreadFactory;

    .line 1518
    if-eqz p1, :cond_5

    .line 1520
    iput-object p1, p0, Ljava/util/concurrent/ThreadPoolExecutor;->threadFactory:Ljava/util/concurrent/ThreadFactory;

    .line 1521
    return-void

    .line 1519
    :cond_5
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0}, Ljava/lang/NullPointerException;-><init>()V

    throw v0
.end method

.method public whitelist test-api shutdown()V
    .registers 3

    .line 1400
    iget-object v0, p0, Ljava/util/concurrent/ThreadPoolExecutor;->mainLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 1401
    .local v0, "mainLock":Ljava/util/concurrent/locks/ReentrantLock;
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 1403
    :try_start_5
    invoke-direct {p0}, Ljava/util/concurrent/ThreadPoolExecutor;->checkShutdownAccess()V

    .line 1404
    const/4 v1, 0x0

    invoke-direct {p0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->advanceRunState(I)V

    .line 1405
    invoke-direct {p0}, Ljava/util/concurrent/ThreadPoolExecutor;->interruptIdleWorkers()V

    .line 1406
    invoke-virtual {p0}, Ljava/util/concurrent/ThreadPoolExecutor;->onShutdown()V
    :try_end_12
    .catchall {:try_start_5 .. :try_end_12} :catchall_1a

    .line 1408
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 1409
    nop

    .line 1410
    invoke-virtual {p0}, Ljava/util/concurrent/ThreadPoolExecutor;->tryTerminate()V

    .line 1411
    return-void

    .line 1408
    :catchall_1a
    move-exception v1

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 1409
    throw v1
.end method

.method public whitelist test-api shutdownNow()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation

    .line 1431
    iget-object v0, p0, Ljava/util/concurrent/ThreadPoolExecutor;->mainLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 1432
    .local v0, "mainLock":Ljava/util/concurrent/locks/ReentrantLock;
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 1434
    :try_start_5
    invoke-direct {p0}, Ljava/util/concurrent/ThreadPoolExecutor;->checkShutdownAccess()V

    .line 1435
    const/high16 v1, 0x20000000

    invoke-direct {p0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->advanceRunState(I)V

    .line 1436
    invoke-direct {p0}, Ljava/util/concurrent/ThreadPoolExecutor;->interruptWorkers()V

    .line 1437
    invoke-direct {p0}, Ljava/util/concurrent/ThreadPoolExecutor;->drainQueue()Ljava/util/List;

    move-result-object v1
    :try_end_14
    .catchall {:try_start_5 .. :try_end_14} :catchall_1c

    .line 1439
    .local v1, "tasks":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Runnable;>;"
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 1440
    nop

    .line 1441
    invoke-virtual {p0}, Ljava/util/concurrent/ThreadPoolExecutor;->tryTerminate()V

    .line 1442
    return-object v1

    .line 1439
    .end local v1    # "tasks":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Runnable;>;"
    :catchall_1c
    move-exception v1

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 1440
    throw v1
.end method

.method protected whitelist test-api terminated()V
    .registers 1

    .line 2044
    return-void
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 10

    .line 1941
    iget-object v0, p0, Ljava/util/concurrent/ThreadPoolExecutor;->mainLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 1942
    .local v0, "mainLock":Ljava/util/concurrent/locks/ReentrantLock;
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 1944
    :try_start_5
    iget-wide v1, p0, Ljava/util/concurrent/ThreadPoolExecutor;->completedTaskCount:J

    .line 1945
    .local v1, "ncompleted":J
    const/4 v3, 0x0

    .line 1946
    .local v3, "nactive":I
    iget-object v4, p0, Ljava/util/concurrent/ThreadPoolExecutor;->workers:Ljava/util/HashSet;

    invoke-virtual {v4}, Ljava/util/HashSet;->size()I

    move-result v4

    .line 1947
    .local v4, "nworkers":I
    iget-object v5, p0, Ljava/util/concurrent/ThreadPoolExecutor;->workers:Ljava/util/HashSet;

    invoke-virtual {v5}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_14
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2e

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/concurrent/ThreadPoolExecutor$Worker;

    .line 1948
    .local v6, "w":Ljava/util/concurrent/ThreadPoolExecutor$Worker;
    iget-wide v7, v6, Ljava/util/concurrent/ThreadPoolExecutor$Worker;->completedTasks:J

    add-long/2addr v1, v7

    .line 1949
    invoke-virtual {v6}, Ljava/util/concurrent/ThreadPoolExecutor$Worker;->isLocked()Z

    move-result v7
    :try_end_27
    .catchall {:try_start_5 .. :try_end_27} :catchall_2c

    if-eqz v7, :cond_2b

    .line 1950
    add-int/lit8 v3, v3, 0x1

    .line 1951
    .end local v6    # "w":Ljava/util/concurrent/ThreadPoolExecutor$Worker;
    :cond_2b
    goto :goto_14

    .line 1953
    .end local v1    # "ncompleted":J
    .end local v3    # "nactive":I
    .end local v4    # "nworkers":I
    :catchall_2c
    move-exception v1

    goto :goto_93

    .restart local v1    # "ncompleted":J
    .restart local v3    # "nactive":I
    .restart local v4    # "nworkers":I
    :cond_2e
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 1954
    nop

    .line 1955
    iget-object v5, p0, Ljava/util/concurrent/ThreadPoolExecutor;->ctl:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v5

    .line 1957
    .local v5, "c":I
    invoke-static {v5}, Ljava/util/concurrent/ThreadPoolExecutor;->isRunning(I)Z

    move-result v6

    if-eqz v6, :cond_41

    const-string v6, "Running"

    goto :goto_4e

    .line 1958
    :cond_41
    const/high16 v6, 0x60000000

    invoke-static {v5, v6}, Ljava/util/concurrent/ThreadPoolExecutor;->runStateAtLeast(II)Z

    move-result v6

    if-eqz v6, :cond_4c

    const-string v6, "Terminated"

    goto :goto_4e

    .line 1959
    :cond_4c
    const-string v6, "Shutting down"

    :goto_4e
    nop

    .line 1960
    .local v6, "runState":Ljava/lang/String;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "["

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ", pool size = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, ", active threads = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, ", queued tasks = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, p0, Ljava/util/concurrent/ThreadPoolExecutor;->workQueue:Ljava/util/concurrent/BlockingQueue;

    .line 1964
    invoke-interface {v8}, Ljava/util/Collection;->size()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, ", completed tasks = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v8, "]"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 1960
    return-object v7

    .line 1953
    .end local v1    # "ncompleted":J
    .end local v3    # "nactive":I
    .end local v4    # "nworkers":I
    .end local v5    # "c":I
    .end local v6    # "runState":Ljava/lang/String;
    :goto_93
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 1954
    throw v1
.end method

.method final greylist-max-o tryTerminate()V
    .registers 7

    .line 727
    nop

    :goto_1
    iget-object v0, p0, Ljava/util/concurrent/ThreadPoolExecutor;->ctl:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    .line 728
    .local v0, "c":I
    invoke-static {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->isRunning(I)Z

    move-result v1

    nop

    if-nez v1, :cond_83

    .line 729
    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {v0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->runStateAtLeast(II)Z

    move-result v2

    nop

    if-nez v2, :cond_83

    .line 730
    const/high16 v2, 0x20000000

    invoke-static {v0, v2}, Ljava/util/concurrent/ThreadPoolExecutor;->runStateLessThan(II)Z

    move-result v2

    if-eqz v2, :cond_28

    iget-object v2, p0, Ljava/util/concurrent/ThreadPoolExecutor;->workQueue:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_28

    goto :goto_83

    .line 732
    :cond_28
    invoke-static {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->workerCountOf(I)I

    move-result v2

    if-eqz v2, :cond_33

    .line 733
    const/4 v1, 0x1

    invoke-direct {p0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->interruptIdleWorkers(Z)V

    .line 734
    return-void

    .line 737
    :cond_33
    iget-object v2, p0, Ljava/util/concurrent/ThreadPoolExecutor;->mainLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 738
    .local v2, "mainLock":Ljava/util/concurrent/locks/ReentrantLock;
    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 740
    :try_start_38
    iget-object v3, p0, Ljava/util/concurrent/ThreadPoolExecutor;->ctl:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v4, 0x0

    invoke-static {v1, v4}, Ljava/util/concurrent/ThreadPoolExecutor;->ctlOf(II)I

    move-result v1

    invoke-virtual {v3, v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->compareAndSet(II)Z

    move-result v1
    :try_end_43
    .catchall {:try_start_38 .. :try_end_43} :catchall_62

    if-eqz v1, :cond_7a

    .line 742
    const/high16 v1, 0x60000000

    :try_start_47
    invoke-virtual {p0}, Ljava/util/concurrent/ThreadPoolExecutor;->terminated()V
    :try_end_4a
    .catchall {:try_start_47 .. :try_end_4a} :catchall_64

    .line 744
    :try_start_4a
    iget-object v3, p0, Ljava/util/concurrent/ThreadPoolExecutor;->ctl:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-static {v1, v4}, Ljava/util/concurrent/ThreadPoolExecutor;->ctlOf(II)I

    move-result v1

    invoke-virtual {v3, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 745
    iget-object v1, p0, Ljava/util/concurrent/ThreadPoolExecutor;->termination:Ljava/util/concurrent/locks/Condition;

    invoke-interface {v1}, Ljava/util/concurrent/locks/Condition;->signalAll()V

    .line 746
    iget-object v1, p0, Ljava/util/concurrent/ThreadPoolExecutor;->container:Ljdk/internal/vm/SharedThreadContainer;

    invoke-virtual {v1}, Ljdk/internal/vm/SharedThreadContainer;->close()V
    :try_end_5d
    .catchall {:try_start_4a .. :try_end_5d} :catchall_62

    .line 747
    nop

    .line 751
    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 748
    return-void

    .line 751
    :catchall_62
    move-exception v1

    goto :goto_7f

    .line 744
    :catchall_64
    move-exception v3

    :try_start_65
    iget-object v5, p0, Ljava/util/concurrent/ThreadPoolExecutor;->ctl:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-static {v1, v4}, Ljava/util/concurrent/ThreadPoolExecutor;->ctlOf(II)I

    move-result v1

    invoke-virtual {v5, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 745
    iget-object v1, p0, Ljava/util/concurrent/ThreadPoolExecutor;->termination:Ljava/util/concurrent/locks/Condition;

    invoke-interface {v1}, Ljava/util/concurrent/locks/Condition;->signalAll()V

    .line 746
    iget-object v1, p0, Ljava/util/concurrent/ThreadPoolExecutor;->container:Ljdk/internal/vm/SharedThreadContainer;

    invoke-virtual {v1}, Ljdk/internal/vm/SharedThreadContainer;->close()V

    .line 747
    nop

    .end local v0    # "c":I
    .end local v2    # "mainLock":Ljava/util/concurrent/locks/ReentrantLock;
    .end local p0    # "this":Ljava/util/concurrent/ThreadPoolExecutor;
    throw v3
    :try_end_7a
    .catchall {:try_start_65 .. :try_end_7a} :catchall_62

    .line 751
    .restart local v0    # "c":I
    .restart local v2    # "mainLock":Ljava/util/concurrent/locks/ReentrantLock;
    .restart local p0    # "this":Ljava/util/concurrent/ThreadPoolExecutor;
    :cond_7a
    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 752
    nop

    .line 754
    .end local v0    # "c":I
    .end local v2    # "mainLock":Ljava/util/concurrent/locks/ReentrantLock;
    goto :goto_1

    .line 751
    .restart local v0    # "c":I
    .restart local v2    # "mainLock":Ljava/util/concurrent/locks/ReentrantLock;
    :goto_7f
    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 752
    throw v1

    .line 731
    .end local v2    # "mainLock":Ljava/util/concurrent/locks/ReentrantLock;
    :cond_83
    :goto_83
    return-void
.end method
