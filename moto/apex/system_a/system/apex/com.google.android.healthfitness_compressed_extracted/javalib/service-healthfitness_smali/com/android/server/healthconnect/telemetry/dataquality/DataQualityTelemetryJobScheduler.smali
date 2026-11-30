.class public final Lcom/android/server/healthconnect/telemetry/dataquality/DataQualityTelemetryJobScheduler;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final HC_DATA_QUALITY_TELEMETRY_JOBS_NAMESPACE:Ljava/lang/String; = "HC_DATA_QUALITY_TELEMETRY_JOBS_NAMESPACE"

.field static final JOB_FLEX_INTERVAL:J

.field static final JOB_RUN_INTERVAL:J

.field public static final MIN_JOB_ID:I


# instance fields
.field public mCompletenessStatsCollector:Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector;

.field public mCompletenessStatsLogger:Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsLogger;

.field public mContext:Landroid/content/Context;

.field public mDataGranularityStatsLogger:Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsLogger;

.field public mLatencyMetricsLogger:Lcom/android/server/healthconnect/telemetry/dataquality/LatencyMetricsLogger;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 1
    const-class v0, Lcom/android/server/healthconnect/telemetry/dataquality/DataQualityTelemetryJobScheduler;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    sput v0, Lcom/android/server/healthconnect/telemetry/dataquality/DataQualityTelemetryJobScheduler;->MIN_JOB_ID:I

    .line 8
    .line 9
    const-wide/32 v0, 0x240c8400

    .line 10
    .line 11
    .line 12
    sput-wide v0, Lcom/android/server/healthconnect/telemetry/dataquality/DataQualityTelemetryJobScheduler;->JOB_RUN_INTERVAL:J

    .line 13
    .line 14
    const-wide/32 v0, 0x5265c00

    .line 15
    .line 16
    .line 17
    sput-wide v0, Lcom/android/server/healthconnect/telemetry/dataquality/DataQualityTelemetryJobScheduler;->JOB_FLEX_INTERVAL:J

    .line 18
    .line 19
    return-void
.end method


# virtual methods
.method public final schedule()V
    .registers 7

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/telemetry/dataquality/DataQualityTelemetryJobScheduler;->mContext:Landroid/content/Context;

    .line 2
    .line 3
    const-class v1, Landroid/app/job/JobScheduler;

    .line 4
    .line 5
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    check-cast v0, Landroid/app/job/JobScheduler;

    .line 10
    .line 11
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    const-string v1, "HC_DATA_QUALITY_TELEMETRY_JOBS_NAMESPACE"

    .line 15
    .line 16
    invoke-virtual {v0, v1}, Landroid/app/job/JobScheduler;->forNamespace(Ljava/lang/String;)Landroid/app/job/JobScheduler;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    iget-object v1, p0, Lcom/android/server/healthconnect/telemetry/dataquality/DataQualityTelemetryJobScheduler;->mContext:Landroid/content/Context;

    .line 21
    .line 22
    invoke-virtual {v1}, Landroid/content/Context;->getUser()Landroid/os/UserHandle;

    .line 23
    .line 24
    .line 25
    move-result-object v1

    .line 26
    invoke-virtual {v1}, Landroid/os/UserHandle;->getIdentifier()I

    .line 27
    .line 28
    .line 29
    move-result v1

    .line 30
    new-instance v2, Landroid/content/ComponentName;

    .line 31
    .line 32
    iget-object p0, p0, Lcom/android/server/healthconnect/telemetry/dataquality/DataQualityTelemetryJobScheduler;->mContext:Landroid/content/Context;

    .line 33
    .line 34
    const-class v3, Lcom/android/server/healthconnect/telemetry/TelemetryJobService;

    .line 35
    .line 36
    invoke-direct {v2, p0, v3}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 37
    .line 38
    .line 39
    new-instance p0, Landroid/os/PersistableBundle;

    .line 40
    .line 41
    invoke-direct {p0}, Landroid/os/PersistableBundle;-><init>()V

    .line 42
    .line 43
    .line 44
    const-string v3, "user_id"

    .line 45
    .line 46
    invoke-virtual {p0, v3, v1}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 47
    .line 48
    .line 49
    new-instance v3, Landroid/app/job/JobInfo$Builder;

    .line 50
    .line 51
    sget v4, Lcom/android/server/healthconnect/telemetry/dataquality/DataQualityTelemetryJobScheduler;->MIN_JOB_ID:I

    .line 52
    .line 53
    add-int/2addr v4, v1

    .line 54
    invoke-direct {v3, v4, v2}, Landroid/app/job/JobInfo$Builder;-><init>(ILandroid/content/ComponentName;)V

    .line 55
    .line 56
    .line 57
    invoke-virtual {v3, p0}, Landroid/app/job/JobInfo$Builder;->setExtras(Landroid/os/PersistableBundle;)Landroid/app/job/JobInfo$Builder;

    .line 58
    .line 59
    .line 60
    move-result-object p0

    .line 61
    const/4 v1, 0x1

    .line 62
    invoke-virtual {p0, v1}, Landroid/app/job/JobInfo$Builder;->setRequiresCharging(Z)Landroid/app/job/JobInfo$Builder;

    .line 63
    .line 64
    .line 65
    move-result-object p0

    .line 66
    invoke-virtual {p0, v1}, Landroid/app/job/JobInfo$Builder;->setRequiresDeviceIdle(Z)Landroid/app/job/JobInfo$Builder;

    .line 67
    .line 68
    .line 69
    move-result-object p0

    .line 70
    sget-wide v2, Lcom/android/server/healthconnect/telemetry/dataquality/DataQualityTelemetryJobScheduler;->JOB_RUN_INTERVAL:J

    .line 71
    .line 72
    sget-wide v4, Lcom/android/server/healthconnect/telemetry/dataquality/DataQualityTelemetryJobScheduler;->JOB_FLEX_INTERVAL:J

    .line 73
    .line 74
    invoke-virtual {p0, v2, v3, v4, v5}, Landroid/app/job/JobInfo$Builder;->setPeriodic(JJ)Landroid/app/job/JobInfo$Builder;

    .line 75
    .line 76
    .line 77
    move-result-object p0

    .line 78
    invoke-virtual {p0}, Landroid/app/job/JobInfo$Builder;->build()Landroid/app/job/JobInfo;

    .line 79
    .line 80
    .line 81
    move-result-object p0

    .line 82
    invoke-virtual {v0, p0}, Landroid/app/job/JobScheduler;->schedule(Landroid/app/job/JobInfo;)I

    .line 83
    .line 84
    .line 85
    move-result p0

    .line 86
    if-eq p0, v1, :cond_5e

    .line 87
    .line 88
    const-string p0, "DataQualityTelemetryJobScheduler"

    .line 89
    .line 90
    const-string v0, "Failed to schedule the DataQualityTelemetryJob"

    .line 91
    .line 92
    invoke-static {p0, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 93
    .line 94
    .line 95
    :cond_5e
    return-void
.end method
