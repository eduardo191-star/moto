.class public final Lcom/android/permission/jarjar/com/android/modules/utils/BackgroundThread;
.super Landroid/os/HandlerThread;
.source "BackgroundThread.java"


# static fields
.field private static sHandler:Landroid/os/Handler;

.field private static sHandlerExecutor:Lcom/android/permission/jarjar/com/android/modules/utils/HandlerExecutor;

.field private static sInstance:Lcom/android/permission/jarjar/com/android/modules/utils/BackgroundThread;

.field private static final sLock:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 39
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/android/permission/jarjar/com/android/modules/utils/BackgroundThread;->sLock:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>()V
    .registers 3

    .line 49
    const-class v0, Lcom/android/permission/jarjar/com/android/modules/utils/BackgroundThread;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xa

    invoke-direct {p0, v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method private static ensureThreadLocked()V
    .registers 2

    .line 54
    sget-object v0, Lcom/android/permission/jarjar/com/android/modules/utils/BackgroundThread;->sInstance:Lcom/android/permission/jarjar/com/android/modules/utils/BackgroundThread;

    if-nez v0, :cond_22

    .line 55
    new-instance v0, Lcom/android/permission/jarjar/com/android/modules/utils/BackgroundThread;

    invoke-direct {v0}, Lcom/android/permission/jarjar/com/android/modules/utils/BackgroundThread;-><init>()V

    sput-object v0, Lcom/android/permission/jarjar/com/android/modules/utils/BackgroundThread;->sInstance:Lcom/android/permission/jarjar/com/android/modules/utils/BackgroundThread;

    .line 56
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 57
    new-instance v0, Landroid/os/Handler;

    sget-object v1, Lcom/android/permission/jarjar/com/android/modules/utils/BackgroundThread;->sInstance:Lcom/android/permission/jarjar/com/android/modules/utils/BackgroundThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/android/permission/jarjar/com/android/modules/utils/BackgroundThread;->sHandler:Landroid/os/Handler;

    .line 58
    new-instance v1, Lcom/android/permission/jarjar/com/android/modules/utils/HandlerExecutor;

    invoke-direct {v1, v0}, Lcom/android/permission/jarjar/com/android/modules/utils/HandlerExecutor;-><init>(Landroid/os/Handler;)V

    sput-object v1, Lcom/android/permission/jarjar/com/android/modules/utils/BackgroundThread;->sHandlerExecutor:Lcom/android/permission/jarjar/com/android/modules/utils/HandlerExecutor;

    :cond_22
    return-void
.end method

.method public static get()Lcom/android/permission/jarjar/com/android/modules/utils/BackgroundThread;
    .registers 2

    .line 69
    sget-object v0, Lcom/android/permission/jarjar/com/android/modules/utils/BackgroundThread;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 70
    :try_start_3
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/BackgroundThread;->ensureThreadLocked()V

    .line 71
    sget-object v1, Lcom/android/permission/jarjar/com/android/modules/utils/BackgroundThread;->sInstance:Lcom/android/permission/jarjar/com/android/modules/utils/BackgroundThread;

    monitor-exit v0

    return-object v1

    :catchall_a
    move-exception v1

    .line 72
    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw v1
.end method

.method public static getExecutor()Ljava/util/concurrent/Executor;
    .registers 2

    .line 95
    sget-object v0, Lcom/android/permission/jarjar/com/android/modules/utils/BackgroundThread;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 96
    :try_start_3
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/BackgroundThread;->ensureThreadLocked()V

    .line 97
    sget-object v1, Lcom/android/permission/jarjar/com/android/modules/utils/BackgroundThread;->sHandlerExecutor:Lcom/android/permission/jarjar/com/android/modules/utils/HandlerExecutor;

    monitor-exit v0

    return-object v1

    :catchall_a
    move-exception v1

    .line 98
    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw v1
.end method

.method public static getHandler()Landroid/os/Handler;
    .registers 2

    .line 82
    sget-object v0, Lcom/android/permission/jarjar/com/android/modules/utils/BackgroundThread;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 83
    :try_start_3
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/BackgroundThread;->ensureThreadLocked()V

    .line 84
    sget-object v1, Lcom/android/permission/jarjar/com/android/modules/utils/BackgroundThread;->sHandler:Landroid/os/Handler;

    monitor-exit v0

    return-object v1

    :catchall_a
    move-exception v1

    .line 85
    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw v1
.end method
