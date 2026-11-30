.class public Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;
.super Ljava/lang/Object;
.source "TaskRunnerImpl.java"

# interfaces
.implements Landroid/net/http/internal/org/chromium/base/task/TaskRunner;


# annotations
.annotation runtime Landroid/net/http/internal/org/jni_zero/JNINamespace;
    value = "base"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl$TaskRunnerCleaner;,
        Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl$PreNativeTask;,
        Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl$Natives;
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z

.field private static final blacklist sCleaners:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl$TaskRunnerCleaner;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist sPendingTaskLock:Ljava/lang/Object;

.field private static final blacklist sPendingTaskMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private static blacklist sPendingTaskMapNextIndex:I

.field private static final blacklist sPendingTaskTable:[Ljava/lang/Runnable;

.field private static final blacklist sQueue:Ljava/lang/ref/ReferenceQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/ReferenceQueue<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private blacklist mDidOneTimeInitialization:Z

.field private volatile blacklist mNativeTaskRunnerAndroid:J

.field private blacklist mPreNativeDelayedTasks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl$PreNativeTask;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mPreNativeTaskLock:Ljava/lang/Object;

.field private blacklist mPreNativeTasks:Ljava/util/Queue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Queue<",
            "Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl$PreNativeTask;",
            ">;"
        }
    .end annotation
.end field

.field protected final blacklist mRunPreNativeTaskClosure:Ljava/lang/Runnable;

.field private final blacklist mTaskRunnerType:I

.field protected final blacklist mTaskTraits:I

.field private final blacklist mTraceEvent:Ljava/lang/String;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmNativeTaskRunnerAndroid(Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;)J
    .registers 3

    iget-wide v0, p0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->mNativeTaskRunnerAndroid:J

    return-wide v0
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetsQueue()Ljava/lang/ref/ReferenceQueue;
    .registers 1

    sget-object v0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->sQueue:Ljava/lang/ref/ReferenceQueue;

    return-object v0
.end method

.method static bridge synthetic blacklist -$$Nest$smqueueDelayedTaskToNative(JLjava/lang/Runnable;JLandroid/net/http/internal/org/chromium/base/task/Location;)V
    .registers 6

    invoke-static/range {p0 .. p5}, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->queueDelayedTaskToNative(JLjava/lang/Runnable;JLandroid/net/http/internal/org/chromium/base/task/Location;)V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 36
    nop

    .line 42
    new-instance v0, Ljava/lang/ref/ReferenceQueue;

    invoke-direct {v0}, Ljava/lang/ref/ReferenceQueue;-><init>()V

    sput-object v0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->sQueue:Ljava/lang/ref/ReferenceQueue;

    .line 47
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->sPendingTaskLock:Ljava/lang/Object;

    .line 50
    const/16 v0, 0x32

    new-array v0, v0, [Ljava/lang/Runnable;

    sput-object v0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->sPendingTaskTable:[Ljava/lang/Runnable;

    .line 53
    sget-object v0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->sPendingTaskTable:[Ljava/lang/Runnable;

    array-length v0, v0

    sput v0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->sPendingTaskMapNextIndex:I

    .line 56
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->sPendingTaskMap:Ljava/util/Map;

    .line 61
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->sCleaners:Ljava/util/Set;

    return-void
.end method

.method constructor blacklist <init>(I)V
    .registers 4
    .param p1, "traits"    # I

    .line 171
    const-string v0, "TaskRunnerImpl"

    const/4 v1, 0x0

    invoke-direct {p0, p1, v0, v1}, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;-><init>(ILjava/lang/String;I)V

    .line 172
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->destroyGarbageCollectedTaskRunners()V

    .line 173
    return-void
.end method

.method protected constructor blacklist <init>(ILjava/lang/String;I)V
    .registers 6
    .param p1, "traits"    # I
    .param p2, "traceCategory"    # Ljava/lang/String;
    .param p3, "taskRunnerType"    # I

    .line 182
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    new-instance v0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl$$ExternalSyntheticLambda0;-><init>(Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;)V

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->mRunPreNativeTaskClosure:Ljava/lang/Runnable;

    .line 73
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->mPreNativeTaskLock:Ljava/lang/Object;

    .line 183
    iput p1, p0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->mTaskTraits:I

    .line 184
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".PreNativeTask.run"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->mTraceEvent:Ljava/lang/String;

    .line 185
    iput p3, p0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->mTaskRunnerType:I

    .line 186
    return-void
.end method

.method private static blacklist dequeueTask(I)Ljava/lang/Runnable;
    .registers 5
    .param p0, "taskIndex"    # I

    .line 361
    sget-object v0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->sPendingTaskLock:Ljava/lang/Object;

    monitor-enter v0

    .line 363
    :try_start_3
    sget-object v1, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->sPendingTaskTable:[Ljava/lang/Runnable;

    array-length v1, v1

    if-ge p0, v1, :cond_12

    .line 364
    sget-object v1, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->sPendingTaskTable:[Ljava/lang/Runnable;

    aget-object v1, v1, p0

    .line 365
    .local v1, "task":Ljava/lang/Runnable;
    sget-object v2, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->sPendingTaskTable:[Ljava/lang/Runnable;

    const/4 v3, 0x0

    aput-object v3, v2, p0

    goto :goto_1e

    .line 367
    .end local v1    # "task":Ljava/lang/Runnable;
    :cond_12
    sget-object v1, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->sPendingTaskMap:Ljava/util/Map;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Runnable;

    .line 369
    .restart local v1    # "task":Ljava/lang/Runnable;
    :goto_1e
    nop

    .line 370
    monitor-exit v0

    return-object v1

    .line 371
    .end local v1    # "task":Ljava/lang/Runnable;
    :catchall_21
    move-exception v1

    monitor-exit v0
    :try_end_23
    .catchall {:try_start_3 .. :try_end_23} :catchall_21

    throw v1
.end method

.method private static blacklist destroyGarbageCollectedTaskRunners()V
    .registers 3

    .line 158
    nop

    :goto_1
    sget-object v0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->sQueue:Ljava/lang/ref/ReferenceQueue;

    invoke-virtual {v0}, Ljava/lang/ref/ReferenceQueue;->poll()Ljava/lang/ref/Reference;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl$TaskRunnerCleaner;

    .line 159
    .local v0, "cleaner":Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl$TaskRunnerCleaner;
    if-nez v0, :cond_c

    return-void

    .line 160
    :cond_c
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl$TaskRunnerCleaner;->destroy()V

    .line 161
    sget-object v1, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->sCleaners:Ljava/util/Set;

    monitor-enter v1

    .line 162
    :try_start_12
    sget-object v2, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->sCleaners:Ljava/util/Set;

    invoke-interface {v2, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 163
    monitor-exit v1

    .line 164
    .end local v0    # "cleaner":Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl$TaskRunnerCleaner;
    goto :goto_1

    .line 163
    .restart local v0    # "cleaner":Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl$TaskRunnerCleaner;
    :catchall_19
    move-exception v2

    monitor-exit v1
    :try_end_1b
    .catchall {:try_start_12 .. :try_end_1b} :catchall_19

    throw v2
.end method

.method private blacklist oneTimeInitialization()V
    .registers 2

    .line 225
    iget-boolean v0, p0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->mDidOneTimeInitialization:Z

    if-eqz v0, :cond_5

    return-void

    .line 226
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->mDidOneTimeInitialization:Z

    .line 227
    invoke-static {p0}, Landroid/net/http/internal/org/chromium/base/task/PostTask;->registerPreNativeTaskRunner(Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;)Z

    move-result v0

    if-nez v0, :cond_12

    .line 228
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->initNativeTaskRunner()V

    goto :goto_20

    .line 230
    :cond_12
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->mPreNativeTasks:Ljava/util/Queue;

    .line 231
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->mPreNativeDelayedTasks:Ljava/util/List;

    .line 233
    :goto_20
    return-void
.end method

.method private static blacklist queueDelayedTaskToNative(JLjava/lang/Runnable;JLandroid/net/http/internal/org/chromium/base/task/Location;)V
    .registers 16
    .param p0, "nativeTaskRunnerAndroid"    # J
    .param p2, "task"    # Ljava/lang/Runnable;
    .param p3, "delay"    # J
    .param p5, "location"    # Landroid/net/http/internal/org/chromium/base/task/Location;

    .line 320
    const-wide/16 v0, 0x0

    cmp-long v0, p3, v0

    if-nez v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    invoke-static {p2, v0}, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->queueTask(Ljava/lang/Runnable;Z)I

    move-result v6

    .line 321
    .local v6, "taskIndex":I
    if-eqz p5, :cond_1f

    .line 322
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImplJni;->get()Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl$Natives;

    move-result-object v1

    iget-object v7, p5, Landroid/net/http/internal/org/chromium/base/task/Location;->fileName:Ljava/lang/String;

    iget-object v8, p5, Landroid/net/http/internal/org/chromium/base/task/Location;->functionName:Ljava/lang/String;

    iget v9, p5, Landroid/net/http/internal/org/chromium/base/task/Location;->lineNumber:I

    .line 323
    move-wide v2, p0

    move-wide v4, p3

    .end local p0    # "nativeTaskRunnerAndroid":J
    .end local p3    # "delay":J
    .local v2, "nativeTaskRunnerAndroid":J
    .local v4, "delay":J
    invoke-interface/range {v1 .. v9}, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl$Natives;->postDelayedTaskWithLocation(JJILjava/lang/String;Ljava/lang/String;I)V

    goto :goto_28

    .line 331
    .end local v2    # "nativeTaskRunnerAndroid":J
    .end local v4    # "delay":J
    .restart local p0    # "nativeTaskRunnerAndroid":J
    .restart local p3    # "delay":J
    :cond_1f
    move-wide v2, p0

    move-wide v4, p3

    .end local p0    # "nativeTaskRunnerAndroid":J
    .end local p3    # "delay":J
    .restart local v2    # "nativeTaskRunnerAndroid":J
    .restart local v4    # "delay":J
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImplJni;->get()Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl$Natives;

    move-result-object v1

    invoke-interface/range {v1 .. v6}, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl$Natives;->postDelayedTask(JJI)V

    .line 333
    :goto_28
    return-void
.end method

.method private static blacklist queueTask(Ljava/lang/Runnable;Z)I
    .registers 6
    .param p0, "task"    # Ljava/lang/Runnable;
    .param p1, "useTable"    # Z

    .line 343
    sget-object v0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->sPendingTaskLock:Ljava/lang/Object;

    monitor-enter v0

    .line 344
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_4
    if-eqz p1, :cond_1a

    :try_start_6
    sget-object v2, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->sPendingTaskTable:[Ljava/lang/Runnable;

    array-length v2, v2

    if-ge v1, v2, :cond_1a

    .line 345
    sget-object v2, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->sPendingTaskTable:[Ljava/lang/Runnable;

    aget-object v2, v2, v1

    if-nez v2, :cond_17

    .line 346
    sget-object v2, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->sPendingTaskTable:[Ljava/lang/Runnable;

    aput-object p0, v2, v1

    .line 347
    monitor-exit v0

    return v1

    .line 344
    :cond_17
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 351
    .end local v1    # "i":I
    :cond_1a
    sget v1, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->sPendingTaskMapNextIndex:I

    add-int/lit8 v2, v1, 0x1

    sput v2, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->sPendingTaskMapNextIndex:I

    .line 353
    .local v1, "taskIndex":I
    nop

    .line 354
    sget-object v2, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->sPendingTaskMap:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 356
    monitor-exit v0

    return v1

    .line 357
    .end local v1    # "taskIndex":I
    :catchall_2c
    move-exception v1

    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_6 .. :try_end_2e} :catchall_2c

    throw v1
.end method

.method static blacklist runTask(I)V
    .registers 2
    .param p0, "taskIndex"    # I

    .line 338
    invoke-static {p0}, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->dequeueTask(I)Ljava/lang/Runnable;

    move-result-object v0

    .line 339
    .local v0, "task":Ljava/lang/Runnable;
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 340
    return-void
.end method


# virtual methods
.method blacklist clearTaskQueueForTesting()I
    .registers 6

    .line 85
    const/4 v0, 0x0

    .line 86
    .local v0, "taskCount":I
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->mPreNativeTaskLock:Ljava/lang/Object;

    monitor-enter v1

    .line 87
    :try_start_4
    iget-object v2, p0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->mPreNativeTasks:Ljava/util/Queue;

    if-eqz v2, :cond_24

    .line 88
    iget-object v2, p0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->mPreNativeDelayedTasks:Ljava/util/List;

    invoke-static {v2}, Landroid/net/http/internal/org/chromium/build/NullUtil;->assumeNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 89
    .local v2, "preNativeDelayedTasks":Ljava/util/List;, "Ljava/util/List<Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl$PreNativeTask;>;"
    iget-object v3, p0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->mPreNativeTasks:Ljava/util/Queue;

    invoke-interface {v3}, Ljava/util/Queue;->size()I

    move-result v3

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    add-int v0, v3, v4

    .line 90
    iget-object v3, p0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->mPreNativeTasks:Ljava/util/Queue;

    invoke-interface {v3}, Ljava/util/Queue;->clear()V

    .line 91
    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 93
    .end local v2    # "preNativeDelayedTasks":Ljava/util/List;, "Ljava/util/List<Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl$PreNativeTask;>;"
    :cond_24
    monitor-exit v1

    .line 94
    return v0

    .line 93
    :catchall_26
    move-exception v2

    monitor-exit v1
    :try_end_28
    .catchall {:try_start_4 .. :try_end_28} :catchall_26

    throw v2
.end method

.method public final whitelist test-api execute(Ljava/lang/Runnable;)V
    .registers 4
    .param p1, "task"    # Ljava/lang/Runnable;

    .line 190
    const-wide/16 v0, 0x0

    invoke-virtual {p0, p1, v0, v1}, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->postDelayedTask(Ljava/lang/Runnable;J)V

    .line 191
    return-void
.end method

.method blacklist initNativeTaskRunner()V
    .registers 7

    .line 287
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImplJni;->get()Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl$Natives;

    move-result-object v0

    iget v1, p0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->mTaskRunnerType:I

    iget v2, p0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->mTaskTraits:I

    invoke-interface {v0, v1, v2}, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl$Natives;->init(II)J

    move-result-wide v0

    .line 288
    .local v0, "nativeTaskRunnerAndroid":J
    iget-object v2, p0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->mPreNativeTaskLock:Ljava/lang/Object;

    monitor-enter v2

    .line 289
    :try_start_f
    iget-object v3, p0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->mPreNativeTasks:Ljava/util/Queue;

    const/4 v4, 0x0

    if-eqz v3, :cond_2c

    .line 290
    iget-object v3, p0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->mPreNativeTasks:Ljava/util/Queue;

    invoke-interface {v3}, Ljava/util/Queue;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1a
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2a

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl$PreNativeTask;

    .line 291
    .local v5, "task":Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl$PreNativeTask;
    invoke-virtual {v5, v0, v1}, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl$PreNativeTask;->queueToNative(J)V

    .line 292
    .end local v5    # "task":Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl$PreNativeTask;
    goto :goto_1a

    .line 293
    :cond_2a
    iput-object v4, p0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->mPreNativeTasks:Ljava/util/Queue;

    .line 295
    :cond_2c
    iget-object v3, p0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->mPreNativeDelayedTasks:Ljava/util/List;

    if-eqz v3, :cond_48

    .line 296
    iget-object v3, p0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->mPreNativeDelayedTasks:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_36
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_46

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl$PreNativeTask;

    .line 297
    .restart local v5    # "task":Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl$PreNativeTask;
    invoke-virtual {v5, v0, v1}, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl$PreNativeTask;->queueToNative(J)V

    .line 298
    .end local v5    # "task":Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl$PreNativeTask;
    goto :goto_36

    .line 299
    :cond_46
    iput-object v4, p0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->mPreNativeDelayedTasks:Ljava/util/List;

    .line 304
    :cond_48
    nop

    .line 305
    iput-wide v0, p0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->mNativeTaskRunnerAndroid:J

    .line 306
    monitor-exit v2
    :try_end_4c
    .catchall {:try_start_f .. :try_end_4c} :catchall_61

    .line 307
    sget-object v3, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->sCleaners:Ljava/util/Set;

    monitor-enter v3

    .line 308
    :try_start_4f
    sget-object v2, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->sCleaners:Ljava/util/Set;

    new-instance v4, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl$TaskRunnerCleaner;

    invoke-direct {v4, p0}, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl$TaskRunnerCleaner;-><init>(Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;)V

    invoke-interface {v2, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 309
    monitor-exit v3
    :try_end_5a
    .catchall {:try_start_4f .. :try_end_5a} :catchall_5e

    .line 314
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->destroyGarbageCollectedTaskRunners()V

    .line 315
    return-void

    .line 309
    :catchall_5e
    move-exception v2

    :try_start_5f
    monitor-exit v3
    :try_end_60
    .catchall {:try_start_5f .. :try_end_60} :catchall_5e

    throw v2

    .line 306
    :catchall_61
    move-exception v3

    :try_start_62
    monitor-exit v2
    :try_end_63
    .catchall {:try_start_62 .. :try_end_63} :catchall_61

    throw v3
.end method

.method public final blacklist postDelayedTask(Ljava/lang/Runnable;JLandroid/net/http/internal/org/chromium/base/task/Location;)V
    .registers 11
    .param p1, "task"    # Ljava/lang/Runnable;
    .param p2, "delay"    # J
    .param p4, "location"    # Landroid/net/http/internal/org/chromium/base/task/Location;

    .line 195
    sget-boolean v0, Landroid/net/http/internal/org/chromium/base/task/PostTask;->ENABLE_TASK_ORIGINS:Z

    if-eqz v0, :cond_f

    .line 196
    new-instance v0, Landroid/net/http/internal/org/chromium/base/task/TaskOriginException;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/base/task/TaskOriginException;-><init>()V

    invoke-static {v0, p1}, Landroid/net/http/internal/org/chromium/base/task/PostTask;->populateTaskOrigin(Landroid/net/http/internal/org/chromium/base/task/TaskOriginException;Ljava/lang/Runnable;)Ljava/lang/Runnable;

    move-result-object p1

    move-object v2, p1

    goto :goto_10

    .line 195
    :cond_f
    move-object v2, p1

    .line 199
    .end local p1    # "task":Ljava/lang/Runnable;
    .local v2, "task":Ljava/lang/Runnable;
    :goto_10
    iget-wide v0, p0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->mNativeTaskRunnerAndroid:J

    const-wide/16 v3, 0x0

    cmp-long p1, v0, v3

    if-eqz p1, :cond_21

    .line 200
    iget-wide v0, p0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->mNativeTaskRunnerAndroid:J

    move-wide v3, p2

    move-object v5, p4

    .end local p2    # "delay":J
    .end local p4    # "location":Landroid/net/http/internal/org/chromium/base/task/Location;
    .local v3, "delay":J
    .local v5, "location":Landroid/net/http/internal/org/chromium/base/task/Location;
    invoke-static/range {v0 .. v5}, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->queueDelayedTaskToNative(JLjava/lang/Runnable;JLandroid/net/http/internal/org/chromium/base/task/Location;)V

    .line 201
    move-wide p1, v3

    .end local v3    # "delay":J
    .local p1, "delay":J
    return-void

    .line 203
    .end local v5    # "location":Landroid/net/http/internal/org/chromium/base/task/Location;
    .end local p1    # "delay":J
    .restart local p2    # "delay":J
    .restart local p4    # "location":Landroid/net/http/internal/org/chromium/base/task/Location;
    :cond_21
    move-wide p1, p2

    move-object v5, p4

    .end local p2    # "delay":J
    .end local p4    # "location":Landroid/net/http/internal/org/chromium/base/task/Location;
    .restart local v5    # "location":Landroid/net/http/internal/org/chromium/base/task/Location;
    .restart local p1    # "delay":J
    iget-object p3, p0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->mPreNativeTaskLock:Ljava/lang/Object;

    monitor-enter p3

    .line 204
    :try_start_26
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->oneTimeInitialization()V

    .line 205
    iget-wide v0, p0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->mNativeTaskRunnerAndroid:J

    cmp-long p4, v0, v3

    if-eqz p4, :cond_3b

    .line 206
    iget-wide v0, p0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->mNativeTaskRunnerAndroid:J
    :try_end_31
    .catchall {:try_start_26 .. :try_end_31} :catchall_66

    move-wide v3, p1

    .end local p1    # "delay":J
    .restart local v3    # "delay":J
    :try_start_32
    invoke-static/range {v0 .. v5}, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->queueDelayedTaskToNative(JLjava/lang/Runnable;JLandroid/net/http/internal/org/chromium/base/task/Location;)V
    :try_end_35
    .catchall {:try_start_32 .. :try_end_35} :catchall_37

    .line 207
    .end local v3    # "delay":J
    .restart local p1    # "delay":J
    :try_start_35
    monitor-exit p3

    return-void

    .line 220
    .end local p1    # "delay":J
    .restart local v3    # "delay":J
    :catchall_37
    move-exception v0

    move-wide p1, v3

    move-object p4, v0

    .end local v3    # "delay":J
    .restart local p1    # "delay":J
    goto :goto_68

    .line 213
    :cond_3b
    new-instance p4, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl$PreNativeTask;

    invoke-direct {p4, v2, p1, p2, v5}, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl$PreNativeTask;-><init>(Ljava/lang/Runnable;JLandroid/net/http/internal/org/chromium/base/task/Location;)V

    .line 214
    .local p4, "preNativeTask":Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl$PreNativeTask;
    cmp-long v0, p1, v3

    if-nez v0, :cond_53

    .line 215
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->mPreNativeTasks:Ljava/util/Queue;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/build/NullUtil;->assumeNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Queue;

    invoke-interface {v0, p4}, Ljava/util/Queue;->add(Ljava/lang/Object;)Z

    .line 216
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->schedulePreNativeTask()V

    goto :goto_64

    .line 217
    :cond_53
    invoke-virtual {p0, v2, p1, p2}, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->schedulePreNativeDelayedTask(Ljava/lang/Runnable;J)Z

    move-result v0

    if-nez v0, :cond_64

    .line 218
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->mPreNativeDelayedTasks:Ljava/util/List;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/build/NullUtil;->assumeNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0, p4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 220
    .end local p4    # "preNativeTask":Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl$PreNativeTask;
    :cond_64
    :goto_64
    monitor-exit p3

    .line 221
    return-void

    .line 220
    :catchall_66
    move-exception v0

    move-object p4, v0

    :goto_68
    monitor-exit p3
    :try_end_69
    .catchall {:try_start_35 .. :try_end_69} :catchall_66

    throw p4
.end method

.method protected blacklist runPreNativeTask()V
    .registers 4

    .line 265
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->mTraceEvent:Ljava/lang/String;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/TraceEvent;

    move-result-object v0

    .line 267
    .local v0, "te":Landroid/net/http/internal/org/chromium/base/TraceEvent;
    :try_start_6
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->mPreNativeTaskLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_9
    .catchall {:try_start_6 .. :try_end_9} :catchall_29

    .line 268
    :try_start_9
    iget-object v2, p0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->mPreNativeTasks:Ljava/util/Queue;

    if-nez v2, :cond_14

    monitor-exit v1
    :try_end_e
    .catchall {:try_start_9 .. :try_end_e} :catchall_26

    .line 279
    if-eqz v0, :cond_13

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->close()V

    .line 268
    :cond_13
    return-void

    .line 269
    :cond_14
    :try_start_14
    iget-object v2, p0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->mPreNativeTasks:Ljava/util/Queue;

    invoke-interface {v2}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Runnable;

    .line 270
    .local v2, "task":Ljava/lang/Runnable;
    monitor-exit v1
    :try_end_1d
    .catchall {:try_start_14 .. :try_end_1d} :catchall_26

    .line 278
    :try_start_1d
    invoke-interface {v2}, Ljava/lang/Runnable;->run()V
    :try_end_20
    .catchall {:try_start_1d .. :try_end_20} :catchall_29

    .line 279
    .end local v2    # "task":Ljava/lang/Runnable;
    if-eqz v0, :cond_25

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->close()V

    .line 280
    .end local v0    # "te":Landroid/net/http/internal/org/chromium/base/TraceEvent;
    :cond_25
    return-void

    .line 270
    .restart local v0    # "te":Landroid/net/http/internal/org/chromium/base/TraceEvent;
    :catchall_26
    move-exception v2

    :try_start_27
    monitor-exit v1
    :try_end_28
    .catchall {:try_start_27 .. :try_end_28} :catchall_26

    .end local v0    # "te":Landroid/net/http/internal/org/chromium/base/TraceEvent;
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;
    :try_start_28
    throw v2
    :try_end_29
    .catchall {:try_start_28 .. :try_end_29} :catchall_29

    .line 265
    .restart local v0    # "te":Landroid/net/http/internal/org/chromium/base/TraceEvent;
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;
    :catchall_29
    move-exception v1

    if-eqz v0, :cond_34

    :try_start_2c
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->close()V
    :try_end_2f
    .catchall {:try_start_2c .. :try_end_2f} :catchall_30

    goto :goto_34

    :catchall_30
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_34
    :goto_34
    throw v1
.end method

.method protected blacklist schedulePreNativeDelayedTask(Ljava/lang/Runnable;J)Z
    .registers 6
    .param p1, "task"    # Ljava/lang/Runnable;
    .param p2, "delay"    # J

    .line 252
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/task/PostTask;->getPrenativeThreadPoolDelayedExecutor()Landroid/net/http/internal/org/chromium/base/task/PostTask$DelayedExecutorForTesting;

    move-result-object v0

    .line 253
    .local v0, "delayedExecutor":Landroid/net/http/internal/org/chromium/base/task/PostTask$DelayedExecutorForTesting;
    if-eqz v0, :cond_b

    .line 254
    invoke-interface {v0, p1, p2, p3}, Landroid/net/http/internal/org/chromium/base/task/PostTask$DelayedExecutorForTesting;->scheduleDelayedTask(Ljava/lang/Runnable;J)V

    .line 255
    const/4 v1, 0x1

    return v1

    .line 258
    :cond_b
    const/4 v1, 0x0

    return v1
.end method

.method protected blacklist schedulePreNativeTask()V
    .registers 3

    .line 240
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/task/PostTask;->getPrenativeThreadPoolExecutor()Ljava/util/concurrent/Executor;

    move-result-object v0

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->mRunPreNativeTaskClosure:Ljava/lang/Runnable;

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 241
    return-void
.end method
