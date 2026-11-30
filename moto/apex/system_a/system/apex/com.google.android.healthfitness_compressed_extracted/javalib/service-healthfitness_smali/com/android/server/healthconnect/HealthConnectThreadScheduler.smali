.class public final Lcom/android/server/healthconnect/HealthConnectThreadScheduler;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public volatile mBackgroundThreadExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

.field public volatile mControllerExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

.field public volatile mForegroundExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

.field public volatile mInternalBackgroundExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

.field public volatile mPassiveTrackerExecutor:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

.field public mRoundRobinScheduler:Lcom/android/server/healthconnect/HealthConnectRoundRobinScheduler;


# direct methods
.method public static getSafeRunnable(Ljava/lang/Runnable;)Lcom/android/server/healthconnect/HealthConnectThreadScheduler$$ExternalSyntheticLambda2;
    .registers 3

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/HealthConnectThreadScheduler$$ExternalSyntheticLambda2;

    .line 2
    .line 3
    const/4 v1, 0x2

    .line 4
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler$$ExternalSyntheticLambda2;-><init>(I)V

    .line 5
    .line 6
    .line 7
    iput-object p0, v0, Lcom/android/server/healthconnect/HealthConnectThreadScheduler$$ExternalSyntheticLambda2;->f$0:Ljava/lang/Object;

    .line 8
    .line 9
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 10
    .line 11
    .line 12
    return-object v0
.end method

.method public static isUidInForeground(Landroid/content/Context;I)Z
    .registers 5

    .line 1
    const-class v0, Landroid/app/ActivityManager;

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Landroid/app/ActivityManager;

    .line 8
    .line 9
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    invoke-virtual {p0}, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    const/4 v0, 0x0

    .line 17
    if-nez p0, :cond_13

    .line 18
    .line 19
    return v0

    .line 20
    :cond_13
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    :cond_17
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 25
    .line 26
    .line 27
    move-result v1

    .line 28
    if-eqz v1, :cond_2f

    .line 29
    .line 30
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    move-result-object v1

    .line 34
    check-cast v1, Landroid/app/ActivityManager$RunningAppProcessInfo;

    .line 35
    .line 36
    iget v2, v1, Landroid/app/ActivityManager$RunningAppProcessInfo;->uid:I

    .line 37
    .line 38
    if-ne v2, p1, :cond_17

    .line 39
    .line 40
    iget v1, v1, Landroid/app/ActivityManager$RunningAppProcessInfo;->importance:I

    .line 41
    .line 42
    const/16 v2, 0x64

    .line 43
    .line 44
    if-ne v1, v2, :cond_17

    .line 45
    .line 46
    const/4 p0, 0x1

    .line 47
    return p0

    .line 48
    :cond_2f
    return v0
.end method

.method public static safeExecute(Ljava/util/concurrent/ThreadPoolExecutor;Ljava/lang/Runnable;)V
    .registers 3

    .line 1
    :try_start_0
    invoke-virtual {p0, p1}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V
    :try_end_3
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_0 .. :try_end_3} :catch_4

    .line 2
    .line 3
    .line 4
    return-void

    .line 5
    :catch_4
    move-exception p1

    .line 6
    new-instance v0, Ljava/lang/StringBuilder;

    .line 7
    .line 8
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 9
    .line 10
    .line 11
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 12
    .line 13
    .line 14
    const-string p0, " is shutting down or already terminated!"

    .line 15
    .line 16
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 17
    .line 18
    .line 19
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    const-string v0, "HealthConnectScheduler"

    .line 24
    .line 25
    invoke-static {v0, p0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 26
    .line 27
    .line 28
    return-void
.end method


# virtual methods
.method public final schedule(Landroid/content/Context;Ljava/lang/Runnable;IZ)V
    .registers 6

    .line 1
    if-eqz p4, :cond_c

    .line 2
    .line 3
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->mControllerExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 4
    .line 5
    invoke-static {p2}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->getSafeRunnable(Ljava/lang/Runnable;)Lcom/android/server/healthconnect/HealthConnectThreadScheduler$$ExternalSyntheticLambda2;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    invoke-static {p0, p1}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->safeExecute(Ljava/util/concurrent/ThreadPoolExecutor;Ljava/lang/Runnable;)V

    .line 10
    .line 11
    .line 12
    return-void

    .line 13
    :cond_c
    invoke-static {p1, p3}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->isUidInForeground(Landroid/content/Context;I)Z

    .line 14
    .line 15
    .line 16
    move-result p4

    .line 17
    if-eqz p4, :cond_2c

    .line 18
    .line 19
    iget-object p4, p0, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->mForegroundExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 20
    .line 21
    new-instance v0, Lcom/android/server/healthconnect/HealthConnectThreadScheduler$$ExternalSyntheticLambda1;

    .line 22
    .line 23
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 24
    .line 25
    .line 26
    iput-object p0, v0, Lcom/android/server/healthconnect/HealthConnectThreadScheduler$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

    .line 27
    .line 28
    iput-object p1, v0, Lcom/android/server/healthconnect/HealthConnectThreadScheduler$$ExternalSyntheticLambda1;->f$1:Landroid/content/Context;

    .line 29
    .line 30
    iput p3, v0, Lcom/android/server/healthconnect/HealthConnectThreadScheduler$$ExternalSyntheticLambda1;->f$2:I

    .line 31
    .line 32
    iput-object p2, v0, Lcom/android/server/healthconnect/HealthConnectThreadScheduler$$ExternalSyntheticLambda1;->f$3:Ljava/lang/Runnable;

    .line 33
    .line 34
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 35
    .line 36
    .line 37
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->getSafeRunnable(Ljava/lang/Runnable;)Lcom/android/server/healthconnect/HealthConnectThreadScheduler$$ExternalSyntheticLambda2;

    .line 38
    .line 39
    .line 40
    move-result-object p0

    .line 41
    invoke-static {p4, p0}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->safeExecute(Ljava/util/concurrent/ThreadPoolExecutor;Ljava/lang/Runnable;)V

    .line 42
    .line 43
    .line 44
    return-void

    .line 45
    :cond_2c
    iget-object p1, p0, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->mRoundRobinScheduler:Lcom/android/server/healthconnect/HealthConnectRoundRobinScheduler;

    .line 46
    .line 47
    invoke-virtual {p1, p3, p2}, Lcom/android/server/healthconnect/HealthConnectRoundRobinScheduler;->addTask(ILjava/lang/Runnable;)V

    .line 48
    .line 49
    .line 50
    iget-object p1, p0, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->mBackgroundThreadExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 51
    .line 52
    new-instance p2, Lcom/android/server/healthconnect/HealthConnectThreadScheduler$$ExternalSyntheticLambda2;

    .line 53
    .line 54
    const/4 p3, 0x0

    .line 55
    invoke-direct {p2, p3}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler$$ExternalSyntheticLambda2;-><init>(I)V

    .line 56
    .line 57
    .line 58
    iput-object p0, p2, Lcom/android/server/healthconnect/HealthConnectThreadScheduler$$ExternalSyntheticLambda2;->f$0:Ljava/lang/Object;

    .line 59
    .line 60
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 61
    .line 62
    .line 63
    invoke-static {p2}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->getSafeRunnable(Ljava/lang/Runnable;)Lcom/android/server/healthconnect/HealthConnectThreadScheduler$$ExternalSyntheticLambda2;

    .line 64
    .line 65
    .line 66
    move-result-object p0

    .line 67
    invoke-static {p1, p0}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->safeExecute(Ljava/util/concurrent/ThreadPoolExecutor;Ljava/lang/Runnable;)V

    .line 68
    .line 69
    .line 70
    return-void
.end method

.method public final scheduleInternalTask(Ljava/lang/Runnable;)V
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->mInternalBackgroundExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 2
    .line 3
    invoke-static {p1}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->getSafeRunnable(Ljava/lang/Runnable;)Lcom/android/server/healthconnect/HealthConnectThreadScheduler$$ExternalSyntheticLambda2;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-static {p0, p1}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->safeExecute(Ljava/util/concurrent/ThreadPoolExecutor;Ljava/lang/Runnable;)V

    .line 8
    .line 9
    .line 10
    return-void
.end method
