.class public Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;
.super Ljava/lang/Object;
.source "NetworkStatsFactory.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory$Dependencies;
    }
.end annotation


# instance fields
.field private final mBpfNetMaps:Landroid/net/connectivity/com/android/server/BpfNetMaps;

.field private final mContext:Landroid/content/Context;

.field private final mDeps:Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory$Dependencies;

.field private final mPerUidTagThrottlingThreshold:I

.field private mPersistSnapshot:Landroid/net/NetworkStats;

.field private final mPersistentDataLock:Ljava/lang/Object;

.field private final mStackedIfaces:Ljava/util/concurrent/ConcurrentHashMap;

.field private final mSupportPerUidTagThrottling:Z

.field private mTunAnd464xlatAdjustedStats:Landroid/net/NetworkStats;

.field private final mUidTagSets:Landroid/util/SparseArray;

.field private volatile mUnderlyingNetworkInfos:[Landroid/net/UnderlyingNetworkInfo;


# direct methods
.method public static synthetic $r8$lambda$xYFwbSMM3rQ_Wd_WyXAC3ds0ZQA(Landroid/util/Pair;Landroid/util/Pair;)I
    .registers 2

    .line 403
    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iget-object p0, p0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 60
    const-string v0, "service-connectivity"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 197
    new-instance v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory$Dependencies;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory$Dependencies;-><init>()V

    invoke-direct {p0, p1, v0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;-><init>(Landroid/content/Context;Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory$Dependencies;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory$Dependencies;)V
    .registers 8

    .line 201
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 75
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;->mPersistentDataLock:Ljava/lang/Object;

    const/4 v1, 0x0

    .line 78
    new-array v1, v1, [Landroid/net/UnderlyingNetworkInfo;

    iput-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;->mUnderlyingNetworkInfos:[Landroid/net/UnderlyingNetworkInfo;

    .line 89
    new-instance v1, Landroid/util/SparseArray;

    invoke-direct {v1}, Landroid/util/SparseArray;-><init>()V

    iput-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;->mUidTagSets:Landroid/util/SparseArray;

    .line 165
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;->mStackedIfaces:Ljava/util/concurrent/ConcurrentHashMap;

    .line 202
    invoke-virtual {p2, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory$Dependencies;->createBpfNetMaps(Landroid/content/Context;)Landroid/net/connectivity/com/android/server/BpfNetMaps;

    move-result-object v1

    iput-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;->mBpfNetMaps:Landroid/net/connectivity/com/android/server/BpfNetMaps;

    .line 203
    monitor-enter v0

    .line 204
    :try_start_24
    new-instance v1, Landroid/net/NetworkStats;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    const/4 v4, -0x1

    invoke-direct {v1, v2, v3, v4}, Landroid/net/NetworkStats;-><init>(JI)V

    iput-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;->mPersistSnapshot:Landroid/net/NetworkStats;

    .line 205
    new-instance v1, Landroid/net/NetworkStats;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    invoke-direct {v1, v2, v3, v4}, Landroid/net/NetworkStats;-><init>(JI)V

    iput-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;->mTunAnd464xlatAdjustedStats:Landroid/net/NetworkStats;

    .line 206
    monitor-exit v0
    :try_end_3c
    .catchall {:try_start_24 .. :try_end_3c} :catchall_53

    .line 207
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;->mContext:Landroid/content/Context;

    .line 208
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;->mDeps:Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory$Dependencies;

    .line 209
    const-string v0, "per_uid_tag_throttling"

    invoke-virtual {p2, p1, v0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory$Dependencies;->isFeatureNotChickenedOut(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;->mSupportPerUidTagThrottling:Z

    .line 211
    const-string p1, "per_uid_tag_throttling_threshold"

    const/16 v0, 0x3e8

    invoke-virtual {p2, p1, v0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory$Dependencies;->getDeviceConfigPropertyInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;->mPerUidTagThrottlingThreshold:I

    return-void

    :catchall_53
    move-exception p0

    .line 206
    :try_start_54
    monitor-exit v0
    :try_end_55
    .catchall {:try_start_54 .. :try_end_55} :catchall_53

    throw p0
.end method

.method private dumpUidTagSets(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V
    .registers 9

    .line 392
    const-string v0, "Top distinct tag counts in UidTagSets:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 393
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 394
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 395
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;->mPersistentDataLock:Ljava/lang/Object;

    monitor-enter v1

    const/4 v2, 0x0

    move v3, v2

    .line 396
    :goto_12
    :try_start_12
    iget-object v4, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;->mUidTagSets:Landroid/util/SparseArray;

    invoke-virtual {v4}, Landroid/util/SparseArray;->size()I

    move-result v4

    if-ge v3, v4, :cond_41

    .line 397
    new-instance v4, Landroid/util/Pair;

    iget-object v5, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;->mUidTagSets:Landroid/util/SparseArray;

    .line 398
    invoke-virtual {v5, v3}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget-object v6, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;->mUidTagSets:Landroid/util/SparseArray;

    invoke-virtual {v6, v3}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/util/SparseBooleanArray;

    invoke-virtual {v6}, Landroid/util/SparseBooleanArray;->size()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-direct {v4, v5, v6}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 399
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_12

    :catchall_3f
    move-exception p0

    goto :goto_72

    .line 401
    :cond_41
    monitor-exit v1
    :try_end_42
    .catchall {:try_start_12 .. :try_end_42} :catchall_3f

    .line 402
    new-instance p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory$$ExternalSyntheticLambda0;

    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 404
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p0

    const/16 v1, 0x14

    invoke-static {p0, v1}, Ljava/lang/Math;->min(II)I

    move-result p0

    :goto_54
    if-ge v2, p0, :cond_6e

    .line 406
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/Pair;

    .line 407
    iget-object v3, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    invoke-virtual {p1, v3}, Ljava/io/PrintWriter;->print(Ljava/lang/Object;)V

    .line 408
    const-string v3, "="

    invoke-virtual {p1, v3}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 409
    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_54

    .line 411
    :cond_6e
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    return-void

    .line 401
    :goto_72
    :try_start_72
    monitor-exit v1
    :try_end_73
    .catchall {:try_start_72 .. :try_end_73} :catchall_3f

    throw p0
.end method

.method private filterStatsByUidTagSets(Landroid/net/NetworkStats;)Landroid/net/NetworkStats;
    .registers 11

    .line 293
    new-instance v0, Landroid/net/NetworkStats;

    .line 294
    invoke-virtual {p1}, Landroid/net/NetworkStats;->getElapsedRealtime()J

    move-result-wide v1

    invoke-virtual {p1}, Landroid/net/NetworkStats;->size()I

    move-result v3

    invoke-direct {v0, v1, v2, v3}, Landroid/net/NetworkStats;-><init>(JI)V

    .line 296
    new-instance v1, Landroid/net/NetworkStats$Entry;

    invoke-direct {v1}, Landroid/net/NetworkStats$Entry;-><init>()V

    .line 297
    new-instance v2, Landroid/util/ArraySet;

    invoke-direct {v2}, Landroid/util/ArraySet;-><init>()V

    const/4 v3, 0x0

    .line 298
    :goto_18
    invoke-virtual {p1}, Landroid/net/NetworkStats;->size()I

    move-result v4

    if-ge v3, v4, :cond_60

    .line 299
    invoke-virtual {p1, v3, v1}, Landroid/net/NetworkStats;->getValues(ILandroid/net/NetworkStats$Entry;)Landroid/net/NetworkStats$Entry;

    .line 300
    iget v4, v1, Landroid/net/NetworkStats$Entry;->uid:I

    .line 301
    iget v5, v1, Landroid/net/NetworkStats$Entry;->tag:I

    if-nez v5, :cond_2b

    .line 304
    invoke-virtual {v0, v1}, Landroid/net/NetworkStats;->combineValues(Landroid/net/NetworkStats$Entry;)Landroid/net/NetworkStats;

    goto :goto_5d

    .line 308
    :cond_2b
    iget-object v6, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;->mUidTagSets:Landroid/util/SparseArray;

    invoke-virtual {v6, v4}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/util/SparseBooleanArray;

    if-nez v6, :cond_3a

    .line 310
    new-instance v6, Landroid/util/SparseBooleanArray;

    invoke-direct {v6}, Landroid/util/SparseBooleanArray;-><init>()V

    .line 312
    :cond_3a
    invoke-virtual {v6}, Landroid/util/SparseBooleanArray;->size()I

    move-result v7

    iget v8, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;->mPerUidTagThrottlingThreshold:I

    if-lt v7, v8, :cond_51

    invoke-virtual {v6, v5}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v7

    if-eqz v7, :cond_49

    goto :goto_51

    .line 317
    :cond_49
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_5d

    .line 313
    :cond_51
    :goto_51
    invoke-virtual {v0, v1}, Landroid/net/NetworkStats;->combineValues(Landroid/net/NetworkStats$Entry;)Landroid/net/NetworkStats;

    const/4 v7, 0x1

    .line 314
    invoke-virtual {v6, v5, v7}, Landroid/util/SparseBooleanArray;->put(IZ)V

    .line 315
    iget-object v5, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;->mUidTagSets:Landroid/util/SparseArray;

    invoke-virtual {v5, v4, v6}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :goto_5d
    add-int/lit8 v3, v3, 0x1

    goto :goto_18

    .line 320
    :cond_60
    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result p0

    if-lez p0, :cond_79

    .line 321
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Too many tags detected for uids: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "NetworkStatsFactory"

    invoke-static {p1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    :cond_79
    return-object v0
.end method

.method public static native nativeReadNetworkStatsDetail(Landroid/net/NetworkStats;)I
.end method

.method public static native nativeReadNetworkStatsDev(Landroid/net/NetworkStats;)I
.end method

.method private requestSwapActiveStatsMapLocked()V
    .registers 2

    .line 233
    :try_start_0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;->mBpfNetMaps:Landroid/net/connectivity/com/android/server/BpfNetMaps;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->swapActiveStatsMap()V
    :try_end_5
    .catch Landroid/os/ServiceSpecificException; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception p0

    .line 235
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method


# virtual methods
.method public apply464xlatAdjustments(Landroid/net/NetworkStats;Landroid/net/NetworkStats;)V
    .registers 3

    .line 193
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;->mStackedIfaces:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1, p2, p0}, Landroid/net/NetworkStats;->apply464xlatAdjustments(Landroid/net/NetworkStats;Landroid/net/NetworkStats;Ljava/util/Map;)V

    return-void
.end method

.method public dump(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V
    .registers 2

    .line 388
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;->dumpUidTagSets(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V

    return-void
.end method

.method public noteStackedIface(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    if-eqz p1, :cond_9

    if-eqz p2, :cond_9

    .line 171
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;->mStackedIfaces:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0, p1, p2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_9
    return-void
.end method

.method public readNetworkStatsDetail(I[Ljava/lang/String;I)Landroid/net/NetworkStats;
    .registers 12

    .line 252
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;->mPersistentDataLock:Ljava/lang/Object;

    monitor-enter v0

    .line 254
    :try_start_3
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;->mUnderlyingNetworkInfos:[Landroid/net/UnderlyingNetworkInfo;

    .line 256
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;->requestSwapActiveStatsMapLocked()V

    .line 259
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;->mDeps:Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory$Dependencies;

    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory$Dependencies;->getNetworkStatsDetail()Landroid/net/NetworkStats;

    move-result-object v2

    .line 261
    iget-boolean v3, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;->mSupportPerUidTagThrottling:Z

    if-eqz v3, :cond_19

    .line 262
    invoke-direct {p0, v2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;->filterStatsByUidTagSets(Landroid/net/NetworkStats;)Landroid/net/NetworkStats;

    move-result-object v3

    goto :goto_1a

    :catchall_17
    move-exception p0

    goto :goto_5e

    :cond_19
    move-object v3, v2

    .line 264
    :goto_1a
    iget-object v4, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;->mPersistSnapshot:Landroid/net/NetworkStats;

    invoke-virtual {v2}, Landroid/net/NetworkStats;->getElapsedRealtime()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Landroid/net/NetworkStats;->setElapsedRealtime(J)V

    .line 265
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;->mPersistSnapshot:Landroid/net/NetworkStats;

    invoke-virtual {v2, v3}, Landroid/net/NetworkStats;->combineAllValues(Landroid/net/NetworkStats;)V

    .line 272
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;->mStackedIfaces:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v3, v2}, Landroid/net/NetworkStats;->apply464xlatAdjustments(Ljava/util/Map;)V

    .line 275
    array-length v2, v1

    const/4 v4, 0x0

    :goto_2f
    if-ge v4, v2, :cond_48

    aget-object v5, v1, v4

    .line 276
    invoke-virtual {v5}, Landroid/net/UnderlyingNetworkInfo;->getOwnerUid()I

    move-result v6

    invoke-virtual {v5}, Landroid/net/UnderlyingNetworkInfo;->getInterface()Ljava/lang/String;

    move-result-object v7

    .line 277
    invoke-virtual {v5}, Landroid/net/UnderlyingNetworkInfo;->getUnderlyingInterfaces()Ljava/util/List;

    move-result-object v5

    .line 276
    invoke-virtual {v3, v6, v7, v5}, Landroid/net/NetworkStats;->migrateTun(ILjava/lang/String;Ljava/util/List;)V

    .line 279
    invoke-virtual {v3}, Landroid/net/NetworkStats;->filterDebugEntries()V

    add-int/lit8 v4, v4, 0x1

    goto :goto_2f

    .line 283
    :cond_48
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;->mTunAnd464xlatAdjustedStats:Landroid/net/NetworkStats;

    invoke-virtual {v1, v3}, Landroid/net/NetworkStats;->combineAllValues(Landroid/net/NetworkStats;)V

    .line 284
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;->mTunAnd464xlatAdjustedStats:Landroid/net/NetworkStats;

    invoke-virtual {v3}, Landroid/net/NetworkStats;->getElapsedRealtime()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Landroid/net/NetworkStats;->setElapsedRealtime(J)V

    .line 287
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;->mTunAnd464xlatAdjustedStats:Landroid/net/NetworkStats;

    invoke-virtual {p0, p1, p2, p3}, Landroid/net/NetworkStats;->filteredClone(I[Ljava/lang/String;I)Landroid/net/NetworkStats;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 288
    :goto_5e
    monitor-exit v0
    :try_end_5f
    .catchall {:try_start_3 .. :try_end_5f} :catchall_17

    throw p0
.end method

.method public readNetworkStatsSummaryXt()Landroid/net/NetworkStats;
    .registers 1

    .line 221
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;->mDeps:Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory$Dependencies;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory$Dependencies;->getNetworkStatsDev()Landroid/net/NetworkStats;

    move-result-object p0

    return-object p0
.end method

.method public removeUidsLocked([I)V
    .registers 4

    .line 331
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;->mPersistentDataLock:Ljava/lang/Object;

    monitor-enter v0

    .line 332
    :try_start_3
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;->mPersistSnapshot:Landroid/net/NetworkStats;

    invoke-virtual {v1, p1}, Landroid/net/NetworkStats;->removeUids([I)V

    .line 333
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;->mTunAnd464xlatAdjustedStats:Landroid/net/NetworkStats;

    invoke-virtual {p0, p1}, Landroid/net/NetworkStats;->removeUids([I)V

    .line 334
    monitor-exit v0

    return-void

    :catchall_f
    move-exception p0

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw p0
.end method

.method public updateUnderlyingNetworkInfos([Landroid/net/UnderlyingNetworkInfo;)V
    .registers 2

    .line 185
    invoke-virtual {p1}, [Landroid/net/UnderlyingNetworkInfo;->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Landroid/net/UnderlyingNetworkInfo;

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;->mUnderlyingNetworkInfos:[Landroid/net/UnderlyingNetworkInfo;

    return-void
.end method
