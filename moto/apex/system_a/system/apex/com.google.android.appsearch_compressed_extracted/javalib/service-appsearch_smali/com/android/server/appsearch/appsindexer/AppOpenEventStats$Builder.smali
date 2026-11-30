.class public final Lcom/android/server/appsearch/appsindexer/AppOpenEventStats$Builder;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public mAppSearchPutLatencyMillis:J

.field public mAppSearchSetSchemaLatencyMillis:J

.field public mForceUpdateTriggered:Z

.field public mLastAppUpdateTimestampMillis:J

.field public mNumberOfAppOpenEventsAdded:I

.field public mTotalLatencyMillis:J

.field public mUpdateStartTimestampMillis:J

.field public mUpdateStatusCodes:Ljava/util/Set;

.field public mUsageStatsManagerReadLatencyMillis:J


# virtual methods
.method public final build()Lcom/android/server/appsearch/appsindexer/AppOpenEventStats;
    .registers 4

    .line 1
    new-instance v0, Lcom/android/server/appsearch/appsindexer/AppOpenEventStats;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    new-instance v1, Landroid/util/ArraySet;

    .line 7
    .line 8
    iget-object v2, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventStats$Builder;->mUpdateStatusCodes:Ljava/util/Set;

    .line 9
    .line 10
    invoke-direct {v1, v2}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    .line 11
    .line 12
    .line 13
    invoke-static {v1}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    iput-object v1, v0, Lcom/android/server/appsearch/appsindexer/AppOpenEventStats;->mUpdateStatusCodes:Ljava/util/Set;

    .line 18
    .line 19
    iget v1, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventStats$Builder;->mNumberOfAppOpenEventsAdded:I

    .line 20
    .line 21
    iput v1, v0, Lcom/android/server/appsearch/appsindexer/AppOpenEventStats;->mNumberOfAppOpenEventsAdded:I

    .line 22
    .line 23
    iget-wide v1, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventStats$Builder;->mTotalLatencyMillis:J

    .line 24
    .line 25
    iput-wide v1, v0, Lcom/android/server/appsearch/appsindexer/AppOpenEventStats;->mTotalLatencyMillis:J

    .line 26
    .line 27
    iget-wide v1, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventStats$Builder;->mUsageStatsManagerReadLatencyMillis:J

    .line 28
    .line 29
    iput-wide v1, v0, Lcom/android/server/appsearch/appsindexer/AppOpenEventStats;->mUsageStatsManagerReadLatencyMillis:J

    .line 30
    .line 31
    iget-wide v1, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventStats$Builder;->mAppSearchSetSchemaLatencyMillis:J

    .line 32
    .line 33
    iput-wide v1, v0, Lcom/android/server/appsearch/appsindexer/AppOpenEventStats;->mAppSearchSetSchemaLatencyMillis:J

    .line 34
    .line 35
    iget-wide v1, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventStats$Builder;->mAppSearchPutLatencyMillis:J

    .line 36
    .line 37
    iput-wide v1, v0, Lcom/android/server/appsearch/appsindexer/AppOpenEventStats;->mAppSearchPutLatencyMillis:J

    .line 38
    .line 39
    iget-wide v1, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventStats$Builder;->mUpdateStartTimestampMillis:J

    .line 40
    .line 41
    iput-wide v1, v0, Lcom/android/server/appsearch/appsindexer/AppOpenEventStats;->mUpdateStartTimestampMillis:J

    .line 42
    .line 43
    iget-wide v1, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventStats$Builder;->mLastAppUpdateTimestampMillis:J

    .line 44
    .line 45
    iput-wide v1, v0, Lcom/android/server/appsearch/appsindexer/AppOpenEventStats;->mLastAppUpdateTimestampMillis:J

    .line 46
    .line 47
    iget-boolean p0, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventStats$Builder;->mForceUpdateTriggered:Z

    .line 48
    .line 49
    iput-boolean p0, v0, Lcom/android/server/appsearch/appsindexer/AppOpenEventStats;->mForceUpdateTriggered:Z

    .line 50
    .line 51
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 52
    .line 53
    .line 54
    return-object v0
.end method
