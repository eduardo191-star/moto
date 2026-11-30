.class public abstract Lcom/android/server/healthconnect/migration/MigrationStateChangeJob;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final MIN_JOB_ID:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1
    const-class v0, Lcom/android/server/healthconnect/migration/MigrationStateChangeJob;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    sput v0, Lcom/android/server/healthconnect/migration/MigrationStateChangeJob;->MIN_JOB_ID:I

    .line 8
    .line 9
    return-void
.end method

.method public static cancelAllJobs(Landroid/content/Context;)V
    .registers 2

    .line 1
    const-class v0, Landroid/app/job/JobScheduler;

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Landroid/app/job/JobScheduler;

    .line 8
    .line 9
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-object v0, p0

    .line 13
    check-cast v0, Landroid/app/job/JobScheduler;

    .line 14
    .line 15
    sget-object v0, Lcom/android/server/healthconnect/migration/MigrationConstants;->MIGRATION_STATE_CHANGE_NAMESPACE:Ljava/lang/String;

    .line 16
    .line 17
    invoke-virtual {p0, v0}, Landroid/app/job/JobScheduler;->forNamespace(Ljava/lang/String;)Landroid/app/job/JobScheduler;

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    invoke-virtual {p0}, Landroid/app/job/JobScheduler;->cancelAll()V

    .line 22
    .line 23
    .line 24
    return-void
.end method

.method public static existsAStateChangeJob(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 4

    .line 1
    const-class v0, Landroid/app/job/JobScheduler;

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Landroid/app/job/JobScheduler;

    .line 8
    .line 9
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    sget-object v0, Lcom/android/server/healthconnect/migration/MigrationConstants;->MIGRATION_STATE_CHANGE_NAMESPACE:Ljava/lang/String;

    .line 13
    .line 14
    invoke-virtual {p0, v0}, Landroid/app/job/JobScheduler;->forNamespace(Ljava/lang/String;)Landroid/app/job/JobScheduler;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    invoke-virtual {p0}, Landroid/app/job/JobScheduler;->getAllPendingJobs()Ljava/util/List;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    :cond_19
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 27
    .line 28
    .line 29
    move-result v0

    .line 30
    if-eqz v0, :cond_37

    .line 31
    .line 32
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    move-result-object v0

    .line 36
    check-cast v0, Landroid/app/job/JobInfo;

    .line 37
    .line 38
    invoke-virtual {v0}, Landroid/app/job/JobInfo;->getExtras()Landroid/os/PersistableBundle;

    .line 39
    .line 40
    .line 41
    move-result-object v0

    .line 42
    const-string v1, "job_name"

    .line 43
    .line 44
    invoke-virtual {v0, v1}, Landroid/os/PersistableBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 45
    .line 46
    .line 47
    move-result-object v0

    .line 48
    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 49
    .line 50
    .line 51
    move-result v0

    .line 52
    if-eqz v0, :cond_19

    .line 53
    .line 54
    const/4 p0, 0x1

    .line 55
    return p0

    .line 56
    :cond_37
    const/4 p0, 0x0

    .line 57
    return p0
.end method

.method public static scheduleMigrationCompletionJob(Landroid/content/Context;Landroid/os/UserHandle;)V
    .registers 7

    .line 1
    new-instance v0, Landroid/content/ComponentName;

    .line 2
    .line 3
    const-class v1, Lcom/android/server/healthconnect/HealthConnectDailyService;

    .line 4
    .line 5
    invoke-direct {v0, p0, v1}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 6
    .line 7
    .line 8
    new-instance v1, Landroid/os/PersistableBundle;

    .line 9
    .line 10
    invoke-direct {v1}, Landroid/os/PersistableBundle;-><init>()V

    .line 11
    .line 12
    .line 13
    const-string v2, "user_id"

    .line 14
    .line 15
    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    .line 16
    .line 17
    .line 18
    move-result v3

    .line 19
    invoke-virtual {v1, v2, v3}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 20
    .line 21
    .line 22
    const-string v2, "job_name"

    .line 23
    .line 24
    const-string v3, "migration_completion_job"

    .line 25
    .line 26
    invoke-virtual {v1, v2, v3}, Landroid/os/PersistableBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 27
    .line 28
    .line 29
    new-instance v2, Landroid/app/job/JobInfo$Builder;

    .line 30
    .line 31
    sget v3, Lcom/android/server/healthconnect/migration/MigrationStateChangeJob;->MIN_JOB_ID:I

    .line 32
    .line 33
    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    .line 34
    .line 35
    .line 36
    move-result v4

    .line 37
    add-int/2addr v4, v3

    .line 38
    invoke-direct {v2, v4, v0}, Landroid/app/job/JobInfo$Builder;-><init>(ILandroid/content/ComponentName;)V

    .line 39
    .line 40
    .line 41
    sget-object v0, Lcom/android/server/healthconnect/migration/MigrationConstants;->MIGRATION_COMPLETION_JOB_RUN_INTERVAL_DAYS:Ljava/time/Duration;

    .line 42
    .line 43
    invoke-virtual {v0}, Ljava/time/Duration;->toMillis()J

    .line 44
    .line 45
    .line 46
    move-result-wide v3

    .line 47
    invoke-virtual {v2, v3, v4}, Landroid/app/job/JobInfo$Builder;->setPeriodic(J)Landroid/app/job/JobInfo$Builder;

    .line 48
    .line 49
    .line 50
    move-result-object v0

    .line 51
    invoke-virtual {v0, v1}, Landroid/app/job/JobInfo$Builder;->setExtras(Landroid/os/PersistableBundle;)Landroid/app/job/JobInfo$Builder;

    .line 52
    .line 53
    .line 54
    move-result-object v0

    .line 55
    const-class v1, Landroid/app/job/JobScheduler;

    .line 56
    .line 57
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 58
    .line 59
    .line 60
    move-result-object p0

    .line 61
    check-cast p0, Landroid/app/job/JobScheduler;

    .line 62
    .line 63
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    move-object v1, p0

    .line 67
    check-cast v1, Landroid/app/job/JobScheduler;

    .line 68
    .line 69
    sget-object v1, Lcom/android/server/healthconnect/migration/MigrationConstants;->MIGRATION_STATE_CHANGE_NAMESPACE:Ljava/lang/String;

    .line 70
    .line 71
    invoke-virtual {p0, v1}, Landroid/app/job/JobScheduler;->forNamespace(Ljava/lang/String;)Landroid/app/job/JobScheduler;

    .line 72
    .line 73
    .line 74
    move-result-object p0

    .line 75
    invoke-virtual {v0}, Landroid/app/job/JobInfo$Builder;->build()Landroid/app/job/JobInfo;

    .line 76
    .line 77
    .line 78
    move-result-object v0

    .line 79
    invoke-static {p0, p1, v0}, Lcom/android/server/healthconnect/HealthConnectDailyService;->schedule(Landroid/app/job/JobScheduler;Landroid/os/UserHandle;Landroid/app/job/JobInfo;)V

    .line 80
    .line 81
    .line 82
    return-void
.end method

.method public static scheduleMigrationPauseJob(Landroid/content/Context;Landroid/os/UserHandle;)V
    .registers 7

    .line 1
    new-instance v0, Landroid/content/ComponentName;

    .line 2
    .line 3
    const-class v1, Lcom/android/server/healthconnect/HealthConnectDailyService;

    .line 4
    .line 5
    invoke-direct {v0, p0, v1}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 6
    .line 7
    .line 8
    new-instance v1, Landroid/os/PersistableBundle;

    .line 9
    .line 10
    invoke-direct {v1}, Landroid/os/PersistableBundle;-><init>()V

    .line 11
    .line 12
    .line 13
    const-string v2, "user_id"

    .line 14
    .line 15
    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    .line 16
    .line 17
    .line 18
    move-result v3

    .line 19
    invoke-virtual {v1, v2, v3}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 20
    .line 21
    .line 22
    const-string v2, "job_name"

    .line 23
    .line 24
    const-string v3, "migration_pause_job"

    .line 25
    .line 26
    invoke-virtual {v1, v2, v3}, Landroid/os/PersistableBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 27
    .line 28
    .line 29
    new-instance v2, Landroid/app/job/JobInfo$Builder;

    .line 30
    .line 31
    sget v3, Lcom/android/server/healthconnect/migration/MigrationStateChangeJob;->MIN_JOB_ID:I

    .line 32
    .line 33
    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    .line 34
    .line 35
    .line 36
    move-result v4

    .line 37
    add-int/2addr v4, v3

    .line 38
    invoke-direct {v2, v4, v0}, Landroid/app/job/JobInfo$Builder;-><init>(ILandroid/content/ComponentName;)V

    .line 39
    .line 40
    .line 41
    sget-object v0, Lcom/android/server/healthconnect/migration/MigrationConstants;->MIGRATION_PAUSE_JOB_RUN_INTERVAL_HOURS:Ljava/time/Duration;

    .line 42
    .line 43
    invoke-virtual {v0}, Ljava/time/Duration;->toMillis()J

    .line 44
    .line 45
    .line 46
    move-result-wide v3

    .line 47
    invoke-virtual {v2, v3, v4}, Landroid/app/job/JobInfo$Builder;->setPeriodic(J)Landroid/app/job/JobInfo$Builder;

    .line 48
    .line 49
    .line 50
    move-result-object v0

    .line 51
    invoke-virtual {v0, v1}, Landroid/app/job/JobInfo$Builder;->setExtras(Landroid/os/PersistableBundle;)Landroid/app/job/JobInfo$Builder;

    .line 52
    .line 53
    .line 54
    move-result-object v0

    .line 55
    const-class v1, Landroid/app/job/JobScheduler;

    .line 56
    .line 57
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 58
    .line 59
    .line 60
    move-result-object p0

    .line 61
    check-cast p0, Landroid/app/job/JobScheduler;

    .line 62
    .line 63
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    move-object v1, p0

    .line 67
    check-cast v1, Landroid/app/job/JobScheduler;

    .line 68
    .line 69
    sget-object v1, Lcom/android/server/healthconnect/migration/MigrationConstants;->MIGRATION_STATE_CHANGE_NAMESPACE:Ljava/lang/String;

    .line 70
    .line 71
    invoke-virtual {p0, v1}, Landroid/app/job/JobScheduler;->forNamespace(Ljava/lang/String;)Landroid/app/job/JobScheduler;

    .line 72
    .line 73
    .line 74
    move-result-object p0

    .line 75
    invoke-virtual {v0}, Landroid/app/job/JobInfo$Builder;->build()Landroid/app/job/JobInfo;

    .line 76
    .line 77
    .line 78
    move-result-object v0

    .line 79
    invoke-static {p0, p1, v0}, Lcom/android/server/healthconnect/HealthConnectDailyService;->schedule(Landroid/app/job/JobScheduler;Landroid/os/UserHandle;Landroid/app/job/JobInfo;)V

    .line 80
    .line 81
    .line 82
    return-void
.end method
