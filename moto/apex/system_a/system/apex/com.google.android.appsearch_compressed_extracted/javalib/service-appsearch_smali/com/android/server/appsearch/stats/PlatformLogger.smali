.class public Lcom/android/server/appsearch/stats/PlatformLogger;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Lcom/android/server/appsearch/InternalAppSearchLogger;


# instance fields
.field public final mConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

.field public mLastCallStatsTimestampMillisLocked:J

.field public final mLastNCalls:Ljava/util/ArrayDeque;

.field public mLastPushTimeMillisLocked:J

.field public final mLock:Ljava/lang/Object;

.field public final mPackageUidCacheLocked:Ljava/util/Map;

.field public final mSkippedSampleCountLocked:Landroid/util/SparseIntArray;

.field public final mUserContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/android/server/appsearch/ServiceAppSearchConfig;)V
    .registers 5

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/lang/Object;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lcom/android/server/appsearch/stats/PlatformLogger;->mLock:Ljava/lang/Object;

    .line 10
    .line 11
    new-instance v0, Landroid/util/SparseIntArray;

    .line 12
    .line 13
    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    .line 14
    .line 15
    .line 16
    iput-object v0, p0, Lcom/android/server/appsearch/stats/PlatformLogger;->mSkippedSampleCountLocked:Landroid/util/SparseIntArray;

    .line 17
    .line 18
    new-instance v0, Landroid/util/ArrayMap;

    .line 19
    .line 20
    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 21
    .line 22
    .line 23
    iput-object v0, p0, Lcom/android/server/appsearch/stats/PlatformLogger;->mPackageUidCacheLocked:Ljava/util/Map;

    .line 24
    .line 25
    const-wide/16 v0, 0x0

    .line 26
    .line 27
    iput-wide v0, p0, Lcom/android/server/appsearch/stats/PlatformLogger;->mLastPushTimeMillisLocked:J

    .line 28
    .line 29
    iput-wide v0, p0, Lcom/android/server/appsearch/stats/PlatformLogger;->mLastCallStatsTimestampMillisLocked:J

    .line 30
    .line 31
    new-instance v0, Ljava/util/ArrayDeque;

    .line 32
    .line 33
    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    .line 34
    .line 35
    .line 36
    iput-object v0, p0, Lcom/android/server/appsearch/stats/PlatformLogger;->mLastNCalls:Ljava/util/ArrayDeque;

    .line 37
    .line 38
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-object v0, p1

    .line 42
    check-cast v0, Landroid/content/Context;

    .line 43
    .line 44
    iput-object p1, p0, Lcom/android/server/appsearch/stats/PlatformLogger;->mUserContext:Landroid/content/Context;

    .line 45
    .line 46
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 47
    .line 48
    .line 49
    check-cast p2, Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 50
    .line 51
    iput-object p2, p0, Lcom/android/server/appsearch/stats/PlatformLogger;->mConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 52
    .line 53
    return-void
.end method

.method public static getSerializedVmStartAttempts(Ljava/util/List;)[B
    .registers 7

    .line 1
    invoke-static {}, Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts;->newBuilder()Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Builder;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const/4 v1, 0x0

    .line 6
    :goto_5
    move-object v2, p0

    .line 7
    check-cast v2, Ljava/util/ArrayList;

    .line 8
    .line 9
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 10
    .line 11
    .line 12
    move-result v3

    .line 13
    if-ge v1, v3, :cond_47

    .line 14
    .line 15
    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object v2

    .line 19
    check-cast v2, Lcom/android/server/appsearch/stats/VmStartAttemptStats;

    .line 20
    .line 21
    invoke-static {}, Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats;->newBuilder()Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats$Builder;

    .line 22
    .line 23
    .line 24
    move-result-object v3

    .line 25
    iget v4, v2, Lcom/android/server/appsearch/stats/VmStartAttemptStats;->mStatusCode:I

    .line 26
    .line 27
    invoke-static {v4}, Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats$Status$Code;->forNumber(I)Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats$Status$Code;

    .line 28
    .line 29
    .line 30
    move-result-object v4

    .line 31
    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 32
    .line 33
    .line 34
    iget-object v5, v3, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 35
    .line 36
    check-cast v5, Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats;

    .line 37
    .line 38
    invoke-static {v5, v4}, Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats;->-$$Nest$msetStatusCode(Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats;Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats$Status$Code;)V

    .line 39
    .line 40
    .line 41
    iget-wide v4, v2, Lcom/android/server/appsearch/stats/VmStartAttemptStats;->mLatencyMillis:J

    .line 42
    .line 43
    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 44
    .line 45
    .line 46
    iget-object v2, v3, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 47
    .line 48
    check-cast v2, Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats;

    .line 49
    .line 50
    invoke-static {v2, v4, v5}, Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats;->-$$Nest$msetLatencyMillis(Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats;J)V

    .line 51
    .line 52
    .line 53
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 54
    .line 55
    .line 56
    iget-object v2, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 57
    .line 58
    check-cast v2, Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts;

    .line 59
    .line 60
    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 61
    .line 62
    .line 63
    move-result-object v3

    .line 64
    check-cast v3, Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats;

    .line 65
    .line 66
    invoke-static {v2, v3}, Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts;->-$$Nest$maddStats(Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts;Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts$Stats;)V

    .line 67
    .line 68
    .line 69
    add-int/lit8 v1, v1, 0x1

    .line 70
    .line 71
    goto :goto_5

    .line 72
    :cond_47
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 73
    .line 74
    .line 75
    move-result-object p0

    .line 76
    check-cast p0, Lcom/android/server/appsearch/AppSearchMetricsProto$AppSearchVmStartAttempts;

    .line 77
    .line 78
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->toByteArray()[B

    .line 79
    .line 80
    .line 81
    move-result-object p0

    .line 82
    return-object p0
.end method

.method public static logStatsImplLocked(Lcom/android/server/appsearch/appsindexer/AppsUpdateStats;)V
    .registers 25

    move-object/from16 v0, p0

    .line 794
    iget-object v1, v0, Lcom/android/server/appsearch/appsindexer/AppsUpdateStats;->mUpdateStatusCodes:Ljava/util/Set;

    .line 795
    check-cast v1, Landroid/util/ArraySet;

    invoke-virtual {v1}, Landroid/util/ArraySet;->size()I

    move-result v1

    new-array v1, v1, [I

    .line 796
    iget-object v2, v0, Lcom/android/server/appsearch/appsindexer/AppsUpdateStats;->mUpdateStatusCodes:Ljava/util/Set;

    .line 797
    check-cast v2, Landroid/util/ArraySet;

    invoke-virtual {v2}, Landroid/util/ArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v4, 0x0

    :goto_15
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 798
    aput v5, v1, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_15

    .line 799
    :cond_2a
    iget v2, v0, Lcom/android/server/appsearch/appsindexer/AppsUpdateStats;->mUpdateType:I

    .line 800
    iget v4, v0, Lcom/android/server/appsearch/appsindexer/AppsUpdateStats;->mNumberOfAppsAdded:I

    .line 801
    iget v5, v0, Lcom/android/server/appsearch/appsindexer/AppsUpdateStats;->mNumberOfAppsRemoved:I

    .line 802
    iget v6, v0, Lcom/android/server/appsearch/appsindexer/AppsUpdateStats;->mNumberOfAppsUpdated:I

    .line 803
    iget v7, v0, Lcom/android/server/appsearch/appsindexer/AppsUpdateStats;->mNumberOfAppsUnchanged:I

    .line 804
    iget-wide v8, v0, Lcom/android/server/appsearch/appsindexer/AppsUpdateStats;->mTotalLatencyMillis:J

    .line 805
    iget-wide v10, v0, Lcom/android/server/appsearch/appsindexer/AppsUpdateStats;->mPackageManagerLatencyMillis:J

    .line 806
    iget-wide v12, v0, Lcom/android/server/appsearch/appsindexer/AppsUpdateStats;->mAppSearchGetLatencyMillis:J

    .line 807
    iget-wide v14, v0, Lcom/android/server/appsearch/appsindexer/AppsUpdateStats;->mAppSearchSetSchemaLatencyMillis:J

    move/from16 v16, v4

    .line 808
    iget-wide v3, v0, Lcom/android/server/appsearch/appsindexer/AppsUpdateStats;->mAppSearchPutLatencyMillis:J

    move-wide/from16 v17, v3

    .line 809
    iget-wide v3, v0, Lcom/android/server/appsearch/appsindexer/AppsUpdateStats;->mUpdateStartTimestampMillis:J

    move-wide/from16 v19, v3

    .line 810
    iget-wide v3, v0, Lcom/android/server/appsearch/appsindexer/AppsUpdateStats;->mLastAppUpdateTimestampMillis:J

    move-wide/from16 v21, v3

    .line 811
    iget v3, v0, Lcom/android/server/appsearch/appsindexer/AppsUpdateStats;->mNumberOfFunctionsAdded:I

    .line 812
    iget v4, v0, Lcom/android/server/appsearch/appsindexer/AppsUpdateStats;->mApproximateNumberOfFunctionsRemoved:I

    .line 813
    iget v0, v0, Lcom/android/server/appsearch/appsindexer/AppsUpdateStats;->mNumberOfFunctionsUpdated:I

    move/from16 p0, v0

    .line 814
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    move/from16 v23, v4

    const/16 v4, 0x38d

    .line 815
    invoke-virtual {v0, v4}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 816
    invoke-virtual {v0, v2}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 817
    invoke-virtual {v0, v1}, Landroid/util/StatsEvent$Builder;->writeIntArray([I)Landroid/util/StatsEvent$Builder;

    move/from16 v1, v16

    .line 818
    invoke-virtual {v0, v1}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 819
    invoke-virtual {v0, v5}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 820
    invoke-virtual {v0, v6}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 821
    invoke-virtual {v0, v7}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 822
    invoke-virtual {v0, v8, v9}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 823
    invoke-virtual {v0, v10, v11}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 824
    invoke-virtual {v0, v12, v13}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 825
    invoke-virtual {v0, v14, v15}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    move-wide/from16 v1, v17

    .line 826
    invoke-virtual {v0, v1, v2}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    move-wide/from16 v1, v19

    .line 827
    invoke-virtual {v0, v1, v2}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    move-wide/from16 v1, v21

    .line 828
    invoke-virtual {v0, v1, v2}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 829
    invoke-virtual {v0, v3}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    move/from16 v1, v23

    .line 830
    invoke-virtual {v0, v1}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    move/from16 v1, p0

    .line 831
    invoke-virtual {v0, v1}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    const/4 v1, 0x0

    .line 832
    invoke-virtual {v0, v1}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    const-wide/16 v2, 0x0

    .line 833
    invoke-virtual {v0, v2, v3}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 834
    invoke-virtual {v0, v1}, Landroid/util/StatsEvent$Builder;->writeBoolean(Z)Landroid/util/StatsEvent$Builder;

    .line 835
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 836
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v0

    invoke-static {v0}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    return-void
.end method


# virtual methods
.method public addStatsToQueueLocked(Lcom/android/server/appsearch/util/ApiCallRecord;)V
    .registers 3

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/stats/PlatformLogger;->mLastNCalls:Ljava/util/ArrayDeque;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0}, Lcom/android/server/appsearch/stats/PlatformLogger;->trimExcessStatsQueueLocked()V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public createExtraStatsLocked(Ljava/lang/String;IJ)Lcom/android/server/appsearch/stats/PlatformLogger$ExtraStats;
    .registers 6

    .line 1
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/stats/PlatformLogger;->getPackageUidAsUserLocked(Ljava/lang/String;)I

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    invoke-virtual {p0, p2, p3, p4}, Lcom/android/server/appsearch/stats/PlatformLogger;->getSamplingInterval(IJ)I

    .line 6
    .line 7
    .line 8
    move-result p3

    .line 9
    iget-object p4, p0, Lcom/android/server/appsearch/stats/PlatformLogger;->mSkippedSampleCountLocked:Landroid/util/SparseIntArray;

    .line 10
    .line 11
    const/4 v0, 0x0

    .line 12
    invoke-virtual {p4, p2, v0}, Landroid/util/SparseIntArray;->get(II)I

    .line 13
    .line 14
    .line 15
    move-result p4

    .line 16
    iget-object p0, p0, Lcom/android/server/appsearch/stats/PlatformLogger;->mSkippedSampleCountLocked:Landroid/util/SparseIntArray;

    .line 17
    .line 18
    invoke-virtual {p0, p2, v0}, Landroid/util/SparseIntArray;->put(II)V

    .line 19
    .line 20
    .line 21
    new-instance p0, Lcom/android/server/appsearch/stats/PlatformLogger$ExtraStats;

    .line 22
    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    .line 25
    .line 26
    iput p1, p0, Lcom/android/server/appsearch/stats/PlatformLogger$ExtraStats;->mPackageUid:I

    .line 27
    .line 28
    iput p3, p0, Lcom/android/server/appsearch/stats/PlatformLogger$ExtraStats;->mSamplingInterval:I

    .line 29
    .line 30
    iput p4, p0, Lcom/android/server/appsearch/stats/PlatformLogger$ExtraStats;->mSkippedSampleCount:I

    .line 31
    .line 32
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 33
    .line 34
    .line 35
    return-object p0
.end method

.method public final getCachedApiCallStatsLimitForFeatures(J)I
    .registers 4

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 3
    .line 4
    .line 5
    move-result-object v0

    .line 6
    invoke-static {v0}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    invoke-static {p1, p2, v0}, Landroid/app/appsearch/stats/BaseStats;->areFeaturesOn(JLjava/util/List;)Z

    .line 11
    .line 12
    .line 13
    move-result p1

    .line 14
    iget-object p0, p0, Lcom/android/server/appsearch/stats/PlatformLogger;->mConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 15
    .line 16
    const/16 p2, 0x32

    .line 17
    .line 18
    if-eqz p1, :cond_28

    .line 19
    .line 20
    check-cast p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 21
    .line 22
    iget-object p1, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 23
    .line 24
    monitor-enter p1

    .line 25
    :try_start_18
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->throwIfClosedLocked()V

    .line 26
    .line 27
    .line 28
    iget-object p0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 29
    .line 30
    const-string v0, "api_call_stats_limit"

    .line 31
    .line 32
    invoke-virtual {p0, v0, p2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    .line 33
    .line 34
    .line 35
    move-result p0

    .line 36
    monitor-exit p1

    .line 37
    return p0

    .line 38
    :catchall_25
    move-exception p0

    .line 39
    monitor-exit p1
    :try_end_27
    .catchall {:try_start_18 .. :try_end_27} :catchall_25

    .line 40
    throw p0

    .line 41
    :cond_28
    check-cast p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 42
    .line 43
    iget-object p1, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 44
    .line 45
    monitor-enter p1

    .line 46
    :try_start_2d
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->throwIfClosedLocked()V

    .line 47
    .line 48
    .line 49
    iget-object p0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 50
    .line 51
    const-string v0, "api_call_stats_limit"

    .line 52
    .line 53
    invoke-virtual {p0, v0, p2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    .line 54
    .line 55
    .line 56
    move-result p0

    .line 57
    monitor-exit p1

    .line 58
    return p0

    .line 59
    :catchall_3a
    move-exception p0

    .line 60
    monitor-exit p1
    :try_end_3c
    .catchall {:try_start_2d .. :try_end_3c} :catchall_3a

    .line 61
    throw p0
.end method

.method public final getPackageUidAsUserLocked(Ljava/lang/String;)I
    .registers 5

    .line 1
    const/4 v0, -0x1

    .line 2
    if-nez p1, :cond_4

    .line 3
    .line 4
    return v0

    .line 5
    :cond_4
    iget-object v1, p0, Lcom/android/server/appsearch/stats/PlatformLogger;->mPackageUidCacheLocked:Ljava/util/Map;

    .line 6
    .line 7
    check-cast v1, Landroid/util/ArrayMap;

    .line 8
    .line 9
    invoke-virtual {v1, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    check-cast v1, Ljava/lang/Integer;

    .line 14
    .line 15
    if-nez v1, :cond_2b

    .line 16
    .line 17
    iget-object v1, p0, Lcom/android/server/appsearch/stats/PlatformLogger;->mUserContext:Landroid/content/Context;

    .line 18
    .line 19
    :try_start_12
    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 20
    .line 21
    .line 22
    move-result-object v1

    .line 23
    const/4 v2, 0x0

    .line 24
    invoke-virtual {v1, p1, v2}, Landroid/content/pm/PackageManager;->getPackageUid(Ljava/lang/String;I)I

    .line 25
    .line 26
    .line 27
    move-result v1
    :try_end_1b
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_12 .. :try_end_1b} :catch_1c

    .line 28
    goto :goto_1d

    .line 29
    :catch_1c
    move v1, v0

    .line 30
    :goto_1d
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 31
    .line 32
    .line 33
    move-result-object v2

    .line 34
    if-eq v1, v0, :cond_2a

    .line 35
    .line 36
    iget-object p0, p0, Lcom/android/server/appsearch/stats/PlatformLogger;->mPackageUidCacheLocked:Ljava/util/Map;

    .line 37
    .line 38
    check-cast p0, Landroid/util/ArrayMap;

    .line 39
    .line 40
    invoke-virtual {p0, p1, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 41
    .line 42
    .line 43
    :cond_2a
    move-object v1, v2

    .line 44
    :cond_2b
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 45
    .line 46
    .line 47
    move-result p0

    .line 48
    return p0
.end method

.method public final getSamplingInterval(IJ)I
    .registers 8

    .line 1
    const/4 v0, 0x4

    .line 2
    const/4 v1, 0x1

    .line 3
    if-eq p1, v1, :cond_b3

    .line 4
    .line 5
    const/4 v2, 0x3

    .line 6
    if-eq p1, v2, :cond_aa

    .line 7
    .line 8
    if-eq p1, v0, :cond_aa

    .line 9
    .line 10
    const/4 v2, 0x5

    .line 11
    if-eq p1, v2, :cond_aa

    .line 12
    .line 13
    const/4 v2, 0x6

    .line 14
    if-eq p1, v2, :cond_a1

    .line 15
    .line 16
    const/16 v2, 0x9

    .line 17
    .line 18
    if-eq p1, v2, :cond_86

    .line 19
    .line 20
    const/16 v2, 0xa

    .line 21
    .line 22
    if-eq p1, v2, :cond_6b

    .line 23
    .line 24
    const/16 v3, 0xc

    .line 25
    .line 26
    if-eq p1, v3, :cond_50

    .line 27
    .line 28
    const/16 v3, 0xd

    .line 29
    .line 30
    if-eq p1, v3, :cond_aa

    .line 31
    .line 32
    iget-object p0, p0, Lcom/android/server/appsearch/stats/PlatformLogger;->mConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 33
    .line 34
    const/16 v3, 0x26

    .line 35
    .line 36
    if-eq p1, v3, :cond_36

    .line 37
    .line 38
    const/16 v2, 0x27

    .line 39
    .line 40
    if-eq p1, v2, :cond_31

    .line 41
    .line 42
    check-cast p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 43
    .line 44
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getCachedSamplingIntervalDefault()I

    .line 45
    .line 46
    .line 47
    move-result v1

    .line 48
    goto/16 :goto_bb

    .line 49
    .line 50
    :cond_31
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 51
    .line 52
    .line 53
    goto/16 :goto_bb

    .line 54
    .line 55
    :cond_36
    check-cast p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 56
    .line 57
    iget-object p1, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 58
    .line 59
    monitor-enter p1

    .line 60
    :try_start_3b
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->throwIfClosedLocked()V

    .line 61
    .line 62
    .line 63
    iget-object p0, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mAppOpenEventIndexerConfig:Lcom/android/server/appsearch/appsindexer/FrameworkAppOpenEventIndexerConfig;

    .line 64
    .line 65
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 66
    .line 67
    .line 68
    const-string p0, "appsearch"

    .line 69
    .line 70
    const-string v1, "app_open_event_indexer_stats_logging_sampling_rate"

    .line 71
    .line 72
    invoke-static {p0, v1, v2}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    .line 73
    .line 74
    .line 75
    move-result v1

    .line 76
    monitor-exit p1

    .line 77
    goto :goto_bb

    .line 78
    :catchall_4d
    move-exception p0

    .line 79
    monitor-exit p1
    :try_end_4f
    .catchall {:try_start_3b .. :try_end_4f} :catchall_4d

    .line 80
    throw p0

    .line 81
    :cond_50
    iget-object p0, p0, Lcom/android/server/appsearch/stats/PlatformLogger;->mConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 82
    .line 83
    check-cast p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 84
    .line 85
    iget-object p1, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 86
    .line 87
    monitor-enter p1

    .line 88
    :try_start_57
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->throwIfClosedLocked()V

    .line 89
    .line 90
    .line 91
    iget-object v1, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 92
    .line 93
    const-string v2, "sampling_interval_for_global_search_stats"

    .line 94
    .line 95
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getCachedSamplingIntervalDefault()I

    .line 96
    .line 97
    .line 98
    move-result p0

    .line 99
    invoke-virtual {v1, v2, p0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    .line 100
    .line 101
    .line 102
    move-result v1

    .line 103
    monitor-exit p1

    .line 104
    goto :goto_bb

    .line 105
    :catchall_68
    move-exception p0

    .line 106
    monitor-exit p1
    :try_end_6a
    .catchall {:try_start_57 .. :try_end_6a} :catchall_68

    .line 107
    throw p0

    .line 108
    :cond_6b
    iget-object p0, p0, Lcom/android/server/appsearch/stats/PlatformLogger;->mConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 109
    .line 110
    check-cast p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 111
    .line 112
    iget-object p1, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 113
    .line 114
    monitor-enter p1

    .line 115
    :try_start_72
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->throwIfClosedLocked()V

    .line 116
    .line 117
    .line 118
    iget-object v1, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 119
    .line 120
    const-string v2, "sampling_interval_for_optimize_stats"

    .line 121
    .line 122
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getCachedSamplingIntervalDefault()I

    .line 123
    .line 124
    .line 125
    move-result p0

    .line 126
    invoke-virtual {v1, v2, p0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    .line 127
    .line 128
    .line 129
    move-result v1

    .line 130
    monitor-exit p1

    .line 131
    goto :goto_bb

    .line 132
    :catchall_83
    move-exception p0

    .line 133
    monitor-exit p1
    :try_end_85
    .catchall {:try_start_72 .. :try_end_85} :catchall_83

    .line 134
    throw p0

    .line 135
    :cond_86
    iget-object p0, p0, Lcom/android/server/appsearch/stats/PlatformLogger;->mConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 136
    .line 137
    check-cast p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 138
    .line 139
    iget-object p1, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 140
    .line 141
    monitor-enter p1

    .line 142
    :try_start_8d
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->throwIfClosedLocked()V

    .line 143
    .line 144
    .line 145
    iget-object v1, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 146
    .line 147
    const-string v2, "sampling_interval_for_search_stats"

    .line 148
    .line 149
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getCachedSamplingIntervalDefault()I

    .line 150
    .line 151
    .line 152
    move-result p0

    .line 153
    invoke-virtual {v1, v2, p0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    .line 154
    .line 155
    .line 156
    move-result v1

    .line 157
    monitor-exit p1

    .line 158
    goto :goto_bb

    .line 159
    :catchall_9e
    move-exception p0

    .line 160
    monitor-exit p1
    :try_end_a0
    .catchall {:try_start_8d .. :try_end_a0} :catchall_9e

    .line 161
    throw p0

    .line 162
    :cond_a1
    iget-object p0, p0, Lcom/android/server/appsearch/stats/PlatformLogger;->mConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 163
    .line 164
    check-cast p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 165
    .line 166
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getCachedSamplingIntervalForPutDocumentStats()I

    .line 167
    .line 168
    .line 169
    move-result v1

    .line 170
    goto :goto_bb

    .line 171
    :cond_aa
    iget-object p0, p0, Lcom/android/server/appsearch/stats/PlatformLogger;->mConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 172
    .line 173
    check-cast p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 174
    .line 175
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getCachedSamplingIntervalForBatchCallStats()I

    .line 176
    .line 177
    .line 178
    move-result v1

    .line 179
    goto :goto_bb

    .line 180
    :cond_b3
    iget-object p0, p0, Lcom/android/server/appsearch/stats/PlatformLogger;->mConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 181
    .line 182
    check-cast p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 183
    .line 184
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getCachedSamplingIntervalForInitializeStats()I

    .line 185
    .line 186
    .line 187
    move-result v1

    .line 188
    :goto_bb
    const-string p0, "eng"

    .line 189
    .line 190
    sget-object p1, Landroid/os/Build;->TYPE:Ljava/lang/String;

    .line 191
    .line 192
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 193
    .line 194
    .line 195
    move-result p0

    .line 196
    if-nez p0, :cond_cd

    .line 197
    .line 198
    const-string p0, "userdebug"

    .line 199
    .line 200
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 201
    .line 202
    .line 203
    move-result p0

    .line 204
    if-eqz p0, :cond_e1

    .line 205
    .line 206
    :cond_cd
    const/4 p0, 0x0

    .line 207
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 208
    .line 209
    .line 210
    move-result-object p0

    .line 211
    invoke-static {p0}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    .line 212
    .line 213
    .line 214
    move-result-object p0

    .line 215
    invoke-static {p2, p3, p0}, Landroid/app/appsearch/stats/BaseStats;->areFeaturesOn(JLjava/util/List;)Z

    .line 216
    .line 217
    .line 218
    move-result p0

    .line 219
    if-eqz p0, :cond_e1

    .line 220
    .line 221
    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    .line 222
    .line 223
    .line 224
    move-result p0

    .line 225
    return p0

    .line 226
    :cond_e1
    return v1
.end method

.method public final logStats(Landroid/app/appsearch/stats/SchemaMigrationStats;)V
    .registers 6

    .line 130
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 131
    iget-object v0, p0, Lcom/android/server/appsearch/stats/PlatformLogger;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 132
    :try_start_6
    const-string v1, "AppSearchPlatformLogger"

    const-string v2, "SchemaMigrationStats="

    invoke-virtual {p1}, Landroid/app/appsearch/stats/SchemaMigrationStats;->getTotalLatencyMillis()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v1, v2, v3, p1}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 133
    invoke-virtual {p1}, Landroid/app/appsearch/stats/SchemaMigrationStats;->getEnabledFeatures()J

    move-result-wide v1

    const/16 v3, 0x10

    .line 134
    invoke-virtual {p0, v3, v1, v2}, Lcom/android/server/appsearch/stats/PlatformLogger;->shouldLogForTypeLocked(IJ)Z

    move-result v1

    if-eqz v1, :cond_27

    .line 135
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStatsImplLocked(Landroid/app/appsearch/stats/SchemaMigrationStats;)V

    goto :goto_27

    :catchall_25
    move-exception p0

    goto :goto_29

    .line 136
    :cond_27
    :goto_27
    monitor-exit v0

    return-void

    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_6 .. :try_end_2a} :catchall_25

    throw p0
.end method

.method public final logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V
    .registers 12

    .line 1
    iget-wide v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;->mCallReceivedTimestampMillis:J

    .line 2
    .line 3
    iget-object v2, p0, Lcom/android/server/appsearch/stats/PlatformLogger;->mLock:Ljava/lang/Object;

    .line 4
    .line 5
    monitor-enter v2

    .line 6
    :try_start_5
    const-string v3, "AppSearchPlatformLogger"

    .line 7
    .line 8
    const-string v4, "CallStats="

    .line 9
    .line 10
    iget v5, p1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;->mTotalLatencyMillis:I

    .line 11
    .line 12
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 13
    .line 14
    .line 15
    move-result-object v5

    .line 16
    invoke-static {v3, v4, v5, p1}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 17
    .line 18
    .line 19
    iget-wide v3, p0, Lcom/android/server/appsearch/stats/PlatformLogger;->mLastCallStatsTimestampMillisLocked:J

    .line 20
    .line 21
    const-wide/16 v5, 0x0

    .line 22
    .line 23
    cmp-long v5, v3, v5

    .line 24
    .line 25
    const-wide/16 v6, -0x1

    .line 26
    .line 27
    if-lez v5, :cond_25

    .line 28
    .line 29
    sub-long v3, v0, v3

    .line 30
    .line 31
    invoke-static {v3, v4, v6, v7}, Ljava/lang/Math;->max(JJ)J

    .line 32
    .line 33
    .line 34
    move-result-wide v6

    .line 35
    goto :goto_25

    .line 36
    :catchall_23
    move-exception p0

    .line 37
    goto :goto_56

    .line 38
    :cond_25
    :goto_25
    invoke-virtual {p1}, Landroid/app/appsearch/stats/BaseStats;->getEnabledFeatures()J

    .line 39
    .line 40
    .line 41
    move-result-wide v3

    .line 42
    invoke-virtual {p0, v3, v4}, Lcom/android/server/appsearch/stats/PlatformLogger;->getCachedApiCallStatsLimitForFeatures(J)I

    .line 43
    .line 44
    .line 45
    move-result v3

    .line 46
    if-lez v3, :cond_31

    .line 47
    .line 48
    const/4 v3, 0x1

    .line 49
    goto :goto_32

    .line 50
    :cond_31
    const/4 v3, 0x0

    .line 51
    :goto_32
    if-nez v3, :cond_39

    .line 52
    .line 53
    iget-object v4, p0, Lcom/android/server/appsearch/stats/PlatformLogger;->mLastNCalls:Ljava/util/ArrayDeque;

    .line 54
    .line 55
    invoke-virtual {v4}, Ljava/util/ArrayDeque;->clear()V

    .line 56
    .line 57
    .line 58
    :cond_39
    iget v4, p1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;->mCallType:I

    .line 59
    .line 60
    invoke-virtual {p1}, Landroid/app/appsearch/stats/BaseStats;->getEnabledFeatures()J

    .line 61
    .line 62
    .line 63
    move-result-wide v8

    .line 64
    invoke-virtual {p0, v4, v8, v9}, Lcom/android/server/appsearch/stats/PlatformLogger;->shouldLogForTypeLocked(IJ)Z

    .line 65
    .line 66
    .line 67
    move-result v4

    .line 68
    if-eqz v4, :cond_48

    .line 69
    .line 70
    invoke-virtual {p0, p1, v6, v7}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStatsImplLocked(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;J)V

    .line 71
    .line 72
    .line 73
    :cond_48
    if-eqz v3, :cond_52

    .line 74
    .line 75
    new-instance v3, Lcom/android/server/appsearch/util/ApiCallRecord;

    .line 76
    .line 77
    invoke-direct {v3, p1}, Lcom/android/server/appsearch/util/ApiCallRecord;-><init>(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 78
    .line 79
    .line 80
    invoke-virtual {p0, v3}, Lcom/android/server/appsearch/stats/PlatformLogger;->addStatsToQueueLocked(Lcom/android/server/appsearch/util/ApiCallRecord;)V

    .line 81
    .line 82
    .line 83
    :cond_52
    iput-wide v0, p0, Lcom/android/server/appsearch/stats/PlatformLogger;->mLastCallStatsTimestampMillisLocked:J

    .line 84
    .line 85
    monitor-exit v2

    .line 86
    return-void

    .line 87
    :goto_56
    monitor-exit v2
    :try_end_57
    .catchall {:try_start_5 .. :try_end_57} :catchall_23

    .line 88
    throw p0
.end method

.method public final logStats(Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;)V
    .registers 6

    .line 97
    iget-object v0, p0, Lcom/android/server/appsearch/stats/PlatformLogger;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 98
    :try_start_3
    const-string v1, "AppSearchPlatformLogger"

    const-string v2, "InitializeStats="

    .line 99
    iget v3, p1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mTotalLatencyMillis:I

    .line 100
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v1, v2, v3, p1}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 101
    invoke-virtual {p1}, Landroid/app/appsearch/stats/BaseStats;->getEnabledFeatures()J

    move-result-wide v1

    const/4 v3, 0x1

    .line 102
    invoke-virtual {p0, v3, v1, v2}, Lcom/android/server/appsearch/stats/PlatformLogger;->shouldLogForTypeLocked(IJ)Z

    move-result v1

    if-eqz v1, :cond_21

    .line 103
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStatsImplLocked(Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;)V

    goto :goto_21

    :catchall_1f
    move-exception p0

    goto :goto_23

    .line 104
    :cond_21
    :goto_21
    monitor-exit v0

    return-void

    :goto_23
    monitor-exit v0
    :try_end_24
    .catchall {:try_start_3 .. :try_end_24} :catchall_1f

    throw p0
.end method

.method public final logStats(Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;)V
    .registers 6

    .line 112
    iget-object v0, p0, Lcom/android/server/appsearch/stats/PlatformLogger;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 113
    :try_start_3
    const-string v1, "AppSearchPlatformLogger"

    const-string v2, "OptimizeStats="

    .line 114
    iget v3, p1, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mTotalLatencyMillis:I

    .line 115
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v1, v2, v3, p1}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 116
    invoke-virtual {p1}, Landroid/app/appsearch/stats/BaseStats;->getEnabledFeatures()J

    move-result-wide v1

    invoke-virtual {p0, v1, v2}, Lcom/android/server/appsearch/stats/PlatformLogger;->getCachedApiCallStatsLimitForFeatures(J)I

    move-result v1

    if-lez v1, :cond_25

    .line 117
    new-instance v1, Lcom/android/server/appsearch/util/ApiCallRecord;

    invoke-direct {v1, p1}, Lcom/android/server/appsearch/util/ApiCallRecord;-><init>(Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;)V

    invoke-virtual {p0, v1}, Lcom/android/server/appsearch/stats/PlatformLogger;->addStatsToQueueLocked(Lcom/android/server/appsearch/util/ApiCallRecord;)V

    goto :goto_2a

    :catchall_23
    move-exception p0

    goto :goto_3b

    .line 118
    :cond_25
    iget-object v1, p0, Lcom/android/server/appsearch/stats/PlatformLogger;->mLastNCalls:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->clear()V

    .line 119
    :goto_2a
    invoke-virtual {p1}, Landroid/app/appsearch/stats/BaseStats;->getEnabledFeatures()J

    move-result-wide v1

    const/16 v3, 0xa

    invoke-virtual {p0, v3, v1, v2}, Lcom/android/server/appsearch/stats/PlatformLogger;->shouldLogForTypeLocked(IJ)Z

    move-result v1

    if-eqz v1, :cond_39

    .line 120
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStatsImplLocked(Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;)V

    .line 121
    :cond_39
    monitor-exit v0

    return-void

    :goto_3b
    monitor-exit v0
    :try_end_3c
    .catchall {:try_start_3 .. :try_end_3c} :catchall_23

    throw p0
.end method

.method public final logStats(Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;)V
    .registers 6

    .line 155
    iget-object v0, p0, Lcom/android/server/appsearch/stats/PlatformLogger;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 156
    :try_start_3
    const-string v1, "AppSearchPlatformLogger"

    const-string v2, "PersistToDiskStats="

    .line 157
    iget v3, p1, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;->mTotalLatencyMillis:I

    .line 158
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v1, v2, v3, p1}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 159
    invoke-virtual {p1}, Landroid/app/appsearch/stats/BaseStats;->getEnabledFeatures()J

    move-result-wide v1

    const/16 v3, 0xb

    invoke-virtual {p0, v3, v1, v2}, Lcom/android/server/appsearch/stats/PlatformLogger;->shouldLogForTypeLocked(IJ)Z

    move-result v1

    if-eqz v1, :cond_22

    .line 160
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStatsImplLocked(Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;)V

    goto :goto_22

    :catchall_20
    move-exception p0

    goto :goto_24

    .line 161
    :cond_22
    :goto_22
    monitor-exit v0

    return-void

    :goto_24
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_3 .. :try_end_25} :catchall_20

    throw p0
.end method

.method public final logStats(Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;)V
    .registers 6

    .line 89
    iget-object v0, p0, Lcom/android/server/appsearch/stats/PlatformLogger;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 90
    :try_start_3
    const-string v1, "AppSearchPlatformLogger"

    const-string v2, "PutDocumentStats="

    .line 91
    iget v3, p1, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;->mTotalLatencyMillis:I

    .line 92
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v1, v2, v3, p1}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 93
    invoke-virtual {p1}, Landroid/app/appsearch/stats/BaseStats;->getEnabledFeatures()J

    move-result-wide v1

    const/4 v3, 0x6

    .line 94
    invoke-virtual {p0, v3, v1, v2}, Lcom/android/server/appsearch/stats/PlatformLogger;->shouldLogForTypeLocked(IJ)Z

    move-result v1

    if-eqz v1, :cond_21

    .line 95
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStatsImplLocked(Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;)V

    goto :goto_21

    :catchall_1f
    move-exception p0

    goto :goto_23

    .line 96
    :cond_21
    :goto_21
    monitor-exit v0

    return-void

    :goto_23
    monitor-exit v0
    :try_end_24
    .catchall {:try_start_3 .. :try_end_24} :catchall_1f

    throw p0
.end method

.method public logStats(Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;)V
    .registers 6

    .line 105
    iget-object v0, p0, Lcom/android/server/appsearch/stats/PlatformLogger;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 106
    :try_start_3
    const-string v1, "AppSearchPlatformLogger"

    const-string v2, "QueryStats="

    .line 107
    iget v3, p1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mTotalLatencyMillis:I

    .line 108
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v1, v2, v3, p1}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 109
    invoke-virtual {p1}, Landroid/app/appsearch/stats/BaseStats;->getEnabledFeatures()J

    move-result-wide v1

    const/16 v3, 0x9

    invoke-virtual {p0, v3, v1, v2}, Lcom/android/server/appsearch/stats/PlatformLogger;->shouldLogForTypeLocked(IJ)Z

    move-result v1

    if-eqz v1, :cond_22

    .line 110
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStatsImplLocked(Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;)V

    goto :goto_22

    :catchall_20
    move-exception p0

    goto :goto_24

    .line 111
    :cond_22
    :goto_22
    monitor-exit v0

    return-void

    :goto_24
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_3 .. :try_end_25} :catchall_20

    throw p0
.end method

.method public final logStats(Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;)V
    .registers 6

    .line 122
    iget-object v0, p0, Lcom/android/server/appsearch/stats/PlatformLogger;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 123
    :try_start_3
    const-string v1, "AppSearchPlatformLogger"

    const-string v2, "SetSchemaStats="

    .line 124
    iget v3, p1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mTotalLatencyMillis:I

    .line 125
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v1, v2, v3, p1}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 126
    invoke-virtual {p1}, Landroid/app/appsearch/stats/BaseStats;->getEnabledFeatures()J

    move-result-wide v1

    const/4 v3, 0x2

    .line 127
    invoke-virtual {p0, v3, v1, v2}, Lcom/android/server/appsearch/stats/PlatformLogger;->shouldLogForTypeLocked(IJ)Z

    move-result v1

    if-eqz v1, :cond_21

    .line 128
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStatsImplLocked(Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;)V

    goto :goto_21

    :catchall_1f
    move-exception p0

    goto :goto_23

    .line 129
    :cond_21
    :goto_21
    monitor-exit v0

    return-void

    :goto_23
    monitor-exit v0
    :try_end_24
    .catchall {:try_start_3 .. :try_end_24} :catchall_1f

    throw p0
.end method

.method public final logStats(Lcom/android/server/appsearch/stats/VmInitializationStats;)V
    .registers 5

    .line 141
    iget-object p0, p0, Lcom/android/server/appsearch/stats/PlatformLogger;->mLock:Ljava/lang/Object;

    monitor-enter p0

    .line 142
    :try_start_3
    const-string v0, "AppSearchPlatformLogger"

    const-string v1, "VmInitializationStats="

    .line 143
    iget v2, p1, Lcom/android/server/appsearch/stats/VmInitializationStats;->mVmInitType:I

    .line 144
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v0, v1, v2, p1}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 145
    iget v0, p1, Lcom/android/server/appsearch/stats/VmInitializationStats;->mVmInitType:I

    .line 146
    iget-object p1, p1, Lcom/android/server/appsearch/stats/VmInitializationStats;->mVmStartAttemptsStats:Ljava/util/List;

    .line 147
    invoke-static {p1}, Lcom/android/server/appsearch/stats/PlatformLogger;->getSerializedVmStartAttempts(Ljava/util/List;)[B

    move-result-object p1

    .line 148
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v1

    const/16 v2, 0x467

    .line 149
    invoke-virtual {v1, v2}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 150
    invoke-virtual {v1, v0}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 151
    invoke-virtual {v1, p1}, Landroid/util/StatsEvent$Builder;->writeByteArray([B)Landroid/util/StatsEvent$Builder;

    .line 152
    invoke-virtual {v1}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 153
    invoke-virtual {v1}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object p1

    invoke-static {p1}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    .line 154
    monitor-exit p0

    return-void

    :catchall_33
    move-exception p1

    monitor-exit p0
    :try_end_35
    .catchall {:try_start_3 .. :try_end_35} :catchall_33

    throw p1
.end method

.method public final logStats(Ljava/util/List;)V
    .registers 3

    .line 137
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 138
    :cond_7
    iget-object v0, p0, Lcom/android/server/appsearch/stats/PlatformLogger;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 139
    :try_start_a
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStatsImplLocked(Ljava/util/List;)V

    .line 140
    monitor-exit v0

    return-void

    :catchall_f
    move-exception p0

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_a .. :try_end_11} :catchall_f

    throw p0
.end method

.method public final logStatsImplLocked(Landroid/app/appsearch/stats/SchemaMigrationStats;)V
    .registers 20

    move-object/from16 v0, p0

    .line 746
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/server/appsearch/stats/PlatformLogger;->mLastPushTimeMillisLocked:J

    .line 747
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/stats/SchemaMigrationStats;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x10

    .line 748
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/stats/SchemaMigrationStats;->getEnabledFeatures()J

    move-result-wide v3

    .line 749
    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/android/server/appsearch/stats/PlatformLogger;->createExtraStatsLocked(Ljava/lang/String;IJ)Lcom/android/server/appsearch/stats/PlatformLogger$ExtraStats;

    move-result-object v0

    .line 750
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/stats/SchemaMigrationStats;->getDatabase()Ljava/lang/String;

    move-result-object v1

    .line 751
    :try_start_1a
    invoke-static {v1}, Lcom/android/server/appsearch/util/StatsUtil;->calculateHashCodeMd5(Ljava/lang/String;)I

    move-result v5

    .line 752
    iget v2, v0, Lcom/android/server/appsearch/stats/PlatformLogger$ExtraStats;->mSamplingInterval:I

    iget v3, v0, Lcom/android/server/appsearch/stats/PlatformLogger$ExtraStats;->mSkippedSampleCount:I

    iget v4, v0, Lcom/android/server/appsearch/stats/PlatformLogger$ExtraStats;->mPackageUid:I

    .line 753
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/stats/SchemaMigrationStats;->getStatusCode()I

    move-result v6

    .line 754
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/stats/SchemaMigrationStats;->getTotalLatencyMillis()I

    move-result v7

    .line 755
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/stats/SchemaMigrationStats;->getGetSchemaLatencyMillis()I

    move-result v8

    .line 756
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/stats/SchemaMigrationStats;->getQueryAndTransformLatencyMillis()I

    move-result v9

    .line 757
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/stats/SchemaMigrationStats;->getFirstSetSchemaLatencyMillis()I

    move-result v10

    .line 758
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/stats/SchemaMigrationStats;->getSecondSetSchemaLatencyMillis()I

    move-result v11

    .line 759
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/stats/SchemaMigrationStats;->getSaveDocumentLatencyMillis()I

    move-result v12

    .line 760
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/stats/SchemaMigrationStats;->getTotalNeedMigratedDocumentCount()I

    move-result v13

    .line 761
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/stats/SchemaMigrationStats;->getTotalSuccessMigratedDocumentCount()I

    move-result v14

    .line 762
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/stats/SchemaMigrationStats;->getMigrationFailureCount()I

    move-result v15

    .line 763
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/stats/SchemaMigrationStats;->getEnabledFeatures()J

    move-result-wide v16

    .line 764
    invoke-static/range {v2 .. v17}, Lcom/android/server/appsearch/stats/AppSearchStatsLog;->write(IIIIIIIIIIIIIIJ)V
    :try_end_53
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_1a .. :try_end_53} :catch_54
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_1a .. :try_end_53} :catch_54

    return-void

    :catch_54
    move-exception v0

    if-eqz v1, :cond_62

    .line 765
    const-string v2, "Error calculating hash code for database "

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "AppSearchPlatformLogger"

    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_62
    return-void
.end method

.method public final logStatsImplLocked(Lcom/android/server/appsearch/appsindexer/AppOpenEventStats;)V
    .registers 18

    move-object/from16 v0, p1

    .line 986
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    move-object/from16 v3, p0

    iput-wide v1, v3, Lcom/android/server/appsearch/stats/PlatformLogger;->mLastPushTimeMillisLocked:J

    .line 987
    iget-object v1, v0, Lcom/android/server/appsearch/appsindexer/AppOpenEventStats;->mUpdateStatusCodes:Ljava/util/Set;

    .line 988
    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v1

    new-array v1, v1, [I

    .line 989
    iget-object v2, v0, Lcom/android/server/appsearch/appsindexer/AppOpenEventStats;->mUpdateStatusCodes:Ljava/util/Set;

    .line 990
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    :goto_19
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 991
    aput v4, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_19

    .line 992
    :cond_2e
    iget v2, v0, Lcom/android/server/appsearch/appsindexer/AppOpenEventStats;->mNumberOfAppOpenEventsAdded:I

    .line 993
    iget-wide v3, v0, Lcom/android/server/appsearch/appsindexer/AppOpenEventStats;->mTotalLatencyMillis:J

    .line 994
    iget-wide v5, v0, Lcom/android/server/appsearch/appsindexer/AppOpenEventStats;->mUsageStatsManagerReadLatencyMillis:J

    .line 995
    iget-wide v7, v0, Lcom/android/server/appsearch/appsindexer/AppOpenEventStats;->mAppSearchSetSchemaLatencyMillis:J

    .line 996
    iget-wide v9, v0, Lcom/android/server/appsearch/appsindexer/AppOpenEventStats;->mAppSearchPutLatencyMillis:J

    .line 997
    iget-wide v11, v0, Lcom/android/server/appsearch/appsindexer/AppOpenEventStats;->mUpdateStartTimestampMillis:J

    .line 998
    iget-wide v13, v0, Lcom/android/server/appsearch/appsindexer/AppOpenEventStats;->mLastAppUpdateTimestampMillis:J

    .line 999
    iget-boolean v0, v0, Lcom/android/server/appsearch/appsindexer/AppOpenEventStats;->mForceUpdateTriggered:Z

    .line 1000
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v15

    move/from16 p0, v0

    const/16 v0, 0x41a

    .line 1001
    invoke-virtual {v15, v0}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 1002
    invoke-virtual {v15, v1}, Landroid/util/StatsEvent$Builder;->writeIntArray([I)Landroid/util/StatsEvent$Builder;

    .line 1003
    invoke-virtual {v15, v2}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 1004
    invoke-virtual {v15, v3, v4}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 1005
    invoke-virtual {v15, v5, v6}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 1006
    invoke-virtual {v15, v7, v8}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 1007
    invoke-virtual {v15, v9, v10}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 1008
    invoke-virtual {v15, v11, v12}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 1009
    invoke-virtual {v15, v13, v14}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    move/from16 v0, p0

    .line 1010
    invoke-virtual {v15, v0}, Landroid/util/StatsEvent$Builder;->writeBoolean(Z)Landroid/util/StatsEvent$Builder;

    .line 1011
    invoke-virtual {v15}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 1012
    invoke-virtual {v15}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v0

    invoke-static {v0}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    return-void
.end method

.method public final logStatsImplLocked(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;J)V
    .registers 39

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 645
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iput-wide v2, v0, Lcom/android/server/appsearch/stats/PlatformLogger;->mLastPushTimeMillisLocked:J

    .line 646
    iget-object v2, v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;->mPackageName:Ljava/lang/String;

    .line 647
    iget v3, v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;->mCallType:I

    .line 648
    invoke-virtual {v1}, Landroid/app/appsearch/stats/BaseStats;->getEnabledFeatures()J

    move-result-wide v4

    .line 649
    invoke-virtual {v0, v2, v3, v4, v5}, Lcom/android/server/appsearch/stats/PlatformLogger;->createExtraStatsLocked(Ljava/lang/String;IJ)Lcom/android/server/appsearch/stats/PlatformLogger$ExtraStats;

    move-result-object v2

    .line 650
    iget-object v3, v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;->mDatabase:Ljava/lang/String;

    .line 651
    :try_start_18
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 652
    iget-wide v5, v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;->mCallReceivedTimestampMillis:J

    .line 653
    iget-object v7, v0, Lcom/android/server/appsearch/stats/PlatformLogger;->mLastNCalls:Ljava/util/ArrayDeque;

    invoke-virtual {v7}, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_25
    :goto_25
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_42

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/server/appsearch/util/ApiCallRecord;

    .line 654
    iget-wide v9, v8, Lcom/android/server/appsearch/util/ApiCallRecord;->mTimeMillis:J

    .line 655
    iget v11, v8, Lcom/android/server/appsearch/util/ApiCallRecord;->mTotalLatencyMillis:I

    int-to-long v11, v11

    add-long/2addr v9, v11

    cmp-long v9, v9, v5

    if-lez v9, :cond_25

    .line 656
    invoke-interface {v4, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_25

    :catch_3f
    move-exception v0

    goto/16 :goto_ed

    .line 657
    :cond_42
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    new-array v5, v5, [J

    .line 658
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v6

    new-array v6, v6, [I

    .line 659
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v7

    new-array v7, v7, [I

    .line 660
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v8

    new-array v8, v8, [I

    .line 661
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v9

    new-array v9, v9, [I

    .line 662
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v10

    new-array v10, v10, [I

    .line 663
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v11

    new-array v11, v11, [I

    const/4 v12, 0x0

    .line 664
    :goto_6d
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v13

    if-ge v12, v13, :cond_a0

    .line 665
    invoke-virtual {v4, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/android/server/appsearch/util/ApiCallRecord;

    .line 666
    iget-wide v14, v13, Lcom/android/server/appsearch/util/ApiCallRecord;->mTimeMillis:J

    .line 667
    aput-wide v14, v5, v12

    .line 668
    iget v14, v13, Lcom/android/server/appsearch/util/ApiCallRecord;->mCallType:I

    .line 669
    aput v14, v6, v12

    .line 670
    iget-object v14, v13, Lcom/android/server/appsearch/util/ApiCallRecord;->mPackageName:Ljava/lang/String;

    .line 671
    invoke-virtual {v0, v14}, Lcom/android/server/appsearch/stats/PlatformLogger;->getPackageUidAsUserLocked(Ljava/lang/String;)I

    move-result v14

    aput v14, v7, v12

    .line 672
    iget-object v14, v13, Lcom/android/server/appsearch/util/ApiCallRecord;->mDatabaseName:Ljava/lang/String;

    .line 673
    invoke-static {v14}, Lcom/android/server/appsearch/util/StatsUtil;->calculateHashCodeMd5(Ljava/lang/String;)I

    move-result v14

    aput v14, v8, v12

    .line 674
    iget v14, v13, Lcom/android/server/appsearch/util/ApiCallRecord;->mStatusCode:I

    .line 675
    aput v14, v9, v12

    .line 676
    iget v14, v13, Lcom/android/server/appsearch/util/ApiCallRecord;->mTotalLatencyMillis:I

    .line 677
    aput v14, v10, v12

    .line 678
    iget v13, v13, Lcom/android/server/appsearch/util/ApiCallRecord;->mOnExecutorLatencyMillis:I

    .line 679
    aput v13, v11, v12

    add-int/lit8 v12, v12, 0x1

    goto :goto_6d

    :cond_a0
    move-object/from16 v26, v9

    .line 680
    invoke-static {v3}, Lcom/android/server/appsearch/util/StatsUtil;->calculateHashCodeMd5(Ljava/lang/String;)I

    move-result v9

    move-object/from16 v23, v6

    .line 681
    iget v6, v2, Lcom/android/server/appsearch/stats/PlatformLogger$ExtraStats;->mSamplingInterval:I

    move-object/from16 v24, v7

    iget v7, v2, Lcom/android/server/appsearch/stats/PlatformLogger$ExtraStats;->mSkippedSampleCount:I

    iget v0, v2, Lcom/android/server/appsearch/stats/PlatformLogger$ExtraStats;->mPackageUid:I

    move-object/from16 v27, v10

    .line 682
    iget v10, v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;->mStatusCode:I

    move-object/from16 v28, v11

    .line 683
    iget v11, v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;->mTotalLatencyMillis:I

    .line 684
    iget v12, v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;->mCallType:I

    .line 685
    iget v13, v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;->mEstimatedBinderLatencyMillis:I

    .line 686
    iget v14, v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;->mNumOperationsSucceeded:I

    .line 687
    iget v15, v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;->mNumOperationsFailed:I

    .line 688
    invoke-virtual {v1}, Landroid/app/appsearch/stats/BaseStats;->getEnabledFeatures()J

    move-result-wide v16

    .line 689
    iget v2, v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;->mExecutorAcquisitionLatencyMillis:I

    move v4, v0

    int-to-long v0, v2

    .line 690
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/stats/BaseStats;->getLastBlockingOperation()I

    move-result v29

    .line 691
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/stats/BaseStats;->getLastBlockingOperationLatencyMillis()I

    move-result v30

    .line 692
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/stats/BaseStats;->getJavaLockAcquisitionLatencyMillis()I

    move-result v31

    .line 693
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/stats/BaseStats;->getGetVmLatencyMillis()I

    move-result v32

    .line 694
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/stats/BaseStats;->getNumIcingCalls()I

    move-result v33

    .line 695
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/stats/BaseStats;->getUnblockedAppSearchLatencyMillis()I

    move-result v34

    move-wide/from16 v18, p2

    move-wide/from16 v20, v0

    move-object/from16 v22, v5

    move-object/from16 v25, v8

    move v8, v4

    .line 696
    invoke-static/range {v6 .. v34}, Lcom/android/server/appsearch/stats/AppSearchStatsLog;->write(IIIIIIIIIIJJJ[J[I[I[I[I[I[IIIIIII)V
    :try_end_ec
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_18 .. :try_end_ec} :catch_3f
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_18 .. :try_end_ec} :catch_3f

    return-void

    :goto_ed
    if-eqz v3, :cond_fa

    .line 697
    const-string v1, "Error calculating hash code for database "

    invoke-virtual {v1, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "AppSearchPlatformLogger"

    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_fa
    return-void
.end method

.method public final logStatsImplLocked(Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;)V
    .registers 32

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 837
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iput-wide v2, v0, Lcom/android/server/appsearch/stats/PlatformLogger;->mLastPushTimeMillisLocked:J

    .line 838
    invoke-virtual {v1}, Landroid/app/appsearch/stats/BaseStats;->getEnabledFeatures()J

    move-result-wide v2

    const/4 v4, 0x0

    const/4 v5, 0x1

    .line 839
    invoke-virtual {v0, v4, v5, v2, v3}, Lcom/android/server/appsearch/stats/PlatformLogger;->createExtraStatsLocked(Ljava/lang/String;IJ)Lcom/android/server/appsearch/stats/PlatformLogger$ExtraStats;

    move-result-object v0

    .line 840
    iget v2, v0, Lcom/android/server/appsearch/stats/PlatformLogger$ExtraStats;->mSamplingInterval:I

    iget v3, v0, Lcom/android/server/appsearch/stats/PlatformLogger$ExtraStats;->mSkippedSampleCount:I

    iget v0, v0, Lcom/android/server/appsearch/stats/PlatformLogger$ExtraStats;->mPackageUid:I

    .line 841
    iget v4, v1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mStatusCode:I

    .line 842
    iget v6, v1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mTotalLatencyMillis:I

    .line 843
    iget v7, v1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mPrepareSchemaAndNamespacesLatencyMillis:I

    .line 844
    iget v8, v1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mPrepareVisibilityStoreLatencyMillis:I

    .line 845
    iget v9, v1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mNativeLatencyMillis:I

    .line 846
    iget v10, v1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mNativeDocumentStoreRecoveryCause:I

    .line 847
    iget v11, v1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mNativeIndexRestorationCause:I

    .line 848
    iget v12, v1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mNativeSchemaStoreRecoveryCause:I

    .line 849
    iget v13, v1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mNativeDocumentStoreRecoveryLatencyMillis:I

    .line 850
    iget v14, v1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mNativeIndexRestorationLatencyMillis:I

    .line 851
    iget v15, v1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mNativeSchemaStoreRecoveryLatencyMillis:I

    .line 852
    iget v5, v1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mNativeDocumentStoreDataStatus:I

    move/from16 p0, v5

    .line 853
    iget v5, v1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mNativeNumDocuments:I

    move/from16 v16, v5

    .line 854
    iget v5, v1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mNativeNumSchemaTypes:I

    move/from16 v17, v5

    .line 855
    iget-boolean v5, v1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mHasReset:Z

    move/from16 v18, v5

    .line 856
    iget v5, v1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mResetStatusCode:I

    move/from16 v19, v14

    move/from16 v20, v15

    .line 857
    invoke-virtual {v1}, Landroid/app/appsearch/stats/BaseStats;->getEnabledFeatures()J

    move-result-wide v14

    move-wide/from16 v21, v14

    .line 858
    iget v14, v1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mNativeNumPreviousInitFailures:I

    .line 859
    iget v15, v1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mNativeIntegerIndexRestorationCause:I

    move/from16 v23, v15

    .line 860
    iget v15, v1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mNativeQualifiedIdJoinIndexRestorationCause:I

    move/from16 v24, v15

    .line 861
    iget v15, v1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mNativeEmbeddingIndexRestorationCause:I

    move/from16 v25, v15

    .line 862
    iget v15, v1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mNativeInitializeIcuDataStatusCode:I

    move/from16 v26, v15

    .line 863
    iget v15, v1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mNativeNumFailedReindexedDocuments:I

    .line 864
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/stats/BaseStats;->getJavaLockAcquisitionLatencyMillis()I

    move-result v1

    move/from16 v27, v1

    .line 865
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/stats/BaseStats;->getGetVmLatencyMillis()I

    move-result v1

    move/from16 v28, v1

    .line 866
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/stats/BaseStats;->getNumIcingCalls()I

    move-result v1

    move/from16 p1, v1

    .line 867
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v1

    move/from16 v29, v15

    const/16 v15, 0x173

    .line 868
    invoke-virtual {v1, v15}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 869
    invoke-virtual {v1, v2}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 870
    invoke-virtual {v1, v3}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 871
    invoke-virtual {v1, v0}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    const/4 v0, 0x1

    .line 872
    invoke-virtual {v1, v0, v0}, Landroid/util/StatsEvent$Builder;->addBooleanAnnotation(BZ)Landroid/util/StatsEvent$Builder;

    .line 873
    invoke-virtual {v1, v4}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 874
    invoke-virtual {v1, v6}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    const/4 v0, 0x0

    .line 875
    invoke-virtual {v1, v0}, Landroid/util/StatsEvent$Builder;->writeBoolean(Z)Landroid/util/StatsEvent$Builder;

    .line 876
    invoke-virtual {v1, v7}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 877
    invoke-virtual {v1, v8}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 878
    invoke-virtual {v1, v9}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 879
    invoke-static {v1, v10, v11, v12, v13}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(Landroid/util/StatsEvent$Builder;IIII)V

    move/from16 v3, p0

    move/from16 v4, v16

    move/from16 v0, v19

    move/from16 v2, v20

    .line 880
    invoke-static {v1, v0, v2, v3, v4}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(Landroid/util/StatsEvent$Builder;IIII)V

    move/from16 v0, v17

    .line 881
    invoke-virtual {v1, v0}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    move/from16 v0, v18

    .line 882
    invoke-virtual {v1, v0}, Landroid/util/StatsEvent$Builder;->writeBoolean(Z)Landroid/util/StatsEvent$Builder;

    .line 883
    invoke-virtual {v1, v5}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    move-wide/from16 v2, v21

    .line 884
    invoke-virtual {v1, v2, v3}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 885
    invoke-virtual {v1, v14}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    move/from16 v0, v23

    .line 886
    invoke-virtual {v1, v0}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    move/from16 v0, v24

    move/from16 v2, v25

    move/from16 v3, v26

    move/from16 v4, v29

    .line 887
    invoke-static {v1, v0, v2, v3, v4}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(Landroid/util/StatsEvent$Builder;IIII)V

    move/from16 v0, v27

    .line 888
    invoke-virtual {v1, v0}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    move/from16 v0, v28

    .line 889
    invoke-virtual {v1, v0}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    move/from16 v0, p1

    .line 890
    invoke-virtual {v1, v0}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 891
    invoke-virtual {v1}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 892
    invoke-virtual {v1}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v0

    invoke-static {v0}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    return-void
.end method

.method public final logStatsImplLocked(Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;)V
    .registers 29

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 893
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iput-wide v2, v0, Lcom/android/server/appsearch/stats/PlatformLogger;->mLastPushTimeMillisLocked:J

    const/16 v2, 0xa

    .line 894
    invoke-virtual {v1}, Landroid/app/appsearch/stats/BaseStats;->getEnabledFeatures()J

    move-result-wide v3

    const/4 v5, 0x0

    .line 895
    invoke-virtual {v0, v5, v2, v3, v4}, Lcom/android/server/appsearch/stats/PlatformLogger;->createExtraStatsLocked(Ljava/lang/String;IJ)Lcom/android/server/appsearch/stats/PlatformLogger$ExtraStats;

    move-result-object v0

    .line 896
    iget v2, v0, Lcom/android/server/appsearch/stats/PlatformLogger$ExtraStats;->mSamplingInterval:I

    iget v0, v0, Lcom/android/server/appsearch/stats/PlatformLogger$ExtraStats;->mSkippedSampleCount:I

    .line 897
    iget v3, v1, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mStatusCode:I

    .line 898
    iget v4, v1, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mTotalLatencyMillis:I

    .line 899
    iget v5, v1, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mNativeLatencyMillis:I

    .line 900
    iget v6, v1, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mNativeDocumentStoreOptimizeLatencyMillis:I

    .line 901
    iget v7, v1, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mNativeIndexRestorationLatencyMillis:I

    .line 902
    iget v8, v1, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mNativeOriginalDocumentCount:I

    .line 903
    iget v9, v1, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mNativeDeletedDocumentCount:I

    .line 904
    iget v10, v1, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mNativeExpiredDocumentCount:I

    .line 905
    iget-wide v11, v1, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mNativeStorageSizeBeforeBytes:J

    .line 906
    iget-wide v13, v1, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mNativeStorageSizeAfterBytes:J

    move-wide v15, v13

    .line 907
    iget-wide v13, v1, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mNativeTimeSinceLastOptimizeMillis:J

    move-wide/from16 v17, v13

    .line 908
    invoke-virtual {v1}, Landroid/app/appsearch/stats/BaseStats;->getEnabledFeatures()J

    move-result-wide v13

    move-wide/from16 v19, v15

    .line 909
    iget v15, v1, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mIndexRestorationMode:I

    move/from16 v16, v15

    .line 910
    iget v15, v1, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mNumOriginalNamespaces:I

    move/from16 p0, v15

    .line 911
    iget v15, v1, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mNumDeletedNamespaces:I

    .line 912
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/stats/BaseStats;->getLastBlockingOperation()I

    move-result v1

    move/from16 v21, v1

    .line 913
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/stats/BaseStats;->getLastBlockingOperationLatencyMillis()I

    move-result v1

    move/from16 v22, v1

    .line 914
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/stats/BaseStats;->getJavaLockAcquisitionLatencyMillis()I

    move-result v1

    move/from16 v23, v1

    .line 915
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/stats/BaseStats;->getGetVmLatencyMillis()I

    move-result v1

    move/from16 v24, v1

    .line 916
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/stats/BaseStats;->getUnblockedAppSearchLatencyMillis()I

    move-result v1

    move/from16 v25, v1

    .line 917
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/stats/BaseStats;->getNumIcingCalls()I

    move-result v1

    move/from16 p1, v1

    .line 918
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v1

    move/from16 v26, v15

    const/16 v15, 0x17f

    .line 919
    invoke-virtual {v1, v15}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 920
    invoke-virtual {v1, v2}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 921
    invoke-virtual {v1, v0}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 922
    invoke-virtual {v1, v3}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 923
    invoke-virtual {v1, v4}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 924
    invoke-static {v1, v5, v6, v7, v8}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(Landroid/util/StatsEvent$Builder;IIII)V

    .line 925
    invoke-virtual {v1, v9}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 926
    invoke-virtual {v1, v10}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 927
    invoke-virtual {v1, v11, v12}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    move-wide/from16 v2, v19

    .line 928
    invoke-virtual {v1, v2, v3}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    move-wide/from16 v2, v17

    .line 929
    invoke-virtual {v1, v2, v3}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 930
    invoke-virtual {v1, v13, v14}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    move/from16 v0, v16

    .line 931
    invoke-virtual {v1, v0}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    move/from16 v0, p0

    .line 932
    invoke-virtual {v1, v0}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    move/from16 v2, v21

    move/from16 v3, v22

    move/from16 v4, v23

    move/from16 v0, v26

    .line 933
    invoke-static {v1, v0, v2, v3, v4}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(Landroid/util/StatsEvent$Builder;IIII)V

    move/from16 v0, v24

    .line 934
    invoke-virtual {v1, v0}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    move/from16 v0, v25

    .line 935
    invoke-virtual {v1, v0}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    move/from16 v0, p1

    .line 936
    invoke-virtual {v1, v0}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 937
    invoke-virtual {v1}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 938
    invoke-virtual {v1}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v0

    invoke-static {v0}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    return-void
.end method

.method public final logStatsImplLocked(Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;)V
    .registers 29

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 939
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iput-wide v2, v0, Lcom/android/server/appsearch/stats/PlatformLogger;->mLastPushTimeMillisLocked:J

    const/16 v2, 0xa

    .line 940
    invoke-virtual {v1}, Landroid/app/appsearch/stats/BaseStats;->getEnabledFeatures()J

    move-result-wide v3

    const/4 v5, 0x0

    .line 941
    invoke-virtual {v0, v5, v2, v3, v4}, Lcom/android/server/appsearch/stats/PlatformLogger;->createExtraStatsLocked(Ljava/lang/String;IJ)Lcom/android/server/appsearch/stats/PlatformLogger$ExtraStats;

    move-result-object v0

    .line 942
    iget v2, v0, Lcom/android/server/appsearch/stats/PlatformLogger$ExtraStats;->mSamplingInterval:I

    iget v3, v0, Lcom/android/server/appsearch/stats/PlatformLogger$ExtraStats;->mSkippedSampleCount:I

    iget v0, v0, Lcom/android/server/appsearch/stats/PlatformLogger$ExtraStats;->mPackageUid:I

    .line 943
    iget v4, v1, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;->mStatusCode:I

    .line 944
    invoke-virtual {v1}, Landroid/app/appsearch/stats/BaseStats;->getEnabledFeatures()J

    move-result-wide v5

    .line 945
    iget v7, v1, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;->mTriggerCallType:I

    .line 946
    invoke-virtual {v1}, Landroid/app/appsearch/stats/BaseStats;->getLastBlockingOperation()I

    move-result v8

    .line 947
    invoke-virtual {v1}, Landroid/app/appsearch/stats/BaseStats;->getLastBlockingOperationLatencyMillis()I

    move-result v9

    .line 948
    invoke-virtual {v1}, Landroid/app/appsearch/stats/BaseStats;->getJavaLockAcquisitionLatencyMillis()I

    move-result v10

    .line 949
    invoke-virtual {v1}, Landroid/app/appsearch/stats/BaseStats;->getGetVmLatencyMillis()I

    move-result v11

    .line 950
    iget v12, v1, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;->mTotalLatencyMillis:I

    .line 951
    iget-object v13, v1, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;->mPersistType:Lcom/android/server/appsearch/icing/proto/PersistType$Code;

    .line 952
    invoke-virtual {v13}, Lcom/android/server/appsearch/icing/proto/PersistType$Code;->getNumber()I

    move-result v13

    .line 953
    iget v14, v1, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;->mNativeLatencyMillis:I

    .line 954
    iget v15, v1, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;->mBlobStorePersistLatencyMillis:I

    move/from16 p0, v12

    .line 955
    iget v12, v1, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;->mDocumentStoreTotalPersistLatencyMillis:I

    move/from16 v16, v12

    .line 956
    iget v12, v1, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;->mDocumentStoreComponentsPersistLatencyMillis:I

    move/from16 v17, v12

    .line 957
    iget v12, v1, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;->mDocumentStoreChecksumUpdateLatencyMillis:I

    move/from16 v18, v12

    .line 958
    iget v12, v1, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;->mDocumentLogChecksumUpdateLatencyMillis:I

    move/from16 v19, v12

    .line 959
    iget v12, v1, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;->mDocumentLogDataSyncLatencyMillis:I

    move/from16 v20, v12

    .line 960
    iget v12, v1, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;->mSchemaStorePersistLatencyMillis:I

    move/from16 v21, v12

    .line 961
    iget v12, v1, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;->mIndexPersistLatencyMillis:I

    move/from16 v22, v12

    .line 962
    iget v12, v1, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;->mIntegerIndexPersistLatencyMillis:I

    move/from16 v23, v12

    .line 963
    iget v12, v1, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;->mQualifiedIdJoinIndexPersistLatencyMillis:I

    move/from16 v24, v12

    .line 964
    iget v12, v1, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;->mEmbeddingIndexPersistLatencyMillis:I

    .line 965
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/stats/BaseStats;->getUnblockedAppSearchLatencyMillis()I

    move-result v1

    move/from16 v25, v1

    .line 966
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/stats/BaseStats;->getNumIcingCalls()I

    move-result v1

    move/from16 p1, v1

    .line 967
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v1

    move/from16 v26, v12

    const/16 v12, 0x481

    .line 968
    invoke-virtual {v1, v12}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 969
    invoke-virtual {v1, v2}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 970
    invoke-virtual {v1, v3}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 971
    invoke-virtual {v1, v0}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    const/4 v0, 0x1

    .line 972
    invoke-virtual {v1, v0, v0}, Landroid/util/StatsEvent$Builder;->addBooleanAnnotation(BZ)Landroid/util/StatsEvent$Builder;

    .line 973
    invoke-virtual {v1, v4}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 974
    invoke-virtual {v1, v5, v6}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 975
    invoke-virtual {v1, v7}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 976
    invoke-static {v1, v8, v9, v10, v11}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(Landroid/util/StatsEvent$Builder;IIII)V

    move/from16 v0, p0

    .line 977
    invoke-static {v1, v0, v13, v14, v15}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(Landroid/util/StatsEvent$Builder;IIII)V

    move/from16 v0, v16

    move/from16 v2, v17

    move/from16 v3, v18

    move/from16 v4, v19

    .line 978
    invoke-static {v1, v0, v2, v3, v4}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(Landroid/util/StatsEvent$Builder;IIII)V

    move/from16 v0, v20

    move/from16 v2, v21

    move/from16 v3, v22

    move/from16 v4, v23

    .line 979
    invoke-static {v1, v0, v2, v3, v4}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(Landroid/util/StatsEvent$Builder;IIII)V

    move/from16 v0, v24

    .line 980
    invoke-virtual {v1, v0}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    move/from16 v0, v26

    .line 981
    invoke-virtual {v1, v0}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    move/from16 v0, v25

    .line 982
    invoke-virtual {v1, v0}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    move/from16 v0, p1

    .line 983
    invoke-virtual {v1, v0}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 984
    invoke-virtual {v1}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 985
    invoke-virtual {v1}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v0

    invoke-static {v0}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    return-void
.end method

.method public final logStatsImplLocked(Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;)V
    .registers 29

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 766
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iput-wide v2, v0, Lcom/android/server/appsearch/stats/PlatformLogger;->mLastPushTimeMillisLocked:J

    .line 767
    iget-object v2, v1, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;->mPackageName:Ljava/lang/String;

    const/4 v3, 0x6

    .line 768
    invoke-virtual {v1}, Landroid/app/appsearch/stats/BaseStats;->getEnabledFeatures()J

    move-result-wide v4

    .line 769
    invoke-virtual {v0, v2, v3, v4, v5}, Lcom/android/server/appsearch/stats/PlatformLogger;->createExtraStatsLocked(Ljava/lang/String;IJ)Lcom/android/server/appsearch/stats/PlatformLogger$ExtraStats;

    move-result-object v0

    .line 770
    iget-object v2, v1, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;->mDatabase:Ljava/lang/String;

    .line 771
    :try_start_17
    invoke-static {v2}, Lcom/android/server/appsearch/util/StatsUtil;->calculateHashCodeMd5(Ljava/lang/String;)I

    move-result v6

    .line 772
    iget v3, v0, Lcom/android/server/appsearch/stats/PlatformLogger$ExtraStats;->mSamplingInterval:I

    iget v4, v0, Lcom/android/server/appsearch/stats/PlatformLogger$ExtraStats;->mSkippedSampleCount:I

    iget v5, v0, Lcom/android/server/appsearch/stats/PlatformLogger$ExtraStats;->mPackageUid:I

    .line 773
    iget v7, v1, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;->mStatusCode:I

    .line 774
    iget v8, v1, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;->mTotalLatencyMillis:I

    .line 775
    iget v9, v1, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;->mGenerateDocumentProtoLatencyMillis:I

    .line 776
    iget v10, v1, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;->mRewriteDocumentTypesLatencyMillis:I

    .line 777
    iget v11, v1, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;->mNativeLatencyMillis:I

    .line 778
    iget v12, v1, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;->mNativeDocumentStoreLatencyMillis:I

    .line 779
    iget v13, v1, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;->mNativeIndexLatencyMillis:I

    .line 780
    iget v14, v1, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;->mNativeIndexMergeLatencyMillis:I

    .line 781
    iget v15, v1, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;->mNativeDocumentSizeBytes:I

    .line 782
    iget v0, v1, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;->mNativeNumTokensIndexed:I

    .line 783
    invoke-virtual {v1}, Landroid/app/appsearch/stats/BaseStats;->getEnabledFeatures()J

    move-result-wide v17

    move/from16 v16, v0

    .line 784
    iget v0, v1, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;->mMetadataTermIndexLatencyMillis:I

    move/from16 v19, v0

    .line 785
    iget v0, v1, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;->mEmbeddingIndexLatencyMillis:I

    .line 786
    invoke-virtual {v1}, Landroid/app/appsearch/stats/BaseStats;->getLastBlockingOperation()I

    move-result v21

    .line 787
    invoke-virtual {v1}, Landroid/app/appsearch/stats/BaseStats;->getLastBlockingOperationLatencyMillis()I

    move-result v22

    .line 788
    invoke-virtual {v1}, Landroid/app/appsearch/stats/BaseStats;->getJavaLockAcquisitionLatencyMillis()I

    move-result v23

    .line 789
    invoke-virtual {v1}, Landroid/app/appsearch/stats/BaseStats;->getGetVmLatencyMillis()I

    move-result v24

    .line 790
    invoke-virtual {v1}, Landroid/app/appsearch/stats/BaseStats;->getUnblockedAppSearchLatencyMillis()I

    move-result v25

    .line 791
    invoke-virtual {v1}, Landroid/app/appsearch/stats/BaseStats;->getNumIcingCalls()I

    move-result v26

    move/from16 v20, v0

    .line 792
    invoke-static/range {v3 .. v26}, Lcom/android/server/appsearch/stats/AppSearchStatsLog;->write(IIIIIIIIIIIIIIJIIIIIIII)V
    :try_end_5e
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_17 .. :try_end_5e} :catch_5f
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_17 .. :try_end_5e} :catch_5f

    return-void

    :catch_5f
    move-exception v0

    if-eqz v2, :cond_6d

    .line 793
    const-string v1, "Error calculating hash code for database "

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "AppSearchPlatformLogger"

    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_6d
    return-void
.end method

.method public final logStatsImplLocked(Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;)V
    .registers 79

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 6
    .line 7
    .line 8
    move-result-wide v2

    .line 9
    iput-wide v2, v0, Lcom/android/server/appsearch/stats/PlatformLogger;->mLastPushTimeMillisLocked:J

    .line 10
    .line 11
    iget-object v2, v1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mPackageName:Ljava/lang/String;

    .line 12
    .line 13
    const/16 v3, 0x9

    .line 14
    .line 15
    invoke-virtual {v1}, Landroid/app/appsearch/stats/BaseStats;->getEnabledFeatures()J

    .line 16
    .line 17
    .line 18
    move-result-wide v4

    .line 19
    invoke-virtual {v0, v2, v3, v4, v5}, Lcom/android/server/appsearch/stats/PlatformLogger;->createExtraStatsLocked(Ljava/lang/String;IJ)Lcom/android/server/appsearch/stats/PlatformLogger$ExtraStats;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    iget-object v2, v1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mDatabase:Ljava/lang/String;

    .line 24
    .line 25
    :try_start_18
    invoke-static {v2}, Lcom/android/server/appsearch/util/StatsUtil;->calculateHashCodeMd5(Ljava/lang/String;)I

    .line 26
    .line 27
    .line 28
    move-result v6

    .line 29
    iget-object v3, v1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mSearchSourceLogTag:Ljava/lang/String;

    .line 30
    .line 31
    invoke-static {v3}, Lcom/android/server/appsearch/util/StatsUtil;->calculateHashCodeMd5(Ljava/lang/String;)I

    .line 32
    .line 33
    .line 34
    move-result v35

    .line 35
    iget-object v3, v1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mParentSearchStats:Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;

    .line 36
    .line 37
    iget-object v4, v1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mChildSearchStats:Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;

    .line 38
    .line 39
    iget v5, v0, Lcom/android/server/appsearch/stats/PlatformLogger$ExtraStats;->mSamplingInterval:I

    .line 40
    .line 41
    iget v7, v0, Lcom/android/server/appsearch/stats/PlatformLogger$ExtraStats;->mSkippedSampleCount:I

    .line 42
    .line 43
    iget v0, v0, Lcom/android/server/appsearch/stats/PlatformLogger$ExtraStats;->mPackageUid:I

    .line 44
    .line 45
    move v8, v7

    .line 46
    iget v7, v1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mStatusCode:I

    .line 47
    .line 48
    move v9, v8

    .line 49
    iget v8, v1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mTotalLatencyMillis:I

    .line 50
    .line 51
    move v10, v9

    .line 52
    iget v9, v1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mRewriteSearchSpecLatencyMillis:I

    .line 53
    .line 54
    move v11, v10

    .line 55
    iget v10, v1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mRewriteSearchResultLatencyMillis:I

    .line 56
    .line 57
    move v12, v11

    .line 58
    iget v11, v1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mVisibilityScope:I

    .line 59
    .line 60
    move v13, v12

    .line 61
    iget v12, v1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mNativeLatencyMillis:I

    .line 62
    .line 63
    if-nez v3, :cond_42

    .line 64
    .line 65
    const/4 v15, 0x0

    .line 66
    goto :goto_44

    .line 67
    :cond_42
    iget v15, v3, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeNumTerms:I

    .line 68
    .line 69
    :goto_44
    if-nez v3, :cond_48

    .line 70
    .line 71
    const/4 v14, 0x0

    .line 72
    goto :goto_4a

    .line 73
    :cond_48
    iget v14, v3, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeQueryLength:I

    .line 74
    .line 75
    :goto_4a
    if-nez v3, :cond_50

    .line 76
    .line 77
    move/from16 v16, v0

    .line 78
    .line 79
    const/4 v0, 0x0

    .line 80
    goto :goto_54

    .line 81
    :cond_50
    move/from16 v16, v0

    .line 82
    .line 83
    iget v0, v3, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeNumNamespacesFiltered:I

    .line 84
    .line 85
    :goto_54
    if-nez v3, :cond_5b

    .line 86
    .line 87
    move/from16 v17, v0

    .line 88
    .line 89
    const/16 v18, 0x0

    .line 90
    .line 91
    goto :goto_61

    .line 92
    :cond_5b
    move/from16 v17, v0

    .line 93
    .line 94
    iget v0, v3, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeNumSchemaTypesFiltered:I

    .line 95
    .line 96
    move/from16 v18, v0

    .line 97
    .line 98
    :goto_61
    iget v0, v1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mNativeRequestedPageSize:I

    .line 99
    .line 100
    move/from16 v19, v0

    .line 101
    .line 102
    iget v0, v1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mNativeNumResultsReturnedCurrentPage:I

    .line 103
    .line 104
    move/from16 v20, v0

    .line 105
    .line 106
    iget-boolean v0, v1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mNativeIsFirstPage:Z

    .line 107
    .line 108
    if-nez v3, :cond_71

    .line 109
    .line 110
    move/from16 v21, v0

    .line 111
    .line 112
    const/4 v0, 0x0

    .line 113
    goto :goto_75

    .line 114
    :cond_71
    move/from16 v21, v0

    .line 115
    .line 116
    iget v0, v3, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeParseQueryLatencyMillis:I

    .line 117
    .line 118
    :goto_75
    if-nez v3, :cond_7b

    .line 119
    .line 120
    move/from16 v22, v0

    .line 121
    .line 122
    const/4 v0, 0x0

    .line 123
    goto :goto_7f

    .line 124
    :cond_7b
    move/from16 v22, v0

    .line 125
    .line 126
    iget v0, v3, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeRankingStrategy:I

    .line 127
    .line 128
    :goto_7f
    if-nez v3, :cond_85

    .line 129
    .line 130
    move/from16 v23, v0

    .line 131
    .line 132
    const/4 v0, 0x0

    .line 133
    goto :goto_89

    .line 134
    :cond_85
    move/from16 v23, v0

    .line 135
    .line 136
    iget v0, v3, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeNumDocumentsScored:I

    .line 137
    .line 138
    :goto_89
    if-nez v3, :cond_90

    .line 139
    .line 140
    move/from16 v24, v0

    .line 141
    .line 142
    const/16 v25, 0x0

    .line 143
    .line 144
    goto :goto_96

    .line 145
    :cond_90
    move/from16 v24, v0

    .line 146
    .line 147
    iget v0, v3, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeScoringLatencyMillis:I

    .line 148
    .line 149
    move/from16 v25, v0

    .line 150
    .line 151
    :goto_96
    iget v0, v1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mNativeRankingLatencyMillis:I

    .line 152
    .line 153
    move/from16 v26, v0

    .line 154
    .line 155
    iget v0, v1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mNativeDocumentRetrievingLatencyMillis:I

    .line 156
    .line 157
    move/from16 v27, v0

    .line 158
    .line 159
    iget v0, v1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mNativeNumResultsWithSnippets:I

    .line 160
    .line 161
    move/from16 v28, v13

    .line 162
    .line 163
    move v13, v15

    .line 164
    move/from16 v15, v17

    .line 165
    .line 166
    move/from16 v17, v19

    .line 167
    .line 168
    move/from16 v19, v21

    .line 169
    .line 170
    move/from16 v21, v23

    .line 171
    .line 172
    move/from16 v23, v25

    .line 173
    .line 174
    move/from16 v25, v27

    .line 175
    .line 176
    invoke-virtual {v1}, Landroid/app/appsearch/stats/BaseStats;->getJavaLockAcquisitionLatencyMillis()I

    .line 177
    .line 178
    .line 179
    move-result v27

    .line 180
    move/from16 v29, v0

    .line 181
    .line 182
    iget v0, v1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mAclCheckLatencyMillis:I

    .line 183
    .line 184
    move/from16 v30, v0

    .line 185
    .line 186
    iget v0, v1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mNativeLockAcquisitionLatencyMillis:I

    .line 187
    .line 188
    move/from16 v31, v0

    .line 189
    .line 190
    iget v0, v1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mJavaToNativeJniLatencyMillis:I

    .line 191
    .line 192
    move/from16 v32, v0

    .line 193
    .line 194
    iget v0, v1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mNativeToJavaJniLatencyMillis:I

    .line 195
    .line 196
    move/from16 v33, v0

    .line 197
    .line 198
    iget v0, v1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mJoinType:I

    .line 199
    .line 200
    move/from16 v34, v0

    .line 201
    .line 202
    iget v0, v1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mNativeNumJoinedResultsCurrentPage:I

    .line 203
    .line 204
    move/from16 v36, v0

    .line 205
    .line 206
    iget v0, v1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mNativeJoinLatencyMillis:I

    .line 207
    .line 208
    move/from16 v38, v5

    .line 209
    .line 210
    move/from16 v5, v16

    .line 211
    .line 212
    move/from16 v16, v18

    .line 213
    .line 214
    move/from16 v18, v20

    .line 215
    .line 216
    move/from16 v20, v22

    .line 217
    .line 218
    move/from16 v22, v24

    .line 219
    .line 220
    move/from16 v24, v26

    .line 221
    .line 222
    move/from16 v26, v29

    .line 223
    .line 224
    move/from16 v29, v31

    .line 225
    .line 226
    move/from16 v31, v33

    .line 227
    .line 228
    move/from16 v33, v36

    .line 229
    .line 230
    invoke-virtual {v1}, Landroid/app/appsearch/stats/BaseStats;->getEnabledFeatures()J

    .line 231
    .line 232
    .line 233
    move-result-wide v36

    .line 234
    if-nez v3, :cond_ef

    .line 235
    .line 236
    move/from16 v39, v0

    .line 237
    .line 238
    const/4 v0, 0x0

    .line 239
    goto :goto_f3

    .line 240
    :cond_ef
    move/from16 v39, v0

    .line 241
    .line 242
    iget-boolean v0, v3, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeIsNumericQuery:Z

    .line 243
    .line 244
    :goto_f3
    if-nez v3, :cond_f9

    .line 245
    .line 246
    move/from16 v40, v0

    .line 247
    .line 248
    const/4 v0, 0x0

    .line 249
    goto :goto_fd

    .line 250
    :cond_f9
    move/from16 v40, v0

    .line 251
    .line 252
    iget v0, v3, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeNumFetchedHitsLiteIndex:I

    .line 253
    .line 254
    :goto_fd
    if-nez v3, :cond_103

    .line 255
    .line 256
    move/from16 v41, v0

    .line 257
    .line 258
    const/4 v0, 0x0

    .line 259
    goto :goto_107

    .line 260
    :cond_103
    move/from16 v41, v0

    .line 261
    .line 262
    iget v0, v3, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeNumFetchedHitsMainIndex:I

    .line 263
    .line 264
    :goto_107
    if-nez v3, :cond_10d

    .line 265
    .line 266
    move/from16 v42, v0

    .line 267
    .line 268
    const/4 v0, 0x0

    .line 269
    goto :goto_111

    .line 270
    :cond_10d
    move/from16 v42, v0

    .line 271
    .line 272
    iget v0, v3, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeNumFetchedHitsIntegerIndex:I

    .line 273
    .line 274
    :goto_111
    if-nez v3, :cond_117

    .line 275
    .line 276
    move/from16 v43, v0

    .line 277
    .line 278
    const/4 v0, 0x0

    .line 279
    goto :goto_11b

    .line 280
    :cond_117
    move/from16 v43, v0

    .line 281
    .line 282
    iget v0, v3, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeQueryProcessorLexerExtractTokenLatencyMillis:I

    .line 283
    .line 284
    :goto_11b
    if-nez v3, :cond_121

    .line 285
    .line 286
    move/from16 v44, v0

    .line 287
    .line 288
    const/4 v0, 0x0

    .line 289
    goto :goto_125

    .line 290
    :cond_121
    move/from16 v44, v0

    .line 291
    .line 292
    iget v0, v3, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeQueryProcessorParserConsumeQueryLatencyMillis:I

    .line 293
    .line 294
    :goto_125
    if-nez v3, :cond_129

    .line 295
    .line 296
    const/4 v3, 0x0

    .line 297
    goto :goto_12b

    .line 298
    :cond_129
    iget v3, v3, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeQueryProcessorQueryVisitorLatencyMillis:I

    .line 299
    .line 300
    :goto_12b
    if-nez v4, :cond_131

    .line 301
    .line 302
    move/from16 v45, v0

    .line 303
    .line 304
    const/4 v0, 0x0

    .line 305
    goto :goto_135

    .line 306
    :cond_131
    move/from16 v45, v0

    .line 307
    .line 308
    iget v0, v4, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeQueryLength:I

    .line 309
    .line 310
    :goto_135
    if-nez v4, :cond_13b

    .line 311
    .line 312
    move/from16 v46, v0

    .line 313
    .line 314
    const/4 v0, 0x0

    .line 315
    goto :goto_13f

    .line 316
    :cond_13b
    move/from16 v46, v0

    .line 317
    .line 318
    iget v0, v4, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeNumTerms:I

    .line 319
    .line 320
    :goto_13f
    if-nez v4, :cond_145

    .line 321
    .line 322
    move/from16 v47, v0

    .line 323
    .line 324
    const/4 v0, 0x0

    .line 325
    goto :goto_149

    .line 326
    :cond_145
    move/from16 v47, v0

    .line 327
    .line 328
    iget v0, v4, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeNumNamespacesFiltered:I

    .line 329
    .line 330
    :goto_149
    if-nez v4, :cond_14f

    .line 331
    .line 332
    move/from16 v48, v0

    .line 333
    .line 334
    const/4 v0, 0x0

    .line 335
    goto :goto_153

    .line 336
    :cond_14f
    move/from16 v48, v0

    .line 337
    .line 338
    iget v0, v4, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeNumSchemaTypesFiltered:I

    .line 339
    .line 340
    :goto_153
    if-nez v4, :cond_159

    .line 341
    .line 342
    move/from16 v49, v0

    .line 343
    .line 344
    const/4 v0, 0x0

    .line 345
    goto :goto_15d

    .line 346
    :cond_159
    move/from16 v49, v0

    .line 347
    .line 348
    iget v0, v4, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeRankingStrategy:I

    .line 349
    .line 350
    :goto_15d
    if-nez v4, :cond_163

    .line 351
    .line 352
    move/from16 v50, v0

    .line 353
    .line 354
    const/4 v0, 0x0

    .line 355
    goto :goto_167

    .line 356
    :cond_163
    move/from16 v50, v0

    .line 357
    .line 358
    iget v0, v4, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeNumDocumentsScored:I

    .line 359
    .line 360
    :goto_167
    if-nez v4, :cond_16d

    .line 361
    .line 362
    move/from16 v51, v0

    .line 363
    .line 364
    const/4 v0, 0x0

    .line 365
    goto :goto_171

    .line 366
    :cond_16d
    move/from16 v51, v0

    .line 367
    .line 368
    iget v0, v4, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeParseQueryLatencyMillis:I

    .line 369
    .line 370
    :goto_171
    if-nez v4, :cond_177

    .line 371
    .line 372
    move/from16 v52, v0

    .line 373
    .line 374
    const/4 v0, 0x0

    .line 375
    goto :goto_17b

    .line 376
    :cond_177
    move/from16 v52, v0

    .line 377
    .line 378
    iget v0, v4, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeScoringLatencyMillis:I

    .line 379
    .line 380
    :goto_17b
    if-nez v4, :cond_181

    .line 381
    .line 382
    move/from16 v53, v0

    .line 383
    .line 384
    const/4 v0, 0x0

    .line 385
    goto :goto_185

    .line 386
    :cond_181
    move/from16 v53, v0

    .line 387
    .line 388
    iget-boolean v0, v4, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeIsNumericQuery:Z

    .line 389
    .line 390
    :goto_185
    if-nez v4, :cond_18b

    .line 391
    .line 392
    move/from16 v54, v0

    .line 393
    .line 394
    const/4 v0, 0x0

    .line 395
    goto :goto_18f

    .line 396
    :cond_18b
    move/from16 v54, v0

    .line 397
    .line 398
    iget v0, v4, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeNumFetchedHitsLiteIndex:I

    .line 399
    .line 400
    :goto_18f
    if-nez v4, :cond_195

    .line 401
    .line 402
    move/from16 v55, v0

    .line 403
    .line 404
    const/4 v0, 0x0

    .line 405
    goto :goto_199

    .line 406
    :cond_195
    move/from16 v55, v0

    .line 407
    .line 408
    iget v0, v4, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeNumFetchedHitsMainIndex:I

    .line 409
    .line 410
    :goto_199
    if-nez v4, :cond_19f

    .line 411
    .line 412
    move/from16 v56, v0

    .line 413
    .line 414
    const/4 v0, 0x0

    .line 415
    goto :goto_1a3

    .line 416
    :cond_19f
    move/from16 v56, v0

    .line 417
    .line 418
    iget v0, v4, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeNumFetchedHitsIntegerIndex:I

    .line 419
    .line 420
    :goto_1a3
    if-nez v4, :cond_1a9

    .line 421
    .line 422
    move/from16 v57, v0

    .line 423
    .line 424
    const/4 v0, 0x0

    .line 425
    goto :goto_1ad

    .line 426
    :cond_1a9
    move/from16 v57, v0

    .line 427
    .line 428
    iget v0, v4, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeQueryProcessorLexerExtractTokenLatencyMillis:I

    .line 429
    .line 430
    :goto_1ad
    if-nez v4, :cond_1b3

    .line 431
    .line 432
    move/from16 v58, v0

    .line 433
    .line 434
    const/4 v0, 0x0

    .line 435
    goto :goto_1b7

    .line 436
    :cond_1b3
    move/from16 v58, v0

    .line 437
    .line 438
    iget v0, v4, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeQueryProcessorParserConsumeQueryLatencyMillis:I

    .line 439
    .line 440
    :goto_1b7
    if-nez v4, :cond_1be

    .line 441
    .line 442
    const/16 v59, 0x0

    .line 443
    .line 444
    :goto_1bb
    move/from16 p0, v3

    .line 445
    .line 446
    goto :goto_1c3

    .line 447
    :cond_1be
    iget v4, v4, Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;->mNativeQueryProcessorQueryVisitorLatencyMillis:I

    .line 448
    .line 449
    move/from16 v59, v4

    .line 450
    .line 451
    goto :goto_1bb

    .line 452
    :goto_1c3
    iget-wide v3, v1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mLiteIndexHitBufferByteSize:J

    .line 453
    .line 454
    move-wide/from16 v60, v3

    .line 455
    .line 456
    iget-wide v3, v1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mLiteIndexHitBufferUnsortedByteSize:J

    .line 457
    .line 458
    move/from16 v62, v0

    .line 459
    .line 460
    iget v0, v1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mPageTokenType:I

    .line 461
    .line 462
    move/from16 v64, v0

    .line 463
    .line 464
    iget v0, v1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mNumResultStatesEvicted:I

    .line 465
    .line 466
    invoke-virtual {v1}, Landroid/app/appsearch/stats/BaseStats;->getLastBlockingOperation()I

    .line 467
    .line 468
    .line 469
    move-result v66

    .line 470
    invoke-virtual {v1}, Landroid/app/appsearch/stats/BaseStats;->getLastBlockingOperationLatencyMillis()I

    .line 471
    .line 472
    .line 473
    move-result v67

    .line 474
    invoke-virtual {v1}, Landroid/app/appsearch/stats/BaseStats;->getGetVmLatencyMillis()I

    .line 475
    .line 476
    .line 477
    move-result v68

    .line 478
    move/from16 v65, v0

    .line 479
    .line 480
    iget v0, v1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mFirstNativeCallLatencyMillis:I

    .line 481
    .line 482
    move/from16 v69, v0

    .line 483
    .line 484
    iget v0, v1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mNumResultsReturnedAdditionalPages:I

    .line 485
    .line 486
    move/from16 v70, v0

    .line 487
    .line 488
    iget v0, v1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mAdditionalPageCount:I

    .line 489
    .line 490
    move/from16 v71, v0

    .line 491
    .line 492
    iget v0, v1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;->mAdditionalPageRetrievalLatencyMillis:I

    .line 493
    .line 494
    invoke-virtual {v1}, Landroid/app/appsearch/stats/BaseStats;->getUnblockedAppSearchLatencyMillis()I

    .line 495
    .line 496
    .line 497
    move-result v73

    .line 498
    invoke-virtual {v1}, Landroid/app/appsearch/stats/BaseStats;->getNumIcingCalls()I

    .line 499
    .line 500
    .line 501
    move-result v74

    .line 502
    move-wide/from16 v75, v3

    .line 503
    .line 504
    move/from16 v4, v28

    .line 505
    .line 506
    move/from16 v28, v30

    .line 507
    .line 508
    move/from16 v30, v32

    .line 509
    .line 510
    move/from16 v32, v34

    .line 511
    .line 512
    move/from16 v34, v39

    .line 513
    .line 514
    move/from16 v39, v41

    .line 515
    .line 516
    move/from16 v41, v43

    .line 517
    .line 518
    move/from16 v43, v45

    .line 519
    .line 520
    move/from16 v45, v46

    .line 521
    .line 522
    move/from16 v46, v47

    .line 523
    .line 524
    move/from16 v47, v48

    .line 525
    .line 526
    move/from16 v48, v49

    .line 527
    .line 528
    move/from16 v49, v50

    .line 529
    .line 530
    move/from16 v50, v51

    .line 531
    .line 532
    move/from16 v51, v52

    .line 533
    .line 534
    move/from16 v52, v53

    .line 535
    .line 536
    move/from16 v53, v54

    .line 537
    .line 538
    move/from16 v54, v55

    .line 539
    .line 540
    move/from16 v55, v56

    .line 541
    .line 542
    move/from16 v56, v57

    .line 543
    .line 544
    move/from16 v57, v58

    .line 545
    .line 546
    move/from16 v58, v62

    .line 547
    .line 548
    move-wide/from16 v62, v75

    .line 549
    .line 550
    move/from16 v72, v0

    .line 551
    .line 552
    move/from16 v3, v38

    .line 553
    .line 554
    move/from16 v38, v40

    .line 555
    .line 556
    move/from16 v40, v42

    .line 557
    .line 558
    move/from16 v42, v44

    .line 559
    .line 560
    move/from16 v44, p0

    .line 561
    .line 562
    invoke-static/range {v3 .. v74}, Lcom/android/server/appsearch/stats/AppSearchStatsLog;->write(IIIIIIIIIIIIIIIIZIIIIIIIIIIIIIIIIJZIIIIIIIIIIIIIIZIIIIIIJJIIIIIIIIIII)V
    :try_end_234
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_18 .. :try_end_234} :catch_235
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_18 .. :try_end_234} :catch_235

    .line 563
    .line 564
    .line 565
    return-void

    .line 566
    :catch_235
    move-exception v0

    .line 567
    if-eqz v2, :cond_243

    .line 568
    .line 569
    const-string v1, "Error calculating hash code for database "

    .line 570
    .line 571
    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 572
    .line 573
    .line 574
    move-result-object v1

    .line 575
    const-string v2, "AppSearchPlatformLogger"

    .line 576
    .line 577
    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 578
    .line 579
    .line 580
    :cond_243
    return-void
.end method

.method public final logStatsImplLocked(Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats;)V
    .registers 19

    move-object/from16 v1, p1

    .line 581
    iget-object v0, v1, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats;->mPackageName:Ljava/lang/String;

    move-object/from16 v2, p0

    .line 582
    invoke-virtual {v2, v0}, Lcom/android/server/appsearch/stats/PlatformLogger;->getPackageUidAsUserLocked(Ljava/lang/String;)I

    move-result v2

    .line 583
    iget-object v3, v1, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats;->mDatabase:Ljava/lang/String;

    .line 584
    iget-object v0, v1, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats;->mClicksStats:Ljava/util/List;

    .line 585
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    new-array v4, v4, [J

    .line 586
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    new-array v5, v5, [J

    .line 587
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v6

    new-array v6, v6, [I

    .line 588
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v7

    new-array v7, v7, [I

    .line 589
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v8

    .line 590
    invoke-virtual {v1}, Landroid/app/appsearch/stats/BaseStats;->getEnabledFeatures()J

    move-result-wide v9

    const/4 v12, 0x0

    const/4 v13, 0x0

    .line 591
    :goto_30
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v14

    if-ge v12, v14, :cond_56

    .line 592
    invoke-interface {v0, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/android/server/appsearch/external/localstorage/stats/ClickStats;

    move v15, v12

    .line 593
    iget-wide v11, v14, Lcom/android/server/appsearch/external/localstorage/stats/ClickStats;->mTimestampMillis:J

    .line 594
    aput-wide v11, v4, v15

    .line 595
    iget-wide v11, v14, Lcom/android/server/appsearch/external/localstorage/stats/ClickStats;->mTimeStayOnResultMillis:J

    .line 596
    aput-wide v11, v5, v15

    .line 597
    iget v11, v14, Lcom/android/server/appsearch/external/localstorage/stats/ClickStats;->mResultRankInBlock:I

    .line 598
    aput v11, v6, v15

    .line 599
    iget v11, v14, Lcom/android/server/appsearch/external/localstorage/stats/ClickStats;->mResultRankGlobal:I

    .line 600
    aput v11, v7, v15

    .line 601
    iget-boolean v11, v14, Lcom/android/server/appsearch/external/localstorage/stats/ClickStats;->mIsGoodClick:Z

    if-eqz v11, :cond_53

    add-int/lit8 v13, v13, 0x1

    :cond_53
    add-int/lit8 v12, v15, 0x1

    goto :goto_30

    .line 602
    :cond_56
    :try_start_56
    invoke-static {v3}, Lcom/android/server/appsearch/util/StatsUtil;->calculateHashCodeMd5(Ljava/lang/String;)I

    move-result v0
    :try_end_5a
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_56 .. :try_end_5a} :catch_5b
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_56 .. :try_end_5a} :catch_5b

    goto :goto_6a

    :catch_5b
    move-exception v0

    if-eqz v3, :cond_69

    .line 603
    const-string v11, "Error calculating hash code for database "

    invoke-virtual {v11, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v11, "AppSearchPlatformLogger"

    invoke-static {v11, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_69
    const/4 v0, -0x1

    .line 604
    :goto_6a
    iget-wide v11, v1, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats;->mTimestampMillis:J

    .line 605
    iget v3, v1, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats;->mNumResultsFetched:I

    .line 606
    iget v14, v1, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats;->mQueryCorrectionType:I

    .line 607
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v15

    move/from16 v16, v13

    const/16 v13, 0x339

    .line 608
    invoke-virtual {v15, v13}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 609
    invoke-virtual {v15, v2}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    const/4 v2, 0x1

    .line 610
    invoke-virtual {v15, v2, v2}, Landroid/util/StatsEvent$Builder;->addBooleanAnnotation(BZ)Landroid/util/StatsEvent$Builder;

    .line 611
    invoke-virtual {v15, v0}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 612
    invoke-virtual {v15, v11, v12}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 613
    invoke-virtual {v15, v3}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 614
    invoke-virtual {v15, v14}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 615
    invoke-virtual {v15, v4}, Landroid/util/StatsEvent$Builder;->writeLongArray([J)Landroid/util/StatsEvent$Builder;

    .line 616
    invoke-virtual {v15, v5}, Landroid/util/StatsEvent$Builder;->writeLongArray([J)Landroid/util/StatsEvent$Builder;

    .line 617
    invoke-virtual {v15, v6}, Landroid/util/StatsEvent$Builder;->writeIntArray([I)Landroid/util/StatsEvent$Builder;

    .line 618
    invoke-virtual {v15, v7}, Landroid/util/StatsEvent$Builder;->writeIntArray([I)Landroid/util/StatsEvent$Builder;

    .line 619
    invoke-virtual {v15, v9, v10}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 620
    invoke-virtual {v15}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 621
    invoke-virtual {v15}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v3

    invoke-static {v3}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    .line 622
    iget v3, v1, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats;->mQueryCorrectionType:I

    const/4 v4, 0x3

    if-ne v3, v4, :cond_ae

    move v11, v2

    goto :goto_af

    :cond_ae
    const/4 v11, 0x0

    .line 623
    :goto_af
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x22

    if-lt v4, v5, :cond_105

    if-eqz v11, :cond_105

    .line 624
    iget-object v4, v1, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats;->mPrevQuery:Ljava/lang/String;

    .line 625
    iget-object v5, v1, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats;->mCurrQuery:Ljava/lang/String;

    .line 626
    iget-object v6, v1, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats;->mPackageName:Ljava/lang/String;

    .line 627
    const-string v7, ""

    if-nez v4, :cond_c2

    move-object v4, v7

    :cond_c2
    if-nez v5, :cond_c5

    move-object v5, v7

    .line 628
    :cond_c5
    iget v1, v1, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats;->mNumResultsFetched:I

    .line 629
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v7

    const/16 v11, 0x33a

    .line 630
    invoke-virtual {v7, v11}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    const/16 v11, 0x9

    const/4 v12, 0x2

    .line 631
    invoke-virtual {v7, v11, v12}, Landroid/util/StatsEvent$Builder;->addIntAnnotation(BI)Landroid/util/StatsEvent$Builder;

    .line 632
    invoke-virtual {v7, v6}, Landroid/util/StatsEvent$Builder;->writeString(Ljava/lang/String;)Landroid/util/StatsEvent$Builder;

    .line 633
    invoke-virtual {v7, v0}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 634
    invoke-virtual {v7, v4}, Landroid/util/StatsEvent$Builder;->writeString(Ljava/lang/String;)Landroid/util/StatsEvent$Builder;

    const/16 v0, 0xf

    .line 635
    invoke-virtual {v7, v0, v2}, Landroid/util/StatsEvent$Builder;->addBooleanAnnotation(BZ)Landroid/util/StatsEvent$Builder;

    .line 636
    invoke-virtual {v7, v5}, Landroid/util/StatsEvent$Builder;->writeString(Ljava/lang/String;)Landroid/util/StatsEvent$Builder;

    .line 637
    invoke-virtual {v7, v0, v2}, Landroid/util/StatsEvent$Builder;->addBooleanAnnotation(BZ)Landroid/util/StatsEvent$Builder;

    .line 638
    invoke-virtual {v7, v1}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 639
    invoke-virtual {v7, v8}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    move/from16 v11, v16

    .line 640
    invoke-virtual {v7, v11}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 641
    invoke-virtual {v7, v3}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 642
    invoke-virtual {v7, v9, v10}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 643
    invoke-virtual {v7}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 644
    invoke-virtual {v7}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object v0

    invoke-static {v0}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    :cond_105
    return-void
.end method

.method public final logStatsImplLocked(Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;)V
    .registers 49

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 698
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iput-wide v2, v0, Lcom/android/server/appsearch/stats/PlatformLogger;->mLastPushTimeMillisLocked:J

    .line 699
    iget-object v2, v1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mPackageName:Ljava/lang/String;

    const/4 v3, 0x2

    .line 700
    invoke-virtual {v1}, Landroid/app/appsearch/stats/BaseStats;->getEnabledFeatures()J

    move-result-wide v4

    .line 701
    invoke-virtual {v0, v2, v3, v4, v5}, Lcom/android/server/appsearch/stats/PlatformLogger;->createExtraStatsLocked(Ljava/lang/String;IJ)Lcom/android/server/appsearch/stats/PlatformLogger$ExtraStats;

    move-result-object v0

    .line 702
    iget-object v2, v1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mDatabase:Ljava/lang/String;

    .line 703
    :try_start_17
    invoke-static {v2}, Lcom/android/server/appsearch/util/StatsUtil;->calculateHashCodeMd5(Ljava/lang/String;)I

    move-result v6

    .line 704
    iget v3, v0, Lcom/android/server/appsearch/stats/PlatformLogger$ExtraStats;->mSamplingInterval:I

    iget v4, v0, Lcom/android/server/appsearch/stats/PlatformLogger$ExtraStats;->mSkippedSampleCount:I

    iget v5, v0, Lcom/android/server/appsearch/stats/PlatformLogger$ExtraStats;->mPackageUid:I

    .line 705
    iget v7, v1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mStatusCode:I

    .line 706
    iget v8, v1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mTotalLatencyMillis:I

    .line 707
    iget v9, v1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mNewTypeCount:I

    .line 708
    iget v10, v1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mDeletedTypeCount:I

    .line 709
    iget v11, v1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mCompatibleTypeChangeCount:I

    .line 710
    iget v12, v1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mIndexIncompatibleTypeChangeCount:I

    .line 711
    iget v13, v1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mBackwardsIncompatibleTypeChangeCount:I

    .line 712
    iget v14, v1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mVerifyIncomingCallLatencyMillis:I

    .line 713
    iget v15, v1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mExecutorAcquisitionLatencyMillis:I

    .line 714
    invoke-virtual {v1}, Landroid/app/appsearch/stats/BaseStats;->getJavaLockAcquisitionLatencyMillis()I

    move-result v16

    .line 715
    iget v0, v1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mRewriteSchemaLatencyMillis:I

    move/from16 v17, v0

    .line 716
    iget v0, v1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mTotalNativeLatencyMillis:I

    move/from16 v18, v0

    .line 717
    iget v0, v1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mVisibilitySettingLatencyMillis:I

    move/from16 v19, v0

    .line 718
    iget v0, v1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mDispatchChangeNotificationsLatencyMillis:I

    move/from16 v20, v0

    .line 719
    iget v0, v1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mOptimizeLatencyMillis:I

    move/from16 v21, v0

    .line 720
    iget-boolean v0, v1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mIsPackageObserved:Z

    move/from16 v22, v0

    .line 721
    iget v0, v1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mGetOldSchemaLatencyMillis:I

    move/from16 v23, v0

    .line 722
    iget v0, v1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mGetObserverLatencyMillis:I

    move/from16 v24, v0

    .line 723
    iget v0, v1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mPreparingChangeNotificationLatencyMillis:I

    move/from16 v25, v0

    .line 724
    iget v0, v1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mSchemaMigrationCallType:I

    .line 725
    invoke-virtual {v1}, Landroid/app/appsearch/stats/BaseStats;->getEnabledFeatures()J

    move-result-wide v27

    .line 726
    invoke-virtual {v1}, Landroid/app/appsearch/stats/BaseStats;->getLastBlockingOperation()I

    move-result v29

    .line 727
    invoke-virtual {v1}, Landroid/app/appsearch/stats/BaseStats;->getLastBlockingOperationLatencyMillis()I

    move-result v30

    .line 728
    invoke-virtual {v1}, Landroid/app/appsearch/stats/BaseStats;->getGetVmLatencyMillis()I

    move-result v31

    .line 729
    invoke-virtual {v1}, Landroid/app/appsearch/stats/BaseStats;->getUnblockedAppSearchLatencyMillis()I

    move-result v32

    move/from16 v26, v0

    .line 730
    iget v0, v1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mJoinIndexIncompatibleTypeChangeCount:I

    move/from16 v33, v0

    .line 731
    iget v0, v1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mScorablePropertyIncompatibleTypeChangeCount:I

    move/from16 v34, v0

    .line 732
    iget v0, v1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mDeletedDocumentCount:I

    move/from16 v35, v0

    .line 733
    iget-boolean v0, v1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mIsTermIndexRestored:Z

    move/from16 v36, v0

    .line 734
    iget-boolean v0, v1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mIsIntegerIndexRestored:Z

    move/from16 v37, v0

    .line 735
    iget-boolean v0, v1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mIsEmbeddingIndexRestored:Z

    move/from16 v38, v0

    .line 736
    iget-boolean v0, v1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mIsQualifiedIdJoinIndexRestored:Z

    move/from16 v39, v0

    .line 737
    iget v0, v1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mNativeSchemaStoreSetSchemaLatencyMillis:I

    move/from16 v40, v0

    .line 738
    iget v0, v1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mNativeDocumentStoreUpdateSchemaLatencyMillis:I

    move/from16 v41, v0

    .line 739
    iget v0, v1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mNativeDocumentStoreOptimizedUpdateSchemaLatencyMillis:I

    move/from16 v42, v0

    .line 740
    iget v0, v1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mNativeIndexRestorationLatencyMillis:I

    move/from16 v43, v0

    .line 741
    iget v0, v1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mNativeScorablePropertyCacheRegenerationLatencyMillis:I

    move/from16 v44, v0

    .line 742
    iget-boolean v0, v1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mSkippedIcingInteraction:Z

    .line 743
    invoke-virtual {v1}, Landroid/app/appsearch/stats/BaseStats;->getNumIcingCalls()I

    move-result v46

    move/from16 v45, v0

    .line 744
    invoke-static/range {v3 .. v46}, Lcom/android/server/appsearch/stats/AppSearchStatsLog;->write(IIIIIIIIIIIIIIIIIIIZIIIIJIIIIIIIZZZZIIIIIZI)V
    :try_end_ae
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_17 .. :try_end_ae} :catch_af
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_17 .. :try_end_ae} :catch_af

    return-void

    :catch_af
    move-exception v0

    if-eqz v2, :cond_bd

    .line 745
    const-string v1, "Error calculating hash code for database "

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "AppSearchPlatformLogger"

    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_bd
    return-void
.end method

.method public final logStatsImplLocked(Ljava/util/List;)V
    .registers 10

    const/4 v0, 0x0

    move v1, v0

    .line 1013
    :goto_2
    move-object v2, p1

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v1, v3, :cond_97

    .line 1014
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/appsearch/external/localstorage/stats/SearchSessionStats;

    .line 1015
    iget-object v3, v2, Lcom/android/server/appsearch/external/localstorage/stats/SearchSessionStats;->mSearchIntentsStats:Ljava/util/List;

    move v4, v0

    .line 1016
    :goto_14
    move-object v5, v3

    check-cast v5, Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v4, v6, :cond_29

    .line 1017
    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats;

    .line 1018
    invoke-virtual {p0, v5}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStatsImplLocked(Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_14

    .line 1019
    :cond_29
    iget-object v3, v2, Lcom/android/server/appsearch/external/localstorage/stats/SearchSessionStats;->mSearchIntentsStats:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_33

    goto :goto_8e

    .line 1020
    :cond_33
    iget-object v2, v2, Lcom/android/server/appsearch/external/localstorage/stats/SearchSessionStats;->mSearchIntentsStats:Ljava/util/List;

    .line 1021
    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v5, 0x1

    sub-int/2addr v3, v5

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats;

    .line 1022
    new-instance v3, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats$Builder;

    .line 1023
    invoke-direct {v3}, Landroid/app/appsearch/stats/BaseStats$Builder;-><init>()V

    .line 1024
    iput v0, v3, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats$Builder;->mQueryCorrectionType:I

    .line 1025
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    iput-object v6, v3, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats$Builder;->mClicksStats:Ljava/util/List;

    .line 1026
    iput-boolean v0, v3, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats$Builder;->mBuilt:Z

    .line 1027
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1028
    iget-object v6, v2, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats;->mPackageName:Ljava/lang/String;

    .line 1029
    iput-object v6, v3, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats$Builder;->mPackageName:Ljava/lang/String;

    .line 1030
    iget-object v6, v2, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats;->mDatabase:Ljava/lang/String;

    .line 1031
    iput-object v6, v3, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats$Builder;->mDatabase:Ljava/lang/String;

    .line 1032
    iget-object v6, v2, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats;->mPrevQuery:Ljava/lang/String;

    .line 1033
    iput-object v6, v3, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats$Builder;->mPrevQuery:Ljava/lang/String;

    .line 1034
    iget-object v6, v2, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats;->mCurrQuery:Ljava/lang/String;

    .line 1035
    iput-object v6, v3, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats$Builder;->mCurrQuery:Ljava/lang/String;

    .line 1036
    iget-wide v6, v2, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats;->mTimestampMillis:J

    .line 1037
    iput-wide v6, v3, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats$Builder;->mTimestampMillis:J

    .line 1038
    iget v6, v2, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats;->mNumResultsFetched:I

    .line 1039
    iput v6, v3, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats$Builder;->mNumResultsFetched:I

    .line 1040
    iget v6, v2, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats;->mQueryCorrectionType:I

    .line 1041
    iput v6, v3, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats$Builder;->mQueryCorrectionType:I

    .line 1042
    iget-object v6, v3, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats$Builder;->mClicksStats:Ljava/util/List;

    .line 1043
    iget-object v2, v2, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats;->mClicksStats:Ljava/util/List;

    .line 1044
    invoke-interface {v6, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1045
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 1046
    invoke-virtual {v3}, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats$Builder;->resetIfBuilt()V

    .line 1047
    iput-object v4, v3, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats$Builder;->mPrevQuery:Ljava/lang/String;

    .line 1048
    invoke-virtual {v3}, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats$Builder;->resetIfBuilt()V

    const/4 v2, 0x4

    .line 1049
    iput v2, v3, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats$Builder;->mQueryCorrectionType:I

    .line 1050
    iput-boolean v5, v3, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats$Builder;->mBuilt:Z

    .line 1051
    new-instance v4, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats;

    invoke-direct {v4, v3}, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats;-><init>(Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats$Builder;)V

    :goto_8e
    if-eqz v4, :cond_93

    .line 1052
    invoke-virtual {p0, v4}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStatsImplLocked(Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats;)V

    :cond_93
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_2

    :cond_97
    return-void
.end method

.method public removeCachedUidForPackage(Ljava/lang/String;)I
    .registers 3

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/android/server/appsearch/stats/PlatformLogger;->mLock:Ljava/lang/Object;

    .line 5
    .line 6
    monitor-enter v0

    .line 7
    :try_start_6
    iget-object p0, p0, Lcom/android/server/appsearch/stats/PlatformLogger;->mPackageUidCacheLocked:Ljava/util/Map;

    .line 8
    .line 9
    check-cast p0, Landroid/util/ArrayMap;

    .line 10
    .line 11
    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    check-cast p0, Ljava/lang/Integer;

    .line 16
    .line 17
    if-eqz p0, :cond_19

    .line 18
    .line 19
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    .line 20
    .line 21
    .line 22
    move-result p0

    .line 23
    goto :goto_1a

    .line 24
    :catchall_17
    move-exception p0

    .line 25
    goto :goto_1c

    .line 26
    :cond_19
    const/4 p0, -0x1

    .line 27
    :goto_1a
    monitor-exit v0

    .line 28
    return p0

    .line 29
    :goto_1c
    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_6 .. :try_end_1d} :catchall_17

    .line 30
    throw p0
.end method

.method public setLastPushTimeMillisLocked(J)V
    .registers 3

    .line 1
    iput-wide p1, p0, Lcom/android/server/appsearch/stats/PlatformLogger;->mLastPushTimeMillisLocked:J

    .line 2
    .line 3
    return-void
.end method

.method public shouldLogForTypeLocked(IJ)Z
    .registers 10

    .line 1
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/appsearch/stats/PlatformLogger;->getSamplingInterval(IJ)I

    .line 2
    .line 3
    .line 4
    move-result p2

    .line 5
    const/4 p3, 0x0

    .line 6
    if-gtz p2, :cond_a

    .line 7
    .line 8
    sget-object p0, Lcom/android/server/appsearch/util/StatsUtil;->sRng:Ljava/util/Random;

    .line 9
    .line 10
    goto :goto_34

    .line 11
    :cond_a
    sget-object v0, Lcom/android/server/appsearch/util/StatsUtil;->sRng:Ljava/util/Random;

    .line 12
    .line 13
    invoke-virtual {v0, p2}, Ljava/util/Random;->nextInt(I)I

    .line 14
    .line 15
    .line 16
    move-result p2

    .line 17
    if-nez p2, :cond_34

    .line 18
    .line 19
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 20
    .line 21
    .line 22
    move-result-wide v0

    .line 23
    iget-wide v2, p0, Lcom/android/server/appsearch/stats/PlatformLogger;->mLastPushTimeMillisLocked:J

    .line 24
    .line 25
    iget-object p2, p0, Lcom/android/server/appsearch/stats/PlatformLogger;->mConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 26
    .line 27
    check-cast p2, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 28
    .line 29
    invoke-virtual {p2}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getCachedMinTimeIntervalBetweenSamplesMillis()J

    .line 30
    .line 31
    .line 32
    move-result-wide v4

    .line 33
    sub-long/2addr v0, v4

    .line 34
    cmp-long p2, v2, v0

    .line 35
    .line 36
    const/4 v0, 0x1

    .line 37
    if-lez p2, :cond_33

    .line 38
    .line 39
    iget-object p2, p0, Lcom/android/server/appsearch/stats/PlatformLogger;->mSkippedSampleCountLocked:Landroid/util/SparseIntArray;

    .line 40
    .line 41
    invoke-virtual {p2, p1, p3}, Landroid/util/SparseIntArray;->get(II)I

    .line 42
    .line 43
    .line 44
    move-result p2

    .line 45
    add-int/2addr p2, v0

    .line 46
    iget-object p0, p0, Lcom/android/server/appsearch/stats/PlatformLogger;->mSkippedSampleCountLocked:Landroid/util/SparseIntArray;

    .line 47
    .line 48
    invoke-virtual {p0, p1, p2}, Landroid/util/SparseIntArray;->put(II)V

    .line 49
    .line 50
    .line 51
    return p3

    .line 52
    :cond_33
    return v0

    .line 53
    :cond_34
    :goto_34
    return p3
.end method

.method public final trimExcessStatsQueueLocked()V
    .registers 3

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/stats/PlatformLogger;->mLastNCalls:Ljava/util/ArrayDeque;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_9

    .line 8
    .line 9
    goto :goto_2d

    .line 10
    :cond_9
    iget-object v0, p0, Lcom/android/server/appsearch/stats/PlatformLogger;->mLastNCalls:Ljava/util/ArrayDeque;

    .line 11
    .line 12
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->getLast()Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    check-cast v0, Lcom/android/server/appsearch/util/ApiCallRecord;

    .line 17
    .line 18
    iget-wide v0, v0, Lcom/android/server/appsearch/util/ApiCallRecord;->mEnabledFeatures:J

    .line 19
    .line 20
    invoke-virtual {p0, v0, v1}, Lcom/android/server/appsearch/stats/PlatformLogger;->getCachedApiCallStatsLimitForFeatures(J)I

    .line 21
    .line 22
    .line 23
    move-result v0

    .line 24
    if-gtz v0, :cond_1f

    .line 25
    .line 26
    iget-object p0, p0, Lcom/android/server/appsearch/stats/PlatformLogger;->mLastNCalls:Ljava/util/ArrayDeque;

    .line 27
    .line 28
    invoke-virtual {p0}, Ljava/util/ArrayDeque;->clear()V

    .line 29
    .line 30
    .line 31
    return-void

    .line 32
    :cond_1f
    :goto_1f
    iget-object v1, p0, Lcom/android/server/appsearch/stats/PlatformLogger;->mLastNCalls:Ljava/util/ArrayDeque;

    .line 33
    .line 34
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->size()I

    .line 35
    .line 36
    .line 37
    move-result v1

    .line 38
    if-le v1, v0, :cond_2d

    .line 39
    .line 40
    iget-object v1, p0, Lcom/android/server/appsearch/stats/PlatformLogger;->mLastNCalls:Ljava/util/ArrayDeque;

    .line 41
    .line 42
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    .line 43
    .line 44
    .line 45
    goto :goto_1f

    .line 46
    :cond_2d
    :goto_2d
    return-void
.end method
