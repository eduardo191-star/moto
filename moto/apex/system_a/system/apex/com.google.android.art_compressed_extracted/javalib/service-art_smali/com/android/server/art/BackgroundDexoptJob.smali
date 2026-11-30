.class public Lcom/android/server/art/BackgroundDexoptJob;
.super Ljava/lang/Object;
.source "BackgroundDexoptJob.java"

# interfaces
.implements Lcom/android/server/art/model/ArtServiceJobInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/art/BackgroundDexoptJob$Injector;,
        Lcom/android/server/art/BackgroundDexoptJob$JobType;,
        Lcom/android/server/art/BackgroundDexoptJob$CompletedResult;,
        Lcom/android/server/art/BackgroundDexoptJob$FatalErrorResult;,
        Lcom/android/server/art/BackgroundDexoptJob$Result;
    }
.end annotation


# static fields
.field public static final JOB_INTERVAL_MS:J


# instance fields
.field private mCancellationSignal:Landroid/os/CancellationSignal;

.field private final mInjector:Lcom/android/server/art/BackgroundDexoptJob$Injector;

.field private mJobLastFinishedAtMillis:J

.field private mJobScheduledAtMillis:J

.field private mLastStopReason:Ljava/util/Optional;

.field private mRunningJob:Ljava/util/concurrent/CompletableFuture;


# direct methods
.method public static synthetic $r8$lambda$TQ-NpmSN2uFJJM_aAHosO9YepxI(Lcom/android/server/art/BackgroundDexoptJob;Lcom/android/server/art/BackgroundDexoptJob$JobType;JLcom/android/server/art/BackgroundDexoptJobService;Landroid/app/job/JobParameters;Lcom/android/server/art/BackgroundDexoptJob$Result;)V
    .registers 7

    .line 0
    invoke-direct/range {p0 .. p6}, Lcom/android/server/art/BackgroundDexoptJob;->lambda$onStartJob$0(Lcom/android/server/art/BackgroundDexoptJob$JobType;JLcom/android/server/art/BackgroundDexoptJobService;Landroid/app/job/JobParameters;Lcom/android/server/art/BackgroundDexoptJob$Result;)V

    return-void
.end method

.method public static synthetic $r8$lambda$WqWymiWTjTlt4ePjROFyp18CMUQ(Lcom/android/server/art/model/Config$Callback;Landroid/app/job/JobInfo$Builder;)V
    .registers 2

    .line 181
    invoke-virtual {p0}, Lcom/android/server/art/model/Config$Callback;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/art/ArtManagerLocal$ScheduleBackgroundDexoptJobCallback;

    invoke-interface {p0, p1}, Lcom/android/server/art/ArtManagerLocal$ScheduleBackgroundDexoptJobCallback;->onOverrideJobInfo(Landroid/app/job/JobInfo$Builder;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ekEeME7CmSg4EiT8-7ol8Ia307g(Ljava/util/Map;ILjava/util/Map;Lcom/android/server/art/model/OperationProgress;)V
    .registers 6

    .line 262
    invoke-virtual {p3}, Lcom/android/server/art/model/OperationProgress;->getTotal()I

    move-result v0

    if-nez v0, :cond_14

    .line 263
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-wide/16 p2, 0x0

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 264
    :cond_14
    invoke-virtual {p3}, Lcom/android/server/art/model/OperationProgress;->getCurrent()I

    move-result v0

    if-nez v0, :cond_2a

    .line 265
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {p2, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 266
    :cond_2a
    invoke-virtual {p3}, Lcom/android/server/art/model/OperationProgress;->getCurrent()I

    move-result v0

    invoke-virtual {p3}, Lcom/android/server/art/model/OperationProgress;->getTotal()I

    move-result p3

    if-ne v0, p3, :cond_52

    .line 268
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide p1

    sub-long/2addr v0, p1

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    .line 267
    invoke-interface {p0, p3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_52
    return-void
.end method

.method public static synthetic $r8$lambda$xyLztQkJ3wpwDrMl0ilArv7JxyM(Lcom/android/server/art/BackgroundDexoptJob;Lcom/android/server/art/BackgroundDexoptJob$JobType;)Lcom/android/server/art/BackgroundDexoptJob$Result;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/art/BackgroundDexoptJob;->lambda$start$2(Lcom/android/server/art/BackgroundDexoptJob$JobType;)Lcom/android/server/art/BackgroundDexoptJob$Result;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 71
    sget-object v0, Ljava/util/concurrent/TimeUnit;->DAYS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v0

    sput-wide v0, Lcom/android/server/art/BackgroundDexoptJob;->JOB_INTERVAL_MS:J

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/server/art/ArtManagerLocal;Lcom/android/server/art/model/Config;)V
    .registers 5

    .line 96
    new-instance v0, Lcom/android/server/art/BackgroundDexoptJob$Injector;

    invoke-direct {v0, p1, p2, p3}, Lcom/android/server/art/BackgroundDexoptJob$Injector;-><init>(Landroid/content/Context;Lcom/android/server/art/ArtManagerLocal;Lcom/android/server/art/model/Config;)V

    invoke-direct {p0, v0}, Lcom/android/server/art/BackgroundDexoptJob;-><init>(Lcom/android/server/art/BackgroundDexoptJob$Injector;)V

    return-void
.end method

.method public constructor <init>(Lcom/android/server/art/BackgroundDexoptJob$Injector;)V
    .registers 4

    .line 100
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 75
    iput-object v0, p0, Lcom/android/server/art/BackgroundDexoptJob;->mRunningJob:Ljava/util/concurrent/CompletableFuture;

    .line 76
    iput-object v0, p0, Lcom/android/server/art/BackgroundDexoptJob;->mCancellationSignal:Landroid/os/CancellationSignal;

    .line 77
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/art/BackgroundDexoptJob;->mLastStopReason:Ljava/util/Optional;

    const-wide/16 v0, 0x0

    .line 84
    iput-wide v0, p0, Lcom/android/server/art/BackgroundDexoptJob;->mJobScheduledAtMillis:J

    .line 92
    iput-wide v0, p0, Lcom/android/server/art/BackgroundDexoptJob;->mJobLastFinishedAtMillis:J

    .line 101
    iput-object p1, p0, Lcom/android/server/art/BackgroundDexoptJob;->mInjector:Lcom/android/server/art/BackgroundDexoptJob$Injector;

    return-void
.end method

.method private cleanupLegacyDexoptFiles()V
    .registers 3

    .line 299
    new-instance p0, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getDataDirectory()Ljava/io/File;

    move-result-object v0

    const-string v1, "system/package-dex-usage.list"

    invoke-direct {p0, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 300
    invoke-static {}, Lcom/android/server/art/ArtShellCommand$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result p0

    const v0, 0x36ee81

    if-lt p0, v0, :cond_25

    .line 301
    new-instance p0, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getDataDirectory()Ljava/io/File;

    move-result-object v0

    const-string v1, "system/package-cstats.list"

    invoke-direct {p0, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    :cond_25
    return-void
.end method

.method private synthetic lambda$onStartJob$0(Lcom/android/server/art/BackgroundDexoptJob$JobType;JLcom/android/server/art/BackgroundDexoptJobService;Landroid/app/job/JobParameters;Lcom/android/server/art/BackgroundDexoptJob$Result;)V
    .registers 9

    .line 114
    sget-object v0, Lcom/android/server/art/BackgroundDexoptJob$JobType;->BG_DEXOPT:Lcom/android/server/art/BackgroundDexoptJob$JobType;

    const/4 v1, 0x0

    if-ne p1, v0, :cond_2c

    .line 116
    :try_start_5
    invoke-direct {p0, p6, p2, p3}, Lcom/android/server/art/BackgroundDexoptJob;->writeStats(Lcom/android/server/art/BackgroundDexoptJob$Result;J)V
    :try_end_8
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_8} :catch_9

    goto :goto_f

    :catch_9
    move-exception p1

    .line 119
    const-string p2, "Failed to write stats"

    invoke-static {p2, p1}, Lcom/android/server/art/AsLog;->wtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 126
    :goto_f
    instance-of p1, p6, Lcom/android/server/art/BackgroundDexoptJob$CompletedResult;

    if-eqz p1, :cond_1c

    check-cast p6, Lcom/android/server/art/BackgroundDexoptJob$CompletedResult;

    .line 127
    invoke-virtual {p6}, Lcom/android/server/art/BackgroundDexoptJob$CompletedResult;->isCancelled()Z

    move-result p1

    if-eqz p1, :cond_1c

    const/4 v1, 0x1

    .line 129
    :cond_1c
    monitor-enter p0

    if-nez v1, :cond_28

    .line 131
    :try_start_1f
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/android/server/art/BackgroundDexoptJob;->mJobLastFinishedAtMillis:J

    goto :goto_28

    :catchall_26
    move-exception p1

    goto :goto_2a

    .line 133
    :cond_28
    :goto_28
    monitor-exit p0

    goto :goto_2c

    :goto_2a
    monitor-exit p0
    :try_end_2b
    .catchall {:try_start_1f .. :try_end_2b} :catchall_26

    throw p1

    .line 137
    :cond_2c
    :goto_2c
    invoke-virtual {p4, p5, v1}, Landroid/app/job/JobService;->jobFinished(Landroid/app/job/JobParameters;Z)V

    return-void
.end method

.method private synthetic lambda$start$2(Lcom/android/server/art/BackgroundDexoptJob$JobType;)Lcom/android/server/art/BackgroundDexoptJob$Result;
    .registers 6

    const/4 v0, 0x0

    .line 223
    :try_start_1
    new-instance v1, Lcom/android/server/art/Utils$TracingWithTimingLogging;

    invoke-static {}, Lcom/android/server/art/AsLog;->getTag()Ljava/lang/String;

    move-result-object v2

    const-string v3, "jobExecution"

    invoke-direct {v1, v2, v3}, Lcom/android/server/art/Utils$TracingWithTimingLogging;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_c
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_c} :catch_21
    .catchall {:try_start_1 .. :try_end_c} :catchall_1f

    .line 224
    :try_start_c
    iget-object v2, p0, Lcom/android/server/art/BackgroundDexoptJob;->mCancellationSignal:Landroid/os/CancellationSignal;

    invoke-direct {p0, p1, v2}, Lcom/android/server/art/BackgroundDexoptJob;->run(Lcom/android/server/art/BackgroundDexoptJob$JobType;Landroid/os/CancellationSignal;)Lcom/android/server/art/BackgroundDexoptJob$CompletedResult;

    move-result-object p1
    :try_end_12
    .catchall {:try_start_c .. :try_end_12} :catchall_23

    .line 225
    :try_start_12
    invoke-virtual {v1}, Lcom/android/server/art/Utils$TracingWithTimingLogging;->close()V
    :try_end_15
    .catch Ljava/lang/RuntimeException; {:try_start_12 .. :try_end_15} :catch_21
    .catchall {:try_start_12 .. :try_end_15} :catchall_1f

    .line 229
    monitor-enter p0

    .line 230
    :try_start_16
    iput-object v0, p0, Lcom/android/server/art/BackgroundDexoptJob;->mRunningJob:Ljava/util/concurrent/CompletableFuture;

    .line 231
    iput-object v0, p0, Lcom/android/server/art/BackgroundDexoptJob;->mCancellationSignal:Landroid/os/CancellationSignal;

    .line 232
    monitor-exit p0

    return-object p1

    :catchall_1c
    move-exception p1

    monitor-exit p0
    :try_end_1e
    .catchall {:try_start_16 .. :try_end_1e} :catchall_1c

    throw p1

    :catchall_1f
    move-exception p1

    goto :goto_41

    :catch_21
    move-exception p1

    goto :goto_2d

    :catchall_23
    move-exception p1

    .line 223
    :try_start_24
    invoke-virtual {v1}, Lcom/android/server/art/Utils$TracingWithTimingLogging;->close()V
    :try_end_27
    .catchall {:try_start_24 .. :try_end_27} :catchall_28

    goto :goto_2c

    :catchall_28
    move-exception v1

    :try_start_29
    invoke-virtual {p1, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2c
    throw p1
    :try_end_2d
    .catch Ljava/lang/RuntimeException; {:try_start_29 .. :try_end_2d} :catch_21
    .catchall {:try_start_29 .. :try_end_2d} :catchall_1f

    .line 226
    :goto_2d
    :try_start_2d
    const-string v1, "Fatal error"

    invoke-static {v1, p1}, Lcom/android/server/art/AsLog;->wtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 227
    new-instance p1, Lcom/android/server/art/BackgroundDexoptJob$FatalErrorResult;

    invoke-direct {p1}, Lcom/android/server/art/BackgroundDexoptJob$FatalErrorResult;-><init>()V
    :try_end_37
    .catchall {:try_start_2d .. :try_end_37} :catchall_1f

    .line 229
    monitor-enter p0

    .line 230
    :try_start_38
    iput-object v0, p0, Lcom/android/server/art/BackgroundDexoptJob;->mRunningJob:Ljava/util/concurrent/CompletableFuture;

    .line 231
    iput-object v0, p0, Lcom/android/server/art/BackgroundDexoptJob;->mCancellationSignal:Landroid/os/CancellationSignal;

    .line 232
    monitor-exit p0

    return-object p1

    :catchall_3e
    move-exception p1

    monitor-exit p0
    :try_end_40
    .catchall {:try_start_38 .. :try_end_40} :catchall_3e

    throw p1

    .line 229
    :goto_41
    monitor-enter p0

    .line 230
    :try_start_42
    iput-object v0, p0, Lcom/android/server/art/BackgroundDexoptJob;->mRunningJob:Ljava/util/concurrent/CompletableFuture;

    .line 231
    iput-object v0, p0, Lcom/android/server/art/BackgroundDexoptJob;->mCancellationSignal:Landroid/os/CancellationSignal;

    .line 232
    monitor-exit p0
    :try_end_47
    .catchall {:try_start_42 .. :try_end_47} :catchall_48

    .line 233
    throw p1

    :catchall_48
    move-exception p1

    .line 232
    :try_start_49
    monitor-exit p0
    :try_end_4a
    .catchall {:try_start_49 .. :try_end_4a} :catchall_48

    throw p1
.end method

.method private run(Lcom/android/server/art/BackgroundDexoptJob$JobType;Landroid/os/CancellationSignal;)Lcom/android/server/art/BackgroundDexoptJob$CompletedResult;
    .registers 11

    .line 257
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 258
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 259
    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    .line 260
    sget-object v2, Lcom/android/server/art/model/ArtFlags;->BATCH_DEXOPT_PASSES:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_15
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 261
    new-instance v5, Lcom/android/server/art/BackgroundDexoptJob$$ExternalSyntheticLambda3;

    invoke-direct {v5, v1, v4, v0}, Lcom/android/server/art/BackgroundDexoptJob$$ExternalSyntheticLambda3;-><init>(Ljava/util/Map;ILjava/util/Map;)V

    invoke-interface {v7, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_15

    .line 274
    :cond_2e
    iget-object v0, p0, Lcom/android/server/art/BackgroundDexoptJob;->mInjector:Lcom/android/server/art/BackgroundDexoptJob$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/BackgroundDexoptJob$Injector;->getPackageManagerLocal()Lcom/android/server/pm/PackageManagerLocal;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/server/pm/PackageManagerLocal;->withFilteredSnapshot()Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;

    move-result-object v3

    .line 275
    :try_start_38
    iget-object v0, p0, Lcom/android/server/art/BackgroundDexoptJob;->mInjector:Lcom/android/server/art/BackgroundDexoptJob$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/BackgroundDexoptJob$Injector;->getArtManagerLocal()Lcom/android/server/art/ArtManagerLocal;

    move-result-object v2

    .line 276
    invoke-virtual {p1}, Lcom/android/server/art/BackgroundDexoptJob$JobType;->getReason()Ljava/lang/String;

    move-result-object v4

    new-instance v6, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda1;

    invoke-direct {v6}, Lcom/android/server/art/ArtManagerLocal$$ExternalSyntheticLambda1;-><init>()V

    move-object v5, p2

    .line 275
    invoke-virtual/range {v2 .. v7}, Lcom/android/server/art/ArtManagerLocal;->dexoptPackages(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Ljava/util/Map;)Ljava/util/Map;

    move-result-object p2
    :try_end_4c
    .catchall {:try_start_38 .. :try_end_4c} :catchall_9c

    if-eqz v3, :cond_51

    .line 277
    invoke-interface {v3}, Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;->close()V

    .line 281
    :cond_51
    sget-object v0, Lcom/android/server/art/BackgroundDexoptJob$JobType;->BG_DEXOPT:Lcom/android/server/art/BackgroundDexoptJob$JobType;

    if-ne p1, v0, :cond_97

    invoke-virtual {v5}, Landroid/os/CancellationSignal;->isCanceled()Z

    move-result p1

    if-nez p1, :cond_97

    .line 289
    iget-object p1, p0, Lcom/android/server/art/BackgroundDexoptJob;->mInjector:Lcom/android/server/art/BackgroundDexoptJob$Injector;

    invoke-virtual {p1}, Lcom/android/server/art/BackgroundDexoptJob$Injector;->getPackageManagerLocal()Lcom/android/server/pm/PackageManagerLocal;

    move-result-object p1

    invoke-interface {p1}, Lcom/android/server/pm/PackageManagerLocal;->withFilteredSnapshot()Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;

    move-result-object p1

    .line 290
    :try_start_65
    iget-object v0, p0, Lcom/android/server/art/BackgroundDexoptJob;->mInjector:Lcom/android/server/art/BackgroundDexoptJob$Injector;

    invoke-virtual {v0}, Lcom/android/server/art/BackgroundDexoptJob$Injector;->getArtManagerLocal()Lcom/android/server/art/ArtManagerLocal;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/server/art/ArtManagerLocal;->cleanup(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;)J

    move-result-wide v2

    .line 291
    const-string v0, "Freed %d bytes"

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/art/AsLog;->i(Ljava/lang/String;)V
    :try_end_80
    .catchall {:try_start_65 .. :try_end_80} :catchall_89

    if-eqz p1, :cond_85

    .line 292
    invoke-interface {p1}, Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;->close()V

    .line 293
    :cond_85
    invoke-direct {p0}, Lcom/android/server/art/BackgroundDexoptJob;->cleanupLegacyDexoptFiles()V

    goto :goto_97

    :catchall_89
    move-exception v0

    move-object p0, v0

    if-eqz p1, :cond_96

    .line 289
    :try_start_8d
    invoke-interface {p1}, Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;->close()V
    :try_end_90
    .catchall {:try_start_8d .. :try_end_90} :catchall_91

    goto :goto_96

    :catchall_91
    move-exception v0

    move-object p1, v0

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_96
    :goto_96
    throw p0

    .line 295
    :cond_97
    :goto_97
    invoke-static {p2, v1}, Lcom/android/server/art/BackgroundDexoptJob$CompletedResult;->create(Ljava/util/Map;Ljava/util/Map;)Lcom/android/server/art/BackgroundDexoptJob$CompletedResult;

    move-result-object p0

    return-object p0

    :catchall_9c
    move-exception v0

    move-object p0, v0

    if-eqz v3, :cond_a9

    .line 274
    :try_start_a0
    invoke-interface {v3}, Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;->close()V
    :try_end_a3
    .catchall {:try_start_a0 .. :try_end_a3} :catchall_a4

    goto :goto_a9

    :catchall_a4
    move-exception v0

    move-object p1, v0

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_a9
    :goto_a9
    throw p0
.end method

.method private writeStats(Lcom/android/server/art/BackgroundDexoptJob$Result;J)V
    .registers 12

    .line 314
    monitor-enter p0

    .line 315
    :try_start_1
    iget-object v0, p0, Lcom/android/server/art/BackgroundDexoptJob;->mLastStopReason:Ljava/util/Optional;

    .line 316
    iget-wide v1, p0, Lcom/android/server/art/BackgroundDexoptJob;->mJobScheduledAtMillis:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    const/4 v2, 0x0

    const/4 v5, 0x1

    if-lez v1, :cond_f

    move v1, v5

    goto :goto_10

    :cond_f
    move v1, v2

    :goto_10
    invoke-static {v1}, Lcom/android/server/art/Utils;->check(Z)V

    .line 317
    iget-wide v6, p0, Lcom/android/server/art/BackgroundDexoptJob;->mJobLastFinishedAtMillis:J

    cmp-long v1, v6, v3

    if-nez v1, :cond_1a

    move v2, v5

    :cond_1a
    if-eqz v2, :cond_22

    .line 318
    iget-wide v3, p0, Lcom/android/server/art/BackgroundDexoptJob;->mJobScheduledAtMillis:J

    sub-long/2addr p2, v3

    goto :goto_23

    :catchall_20
    move-exception p1

    goto :goto_36

    :cond_22
    sub-long/2addr p2, v6

    .line 320
    :goto_23
    monitor-exit p0
    :try_end_24
    .catchall {:try_start_1 .. :try_end_24} :catchall_20

    .line 321
    instance-of p0, p1, Lcom/android/server/art/BackgroundDexoptJob$CompletedResult;

    if-eqz p0, :cond_2e

    check-cast p1, Lcom/android/server/art/BackgroundDexoptJob$CompletedResult;

    .line 322
    invoke-static {p1, v0, v2, p2, p3}, Lcom/android/server/art/BackgroundDexoptJobStatsReporter;->reportSuccess(Lcom/android/server/art/BackgroundDexoptJob$CompletedResult;Ljava/util/Optional;ZJ)V

    return-void

    .line 324
    :cond_2e
    instance-of p0, p1, Lcom/android/server/art/BackgroundDexoptJob$FatalErrorResult;

    if-eqz p0, :cond_35

    .line 325
    invoke-static {v2, p2, p3}, Lcom/android/server/art/BackgroundDexoptJobStatsReporter;->reportFailure(ZJ)V

    :cond_35
    return-void

    .line 320
    :goto_36
    :try_start_36
    monitor-exit p0
    :try_end_37
    .catchall {:try_start_36 .. :try_end_37} :catchall_20

    throw p1
.end method


# virtual methods
.method public declared-synchronized cancel()V
    .registers 2

    monitor-enter p0

    .line 239
    :try_start_1
    iget-object v0, p0, Lcom/android/server/art/BackgroundDexoptJob;->mRunningJob:Ljava/util/concurrent/CompletableFuture;

    if-nez v0, :cond_e

    .line 240
    const-string v0, "Job is not running"

    invoke-static {v0}, Lcom/android/server/art/AsLog;->i(Ljava/lang/String;)V
    :try_end_a
    .catchall {:try_start_1 .. :try_end_a} :catchall_c

    .line 241
    monitor-exit p0

    return-void

    :catchall_c
    move-exception v0

    goto :goto_1a

    .line 244
    :cond_e
    :try_start_e
    iget-object v0, p0, Lcom/android/server/art/BackgroundDexoptJob;->mCancellationSignal:Landroid/os/CancellationSignal;

    invoke-virtual {v0}, Landroid/os/CancellationSignal;->cancel()V

    .line 245
    const-string v0, "Job cancelled"

    invoke-static {v0}, Lcom/android/server/art/AsLog;->i(Ljava/lang/String;)V
    :try_end_18
    .catchall {:try_start_e .. :try_end_18} :catchall_c

    .line 246
    monitor-exit p0

    return-void

    :goto_1a
    :try_start_1a
    monitor-exit p0
    :try_end_1b
    .catchall {:try_start_1a .. :try_end_1b} :catchall_c

    throw v0
.end method

.method public declared-synchronized get()Ljava/util/concurrent/CompletableFuture;
    .registers 2

    monitor-enter p0

    .line 250
    :try_start_1
    iget-object v0, p0, Lcom/android/server/art/BackgroundDexoptJob;->mRunningJob:Ljava/util/concurrent/CompletableFuture;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return-object v0

    :catchall_5
    move-exception v0

    :try_start_6
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_6 .. :try_end_7} :catchall_5

    throw v0
.end method

.method public onStartJob(Lcom/android/server/art/BackgroundDexoptJobService;Landroid/app/job/JobParameters;)Z
    .registers 11

    .line 109
    invoke-virtual {p2}, Landroid/app/job/JobParameters;->getJobId()I

    move-result v0

    invoke-static {v0}, Lcom/android/server/art/BackgroundDexoptJob$JobType;->fromJobId(I)Lcom/android/server/art/BackgroundDexoptJob$JobType;

    move-result-object v3

    .line 110
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    .line 111
    invoke-virtual {p0, v3}, Lcom/android/server/art/BackgroundDexoptJob;->start(Lcom/android/server/art/BackgroundDexoptJob$JobType;)Ljava/util/concurrent/CompletableFuture;

    move-result-object v0

    new-instance v1, Lcom/android/server/art/BackgroundDexoptJob$$ExternalSyntheticLambda0;

    move-object v2, p0

    move-object v6, p1

    move-object v7, p2

    invoke-direct/range {v1 .. v7}, Lcom/android/server/art/BackgroundDexoptJob$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/art/BackgroundDexoptJob;Lcom/android/server/art/BackgroundDexoptJob$JobType;JLcom/android/server/art/BackgroundDexoptJobService;Landroid/app/job/JobParameters;)V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/CompletableFuture;->thenAcceptAsync(Ljava/util/function/Consumer;)Ljava/util/concurrent/CompletableFuture;

    const/4 p0, 0x1

    return p0
.end method

.method public onStopJob(Landroid/app/job/JobParameters;)Z
    .registers 2

    .line 146
    monitor-enter p0

    .line 147
    :try_start_1
    invoke-virtual {p1}, Landroid/app/job/JobParameters;->getStopReason()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/art/BackgroundDexoptJob;->mLastStopReason:Ljava/util/Optional;

    .line 148
    monitor-exit p0
    :try_end_10
    .catchall {:try_start_1 .. :try_end_10} :catchall_15

    .line 149
    invoke-virtual {p0}, Lcom/android/server/art/BackgroundDexoptJob;->cancel()V

    const/4 p0, 0x1

    return p0

    :catchall_15
    move-exception p1

    .line 148
    :try_start_16
    monitor-exit p0
    :try_end_17
    .catchall {:try_start_16 .. :try_end_17} :catchall_15

    throw p1
.end method

.method public schedule(Lcom/android/server/art/BackgroundDexoptJob$JobType;)I
    .registers 9

    .line 156
    invoke-virtual {p1}, Lcom/android/server/art/BackgroundDexoptJob$JobType;->getJobId()I

    move-result v0

    invoke-static {v0}, Lcom/android/server/art/BackgroundDexoptJobService;->getJob(I)Lcom/android/server/art/model/ArtServiceJobInterface;

    move-result-object v0

    if-ne p0, v0, :cond_90

    .line 160
    const-string v0, "pm.dexopt.disable_bg_dexopt"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 161
    const-string p0, "Job is disabled by system property \'pm.dexopt.disable_bg_dexopt\'"

    invoke-static {p0}, Lcom/android/server/art/AsLog;->i(Ljava/lang/String;)V

    const/4 p0, 0x2

    return p0

    .line 166
    :cond_1a
    new-instance v0, Landroid/app/job/JobInfo$Builder;

    .line 168
    invoke-virtual {p1}, Lcom/android/server/art/BackgroundDexoptJob$JobType;->getJobId()I

    move-result v2

    new-instance v3, Landroid/content/ComponentName;

    const-string v4, "android"

    const-class v5, Lcom/android/server/art/BackgroundDexoptJobService;

    .line 170
    invoke-virtual {v5}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v0, v2, v3}, Landroid/app/job/JobInfo$Builder;-><init>(ILandroid/content/ComponentName;)V

    const/4 v2, 0x1

    .line 171
    invoke-virtual {v0, v2}, Landroid/app/job/JobInfo$Builder;->setRequiresCharging(Z)Landroid/app/job/JobInfo$Builder;

    move-result-object v0

    .line 172
    invoke-virtual {v0, v2}, Landroid/app/job/JobInfo$Builder;->setRequiresBatteryNotLow(Z)Landroid/app/job/JobInfo$Builder;

    move-result-object v0

    .line 174
    sget-object v3, Lcom/android/server/art/BackgroundDexoptJob$JobType;->BG_DEXOPT:Lcom/android/server/art/BackgroundDexoptJob$JobType;

    if-ne p1, v3, :cond_5e

    .line 175
    invoke-virtual {v0, v2}, Landroid/app/job/JobInfo$Builder;->setRequiresDeviceIdle(Z)Landroid/app/job/JobInfo$Builder;

    move-result-object v4

    sget-wide v5, Lcom/android/server/art/BackgroundDexoptJob;->JOB_INTERVAL_MS:J

    invoke-virtual {v4, v5, v6}, Landroid/app/job/JobInfo$Builder;->setPeriodic(J)Landroid/app/job/JobInfo$Builder;

    .line 177
    iget-object v4, p0, Lcom/android/server/art/BackgroundDexoptJob;->mInjector:Lcom/android/server/art/BackgroundDexoptJob$Injector;

    .line 178
    invoke-virtual {v4}, Lcom/android/server/art/BackgroundDexoptJob$Injector;->getConfig()Lcom/android/server/art/model/Config;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/server/art/model/Config;->getScheduleBackgroundDexoptJobCallback()Lcom/android/server/art/model/Config$Callback;

    move-result-object v4

    if-eqz v4, :cond_5e

    .line 181
    invoke-virtual {v4}, Lcom/android/server/art/model/Config$Callback;->executor()Ljava/util/concurrent/Executor;

    move-result-object v5

    new-instance v6, Lcom/android/server/art/BackgroundDexoptJob$$ExternalSyntheticLambda2;

    invoke-direct {v6, v4, v0}, Lcom/android/server/art/BackgroundDexoptJob$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/art/model/Config$Callback;Landroid/app/job/JobInfo$Builder;)V

    .line 180
    invoke-static {v5, v6}, Lcom/android/server/art/Utils;->executeAndWait(Ljava/util/concurrent/Executor;Ljava/lang/Runnable;)V

    .line 185
    :cond_5e
    invoke-virtual {v0}, Landroid/app/job/JobInfo$Builder;->build()Landroid/app/job/JobInfo;

    move-result-object v0

    .line 186
    invoke-virtual {v0}, Landroid/app/job/JobInfo;->isRequireStorageNotLow()Z

    move-result v4

    if-nez v4, :cond_88

    if-ne p1, v3, :cond_7a

    .line 193
    monitor-enter p0

    .line 194
    :try_start_6b
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    iput-wide v3, p0, Lcom/android/server/art/BackgroundDexoptJob;->mJobScheduledAtMillis:J

    const-wide/16 v3, 0x0

    .line 195
    iput-wide v3, p0, Lcom/android/server/art/BackgroundDexoptJob;->mJobLastFinishedAtMillis:J

    .line 196
    monitor-exit p0

    goto :goto_7a

    :catchall_77
    move-exception p1

    monitor-exit p0
    :try_end_79
    .catchall {:try_start_6b .. :try_end_79} :catchall_77

    throw p1

    .line 199
    :cond_7a
    :goto_7a
    iget-object p0, p0, Lcom/android/server/art/BackgroundDexoptJob;->mInjector:Lcom/android/server/art/BackgroundDexoptJob$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/BackgroundDexoptJob$Injector;->getJobScheduler()Landroid/app/job/JobScheduler;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/app/job/JobScheduler;->schedule(Landroid/app/job/JobInfo;)I

    move-result p0

    if-ne p0, v2, :cond_87

    return v1

    :cond_87
    return v2

    .line 189
    :cond_88
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "\'setRequiresStorageNotLow\' must not be set"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 157
    :cond_90
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "This job cannot be scheduled"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public declared-synchronized start(Lcom/android/server/art/BackgroundDexoptJob$JobType;)Ljava/util/concurrent/CompletableFuture;
    .registers 3

    monitor-enter p0

    .line 215
    :try_start_1
    iget-object v0, p0, Lcom/android/server/art/BackgroundDexoptJob;->mRunningJob:Ljava/util/concurrent/CompletableFuture;

    if-eqz v0, :cond_10

    .line 216
    const-string p1, "Job is already running"

    invoke-static {p1}, Lcom/android/server/art/AsLog;->i(Ljava/lang/String;)V

    .line 217
    iget-object p1, p0, Lcom/android/server/art/BackgroundDexoptJob;->mRunningJob:Ljava/util/concurrent/CompletableFuture;
    :try_end_c
    .catchall {:try_start_1 .. :try_end_c} :catchall_e

    monitor-exit p0

    return-object p1

    :catchall_e
    move-exception p1

    goto :goto_2f

    .line 220
    :cond_10
    :try_start_10
    new-instance v0, Landroid/os/CancellationSignal;

    invoke-direct {v0}, Landroid/os/CancellationSignal;-><init>()V

    iput-object v0, p0, Lcom/android/server/art/BackgroundDexoptJob;->mCancellationSignal:Landroid/os/CancellationSignal;

    .line 221
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/art/BackgroundDexoptJob;->mLastStopReason:Ljava/util/Optional;

    .line 222
    new-instance v0, Ljava/util/concurrent/CompletableFuture;

    invoke-direct {v0}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    new-instance v0, Lcom/android/server/art/BackgroundDexoptJob$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1}, Lcom/android/server/art/BackgroundDexoptJob$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/art/BackgroundDexoptJob;Lcom/android/server/art/BackgroundDexoptJob$JobType;)V

    invoke-static {v0}, Ljava/util/concurrent/CompletableFuture;->supplyAsync(Ljava/util/function/Supplier;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/art/BackgroundDexoptJob;->mRunningJob:Ljava/util/concurrent/CompletableFuture;
    :try_end_2d
    .catchall {:try_start_10 .. :try_end_2d} :catchall_e

    .line 235
    monitor-exit p0

    return-object p1

    :goto_2f
    :try_start_2f
    monitor-exit p0
    :try_end_30
    .catchall {:try_start_2f .. :try_end_30} :catchall_e

    throw p1
.end method

.method public unschedule(Lcom/android/server/art/BackgroundDexoptJob$JobType;)V
    .registers 3

    .line 206
    invoke-virtual {p1}, Lcom/android/server/art/BackgroundDexoptJob$JobType;->getJobId()I

    move-result v0

    invoke-static {v0}, Lcom/android/server/art/BackgroundDexoptJobService;->getJob(I)Lcom/android/server/art/model/ArtServiceJobInterface;

    move-result-object v0

    if-ne p0, v0, :cond_18

    .line 210
    iget-object p0, p0, Lcom/android/server/art/BackgroundDexoptJob;->mInjector:Lcom/android/server/art/BackgroundDexoptJob$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/BackgroundDexoptJob$Injector;->getJobScheduler()Landroid/app/job/JobScheduler;

    move-result-object p0

    invoke-virtual {p1}, Lcom/android/server/art/BackgroundDexoptJob$JobType;->getJobId()I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/app/job/JobScheduler;->cancel(I)V

    return-void

    .line 207
    :cond_18
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "This job cannot be unscheduled"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
