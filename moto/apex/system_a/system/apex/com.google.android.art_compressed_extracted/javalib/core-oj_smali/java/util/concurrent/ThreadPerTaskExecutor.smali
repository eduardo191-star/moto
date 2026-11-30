.class Ljava/util/concurrent/ThreadPerTaskExecutor;
.super Ljdk/internal/vm/ThreadContainer;
.source "ThreadPerTaskExecutor.java"

# interfaces
.implements Ljava/util/concurrent/ExecutorService;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljava/util/concurrent/ThreadPerTaskExecutor$TaskRunner;,
        Ljava/util/concurrent/ThreadPerTaskExecutor$ThreadBoundFuture;,
        Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z = false

.field private static final blacklist JLA:Ljava/lang/JavaLangAccess;

.field private static final blacklist MODIFY_THREAD:Ljava/security/Permission;

.field private static final blacklist RUNNING:I = 0x0

.field private static final blacklist SHUTDOWN:I = 0x1

.field private static final blacklist STATE:Ljava/lang/invoke/VarHandle;

.field private static final blacklist TERMINATED:I = 0x2


# instance fields
.field private final blacklist factory:Ljava/util/concurrent/ThreadFactory;

.field private volatile blacklist key:Ljava/lang/Object;

.field private volatile blacklist state:I

.field private final blacklist terminationSignal:Ljava/util/concurrent/CountDownLatch;

.field private final blacklist threads:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Thread;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic blacklist -$$Nest$mnewThread(Ljava/util/concurrent/ThreadPerTaskExecutor;Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Ljava/util/concurrent/ThreadPerTaskExecutor;->newThread(Ljava/lang/Runnable;)Ljava/lang/Thread;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$mtaskComplete(Ljava/util/concurrent/ThreadPerTaskExecutor;Ljava/lang/Thread;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Ljava/util/concurrent/ThreadPerTaskExecutor;->taskComplete(Ljava/lang/Thread;)V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 4

    .line 47
    nop

    .line 48
    invoke-static {}, Ljdk/internal/access/SharedSecrets;->getJavaLangAccess()Ljava/lang/JavaLangAccess;

    move-result-object v0

    sput-object v0, Ljava/util/concurrent/ThreadPerTaskExecutor;->JLA:Ljava/lang/JavaLangAccess;

    .line 49
    new-instance v0, Ljava/lang/RuntimePermission;

    const-string v1, "modifyThread"

    invoke-direct {v0, v1}, Ljava/lang/RuntimePermission;-><init>(Ljava/lang/String;)V

    sput-object v0, Ljava/util/concurrent/ThreadPerTaskExecutor;->MODIFY_THREAD:Ljava/security/Permission;

    .line 53
    :try_start_10
    invoke-static {}, Ljava/lang/invoke/MethodHandles;->lookup()Ljava/lang/invoke/MethodHandles$Lookup;

    move-result-object v0

    .line 54
    .local v0, "l":Ljava/lang/invoke/MethodHandles$Lookup;
    const-class v1, Ljava/util/concurrent/ThreadPerTaskExecutor;

    const-string v2, "state"

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-virtual {v0, v1, v2, v3}, Ljava/lang/invoke/MethodHandles$Lookup;->findVarHandle(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/invoke/VarHandle;

    move-result-object v1

    sput-object v1, Ljava/util/concurrent/ThreadPerTaskExecutor;->STATE:Ljava/lang/invoke/VarHandle;
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_20} :catch_22

    .line 57
    .end local v0    # "l":Ljava/lang/invoke/MethodHandles$Lookup;
    nop

    .line 58
    return-void

    .line 55
    :catch_22
    move-exception v0

    .line 56
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/ExceptionInInitializerError;

    invoke-direct {v1, v0}, Ljava/lang/ExceptionInInitializerError;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method private constructor blacklist <init>(Ljava/util/concurrent/ThreadFactory;)V
    .registers 4
    .param p1, "factory"    # Ljava/util/concurrent/ThreadFactory;

    .line 74
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Ljdk/internal/vm/ThreadContainer;-><init>(Z)V

    .line 61
    invoke-static {}, Ljava/util/concurrent/ConcurrentHashMap;->newKeySet()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    move-result-object v1

    iput-object v1, p0, Ljava/util/concurrent/ThreadPerTaskExecutor;->threads:Ljava/util/Set;

    .line 62
    new-instance v1, Ljava/util/concurrent/CountDownLatch;

    invoke-direct {v1, v0}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object v1, p0, Ljava/util/concurrent/ThreadPerTaskExecutor;->terminationSignal:Ljava/util/concurrent/CountDownLatch;

    .line 75
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, p1

    check-cast v0, Ljava/util/concurrent/ThreadFactory;

    iput-object v0, p0, Ljava/util/concurrent/ThreadPerTaskExecutor;->factory:Ljava/util/concurrent/ThreadFactory;

    .line 76
    return-void
.end method

.method private blacklist awaitTermination()V
    .registers 6

    .line 188
    invoke-virtual {p0}, Ljava/util/concurrent/ThreadPerTaskExecutor;->isTerminated()Z

    move-result v0

    .line 189
    .local v0, "terminated":Z
    if-nez v0, :cond_29

    .line 190
    const/4 v1, 0x0

    invoke-direct {p0, v1}, Ljava/util/concurrent/ThreadPerTaskExecutor;->tryShutdownAndTerminate(Z)V

    .line 191
    const/4 v1, 0x0

    .line 192
    .local v1, "interrupted":Z
    :goto_b
    if-nez v0, :cond_20

    .line 194
    :try_start_d
    sget-object v2, Ljava/util/concurrent/TimeUnit;->DAYS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x1

    invoke-virtual {p0, v3, v4, v2}, Ljava/util/concurrent/ThreadPerTaskExecutor;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z

    move-result v2
    :try_end_15
    .catch Ljava/lang/InterruptedException; {:try_start_d .. :try_end_15} :catch_17

    move v0, v2

    .line 200
    :cond_16
    :goto_16
    goto :goto_b

    .line 195
    :catch_17
    move-exception v2

    .line 196
    .local v2, "e":Ljava/lang/InterruptedException;
    if-nez v1, :cond_16

    .line 197
    const/4 v3, 0x1

    invoke-direct {p0, v3}, Ljava/util/concurrent/ThreadPerTaskExecutor;->tryShutdownAndTerminate(Z)V

    .line 198
    const/4 v1, 0x1

    goto :goto_16

    .line 202
    .end local v2    # "e":Ljava/lang/InterruptedException;
    :cond_20
    if-eqz v1, :cond_29

    .line 203
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->interrupt()V

    .line 206
    .end local v1    # "interrupted":Z
    :cond_29
    return-void
.end method

.method private blacklist cancelAll(Ljava/util/List;I)V
    .registers 6
    .param p2, "j"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/List<",
            "Ljava/util/concurrent/Future<",
            "TT;>;>;I)V"
        }
    .end annotation

    .line 405
    .local p1, "futures":Ljava/util/List;, "Ljava/util/List<Ljava/util/concurrent/Future<TT;>;>;"
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    .local v0, "size":I
    :goto_4
    if-ge p2, v0, :cond_13

    .line 406
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/concurrent/Future;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Ljava/util/concurrent/Future;->cancel(Z)Z

    .line 405
    add-int/lit8 p2, p2, 0x1

    goto :goto_4

    :cond_13
    nop

    .line 407
    .end local v0    # "size":I
    return-void
.end method

.method private blacklist checkPermission()V
    .registers 3

    .line 94
    invoke-static {}, Ljava/lang/System;->getSecurityManager()Ljava/lang/SecurityManager;

    move-result-object v0

    .line 95
    .local v0, "sm":Ljava/lang/SecurityManager;
    if-eqz v0, :cond_b

    .line 96
    sget-object v1, Ljava/util/concurrent/ThreadPerTaskExecutor;->MODIFY_THREAD:Ljava/security/Permission;

    invoke-virtual {v0, v1}, Ljava/lang/SecurityManager;->checkPermission(Ljava/security/Permission;)V

    .line 98
    :cond_b
    return-void
.end method

.method static blacklist create(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ThreadPerTaskExecutor;
    .registers 3
    .param p0, "factory"    # Ljava/util/concurrent/ThreadFactory;

    .line 82
    new-instance v0, Ljava/util/concurrent/ThreadPerTaskExecutor;

    invoke-direct {v0, p0}, Ljava/util/concurrent/ThreadPerTaskExecutor;-><init>(Ljava/util/concurrent/ThreadFactory;)V

    .line 84
    .local v0, "executor":Ljava/util/concurrent/ThreadPerTaskExecutor;
    invoke-static {v0}, Ljdk/internal/vm/ThreadContainers;->registerContainer(Ljdk/internal/vm/ThreadContainer;)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v0, Ljava/util/concurrent/ThreadPerTaskExecutor;->key:Ljava/lang/Object;

    .line 85
    return-object v0
.end method

.method private blacklist ensureNotShutdown()V
    .registers 3

    .line 104
    iget v0, p0, Ljava/util/concurrent/ThreadPerTaskExecutor;->state:I

    const/4 v1, 0x1

    if-ge v0, v1, :cond_6

    .line 108
    return-void

    .line 106
    :cond_6
    new-instance v0, Ljava/util/concurrent/RejectedExecutionException;

    invoke-direct {v0}, Ljava/util/concurrent/RejectedExecutionException;-><init>()V

    throw v0
.end method

.method private blacklist invokeAny(Ljava/util/Collection;ZJLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;
    .registers 26
    .param p2, "timed"    # Z
    .param p3, "timeout"    # J
    .param p5, "unit"    # Ljava/util/concurrent/TimeUnit;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Collection<",
            "+",
            "Ljava/util/concurrent/Callable<",
            "TT;>;>;ZJ",
            "Ljava/util/concurrent/TimeUnit;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;,
            Ljava/util/concurrent/ExecutionException;,
            Ljava/util/concurrent/TimeoutException;
        }
    .end annotation

    .line 433
    .local p1, "tasks":Ljava/util/Collection;, "Ljava/util/Collection<+Ljava/util/concurrent/Callable<TT;>;>;"
    invoke-interface/range {p1 .. p1}, Ljava/util/Collection;->size()I

    move-result v1

    .line 434
    .local v1, "size":I
    const-string v0, "\'tasks\' is empty"

    if-eqz v1, :cond_fe

    .line 438
    new-instance v2, Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;-><init>(Ljava/lang/Thread;)V

    .line 439
    .local v2, "holder":Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;, "Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder<TT;>;"
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 440
    .local v3, "threadList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Thread;>;"
    if-eqz p2, :cond_21

    move-wide/from16 v6, p3

    move-object/from16 v8, p5

    invoke-virtual {v8, v6, v7}, Ljava/util/concurrent/TimeUnit;->toNanos(J)J

    move-result-wide v9

    goto :goto_27

    :cond_21
    move-wide/from16 v6, p3

    move-object/from16 v8, p5

    const-wide/16 v9, 0x0

    .line 441
    .local v9, "nanos":J
    :goto_27
    if-eqz p2, :cond_2e

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v11

    goto :goto_30

    :cond_2e
    const-wide/16 v11, 0x0

    .line 444
    .local v11, "startNanos":J
    :goto_30
    const/4 v13, 0x0

    .line 445
    .local v13, "count":I
    :try_start_31
    invoke-interface/range {p1 .. p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v14

    .line 446
    .local v14, "iterator":Ljava/util/Iterator;, "Ljava/util/Iterator<+Ljava/util/concurrent/Callable<TT;>;>;"
    :goto_35
    if-ge v13, v1, :cond_62

    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_62

    .line 447
    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/util/concurrent/Callable;

    .line 448
    .local v15, "task":Ljava/util/concurrent/Callable;, "Ljava/util/concurrent/Callable<TT;>;"
    invoke-static {v15}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 449
    const-wide/16 v16, 0x0

    new-instance v4, Ljava/util/concurrent/ThreadPerTaskExecutor$$ExternalSyntheticLambda1;

    invoke-direct {v4, v15, v2}, Ljava/util/concurrent/ThreadPerTaskExecutor$$ExternalSyntheticLambda1;-><init>(Ljava/util/concurrent/Callable;Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;)V
    :try_end_4d
    .catchall {:try_start_31 .. :try_end_4d} :catchall_5d

    move-object/from16 v5, p0

    :try_start_4f
    invoke-direct {v5, v4}, Ljava/util/concurrent/ThreadPerTaskExecutor;->start(Ljava/lang/Runnable;)Ljava/lang/Thread;

    move-result-object v4

    .line 457
    .local v4, "thread":Ljava/lang/Thread;
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 458
    nop

    .end local v4    # "thread":Ljava/lang/Thread;
    .end local v15    # "task":Ljava/util/concurrent/Callable;, "Ljava/util/concurrent/Callable<TT;>;"
    add-int/lit8 v13, v13, 0x1

    .line 459
    goto :goto_35

    .line 489
    .end local v13    # "count":I
    .end local v14    # "iterator":Ljava/util/Iterator;, "Ljava/util/Iterator<+Ljava/util/concurrent/Callable<TT;>;>;"
    :catchall_5a
    move-exception v0

    goto/16 :goto_e3

    :catchall_5d
    move-exception v0

    move-object/from16 v5, p0

    goto/16 :goto_e3

    .line 446
    .restart local v13    # "count":I
    .restart local v14    # "iterator":Ljava/util/Iterator;, "Ljava/util/Iterator<+Ljava/util/concurrent/Callable<TT;>;>;"
    :cond_62
    const-wide/16 v16, 0x0

    move-object/from16 v5, p0

    .line 460
    if-eqz v13, :cond_dd

    .line 464
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v0

    if-nez v0, :cond_d7

    .line 466
    invoke-virtual {v2}, Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;->result()Ljava/lang/Object;

    move-result-object v0

    .line 467
    .local v0, "result":Ljava/lang/Object;, "TT;"
    :goto_72
    if-nez v0, :cond_a7

    invoke-virtual {v2}, Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;->exceptionCount()I

    move-result v4

    if-ge v4, v13, :cond_a7

    .line 468
    if-eqz p2, :cond_92

    .line 469
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v18

    sub-long v18, v18, v11

    sub-long v18, v9, v18

    .line 470
    .local v18, "remainingNanos":J
    cmp-long v4, v18, v16

    if-lez v4, :cond_8c

    .line 472
    invoke-static/range {v18 .. v19}, Ljava/util/concurrent/locks/LockSupport;->parkNanos(J)V

    .line 473
    .end local v18    # "remainingNanos":J
    goto :goto_95

    .line 471
    .restart local v18    # "remainingNanos":J
    :cond_8c
    new-instance v4, Ljava/util/concurrent/TimeoutException;

    invoke-direct {v4}, Ljava/util/concurrent/TimeoutException;-><init>()V

    .end local v1    # "size":I
    .end local v2    # "holder":Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;, "Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder<TT;>;"
    .end local v3    # "threadList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Thread;>;"
    .end local v9    # "nanos":J
    .end local v11    # "startNanos":J
    .end local p0    # "this":Ljava/util/concurrent/ThreadPerTaskExecutor;
    .end local p1    # "tasks":Ljava/util/Collection;, "Ljava/util/Collection<+Ljava/util/concurrent/Callable<TT;>;>;"
    .end local p2    # "timed":Z
    .end local p3    # "timeout":J
    .end local p5    # "unit":Ljava/util/concurrent/TimeUnit;
    throw v4

    .line 474
    .end local v18    # "remainingNanos":J
    .restart local v1    # "size":I
    .restart local v2    # "holder":Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;, "Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder<TT;>;"
    .restart local v3    # "threadList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Thread;>;"
    .restart local v9    # "nanos":J
    .restart local v11    # "startNanos":J
    .restart local p0    # "this":Ljava/util/concurrent/ThreadPerTaskExecutor;
    .restart local p1    # "tasks":Ljava/util/Collection;, "Ljava/util/Collection<+Ljava/util/concurrent/Callable<TT;>;>;"
    .restart local p2    # "timed":Z
    .restart local p3    # "timeout":J
    .restart local p5    # "unit":Ljava/util/concurrent/TimeUnit;
    :cond_92
    invoke-static {}, Ljava/util/concurrent/locks/LockSupport;->park()V

    .line 476
    :goto_95
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v4

    if-nez v4, :cond_a1

    .line 478
    invoke-virtual {v2}, Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;->result()Ljava/lang/Object;

    move-result-object v4

    move-object v0, v4

    goto :goto_72

    .line 477
    :cond_a1
    new-instance v4, Ljava/lang/InterruptedException;

    invoke-direct {v4}, Ljava/lang/InterruptedException;-><init>()V

    .end local v1    # "size":I
    .end local v2    # "holder":Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;, "Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder<TT;>;"
    .end local v3    # "threadList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Thread;>;"
    .end local v9    # "nanos":J
    .end local v11    # "startNanos":J
    .end local p0    # "this":Ljava/util/concurrent/ThreadPerTaskExecutor;
    .end local p1    # "tasks":Ljava/util/Collection;, "Ljava/util/Collection<+Ljava/util/concurrent/Callable<TT;>;>;"
    .end local p2    # "timed":Z
    .end local p3    # "timeout":J
    .end local p5    # "unit":Ljava/util/concurrent/TimeUnit;
    throw v4

    .line 481
    .restart local v1    # "size":I
    .restart local v2    # "holder":Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;, "Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder<TT;>;"
    .restart local v3    # "threadList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Thread;>;"
    .restart local v9    # "nanos":J
    .restart local v11    # "startNanos":J
    .restart local p0    # "this":Ljava/util/concurrent/ThreadPerTaskExecutor;
    .restart local p1    # "tasks":Ljava/util/Collection;, "Ljava/util/Collection<+Ljava/util/concurrent/Callable<TT;>;>;"
    .restart local p2    # "timed":Z
    .restart local p3    # "timeout":J
    .restart local p5    # "unit":Ljava/util/concurrent/TimeUnit;
    :cond_a7
    if-eqz v0, :cond_cd

    .line 482
    invoke-static {}, Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;->-$$Nest$sfgetNULL()Ljava/lang/Object;

    move-result-object v4
    :try_end_ad
    .catchall {:try_start_4f .. :try_end_ad} :catchall_5a

    if-eq v0, v4, :cond_b1

    move-object v4, v0

    goto :goto_b2

    :cond_b1
    const/4 v4, 0x0

    .line 489
    :goto_b2
    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_b6
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_cc

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Ljava/lang/Thread;

    .line 490
    .local v16, "t":Ljava/lang/Thread;
    invoke-virtual/range {v16 .. v16}, Ljava/lang/Thread;->isAlive()Z

    move-result v17

    if-eqz v17, :cond_cb

    .line 491
    invoke-virtual/range {v16 .. v16}, Ljava/lang/Thread;->interrupt()V

    .line 493
    .end local v16    # "t":Ljava/lang/Thread;
    :cond_cb
    goto :goto_b6

    .line 482
    :cond_cc
    return-object v4

    .line 484
    :cond_cd
    :try_start_cd
    new-instance v4, Ljava/util/concurrent/ExecutionException;

    invoke-virtual {v2}, Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;->firstException()Ljava/lang/Throwable;

    move-result-object v15

    invoke-direct {v4, v15}, Ljava/util/concurrent/ExecutionException;-><init>(Ljava/lang/Throwable;)V

    .end local v1    # "size":I
    .end local v2    # "holder":Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;, "Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder<TT;>;"
    .end local v3    # "threadList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Thread;>;"
    .end local v9    # "nanos":J
    .end local v11    # "startNanos":J
    .end local p0    # "this":Ljava/util/concurrent/ThreadPerTaskExecutor;
    .end local p1    # "tasks":Ljava/util/Collection;, "Ljava/util/Collection<+Ljava/util/concurrent/Callable<TT;>;>;"
    .end local p2    # "timed":Z
    .end local p3    # "timeout":J
    .end local p5    # "unit":Ljava/util/concurrent/TimeUnit;
    throw v4

    .line 465
    .end local v0    # "result":Ljava/lang/Object;, "TT;"
    .restart local v1    # "size":I
    .restart local v2    # "holder":Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;, "Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder<TT;>;"
    .restart local v3    # "threadList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Thread;>;"
    .restart local v9    # "nanos":J
    .restart local v11    # "startNanos":J
    .restart local p0    # "this":Ljava/util/concurrent/ThreadPerTaskExecutor;
    .restart local p1    # "tasks":Ljava/util/Collection;, "Ljava/util/Collection<+Ljava/util/concurrent/Callable<TT;>;>;"
    .restart local p2    # "timed":Z
    .restart local p3    # "timeout":J
    .restart local p5    # "unit":Ljava/util/concurrent/TimeUnit;
    :cond_d7
    new-instance v0, Ljava/lang/InterruptedException;

    invoke-direct {v0}, Ljava/lang/InterruptedException;-><init>()V

    .end local v1    # "size":I
    .end local v2    # "holder":Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;, "Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder<TT;>;"
    .end local v3    # "threadList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Thread;>;"
    .end local v9    # "nanos":J
    .end local v11    # "startNanos":J
    .end local p0    # "this":Ljava/util/concurrent/ThreadPerTaskExecutor;
    .end local p1    # "tasks":Ljava/util/Collection;, "Ljava/util/Collection<+Ljava/util/concurrent/Callable<TT;>;>;"
    .end local p2    # "timed":Z
    .end local p3    # "timeout":J
    .end local p5    # "unit":Ljava/util/concurrent/TimeUnit;
    throw v0

    .line 461
    .restart local v1    # "size":I
    .restart local v2    # "holder":Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;, "Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder<TT;>;"
    .restart local v3    # "threadList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Thread;>;"
    .restart local v9    # "nanos":J
    .restart local v11    # "startNanos":J
    .restart local p0    # "this":Ljava/util/concurrent/ThreadPerTaskExecutor;
    .restart local p1    # "tasks":Ljava/util/Collection;, "Ljava/util/Collection<+Ljava/util/concurrent/Callable<TT;>;>;"
    .restart local p2    # "timed":Z
    .restart local p3    # "timeout":J
    .restart local p5    # "unit":Ljava/util/concurrent/TimeUnit;
    :cond_dd
    new-instance v4, Ljava/lang/IllegalArgumentException;

    invoke-direct {v4, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local v1    # "size":I
    .end local v2    # "holder":Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;, "Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder<TT;>;"
    .end local v3    # "threadList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Thread;>;"
    .end local v9    # "nanos":J
    .end local v11    # "startNanos":J
    .end local p0    # "this":Ljava/util/concurrent/ThreadPerTaskExecutor;
    .end local p1    # "tasks":Ljava/util/Collection;, "Ljava/util/Collection<+Ljava/util/concurrent/Callable<TT;>;>;"
    .end local p2    # "timed":Z
    .end local p3    # "timeout":J
    .end local p5    # "unit":Ljava/util/concurrent/TimeUnit;
    throw v4
    :try_end_e3
    .catchall {:try_start_cd .. :try_end_e3} :catchall_5a

    .line 489
    .end local v13    # "count":I
    .end local v14    # "iterator":Ljava/util/Iterator;, "Ljava/util/Iterator<+Ljava/util/concurrent/Callable<TT;>;>;"
    .restart local v1    # "size":I
    .restart local v2    # "holder":Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;, "Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder<TT;>;"
    .restart local v3    # "threadList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Thread;>;"
    .restart local v9    # "nanos":J
    .restart local v11    # "startNanos":J
    .restart local p0    # "this":Ljava/util/concurrent/ThreadPerTaskExecutor;
    .restart local p1    # "tasks":Ljava/util/Collection;, "Ljava/util/Collection<+Ljava/util/concurrent/Callable<TT;>;>;"
    .restart local p2    # "timed":Z
    .restart local p3    # "timeout":J
    .restart local p5    # "unit":Ljava/util/concurrent/TimeUnit;
    :goto_e3
    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_e7
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_fd

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Thread;

    .line 490
    .local v13, "t":Ljava/lang/Thread;
    invoke-virtual {v13}, Ljava/lang/Thread;->isAlive()Z

    move-result v14

    if-eqz v14, :cond_fc

    .line 491
    invoke-virtual {v13}, Ljava/lang/Thread;->interrupt()V

    .line 493
    .end local v13    # "t":Ljava/lang/Thread;
    :cond_fc
    goto :goto_e7

    .line 494
    :cond_fd
    throw v0

    .line 435
    .end local v2    # "holder":Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;, "Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder<TT;>;"
    .end local v3    # "threadList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Thread;>;"
    .end local v9    # "nanos":J
    .end local v11    # "startNanos":J
    :cond_fe
    move-object/from16 v5, p0

    move-wide/from16 v6, p3

    move-object/from16 v8, p5

    new-instance v2, Ljava/lang/IllegalArgumentException;

    invoke-direct {v2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method static synthetic blacklist lambda$invokeAny$0(Ljava/util/concurrent/Callable;Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;)V
    .registers 3
    .param p0, "task"    # Ljava/util/concurrent/Callable;
    .param p1, "holder"    # Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;

    .line 451
    :try_start_0
    invoke-interface {p0}, Ljava/util/concurrent/Callable;->call()Ljava/lang/Object;

    move-result-object v0

    .line 452
    .local v0, "r":Ljava/lang/Object;, "TT;"
    invoke-virtual {p1, v0}, Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;->complete(Ljava/lang/Object;)V
    :try_end_7
    .catchall {:try_start_0 .. :try_end_7} :catchall_8

    .line 455
    .end local v0    # "r":Ljava/lang/Object;, "TT;"
    goto :goto_c

    .line 453
    :catchall_8
    move-exception v0

    .line 454
    .local v0, "e":Ljava/lang/Throwable;
    invoke-virtual {p1, v0}, Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 456
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_c
    return-void
.end method

.method private blacklist newThread(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 4
    .param p1, "task"    # Ljava/lang/Runnable;

    .line 218
    iget-object v0, p0, Ljava/util/concurrent/ThreadPerTaskExecutor;->factory:Ljava/util/concurrent/ThreadFactory;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ThreadFactory;->newThread(Ljava/lang/Runnable;)Ljava/lang/Thread;

    move-result-object v0

    .line 219
    .local v0, "thread":Ljava/lang/Thread;
    if-eqz v0, :cond_9

    .line 221
    return-object v0

    .line 220
    :cond_9
    new-instance v1, Ljava/util/concurrent/RejectedExecutionException;

    invoke-direct {v1}, Ljava/util/concurrent/RejectedExecutionException;-><init>()V

    throw v1
.end method

.method private blacklist start(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 3
    .param p1, "task"    # Ljava/lang/Runnable;

    .line 268
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 269
    invoke-direct {p0}, Ljava/util/concurrent/ThreadPerTaskExecutor;->ensureNotShutdown()V

    .line 270
    new-instance v0, Ljava/util/concurrent/ThreadPerTaskExecutor$TaskRunner;

    invoke-direct {v0, p0, p1}, Ljava/util/concurrent/ThreadPerTaskExecutor$TaskRunner;-><init>(Ljava/util/concurrent/ThreadPerTaskExecutor;Ljava/lang/Runnable;)V

    invoke-direct {p0, v0}, Ljava/util/concurrent/ThreadPerTaskExecutor;->newThread(Ljava/lang/Runnable;)Ljava/lang/Thread;

    move-result-object v0

    .line 271
    .local v0, "thread":Ljava/lang/Thread;
    invoke-direct {p0, v0}, Ljava/util/concurrent/ThreadPerTaskExecutor;->start(Ljava/lang/Thread;)V

    .line 272
    return-object v0
.end method

.method private blacklist start(Ljava/lang/Thread;)V
    .registers 4
    .param p1, "thread"    # Ljava/lang/Thread;

    .line 242
    nop

    .line 243
    iget-object v0, p0, Ljava/util/concurrent/ThreadPerTaskExecutor;->threads:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 245
    const/4 v0, 0x0

    .line 247
    .local v0, "started":Z
    :try_start_7
    iget v1, p0, Ljava/util/concurrent/ThreadPerTaskExecutor;->state:I

    if-nez v1, :cond_14

    .line 248
    sget-object v1, Ljava/util/concurrent/ThreadPerTaskExecutor;->JLA:Ljava/lang/JavaLangAccess;

    invoke-virtual {v1, p1, p0}, Ljava/lang/JavaLangAccess;->start(Ljava/lang/Thread;Ljdk/internal/vm/ThreadContainer;)V
    :try_end_10
    .catchall {:try_start_7 .. :try_end_10} :catchall_12

    .line 249
    const/4 v0, 0x1

    goto :goto_14

    .line 252
    :catchall_12
    move-exception v1

    goto :goto_22

    :cond_14
    :goto_14
    if-nez v0, :cond_19

    .line 253
    invoke-direct {p0, p1}, Ljava/util/concurrent/ThreadPerTaskExecutor;->taskComplete(Ljava/lang/Thread;)V

    .line 258
    :cond_19
    if-eqz v0, :cond_1c

    .line 261
    return-void

    .line 259
    :cond_1c
    new-instance v1, Ljava/util/concurrent/RejectedExecutionException;

    invoke-direct {v1}, Ljava/util/concurrent/RejectedExecutionException;-><init>()V

    throw v1

    .line 252
    :goto_22
    if-nez v0, :cond_27

    .line 253
    invoke-direct {p0, p1}, Ljava/util/concurrent/ThreadPerTaskExecutor;->taskComplete(Ljava/lang/Thread;)V

    .line 255
    :cond_27
    throw v1
.end method

.method private blacklist taskComplete(Ljava/lang/Thread;)V
    .registers 5
    .param p1, "thread"    # Ljava/lang/Thread;

    .line 230
    iget-object v0, p0, Ljava/util/concurrent/ThreadPerTaskExecutor;->threads:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    move-result v0

    .line 231
    .local v0, "removed":Z
    nop

    .line 232
    iget v1, p0, Ljava/util/concurrent/ThreadPerTaskExecutor;->state:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_f

    .line 233
    invoke-direct {p0}, Ljava/util/concurrent/ThreadPerTaskExecutor;->tryTerminate()V

    .line 235
    :cond_f
    return-void
.end method

.method private blacklist tryShutdownAndTerminate(Z)V
    .registers 5
    .param p1, "interruptThreads"    # Z

    .line 132
    sget-object v0, Ljava/util/concurrent/ThreadPerTaskExecutor;->STATE:Ljava/lang/invoke/VarHandle;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-polymorphic {v0, p0, v1, v2}, Ljava/lang/invoke/VarHandle;->compareAndSet([Ljava/lang/Object;)Z, (Ljava/util/concurrent/ThreadPerTaskExecutor;II)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 133
    invoke-direct {p0}, Ljava/util/concurrent/ThreadPerTaskExecutor;->tryTerminate()V

    .line 134
    :cond_e
    if-eqz p1, :cond_1a

    .line 135
    iget-object v0, p0, Ljava/util/concurrent/ThreadPerTaskExecutor;->threads:Ljava/util/Set;

    new-instance v1, Ljava/util/concurrent/ThreadPerTaskExecutor$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Ljava/util/concurrent/ThreadPerTaskExecutor$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v0, v1}, Ljava/lang/Iterable;->forEach(Ljava/util/function/Consumer;)V

    .line 137
    :cond_1a
    return-void
.end method

.method private blacklist tryTerminate()V
    .registers 4

    .line 115
    nop

    .line 116
    iget-object v0, p0, Ljava/util/concurrent/ThreadPerTaskExecutor;->threads:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    nop

    if-eqz v0, :cond_1f

    sget-object v0, Ljava/util/concurrent/ThreadPerTaskExecutor;->STATE:Ljava/lang/invoke/VarHandle;

    .line 117
    const/4 v1, 0x1

    const/4 v2, 0x2

    invoke-polymorphic {v0, p0, v1, v2}, Ljava/lang/invoke/VarHandle;->compareAndSet([Ljava/lang/Object;)Z, (Ljava/util/concurrent/ThreadPerTaskExecutor;II)Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 120
    iget-object v0, p0, Ljava/util/concurrent/ThreadPerTaskExecutor;->terminationSignal:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 123
    iget-object v0, p0, Ljava/util/concurrent/ThreadPerTaskExecutor;->key:Ljava/lang/Object;

    invoke-static {v0}, Ljdk/internal/vm/ThreadContainers;->deregisterContainer(Ljava/lang/Object;)V

    .line 125
    :cond_1f
    return-void
.end method


# virtual methods
.method public whitelist test-api awaitTermination(JLjava/util/concurrent/TimeUnit;)Z
    .registers 5
    .param p1, "timeout"    # J
    .param p3, "unit"    # Ljava/util/concurrent/TimeUnit;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 176
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 177
    invoke-virtual {p0}, Ljava/util/concurrent/ThreadPerTaskExecutor;->isTerminated()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 178
    const/4 v0, 0x1

    return v0

    .line 180
    :cond_b
    iget-object v0, p0, Ljava/util/concurrent/ThreadPerTaskExecutor;->terminationSignal:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0, p1, p2, p3}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result v0

    return v0
.end method

.method public whitelist test-api close()V
    .registers 1

    .line 210
    invoke-direct {p0}, Ljava/util/concurrent/ThreadPerTaskExecutor;->checkPermission()V

    .line 211
    invoke-direct {p0}, Ljava/util/concurrent/ThreadPerTaskExecutor;->awaitTermination()V

    .line 212
    return-void
.end method

.method public whitelist test-api execute(Ljava/lang/Runnable;)V
    .registers 2
    .param p1, "task"    # Ljava/lang/Runnable;

    .line 277
    invoke-direct {p0, p1}, Ljava/util/concurrent/ThreadPerTaskExecutor;->start(Ljava/lang/Runnable;)Ljava/lang/Thread;

    .line 278
    return-void
.end method

.method public whitelist test-api invokeAll(Ljava/util/Collection;)Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Collection<",
            "+",
            "Ljava/util/concurrent/Callable<",
            "TT;>;>;)",
            "Ljava/util/List<",
            "Ljava/util/concurrent/Future<",
            "TT;>;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 352
    .local p1, "tasks":Ljava/util/Collection;, "Ljava/util/Collection<+Ljava/util/concurrent/Callable<TT;>;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 353
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 354
    .local v0, "futures":Ljava/util/List;, "Ljava/util/List<Ljava/util/concurrent/Future<TT;>;>;"
    const/4 v1, 0x0

    .line 356
    .local v1, "j":I
    :try_start_9
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_24

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/concurrent/Callable;

    .line 357
    .local v3, "t":Ljava/util/concurrent/Callable;, "Ljava/util/concurrent/Callable<TT;>;"
    invoke-virtual {p0, v3}, Ljava/util/concurrent/ThreadPerTaskExecutor;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object v4

    .line 358
    .local v4, "f":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<TT;>;"
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 359
    nop

    .end local v3    # "t":Ljava/util/concurrent/Callable;, "Ljava/util/concurrent/Callable<TT;>;"
    .end local v4    # "f":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<TT;>;"
    goto :goto_d

    .line 370
    :catchall_22
    move-exception v2

    goto :goto_45

    .line 360
    :cond_24
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    .local v2, "size":I
    :goto_28
    if-ge v1, v2, :cond_3f

    .line 361
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/concurrent/Future;

    .line 362
    .local v3, "f":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<TT;>;"
    invoke-interface {v3}, Ljava/util/concurrent/Future;->isDone()Z

    move-result v4
    :try_end_34
    .catchall {:try_start_9 .. :try_end_34} :catchall_22

    if-nez v4, :cond_3c

    .line 364
    :try_start_36
    invoke-interface {v3}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;
    :try_end_39
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_36 .. :try_end_39} :catch_3a
    .catch Ljava/util/concurrent/CancellationException; {:try_start_36 .. :try_end_39} :catch_3a
    .catchall {:try_start_36 .. :try_end_39} :catchall_22

    .line 365
    :goto_39
    goto :goto_3c

    :catch_3a
    move-exception v4

    goto :goto_39

    .line 360
    .end local v3    # "f":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<TT;>;"
    :cond_3c
    :goto_3c
    add-int/lit8 v1, v1, 0x1

    goto :goto_28

    :cond_3f
    nop

    .line 368
    .end local v2    # "size":I
    nop

    .line 370
    invoke-direct {p0, v0, v1}, Ljava/util/concurrent/ThreadPerTaskExecutor;->cancelAll(Ljava/util/List;I)V

    .line 368
    return-object v0

    .line 370
    :goto_45
    invoke-direct {p0, v0, v1}, Ljava/util/concurrent/ThreadPerTaskExecutor;->cancelAll(Ljava/util/List;I)V

    .line 371
    throw v2
.end method

.method public whitelist test-api invokeAll(Ljava/util/Collection;JLjava/util/concurrent/TimeUnit;)Ljava/util/List;
    .registers 14
    .param p2, "timeout"    # J
    .param p4, "unit"    # Ljava/util/concurrent/TimeUnit;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Collection<",
            "+",
            "Ljava/util/concurrent/Callable<",
            "TT;>;>;J",
            "Ljava/util/concurrent/TimeUnit;",
            ")",
            "Ljava/util/List<",
            "Ljava/util/concurrent/Future<",
            "TT;>;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 379
    .local p1, "tasks":Ljava/util/Collection;, "Ljava/util/Collection<+Ljava/util/concurrent/Callable<TT;>;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 380
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    invoke-virtual {p4, p2, p3}, Ljava/util/concurrent/TimeUnit;->toNanos(J)J

    move-result-wide v2

    add-long/2addr v0, v2

    .line 381
    .local v0, "deadline":J
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 382
    .local v2, "futures":Ljava/util/List;, "Ljava/util/List<Ljava/util/concurrent/Future<TT;>;>;"
    const/4 v3, 0x0

    .line 384
    .local v3, "j":I
    :try_start_12
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_16
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2d

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/concurrent/Callable;

    .line 385
    .local v5, "t":Ljava/util/concurrent/Callable;, "Ljava/util/concurrent/Callable<TT;>;"
    invoke-virtual {p0, v5}, Ljava/util/concurrent/ThreadPerTaskExecutor;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object v6

    .line 386
    .local v6, "f":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<TT;>;"
    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 387
    nop

    .end local v5    # "t":Ljava/util/concurrent/Callable;, "Ljava/util/concurrent/Callable<TT;>;"
    .end local v6    # "f":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<TT;>;"
    goto :goto_16

    .line 400
    :catchall_2b
    move-exception v4

    goto :goto_58

    .line 388
    :cond_2d
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    .local v4, "size":I
    :goto_31
    if-ge v3, v4, :cond_53

    .line 389
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/concurrent/Future;

    .line 390
    .local v5, "f":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<TT;>;"
    invoke-interface {v5}, Ljava/util/concurrent/Future;->isDone()Z

    move-result v6
    :try_end_3d
    .catchall {:try_start_12 .. :try_end_3d} :catchall_2b

    if-nez v6, :cond_50

    .line 392
    :try_start_3f
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v6

    sub-long v6, v0, v6

    sget-object v8, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v5, v6, v7, v8}, Ljava/util/concurrent/Future;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;
    :try_end_4a
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_3f .. :try_end_4a} :catch_4d
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_3f .. :try_end_4a} :catch_4b
    .catch Ljava/util/concurrent/CancellationException; {:try_start_3f .. :try_end_4a} :catch_4b
    .catchall {:try_start_3f .. :try_end_4a} :catchall_2b

    .line 395
    :goto_4a
    goto :goto_50

    :catch_4b
    move-exception v6

    goto :goto_4a

    .line 393
    :catch_4d
    move-exception v6

    nop

    .line 394
    .local v6, "e":Ljava/util/concurrent/TimeoutException;
    goto :goto_53

    .line 388
    .end local v5    # "f":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<TT;>;"
    .end local v6    # "e":Ljava/util/concurrent/TimeoutException;
    :cond_50
    :goto_50
    add-int/lit8 v3, v3, 0x1

    goto :goto_31

    .line 398
    .end local v4    # "size":I
    :cond_53
    :goto_53
    nop

    .line 400
    invoke-direct {p0, v2, v3}, Ljava/util/concurrent/ThreadPerTaskExecutor;->cancelAll(Ljava/util/List;I)V

    .line 398
    return-object v2

    .line 400
    :goto_58
    invoke-direct {p0, v2, v3}, Ljava/util/concurrent/ThreadPerTaskExecutor;->cancelAll(Ljava/util/List;I)V

    .line 401
    throw v4
.end method

.method public whitelist test-api invokeAny(Ljava/util/Collection;)Ljava/lang/Object;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Collection<",
            "+",
            "Ljava/util/concurrent/Callable<",
            "TT;>;>;)TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;,
            Ljava/util/concurrent/ExecutionException;
        }
    .end annotation

    .line 413
    .local p1, "tasks":Ljava/util/Collection;, "Ljava/util/Collection<+Ljava/util/concurrent/Callable<TT;>;>;"
    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    const/4 v3, 0x0

    move-object v1, p0

    move-object v2, p1

    .end local p1    # "tasks":Ljava/util/Collection;, "Ljava/util/Collection<+Ljava/util/concurrent/Callable<TT;>;>;"
    .local v2, "tasks":Ljava/util/Collection;, "Ljava/util/Collection<+Ljava/util/concurrent/Callable<TT;>;>;"
    :try_start_6
    invoke-direct/range {v1 .. v6}, Ljava/util/concurrent/ThreadPerTaskExecutor;->invokeAny(Ljava/util/Collection;ZJLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p1
    :try_end_a
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_6 .. :try_end_a} :catch_b

    return-object p1

    .line 414
    :catch_b
    move-exception v0

    move-object p1, v0

    .line 416
    .local p1, "e":Ljava/util/concurrent/TimeoutException;
    new-instance v0, Ljava/lang/InternalError;

    invoke-direct {v0, p1}, Ljava/lang/InternalError;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public whitelist test-api invokeAny(Ljava/util/Collection;JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;
    .registers 11
    .param p2, "timeout"    # J
    .param p4, "unit"    # Ljava/util/concurrent/TimeUnit;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Collection<",
            "+",
            "Ljava/util/concurrent/Callable<",
            "TT;>;>;J",
            "Ljava/util/concurrent/TimeUnit;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;,
            Ljava/util/concurrent/ExecutionException;,
            Ljava/util/concurrent/TimeoutException;
        }
    .end annotation

    .line 423
    .local p1, "tasks":Ljava/util/Collection;, "Ljava/util/Collection<+Ljava/util/concurrent/Callable<TT;>;>;"
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 424
    const/4 v2, 0x1

    move-object v0, p0

    move-object v1, p1

    move-wide v3, p2

    move-object v5, p4

    .end local p1    # "tasks":Ljava/util/Collection;, "Ljava/util/Collection<+Ljava/util/concurrent/Callable<TT;>;>;"
    .end local p2    # "timeout":J
    .end local p4    # "unit":Ljava/util/concurrent/TimeUnit;
    .local v1, "tasks":Ljava/util/Collection;, "Ljava/util/Collection<+Ljava/util/concurrent/Callable<TT;>;>;"
    .local v3, "timeout":J
    .local v5, "unit":Ljava/util/concurrent/TimeUnit;
    invoke-direct/range {v0 .. v5}, Ljava/util/concurrent/ThreadPerTaskExecutor;->invokeAny(Ljava/util/Collection;ZJLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public whitelist test-api isShutdown()Z
    .registers 3

    .line 166
    iget v0, p0, Ljava/util/concurrent/ThreadPerTaskExecutor;->state:I

    const/4 v1, 0x1

    if-lt v0, v1, :cond_6

    goto :goto_7

    :cond_6
    const/4 v1, 0x0

    :goto_7
    return v1
.end method

.method public whitelist test-api isTerminated()Z
    .registers 3

    .line 171
    iget v0, p0, Ljava/util/concurrent/ThreadPerTaskExecutor;->state:I

    const/4 v1, 0x2

    if-lt v0, v1, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    return v0
.end method

.method public whitelist test-api shutdown()V
    .registers 2

    .line 151
    invoke-direct {p0}, Ljava/util/concurrent/ThreadPerTaskExecutor;->checkPermission()V

    .line 152
    invoke-virtual {p0}, Ljava/util/concurrent/ThreadPerTaskExecutor;->isShutdown()Z

    move-result v0

    if-nez v0, :cond_d

    .line 153
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Ljava/util/concurrent/ThreadPerTaskExecutor;->tryShutdownAndTerminate(Z)V

    .line 154
    :cond_d
    return-void
.end method

.method public whitelist test-api shutdownNow()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation

    .line 158
    invoke-direct {p0}, Ljava/util/concurrent/ThreadPerTaskExecutor;->checkPermission()V

    .line 159
    invoke-virtual {p0}, Ljava/util/concurrent/ThreadPerTaskExecutor;->isTerminated()Z

    move-result v0

    if-nez v0, :cond_d

    .line 160
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Ljava/util/concurrent/ThreadPerTaskExecutor;->tryShutdownAndTerminate(Z)V

    .line 161
    :cond_d
    invoke-static {}, Ljava/util/List;->of()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;
    .registers 3
    .param p1, "task"    # Ljava/lang/Runnable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Runnable;",
            ")",
            "Ljava/util/concurrent/Future<",
            "*>;"
        }
    .end annotation

    .line 292
    invoke-static {p1}, Ljava/util/concurrent/Executors;->callable(Ljava/lang/Runnable;)Ljava/util/concurrent/Callable;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/util/concurrent/ThreadPerTaskExecutor;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api submit(Ljava/lang/Runnable;Ljava/lang/Object;)Ljava/util/concurrent/Future;
    .registers 4
    .param p1, "task"    # Ljava/lang/Runnable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Runnable;",
            "TT;)",
            "Ljava/util/concurrent/Future<",
            "TT;>;"
        }
    .end annotation

    .line 297
    .local p2, "result":Ljava/lang/Object;, "TT;"
    invoke-static {p1, p2}, Ljava/util/concurrent/Executors;->callable(Ljava/lang/Runnable;Ljava/lang/Object;)Ljava/util/concurrent/Callable;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/util/concurrent/ThreadPerTaskExecutor;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/concurrent/Callable<",
            "TT;>;)",
            "Ljava/util/concurrent/Future<",
            "TT;>;"
        }
    .end annotation

    .line 282
    .local p1, "task":Ljava/util/concurrent/Callable;, "Ljava/util/concurrent/Callable<TT;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 283
    invoke-direct {p0}, Ljava/util/concurrent/ThreadPerTaskExecutor;->ensureNotShutdown()V

    .line 284
    new-instance v0, Ljava/util/concurrent/ThreadPerTaskExecutor$ThreadBoundFuture;

    invoke-direct {v0, p0, p1}, Ljava/util/concurrent/ThreadPerTaskExecutor$ThreadBoundFuture;-><init>(Ljava/util/concurrent/ThreadPerTaskExecutor;Ljava/util/concurrent/Callable;)V

    .line 285
    .local v0, "future":Ljava/util/concurrent/ThreadPerTaskExecutor$ThreadBoundFuture;, "Ljava/util/concurrent/ThreadPerTaskExecutor$ThreadBoundFuture<TT;>;"
    invoke-virtual {v0}, Ljava/util/concurrent/ThreadPerTaskExecutor$ThreadBoundFuture;->thread()Ljava/lang/Thread;

    move-result-object v1

    .line 286
    .local v1, "thread":Ljava/lang/Thread;
    invoke-direct {p0, v1}, Ljava/util/concurrent/ThreadPerTaskExecutor;->start(Ljava/lang/Thread;)V

    .line 287
    return-object v0
.end method

.method public blacklist threadCount()J
    .registers 3

    .line 146
    iget-object v0, p0, Ljava/util/concurrent/ThreadPerTaskExecutor;->threads:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    int-to-long v0, v0

    return-wide v0
.end method

.method public blacklist threads()Ljava/util/stream/Stream;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/stream/Stream<",
            "Ljava/lang/Thread;",
            ">;"
        }
    .end annotation

    .line 141
    iget-object v0, p0, Ljava/util/concurrent/ThreadPerTaskExecutor;->threads:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Ljava/util/concurrent/ThreadPerTaskExecutor$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Ljava/util/concurrent/ThreadPerTaskExecutor$$ExternalSyntheticLambda2;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    return-object v0
.end method
