.class public Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;
.super Ljava/lang/Object;
.source "SatelliteCoarseUsageMetricsCollector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MyStatsEntry"
.end annotation


# instance fields
.field public rxBytes:J

.field public txBytes:J


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 187
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 188
    iput-wide v0, p0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;->rxBytes:J

    .line 189
    iput-wide v0, p0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;->txBytes:J

    return-void
.end method

.method public constructor <init>(JJ)V
    .registers 5

    .line 197
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 198
    iput-wide p1, p0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;->rxBytes:J

    .line 199
    iput-wide p3, p0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;->txBytes:J

    return-void
.end method

.method public constructor <init>(Landroid/app/usage/NetworkStats$Bucket;)V
    .registers 4

    .line 192
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 193
    invoke-virtual {p1}, Landroid/app/usage/NetworkStats$Bucket;->getRxBytes()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;->rxBytes:J

    .line 194
    invoke-virtual {p1}, Landroid/app/usage/NetworkStats$Bucket;->getTxBytes()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;->txBytes:J

    return-void
.end method


# virtual methods
.method public add(Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;)V
    .registers 6

    .line 208
    iget-wide v0, p0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;->rxBytes:J

    iget-wide v2, p1, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;->rxBytes:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;->rxBytes:J

    .line 209
    iget-wide v0, p0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;->txBytes:J

    iget-wide v2, p1, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;->txBytes:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;->txBytes:J

    return-void
.end method

.method public minus(Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;)Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;
    .registers 7

    .line 241
    new-instance v0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;

    iget-wide v1, p0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;->rxBytes:J

    iget-wide v3, p1, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;->rxBytes:J

    sub-long/2addr v1, v3

    iget-wide v3, p0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;->txBytes:J

    iget-wide p0, p1, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;->txBytes:J

    sub-long/2addr v3, p0

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;-><init>(JJ)V

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 246
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{rxBytes="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;->rxBytes:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", txBytes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;->txBytes:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
