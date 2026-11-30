.class public Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$Dependencies;
.super Ljava/lang/Object;
.source "SatelliteCoarseUsageMetricsCollector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Dependencies"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 120
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getBackgroundThreadHandler()Landroid/os/Handler;
    .registers 1

    .line 168
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/BackgroundThread;->getHandler()Landroid/os/Handler;

    move-result-object p0

    return-object p0
.end method

.method public getCurrentTimeMillis()J
    .registers 3

    .line 173
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method public getMaxBucketDuration()J
    .registers 3

    .line 178
    invoke-static {}, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;->-$$Nest$sfgetMAX_NETSTATS_BUCKET_DURATION_MS()J

    move-result-wide v0

    return-wide v0
.end method

.method public getSummary(Landroid/app/usage/NetworkStatsManager;J)Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;
    .registers 10

    .line 142
    new-instance p0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;

    invoke-direct {p0}, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;-><init>()V

    .line 148
    invoke-static {}, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;->-$$Nest$sfgetSATELLITE_TEMPLATE()Landroid/net/NetworkTemplate;

    move-result-object v1

    const-wide v4, 0x7fffffffffffffffL

    move-object v0, p1

    move-wide v2, p2

    invoke-virtual/range {v0 .. v5}, Landroid/app/usage/NetworkStatsManager;->querySummary(Landroid/net/NetworkTemplate;JJ)Landroid/app/usage/NetworkStats;

    move-result-object p1

    if-nez p1, :cond_17

    goto :goto_2e

    .line 157
    :cond_17
    new-instance p2, Landroid/app/usage/NetworkStats$Bucket;

    invoke-direct {p2}, Landroid/app/usage/NetworkStats$Bucket;-><init>()V

    .line 158
    :goto_1c
    invoke-virtual {p1}, Landroid/app/usage/NetworkStats;->hasNextBucket()Z

    move-result p3

    if-eqz p3, :cond_2e

    .line 159
    invoke-virtual {p1, p2}, Landroid/app/usage/NetworkStats;->getNextBucket(Landroid/app/usage/NetworkStats$Bucket;)Z

    .line 160
    new-instance p3, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;

    invoke-direct {p3, p2}, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;-><init>(Landroid/app/usage/NetworkStats$Bucket;)V

    invoke-virtual {p0, p3}, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;->add(Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;)V

    goto :goto_1c

    :cond_2e
    :goto_2e
    return-object p0
.end method

.method public reportUsage(Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;)V
    .registers 14

    .line 125
    invoke-static {}, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x2

    iget-wide v4, p1, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;->rxBytes:J

    const/16 v0, 0x44e

    const/16 v1, 0x3e8

    invoke-static/range {v0 .. v5}, Landroid/net/connectivity/com/android/net/module/util/FrameworkConnectivityStatsLog;->write_non_chained(IILjava/lang/String;IJ)V

    .line 130
    invoke-static {}, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x1

    iget-wide v10, p1, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;->txBytes:J

    const/16 v6, 0x44e

    const/16 v7, 0x3e8

    invoke-static/range {v6 .. v11}, Landroid/net/connectivity/com/android/net/module/util/FrameworkConnectivityStatsLog;->write_non_chained(IILjava/lang/String;IJ)V

    return-void
.end method
