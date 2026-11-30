.class public Lcom/android/permission/util/ForegroundThread;
.super Landroid/os/HandlerThread;
.source "ForegroundThread.java"


# static fields
.field private static sExecutor:Ljava/util/concurrent/Executor;

.field private static sHandler:Landroid/os/Handler;

.field private static sInstance:Lcom/android/permission/util/ForegroundThread;

.field private static final sLock:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 32
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/android/permission/util/ForegroundThread;->sLock:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 42
    const-class v0, Lcom/android/permission/util/ForegroundThread;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method private static ensureInstanceLocked()V
    .registers 2

    .line 47
    sget-object v0, Lcom/android/permission/util/ForegroundThread;->sInstance:Lcom/android/permission/util/ForegroundThread;

    if-nez v0, :cond_22

    .line 48
    new-instance v0, Lcom/android/permission/util/ForegroundThread;

    invoke-direct {v0}, Lcom/android/permission/util/ForegroundThread;-><init>()V

    sput-object v0, Lcom/android/permission/util/ForegroundThread;->sInstance:Lcom/android/permission/util/ForegroundThread;

    .line 49
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 50
    new-instance v0, Landroid/os/Handler;

    sget-object v1, Lcom/android/permission/util/ForegroundThread;->sInstance:Lcom/android/permission/util/ForegroundThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/android/permission/util/ForegroundThread;->sHandler:Landroid/os/Handler;

    .line 51
    new-instance v1, Lcom/android/permission/jarjar/android/os/HandlerExecutor;

    invoke-direct {v1, v0}, Lcom/android/permission/jarjar/android/os/HandlerExecutor;-><init>(Landroid/os/Handler;)V

    sput-object v1, Lcom/android/permission/util/ForegroundThread;->sExecutor:Ljava/util/concurrent/Executor;

    :cond_22
    return-void
.end method

.method public static getExecutor()Ljava/util/concurrent/Executor;
    .registers 2

    .line 88
    sget-object v0, Lcom/android/permission/util/ForegroundThread;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 89
    :try_start_3
    invoke-static {}, Lcom/android/permission/util/ForegroundThread;->ensureInstanceLocked()V

    .line 90
    sget-object v1, Lcom/android/permission/util/ForegroundThread;->sExecutor:Ljava/util/concurrent/Executor;

    monitor-exit v0

    return-object v1

    :catchall_a
    move-exception v1

    .line 91
    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw v1
.end method

.method public static getHandler()Landroid/os/Handler;
    .registers 2

    .line 75
    sget-object v0, Lcom/android/permission/util/ForegroundThread;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 76
    :try_start_3
    invoke-static {}, Lcom/android/permission/util/ForegroundThread;->ensureInstanceLocked()V

    .line 77
    sget-object v1, Lcom/android/permission/util/ForegroundThread;->sHandler:Landroid/os/Handler;

    monitor-exit v0

    return-object v1

    :catchall_a
    move-exception v1

    .line 78
    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw v1
.end method
