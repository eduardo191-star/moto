.class public Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;
.super Ljava/lang/Object;
.source "ProvisionMetricsStats.java"


# static fields
.field public static final blacklist INVALID_TIME:I = -0x1

.field private static blacklist sInstance:Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;


# instance fields
.field private blacklist mIsCanceled:Z

.field private blacklist mIsProvisionRequest:Z

.field private blacklist mProvisioningStartTimeSec:I

.field private blacklist mResultCode:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 1

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;->initializeProvisionParams()V

    return-void
.end method

.method public static blacklist getOrCreateInstance()Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;
    .registers 1

    .line 53
    sget-object v0, Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;->sInstance:Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;

    if-nez v0, :cond_10

    .line 54
    const-string v0, "Create new ProvisionMetricsStats."

    invoke-static {v0}, Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;->logd(Ljava/lang/String;)V

    .line 55
    new-instance v0, Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;

    invoke-direct {v0}, Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;-><init>()V

    sput-object v0, Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;->sInstance:Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;

    .line 57
    :cond_10
    sget-object v0, Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;->sInstance:Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;

    return-object v0
.end method

.method private blacklist initializeProvisionParams()V
    .registers 2

    const/4 v0, -0x1

    .line 99
    iput v0, p0, Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;->mResultCode:I

    .line 100
    iput v0, p0, Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;->mProvisioningStartTimeSec:I

    const/4 v0, 0x0

    .line 101
    iput-boolean v0, p0, Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;->mIsProvisionRequest:Z

    .line 102
    iput-boolean v0, p0, Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;->mIsCanceled:Z

    return-void
.end method

.method private static blacklist logd(Ljava/lang/String;)V
    .registers 1
    .param p0    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 0
    return-void
.end method


# virtual methods
.method public blacklist reportProvisionMetrics()V
    .registers 6

    .line 85
    new-instance v0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteProvisionParams$Builder;

    invoke-direct {v0}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteProvisionParams$Builder;-><init>()V

    iget v1, p0, Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;->mResultCode:I

    .line 87
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteProvisionParams$Builder;->setResultCode(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteProvisionParams$Builder;

    move-result-object v0

    .line 89
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const-wide/16 v3, 0x3e8

    div-long/2addr v1, v3

    long-to-int v1, v1

    iget v2, p0, Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;->mProvisioningStartTimeSec:I

    sub-int/2addr v1, v2

    .line 88
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteProvisionParams$Builder;->setProvisioningTimeSec(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteProvisionParams$Builder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;->mIsProvisionRequest:Z

    .line 90
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteProvisionParams$Builder;->setIsProvisionRequest(Z)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteProvisionParams$Builder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;->mIsCanceled:Z

    .line 91
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteProvisionParams$Builder;->setIsCanceled(Z)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteProvisionParams$Builder;

    move-result-object v0

    .line 92
    invoke-virtual {v0}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteProvisionParams$Builder;->build()Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteProvisionParams;

    move-result-object v0

    .line 93
    invoke-static {}, Lcom/android/internal/telephony/metrics/SatelliteStats;->getInstance()Lcom/android/internal/telephony/metrics/SatelliteStats;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/internal/telephony/metrics/SatelliteStats;->onSatelliteProvisionMetrics(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteProvisionParams;)V

    .line 94
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "reportProvisionMetrics: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteProvisionParams;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;->logd(Ljava/lang/String;)V

    .line 95
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;->initializeProvisionParams()V

    return-void
.end method

.method public blacklist setIsCanceled(Z)Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;
    .registers 2

    .line 79
    iput-boolean p1, p0, Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;->mIsCanceled:Z

    return-object p0
.end method

.method public blacklist setIsProvisionRequest(Z)Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;
    .registers 2

    .line 73
    iput-boolean p1, p0, Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;->mIsProvisionRequest:Z

    return-object p0
.end method

.method public blacklist setProvisioningStartTime()V
    .registers 5

    .line 68
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    long-to-int v0, v0

    iput v0, p0, Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;->mProvisioningStartTimeSec:I

    return-void
.end method

.method public blacklist setResultCode(I)Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;
    .registers 2

    .line 62
    iput p1, p0, Lcom/android/internal/telephony/satellite/metrics/ProvisionMetricsStats;->mResultCode:I

    return-object p0
.end method
