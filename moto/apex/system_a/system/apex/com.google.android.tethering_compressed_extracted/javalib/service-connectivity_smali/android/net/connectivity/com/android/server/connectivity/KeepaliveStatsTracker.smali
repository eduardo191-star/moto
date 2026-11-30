.class public Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;
.super Ljava/lang/Object;
.source "KeepaliveStatsTracker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$Dependencies;,
        Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats;,
        Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$LifetimeKey;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "KeepaliveStatsTracker"


# instance fields
.field final mAggregateKeepaliveLifetime:Ljava/util/Map;

.field private final mAppUids:Ljava/util/Set;

.field private final mBroadcastReceiver:Landroid/content/BroadcastReceiver;

.field private final mCachedCarrierIdPerSubId:Landroid/util/SparseIntArray;

.field private mCachedDefaultSubscriptionId:I

.field private final mConnectivityServiceHandler:Landroid/os/Handler;

.field private final mContext:Landroid/content/Context;

.field private final mDependencies:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$Dependencies;

.field private final mDurationPerNumOfKeepalive:Ljava/util/List;

.field private final mEnabled:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final mKeepaliveStatsPerId:Landroid/util/SparseArray;

.field private mLastUpdateDurationsTimestamp:J

.field private final mListenerFuture:Ljava/util/concurrent/CompletableFuture;

.field private mNumActiveKeepalive:I

.field private mNumAutomaticKeepaliveRequests:I

.field private mNumKeepaliveRequests:I

.field private mNumRegisteredKeepalive:I

.field private final mSubscriptionManager:Landroid/telephony/SubscriptionManager;


# direct methods
.method public static synthetic $r8$lambda$AHX3JXmmgUfbt0h3oEQsRvaceUA(Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier$Builder;Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier$Builder;)V
    .registers 2

    .line 654
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier$Builder;->addKeepaliveLifetimeForCarrier(Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier$Builder;)Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier$Builder;

    return-void
.end method

.method public static synthetic $r8$lambda$YdT9W5-KYubGtwEExyIACCYMH14(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->lambda$new$1()V

    return-void
.end method

.method public static synthetic $r8$lambda$hwbGGqNe0uJ4oFwCcgN5wVCGYUs(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->lambda$disableTracker$4(Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;)V

    return-void
.end method

.method public static synthetic $r8$lambda$nRTVaWbtzqsKoh0S_Sb5v1-fZS4(Ljava/lang/Runnable;)V
    .registers 1

    .line 371
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method public static synthetic $r8$lambda$oEugYUkAiXtKmte8bCenY76D0Fw(Landroid/net/connectivity/com/android/metrics/DurationPerNumOfKeepalive$Builder;Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive$Builder;)V
    .registers 2

    .line 638
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/metrics/DurationPerNumOfKeepalive$Builder;->addDurationForNumOfKeepalive(Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive$Builder;)Landroid/net/connectivity/com/android/metrics/DurationPerNumOfKeepalive$Builder;

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmCachedCarrierIdPerSubId(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;)Landroid/util/SparseIntArray;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mCachedCarrierIdPerSubId:Landroid/util/SparseIntArray;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmConnectivityServiceHandler(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;)Landroid/os/Handler;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mConnectivityServiceHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSubscriptionManager(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;)Landroid/telephony/SubscriptionManager;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mSubscriptionManager:Landroid/telephony/SubscriptionManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmCachedDefaultSubscriptionId(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;I)V
    .registers 2

    .line 0
    iput p1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mCachedDefaultSubscriptionId:I

    return-void
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;)V
    .registers 4

    .line 301
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$Dependencies;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$Dependencies;-><init>()V

    invoke-direct {p0, p1, p2, v0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;-><init>(Landroid/content/Context;Landroid/os/Handler;Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$Dependencies;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$Dependencies;)V
    .registers 7

    .line 324
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 91
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mCachedCarrierIdPerSubId:Landroid/util/SparseIntArray;

    const/4 v0, -0x1

    .line 94
    iput v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mCachedDefaultSubscriptionId:I

    .line 99
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mEnabled:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 204
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mDurationPerNumOfKeepalive:Ljava/util/List;

    .line 208
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mKeepaliveStatsPerId:Landroid/util/SparseArray;

    .line 260
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mAggregateKeepaliveLifetime:Ljava/util/Map;

    .line 263
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mAppUids:Ljava/util/Set;

    const/4 v0, 0x0

    .line 264
    iput v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mNumKeepaliveRequests:I

    .line 265
    iput v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mNumAutomaticKeepaliveRequests:I

    .line 267
    iput v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mNumRegisteredKeepalive:I

    .line 268
    iput v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mNumActiveKeepalive:I

    .line 307
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$1;

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$1;-><init>(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    .line 317
    new-instance v1, Ljava/util/concurrent/CompletableFuture;

    invoke-direct {v1}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    iput-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mListenerFuture:Ljava/util/concurrent/CompletableFuture;

    .line 325
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v1, p1

    check-cast v1, Landroid/content/Context;

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mContext:Landroid/content/Context;

    .line 326
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mDependencies:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$Dependencies;

    .line 327
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mConnectivityServiceHandler:Landroid/os/Handler;

    .line 329
    const-class v1, Landroid/telephony/SubscriptionManager;

    .line 330
    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/SubscriptionManager;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v2, v1

    check-cast v2, Landroid/telephony/SubscriptionManager;

    iput-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mSubscriptionManager:Landroid/telephony/SubscriptionManager;

    .line 332
    invoke-virtual {p3}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$Dependencies;->getElapsedRealtime()J

    move-result-wide v1

    iput-wide v1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mLastUpdateDurationsTimestamp:J

    .line 334
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->isEnabled()Z

    move-result p3

    if-nez p3, :cond_7a

    return-void

    .line 338
    :cond_7a
    new-instance p3, Landroid/content/IntentFilter;

    const-string v1, "android.telephony.action.DEFAULT_SUBSCRIPTION_CHANGED"

    invoke-direct {p3, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-virtual {p1, v0, p3, v1, p2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 349
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/BackgroundThread;->getHandler()Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$$ExternalSyntheticLambda2;

    invoke-direct {p2, p0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$$ExternalSyntheticLambda2;-><init>(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private addToAggregateKeepaliveLifetime(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats;J)V
    .registers 7

    .line 586
    invoke-virtual {p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats;->getAndResetLifetimeStats(J)Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats$LifetimeStats;

    move-result-object p2

    .line 588
    new-instance p3, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$LifetimeKey;

    iget v0, p1, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats;->carrierId:I

    iget v1, p1, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats;->transportTypes:I

    iget v2, p1, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats;->intervalMs:I

    invoke-direct {p3, v0, v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$LifetimeKey;-><init>(III)V

    .line 594
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mAggregateKeepaliveLifetime:Ljava/util/Map;

    .line 595
    invoke-interface {v0, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier$Builder;

    if-nez v0, :cond_34

    .line 599
    invoke-static {}, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;->newBuilder()Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier$Builder;

    move-result-object v0

    iget v1, p1, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats;->carrierId:I

    .line 600
    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier$Builder;->setCarrierId(I)Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier$Builder;

    move-result-object v0

    iget v1, p1, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats;->transportTypes:I

    .line 601
    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier$Builder;->setTransportTypes(I)Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier$Builder;

    move-result-object v0

    iget p1, p1, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats;->intervalMs:I

    .line 602
    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier$Builder;->setIntervalsMsec(I)Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier$Builder;

    move-result-object v0

    .line 603
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mAggregateKeepaliveLifetime:Ljava/util/Map;

    invoke-interface {p0, p3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 607
    :cond_34
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier$Builder;->getLifetimeMsec()I

    move-result p0

    iget p1, p2, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats$LifetimeStats;->lifetimeMs:I

    add-int/2addr p0, p1

    .line 606
    invoke-virtual {v0, p0}, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier$Builder;->setLifetimeMsec(I)Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier$Builder;

    .line 609
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier$Builder;->getActiveLifetimeMsec()I

    move-result p0

    iget p1, p2, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats$LifetimeStats;->activeLifetimeMs:I

    add-int/2addr p0, p1

    .line 608
    invoke-virtual {v0, p0}, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier$Builder;->setActiveLifetimeMsec(I)Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier$Builder;

    return-void
.end method

.method private buildKeepaliveMetrics(J)Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;
    .registers 7

    .line 631
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->updateDurationsPerNumOfKeepalive(J)V

    .line 634
    invoke-static {}, Landroid/net/connectivity/com/android/metrics/DurationPerNumOfKeepalive;->newBuilder()Landroid/net/connectivity/com/android/metrics/DurationPerNumOfKeepalive$Builder;

    move-result-object v0

    .line 636
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mDurationPerNumOfKeepalive:Ljava/util/List;

    new-instance v2, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/metrics/DurationPerNumOfKeepalive$Builder;)V

    invoke-interface {v1, v2}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 642
    invoke-static {}, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier;->newBuilder()Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier$Builder;

    move-result-object v1

    const/4 v2, 0x0

    .line 644
    :goto_16
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mKeepaliveStatsPerId:Landroid/util/SparseArray;

    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-ge v2, v3, :cond_2c

    .line 645
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mKeepaliveStatsPerId:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats;

    .line 646
    invoke-direct {p0, v3, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->addToAggregateKeepaliveLifetime(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats;J)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_16

    .line 650
    :cond_2c
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mAggregateKeepaliveLifetime:Ljava/util/Map;

    .line 651
    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    new-instance p2, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$$ExternalSyntheticLambda1;

    invoke-direct {p2, v1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$$ExternalSyntheticLambda1;-><init>(Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier$Builder;)V

    .line 652
    invoke-interface {p1, p2}, Ljava/util/Collection;->forEach(Ljava/util/function/Consumer;)V

    .line 658
    invoke-static {}, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;->newBuilder()Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported$Builder;

    move-result-object p1

    .line 660
    invoke-virtual {p1, v0}, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported$Builder;->setDurationPerNumOfKeepalive(Landroid/net/connectivity/com/android/metrics/DurationPerNumOfKeepalive$Builder;)Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported$Builder;

    .line 661
    invoke-virtual {p1, v1}, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported$Builder;->setKeepaliveLifetimePerCarrier(Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier$Builder;)Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported$Builder;

    .line 662
    iget p2, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mNumKeepaliveRequests:I

    invoke-virtual {p1, p2}, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported$Builder;->setKeepaliveRequests(I)Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported$Builder;

    .line 663
    iget p2, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mNumAutomaticKeepaliveRequests:I

    invoke-virtual {p1, p2}, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported$Builder;->setAutomaticKeepaliveRequests(I)Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported$Builder;

    .line 664
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mAppUids:Ljava/util/Set;

    invoke-interface {p2}, Ljava/util/Set;->size()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported$Builder;->setDistinctUserCount(I)Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported$Builder;

    .line 665
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mAppUids:Ljava/util/Set;

    invoke-virtual {p1, p0}, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported$Builder;->addAllUid(Ljava/lang/Iterable;)Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported$Builder;

    .line 667
    invoke-virtual {p1}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->build()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;

    return-object p0
.end method

.method private disableTracker(Ljava/lang/String;)V
    .registers 5

    .line 706
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mEnabled:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_b

    return-void

    .line 710
    :cond_b
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ". Disabling KeepaliveStatsTracker"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 711
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mContext:Landroid/content/Context;

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p1, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 713
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mListenerFuture:Ljava/util/concurrent/CompletableFuture;

    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$$ExternalSyntheticLambda3;-><init>(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;)V

    .line 715
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/BackgroundThread;->getExecutor()Ljava/util/concurrent/Executor;

    move-result-object p0

    .line 713
    invoke-virtual {p1, v0, p0}, Ljava/util/concurrent/CompletableFuture;->thenAcceptAsync(Ljava/util/function/Consumer;Ljava/util/concurrent/Executor;)Ljava/util/concurrent/CompletableFuture;

    return-void
.end method

.method private ensureDurationPerNumOfKeepaliveSize()V
    .registers 3

    .line 377
    iget v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mNumActiveKeepalive:I

    if-ltz v0, :cond_36

    iget v1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mNumRegisteredKeepalive:I

    if-gez v1, :cond_9

    goto :goto_36

    :cond_9
    if-le v0, v1, :cond_11

    .line 382
    const-string v0, "Number of active keepalives greater than registered keepalives"

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->disableTracker(Ljava/lang/String;)V

    return-void

    .line 386
    :cond_11
    :goto_11
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mDurationPerNumOfKeepalive:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget v1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mNumRegisteredKeepalive:I

    if-gt v0, v1, :cond_35

    .line 388
    invoke-static {}, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;->newBuilder()Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive$Builder;

    move-result-object v0

    .line 389
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mDurationPerNumOfKeepalive:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive$Builder;->setNumOfKeepalive(I)Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive$Builder;

    const/4 v1, 0x0

    .line 390
    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive$Builder;->setKeepaliveRegisteredDurationsMsec(I)Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive$Builder;

    .line 391
    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive$Builder;->setKeepaliveActiveDurationsMsec(I)Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive$Builder;

    .line 393
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mDurationPerNumOfKeepalive:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_11

    :cond_35
    return-void

    .line 378
    :cond_36
    :goto_36
    const-string v0, "Number of active or registered keepalives is negative"

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->disableTracker(Ljava/lang/String;)V

    return-void
.end method

.method private getCarrierId(Landroid/net/NetworkCapabilities;)I
    .registers 3

    .line 450
    iget v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mCachedDefaultSubscriptionId:I

    invoke-static {p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->getSubId(Landroid/net/NetworkCapabilities;I)I

    move-result p1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_a

    return v0

    .line 454
    :cond_a
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mCachedCarrierIdPerSubId:Landroid/util/SparseIntArray;

    invoke-virtual {p0, p1, v0}, Landroid/util/SparseIntArray;->get(II)I

    move-result p0

    return p0
.end method

.method private getKeepaliveId(Landroid/net/Network;I)I
    .registers 5

    .line 216
    invoke-virtual {p1}, Landroid/net/Network;->getNetId()I

    move-result p1

    const/4 v0, -0x1

    if-ltz p1, :cond_27

    const/high16 v1, 0x10000

    if-lt p1, v1, :cond_c

    goto :goto_27

    :cond_c
    if-ltz p2, :cond_15

    if-lt p2, v1, :cond_11

    goto :goto_15

    :cond_11
    shl-int/lit8 p0, p1, 0x10

    add-int/2addr p0, p2

    return p0

    .line 223
    :cond_15
    :goto_15
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Unexpected slot value: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->disableTracker(Ljava/lang/String;)V

    return v0

    .line 219
    :cond_27
    :goto_27
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "Unexpected netId value: "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->disableTracker(Ljava/lang/String;)V

    return v0
.end method

.method private static getSubId(Landroid/net/NetworkCapabilities;I)I
    .registers 3

    const/4 v0, 0x0

    .line 430
    invoke-virtual {p0, v0}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 431
    invoke-virtual {p0}, Landroid/net/NetworkCapabilities;->getNetworkSpecifier()Landroid/net/NetworkSpecifier;

    move-result-object p0

    .line 432
    instance-of v0, p0, Landroid/net/TelephonyNetworkSpecifier;

    if-eqz v0, :cond_16

    .line 433
    check-cast p0, Landroid/net/TelephonyNetworkSpecifier;

    invoke-virtual {p0}, Landroid/net/TelephonyNetworkSpecifier;->getSubscriptionId()I

    move-result p0

    return p0

    :cond_16
    return p1

    :cond_17
    const/4 p1, 0x1

    .line 438
    invoke-virtual {p0, p1}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result p1

    if-eqz p1, :cond_2d

    .line 439
    invoke-virtual {p0}, Landroid/net/NetworkCapabilities;->getTransportInfo()Landroid/net/TransportInfo;

    move-result-object p0

    .line 440
    instance-of p1, p0, Landroid/net/wifi/WifiInfo;

    if-eqz p1, :cond_2d

    .line 441
    check-cast p0, Landroid/net/wifi/WifiInfo;

    invoke-virtual {p0}, Landroid/net/wifi/WifiInfo;->getSubscriptionId()I

    move-result p0

    return p0

    :cond_2d
    const/4 p0, -0x1

    return p0
.end method

.method private getTransportTypes(Landroid/net/NetworkCapabilities;)I
    .registers 2

    .line 460
    invoke-virtual {p1}, Landroid/net/NetworkCapabilities;->getTransportTypesInternal()J

    move-result-wide p0

    long-to-int p0, p0

    return p0
.end method

.method private synthetic lambda$disableTracker$4(Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;)V
    .registers 2

    .line 714
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mSubscriptionManager:Landroid/telephony/SubscriptionManager;

    invoke-virtual {p0, p1}, Landroid/telephony/SubscriptionManager;->removeOnSubscriptionsChangedListener(Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;)V

    return-void
.end method

.method private synthetic lambda$new$1()V
    .registers 3

    .line 350
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$2;

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$2;-><init>(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;)V

    .line 370
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mListenerFuture:Ljava/util/concurrent/CompletableFuture;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    .line 371
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mSubscriptionManager:Landroid/telephony/SubscriptionManager;

    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$$ExternalSyntheticLambda4;

    invoke-direct {v1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$$ExternalSyntheticLambda4;-><init>()V

    invoke-virtual {p0, v1, v0}, Landroid/telephony/SubscriptionManager;->addOnSubscriptionsChangedListener(Ljava/util/concurrent/Executor;Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;)V

    return-void
.end method

.method private onKeepaliveActive(Landroid/net/Network;IZ)V
    .registers 11

    .line 508
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mDependencies:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$Dependencies;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$Dependencies;->getElapsedRealtime()J

    move-result-wide v5

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move v4, p3

    .line 509
    invoke-direct/range {v1 .. v6}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->onKeepaliveActive(Landroid/net/Network;IZJ)V

    return-void
.end method

.method private onKeepaliveActive(Landroid/net/Network;IZJ)V
    .registers 8

    .line 523
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->getKeepaliveId(Landroid/net/Network;I)I

    move-result p1

    const/4 p2, -0x1

    if-ne p1, p2, :cond_8

    return-void

    .line 526
    :cond_8
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mKeepaliveStatsPerId:Landroid/util/SparseArray;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/util/SparseArray;->get(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats;

    if-nez p1, :cond_19

    .line 529
    const-string p1, "Attempt to set active keepalive on an unknown network, slot pair"

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->disableTracker(Ljava/lang/String;)V

    return-void

    .line 532
    :cond_19
    invoke-direct {p0, p4, p5}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->updateDurationsPerNumOfKeepalive(J)V

    .line 534
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats;->isKeepaliveActive()Z

    move-result v0

    if-eq p3, v0, :cond_2a

    .line 535
    iget v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mNumActiveKeepalive:I

    if-eqz p3, :cond_27

    const/4 p2, 0x1

    :cond_27
    add-int/2addr v0, p2

    iput v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mNumActiveKeepalive:I

    .line 538
    :cond_2a
    invoke-virtual {p1, p4, p5, p3}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats;->updateLifetimeStatsAndSetActive(JZ)V

    return-void
.end method

.method private updateDurationsPerNumOfKeepalive(J)V
    .registers 6

    .line 405
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mDurationPerNumOfKeepalive:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget v1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mNumRegisteredKeepalive:I

    if-ge v0, v1, :cond_11

    .line 406
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->TAG:Ljava/lang/String;

    const-string v1, "Unexpected jump in number of registered keepalive"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 408
    :cond_11
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->ensureDurationPerNumOfKeepaliveSize()V

    .line 410
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mLastUpdateDurationsTimestamp:J

    sub-long v0, p1, v0

    long-to-int v0, v0

    .line 411
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mDurationPerNumOfKeepalive:Ljava/util/List;

    iget v2, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mNumRegisteredKeepalive:I

    .line 412
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive$Builder;

    .line 415
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive$Builder;->getKeepaliveRegisteredDurationsMsec()I

    move-result v2

    add-int/2addr v2, v0

    .line 414
    invoke-virtual {v1, v2}, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive$Builder;->setKeepaliveRegisteredDurationsMsec(I)Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive$Builder;

    .line 418
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mDurationPerNumOfKeepalive:Ljava/util/List;

    iget v2, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mNumActiveKeepalive:I

    .line 419
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive$Builder;

    .line 422
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive$Builder;->getKeepaliveActiveDurationsMsec()I

    move-result v2

    add-int/2addr v2, v0

    .line 421
    invoke-virtual {v1, v2}, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive$Builder;->setKeepaliveActiveDurationsMsec(I)Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive$Builder;

    .line 425
    iput-wide p1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mLastUpdateDurationsTimestamp:J

    return-void
.end method


# virtual methods
.method public allMetricsExpected(Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;)Z
    .registers 9

    .line 735
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;->getDurationPerNumOfKeepalive()Landroid/net/connectivity/com/android/metrics/DurationPerNumOfKeepalive;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/metrics/DurationPerNumOfKeepalive;->getDurationForNumOfKeepaliveList()Ljava/util/List;

    move-result-object p0

    .line 734
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    move v3, v2

    :goto_10
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_32

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;

    .line 736
    invoke-virtual {v4}, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;->getNumOfKeepalive()I

    move-result v5

    .line 737
    invoke-virtual {v4}, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;->getKeepaliveRegisteredDurationsMsec()I

    move-result v6

    mul-int/2addr v6, v5

    add-int/2addr v1, v6

    .line 738
    invoke-virtual {v4}, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;->getKeepaliveActiveDurationsMsec()I

    move-result v6

    mul-int/2addr v6, v5

    add-int/2addr v2, v6

    .line 739
    invoke-virtual {v4}, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;->getKeepaliveRegisteredDurationsMsec()I

    move-result v4

    add-int/2addr v3, v4

    goto :goto_10

    .line 744
    :cond_32
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;->getKeepaliveLifetimePerCarrier()Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier;->getKeepaliveLifetimeForCarrierList()Ljava/util/List;

    move-result-object p0

    .line 743
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    move p1, v0

    move v4, p1

    :goto_40
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_57

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;

    .line 745
    invoke-virtual {v5}, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;->getLifetimeMsec()I

    move-result v6

    add-int/2addr p1, v6

    .line 746
    invoke-virtual {v5}, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;->getActiveLifetimeMsec()I

    move-result v5

    add-int/2addr v4, v5

    goto :goto_40

    :cond_57
    if-gt v2, v1, :cond_69

    if-gt v4, p1, :cond_69

    if-ne p1, v1, :cond_69

    if-ne v4, v2, :cond_69

    int-to-long p0, v3

    const-wide/32 v1, 0x5943900

    cmp-long p0, p0, v1

    if-gtz p0, :cond_69

    const/4 p0, 0x1

    return p0

    :cond_69
    return v0
.end method

.method public buildAndResetMetrics()Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;
    .registers 8

    .line 678
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mConnectivityServiceHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 679
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mDependencies:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$Dependencies;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$Dependencies;->getElapsedRealtime()J

    move-result-wide v0

    .line 681
    invoke-direct {p0, v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->buildKeepaliveMetrics(J)Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;

    move-result-object v2

    .line 683
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mDurationPerNumOfKeepalive:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->clear()V

    .line 684
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mAggregateKeepaliveLifetime:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->clear()V

    .line 685
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mAppUids:Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Set;->clear()V

    const/4 v3, 0x0

    .line 686
    iput v3, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mNumKeepaliveRequests:I

    .line 687
    iput v3, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mNumAutomaticKeepaliveRequests:I

    .line 690
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->ensureDurationPerNumOfKeepaliveSize()V

    .line 692
    iget-object v4, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mAggregateKeepaliveLifetime:Ljava/util/Map;

    invoke-interface {v4}, Ljava/util/Map;->clear()V

    .line 694
    :goto_2b
    iget-object v4, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mKeepaliveStatsPerId:Landroid/util/SparseArray;

    invoke-virtual {v4}, Landroid/util/SparseArray;->size()I

    move-result v4

    if-ge v3, v4, :cond_5c

    .line 695
    iget-object v4, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mKeepaliveStatsPerId:Landroid/util/SparseArray;

    invoke-virtual {v4, v3}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats;

    .line 696
    invoke-virtual {v4, v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats;->resetLifetimeStats(J)V

    .line 697
    iget-object v5, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mAppUids:Ljava/util/Set;

    iget v6, v4, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats;->appUid:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 698
    iget v5, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mNumKeepaliveRequests:I

    add-int/lit8 v5, v5, 0x1

    iput v5, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mNumKeepaliveRequests:I

    .line 699
    iget-boolean v4, v4, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats;->isAutoKeepalive:Z

    if-eqz v4, :cond_59

    iget v4, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mNumAutomaticKeepaliveRequests:I

    add-int/lit8 v4, v4, 0x1

    iput v4, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mNumAutomaticKeepaliveRequests:I

    :cond_59
    add-int/lit8 v3, v3, 0x1

    goto :goto_2b

    :cond_5c
    return-object v2
.end method

.method public buildKeepaliveMetrics()Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;
    .registers 3

    .line 620
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mConnectivityServiceHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 621
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mDependencies:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$Dependencies;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$Dependencies;->getElapsedRealtime()J

    move-result-wide v0

    .line 622
    invoke-direct {p0, v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->buildKeepaliveMetrics(J)Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;

    move-result-object p0

    return-object p0
.end method

.method public dump(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V
    .registers 4

    .line 776
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mConnectivityServiceHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 777
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "KeepaliveStatsTracker enabled: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->isEnabled()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 778
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 779
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->buildKeepaliveMetrics()Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 780
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    return-void
.end method

.method public isEnabled()Z
    .registers 1

    .line 720
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mEnabled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p0

    return p0
.end method

.method public onPauseKeepalive(Landroid/net/Network;I)V
    .registers 4

    .line 543
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mConnectivityServiceHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 544
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_c

    return-void

    :cond_c
    const/4 v0, 0x0

    .line 545
    invoke-direct {p0, p1, p2, v0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->onKeepaliveActive(Landroid/net/Network;IZ)V

    return-void
.end method

.method public onResumeKeepalive(Landroid/net/Network;I)V
    .registers 4

    .line 550
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mConnectivityServiceHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 551
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_c

    return-void

    :cond_c
    const/4 v0, 0x1

    .line 552
    invoke-direct {p0, p1, p2, v0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->onKeepaliveActive(Landroid/net/Network;IZ)V

    return-void
.end method

.method public onStartKeepalive(Landroid/net/Network;ILandroid/net/NetworkCapabilities;IIZ)V
    .registers 15

    .line 471
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mConnectivityServiceHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 472
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_c

    goto :goto_13

    .line 473
    :cond_c
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->getKeepaliveId(Landroid/net/Network;I)I

    move-result p1

    const/4 p2, -0x1

    if-ne p1, p2, :cond_14

    :goto_13
    return-void

    .line 475
    :cond_14
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mKeepaliveStatsPerId:Landroid/util/SparseArray;

    invoke-virtual {p2, p1}, Landroid/util/SparseArray;->contains(I)Z

    move-result p2

    if-eqz p2, :cond_22

    .line 476
    const-string p1, "Attempt to start keepalive stats on a known network, slot pair"

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->disableTracker(Ljava/lang/String;)V

    return-void

    .line 480
    :cond_22
    iget p2, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mNumKeepaliveRequests:I

    add-int/lit8 p2, p2, 0x1

    iput p2, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mNumKeepaliveRequests:I

    if-eqz p6, :cond_30

    .line 481
    iget p2, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mNumAutomaticKeepaliveRequests:I

    add-int/lit8 p2, p2, 0x1

    iput p2, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mNumAutomaticKeepaliveRequests:I

    .line 482
    :cond_30
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mAppUids:Ljava/util/Set;

    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 484
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mDependencies:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$Dependencies;

    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$Dependencies;->getElapsedRealtime()J

    move-result-wide v6

    .line 485
    invoke-direct {p0, v6, v7}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->updateDurationsPerNumOfKeepalive(J)V

    .line 487
    iget p2, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mNumRegisteredKeepalive:I

    add-int/lit8 p2, p2, 0x1

    iput p2, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mNumRegisteredKeepalive:I

    .line 488
    iget p2, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mNumActiveKeepalive:I

    add-int/lit8 p2, p2, 0x1

    iput p2, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mNumActiveKeepalive:I

    .line 490
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats;

    .line 492
    invoke-direct {p0, p3}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->getCarrierId(Landroid/net/NetworkCapabilities;)I

    move-result v1

    .line 493
    invoke-direct {p0, p3}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->getTransportTypes(Landroid/net/NetworkCapabilities;)I

    move-result v2

    move v3, p4

    move v4, p5

    move v5, p6

    invoke-direct/range {v0 .. v7}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats;-><init>(IIIIZJ)V

    .line 499
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mKeepaliveStatsPerId:Landroid/util/SparseArray;

    invoke-virtual {p0, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method public onStopKeepalive(Landroid/net/Network;I)V
    .registers 11

    .line 557
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mConnectivityServiceHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 558
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_c

    goto :goto_2c

    .line 560
    :cond_c
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->getKeepaliveId(Landroid/net/Network;I)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_14

    goto :goto_2c

    .line 562
    :cond_14
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mDependencies:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$Dependencies;

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$Dependencies;->getElapsedRealtime()J

    move-result-wide v6

    const/4 v5, 0x0

    move-object v2, p0

    move-object v3, p1

    move v4, p2

    .line 564
    invoke-direct/range {v2 .. v7}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->onKeepaliveActive(Landroid/net/Network;IZJ)V

    .line 565
    iget-object p0, v2, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mKeepaliveStatsPerId:Landroid/util/SparseArray;

    const/4 p1, 0x0

    invoke-virtual {p0, v0, p1}, Landroid/util/SparseArray;->get(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats;

    if-nez p0, :cond_2d

    :goto_2c
    return-void

    .line 568
    :cond_2d
    iget p1, v2, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mNumRegisteredKeepalive:I

    add-int/lit8 p1, p1, -0x1

    iput p1, v2, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mNumRegisteredKeepalive:I

    .line 571
    invoke-direct {v2, p0, v6, v7}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->addToAggregateKeepaliveLifetime(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats;J)V

    .line 573
    iget-object p0, v2, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mKeepaliveStatsPerId:Landroid/util/SparseArray;

    invoke-virtual {p0, v0}, Landroid/util/SparseArray;->remove(I)V

    return-void
.end method

.method public writeAndResetMetrics()V
    .registers 5

    .line 755
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mConnectivityServiceHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 758
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    if-nez v0, :cond_13

    .line 759
    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->TAG:Ljava/lang/String;

    const-string v0, "KeepaliveStatsTracker is disabled before T, skipping write"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 762
    :cond_13
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_21

    .line 763
    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->TAG:Ljava/lang/String;

    const-string v0, "KeepaliveStatsTracker is disabled, skipping write"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 767
    :cond_21
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->buildAndResetMetrics()Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;

    move-result-object v0

    .line 768
    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->allMetricsExpected(Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;)Z

    move-result v1

    if-nez v1, :cond_42

    .line 769
    sget-object v1, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unexpected metrics values: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 771
    :cond_42
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->mDependencies:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$Dependencies;

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$Dependencies;->writeStats(Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;)V

    return-void
.end method
