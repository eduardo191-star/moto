.class public Lcom/android/system/virtualmachine/SecretkeeperJobService;
.super Landroid/app/job/JobService;
.source "SecretkeeperJobService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/system/virtualmachine/SecretkeeperJobService$SecretkeeperJob;
    }
.end annotation


# static fields
.field private static final JOBSCHEDULER_NAMESPACE:Ljava/lang/String; = "VirtualizationSystemService"

.field private static final JOB_ID:I = 0x1

.field private static final TAG:Ljava/lang/String;

.field private static final sJob:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Lcom/android/system/virtualmachine/SecretkeeperJobService$SecretkeeperJob;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    sget-object v0, Lcom/android/system/virtualmachine/SecretkeeperJobService;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsJob()Ljava/util/concurrent/atomic/AtomicReference;
    .registers 1

    sget-object v0, Lcom/android/system/virtualmachine/SecretkeeperJobService;->sJob:Ljava/util/concurrent/atomic/AtomicReference;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 53
    const-class v0, Lcom/android/system/virtualmachine/SecretkeeperJobService;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/system/virtualmachine/SecretkeeperJobService;->TAG:Ljava/lang/String;

    .line 56
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    sput-object v0, Lcom/android/system/virtualmachine/SecretkeeperJobService;->sJob:Ljava/util/concurrent/atomic/AtomicReference;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 52
    invoke-direct {p0}, Landroid/app/job/JobService;-><init>()V

    return-void
.end method

.method static scheduleJob(Landroid/app/job/JobScheduler;)V
    .registers 6
    .param p0, "scheduler"    # Landroid/app/job/JobScheduler;

    .line 60
    :try_start_0
    new-instance v0, Landroid/content/ComponentName;

    const-string v1, "android"

    const-class v2, Lcom/android/system/virtualmachine/SecretkeeperJobService;

    .line 61
    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 62
    .local v0, "serviceName":Landroid/content/ComponentName;
    const-string v1, "VirtualizationSystemService"

    invoke-virtual {p0, v1}, Landroid/app/job/JobScheduler;->forNamespace(Ljava/lang/String;)Landroid/app/job/JobScheduler;

    move-result-object v1

    move-object p0, v1

    .line 63
    new-instance v1, Landroid/app/job/JobInfo$Builder;

    const/4 v2, 0x1

    invoke-direct {v1, v2, v0}, Landroid/app/job/JobInfo$Builder;-><init>(ILandroid/content/ComponentName;)V

    .line 66
    invoke-virtual {v1, v2}, Landroid/app/job/JobInfo$Builder;->setRequiresDeviceIdle(Z)Landroid/app/job/JobInfo$Builder;

    move-result-object v1

    .line 67
    invoke-virtual {v1, v2}, Landroid/app/job/JobInfo$Builder;->setRequiresCharging(Z)Landroid/app/job/JobInfo$Builder;

    move-result-object v1

    .line 68
    const-wide/32 v3, 0x5265c00

    invoke-virtual {v1, v3, v4}, Landroid/app/job/JobInfo$Builder;->setPeriodic(J)Landroid/app/job/JobInfo$Builder;

    move-result-object v1

    .line 69
    invoke-virtual {v1}, Landroid/app/job/JobInfo$Builder;->build()Landroid/app/job/JobInfo;

    move-result-object v1

    .line 63
    invoke-virtual {p0, v1}, Landroid/app/job/JobScheduler;->schedule(Landroid/app/job/JobInfo;)I

    move-result v1

    if-eq v1, v2, :cond_3b

    .line 71
    sget-object v1, Lcom/android/system/virtualmachine/SecretkeeperJobService;->TAG:Ljava/lang/String;

    const-string v2, "Unable to schedule job"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 72
    return-void

    .line 74
    :cond_3b
    sget-object v1, Lcom/android/system/virtualmachine/SecretkeeperJobService;->TAG:Ljava/lang/String;

    const-string v2, "Scheduled job"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_42
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_42} :catch_44

    .line 77
    nop

    .end local v0    # "serviceName":Landroid/content/ComponentName;
    goto :goto_4c

    .line 75
    :catch_44
    move-exception v0

    .line 76
    .local v0, "e":Ljava/lang/Exception;
    sget-object v1, Lcom/android/system/virtualmachine/SecretkeeperJobService;->TAG:Ljava/lang/String;

    const-string v2, "Failed to schedule job"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 78
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_4c
    return-void
.end method


# virtual methods
.method public onStartJob(Landroid/app/job/JobParameters;)Z
    .registers 5
    .param p1, "params"    # Landroid/app/job/JobParameters;

    .line 82
    sget-object v0, Lcom/android/system/virtualmachine/SecretkeeperJobService;->TAG:Ljava/lang/String;

    const-string v1, "Starting job"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 84
    new-instance v0, Lcom/android/system/virtualmachine/SecretkeeperJobService$SecretkeeperJob;

    invoke-virtual {p0}, Lcom/android/system/virtualmachine/SecretkeeperJobService;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/android/system/virtualmachine/SecretkeeperJobService$SecretkeeperJob;-><init>(Landroid/content/pm/PackageManager;)V

    .line 85
    .local v0, "job":Lcom/android/system/virtualmachine/SecretkeeperJobService$SecretkeeperJob;
    sget-object v1, Lcom/android/system/virtualmachine/SecretkeeperJobService;->sJob:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 87
    new-instance v1, Lcom/android/system/virtualmachine/SecretkeeperJobService$1;

    const-string v2, "SecretkeeperJob"

    invoke-direct {v1, p0, v2, v0, p1}, Lcom/android/system/virtualmachine/SecretkeeperJobService$1;-><init>(Lcom/android/system/virtualmachine/SecretkeeperJobService;Ljava/lang/String;Lcom/android/system/virtualmachine/SecretkeeperJobService$SecretkeeperJob;Landroid/app/job/JobParameters;)V

    .line 100
    invoke-virtual {v1}, Lcom/android/system/virtualmachine/SecretkeeperJobService$1;->start()V

    .line 102
    const/4 v1, 0x1

    return v1
.end method

.method public onStopJob(Landroid/app/job/JobParameters;)Z
    .registers 4
    .param p1, "params"    # Landroid/app/job/JobParameters;

    .line 107
    sget-object v0, Lcom/android/system/virtualmachine/SecretkeeperJobService;->TAG:Ljava/lang/String;

    const-string v1, "Stopping job"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 108
    sget-object v0, Lcom/android/system/virtualmachine/SecretkeeperJobService;->sJob:Ljava/util/concurrent/atomic/AtomicReference;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/system/virtualmachine/SecretkeeperJobService$SecretkeeperJob;

    .line 109
    .local v0, "job":Lcom/android/system/virtualmachine/SecretkeeperJobService$SecretkeeperJob;
    if-eqz v0, :cond_15

    .line 110
    invoke-virtual {v0}, Lcom/android/system/virtualmachine/SecretkeeperJobService$SecretkeeperJob;->stop()V

    .line 112
    :cond_15
    const/4 v1, 0x0

    return v1
.end method
