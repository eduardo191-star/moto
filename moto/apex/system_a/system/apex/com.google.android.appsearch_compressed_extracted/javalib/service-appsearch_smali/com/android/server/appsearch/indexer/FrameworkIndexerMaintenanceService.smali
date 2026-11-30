.class public Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceService;
.super Landroid/app/job/JobService;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field public static final EXTRA_USER_ID:Ljava/lang/String; = "user_id"

.field public static final INDEXER_TYPE:Ljava/lang/String; = "indexer_type"


# instance fields
.field private final mExecutor:Ljava/util/concurrent/Executor;

.field private final mSignals:Ljava/util/Map;


# direct methods
.method public constructor <init>()V
    .registers 10

    .line 1
    invoke-direct {p0}, Landroid/app/job/JobService;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Landroid/util/ArrayMap;

    .line 5
    .line 6
    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceService;->mSignals:Ljava/util/Map;

    .line 10
    .line 11
    invoke-static {}, Landroid/app/appsearch/AppSearchEnvironmentFactory;->getEnvironmentInstance()Landroid/app/appsearch/AppSearchEnvironment;

    .line 12
    .line 13
    .line 14
    move-result-object v1

    .line 15
    new-instance v7, Ljava/util/concurrent/LinkedBlockingQueue;

    .line 16
    .line 17
    invoke-direct {v7}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    .line 18
    .line 19
    .line 20
    const/4 v8, 0x0

    .line 21
    const/4 v2, 0x1

    .line 22
    const/4 v3, 0x1

    .line 23
    const-wide/16 v4, 0x3c

    .line 24
    .line 25
    sget-object v6, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 26
    .line 27
    invoke-interface/range {v1 .. v8}, Landroid/app/appsearch/AppSearchEnvironment;->createExecutorService(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;I)Ljava/util/concurrent/ExecutorService;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    iput-object v0, p0, Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceService;->mExecutor:Ljava/util/concurrent/Executor;

    .line 32
    .line 33
    return-void
.end method

.method private static cancelUpdateJob(Landroid/content/Context;Landroid/os/UserHandle;I)V
    .registers 4

    .line 1
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    invoke-static {p2}, Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceConfig;->getConfigForIndexer(I)Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceConfig;

    .line 8
    .line 9
    .line 10
    move-result-object p2

    .line 11
    invoke-interface {p2}, Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceConfig;->getMinJobId()I

    .line 12
    .line 13
    .line 14
    move-result p2

    .line 15
    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    add-int/2addr v0, p2

    .line 20
    const-class p2, Landroid/app/job/JobScheduler;

    .line 21
    .line 22
    invoke-virtual {p0, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    check-cast p0, Landroid/app/job/JobScheduler;

    .line 27
    .line 28
    invoke-virtual {p0, v0}, Landroid/app/job/JobScheduler;->cancel(I)V

    .line 29
    .line 30
    .line 31
    sget-boolean p0, Landroid/app/appsearch/util/LogUtil;->DEBUG:Z

    .line 32
    .line 33
    if-eqz p0, :cond_3d

    .line 34
    .line 35
    new-instance p0, Ljava/lang/StringBuilder;

    .line 36
    .line 37
    const-string p2, "Canceled update job "

    .line 38
    .line 39
    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 40
    .line 41
    .line 42
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 43
    .line 44
    .line 45
    const-string p2, " for user "

    .line 46
    .line 47
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 48
    .line 49
    .line 50
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 51
    .line 52
    .line 53
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object p0

    .line 57
    const-string p1, "AppSearchIndexerMainten"

    .line 58
    .line 59
    invoke-static {p1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 60
    .line 61
    .line 62
    :cond_3d
    return-void
.end method

.method public static cancelUpdateJobIfScheduled(Landroid/content/Context;Landroid/os/UserHandle;I)V
    .registers 4

    .line 1
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    :try_start_6
    invoke-static {p0, p1, p2}, Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceService;->isUpdateJobScheduled(Landroid/content/Context;Landroid/os/UserHandle;I)Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-eqz v0, :cond_f

    .line 12
    .line 13
    invoke-static {p0, p1, p2}, Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceService;->cancelUpdateJob(Landroid/content/Context;Landroid/os/UserHandle;I)V
    :try_end_f
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_f} :catch_10

    .line 14
    .line 15
    .line 16
    :cond_f
    return-void

    .line 17
    :catch_10
    move-exception p0

    .line 18
    const-string p1, "AppSearchIndexerMainten"

    .line 19
    .line 20
    const-string p2, "Failed to cancel pending update job "

    .line 21
    .line 22
    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 23
    .line 24
    .line 25
    return-void
.end method

.method public static createJobInfo(Landroid/content/Context;Landroid/os/UserHandle;IZJ)Landroid/app/job/JobInfo;
    .registers 9

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p2}, Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceConfig;->getConfigForIndexer(I)Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceConfig;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    invoke-interface {v0}, Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceConfig;->getMinJobId()I

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    .line 13
    .line 14
    .line 15
    move-result v1

    .line 16
    add-int/2addr v1, v0

    .line 17
    new-instance v0, Landroid/content/ComponentName;

    .line 18
    .line 19
    const-class v2, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerMaintenanceService;

    .line 20
    .line 21
    invoke-direct {v0, p0, v2}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 22
    .line 23
    .line 24
    new-instance p0, Landroid/os/PersistableBundle;

    .line 25
    .line 26
    invoke-direct {p0}, Landroid/os/PersistableBundle;-><init>()V

    .line 27
    .line 28
    .line 29
    const-string v2, "user_id"

    .line 30
    .line 31
    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    .line 32
    .line 33
    .line 34
    move-result p1

    .line 35
    invoke-virtual {p0, v2, p1}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 36
    .line 37
    .line 38
    const-string p1, "indexer_type"

    .line 39
    .line 40
    invoke-virtual {p0, p1, p2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 41
    .line 42
    .line 43
    new-instance p1, Landroid/app/job/JobInfo$Builder;

    .line 44
    .line 45
    invoke-direct {p1, v1, v0}, Landroid/app/job/JobInfo$Builder;-><init>(ILandroid/content/ComponentName;)V

    .line 46
    .line 47
    .line 48
    invoke-virtual {p1, p0}, Landroid/app/job/JobInfo$Builder;->setExtras(Landroid/os/PersistableBundle;)Landroid/app/job/JobInfo$Builder;

    .line 49
    .line 50
    .line 51
    move-result-object p0

    .line 52
    const/4 p1, 0x1

    .line 53
    invoke-virtual {p0, p1}, Landroid/app/job/JobInfo$Builder;->setRequiresBatteryNotLow(Z)Landroid/app/job/JobInfo$Builder;

    .line 54
    .line 55
    .line 56
    move-result-object p0

    .line 57
    invoke-virtual {p0, p1}, Landroid/app/job/JobInfo$Builder;->setRequiresDeviceIdle(Z)Landroid/app/job/JobInfo$Builder;

    .line 58
    .line 59
    .line 60
    move-result-object p0

    .line 61
    invoke-virtual {p0, p1}, Landroid/app/job/JobInfo$Builder;->setPersisted(Z)Landroid/app/job/JobInfo$Builder;

    .line 62
    .line 63
    .line 64
    move-result-object p0

    .line 65
    if-eqz p3, :cond_49

    .line 66
    .line 67
    const-wide/16 p1, 0x2

    .line 68
    .line 69
    div-long p1, p4, p1

    .line 70
    .line 71
    invoke-virtual {p0, p4, p5, p1, p2}, Landroid/app/job/JobInfo$Builder;->setPeriodic(JJ)Landroid/app/job/JobInfo$Builder;

    .line 72
    .line 73
    .line 74
    :cond_49
    invoke-virtual {p0}, Landroid/app/job/JobInfo$Builder;->build()Landroid/app/job/JobInfo;

    .line 75
    .line 76
    .line 77
    move-result-object p0

    .line 78
    return-object p0
.end method

.method public static isUpdateJobScheduled(Landroid/content/Context;Landroid/os/UserHandle;I)Z
    .registers 3

    .line 1
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    invoke-static {p2}, Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceConfig;->getConfigForIndexer(I)Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceConfig;

    .line 8
    .line 9
    .line 10
    move-result-object p2

    .line 11
    invoke-interface {p2}, Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceConfig;->getMinJobId()I

    .line 12
    .line 13
    .line 14
    move-result p2

    .line 15
    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    .line 16
    .line 17
    .line 18
    move-result p1

    .line 19
    add-int/2addr p1, p2

    .line 20
    const-class p2, Landroid/app/job/JobScheduler;

    .line 21
    .line 22
    invoke-virtual {p0, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    check-cast p0, Landroid/app/job/JobScheduler;

    .line 27
    .line 28
    invoke-virtual {p0, p1}, Landroid/app/job/JobScheduler;->getPendingJob(I)Landroid/app/job/JobInfo;

    .line 29
    .line 30
    .line 31
    move-result-object p0

    .line 32
    if-eqz p0, :cond_23

    .line 33
    .line 34
    const/4 p0, 0x1

    .line 35
    return p0

    .line 36
    :cond_23
    const/4 p0, 0x0

    .line 37
    return p0
.end method


# virtual methods
.method public doUpdateForUser(Landroid/content/Context;Landroid/app/job/JobParameters;Landroid/os/UserHandle;Landroid/os/CancellationSignal;)Z
    .registers 9

    .line 1
    const/4 v0, 0x0

    .line 2
    :try_start_1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3
    .line 4
    .line 5
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    invoke-virtual {p2}, Landroid/app/job/JobParameters;->getExtras()Landroid/os/PersistableBundle;

    .line 12
    .line 13
    .line 14
    move-result-object v1

    .line 15
    const-string v2, "indexer_type"

    .line 16
    .line 17
    const/4 v3, 0x1

    .line 18
    invoke-virtual {v1, v2, v3}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    .line 19
    .line 20
    .line 21
    move-result v1

    .line 22
    invoke-static {v1}, Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceConfig;->getConfigForIndexer(I)Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceConfig;

    .line 23
    .line 24
    .line 25
    move-result-object v2

    .line 26
    invoke-interface {v2}, Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceConfig;->getLocalService()Ljava/lang/Class;

    .line 27
    .line 28
    .line 29
    move-result-object v2

    .line 30
    invoke-static {v2}, Lcom/android/server/LocalManagerRegistry;->getManager(Ljava/lang/Class;)Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    move-result-object v2

    .line 34
    check-cast v2, Lcom/android/server/appsearch/indexer/IndexerLocalService;

    .line 35
    .line 36
    if-nez v2, :cond_55

    .line 37
    .line 38
    const-string v2, "AppSearchIndexerMainten"

    .line 39
    .line 40
    const-string v3, "Background job failed to trigger Update because Indexer.LocalService is not available."

    .line 41
    .line 42
    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 43
    .line 44
    .line 45
    invoke-static {p1, p3, v1}, Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceService;->cancelUpdateJob(Landroid/content/Context;Landroid/os/UserHandle;I)V
    :try_end_2f
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_2f} :catch_53
    .catchall {:try_start_1 .. :try_end_2f} :catchall_51

    .line 46
    .line 47
    .line 48
    invoke-virtual {p4}, Landroid/os/CancellationSignal;->isCanceled()Z

    .line 49
    .line 50
    .line 51
    move-result p1

    .line 52
    invoke-virtual {p0, p2, p1}, Landroid/app/job/JobService;->jobFinished(Landroid/app/job/JobParameters;Z)V

    .line 53
    .line 54
    .line 55
    iget-object p1, p0, Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceService;->mSignals:Ljava/util/Map;

    .line 56
    .line 57
    monitor-enter p1

    .line 58
    :try_start_39
    iget-object p2, p0, Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceService;->mSignals:Ljava/util/Map;

    .line 59
    .line 60
    check-cast p2, Landroid/util/ArrayMap;

    .line 61
    .line 62
    invoke-virtual {p2, p3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 63
    .line 64
    .line 65
    move-result-object p2

    .line 66
    if-ne p4, p2, :cond_4d

    .line 67
    .line 68
    iget-object p0, p0, Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceService;->mSignals:Ljava/util/Map;

    .line 69
    .line 70
    check-cast p0, Landroid/util/ArrayMap;

    .line 71
    .line 72
    invoke-virtual {p0, p3}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 73
    .line 74
    .line 75
    goto :goto_4d

    .line 76
    :catchall_4b
    move-exception p0

    .line 77
    goto :goto_4f

    .line 78
    :cond_4d
    :goto_4d
    monitor-exit p1

    .line 79
    return v0

    .line 80
    :goto_4f
    monitor-exit p1
    :try_end_50
    .catchall {:try_start_39 .. :try_end_50} :catchall_4b

    .line 81
    throw p0

    .line 82
    :catchall_51
    move-exception p1

    .line 83
    goto :goto_a3

    .line 84
    :catch_53
    move-exception p1

    .line 85
    goto :goto_7a

    .line 86
    :cond_55
    :try_start_55
    invoke-interface {v2, p3, p4}, Lcom/android/server/appsearch/indexer/IndexerLocalService;->doUpdateForUser(Landroid/os/UserHandle;Landroid/os/CancellationSignal;)V
    :try_end_58
    .catch Ljava/lang/RuntimeException; {:try_start_55 .. :try_end_58} :catch_53
    .catchall {:try_start_55 .. :try_end_58} :catchall_51

    .line 87
    .line 88
    .line 89
    invoke-virtual {p4}, Landroid/os/CancellationSignal;->isCanceled()Z

    .line 90
    .line 91
    .line 92
    move-result p1

    .line 93
    invoke-virtual {p0, p2, p1}, Landroid/app/job/JobService;->jobFinished(Landroid/app/job/JobParameters;Z)V

    .line 94
    .line 95
    .line 96
    iget-object p1, p0, Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceService;->mSignals:Ljava/util/Map;

    .line 97
    .line 98
    monitor-enter p1

    .line 99
    :try_start_62
    iget-object p2, p0, Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceService;->mSignals:Ljava/util/Map;

    .line 100
    .line 101
    check-cast p2, Landroid/util/ArrayMap;

    .line 102
    .line 103
    invoke-virtual {p2, p3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 104
    .line 105
    .line 106
    move-result-object p2

    .line 107
    if-ne p4, p2, :cond_76

    .line 108
    .line 109
    iget-object p0, p0, Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceService;->mSignals:Ljava/util/Map;

    .line 110
    .line 111
    check-cast p0, Landroid/util/ArrayMap;

    .line 112
    .line 113
    invoke-virtual {p0, p3}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 114
    .line 115
    .line 116
    goto :goto_76

    .line 117
    :catchall_74
    move-exception p0

    .line 118
    goto :goto_78

    .line 119
    :cond_76
    :goto_76
    monitor-exit p1

    .line 120
    return v3

    .line 121
    :goto_78
    monitor-exit p1
    :try_end_79
    .catchall {:try_start_62 .. :try_end_79} :catchall_74

    .line 122
    throw p0

    .line 123
    :goto_7a
    :try_start_7a
    const-string v1, "AppSearchIndexerMainten"

    .line 124
    .line 125
    const-string v2, "Background job failed to trigger Update because "

    .line 126
    .line 127
    invoke-static {v1, v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_81
    .catchall {:try_start_7a .. :try_end_81} :catchall_51

    .line 128
    .line 129
    .line 130
    invoke-virtual {p4}, Landroid/os/CancellationSignal;->isCanceled()Z

    .line 131
    .line 132
    .line 133
    move-result p1

    .line 134
    invoke-virtual {p0, p2, p1}, Landroid/app/job/JobService;->jobFinished(Landroid/app/job/JobParameters;Z)V

    .line 135
    .line 136
    .line 137
    iget-object p1, p0, Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceService;->mSignals:Ljava/util/Map;

    .line 138
    .line 139
    monitor-enter p1

    .line 140
    :try_start_8b
    iget-object p2, p0, Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceService;->mSignals:Ljava/util/Map;

    .line 141
    .line 142
    check-cast p2, Landroid/util/ArrayMap;

    .line 143
    .line 144
    invoke-virtual {p2, p3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 145
    .line 146
    .line 147
    move-result-object p2

    .line 148
    if-ne p4, p2, :cond_9f

    .line 149
    .line 150
    iget-object p0, p0, Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceService;->mSignals:Ljava/util/Map;

    .line 151
    .line 152
    check-cast p0, Landroid/util/ArrayMap;

    .line 153
    .line 154
    invoke-virtual {p0, p3}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 155
    .line 156
    .line 157
    goto :goto_9f

    .line 158
    :catchall_9d
    move-exception p0

    .line 159
    goto :goto_a1

    .line 160
    :cond_9f
    :goto_9f
    monitor-exit p1

    .line 161
    return v0

    .line 162
    :goto_a1
    monitor-exit p1
    :try_end_a2
    .catchall {:try_start_8b .. :try_end_a2} :catchall_9d

    .line 163
    throw p0

    .line 164
    :goto_a3
    invoke-virtual {p4}, Landroid/os/CancellationSignal;->isCanceled()Z

    .line 165
    .line 166
    .line 167
    move-result v0

    .line 168
    invoke-virtual {p0, p2, v0}, Landroid/app/job/JobService;->jobFinished(Landroid/app/job/JobParameters;Z)V

    .line 169
    .line 170
    .line 171
    iget-object p2, p0, Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceService;->mSignals:Ljava/util/Map;

    .line 172
    .line 173
    monitor-enter p2

    .line 174
    :try_start_ad
    iget-object v0, p0, Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceService;->mSignals:Ljava/util/Map;

    .line 175
    .line 176
    check-cast v0, Landroid/util/ArrayMap;

    .line 177
    .line 178
    invoke-virtual {v0, p3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 179
    .line 180
    .line 181
    move-result-object v0

    .line 182
    if-ne p4, v0, :cond_c1

    .line 183
    .line 184
    iget-object p0, p0, Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceService;->mSignals:Ljava/util/Map;

    .line 185
    .line 186
    check-cast p0, Landroid/util/ArrayMap;

    .line 187
    .line 188
    invoke-virtual {p0, p3}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 189
    .line 190
    .line 191
    goto :goto_c1

    .line 192
    :catchall_bf
    move-exception p0

    .line 193
    goto :goto_c3

    .line 194
    :cond_c1
    :goto_c1
    monitor-exit p2
    :try_end_c2
    .catchall {:try_start_ad .. :try_end_c2} :catchall_bf

    .line 195
    throw p1

    .line 196
    :goto_c3
    :try_start_c3
    monitor-exit p2
    :try_end_c4
    .catchall {:try_start_c3 .. :try_end_c4} :catchall_bf

    .line 197
    throw p0
.end method

.method public final onStartJob(Landroid/app/job/JobParameters;)Z
    .registers 10

    .line 1
    const-string v0, "Old update job still running for user "

    .line 2
    .line 3
    const-string v1, "Update job started for user "

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    :try_start_5
    invoke-virtual {p1}, Landroid/app/job/JobParameters;->getExtras()Landroid/os/PersistableBundle;

    .line 7
    .line 8
    .line 9
    move-result-object v3

    .line 10
    const-string v4, "user_id"

    .line 11
    .line 12
    const/4 v5, -0x1

    .line 13
    invoke-virtual {v3, v4, v5}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    .line 14
    .line 15
    .line 16
    move-result v3

    .line 17
    if-ne v3, v5, :cond_13

    .line 18
    .line 19
    return v2

    .line 20
    :cond_13
    sget-boolean v4, Landroid/app/appsearch/util/LogUtil;->DEBUG:Z

    .line 21
    .line 22
    const/4 v5, 0x1

    .line 23
    if-eqz v4, :cond_3e

    .line 24
    .line 25
    invoke-virtual {p1}, Landroid/app/job/JobParameters;->getExtras()Landroid/os/PersistableBundle;

    .line 26
    .line 27
    .line 28
    move-result-object v4

    .line 29
    const-string v6, "indexer_type"

    .line 30
    .line 31
    invoke-virtual {v4, v6, v5}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    .line 32
    .line 33
    .line 34
    move-result v4

    .line 35
    const-string v6, "AppSearchIndexerMainten"

    .line 36
    .line 37
    new-instance v7, Ljava/lang/StringBuilder;

    .line 38
    .line 39
    invoke-direct {v7, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 40
    .line 41
    .line 42
    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 43
    .line 44
    .line 45
    const-string v1, " and indexer type "

    .line 46
    .line 47
    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 48
    .line 49
    .line 50
    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 51
    .line 52
    .line 53
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object v1

    .line 57
    invoke-static {v6, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 58
    .line 59
    .line 60
    goto :goto_3e

    .line 61
    :catch_3c
    move-exception p0

    .line 62
    goto :goto_92

    .line 63
    :cond_3e
    :goto_3e
    invoke-static {v3}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    .line 64
    .line 65
    .line 66
    move-result-object v1

    .line 67
    iget-object v3, p0, Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceService;->mSignals:Ljava/util/Map;

    .line 68
    .line 69
    monitor-enter v3
    :try_end_45
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_45} :catch_3c

    .line 70
    :try_start_45
    iget-object v4, p0, Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceService;->mSignals:Ljava/util/Map;

    .line 71
    .line 72
    check-cast v4, Landroid/util/ArrayMap;

    .line 73
    .line 74
    invoke-virtual {v4, v1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 75
    .line 76
    .line 77
    move-result-object v4

    .line 78
    check-cast v4, Landroid/os/CancellationSignal;

    .line 79
    .line 80
    monitor-exit v3
    :try_end_50
    .catchall {:try_start_45 .. :try_end_50} :catchall_8f

    .line 81
    if-eqz v4, :cond_66

    .line 82
    .line 83
    :try_start_52
    const-string v3, "AppSearchIndexerMainten"

    .line 84
    .line 85
    new-instance v6, Ljava/lang/StringBuilder;

    .line 86
    .line 87
    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 88
    .line 89
    .line 90
    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 91
    .line 92
    .line 93
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 94
    .line 95
    .line 96
    move-result-object v0

    .line 97
    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 98
    .line 99
    .line 100
    invoke-virtual {v4}, Landroid/os/CancellationSignal;->cancel()V

    .line 101
    .line 102
    .line 103
    :cond_66
    new-instance v0, Landroid/os/CancellationSignal;

    .line 104
    .line 105
    invoke-direct {v0}, Landroid/os/CancellationSignal;-><init>()V

    .line 106
    .line 107
    .line 108
    iget-object v3, p0, Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceService;->mSignals:Ljava/util/Map;

    .line 109
    .line 110
    monitor-enter v3
    :try_end_6e
    .catch Ljava/lang/RuntimeException; {:try_start_52 .. :try_end_6e} :catch_3c

    .line 111
    :try_start_6e
    iget-object v4, p0, Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceService;->mSignals:Ljava/util/Map;

    .line 112
    .line 113
    check-cast v4, Landroid/util/ArrayMap;

    .line 114
    .line 115
    invoke-virtual {v4, v1, v0}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 116
    .line 117
    .line 118
    monitor-exit v3
    :try_end_76
    .catchall {:try_start_6e .. :try_end_76} :catchall_8c

    .line 119
    :try_start_76
    iget-object v3, p0, Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceService;->mExecutor:Ljava/util/concurrent/Executor;

    .line 120
    .line 121
    new-instance v4, Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceService$$ExternalSyntheticLambda0;

    .line 122
    .line 123
    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 124
    .line 125
    .line 126
    iput-object p0, v4, Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceService$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceService;

    .line 127
    .line 128
    iput-object p1, v4, Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceService$$ExternalSyntheticLambda0;->f$1:Landroid/app/job/JobParameters;

    .line 129
    .line 130
    iput-object v1, v4, Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceService$$ExternalSyntheticLambda0;->f$2:Landroid/os/UserHandle;

    .line 131
    .line 132
    iput-object v0, v4, Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceService$$ExternalSyntheticLambda0;->f$3:Landroid/os/CancellationSignal;

    .line 133
    .line 134
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 135
    .line 136
    .line 137
    invoke-interface {v3, v4}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_8b
    .catch Ljava/lang/RuntimeException; {:try_start_76 .. :try_end_8b} :catch_3c

    .line 138
    .line 139
    .line 140
    return v5

    .line 141
    :catchall_8c
    move-exception p0

    .line 142
    :try_start_8d
    monitor-exit v3
    :try_end_8e
    .catchall {:try_start_8d .. :try_end_8e} :catchall_8c

    .line 143
    :try_start_8e
    throw p0
    :try_end_8f
    .catch Ljava/lang/RuntimeException; {:try_start_8e .. :try_end_8f} :catch_3c

    .line 144
    :catchall_8f
    move-exception p0

    .line 145
    :try_start_90
    monitor-exit v3
    :try_end_91
    .catchall {:try_start_90 .. :try_end_91} :catchall_8f

    .line 146
    :try_start_91
    throw p0
    :try_end_92
    .catch Ljava/lang/RuntimeException; {:try_start_91 .. :try_end_92} :catch_3c

    .line 147
    :goto_92
    const-string p1, "AppSearchIndexerMainten"

    .line 148
    .line 149
    const-string v0, "IndexerMaintenanceService.onStartJob() failed "

    .line 150
    .line 151
    invoke-static {p1, v0, p0}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 152
    .line 153
    .line 154
    return v2
.end method

.method public final onStopJob(Landroid/app/job/JobParameters;)Z
    .registers 8

    .line 1
    const-string v0, "Stopping update job for user "

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    :try_start_3
    invoke-virtual {p1}, Landroid/app/job/JobParameters;->getExtras()Landroid/os/PersistableBundle;

    .line 5
    .line 6
    .line 7
    move-result-object v2

    .line 8
    const-string v3, "user_id"

    .line 9
    .line 10
    const/4 v4, -0x1

    .line 11
    invoke-virtual {v2, v3, v4}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    .line 12
    .line 13
    .line 14
    move-result v2

    .line 15
    if-ne v2, v4, :cond_11

    .line 16
    .line 17
    return v1

    .line 18
    :cond_11
    invoke-static {v2}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    .line 19
    .line 20
    .line 21
    move-result-object v3

    .line 22
    sget-boolean v4, Landroid/app/appsearch/util/LogUtil;->DEBUG:Z

    .line 23
    .line 24
    if-eqz v4, :cond_39

    .line 25
    .line 26
    const-string v4, "AppSearchIndexerMainten"

    .line 27
    .line 28
    new-instance v5, Ljava/lang/StringBuilder;

    .line 29
    .line 30
    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 31
    .line 32
    .line 33
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 34
    .line 35
    .line 36
    const-string v0, " because "

    .line 37
    .line 38
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 39
    .line 40
    .line 41
    invoke-virtual {p1}, Landroid/app/job/JobParameters;->getStopReason()I

    .line 42
    .line 43
    .line 44
    move-result p1

    .line 45
    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 46
    .line 47
    .line 48
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 49
    .line 50
    .line 51
    move-result-object p1

    .line 52
    invoke-static {v4, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 53
    .line 54
    .line 55
    goto :goto_39

    .line 56
    :catch_37
    move-exception p0

    .line 57
    goto :goto_62

    .line 58
    :cond_39
    :goto_39
    iget-object p1, p0, Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceService;->mSignals:Ljava/util/Map;

    .line 59
    .line 60
    monitor-enter p1
    :try_end_3c
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3c} :catch_37

    .line 61
    :try_start_3c
    iget-object v0, p0, Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceService;->mSignals:Ljava/util/Map;

    .line 62
    .line 63
    check-cast v0, Landroid/util/ArrayMap;

    .line 64
    .line 65
    invoke-virtual {v0, v3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    move-result-object v0

    .line 69
    check-cast v0, Landroid/os/CancellationSignal;

    .line 70
    .line 71
    if-eqz v0, :cond_57

    .line 72
    .line 73
    invoke-virtual {v0}, Landroid/os/CancellationSignal;->cancel()V

    .line 74
    .line 75
    .line 76
    iget-object p0, p0, Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceService;->mSignals:Ljava/util/Map;

    .line 77
    .line 78
    check-cast p0, Landroid/util/ArrayMap;

    .line 79
    .line 80
    invoke-virtual {p0, v3}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 81
    .line 82
    .line 83
    const/4 p0, 0x1

    .line 84
    monitor-exit p1

    .line 85
    return p0

    .line 86
    :catchall_55
    move-exception p0

    .line 87
    goto :goto_60

    .line 88
    :cond_57
    monitor-exit p1
    :try_end_58
    .catchall {:try_start_3c .. :try_end_58} :catchall_55

    .line 89
    :try_start_58
    const-string p0, "AppSearchIndexerMainten"

    .line 90
    .line 91
    const-string p1, "JobScheduler stopped an update that wasn\'t happening..."

    .line 92
    .line 93
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5f
    .catch Ljava/lang/RuntimeException; {:try_start_58 .. :try_end_5f} :catch_37

    .line 94
    .line 95
    .line 96
    return v1

    .line 97
    :goto_60
    :try_start_60
    monitor-exit p1
    :try_end_61
    .catchall {:try_start_60 .. :try_end_61} :catchall_55

    .line 98
    :try_start_61
    throw p0
    :try_end_62
    .catch Ljava/lang/RuntimeException; {:try_start_61 .. :try_end_62} :catch_37

    .line 99
    :goto_62
    const-string p1, "AppSearchIndexerMainten"

    .line 100
    .line 101
    const-string v0, "IndexerMaintenanceService.onStopJob() failed "

    .line 102
    .line 103
    invoke-static {p1, v0, p0}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 104
    .line 105
    .line 106
    return v1
.end method
