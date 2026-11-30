.class public Lcom/android/server/art/PreRebootDexoptJob;
.super Ljava/lang/Object;
.source "PreRebootDexoptJob.java"

# interfaces
.implements Lcom/android/server/art/model/ArtServiceJobInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/art/PreRebootDexoptJob$Injector;,
        Lcom/android/server/art/PreRebootDexoptJob$UpdateEngineException;,
        Lcom/android/server/art/PreRebootDexoptJob$StagedFilesAge;
    }
.end annotation


# instance fields
.field private mCancellationSignal:Landroid/os/CancellationSignal;

.field private final mExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

.field private final mInjector:Lcom/android/server/art/PreRebootDexoptJob$Injector;

.field private mIsRunningJobKnownByJobScheduler:Z

.field private mIsUpdateEngineReady:Z

.field private mMapSnapshotsForOta:Z

.field private mOtaSlot:Ljava/lang/String;

.field private mRunningJob:Ljava/util/concurrent/CompletableFuture;

.field private final mSerializedExecutor:Ljava/util/concurrent/ThreadPoolExecutor;


# direct methods
.method public static synthetic $r8$lambda$5niSuLue8KfmIU33oEK7LdIHcmM(Lcom/android/server/art/PreRebootDexoptJob;Landroid/app/job/JobParameters;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/art/PreRebootDexoptJob;->lambda$onStopJob$3(Landroid/app/job/JobParameters;)V

    return-void
.end method

.method public static synthetic $r8$lambda$EeLyc6n1DsRgQvc16R81l_c76MA(Lcom/android/server/art/PreRebootDexoptJob;Ljava/lang/String;ZZLandroid/os/CancellationSignal;Ljava/lang/Runnable;)V
    .registers 6

    .line 0
    invoke-direct/range {p0 .. p5}, Lcom/android/server/art/PreRebootDexoptJob;->lambda$startLocked$6(Ljava/lang/String;ZZLandroid/os/CancellationSignal;Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic $r8$lambda$GD7s6bHcDTQ5ggYuKxWIF6NRkFY(Lcom/android/server/art/PreRebootDexoptJob;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/art/PreRebootDexoptJob;->lambda$maybeCleanUpChrootAsyncForStartup$5()V

    return-void
.end method

.method public static synthetic $r8$lambda$HSYn2Fo9nLcNEdrB9DWTpYrhrHI(Lcom/android/server/art/PreRebootDexoptJob;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/art/PreRebootDexoptJob;->lambda$onUpdateReady$4(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$tF6nK6I5-ZPB4J2WMuZz-Gduigo(Lcom/android/server/art/PreRebootDexoptJob;Lcom/android/server/art/BackgroundDexoptJobService;Landroid/app/job/JobParameters;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/art/PreRebootDexoptJob;->lambda$onStartJobImpl$1(Lcom/android/server/art/BackgroundDexoptJobService;Landroid/app/job/JobParameters;)V

    return-void
.end method

.method public static synthetic $r8$lambda$vXadYQVQWJEG4BKAkw0YGyWaFAI(Ljava/lang/Throwable;)Ljava/lang/Void;
    .registers 2

    .line 185
    const-string v0, "Fatal error"

    invoke-static {v0, p0}, Lcom/android/server/art/AsLog;->wtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static synthetic $r8$lambda$wPbMCuPthiPOd8g8ezbbgnXwFE8(Lcom/android/server/art/PreRebootDexoptJob;Lcom/android/server/art/BackgroundDexoptJobService;Landroid/app/job/JobParameters;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/art/PreRebootDexoptJob;->lambda$onStartJob$0(Lcom/android/server/art/BackgroundDexoptJobService;Landroid/app/job/JobParameters;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/server/art/ArtManagerLocal;)V
    .registers 4

    .line 135
    new-instance v0, Lcom/android/server/art/PreRebootDexoptJob$Injector;

    invoke-direct {v0, p1, p2}, Lcom/android/server/art/PreRebootDexoptJob$Injector;-><init>(Landroid/content/Context;Lcom/android/server/art/ArtManagerLocal;)V

    invoke-direct {p0, v0}, Lcom/android/server/art/PreRebootDexoptJob;-><init>(Lcom/android/server/art/PreRebootDexoptJob$Injector;)V

    return-void
.end method

.method public constructor <init>(Lcom/android/server/art/PreRebootDexoptJob$Injector;)V
    .registers 12

    .line 139
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 91
    iput-object v0, p0, Lcom/android/server/art/PreRebootDexoptJob;->mRunningJob:Ljava/util/concurrent/CompletableFuture;

    .line 92
    iput-object v0, p0, Lcom/android/server/art/PreRebootDexoptJob;->mCancellationSignal:Landroid/os/CancellationSignal;

    const/4 v1, 0x0

    .line 94
    iput-boolean v1, p0, Lcom/android/server/art/PreRebootDexoptJob;->mIsUpdateEngineReady:Z

    .line 97
    iput-boolean v1, p0, Lcom/android/server/art/PreRebootDexoptJob;->mIsRunningJobKnownByJobScheduler:Z

    .line 100
    iput-object v0, p0, Lcom/android/server/art/PreRebootDexoptJob;->mOtaSlot:Ljava/lang/String;

    .line 106
    iput-boolean v1, p0, Lcom/android/server/art/PreRebootDexoptJob;->mMapSnapshotsForOta:Z

    .line 114
    new-instance v2, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v7, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v8, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v8}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    const/4 v3, 0x1

    const/4 v4, 0x1

    const-wide/16 v5, 0x3c

    invoke-direct/range {v2 .. v8}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;)V

    iput-object v2, p0, Lcom/android/server/art/PreRebootDexoptJob;->mSerializedExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 125
    new-instance v3, Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v9, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v9}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    const/4 v5, 0x1

    move-object v8, v7

    const-wide/16 v6, 0x3c

    invoke-direct/range {v3 .. v9}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;)V

    iput-object v3, p0, Lcom/android/server/art/PreRebootDexoptJob;->mExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 140
    iput-object p1, p0, Lcom/android/server/art/PreRebootDexoptJob;->mInjector:Lcom/android/server/art/PreRebootDexoptJob$Injector;

    .line 142
    invoke-virtual {v2}, Ljava/util/concurrent/ThreadPoolExecutor;->allowsCoreThreadTimeOut()Z

    .line 143
    invoke-virtual {v3}, Ljava/util/concurrent/ThreadPoolExecutor;->allowsCoreThreadTimeOut()Z

    .line 144
    invoke-direct {p0}, Lcom/android/server/art/PreRebootDexoptJob;->maybeCleanUpChrootAsyncForStartup()V

    return-void
.end method

.method private cancelAnyLocked()V
    .registers 3

    .line 556
    invoke-direct {p0}, Lcom/android/server/art/PreRebootDexoptJob;->unscheduleLocked()V

    .line 557
    :goto_3
    iget-object v0, p0, Lcom/android/server/art/PreRebootDexoptJob;->mRunningJob:Ljava/util/concurrent/CompletableFuture;

    if-eqz v0, :cond_27

    .line 558
    iget-object v0, p0, Lcom/android/server/art/PreRebootDexoptJob;->mCancellationSignal:Landroid/os/CancellationSignal;

    invoke-virtual {v0}, Landroid/os/CancellationSignal;->isCanceled()Z

    move-result v0

    if-nez v0, :cond_1c

    .line 559
    iget-object v0, p0, Lcom/android/server/art/PreRebootDexoptJob;->mCancellationSignal:Landroid/os/CancellationSignal;

    invoke-virtual {v0}, Landroid/os/CancellationSignal;->cancel()V

    .line 562
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 563
    const-string v0, "Job cancelled"

    invoke-static {v0}, Lcom/android/server/art/AsLog;->i(Ljava/lang/String;)V

    .line 566
    :cond_1c
    :try_start_1c
    invoke-virtual {p0}, Ljava/lang/Object;->wait()V
    :try_end_1f
    .catch Ljava/lang/InterruptedException; {:try_start_1c .. :try_end_1f} :catch_20

    goto :goto_3

    :catch_20
    move-exception v0

    .line 568
    const-string v1, "Interrupted"

    invoke-static {v1, v0}, Lcom/android/server/art/AsLog;->wtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_3

    :cond_27
    return-void
.end method

.method private cancelGivenLocked(Ljava/util/concurrent/CompletableFuture;Z)V
    .registers 5

    .line 528
    :goto_0
    iget-object v0, p0, Lcom/android/server/art/PreRebootDexoptJob;->mRunningJob:Ljava/util/concurrent/CompletableFuture;

    if-ne v0, p1, :cond_27

    .line 529
    iget-object v0, p0, Lcom/android/server/art/PreRebootDexoptJob;->mCancellationSignal:Landroid/os/CancellationSignal;

    invoke-virtual {v0}, Landroid/os/CancellationSignal;->isCanceled()Z

    move-result v0

    if-nez v0, :cond_19

    .line 530
    iget-object v0, p0, Lcom/android/server/art/PreRebootDexoptJob;->mCancellationSignal:Landroid/os/CancellationSignal;

    invoke-virtual {v0}, Landroid/os/CancellationSignal;->cancel()V

    .line 533
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 534
    const-string v0, "Job cancelled"

    invoke-static {v0}, Lcom/android/server/art/AsLog;->i(Ljava/lang/String;)V

    .line 537
    :cond_19
    :try_start_19
    invoke-virtual {p0}, Ljava/lang/Object;->wait()V
    :try_end_1c
    .catch Ljava/lang/InterruptedException; {:try_start_19 .. :try_end_1c} :catch_1d

    goto :goto_0

    :catch_1d
    move-exception v0

    if-eqz p2, :cond_21

    goto :goto_27

    .line 542
    :cond_21
    const-string v1, "Interrupted"

    invoke-static {v1, v0}, Lcom/android/server/art/AsLog;->wtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0

    :cond_27
    :goto_27
    return-void
.end method

.method private isEnabled()Z
    .registers 6

    .line 588
    const-string v0, "dalvik.vm.enable_pr_dexopt"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 589
    iget-object v2, p0, Lcom/android/server/art/PreRebootDexoptJob;->mInjector:Lcom/android/server/art/PreRebootDexoptJob$Injector;

    const-string v3, "enable_pr_dexopt"

    const-string v4, "runtime"

    invoke-virtual {v2, v4, v3, v1}, Lcom/android/server/art/PreRebootDexoptJob$Injector;->getDeviceConfigBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    .line 591
    iget-object p0, p0, Lcom/android/server/art/PreRebootDexoptJob;->mInjector:Lcom/android/server/art/PreRebootDexoptJob$Injector;

    const-string v3, "force_disable_pr_dexopt"

    .line 592
    invoke-virtual {p0, v4, v3, v1}, Lcom/android/server/art/PreRebootDexoptJob$Injector;->getDeviceConfigBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    if-nez v0, :cond_1d

    if-eqz v2, :cond_1f

    :cond_1d
    if-eqz p0, :cond_39

    .line 599
    :cond_1f
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    filled-new-array {v0, v2, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 595
    const-string v0, "Pre-reboot Dexopt Job is not enabled (sysprop:dalvik.vm.enable_pr_dexopt=%b, device_config:enable_pr_dexopt=%b, device_config:force_disable_pr_dexopt=%b)"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/art/AsLog;->i(Ljava/lang/String;)V

    return v1

    .line 604
    :cond_39
    const-string p0, "pm.dexopt.disable_bg_dexopt"

    invoke-static {p0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_47

    .line 605
    const-string p0, "Pre-reboot Dexopt Job is disabled by system property \'pm.dexopt.disable_bg_dexopt\'"

    invoke-static {p0}, Lcom/android/server/art/AsLog;->i(Ljava/lang/String;)V

    return v1

    :cond_47
    const/4 p0, 0x1

    return p0
.end method

.method private isOtaUpdate()Z
    .registers 1

    .line 667
    iget-object p0, p0, Lcom/android/server/art/PreRebootDexoptJob;->mOtaSlot:Ljava/lang/String;

    if-eqz p0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method private synthetic lambda$maybeCleanUpChrootAsyncForStartup$5()V
    .registers 3

    const/4 v0, 0x0

    .line 288
    :try_start_1
    iget-object v1, p0, Lcom/android/server/art/PreRebootDexoptJob;->mInjector:Lcom/android/server/art/PreRebootDexoptJob$Injector;

    invoke-virtual {v1}, Lcom/android/server/art/PreRebootDexoptJob$Injector;->getPreRebootDriver()Lcom/android/server/art/prereboot/PreRebootDriver;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/art/prereboot/PreRebootDriver;->maybeCleanUpChroot()V
    :try_end_a
    .catchall {:try_start_1 .. :try_end_a} :catchall_17

    .line 290
    monitor-enter p0

    .line 291
    :try_start_b
    iput-object v0, p0, Lcom/android/server/art/PreRebootDexoptJob;->mRunningJob:Ljava/util/concurrent/CompletableFuture;

    .line 292
    iput-object v0, p0, Lcom/android/server/art/PreRebootDexoptJob;->mCancellationSignal:Landroid/os/CancellationSignal;

    .line 293
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 294
    monitor-exit p0

    return-void

    :catchall_14
    move-exception v0

    monitor-exit p0
    :try_end_16
    .catchall {:try_start_b .. :try_end_16} :catchall_14

    throw v0

    :catchall_17
    move-exception v1

    .line 290
    monitor-enter p0

    .line 291
    :try_start_19
    iput-object v0, p0, Lcom/android/server/art/PreRebootDexoptJob;->mRunningJob:Ljava/util/concurrent/CompletableFuture;

    .line 292
    iput-object v0, p0, Lcom/android/server/art/PreRebootDexoptJob;->mCancellationSignal:Landroid/os/CancellationSignal;

    .line 293
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 294
    monitor-exit p0
    :try_end_21
    .catchall {:try_start_19 .. :try_end_21} :catchall_22

    .line 295
    throw v1

    :catchall_22
    move-exception v0

    .line 294
    :try_start_23
    monitor-exit p0
    :try_end_24
    .catchall {:try_start_23 .. :try_end_24} :catchall_22

    throw v0
.end method

.method private synthetic lambda$onStartJob$0(Lcom/android/server/art/BackgroundDexoptJobService;Landroid/app/job/JobParameters;)V
    .registers 3

    .line 150
    invoke-virtual {p0, p1, p2}, Lcom/android/server/art/PreRebootDexoptJob;->onStartJobImpl(Lcom/android/server/art/BackgroundDexoptJobService;Landroid/app/job/JobParameters;)V

    return-void
.end method

.method private synthetic lambda$onStartJobImpl$1(Lcom/android/server/art/BackgroundDexoptJobService;Landroid/app/job/JobParameters;)V
    .registers 4

    .line 170
    iget-boolean v0, p0, Lcom/android/server/art/PreRebootDexoptJob;->mIsRunningJobKnownByJobScheduler:Z

    invoke-static {v0}, Lcom/android/server/art/Utils;->check(Z)V

    const/4 v0, 0x0

    .line 171
    iput-boolean v0, p0, Lcom/android/server/art/PreRebootDexoptJob;->mIsRunningJobKnownByJobScheduler:Z

    .line 182
    invoke-virtual {p1, p2, v0}, Landroid/app/job/JobService;->jobFinished(Landroid/app/job/JobParameters;Z)V

    return-void
.end method

.method private synthetic lambda$onStopJob$3(Landroid/app/job/JobParameters;)V
    .registers 2

    .line 192
    invoke-virtual {p0, p1}, Lcom/android/server/art/PreRebootDexoptJob;->onStopJobImpl(Landroid/app/job/JobParameters;)V

    return-void
.end method

.method private synthetic lambda$onUpdateReady$4(Ljava/lang/String;)V
    .registers 2

    .line 213
    invoke-virtual {p0, p1}, Lcom/android/server/art/PreRebootDexoptJob;->onUpdateReadyImpl(Ljava/lang/String;)I

    return-void
.end method

.method private synthetic lambda$startLocked$6(Ljava/lang/String;ZZLandroid/os/CancellationSignal;Ljava/lang/Runnable;)V
    .registers 9

    .line 396
    iget-object v0, p0, Lcom/android/server/art/PreRebootDexoptJob;->mInjector:Lcom/android/server/art/PreRebootDexoptJob$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/PreRebootDexoptJob$Injector;->getStatsReporter()Lcom/android/server/art/prereboot/PreRebootStatsReporter;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 398
    :try_start_8
    invoke-virtual {v0}, Lcom/android/server/art/prereboot/PreRebootStatsReporter;->recordJobStarted()V

    if-eqz p1, :cond_56

    if-nez p2, :cond_56

    if-nez p3, :cond_56

    .line 400
    invoke-direct {p0}, Lcom/android/server/art/PreRebootDexoptJob;->triggerUpdateEnginePostinstallAndWait()V

    .line 401
    monitor-enter p0
    :try_end_15
    .catch Lcom/android/server/art/PreRebootDexoptJob$UpdateEngineException; {:try_start_8 .. :try_end_15} :catch_54
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_15} :catch_52
    .catchall {:try_start_8 .. :try_end_15} :catchall_50

    .line 404
    :try_start_15
    iget-object p2, p0, Lcom/android/server/art/PreRebootDexoptJob;->mCancellationSignal:Landroid/os/CancellationSignal;

    invoke-virtual {p2}, Landroid/os/CancellationSignal;->isCanceled()Z

    move-result p2

    if-eqz p2, :cond_47

    .line 405
    new-instance p1, Lcom/android/server/art/prereboot/PreRebootDriver$PreRebootResult;

    sget-object p2, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_FINISHED:Lcom/android/server/art/proto/PreRebootStats$Status;

    invoke-direct {p1, p2}, Lcom/android/server/art/prereboot/PreRebootDriver$PreRebootResult;-><init>(Lcom/android/server/art/proto/PreRebootStats$Status;)V

    invoke-virtual {v0, p1}, Lcom/android/server/art/prereboot/PreRebootStatsReporter;->recordJobEnded(Lcom/android/server/art/prereboot/PreRebootDriver$PreRebootResult;)V

    .line 407
    monitor-exit p0
    :try_end_28
    .catchall {:try_start_15 .. :try_end_28} :catchall_45

    .line 423
    monitor-enter p0

    if-eqz p5, :cond_37

    .line 426
    :try_start_2b
    invoke-interface {p5}, Ljava/lang/Runnable;->run()V
    :try_end_2e
    .catch Ljava/lang/RuntimeException; {:try_start_2b .. :try_end_2e} :catch_31
    .catchall {:try_start_2b .. :try_end_2e} :catchall_2f

    goto :goto_37

    :catchall_2f
    move-exception p1

    goto :goto_43

    :catch_31
    move-exception p1

    .line 428
    :try_start_32
    const-string p2, "Unexpected exception"

    invoke-static {p2, p1}, Lcom/android/server/art/AsLog;->wtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 431
    :cond_37
    :goto_37
    iput-object v2, p0, Lcom/android/server/art/PreRebootDexoptJob;->mRunningJob:Ljava/util/concurrent/CompletableFuture;

    .line 432
    iput-object v2, p0, Lcom/android/server/art/PreRebootDexoptJob;->mCancellationSignal:Landroid/os/CancellationSignal;

    .line 433
    iput-boolean v1, p0, Lcom/android/server/art/PreRebootDexoptJob;->mIsUpdateEngineReady:Z

    .line 434
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 435
    monitor-exit p0

    goto/16 :goto_b4

    :goto_43
    monitor-exit p0
    :try_end_44
    .catchall {:try_start_32 .. :try_end_44} :catchall_2f

    throw p1

    :catchall_45
    move-exception p1

    goto :goto_4e

    .line 409
    :cond_47
    :try_start_47
    iget-boolean p2, p0, Lcom/android/server/art/PreRebootDexoptJob;->mIsUpdateEngineReady:Z

    invoke-static {p2}, Lcom/android/server/art/Utils;->check(Z)V

    .line 410
    monitor-exit p0

    goto :goto_56

    :goto_4e
    monitor-exit p0
    :try_end_4f
    .catchall {:try_start_47 .. :try_end_4f} :catchall_45

    :try_start_4f
    throw p1

    :catchall_50
    move-exception p1

    goto :goto_b7

    :catch_52
    move-exception p1

    goto :goto_7f

    :catch_54
    move-exception p1

    goto :goto_8a

    .line 412
    :cond_56
    :goto_56
    iget-object p2, p0, Lcom/android/server/art/PreRebootDexoptJob;->mInjector:Lcom/android/server/art/PreRebootDexoptJob$Injector;

    invoke-virtual {p2}, Lcom/android/server/art/PreRebootDexoptJob$Injector;->getPreRebootDriver()Lcom/android/server/art/prereboot/PreRebootDriver;

    move-result-object p2

    invoke-virtual {p2, p1, p3, p4}, Lcom/android/server/art/prereboot/PreRebootDriver;->run(Ljava/lang/String;ZLandroid/os/CancellationSignal;)Lcom/android/server/art/prereboot/PreRebootDriver$PreRebootResult;

    move-result-object p1

    .line 414
    invoke-virtual {v0, p1}, Lcom/android/server/art/prereboot/PreRebootStatsReporter;->recordJobEnded(Lcom/android/server/art/prereboot/PreRebootDriver$PreRebootResult;)V
    :try_end_63
    .catch Lcom/android/server/art/PreRebootDexoptJob$UpdateEngineException; {:try_start_4f .. :try_end_63} :catch_54
    .catch Ljava/lang/RuntimeException; {:try_start_4f .. :try_end_63} :catch_52
    .catchall {:try_start_4f .. :try_end_63} :catchall_50

    .line 423
    monitor-enter p0

    if-eqz p5, :cond_72

    .line 426
    :try_start_66
    invoke-interface {p5}, Ljava/lang/Runnable;->run()V
    :try_end_69
    .catch Ljava/lang/RuntimeException; {:try_start_66 .. :try_end_69} :catch_6c
    .catchall {:try_start_66 .. :try_end_69} :catchall_6a

    goto :goto_72

    :catchall_6a
    move-exception p1

    goto :goto_7d

    :catch_6c
    move-exception p1

    .line 428
    :try_start_6d
    const-string p2, "Unexpected exception"

    invoke-static {p2, p1}, Lcom/android/server/art/AsLog;->wtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 431
    :cond_72
    :goto_72
    iput-object v2, p0, Lcom/android/server/art/PreRebootDexoptJob;->mRunningJob:Ljava/util/concurrent/CompletableFuture;

    .line 432
    iput-object v2, p0, Lcom/android/server/art/PreRebootDexoptJob;->mCancellationSignal:Landroid/os/CancellationSignal;

    .line 433
    iput-boolean v1, p0, Lcom/android/server/art/PreRebootDexoptJob;->mIsUpdateEngineReady:Z

    .line 434
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 435
    monitor-exit p0

    goto :goto_b4

    :goto_7d
    monitor-exit p0
    :try_end_7e
    .catchall {:try_start_6d .. :try_end_7e} :catchall_6a

    throw p1

    .line 420
    :goto_7f
    :try_start_7f
    new-instance p2, Lcom/android/server/art/prereboot/PreRebootDriver$PreRebootResult;

    sget-object p3, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_FAILED:Lcom/android/server/art/proto/PreRebootStats$Status;

    invoke-direct {p2, p3}, Lcom/android/server/art/prereboot/PreRebootDriver$PreRebootResult;-><init>(Lcom/android/server/art/proto/PreRebootStats$Status;)V

    invoke-virtual {v0, p2}, Lcom/android/server/art/prereboot/PreRebootStatsReporter;->recordJobEnded(Lcom/android/server/art/prereboot/PreRebootDriver$PreRebootResult;)V

    .line 421
    throw p1

    .line 416
    :goto_8a
    const-string p2, "update_engine error"

    invoke-static {p2, p1}, Lcom/android/server/art/AsLog;->wtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 417
    new-instance p1, Lcom/android/server/art/prereboot/PreRebootDriver$PreRebootResult;

    sget-object p2, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_FAILED:Lcom/android/server/art/proto/PreRebootStats$Status;

    sget-object p3, Lcom/android/server/art/proto/PreRebootStats$FailureReason;->FAILURE_UPDATE_ENGINE:Lcom/android/server/art/proto/PreRebootStats$FailureReason;

    invoke-direct {p1, p2, p3}, Lcom/android/server/art/prereboot/PreRebootDriver$PreRebootResult;-><init>(Lcom/android/server/art/proto/PreRebootStats$Status;Lcom/android/server/art/proto/PreRebootStats$FailureReason;)V

    invoke-virtual {v0, p1}, Lcom/android/server/art/prereboot/PreRebootStatsReporter;->recordJobEnded(Lcom/android/server/art/prereboot/PreRebootDriver$PreRebootResult;)V
    :try_end_9b
    .catchall {:try_start_7f .. :try_end_9b} :catchall_50

    .line 423
    monitor-enter p0

    if-eqz p5, :cond_aa

    .line 426
    :try_start_9e
    invoke-interface {p5}, Ljava/lang/Runnable;->run()V
    :try_end_a1
    .catch Ljava/lang/RuntimeException; {:try_start_9e .. :try_end_a1} :catch_a4
    .catchall {:try_start_9e .. :try_end_a1} :catchall_a2

    goto :goto_aa

    :catchall_a2
    move-exception p1

    goto :goto_b5

    :catch_a4
    move-exception p1

    .line 428
    :try_start_a5
    const-string p2, "Unexpected exception"

    invoke-static {p2, p1}, Lcom/android/server/art/AsLog;->wtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 431
    :cond_aa
    :goto_aa
    iput-object v2, p0, Lcom/android/server/art/PreRebootDexoptJob;->mRunningJob:Ljava/util/concurrent/CompletableFuture;

    .line 432
    iput-object v2, p0, Lcom/android/server/art/PreRebootDexoptJob;->mCancellationSignal:Landroid/os/CancellationSignal;

    .line 433
    iput-boolean v1, p0, Lcom/android/server/art/PreRebootDexoptJob;->mIsUpdateEngineReady:Z

    .line 434
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 435
    monitor-exit p0

    :goto_b4
    return-void

    :goto_b5
    monitor-exit p0
    :try_end_b6
    .catchall {:try_start_a5 .. :try_end_b6} :catchall_a2

    throw p1

    .line 423
    :goto_b7
    monitor-enter p0

    if-eqz p5, :cond_c6

    .line 426
    :try_start_ba
    invoke-interface {p5}, Ljava/lang/Runnable;->run()V
    :try_end_bd
    .catch Ljava/lang/RuntimeException; {:try_start_ba .. :try_end_bd} :catch_c0
    .catchall {:try_start_ba .. :try_end_bd} :catchall_be

    goto :goto_c6

    :catchall_be
    move-exception p1

    goto :goto_d1

    :catch_c0
    move-exception p2

    .line 428
    :try_start_c1
    const-string p3, "Unexpected exception"

    invoke-static {p3, p2}, Lcom/android/server/art/AsLog;->wtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 431
    :cond_c6
    :goto_c6
    iput-object v2, p0, Lcom/android/server/art/PreRebootDexoptJob;->mRunningJob:Ljava/util/concurrent/CompletableFuture;

    .line 432
    iput-object v2, p0, Lcom/android/server/art/PreRebootDexoptJob;->mCancellationSignal:Landroid/os/CancellationSignal;

    .line 433
    iput-boolean v1, p0, Lcom/android/server/art/PreRebootDexoptJob;->mIsUpdateEngineReady:Z

    .line 434
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 435
    monitor-exit p0
    :try_end_d0
    .catchall {:try_start_c1 .. :try_end_d0} :catchall_be

    .line 436
    throw p1

    .line 435
    :goto_d1
    :try_start_d1
    monitor-exit p0
    :try_end_d2
    .catchall {:try_start_d1 .. :try_end_d2} :catchall_be

    throw p1
.end method

.method private declared-synchronized maybeCleanUpChrootAsyncForStartup()V
    .registers 4

    monitor-enter p0

    .line 274
    :try_start_1
    const-string v0, "/mnt/pre_reboot_dexopt/chroot"

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/String;

    invoke-static {v0, v2}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v0

    new-array v1, v1, [Ljava/nio/file/LinkOption;

    invoke-static {v0, v1}, Ljava/nio/file/Files;->exists(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v0
    :try_end_10
    .catchall {:try_start_1 .. :try_end_10} :catchall_32

    if-nez v0, :cond_14

    .line 275
    monitor-exit p0

    return-void

    .line 285
    :cond_14
    :try_start_14
    new-instance v0, Landroid/os/CancellationSignal;

    invoke-direct {v0}, Landroid/os/CancellationSignal;-><init>()V

    iput-object v0, p0, Lcom/android/server/art/PreRebootDexoptJob;->mCancellationSignal:Landroid/os/CancellationSignal;

    .line 286
    new-instance v0, Ljava/util/concurrent/CompletableFuture;

    invoke-direct {v0}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    new-instance v0, Lcom/android/server/art/PreRebootDexoptJob$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/android/server/art/PreRebootDexoptJob$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/art/PreRebootDexoptJob;)V

    iget-object v1, p0, Lcom/android/server/art/PreRebootDexoptJob;->mExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-static {v0, v1}, Ljava/util/concurrent/CompletableFuture;->runAsync(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)Ljava/util/concurrent/CompletableFuture;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/art/PreRebootDexoptJob;->mRunningJob:Ljava/util/concurrent/CompletableFuture;

    .line 297
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V
    :try_end_30
    .catchall {:try_start_14 .. :try_end_30} :catchall_32

    .line 298
    monitor-exit p0

    return-void

    :catchall_32
    move-exception v0

    :try_start_33
    monitor-exit p0
    :try_end_34
    .catchall {:try_start_33 .. :try_end_34} :catchall_32

    throw v0
.end method

.method private resetLocked()V
    .registers 9

    const-wide/16 v0, 0x0

    const/4 v2, 0x6

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 624
    :try_start_5
    iget-object v5, p0, Lcom/android/server/art/PreRebootDexoptJob;->mInjector:Lcom/android/server/art/PreRebootDexoptJob$Injector;

    invoke-virtual {v5}, Lcom/android/server/art/PreRebootDexoptJob$Injector;->getArtd()Lcom/android/server/art/IArtd;

    move-result-object v5

    invoke-interface {v5}, Lcom/android/server/art/IArtd;->checkPreRebootStagedFilesStatus()Lcom/android/server/art/PreRebootStagedFilesStatus;

    move-result-object v4

    if-eqz v4, :cond_1f

    .line 626
    iget-object v5, p0, Lcom/android/server/art/PreRebootDexoptJob;->mInjector:Lcom/android/server/art/PreRebootDexoptJob$Injector;

    invoke-virtual {v5}, Lcom/android/server/art/PreRebootDexoptJob$Injector;->getArtd()Lcom/android/server/art/IArtd;

    move-result-object v5

    invoke-interface {v5}, Lcom/android/server/art/IArtd;->cleanUpPreRebootStagedFiles()V
    :try_end_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_5 .. :try_end_1a} :catch_1d
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_1a} :catch_1d
    .catchall {:try_start_5 .. :try_end_1a} :catchall_1b

    goto :goto_1f

    :catchall_1b
    move-exception v5

    goto :goto_5b

    :catch_1d
    move-exception v5

    goto :goto_42

    .line 631
    :cond_1f
    :goto_1f
    new-instance v5, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;

    iget-object v6, p0, Lcom/android/server/art/PreRebootDexoptJob;->mInjector:Lcom/android/server/art/PreRebootDexoptJob$Injector;

    invoke-virtual {v6}, Lcom/android/server/art/PreRebootDexoptJob$Injector;->getStatsReporter()Lcom/android/server/art/prereboot/PreRebootStatsReporter;

    move-result-object v6

    invoke-static {v6}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {v5, v6}, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;-><init>(Lcom/android/server/art/prereboot/PreRebootStatsReporter;)V

    .line 632
    invoke-virtual {v5, v3}, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;->setExpectFound(Z)V

    if-eqz v4, :cond_3b

    .line 635
    :goto_32
    iget-object p0, p0, Lcom/android/server/art/PreRebootDexoptJob;->mInjector:Lcom/android/server/art/PreRebootDexoptJob$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/PreRebootDexoptJob$Injector;->getCurrentTimeMillis()J

    move-result-wide v0

    iget-wide v3, v4, Lcom/android/server/art/PreRebootStagedFilesStatus;->createdAtMillis:J

    sub-long/2addr v0, v3

    .line 633
    :cond_3b
    invoke-virtual {v5, v2, v0, v1}, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;->recordArtifactsEndStatus(IJ)V

    .line 637
    invoke-virtual {v5}, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;->report()V

    return-void

    .line 629
    :goto_42
    :try_start_42
    const-string v6, "Failed to clean up obsolete Pre-reboot staged files"

    invoke-static {v6, v5}, Lcom/android/server/art/AsLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_47
    .catchall {:try_start_42 .. :try_end_47} :catchall_1b

    .line 631
    new-instance v5, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;

    iget-object v6, p0, Lcom/android/server/art/PreRebootDexoptJob;->mInjector:Lcom/android/server/art/PreRebootDexoptJob$Injector;

    invoke-virtual {v6}, Lcom/android/server/art/PreRebootDexoptJob$Injector;->getStatsReporter()Lcom/android/server/art/prereboot/PreRebootStatsReporter;

    move-result-object v6

    invoke-static {v6}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {v5, v6}, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;-><init>(Lcom/android/server/art/prereboot/PreRebootStatsReporter;)V

    .line 632
    invoke-virtual {v5, v3}, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;->setExpectFound(Z)V

    if-eqz v4, :cond_3b

    goto :goto_32

    .line 631
    :goto_5b
    new-instance v6, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;

    iget-object v7, p0, Lcom/android/server/art/PreRebootDexoptJob;->mInjector:Lcom/android/server/art/PreRebootDexoptJob$Injector;

    invoke-virtual {v7}, Lcom/android/server/art/PreRebootDexoptJob$Injector;->getStatsReporter()Lcom/android/server/art/prereboot/PreRebootStatsReporter;

    move-result-object v7

    invoke-static {v7}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {v6, v7}, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;-><init>(Lcom/android/server/art/prereboot/PreRebootStatsReporter;)V

    .line 632
    invoke-virtual {v6, v3}, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;->setExpectFound(Z)V

    if-eqz v4, :cond_77

    .line 635
    iget-object p0, p0, Lcom/android/server/art/PreRebootDexoptJob;->mInjector:Lcom/android/server/art/PreRebootDexoptJob$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/PreRebootDexoptJob$Injector;->getCurrentTimeMillis()J

    move-result-wide v0

    iget-wide v3, v4, Lcom/android/server/art/PreRebootStagedFilesStatus;->createdAtMillis:J

    sub-long/2addr v0, v3

    .line 633
    :cond_77
    invoke-virtual {v6, v2, v0, v1}, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;->recordArtifactsEndStatus(IJ)V

    .line 637
    invoke-virtual {v6}, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;->report()V

    .line 638
    throw v5
.end method

.method private scheduleLocked()I
    .registers 8

    const v0, 0x1a951f5

    .line 318
    invoke-static {v0}, Lcom/android/server/art/BackgroundDexoptJobService;->getJob(I)Lcom/android/server/art/model/ArtServiceJobInterface;

    move-result-object v1

    if-ne p0, v1, :cond_a8

    .line 322
    invoke-direct {p0}, Lcom/android/server/art/PreRebootDexoptJob;->isEnabled()Z

    move-result v1

    if-nez v1, :cond_20

    .line 323
    iget-object v0, p0, Lcom/android/server/art/PreRebootDexoptJob;->mInjector:Lcom/android/server/art/PreRebootDexoptJob$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/PreRebootDexoptJob$Injector;->getStatsReporter()Lcom/android/server/art/prereboot/PreRebootStatsReporter;

    move-result-object v0

    sget-object v1, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_NOT_SCHEDULED_DISABLED:Lcom/android/server/art/proto/PreRebootStats$Status;

    .line 324
    invoke-direct {p0}, Lcom/android/server/art/PreRebootDexoptJob;->isOtaUpdate()Z

    move-result p0

    .line 323
    invoke-virtual {v0, v1, p0}, Lcom/android/server/art/prereboot/PreRebootStatsReporter;->recordJobNotScheduled(Lcom/android/server/art/proto/PreRebootStats$Status;Z)V

    const/4 p0, 0x2

    return p0

    .line 328
    :cond_20
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 329
    new-instance v2, Landroid/os/PersistableBundle;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Landroid/os/PersistableBundle;-><init>(I)V

    .line 330
    const-string v4, "ticket"

    invoke-virtual {v2, v4, v1}, Landroid/os/PersistableBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 331
    new-instance v1, Landroid/app/job/JobInfo$Builder;

    new-instance v4, Landroid/content/ComponentName;

    const-class v5, Lcom/android/server/art/BackgroundDexoptJobService;

    .line 334
    invoke-virtual {v5}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "android"

    invoke-direct {v4, v6, v5}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v1, v0, v4}, Landroid/app/job/JobInfo$Builder;-><init>(ILandroid/content/ComponentName;)V

    .line 335
    invoke-virtual {v1, v2}, Landroid/app/job/JobInfo$Builder;->setExtras(Landroid/os/PersistableBundle;)Landroid/app/job/JobInfo$Builder;

    move-result-object v0

    .line 336
    invoke-virtual {v0, v3}, Landroid/app/job/JobInfo$Builder;->setRequiresDeviceIdle(Z)Landroid/app/job/JobInfo$Builder;

    move-result-object v0

    .line 337
    invoke-virtual {v0, v3}, Landroid/app/job/JobInfo$Builder;->setRequiresCharging(Z)Landroid/app/job/JobInfo$Builder;

    move-result-object v0

    .line 338
    invoke-virtual {v0, v3}, Landroid/app/job/JobInfo$Builder;->setRequiresBatteryNotLow(Z)Landroid/app/job/JobInfo$Builder;

    move-result-object v0

    const-wide/16 v1, 0xa

    .line 340
    invoke-static {v1, v2}, Ljava/time/Duration;->ofMinutes(J)Ljava/time/Duration;

    move-result-object v1

    invoke-virtual {v1}, Ljava/time/Duration;->toMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/app/job/JobInfo$Builder;->setMinimumLatency(J)Landroid/app/job/JobInfo$Builder;

    move-result-object v0

    .line 341
    invoke-virtual {v0}, Landroid/app/job/JobInfo$Builder;->build()Landroid/app/job/JobInfo;

    move-result-object v0

    .line 346
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 348
    :try_start_6b
    iget-object v4, p0, Lcom/android/server/art/PreRebootDexoptJob;->mInjector:Lcom/android/server/art/PreRebootDexoptJob$Injector;

    invoke-virtual {v4}, Lcom/android/server/art/PreRebootDexoptJob$Injector;->getJobScheduler()Landroid/app/job/JobScheduler;

    move-result-object v4

    invoke-virtual {v4, v0}, Landroid/app/job/JobScheduler;->schedule(Landroid/app/job/JobInfo;)I

    move-result v0
    :try_end_75
    .catchall {:try_start_6b .. :try_end_75} :catchall_a3

    .line 350
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    if-ne v0, v3, :cond_8e

    .line 354
    const-string v0, "Pre-reboot Dexopt Job scheduled"

    invoke-static {v0}, Lcom/android/server/art/AsLog;->i(Ljava/lang/String;)V

    .line 355
    iget-object v0, p0, Lcom/android/server/art/PreRebootDexoptJob;->mInjector:Lcom/android/server/art/PreRebootDexoptJob$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/PreRebootDexoptJob$Injector;->getStatsReporter()Lcom/android/server/art/prereboot/PreRebootStatsReporter;

    move-result-object v0

    invoke-direct {p0}, Lcom/android/server/art/PreRebootDexoptJob;->isOtaUpdate()Z

    move-result p0

    invoke-virtual {v0, v3, p0}, Lcom/android/server/art/prereboot/PreRebootStatsReporter;->recordJobScheduled(ZZ)V

    const/4 p0, 0x0

    return p0

    .line 358
    :cond_8e
    const-string v0, "Failed to schedule Pre-reboot Dexopt Job"

    invoke-static {v0}, Lcom/android/server/art/AsLog;->i(Ljava/lang/String;)V

    .line 359
    iget-object v0, p0, Lcom/android/server/art/PreRebootDexoptJob;->mInjector:Lcom/android/server/art/PreRebootDexoptJob$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/PreRebootDexoptJob$Injector;->getStatsReporter()Lcom/android/server/art/prereboot/PreRebootStatsReporter;

    move-result-object v0

    sget-object v1, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_NOT_SCHEDULED_JOB_SCHEDULER:Lcom/android/server/art/proto/PreRebootStats$Status;

    .line 360
    invoke-direct {p0}, Lcom/android/server/art/PreRebootDexoptJob;->isOtaUpdate()Z

    move-result p0

    .line 359
    invoke-virtual {v0, v1, p0}, Lcom/android/server/art/prereboot/PreRebootStatsReporter;->recordJobNotScheduled(Lcom/android/server/art/proto/PreRebootStats$Status;Z)V

    return v3

    :catchall_a3
    move-exception p0

    .line 350
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 351
    throw p0

    .line 319
    :cond_a8
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "This job cannot be scheduled"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private startLocked(Ljava/lang/Runnable;Z)Ljava/util/concurrent/CompletableFuture;
    .registers 11

    .line 389
    iget-object v0, p0, Lcom/android/server/art/PreRebootDexoptJob;->mRunningJob:Ljava/util/concurrent/CompletableFuture;

    if-nez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    invoke-static {v0}, Lcom/android/server/art/Utils;->check(Z)V

    .line 391
    iget-object v3, p0, Lcom/android/server/art/PreRebootDexoptJob;->mOtaSlot:Ljava/lang/String;

    .line 392
    iget-boolean v5, p0, Lcom/android/server/art/PreRebootDexoptJob;->mMapSnapshotsForOta:Z

    .line 393
    new-instance v6, Landroid/os/CancellationSignal;

    invoke-direct {v6}, Landroid/os/CancellationSignal;-><init>()V

    iput-object v6, p0, Lcom/android/server/art/PreRebootDexoptJob;->mCancellationSignal:Landroid/os/CancellationSignal;

    .line 394
    iput-boolean p2, p0, Lcom/android/server/art/PreRebootDexoptJob;->mIsUpdateEngineReady:Z

    .line 395
    new-instance v0, Ljava/util/concurrent/CompletableFuture;

    invoke-direct {v0}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    new-instance v1, Lcom/android/server/art/PreRebootDexoptJob$$ExternalSyntheticLambda5;

    move-object v2, p0

    move-object v7, p1

    move v4, p2

    invoke-direct/range {v1 .. v7}, Lcom/android/server/art/PreRebootDexoptJob$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/art/PreRebootDexoptJob;Ljava/lang/String;ZZLandroid/os/CancellationSignal;Ljava/lang/Runnable;)V

    iget-object p0, v2, Lcom/android/server/art/PreRebootDexoptJob;->mExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-static {v1, p0}, Ljava/util/concurrent/CompletableFuture;->runAsync(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p0

    iput-object p0, v2, Lcom/android/server/art/PreRebootDexoptJob;->mRunningJob:Ljava/util/concurrent/CompletableFuture;

    .line 438
    invoke-virtual {v2}, Ljava/lang/Object;->notifyAll()V

    .line 439
    iget-object p0, v2, Lcom/android/server/art/PreRebootDexoptJob;->mRunningJob:Ljava/util/concurrent/CompletableFuture;

    return-object p0
.end method

.method private triggerUpdateEnginePostinstallAndWait()V
    .registers 7

    .line 447
    invoke-static {}, Lcom/android/server/art/jarjar/android/os/Flags;->updateEngineApi()Z

    move-result v0

    if-eqz v0, :cond_ae

    .line 455
    const-string v0, "Waiting for update_engine to map snapshots..."

    invoke-static {v0}, Lcom/android/server/art/AsLog;->i(Ljava/lang/String;)V

    .line 457
    :try_start_b
    iget-object v0, p0, Lcom/android/server/art/PreRebootDexoptJob;->mInjector:Lcom/android/server/art/PreRebootDexoptJob$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/PreRebootDexoptJob$Injector;->getUpdateEngine()Landroid/os/UpdateEngine;

    move-result-object v0

    const-string v1, "system"

    invoke-virtual {v0, v1}, Landroid/os/UpdateEngine;->triggerPostinstall(Ljava/lang/String;)V
    :try_end_16
    .catch Landroid/os/ServiceSpecificException; {:try_start_b .. :try_end_16} :catch_4f

    .line 481
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 482
    monitor-enter p0

    .line 484
    :goto_1b
    :try_start_1b
    iget-boolean v2, p0, Lcom/android/server/art/PreRebootDexoptJob;->mIsUpdateEngineReady:Z

    if-nez v2, :cond_4b

    iget-object v2, p0, Lcom/android/server/art/PreRebootDexoptJob;->mCancellationSignal:Landroid/os/CancellationSignal;

    invoke-virtual {v2}, Landroid/os/CancellationSignal;->isCanceled()Z

    move-result v2

    if-eqz v2, :cond_28

    goto :goto_4b

    .line 488
    :cond_28
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2
    :try_end_2c
    .catchall {:try_start_1b .. :try_end_2c} :catchall_3a

    sub-long/2addr v2, v0

    const-wide/16 v4, 0x7530

    sub-long/2addr v4, v2

    const-wide/16 v2, 0x0

    cmp-long v2, v4, v2

    if-lez v2, :cond_43

    .line 493
    :try_start_36
    invoke-virtual {p0, v4, v5}, Ljava/lang/Object;->wait(J)V
    :try_end_39
    .catch Ljava/lang/InterruptedException; {:try_start_36 .. :try_end_39} :catch_3c
    .catchall {:try_start_36 .. :try_end_39} :catchall_3a

    goto :goto_1b

    :catchall_3a
    move-exception v0

    goto :goto_4d

    :catch_3c
    move-exception v2

    .line 495
    :try_start_3d
    const-string v3, "Interrupted"

    invoke-static {v3, v2}, Lcom/android/server/art/AsLog;->wtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1b

    .line 490
    :cond_43
    new-instance v0, Lcom/android/server/art/PreRebootDexoptJob$UpdateEngineException;

    const-string v1, "Timed out while waiting for update_engine"

    invoke-direct {v0, v1}, Lcom/android/server/art/PreRebootDexoptJob$UpdateEngineException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 485
    :cond_4b
    :goto_4b
    monitor-exit p0

    goto :goto_aa

    .line 498
    :goto_4d
    monitor-exit p0
    :try_end_4e
    .catchall {:try_start_3d .. :try_end_4e} :catchall_3a

    throw v0

    :catch_4f
    move-exception v0

    .line 464
    iget v1, v0, Landroid/os/ServiceSpecificException;->errorCode:I

    const/16 v2, 0x41

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne v1, v2, :cond_5a

    move v2, v4

    goto :goto_5b

    :cond_5a
    move v2, v3

    :goto_5b
    const/4 v5, 0x5

    if-ne v1, v5, :cond_6b

    .line 471
    invoke-virtual {v0}, Landroid/os/ServiceSpecificException;->getMessage()Ljava/lang/String;

    move-result-object v1

    const-string v5, "TriggerPostinstall"

    invoke-virtual {v1, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_6b

    move v3, v4

    :cond_6b
    if-nez v2, :cond_8b

    if-eqz v3, :cond_70

    goto :goto_8b

    .line 479
    :cond_70
    new-instance p0, Lcom/android/server/art/PreRebootDexoptJob$UpdateEngineException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Failed to trigger postinstall: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/os/ServiceSpecificException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/art/PreRebootDexoptJob$UpdateEngineException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 473
    :cond_8b
    :goto_8b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "update_engine error ignored: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/os/ServiceSpecificException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/art/AsLog;->i(Ljava/lang/String;)V

    .line 474
    monitor-enter p0

    .line 475
    :try_start_a4
    iget-object v0, p0, Lcom/android/server/art/PreRebootDexoptJob;->mCancellationSignal:Landroid/os/CancellationSignal;

    invoke-virtual {v0}, Landroid/os/CancellationSignal;->cancel()V

    .line 476
    monitor-exit p0

    :goto_aa
    return-void

    :catchall_ab
    move-exception v0

    monitor-exit p0
    :try_end_ad
    .catchall {:try_start_a4 .. :try_end_ad} :catchall_ab

    throw v0

    .line 449
    :cond_ae
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method private unscheduleLocked()V
    .registers 4

    const v0, 0x1a951f5

    .line 367
    invoke-static {v0}, Lcom/android/server/art/BackgroundDexoptJobService;->getJob(I)Lcom/android/server/art/model/ArtServiceJobInterface;

    move-result-object v1

    if-ne p0, v1, :cond_1f

    .line 372
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 374
    :try_start_d
    iget-object p0, p0, Lcom/android/server/art/PreRebootDexoptJob;->mInjector:Lcom/android/server/art/PreRebootDexoptJob$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/PreRebootDexoptJob$Injector;->getJobScheduler()Landroid/app/job/JobScheduler;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/app/job/JobScheduler;->cancel(I)V
    :try_end_16
    .catchall {:try_start_d .. :try_end_16} :catchall_1a

    .line 376
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_1a
    move-exception p0

    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 377
    throw p0

    .line 368
    :cond_1f
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "This job cannot be unscheduled"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private updateOtaSlotLocked(Ljava/lang/String;)V
    .registers 5

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_17

    .line 575
    const-string v2, "_a"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_17

    const-string v2, "_b"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_15

    goto :goto_17

    :cond_15
    move v2, v1

    goto :goto_18

    :cond_17
    :goto_17
    move v2, v0

    :goto_18
    invoke-static {v2}, Lcom/android/server/art/Utils;->check(Z)V

    .line 577
    iget-object v2, p0, Lcom/android/server/art/PreRebootDexoptJob;->mOtaSlot:Ljava/lang/String;

    if-eqz v2, :cond_29

    if-eqz p1, :cond_29

    invoke-static {v2, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_28

    goto :goto_29

    :cond_28
    move v0, v1

    :cond_29
    :goto_29
    invoke-static {v0}, Lcom/android/server/art/Utils;->check(Z)V

    .line 581
    iget-object v0, p0, Lcom/android/server/art/PreRebootDexoptJob;->mOtaSlot:Ljava/lang/String;

    if-nez v0, :cond_34

    if-eqz p1, :cond_34

    .line 582
    iput-object p1, p0, Lcom/android/server/art/PreRebootDexoptJob;->mOtaSlot:Ljava/lang/String;

    :cond_34
    return-void
.end method


# virtual methods
.method public declared-synchronized cancelAny()V
    .registers 2

    monitor-enter p0

    .line 269
    :try_start_1
    invoke-direct {p0}, Lcom/android/server/art/PreRebootDexoptJob;->cancelAnyLocked()V
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_6

    .line 270
    monitor-exit p0

    return-void

    :catchall_6
    move-exception v0

    :try_start_7
    monitor-exit p0
    :try_end_8
    .catchall {:try_start_7 .. :try_end_8} :catchall_6

    throw v0
.end method

.method public declared-synchronized cancelGiven(Ljava/util/concurrent/CompletableFuture;Z)V
    .registers 3

    monitor-enter p0

    .line 264
    :try_start_1
    invoke-direct {p0, p1, p2}, Lcom/android/server/art/PreRebootDexoptJob;->cancelGivenLocked(Ljava/util/concurrent/CompletableFuture;Z)V
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_6

    .line 265
    monitor-exit p0

    return-void

    :catchall_6
    move-exception p1

    :try_start_7
    monitor-exit p0
    :try_end_8
    .catchall {:try_start_7 .. :try_end_8} :catchall_6

    throw p1
.end method

.method public checkStagedFilesAge()Lcom/android/server/art/PreRebootDexoptJob$StagedFilesAge;
    .registers 9

    .line 645
    const-string v0, "dalvik.vm.pr_dexopt_retention"

    const/16 v1, 0x1e

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x0

    .line 646
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-long v2, v0

    invoke-static {v2, v3}, Ljava/time/Duration;->ofDays(J)Ljava/time/Duration;

    move-result-object v0

    const/4 v2, 0x0

    .line 648
    :try_start_13
    iget-object v3, p0, Lcom/android/server/art/PreRebootDexoptJob;->mInjector:Lcom/android/server/art/PreRebootDexoptJob$Injector;

    .line 649
    invoke-virtual {v3}, Lcom/android/server/art/PreRebootDexoptJob$Injector;->getArtd()Lcom/android/server/art/IArtd;

    move-result-object v3

    invoke-interface {v3}, Lcom/android/server/art/IArtd;->checkPreRebootStagedFilesStatus()Lcom/android/server/art/PreRebootStagedFilesStatus;

    move-result-object v3

    if-nez v3, :cond_20

    return-object v2

    .line 653
    :cond_20
    iget-object p0, p0, Lcom/android/server/art/PreRebootDexoptJob;->mInjector:Lcom/android/server/art/PreRebootDexoptJob$Injector;

    .line 654
    invoke-virtual {p0}, Lcom/android/server/art/PreRebootDexoptJob$Injector;->getCurrentTimeMillis()J

    move-result-wide v4

    iget-wide v6, v3, Lcom/android/server/art/PreRebootStagedFilesStatus;->createdAtMillis:J

    sub-long/2addr v4, v6

    invoke-static {v4, v5}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object p0

    .line 655
    new-instance v3, Lcom/android/server/art/PreRebootDexoptJob$StagedFilesAge;

    invoke-virtual {p0, v0}, Ljava/time/Duration;->compareTo(Ljava/time/Duration;)I

    move-result v0

    if-ltz v0, :cond_36

    const/4 v1, 0x1

    :cond_36
    invoke-direct {v3, p0, v1}, Lcom/android/server/art/PreRebootDexoptJob$StagedFilesAge;-><init>(Ljava/time/Duration;Z)V
    :try_end_39
    .catch Landroid/os/ServiceSpecificException; {:try_start_13 .. :try_end_39} :catch_3a
    .catch Landroid/os/RemoteException; {:try_start_13 .. :try_end_39} :catch_3a

    return-object v3

    :catch_3a
    move-exception p0

    .line 657
    const-string v0, "Failed to check Pre-reboot staged files status"

    invoke-static {v0, p0}, Lcom/android/server/art/AsLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v2
.end method

.method public declared-synchronized hasRunningJob()Z
    .registers 2

    monitor-enter p0

    .line 313
    :try_start_1
    iget-object v0, p0, Lcom/android/server/art/PreRebootDexoptJob;->mRunningJob:Ljava/util/concurrent/CompletableFuture;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_a

    if-eqz v0, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    monitor-exit p0

    return v0

    :catchall_a
    move-exception v0

    :try_start_b
    monitor-exit p0
    :try_end_c
    .catchall {:try_start_b .. :try_end_c} :catchall_a

    throw v0
.end method

.method public isAsyncForOta()Z
    .registers 2

    .line 613
    invoke-static {}, Lcom/android/server/art/jarjar/android/os/Flags;->updateEngineApi()Z

    move-result p0

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    .line 617
    :cond_8
    const-string p0, "dalvik.vm.pr_dexopt_async_for_ota"

    const/4 v0, 0x0

    invoke-static {p0, v0}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public notifyUpdateEngineReady()Ljava/util/concurrent/CompletableFuture;
    .registers 2

    .line 503
    monitor-enter p0

    .line 504
    :try_start_1
    iget-object v0, p0, Lcom/android/server/art/PreRebootDexoptJob;->mRunningJob:Ljava/util/concurrent/CompletableFuture;

    if-nez v0, :cond_f

    .line 505
    const-string v0, "No waiting job found"

    invoke-static {v0}, Lcom/android/server/art/AsLog;->e(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 506
    monitor-exit p0

    return-object v0

    :catchall_d
    move-exception v0

    goto :goto_1e

    .line 508
    :cond_f
    const-string v0, "update_engine finished mapping snapshots"

    invoke-static {v0}, Lcom/android/server/art/AsLog;->i(Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 509
    iput-boolean v0, p0, Lcom/android/server/art/PreRebootDexoptJob;->mIsUpdateEngineReady:Z

    .line 511
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 512
    iget-object v0, p0, Lcom/android/server/art/PreRebootDexoptJob;->mRunningJob:Ljava/util/concurrent/CompletableFuture;

    monitor-exit p0

    return-object v0

    .line 513
    :goto_1e
    monitor-exit p0
    :try_end_1f
    .catchall {:try_start_1 .. :try_end_1f} :catchall_d

    throw v0
.end method

.method public onStartJob(Lcom/android/server/art/BackgroundDexoptJobService;Landroid/app/job/JobParameters;)Z
    .registers 5

    .line 150
    iget-object v0, p0, Lcom/android/server/art/PreRebootDexoptJob;->mSerializedExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v1, Lcom/android/server/art/PreRebootDexoptJob$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/art/PreRebootDexoptJob$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/art/PreRebootDexoptJob;Lcom/android/server/art/BackgroundDexoptJobService;Landroid/app/job/JobParameters;)V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V

    const/4 p0, 0x1

    return p0
.end method

.method public declared-synchronized onStartJobImpl(Lcom/android/server/art/BackgroundDexoptJobService;Landroid/app/job/JobParameters;)V
    .registers 7

    monitor-enter p0

    .line 158
    :try_start_1
    iget-object v0, p0, Lcom/android/server/art/PreRebootDexoptJob;->mInjector:Lcom/android/server/art/PreRebootDexoptJob$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/PreRebootDexoptJob$Injector;->getJobScheduler()Landroid/app/job/JobScheduler;

    move-result-object v0

    const v1, 0x1a951f5

    invoke-virtual {v0, v1}, Landroid/app/job/JobScheduler;->getPendingJob(I)Landroid/app/job/JobInfo;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_44

    .line 160
    invoke-virtual {p2}, Landroid/app/job/JobParameters;->getExtras()Landroid/os/PersistableBundle;

    move-result-object v2

    const-string v3, "ticket"

    invoke-virtual {v2, v3}, Landroid/os/PersistableBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 161
    invoke-virtual {v0}, Landroid/app/job/JobInfo;->getExtras()Landroid/os/PersistableBundle;

    move-result-object v0

    const-string v3, "ticket"

    invoke-virtual {v0, v3}, Landroid/os/PersistableBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 160
    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2c

    goto :goto_44

    .line 167
    :cond_2c
    iput-boolean v1, p0, Lcom/android/server/art/PreRebootDexoptJob;->mIsRunningJobKnownByJobScheduler:Z

    .line 169
    new-instance v0, Lcom/android/server/art/PreRebootDexoptJob$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/server/art/PreRebootDexoptJob$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/art/PreRebootDexoptJob;Lcom/android/server/art/BackgroundDexoptJobService;Landroid/app/job/JobParameters;)V

    const/4 p1, 0x0

    .line 184
    invoke-direct {p0, v0, p1}, Lcom/android/server/art/PreRebootDexoptJob;->startLocked(Ljava/lang/Runnable;Z)Ljava/util/concurrent/CompletableFuture;

    move-result-object p1

    new-instance p2, Lcom/android/server/art/PreRebootDexoptJob$$ExternalSyntheticLambda2;

    invoke-direct {p2}, Lcom/android/server/art/PreRebootDexoptJob$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {p1, p2}, Ljava/util/concurrent/CompletableFuture;->exceptionally(Ljava/util/function/Function;)Ljava/util/concurrent/CompletableFuture;
    :try_end_40
    .catchall {:try_start_1 .. :try_end_40} :catchall_42

    .line 188
    monitor-exit p0

    return-void

    :catchall_42
    move-exception p1

    goto :goto_4c

    .line 163
    :cond_44
    :goto_44
    :try_start_44
    iget-boolean p1, p0, Lcom/android/server/art/PreRebootDexoptJob;->mIsRunningJobKnownByJobScheduler:Z

    xor-int/2addr p1, v1

    invoke-static {p1}, Lcom/android/server/art/Utils;->check(Z)V
    :try_end_4a
    .catchall {:try_start_44 .. :try_end_4a} :catchall_42

    .line 164
    monitor-exit p0

    return-void

    :goto_4c
    :try_start_4c
    monitor-exit p0
    :try_end_4d
    .catchall {:try_start_4c .. :try_end_4d} :catchall_42

    throw p1
.end method

.method public onStopJob(Landroid/app/job/JobParameters;)Z
    .registers 4

    .line 192
    iget-object v0, p0, Lcom/android/server/art/PreRebootDexoptJob;->mSerializedExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v1, Lcom/android/server/art/PreRebootDexoptJob$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0, p1}, Lcom/android/server/art/PreRebootDexoptJob$$ExternalSyntheticLambda6;-><init>(Lcom/android/server/art/PreRebootDexoptJob;Landroid/app/job/JobParameters;)V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V

    const/4 p0, 0x1

    return p0
.end method

.method public declared-synchronized onStopJobImpl(Landroid/app/job/JobParameters;)V
    .registers 3

    monitor-enter p0

    .line 199
    :try_start_1
    iget-boolean p1, p0, Lcom/android/server/art/PreRebootDexoptJob;->mIsRunningJobKnownByJobScheduler:Z

    if-eqz p1, :cond_e

    .line 200
    iget-object p1, p0, Lcom/android/server/art/PreRebootDexoptJob;->mRunningJob:Ljava/util/concurrent/CompletableFuture;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/android/server/art/PreRebootDexoptJob;->cancelGivenLocked(Ljava/util/concurrent/CompletableFuture;Z)V
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_c

    goto :goto_e

    :catchall_c
    move-exception p1

    goto :goto_10

    .line 202
    :cond_e
    :goto_e
    monitor-exit p0

    return-void

    :goto_10
    :try_start_10
    monitor-exit p0
    :try_end_11
    .catchall {:try_start_10 .. :try_end_11} :catchall_c

    throw p1
.end method

.method public onUpdateReady(Ljava/lang/String;)V
    .registers 4

    .line 213
    iget-object v0, p0, Lcom/android/server/art/PreRebootDexoptJob;->mSerializedExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v1, Lcom/android/server/art/PreRebootDexoptJob$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/android/server/art/PreRebootDexoptJob$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/art/PreRebootDexoptJob;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public declared-synchronized onUpdateReadyImpl(Ljava/lang/String;)I
    .registers 2

    monitor-enter p0

    .line 218
    :try_start_1
    invoke-direct {p0}, Lcom/android/server/art/PreRebootDexoptJob;->cancelAnyLocked()V

    .line 219
    invoke-direct {p0}, Lcom/android/server/art/PreRebootDexoptJob;->resetLocked()V

    .line 220
    invoke-direct {p0, p1}, Lcom/android/server/art/PreRebootDexoptJob;->updateOtaSlotLocked(Ljava/lang/String;)V

    .line 224
    invoke-static {}, Lcom/android/server/art/jarjar/android/os/Flags;->updateEngineApi()Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p0, Lcom/android/server/art/PreRebootDexoptJob;->mMapSnapshotsForOta:Z

    .line 225
    invoke-direct {p0}, Lcom/android/server/art/PreRebootDexoptJob;->scheduleLocked()I

    move-result p1
    :try_end_16
    .catchall {:try_start_1 .. :try_end_16} :catchall_18

    monitor-exit p0

    return p1

    :catchall_18
    move-exception p1

    :try_start_19
    monitor-exit p0
    :try_end_1a
    .catchall {:try_start_19 .. :try_end_1a} :catchall_18

    throw p1
.end method

.method public declared-synchronized onUpdateReadyStartNow(Ljava/lang/String;Z)Ljava/util/concurrent/CompletableFuture;
    .registers 6

    monitor-enter p0

    .line 239
    :try_start_1
    invoke-direct {p0}, Lcom/android/server/art/PreRebootDexoptJob;->cancelAnyLocked()V

    .line 240
    invoke-direct {p0}, Lcom/android/server/art/PreRebootDexoptJob;->resetLocked()V

    .line 241
    invoke-direct {p0, p1}, Lcom/android/server/art/PreRebootDexoptJob;->updateOtaSlotLocked(Ljava/lang/String;)V

    const/4 p1, 0x0

    if-nez p2, :cond_17

    .line 246
    invoke-static {}, Lcom/android/server/art/jarjar/android/os/Flags;->updateEngineApi()Z

    move-result v0

    if-nez v0, :cond_17

    const/4 v0, 0x1

    goto :goto_18

    :catchall_15
    move-exception p1

    goto :goto_45

    :cond_17
    move v0, p1

    :goto_18
    iput-boolean v0, p0, Lcom/android/server/art/PreRebootDexoptJob;->mMapSnapshotsForOta:Z

    .line 247
    invoke-direct {p0}, Lcom/android/server/art/PreRebootDexoptJob;->isEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_32

    .line 248
    iget-object p1, p0, Lcom/android/server/art/PreRebootDexoptJob;->mInjector:Lcom/android/server/art/PreRebootDexoptJob$Injector;

    invoke-virtual {p1}, Lcom/android/server/art/PreRebootDexoptJob$Injector;->getStatsReporter()Lcom/android/server/art/prereboot/PreRebootStatsReporter;

    move-result-object p1

    sget-object p2, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_NOT_SCHEDULED_DISABLED:Lcom/android/server/art/proto/PreRebootStats$Status;

    .line 249
    invoke-direct {p0}, Lcom/android/server/art/PreRebootDexoptJob;->isOtaUpdate()Z

    move-result v0

    .line 248
    invoke-virtual {p1, p2, v0}, Lcom/android/server/art/prereboot/PreRebootStatsReporter;->recordJobNotScheduled(Lcom/android/server/art/proto/PreRebootStats$Status;Z)V
    :try_end_30
    .catchall {:try_start_1 .. :try_end_30} :catchall_15

    .line 250
    monitor-exit p0

    return-object v1

    .line 252
    :cond_32
    :try_start_32
    iget-object v0, p0, Lcom/android/server/art/PreRebootDexoptJob;->mInjector:Lcom/android/server/art/PreRebootDexoptJob$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/PreRebootDexoptJob$Injector;->getStatsReporter()Lcom/android/server/art/prereboot/PreRebootStatsReporter;

    move-result-object v0

    invoke-direct {p0}, Lcom/android/server/art/PreRebootDexoptJob;->isOtaUpdate()Z

    move-result v2

    invoke-virtual {v0, p1, v2}, Lcom/android/server/art/prereboot/PreRebootStatsReporter;->recordJobScheduled(ZZ)V

    .line 253
    invoke-direct {p0, v1, p2}, Lcom/android/server/art/PreRebootDexoptJob;->startLocked(Ljava/lang/Runnable;Z)Ljava/util/concurrent/CompletableFuture;

    move-result-object p1
    :try_end_43
    .catchall {:try_start_32 .. :try_end_43} :catchall_15

    monitor-exit p0

    return-object p1

    :goto_45
    :try_start_45
    monitor-exit p0
    :try_end_46
    .catchall {:try_start_45 .. :try_end_46} :catchall_15

    throw p1
.end method

.method public declared-synchronized test()V
    .registers 2

    monitor-enter p0

    .line 257
    :try_start_1
    invoke-direct {p0}, Lcom/android/server/art/PreRebootDexoptJob;->cancelAnyLocked()V

    .line 258
    iget-object v0, p0, Lcom/android/server/art/PreRebootDexoptJob;->mInjector:Lcom/android/server/art/PreRebootDexoptJob$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/PreRebootDexoptJob$Injector;->getPreRebootDriver()Lcom/android/server/art/prereboot/PreRebootDriver;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/art/prereboot/PreRebootDriver;->test()V
    :try_end_d
    .catchall {:try_start_1 .. :try_end_d} :catchall_f

    .line 259
    monitor-exit p0

    return-void

    :catchall_f
    move-exception v0

    :try_start_10
    monitor-exit p0
    :try_end_11
    .catchall {:try_start_10 .. :try_end_11} :catchall_f

    throw v0
.end method

.method public declared-synchronized waitForRunningJob()V
    .registers 3

    monitor-enter p0

    .line 302
    :goto_1
    :try_start_1
    iget-object v0, p0, Lcom/android/server/art/PreRebootDexoptJob;->mRunningJob:Ljava/util/concurrent/CompletableFuture;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_9

    if-eqz v0, :cond_12

    .line 304
    :try_start_5
    invoke-virtual {p0}, Ljava/lang/Object;->wait()V
    :try_end_8
    .catch Ljava/lang/InterruptedException; {:try_start_5 .. :try_end_8} :catch_b
    .catchall {:try_start_5 .. :try_end_8} :catchall_9

    goto :goto_1

    :catchall_9
    move-exception v0

    goto :goto_14

    :catch_b
    move-exception v0

    .line 306
    :try_start_c
    const-string v1, "Interrupted"

    invoke-static {v1, v0}, Lcom/android/server/art/AsLog;->wtf(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_11
    .catchall {:try_start_c .. :try_end_11} :catchall_9

    goto :goto_1

    .line 309
    :cond_12
    monitor-exit p0

    return-void

    :goto_14
    :try_start_14
    monitor-exit p0
    :try_end_15
    .catchall {:try_start_14 .. :try_end_15} :catchall_9

    throw v0
.end method
