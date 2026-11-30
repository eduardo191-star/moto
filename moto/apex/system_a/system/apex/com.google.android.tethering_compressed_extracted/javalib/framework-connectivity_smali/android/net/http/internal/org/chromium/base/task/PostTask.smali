.class public Landroid/net/http/internal/org/chromium/base/task/PostTask;
.super Ljava/lang/Object;
.source "PostTask.java"


# annotations
.annotation runtime Landroid/net/http/internal/org/jni_zero/JNINamespace;
    value = "base"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/base/task/PostTask$DelayedExecutorForTesting;,
        Landroid/net/http/internal/org/chromium/base/task/PostTask$TaskOriginRunnable;
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z = false

.field static final blacklist ENABLE_TASK_ORIGINS:Z

.field private static final blacklist TAG:Ljava/lang/String; = "PostTask"

.field private static volatile blacklist sDisablePreNativeUiTasks:Z

.field private static volatile blacklist sNativeInitialized:Z

.field private static final blacklist sPreNativeTaskRunnerLock:Ljava/lang/Object;

.field private static blacklist sPreNativeTaskRunners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile blacklist sPrenativeThreadPoolDelayedExecutorForTesting:Landroid/net/http/internal/org/chromium/base/task/PostTask$DelayedExecutorForTesting;

.field private static blacklist sPrenativeThreadPoolExecutor:Landroid/net/http/internal/org/chromium/base/task/ChromeThreadPoolExecutor;

.field private static volatile blacklist sPrenativeThreadPoolExecutorForTesting:Ljava/util/concurrent/Executor;

.field private static final blacklist sTaskOrigin:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Landroid/net/http/internal/org/chromium/base/task/TaskOriginException;",
            ">;"
        }
    .end annotation
.end field

.field static blacklist sTestIterationForTesting:I

.field private static final blacklist sTraitsToRunnerMap:[Landroid/net/http/internal/org/chromium/base/task/TaskRunner;


# direct methods
.method static bridge synthetic blacklist -$$Nest$sfgetsTaskOrigin()Ljava/lang/ThreadLocal;
    .registers 1

    sget-object v0, Landroid/net/http/internal/org/chromium/base/task/PostTask;->sTaskOrigin:Ljava/lang/ThreadLocal;

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 35
    nop

    .line 39
    sget-boolean v0, Landroid/net/http/internal/org/chromium/build/BuildConfig;->ENABLE_ASSERTS:Z

    sput-boolean v0, Landroid/net/http/internal/org/chromium/base/task/PostTask;->ENABLE_TASK_ORIGINS:Z

    .line 40
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Landroid/net/http/internal/org/chromium/base/task/PostTask;->sPreNativeTaskRunnerLock:Ljava/lang/Object;

    .line 43
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Landroid/net/http/internal/org/chromium/base/task/PostTask;->sPreNativeTaskRunners:Ljava/util/List;

    .line 50
    new-instance v0, Landroid/net/http/internal/org/chromium/base/task/ChromeThreadPoolExecutor;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/base/task/ChromeThreadPoolExecutor;-><init>()V

    sput-object v0, Landroid/net/http/internal/org/chromium/base/task/PostTask;->sPrenativeThreadPoolExecutor:Landroid/net/http/internal/org/chromium/base/task/ChromeThreadPoolExecutor;

    .line 56
    sget-boolean v0, Landroid/net/http/internal/org/chromium/base/task/PostTask;->ENABLE_TASK_ORIGINS:Z

    if-eqz v0, :cond_24

    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    goto :goto_25

    :cond_24
    const/4 v0, 0x0

    :goto_25
    sput-object v0, Landroid/net/http/internal/org/chromium/base/task/PostTask;->sTaskOrigin:Ljava/lang/ThreadLocal;

    .line 57
    const/16 v0, 0xa

    new-array v0, v0, [Landroid/net/http/internal/org/chromium/base/task/TaskRunner;

    sput-object v0, Landroid/net/http/internal/org/chromium/base/task/PostTask;->sTraitsToRunnerMap:[Landroid/net/http/internal/org/chromium/base/task/TaskRunner;

    .line 61
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/task/PostTask;->resetTaskRunner()V

    .line 62
    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist canRunTaskImmediately(I)Z
    .registers 2
    .param p0, "taskTraits"    # I

    .line 186
    invoke-static {p0}, Landroid/net/http/internal/org/chromium/base/task/PostTask;->isUiTaskTraits(I)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 187
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->runningOnUiThread()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 188
    invoke-static {p0}, Landroid/net/http/internal/org/chromium/base/task/PostTask;->canRunUiTaskBeforeNativeInit(I)Z

    move-result v0

    if-eqz v0, :cond_14

    const/4 v0, 0x1

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    .line 186
    :goto_15
    return v0
.end method

.method static blacklist canRunUiTaskBeforeNativeInit(I)Z
    .registers 2
    .param p0, "taskTraits"    # I

    .line 420
    const/16 v0, 0x9

    if-eq p0, v0, :cond_b

    sget-boolean v0, Landroid/net/http/internal/org/chromium/base/task/PostTask;->sDisablePreNativeUiTasks:Z

    if-nez v0, :cond_9

    goto :goto_b

    :cond_9
    const/4 v0, 0x0

    goto :goto_c

    :cond_b
    :goto_b
    const/4 v0, 0x1

    :goto_c
    return v0
.end method

.method public static blacklist createSequencedTaskRunner(I)Landroid/net/http/internal/org/chromium/base/task/SequencedTaskRunner;
    .registers 2
    .param p0, "taskTraits"    # I

    .line 107
    invoke-static {p0}, Landroid/net/http/internal/org/chromium/base/task/PostTask;->isUiTaskTraits(I)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 108
    sget-object v0, Landroid/net/http/internal/org/chromium/base/task/PostTask;->sTraitsToRunnerMap:[Landroid/net/http/internal/org/chromium/base/task/TaskRunner;

    aget-object v0, v0, p0

    check-cast v0, Landroid/net/http/internal/org/chromium/base/task/SequencedTaskRunner;

    return-object v0

    .line 110
    :cond_d
    new-instance v0, Landroid/net/http/internal/org/chromium/base/task/SequencedTaskRunnerImpl;

    invoke-direct {v0, p0}, Landroid/net/http/internal/org/chromium/base/task/SequencedTaskRunnerImpl;-><init>(I)V

    return-object v0
.end method

.method public static blacklist disablePreNativeUiTasks(Z)V
    .registers 1
    .param p0, "disable"    # Z

    .line 416
    sput-boolean p0, Landroid/net/http/internal/org/chromium/base/task/PostTask;->sDisablePreNativeUiTasks:Z

    .line 417
    return-void
.end method

.method public static blacklist flushJobsAndResetForTesting()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 381
    sget-object v0, Landroid/net/http/internal/org/chromium/base/task/PostTask;->sPrenativeThreadPoolExecutor:Landroid/net/http/internal/org/chromium/base/task/ChromeThreadPoolExecutor;

    .line 383
    .local v0, "executor":Landroid/net/http/internal/org/chromium/base/task/ChromeThreadPoolExecutor;
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/task/ChromeThreadPoolExecutor;->getQueue()Ljava/util/concurrent/BlockingQueue;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/concurrent/BlockingQueue;->size()I

    move-result v1

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/task/ChromeThreadPoolExecutor;->getActiveCount()I

    move-result v2

    add-int/2addr v1, v2

    .line 384
    .local v1, "taskCount":I
    if-lez v1, :cond_22

    .line 385
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/task/ChromeThreadPoolExecutor;->shutdownNow()Ljava/util/List;

    .line 386
    const-wide/16 v2, 0x1

    sget-object v4, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v2, v3, v4}, Landroid/net/http/internal/org/chromium/base/task/ChromeThreadPoolExecutor;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z

    .line 387
    new-instance v2, Landroid/net/http/internal/org/chromium/base/task/ChromeThreadPoolExecutor;

    invoke-direct {v2}, Landroid/net/http/internal/org/chromium/base/task/ChromeThreadPoolExecutor;-><init>()V

    sput-object v2, Landroid/net/http/internal/org/chromium/base/task/PostTask;->sPrenativeThreadPoolExecutor:Landroid/net/http/internal/org/chromium/base/task/ChromeThreadPoolExecutor;

    .line 389
    :cond_22
    sget-object v2, Landroid/net/http/internal/org/chromium/base/task/PostTask;->sPreNativeTaskRunnerLock:Ljava/lang/Object;

    monitor-enter v2

    .line 392
    :try_start_25
    sget-object v3, Landroid/net/http/internal/org/chromium/base/task/PostTask;->sPreNativeTaskRunners:Ljava/util/List;

    if-eqz v3, :cond_41

    .line 393
    sget-object v3, Landroid/net/http/internal/org/chromium/base/task/PostTask;->sPreNativeTaskRunners:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_2f
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_41

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;

    .line 398
    .local v4, "taskRunner":Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;
    invoke-virtual {v4}, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->clearTaskQueueForTesting()I

    move-result v5

    add-int/2addr v1, v5

    .line 399
    .end local v4    # "taskRunner":Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;
    goto :goto_2f

    .line 401
    :cond_41
    sget v3, Landroid/net/http/internal/org/chromium/base/task/PostTask;->sTestIterationForTesting:I

    add-int/lit8 v3, v3, 0x1

    sput v3, Landroid/net/http/internal/org/chromium/base/task/PostTask;->sTestIterationForTesting:I

    .line 402
    monitor-exit v2
    :try_end_48
    .catchall {:try_start_25 .. :try_end_48} :catchall_5b

    .line 403
    const/4 v2, 0x0

    sput-object v2, Landroid/net/http/internal/org/chromium/base/task/PostTask;->sPrenativeThreadPoolExecutorForTesting:Ljava/util/concurrent/Executor;

    .line 404
    sput-object v2, Landroid/net/http/internal/org/chromium/base/task/PostTask;->sPrenativeThreadPoolDelayedExecutorForTesting:Landroid/net/http/internal/org/chromium/base/task/PostTask$DelayedExecutorForTesting;

    .line 405
    if-lez v1, :cond_5a

    .line 406
    const-string v2, "PostTask"

    const-string v3, "%d background task(s) existed after test finished."

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v2, v3, v4}, Landroid/net/http/internal/org/chromium/base/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 408
    :cond_5a
    return-void

    .line 402
    :catchall_5b
    move-exception v3

    :try_start_5c
    monitor-exit v2
    :try_end_5d
    .catchall {:try_start_5c .. :try_end_5d} :catchall_5b

    throw v3
.end method

.method public static blacklist getBackgroundBestEffortExecutor()Landroid/net/http/internal/org/chromium/base/task/TaskRunner;
    .registers 2

    .line 455
    sget-object v0, Landroid/net/http/internal/org/chromium/base/task/PostTask;->sTraitsToRunnerMap:[Landroid/net/http/internal/org/chromium/base/task/TaskRunner;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    return-object v0
.end method

.method public static blacklist getBackgroundBestEffortMayBlockExecutor()Landroid/net/http/internal/org/chromium/base/task/TaskRunner;
    .registers 2

    .line 459
    sget-object v0, Landroid/net/http/internal/org/chromium/base/task/PostTask;->sTraitsToRunnerMap:[Landroid/net/http/internal/org/chromium/base/task/TaskRunner;

    const/4 v1, 0x1

    aget-object v0, v0, v1

    return-object v0
.end method

.method public static blacklist getBackgroundUserBlockingExecutor()Landroid/net/http/internal/org/chromium/base/task/TaskRunner;
    .registers 2

    .line 467
    sget-object v0, Landroid/net/http/internal/org/chromium/base/task/PostTask;->sTraitsToRunnerMap:[Landroid/net/http/internal/org/chromium/base/task/TaskRunner;

    const/4 v1, 0x4

    aget-object v0, v0, v1

    return-object v0
.end method

.method public static blacklist getBackgroundUserBlockingMayBlockExecutor()Landroid/net/http/internal/org/chromium/base/task/TaskRunner;
    .registers 2

    .line 471
    sget-object v0, Landroid/net/http/internal/org/chromium/base/task/PostTask;->sTraitsToRunnerMap:[Landroid/net/http/internal/org/chromium/base/task/TaskRunner;

    const/4 v1, 0x5

    aget-object v0, v0, v1

    return-object v0
.end method

.method public static blacklist getBackgroundUserVisibleExecutor()Landroid/net/http/internal/org/chromium/base/task/TaskRunner;
    .registers 2

    .line 463
    sget-object v0, Landroid/net/http/internal/org/chromium/base/task/PostTask;->sTraitsToRunnerMap:[Landroid/net/http/internal/org/chromium/base/task/TaskRunner;

    const/4 v1, 0x2

    aget-object v0, v0, v1

    return-object v0
.end method

.method static blacklist getPrenativeThreadPoolDelayedExecutor()Landroid/net/http/internal/org/chromium/base/task/PostTask$DelayedExecutorForTesting;
    .registers 1

    .line 298
    sget-object v0, Landroid/net/http/internal/org/chromium/base/task/PostTask;->sPrenativeThreadPoolDelayedExecutorForTesting:Landroid/net/http/internal/org/chromium/base/task/PostTask$DelayedExecutorForTesting;

    if-eqz v0, :cond_7

    .line 299
    sget-object v0, Landroid/net/http/internal/org/chromium/base/task/PostTask;->sPrenativeThreadPoolDelayedExecutorForTesting:Landroid/net/http/internal/org/chromium/base/task/PostTask$DelayedExecutorForTesting;

    return-object v0

    .line 301
    :cond_7
    const/4 v0, 0x0

    return-object v0
.end method

.method static blacklist getPrenativeThreadPoolExecutor()Ljava/util/concurrent/Executor;
    .registers 1

    .line 274
    sget-object v0, Landroid/net/http/internal/org/chromium/base/task/PostTask;->sPrenativeThreadPoolExecutorForTesting:Ljava/util/concurrent/Executor;

    if-eqz v0, :cond_7

    .line 275
    sget-object v0, Landroid/net/http/internal/org/chromium/base/task/PostTask;->sPrenativeThreadPoolExecutorForTesting:Ljava/util/concurrent/Executor;

    return-object v0

    .line 277
    :cond_7
    sget-object v0, Landroid/net/http/internal/org/chromium/base/task/PostTask;->sPrenativeThreadPoolExecutor:Landroid/net/http/internal/org/chromium/base/task/ChromeThreadPoolExecutor;

    return-object v0
.end method

.method public static blacklist getTaskOrigin()Ljava/lang/Exception;
    .registers 1

    .line 305
    sget-boolean v0, Landroid/net/http/internal/org/chromium/base/task/PostTask;->ENABLE_TASK_ORIGINS:Z

    if-eqz v0, :cond_12

    .line 306
    sget-object v0, Landroid/net/http/internal/org/chromium/base/task/PostTask;->sTaskOrigin:Ljava/lang/ThreadLocal;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/build/NullUtil;->assumeNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 307
    sget-object v0, Landroid/net/http/internal/org/chromium/base/task/PostTask;->sTaskOrigin:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Exception;

    return-object v0

    .line 309
    :cond_12
    const/4 v0, 0x0

    return-object v0
.end method

.method public static blacklist getTaskRunner(I)Landroid/net/http/internal/org/chromium/base/task/TaskRunner;
    .registers 2
    .param p0, "taskTraits"    # I

    .line 439
    sget-object v0, Landroid/net/http/internal/org/chromium/base/task/PostTask;->sTraitsToRunnerMap:[Landroid/net/http/internal/org/chromium/base/task/TaskRunner;

    aget-object v0, v0, p0

    return-object v0
.end method

.method public static blacklist getUiBestEffortExecutor()Landroid/net/http/internal/org/chromium/base/task/TaskRunner;
    .registers 2

    .line 443
    sget-object v0, Landroid/net/http/internal/org/chromium/base/task/PostTask;->sTraitsToRunnerMap:[Landroid/net/http/internal/org/chromium/base/task/TaskRunner;

    const/4 v1, 0x6

    aget-object v0, v0, v1

    return-object v0
.end method

.method public static blacklist getUiUserBlockingExecutor()Landroid/net/http/internal/org/chromium/base/task/TaskRunner;
    .registers 2

    .line 451
    sget-object v0, Landroid/net/http/internal/org/chromium/base/task/PostTask;->sTraitsToRunnerMap:[Landroid/net/http/internal/org/chromium/base/task/TaskRunner;

    const/16 v1, 0x8

    aget-object v0, v0, v1

    return-object v0
.end method

.method public static blacklist getUiUserVisibleExecutor()Landroid/net/http/internal/org/chromium/base/task/TaskRunner;
    .registers 2

    .line 447
    sget-object v0, Landroid/net/http/internal/org/chromium/base/task/PostTask;->sTraitsToRunnerMap:[Landroid/net/http/internal/org/chromium/base/task/TaskRunner;

    const/4 v1, 0x7

    aget-object v0, v0, v1

    return-object v0
.end method

.method private static blacklist isUiTaskTraits(I)Z
    .registers 2
    .param p0, "taskTraits"    # I

    .line 96
    const/4 v0, 0x6

    if-lt p0, v0, :cond_5

    const/4 v0, 0x1

    goto :goto_6

    :cond_5
    const/4 v0, 0x0

    :goto_6
    return v0
.end method

.method static synthetic blacklist lambda$setPrenativeThreadPoolDelayedExecutorForTesting$1()V
    .registers 1

    .line 290
    const/4 v0, 0x0

    sput-object v0, Landroid/net/http/internal/org/chromium/base/task/PostTask;->sPrenativeThreadPoolDelayedExecutorForTesting:Landroid/net/http/internal/org/chromium/base/task/PostTask$DelayedExecutorForTesting;

    return-void
.end method

.method static synthetic blacklist lambda$setPrenativeThreadPoolExecutorForTesting$0()V
    .registers 1

    .line 267
    const/4 v0, 0x0

    sput-object v0, Landroid/net/http/internal/org/chromium/base/task/PostTask;->sPrenativeThreadPoolExecutorForTesting:Ljava/util/concurrent/Executor;

    return-void
.end method

.method public static blacklist maybeAddTaskOrigin(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Throwable;",
            ">(TT;)TT;"
        }
    .end annotation

    .line 317
    .local p0, "exception":Ljava/lang/Throwable;, "TT;"
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/task/PostTask;->getTaskOrigin()Ljava/lang/Exception;

    move-result-object v0

    .line 318
    .local v0, "taskOrigin":Ljava/lang/Exception;
    if-eqz v0, :cond_17

    .line 319
    move-object v1, p0

    .line 320
    .local v1, "t":Ljava/lang/Throwable;
    :goto_7
    invoke-virtual {v1}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v2

    if-eqz v2, :cond_12

    .line 321
    invoke-virtual {v1}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    .line 322
    goto :goto_7

    .line 326
    :cond_12
    :try_start_12
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_15} :catch_16

    .line 330
    goto :goto_17

    .line 327
    :catch_16
    move-exception v2

    .line 332
    .end local v1    # "t":Ljava/lang/Throwable;
    :cond_17
    :goto_17
    return-object p0
.end method

.method private static blacklist onNativeSchedulerReady()V
    .registers 3

    .line 366
    sget-boolean v0, Landroid/net/http/internal/org/chromium/base/task/PostTask;->sNativeInitialized:Z

    if-eqz v0, :cond_5

    return-void

    .line 367
    :cond_5
    const/4 v0, 0x1

    sput-boolean v0, Landroid/net/http/internal/org/chromium/base/task/PostTask;->sNativeInitialized:Z

    .line 369
    sget-object v0, Landroid/net/http/internal/org/chromium/base/task/PostTask;->sPreNativeTaskRunnerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 370
    nop

    .line 371
    :try_start_c
    sget-object v1, Landroid/net/http/internal/org/chromium/base/task/PostTask;->sPreNativeTaskRunners:Ljava/util/List;

    .line 372
    .local v1, "preNativeTaskRunners":Ljava/util/List;, "Ljava/util/List<Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;>;"
    const/4 v2, 0x0

    sput-object v2, Landroid/net/http/internal/org/chromium/base/task/PostTask;->sPreNativeTaskRunners:Ljava/util/List;

    .line 373
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_c .. :try_end_12} :catchall_29

    .line 374
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_16
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_26

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;

    .line 375
    .local v2, "taskRunner":Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;
    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->initNativeTaskRunner()V

    .line 376
    .end local v2    # "taskRunner":Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;
    goto :goto_16

    .line 377
    :cond_26
    return-void

    .line 373
    .end local v1    # "preNativeTaskRunners":Ljava/util/List;, "Ljava/util/List<Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;>;"
    :goto_27
    :try_start_27
    monitor-exit v0
    :try_end_28
    .catchall {:try_start_27 .. :try_end_28} :catchall_29

    throw v1

    :catchall_29
    move-exception v1

    goto :goto_27
.end method

.method static blacklist populateTaskOrigin(Landroid/net/http/internal/org/chromium/base/task/TaskOriginException;Ljava/lang/Runnable;)Ljava/lang/Runnable;
    .registers 3
    .param p0, "taskOrigin"    # Landroid/net/http/internal/org/chromium/base/task/TaskOriginException;
    .param p1, "origTask"    # Ljava/lang/Runnable;

    .line 341
    instance-of v0, p1, Landroid/net/http/internal/org/chromium/base/task/PostTask$TaskOriginRunnable;

    if-eqz v0, :cond_5

    .line 342
    return-object p1

    .line 344
    :cond_5
    new-instance v0, Landroid/net/http/internal/org/chromium/base/task/PostTask$TaskOriginRunnable;

    invoke-direct {v0, p0, p1}, Landroid/net/http/internal/org/chromium/base/task/PostTask$TaskOriginRunnable;-><init>(Landroid/net/http/internal/org/chromium/base/task/TaskOriginException;Ljava/lang/Runnable;)V

    return-object v0
.end method

.method public static blacklist postDelayedTask(ILjava/lang/Runnable;J)V
    .registers 5
    .param p0, "taskTraits"    # I
    .param p1, "task"    # Ljava/lang/Runnable;
    .param p2, "delay"    # J

    .line 138
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, p3, v0}, Landroid/net/http/internal/org/chromium/base/task/PostTask;->postDelayedTask(ILjava/lang/Runnable;JLandroid/net/http/internal/org/chromium/base/task/Location;)V

    .line 139
    return-void
.end method

.method public static blacklist postDelayedTask(ILjava/lang/Runnable;JLandroid/net/http/internal/org/chromium/base/task/Location;)V
    .registers 6
    .param p0, "taskTraits"    # I
    .param p1, "task"    # Ljava/lang/Runnable;
    .param p2, "delay"    # J
    .param p4, "location"    # Landroid/net/http/internal/org/chromium/base/task/Location;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 150
    sget-object v0, Landroid/net/http/internal/org/chromium/base/task/PostTask;->sTraitsToRunnerMap:[Landroid/net/http/internal/org/chromium/base/task/TaskRunner;

    aget-object v0, v0, p0

    invoke-interface {v0, p1, p2, p3, p4}, Landroid/net/http/internal/org/chromium/base/task/TaskRunner;->postDelayedTask(Ljava/lang/Runnable;JLandroid/net/http/internal/org/chromium/base/task/Location;)V

    .line 151
    return-void
.end method

.method public static blacklist postTask(ILjava/lang/Runnable;)V
    .registers 4
    .param p0, "taskTraits"    # I
    .param p1, "task"    # Ljava/lang/Runnable;

    .line 118
    const-wide/16 v0, 0x0

    invoke-static {p0, p1, v0, v1}, Landroid/net/http/internal/org/chromium/base/task/PostTask;->postDelayedTask(ILjava/lang/Runnable;J)V

    .line 119
    return-void
.end method

.method public static blacklist postTask(ILjava/lang/Runnable;Landroid/net/http/internal/org/chromium/base/task/Location;)V
    .registers 5
    .param p0, "taskTraits"    # I
    .param p1, "task"    # Ljava/lang/Runnable;
    .param p2, "location"    # Landroid/net/http/internal/org/chromium/base/task/Location;

    .line 129
    const-wide/16 v0, 0x0

    invoke-static {p0, p1, v0, v1, p2}, Landroid/net/http/internal/org/chromium/base/task/PostTask;->postDelayedTask(ILjava/lang/Runnable;JLandroid/net/http/internal/org/chromium/base/task/Location;)V

    .line 130
    return-void
.end method

.method static blacklist registerPreNativeTaskRunner(Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;)Z
    .registers 3
    .param p0, "taskRunner"    # Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;

    .line 356
    sget-object v0, Landroid/net/http/internal/org/chromium/base/task/PostTask;->sPreNativeTaskRunnerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 357
    :try_start_3
    sget-object v1, Landroid/net/http/internal/org/chromium/base/task/PostTask;->sPreNativeTaskRunners:Ljava/util/List;

    if-nez v1, :cond_a

    monitor-exit v0

    const/4 v0, 0x0

    return v0

    .line 358
    :cond_a
    sget-object v1, Landroid/net/http/internal/org/chromium/base/task/PostTask;->sPreNativeTaskRunners:Ljava/util/List;

    invoke-interface {v1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 359
    monitor-exit v0

    const/4 v0, 0x1

    return v0

    .line 360
    :catchall_12
    move-exception v1

    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_12

    throw v1
.end method

.method private static blacklist resetTaskRunner()V
    .registers 3

    .line 430
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    const/4 v1, 0x5

    if-gt v0, v1, :cond_10

    .line 431
    sget-object v1, Landroid/net/http/internal/org/chromium/base/task/PostTask;->sTraitsToRunnerMap:[Landroid/net/http/internal/org/chromium/base/task/TaskRunner;

    new-instance v2, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;

    invoke-direct {v2, v0}, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;-><init>(I)V

    aput-object v2, v1, v0

    .line 430
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 433
    .end local v0    # "i":I
    :cond_10
    const/4 v0, 0x6

    .restart local v0    # "i":I
    :goto_11
    const/16 v1, 0x9

    if-gt v0, v1, :cond_21

    .line 434
    sget-object v1, Landroid/net/http/internal/org/chromium/base/task/PostTask;->sTraitsToRunnerMap:[Landroid/net/http/internal/org/chromium/base/task/TaskRunner;

    new-instance v2, Landroid/net/http/internal/org/chromium/base/task/UiThreadTaskRunnerImpl;

    invoke-direct {v2, v0}, Landroid/net/http/internal/org/chromium/base/task/UiThreadTaskRunnerImpl;-><init>(I)V

    aput-object v2, v1, v0

    .line 433
    add-int/lit8 v0, v0, 0x1

    goto :goto_11

    .line 436
    .end local v0    # "i":I
    :cond_21
    return-void
.end method

.method public static blacklist resetUiThreadForTesting()V
    .registers 0

    .line 425
    nop

    .line 426
    return-void
.end method

.method public static blacklist runOrPostTask(ILjava/lang/Runnable;)V
    .registers 3
    .param p0, "taskTraits"    # I
    .param p1, "task"    # Ljava/lang/Runnable;

    .line 163
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/net/http/internal/org/chromium/base/task/PostTask;->runOrPostTask(ILjava/lang/Runnable;Landroid/net/http/internal/org/chromium/base/task/Location;)V

    .line 164
    return-void
.end method

.method public static blacklist runOrPostTask(ILjava/lang/Runnable;Landroid/net/http/internal/org/chromium/base/task/Location;)V
    .registers 4
    .param p0, "taskTraits"    # I
    .param p1, "task"    # Ljava/lang/Runnable;
    .param p2, "location"    # Landroid/net/http/internal/org/chromium/base/task/Location;

    .line 174
    invoke-static {p0}, Landroid/net/http/internal/org/chromium/base/task/PostTask;->canRunTaskImmediately(I)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 175
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    goto :goto_d

    .line 177
    :cond_a
    invoke-static {p0, p1, p2}, Landroid/net/http/internal/org/chromium/base/task/PostTask;->postTask(ILjava/lang/Runnable;Landroid/net/http/internal/org/chromium/base/task/Location;)V

    .line 179
    :goto_d
    return-void
.end method

.method public static blacklist runSynchronously(ILjava/util/concurrent/Callable;)Ljava/lang/Object;
    .registers 3
    .param p0, "taskTraits"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(I",
            "Ljava/util/concurrent/Callable<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 204
    .local p1, "c":Ljava/util/concurrent/Callable;, "Ljava/util/concurrent/Callable<TT;>;"
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/net/http/internal/org/chromium/base/task/PostTask;->runSynchronously(ILjava/util/concurrent/Callable;Landroid/net/http/internal/org/chromium/base/task/Location;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist runSynchronously(ILjava/util/concurrent/Callable;Landroid/net/http/internal/org/chromium/base/task/Location;)Ljava/lang/Object;
    .registers 4
    .param p0, "taskTraits"    # I
    .param p2, "location"    # Landroid/net/http/internal/org/chromium/base/task/Location;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(I",
            "Ljava/util/concurrent/Callable<",
            "TT;>;",
            "Landroid/net/http/internal/org/chromium/base/task/Location;",
            ")TT;"
        }
    .end annotation

    .line 215
    .local p1, "c":Ljava/util/concurrent/Callable;, "Ljava/util/concurrent/Callable<TT;>;"
    new-instance v0, Ljava/util/concurrent/FutureTask;

    invoke-direct {v0, p1}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    invoke-static {p0, v0, p2}, Landroid/net/http/internal/org/chromium/base/task/PostTask;->runSynchronouslyInternal(ILjava/util/concurrent/FutureTask;Landroid/net/http/internal/org/chromium/base/task/Location;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist runSynchronously(ILjava/lang/Runnable;)V
    .registers 3
    .param p0, "taskTraits"    # I
    .param p1, "r"    # Ljava/lang/Runnable;

    .line 229
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/net/http/internal/org/chromium/base/task/PostTask;->runSynchronously(ILjava/lang/Runnable;Landroid/net/http/internal/org/chromium/base/task/Location;)V

    .line 230
    return-void
.end method

.method public static blacklist runSynchronously(ILjava/lang/Runnable;Landroid/net/http/internal/org/chromium/base/task/Location;)V
    .registers 5
    .param p0, "taskTraits"    # I
    .param p1, "r"    # Ljava/lang/Runnable;
    .param p2, "location"    # Landroid/net/http/internal/org/chromium/base/task/Location;

    .line 240
    new-instance v0, Ljava/util/concurrent/FutureTask;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/lang/Runnable;Ljava/lang/Object;)V

    invoke-static {p0, v0, p2}, Landroid/net/http/internal/org/chromium/base/task/PostTask;->runSynchronouslyInternal(ILjava/util/concurrent/FutureTask;Landroid/net/http/internal/org/chromium/base/task/Location;)Ljava/lang/Object;

    .line 241
    return-void
.end method

.method private static blacklist runSynchronouslyInternal(ILjava/util/concurrent/FutureTask;Landroid/net/http/internal/org/chromium/base/task/Location;)Ljava/lang/Object;
    .registers 7
    .param p0, "taskTraits"    # I
    .param p2, "location"    # Landroid/net/http/internal/org/chromium/base/task/Location;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(I",
            "Ljava/util/concurrent/FutureTask<",
            "TT;>;",
            "Landroid/net/http/internal/org/chromium/base/task/Location;",
            ")TT;"
        }
    .end annotation

    .line 248
    .local p1, "task":Ljava/util/concurrent/FutureTask;, "Ljava/util/concurrent/FutureTask<TT;>;"
    sget-boolean v0, Landroid/net/http/internal/org/chromium/base/task/PostTask;->ENABLE_TASK_ORIGINS:Z

    if-eqz v0, :cond_a

    const/4 v0, 0x0

    invoke-static {v0, p1}, Landroid/net/http/internal/org/chromium/base/task/PostTask;->populateTaskOrigin(Landroid/net/http/internal/org/chromium/base/task/TaskOriginException;Ljava/lang/Runnable;)Ljava/lang/Runnable;

    move-result-object v0

    goto :goto_b

    :cond_a
    move-object v0, p1

    .line 249
    .local v0, "r":Ljava/lang/Runnable;
    :goto_b
    invoke-static {p0, v0, p2}, Landroid/net/http/internal/org/chromium/base/task/PostTask;->runOrPostTask(ILjava/lang/Runnable;Landroid/net/http/internal/org/chromium/base/task/Location;)V

    .line 251
    :try_start_e
    invoke-virtual {p1}, Ljava/util/concurrent/FutureTask;->get()Ljava/lang/Object;

    move-result-object v1
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_12} :catch_13

    return-object v1

    .line 252
    :catch_13
    move-exception v1

    .line 256
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/RuntimeException;

    invoke-virtual {v1}, Ljava/lang/Exception;->getCause()Ljava/lang/Throwable;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v2
.end method

.method public static blacklist setPrenativeThreadPoolDelayedExecutorForTesting(Landroid/net/http/internal/org/chromium/base/task/PostTask$DelayedExecutorForTesting;)V
    .registers 2
    .param p0, "executor"    # Landroid/net/http/internal/org/chromium/base/task/PostTask$DelayedExecutorForTesting;

    .line 289
    sput-object p0, Landroid/net/http/internal/org/chromium/base/task/PostTask;->sPrenativeThreadPoolDelayedExecutorForTesting:Landroid/net/http/internal/org/chromium/base/task/PostTask$DelayedExecutorForTesting;

    .line 290
    new-instance v0, Landroid/net/http/internal/org/chromium/base/task/PostTask$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/base/task/PostTask$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/ResettersForTesting;->register(Ljava/lang/Runnable;)V

    .line 291
    return-void
.end method

.method public static blacklist setPrenativeThreadPoolExecutorForTesting(Ljava/util/concurrent/Executor;)V
    .registers 2
    .param p0, "executor"    # Ljava/util/concurrent/Executor;

    .line 266
    sput-object p0, Landroid/net/http/internal/org/chromium/base/task/PostTask;->sPrenativeThreadPoolExecutorForTesting:Ljava/util/concurrent/Executor;

    .line 267
    new-instance v0, Landroid/net/http/internal/org/chromium/base/task/PostTask$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/base/task/PostTask$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/ResettersForTesting;->register(Ljava/lang/Runnable;)V

    .line 268
    return-void
.end method
