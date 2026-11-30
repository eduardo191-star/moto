.class public Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;
.super Ljava/lang/Object;
.source "DiscoveryExecutor.java"

# interfaces
.implements Ljava/util/concurrent/Executor;


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private mHandler:Landroid/os/Handler;

.field private final mHandlerThread:Landroid/os/HandlerThread;

.field private final mMdnsFeatureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

.field private final mPendingTasks:Ljava/util/ArrayList;

.field mScheduler:Landroid/net/connectivity/com/android/server/connectivity/mdns/Scheduler;


# direct methods
.method public static synthetic $r8$lambda$Fa4pRwVfxriLLpqIsrorcjM52T4(Landroid/net/connectivity/com/android/server/connectivity/mdns/Scheduler;Ljava/lang/Runnable;J)V
    .registers 4

    .line 126
    invoke-interface {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/Scheduler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmPendingTasks(Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;)Ljava/util/ArrayList;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;->mPendingTasks:Ljava/util/ArrayList;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmHandler(Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;Landroid/os/Handler;)V
    .registers 2

    .line 0
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;->mHandler:Landroid/os/Handler;

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 39
    const-class v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;->TAG:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Landroid/os/Looper;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;)V
    .registers 4

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;->mPendingTasks:Ljava/util/ArrayList;

    .line 58
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;->mMdnsFeatureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    if-eqz p1, :cond_1e

    const/4 p2, 0x0

    .line 60
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;->mHandlerThread:Landroid/os/HandlerThread;

    .line 61
    monitor-enter v0

    .line 62
    :try_start_12
    new-instance p2, Landroid/os/Handler;

    invoke-direct {p2, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;->mHandler:Landroid/os/Handler;

    .line 63
    monitor-exit v0

    return-void

    :catchall_1b
    move-exception p0

    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_12 .. :try_end_1d} :catchall_1b

    throw p0

    .line 65
    :cond_1e
    new-instance p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor$1;

    const-class p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;

    invoke-virtual {p2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p0, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor$1;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;Ljava/lang/String;)V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;->mHandlerThread:Landroid/os/HandlerThread;

    .line 77
    invoke-virtual {p1}, Landroid/os/HandlerThread;->start()V

    return-void
.end method


# virtual methods
.method public checkAndRunOnHandlerThread(Ljava/lang/Runnable;)V
    .registers 3

    .line 86
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;->mHandlerThread:Landroid/os/HandlerThread;

    if-nez v0, :cond_8

    .line 89
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void

    .line 91
    :cond_8
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public ensureRunningOnHandlerThread()V
    .registers 2

    .line 149
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;->mPendingTasks:Ljava/util/ArrayList;

    monitor-enter v0

    .line 150
    :try_start_3
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;->mHandler:Landroid/os/Handler;

    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 151
    monitor-exit v0

    return-void

    :catchall_a
    move-exception p0

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw p0
.end method

.method public execute(Ljava/lang/Runnable;)V
    .registers 4

    const-wide/16 v0, 0x0

    .line 98
    invoke-virtual {p0, p1, v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;->executeDelayed(Ljava/lang/Runnable;J)V

    return-void
.end method

.method public executeDelayed(Ljava/lang/Runnable;J)V
    .registers 8

    .line 105
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;->mPendingTasks:Ljava/util/ArrayList;

    monitor-enter v0

    .line 106
    :try_start_3
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;->mHandler:Landroid/os/Handler;

    if-nez v1, :cond_18

    .line 107
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;->mPendingTasks:Ljava/util/ArrayList;

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 108
    monitor-exit v0

    return-void

    :catchall_16
    move-exception p0

    goto :goto_4e

    .line 111
    :cond_18
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;->mMdnsFeatureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    iget-boolean v2, v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->mIsAccurateDelayCallbackEnabled:Z

    if-eqz v2, :cond_28

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;->mScheduler:Landroid/net/connectivity/com/android/server/connectivity/mdns/Scheduler;

    if-nez v2, :cond_28

    .line 113
    invoke-static {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/SchedulerFactory;->createScheduler(Landroid/os/Handler;)Landroid/net/connectivity/com/android/server/connectivity/mdns/Scheduler;

    move-result-object v2

    iput-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;->mScheduler:Landroid/net/connectivity/com/android/server/connectivity/mdns/Scheduler;

    .line 115
    :cond_28
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;->mScheduler:Landroid/net/connectivity/com/android/server/connectivity/mdns/Scheduler;

    .line 117
    monitor-exit v0
    :try_end_2b
    .catchall {:try_start_3 .. :try_end_2b} :catchall_16

    if-eqz p0, :cond_4a

    const-wide/16 v2, 0x0

    cmp-long v0, p2, v2

    if-nez v0, :cond_37

    .line 120
    invoke-virtual {v1, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 123
    :cond_37
    invoke-static {v1}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->isRunningOnHandlerThread(Landroid/os/Handler;)Z

    move-result v0

    if-eqz v0, :cond_41

    .line 124
    invoke-interface {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/Scheduler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 126
    :cond_41
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/Scheduler;Ljava/lang/Runnable;J)V

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 129
    :cond_4a
    invoke-virtual {v1, p1, p2, p3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 117
    :goto_4e
    :try_start_4e
    monitor-exit v0
    :try_end_4f
    .catchall {:try_start_4e .. :try_end_4f} :catchall_16

    throw p0
.end method

.method public runWithScissorsForDumpIfReady(Ljava/lang/Runnable;)V
    .registers 4

    .line 159
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;->mPendingTasks:Ljava/util/ArrayList;

    monitor-enter v0

    .line 160
    :try_start_3
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;->mHandler:Landroid/os/Handler;

    if-nez p0, :cond_12

    .line 161
    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;->TAG:Ljava/lang/String;

    const-string p1, "The handler is not ready. Ignore the DiscoveryManager dump"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 162
    monitor-exit v0

    return-void

    :catchall_10
    move-exception p0

    goto :goto_19

    .line 166
    :cond_12
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_10

    const-wide/16 v0, 0x2710

    .line 167
    invoke-static {p0, p1, v0, v1}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->runWithScissorsForDump(Landroid/os/Handler;Ljava/lang/Runnable;J)Z

    return-void

    .line 166
    :goto_19
    :try_start_19
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_19 .. :try_end_1a} :catchall_10

    throw p0
.end method
