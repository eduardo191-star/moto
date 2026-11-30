.class public Lcom/android/server/nearby/util/ForegroundThread;
.super Landroid/os/HandlerThread;
.source "ForegroundThread.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/nearby/util/ForegroundThread$HandlerExecutor;
    }
.end annotation


# static fields
.field private static sExecutor:Ljava/util/concurrent/Executor;

.field private static sHandler:Landroid/os/Handler;

.field private static sInstance:Lcom/android/server/nearby/util/ForegroundThread;

.field private static final sLock:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 33
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/android/server/nearby/util/ForegroundThread;->sLock:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 43
    const-class v0, Lcom/android/server/nearby/util/ForegroundThread;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method private static ensureInstanceLocked()V
    .registers 2

    .line 48
    sget-object v0, Lcom/android/server/nearby/util/ForegroundThread;->sInstance:Lcom/android/server/nearby/util/ForegroundThread;

    if-nez v0, :cond_22

    .line 49
    new-instance v0, Lcom/android/server/nearby/util/ForegroundThread;

    invoke-direct {v0}, Lcom/android/server/nearby/util/ForegroundThread;-><init>()V

    sput-object v0, Lcom/android/server/nearby/util/ForegroundThread;->sInstance:Lcom/android/server/nearby/util/ForegroundThread;

    .line 50
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 51
    new-instance v0, Landroid/os/Handler;

    sget-object v1, Lcom/android/server/nearby/util/ForegroundThread;->sInstance:Lcom/android/server/nearby/util/ForegroundThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/android/server/nearby/util/ForegroundThread;->sHandler:Landroid/os/Handler;

    .line 52
    new-instance v1, Lcom/android/server/nearby/util/ForegroundThread$HandlerExecutor;

    invoke-direct {v1, v0}, Lcom/android/server/nearby/util/ForegroundThread$HandlerExecutor;-><init>(Landroid/os/Handler;)V

    sput-object v1, Lcom/android/server/nearby/util/ForegroundThread;->sExecutor:Ljava/util/concurrent/Executor;

    :cond_22
    return-void
.end method

.method public static getExecutor()Ljava/util/concurrent/Executor;
    .registers 2

    .line 89
    sget-object v0, Lcom/android/server/nearby/util/ForegroundThread;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 90
    :try_start_3
    invoke-static {}, Lcom/android/server/nearby/util/ForegroundThread;->ensureInstanceLocked()V

    .line 91
    sget-object v1, Lcom/android/server/nearby/util/ForegroundThread;->sExecutor:Ljava/util/concurrent/Executor;

    monitor-exit v0

    return-object v1

    :catchall_a
    move-exception v1

    .line 92
    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw v1
.end method
