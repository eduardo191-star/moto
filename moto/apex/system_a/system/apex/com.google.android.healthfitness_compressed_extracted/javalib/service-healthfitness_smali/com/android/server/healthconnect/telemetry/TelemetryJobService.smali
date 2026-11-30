.class public final Lcom/android/server/healthconnect/telemetry/TelemetryJobService;
.super Landroid/app/job/JobService;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final synthetic $r8$clinit:I

.field private static volatile sUserHandle:Landroid/os/UserHandle;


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

.method public static setupForUser(Landroid/os/UserHandle;)V
    .registers 1

    .line 1
    sput-object p0, Lcom/android/server/healthconnect/telemetry/TelemetryJobService;->sUserHandle:Landroid/os/UserHandle;

    .line 2
    .line 3
    return-void
.end method


# virtual methods
.method public final onStartJob(Landroid/app/job/JobParameters;)Z
    .registers 6

    .line 1
    invoke-virtual {p1}, Landroid/app/job/JobParameters;->getExtras()Landroid/os/PersistableBundle;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const-string v1, "user_id"

    .line 6
    .line 7
    const/4 v2, -0x1

    .line 8
    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    const/4 v1, 0x0

    .line 13
    const-string v3, "DataQualityTelemetryJobService"

    .line 14
    .line 15
    if-eq v0, v2, :cond_58

    .line 16
    .line 17
    sget-object v2, Lcom/android/server/healthconnect/telemetry/TelemetryJobService;->sUserHandle:Landroid/os/UserHandle;

    .line 18
    .line 19
    if-nez v2, :cond_15

    .line 20
    .line 21
    goto :goto_58

    .line 22
    :cond_15
    sget-object v2, Lcom/android/server/healthconnect/telemetry/TelemetryJobService;->sUserHandle:Landroid/os/UserHandle;

    .line 23
    .line 24
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    invoke-virtual {v2}, Landroid/os/UserHandle;->getIdentifier()I

    .line 28
    .line 29
    .line 30
    move-result v2

    .line 31
    if-eq v0, v2, :cond_32

    .line 32
    .line 33
    new-instance p0, Ljava/lang/StringBuilder;

    .line 34
    .line 35
    const-string p1, "onStartJob called for a non-active user "

    .line 36
    .line 37
    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 38
    .line 39
    .line 40
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 41
    .line 42
    .line 43
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object p0

    .line 47
    invoke-static {v3, p0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 48
    .line 49
    .line 50
    return v1

    .line 51
    :cond_32
    sget-object v0, Lcom/android/server/healthconnect/injector/HealthConnectInjector;->sHealthConnectInjector:Lcom/android/server/healthconnect/injector/HealthConnectInjector;

    .line 52
    .line 53
    if-eqz v0, :cond_52

    .line 54
    .line 55
    move-object v1, v0

    .line 56
    check-cast v1, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;

    .line 57
    .line 58
    iget-object v1, v1, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mThreadScheduler:Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

    .line 59
    .line 60
    invoke-virtual {v0}, Lcom/android/server/healthconnect/injector/HealthConnectInjector;->getDataQualityTelemetryJobScheduler()Lcom/android/server/healthconnect/telemetry/dataquality/DataQualityTelemetryJobScheduler;

    .line 61
    .line 62
    .line 63
    move-result-object v0

    .line 64
    new-instance v2, Lcom/android/server/healthconnect/telemetry/TelemetryJobService$$ExternalSyntheticLambda0;

    .line 65
    .line 66
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 67
    .line 68
    .line 69
    iput-object p0, v2, Lcom/android/server/healthconnect/telemetry/TelemetryJobService$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/healthconnect/telemetry/TelemetryJobService;

    .line 70
    .line 71
    iput-object v0, v2, Lcom/android/server/healthconnect/telemetry/TelemetryJobService$$ExternalSyntheticLambda0;->f$1:Lcom/android/server/healthconnect/telemetry/dataquality/DataQualityTelemetryJobScheduler;

    .line 72
    .line 73
    iput-object p1, v2, Lcom/android/server/healthconnect/telemetry/TelemetryJobService$$ExternalSyntheticLambda0;->f$2:Landroid/app/job/JobParameters;

    .line 74
    .line 75
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 76
    .line 77
    .line 78
    invoke-virtual {v1, v2}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->scheduleInternalTask(Ljava/lang/Runnable;)V

    .line 79
    .line 80
    .line 81
    const/4 p0, 0x1

    .line 82
    return p0

    .line 83
    :cond_52
    const-string p0, "Please initialize an instance of injector and call setInstance."

    .line 84
    .line 85
    invoke-static {p0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 86
    .line 87
    .line 88
    return v1

    .line 89
    :cond_58
    :goto_58
    const-string p0, "onStartJob called for unknown user"

    .line 90
    .line 91
    invoke-static {v3, p0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 92
    .line 93
    .line 94
    return v1
.end method

.method public final onStopJob(Landroid/app/job/JobParameters;)Z
    .registers 2

    .line 1
    const/4 p0, 0x0

    .line 2
    return p0
.end method
