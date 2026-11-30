.class public final Lcom/android/server/healthconnect/telemetry/dataquality/LatencyMetricsLogger;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public mLatencyMetricsCollector:Lcom/android/server/healthconnect/telemetry/dataquality/LatencyMetricsCollector;

.field public mStatsLog:Landroid/health/HealthFitnessStatsLog;


# virtual methods
.method public final logLatency(ILjava/util/List;)V
    .registers 10

    .line 1
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 2
    .line 3
    .line 4
    move-result-object p2

    .line 5
    :goto_4
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-eqz v0, :cond_21

    .line 10
    .line 11
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    check-cast v0, Lcom/android/server/healthconnect/telemetry/dataquality/LatencyMetricsCollector$LatencyMetricsData;

    .line 16
    .line 17
    iget-object v1, p0, Lcom/android/server/healthconnect/telemetry/dataquality/LatencyMetricsLogger;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 18
    .line 19
    iget-object v3, v0, Lcom/android/server/healthconnect/telemetry/dataquality/LatencyMetricsCollector$LatencyMetricsData;->packageName:Ljava/lang/String;

    .line 20
    .line 21
    iget-object v0, v0, Lcom/android/server/healthconnect/telemetry/dataquality/LatencyMetricsCollector$LatencyMetricsData;->latency:Ljava/time/Duration;

    .line 22
    .line 23
    invoke-virtual {v0}, Ljava/time/Duration;->toMillis()J

    .line 24
    .line 25
    .line 26
    move-result-wide v5

    .line 27
    const/16 v2, 0x474

    .line 28
    .line 29
    move v4, p1

    .line 30
    invoke-virtual/range {v1 .. v6}, Landroid/health/HealthFitnessStatsLog;->write(ILjava/lang/String;IJ)V

    .line 31
    .line 32
    .line 33
    goto :goto_4

    .line 34
    :cond_21
    return-void
.end method
