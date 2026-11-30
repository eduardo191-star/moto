.class Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$NetworkUsageRequestInfo;
.super Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;
.source "NetworkStatsObservers.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "NetworkUsageRequestInfo"
.end annotation


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;Landroid/net/DataUsageRequest;Landroid/net/connectivity/android/net/netstats/IUsageCallback;IILjava/lang/String;I)V
    .registers 8

    .line 371
    invoke-direct/range {p0 .. p7}, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;-><init>(Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;Landroid/net/DataUsageRequest;Landroid/net/connectivity/android/net/netstats/IUsageCallback;IILjava/lang/String;I)V

    return-void
.end method

.method private getTotalBytesForNetwork(Landroid/net/NetworkTemplate;)J
    .registers 10

    .line 403
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;->mCollection:Landroid/net/NetworkStatsCollection;

    iget v6, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;->mAccessLevel:I

    iget v7, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;->mCallingUid:I

    const-wide/high16 v2, -0x8000000000000000L

    const-wide v4, 0x7fffffffffffffffL

    move-object v1, p1

    invoke-virtual/range {v0 .. v7}, Landroid/net/NetworkStatsCollection;->getSummary(Landroid/net/NetworkTemplate;JJII)Landroid/net/NetworkStats;

    move-result-object p0

    .line 406
    invoke-virtual {p0}, Landroid/net/NetworkStats;->getTotalBytes()J

    move-result-wide p0

    return-wide p0
.end method


# virtual methods
.method protected checkStats()Z
    .registers 5

    .line 377
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;->mRequest:Landroid/net/DataUsageRequest;

    iget-object v0, v0, Landroid/net/DataUsageRequest;->template:Landroid/net/NetworkTemplate;

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$NetworkUsageRequestInfo;->getTotalBytesForNetwork(Landroid/net/NetworkTemplate;)J

    move-result-wide v0

    .line 382
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;->mRequest:Landroid/net/DataUsageRequest;

    iget-wide v2, p0, Landroid/net/DataUsageRequest;->thresholdInBytes:J

    cmp-long p0, v0, v2

    if-lez p0, :cond_12

    const/4 p0, 0x1

    return p0

    :cond_12
    const/4 p0, 0x0

    return p0
.end method

.method protected recordSample(Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$StatsContext;)V
    .registers 6

    .line 393
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;->mRecorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    iget-object v0, p1, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$StatsContext;->mXtSnapshot:Landroid/net/NetworkStats;

    iget-object v1, p1, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$StatsContext;->mActiveIfaces:Landroid/util/ArrayMap;

    iget-wide v2, p1, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$StatsContext;->mCurrentTime:J

    invoke-virtual {p0, v0, v1, v2, v3}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->recordSnapshotLocked(Landroid/net/NetworkStats;Ljava/util/Map;J)V

    return-void
.end method
