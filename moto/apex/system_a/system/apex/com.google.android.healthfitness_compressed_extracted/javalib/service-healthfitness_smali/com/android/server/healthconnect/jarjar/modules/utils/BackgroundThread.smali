.class public final Lcom/android/server/healthconnect/jarjar/modules/utils/BackgroundThread;
.super Landroid/os/HandlerThread;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static sHandler:Landroid/os/Handler;

.field public static sInstance:Lcom/android/server/healthconnect/jarjar/modules/utils/BackgroundThread;

.field public static final sLock:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1
    new-instance v0, Ljava/lang/Object;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/android/server/healthconnect/jarjar/modules/utils/BackgroundThread;->sLock:Ljava/lang/Object;

    .line 7
    .line 8
    return-void
.end method

.method public static getHandler()Landroid/os/Handler;
    .registers 4

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/jarjar/modules/utils/BackgroundThread;->sLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    sget-object v1, Lcom/android/server/healthconnect/jarjar/modules/utils/BackgroundThread;->sInstance:Lcom/android/server/healthconnect/jarjar/modules/utils/BackgroundThread;

    .line 5
    .line 6
    if-nez v1, :cond_26

    .line 7
    .line 8
    new-instance v1, Lcom/android/server/healthconnect/jarjar/modules/utils/BackgroundThread;

    .line 9
    .line 10
    const-class v2, Lcom/android/server/healthconnect/jarjar/modules/utils/BackgroundThread;

    .line 11
    .line 12
    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object v2

    .line 16
    const/16 v3, 0xa

    .line 17
    .line 18
    invoke-direct {v1, v2, v3}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    .line 19
    .line 20
    .line 21
    sput-object v1, Lcom/android/server/healthconnect/jarjar/modules/utils/BackgroundThread;->sInstance:Lcom/android/server/healthconnect/jarjar/modules/utils/BackgroundThread;

    .line 22
    .line 23
    invoke-virtual {v1}, Landroid/os/HandlerThread;->start()V

    .line 24
    .line 25
    .line 26
    new-instance v1, Landroid/os/Handler;

    .line 27
    .line 28
    sget-object v2, Lcom/android/server/healthconnect/jarjar/modules/utils/BackgroundThread;->sInstance:Lcom/android/server/healthconnect/jarjar/modules/utils/BackgroundThread;

    .line 29
    .line 30
    invoke-virtual {v2}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    .line 31
    .line 32
    .line 33
    move-result-object v2

    .line 34
    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 35
    .line 36
    .line 37
    sput-object v1, Lcom/android/server/healthconnect/jarjar/modules/utils/BackgroundThread;->sHandler:Landroid/os/Handler;

    .line 38
    .line 39
    :cond_26
    sget-object v1, Lcom/android/server/healthconnect/jarjar/modules/utils/BackgroundThread;->sHandler:Landroid/os/Handler;

    .line 40
    .line 41
    monitor-exit v0

    .line 42
    return-object v1

    .line 43
    :catchall_2a
    move-exception v1

    .line 44
    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_3 .. :try_end_2c} :catchall_2a

    .line 45
    throw v1
.end method
