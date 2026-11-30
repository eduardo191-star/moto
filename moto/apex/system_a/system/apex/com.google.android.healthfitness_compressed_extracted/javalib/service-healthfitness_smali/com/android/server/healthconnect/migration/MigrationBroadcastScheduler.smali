.class public final Lcom/android/server/healthconnect/migration/MigrationBroadcastScheduler;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field static final MIGRATION_BROADCAST_NAMESPACE:Ljava/lang/String; = "HEALTH_CONNECT_MIGRATION_BROADCAST"


# instance fields
.field public mLock:Ljava/lang/Object;

.field public mUserHandle:Landroid/os/UserHandle;


# virtual methods
.method public final createJobLocked(JLandroid/content/Context;)V
    .registers 8

    .line 1
    new-instance v0, Landroid/content/ComponentName;

    .line 2
    .line 3
    const-class v1, Lcom/android/server/healthconnect/migration/MigrationBroadcastJobService;

    .line 4
    .line 5
    invoke-direct {v0, p3, v1}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 6
    .line 7
    .line 8
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    .line 17
    .line 18
    .line 19
    move-result v1

    .line 20
    iget-object v2, p0, Lcom/android/server/healthconnect/migration/MigrationBroadcastScheduler;->mUserHandle:Landroid/os/UserHandle;

    .line 21
    .line 22
    invoke-virtual {v2}, Landroid/os/UserHandle;->getIdentifier()I

    .line 23
    .line 24
    .line 25
    move-result v2

    .line 26
    add-int/2addr v2, v1

    .line 27
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    .line 32
    .line 33
    .line 34
    move-result v1

    .line 35
    new-instance v2, Landroid/os/PersistableBundle;

    .line 36
    .line 37
    invoke-direct {v2}, Landroid/os/PersistableBundle;-><init>()V

    .line 38
    .line 39
    .line 40
    iget-object p0, p0, Lcom/android/server/healthconnect/migration/MigrationBroadcastScheduler;->mUserHandle:Landroid/os/UserHandle;

    .line 41
    .line 42
    invoke-virtual {p0}, Landroid/os/UserHandle;->getIdentifier()I

    .line 43
    .line 44
    .line 45
    move-result p0

    .line 46
    const-string v3, "userId"

    .line 47
    .line 48
    invoke-virtual {v2, v3, p0}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 49
    .line 50
    .line 51
    new-instance p0, Landroid/app/job/JobInfo$Builder;

    .line 52
    .line 53
    invoke-direct {p0, v1, v0}, Landroid/app/job/JobInfo$Builder;-><init>(ILandroid/content/ComponentName;)V

    .line 54
    .line 55
    .line 56
    invoke-virtual {p0, v2}, Landroid/app/job/JobInfo$Builder;->setExtras(Landroid/os/PersistableBundle;)Landroid/app/job/JobInfo$Builder;

    .line 57
    .line 58
    .line 59
    move-result-object p0

    .line 60
    invoke-virtual {p0, p1, p2}, Landroid/app/job/JobInfo$Builder;->setPeriodic(J)Landroid/app/job/JobInfo$Builder;

    .line 61
    .line 62
    .line 63
    const-class p1, Landroid/app/job/JobScheduler;

    .line 64
    .line 65
    invoke-virtual {p3, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    move-result-object p1

    .line 69
    check-cast p1, Landroid/app/job/JobScheduler;

    .line 70
    .line 71
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 72
    .line 73
    .line 74
    move-object p2, p1

    .line 75
    check-cast p2, Landroid/app/job/JobScheduler;

    .line 76
    .line 77
    const-string p2, "HEALTH_CONNECT_MIGRATION_BROADCAST"

    .line 78
    .line 79
    invoke-virtual {p1, p2}, Landroid/app/job/JobScheduler;->forNamespace(Ljava/lang/String;)Landroid/app/job/JobScheduler;

    .line 80
    .line 81
    .line 82
    move-result-object p1

    .line 83
    invoke-virtual {p0}, Landroid/app/job/JobInfo$Builder;->build()Landroid/app/job/JobInfo;

    .line 84
    .line 85
    .line 86
    move-result-object p0

    .line 87
    invoke-virtual {p1, p0}, Landroid/app/job/JobScheduler;->schedule(Landroid/app/job/JobInfo;)I

    .line 88
    .line 89
    .line 90
    move-result p0

    .line 91
    const/4 p1, 0x1

    .line 92
    if-ne p0, p1, :cond_5e

    .line 93
    .line 94
    return-void

    .line 95
    :cond_5e
    new-instance p0, Ljava/lang/Exception;

    .line 96
    .line 97
    const-string p1, "Failed to schedule migration broadcast job"

    .line 98
    .line 99
    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 100
    .line 101
    .line 102
    throw p0
.end method

.method public getRequiredCount(I)I
    .registers 3

    .line 1
    const/4 p0, 0x3

    .line 2
    const/4 v0, 0x5

    .line 3
    if-eq p1, p0, :cond_9

    .line 4
    .line 5
    const/4 p0, 0x4

    .line 6
    if-eq p1, p0, :cond_9

    .line 7
    .line 8
    const/4 p0, 0x0

    .line 9
    return p0

    .line 10
    :cond_9
    return v0
.end method

.method public getRequiredInterval(I)J
    .registers 4

    .line 1
    const/4 v0, 0x3

    .line 2
    if-eq p1, v0, :cond_16

    .line 3
    .line 4
    const/4 v0, 0x4

    .line 5
    if-eq p1, v0, :cond_9

    .line 6
    .line 7
    const-wide/16 p0, 0x0

    .line 8
    .line 9
    return-wide p0

    .line 10
    :cond_9
    sget-object p1, Lcom/android/server/healthconnect/migration/MigrationConstants;->NON_IDLE_STATE_TIMEOUT_DAYS:Ljava/time/Duration;

    .line 11
    .line 12
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/migration/MigrationBroadcastScheduler;->getRequiredCount(I)I

    .line 13
    .line 14
    .line 15
    move-result p0

    .line 16
    invoke-virtual {p1}, Ljava/time/Duration;->toMillis()J

    .line 17
    .line 18
    .line 19
    move-result-wide v0

    .line 20
    int-to-long p0, p0

    .line 21
    div-long/2addr v0, p0

    .line 22
    return-wide v0

    .line 23
    :cond_16
    sget-object p1, Lcom/android/server/healthconnect/migration/MigrationConstants;->IN_PROGRESS_STATE_TIMEOUT_HOURS:Ljava/time/Duration;

    .line 24
    .line 25
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/migration/MigrationBroadcastScheduler;->getRequiredCount(I)I

    .line 26
    .line 27
    .line 28
    move-result p0

    .line 29
    invoke-virtual {p1}, Ljava/time/Duration;->toMillis()J

    .line 30
    .line 31
    .line 32
    move-result-wide v0

    .line 33
    int-to-long p0, p0

    .line 34
    div-long/2addr v0, p0

    .line 35
    return-wide v0
.end method

.method public final scheduleNewJobs(Landroid/content/Context;Lcom/android/server/healthconnect/migration/MigrationStateManager;)V
    .registers 8

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/migration/MigrationBroadcastScheduler;->mLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    invoke-virtual {p2}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->getMigrationState()I

    .line 5
    .line 6
    .line 7
    move-result p2

    .line 8
    const-class v1, Landroid/app/job/JobScheduler;

    .line 9
    .line 10
    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    check-cast v1, Landroid/app/job/JobScheduler;

    .line 15
    .line 16
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    const-string v2, "HEALTH_CONNECT_MIGRATION_BROADCAST"

    .line 20
    .line 21
    invoke-virtual {v1, v2}, Landroid/app/job/JobScheduler;->forNamespace(Ljava/lang/String;)Landroid/app/job/JobScheduler;

    .line 22
    .line 23
    .line 24
    move-result-object v1

    .line 25
    invoke-virtual {v1}, Landroid/app/job/JobScheduler;->cancelAll()V
    :try_end_1b
    .catchall {:try_start_3 .. :try_end_1b} :catchall_31

    .line 26
    .line 27
    .line 28
    :try_start_1b
    invoke-virtual {p0, p2}, Lcom/android/server/healthconnect/migration/MigrationBroadcastScheduler;->getRequiredCount(I)I

    .line 29
    .line 30
    .line 31
    move-result v1

    .line 32
    if-lez v1, :cond_3b

    .line 33
    .line 34
    invoke-virtual {p0, p2}, Lcom/android/server/healthconnect/migration/MigrationBroadcastScheduler;->getRequiredInterval(I)J

    .line 35
    .line 36
    .line 37
    move-result-wide v1

    .line 38
    invoke-static {}, Landroid/app/job/JobInfo;->getMinPeriodMillis()J

    .line 39
    .line 40
    .line 41
    move-result-wide v3

    .line 42
    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->max(JJ)J

    .line 43
    .line 44
    .line 45
    move-result-wide v1

    .line 46
    invoke-virtual {p0, v1, v2, p1}, Lcom/android/server/healthconnect/migration/MigrationBroadcastScheduler;->createJobLocked(JLandroid/content/Context;)V
    :try_end_30
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_30} :catch_33
    .catchall {:try_start_1b .. :try_end_30} :catchall_31

    .line 47
    .line 48
    .line 49
    goto :goto_3b

    .line 50
    :catchall_31
    move-exception p0

    .line 51
    goto :goto_3d

    .line 52
    :catch_33
    move-exception p0

    .line 53
    :try_start_34
    const-string p1, "MigrationBroadcastScheduler"

    .line 54
    .line 55
    const-string p2, "Exception while creating job : "

    .line 56
    .line 57
    invoke-static {p1, p2, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 58
    .line 59
    .line 60
    :cond_3b
    :goto_3b
    monitor-exit v0

    .line 61
    return-void

    .line 62
    :goto_3d
    monitor-exit v0
    :try_end_3e
    .catchall {:try_start_34 .. :try_end_3e} :catchall_31

    .line 63
    throw p0
.end method
