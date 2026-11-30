.class public Lcom/android/server/compos/IsolatedCompilationJobService;
.super Landroid/app/job/JobService;
.source "IsolatedCompilationJobService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/compos/IsolatedCompilationJobService$CompilationJob;,
        Lcom/android/server/compos/IsolatedCompilationJobService$CompilationCallback;
    }
.end annotation


# static fields
.field private static final STAGED_APEX_JOB_ID:I = 0x4e4fdb

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final mCurrentJob:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Lcom/android/server/compos/IsolatedCompilationJobService$CompilationJob;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$fgetmCurrentJob(Lcom/android/server/compos/IsolatedCompilationJobService;)Ljava/util/concurrent/atomic/AtomicReference;
    .registers 1

    iget-object p0, p0, Lcom/android/server/compos/IsolatedCompilationJobService;->mCurrentJob:Ljava/util/concurrent/atomic/AtomicReference;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    sget-object v0, Lcom/android/server/compos/IsolatedCompilationJobService;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 46
    const-class v0, Lcom/android/server/compos/IsolatedCompilationJobService;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/compos/IsolatedCompilationJobService;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 45
    invoke-direct {p0}, Landroid/app/job/JobService;-><init>()V

    .line 49
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    iput-object v0, p0, Lcom/android/server/compos/IsolatedCompilationJobService;->mCurrentJob:Ljava/util/concurrent/atomic/AtomicReference;

    return-void
.end method

.method static isStagedApexJobScheduled(Landroid/app/job/JobScheduler;)Z
    .registers 2
    .param p0, "scheduler"    # Landroid/app/job/JobScheduler;

    .line 74
    const v0, 0x4e4fdb

    invoke-virtual {p0, v0}, Landroid/app/job/JobScheduler;->getPendingJob(I)Landroid/app/job/JobInfo;

    move-result-object v0

    if-eqz v0, :cond_b

    const/4 v0, 0x1

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    :goto_c
    return v0
.end method

.method static scheduleStagedApexJob(Landroid/app/job/JobScheduler;)V
    .registers 6
    .param p0, "scheduler"    # Landroid/app/job/JobScheduler;

    .line 52
    new-instance v0, Landroid/content/ComponentName;

    .line 53
    const-class v1, Lcom/android/server/compos/IsolatedCompilationJobService;

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "android"

    invoke-direct {v0, v2, v1}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 55
    .local v0, "serviceName":Landroid/content/ComponentName;
    new-instance v1, Landroid/app/job/JobInfo$Builder;

    const v2, 0x4e4fdb

    invoke-direct {v1, v2, v0}, Landroid/app/job/JobInfo$Builder;-><init>(ILandroid/content/ComponentName;)V

    sget-object v2, Ljava/util/concurrent/TimeUnit;->MINUTES:Ljava/util/concurrent/TimeUnit;

    .line 57
    const-wide/16 v3, 0x3c

    invoke-virtual {v2, v3, v4}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Landroid/app/job/JobInfo$Builder;->setMinimumLatency(J)Landroid/app/job/JobInfo$Builder;

    move-result-object v1

    .line 59
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/app/job/JobInfo$Builder;->setRequiresDeviceIdle(Z)Landroid/app/job/JobInfo$Builder;

    move-result-object v1

    .line 60
    invoke-virtual {v1, v2}, Landroid/app/job/JobInfo$Builder;->setRequiresCharging(Z)Landroid/app/job/JobInfo$Builder;

    move-result-object v1

    .line 61
    invoke-virtual {v1, v2}, Landroid/app/job/JobInfo$Builder;->setRequiresStorageNotLow(Z)Landroid/app/job/JobInfo$Builder;

    move-result-object v1

    .line 62
    invoke-virtual {v1}, Landroid/app/job/JobInfo$Builder;->build()Landroid/app/job/JobInfo;

    move-result-object v1

    .line 55
    invoke-virtual {p0, v1}, Landroid/app/job/JobScheduler;->schedule(Landroid/app/job/JobInfo;)I

    move-result v1

    .line 63
    .local v1, "result":I
    if-ne v1, v2, :cond_3d

    .line 64
    const/4 v2, 0x2

    invoke-static {v2}, Lcom/android/server/compos/IsolatedCompilationMetrics;->onCompilationScheduled(I)V

    goto :goto_47

    .line 67
    :cond_3d
    invoke-static {v2}, Lcom/android/server/compos/IsolatedCompilationMetrics;->onCompilationScheduled(I)V

    .line 69
    sget-object v2, Lcom/android/server/compos/IsolatedCompilationJobService;->TAG:Ljava/lang/String;

    const-string v3, "Failed to schedule staged APEX job"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 71
    :goto_47
    return-void
.end method


# virtual methods
.method onCompletion(Landroid/app/job/JobParameters;Z)V
    .registers 6
    .param p1, "params"    # Landroid/app/job/JobParameters;
    .param p2, "succeeded"    # Z

    .line 130
    sget-object v0, Lcom/android/server/compos/IsolatedCompilationJobService;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onCompletion, succeeded="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 132
    iget-object v0, p0, Lcom/android/server/compos/IsolatedCompilationJobService;->mCurrentJob:Ljava/util/concurrent/atomic/AtomicReference;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/compos/IsolatedCompilationJobService$CompilationJob;

    .line 133
    .local v0, "job":Lcom/android/server/compos/IsolatedCompilationJobService$CompilationJob;
    if-nez v0, :cond_24

    .line 135
    return-void

    .line 140
    :cond_24
    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1}, Lcom/android/server/compos/IsolatedCompilationJobService;->jobFinished(Landroid/app/job/JobParameters;Z)V

    .line 141
    return-void
.end method

.method public onStartJob(Landroid/app/job/JobParameters;)Z
    .registers 12
    .param p1, "params"    # Landroid/app/job/JobParameters;

    .line 79
    sget-object v0, Lcom/android/server/compos/IsolatedCompilationJobService;->TAG:Ljava/lang/String;

    const-string v1, "Starting job"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 85
    iget-object v0, p0, Lcom/android/server/compos/IsolatedCompilationJobService;->mCurrentJob:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/compos/IsolatedCompilationJobService$CompilationJob;

    .line 86
    .local v0, "oldJob":Lcom/android/server/compos/IsolatedCompilationJobService$CompilationJob;
    if-eqz v0, :cond_1a

    .line 88
    sget-object v1, Lcom/android/server/compos/IsolatedCompilationJobService;->TAG:Ljava/lang/String;

    const-string v2, "Another job is in progress, skipping"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 89
    const/4 v1, 0x0

    return v1

    .line 92
    :cond_1a
    new-instance v1, Lcom/android/server/compos/IsolatedCompilationMetrics;

    invoke-direct {v1}, Lcom/android/server/compos/IsolatedCompilationMetrics;-><init>()V

    .line 94
    .local v1, "metrics":Lcom/android/server/compos/IsolatedCompilationMetrics;
    new-instance v2, Lcom/android/server/compos/IsolatedCompilationJobService$CompilationJob;

    new-instance v3, Lcom/android/server/compos/IsolatedCompilationJobService$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0}, Lcom/android/server/compos/IsolatedCompilationJobService$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/compos/IsolatedCompilationJobService;)V

    invoke-direct {v2, v3, p1, v1}, Lcom/android/server/compos/IsolatedCompilationJobService$CompilationJob;-><init>(Lcom/android/server/compos/IsolatedCompilationJobService$CompilationCallback;Landroid/app/job/JobParameters;Lcom/android/server/compos/IsolatedCompilationMetrics;)V

    move-object v8, v2

    .line 96
    .local v8, "newJob":Lcom/android/server/compos/IsolatedCompilationJobService$CompilationJob;
    iget-object v2, p0, Lcom/android/server/compos/IsolatedCompilationJobService;->mCurrentJob:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v2, v8}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 101
    new-instance v9, Lcom/android/server/compos/IsolatedCompilationJobService$1;

    const-string v4, "IsolatedCompilationJob_starter"

    move-object v2, v9

    move-object v3, p0

    move-object v5, v8

    move-object v6, v1

    move-object v7, p1

    invoke-direct/range {v2 .. v7}, Lcom/android/server/compos/IsolatedCompilationJobService$1;-><init>(Lcom/android/server/compos/IsolatedCompilationJobService;Ljava/lang/String;Lcom/android/server/compos/IsolatedCompilationJobService$CompilationJob;Lcom/android/server/compos/IsolatedCompilationMetrics;Landroid/app/job/JobParameters;)V

    .line 114
    invoke-virtual {v9}, Lcom/android/server/compos/IsolatedCompilationJobService$1;->start()V

    .line 115
    const/4 v2, 0x1

    return v2
.end method

.method public onStopJob(Landroid/app/job/JobParameters;)Z
    .registers 4
    .param p1, "params"    # Landroid/app/job/JobParameters;

    .line 120
    iget-object v0, p0, Lcom/android/server/compos/IsolatedCompilationJobService;->mCurrentJob:Ljava/util/concurrent/atomic/AtomicReference;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/compos/IsolatedCompilationJobService$CompilationJob;

    .line 121
    .local v0, "job":Lcom/android/server/compos/IsolatedCompilationJobService$CompilationJob;
    if-nez v0, :cond_d

    .line 122
    const/4 v1, 0x0

    return v1

    .line 124
    :cond_d
    invoke-virtual {v0}, Lcom/android/server/compos/IsolatedCompilationJobService$CompilationJob;->stop()V

    .line 125
    const/4 v1, 0x1

    return v1
.end method
