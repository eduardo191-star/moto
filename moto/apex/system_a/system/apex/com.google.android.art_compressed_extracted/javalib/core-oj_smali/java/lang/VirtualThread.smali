.class public final Ljava/lang/VirtualThread;
.super Ljava/lang/BaseVirtualThread;
.source "VirtualThread.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljava/lang/VirtualThread$VThreadContinuation;,
        Ljava/lang/VirtualThread$JvmtiEventsListener;
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z = false

.field private static final blacklist CARRIER_THREAD:J

.field private static final blacklist DEFAULT_SCHEDULER:Ljava/util/concurrent/ForkJoinPool;

.field private static final blacklist NEW:I = 0x0

.field private static final blacklist PARKED:I = 0x4

.field private static final blacklist PARKING:I = 0x3

.field private static final blacklist PARK_PERMIT:J

.field private static final blacklist PINNED:I = 0x5

.field private static final blacklist RUNNING:I = 0x2

.field private static final blacklist STARTED:I = 0x1

.field private static final blacklist STATE:J

.field private static final blacklist SUSPENDED:I = 0x100

.field private static final blacklist TERMINATED:I = 0x63

.field private static final blacklist TERMINATION:J

.field private static final blacklist TIMED_PARKED:I = 0x7

.field private static final blacklist TIMED_PARKING:I = 0x6

.field private static final blacklist TIMED_PINNED:I = 0x8

.field private static final blacklist U:Ljdk/internal/misc/Unsafe;

.field private static final blacklist UNPARKED:I = 0x9

.field private static final blacklist UNPARKER:Ljava/util/concurrent/ScheduledExecutorService;

.field private static final blacklist VTHREAD_SCOPE:Ljdk/internal/vm/ContinuationScope;

.field private static final blacklist YIELDED:I = 0xb

.field private static final blacklist YIELDING:I = 0xa


# instance fields
.field private volatile blacklist carrierThread:Ljava/lang/Thread;

.field private final blacklist cont:Ljdk/internal/vm/Continuation;

.field private final blacklist interruptLock:Ljava/lang/Object;

.field private volatile blacklist interrupted:Z

.field private blacklist mJvmtiEventsListener:Ljava/lang/VirtualThread$JvmtiEventsListener;

.field private volatile blacklist parkPermit:Z

.field private final blacklist runContinuation:Ljava/lang/Runnable;

.field private final blacklist scheduler:Ljava/util/concurrent/Executor;

.field private volatile blacklist state:I

.field private volatile blacklist termination:Ljava/util/concurrent/CountDownLatch;


# direct methods
.method public static synthetic blacklist $r8$lambda$Y-NzcwvmmDIcR0cctu0f6ayVXYk(Ljava/lang/VirtualThread;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/VirtualThread;->runContinuation()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mrun(Ljava/lang/VirtualThread;Ljava/lang/Runnable;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Ljava/lang/VirtualThread;->run(Ljava/lang/Runnable;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetVTHREAD_SCOPE()Ljdk/internal/vm/ContinuationScope;
    .registers 1

    .line 0
    sget-object v0, Ljava/lang/VirtualThread;->VTHREAD_SCOPE:Ljdk/internal/vm/ContinuationScope;

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 3

    .line 72
    nop

    .line 73
    invoke-static {}, Ljdk/internal/misc/Unsafe;->getUnsafe()Ljdk/internal/misc/Unsafe;

    move-result-object v0

    sput-object v0, Ljava/lang/VirtualThread;->U:Ljdk/internal/misc/Unsafe;

    .line 74
    new-instance v0, Ljdk/internal/vm/ContinuationScope;

    const-string v1, "VirtualThreads"

    invoke-direct {v0, v1}, Ljdk/internal/vm/ContinuationScope;-><init>(Ljava/lang/String;)V

    sput-object v0, Ljava/lang/VirtualThread;->VTHREAD_SCOPE:Ljdk/internal/vm/ContinuationScope;

    .line 75
    invoke-static {}, Ljava/lang/VirtualThread;->createDefaultScheduler()Ljava/util/concurrent/ForkJoinPool;

    move-result-object v0

    sput-object v0, Ljava/lang/VirtualThread;->DEFAULT_SCHEDULER:Ljava/util/concurrent/ForkJoinPool;

    .line 76
    invoke-static {}, Ljava/lang/VirtualThread;->createDelayedTaskScheduler()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    sput-object v0, Ljava/lang/VirtualThread;->UNPARKER:Ljava/util/concurrent/ScheduledExecutorService;

    .line 80
    sget-object v0, Ljava/lang/VirtualThread;->U:Ljdk/internal/misc/Unsafe;

    const-string v1, "state"

    const-class v2, Ljava/lang/VirtualThread;

    invoke-virtual {v0, v2, v1}, Ljdk/internal/misc/Unsafe;->objectFieldOffset(Ljava/lang/Class;Ljava/lang/String;)J

    move-result-wide v0

    sput-wide v0, Ljava/lang/VirtualThread;->STATE:J

    .line 81
    sget-object v0, Ljava/lang/VirtualThread;->U:Ljdk/internal/misc/Unsafe;

    const-string v1, "parkPermit"

    invoke-virtual {v0, v2, v1}, Ljdk/internal/misc/Unsafe;->objectFieldOffset(Ljava/lang/Class;Ljava/lang/String;)J

    move-result-wide v0

    sput-wide v0, Ljava/lang/VirtualThread;->PARK_PERMIT:J

    .line 82
    sget-object v0, Ljava/lang/VirtualThread;->U:Ljdk/internal/misc/Unsafe;

    const-string v1, "carrierThread"

    invoke-virtual {v0, v2, v1}, Ljdk/internal/misc/Unsafe;->objectFieldOffset(Ljava/lang/Class;Ljava/lang/String;)J

    move-result-wide v0

    sput-wide v0, Ljava/lang/VirtualThread;->CARRIER_THREAD:J

    .line 83
    sget-object v0, Ljava/lang/VirtualThread;->U:Ljdk/internal/misc/Unsafe;

    const-string v1, "termination"

    invoke-virtual {v0, v2, v1}, Ljdk/internal/misc/Unsafe;->objectFieldOffset(Ljava/lang/Class;Ljava/lang/String;)J

    move-result-wide v0

    sput-wide v0, Ljava/lang/VirtualThread;->TERMINATION:J

    return-void
.end method

.method constructor blacklist <init>(Ljava/util/concurrent/Executor;Ljava/lang/String;ILjava/lang/Runnable;)V
    .registers 7
    .param p1, "scheduler"    # Ljava/util/concurrent/Executor;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "characteristics"    # I
    .param p4, "task"    # Ljava/lang/Runnable;

    .line 186
    const/4 v0, 0x0

    invoke-direct {p0, p2, p3, v0}, Ljava/lang/BaseVirtualThread;-><init>(Ljava/lang/String;IZ)V

    .line 161
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Ljava/lang/VirtualThread;->interruptLock:Ljava/lang/Object;

    .line 187
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 190
    if-nez p1, :cond_20

    .line 191
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    .line 192
    .local v0, "parent":Ljava/lang/Thread;
    instance-of v1, v0, Ljava/lang/VirtualThread;

    if-eqz v1, :cond_1e

    move-object v1, v0

    check-cast v1, Ljava/lang/VirtualThread;

    .line 193
    .local v1, "vparent":Ljava/lang/VirtualThread;
    iget-object p1, v1, Ljava/lang/VirtualThread;->scheduler:Ljava/util/concurrent/Executor;

    goto :goto_20

    .line 195
    .end local v1    # "vparent":Ljava/lang/VirtualThread;
    :cond_1e
    sget-object p1, Ljava/lang/VirtualThread;->DEFAULT_SCHEDULER:Ljava/util/concurrent/ForkJoinPool;

    .line 199
    .end local v0    # "parent":Ljava/lang/Thread;
    :cond_20
    :goto_20
    iput-object p1, p0, Ljava/lang/VirtualThread;->scheduler:Ljava/util/concurrent/Executor;

    .line 200
    new-instance v0, Ljava/lang/VirtualThread$VThreadContinuation;

    invoke-direct {v0, p0, p4}, Ljava/lang/VirtualThread$VThreadContinuation;-><init>(Ljava/lang/VirtualThread;Ljava/lang/Runnable;)V

    iput-object v0, p0, Ljava/lang/VirtualThread;->cont:Ljdk/internal/vm/Continuation;

    .line 201
    new-instance v0, Ljava/lang/VirtualThread$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Ljava/lang/VirtualThread$$ExternalSyntheticLambda2;-><init>(Ljava/lang/VirtualThread;)V

    iput-object v0, p0, Ljava/lang/VirtualThread;->runContinuation:Ljava/lang/Runnable;

    .line 202
    return-void
.end method

.method private blacklist afterDone()V
    .registers 2

    .line 539
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Ljava/lang/VirtualThread;->afterDone(Z)V

    .line 540
    return-void
.end method

.method private blacklist afterDone(Z)V
    .registers 4
    .param p1, "notifyContainer"    # Z

    .line 549
    nop

    .line 550
    const/16 v0, 0x63

    invoke-direct {p0, v0}, Ljava/lang/VirtualThread;->setState(I)V

    .line 553
    iget-object v0, p0, Ljava/lang/VirtualThread;->termination:Ljava/util/concurrent/CountDownLatch;

    .line 554
    .local v0, "termination":Ljava/util/concurrent/CountDownLatch;
    if-eqz v0, :cond_e

    .line 555
    nop

    .line 556
    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 560
    :cond_e
    if-eqz p1, :cond_17

    .line 561
    invoke-virtual {p0}, Ljava/lang/Thread;->threadContainer()Ljdk/internal/vm/ThreadContainer;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljdk/internal/vm/ThreadContainer;->onExit(Ljava/lang/Thread;)V

    .line 565
    :cond_17
    invoke-virtual {p0}, Ljava/lang/Thread;->clearReferences()V

    .line 566
    return-void
.end method

.method private blacklist afterYield()V
    .registers 5

    .line 497
    nop

    .line 499
    invoke-direct {p0}, Ljava/lang/VirtualThread;->state()I

    move-result v0

    .line 502
    .local v0, "s":I
    const/4 v1, 0x3

    if-eq v0, v1, :cond_b

    const/4 v2, 0x6

    if-ne v0, v2, :cond_c

    :cond_b
    goto :goto_34

    .line 520
    :cond_c
    const/16 v1, 0xa

    if-ne v0, v1, :cond_32

    .line 521
    const/16 v1, 0xb

    invoke-direct {p0, v1}, Ljava/lang/VirtualThread;->setState(I)V

    .line 524
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    instance-of v2, v1, Ljdk/internal/misc/CarrierThread;

    nop

    if-eqz v2, :cond_2e

    check-cast v1, Ljdk/internal/misc/CarrierThread;

    .local v1, "ct":Ljdk/internal/misc/CarrierThread;
    invoke-virtual {v1}, Ljava/util/concurrent/ForkJoinWorkerThread;->getQueuedTaskCount()I

    move-result v2

    if-nez v2, :cond_2e

    .line 525
    invoke-virtual {v1}, Ljava/util/concurrent/ForkJoinWorkerThread;->getPool()Ljava/util/concurrent/ForkJoinPool;

    move-result-object v2

    invoke-direct {p0, v2}, Ljava/lang/VirtualThread;->externalSubmitRunContinuation(Ljava/util/concurrent/ForkJoinPool;)V

    goto :goto_31

    .line 527
    .end local v1    # "ct":Ljdk/internal/misc/CarrierThread;
    :cond_2e
    invoke-direct {p0}, Ljava/lang/VirtualThread;->submitRunContinuation()V

    .line 529
    :goto_31
    return-void

    .line 532
    :cond_32
    nop

    .line 533
    return-void

    .line 503
    :goto_34
    if-ne v0, v1, :cond_38

    const/4 v1, 0x4

    goto :goto_39

    :cond_38
    const/4 v1, 0x7

    .line 504
    .local v1, "newState":I
    :goto_39
    invoke-direct {p0, v1}, Ljava/lang/VirtualThread;->setState(I)V

    .line 507
    iget-boolean v2, p0, Ljava/lang/VirtualThread;->parkPermit:Z

    if-eqz v2, :cond_5d

    const/16 v2, 0x9

    invoke-direct {p0, v1, v2}, Ljava/lang/VirtualThread;->compareAndSetState(II)Z

    move-result v2

    if-eqz v2, :cond_5d

    .line 509
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    instance-of v3, v2, Ljdk/internal/misc/CarrierThread;

    if-eqz v3, :cond_5a

    check-cast v2, Ljdk/internal/misc/CarrierThread;

    .line 510
    .local v2, "ct":Ljdk/internal/misc/CarrierThread;
    invoke-virtual {v2}, Ljava/util/concurrent/ForkJoinWorkerThread;->getPool()Ljava/util/concurrent/ForkJoinPool;

    move-result-object v3

    invoke-direct {p0, v3}, Ljava/lang/VirtualThread;->lazySubmitRunContinuation(Ljava/util/concurrent/ForkJoinPool;)V

    goto :goto_5d

    .line 512
    .end local v2    # "ct":Ljdk/internal/misc/CarrierThread;
    :cond_5a
    invoke-direct {p0}, Ljava/lang/VirtualThread;->submitRunContinuation()V

    .line 516
    :cond_5d
    :goto_5d
    return-void
.end method

.method private blacklist cancel(Ljava/util/concurrent/Future;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Future<",
            "*>;)V"
        }
    .end annotation

    .annotation runtime Ljdk/internal/vm/annotation/ChangesCurrentThread;
    .end annotation

    .line 754
    .local p1, "future":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<*>;"
    invoke-interface {p1}, Ljava/util/concurrent/Future;->isDone()Z

    move-result v0

    if-nez v0, :cond_16

    .line 756
    invoke-direct {p0}, Ljava/lang/VirtualThread;->switchToCarrierThread()V

    .line 758
    const/4 v0, 0x0

    :try_start_a
    invoke-interface {p1, v0}, Ljava/util/concurrent/Future;->cancel(Z)Z
    :try_end_d
    .catchall {:try_start_a .. :try_end_d} :catchall_11

    .line 760
    invoke-direct {p0, p0}, Ljava/lang/VirtualThread;->switchToVirtualThread(Ljava/lang/VirtualThread;)V

    .line 761
    goto :goto_16

    .line 760
    :catchall_11
    move-exception v0

    invoke-direct {p0, p0}, Ljava/lang/VirtualThread;->switchToVirtualThread(Ljava/lang/VirtualThread;)V

    .line 761
    throw v0

    .line 763
    :cond_16
    :goto_16
    return-void
.end method

.method private blacklist carrierThreadAccessLock()Ljava/lang/Object;
    .registers 2

    .line 1120
    iget-object v0, p0, Ljava/lang/VirtualThread;->interruptLock:Ljava/lang/Object;

    return-object v0
.end method

.method private blacklist compareAndSetState(II)Z
    .registers 9
    .param p1, "expectedValue"    # I
    .param p2, "newValue"    # I

    .line 1134
    sget-object v0, Ljava/lang/VirtualThread;->U:Ljdk/internal/misc/Unsafe;

    sget-wide v2, Ljava/lang/VirtualThread;->STATE:J

    move-object v1, p0

    move v4, p1

    move v5, p2

    .end local p1    # "expectedValue":I
    .end local p2    # "newValue":I
    .local v4, "expectedValue":I
    .local v5, "newValue":I
    invoke-virtual/range {v0 .. v5}, Ljdk/internal/misc/Unsafe;->compareAndSetInt(Ljava/lang/Object;JII)Z

    move-result p1

    return p1
.end method

.method static blacklist continuationScope()Ljdk/internal/vm/ContinuationScope;
    .registers 1

    .line 171
    sget-object v0, Ljava/lang/VirtualThread;->VTHREAD_SCOPE:Ljdk/internal/vm/ContinuationScope;

    return-object v0
.end method

.method private static blacklist createDefaultScheduler()Ljava/util/concurrent/ForkJoinPool;
    .registers 3

    .line 1230
    new-instance v0, Ljava/lang/VirtualThread$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Ljava/lang/VirtualThread$$ExternalSyntheticLambda3;-><init>()V

    .line 1234
    .local v0, "factory":Ljava/util/concurrent/ForkJoinPool$ForkJoinWorkerThreadFactory;
    new-instance v1, Ljava/lang/VirtualThread$$ExternalSyntheticLambda4;

    invoke-direct {v1, v0}, Ljava/lang/VirtualThread$$ExternalSyntheticLambda4;-><init>(Ljava/util/concurrent/ForkJoinPool$ForkJoinWorkerThreadFactory;)V

    .line 1260
    .local v1, "pa":Ljava/security/PrivilegedAction;, "Ljava/security/PrivilegedAction<Ljava/util/concurrent/ForkJoinPool;>;"
    invoke-static {v1}, Ljava/security/AccessController;->doPrivileged(Ljava/security/PrivilegedAction;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/concurrent/ForkJoinPool;

    return-object v2
.end method

.method private static blacklist createDelayedTaskScheduler()Ljava/util/concurrent/ScheduledExecutorService;
    .registers 4

    .line 1267
    const-string v0, "jdk.unparker.maxPoolSize"

    invoke-static {v0}, Lsun/security/action/GetPropertyAction;->privilegedGetProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1269
    .local v0, "propValue":Ljava/lang/String;
    if-eqz v0, :cond_d

    .line 1270
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .local v1, "poolSize":I
    goto :goto_e

    .line 1272
    .end local v1    # "poolSize":I
    :cond_d
    const/4 v1, 0x1

    .line 1274
    .restart local v1    # "poolSize":I
    :goto_e
    new-instance v2, Ljava/lang/VirtualThread$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Ljava/lang/VirtualThread$$ExternalSyntheticLambda0;-><init>()V

    .line 1275
    invoke-static {v1, v2}, Ljava/util/concurrent/Executors;->newScheduledThreadPool(ILjava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v2

    check-cast v2, Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    .line 1278
    .local v2, "stpe":Ljava/util/concurrent/ScheduledThreadPoolExecutor;
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->setRemoveOnCancelPolicy(Z)V

    .line 1279
    return-object v2
.end method

.method private blacklist externalSubmitRunContinuation(Ljava/util/concurrent/ForkJoinPool;)V
    .registers 3
    .param p1, "pool"    # Ljava/util/concurrent/ForkJoinPool;

    .line 321
    :try_start_0
    iget-object v0, p0, Ljava/lang/VirtualThread;->runContinuation:Ljava/lang/Runnable;

    invoke-static {v0}, Ljava/util/concurrent/ForkJoinTask;->adapt(Ljava/lang/Runnable;)Ljava/util/concurrent/ForkJoinTask;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/concurrent/ForkJoinPool;->externalSubmit(Ljava/util/concurrent/ForkJoinTask;)Ljava/util/concurrent/ForkJoinTask;
    :try_end_9
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_0 .. :try_end_9} :catch_b

    .line 325
    nop

    .line 326
    return-void

    .line 322
    :catch_b
    move-exception v0

    .line 323
    .local v0, "ree":Ljava/util/concurrent/RejectedExecutionException;
    invoke-direct {p0, v0}, Ljava/lang/VirtualThread;->submitFailed(Ljava/util/concurrent/RejectedExecutionException;)V

    .line 324
    throw v0
.end method

.method private blacklist getAndSetParkPermit(Z)Z
    .registers 5
    .param p1, "newValue"    # Z

    .line 1144
    iget-boolean v0, p0, Ljava/lang/VirtualThread;->parkPermit:Z

    if-eq v0, p1, :cond_d

    .line 1145
    sget-object v0, Ljava/lang/VirtualThread;->U:Ljdk/internal/misc/Unsafe;

    sget-wide v1, Ljava/lang/VirtualThread;->PARK_PERMIT:J

    invoke-virtual {v0, p0, v1, v2, p1}, Ljdk/internal/misc/Unsafe;->getAndSetBoolean(Ljava/lang/Object;JZ)Z

    move-result v0

    return v0

    .line 1147
    :cond_d
    return p1
.end method

.method private blacklist getTermination()Ljava/util/concurrent/CountDownLatch;
    .registers 10

    .line 1104
    iget-object v0, p0, Ljava/lang/VirtualThread;->termination:Ljava/util/concurrent/CountDownLatch;

    .line 1105
    .local v0, "termination":Ljava/util/concurrent/CountDownLatch;
    if-nez v0, :cond_1c

    .line 1106
    new-instance v1, Ljava/util/concurrent/CountDownLatch;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    move-object v8, v1

    .line 1107
    .end local v0    # "termination":Ljava/util/concurrent/CountDownLatch;
    .local v8, "termination":Ljava/util/concurrent/CountDownLatch;
    sget-object v3, Ljava/lang/VirtualThread;->U:Ljdk/internal/misc/Unsafe;

    sget-wide v5, Ljava/lang/VirtualThread;->TERMINATION:J

    const/4 v7, 0x0

    move-object v4, p0

    invoke-virtual/range {v3 .. v8}, Ljdk/internal/misc/Unsafe;->compareAndSetReference(Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1a

    .line 1108
    iget-object v0, v4, Ljava/lang/VirtualThread;->termination:Ljava/util/concurrent/CountDownLatch;

    .end local v8    # "termination":Ljava/util/concurrent/CountDownLatch;
    .restart local v0    # "termination":Ljava/util/concurrent/CountDownLatch;
    goto :goto_1d

    .line 1107
    .end local v0    # "termination":Ljava/util/concurrent/CountDownLatch;
    .restart local v8    # "termination":Ljava/util/concurrent/CountDownLatch;
    :cond_1a
    move-object v0, v8

    goto :goto_1d

    .line 1105
    .end local v8    # "termination":Ljava/util/concurrent/CountDownLatch;
    .restart local v0    # "termination":Ljava/util/concurrent/CountDownLatch;
    :cond_1c
    move-object v4, p0

    .line 1111
    :goto_1d
    return-object v0
.end method

.method static synthetic blacklist lambda$createDefaultScheduler$0(Ljava/util/concurrent/ForkJoinPool;)Ljava/util/concurrent/ForkJoinWorkerThread;
    .registers 2
    .param p0, "pool"    # Ljava/util/concurrent/ForkJoinPool;

    .line 1231
    new-instance v0, Ljdk/internal/misc/CarrierThread;

    invoke-direct {v0, p0}, Ljdk/internal/misc/CarrierThread;-><init>(Ljava/util/concurrent/ForkJoinPool;)V

    return-object v0
.end method

.method static synthetic blacklist lambda$createDefaultScheduler$1(Ljava/util/concurrent/ForkJoinPool;)Ljava/util/concurrent/ForkJoinWorkerThread;
    .registers 3
    .param p0, "pool"    # Ljava/util/concurrent/ForkJoinPool;

    .line 1231
    new-instance v0, Ljava/lang/VirtualThread$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Ljava/lang/VirtualThread$$ExternalSyntheticLambda5;-><init>(Ljava/util/concurrent/ForkJoinPool;)V

    .line 1232
    .local v0, "pa":Ljava/security/PrivilegedAction;, "Ljava/security/PrivilegedAction<Ljava/util/concurrent/ForkJoinWorkerThread;>;"
    invoke-static {v0}, Ljava/security/AccessController;->doPrivileged(Ljava/security/PrivilegedAction;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/concurrent/ForkJoinWorkerThread;

    return-object v1
.end method

.method static synthetic blacklist lambda$createDefaultScheduler$2(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .registers 2
    .param p0, "t"    # Ljava/lang/Thread;
    .param p1, "e"    # Ljava/lang/Throwable;

    .line 1255
    return-void
.end method

.method static synthetic blacklist lambda$createDefaultScheduler$3(Ljava/util/concurrent/ForkJoinPool;)Z
    .registers 2
    .param p0, "pool"    # Ljava/util/concurrent/ForkJoinPool;

    .line 1258
    const/4 v0, 0x1

    return v0
.end method

.method static synthetic blacklist lambda$createDefaultScheduler$4(Ljava/util/concurrent/ForkJoinPool$ForkJoinWorkerThreadFactory;)Ljava/util/concurrent/ForkJoinPool;
    .registers 18
    .param p0, "factory"    # Ljava/util/concurrent/ForkJoinPool$ForkJoinWorkerThreadFactory;

    .line 1236
    const-string v0, "jdk.virtualThreadScheduler.parallelism"

    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1237
    .local v0, "parallelismValue":Ljava/lang/String;
    const-string v1, "jdk.virtualThreadScheduler.maxPoolSize"

    invoke-static {v1}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1238
    .local v1, "maxPoolSizeValue":Ljava/lang/String;
    const-string v2, "jdk.virtualThreadScheduler.minRunnable"

    invoke-static {v2}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1239
    .local v2, "minRunnableValue":Ljava/lang/String;
    if-eqz v0, :cond_19

    .line 1240
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    .local v3, "parallelism":I
    goto :goto_21

    .line 1242
    .end local v3    # "parallelism":I
    :cond_19
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Runtime;->availableProcessors()I

    move-result v3

    .line 1244
    .restart local v3    # "parallelism":I
    :goto_21
    if-eqz v1, :cond_2e

    .line 1245
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    .line 1246
    .local v4, "maxPoolSize":I
    invoke-static {v3, v4}, Ljava/lang/Integer;->min(II)I

    move-result v3

    move v6, v3

    move v11, v4

    goto :goto_36

    .line 1248
    .end local v4    # "maxPoolSize":I
    :cond_2e
    const/16 v4, 0x100

    invoke-static {v3, v4}, Ljava/lang/Integer;->max(II)I

    move-result v4

    move v6, v3

    move v11, v4

    .line 1250
    .end local v3    # "parallelism":I
    .local v6, "parallelism":I
    .local v11, "maxPoolSize":I
    :goto_36
    if-eqz v2, :cond_3e

    .line 1251
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    move v12, v3

    .local v3, "minRunnable":I
    goto :goto_46

    .line 1253
    .end local v3    # "minRunnable":I
    :cond_3e
    div-int/lit8 v3, v6, 0x2

    const/4 v4, 0x1

    invoke-static {v3, v4}, Ljava/lang/Integer;->max(II)I

    move-result v3

    move v12, v3

    .line 1255
    .local v12, "minRunnable":I
    :goto_46
    new-instance v8, Ljava/lang/VirtualThread$$ExternalSyntheticLambda6;

    invoke-direct {v8}, Ljava/lang/VirtualThread$$ExternalSyntheticLambda6;-><init>()V

    .line 1256
    .local v8, "handler":Ljava/lang/Thread$UncaughtExceptionHandler;
    const/4 v9, 0x1

    .line 1257
    .local v9, "asyncMode":Z
    new-instance v5, Ljava/util/concurrent/ForkJoinPool;

    new-instance v13, Ljava/lang/VirtualThread$$ExternalSyntheticLambda7;

    invoke-direct {v13}, Ljava/lang/VirtualThread$$ExternalSyntheticLambda7;-><init>()V

    const-wide/16 v14, 0x1e

    sget-object v16, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const/4 v10, 0x0

    move-object/from16 v7, p0

    invoke-direct/range {v5 .. v16}, Ljava/util/concurrent/ForkJoinPool;-><init>(ILjava/util/concurrent/ForkJoinPool$ForkJoinWorkerThreadFactory;Ljava/lang/Thread$UncaughtExceptionHandler;ZIIILjava/util/function/Predicate;JLjava/util/concurrent/TimeUnit;)V

    return-object v5
.end method

.method static synthetic blacklist lambda$createDelayedTaskScheduler$5(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 2
    .param p0, "task"    # Ljava/lang/Runnable;

    .line 1276
    const-string v0, "VirtualThread-unparker"

    invoke-static {v0, p0}, Ljdk/internal/misc/InnocuousThread;->newThread(Ljava/lang/String;Ljava/lang/Runnable;)Ljava/lang/Thread;

    move-result-object v0

    return-object v0
.end method

.method private blacklist lazySubmitRunContinuation(Ljava/util/concurrent/ForkJoinPool;)V
    .registers 3
    .param p1, "pool"    # Ljava/util/concurrent/ForkJoinPool;

    .line 307
    :try_start_0
    iget-object v0, p0, Ljava/lang/VirtualThread;->runContinuation:Ljava/lang/Runnable;

    invoke-static {v0}, Ljava/util/concurrent/ForkJoinTask;->adapt(Ljava/lang/Runnable;)Ljava/util/concurrent/ForkJoinTask;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/concurrent/ForkJoinPool;->lazySubmit(Ljava/util/concurrent/ForkJoinTask;)Ljava/util/concurrent/ForkJoinTask;
    :try_end_9
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_0 .. :try_end_9} :catch_b

    .line 311
    nop

    .line 312
    return-void

    .line 308
    :catch_b
    move-exception v0

    .line 309
    .local v0, "ree":Ljava/util/concurrent/RejectedExecutionException;
    invoke-direct {p0, v0}, Ljava/lang/VirtualThread;->submitFailed(Ljava/util/concurrent/RejectedExecutionException;)V

    .line 310
    throw v0
.end method

.method private blacklist mount()V
    .registers 4
    .annotation runtime Ljdk/internal/vm/annotation/ChangesCurrentThread;
    .end annotation

    .line 390
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Ljava/lang/VirtualThread;->notifyJvmtiMount(Z)V

    .line 393
    invoke-static {}, Ljava/lang/Thread;->currentCarrierThread()Ljava/lang/Thread;

    move-result-object v0

    .line 394
    .local v0, "carrier":Ljava/lang/Thread;
    invoke-direct {p0, v0}, Ljava/lang/VirtualThread;->setCarrierThread(Ljava/lang/Thread;)V

    .line 397
    iget-boolean v1, p0, Ljava/lang/VirtualThread;->interrupted:Z

    if-eqz v1, :cond_13

    .line 398
    invoke-virtual {v0}, Ljava/lang/Thread;->setInterrupt()V

    goto :goto_2a

    .line 399
    :cond_13
    invoke-virtual {v0}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v1

    if-eqz v1, :cond_2a

    .line 400
    iget-object v1, p0, Ljava/lang/VirtualThread;->interruptLock:Ljava/lang/Object;

    monitor-enter v1

    .line 402
    :try_start_1c
    iget-boolean v2, p0, Ljava/lang/VirtualThread;->interrupted:Z

    if-nez v2, :cond_26

    .line 405
    invoke-static {}, Ljava/lang/Thread;->clearCarrierInterrupt()V

    goto :goto_26

    .line 407
    :catchall_24
    move-exception v2

    goto :goto_28

    :cond_26
    :goto_26
    monitor-exit v1

    goto :goto_2a

    :goto_28
    monitor-exit v1
    :try_end_29
    .catchall {:try_start_1c .. :try_end_29} :catchall_24

    throw v2

    .line 411
    :cond_2a
    :goto_2a
    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setCurrentThread(Ljava/lang/Thread;)V

    .line 412
    return-void
.end method

.method private blacklist notifyJvmtiEnd()V
    .registers 2
    .annotation runtime Ljdk/internal/vm/annotation/JvmtiMountTransition;
    .end annotation

    .line 1187
    iget-object v0, p0, Ljava/lang/VirtualThread;->mJvmtiEventsListener:Ljava/lang/VirtualThread$JvmtiEventsListener;

    if-eqz v0, :cond_9

    .line 1188
    iget-object v0, p0, Ljava/lang/VirtualThread;->mJvmtiEventsListener:Ljava/lang/VirtualThread$JvmtiEventsListener;

    invoke-interface {v0}, Ljava/lang/VirtualThread$JvmtiEventsListener;->onJvmtiEnd()V

    .line 1190
    :cond_9
    return-void
.end method

.method private blacklist notifyJvmtiHideFrames(Z)V
    .registers 3
    .param p1, "hide"    # Z
    .annotation runtime Ljdk/internal/vm/annotation/JvmtiMountTransition;
    .end annotation

    .line 1211
    iget-object v0, p0, Ljava/lang/VirtualThread;->mJvmtiEventsListener:Ljava/lang/VirtualThread$JvmtiEventsListener;

    if-eqz v0, :cond_9

    .line 1212
    iget-object v0, p0, Ljava/lang/VirtualThread;->mJvmtiEventsListener:Ljava/lang/VirtualThread$JvmtiEventsListener;

    invoke-interface {v0, p1}, Ljava/lang/VirtualThread$JvmtiEventsListener;->onJvmtiHideFrames(Z)V

    .line 1214
    :cond_9
    return-void
.end method

.method private blacklist notifyJvmtiMount(Z)V
    .registers 3
    .param p1, "hide"    # Z
    .annotation runtime Ljdk/internal/vm/annotation/JvmtiMountTransition;
    .end annotation

    .line 1195
    iget-object v0, p0, Ljava/lang/VirtualThread;->mJvmtiEventsListener:Ljava/lang/VirtualThread$JvmtiEventsListener;

    if-eqz v0, :cond_9

    .line 1196
    iget-object v0, p0, Ljava/lang/VirtualThread;->mJvmtiEventsListener:Ljava/lang/VirtualThread$JvmtiEventsListener;

    invoke-interface {v0, p1}, Ljava/lang/VirtualThread$JvmtiEventsListener;->onJvmtiMount(Z)V

    .line 1198
    :cond_9
    return-void
.end method

.method private blacklist notifyJvmtiStart()V
    .registers 2
    .annotation runtime Ljdk/internal/vm/annotation/JvmtiMountTransition;
    .end annotation

    .line 1179
    iget-object v0, p0, Ljava/lang/VirtualThread;->mJvmtiEventsListener:Ljava/lang/VirtualThread$JvmtiEventsListener;

    if-eqz v0, :cond_9

    .line 1180
    iget-object v0, p0, Ljava/lang/VirtualThread;->mJvmtiEventsListener:Ljava/lang/VirtualThread$JvmtiEventsListener;

    invoke-interface {v0}, Ljava/lang/VirtualThread$JvmtiEventsListener;->onJvmtiStart()V

    .line 1182
    :cond_9
    return-void
.end method

.method private blacklist notifyJvmtiUnmount(Z)V
    .registers 3
    .param p1, "hide"    # Z
    .annotation runtime Ljdk/internal/vm/annotation/JvmtiMountTransition;
    .end annotation

    .line 1203
    iget-object v0, p0, Ljava/lang/VirtualThread;->mJvmtiEventsListener:Ljava/lang/VirtualThread$JvmtiEventsListener;

    if-eqz v0, :cond_9

    .line 1204
    iget-object v0, p0, Ljava/lang/VirtualThread;->mJvmtiEventsListener:Ljava/lang/VirtualThread$JvmtiEventsListener;

    invoke-interface {v0, p1}, Ljava/lang/VirtualThread$JvmtiEventsListener;->onJvmtiUnmount(Z)V

    .line 1206
    :cond_9
    return-void
.end method

.method private blacklist parkOnCarrierThread(ZJ)V
    .registers 10
    .param p1, "timed"    # Z
    .param p2, "nanos"    # J

    .line 699
    nop

    .line 703
    :try_start_1
    new-instance v0, Ljdk/internal/event/VirtualThreadPinnedEvent;

    invoke-direct {v0}, Ljdk/internal/event/VirtualThreadPinnedEvent;-><init>()V

    .line 704
    .local v0, "event":Ljdk/internal/event/VirtualThreadPinnedEvent;
    invoke-virtual {v0}, Ljdk/internal/event/Event;->begin()V
    :try_end_9
    .catch Ljava/lang/OutOfMemoryError; {:try_start_1 .. :try_end_9} :catch_a

    .line 707
    goto :goto_d

    .line 705
    .end local v0    # "event":Ljdk/internal/event/VirtualThreadPinnedEvent;
    :catch_a
    move-exception v0

    .line 706
    .local v0, "e":Ljava/lang/OutOfMemoryError;
    const/4 v1, 0x0

    move-object v0, v1

    .line 709
    .local v0, "event":Ljdk/internal/event/VirtualThreadPinnedEvent;
    :goto_d
    if-eqz p1, :cond_12

    const/16 v1, 0x8

    goto :goto_13

    :cond_12
    const/4 v1, 0x5

    :goto_13
    invoke-direct {p0, v1}, Ljava/lang/VirtualThread;->setState(I)V

    .line 711
    const/4 v1, 0x2

    :try_start_17
    iget-boolean v2, p0, Ljava/lang/VirtualThread;->parkPermit:Z

    const/4 v3, 0x0

    if-nez v2, :cond_31

    .line 712
    const-wide/16 v4, 0x0

    if-nez p1, :cond_28

    .line 713
    sget-object v2, Ljava/lang/VirtualThread;->U:Ljdk/internal/misc/Unsafe;

    invoke-virtual {v2, v3, v4, v5}, Ljdk/internal/misc/Unsafe;->park(ZJ)V

    goto :goto_31

    .line 719
    :catchall_26
    move-exception v2

    goto :goto_40

    .line 714
    :cond_28
    cmp-long v2, p2, v4

    if-lez v2, :cond_31

    .line 715
    sget-object v2, Ljava/lang/VirtualThread;->U:Ljdk/internal/misc/Unsafe;

    invoke-virtual {v2, v3, p2, p3}, Ljdk/internal/misc/Unsafe;->park(ZJ)V
    :try_end_31
    .catchall {:try_start_17 .. :try_end_31} :catchall_26

    .line 719
    :cond_31
    :goto_31
    invoke-direct {p0, v1}, Ljava/lang/VirtualThread;->setState(I)V

    .line 720
    nop

    .line 723
    invoke-direct {p0, v3}, Ljava/lang/VirtualThread;->setParkPermit(Z)V

    .line 725
    if-eqz v0, :cond_3f

    .line 727
    :try_start_3a
    invoke-virtual {v0}, Ljdk/internal/event/Event;->commit()V
    :try_end_3d
    .catch Ljava/lang/OutOfMemoryError; {:try_start_3a .. :try_end_3d} :catch_3e

    .line 730
    goto :goto_3f

    .line 728
    :catch_3e
    move-exception v1

    .line 732
    :cond_3f
    :goto_3f
    return-void

    .line 719
    :goto_40
    invoke-direct {p0, v1}, Ljava/lang/VirtualThread;->setState(I)V

    .line 720
    throw v2
.end method

.method private blacklist run(Ljava/lang/Runnable;)V
    .registers 7
    .param p1, "task"    # Ljava/lang/Runnable;

    .line 344
    nop

    .line 347
    invoke-direct {p0}, Ljava/lang/VirtualThread;->notifyJvmtiStart()V

    .line 350
    invoke-static {}, Ljdk/internal/event/VirtualThreadStartEvent;->isTurnedOn()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 351
    new-instance v0, Ljdk/internal/event/VirtualThreadStartEvent;

    invoke-direct {v0}, Ljdk/internal/event/VirtualThreadStartEvent;-><init>()V

    .line 352
    .local v0, "event":Ljdk/internal/event/VirtualThreadStartEvent;
    invoke-virtual {p0}, Ljava/lang/Thread;->threadId()J

    move-result-wide v1

    iput-wide v1, v0, Ljdk/internal/event/VirtualThreadStartEvent;->javaThreadId:J

    .line 353
    invoke-virtual {v0}, Ljdk/internal/event/Event;->commit()V

    .line 358
    .end local v0    # "event":Ljdk/internal/event/VirtualThreadStartEvent;
    :cond_18
    const/4 v0, 0x0

    .line 360
    .local v0, "bindings":Ljava/lang/Object;
    :try_start_19
    invoke-virtual {p0, v0, p1}, Ljava/lang/Thread;->runWith(Ljava/lang/Object;Ljava/lang/Runnable;)V
    :try_end_1c
    .catchall {:try_start_19 .. :try_end_1c} :catchall_3f

    .line 366
    :try_start_1c
    invoke-static {}, Ljdk/internal/vm/StackableScope;->popAll()V

    .line 369
    invoke-static {}, Ljdk/internal/event/VirtualThreadEndEvent;->isTurnedOn()Z

    move-result v1

    if-eqz v1, :cond_36

    .line 370
    new-instance v1, Ljdk/internal/event/VirtualThreadEndEvent;

    invoke-direct {v1}, Ljdk/internal/event/VirtualThreadEndEvent;-><init>()V

    .line 371
    .local v1, "event":Ljdk/internal/event/VirtualThreadEndEvent;
    invoke-virtual {p0}, Ljava/lang/Thread;->threadId()J

    move-result-wide v2

    iput-wide v2, v1, Ljdk/internal/event/VirtualThreadEndEvent;->javaThreadId:J

    .line 372
    invoke-virtual {v1}, Ljdk/internal/event/Event;->commit()V
    :try_end_33
    .catchall {:try_start_1c .. :try_end_33} :catchall_34

    goto :goto_36

    .line 377
    .end local v1    # "event":Ljdk/internal/event/VirtualThreadEndEvent;
    :catchall_34
    move-exception v1

    goto :goto_3b

    :cond_36
    :goto_36
    invoke-direct {p0}, Ljava/lang/VirtualThread;->notifyJvmtiEnd()V

    .line 378
    nop

    .line 379
    goto :goto_5d

    .line 377
    :goto_3b
    invoke-direct {p0}, Ljava/lang/VirtualThread;->notifyJvmtiEnd()V

    .line 378
    throw v1

    .line 361
    :catchall_3f
    move-exception v1

    .line 362
    .local v1, "exc":Ljava/lang/Throwable;
    :try_start_40
    invoke-virtual {p0, v1}, Ljava/lang/Thread;->dispatchUncaughtException(Ljava/lang/Throwable;)V
    :try_end_43
    .catchall {:try_start_40 .. :try_end_43} :catchall_62

    .line 366
    .end local v1    # "exc":Ljava/lang/Throwable;
    :try_start_43
    invoke-static {}, Ljdk/internal/vm/StackableScope;->popAll()V

    .line 369
    invoke-static {}, Ljdk/internal/event/VirtualThreadEndEvent;->isTurnedOn()Z

    move-result v1

    if-eqz v1, :cond_36

    .line 370
    new-instance v1, Ljdk/internal/event/VirtualThreadEndEvent;

    invoke-direct {v1}, Ljdk/internal/event/VirtualThreadEndEvent;-><init>()V

    .line 371
    .local v1, "event":Ljdk/internal/event/VirtualThreadEndEvent;
    invoke-virtual {p0}, Ljava/lang/Thread;->threadId()J

    move-result-wide v2

    iput-wide v2, v1, Ljdk/internal/event/VirtualThreadEndEvent;->javaThreadId:J

    .line 372
    invoke-virtual {v1}, Ljdk/internal/event/Event;->commit()V
    :try_end_5a
    .catchall {:try_start_43 .. :try_end_5a} :catchall_5b

    goto :goto_36

    .line 377
    .end local v1    # "event":Ljdk/internal/event/VirtualThreadEndEvent;
    :catchall_5b
    move-exception v1

    goto :goto_5e

    .line 380
    :goto_5d
    return-void

    .line 377
    :goto_5e
    invoke-direct {p0}, Ljava/lang/VirtualThread;->notifyJvmtiEnd()V

    .line 378
    throw v1

    .line 364
    :catchall_62
    move-exception v1

    .line 366
    :try_start_63
    invoke-static {}, Ljdk/internal/vm/StackableScope;->popAll()V

    .line 369
    invoke-static {}, Ljdk/internal/event/VirtualThreadEndEvent;->isTurnedOn()Z

    move-result v2

    if-eqz v2, :cond_7d

    .line 370
    new-instance v2, Ljdk/internal/event/VirtualThreadEndEvent;

    invoke-direct {v2}, Ljdk/internal/event/VirtualThreadEndEvent;-><init>()V

    .line 371
    .local v2, "event":Ljdk/internal/event/VirtualThreadEndEvent;
    invoke-virtual {p0}, Ljava/lang/Thread;->threadId()J

    move-result-wide v3

    iput-wide v3, v2, Ljdk/internal/event/VirtualThreadEndEvent;->javaThreadId:J

    .line 372
    invoke-virtual {v2}, Ljdk/internal/event/Event;->commit()V
    :try_end_7a
    .catchall {:try_start_63 .. :try_end_7a} :catchall_7b

    goto :goto_7d

    .line 377
    .end local v2    # "event":Ljdk/internal/event/VirtualThreadEndEvent;
    :catchall_7b
    move-exception v1

    goto :goto_82

    :cond_7d
    :goto_7d
    invoke-direct {p0}, Ljava/lang/VirtualThread;->notifyJvmtiEnd()V

    .line 378
    nop

    .line 379
    throw v1

    .line 377
    :goto_82
    invoke-direct {p0}, Ljava/lang/VirtualThread;->notifyJvmtiEnd()V

    .line 378
    throw v1
.end method

.method private blacklist runContinuation()V
    .registers 4
    .annotation runtime Ljdk/internal/vm/annotation/ChangesCurrentThread;
    .end annotation

    .line 252
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->isVirtual()Z

    move-result v0

    if-nez v0, :cond_59

    .line 257
    invoke-direct {p0}, Ljava/lang/VirtualThread;->state()I

    move-result v0

    .line 258
    .local v0, "initialState":I
    const/4 v1, 0x1

    const/16 v2, 0x9

    if-eq v0, v1, :cond_19

    if-eq v0, v2, :cond_19

    const/16 v1, 0xb

    if-ne v0, v1, :cond_1a

    :cond_19
    goto :goto_1b

    .line 269
    :cond_1a
    return-void

    .line 260
    :goto_1b
    const/4 v1, 0x2

    invoke-direct {p0, v0, v1}, Ljava/lang/VirtualThread;->compareAndSetState(II)Z

    move-result v1

    if-nez v1, :cond_23

    .line 261
    return-void

    .line 264
    :cond_23
    if-ne v0, v2, :cond_29

    .line 265
    const/4 v1, 0x0

    invoke-direct {p0, v1}, Ljava/lang/VirtualThread;->setParkPermit(Z)V

    .line 272
    :cond_29
    invoke-direct {p0}, Ljava/lang/VirtualThread;->mount()V

    .line 274
    :try_start_2c
    iget-object v1, p0, Ljava/lang/VirtualThread;->cont:Ljdk/internal/vm/Continuation;

    invoke-virtual {v1}, Ljdk/internal/vm/Continuation;->run()V
    :try_end_31
    .catchall {:try_start_2c .. :try_end_31} :catchall_45

    .line 276
    invoke-direct {p0}, Ljava/lang/VirtualThread;->unmount()V

    .line 277
    iget-object v1, p0, Ljava/lang/VirtualThread;->cont:Ljdk/internal/vm/Continuation;

    invoke-virtual {v1}, Ljdk/internal/vm/Continuation;->isDone()Z

    move-result v1

    if-eqz v1, :cond_40

    .line 278
    invoke-direct {p0}, Ljava/lang/VirtualThread;->afterDone()V

    goto :goto_44

    .line 280
    :cond_40
    invoke-direct {p0}, Ljava/lang/VirtualThread;->afterYield()V

    .line 282
    nop

    .line 283
    :goto_44
    return-void

    .line 276
    :catchall_45
    move-exception v1

    invoke-direct {p0}, Ljava/lang/VirtualThread;->unmount()V

    .line 277
    iget-object v2, p0, Ljava/lang/VirtualThread;->cont:Ljdk/internal/vm/Continuation;

    invoke-virtual {v2}, Ljdk/internal/vm/Continuation;->isDone()Z

    move-result v2

    if-eqz v2, :cond_55

    .line 278
    invoke-direct {p0}, Ljava/lang/VirtualThread;->afterDone()V

    goto :goto_58

    .line 280
    :cond_55
    invoke-direct {p0}, Ljava/lang/VirtualThread;->afterYield()V

    .line 282
    :goto_58
    throw v1

    .line 253
    .end local v0    # "initialState":I
    :cond_59
    new-instance v0, Ljava/lang/WrongThreadException;

    invoke-direct {v0}, Ljava/lang/WrongThreadException;-><init>()V

    throw v0
.end method

.method private blacklist scheduleUnpark(J)Ljava/util/concurrent/Future;
    .registers 6
    .param p1, "nanos"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Ljava/util/concurrent/Future<",
            "*>;"
        }
    .end annotation

    .annotation runtime Ljdk/internal/vm/annotation/ChangesCurrentThread;
    .end annotation

    .line 739
    nop

    .line 741
    invoke-direct {p0}, Ljava/lang/VirtualThread;->switchToCarrierThread()V

    .line 743
    :try_start_4
    sget-object v0, Ljava/lang/VirtualThread;->UNPARKER:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v1, Ljava/lang/VirtualThread$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Ljava/lang/VirtualThread$$ExternalSyntheticLambda1;-><init>(Ljava/lang/VirtualThread;)V

    sget-object v2, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v0, v1, p1, p2, v2}, Ljava/util/concurrent/ScheduledExecutorService;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object v0
    :try_end_11
    .catchall {:try_start_4 .. :try_end_11} :catchall_15

    .line 745
    invoke-direct {p0, p0}, Ljava/lang/VirtualThread;->switchToVirtualThread(Ljava/lang/VirtualThread;)V

    .line 743
    return-object v0

    .line 745
    :catchall_15
    move-exception v0

    invoke-direct {p0, p0}, Ljava/lang/VirtualThread;->switchToVirtualThread(Ljava/lang/VirtualThread;)V

    .line 746
    throw v0
.end method

.method private blacklist setCarrierThread(Ljava/lang/Thread;)V
    .registers 2
    .param p1, "carrier"    # Ljava/lang/Thread;

    .line 1153
    iput-object p1, p0, Ljava/lang/VirtualThread;->carrierThread:Ljava/lang/Thread;

    .line 1154
    return-void
.end method

.method private blacklist setParkPermit(Z)V
    .registers 3
    .param p1, "newValue"    # Z

    .line 1138
    iget-boolean v0, p0, Ljava/lang/VirtualThread;->parkPermit:Z

    if-eq v0, p1, :cond_6

    .line 1139
    iput-boolean p1, p0, Ljava/lang/VirtualThread;->parkPermit:Z

    .line 1141
    :cond_6
    return-void
.end method

.method private blacklist setState(I)V
    .registers 2
    .param p1, "newValue"    # I

    .line 1130
    iput p1, p0, Ljava/lang/VirtualThread;->state:I

    .line 1131
    return-void
.end method

.method private blacklist state()I
    .registers 2

    .line 1126
    iget v0, p0, Ljava/lang/VirtualThread;->state:I

    return v0
.end method

.method private blacklist submitFailed(Ljava/util/concurrent/RejectedExecutionException;)V
    .registers 5
    .param p1, "ree"    # Ljava/util/concurrent/RejectedExecutionException;

    .line 332
    new-instance v0, Ljdk/internal/event/VirtualThreadSubmitFailedEvent;

    invoke-direct {v0}, Ljdk/internal/event/VirtualThreadSubmitFailedEvent;-><init>()V

    .line 333
    .local v0, "event":Ljdk/internal/event/VirtualThreadSubmitFailedEvent;
    invoke-virtual {v0}, Ljdk/internal/event/Event;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_1a

    .line 334
    invoke-virtual {p0}, Ljava/lang/Thread;->threadId()J

    move-result-wide v1

    iput-wide v1, v0, Ljdk/internal/event/VirtualThreadSubmitFailedEvent;->javaThreadId:J

    .line 335
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Ljdk/internal/event/VirtualThreadSubmitFailedEvent;->exceptionMessage:Ljava/lang/String;

    .line 336
    invoke-virtual {v0}, Ljdk/internal/event/Event;->commit()V

    .line 338
    :cond_1a
    return-void
.end method

.method private blacklist submitRunContinuation()V
    .registers 3

    .line 293
    :try_start_0
    iget-object v0, p0, Ljava/lang/VirtualThread;->scheduler:Ljava/util/concurrent/Executor;

    iget-object v1, p0, Ljava/lang/VirtualThread;->runContinuation:Ljava/lang/Runnable;

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_7
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_0 .. :try_end_7} :catch_9

    .line 297
    nop

    .line 298
    return-void

    .line 294
    :catch_9
    move-exception v0

    .line 295
    .local v0, "ree":Ljava/util/concurrent/RejectedExecutionException;
    invoke-direct {p0, v0}, Ljava/lang/VirtualThread;->submitFailed(Ljava/util/concurrent/RejectedExecutionException;)V

    .line 296
    throw v0
.end method

.method private blacklist switchToCarrierThread()V
    .registers 2
    .annotation runtime Ljdk/internal/vm/annotation/ChangesCurrentThread;
    .end annotation

    .annotation runtime Ljdk/internal/vm/annotation/JvmtiMountTransition;
    .end annotation

    .line 444
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Ljava/lang/VirtualThread;->notifyJvmtiHideFrames(Z)V

    .line 445
    iget-object v0, p0, Ljava/lang/VirtualThread;->carrierThread:Ljava/lang/Thread;

    .line 446
    .local v0, "carrier":Ljava/lang/Thread;
    nop

    .line 448
    invoke-virtual {v0, v0}, Ljava/lang/Thread;->setCurrentThread(Ljava/lang/Thread;)V

    .line 449
    return-void
.end method

.method private blacklist switchToVirtualThread(Ljava/lang/VirtualThread;)V
    .registers 4
    .param p1, "vthread"    # Ljava/lang/VirtualThread;
    .annotation runtime Ljdk/internal/vm/annotation/ChangesCurrentThread;
    .end annotation

    .annotation runtime Ljdk/internal/vm/annotation/JvmtiMountTransition;
    .end annotation

    .line 457
    iget-object v0, p1, Ljava/lang/VirtualThread;->carrierThread:Ljava/lang/Thread;

    .line 458
    .local v0, "carrier":Ljava/lang/Thread;
    nop

    .line 459
    invoke-virtual {v0, p1}, Ljava/lang/Thread;->setCurrentThread(Ljava/lang/Thread;)V

    .line 460
    const/4 v1, 0x0

    invoke-direct {p0, v1}, Ljava/lang/VirtualThread;->notifyJvmtiHideFrames(Z)V

    .line 461
    return-void
.end method

.method private static blacklist tracePinningMode()I
    .registers 1

    .line 1298
    const/4 v0, 0x0

    return v0
.end method

.method private blacklist tryGetStackTrace()[Ljava/lang/StackTraceElement;
    .registers 7

    .line 1008
    invoke-direct {p0}, Ljava/lang/VirtualThread;->state()I

    move-result v0

    and-int/lit16 v0, v0, -0x101

    .line 1009
    .local v0, "initialState":I
    const/4 v1, 0x0

    const/4 v2, 0x0

    sparse-switch v0, :sswitch_data_62

    .line 1025
    new-instance v1, Ljava/lang/InternalError;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/InternalError;-><init>(Ljava/lang/String;)V

    throw v1

    .line 1021
    :sswitch_22
    goto :goto_24

    .line 1018
    :sswitch_23
    nop

    .line 1029
    :goto_24
    or-int/lit16 v3, v0, 0x100

    .line 1030
    .local v3, "suspendedState":I
    invoke-direct {p0, v0, v3}, Ljava/lang/VirtualThread;->compareAndSetState(II)Z

    move-result v4

    if-nez v4, :cond_2d

    .line 1031
    return-object v2

    .line 1037
    :cond_2d
    :try_start_2d
    iget-object v2, p0, Ljava/lang/VirtualThread;->cont:Ljdk/internal/vm/Continuation;

    invoke-virtual {v2}, Ljdk/internal/vm/Continuation;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v2
    :try_end_33
    .catchall {:try_start_2d .. :try_end_33} :catchall_58

    .line 1039
    .local v2, "stack":[Ljava/lang/StackTraceElement;
    nop

    .line 1040
    invoke-direct {p0, v0}, Ljava/lang/VirtualThread;->setState(I)V

    .line 1041
    nop

    .line 1042
    const/4 v4, 0x1

    sparse-switch v0, :sswitch_data_98

    .line 1051
    new-instance v1, Ljava/lang/InternalError;

    invoke-direct {v1}, Ljava/lang/InternalError;-><init>()V

    throw v1

    .line 1045
    :sswitch_42
    move v1, v4

    goto :goto_51

    .line 1049
    :sswitch_44
    iget-boolean v5, p0, Ljava/lang/VirtualThread;->parkPermit:Z

    if-eqz v5, :cond_51

    const/16 v5, 0x9

    invoke-direct {p0, v0, v5}, Ljava/lang/VirtualThread;->compareAndSetState(II)Z

    move-result v5

    if-eqz v5, :cond_51

    move v1, v4

    .line 1051
    :cond_51
    :goto_51
    nop

    .line 1053
    .local v1, "resubmit":Z
    if-eqz v1, :cond_57

    .line 1054
    invoke-direct {p0}, Ljava/lang/VirtualThread;->submitRunContinuation()V

    .line 1056
    :cond_57
    return-object v2

    .line 1039
    .end local v1    # "resubmit":Z
    .end local v2    # "stack":[Ljava/lang/StackTraceElement;
    :catchall_58
    move-exception v1

    .line 1040
    invoke-direct {p0, v0}, Ljava/lang/VirtualThread;->setState(I)V

    .line 1041
    throw v1

    .line 1023
    .end local v3    # "suspendedState":I
    :sswitch_5d
    return-object v2

    .line 1014
    :sswitch_5e
    return-object v2

    .line 1011
    :sswitch_5f
    new-array v1, v1, [Ljava/lang/StackTraceElement;

    return-object v1

    :sswitch_data_62
    .sparse-switch
        0x0 -> :sswitch_5f
        0x1 -> :sswitch_5f
        0x2 -> :sswitch_5e
        0x3 -> :sswitch_5d
        0x4 -> :sswitch_23
        0x5 -> :sswitch_5e
        0x6 -> :sswitch_5d
        0x7 -> :sswitch_23
        0x8 -> :sswitch_5e
        0x9 -> :sswitch_22
        0xa -> :sswitch_5d
        0xb -> :sswitch_22
        0x63 -> :sswitch_5f
    .end sparse-switch

    :sswitch_data_98
    .sparse-switch
        0x4 -> :sswitch_44
        0x7 -> :sswitch_44
        0x9 -> :sswitch_42
        0xb -> :sswitch_42
    .end sparse-switch
.end method

.method private blacklist unmount()V
    .registers 4
    .annotation runtime Ljdk/internal/vm/annotation/ChangesCurrentThread;
    .end annotation

    .line 422
    iget-object v0, p0, Ljava/lang/VirtualThread;->carrierThread:Ljava/lang/Thread;

    .line 423
    .local v0, "carrier":Ljava/lang/Thread;
    invoke-virtual {v0, v0}, Ljava/lang/Thread;->setCurrentThread(Ljava/lang/Thread;)V

    .line 427
    iget-object v1, p0, Ljava/lang/VirtualThread;->interruptLock:Ljava/lang/Object;

    monitor-enter v1

    .line 428
    const/4 v2, 0x0

    :try_start_9
    invoke-direct {p0, v2}, Ljava/lang/VirtualThread;->setCarrierThread(Ljava/lang/Thread;)V

    .line 429
    monitor-exit v1
    :try_end_d
    .catchall {:try_start_9 .. :try_end_d} :catchall_15

    .line 432
    invoke-static {}, Ljava/lang/Thread;->clearCarrierInterrupt()V

    .line 435
    const/4 v1, 0x0

    invoke-direct {p0, v1}, Ljava/lang/VirtualThread;->notifyJvmtiUnmount(Z)V

    .line 436
    return-void

    .line 429
    :catchall_15
    move-exception v2

    :try_start_16
    monitor-exit v1
    :try_end_17
    .catchall {:try_start_16 .. :try_end_17} :catchall_15

    throw v2
.end method

.method private blacklist yieldContinuation()Z
    .registers 3
    .annotation runtime Ljdk/internal/vm/annotation/Hidden;
    .end annotation

    .line 483
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Ljava/lang/VirtualThread;->notifyJvmtiUnmount(Z)V

    .line 485
    const/4 v0, 0x0

    :try_start_5
    sget-object v1, Ljava/lang/VirtualThread;->VTHREAD_SCOPE:Ljdk/internal/vm/ContinuationScope;

    invoke-static {v1}, Ljdk/internal/vm/Continuation;->yield(Ljdk/internal/vm/ContinuationScope;)Z

    move-result v1
    :try_end_b
    .catchall {:try_start_5 .. :try_end_b} :catchall_f

    .line 487
    invoke-direct {p0, v0}, Ljava/lang/VirtualThread;->notifyJvmtiMount(Z)V

    .line 485
    return v1

    .line 487
    :catchall_f
    move-exception v1

    invoke-direct {p0, v0}, Ljava/lang/VirtualThread;->notifyJvmtiMount(Z)V

    .line 488
    throw v1
.end method


# virtual methods
.method blacklist alive()Z
    .registers 3

    .line 978
    iget v0, p0, Ljava/lang/VirtualThread;->state:I

    .line 979
    .local v0, "s":I
    if-eqz v0, :cond_a

    const/16 v1, 0x63

    if-eq v0, v1, :cond_a

    const/4 v1, 0x1

    goto :goto_b

    :cond_a
    const/4 v1, 0x0

    :goto_b
    return v1
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 3
    .param p1, "obj"    # Ljava/lang/Object;

    .line 1097
    if-ne p1, p0, :cond_4

    const/4 v0, 0x1

    goto :goto_5

    :cond_4
    const/4 v0, 0x0

    :goto_5
    return v0
.end method

.method blacklist executeOnCarrierThread(Ljava/util/concurrent/Callable;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<V:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/concurrent/Callable<",
            "TV;>;)TV;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .annotation runtime Ljdk/internal/vm/annotation/ChangesCurrentThread;
    .end annotation

    .line 468
    .local p1, "task":Ljava/util/concurrent/Callable;, "Ljava/util/concurrent/Callable<TV;>;"
    nop

    .line 469
    invoke-direct {p0}, Ljava/lang/VirtualThread;->switchToCarrierThread()V

    .line 471
    :try_start_4
    invoke-interface {p1}, Ljava/util/concurrent/Callable;->call()Ljava/lang/Object;

    move-result-object v0
    :try_end_8
    .catchall {:try_start_4 .. :try_end_8} :catchall_c

    .line 473
    invoke-direct {p0, p0}, Ljava/lang/VirtualThread;->switchToVirtualThread(Ljava/lang/VirtualThread;)V

    .line 471
    return-object v0

    .line 473
    :catchall_c
    move-exception v0

    invoke-direct {p0, p0}, Ljava/lang/VirtualThread;->switchToVirtualThread(Ljava/lang/VirtualThread;)V

    .line 474
    throw v0
.end method

.method blacklist getAndClearInterrupt()Z
    .registers 4

    .line 918
    nop

    .line 919
    iget-boolean v0, p0, Ljava/lang/VirtualThread;->interrupted:Z

    .line 920
    .local v0, "oldValue":Z
    if-eqz v0, :cond_13

    .line 921
    iget-object v1, p0, Ljava/lang/VirtualThread;->interruptLock:Ljava/lang/Object;

    monitor-enter v1

    .line 922
    const/4 v2, 0x0

    :try_start_9
    iput-boolean v2, p0, Ljava/lang/VirtualThread;->interrupted:Z

    .line 925
    invoke-static {}, Ljava/lang/Thread;->clearCarrierInterrupt()V

    .line 926
    monitor-exit v1

    goto :goto_13

    :catchall_10
    move-exception v2

    monitor-exit v1
    :try_end_12
    .catchall {:try_start_9 .. :try_end_12} :catchall_10

    throw v2

    .line 928
    :cond_13
    :goto_13
    return v0
.end method

.method public blacklist getJvmtiEventListener()Ljava/lang/VirtualThread$JvmtiEventsListener;
    .registers 2

    .line 1169
    iget-object v0, p0, Ljava/lang/VirtualThread;->mJvmtiEventsListener:Ljava/lang/VirtualThread$JvmtiEventsListener;

    return-object v0
.end method

.method public blacklist getVirtualThreadContext()Ldalvik/system/VirtualThreadContext;
    .registers 2

    .line 241
    iget-object v0, p0, Ljava/lang/VirtualThread;->cont:Ljdk/internal/vm/Continuation;

    invoke-virtual {v0}, Ljdk/internal/vm/Continuation;->getVirtualThreadContext()Ldalvik/system/VirtualThreadContext;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api hashCode()I
    .registers 3

    .line 1092
    invoke-virtual {p0}, Ljava/lang/Thread;->threadId()J

    move-result-wide v0

    long-to-int v0, v0

    return v0
.end method

.method public whitelist test-api interrupt()V
    .registers 4

    .line 891
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    const/4 v1, 0x1

    if-eq v0, p0, :cond_24

    .line 892
    invoke-virtual {p0}, Ljava/lang/Thread;->checkAccess()V

    .line 893
    iget-object v0, p0, Ljava/lang/VirtualThread;->interruptLock:Ljava/lang/Object;

    monitor-enter v0

    .line 894
    :try_start_d
    iput-boolean v1, p0, Ljava/lang/VirtualThread;->interrupted:Z

    .line 895
    iget-object v1, p0, Ljava/lang/Thread;->blocker:Lsun/nio/ch/Interruptible;

    .line 896
    .local v1, "b":Lsun/nio/ch/Interruptible;
    if-eqz v1, :cond_19

    .line 897
    invoke-interface {v1, p0}, Lsun/nio/ch/Interruptible;->interrupt(Ljava/lang/Thread;)V

    goto :goto_19

    .line 903
    .end local v1    # "b":Lsun/nio/ch/Interruptible;
    :catchall_17
    move-exception v1

    goto :goto_22

    .line 901
    .restart local v1    # "b":Lsun/nio/ch/Interruptible;
    :cond_19
    :goto_19
    iget-object v2, p0, Ljava/lang/VirtualThread;->carrierThread:Ljava/lang/Thread;

    .line 902
    .local v2, "carrier":Ljava/lang/Thread;
    if-eqz v2, :cond_20

    invoke-virtual {v2}, Ljava/lang/Thread;->setInterrupt()V

    .line 903
    .end local v1    # "b":Lsun/nio/ch/Interruptible;
    .end local v2    # "carrier":Ljava/lang/Thread;
    :cond_20
    monitor-exit v0

    goto :goto_2b

    :goto_22
    monitor-exit v0
    :try_end_23
    .catchall {:try_start_d .. :try_end_23} :catchall_17

    throw v1

    .line 905
    :cond_24
    iput-boolean v1, p0, Ljava/lang/VirtualThread;->interrupted:Z

    .line 906
    iget-object v0, p0, Ljava/lang/VirtualThread;->carrierThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->setInterrupt()V

    .line 908
    :goto_2b
    invoke-virtual {p0}, Ljava/lang/VirtualThread;->unpark()V

    .line 909
    return-void
.end method

.method public whitelist test-api isInterrupted()Z
    .registers 2

    .line 913
    iget-boolean v0, p0, Ljava/lang/VirtualThread;->interrupted:Z

    return v0
.end method

.method blacklist isTerminated()Z
    .registers 3

    .line 984
    iget v0, p0, Ljava/lang/VirtualThread;->state:I

    const/16 v1, 0x63

    if-ne v0, v1, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method blacklist joinNanos(J)Z
    .registers 7
    .param p1, "nanos"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 866
    invoke-direct {p0}, Ljava/lang/VirtualThread;->state()I

    move-result v0

    const/4 v1, 0x1

    const/16 v2, 0x63

    if-ne v0, v2, :cond_a

    .line 867
    return v1

    .line 870
    :cond_a
    invoke-direct {p0}, Ljava/lang/VirtualThread;->getTermination()Ljava/util/concurrent/CountDownLatch;

    move-result-object v0

    .line 871
    .local v0, "termination":Ljava/util/concurrent/CountDownLatch;
    invoke-direct {p0}, Ljava/lang/VirtualThread;->state()I

    move-result v3

    if-ne v3, v2, :cond_15

    .line 872
    return v1

    .line 875
    :cond_15
    const-wide/16 v2, 0x0

    cmp-long v2, p1, v2

    if-nez v2, :cond_1f

    .line 876
    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->await()V

    goto :goto_29

    .line 878
    :cond_1f
    sget-object v2, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, p1, p2, v2}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result v2

    .line 879
    .local v2, "terminated":Z
    if-nez v2, :cond_29

    .line 881
    const/4 v1, 0x0

    return v1

    .line 884
    .end local v2    # "terminated":Z
    :cond_29
    :goto_29
    nop

    .line 885
    return v1
.end method

.method blacklist park()V
    .registers 5

    .line 624
    nop

    .line 627
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Ljava/lang/VirtualThread;->getAndSetParkPermit(Z)Z

    move-result v1

    if-nez v1, :cond_c

    iget-boolean v1, p0, Ljava/lang/VirtualThread;->interrupted:Z

    if-eqz v1, :cond_d

    :cond_c
    goto :goto_2e

    .line 631
    :cond_d
    const/4 v1, 0x0

    .line 632
    .local v1, "yielded":Z
    const/4 v2, 0x3

    invoke-direct {p0, v2}, Ljava/lang/VirtualThread;->setState(I)V

    .line 634
    const/4 v2, 0x2

    :try_start_13
    invoke-direct {p0}, Ljava/lang/VirtualThread;->yieldContinuation()Z

    move-result v3
    :try_end_17
    .catchall {:try_start_13 .. :try_end_17} :catchall_26

    .line 636
    .end local v1    # "yielded":Z
    .local v3, "yielded":Z
    nop

    .line 637
    if-nez v3, :cond_1e

    .line 638
    nop

    .line 639
    invoke-direct {p0, v2}, Ljava/lang/VirtualThread;->setState(I)V

    .line 644
    :cond_1e
    if-nez v3, :cond_25

    .line 645
    const-wide/16 v1, 0x0

    invoke-direct {p0, v0, v1, v2}, Ljava/lang/VirtualThread;->parkOnCarrierThread(ZJ)V

    .line 647
    :cond_25
    return-void

    .line 636
    .end local v3    # "yielded":Z
    .restart local v1    # "yielded":Z
    :catchall_26
    move-exception v0

    .line 637
    if-nez v1, :cond_2d

    .line 638
    nop

    .line 639
    invoke-direct {p0, v2}, Ljava/lang/VirtualThread;->setState(I)V

    .line 641
    :cond_2d
    throw v0

    .line 628
    .end local v1    # "yielded":Z
    :goto_2e
    return-void
.end method

.method blacklist parkNanos(J)V
    .registers 11
    .param p1, "nanos"    # J

    .line 659
    nop

    .line 662
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Ljava/lang/VirtualThread;->getAndSetParkPermit(Z)Z

    move-result v0

    if-nez v0, :cond_c

    iget-boolean v0, p0, Ljava/lang/VirtualThread;->interrupted:Z

    if-eqz v0, :cond_d

    :cond_c
    goto :goto_4a

    .line 666
    :cond_d
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-lez v0, :cond_49

    .line 667
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    .line 669
    .local v0, "startTime":J
    const/4 v2, 0x0

    .line 670
    .local v2, "yielded":Z
    invoke-direct {p0, p1, p2}, Ljava/lang/VirtualThread;->scheduleUnpark(J)Ljava/util/concurrent/Future;

    move-result-object v3

    .line 671
    .local v3, "unparker":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<*>;"
    const/4 v4, 0x6

    invoke-direct {p0, v4}, Ljava/lang/VirtualThread;->setState(I)V

    .line 673
    const/4 v4, 0x2

    :try_start_21
    invoke-direct {p0}, Ljava/lang/VirtualThread;->yieldContinuation()Z

    move-result v5
    :try_end_25
    .catchall {:try_start_21 .. :try_end_25} :catchall_3e

    .line 675
    .end local v2    # "yielded":Z
    .local v5, "yielded":Z
    nop

    .line 676
    if-nez v5, :cond_2c

    .line 677
    nop

    .line 678
    invoke-direct {p0, v4}, Ljava/lang/VirtualThread;->setState(I)V

    .line 680
    :cond_2c
    invoke-direct {p0, v3}, Ljava/lang/VirtualThread;->cancel(Ljava/util/concurrent/Future;)V

    .line 681
    nop

    .line 684
    if-nez v5, :cond_49

    .line 685
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v6

    sub-long/2addr v6, v0

    sub-long v6, p1, v6

    .line 686
    .local v6, "remainingNanos":J
    const/4 v2, 0x1

    invoke-direct {p0, v2, v6, v7}, Ljava/lang/VirtualThread;->parkOnCarrierThread(ZJ)V

    goto :goto_49

    .line 675
    .end local v5    # "yielded":Z
    .end local v6    # "remainingNanos":J
    .restart local v2    # "yielded":Z
    :catchall_3e
    move-exception v5

    .line 676
    if-nez v2, :cond_45

    .line 677
    nop

    .line 678
    invoke-direct {p0, v4}, Ljava/lang/VirtualThread;->setState(I)V

    .line 680
    :cond_45
    invoke-direct {p0, v3}, Ljava/lang/VirtualThread;->cancel(Ljava/util/concurrent/Future;)V

    .line 681
    throw v5

    .line 689
    .end local v0    # "startTime":J
    .end local v2    # "yielded":Z
    .end local v3    # "unparker":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<*>;"
    :cond_49
    :goto_49
    return-void

    .line 663
    :goto_4a
    return-void
.end method

.method public whitelist test-api run()V
    .registers 1

    .line 615
    return-void
.end method

.method public blacklist setJvmtiEventListener(Ljava/lang/VirtualThread$JvmtiEventsListener;)V
    .registers 2
    .param p1, "listener"    # Ljava/lang/VirtualThread$JvmtiEventsListener;

    .line 1173
    iput-object p1, p0, Ljava/lang/VirtualThread;->mJvmtiEventsListener:Ljava/lang/VirtualThread$JvmtiEventsListener;

    .line 1174
    return-void
.end method

.method blacklist sleepNanos(J)V
    .registers 12
    .param p1, "nanos"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 834
    nop

    .line 835
    invoke-virtual {p0}, Ljava/lang/VirtualThread;->getAndClearInterrupt()Z

    move-result v0

    if-nez v0, :cond_3e

    .line 837
    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-nez v2, :cond_11

    .line 838
    invoke-virtual {p0}, Ljava/lang/VirtualThread;->tryYield()V

    goto :goto_39

    .line 842
    :cond_11
    move-wide v2, p1

    .line 843
    .local v2, "remainingNanos":J
    const/4 v4, 0x1

    :try_start_13
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v5

    .line 844
    .local v5, "startNanos":J
    :goto_17
    cmp-long v7, v2, v0

    if-lez v7, :cond_34

    .line 845
    invoke-virtual {p0, v2, v3}, Ljava/lang/VirtualThread;->parkNanos(J)V

    .line 846
    invoke-virtual {p0}, Ljava/lang/VirtualThread;->getAndClearInterrupt()Z

    move-result v7

    if-nez v7, :cond_2e

    .line 849
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v7

    sub-long/2addr v7, v5

    sub-long v2, p1, v7

    goto :goto_17

    .line 853
    .end local v2    # "remainingNanos":J
    .end local v5    # "startNanos":J
    :catchall_2c
    move-exception v0

    goto :goto_3a

    .line 847
    .restart local v2    # "remainingNanos":J
    .restart local v5    # "startNanos":J
    :cond_2e
    new-instance v0, Ljava/lang/InterruptedException;

    invoke-direct {v0}, Ljava/lang/InterruptedException;-><init>()V

    .end local p0    # "this":Ljava/lang/VirtualThread;
    .end local p1    # "nanos":J
    throw v0
    :try_end_34
    .catchall {:try_start_13 .. :try_end_34} :catchall_2c

    .line 844
    .restart local p0    # "this":Ljava/lang/VirtualThread;
    .restart local p1    # "nanos":J
    :cond_34
    nop

    .line 853
    .end local v2    # "remainingNanos":J
    .end local v5    # "startNanos":J
    invoke-direct {p0, v4}, Ljava/lang/VirtualThread;->setParkPermit(Z)V

    .line 854
    nop

    .line 856
    :goto_39
    return-void

    .line 853
    :goto_3a
    invoke-direct {p0, v4}, Ljava/lang/VirtualThread;->setParkPermit(Z)V

    .line 854
    throw v0

    .line 836
    :cond_3e
    new-instance v0, Ljava/lang/InterruptedException;

    invoke-direct {v0}, Ljava/lang/InterruptedException;-><init>()V

    throw v0
.end method

.method public whitelist test-api start()V
    .registers 2

    .line 609
    invoke-static {}, Ljdk/internal/vm/ThreadContainers;->root()Ljdk/internal/vm/ThreadContainer;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/VirtualThread;->start(Ljdk/internal/vm/ThreadContainer;)V

    .line 610
    return-void
.end method

.method blacklist start(Ljdk/internal/vm/ThreadContainer;)V
    .registers 5
    .param p1, "container"    # Ljdk/internal/vm/ThreadContainer;

    .line 577
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Ljava/lang/VirtualThread;->compareAndSetState(II)Z

    move-result v0

    if-eqz v0, :cond_23

    .line 582
    nop

    .line 583
    invoke-virtual {p0, p1}, Ljava/lang/Thread;->setThreadContainer(Ljdk/internal/vm/ThreadContainer;)V

    .line 586
    const/4 v0, 0x0

    .line 587
    .local v0, "addedToContainer":Z
    const/4 v1, 0x0

    .line 589
    .local v1, "started":Z
    :try_start_e
    invoke-virtual {p1, p0}, Ljdk/internal/vm/ThreadContainer;->onStart(Ljava/lang/Thread;)V

    .line 590
    const/4 v0, 0x1

    .line 598
    invoke-direct {p0}, Ljava/lang/VirtualThread;->submitRunContinuation()V
    :try_end_15
    .catchall {:try_start_e .. :try_end_15} :catchall_1c

    .line 599
    const/4 v1, 0x1

    .line 601
    if-nez v1, :cond_1b

    .line 602
    invoke-direct {p0, v0}, Ljava/lang/VirtualThread;->afterDone(Z)V

    .line 605
    :cond_1b
    return-void

    .line 601
    :catchall_1c
    move-exception v2

    if-nez v1, :cond_22

    .line 602
    invoke-direct {p0, v0}, Ljava/lang/VirtualThread;->afterDone(Z)V

    .line 604
    :cond_22
    throw v2

    .line 578
    .end local v0    # "addedToContainer":Z
    .end local v1    # "started":Z
    :cond_23
    new-instance v0, Ljava/lang/IllegalThreadStateException;

    const-string v1, "Already started"

    invoke-direct {v0, v1}, Ljava/lang/IllegalThreadStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method blacklist threadState()Ljava/lang/Thread$State;
    .registers 5

    .line 933
    invoke-direct {p0}, Ljava/lang/VirtualThread;->state()I

    move-result v0

    .line 934
    .local v0, "s":I
    and-int/lit16 v1, v0, -0x101

    sparse-switch v1, :sswitch_data_46

    .line 972
    new-instance v1, Ljava/lang/InternalError;

    invoke-direct {v1}, Ljava/lang/InternalError;-><init>()V

    throw v1

    .line 970
    :sswitch_f
    sget-object v1, Ljava/lang/Thread$State;->TERMINATED:Ljava/lang/Thread$State;

    return-object v1

    .line 947
    :sswitch_12
    sget-object v1, Ljava/lang/Thread$State;->RUNNABLE:Ljava/lang/Thread$State;

    return-object v1

    .line 968
    :sswitch_15
    sget-object v1, Ljava/lang/Thread$State;->TIMED_WAITING:Ljava/lang/Thread$State;

    return-object v1

    .line 965
    :sswitch_18
    sget-object v1, Ljava/lang/Thread$State;->WAITING:Ljava/lang/Thread$State;

    return-object v1

    .line 962
    :sswitch_1b
    sget-object v1, Ljava/lang/Thread$State;->RUNNABLE:Ljava/lang/Thread$State;

    return-object v1

    .line 950
    :sswitch_1e
    invoke-direct {p0}, Ljava/lang/VirtualThread;->carrierThreadAccessLock()Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 951
    :try_start_23
    iget-object v2, p0, Ljava/lang/VirtualThread;->carrierThread:Ljava/lang/Thread;

    .line 952
    .local v2, "carrierThread":Ljava/lang/Thread;
    if-eqz v2, :cond_2f

    .line 953
    invoke-virtual {v2}, Ljava/lang/Thread;->threadState()Ljava/lang/Thread$State;

    move-result-object v3

    monitor-exit v1

    return-object v3

    .line 955
    .end local v2    # "carrierThread":Ljava/lang/Thread;
    :catchall_2d
    move-exception v2

    goto :goto_34

    .line 952
    .restart local v2    # "carrierThread":Ljava/lang/Thread;
    :cond_2f
    nop

    .line 955
    .end local v2    # "carrierThread":Ljava/lang/Thread;
    monitor-exit v1
    :try_end_31
    .catchall {:try_start_23 .. :try_end_31} :catchall_2d

    .line 957
    sget-object v1, Ljava/lang/Thread$State;->RUNNABLE:Ljava/lang/Thread$State;

    return-object v1

    .line 955
    :goto_34
    :try_start_34
    monitor-exit v1
    :try_end_35
    .catchall {:try_start_34 .. :try_end_35} :catchall_2d

    throw v2

    .line 939
    :sswitch_36
    invoke-virtual {p0}, Ljava/lang/Thread;->threadContainer()Ljdk/internal/vm/ThreadContainer;

    move-result-object v1

    if-nez v1, :cond_3f

    .line 940
    sget-object v1, Ljava/lang/Thread$State;->NEW:Ljava/lang/Thread$State;

    return-object v1

    .line 942
    :cond_3f
    sget-object v1, Ljava/lang/Thread$State;->RUNNABLE:Ljava/lang/Thread$State;

    return-object v1

    .line 936
    :sswitch_42
    sget-object v1, Ljava/lang/Thread$State;->NEW:Ljava/lang/Thread$State;

    return-object v1

    nop

    :sswitch_data_46
    .sparse-switch
        0x0 -> :sswitch_42
        0x1 -> :sswitch_36
        0x2 -> :sswitch_1e
        0x3 -> :sswitch_1b
        0x4 -> :sswitch_18
        0x5 -> :sswitch_18
        0x6 -> :sswitch_1b
        0x7 -> :sswitch_15
        0x8 -> :sswitch_15
        0x9 -> :sswitch_12
        0xa -> :sswitch_1b
        0xb -> :sswitch_12
        0x63 -> :sswitch_f
    .end sparse-switch
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 7

    .line 1061
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "VirtualThread[#"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1062
    .local v0, "sb":Ljava/lang/StringBuilder;
    invoke-virtual {p0}, Ljava/lang/Thread;->threadId()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 1063
    invoke-virtual {p0}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v1

    .line 1064
    .local v1, "name":Ljava/lang/String;
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_20

    .line 1065
    const-string v2, ","

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1066
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1068
    :cond_20
    const-string v2, "]/"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1069
    iget-object v2, p0, Ljava/lang/VirtualThread;->carrierThread:Ljava/lang/Thread;

    .line 1070
    .local v2, "carrier":Ljava/lang/Thread;
    if-eqz v2, :cond_57

    .line 1072
    invoke-direct {p0}, Ljava/lang/VirtualThread;->carrierThreadAccessLock()Ljava/lang/Object;

    move-result-object v3

    monitor-enter v3

    .line 1073
    :try_start_2e
    iget-object v4, p0, Ljava/lang/VirtualThread;->carrierThread:Ljava/lang/Thread;

    move-object v2, v4

    .line 1074
    if-eqz v2, :cond_53

    .line 1075
    invoke-virtual {v2}, Ljava/lang/Thread;->threadState()Ljava/lang/Thread$State;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Enum;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1076
    .local v4, "stateAsString":Ljava/lang/String;
    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1077
    const/16 v5, 0x40

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1078
    invoke-virtual {v2}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_53

    .line 1080
    .end local v4    # "stateAsString":Ljava/lang/String;
    :catchall_51
    move-exception v4

    goto :goto_55

    :cond_53
    :goto_53
    monitor-exit v3

    goto :goto_57

    :goto_55
    monitor-exit v3
    :try_end_56
    .catchall {:try_start_2e .. :try_end_56} :catchall_51

    throw v4

    .line 1083
    :cond_57
    :goto_57
    if-nez v2, :cond_6a

    .line 1084
    invoke-virtual {p0}, Ljava/lang/VirtualThread;->threadState()Ljava/lang/Thread$State;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Enum;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1085
    .local v3, "stateAsString":Ljava/lang/String;
    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1087
    .end local v3    # "stateAsString":Ljava/lang/String;
    :cond_6a
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    return-object v3
.end method

.method blacklist tryYield()V
    .registers 4

    .line 806
    nop

    .line 807
    const/16 v0, 0xa

    invoke-direct {p0, v0}, Ljava/lang/VirtualThread;->setState(I)V

    .line 808
    const/4 v0, 0x0

    .line 810
    .local v0, "yielded":Z
    const/4 v1, 0x2

    :try_start_8
    invoke-direct {p0}, Ljava/lang/VirtualThread;->yieldContinuation()Z

    move-result v2
    :try_end_c
    .catchall {:try_start_8 .. :try_end_c} :catchall_14

    .line 812
    .end local v0    # "yielded":Z
    .local v2, "yielded":Z
    nop

    .line 813
    if-nez v2, :cond_13

    .line 814
    nop

    .line 815
    invoke-direct {p0, v1}, Ljava/lang/VirtualThread;->setState(I)V

    .line 818
    :cond_13
    return-void

    .line 812
    .end local v2    # "yielded":Z
    .restart local v0    # "yielded":Z
    :catchall_14
    move-exception v2

    .line 813
    if-nez v0, :cond_1b

    .line 814
    nop

    .line 815
    invoke-direct {p0, v1}, Ljava/lang/VirtualThread;->setState(I)V

    .line 817
    :cond_1b
    throw v2
.end method

.method blacklist unpark()V
    .registers 9
    .annotation runtime Ljdk/internal/vm/annotation/ChangesCurrentThread;
    .end annotation

    .line 775
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    .line 776
    .local v0, "currentThread":Ljava/lang/Thread;
    const/4 v1, 0x1

    invoke-direct {p0, v1}, Ljava/lang/VirtualThread;->getAndSetParkPermit(Z)Z

    move-result v2

    if-nez v2, :cond_62

    if-eq v0, p0, :cond_62

    .line 777
    invoke-direct {p0}, Ljava/lang/VirtualThread;->state()I

    move-result v2

    .line 778
    .local v2, "s":I
    const/4 v3, 0x4

    if-eq v2, v3, :cond_17

    const/4 v3, 0x7

    if-ne v2, v3, :cond_18

    :cond_17
    goto :goto_19

    :cond_18
    const/4 v1, 0x0

    .line 779
    .local v1, "parked":Z
    :goto_19
    if-eqz v1, :cond_3d

    const/16 v3, 0x9

    invoke-direct {p0, v2, v3}, Ljava/lang/VirtualThread;->compareAndSetState(II)Z

    move-result v3

    if-eqz v3, :cond_3d

    .line 780
    instance-of v3, v0, Ljava/lang/VirtualThread;

    if-eqz v3, :cond_39

    move-object v3, v0

    check-cast v3, Ljava/lang/VirtualThread;

    .line 781
    .local v3, "vthread":Ljava/lang/VirtualThread;
    invoke-direct {v3}, Ljava/lang/VirtualThread;->switchToCarrierThread()V

    .line 783
    :try_start_2d
    invoke-direct {p0}, Ljava/lang/VirtualThread;->submitRunContinuation()V
    :try_end_30
    .catchall {:try_start_2d .. :try_end_30} :catchall_34

    .line 785
    invoke-direct {p0, v3}, Ljava/lang/VirtualThread;->switchToVirtualThread(Ljava/lang/VirtualThread;)V

    .line 786
    goto :goto_62

    .line 785
    :catchall_34
    move-exception v4

    invoke-direct {p0, v3}, Ljava/lang/VirtualThread;->switchToVirtualThread(Ljava/lang/VirtualThread;)V

    .line 786
    throw v4

    .line 788
    .end local v3    # "vthread":Ljava/lang/VirtualThread;
    :cond_39
    invoke-direct {p0}, Ljava/lang/VirtualThread;->submitRunContinuation()V

    goto :goto_62

    .line 790
    :cond_3d
    const/16 v3, 0x8

    const/4 v4, 0x5

    if-eq v2, v4, :cond_44

    if-ne v2, v3, :cond_62

    .line 792
    :cond_44
    invoke-direct {p0}, Ljava/lang/VirtualThread;->carrierThreadAccessLock()Ljava/lang/Object;

    move-result-object v5

    monitor-enter v5

    .line 793
    :try_start_49
    iget-object v6, p0, Ljava/lang/VirtualThread;->carrierThread:Ljava/lang/Thread;

    .line 794
    .local v6, "carrier":Ljava/lang/Thread;
    if-eqz v6, :cond_5e

    invoke-direct {p0}, Ljava/lang/VirtualThread;->state()I

    move-result v7

    move v2, v7

    if-eq v7, v4, :cond_56

    if-ne v2, v3, :cond_5e

    .line 795
    :cond_56
    sget-object v3, Ljava/lang/VirtualThread;->U:Ljdk/internal/misc/Unsafe;

    invoke-virtual {v3, v6}, Ljdk/internal/misc/Unsafe;->unpark(Ljava/lang/Object;)V

    goto :goto_5e

    .line 797
    .end local v6    # "carrier":Ljava/lang/Thread;
    :catchall_5c
    move-exception v3

    goto :goto_60

    :cond_5e
    :goto_5e
    monitor-exit v5

    goto :goto_62

    :goto_60
    monitor-exit v5
    :try_end_61
    .catchall {:try_start_49 .. :try_end_61} :catchall_5c

    throw v3

    .line 800
    .end local v1    # "parked":Z
    .end local v2    # "s":I
    :cond_62
    :goto_62
    return-void
.end method
