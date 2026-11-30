.class public abstract Lcom/android/server/healthconnect/common/jobs/HealthConnectDailyJobs;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final JOB_RUN_INTERVAL:J

.field public static final MIN_JOB_ID:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 1
    const-class v0, Lcom/android/server/healthconnect/common/jobs/HealthConnectDailyJobs;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    sput v0, Lcom/android/server/healthconnect/common/jobs/HealthConnectDailyJobs;->MIN_JOB_ID:I

    .line 8
    .line 9
    const-wide/32 v0, 0x5265c00

    .line 10
    .line 11
    .line 12
    sput-wide v0, Lcom/android/server/healthconnect/common/jobs/HealthConnectDailyJobs;->JOB_RUN_INTERVAL:J

    .line 13
    .line 14
    return-void
.end method

.method public static schedule(Landroid/content/Context;Landroid/os/UserHandle;)V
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
    const-string v3, "hc_daily_job"

    .line 25
    .line 26
    invoke-virtual {v1, v2, v3}, Landroid/os/PersistableBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 27
    .line 28
    .line 29
    new-instance v2, Landroid/app/job/JobInfo$Builder;

    .line 30
    .line 31
    sget v3, Lcom/android/server/healthconnect/common/jobs/HealthConnectDailyJobs;->MIN_JOB_ID:I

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
    invoke-virtual {v2, v1}, Landroid/app/job/JobInfo$Builder;->setExtras(Landroid/os/PersistableBundle;)Landroid/app/job/JobInfo$Builder;

    .line 42
    .line 43
    .line 44
    move-result-object v0

    .line 45
    const/4 v1, 0x1

    .line 46
    invoke-virtual {v0, v1}, Landroid/app/job/JobInfo$Builder;->setRequiresCharging(Z)Landroid/app/job/JobInfo$Builder;

    .line 47
    .line 48
    .line 49
    move-result-object v0

    .line 50
    invoke-virtual {v0, v1}, Landroid/app/job/JobInfo$Builder;->setRequiresDeviceIdle(Z)Landroid/app/job/JobInfo$Builder;

    .line 51
    .line 52
    .line 53
    move-result-object v0

    .line 54
    const-wide/16 v1, 0x2

    .line 55
    .line 56
    sget-wide v3, Lcom/android/server/healthconnect/common/jobs/HealthConnectDailyJobs;->JOB_RUN_INTERVAL:J

    .line 57
    .line 58
    div-long v1, v3, v1

    .line 59
    .line 60
    invoke-virtual {v0, v3, v4, v1, v2}, Landroid/app/job/JobInfo$Builder;->setPeriodic(JJ)Landroid/app/job/JobInfo$Builder;

    .line 61
    .line 62
    .line 63
    move-result-object v0

    .line 64
    const-class v1, Landroid/app/job/JobScheduler;

    .line 65
    .line 66
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 67
    .line 68
    .line 69
    move-result-object p0

    .line 70
    check-cast p0, Landroid/app/job/JobScheduler;

    .line 71
    .line 72
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 73
    .line 74
    .line 75
    move-object v1, p0

    .line 76
    check-cast v1, Landroid/app/job/JobScheduler;

    .line 77
    .line 78
    const-string v1, "HEALTH_CONNECT_DAILY_JOB"

    .line 79
    .line 80
    invoke-virtual {p0, v1}, Landroid/app/job/JobScheduler;->forNamespace(Ljava/lang/String;)Landroid/app/job/JobScheduler;

    .line 81
    .line 82
    .line 83
    move-result-object p0

    .line 84
    invoke-virtual {v0}, Landroid/app/job/JobInfo$Builder;->build()Landroid/app/job/JobInfo;

    .line 85
    .line 86
    .line 87
    move-result-object v0

    .line 88
    invoke-static {p0, p1, v0}, Lcom/android/server/healthconnect/HealthConnectDailyService;->schedule(Landroid/app/job/JobScheduler;Landroid/os/UserHandle;Landroid/app/job/JobInfo;)V

    .line 89
    .line 90
    .line 91
    return-void
.end method
