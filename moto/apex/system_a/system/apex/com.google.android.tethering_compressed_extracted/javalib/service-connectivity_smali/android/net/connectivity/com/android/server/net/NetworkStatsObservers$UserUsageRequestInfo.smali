.class Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$UserUsageRequestInfo;
.super Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;
.source "NetworkStatsObservers.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "UserUsageRequestInfo"
.end annotation


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;Landroid/net/DataUsageRequest;Landroid/net/connectivity/android/net/netstats/IUsageCallback;IILjava/lang/String;I)V
    .registers 8

    .line 414
    invoke-direct/range {p0 .. p7}, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;-><init>(Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;Landroid/net/DataUsageRequest;Landroid/net/connectivity/android/net/netstats/IUsageCallback;IILjava/lang/String;I)V

    return-void
.end method

.method private getTotalBytesForNetworkUid(Landroid/net/NetworkTemplate;I)J
    .registers 16

    .line 447
    :try_start_0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;->mCollection:Landroid/net/NetworkStatsCollection;

    iget v11, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;->mAccessLevel:I

    iget v12, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;->mCallingUid:I

    const/4 v2, 0x0

    const/4 v4, -0x1

    const/4 v5, 0x0

    const/4 v6, -0x1

    const-wide/high16 v7, -0x8000000000000000L

    const-wide v9, 0x7fffffffffffffffL

    move-object v1, p1

    move v3, p2

    invoke-virtual/range {v0 .. v12}, Landroid/net/NetworkStatsCollection;->getHistory(Landroid/net/NetworkTemplate;Landroid/telephony/SubscriptionPlan;IIIIJJII)Landroid/net/NetworkStatsHistory;

    move-result-object p0

    .line 452
    invoke-virtual {p0}, Landroid/net/NetworkStatsHistory;->getTotalBytes()J

    move-result-wide p0
    :try_end_1b
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_1b} :catch_1c

    return-wide p0

    :catch_1c
    const-wide/16 p0, 0x0

    return-wide p0
.end method


# virtual methods
.method protected checkStats()Z
    .registers 8

    .line 420
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;->mCollection:Landroid/net/NetworkStatsCollection;

    iget v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;->mAccessLevel:I

    iget v2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;->mCallingUid:I

    invoke-virtual {v0, v1, v2}, Landroid/net/NetworkStatsCollection;->getRelevantUids(II)[I

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    .line 422
    :goto_c
    array-length v3, v0

    if-ge v2, v3, :cond_26

    .line 423
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;->mRequest:Landroid/net/DataUsageRequest;

    iget-object v3, v3, Landroid/net/DataUsageRequest;->template:Landroid/net/NetworkTemplate;

    aget v4, v0, v2

    invoke-direct {p0, v3, v4}, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$UserUsageRequestInfo;->getTotalBytesForNetworkUid(Landroid/net/NetworkTemplate;I)J

    move-result-wide v3

    .line 424
    iget-object v5, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;->mRequest:Landroid/net/DataUsageRequest;

    iget-wide v5, v5, Landroid/net/DataUsageRequest;->thresholdInBytes:J

    cmp-long v3, v3, v5

    if-lez v3, :cond_23

    const/4 p0, 0x1

    return p0

    :cond_23
    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    :cond_26
    return v1
.end method

.method protected recordSample(Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$StatsContext;)V
    .registers 6

    .line 436
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;->mRecorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    iget-object v0, p1, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$StatsContext;->mUidSnapshot:Landroid/net/NetworkStats;

    iget-object v1, p1, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$StatsContext;->mActiveUidIfaces:Landroid/util/ArrayMap;

    iget-wide v2, p1, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$StatsContext;->mCurrentTime:J

    invoke-virtual {p0, v0, v1, v2, v3}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->recordSnapshotLocked(Landroid/net/NetworkStats;Ljava/util/Map;J)V

    return-void
.end method
