.class Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$SatelliteNetworkCallback;
.super Landroid/net/ConnectivityManager$NetworkCallback;
.source "SatelliteCoarseUsageMetricsCollector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SatelliteNetworkCallback"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;


# direct methods
.method private constructor <init>(Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;)V
    .registers 2

    .line 250
    iput-object p1, p0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$SatelliteNetworkCallback;->this$0:Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;

    invoke-direct {p0}, Landroid/net/ConnectivityManager$NetworkCallback;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$SatelliteNetworkCallback;-><init>(Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;)V

    return-void
.end method


# virtual methods
.method public onLost(Landroid/net/Network;)V
    .registers 8

    .line 265
    iget-object v0, p0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$SatelliteNetworkCallback;->this$0:Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;

    invoke-static {v0}, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;->-$$Nest$fgetmDeps(Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;)Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$Dependencies;

    move-result-object v0

    iget-object v1, p0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$SatelliteNetworkCallback;->this$0:Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;

    invoke-static {v1}, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;->-$$Nest$fgetmNsm(Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;)Landroid/app/usage/NetworkStatsManager;

    move-result-object v1

    iget-object v2, p0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$SatelliteNetworkCallback;->this$0:Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;

    iget-wide v2, v2, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;->mStartTime:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$Dependencies;->getSummary(Landroid/app/usage/NetworkStatsManager;J)Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;

    move-result-object v0

    .line 267
    iget-object v1, p0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$SatelliteNetworkCallback;->this$0:Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;

    invoke-static {v1}, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;->-$$Nest$fgetmSatelliteBaseline(Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;)Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;->minus(Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;)Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;

    move-result-object v0

    .line 268
    iget-object v1, p0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$SatelliteNetworkCallback;->this$0:Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;

    invoke-static {v1}, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;->-$$Nest$fgetmDeps(Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;)Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$Dependencies;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$Dependencies;->reportUsage(Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;)V

    .line 269
    iget-object v1, p0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$SatelliteNetworkCallback;->this$0:Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;

    invoke-static {v1}, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;->-$$Nest$fgetmReportedUsage(Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;)Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;->add(Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;)V

    .line 273
    iget-object v1, p0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$SatelliteNetworkCallback;->this$0:Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;

    invoke-static {v1}, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;->-$$Nest$mupdateStartTimestamp(Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;)V

    .line 274
    iget-object v1, p0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$SatelliteNetworkCallback;->this$0:Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;

    invoke-static {v1}, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;->-$$Nest$fgetmDeps(Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;)Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$Dependencies;

    move-result-object v2

    iget-object v3, p0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$SatelliteNetworkCallback;->this$0:Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;

    invoke-static {v3}, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;->-$$Nest$fgetmNsm(Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;)Landroid/app/usage/NetworkStatsManager;

    move-result-object v3

    iget-object p0, p0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$SatelliteNetworkCallback;->this$0:Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;

    iget-wide v4, p0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;->mStartTime:J

    invoke-virtual {v2, v3, v4, v5}, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$Dependencies;->getSummary(Landroid/app/usage/NetworkStatsManager;J)Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;->-$$Nest$fputmSatelliteBaseline(Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;)V

    .line 275
    invoke-static {}, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onLost: Last satellite network "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", Reported usage: "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
