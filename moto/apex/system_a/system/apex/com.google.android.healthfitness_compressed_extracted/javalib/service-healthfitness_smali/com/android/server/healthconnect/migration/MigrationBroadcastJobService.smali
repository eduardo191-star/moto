.class public Lcom/android/server/healthconnect/migration/MigrationBroadcastJobService;
.super Landroid/app/job/JobService;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final synthetic $r8$clinit:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 1
    invoke-direct {p0}, Landroid/app/job/JobService;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method


# virtual methods
.method public final onStartJob(Landroid/app/job/JobParameters;)Z
    .registers 4

    .line 1
    :try_start_0
    invoke-virtual {p0}, Landroid/app/job/JobService;->getApplicationContext()Landroid/content/Context;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-virtual {p1}, Landroid/app/job/JobParameters;->getExtras()Landroid/os/PersistableBundle;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    const-string v0, "userId"

    .line 10
    .line 11
    invoke-virtual {p1, v0}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    .line 12
    .line 13
    .line 14
    move-result p1

    .line 15
    sget-object v0, Lcom/android/server/healthconnect/injector/HealthConnectInjector;->sHealthConnectInjector:Lcom/android/server/healthconnect/injector/HealthConnectInjector;

    .line 16
    .line 17
    if-eqz v0, :cond_26

    .line 18
    .line 19
    check-cast v0, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;

    .line 20
    .line 21
    iget-object v0, v0, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mThreadScheduler:Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

    .line 22
    .line 23
    new-instance v1, Lcom/android/server/healthconnect/migration/MigrationBroadcastJobService$$ExternalSyntheticLambda0;

    .line 24
    .line 25
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 26
    .line 27
    .line 28
    iput-object p0, v1, Lcom/android/server/healthconnect/migration/MigrationBroadcastJobService$$ExternalSyntheticLambda0;->f$0:Landroid/content/Context;

    .line 29
    .line 30
    iput p1, v1, Lcom/android/server/healthconnect/migration/MigrationBroadcastJobService$$ExternalSyntheticLambda0;->f$1:I

    .line 31
    .line 32
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 33
    .line 34
    .line 35
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->scheduleInternalTask(Ljava/lang/Runnable;)V

    .line 36
    .line 37
    .line 38
    goto :goto_36

    .line 39
    :cond_26
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 40
    .line 41
    const-string p1, "Please initialize an instance of injector and call setInstance."

    .line 42
    .line 43
    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 44
    .line 45
    .line 46
    throw p0
    :try_end_2e
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_2e} :catch_2e

    .line 47
    :catch_2e
    move-exception p0

    .line 48
    const-string p1, "MigrationBroadcastJobService"

    .line 49
    .line 50
    const-string v0, "Scheduled job failed to run"

    .line 51
    .line 52
    invoke-static {p1, v0, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 53
    .line 54
    .line 55
    :goto_36
    const/4 p0, 0x0

    .line 56
    return p0
.end method

.method public final onStopJob(Landroid/app/job/JobParameters;)Z
    .registers 2

    .line 1
    const/4 p0, 0x0

    .line 2
    return p0
.end method
